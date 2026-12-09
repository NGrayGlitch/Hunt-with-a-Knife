---
typ: system
status: verworfen
erstellt: 2026-12-06
tags: [system]
---
# Tragen und Klauen

## Ziel
Die Kernschleife: Meteorit schnappen → über dem Kopf tragen (langsamer) → auf eigenen Sockel stellen. Klauen vom Sockel eines anderen Spielers. Wer einen Träger berührt, bringt ihn dazu, den Meteoriten fallen zu lassen.

## Aufbau
- Server (Autorität, alles wird geprüft):
  - Ein Handler für `ProximityPromptService.PromptTriggered`: `Grab` → `pickUp`, `Place` → `place`
  - `pickUp`: trägt nichts, Meteorit liegt (`Ground`) oder steht auf einem Sockel (`Socket`), Abstand ≤ 12. Meteorit wird per WeldConstraint über den Kopf geschweißt, WalkSpeed 16 → 10
  - Klauen = `pickUp` von einem fremden Sockel; Prompt dort hat 1 s Haltezeit
  - `place`: nur auf eigenem Plot, Sockel frei, Abstand ≤ 12
  - `drop`: legt den Meteoriten per Raycast auf den Boden; passiert bei Berührung, Tod, Respawn, Verlassen
  - Berührung: alle 0,1 s Abstand Träger ↔ andere Spieler < 4,5. Auf dem eigenen Plot ist man sicher
- Client: nichts eigenes
- Daten: Tabelle `carrying[player] = meteor` (nur im Modul)

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Carry | `ServerScriptService.Systems.Carry` | pickUp, place, drop, Berührung |
| Main | `ServerScriptService.Main` | ruft `Carry.init`, `setupPlayer`, `drop` beim Verlassen |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[ProximityPrompt]]
- [[WeldConstraint]]
- [[Raycast]]

## Offene Punkte
- [ ] Berührung mit echtem 2. Spieler testen (Studio: Test → Clients and Servers mit 2 Spielern)
- [ ] Eigenen Meteoriten nimmt man mit „Nehmen“ (zum Umstellen); Fremde sehen ebenfalls „Nehmen“ statt „Klauen“
- [ ] Rückmeldung fürs Klauen (Sound, Text) fehlt

## Notizen
- Nutzt `Plots.isNear` und `Plots.isOnOwnPlot` aus [[Plots und Sockel]], `Meteors.setGround` aus [[Meteoriten]].
