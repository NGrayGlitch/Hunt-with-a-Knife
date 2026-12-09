---
typ: system
status: verworfen
erstellt: 2026-12-06
tags: [system]
---
# Rebirth

## Ziel
Neu anfangen und dafür dauerhaft mehr verdienen.

## Aufbau
- Client: Lila Knopf rechts (`StarterGui.MainUI.RightBar.RebirthButton`)
  - Er zeigt den Preis und „Rebirths: n · xBonus“.
  - Hell, wenn genug Geld da ist, sonst halb durchsichtig.
  - Ein Klick schickt nur `Remotes.Rebirth` ohne Daten.
- Server prüft: Besitzer? Genug Geld für `Config.rebirthPrice` ($5K, dann ×3)? Dann:
  - Geld und Eier auf 0, `Rebirths` +1
  - Kette leeren, Käfige zurück auf 1 (das Huhn in Käfig 1 bleibt, auf Level 1)
  - Hochhaus zurück auf 2 Stockwerke
- Bonus: +50 % Einkommen pro Rebirth (`Config.rebirthBonus`), über `Config.incomeMultiplier`
- Daten: `leaderstats.Rebirths`, noch ohne DataStore, also beim Verlassen weg

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Rebirth | `ServerScriptService.Systems.Rebirth` | prüfen und zurücksetzen |
| RebirthUi | `StarterPlayerScripts.UiController.RebirthUi` | Knopf rechts |
| Remote | `ReplicatedStorage.Remotes.Rebirth` | RemoteEvent |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[RemoteEvent]]

## Offene Punkte
- [ ] DataStore, damit Rebirths bleiben
- [ ] Sicherheitsabfrage „Wirklich?“ vor dem Rebirth

## Notizen
- Die Regeln sind ein Vorschlag, Rani kann ändern (siehe [[Spielkonzept Eier AG]]).
