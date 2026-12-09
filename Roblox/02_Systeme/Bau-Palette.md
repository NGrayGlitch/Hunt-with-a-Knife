---
typ: system
status: fertig
erstellt: 2026-12-06
tags: [system]
---
# Bau-Palette

## Ziel
Eine Fläche neben der Stadt mit vielen fertigen Teilen. Rani baut damit die Welt selbst zusammen. Danach programmiert Claude die Teile.
Stil nach Ranis Video: blockige Voxel-Props auf kleinen Gras-Inseln.

## Aufbau
- Ort: `Workspace.BauPalette`, östlich der Stadt (x ≈ 180–400, z ≈ -115–115)
- Kein Script. Alles ist verankert (Anchored).
- Benutzen in Studio: Teil oder Model anklicken, Strg+D, dann an die gewünschte Stelle ziehen.
- Bereiche:
  - `Bloecke`: 15 Materialien (Holz, Ziegel, Glas, Neon, Gold …) und 6 Formen (Block, Keil, Eckkeil, Zylinder, Kugel, Platte) in 13 Farben
  - `Bauteile`: Wand, Glasfassade, Fensterwand, Türwand, Bodenplatte, Dach, Treppe, Säule, Zaun, Leuchtreklame
  - `Deko`: Baum, Kirschbaum, Busch, Steine, Brunnen, Laterne, Bank, Blumenbeet, Schwebende Insel mit Wasserfall, Kleines Haus, Bürohaus, Geldstapel, Goldbarren, Eierkiste, Futtertrog, Holzkisten
  - `Huehner`: 16 Hühner nach Ranis Hühner-Evolution (siehe unten)
  - `Schilder`: Namensschilder und Hühner-Karten. Die gehören nicht zu den Teilen und werden beim Kopieren nicht mitgenommen.
- Teile auf Gras-Inseln: Das Model enthält die Insel. Wer nur den Baum will, wählt im Explorer die Teile ohne „Gras“ und „Erde“.

## Hühner-Evolution (Ranis Bild vom 06.12.2026)
| Level | Name | Seltenheit |
|---|---|---|
| 1–3 | Standard-Huhn, Fettes Huhn, Kohlehuhn | Gewöhnlich |
| 4–6 | Eisenhuhn, Diamanthuhn, Skeletthuhn | Ungewöhnlich |
| 7–9 | Terra-Huhn, Wasserhuhn, Feuerhuhn | Selten |
| 10–12 | Muskel-Huhn, Goldenes Huhn, Dönermann | Episch |
| 13–15 | Maler, Krieger, Pharao | Legendär |
| 16 | Emperor Time | Mythisch |

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| – | `Workspace.BauPalette` | nur Bauteile, kein Code |

## Benötigtes Wissen
- [[07_Ressourcen/Entwicklungs-Workflow]]

## Offene Punkte
- [ ] Rani baut die Welt mit der Palette
- [ ] Hühner-Evolution in die Config übernehmen. Im Spiel gibt es bisher nur Legehuhn, Goldhuhn und Diamanthuhn, siehe [[Eierfabrik]] und [[Shop]].
- [ ] Vor dem Veröffentlichen: Palette nach `ServerStorage` verschieben, damit Spieler sie nicht sehen

## Notizen
- Die Hühner sind aus Blöcken gebaut, keine Meshes. Bessere Modelle kommen eventuell später.
