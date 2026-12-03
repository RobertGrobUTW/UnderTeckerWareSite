import Foundation

// Erzeugt die Website im Ordner docs/ des Projekts.
// In Xcode: Scheme "SiteGenerator", Ziel "My Mac", dann Product > Run (Cmd+R).

let fileManager = FileManager.default

// Projektordner aus dem Pfad dieser Quelldatei ableiten:
// <Projekt>/Sources/SiteGenerator/main.swift
let projectRoot = URL(fileURLWithPath: #filePath)
    .deletingLastPathComponent()   // SiteGenerator
    .deletingLastPathComponent()   // Sources
    .deletingLastPathComponent()   // Projektordner

let outputDir = projectRoot.appendingPathComponent("docs")
let staticDir = projectRoot.appendingPathComponent("Static")
let mediaDir = projectRoot.appendingPathComponent("Media.xcassets")

/// Kopiert einen Ordner rekursiv und lässt .DS_Store-Dateien aus.
func copyContents(of source: URL, to destination: URL) throws {
    try fileManager.createDirectory(at: destination, withIntermediateDirectories: true)
    let items = try fileManager.contentsOfDirectory(at: source, includingPropertiesForKeys: [.isDirectoryKey])
    for item in items where item.lastPathComponent != ".DS_Store" {
        let target = destination.appendingPathComponent(item.lastPathComponent)
        let isDirectory = (try item.resourceValues(forKeys: [.isDirectoryKey])).isDirectory ?? false
        if isDirectory {
            try copyContents(of: item, to: target)
        } else {
            try fileManager.copyItem(at: item, to: target)
        }
    }
}

print("Projektordner: \(projectRoot.path)")

// 1. Alten Ausgabeordner entfernen und neu anlegen
if fileManager.fileExists(atPath: outputDir.path) {
    try fileManager.removeItem(at: outputDir)
}
try fileManager.createDirectory(at: outputDir, withIntermediateDirectories: true)

// 2. Statische Dateien kopieren (style.css, CNAME, .nojekyll, downloads/)
try copyContents(of: staticDir, to: outputDir)

// 3. Bilder aus Media.xcassets nach docs/images/ kopieren
// Das Bild aus <name>.imageset ist unter /images/<name>.png (bzw. .jpg) erreichbar –
// unabhängig davon, wie die Datei innerhalb der Imageset heißt.
let imagesDir = outputDir.appendingPathComponent("images")
try fileManager.createDirectory(at: imagesDir, withIntermediateDirectories: true)
for imageSet in try fileManager.contentsOfDirectory(at: mediaDir, includingPropertiesForKeys: nil)
where imageSet.pathExtension == "imageset" {
    let name = imageSet.deletingPathExtension().lastPathComponent
    for image in try fileManager.contentsOfDirectory(at: imageSet, includingPropertiesForKeys: nil)
    where ["png", "jpg", "jpeg"].contains(image.pathExtension.lowercased()) {
        let fileName = "\(name).\(image.pathExtension.lowercased())"
        try fileManager.copyItem(at: image, to: imagesDir.appendingPathComponent(fileName))
        print("  kopiert: docs/images/\(fileName)")
    }
}

// 4. Seiten erzeugen
var warnings: [String] = []
for page in allPages {
    let fileURL = outputDir.appendingPathComponent(page.path)
    try fileManager.createDirectory(at: fileURL.deletingLastPathComponent(), withIntermediateDirectories: true)
    let html = render(page)
    try html.write(to: fileURL, atomically: true, encoding: .utf8)
    print("  erstellt: docs/\(page.path)")
    if html.contains("TODO") {
        warnings.append("docs/\(page.path) enthält noch einen TODO-Hinweis (siehe Pages.swift).")
    }
}

// 5. Prüfung: Jeder interne Link (href="/..." oder src="/...") muss auf eine erzeugte Datei zeigen.
// Erkennt z. B. ein fehlendes Handbuch-PDF oder ein fehlendes Bild.
let localLink = #/(?:href|src)="(/[^"#?]*)/#
for page in allPages {
    let html = render(page)
    for match in html.matches(of: localLink) {
        var target = String(match.1)
        if target.hasSuffix("/") {
            target += "index.html"
        }
        let fileURL = outputDir.appendingPathComponent(String(target.dropFirst()))
        if !fileManager.fileExists(atPath: fileURL.path) {
            warnings.append("docs/\(page.path) verweist auf \(match.1), die Datei fehlt.")
        }
    }
}

print("\nFertig: \(allPages.count) Seiten in \(outputDir.path)")
if !warnings.isEmpty {
    print("\nHinweise:")
    for warning in warnings {
        print("  - \(warning)")
    }
}
