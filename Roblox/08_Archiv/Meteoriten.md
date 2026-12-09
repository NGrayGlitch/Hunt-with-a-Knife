---
typ: system
status: verworfen
erstellt: 2026-12-06
tags: [system]
---
# Meteoriten

## Ziel
Auf dem Landefeld neben der Spawnfläche landen regelmäßig Meteoriten in 3 Stufen, die man schnappen kann.

## Aufbau
- Welt: `Workspace.Map` (Hub, SpawnLocation, LandingZone), Folder `Workspace.Meteors`
- Server:
  - alle 6 s landet einer (Tween von schräg oben, mit Feuer), solange weniger als 6 frei herumliegen
  - Stufe per Zufall: Gewöhnlich 70 % (grau, 1/s), Selten 25 % (blau, 3/s), Episch 5 % (lila, 10/s)
  - Zustand im Attribut `State`: `Falling`, `Ground`, `Carried`, `Socket`; Stufe im Attribut `Tier`
  - Jeder Meteorit hat einen ProximityPrompt `Grab` (Text: Stufe und Einkommen)
- Client: nichts eigenes
- Daten: keine

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Meteors | `ServerScriptService.Systems.Meteors` | create, setGround, spawnWild, startLanding |
| Config | `ReplicatedStorage.Shared.Config` | Stufen (Name, Farbe, Einkommen, Chance, Größe), Intervall |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[TweenService]]
- [[ProximityPrompt]]

## Offene Punkte
- [ ] Mutationen, Wetter-Events, Rarity-Farben (siehe [[05_Aufgaben/Backlog]], „Später“)
- [ ] Aussehen: aktuell einfache Kugeln mit Licht

## Notizen
- Schnappen, Abstellen und Klauen: [[Tragen und Klauen]].
