// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
import Foundation
import AppKit

struct Row: Identifiable, Equatable {
    let id = UUID()
    var url: String
    var title = ""
    var video = true
    var audio = false
    var folder = ""
    var status = ""
    var titleToken = 0            // si la URL canvia, el títol que arribi tard s'ignora
    // Per a les capçaleres clicables (marcar/desmarcar tota la columna)
    var videoKey: Int { video ? 1 : 0 }
    var audioKey: Int { audio ? 1 : 0 }
}

enum SetupState { case checking, ready, failed }

/// Còpia del registre a ~/Library/Logs/CineOliva/descarregador.log (per diagnosticar problemes)
enum LogFile {
    static let url = Paths.home.appendingPathComponent("Library/Logs/CineOliva/descarregador.log")
    private static let handle: FileHandle? = {
        let fm = FileManager.default
        try? fm.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        // Si passa d'1 MB, es comença de nou
        if let size = (try? fm.attributesOfItem(atPath: url.path))?[.size] as? Int, size > 1_000_000 { try? fm.removeItem(at: url) }
        if !fm.fileExists(atPath: url.path) { fm.createFile(atPath: url.path, contents: nil) }
        let h = try? FileHandle(forWritingTo: url)
        _ = try? h?.seekToEnd()
        return h
    }()
    private static let stamp: DateFormatter = {
        let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd HH:mm:ss"; return f
    }()
    static func write(_ s: String) {
        try? handle?.write(contentsOf: Data("\(stamp.string(from: Date())) \(s)\n".utf8))
    }
}

private struct Job {
    enum Mode { case video, audio }
    let rowID: UUID
    let url: String
    let mode: Mode
    let dir: URL
}

struct UpdateInfo: Equatable {
    let version: String
    let url: URL
}

/// Comptador compartit amb els callbacks de sortida dels processos
private final class Counter: @unchecked Sendable { var value = 0 }

@MainActor
final class AppModel: ObservableObject {
    @Published var rows: [Row] = []
    @Published var log = ""
    @Published var globalFolder = ""
    @Published var setupState: SetupState = .checking
    @Published var isBusy = false
    @Published var statusText = L("Comprovant dependències...")
    /// Afegir sols els enllaços de vídeo que es copiïn en altres aplicacions (activat cada vegada que s'obre)
    @Published var watchClipboard = true {
        didSet { if watchClipboard { lastClipboardChange = NSPasteboard.general.changeCount } }
    }

    /// Versió més nova publicada a GitHub, si n'hi ha
    @Published var update: UpdateInfo?

    private(set) var tools: Tools?
    private var lastClipboardChange = NSPasteboard.general.changeCount
    private var clipboardTimer: Timer?
    private var setupStarted = false
    private var titleQueue: [(id: UUID, token: Int, url: String)] = []
    private var titlesRunning = 0
    private var cancelRequested = false
    private var shuttingDown = false
    private var jobToken = 0      // les actualitzacions de progrès d'una feina ja acabada s'ignoren

    // MARK: - Registre

    func appendLog(_ line: String) {
        // Sense el nom d'usuari: les captures i els informes d'error no l'han de mostrar
        let s = line.replacingOccurrences(of: Paths.home.path, with: "~")
        log += s + "\n"
        if log.utf8.count > 120_000 { log = String(log.suffix(80_000)) }
        LogFile.write(s)
    }

    // MARK: - Versió nova

