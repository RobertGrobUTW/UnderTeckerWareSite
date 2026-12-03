// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "UnderTeckerWareSite",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(
            name: "SiteGenerator",
            path: "Sources/SiteGenerator"
        )
    ]
)
