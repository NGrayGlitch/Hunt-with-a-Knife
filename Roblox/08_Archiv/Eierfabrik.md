---
typ: system
status: verworfen
erstellt: 2026-12-06
tags: [system]
---
# Eierfabrik

## Ziel
Das Firmengelände des Spielers: große Hühnerhalle mit Käfigen, die man nach und nach kauft. Hühner einsperren, upgraden, Eier produzieren. Die Eier laufen dann durch die [[Verarbeitungskette]].

## Aufbau
- Welt (in Studio gebaut): `Workspace.Business`
  - `Hall`: Halle, x -48..48, z -38.5..18.5, mit Schild `CompanySign`
  - `CageSlots.Slot1..8`: unsichtbare Plätze. Die Reihenfolge ist die Kaufreihenfolge. Rani kann sie verschieben.
  - `Cages`: vom Server gefüllt
  - `Chain`: Rohre und Bänder, siehe [[Verarbeitungskette]]
  - außerdem `Conveyor`, `Workers`, `CollectPlatform`, `FloorPad`, `Tower`, `Truck`, `Deco`, `SpawnLocation`
  - Die Stadt liegt in `Workspace.City`.
- Vorlagen:
  - `ServerStorage.Templates.Cage`: Pivot = Boden-Unterkante Mitte
  - `ServerStorage.Templates.Chicken`
- Server:
  - Erstmal **ein Plot**: Der erste Spieler wird Besitzer, das Schild zeigt „CEO: Name“.
  - Start mit **Käfig 1**. Die grüne Fläche `NextCagePad` liegt am nächsten freien Platz („Käfig kaufen $X“).
    - Preise: $100, dann ×3 pro Käfig, maximal 8 Käfige (`Config.cagePrice`).
    - Nach dem Kauf wird der Spieler vor den neuen Käfig in den Gang gesetzt, sonst stünde er zwischen den Gitterstäben.
  - Jeder Käfig bekommt ein Glasrohr hoch zum Sammelrohr (`Chain.addPipe`).
  - Käfig-Zustand steht in Attributen am Käfig: `Tier` (0 = leer) und `Level`.
  - Prompt „Huhn einsperren“ (E): Besitzer, nah genug, Käfig leer, Huhn in der Hand.
  - Kauffläche `BuyPad` vor jedem Käfig:
    - grün = Legehuhn $50 (Platzhalter)
    - gelb = Upgrade (max. Level 10, dann grau „MAX“)
  - **Kaufflächen allgemein** ([[#Scripts|Pads]]): Ein Kauf pro Betreten. Der Server prüft alle 0,2 s, ob der Besitzer mittig auf einer Fläche steht. `Touched` wird nicht benutzt, weil es schon beim Streifen mit dem Arm kauft.
  - Produktion: Jede Sekunde legen die Hühner Eier, die Eier-Anzeige steigt. Alle 2 s schickt jeder Käfig **ein** sichtbares Ei los, das alle Eier seitdem trägt.
  - Beim Verlassen und beim [[Rebirth]] geht alles zurück auf Käfig 1.
- Client: Das Schild über jedem Käfig (Name, Level, Eier/s) kommt vom Server.

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Factory | `ServerScriptService.Systems.Factory` | Besitzer, Käfige kaufen, Huhn/Upgrade, Produktion |
| Pads | `ServerScriptService.Systems.Pads` | alle Kaufflächen (draufstellen = Aktion) |
| Main | `ServerScriptService.Main` | startet alles |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[ProximityPrompt]]
- [[Attribute]]

## Offene Punkte
- [ ] Mehrere Plots (Kopie von `Business`), wenn Rani so weit ist
- [ ] Huhn wieder aus dem Käfig nehmen
- [ ] Wie bekommt man bessere Hühner? (grüne Fläche verkauft immer nur das Legehuhn)

## Notizen
- Hühner kommen von den Kaufflächen oder aus [[Inventar und Hotbar]] (Start-Huhn). Der [[Shop]] verkauft keine Hühner (Ranis Entscheidung).
- Altes (Halle, Hochhaus, Deko-Eier) liegt in `ServerStorage.Archiv_Halle_alt`.
