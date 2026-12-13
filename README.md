# UnderTeckerWare – Website

Statische Website für www.underteckerware.de, erzeugt mit einem kleinen Swift-Programm und gehostet über GitHub Pages.

> [!IMPORTANT]
> **Regelmäßig prüfen: USA-Übermittlung in der Datenschutzerklärung**
>
> Abschnitt 2 der Datenschutzerklärung (deutsch und englisch, `Sources/SiteGenerator/Pages.swift`) stützt die Übermittlung an GitHub in die USA auf das EU-US Data Privacy Framework (Art. 45 DSGVO). Diese Aussage stimmt nur, solange Folgendes gilt:
>
> 1. **GitHub ist weiterhin zertifiziert.** Auf https://www.dataprivacyframework.gov/list nach „GitHub“ suchen (gelistet als Microsoft-Unternehmen) und prüfen, ob der Eintrag aktiv ist.
> 2. **Das Data Privacy Framework ist weiterhin gültig.** Das EU-Gericht hat es im September 2025 bestätigt (Rechtssache Latombe), ein Rechtsmittel beim Europäischen Gerichtshof kann noch anhängig sein. Wird das Framework aufgehoben, muss Abschnitt 2 in beiden Sprachen angepasst werden.
>
> Zuletzt geprüft: 4.12.2026, Robert Grob

## Seite neu erzeugen

1. `Package.swift` in Xcode öffnen.
2. Scheme **SiteGenerator** und Ziel **My Mac** wählen.
3. **Product › Run** (Cmd+R). Die fertige Seite liegt danach im Ordner `docs/`.

Alternativ im Terminal: `swift run SiteGenerator`

## Lokal ansehen

```
python3 -m http.server 8000 -d docs
```
Dann http://localhost:8000 im Browser öffnen.

## Veröffentlichen

```
git add .
git commit -m "Website aktualisiert"
git push
```
GitHub Pages veröffentlicht den Ordner `docs/` aus dem Branch `main` automatisch.

## Wo ändere ich was?

| Was | Datei |
|---|---|
| Name, Adresse, E-Mail, App-Store-Links | `Sources/SiteGenerator/Site.swift` |
| Texte der Seiten (deutsch und englisch unter `/en/`) | `Sources/SiteGenerator/Pages.swift` |
| Kopf- und Fußbereich, Sprachumschalter | `Sources/SiteGenerator/Layout.swift` |
| Farben und Schrift | `Static/style.css` |
| Bilder (werden nach `docs/images/` kopiert) | `Media.xcassets` |
| Handbuch-PDF (Dateiname in `Site.swift`) | `Static/downloads/` |
| Eigene Domain | `Static/CNAME` |
