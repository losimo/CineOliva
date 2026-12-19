// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
import Foundation

struct Tools {
    var node: String
    var ytDlp: String
    var ffmpeg: String
    var env: [String: String]
}

struct SetupError: LocalizedError {
    let message: String
    init(_ m: String) { message = m }
    var errorDescription: String? { message }
}

/// Comprova i instal·la el que cal: Node.js >= 18, yoinks (npm), ffmpeg i yt-dlp.
/// Res d'això demana contrasenya: si cal, s'instal·la a ~/Library/Application Support/CineOliva.
final class SetupRunner {
    private let sink: @MainActor (String) -> Void
    private let fm = FileManager.default

    init(log: @escaping @MainActor (String) -> Void) { sink = log }

    private func log(_ s: String) async { await sink(s) }

    // Una app oberta des del Finder no té el PATH del Terminal: hi afegim les rutes habituals.
    private func pathFor(nodeDir: String?) -> String {
        ([nodeDir] + ["/opt/homebrew/bin", "/usr/local/bin", "/usr/bin", "/bin", "/usr/sbin", "/sbin"])
            .compactMap { $0 }.joined(separator: ":")
    }

    func run() async throws -> Tools {
        await log("=== " + L("Comprovant dependències") + " ===")

        // ---------- 1. Node.js ----------
        await log("[1/4] " + L("Node.js (yoinks necessita la versió 18 o posterior)"))
        var node = await findNode()
        if node == nil {
            await log("  " + L("No hi ha cap Node.js 18 o posterior. L'instal·lo a la carpeta de l'aplicació (sense contrasenya)..."))
            node = try await installNode()
        }
        guard let nodePath = node else { throw SetupError(L("No s'ha pogut preparar Node.js.")) }
        let nodeDir = (nodePath as NSString).deletingLastPathComponent
        let env = ["PATH": pathFor(nodeDir: nodeDir), "PYTHONUTF8": "1"]
        let nodeV = await nodeVersion(nodePath).map { "v\($0.joined)" } ?? ""
        await log("  OK: " + L("Node.js %1$@ a %2$@", nodeV, nodePath))

        // ---------- 2. npm + yoinks ----------
        await log("[2/4] " + L("npm i yoinks"))
        let npm = nodeDir + "/npm"
        guard fm.isExecutableFile(atPath: npm) else {
            throw SetupError(L("No s'ha trobat npm al costat de Node.js (%@). Reinstal·la Node.js.", npm))
        }
        let privatePrefix = Paths.support.appendingPathComponent("npm-global").path
        let privateRoot = privatePrefix + "/lib/node_modules"
        let globalRoot = (await Proc.run(npm, ["root", "-g"], env: env, timeout: 60).out)
            .split(whereSeparator: \.isNewline).last.map(String.init)?.trimmingCharacters(in: .whitespaces) ?? ""

        var yoinksRoot: String? = [globalRoot, privateRoot].first { !$0.isEmpty && fm.fileExists(atPath: $0 + "/yoinks/package.json") }
        if let r = yoinksRoot {
            await log("  OK: " + L("yoinks %1$@ ja està instal·lat (%2$@).", packageVersion(r + "/yoinks/package.json") ?? "", r))
        } else {
            yoinksRoot = try await installYoinks(npm: npm, env: env, globalRoot: globalRoot, privatePrefix: privatePrefix, privateRoot: privateRoot)
        }
        let root = yoinksRoot!

        // ---------- 3. ffmpeg (ve amb yoinks, via ffmpeg-static) ----------
        await log("[3/4] " + L("ffmpeg (per unir vídeo+àudio en alta qualitat i crear MP3)"))
        let ffStatic = root + "/yoinks/node_modules/ffmpeg-static"
        var ff = [ffStatic + "/ffmpeg", root + "/ffmpeg-static/ffmpeg"].first { fm.isExecutableFile(atPath: $0) }
        if ff == nil, fm.fileExists(atPath: ffStatic + "/install.js") {
            await log("  " + L("ffmpeg-static no té el binari. Executo el seu instal·lador..."))
            _ = await Proc.run(nodePath, [ffStatic + "/install.js"], env: env, cwd: URL(fileURLWithPath: ffStatic), timeout: 300,
                               onOut: { l in Task { await self.log("    \(l)") } })
            if fm.isExecutableFile(atPath: ffStatic + "/ffmpeg") { ff = ffStatic + "/ffmpeg" }
        }
        if ff == nil { ff = ["/opt/homebrew/bin/ffmpeg", "/usr/local/bin/ffmpeg"].first { fm.isExecutableFile(atPath: $0) } }
        guard let ffmpeg = ff else {
            throw SetupError(L("No s'ha trobat ffmpeg. Si tens Homebrew, instal·la'l amb: %@", "brew install ffmpeg"))
        }
        await log("  OK: \(ffmpeg)")

        // ---------- 4. yt-dlp (el motor de yoinks) ----------
        await log("[4/4] " + L("yt-dlp (el motor de descàrrega que fa servir yoinks)"))
        let yt = Paths.yoinksBin.appendingPathComponent("yt-dlp").path   // la mateixa ruta que fa servir yoinks
        if !fm.isExecutableFile(atPath: yt) {
            await log("  " + L("Baixant yt-dlp des de GitHub..."))
            try fm.createDirectory(at: Paths.yoinksBin, withIntermediateDirectories: true)
            try await download("https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp_macos", to: yt)
            try fm.setAttributes([.posixPermissions: 0o755], ofItemAtPath: yt)
            _ = await Proc.run("/usr/bin/xattr", ["-d", "com.apple.quarantine", yt])
        } else {
            // YouTube canvia sovint: un yt-dlp antic és la causa número 1 de les errades
            await log("  " + L("Buscant actualitzacions de yt-dlp..."))
            let r = await Proc.run(yt, ["-U"], env: env, timeout: 180)
            for l in r.out.split(whereSeparator: \.isNewline).suffix(2) { await log("    \(l)") }
        }
        let v = await Proc.run(yt, ["--version"], env: env, timeout: 120)
        guard v.code == 0 else { throw SetupError(L("yt-dlp no s'executa (%@).", yt) + " " + v.err) }
        await log("  OK: yt-dlp \(v.out.trimmingCharacters(in: .whitespacesAndNewlines))")

        await log("=== " + L("Tot a punt!") + " ===")
        return Tools(node: nodePath, ytDlp: yt, ffmpeg: ffmpeg, env: env)
    }

