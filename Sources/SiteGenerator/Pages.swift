// Inhalte aller Seiten. Texte hier ändern, dann den Generator erneut ausführen.
// Die deutschen Pfade entsprechen den alten URLs, damit bestehende Links weiter funktionieren.
// Die englischen Seiten liegen unter /en/.

/// App-Symbol aus Media.xcassets; main.swift kopiert die Bilder nach docs/images/.
func appIcon(_ name: String, alt: String) -> String {
    "<img class=\"app-icon\" src=\"/images/\(name).png\" alt=\"\(escape(alt))\" width=\"768\" height=\"768\">"
}

/// Englische Seiten verlinken ohne Länderkennung ("/de/"), damit der App Store
/// das Land des Besuchers wählt statt immer den deutschen Store zu zeigen.
func localizedAppStoreURL(_ url: String, language: Language) -> String {
    language == .en ? url.replacingOccurrences(of: "apps.apple.com/de/", with: "apps.apple.com/") : url
}

/// Kachel mit Symbol, Name und App-Store-Button für eine App.
func appTile(name: String, icon: String, appStoreURL: String, language: Language) -> String {
    let appStoreURL = localizedAppStoreURL(appStoreURL, language: language)
    let buttonLabel = language == .en ? "\(name) on the App Store" : "\(name) im App Store"
    let iconAlt = language == .en ? "\(name) app icon" : "App-Symbol von \(name)"
    return """
    <div class="app">
        <a href="\(escape(appStoreURL))">\(appIcon(icon, alt: iconAlt))</a>
        <h2>\(name)</h2>
        <p><a class="button" href="\(escape(appStoreURL))">\(buttonLabel)</a></p>
      </div>
    """
}

func appTiles(language: Language) -> String {
    """
    <div class="apps">
      \(appTile(name: "StuffProvider", icon: "stuffprovidericon", appStoreURL: Site.stuffProviderAppStoreURL, language: language))
      \(appTile(name: "StuffOrganizer", icon: "stufforganizericon", appStoreURL: Site.stuffOrganizerAppStoreURL, language: language))
    </div>
    """
}

// MARK: - Deutsch

let homePage = Page(
    path: "index.html",
    title: "Start",
    description: "UnderTeckerWare entwickelt Apps für iOS, macOS, tvOS und watchOS.",
    navKey: "home",
    language: .de,
    alternatePath: "en/index.html",
    content: """
    <section class="hero hero-logo">
      <img src="/images/utwLogoFlatNoBG.png" alt="Logo von \(Site.name)" width="600" height="425">
      <div>
        <h1>\(Site.name)</h1>
        <p class="lead">\(Site.tagline)</p>
      </div>
    </section>

    <section class="card feature">
      <a href="/stuff-provider/">\(appIcon("stuffprovidericon", alt: "App-Symbol von StuffProvider"))</a>
      <div>
        <h2>StuffProvider und StuffOrganizer</h2>
        <p>Unsere ersten Apps – jetzt im App Store verfügbar.</p>
        <p>Verleihen Sie Gegenstände Ihrer Organisation an Mitarbeitende oder Mitglieder
        und behalten Sie den Überblick, wer was wann zurückgeben muss.</p>
        <p><a class="button" href="/stuff-provider/">Mehr erfahren</a></p>
      </div>
    </section>

    <section id="kontakt">
      <h2>Kontakt</h2>
      <p>E-Mail: <a href="mailto:\(Site.email)">\(Site.email)</a></p>
    </section>
    """
)

let stuffProviderPage = Page(
    path: "stuff-provider/index.html",
    title: "StuffProvider",
    description: "StuffProvider und StuffOrganizer: Gegenstände einer Organisation ausgeben und zurücknehmen.",
    navKey: "stuff",
    language: .de,
    alternatePath: "en/stuff-provider/index.html",
    content: """
    <section class="hero">
      <h1>StuffProvider und StuffOrganizer</h1>
      <p class="lead">Gegenstände Ihrer Organisation verwalten</p>
    </section>

    <section>
      <p>Mit StuffProvider geben Sie Gegenstände für einige Tage an Mitarbeitende oder
      Mitglieder Ihrer Organisation aus und nehmen sie wieder zurück – zum Beispiel
      Bücher, Kameras oder Werkzeuge.</p>
      \(appTiles(language: .de))
      <p><a href="\(Site.manualPath)">Handbuch (PDF)</a></p>
    </section>
    """
)

