---
typ: system
status: fertig
erstellt: 2026-12-07
tags: [system]
---
# Verkaufs-Shop

## Ziel
Tiere verkaufen und dafür [[Geld und Gems|Gems]] bekommen.

## Aufbau
- Welt (neu 08.12.2026, nach Ranis Vorlagen-Stand): „Animal Market“. Holzstand mit blau-weißem Streifendach, Laterne und Kisten, Holzschild „ANIMAL MARKET / SELL ANIMALS FOR GEMS“. Auf der Theke liegen Gems und ein Hase, vorne hängt das Schild „SELL ANIMALS FOR 💎“. Südlich vom Knife Shop (`Workspace.HWK_Spawn.SellShop`). Der alte Stand liegt in `ServerStorage.Archiv_Staende`.
- **Verkaufen:** auf die blaue, gestrichelte Fläche vor dem Stand laufen (`SellShop.TouchZone.TouchPart`). Dann fragt ein Fenster „Sell all N animals for X gems?“ mit **CANCEL** (grau, links) und **SELL** (rot, rechts), nach Ranis Skizze. Nach SELL springen 8 Gems aus dem Knopf und fliegen zur Gem-Anzeige unten links (`gemBurst` in `SellDialog`). Ohne Tiere steht dort „You have no animals to sell.“ mit OK. Runtergehen schließt das Fenster. Kein E (beides Ranis Entscheidung, 08.12.2026).
- Client: `HWKClient` merkt das Betreten mit `Config.inZone` und öffnet `HWKClient.SellDialog`. SELL ruft die RemoteFunction `SellAnimals`.
- Server: Tiere liegen als IntValues in `player.Animals` (pro Tierart die Anzahl). Der Server prüft den Abstand zur Fläche (höchstens `Config.shopRange`). Dann rechnet `SellShop.sellAll` Anzahl × `Config.animals[name].gems`, setzt auf 0 und schickt eine Meldung.
- Client: Meldung oben in der Mitte, Tierzahl im HUD.

| Tier | Gems |
|---|---|
| Hase | 5 |

**Platzhalter:** Jeder Spieler startet mit 3 Hasen (`Config.testAnimals`), damit man verkaufen kann. Entfernen, sobald es Tiere im Wald gibt.

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| SellShop | `ServerScriptService.HWK.SellShop` | Tiere anlegen, verkaufen |
| Notify | `ReplicatedStorage.HWK.Remotes.Notify` | RemoteEvent für Meldungen |
| SellAnimals | `ReplicatedStorage.HWK.Remotes.SellAnimals` | RemoteFunction: verkaufen nach SELL |
| SellDialog | `StarterPlayerScripts.HWKClient.SellDialog` | Fenster „Verkaufen?“ (Client) |

## Offene Punkte
- [ ] Echte Tiere im Wald
- [ ] Tiere auf den Plot stellen (bringt Geld)
- [ ] Einzeln verkaufen statt alle?

## Notizen
- Playtest 07.12.2026: 3 Hasen → +15 Gems, nochmal verkaufen → „Du hast keine Tiere“.
- Playtest 08.12.2026 (neuer Stand): auf die Fläche gestellt → 3 Hasen verkauft, +15 Gems.
- Ab Version 168 fragt ein Fenster nach, bevor verkauft wird (Ranis Wunsch). Playtest: „Sell all 3 animals for 15 gems?“ → SELL → 0 Hasen, +15 Gems. Ohne Tiere nur OK. Runtergehen schließt das Fenster.