    // MARK: - Node.js

    private func nodeVersion(_ exe: String) async -> [Int]? {
        let r = await Proc.run(exe, ["--version"], timeout: 20)
        let s = r.out.trimmingCharacters(in: .whitespacesAndNewlines)
        guard s.hasPrefix("v") else { return nil }
        let nums = s.dropFirst().split(separator: ".").compactMap { Int($0) }
        return nums.isEmpty ? nil : nums
    }

    private func findNode() async -> String? {
        var candidates = [Paths.support.appendingPathComponent("node/bin/node").path]
        // El PATH del teu shell d'inici (Homebrew, etc.)
        let shell = ProcessInfo.processInfo.environment["SHELL"] ?? "/bin/zsh"
        let r = await Proc.run(shell, ["-lc", "command -v node"], timeout: 15)
        if let p = r.out.split(whereSeparator: \.isNewline).last.map(String.init), p.hasPrefix("/") { candidates.append(p) }
        candidates += ["/opt/homebrew/bin/node", "/usr/local/bin/node"]
        // nvm i volta
        let nvm = Paths.home.appendingPathComponent(".nvm/versions/node")
        if let dirs = try? fm.contentsOfDirectory(atPath: nvm.path) {
            candidates += dirs.sorted { $0.compare($1, options: .numeric) == .orderedDescending }
                .map { nvm.appendingPathComponent("\($0)/bin/node").path }
        }
        candidates.append(Paths.home.appendingPathComponent(".volta/bin/node").path)

        var seen = Set<String>()
        for c in candidates where !seen.contains(c) {
            seen.insert(c)
            guard fm.isExecutableFile(atPath: c) else { continue }
            if let v = await nodeVersion(c) {
                if v[0] >= 18 { return c }
                await log("  " + L("%1$@ és la v%2$@ (massa antiga, no la faig servir)", c, v.joined))
            }
        }
        return nil
    }

    private func installNode() async throws -> String {
        #if arch(arm64)
        let arch = "arm64"
        #else
        let arch = "x64"
        #endif
        let (data, _) = try await URLSession.shared.data(from: URL(string: "https://nodejs.org/dist/index.json")!)
        guard let list = try JSONSerialization.jsonObject(with: data) as? [[String: Any]],
              let lts = list.first(where: { ($0["lts"] as? String) != nil }),
              let version = lts["version"] as? String else {
            throw SetupError(L("No s'ha pogut llegir la llista de versions de nodejs.org."))
        }
        let name = "node-\(version)-darwin-\(arch)"
        await log("  " + L("Baixant %@ (uns 50 MB)...", name + ".tar.gz"))
        let tgz = fm.temporaryDirectory.appendingPathComponent("\(name).tar.gz").path
        try await download("https://nodejs.org/dist/\(version)/\(name).tar.gz", to: tgz)

        try fm.createDirectory(at: Paths.support, withIntermediateDirectories: true)
        let tmp = Paths.support.appendingPathComponent("node-tmp")
        try? fm.removeItem(at: tmp)
        try fm.createDirectory(at: tmp, withIntermediateDirectories: true)
        let x = await Proc.run("/usr/bin/tar", ["-xzf", tgz, "-C", tmp.path], timeout: 300)
        guard x.code == 0 else { throw SetupError(L("No s'ha pogut descomprimir Node.js:") + " " + x.err) }
        let dest = Paths.support.appendingPathComponent("node")
        try? fm.removeItem(at: dest)
        try fm.moveItem(at: tmp.appendingPathComponent(name), to: dest)
        try? fm.removeItem(at: tmp)
        try? fm.removeItem(atPath: tgz)
        _ = await Proc.run("/usr/bin/xattr", ["-dr", "com.apple.quarantine", dest.path])
        let node = dest.appendingPathComponent("bin/node").path
        guard fm.isExecutableFile(atPath: node) else { throw SetupError(L("Node.js s'ha descomprimit però no es troba %@.", node)) }
        await log("  " + L("Node.js %1$@ instal·lat a %2$@", version, dest.path))
        return node
    }

