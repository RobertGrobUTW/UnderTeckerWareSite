import Foundation

enum Language: String {
    case de, en
}

// Eine Seite der Website.
struct Page {
    /// Pfad der Ausgabedatei relativ zu docs/, z. B. "impressum/index.html"
    let path: String
    let title: String
    let description: String
    /// Kennung für den hervorgehobenen Menüpunkt
    let navKey: String
    let language: Language
    /// Pfad derselben Seite in der anderen Sprache, z. B. "en/index.html".
    /// Bei nil führt der Sprachumschalter zur Startseite der anderen Sprache.
    let alternatePath: String?
    /// HTML-Inhalt des <main>-Bereichs
    let content: String
}

/// Maskiert Sonderzeichen für HTML-Text und -Attribute.
func escape(_ text: String) -> String {
    text.replacingOccurrences(of: "&", with: "&amp;")
        .replacingOccurrences(of: "<", with: "&lt;")
        .replacingOccurrences(of: ">", with: "&gt;")
        .replacingOccurrences(of: "\"", with: "&quot;")
}

/// "impressum/index.html" -> "impressum/", "index.html" -> ""
func canonicalPath(_ path: String) -> String {
    if path.hasSuffix("index.html") {
        return String(path.dropLast("index.html".count))
    }
    return path
}

func navLink(_ href: String, _ label: String, key: String, current: String) -> String {
    let attribute = key == current ? " aria-current=\"page\"" : ""
    return "<a href=\"\(href)\"\(attribute)>\(label)</a>"
}

/// Menü, Sprachumschalter und Fußzeile in der Sprache der Seite.
func navigation(for page: Page) -> (nav: String, footer: String) {
    let otherLanguage: Language = page.language == .de ? .en : .de
    let switchHref = page.alternatePath.map { "/\(canonicalPath($0))" } ?? (otherLanguage == .en ? "/en/" : "/")
    let switchLabel = otherLanguage == .en ? "English" : "Deutsch"
    let languageSwitch = "<a class=\"lang\" href=\"\(switchHref)\" lang=\"\(otherLanguage.rawValue)\" hreflang=\"\(otherLanguage.rawValue)\">\(switchLabel)</a>"

    switch page.language {
    case .de:
        return (
            nav: """
            \(navLink("/", "Start", key: "home", current: page.navKey))
                  \(navLink("/stuff-provider/", "StuffProvider", key: "stuff", current: page.navKey))
                  \(navLink("/retro-games/bertha/", "Retro Games", key: "retro", current: page.navKey))
                  \(navLink("/#kontakt", "Kontakt", key: "contact", current: page.navKey))
                  \(languageSwitch)
            """,
            footer: """
            <a href="/impressum/">Impressum</a>
                <a href="/datenschutzerklarung/">Datenschutz</a>
            """
        )
    case .en:
        return (
            nav: """
            \(navLink("/en/", "Home", key: "home", current: page.navKey))
                  \(navLink("/en/stuff-provider/", "StuffProvider", key: "stuff", current: page.navKey))
                  \(navLink("/en/retro-games/bertha/", "Retro Games", key: "retro", current: page.navKey))
                  \(navLink("/en/#contact", "Contact", key: "contact", current: page.navKey))
                  \(languageSwitch)
            """,
            footer: """
            <a href="/en/imprint/">Legal notice</a>
                <a href="/en/privacy/">Privacy</a>
            """
        )
    }
}

/// hreflang-Verweise, damit Suchmaschinen die Sprachversionen einander zuordnen.
func alternateLinks(for page: Page) -> String {
    guard let alternate = page.alternatePath else {
        return ""
    }
    let (dePath, enPath) = page.language == .de ? (page.path, alternate) : (alternate, page.path)
    return """
    <link rel="alternate" hreflang="de" href="https://\(Site.domain)/\(canonicalPath(dePath))">
    <link rel="alternate" hreflang="en" href="https://\(Site.domain)/\(canonicalPath(enPath))">

    """
}

/// Baut das vollständige HTML-Dokument für eine Seite.
func render(_ page: Page) -> String {
    let year = Calendar.current.component(.year, from: Date())
    let tagline = page.language == .en ? Site.taglineEnglish : Site.tagline
    let fullTitle = page.navKey == "home" ? "\(Site.name) – \(tagline)" : "\(page.title) – \(Site.name)"
    let homeHref = page.language == .en ? "/en/" : "/"
    let (nav, footer) = navigation(for: page)

    return """
    <!DOCTYPE html>
    <html lang="\(page.language.rawValue)">
    <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>\(escape(fullTitle))</title>
    <meta name="description" content="\(escape(page.description))">
    <link rel="canonical" href="https://\(Site.domain)/\(canonicalPath(page.path))">
    \(alternateLinks(for: page))<link rel="stylesheet" href="/style.css">
    </head>
    <body>
    <header class="site-header">
      <div class="wrap">
        <a class="logo" href="\(homeHref)">\(Site.name)</a>
        <nav>
          \(nav)
        </nav>
      </div>
    </header>
    <main class="wrap">
    \(page.content)
    </main>
    <footer class="site-footer">
      <div class="wrap">
        <span>© \(year) \(Site.name)</span>
        \(footer)
      </div>
    </footer>
    </body>
    </html>

    """
}
