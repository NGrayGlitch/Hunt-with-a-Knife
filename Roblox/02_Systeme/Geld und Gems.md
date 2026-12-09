---
typ: system
status: fertig
erstellt: 2026-12-07
tags: [system]
---
# Geld und Gems

## Ziel
Zwei Währungen für [[01_Spiel/Spielkonzept|Hunt with a Knife]], immer sichtbar:
- **Geld**: Messer im [[Messer-Shop]] kaufen (später auch von Tieren auf dem Plot)
- **Gems**: bekommt man im [[Verkaufs-Shop]], später für Messer-Upgrades

## Aufbau
- Server: Werte liegen als IntValues in `player.leaderstats` (`Geld`, `Gems`), dadurch auch in der Spielerliste sichtbar. Nur der Server ändert sie (`Currency.add`, `Currency.trySpend`).
- Client (neu 07.12.2026, nach Ranis Referenzbildern): Anzeige **unten links** wie in Simulatoren.
  - Ganz unten groß: Münze und Coins-Zahl in gelb-orangem Verlauf mit dunklem Rand, dazu das Wort „Coins“.
  - In Studio gibt es daneben einen grünen „+“-Knopf, der zum Testen 500 Coins gibt. Er ersetzt den alten Debug-Knopf.
  - Darüber kleiner: Gems und Animals.
  - Gewinne fliegen als „+500“ neben der Zahl hoch.
  - Die Anzeige wächst mit der Bildschirmhöhe.
  - Die Währung heißt in Studio inzwischen `Coins` statt `Geld`.
- Alt (vor dem 07.12.2026 abends): HUD links in der Mitte, drei bunte Felder mit Überschrift: „GELD · für Messer“, „GEMS · für Upgrades“, „TIERE · zum Verkaufen“. Das Tier-Feld zeigt, wie viele gefangene Tiere man dabei hat. Die kann man im [[Verkaufs-Shop]] gegen Gems tauschen. Große Zahlen werden gekürzt (1.5K, 2.0M).
- Achtung: Ein UI-Plugin oder eine Änderung in Studio hatte am 07.12.2026 alle AnchorPoints auf 0.5 gesetzt. Im HUD sind sie jetzt wieder 0, im Shop-Fenster 0.5.
- Daten: Start mit $100 und 0 Gems (`Config.startMoney`, `Config.startGems`). **Wird noch nicht gespeichert.**

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Config | `ReplicatedStorage.HWK.Config` | alle Zahlen |
| Currency | `ServerScriptService.HWK.Currency` | setup, add, trySpend |
| Main | `ServerScriptService.HWK.Main` | startet alles |
| HWKClient | `StarterPlayerScripts.HWKClient` | HUD bauen und aktualisieren (per Code) |
| UIKit | `ReplicatedStorage.HWK.UIKit` | Farben, Schriften, Bausteine |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]] (Server entscheidet)

## Offene Punkte
- [ ] Speichern mit DataStore

## Notizen
- Playtest 07.12.2026: Anzeige stimmt nach Kauf und Verkauf.
