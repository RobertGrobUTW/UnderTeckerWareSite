# UnderTeckerWare – Website

Statische Website für www.underteckerware.de, erzeugt mit einem kleinen Swift-Programm und gehostet über GitHub Pages.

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
