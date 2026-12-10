// Zentrale Einstellungen der Website.
// Alles, was sich an Namen, Adressen oder Links ändert, wird hier gepflegt.

enum Site {
    static let name = "UnderTeckerWare"
    static let tagline = "Apps für iOS, macOS, tvOS und watchOS"
    static let taglineEnglish = "Apps for iOS, macOS, tvOS and watchOS"
    static let domain = "www.underteckerware.de"

    // Angaben für Impressum und Datenschutz
    static let owner = "Robert Grob"
    static let street = "Wacholderweg 17/1"
    static let city = "73230 Kirchheim unter Teck"
    static let country = "Deutschland"
    static let phone = "+49 (0)7021 979 480"
    static let email = "info@underteckerware.de"

    // App-Store-Links
    static let stuffProviderAppStoreURL = "https://apps.apple.com/de/app/stuff-provider/id6755074902"
    static let stuffOrganizerAppStoreURL = "https://apps.apple.com/de/app/stuff-organizer/id6755068160"
    /// Noch nicht im App Store: nil zeigt "Demnächst im App Store" statt des Buttons.
    /// Nach der Veröffentlichung den Link eintragen (mit /de/ wie oben).
    static let berthaAppStoreURL: String? = nil

    // Handbuch als PDF. Die Datei gehört nach Static/downloads/
    static let manualFileName = "StuffProviderManual-V0.1e.pdf"
    static var manualPath: String { "/downloads/\(manualFileName)" }
}
