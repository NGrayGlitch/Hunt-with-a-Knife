---
typ: system
status: fertig
erstellt: 2026-12-09
tags: [system]
---
# Tiere im Wald

## Ziel
Alle Tiere (Mobs) in `Workspace.Tiere` laufen im ganzen Wald herum, so wie früher nur die Kuh. Sie sind beim Laufen und im Stehen animiert, laufen nicht durch Bäume, Steine oder Mauern und verlassen den Wald nicht (Ranis Auftrag, 09.12.2026).

## Aufbau
- **Server** (`Mobs`): entscheidet für jedes Tier: stehen bleiben (Pause), neues Ziel im Wald, ist der Weg frei?
  - Ziel liegt immer im Wald: `Config.inForest` = Kreis um `Config.forest.center`, ohne das Spawn-Quadrat mit der Mauer (Abstand `edge` 30 zum Rand, `wall` 8 zur Mauer).
  - Weg frei: Blockcast gegen Hindernisse (alles im Workspace außer Boden, Wegen, Gras, Tieren und Spielern; dazu `Wald.Baeume` und große Deko wie Steine).
  - Pro Laufstück schreibt der Server Attribute ans Modell (`MobFrom`, `MobTo`, `MobYaw0`, `MobYaw1`, `MobT0`, `MobTurn`, `MobWalk`, `MobSpeed`, `MobFwd`). Am Ende setzt er das Modell ans Ziel. So bewegt er nicht jedes Frame hunderte Teile.
  - Beim Start werden die Tiere im Wald verteilt (`spawnBand` 15–200 Studs vor der Spawn-Mauer).
- **Client** (`HWKMobs`): bewegt und animiert jedes Tier aus den Attributen. Erst drehen, dann laufen, dann stehen.
  - Laufen: Beine schwingen (bei Vierbeinern diagonal), der Körper wippt, der Kopf nickt, der Schwanz wedelt.
  - Stehen: grasen (Kopf runter, kauen) und umschauen. Hühner und Vögel picken und schlagen ab und zu mit den Flügeln.
  - Die Gelenke findet das Script selbst über die Teilenamen (Beine, Kopf, Hals, Schwanz, Fluegel …). Neue Tiere brauchen deshalb keinen eigenen Code.
  - Weiter weg als 350 Studs: nur noch 4-mal pro Sekunde und ohne Kleinkram.
- **Animation per Script**, ohne hochgeladene Animationen (wie beim Karambit) → [[03_Luau-Wissen/Animation per Script mit Motor6D.Transform]].
- **Daten:** `Config.mobs.types` je Tierart (nach dem Namensanfang, z. B. `Kuh_Braun` → `Kuh`):

| Tier | Tempo (Studs/s) | Pause (s) | Laufstück (Studs) |
|---|---|---|---|
| Kuh | 3,5 | 2,5–7 | 10–32 |
| Schaf, Schwein | 4 | 2–6 | 8–28 |
| Reh | 6,5 | 1,5–5 | 14–40 |
| Hirsch | 6 | 2–6 | 14–40 |
| Huhn | 4,5 | 1–3,5 | 5–16 |
| Vogel | 5 | 0,8–3 | 5–16 |
| andere | 4 | 2–6 | 8–28 |

Neues Tier: Modell in `Workspace.Tiere` legen. Heißt es wie eine Art oben (z. B. `Schaf_Grau`), bekommt es deren Werte, sonst `default`.

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Mobs | `ServerScriptService.HWK.Mobs` | Ziel, Pause, Hindernis-Prüfung, Attribute |
| HWKMobs | `StarterPlayer.StarterPlayerScripts.HWKMobs` | Bewegung und Animation auf dem Client |
| Config | `ReplicatedStorage.HWK.Config` | `mobs`, `forest`, `inForest` |
| Main | `ServerScriptService.HWK.Main` | ruft `Mobs.init()` |

Alt: Die beiden `Umherlaufen`-Scripts der Kühe liegen in `ServerStorage.Archiv_Kuh_Umherlaufen`. Die Kühe liegen jetzt auch in `Workspace.Tiere`.

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[03_Luau-Wissen/Animation per Script mit Motor6D.Transform]]

## Offene Punkte
- [x] `Kuh_Weiss` fehlt in Studio (es gibt nur `Kuh_Weiss2`). Rani hat sie absichtlich gelöscht (09.12.2026).
- [ ] Tiere als Ziele für die [[Waffen]] (jagen, erlegen, sammeln)
- [ ] Mutationen bei Wetter, Monster in der Nacht → [[06_Ideen/Ideen und To-dos 08.12.2026]]

## Notizen
- Playtest 09.12.2026, 10 s gemessen:
  - Alle 12 Tiere sind gelaufen, keins war außerhalb des Walds (`Config.inForest`).
  - Aus der Nähe (25 Studs) bewegen alle ihre Beine, Köpfe usw.
  - Von weiter weg als 350 Studs gleiten sie nur, ohne Bein-Animation. Das ist Absicht (spart Leistung).
  - Konsole ohne Fehler.
