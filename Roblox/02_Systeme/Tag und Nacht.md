---
typ: system
status: fertig
erstellt: 2026-12-07
tags: [system]
---
# Tag und Nacht

## Ziel
Das Spiel wechselt von selbst zwischen Tag und Nacht, mit Morgen- und Abenddämmerung dazwischen. Optik nach Ranis Skizze: große Sonne, Wolken, großer Mond, Sterne.

## Aufbau
- **Zykluslänge:** 12 Minuten pro ganzem Tag. Davon sind 65 % hell (6 bis 18 Uhr, etwa 7,8 Minuten) und 35 % Abend, Nacht und Morgen (etwa 4,2 Minuten). Einstellbar in `Config.dayNight = { cycleMinutes = 12, dayShare = 0.65 }`.
- **Uhrzeit:** `Sky.clockAt(t)` rechnet sie aus der Server-Zeit (`workspace:GetServerTimeNow()`). Alle Spieler haben dieselbe Uhrzeit, ohne dass etwas übers Netz geschickt wird. Der Zyklus beginnt um 6 Uhr.
- **Licht je Tageszeit:** vier Stimmungen (Nacht, Morgen, Tag, Abend) mit weichen Übergängen. Je Stimmung sind festgelegt:
  - Umgebungslicht und Helligkeit
  - Atmosphäre: Farbe, Dunst, Dichte
  - Farbfilter (`HWK_WorldCC`)
  - Wolkenfarbe
  - Morgens und abends: orange-rosa Himmel und Wolken. Nachts: dunkelblau, Sterne.
- **Himmel:** dynamische Wolken (`Terrain.Clouds`), Mond (`Sky.MoonAngularSize` 26) und Sonne (16) größer als vorher, 4000 Sterne.
- **Client:** `HWKWorld` setzt jeden Frame `Lighting.ClockTime` und das Licht. Im Edit-Modus bleibt 14 Uhr, damit man in Studio gut bauen kann.
- **Testen in Studio:** Attribut `DebugClock` (Zahl, z. B. `18`) an `workspace` setzen, dann bleibt die Uhrzeit stehen. Wirkt nur in Studio.

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Sky | `ReplicatedStorage.HWK.Sky` | Uhrzeit aus Server-Zeit, Licht-Stimmungen, Schneesturm-Licht |
| HWKWorld | `StarterPlayerScripts.HWKWorld` | Uhrzeit, Licht und Wetter jeden Frame anwenden |
| Config | `ReplicatedStorage.HWK.Config` | `dayNight` |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- Verwandt: [[Wetter-Events]]

## Offene Punkte
- [ ] Tiere oder Boni abhängig von der Tageszeit? (z. B. seltene Tiere nur nachts)
- [ ] Laternen oder Lichter, die sich nachts einschalten

## Notizen
- Playtest 07.12.2026: Morgen (große Sonne, rosa Wolken), Abend, Nacht (blauer Himmel, Mond) per `DebugClock` angesehen. Danach lief die Uhrzeit ohne Attribut von selbst weiter: nachts etwa 29 Spielminuten in 10 Sekunden. Konsole ohne neue Fehler.
