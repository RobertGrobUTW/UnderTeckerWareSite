// Inhalte aller Seiten. Texte hier ändern, dann den Generator erneut ausführen.
// Die deutschen Pfade entsprechen den alten URLs, damit bestehende Links weiter funktionieren.
// Die englischen Seiten liegen unter /en/.

/// App-Symbol aus Media.xcassets; main.swift kopiert die Bilder nach docs/images/.
/// `size` ist die Pixelgröße der Datei (BERTHA!s Symbol hat 256 statt 768).
func appIcon(_ name: String, alt: String, size: Int = 768) -> String {
    "<img class=\"app-icon\" src=\"/images/\(name).png\" alt=\"\(escape(alt))\" width=\"\(size)\" height=\"\(size)\">"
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
      <img src="/images/utw-logo.png" alt="Logo von \(Site.name)" width="1024" height="1024">
      <div>
        <h1>\(Site.name)</h1>
        <p class="lead">\(Site.tagline)</p>
        <p>Benannt nach Kirchheim unter Teck, meiner Heimatstadt unterhalb der Burg Teck – und ja,
        solche Wortspiele mag ich: „Undertaker“ ist das englische Wort für Bestatter.</p>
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

    <section class="card feature">
      <a href="/retro-games/bertha/">\(appIcon("berthaicon", alt: "App-Symbol von BERTHA!", size: 256))</a>
      <div>
        <h2>BERTHA! On-You-Go</h2>
        <p>Unser erstes Spiel – \(Site.berthaAppStoreURL == nil ? "demnächst im App Store" : "jetzt im App Store").</p>
        <p>Eine leuchtende Vektor-Arcade-Hommage an Bertha Benz, die 1888 mit dem ersten Auto
        die erste Fernfahrt der Geschichte unternahm. Für iPhone, iPad, Mac, Apple TV und Apple Watch.</p>
        <p><a class="button" href="/retro-games/bertha/">Mehr erfahren</a></p>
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
    description: "StuffProvider und StuffOrganizer: Gegenstände einer Organisation verleihen und wissen, wer was hat – seit wann und bis wann.",
    navKey: "stuff",
    language: .de,
    alternatePath: "en/stuff-provider/index.html",
    content: """
    <section class="hero hero-logo">
      \(appIcon("stuffprovidericon", alt: "App-Symbol von StuffProvider"))
      <div>
        <h1>StuffProvider und StuffOrganizer</h1>
        <p class="lead">Wer hat welches Gerät – seit wann und bis wann?</p>
        <div class="buttons">
          \(gameStoreButton(name: "StuffProvider", appStoreURL: Site.stuffProviderAppStoreURL, language: .de))
          \(gameStoreButton(name: "StuffOrganizer", appStoreURL: Site.stuffOrganizerAppStoreURL, language: .de))
        </div>
      </div>
    </section>

    <section>
      <p>Verleihen Sie die Dinge Ihrer Organisation an ihre Leute – und wissen Sie jederzeit, wer was hat,
      seit wann und bis wann. Für Musikschulen, Schulen, Bibliotheken, Vereine, Firmen und Werkstätten:
      für alle, die ihre Verleihliste heute auf Papier oder in einer Tabelle führen.</p>
      <p>Zwei Apps arbeiten zusammen: <strong>StuffOrganizer</strong> auf dem Mac verwaltet den Bestand und
      die Personen, <strong>StuffProvider</strong> auf iPhone und iPad gibt aus und nimmt zurück – per QR-Code
      oder aus Listen. Die Daten liegen in Ihrer privaten iCloud; ein Server oder ein Konto bei uns ist nicht nötig.</p>
      <div class="shots">
        \(screenshot("sp-overview-de", width: 1400, height: 693, caption: "Auf dem Mac einrichten, mit iPhone und iPad ausgeben"))
      </div>
    </section>

    <section>
      <h2>Auf dem Mac: StuffOrganizer</h2>
      <ul>
        <li>Gegenstände mit Kategorien und Zuständen (z. B. „in Reparatur“ oder „verloren“), Personen mit Gruppen</li>
        <li>Eigene Benennungen: aus „Objekt“ wird „Instrument“, aus „Person“ wird „Mitglied“</li>
        <li>QR-Etiketten in einstellbarer Größe drucken oder als PDF exportieren</li>
        <li>Listen mit Numbers und Excel austauschen: kopieren, einsetzen, als CSV exportieren und importieren</li>
        <li>Backups als Datei und automatisch; mehrere Organisationen in einer App</li>
        <li>Kolleginnen und Kollegen einladen, mit ihrem eigenen Apple Account</li>
      </ul>
      <div class="shots">
        \(screenshot("sp-labels-de", width: 1400, height: 875, caption: "StuffOrganizer: QR-Etiketten für die Instrumente"))
      </div>
    </section>

    <section>
      <h2>Auf iPhone und iPad: StuffProvider</h2>
      <ul>
        <li>Gegenstände und Person scannen oder in Listen wählen, Zeitraum einstellen, ausgeben</li>
        <li>Mehrere Gegenstände in einer Ausgabe</li>
        <li>Zurücknehmen und verlängern, auch einzelne Gegenstände einer Ausleihe</li>
        <li>Gegenstände für einen späteren Zeitraum reservieren, damit sie dann nicht anderweitig verliehen werden</li>
        <li>Sehen, was gerade verliehen und was überfällig ist</li>
      </ul>
      <div class="shots">
        \(screenshot("sp-handout-de", width: 598, height: 1300, caption: "Ausgabe: zwei Instrumente für 90 Tage", phone: true))
        \(screenshot("sp-takeback-de", width: 598, height: 1300, caption: "Rücknahme: die laufenden Ausleihen", phone: true))
      </div>
    </section>

    <section>
      <h2>Kostenlos und Abos</h2>
      <p>Beide Apps sind kostenlos. Mit allen Funktionen verwalten Sie bis zu 20 Gegenstände und 20 Personen,
      gezählt über alle Organisationen, die Ihnen gehören.</p>
      <p>Für größere Organisationen gibt es in StuffOrganizer monatliche Abos für bis zu 50, 100, 500 oder
      1000 Gegenstände und Personen. Das Abo gilt für alle Ihre Organisationen und für alle Kolleginnen und
      Kollegen, die Sie einladen; sie brauchen kein eigenes. Die Preise zeigt der App Store in Ihrer Währung.</p>
    </section>

    <section id="hilfe">
      <h2>Hilfe</h2>
      <details>
        <summary>Wie fange ich an?</summary>
        <p>Installieren Sie StuffOrganizer auf dem Mac und StuffProvider auf iPhone oder iPad, alle mit
        demselben Apple Account und mit eingeschaltetem iCloud. Beim ersten Start legen die Apps eine
        Beispiel-Organisation an, mit der Sie alles ausprobieren können. Ihre eigene Organisation legen Sie in
        StuffOrganizer unter Ablage › „Neue Organisation …“ an. Gegenstände und Personen fügen Sie mit + hinzu
        oder übernehmen sie aus Numbers oder Excel; dann drucken Sie die QR-Etiketten und geben mit StuffProvider aus.</p>
      </details>
      <details>
        <summary>Wie lade ich eine Kollegin oder einen Kollegen ein?</summary>
        <p>Für Ihre eigenen Geräte mit demselben Apple Account ist keine Einladung nötig. Für andere Apple Accounts:
        StuffOrganizer › Einstellungen › „Datenzugang“.</p>
        <ol>
          <li>Mit + hinzufügen: ein Name für Ihre Liste, die E-Mail-Adresse ihres Apple Accounts und eine Berechtigung.</li>
          <li>Auswählen und „Zugang erlauben“ klicken; iCloud braucht dafür einen Moment.</li>
          <li>„Einladen zu ‚…‘ …“ klicken und den Link per Mail, Nachrichten oder auf anderem Weg senden.</li>
          <li>Die Kollegin öffnet den Link auf ihrem iPhone, iPad oder Mac und nimmt die Einladung an.</li>
        </ol>
        <p>„Minimal“ erlaubt das Ausgeben und Zurücknehmen; „Nur Gegenstände“, „Nur Personen“ und „Gegenstände
        und Personen“ erlauben zusätzlich das Bearbeiten in StuffOrganizer auf dem eigenen Mac. Mit „Datenzugang
        entziehen“ beenden Sie den Zugang jederzeit.</p>
      </details>
      <details>
        <summary>Was steht in den QR-Codes der Etiketten?</summary>
        <p>Nur die ID des Gegenstands oder der Person: ein zufälliger Code (eine UUID), den die App beim Anlegen
        vergibt. Namen, Adressen oder andere persönliche Daten stehen nicht darin. Wer ein Etikett mit einer
        anderen App scannt, sieht nur diesen Code. Die Etiketten drucken Sie in StuffOrganizer unter Ablage ›
        „Druck &amp; Export …-Etiketten“; Größe, Schrift und Seitenformat lassen sich einstellen.</p>
      </details>
      <details>
        <summary>Wie übernehme ich meine Liste aus Excel oder Numbers?</summary>
        <p>Kopieren Sie die Zeilen samt Kopfzeile und setzen Sie sie in StuffOrganizer mit Bearbeiten › Einsetzen
        (⌘V) ein, oder importieren Sie eine CSV-Datei unter Ablage › „Importiere …-Daten“. Die Spalten werden an
        der Kopfzeile erkannt, z. B. „Name“, „Kategorie“, „Zustand“ oder „Vorname“, „Nachname“, „Gruppe“.</p>
        <p>Probieren Sie es zuerst mit wenigen Zeilen und prüfen Sie das Ergebnis. Einsetzen lässt sich
        widerrufen, ein Import nicht: Sichern Sie vor einem größeren Import ein Backup. Was die Spalte „id“
        bewirkt, erklärt das Handbuch (Abschnitt 5).</p>
      </details>
      <details>
        <summary>Was passiert, wenn die Grenze erreicht ist?</summary>
        <p>Dann lassen sich keine weiteren Gegenstände oder Personen hinzufügen; Ausgeben und Zurücknehmen gehen
        weiter. Erst wenn die Grenze überschritten ist, etwa nach dem Ende eines Abos, sind keine Ausgaben mehr
        möglich, und StuffOrganizer zeigt einen Hinweis. Entfernen Sie dann Gegenstände oder Personen, oder
        schließen Sie ein Abo ab.</p>
      </details>
      <details>
        <summary>Wie sichere ich meine Daten?</summary>
        <p>iCloud gleicht die Daten zwischen Ihren Geräten ab. Zusätzlich sichert StuffOrganizer die aktuelle
        Organisation unter Ablage › „Sichere in Backupdatei …“ in eine Datei, und legt automatisch Backups an
        (die letzten zehn je Organisation). Zurück holen Sie sie mit „Überschreibe aus Backup …“ oder als neue
        Organisation mit „Neue Organisation …“.</p>
      </details>
      <details>
        <summary>Wie lösche ich eine Organisation?</summary>
        <p>In StuffOrganizer unter Ablage › „Lösche Organisation …“. Die Organisation wird aus iCloud gelöscht,
        auf allen Geräten und für alle Eingeladenen. Das lässt sich nicht rückgängig machen; sichern Sie vorher
        ein Backup.</p>
      </details>
      <details>
        <summary>Auf einem neuen Gerät fehlen meine Organisationen</summary>
        <p>Melden Sie sich mit demselben Apple Account bei iCloud an und bleiben Sie online. Beim ersten Start
        wartet die App, bis Ihre Organisationen aus iCloud geladen sind, und zeigt, wie viele noch fehlen. Das
        dauert manchmal einige Minuten.</p>
      </details>
      <p>Alles Weitere steht im <a href="\(Site.manualPath)">Handbuch (PDF, englisch)</a>. Noch eine Frage oder
      einen Fehler gefunden? Schreiben Sie uns an <a href="mailto:\(Site.email)">\(Site.email)</a>, am besten
      mit Gerät und Systemversion.</p>
    </section>

    <section>
      <h2>Datenschutz</h2>
      <p>Alle Daten liegen in Ihrer privaten iCloud; wir erhalten keine davon. Einzelheiten stehen in unserer
      <a href="/datenschutzerklarung/">Datenschutzerklärung</a> (Abschnitt 5).</p>
    </section>

    <p class="footnote">Die Apps wurden mit Unterstützung von Claude (Anthropic) getestet.</p>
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
    <p><strong>Retro Gaming Series (BERTHA! On-You-Go, OTTO! High-You-Fly)</strong><br>
    Die Spiele erheben keine personenbezogenen Daten. Es gibt keine Werbung, kein Tracking,
    keine Analyse und kein Konto.</p>
    <ul>
      <li><strong>Highscores und Einstellungen</strong> speichern die Spiele auf Ihrem Gerät und
      gleichen die Highscores (Initialen, Punkte, Etappe, Gerätetyp) über CloudKit in Ihrer
      privaten iCloud ab. Wir selbst erhalten diese Daten nicht und haben keinen Zugriff darauf.</li>
      <li><strong>Game Center:</strong> Wenn Sie bei Game Center angemeldet sind, übermittelt das
      Spiel Ihre Punktzahl und Ihre Erfolge an Apples Game Center. Bestenlisten zeigen anderen
      Spielern Ihren Game-Center-Spitznamen und Ihre Punkte. Dafür gilt die
      <a href="https://www.apple.com/de/legal/privacy/">Datenschutzrichtlinie von Apple</a>.
      Game Center lässt sich in den Einstellungen Ihres Geräts abschalten.</li>
      <li><strong>Absturzberichte:</strong> Wenn Sie in den Einstellungen Ihres Geräts zugestimmt
      haben, Analysedaten mit App-Entwicklern zu teilen, stellt Apple uns anonyme Absturzberichte
      und Nutzungsstatistiken bereit.</li>
      <li><strong>TestFlight:</strong> Als Tester sehen wir Ihren Namen und Ihre E-Mail-Adresse aus
      der Einladung sowie das Feedback und die Absturzberichte, die Sie über TestFlight senden.</li>
    </ul>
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
      <img src="/images/utw-logo.png" alt="\(Site.name) logo" width="1024" height="1024">
      <div>
        <h1>\(Site.name)</h1>
        <p class="lead">\(Site.taglineEnglish)</p>
        <p>Named after Kirchheim unter Teck, my hometown below Teck Castle, and yes, the pun is intended.</p>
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

    <section class="card feature">
      <a href="/en/retro-games/bertha/">\(appIcon("berthaicon", alt: "BERTHA! app icon", size: 256))</a>
      <div>
        <h2>BERTHA! On-You-Go</h2>
        <p>Our first game – \(Site.berthaAppStoreURL == nil ? "coming soon to the App Store" : "available now on the App Store").</p>
        <p>A glowing vector arcade homage to Bertha Benz, who took the first car on the first
        long-distance journey in 1888. For iPhone, iPad, Mac, Apple TV and Apple Watch.</p>
        <p><a class="button" href="/en/retro-games/bertha/">Learn more</a></p>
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
    description: "StuffProvider and StuffOrganizer: lend your organization’s things and always know who has what, since when and until when.",
    navKey: "stuff",
    language: .en,
    alternatePath: "stuff-provider/index.html",
    content: """
    <section class="hero hero-logo">
      \(appIcon("stuffprovidericon", alt: "StuffProvider app icon"))
      <div>
        <h1>StuffProvider and StuffOrganizer</h1>
        <p class="lead">Track who has which equipment – since when and until when</p>
        <div class="buttons">
          \(gameStoreButton(name: "StuffProvider", appStoreURL: Site.stuffProviderAppStoreURL, language: .en))
          \(gameStoreButton(name: "StuffOrganizer", appStoreURL: Site.stuffOrganizerAppStoreURL, language: .en))
        </div>
      </div>
    </section>

    <section>
      <p>Lend your organization’s things to its people – and always know who has what, since when and
      until when. For music schools, schools, libraries, clubs, companies and workshops: for anyone who keeps
      a lending list on paper or in a spreadsheet today.</p>
      <p>Two apps work together: <strong>StuffOrganizer</strong> on the Mac keeps the inventory and the persons,
      <strong>StuffProvider</strong> on iPhone and iPad hands out and takes back – by QR code or from lists.
      The data is kept in your private iCloud; no server and no account with us is needed.</p>
      <div class="shots">
        \(screenshot("sp-overview-en", width: 1400, height: 693, caption: "Set up on the Mac, hand out on iPhone and iPad"))
      </div>
    </section>

    <section>
      <h2>On the Mac: StuffOrganizer</h2>
      <ul>
        <li>Items with categories and conditions (e.g. “in repair” or “lost”), persons with groups</li>
        <li>Your own words: “object” becomes “instrument”, “person” becomes “member”</li>
        <li>QR labels in an adjustable size, printed or exported as a PDF</li>
        <li>Exchange lists with Numbers and Excel: copy, paste, export and import as CSV</li>
        <li>Backups to a file and automatic backups; several organizations in one app</li>
        <li>Invite colleagues, with their own Apple Account</li>
      </ul>
      <div class="shots">
        \(screenshot("sp-labels-en", width: 1400, height: 875, caption: "StuffOrganizer: QR labels for the instruments"))
      </div>
    </section>

    <section>
      <h2>On iPhone and iPad: StuffProvider</h2>
      <ul>
        <li>Scan the items and the person, or choose them in lists, set the period, hand out</li>
        <li>Several items in one handout</li>
        <li>Take back and extend, also single items of a loan</li>
        <li>Reserve items for a later period, so that they aren’t lent out then</li>
        <li>See what is lent out right now, and what is overdue</li>
      </ul>
      <div class="shots">
        \(screenshot("sp-handout-en", width: 598, height: 1300, caption: "Handout: two instruments for 90 days", phone: true))
        \(screenshot("sp-takeback-en", width: 598, height: 1300, caption: "Takeback: the current loans", phone: true))
      </div>
    </section>

    <section>
      <h2>Free and subscriptions</h2>
      <p>Both apps are free. With all functions you manage up to 20 items and 20 persons, counted over all
      organizations you own.</p>
      <p>Larger organizations subscribe monthly in StuffOrganizer for up to 50, 100, 500 or 1000 items and
      persons. The subscription covers all your organizations and all colleagues you invite; they don’t need
      one of their own. The App Store shows the prices in your currency.</p>
    </section>

    <section id="help">
      <h2>Help</h2>
      <details>
        <summary>How do I start?</summary>
        <p>Install StuffOrganizer on the Mac and StuffProvider on iPhone or iPad, all with the same Apple Account
        and with iCloud turned on. On the first launch, the apps create a sample organization to try everything
        out. Create your own organization in StuffOrganizer with File › “New Organization …”. Add items and
        persons with +, or bring them from Numbers or Excel; then print the QR labels and hand out with StuffProvider.</p>
      </details>
      <details>
        <summary>How do I invite a colleague?</summary>
        <p>Your own devices with the same Apple Account need no invitation. For other Apple Accounts:
        StuffOrganizer › Settings › “Data Access”.</p>
        <ol>
          <li>Add the colleague with +: a name for your list, the email address of their Apple Account, and a permission.</li>
          <li>Select them and click “grant access”; iCloud needs a moment for it.</li>
          <li>Click “Invite to ‘…’ …” and send the link by Mail, Messages or any other way.</li>
          <li>Your colleague opens the link on their iPhone, iPad or Mac and accepts the invitation.</li>
        </ol>
        <p>“Minimal” allows handing out and taking back; “Only stuff”, “Only persons” and “Stuff and persons”
        also allow editing in StuffOrganizer on their own Mac. “revoke access” ends the access at any time.</p>
      </details>
      <details>
        <summary>What is in the QR codes of the labels?</summary>
        <p>Only the ID of the item or person: a random code (a UUID) that the app gives it when it is created.
        No names, addresses or other personal data. Someone who scans a label with another app sees just this
        code. Print the labels in StuffOrganizer with File › “Print &amp; Export …-Labels”; size, font and page
        format can be set.</p>
      </details>
      <details>
        <summary>How do I bring my list from Excel or Numbers?</summary>
        <p>Copy the rows with their header row and paste them into StuffOrganizer with Edit › Paste (⌘V), or
        import a CSV file with File › “Import …-Data”. The columns are recognized by the header row, e.g.
        “Name”, “Category”, “Condition” or “First Name”, “Last Name”, “Group”.</p>
        <p>Try a few rows first and check the result. A paste can be undone, an import can’t: save a backup
        before a larger import. The manual (section 5) explains what the “id” column does.</p>
      </details>
      <details>
        <summary>What happens at the limit?</summary>
        <p>No further items or persons can be added; handing out and taking back go on. Only when the limit is
        exceeded, e.g. after a subscription ended, handouts stop and StuffOrganizer shows a warning. Then remove
        items or persons, or subscribe.</p>
      </details>
      <details>
        <summary>How do I back up my data?</summary>
        <p>iCloud syncs the data between your devices. In addition, StuffOrganizer saves the current
        organization into a file with File › “Save to Backup …”, and makes automatic backups (the last ten per
        organization). Restore them with “Override from Backup …”, or as a new organization with
        “New Organization …”.</p>
      </details>
      <details>
        <summary>How do I delete an organization?</summary>
        <p>In StuffOrganizer with File › “Delete Organization …”. The organization is deleted from iCloud, on all
        devices and for everyone invited. This can’t be undone; save a backup first.</p>
      </details>
      <details>
        <summary>My organizations are missing on a new device</summary>
        <p>Sign in to iCloud with the same Apple Account and stay online. On the first launch the app waits until
        your organizations have arrived from iCloud and shows how many are still loading. This can take a few
        minutes.</p>
      </details>
      <p>Everything else is in the <a href="\(Site.manualPath)">manual (PDF)</a>. Another question, or found a
      bug? Write to <a href="mailto:\(Site.email)">\(Site.email)</a>, ideally with your device and its system
      version.</p>
    </section>

    <section>
      <h2>Privacy</h2>
      <p>All data is kept in your private iCloud; we receive none of it. The details are in our
      <a href="/en/privacy/">privacy policy</a> (section 5).</p>
    </section>

    <p class="footnote">The apps have been tested with the assistance of Claude (Anthropic).</p>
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
    <p><strong>Retro Gaming Series (BERTHA! On-You-Go, OTTO! High-You-Fly)</strong><br>
    The games collect no personal data. There are no ads, no tracking, no analytics and
    no account.</p>
    <ul>
      <li><strong>Highscores and settings</strong> are stored on your device, and the highscores
      (initials, score, stage, device type) are synced through CloudKit in your private iCloud.
      We don’t receive this data and have no access to it.</li>
      <li><strong>Game Center:</strong> if you are signed in to Game Center, the game sends your
      score and achievements to Apple’s Game Center. Leaderboards show your Game Center nickname
      and score to other players. <a href="https://www.apple.com/legal/privacy/">Apple’s privacy
      policy</a> applies. You can turn Game Center off in your device’s settings.</li>
      <li><strong>Crash reports:</strong> if you have agreed in your device’s settings to share
      analytics with app developers, Apple provides us with anonymous crash reports and usage
      statistics.</li>
      <li><strong>TestFlight:</strong> as a tester, we see your name and email address from the
      invitation, and the feedback and crash reports you send through TestFlight.</li>
    </ul>
    <p>If you have any questions, contact us at <a href="mailto:\(Site.email)">\(Site.email)</a>.</p>

    <h2>6. Your rights</h2>
    <p>You have the right of access, rectification, erasure, restriction of processing,
    data portability and to object to processing (Art. 15–21 GDPR). You also have the right
    to lodge a complaint with a data protection supervisory authority, for example the
    State Commissioner for Data Protection and Freedom of Information of Baden-Württemberg.</p>
    """
)

// MARK: - Retro Games

/// App-Store-Button eines Spiels, oder "Demnächst im App Store", solange es noch nicht erschienen ist.
func gameStoreButton(name: String, appStoreURL: String?, language: Language) -> String {
    guard let appStoreURL else {
        return "<p class=\"coming-soon\">\(language == .en ? "Coming soon to the App Store" : "Demnächst im App Store")</p>"
    }
    let url = localizedAppStoreURL(appStoreURL, language: language)
    let label = language == .en ? "\(name) on the App Store" : "\(name) im App Store"
    return "<p><a class=\"button\" href=\"\(escape(url))\">\(label)</a></p>"
}

/// Bildschirmfoto mit Bildunterschrift (JPEG aus Media.xcassets, ohne eingebrannte Unterschrift).
func screenshot(_ name: String, width: Int, height: Int, caption: String, watch: Bool = false, phone: Bool = false) -> String {
    """
    <figure class="shot\(watch ? " shot-watch" : "")\(phone ? " shot-phone" : "")">
          <img src="/images/\(name).jpg" alt="\(escape(caption))" width="\(width)" height="\(height)" loading="lazy">
          <figcaption>\(escape(caption))</figcaption>
        </figure>
    """
}

let berthaPage = Page(
    path: "retro-games/bertha/index.html",
    title: "BERTHA! On-You-Go",
    description: "BERTHA! On-You-Go: eine leuchtende Vektor-Arcade-Hommage an Bertha Benz für iPhone, iPad, Mac, Apple TV und Apple Watch.",
    navKey: "retro",
    language: .de,
    alternatePath: "en/retro-games/bertha/index.html",
    content: """
    <section class="hero hero-logo">
      \(appIcon("berthaicon", alt: "App-Symbol von BERTHA!", size: 256))
      <div>
        <h1>BERTHA! On-You-Go</h1>
        <p class="lead">Retro arcade drive of 1888</p>
        \(gameStoreButton(name: "BERTHA!", appStoreURL: Site.berthaAppStoreURL, language: .de))
      </div>
    </section>

    <section>
      <p>Fahr das erste Auto durch ein Labyrinth aus Benzin und entgegenkommenden Kutschen.
      Mit Bertha Benz’ Dreirad-Motorwagen fährst du durch fünf Spuren, sammelst jeden Tropfen
      Benzin und weichst den Pferdekutschen aus, die dir entgegenkommen. Wechsle an den Durchfahrten die Spur,
      gib Gas, brems ab und behalte die Nerven: Auch die Kutschen wechseln die Spur.</p>
      <p>Jede Etappe ist ein Ort ihrer Route, von Mannheim nach Pforzheim und zurück. Tank in der
      Wieslocher Apotheke, achte auf Schlagbäume und Schlamm, und entkomme einer Kutsche im
      allerletzten Moment: Deinen REAL NEAR MISS siehst du noch einmal in Zeitlupe.</p>
      <div class="shots">
        \(screenshot("bertha-iphone", width: 1400, height: 644, caption: "iPhone: Benzin sammeln, Kutschen ausweichen"))
        \(screenshot("bertha-mac", width: 1400, height: 875, caption: "Mac: dein knappstes Entkommen in Zeitlupe"))
        \(screenshot("bertha-tv", width: 1400, height: 788, caption: "Apple TV: Etappe 5, Pforzheim"))
        \(screenshot("bertha-watch", width: 422, height: 514, caption: "Apple Watch: neuer Highscore", watch: true))
      </div>
    </section>

    <section>
      <h2>Zu Ehren von Bertha Benz</h2>
      <p>Im August 1888 fuhr Bertha Benz (1849–1944) mit dem ersten Auto die erste Fernfahrt der
      Geschichte: 106 km von Mannheim nach Pforzheim. Unterwegs kaufte sie Benzin in einer Apotheke
      und reparierte den Wagen selbst.</p>
      <p>BERTHA! ist das erste Spiel der Retro Gaming Series von \(Site.name): Vektor-Arcade-Spiele
      zu Ehren von Pionierinnen und Pionieren.</p>
    </section>

    <section>
      <h2>Auf jedem Gerät</h2>
      <ul>
        <li>iPhone, iPad, Mac, Apple TV und Apple Watch – ein Kauf für alle Geräte</li>
        <li>Gamecontroller an iPhone, iPad, Mac und Apple TV, für linke wie rechte Hand</li>
        <li>Hot Seat für bis zu 4 Spieler an einem Gerät</li>
        <li>Highscores über iCloud auf allen deinen Geräten, Game Center mit Bestenlisten und Erfolgen</li>
        <li>Keine Werbung, keine In-App-Käufe, kein Tracking, kein Konto</li>
      </ul>
    </section>

    <section id="hilfe">
      <h2>Hilfe</h2>
      <details>
        <summary>Wie spiele ich?</summary>
        <p>Spurwechsel passieren an der nächsten Durchfahrt in der Wand; vorher kannst du sie schon
        anfordern.</p>
        <ul>
          <li><strong>iPhone und iPad:</strong> IN und OUT wechseln die Spur zur Mitte bzw. nach außen,
          SLOW und FAST ändern das Tempo. Oder du neigst das Gerät (abschaltbar in den Einstellungen,
          „Tilt Control“). Tippen aufs Spielfeld pausiert, Doppeltippen beendet das Spiel.</li>
          <li><strong>Mac:</strong> Pfeiltasten oder WASD; Return oder Leertaste startet, P oder Esc
          pausiert, Q beendet ein pausiertes Spiel.</li>
          <li><strong>Apple TV:</strong> Auf der Touch-Fläche der Siri Remote wischen, Klicken startet,
          Play/Pause pausiert.</li>
          <li><strong>Apple Watch:</strong> Oben und unten tippen ändert das Tempo, links und rechts die
          Spur; Neigen und die Digital Crown gehen auch. Doppelt in die Mitte tippen pausiert.
          Ein langer Druck auf dem Startbildschirm öffnet die Einstellungen.</li>
          <li><strong>Gamecontroller:</strong> Steuerkreuz oder Stick; die vier Tasten rechts sind ein
          zweites Steuerkreuz.</li>
        </ul>
      </details>
      <details>
        <summary>Meine Highscores fehlen auf einem anderen Gerät</summary>
        <p>Die Highscores gleichen sich über iCloud ab. Melde dich auf allen Geräten mit demselben
        Apple Account bei iCloud an und gib dem Abgleich einen Moment Zeit. Die Apple Watch zeigt
        nur ihre eigenen fünf besten Ergebnisse.</p>
      </details>
      <details>
        <summary>Wie lösche ich die Highscores?</summary>
        <p>In den Einstellungen des Spiels: „Clear Highscores…“ (auf iPhone und iPad über das
        Zahnrad, auf dem Mac unter Bertha! › Einstellungen…). Auf iPhone, iPad und Apple TV geht es
        auch in der Einstellungen-App unter „Bertha!“; das Spiel fragt dann noch einmal nach. Die
        Tabelle wird auf allen deinen Geräten gelöscht.</p>
      </details>
      <details>
        <summary>Game Center zeigt keine Erfolge oder Bilder</summary>
        <p>Melde dich in den Einstellungen deines Geräts bei Game Center an. Neue Erfolge und ihre
        Bilder brauchen manchmal eine Weile, bis sie auf jedem Gerät erscheinen; ein Neustart des
        Geräts hilft oft.</p>
      </details>
      <p>Noch eine Frage oder einen Fehler gefunden? Schreib uns an
      <a href="mailto:\(Site.email)">\(Site.email)</a>, am besten mit deinem Gerät und seiner
      Systemversion.</p>
    </section>

    <section>
      <h2>Datenschutz</h2>
      <p>BERTHA! erhebt keine personenbezogenen Daten. Einzelheiten stehen in unserer
      <a href="/datenschutzerklarung/">Datenschutzerklärung</a> (Abschnitt 5).</p>
    </section>

    <p class="footnote">Jedes Spiel der Retro Gaming Series beruht auf einem älteren Originalspiel;
    wir würdigen diese Vorlage dankbar. Das Spiel wurde mit Unterstützung von Claude (Anthropic) entwickelt.</p>
    """
)

let berthaPageEnglish = Page(
    path: "en/retro-games/bertha/index.html",
    title: "BERTHA! On-You-Go",
    description: "BERTHA! On-You-Go: a glowing vector arcade homage to Bertha Benz for iPhone, iPad, Mac, Apple TV and Apple Watch.",
    navKey: "retro",
    language: .en,
    alternatePath: "retro-games/bertha/index.html",
    content: """
    <section class="hero hero-logo">
      \(appIcon("berthaicon", alt: "BERTHA! app icon", size: 256))
      <div>
        <h1>BERTHA! On-You-Go</h1>
        <p class="lead">Retro arcade drive of 1888</p>
        \(gameStoreButton(name: "BERTHA!", appStoreURL: Site.berthaAppStoreURL, language: .en))
      </div>
    </section>

    <section>
      <p>Drive the first car through a maze of fuel and oncoming carriages. Take Bertha Benz’s
      three-wheeler round five lanes, collect every drop of fuel, and dodge the horse-drawn
      carriages coming the other way. Change lanes at the openings, speed up, slow down, and keep
      your nerve: the carriages change lanes too.</p>
      <p>Each stage is a town of her route, from Mannheim to Pforzheim and back. Fill up at the
      Wiesloch pharmacy, mind the toll gates and the mud, and escape a carriage at the very last
      moment: you’ll see your REAL NEAR MISS again in slow motion.</p>
      <div class="shots">
        \(screenshot("bertha-iphone", width: 1400, height: 644, caption: "iPhone: collect fuel, dodge the carriages"))
        \(screenshot("bertha-mac", width: 1400, height: 875, caption: "Mac: your closest escape in slow motion"))
        \(screenshot("bertha-tv", width: 1400, height: 788, caption: "Apple TV: stage 5, Pforzheim"))
        \(screenshot("bertha-watch", width: 422, height: 514, caption: "Apple Watch: a new highscore", watch: true))
      </div>
    </section>

    <section>
      <h2>In honour of Bertha Benz</h2>
      <p>In August 1888, Bertha Benz (1849–1944) took the first car on the first long-distance
      journey: 106 km from Mannheim to Pforzheim, buying fuel at a pharmacy and mending the car
      on the way.</p>
      <p>BERTHA! is the first game of \(Site.name)’s Retro Gaming Series: vector arcade games in
      honour of pioneers.</p>
    </section>

    <section>
      <h2>On every device</h2>
      <ul>
        <li>iPhone, iPad, Mac, Apple TV and Apple Watch – one purchase for all of them</li>
        <li>Game controllers on iPhone, iPad, Mac and Apple TV, for either hand</li>
        <li>Hot seat for up to 4 players on one device</li>
        <li>Highscores synced through iCloud to all your devices, Game Center leaderboards and achievements</li>
        <li>No ads, no in-app purchases, no tracking, no account</li>
      </ul>
    </section>

    <section id="help">
      <h2>Help</h2>
      <details>
        <summary>How do I play?</summary>
        <p>Lane changes happen at the next opening in the wall; you can ask for one before you get
        there.</p>
        <ul>
          <li><strong>iPhone and iPad:</strong> IN and OUT change lanes towards the centre or away
          from it, SLOW and FAST change the speed. Or tilt the device (switch it off in the settings,
          “Tilt Control”). Tap the board to pause, double-tap to end the game.</li>
          <li><strong>Mac:</strong> arrow keys or WASD; Return or Space starts, P or Esc pauses,
          Q ends a paused game.</li>
          <li><strong>Apple TV:</strong> swipe on the Siri Remote’s touch surface, click to start,
          Play/Pause pauses.</li>
          <li><strong>Apple Watch:</strong> tap the top or bottom to change speed, left or right to
          change lanes; tilting and the Digital Crown work too. Double-tap the centre to pause.
          A long press on the title screen opens the settings.</li>
          <li><strong>Game controllers:</strong> D-pad or stick; the four buttons on the right are a
          second D-pad.</li>
        </ul>
      </details>
      <details>
        <summary>My highscores are missing on another device</summary>
        <p>The highscores sync through iCloud. Sign in to iCloud with the same Apple Account on all
        your devices and give the sync a moment. The Apple Watch shows only its own best five.</p>
      </details>
      <details>
        <summary>How do I clear the highscores?</summary>
        <p>In the game’s settings: “Clear Highscores…” (on iPhone and iPad through the gear button,
        on the Mac under Bertha! › Settings…). On iPhone, iPad and Apple TV it’s also in the Settings
        app under “Bertha!”; the game then asks once more. The table is cleared on all your devices.</p>
      </details>
      <details>
        <summary>Game Center shows no achievements or images</summary>
        <p>Sign in to Game Center in your device’s settings. New achievements and their images
        sometimes take a while to appear on every device; restarting the device often helps.</p>
      </details>
      <p>Another question, or found a bug? Write to
      <a href="mailto:\(Site.email)">\(Site.email)</a>, ideally with your device and its system
      version.</p>
    </section>

    <section>
      <h2>Privacy</h2>
      <p>BERTHA! collects no personal data. The details are in our
      <a href="/en/privacy/">privacy policy</a> (section 5).</p>
    </section>

    <p class="footnote">Each game of the Retro Gaming Series is based on an older original game,
    and we gratefully acknowledge that inspiration. The game has been developed with the support of Claude (Anthropic).</p>
    """
)

let allPages = [
    homePage, stuffProviderPage, berthaPage, imprintPage, privacyPage, notFoundPage,
    homePageEnglish, stuffProviderPageEnglish, berthaPageEnglish, imprintPageEnglish, privacyPageEnglish,
]