let imprintPage = Page(
    path: "impressum/index.html",
    title: "Impressum",
    description: "Impressum von \(Site.name).",
    navKey: "imprint",
    language: .de,
    alternatePath: "en/imprint/index.html",
    content: """
    <h1>Impressum</h1>

    <h2>Angaben gemäß § 5 DDG</h2>
    <p>\(Site.owner)<br>
    \(Site.name)<br>
    \(Site.street)<br>
    \(Site.city)<br>
    \(Site.country)</p>

    <h2>Kontakt</h2>
    <p>Telefon: \(Site.phone)<br>
    E-Mail: <a href="mailto:\(Site.email)">\(Site.email)</a></p>

    <h2>Verantwortlich für den Inhalt nach § 18 Abs. 2 MStV</h2>
    <p>\(Site.owner), Anschrift wie oben</p>
    """
)

// WICHTIG: Abschnitt 2 (USA-Übermittlung, EU-US Data Privacy Framework) regelmäßig prüfen –
// siehe Hinweis ganz oben in README.md. Die englische Fassung muss gleich bleiben.
let privacyPage = Page(
    path: "datenschutzerklarung/index.html",
    title: "Datenschutzerklärung",
    description: "Datenschutzerklärung von \(Site.name).",
    navKey: "privacy",
    language: .de,
    alternatePath: "en/privacy/index.html",
    content: """
    <h1>Datenschutzerklärung</h1>

    <h2>1. Verantwortlicher</h2>
    <p>\(Site.owner), \(Site.street), \(Site.city)<br>
    E-Mail: <a href="mailto:\(Site.email)">\(Site.email)</a></p>

    <h2>2. Hosting über GitHub Pages</h2>
    <p>Diese Website wird über GitHub Pages bereitgestellt. Anbieter ist die GitHub, Inc.,
    88 Colin P. Kelly Jr. Street, San Francisco, CA 94107, USA. Beim Aufruf der Seiten
    verarbeitet GitHub technisch notwendige Daten, insbesondere Ihre IP-Adresse, um die
    Website auszuliefern und ihre Sicherheit zu gewährleisten. Rechtsgrundlage ist
    Art. 6 Abs. 1 lit. f DSGVO; unser berechtigtes Interesse liegt in einer sicheren und
    zuverlässigen Bereitstellung der Website. Dabei können Daten in die USA übermittelt werden.
    GitHub ist nach dem EU-US Data Privacy Framework zertifiziert; die Übermittlung stützt sich
    auf den Angemessenheitsbeschluss der Europäischen Kommission vom 10. Juli 2023
    (Art. 45 DSGVO). Einzelheiten finden Sie in der
    <a href="https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement">Datenschutzerklärung von GitHub</a>.</p>

    <h2>3. Keine Cookies, kein Tracking</h2>
    <p>Diese Website setzt keine Cookies, verwendet keine Analyse- oder Trackingdienste und
    lädt keine Inhalte von Drittanbietern nach.</p>

    <h2>4. Kontakt per E-Mail</h2>
    <p>Wenn Sie uns per E-Mail kontaktieren, verarbeiten wir Ihre Angaben zur Bearbeitung
    Ihrer Anfrage (Art. 6 Abs. 1 lit. b bzw. lit. f DSGVO) und löschen sie, sobald sie
    dafür nicht mehr erforderlich sind und keine gesetzlichen Aufbewahrungspflichten bestehen.</p>

    <h2>5. Unsere Apps</h2>
    <p>StuffProvider und StuffOrganizer speichern alle Daten ausschließlich lokal auf Ihren
    Geräten sowie – zur Synchronisierung zwischen Ihren Geräten – mittels Core Data und
    CloudKit in Ihrer privaten iCloud. Wir selbst erhalten keine dieser Daten und haben
    keinen Zugriff darauf. Für die Speicherung in iCloud gilt die
    <a href="https://www.apple.com/de/legal/privacy/">Datenschutzrichtlinie von Apple</a>.</p>
    <p>Sie können den lesenden und schreibenden Zugriff auf Ihre Daten über einen
    Freigabelink mit anderen Apple-Nutzerinnen und -Nutzern teilen. Diese erhalten dann
    über ihre eigene Apple-ID Zugriff auf die geteilten Daten. Ob, mit wem und wie lange
    Sie Daten teilen, entscheiden allein Sie; eine Freigabe können Sie jederzeit beenden.</p>
    <p>Bei Fragen erreichen Sie uns unter <a href="mailto:\(Site.email)">\(Site.email)</a>.</p>

    <h2>6. Ihre Rechte</h2>
    <p>Sie haben das Recht auf Auskunft, Berichtigung, Löschung, Einschränkung der
    Verarbeitung, Datenübertragbarkeit sowie Widerspruch gegen die Verarbeitung
    (Art. 15–21 DSGVO). Außerdem können Sie sich bei einer Datenschutz-Aufsichtsbehörde
    beschweren, zum Beispiel beim Landesbeauftragten für den Datenschutz und die
    Informationsfreiheit Baden-Württemberg.</p>
    """
)

