---
typ: system
status: verworfen
erstellt: 2026-12-06
tags: [system]
---
# Shop

## Ziel
Bunter Shop-Knopf links, Fenster mit Karten zum Kaufen.

> [!important] Ranis Entscheidung (06.12.2026)
> Der Shop ist **nur für Extras**: Robux-Items, evtl. Sachen, die man Free-to-Play erspielen kann, später evtl. Zusatz-Upgrades.
> **Nicht** für das normale Spielerlebnis. Base- und Hühner-Upgrades laufen über Kaufflächen in der Welt (draufstellen = kaufen).
> Umgesetzt am 06.12.2026: Hühner-Karten sind raus. Das Fenster zeigt „Bald hier: Robux-Items & Extras“.

**Stand jetzt:** Nur das leere Fenster (`StarterGui.MainUI.ShopPanel`, Label `List.Bald`). Das alte Shop-Modul und die RemoteFunction `BuyChicken` liegen in `ServerStorage.Archiv_Shop_Huehner`. Die Vorlage `Templates.ShopCard` bleibt für später.

## Aufbau
- Server: RemoteFunction `ReplicatedStorage.Remotes.BuyChicken`. Prüft Typ und Wert der Stufe, zieht Geld ab, gibt das Huhn ins Inventar. Antwort: „Gekauft!“, „Zu wenig Geld“ oder „Ungültig“.
- Client: eine Karte pro Huhn aus der Config (Farbe, Name, Eier/s, grüner Preis-Knopf). Die Antwort steht kurz auf dem Knopf.
- Daten: keine

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Inventory | `ServerScriptService.Systems.Inventory` | `BuyChicken` auf dem Server |
| Shop | `StarterPlayerScripts.UiController.Shop` | Karten bauen, Kauf anfragen |
| MainUI | `StarterGui.MainUI.ShopPanel` | Aussehen |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[RemoteFunction]]

## Offene Punkte
- [ ] Ranis Shop-Vorlage (Server Luck, Bundles, Glücksrad, Gamepasses) – Echtgeld nur über `MarketplaceService.ProcessReceipt`
- [ ] Reiter (Hühner / Mitarbeiter / Gamepasses)

## Notizen
- Gekaufte Hühner landen in [[Inventar und Hotbar]].
