---
typ: system
status: verworfen
erstellt: 2026-12-06
tags: [system]
---
# Geld und Eier

## Ziel
Zwei Zahlen, die man immer sieht: Geld ($) und Eier. Nur der Server ändert sie.

## Aufbau
- Server: `leaderstats` mit IntValues `Geld`, `Eier` und `Rebirths`; `add`, `get`, `trySpend` (zieht nur ab, wenn genug da ist)
- `Eier` = Eier, die gerade in der [[Verarbeitungskette]] stecken (steigt beim Legen, sinkt beim Verpacken)
- Geld kommt nur über die Einsammelplattform, × Bonus aus [[Hochhaus]] und [[Rebirth]]
- Client: Anzeige unten links (grün = Geld, gelb = Eier + Eier/s). Eier/s rechnet der Client aus den Käfig-Attributen aus.
- Große Zahlen werden gekürzt (1.5K, 2M, …) – `Format.number`
- Daten: kein DataStore – Geld ist beim Verlassen weg

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Config | `ReplicatedStorage.Shared.Config` | alle Zahlen (Preise, Eier/s, Eierpreis) |
| Format | `ReplicatedStorage.Shared.Format` | Zahlen kürzen, mit Selbsttest |
| Currency | `ServerScriptService.Systems.Currency` | setup, get, add, trySpend |
| Hud | `StarterPlayerScripts.UiController.Hud` | Anzeige unten links |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[leaderstats]]

## Offene Punkte
- [ ] Speichern mit DataStore
- [ ] IntValue reicht bis ca. 9 Trillionen – bei riesigen Zahlen später NumberValue

## Notizen
- Aus Eiern wird Geld in der [[Verarbeitungskette]].