let notFoundPage = Page(
    path: "404.html",
    title: "Seite nicht gefunden",
    description: "Diese Seite gibt es nicht.",
    navKey: "404",
    language: .de,
    alternatePath: nil,
    content: """
    <h1>Seite nicht gefunden</h1>
    <p>Die aufgerufene Seite gibt es nicht (mehr).</p>
    <p><a class="button" href="/">Zur Startseite</a></p>

    <h2 lang="en">Page not found</h2>
    <p lang="en">The page you requested does not exist (anymore).</p>
    <p lang="en"><a class="button" href="/en/">Go to the home page</a></p>
    """
)

// MARK: - English

let homePageEnglish = Page(
    path: "en/index.html",
    title: "Home",
    description: "UnderTeckerWare develops apps for iOS, macOS, tvOS and watchOS.",
    navKey: "home",
    language: .en,
    alternatePath: "index.html",
    content: """
    <section class="hero hero-logo">
      <img src="/images/utwLogoFlatNoBG.png" alt="\(Site.name) logo" width="600" height="425">
      <div>
        <h1>\(Site.name)</h1>
        <p class="lead">\(Site.taglineEnglish)</p>
      </div>
    </section>

    <section class="card feature">
      <a href="/en/stuff-provider/">\(appIcon("stuffprovidericon", alt: "StuffProvider app icon"))</a>
      <div>
        <h2>StuffProvider and StuffOrganizer</h2>
        <p>Our first apps – available now on the App Store.</p>
        <p>Lend your organization’s items to staff or members and always know
        who has to return what, and when.</p>
        <p><a class="button" href="/en/stuff-provider/">Learn more</a></p>
      </div>
    </section>

    <section id="contact">
      <h2>Contact</h2>
      <p>Email: <a href="mailto:\(Site.email)">\(Site.email)</a></p>
    </section>
    """
)

let stuffProviderPageEnglish = Page(
    path: "en/stuff-provider/index.html",
    title: "StuffProvider",
    description: "StuffProvider and StuffOrganizer: hand out and take back your organization’s items.",
    navKey: "stuff",
    language: .en,
    alternatePath: "stuff-provider/index.html",
    content: """
    <section class="hero">
      <h1>StuffProvider and StuffOrganizer</h1>
      <p class="lead">Manage your organization’s stuff</p>
    </section>

    <section>
      <p>With StuffProvider you hand out items to the staff or members of your
      organization for a few days and take them back again – for example books,
      cameras or tools.</p>
      \(appTiles(language: .en))
      <p><a href="\(Site.manualPath)">Manual (PDF)</a></p>
    </section>
    """
)

