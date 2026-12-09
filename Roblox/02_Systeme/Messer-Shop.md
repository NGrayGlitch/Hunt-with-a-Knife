---
typ: system
status: fertig
erstellt: 2026-12-07
tags: [system]
---
# Messer-Shop

## Ziel
Messer mit [[Geld und Gems|Geld]] kaufen. Die Messer liegen im Inventar und man kann sie in die Hand nehmen.

## Aufbau
- Welt (neu 08.12.2026, nach Ranis Vorlagen-Stand): Holzstand mit schwarz-gelbem Streifendach, Laterne und Kisten, Holzschild „KNIFE SHOP / BUY BLADES FOR COINS“. Die drei Messer schweben auf der Theke, vorne hängt das Schild „BUY BLADES WITH 🪙“. Östlich vom Spawn (`HWK_Spawn.BuyShop`).
  - **Öffnen:** auf die gelbe, gestrichelte Fläche vor dem Stand laufen (`BuyShop.TouchZone.TouchPart`). Runtergehen schließt das Fenster. Kein E mehr (Ranis Entscheidung, 08.12.2026).
  - `HWK_Spawn` darf irgendwo im Workspace liegen, auch gruppiert in einem Model. Die Scripts suchen danach (seit 08.12.2026). Der Name `HWK_Spawn` und die Namen darin (`BuyShop.Counter`, `BuyShop.TouchZone.TouchPart`, `SellShop.TouchZone.TouchPart`, `Uebungspuppe`) müssen bleiben.
  - Vorlage: `ServerStorage.Vorlagen.Shop` (Ranis Stand, unverändert). Alte Stände: `ServerStorage.Archiv_Staende`.
- Client (neu 07.12.2026, nach Ranis Referenzbild):
  - **Fenster:** roter Kopf mit Noppen-Muster, großes Messer-Symbol ragt links heraus, Titel „Knife Shop“, Coins-Anzeige und rotes X zum Schließen.
  - **Darunter:** eine bunte Zeile pro Messer mit Farbverlauf je Art (STARTER grün-blau, RANGED pink-lila, HEAVY gelb-orange-pink). In jeder Zeile:
    - Kasten mit drehendem Messer
    - Name, Etikett, Info und Werte-Punkte (DMG, SPD, RNG)
    - grüner Preis-Knopf mit Münze. Gekauftes steht grau als „OWNED“ da.
  - **Schrift:** überall FredokaOne, weiß mit dunklem Rand.
  - **Öffnen:** nur auf der Fläche vor dem Stand (seit 08.12.2026, vorher Taste E). Die rote Kachel „Shop“ links öffnet den [[UI-Shop]] für Robux-Items.
    - Das Fenster schließt sich beim Verlassen der Fläche.
    - Gekauft wird nur am Stand, das prüft der Server: höchstens 20 Studs bis zur Theke (`Config.shopRange`), die ganze Fläche liegt darin (Ranis Entscheidung, 07.12.2026).
    - Bis 08.12.2026 öffnete die Kachel das Fenster auch von weit weg, mit dem gelben Hinweis „Walk to the Knife Shop at spawn to buy!“. Der Hinweis steht noch im Code, erscheint aber praktisch nicht mehr.
  - **Größe:** wächst mit der Bildschirmhöhe (`UIKit.factor`), wird auf kleinen Bildschirmen verkleinert.
  - Das alte Client-Script liegt in `ServerStorage.Archiv_HWK_UI`.
- Server: `BuyKnife` prüft Name, ob schon gekauft, Abstand zum Shop und Geld. Dann kommt das Messer in `Backpack` und `StarterGear` (bleibt nach dem Tod).
- Inventar: die normale Roblox-Hotbar, Tasten **1 bis 5** zum Ausrüsten (seit 09.12.2026, 5 Messer).
- Messer: Modelle aus Parts in `ServerStorage.HWK_Knives` (07.12.2026 überarbeitet): Karambit (07.12.2026 neu, rund 110 Teile) = dunkle Krallen-Klinge mit leuchtender cyan Schneide innen, heller Fase und Daumenrillen auf dem Rücken, lila Griffschalen mit Rillen und Goldnieten, goldenes Band, Fingerring mit Leuchtrand. Gehalten im Rückhandgriff (`Grip` = keine Drehung): Ring oben, Klinge krümmt sich unten nach vorne. Im Handle liegen Trail, Glanz und Licht für [[Waffen]]; Shuriken = vierzackiger Stern mit Loch; Machete = Holzgriff mit Nieten, breite Klinge mit schräger Spitze. In Studio umbaubar, solange `Handle` bleibt. `Grip` ist so gedreht, dass die Klinge nach vorne zeigt. Angreifen: siehe [[Waffen]].
- Stand bis 08.12.2026: kleiner Holzstand mit schwarz-gelbem Dach und Schild „KNIFE SHOP“ (jetzt in `ServerStorage.Archiv_Staende`).

| Messer | Preis | Info |
|---|---|---|
| Karambit | gratis | Startmesser, bekommt jeder |
| Shuriken | $50 | Wurfstern |
| Kunai | $150 | Wurfmesser, Fächer-Wurf als Kombo-Ende (seit 09.12.2026) |
| Machete | $250 | Lange Klinge |
| Butterfly | $400 | Klappmesser, schnell (neues Etikett FAST mit eigener Zeilenfarbe; seit 09.12.2026) |

Neues Messer: Tool in `ServerStorage.HWK_Knives` legen und in `Config.knives` eintragen.

Skins (seit 08.12.2026): Das Karambit kann einen Skin haben. `KnifeShop.give` holt die Vorlage deshalb über `SkinService.template`. Name und Werte bleiben gleich → [[Skin-Shop]].

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| KnifeShop | `ServerScriptService.HWK.KnifeShop` | geben, kaufen, prüfen |
| BuyKnife | `ReplicatedStorage.HWK.Remotes.BuyKnife` | RemoteFunction |
| HWKClient | `StarterPlayerScripts.HWKClient` | Fenster, Zeilen, Kauf-Knopf (alles per Code gebaut). Die Kachel „Shop“ öffnet den [[UI-Shop]]. |
| UIKit | `ReplicatedStorage.HWK.UIKit` | Bausteine: `chunky` (bunter Kasten mit Rand), `studs` (Noppen), `outlined` (Schrift-Rand), `factor`/`autoScale` (Größe) |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]] (Client nie vertrauen)

## Offene Punkte
- [x] Angreifen → [[Waffen]]
- [ ] Upgrades mit Gems
- [x] Shuriken werfen → [[Waffen]]

## Notizen
- Playtest 07.12.2026 (neues UI): Öffnen über die Kachel per echtem Klick, Hinweis bei großer Entfernung, „OWNED“ beim Karambit, Screenshots mit dem Referenzbild verglichen. Konsole ohne neue Fehler.
- Playtest 07.12.2026: Kauf per Klick, „Zu wenig Geld“, „Hast du schon“, „Zu weit weg“, ungültige Namen, Ausrüsten mit 1/2. Konsole ohne neue Fehler.
