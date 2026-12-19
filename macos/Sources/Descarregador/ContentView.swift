// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
import SwiftUI
import UniformTypeIdentifiers

/// Estat de la pantalla. (Amb les eines de línia d'ordres d'Apple, @State és una macro que no
/// es pot compilar sense Xcode; un ObservableObject fa la mateixa feina.)
final class ViewState: ObservableObject {
    @Published var selection = Set<Row.ID>()
    // Clicar la capçalera "Vídeo" o "Àudio" canvia l'ordre: ho fem servir per marcar/desmarcar la columna
    @Published var sortOrder = [KeyPathComparator(\Row.videoKey)]
    @Published var newURL = ""
}

struct ContentView: View {
    @EnvironmentObject private var model: AppModel
    @StateObject private var ui = ViewState()

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            topBar
            folderBar
            table
            actionBar
            logView
            footer
        }
        .padding(10)
    }

    // MARK: - Barra superior

    private var topBar: some View {
        HStack(spacing: 6) {
            Button(L("Enganxar URL (⇧⌘V)")) { model.pasteFromClipboard() }
                .keyboardShortcut("v", modifiers: [.command, .shift])
            Button("☑ " + L("Seleccionar-ho tot")) { model.setAll(true) }
            Button("☐ " + L("Desseleccionar-ho tot")) { model.setAll(false) }
            Button(L("Treure files seleccionades")) { model.remove(ui.selection); ui.selection.removeAll() }
                .disabled(ui.selection.isEmpty)
            Button(L("Buidar llista")) { model.rows.removeAll(); ui.selection.removeAll() }
            Spacer()
        }
        .disabled(model.isBusy)
        .overlay(alignment: .trailing) {
            // Fora del .disabled: copiar enllaços mentre es descarrega és quan més serveix
            Toggle("📋 " + L("Afegir els enllaços copiats"), isOn: $model.watchClipboard)
                .toggleStyle(.checkbox)
                .help(L("Mentre l'aplicació és oberta, els enllaços de vídeo que copiïs (YouTube, Vimeo, TikTok, Instagram...) s'afegeixen sols a la llista. Els altres enllaços els pots continuar enganxant a mà."))
        }
    }

    private var folderBar: some View {
        HStack(spacing: 6) {
            TextField(L("Escriu o enganxa una URL i prem Retorn"), text: $ui.newURL)
                .textFieldStyle(.roundedBorder)
                .onSubmit { model.addURLs(from: ui.newURL); ui.newURL = "" }
            Text(L("Carpeta per a totes (buit = Descàrregues):"))
                .foregroundStyle(.secondary)
                .padding(.leading, 12)
            TextField(L("Descàrregues"), text: $model.globalFolder)
                .textFieldStyle(.roundedBorder)
                .frame(width: 200)
            Button(L("Examinar…")) { model.browseGlobalFolder() }
        }
        .disabled(model.isBusy)
    }

    // MARK: - Llista

    private func bind<T>(_ id: Row.ID, _ kp: WritableKeyPath<Row, T>, _ fallback: T) -> Binding<T> {
        Binding(
            get: { model.rows.first(where: { $0.id == id })?[keyPath: kp] ?? fallback },
            set: { v in if let i = model.rows.firstIndex(where: { $0.id == id }) { model.rows[i][keyPath: kp] = v } }
        )
    }

    private func titleColor(_ t: String) -> Color {
        if t.hasPrefix("✖") { return .red }
        if t.hasPrefix("⏳") { return .secondary }
        return .primary
    }

    private var table: some View {
        Table(model.rows, selection: $ui.selection, sortOrder: $ui.sortOrder) {
            TableColumn(L("Títol"), value: \Row.title) { row in
                Text(row.title).lineLimit(1).help(row.title).foregroundStyle(titleColor(row.title))
            }
            .width(min: 120, ideal: 260)

            TableColumn(L("URL (una per fila)"), value: \Row.url) { row in
                TextField("", text: bind(row.id, \.url, ""))
                    .onSubmit { model.urlEdited(row.id) }
                    .disabled(model.isBusy)
            }
            .width(min: 160, ideal: 280)

            TableColumn(L("Vídeo"), value: \Row.videoKey) { row in
                Toggle("", isOn: bind(row.id, \.video, false)).labelsHidden().disabled(model.isBusy)
            }
            .width(50)

            TableColumn(L("Àudio (MP3)"), value: \Row.audioKey) { row in
                Toggle("", isOn: bind(row.id, \.audio, false)).labelsHidden().disabled(model.isBusy)
            }
            .width(80)

            TableColumn(L("Carpeta (opcional)"), value: \Row.folder) { row in
                TextField(L("Descàrregues"), text: bind(row.id, \.folder, ""))
                    .disabled(model.isBusy)
                    .help(L("Un nom crea una subcarpeta a Descàrregues. També pots posar una ruta completa (/Volumes/Disc/Vídeos)."))
            }
            .width(min: 100, ideal: 150)

            TableColumn(L("Estat"), value: \Row.status) { row in
                Text(row.status).lineLimit(1).help(row.status)
            }
            .width(min: 120, ideal: 240, max: 400)
        }
        .onChange(of: ui.sortOrder) { newValue in
            // No ordenem mai: només fem servir el clic a la capçalera de Vídeo/Àudio
            guard let kp = newValue.first?.keyPath else { return }
            if kp == \Row.videoKey as PartialKeyPath<Row> { model.toggleColumn(\.video) }
            else if kp == \Row.audioKey as PartialKeyPath<Row> { model.toggleColumn(\.audio) }
        }
        .onPasteCommand(of: [UTType.plainText]) { _ in
            if !model.isBusy { model.pasteFromClipboard() }
        }
        .contextMenu(forSelectionType: Row.ID.self) { ids in
            Button(L("Treure de la llista")) { model.remove(ids); ui.selection.subtract(ids) }
                .disabled(model.isBusy)
        }
    }

    // MARK: - Accions i registre

    private var statusColor: Color {
        switch model.setupState {
        case .ready: return model.statusText.hasPrefix("✔") ? .green : .primary
        case .failed: return .red
        case .checking: return .primary
        }
    }

    private var actionBar: some View {
        HStack(spacing: 8) {
            Button { model.startDownloads() } label: {
                Label(L("Descarregar"), systemImage: "arrow.down.circle.fill").font(.headline)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .keyboardShortcut(.return, modifiers: .command)
            .disabled(model.setupState != .ready || model.isBusy)

            Button(L("Cancel·lar")) { model.cancel() }.disabled(!model.isBusy)
            Button(L("Obrir carpeta")) { model.openFolder() }
            if model.setupState == .failed {
                Button(L("Tornar a comprovar dependències")) { model.startSetup(force: true) }
            }
            if model.setupState == .checking || model.isBusy {
                ProgressView().controlSize(.small).padding(.horizontal, 4)
            }
            Text(model.statusText).foregroundStyle(statusColor).lineLimit(1)
            Spacer()
        }
    }

    private var logView: some View {
        ScrollViewReader { proxy in
            ScrollView {
                Text(model.log)
                    .font(.system(size: 11, design: .monospaced))
                    .textSelection(.enabled)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(6)
                Color.clear.frame(height: 1).id("final")
            }
            .environment(\.layoutDirection, .leftToRight)   // rutes i ordres: sempre d'esquerra a dreta
            .frame(height: 150)
            .background(Color(nsColor: .textBackgroundColor))
            .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color(nsColor: .separatorColor)))
            .onChange(of: model.log) { _ in proxy.scrollTo("final", anchor: .bottom) }
        }
    }

    // MARK: - Peu

    private var footer: some View {
        HStack {
            Link(L("Codi font: %@", "github.com/losimo/CineOliva"), destination: AppInfo.githubURL)
            Spacer()
            if let u = model.update {
                Link("⬆ " + L("Versió nova %@: baixa-la", u.version), destination: u.url)
                    .fontWeight(.semibold)
                    .tint(.accentColor)
                Spacer()
            }
            Link("☕ " + L("T'és útil? Convida'm a un cafè"), destination: AppInfo.coffeeURL)
        }
        .font(.caption)
        .tint(.secondary)
    }
}
