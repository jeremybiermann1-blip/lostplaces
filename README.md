# Lost Places – Karte

Interaktive Karte mit Lost Places aus zwei Quellen, eigenen Orten, Kommentaren und Ortsnamen.

## Inhalt

- `index.html` – die App (Design, Karte, Popups, Kommentare)
- `app.js` – Karte (Leaflet), Clustering, Suche, Filter, Kommentare, Anmeldung (Demo, localStorage)
- `places-data.js` – Städte, Gemeinden und Dörfer aus OpenStreetMap (19.642 Einträge)
- `urbexhunt-data.js` – Lost Places von UrbexHunt (21.165 Einträge, Europa)
- `lostplaceclub-data.js` – Lost Places von lostplace.club (6.791 Einträge, Europa, ohne Dubletten zu UrbexHunt)
- `assets/` – Leaflet 1.9.4 (MIT)
- `fetch_places.sh` – holt die Ortsdaten neu aus Overpass

## Nutzung

Einfach `index.html` im Browser öffnen – die App läuft ohne Server.

## Quellen und Lizenzen

- Ortsdaten: © OpenStreetMap-Mitwirkende (ODbL)
- Straßenkarte: OpenStreetMap (ODbL)
- Luftbild: Esri World Imagery, Maxar, Earthstar Geographics
- Lost Places: Lost Place Club (lostplace.club), UrbexHunt (urbexhunt.com) – Daten der jeweiligen Community
- Karte: Leaflet (MIT)

## Hinweis

Die Anmeldung und die eigenen Orte werden nur im Browser (localStorage) gespeichert – es gibt kein Backend.
