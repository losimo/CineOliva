// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
import Foundation

struct ProcResult {
    var code: Int32
    var out: String
    var err: String
}

/// Acumula la sortida d'un procés i la passa línia a línia.
final class LineBuffer: @unchecked Sendable {
    private let lock = NSLock()
    private var pending = Data()
    private var all = Data()
    private let onLine: ((String) -> Void)?

    init(_ onLine: ((String) -> Void)?) { self.onLine = onLine }

    func append(_ d: Data) {
        guard !d.isEmpty else { return }
        lock.lock()
        all.append(d)
        pending.append(d)
        var lines: [String] = []
        while let nl = pending.firstIndex(of: 0x0A) {
            lines.append(String(decoding: pending[pending.startIndex..<nl], as: UTF8.self))
            pending.removeSubrange(pending.startIndex...nl)
        }
        lock.unlock()
        for l in lines { onLine?(l.trimmingCharacters(in: CharacterSet(charactersIn: "\r"))) }
    }

    func finish() {
        lock.lock()
        let rest = pending.isEmpty ? nil : String(decoding: pending, as: UTF8.self)
        pending.removeAll()
        lock.unlock()
        if let rest, !rest.isEmpty { onLine?(rest) }
    }

    var text: String {
        lock.lock(); defer { lock.unlock() }
        return String(decoding: all, as: UTF8.self)
    }
}

/// Processos en marxa, per poder aturar-los (Cancel·lar, sortir de l'app).
final class ProcRegistry: @unchecked Sendable {
    static let shared = ProcRegistry()
    private let lock = NSLock()
    private var procs: [ObjectIdentifier: (Process, String)] = [:]

    func add(_ p: Process, tag: String) { lock.lock(); procs[ObjectIdentifier(p)] = (p, tag); lock.unlock() }
    func remove(_ p: Process) { lock.lock(); procs[ObjectIdentifier(p)] = nil; lock.unlock() }

    /// Atura els processos amb aquesta etiqueta (o tots) i els seus fills (yt-dlp obre ffmpeg).
    func kill(tag: String? = nil) {
        lock.lock()
        let targets = procs.values.filter { tag == nil || $0.1 == tag }.map { $0.0 }
        lock.unlock()
        for p in targets where p.isRunning {
            let pk = Process()
            pk.executableURL = URL(fileURLWithPath: "/usr/bin/pkill")
            pk.arguments = ["-TERM", "-P", String(p.processIdentifier)]
            try? pk.run()
            pk.waitUntilExit()
            p.terminate()
        }
    }
}

enum Proc {
    /// Executa un programa sense bloquejar la interfície.
    static func run(_ exe: String, _ args: [String],
                    env extra: [String: String] = [:],
                    cwd: URL? = nil,
                    timeout: TimeInterval? = nil,
                    tag: String = "setup",
                    onOut: ((String) -> Void)? = nil,
                    onErr: ((String) -> Void)? = nil) async -> ProcResult {
        await withCheckedContinuation { (cont: CheckedContinuation<ProcResult, Never>) in
            let p = Process()
            p.executableURL = URL(fileURLWithPath: exe)
            p.arguments = args
            if let cwd { p.currentDirectoryURL = cwd }
            var env = ProcessInfo.processInfo.environment
            for (k, v) in extra { env[k] = v }
            p.environment = env

            let outB = LineBuffer(onOut), errB = LineBuffer(onErr)
            let po = Pipe(), pe = Pipe()
            p.standardOutput = po
            p.standardError = pe
            p.standardInput = FileHandle.nullDevice
            po.fileHandleForReading.readabilityHandler = { h in
                let d = h.availableData
                if d.isEmpty { h.readabilityHandler = nil } else { outB.append(d) }
            }
            pe.fileHandleForReading.readabilityHandler = { h in
                let d = h.availableData
                if d.isEmpty { h.readabilityHandler = nil } else { errB.append(d) }
            }
            p.terminationHandler = { proc in
                po.fileHandleForReading.readabilityHandler = nil
                pe.fileHandleForReading.readabilityHandler = nil
                outB.append(po.fileHandleForReading.readDataToEndOfFile())
                errB.append(pe.fileHandleForReading.readDataToEndOfFile())
                outB.finish(); errB.finish()
                ProcRegistry.shared.remove(proc)
                cont.resume(returning: ProcResult(code: proc.terminationStatus, out: outB.text, err: errB.text))
            }
            do {
                try p.run()
                ProcRegistry.shared.add(p, tag: tag)
            } catch {
                cont.resume(returning: ProcResult(code: -1, out: "", err: error.localizedDescription))
                return
            }
            if let timeout {
                DispatchQueue.global().asyncAfter(deadline: .now() + timeout) {
                    if p.isRunning { p.terminate() }
                }
            }
        }
    }

    /// Resum curt d'un error de yt-dlp per a la columna Estat
    static func shortError(_ err: String, max: Int, onlyErrorLines: Bool = false) -> String? {
        let lines = err.split(whereSeparator: \.isNewline).map(String.init)
            .filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
        let picked = lines.last(where: { $0.contains("ERROR") }) ?? (onlyErrorLines ? nil : lines.last)
        guard var s = picked else { return nil }
        s = s.replacingOccurrences(of: #"^ERROR:\s*"#, with: "", options: .regularExpression)
        s = s.replacingOccurrences(of: #"^\[[^\]]+\]\s*[^:]*:\s*"#, with: "", options: .regularExpression)
        s = s.trimmingCharacters(in: .whitespaces)
        if s.count > max { s = String(s.prefix(max)) + "…" }
        return s.isEmpty ? nil : s
    }
}
