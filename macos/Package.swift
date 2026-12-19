// swift-tools-version:5.9
// Descarregador de vídeos per a macOS (SwiftUI). Compila'l amb ./build-app.sh
import PackageDescription

let package = Package(
    name: "Descarregador",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(name: "Descarregador", path: "Sources/Descarregador")
    ]
)
