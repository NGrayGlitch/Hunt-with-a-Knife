---
typ: system
status: verworfen
erstellt: 2026-12-06
tags: [system]
---
# Währung Sternenstaub

## Ziel
Eine Währung, die jeder Spieler immer oben am Bildschirm sieht. Nur der Server ändert sie.

## Aufbau
- Server: `leaderstats` (Folder) mit IntValue `Sternenstaub`; `add` und `trySpend` (zieht nur ab, wenn genug da ist)
- Client: LocalScript baut ein ScreenGui oben in der Mitte und liest `leaderstats` (ändert nichts)
- Daten: kein DataStore im Prototyp – Geld ist beim Verlassen weg

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Config | `ReplicatedStorage.Shared.Config` | Name der Währung, Startgeld, alle Zahlen |
| Currency | `ServerScriptService.Systems.Currency` | setup, get, add, trySpend |
| CurrencyHud | `StarterPlayer.StarterPlayerScripts.CurrencyHud` | Anzeige oben |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[leaderstats]]

## Offene Punkte
- [ ] Speichern mit DataStore (siehe [[05_Aufgaben/Backlog]])
- [ ] Große Zahlen kürzen (1.2K, 3.4M)

## Notizen
- Einkommen wird in [[Plots und Sockel]] jede Sekunde ausgezahlt.
