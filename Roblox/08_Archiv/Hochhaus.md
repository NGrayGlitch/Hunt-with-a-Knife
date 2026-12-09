---
typ: system
status: verworfen
erstellt: 2026-12-06
tags: [system]
---
# Hochhaus

## Ziel
Die Base wächst sichtbar: Das Hochhaus startet mit 2 Stockwerken und wird bis 10 ausgebaut. Jedes Stockwerk bringt mehr Einkommen.

## Aufbau
- Welt:
  - `Workspace.Business.Tower`: wird vom Server neu gebaut
  - `Workspace.Business.FloorPad`: blaue Kauffläche an der Rückwand der Halle, rechts. Das ist direkt vor dem Hochhaus.
- Vorlagen:
  - `ServerStorage.Templates.TowerFloor`: Glas, Goldband, 4 Goldsäulen, 10 hoch
  - `ServerStorage.Templates.TowerTop`: Krone, goldenes Ei, $-Logo
  - Beide sind aus dem alten Hochhaus gebaut.
- Server:
  - `Tower.setFloors(n)` baut das Hochhaus mit n Stockwerken neu und setzt die Spitze obendrauf. Die Zahl steht im Attribut `Floors` an `Workspace.Business`.
  - Kauffläche: Stockwerk n+1 kostet `Config.floorPrice` ($250, dann ×2,2). Bei 10 Stockwerken zeigt sie „MAX“.
  - Bonus: +10 % Einkommen pro Stockwerk über 2 (`Config.floorBonus`). Er wirkt in der [[Verarbeitungskette]].

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Tower | `ServerScriptService.Systems.Tower` | Stockwerke bauen und kaufen |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[Attribute]]

## Offene Punkte
- [ ] Bau-Animation, wenn ein Stockwerk dazukommt
- [ ] Stockwerke von innen nutzbar machen (z. B. Meetings)

## Notizen
- „Stockwerke per Kauffläche, +10 %“ ist ein Vorschlag, Rani kann ändern (siehe [[Spielkonzept Eier AG]]).
- Das alte Hochhaus (100 hoch, ein Block) liegt in `ServerStorage.Archiv_Halle_alt`.
