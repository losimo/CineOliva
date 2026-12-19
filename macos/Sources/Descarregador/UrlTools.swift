// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
import Foundation

/// Neteja d'URL i carpetes de destinació (el mateix comportament que la versió de Windows).
enum UrlTools {
    private static func re(_ p: String, _ o: NSRegularExpression.Options = []) -> NSRegularExpression {
        try! NSRegularExpression(pattern: p, options: o)
    }
    private static let ytHost = re(#"^https?://([a-z0-9-]+\.)*(youtube\.com|youtube-nocookie\.com|youtu\.be)(/|$)"#, .caseInsensitive)
    private static let vParam = re(#"[?&]v=([A-Za-z0-9_-]{11})"#)
    private static let shortHost = re(#"(?i:youtu\.be)/([A-Za-z0-9_-]{11})"#)
    private static let pathId = re(#"/(?i:shorts|live|embed|v)/([A-Za-z0-9_-]{11})"#)
    private static let anyURL = re(#"https?://[^\s"'<>]+"#)
    private static let validURL = re(#"^https?://\S+$"#)

    private static func group1(_ r: NSRegularExpression, _ s: String) -> String? {
        guard let m = r.firstMatch(in: s, range: NSRange(s.startIndex..., in: s)),
              m.numberOfRanges > 1, let g = Range(m.range(at: 1), in: s) else { return nil }
        return String(s[g])
    }

    static func isValid(_ s: String) -> Bool {
        validURL.firstMatch(in: s, range: NSRange(s.startIndex..., in: s)) != nil
    }

    /// YouTube: deixa només el vídeo, sense "&list=", "&index=", "&t=", "?si="...
    /// Llistes senceres, canals i altres webs es deixen tal qual.
    static func clean(_ url: String) -> String {
        let u = url.trimmingCharacters(in: .whitespacesAndNewlines)
        guard ytHost.firstMatch(in: u, range: NSRange(u.startIndex..., in: u)) != nil else { return u }
        if let id = group1(vParam, u) ?? group1(shortHost, u) ?? group1(pathId, u) {
            return "https://www.youtube.com/watch?v=\(id)"
        }
        return u
    }

    /// Webs on un enllaç copiat s'afegeix sol a la llista, i quin camí té un enllaç de vídeo.
    /// Una portada, un perfil o una cerca no hi encaixen, i així no embruten la cua.
    /// (La mateixa taula que $autoSites a windows/DescarregadorVideos.ps1.)
    static let autoSites: [(host: String, path: String)] = [
        ("youtube.com",     #"^/(watch\?v=[A-Za-z0-9_-]{11}$|playlist\?list=)"#),
        ("vimeo.com",       #"^/(\d+|channels/[^/]+/\d+)(/|$|\?)"#),
        ("dailymotion.com", #"^/video/"#),
        ("dai.ly",          #"^/\w+"#),
        ("vm.tiktok.com",   #"^/\w+"#),            // enllaços curts (abans que tiktok.com)
        ("vt.tiktok.com",   #"^/\w+"#),
        ("tiktok.com",      #"^/(@[^/]+/video/\d+|t/\w+)"#),
        ("instagram.com",   #"^/(p|reel|reels|tv)/"#),
        ("facebook.com",    #"^/(watch/?\?v=|reel/|[^/]+/videos/|share/[vr]/)"#),
        ("fb.watch",        #"^/\w+"#),
        ("x.com",           #"^/[^/]+/status/\d+"#),
        ("twitter.com",     #"^/[^/]+/status/\d+"#),
        ("twitch.tv",       #"^/(videos/\d+|[^/]+/clip/)"#),
        ("soundcloud.com",  #"^/(?!(search|discover|you|stream|upload|charts|pages|settings)(/|$))[^/]+/[^/?]+"#),
        ("bandcamp.com",    #"^/(track|album)/"#),
        ("reddit.com",      #"^/r/[^/]+/comments/"#),
        ("bilibili.com",    #"^/video/"#),
        ("ted.com",         #"^/talks/"#),
        ("archive.org",     #"^/details/"#),
        ("bsky.app",        #"^/profile/[^/]+/post/"#),
    ]
    private static let hostPath = re(#"^https?://([^/?#:]+)(?::\d+)?([^#]*)"#, .caseInsensitive)

    /// L'enllaç (ja netejat) és d'un vídeo d'una web coneguda? Només aquests s'afegeixen sols.
    static func isAutoAddable(_ url: String) -> Bool {
        guard let m = hostPath.firstMatch(in: url, range: NSRange(url.startIndex..., in: url)),
              let h = Range(m.range(at: 1), in: url), let p = Range(m.range(at: 2), in: url) else { return false }
        let host = url[h].lowercased()
        let path = String(url[p])
        // La primera web que coincideix decideix (per això els subdominis concrets van primer)
        for site in autoSites where host == site.host || host.hasSuffix("." + site.host) {
            return re(site.path).firstMatch(in: path, range: NSRange(path.startIndex..., in: path)) != nil
        }
        return false
    }

    /// Totes les URL d'una línia de text
    static func extract(from line: String) -> [String] {
        anyURL.matches(in: line, range: NSRange(line.startIndex..., in: line)).compactMap { m in
            guard let r = Range(m.range, in: line) else { return nil }
            var s = String(line[r])
            while let last = s.last, ",;)".contains(last) { s.removeLast() }
            return s
        }
    }
}

enum Paths {
    static let home = FileManager.default.homeDirectoryForCurrentUser
    static var downloads: URL {
        FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask).first
            ?? home.appendingPathComponent("Downloads")
    }
    /// Carpeta pròpia de l'app (Node.js i yoinks, si cal instal·lar-los aquí)
    static var support: URL { home.appendingPathComponent("Library/Application Support/CineOliva") }
    static var yoinksBin: URL { home.appendingPathComponent(".yoinks/bin") }

    /// La carpeta de la fila; si no, la general; si no, Descàrregues.
    /// Un nom ("Concerts") crea una subcarpeta de Descàrregues; una ruta (/Volumes/Disc/Vídeos, ~/Música) es fa servir tal qual.
    static func resolveTarget(row: String, global: String) -> URL {
        var f = row.trimmingCharacters(in: .whitespacesAndNewlines)
        if f.isEmpty { f = global.trimmingCharacters(in: .whitespacesAndNewlines) }
        f = f.trimmingCharacters(in: CharacterSet(charactersIn: "\"'")).trimmingCharacters(in: .whitespaces)
        if f.isEmpty { return downloads }
        if f.hasPrefix("~") { return URL(fileURLWithPath: (f as NSString).expandingTildeInPath) }
        if f.hasPrefix("/") { return URL(fileURLWithPath: f) }
        let parts = f.split(whereSeparator: { $0 == "/" || $0 == "\\" })
            .map { $0.replacingOccurrences(of: ":", with: "_").trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty && $0 != "." && $0 != ".." }
        return parts.reduce(downloads) { $0.appendingPathComponent($1, isDirectory: true) }
    }
}

enum Versions {
    /// "v1.10.0" és més nova que "1.9.2"? Compara números, no text. El que va després d'un "-" no compta.
    static func isNewer(_ candidate: String, than current: String) -> Bool {
        func parts(_ v: String) -> [Int] {
            var s = v.trimmingCharacters(in: .whitespaces)
            if s.hasPrefix("v") || s.hasPrefix("V") { s.removeFirst() }
            let core = s.split(separator: "-", maxSplits: 1, omittingEmptySubsequences: false).first ?? ""
            return core.split(separator: ".", omittingEmptySubsequences: false).map { Int($0) ?? 0 }
        }
        let a = parts(candidate), b = parts(current)
        for i in 0..<max(a.count, b.count) {
            let x = i < a.count ? a[i] : 0, y = i < b.count ? b[i] : 0
            if x != y { return x > y }
        }
        return false
    }

    /// Només s'obren pàgines del projecte, encara que GitHub tornés una altra cosa
    static func isProjectPage(_ url: String) -> Bool {
        url.hasPrefix("https://github.com/losimo/CineOliva/")
    }
}
