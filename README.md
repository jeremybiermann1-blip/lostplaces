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

## Premium bezahlen (Kreditkarte)

Die Karte wird über **Stripe** abgewickelt; das Geld geht auf das Konto, das im
Stripe-Account des Betreibers hinterlegt ist.

1. Stripe-Konto anlegen (stripe.com) und dort die Bankverbindung/Auszahlung einrichten.
2. `pay-worker.js` als Cloudflare Worker veröffentlichen (kostenlos):
   - Worker anlegen, Code aus `pay-worker.js` einfügen, deployen.
   - Unter *Settings → Variables* setzen: `STRIPE_SECRET_KEY` (z. B. `sk_live_…`)
     und `ALLOWED_ORIGIN` = `https://jeremybiermann1-blip.github.io`.
3. In `index.html` vor `<script src="app.js">` die Worker-Adresse eintragen:

   ```html
   <script>window.LP_PAY_API = 'https://<dein-worker>.workers.dev/pay';</script>
   ```

Ist `LP_PAY_API` leer, läuft der **Demo-Modus**: Die Kartenfelder werden geprüft
(Luhn, Ablaufdatum, CVC, PLZ), es wird aber **kein Geld belastet** – der Zugang
wird nur lokal im Browser vermerkt.

## Anmeldung per E-Mail-Code

Es gibt keinen Namen und kein Passwort mehr: E-Mail eingeben, „Code schicken",
6-stelligen Code eingeben – das Konto ist angelegt und man ist angemeldet.
Der Code gilt 15 Minuten und nur einmal.

Im **Demo-Betrieb** (kein Server) wird keine Mail verschickt – der Code steht
dann direkt im Anmeldefenster als „Demo-Code: 123456". Für echten Mailversand
braucht es einen kleinen Endpunkt (z. B. Cloudflare Worker mit Mail-API), der
den Code erzeugt, per Mail schickt und beim Prüfen bestätigt.

## Hinweis

Die Anmeldung und die eigenen Orte werden nur im Browser (localStorage) gespeichert – es gibt kein Backend.
