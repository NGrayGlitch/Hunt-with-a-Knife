---
typ: system
status: fertig
erstellt: 2026-12-09
tags: [system]
---
# Stats

## Ziel
Jeder Spieler hat vier Werte, die man steigern kann: **Strength** (Kraft), **Speed** (Geschwindigkeit), **Health** (Leben) und **Stamina** (Ausdauer). Man trainiert sie im [[Gym]]. Ein Stats-Menü links zeigt sie an (Ranis Auftrag, 09.12.2026).

## Aufbau
- **Server** (`Stats`): Die Werte sind Attribute am `Player` (`Strength`, `Speed`, `Health`, `Stamina`), Start 1, höchstens 100 (`Config.statMax`).
  - `Stats.add(player, name, n)` erhöht einen Wert und bleibt im Bereich 1–100. Ein falscher Name löst einen Fehler aus (assert).
  - Health setzt sofort und nach jedem Respawn `MaxHealth` am Humanoid.
- **Wirkung** (Formeln in `Config`, Server und Client nutzen dieselben):

| Stat | Wirkung | bei 1 | bei 100 | Formel |
|---|---|---|---|---|
| Strength | Schaden aller Waffen | ×1,00 | ×2,98 | `damageMult` = 1 + (n−1)·0,02 |
| Speed | Lauftempo | 16 | 30,85 | `walkSpeed` = 16 + (n−1)·0,15 |
| Health | max. Leben | 100 | 595 | `maxHealth` = 100 + (n−1)·5 |
| Stamina | Sprint-Energie | 100 | 595 | `maxStamina` = 100 + (n−1)·5 |

  - Strength: `Weapons.hit` nimmt den Schaden mal `damageMult`, vor dem Headshot-Bonus. Gerundet, mindestens 1 → [[Waffen]].
  - Speed und Stamina nutzt das Sprinten → [[Sprinten]].
- **Stats-Menü** (Client): grüne Kachel „Stats“ mit 💪 links unter „Shop“ und „Settings“.
  - Fenster wie „Settings“ (goldener Kopf, dunkler Körper, rotes X). 4 Karten im 2×2-Raster, je mit Name, großer Zahl, Wirkung (z. B. „Damage x1.02“, „Walk speed 16.2“), wo man trainiert, und Balken bis 100.
  - Die Zahlen ändern sich live, auch bei offenem Fenster (die Zahl hüpft kurz).
  - Eine Kachel schließt die Fenster der anderen Kacheln.
  - Alle Texte im Spiel auf Englisch.

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Stats | `ServerScriptService.HWK.Stats` | Werte setzen und erhöhen, MaxHealth |
| Main | `ServerScriptService.HWK.Main` | ruft `Stats.setup(player)` |
| Weapons | `ServerScriptService.HWK.Weapons` | Schaden × Strength |
| StatsMenu | `StarterPlayerScripts.HWKClient.StatsMenu` | Fenster mit den 4 Karten |
| HWKClient | `StarterPlayerScripts.HWKClient` | Kachel „Stats“ (Menü-Raster jetzt 2 Reihen hoch) |
| Config | `ReplicatedStorage.HWK.Config` | `statNames`, `statMax`, Formeln, `gym`, `sprint` |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]] (Server entscheidet, der Client zeigt nur an)

## Offene Punkte
- [ ] **Speichern** (DataStore): Jetzt fangen alle Stats nach jedem Beitritt wieder bei 1 an. Es gibt im Spiel noch gar kein Speichern.
- [ ] Training für Health und Stamina (bisher kein Gerät, im Menü steht „Training coming soon“)
- [ ] Balance: Bei 100 macht man fast 3-fachen Schaden und läuft fast doppelt so schnell. Passt das?

## Notizen
- Playtest 09.12.2026: Ein echter Klick auf die Kachel öffnet das Fenster, X schließt es. Beim Curl stieg Strength auf 12. Konsole ohne Fehler.
  - Nicht einzeln geprüft: ob die Zahl bei offenem Fenster hüpft.