let imprintPageEnglish = Page(
    path: "en/imprint/index.html",
    title: "Legal notice",
    description: "Legal notice (Impressum) of \(Site.name).",
    navKey: "imprint",
    language: .en,
    alternatePath: "impressum/index.html",
    content: """
    <h1>Legal notice</h1>
    <p>This is a translation for convenience. The <a href="/impressum/">German version</a> is legally binding.</p>

    <h2>Information according to § 5 DDG</h2>
    <p>\(Site.owner)<br>
    \(Site.name)<br>
    \(Site.street)<br>
    \(Site.city)<br>
    Germany</p>

    <h2>Contact</h2>
    <p>Phone: \(Site.phone)<br>
    Email: <a href="mailto:\(Site.email)">\(Site.email)</a></p>

    <h2>Responsible for content according to § 18 (2) MStV</h2>
    <p>\(Site.owner), address as above</p>
    """
)

let privacyPageEnglish = Page(
    path: "en/privacy/index.html",
    title: "Privacy policy",
    description: "Privacy policy of \(Site.name).",
    navKey: "privacy",
    language: .en,
    alternatePath: "datenschutzerklarung/index.html",
    content: """
    <h1>Privacy policy</h1>
    <p>This is a translation for convenience. The <a href="/datenschutzerklarung/">German version</a> is legally binding.</p>

    <h2>1. Controller</h2>
    <p>\(Site.owner), \(Site.street), \(Site.city), Germany<br>
    Email: <a href="mailto:\(Site.email)">\(Site.email)</a></p>

    <h2>2. Hosting on GitHub Pages</h2>
    <p>This website is hosted on GitHub Pages, a service of GitHub, Inc.,
    88 Colin P. Kelly Jr. Street, San Francisco, CA 94107, USA. When you visit the pages,
    GitHub processes technically necessary data, in particular your IP address, in order to
    deliver the website and keep it secure. The legal basis is Art. 6 (1) (f) GDPR; our
    legitimate interest is the secure and reliable provision of the website. Data may be
    transferred to the USA in the process. GitHub is certified under the EU-U.S. Data Privacy
    Framework; the transfer is based on the European Commission’s adequacy decision of
    10 July 2023 (Art. 45 GDPR). For details, see
    <a href="https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement">GitHub’s privacy statement</a>.</p>

    <h2>3. No cookies, no tracking</h2>
    <p>This website does not set cookies, does not use analytics or tracking services and
    does not load content from third parties.</p>

    <h2>4. Contact by email</h2>
    <p>If you contact us by email, we process your details to handle your request
    (Art. 6 (1) (b) or (f) GDPR) and delete them as soon as they are no longer needed for
    this purpose and no statutory retention obligations apply.</p>

    <h2>5. Our apps</h2>
    <p>StuffProvider and StuffOrganizer store all data exclusively on your devices and –
    to synchronize it across your devices – in your private iCloud using Core Data and
    CloudKit. We do not receive any of this data and have no access to it. Storage in
    iCloud is subject to <a href="https://www.apple.com/legal/privacy/">Apple’s privacy policy</a>.</p>
    <p>You can share read and write access to your data with other Apple users via a share
    link. They then access the shared data with their own Apple Account. Whether, with whom
    and for how long you share data is entirely up to you; you can stop sharing at any time.</p>
    <p>If you have any questions, contact us at <a href="mailto:\(Site.email)">\(Site.email)</a>.</p>

    <h2>6. Your rights</h2>
    <p>You have the right of access, rectification, erasure, restriction of processing,
    data portability and to object to processing (Art. 15–21 GDPR). You also have the right
    to lodge a complaint with a data protection supervisory authority, for example the
    State Commissioner for Data Protection and Freedom of Information of Baden-Württemberg.</p>
    """
)

let allPages = [
    homePage, stuffProviderPage, imprintPage, privacyPage, notFoundPage,
    homePageEnglish, stuffProviderPageEnglish, imprintPageEnglish, privacyPageEnglish,
]
