# Kartenzahlung einrichten (Stripe + Cloudflare Worker)

Damit auf der Karte echtes Geld für Premium belastet wird, brauchst du zwei Dinge:
ein **Stripe-Konto** (dorthin geht das Geld) und einen **Worker** (kleiner Server,
der die Karte bei Stripe belastet). Beides ist in etwa 15 Minuten erledigt und
kostet nichts, solange du keine Umsätze machst (Stripe nimmt ~1,5 % + 0,25 € pro
Zahlung; der Cloudflare-Worker ist im kostenlosen Tarif).

---

## 1. Stripe-Konto anlegen

1. Gehe auf **https://stripe.com** und klicke **„Jetzt starten"**.
2. E-Mail, Passwort, Firmen-/Personendaten eintragen. Als „Business" reicht
   „Einzelperson / Privatperson".
3. **Wichtig – das ist „dein Konto":** Unter *Einstellungen → Auszahlungen*
   (bzw. *Bankkonten und Auszahlungsplan*) deine **IBAN** eintragen. Stripe
   überweist das Geld automatisch dorthin (in der Regel 2–7 Tage nach der Zahlung).
4. Unter *Einstellungen → Steuern* ggf. deine Steuer-ID hinterlegen.
5. Zum Testen reicht der **Testmodus** (Schalter oben rechts). Später schaltest du
   auf „Live" um.

## 2. Secret Key holen

1. In Stripe: **Entwickler → API-Schlüssel** (Developer → API keys).
2. Dort steht **„Geheimer Schlüssel"** (Secret key), beginnt mit `sk_test_…`
   (Testmodus) bzw. `sk_live_…` (Live).
3. Auf **„Anzeigen"** klicken und den Schlüssel kopieren. **Niemals** in eine Datei
   schreiben, die auf GitHub landet – nur in den Worker (Schritt 3).

## 3. Worker bei Cloudflare anlegen

1. Konto auf **https://dash.cloudflare.com** anlegen (kostenlos).
2. Links **„Workers & Pages"** → **„Create"** → **„Create Worker"**.
3. Namen vergeben, z. B. `lostplaces-pay`, dann **„Deploy"**.
4. Danach **„Edit code"** öffnen. Den kompletten Beispielcode im Editor löschen und
   den Inhalt der Datei **`pay-worker.js`** aus diesem Projekt hineinkopieren.
5. **„Deploy"** klicken.
6. Oben rechts erscheint die Adresse, z. B.
   `https://lostplaces-pay.deinname.workers.dev`.
   **Diese Adresse brauchst du in Schritt 5.** Sie endet mit `/pay`:
   `https://lostplaces-pay.deinname.workers.dev/pay`.

## 4. Die zwei Variablen im Worker setzen

Im Worker: **Settings → Variables → Add variable** (jeweils als *Secret* bzw.
*Text*):

| Name | Wert | Art |
|---|---|---|
| `STRIPE_SECRET_KEY` | `sk_test_…` oder `sk_live_…` aus Schritt 2 | Secret (verschlüsselt) |
| `ALLOWED_ORIGIN` | `https://jeremybiermann1-blip.github.io` | Text |

Nach dem Speichern **„Deploy"** klicken, damit die Variablen greifen.

## 5. Adresse in die App eintragen

In `index.html` steht vor `<script src="app.js">`. Dort diese Zeile ergänzen
(Adresse aus Schritt 3, mit `/pay` am Ende):

```html
<script>window.LP_PAY_API = 'https://lostplaces-pay.deinname.workers.dev/pay';</script>
```

Speichern, Datei hochladen (oder mir die Adresse geben, dann trage ich sie ein).
Ab jetzt bezahlt der „Jetzt bezahlen"-Knopf echt über Stripe.

---

## Testen

- Im **Testmodus** von Stripe funktioniert jede dieser Karten:
  - `4242 4242 4242 4242` – Zahlung klappt
  - `4000 0000 0000 0002` – Karte wird abgelehnt
  - Ablaufdatum: irgendein Datum in der Zukunft, CVC: `123`, PLZ: `10115`
- Die Zahlung erscheint in Stripe unter **Zahlungen**.
- Klappt es, oben rechts auf **„Live"** umschalten, den `sk_live_…`-Schlüssel
  einsetzen und den Worker neu deployen. Fertig.

## Was wo passiert (zur Sicherheit)

- Die Karte wird **nicht** in der App gespeichert und nicht in die Datenbank
  geschrieben. Sie geht beim Bezahlen direkt an deinen Worker und von dort an
  Stripe.
- Der Betrag wird im Worker aus dem Tarif berechnet (2 / 5 / 30 / 120 €), nicht
  vom Browser übernommen – sonst könnte jemand den Preis manipulieren.
- Ohne `LP_PAY_API` bleibt die App im **Demo-Modus**: Das Formular prüft die
  Karte, belastet aber nichts.

## Häufige Fehler

| Meldung | Ursache | Lösung |
|---|---|---|
| „Zahlungsdienst nicht eingerichtet" | `STRIPE_SECRET_KEY` fehlt im Worker | Schritt 4 wiederholen, neu deployen |
| „Der Zahlungsdienst ist gerade nicht erreichbar" | Worker-URL falsch oder Worker nicht deployt | Adresse in `index.html` prüfen (endet auf `/pay`) |
| „Die Karte wurde abgelehnt" | Testkarte `…0002` oder falsche Daten | andere Karte / Testkarte `4242…` |
| CORS-Fehler in der Konsole | `ALLOWED_ORIGIN` passt nicht | `https://jeremybiermann1-blip.github.io` eintragen |
