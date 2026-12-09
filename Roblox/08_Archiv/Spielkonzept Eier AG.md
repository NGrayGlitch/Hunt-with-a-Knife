---
typ: konzept
status: verworfen
erstellt: 2026-12-05
tags: [spiel]
---
# Spielkonzept Eier AG

> [!warning] Verworfen am 07.12.2026: Rani hat sich für die Messer-Jagd entschieden ([[Spielkonzept]]). In Studio liegt alles in `ServerStorage.Archiv_EierAG` (läuft nicht).

> [!note] Stand 06.12.2026 – Ranis neue Vorgaben
> - Du bist **CEO einer Eier-Firma** und verkaufst Eier. Du baust deine eigene Firma auf.
> - Die Firma ist ein **Hochhaus, das nach Geld aussieht** – kein Hühnerstall.
> - Die Eier kommen von **Hühnern, die komplett eingesperrt** sind. Hühner kann man upgraden.
> - **Mitarbeiter** arbeiten für dich. Später auch Meetings und andere Firmen-Sachen.
> - **Klauen erstmal nicht.** Die Meteoriten-Idee ist verworfen (siehe [[08_Archiv/Spielkonzept Meteoriten]]).
> - **Erstmal nur ein Spieler, ein Plot.** Weitere Plots später als Kopie.
> - UI **bunt und schön** wie in den Referenz-Screenshots: große bunte Knöpfe, Shop-Knopf links, Inventar (Taste ^), Hotbar unten.
> - Wie man später an die Eier kommt, entscheidet Rani noch.
> - **Shop nur für Extras** (Robux-Items, evtl. Free-to-Play erspielbare Sachen, später evtl. Zusatz-Upgrades). Nicht für das normale Spielerlebnis.
> - **Base- und Hühner-Upgrades über Kaufflächen:** draufstellen → wird automatisch gekauft. Nicht über den Shop.
> - Hühner-Evolution mit 16 Leveln (siehe [[02_Systeme/Bau-Palette]]).
> - **Großer Raum, Start mit einem Käfig.** Weitere Käfige auf der Kaufplatte am nächsten Platz kaufen, Preis steigt.
> - **Eier sichtbar:** Käfig → Rohr → Laufband → Mitarbeiter → Einsammelplattform. Geld nicht sofort, man muss es dort abholen.
> - **Hochhaus wächst** von 2 bis 10 Stockwerken. **Rebirth** über einen Knopf rechts.

> [!question] Vorschlag von Claude – Rani kann ändern
> - **Mitarbeiter verpacken die Eier in Eierkartons** (bis 6 Eier, 3 s pro Karton). Der Karton fährt zur Einsammelplattform.
> - **Stockwerke per Kauffläche** an der Rückwand der Halle (vor dem Hochhaus). Preis steigt, jedes Stockwerk über 2 gibt **+10 % Einkommen**.
> - **Rebirth** setzt Geld, Eier, Käfige (zurück auf 1, das Huhn darin bleibt auf Level 1) und Stockwerke (zurück auf 2) zurück. Dafür **dauerhaft +50 % Einkommen pro Rebirth**. Preis: $5K, dann ×3 pro Rebirth.
> - Ein neuer Käfig ist leer. Das Huhn kauft man auf der grünen Fläche davor (Legehuhn $50).

## Eine Zeile
Bau deine Eier AG vom kleinen Hochhaus zum Weltkonzern: Hühner einsperren, upgraden, Mitarbeiter verpacken die Eier für dich.

## Genre
- Tycoon/Idle (Business-Simulation)

## Zielgruppe
- 9–14 Jahre, viel am Handy, spielt gern mit Freunden

## Kernschleife (Prototyp, Stand jetzt)
1. Huhn aus der Hotbar in die Hand nehmen.
2. In der Hühnerhalle in einen leeren Käfig einsperren.
3. Hühner legen Eier. Die Eier laufen durchs Rohr aufs Laufband, die Mitarbeiter packen sie in Kartons, die Kartons fahren zur Einsammelplattform ($1 pro Ei × Bonus).
4. Zur Plattform laufen und das Geld einsammeln.
5. Geld auf Kaufflächen ausgeben: neuer Käfig, Huhn (grün), Upgrade (gelb), Stockwerk (blau). Der Shop ist nur für Extras.
6. Später: Rebirth für dauerhaft mehr Einkommen.

## Was es gibt
- **Map:** kleine bunte Stadt mit Straßenring, Häusern, Bäumen, Laternen; in der Mitte das Firmengelände
- **Firma:** gläsernes Hochhaus aus Stockwerken (2–10) mit Gold-Bändern, goldenem Ei auf dem Dach und $-Logo; davor die große gläserne Hühnerhalle mit Schild „EIER AG – CEO: Name“
- **Hühnerhalle:** Platz für 8 Käfige (Start mit 1), Glasrohr über dem Gang, Laufbänder, 3 Mitarbeiter im Anzug am Packband, Einsammelplattform, Lieferwagen draußen
- **Hühner:** Legehuhn ($50, 1 Ei/s), Goldhuhn ($750, 8 Eier/s), Diamanthuhn ($10K, 60 Eier/s), Level 1–10
- **UI:** Shop, Inventar (^), Hotbar (1–6), Geld- und Eier-Anzeige mit Eier/s, Rebirth-Knopf rechts

## Später
Siehe [[05_Aufgaben/Backlog]], Abschnitt „Später“.

## Offene Fragen
- ~~Wie bekommt man die Eier?~~ Erledigt: Kette mit Rohr, Laufband und Einsammelplattform (Rani-Auftrag 06.12.2026)
- Wie bekommt man bessere Hühner (Goldhuhn, Diamanthuhn, 16-Level-Evolution)?
- Was machen Meetings im Spiel?
- Name der Firma: bleibt es „Eier AG“?