    /// Pregunta a GitHub quina és l'última versió. Només avisa: no baixa ni canvia res.
    /// No s'hi envia res de l'usuari ni de les descàrregues.
    func checkForUpdate() {
        if UserDefaults.standard.string(forKey: "CineOlivaCaptura") != nil { return }   // captures sempre iguals
        Task {
            var req = URLRequest(url: AppInfo.latestReleaseAPI, timeoutInterval: 15)
            req.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
            req.setValue("CineOliva/\(AppInfo.version)", forHTTPHeaderField: "User-Agent")
            guard let r = try? await URLSession.shared.data(for: req),
                  (r.1 as? HTTPURLResponse)?.statusCode == 200,
                  let j = (try? JSONSerialization.jsonObject(with: r.0)) as? [String: Any],
                  let tag = j["tag_name"] as? String,
                  let page = j["html_url"] as? String, Versions.isProjectPage(page),
                  let url = URL(string: page),
                  Versions.isNewer(tag, than: AppInfo.version) else { return }
            let v = tag.hasPrefix("v") ? String(tag.dropFirst()) : tag
            update = UpdateInfo(version: v, url: url)
            appendLog(L("Hi ha una versió nova (%1$@): %2$@", v, page))
        }
    }

    // MARK: - Dependències

    func startSetup(force: Bool = false) {
        if setupStarted && !force { return }
        setupStarted = true
        setupState = .checking
        statusText = L("Comprovant dependències...")
        if !force {
            appendLog(L("Les descàrregues es guarden a: %@", Paths.downloads.path))
            appendLog("\(L(AppInfo.name)) \(AppInfo.version) · macOS \(ProcessInfo.processInfo.operatingSystemVersionString)")
        }
        Task {
            let runner = SetupRunner(log: { s in self.appendLog(s) })
            do {
                let t = try await runner.run()
                tools = t
                setupState = .ready
                statusText = "✔ " + L("Tot a punt. Enganxa URL i clica Descarregar.")
                pumpTitles()          // títols demanats abans que yt-dlp estigués a punt
            } catch {
                setupState = .failed
                statusText = "✖ " + L("Falten dependències (mira el registre)")
                appendLog("ERROR: \(error.localizedDescription)")
                alert(L("No s'han pogut preparar les dependències"), error.localizedDescription, style: .critical)
            }
        }
    }

    // MARK: - Llista

    /// Afegeix una URL (ja netejada) si no hi és. Retorna si s'ha afegit.
    private func appendRow(_ u: String) -> Bool {
        if rows.contains(where: { $0.url.trimmingCharacters(in: .whitespaces) == u }) { return false }
        let row = Row(url: u)
        rows.append(row)
        requestTitle(row.id)
        return true
    }

    func addURLs(from text: String) {
        var added = 0, skipped = 0, cleaned = 0, dupes = 0
        for line in text.components(separatedBy: .newlines) {
            if line.trimmingCharacters(in: .whitespaces).isEmpty { continue }
            let found = UrlTools.extract(from: line)
            if found.isEmpty { skipped += 1; continue }
            for raw in found {
                let u = UrlTools.clean(raw)
                if u != raw { cleaned += 1 }
                if appendRow(u) { added += 1 } else { dupes += 1 }
            }
        }
        var msg = L("Afegides %@ URL.", String(added))
        if skipped > 0 { msg += " " + L("S'han ignorat %@ línies sense URL.", String(skipped)) }
        if cleaned > 0 { msg += " " + L("%@ URL de YouTube netejades (sense llista ni paràmetres).", String(cleaned)) }
        if dupes > 0 { msg += " " + L("%@ repetides no s'han afegit.", String(dupes)) }
        appendLog(msg)
    }

    func pasteFromClipboard() {
        lastClipboardChange = NSPasteboard.general.changeCount   // ja l'hem enganxat: que no s'afegeixi també sol
        if let t = NSPasteboard.general.string(forType: .string), !t.isEmpty { addURLs(from: t) }
        else { appendLog(L("El porta-retalls no té text.")) }
    }

    // MARK: - Enllaços copiats en altres aplicacions