    // MARK: - yoinks

    private func diagnosis(_ text: String) -> String? {
        if text.contains("EACCES") || text.contains("EPERM") { return L("Sense permís per escriure a la carpeta global de npm.") }
        if text.range(of: "UNABLE_TO_GET_ISSUER_CERT|SELF_SIGNED_CERT|CERT_", options: .regularExpression) != nil {
            return L("Problema de certificats SSL (proxy corporatiu o antivirus que inspecciona HTTPS).")
        }
        if text.range(of: "ETIMEDOUT|ECONNRESET|ENOTFOUND|EAI_AGAIN|ECONNREFUSED", options: .regularExpression) != nil {
            return L("Problema de xarxa o de proxy. Comprova la connexió a Internet.")
        }
        if text.contains("EINTEGRITY") { return L("La memòria cau de npm està malmesa.") }
        return nil
    }

    private func npmInstall(_ npm: String, prefix: String?, env: [String: String]) async -> ProcResult {
        var args = ["install", "-g", "yoinks", "--no-fund", "--no-audit"]
        if let prefix { args += ["--prefix", prefix] }
        return await Proc.run(npm, args, env: env, timeout: 900,
                              onOut: { l in Task { await self.log("    \(l)") } },
                              onErr: { l in Task { await self.log("    \(l)") } })
    }

    private func installYoinks(npm: String, env: [String: String], globalRoot: String,
                               privatePrefix: String, privateRoot: String) async throws -> String {
        // Si la carpeta global de npm és de root (típic amb l'instal·lador oficial: /usr/local),
        // "npm install -g" donaria EACCES: fem servir la carpeta de l'aplicació.
        let globalWritable = !globalRoot.isEmpty && fm.isWritableFile(atPath:
            fm.fileExists(atPath: globalRoot) ? globalRoot : (globalRoot as NSString).deletingLastPathComponent)
        var usePrivate = !globalWritable
        if usePrivate {
            await log("  " + L("La carpeta global de npm no és teva (%@). Instal·lo yoinks a la carpeta de l'aplicació.", globalRoot))
        } else {
            await log("  " + L("Instal·lant yoinks (%@)...", "npm install -g yoinks"))
        }

        var r = await npmInstall(npm, prefix: usePrivate ? privatePrefix : nil, env: env)
        if r.code != 0 {
            if let why = diagnosis(r.err) { await log("  " + L("Diagnòstic:") + " " + why) }
            if !usePrivate && (r.err.contains("EACCES") || r.err.contains("EPERM")) {
                usePrivate = true
                await log("  " + L("Ho torno a provar a la carpeta de l'aplicació..."))
            } else {
                await log("  " + L("Netejo la memòria cau de npm i torno a provar..."))
                _ = await Proc.run(npm, ["cache", "clean", "--force"], env: env, timeout: 120)
            }
            r = await npmInstall(npm, prefix: usePrivate ? privatePrefix : nil, env: env)
            if r.code != 0 {
                throw SetupError(L("No s'ha pogut instal·lar yoinks.") + " " + (diagnosis(r.err) ?? L("Revisa el registre de dalt.")))
            }
        }
        let root = usePrivate ? privateRoot : globalRoot
        guard fm.fileExists(atPath: root + "/yoinks/package.json") else {
            throw SetupError(L("npm diu que ha instal·lat yoinks, però no es troba a %@", root))
        }
        await log("  OK: " + L("yoinks %@ instal·lat.", packageVersion(root + "/yoinks/package.json") ?? ""))
        return root
    }

    private func packageVersion(_ path: String) -> String? {
        guard let d = fm.contents(atPath: path),
              let j = try? JSONSerialization.jsonObject(with: d) as? [String: Any] else { return nil }
        return j["version"] as? String
    }

    // MARK: - Baixades

    private func download(_ url: String, to path: String) async throws {
        let (tmp, resp) = try await URLSession.shared.download(from: URL(string: url)!)
        if let h = resp as? HTTPURLResponse, h.statusCode != 200 {
            throw SetupError(L("La baixada de %1$@ ha fallat (HTTP %2$@).", url, String(h.statusCode)))
        }
        try? fm.removeItem(atPath: path)
        try fm.moveItem(at: tmp, to: URL(fileURLWithPath: path))
    }
}

private extension Array where Element == Int {
    var joined: String { map(String.init).joined(separator: ".") }
}
