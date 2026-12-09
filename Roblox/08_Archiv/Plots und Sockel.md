---
typ: system
status: verworfen
erstellt: 2026-12-06
tags: [system]
---
# Plots und Sockel

## Ziel
Bis zu 6 Basen im Kreis um die Mitte. Jeder Spieler bekommt beim Beitreten eine, mit Namensschild. Meteoriten auf Sockeln bringen jede Sekunde [[Währung Sternenstaub|Sternenstaub]]. Neue Sockel kann man kaufen.

## Aufbau
- Welt (in Studio gebaut): `Workspace.Plots.Plot1..6`, je Model mit `Base` (40x40), `Sign` (BillboardGui `NameGui.Label`), `BuyPad`, Folder `Sockets`
- Server:
  - Besitzer im Attribut `OwnerUserId` am Plot (0 = frei)
  - `assign` beim Beitreten, `release` beim Verlassen (Sockel und Meteoriten weg, Schild „Frei“)
  - Sockel werden zur Laufzeit erzeugt, Prompt „Abstellen“ nur sichtbar, wenn der Sockel frei ist
  - Prompt „Neuer Sockel“ auf dem BuyPad: Prüft Besitzer, Abstand, Geld. Preis = 50 × Anzahl Sockel, max. 8
  - Einkommensschleife: jede Sekunde Summe der Meteoriten auf den Sockeln
  - `isNear` (Abstandsprüfung) und `isOnOwnPlot` werden auch von [[Tragen und Klauen]] benutzt
- Client: nichts eigenes (nur ProximityPrompts)
- Daten: keine

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Plots | `ServerScriptService.Systems.Plots` | Vergabe, Sockel, Kaufen, Einkommen |
| Main | `ServerScriptService.Main` | ruft `Plots.init`, `assign`, `release` |
| Config | `ReplicatedStorage.Shared.Config` | Sockel-Positionen, Preise, Max. Sockel |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[ProximityPrompt]]
- [[Attribute]]

## Offene Punkte
- [ ] Der 7. Spieler bekommt keinen Plot (nur `warn`) → in den Spiel-Einstellungen Max. Spieler auf 6 stellen
- [ ] Spieler findet seinen Plot nur über das Namensschild (Pfeil/Beam wäre besser)
- [ ] „Abstellen“-Prompt sehen auch Fremde auf fremden Sockeln (Server lehnt ab)

## Notizen
- Plot-Vorderseite zeigt zur Mitte, BuyPad (gelb) vorne in der Mitte.