    func startClipboardWatch() {
        guard clipboardTimer == nil else { return }
        lastClipboardChange = NSPasteboard.general.changeCount   // el que ja hi havia abans d'obrir no compta
        clipboardTimer = Timer.scheduledTimer(withTimeInterval: 0.8, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.checkClipboard() }
        }
    }

    private func checkClipboard() {
        let pb = NSPasteboard.general
        guard pb.changeCount != lastClipboardChange else { return }   // llegir el comptador no mira el contingut
        lastClipboardChange = pb.changeCount
        guard watchClipboard, !shuttingDown else { return }
        if #available(macOS 15.4, *) {
            // Primer només preguntem si *sembla* un enllaç: el que no ho és (una contrasenya, un text)
            // no es llegeix mai, i macOS no avisa que l'aplicació ha mirat el porta-retalls.
            Task { @MainActor in
                let wanted: Set<PartialKeyPath<NSPasteboard.DetectedValues>> = [\.probableWebURL]
                guard let found = try? await pb.detectedPatterns(for: wanted), !found.isEmpty else { return }
                importClipboard()
            }
        } else {
            importClipboard()
        }
    }

    private func importClipboard() {
        if let text = NSPasteboard.general.string(forType: .string) { addCopied(text) }
    }

    /// Text copiat en una altra aplicació: només hi entren els enllaços de vídeo de webs conegudes
    func addCopied(_ text: String) {
        for raw in UrlTools.extract(from: text) {
            let u = UrlTools.clean(raw)
            guard UrlTools.isAutoAddable(u) else { continue }   // webs desconegudes: només a mà
            if appendRow(u) { appendLog("📋 " + L("Afegit des del porta-retalls: %@", u)) }
        }
    }

    /// URL escrita o canviada a mà: la netegem i en busquem el títol
    func urlEdited(_ id: UUID) {
        guard let i = rows.firstIndex(where: { $0.id == id }) else { return }
        let c = UrlTools.clean(rows[i].url)
        if c != rows[i].url { rows[i].url = c }
        requestTitle(id)
    }

    func setAll(_ on: Bool) {
        for i in rows.indices { rows[i].video = on; rows[i].audio = on }
    }

    func toggleColumn(_ kp: WritableKeyPath<Row, Bool>) {
        guard !isBusy else { return }
        let anyOff = rows.contains { !$0[keyPath: kp] }
        for i in rows.indices { rows[i][keyPath: kp] = anyOff }
    }

    func remove(_ ids: Set<UUID>) { rows.removeAll { ids.contains($0.id) } }

    // MARK: - Títols

    func requestTitle(_ id: UUID) {
        guard let i = rows.firstIndex(where: { $0.id == id }) else { return }
        let url = rows[i].url.trimmingCharacters(in: .whitespaces)
        guard UrlTools.isValid(url) else { rows[i].title = ""; return }
        rows[i].titleToken += 1
        rows[i].title = "⏳ " + L("cercant el títol...")
        titleQueue.append((id, rows[i].titleToken, url))
        pumpTitles()
    }

    private func pumpTitles() {
        guard let tools, !shuttingDown else { return }
        while titlesRunning < 2, !titleQueue.isEmpty {
            let job = titleQueue.removeFirst()
            titlesRunning += 1
            Task {
                let text = await Self.fetchTitle(url: job.url, tools: tools)
                titlesRunning -= 1
                if let i = rows.firstIndex(where: { $0.id == job.id }), rows[i].titleToken == job.token {
                    rows[i].title = text
                }
                pumpTitles()
            }
        }
    }

    nonisolated private static func fetchTitle(url: String, tools: Tools) async -> String {
        // -O només escriu el títol (no baixa res). En una llista: el seu nom, mirant només el 1r element.
        let r = await Proc.run(tools.ytDlp,
                               ["--no-warnings", "--skip-download", "--flat-playlist", "-I", "1",
                                "--js-runtimes", "node:\(tools.node)", "-O", "%(playlist_title,title)s", url],
                               env: tools.env, timeout: 90, tag: "title")
        if let first = r.out.split(whereSeparator: \.isNewline)
            .map({ $0.trimmingCharacters(in: .whitespaces) })
            .first(where: { !$0.isEmpty && $0 != "NA" }) {
            return first
        }
        return "✖ " + (Proc.shortError(r.err, max: 70, onlyErrorLines: true) ?? L("no s'ha pogut llegir el títol"))
    }

    // MARK: - Descàrregues

    func startDownloads() {
        guard let tools, !isBusy else { return }
        var jobs: [Job] = []
        for i in rows.indices {
            var url = rows[i].url.trimmingCharacters(in: .whitespaces)
            if url.isEmpty { continue }
            let c = UrlTools.clean(url)
            if c != url { rows[i].url = c; url = c; requestTitle(rows[i].id) }
            if !(rows[i].video || rows[i].audio) { rows[i].status = "— " + L("(cap opció marcada)"); continue }
            if !UrlTools.isValid(url) { rows[i].status = "✖ " + L("URL no vàlida"); continue }
            if rows[i].title.isEmpty { requestTitle(rows[i].id) }
            let dir = Paths.resolveTarget(row: rows[i].folder, global: globalFolder)
            rows[i].status = L("En cua")
            if rows[i].video { jobs.append(Job(rowID: rows[i].id, url: url, mode: .video, dir: dir)) }
            if rows[i].audio { jobs.append(Job(rowID: rows[i].id, url: url, mode: .audio, dir: dir)) }
        }
        if jobs.isEmpty {
            alert(L(AppInfo.name), L("No hi ha res per descarregar. Enganxa alguna URL i marca Vídeo i/o Àudio."), style: .informational)
            return
        }
        cancelRequested = false
        isBusy = true
        statusText = L("Descarregant %@ element(s)...", String(jobs.count))
        appendLog("=== " + L("Inici: %@ descàrrega(s)", String(jobs.count)) + " ===")
        Task { await runJobs(jobs, tools) }
    }

    private func setStatus(_ id: UUID, _ text: String) {
        if let i = rows.firstIndex(where: { $0.id == id }) { rows[i].status = text }
    }

    private func setProgress(_ id: UUID, _ token: Int, _ text: String) {
        if token == jobToken { setStatus(id, text) }
    }

    private static let progressRE = try! NSRegularExpression(
        pattern: #"^\[download\]\s+([\d.]+)%(?:.*?\bat\s+(\S+))?(?:.*?\bETA\s+(\S+))?"#)

    private func runJobs(_ jobs: [Job], _ tools: Tools) async {
        var summary: [UUID: [String]] = [:]
        var ok = 0, bad = 0
        for job in jobs {
            let label = job.mode == .video ? L("Vídeo") : L("Àudio")
            let prefix = summary[job.rowID].map { $0.joined(separator: " · ") + " · " } ?? ""
            if cancelRequested { setStatus(job.rowID, prefix + L("Cancel·lat")); continue }
            do {
                try FileManager.default.createDirectory(at: job.dir, withIntermediateDirectories: true)
            } catch {
                setStatus(job.rowID, prefix + "\(label) ✖ " + L("No es pot crear la carpeta"))
                appendLog("✖ " + L("No es pot crear %1$@: %2$@", job.dir.path, error.localizedDescription))
                bad += 1
                continue
            }

            var args = ["--newline", "--no-playlist", "--no-mtime", "--embed-metadata",
                        "--ffmpeg-location", tools.ffmpeg,
                        // Des de finals de 2025, yt-dlp necessita un motor JavaScript per a YouTube
                        "--js-runtimes", "node:\(tools.node)",
                        "-P", job.dir.path, "-o", "%(title)s.%(ext)s"]
            if job.mode == .video {
                // Màxima resolució i fps; si hi ha empat, millor el format compatible amb MP4
                args += ["-f", "bv*+ba/b", "-S", "res,fps,ext:mp4:m4a", "--merge-output-format", "mp4"]
            } else {
                args += ["-f", "ba/b", "-x", "--audio-format", "mp3", "--audio-quality", "0"]
            }
            args.append(job.url)

            appendLog("▶ \(label) : \(job.url)  →  \(job.dir.path)")
            setStatus(job.rowID, prefix + label + ": " + L("començant..."))
            jobToken += 1
            let token = jobToken
            let rowID = job.rowID
            let part = Counter()
            let res = await Proc.run(tools.ytDlp, args, env: tools.env, tag: "download", onOut: { [weak self] line in
                var txt: String?
                if line.hasPrefix("[download] Destination:") {
                    part.value += 1
                } else if let m = Self.progressRE.firstMatch(in: line, range: NSRange(line.startIndex..., in: line)) {
                    func g(_ n: Int) -> String? {
                        guard let r = Range(m.range(at: n), in: line) else { return nil }
                        let s = String(line[r]); return s == "Unknown" ? nil : s
                    }
                    var t = part.value > 1 ? "\(label) (\(L("part %@", String(part.value)))) \(g(1) ?? "")%" : "\(label) \(g(1) ?? "")%"
                    if let sp = g(2) { t += " · \(sp)" }
                    if let eta = g(3) { t += " · " + L("queden %@", eta) }
                    txt = t
                } else if line.range(of: #"^\[(Merger|ExtractAudio|VideoConvertor|Metadata)\]"#, options: .regularExpression) != nil {
                    txt = label + ": " + L("processant amb ffmpeg...")
                } else if line.contains("has already been downloaded") {
                    Task { @MainActor in self?.appendLog("  (" + L("ja existia") + ") \(line)") }
                }
                if let txt { Task { @MainActor in self?.setProgress(rowID, token, prefix + txt) } }
            })
            jobToken += 1     // a partir d'ara, el progrès d'aquesta feina s'ignora

            if cancelRequested {
                summary[job.rowID, default: []].append(label + " " + L("cancel·lat"))
                appendLog("  " + L("Cancel·lat") + ".")
            } else if res.code == 0 {
                summary[job.rowID, default: []].append("\(label) ✔")
                ok += 1
            } else {
                let short = Proc.shortError(res.err, max: 90) ?? L("error %@", String(res.code))
                summary[job.rowID, default: []].append("\(label) ✖ \(short)")
                for l in res.err.split(whereSeparator: \.isNewline) where !l.trimmingCharacters(in: .whitespaces).isEmpty {
                    appendLog("  \(l)")
                }
                bad += 1
            }
            setStatus(job.rowID, summary[job.rowID, default: []].joined(separator: " · "))
        }
        isBusy = false
        let txt = cancelRequested ? L("Cancel·lat. %@ correcte(s) abans d'aturar.", String(ok)) : L("Acabat: %1$@ correcte(s), %2$@ error(s).", String(ok), String(bad))
        statusText = txt
        appendLog("=== \(txt) ===")
    }

    func cancel() {
        cancelRequested = true
        statusText = L("Cancel·lant...")
        ProcRegistry.shared.kill(tag: "download")
    }

    func shutdown() {
        shuttingDown = true
        cancelRequested = true
        clipboardTimer?.invalidate()
        ProcRegistry.shared.kill()
    }

    // MARK: - Carpetes

    func openFolder() {
        var dir = Paths.resolveTarget(row: "", global: globalFolder)
        if !FileManager.default.fileExists(atPath: dir.path) { dir = Paths.downloads }
        NSWorkspace.shared.open(dir)
    }

    func browseGlobalFolder() {
        let p = NSOpenPanel()
        p.canChooseDirectories = true
        p.canChooseFiles = false
        p.canCreateDirectories = true
        p.allowsMultipleSelection = false
        p.prompt = L("Tria")
        p.message = L("Tria la carpeta on guardar les descàrregues")
        p.directoryURL = Paths.downloads
        if p.runModal() == .OK, let url = p.url { globalFolder = url.path }
    }

    private func alert(_ title: String, _ text: String, style: NSAlert.Style) {
        let a = NSAlert()
        a.messageText = title
        a.informativeText = text
        a.alertStyle = style
        a.runModal()
    }
}
