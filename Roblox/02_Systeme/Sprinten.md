---
typ: system
status: fertig
erstellt: 2026-12-09
tags: [system]
---
# Sprinten

## Ziel
Besseres Sprinten (Ranis Auftrag, 09.12.2026): Arm-Animation in der Ego-Ansicht und Effekte auf dem Bildschirm, solange man sprintet (Speed-Linien nach Ranis Bild).

## Aufbau
- **Eingabe:** Shift halten (Tastatur), L3 umschalten (Controller), Knopf „SPRINT“ (nur bei Touch). Verliert das Fenster den Fokus, hört man auf.
- **Ausdauer:** max. `Config.maxStamina(Stamina)`. Beim Sprinten −20 pro Sekunde, sonst +25 pro Sekunde, 0,7 s nach dem Sprinten. Wer leer ist, sprintet erst wieder ab 25 %.
- **Tempo:** `Config.walkSpeed(Speed)`, beim Sprinten × 1,7 → [[Stats]].
- **Effekte (Client):**
  - Sichtfeld (FOV) geht weich auf 82.
  - Speed-Linien: 34 dunkle Spitzen von den Bildschirmrändern (`HWK_SpeedLines`), nach innen durchsichtig.
  - Ausdauer-Balken unter dem Fadenkreuz (`HWK_Stamina`), verschwindet, wenn er voll ist.
  - Arme in der Ego-Ansicht (in `HWKWeapons`): Die Waffe geht tiefer und schräg, beide Arme pumpen im Lauftakt. Ein Angriff oder Inspect hat Vorrang.
  - Kamera-Attribut `HWK_Sprint` (0–1) sagt anderen Scripts, wie stark gerade gesprintet wird.

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| HWKSprint | `StarterPlayer.StarterPlayerScripts.HWKSprint` | Eingabe, Ausdauer, Tempo, FOV, Linien, Balken |
| HWKWeapons | `StarterPlayer.StarterPlayerScripts.HWKWeapons` | Sprint-Haltung der Arme (`SPRINT_P`, `SPRINT_R`, `SPRINT_LP`) |
| Config | `ReplicatedStorage.HWK.Config` | `sprint` (mult, drain, regen, regenDelay, resume, fov) |

Alt: Ranis Sprint-Script (Shift: Tempo 16 → 28) liegt in `ServerStorage.Archiv_Sprint.Sprint_alt_Shift28`. `StarterPlayer.EnableMouseLockOption` ist aus, weil Shift sonst auch die Maus-Sperre (Shift-Lock) umschaltet.

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]

## Offene Punkte
- [ ] shortcut: Das Tempo setzt der Client am Humanoid (`WalkSpeed`). Gegen Cheater später auf dem Server prüfen oder die Character Controller Library nutzen (Roblox-Empfehlung).
- [ ] Am Handy testen (SPRINT-Knopf)

## Notizen
- Playtest 09.12.2026 mit Karambit: Die Sprint-Stärke steigt in 0,6 s auf 1. Die rechte Hand geht 0,3 Studs tiefer, die linke pumpt hoch und runter. Nach dem Loslassen ist nach 0,8 s die Ruhehaltung wieder da. Konsole ohne Fehler.
