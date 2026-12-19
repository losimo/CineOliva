// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
import AppKit

/// Captures de pantalla per a la documentació, en qualsevol idioma:
///   open -n "Descarregador de vídeos.app" --args -AppleLanguages '(fr)' -CineOlivaCaptura /ruta/fr.png
/// Prepara les dependències, afegeix vídeos d'exemple (amb llicència lliure), els descarrega a
/// ~/Downloads/CineOliva, desa una imatge de la finestra i es tanca. No cal el permís de
/// gravació de pantalla: l'aplicació només dibuixa la seva pròpia finestra.
@MainActor
enum Capture {
    static func startIfRequested(_ model: AppModel) {
        guard let out = UserDefaults.standard.string(forKey: "CineOlivaCaptura") else { return }
        Task { @MainActor in
            window()?.setContentSize(NSSize(width: 1180, height: 640))
            while model.setupState == .checking { await pause(0.3) }
            if model.setupState == .ready {
                model.globalFolder = "CineOliva"
                model.addURLs(from: """
                    https://www.youtube.com/watch?v=jNQXAC9IVRw
                    https://youtu.be/aqz-KE-bpKQ?si=CineOliva&t=30
                    https://www.youtube.com/watch?v=eRsGyueVLvQ
                    """)
                model.addCopied("https://www.youtube.com/watch?v=WhWc3b3KhnY&list=PLa1F2ddGya_-UvuAqHAksYnB0qL9yWDO6&index=2")
                for i in model.rows.indices {
                    model.rows[i].audio = true
                    model.rows[i].video = (i == 0)          // el primer, vídeo + àudio; la resta, només MP3
                }
                model.rows[model.rows.count - 1].folder = "CineOliva/Blender"
                while model.rows.contains(where: { $0.title.hasPrefix("⏳") }) { await pause(0.3) }
                model.startDownloads()
                await pause(0.5)
                while model.isBusy { await pause(0.3) }
            }
            await pause(1)
            save(to: out)
            NSApp.terminate(nil)
        }
    }

    private static func pause(_ s: Double) async {
        try? await Task.sleep(nanoseconds: UInt64(s * 1_000_000_000))
    }

    private static func window() -> NSWindow? {
        NSApp.windows.first { $0.isVisible && $0.contentView != nil }
    }

    private static func save(to path: String) {
        // El marc de la finestra (superview del contingut) inclou la barra del títol
        guard let w = window(), let v = w.contentView?.superview ?? w.contentView,
              let rep = v.bitmapImageRepForCachingDisplay(in: v.bounds) else { return }
        v.cacheDisplay(in: v.bounds, to: rep)
        try? rep.representation(using: .png, properties: [:])?.write(to: URL(fileURLWithPath: path))
    }
}
