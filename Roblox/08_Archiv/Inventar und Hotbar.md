---
typ: system
status: verworfen
erstellt: 2026-12-06
tags: [system]
---
# Inventar und Hotbar

## Ziel
Eigene bunte Hotbar unten (Tasten 1–6) und ein Inventar-Fenster, das man mit **^** öffnet (auf US-Tastatur `` ` ``) oder mit dem Knopf links.

## Aufbau
- Server: Liste der Hühner pro Spieler (`owned`). Jedes Huhn ist ein Tool im Backpack (kleines Huhn in der Hand). Nach dem Respawn baut der Server die Tools neu.
- Jeder Spieler bekommt 1 Legehuhn geschenkt.
- Client:
  - Roblox-Standard-Hotbar ist aus (`SetCoreGuiEnabled(Backpack, false)`)
  - Slots zeigen Farbe und Namen; gelber Rand = in der Hand
  - Klick oder Taste 1–6 = in die Hand nehmen / weglegen
  - Inventar zeigt alle Gegenstände als Raster
- UI liegt als echte Instanzen in `StarterGui.MainUI` (in Studio anpassbar); Vorlagen in `MainUI.Templates` sind unsichtbar und werden geklont

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Inventory | `ServerScriptService.Systems.Inventory` | Hühner-Liste, Tools bauen, `takeHeld`, Kauf-Remote |
| UiController | `StarterPlayerScripts.UiController` | Fenster öffnen/schließen, UI-Skalierung |
| InventoryUi | `StarterPlayerScripts.UiController.InventoryUi` | Hotbar, Inventar, Tasten |
| MainUI | `StarterGui.MainUI` | Aussehen der UI |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[Tool]]
- [[UserInputService]]

## Offene Punkte
- [ ] Taste ^ auf deutscher Tastatur in echt testen (getestet wurde per MCP mit Backquote)
- [ ] Mehr als Hühner ins Inventar (z. B. Boosts, Gegenstände)
- [ ] Auf dem Handy: Hotbar-Größe prüfen

## Notizen
- Gekauft wird im [[Shop]], eingesetzt in der [[Eierfabrik]].
