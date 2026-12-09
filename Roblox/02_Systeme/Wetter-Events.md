---
typ: system
status: fertig
erstellt: 2026-12-07
tags: [system]
---
# Wetter-Events

## Ziel
Ab und zu ein Wetter-Event. Lieber wenige Events, die richtig gut aussehen (Ranis Wunsch). Das erste Event ist der **Schneesturm**, nach Ranis Referenzbild.

## Aufbau
- **Server:** `Weather` wählt das Event und schreibt es an `workspace`:
  - `Weather` = Name des Events, z. B. `"Snowstorm"`, oder leer
  - `WeatherEnds` = Server-Zeit, zu der es endet
- **Ablauf** (`Config.weather`): das erste Event kommt nach 90 s, danach alle 5 bis 8 Minuten eins. Ein Schneesturm dauert 2 Minuten.
- **Client:** `HWKWorld` macht die ganze Optik und blendet sie über 5 s weich ein und aus:
  - **Schnee in der Welt:** feine Wind-Striche und weiche Flocken fallen schräg um die Kamera.
  - **Windböen:** Schneewolken ziehen über den Boden.
  - **Große Schneeflocken auf dem Bildschirm** wie im Referenzbild. Sie sind aus UI-Balken gebaut und brauchen kein hochgeladenes Bild.
  - **Licht:** Nebel, kaltes Licht, weniger Farbe, fast geschlossene Wolkendecke. Nachts bleibt der Nebel dunkel.
  - **Banner oben in der Mitte:** „SNOWSTORM“ mit Countdown, ähnlich den Event-Bannern im Referenzbild.
- **Wirkung aufs Spiel:** zurzeit nur Optik. Durch den Nebel sieht man weniger weit, laufen kann man normal.
- **Neues Event:** in `Config.weather.events` eintragen (`title`, `duration`). Dann in `HWKWorld` eigene Optik bauen und in `Sky` ein eigenes Licht anlegen, so wie `Sky.SNOW`.

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Weather | `ServerScriptService.HWK.Weather` | Zeitplan, `start(name)`, `stop()` |
| HWKWorld | `StarterPlayerScripts.HWKWorld` | Schnee, Flocken, Banner, Licht |
| Sky | `ReplicatedStorage.HWK.Sky` | `Sky.SNOW` (Licht im Schneesturm) |
| Main | `ServerScriptService.HWK.Main` | `Weather.init()` |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]] (Server entscheidet, Client zeigt an)
- Verwandt: [[Tag und Nacht]]

## Offene Punkte
- [x] Bug: Effekte weg nach Rein- und Rauszoomen → [[Bug Schneesturm-Effekte weg nach Zoomen]] (behoben 08.12.2026: Der Schnee-Kasten umschließt jetzt die Kamera)
- [ ] Regen hat dieselbe Ursache, noch nicht umgebaut
- [ ] Ein mit `/weather` gestartetes Event wird vom Zeitplan überschrieben
- [ ] Ranis Idee: Tiere bekommen bei Wetter Mutationen, z. B. Schnee-Kuh, Blitz-Huhn → [[Ideen und To-dos 08.12.2026]]
- [ ] Wind-Sound für den Schneesturm (es gibt noch keinen eigenen Sound dafür)
- [ ] Spielwirkung? z. B. langsamer laufen, mehr Gems für Tiere im Sturm
- [ ] Weitere Events, wenige und gute (z. B. Gewitter, Blutmond)
- [ ] Am Handy prüfen, ob der Schnee flüssig läuft

## Notizen
- Testen in Studio: im Playtest auf dem Server `require(game.ServerScriptService.HWK.Weather).start("Snowstorm")` ausführen. Oder an `workspace` die Attribute `Weather` = `Snowstorm` und `WeatherEnds` setzen.
- Playtest 07.12.2026: Schneesturm bei Tag, Abend und Nacht angesehen. Banner, Countdown, Flocken und Nebel laufen. Der Zeitplan hat den Sturm auch von selbst gestartet. Konsole ohne neue Fehler.
- Im MCP-Test rendert Studio nur wenige Frames. Deshalb wirkt der fallende Schnee auf den Test-Bildern dünner, als er im echten Spiel ist. Ein einzelner Schub mit 400 Flocken sah gut aus.
