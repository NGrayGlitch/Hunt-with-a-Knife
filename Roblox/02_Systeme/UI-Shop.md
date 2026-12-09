---
typ: system
status: fertig
erstellt: 2026-12-08
tags: [system]
---
# UI-Shop

## Ziel
Ranis Auftrag vom 08.12.2026:
- Die rote Kachel „Shop“ links öffnet einen Shop für **Robux-Items** und Ähnliches. Messer zeigt sie nicht mehr.
- Zurzeit gibt es dort nur den Karambit-Skin „Violette Kralle“ mit Vorschau, Preis und Ausrüsten. Später kommen weitere Items dazu.
- Messer kauft man nur noch am Messer-Stand (Taste E) → [[Messer-Shop]].
- Die eigene Kachel „Skins“ und das Fenster „Messer-Skins“ sind weg.

## Aufbau
- **Server:** nichts Neues. Skins prüft und tauscht `SkinService` → [[Skin-Shop]].
- **Client** (`HWKClient.ItemShop`):
  - Fenster im Stil des Knife Shops: goldener Kopf mit Titel „Shop“ und rotem X.
  - Liste mit Überschriften. Jetzt gibt es nur „Messer-Skins“, mit einer Karte pro Skin aus dem `SkinCatalog`. „Standard“ fehlt, das hat jeder.
  - Karte: pendelnde 3D-Vorschau, Name, Etikett „AUSGERÜSTET“, Beschreibung, Preis „R$ 199 (Test: gratis)“. Dazu ein Knopf: „Ausrüsten“ (grün) oder „Ablegen“ (grau, zurück zum normalen Karambit).
  - Unten steht gelb „Testphase: alles gratis“.
  - Die Karten entstehen erst beim ersten Öffnen, weil der Server die Skin-Modelle beim Start baut.
- **Kachel:** Symbol 🛒 (ein Emoji, weil es kein Einkaufswagen-Bild gibt). Ein Klick schließt den Knife Shop und öffnet oder schließt den UI-Shop. Mit E am Stand schließt sich der UI-Shop und der Knife Shop geht auf.
- **Daten:** keine eigenen. Besitz und Auswahl der Skins → [[Skin-Shop]].

### Später: neue Art von Items
- In `ItemShop` in `build()` eine weitere Überschrift wie „Messer-Skins“ anlegen, die Karten darunter. `LayoutOrder` bestimmt die Reihenfolge.
- Kauf mit Robux: `MarketplaceService:PromptProductPurchase` (Developer Product) oder `PromptGamePassPurchase` (Gamepass). Der Server bestätigt den Kauf. Im ganzen Spiel darf es nur **einen** `ProcessReceipt` geben (vorbereitet in `SkinService`).

## Scripts
| Script | Art | Ort | Aufgabe |
|---|---|---|---|
| ItemShop | ModuleScript | `StarterPlayer.StarterPlayerScripts.HWKClient.ItemShop` | Fenster und Karten, `toggle()` und `close()` |
| HWKClient | LocalScript | `StarterPlayer.StarterPlayerScripts.HWKClient` | Kachel „Shop“ ruft `ItemShop.toggle()`, der Messer-Stand ruft `ItemShop.close()` |
| SkinCatalog | ModuleScript | `ReplicatedStorage.HWK.SkinCatalog` | Liste der Skins (Name, Text, Preis) |
| EquipSkin | RemoteFunction | `ReplicatedStorage.HWK.Remotes.EquipSkin` | Ausrüsten und Ablegen, der Server entscheidet |

- Archiv: Das alte Skin-Fenster mit eigener Kachel liegt in `ServerStorage.Archiv_HWKSkins`.

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]] (Server entscheidet, Client zeigt an)
- Verwandt: [[Skin-Shop]], [[Messer-Shop]]

## Offene Punkte
- [ ] Robux-Kauf aktivieren (Schritte in [[Skin-Shop]])
- [ ] Weitere Items, z. B. aus Ranis UI-Vorlage: Server Luck, Bundles, Glücksrad, Gamepasses ([[05_Aufgaben/Backlog]], „Später“)
- [ ] Eigenes Bild für die Kachel statt Emoji?

## Notizen
- Playtest 08.12.2026 per MCP, mit echten Klicks:
  - Links gibt es nur noch die Kachel „Shop“, keine Kachel „Skins“.
  - Die Kachel öffnet den UI-Shop mit „Violette Kralle“, ohne Messer.
  - „Ausrüsten“: Das Karambit wird violett (Hand, Hotbar, StarterGear), dazu „AUSGERÜSTET“ und der Knopf „Ablegen“. „Ablegen“ führt zurück zu „Standard“.
  - Am Messer-Stand mit E: Knife Shop wie bisher. Kachel bei offenem Knife Shop: Der Knife Shop geht zu, der UI-Shop auf.
  - Konsole ohne Fehler. Gespeichert (Version 153).
