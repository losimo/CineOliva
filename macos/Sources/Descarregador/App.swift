// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
import SwiftUI
import AppKit

enum AppInfo {
    static let version = "1.3.0"          // canvia-ho també a windows/DescarregadorVideos.ps1 i windows/exe/Launcher.cs
    static let name = "Descarregador de vídeos"
    static let githubURL = URL(string: "https://github.com/losimo/CineOliva")!
    static let coffeeURL = URL(string: "https://buymeacoffee.com/albertsimo")!
    static let latestReleaseAPI = URL(string: "https://api.github.com/repos/losimo/CineOliva/releases/latest")!
}

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    weak var model: AppModel?

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }

    func applicationShouldTerminate(_ sender: NSApplication) -> NSApplication.TerminateReply {
        guard let model else { return .terminateNow }
        if model.isBusy {
            let a = NSAlert()
            a.messageText = L("Hi ha descàrregues en curs")
            a.informativeText = L("Vols aturar-les i sortir?")
            a.alertStyle = .warning
            a.addButton(withTitle: L("Atura i surt"))
            a.addButton(withTitle: L("Cancel·la"))
            if a.runModal() != .alertFirstButtonReturn { return .terminateCancel }
        }
        model.shutdown()
        return .terminateNow
    }
}

@main
struct DescarregadorApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var delegate
    @StateObject private var model = AppModel()

    var body: some Scene {
        Window("\(L(AppInfo.name)) \(AppInfo.version) (yoinks · yt-dlp)", id: "main") {
            ContentView()
                .environmentObject(model)
                .environment(\.layoutDirection, appLayoutDirection)
                .frame(minWidth: 960, minHeight: 600)
                .onAppear {
                    delegate.model = model
                    model.startSetup()
                    model.startClipboardWatch()
                    model.checkForUpdate()
                    Capture.startIfRequested(model)
                }
        }
        .defaultSize(width: 1120, height: 720)
    }
}
