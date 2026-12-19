// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
// Proves de UrlTools (els mateixos casos que eines/pstest/proves-cleanurl.ps1 de Windows).
// Executa: swiftc -parse-as-library -o /tmp/proves Sources/Descarregador/UrlTools.swift Tests/*.swift && /tmp/proves
import Foundation

@main struct Proves {
    static func main() {
        let casos: [(String, String)] = [
            ("https://www.youtube.com/watch?v=dQw4w9WgXcQ&list=PLx0sYbCqOb8TBPRdmBHs5Iftvv9TPboYG&index=3", "https://www.youtube.com/watch?v=dQw4w9WgXcQ"),
            ("https://www.youtube.com/watch?v=dQw4w9WgXcQ&t=42s", "https://www.youtube.com/watch?v=dQw4w9WgXcQ"),
            ("https://www.youtube.com/watch?list=PLabc&v=dQw4w9WgXcQ&pp=ygUE", "https://www.youtube.com/watch?v=dQw4w9WgXcQ"),
            ("https://youtu.be/dQw4w9WgXcQ?si=AbCdEf123&t=10", "https://www.youtube.com/watch?v=dQw4w9WgXcQ"),
            ("https://m.youtube.com/watch?v=dQw4w9WgXcQ&feature=share", "https://www.youtube.com/watch?v=dQw4w9WgXcQ"),
            ("https://music.youtube.com/watch?v=dQw4w9WgXcQ&list=RDAMVM", "https://www.youtube.com/watch?v=dQw4w9WgXcQ"),
            ("https://www.youtube.com/shorts/aBc-_12XyZ9?feature=share", "https://www.youtube.com/watch?v=aBc-_12XyZ9"),
            ("https://www.youtube.com/live/aBc-_12XyZ9?si=xyz", "https://www.youtube.com/watch?v=aBc-_12XyZ9"),
            ("https://www.youtube-nocookie.com/embed/dQw4w9WgXcQ?start=5", "https://www.youtube.com/watch?v=dQw4w9WgXcQ"),
            ("HTTPS://WWW.YOUTUBE.COM/watch?v=dQw4w9WgXcQ&list=x", "https://www.youtube.com/watch?v=dQw4w9WgXcQ"),
            ("https://www.youtube.com/playlist?list=PLx0sYbCqOb8TBPRdmBHs5Iftvv9TPboYG", "https://www.youtube.com/playlist?list=PLx0sYbCqOb8TBPRdmBHs5Iftvv9TPboYG"),
            ("https://www.youtube.com/@canal/videos", "https://www.youtube.com/@canal/videos"),
            ("https://vimeo.com/123456?share=copy&x=1", "https://vimeo.com/123456?share=copy&x=1"),
            ("https://notyoutube.com/watch?v=dQw4w9WgXcQ&list=x", "https://notyoutube.com/watch?v=dQw4w9WgXcQ&list=x"),
            ("https://www.youtube.com.evil.com/watch?v=dQw4w9WgXcQ&a=b", "https://www.youtube.com.evil.com/watch?v=dQw4w9WgXcQ&a=b"),
        ]
        var ok = 0
        for (entrada, esperat) in casos {
            let r = UrlTools.clean(entrada)
            if r == esperat { ok += 1 } else { print("FALLA: \(entrada)\n   dona:    \(r)\n   esperat: \(esperat)") }
        }
        print("\(ok) de \(casos.count) proves de neteja correctes")

        // Extracció d'URL d'un text enganxat i carpetes
        let ext = UrlTools.extract(from: "mira (https://youtu.be/dQw4w9WgXcQ), i https://vimeo.com/1;")
        print(ext == ["https://youtu.be/dQw4w9WgXcQ", "https://vimeo.com/1"] ? "extracció OK" : "FALLA extracció: \(ext)")
        let d = Paths.downloads.path
        let c: [(String, String, String)] = [("", "", d), ("Concerts", "", d + "/Concerts"), ("", "Global/Sub", d + "/Global/Sub"),
                                             ("../a:b", "", d + "/a_b"), ("/Volumes/X/V", "", "/Volumes/X/V")]
        var okc = 0
        for (row, glob, esperat) in c { if Paths.resolveTarget(row: row, global: glob).path == esperat { okc += 1 } else { print("FALLA carpeta '\(row)' '\(glob)': \(Paths.resolveTarget(row: row, global: glob).path)") } }
        print("\(okc) de \(c.count) proves de carpetes correctes")

        // Enllaços que s'afegeixen sols des del porta-retalls
        var oka = 0
        for (u, esperat) in casosAuto { if UrlTools.isAutoAddable(u) == esperat { oka += 1 } else { print("FALLA auto: \(u) → \(!esperat)") } }
        print("\(oka) de \(casosAuto.count) proves d'enllaços copiats correctes")

        // Versió nova?
        let cv: [(String, String, Bool)] = [("v1.3.0", "1.2.0", true), ("1.2.0", "1.2.0", false), ("v1.10.0", "1.9.9", true),
            ("1.2", "1.2.0", false), ("1.2.1", "1.2", true), ("v1.1.9", "1.2.0", false), ("2.0.0-beta", "1.9.0", true),
            ("", "1.2.0", false), ("no", "1.2.0", false), ("V1.2.0 ", "1.2.0", false)]
        var okv = 0
        for (a, b, esperat) in cv { if Versions.isNewer(a, than: b) == esperat { okv += 1 } else { print("FALLA versió \(a) > \(b)") } }
        let pag = Versions.isProjectPage("https://github.com/losimo/CineOliva/releases/tag/v1.3.0") && !Versions.isProjectPage("https://evil.example/x") && !Versions.isProjectPage("https://github.com/losimo/CineOliva.evil/x")
        print("\(okv) de \(cv.count) proves de versions correctes" + (pag ? "" : " · FALLA pàgina del projecte"))
    }
}
