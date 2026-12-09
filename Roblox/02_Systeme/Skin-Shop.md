---
typ: system
status: fertig
erstellt: 2026-12-08
tags: [system]
---
# Skin-Shop

## Ziel
Skins für das Karambit (Ranis Auftrag vom 08.12.2026, Vorlage und Modell in `Materialien/Reaver Carambit Model v1`):
- Jeder hat am Anfang das normale Karambit (Skin „Standard“).
- Zusätzlicher Skin: **Violette Kralle** (Modell aus `KarambitBuilder`).
- Fenster mit allen Skins, „Ausrüsten“ tauscht das Messer sofort, auch in der Hand. Es gibt immer nur ein Karambit. Der Skin bleibt nach dem Respawn.
- Jederzeit zurück zum normalen Karambit.
- **Jetzt:** alle Skins gratis (`TestModeFree = true`). **Später:** Kauf mit Robux (Developer Products).

## Aufbau
- **Server entscheidet** (`SkinService`):
  - Baut beim Start aus jedem Katalog-Eintrag mit `Colors` ein Skin-Tool. Grundlage ist eine Kopie des bisherigen Karambits. Dessen Teile werden durch das Builder-Modell ersetzt.
  - Das Builder-Modell wird automatisch angepasst: gleich groß wie das alte Karambit (Ring bis Spitze), Ring, Spitze und Griff an derselben Stelle. Deshalb passen Griff, Animationen und Schnitt-Trail ohne Änderung.
  - Das Tool heißt weiter `Karambit`. Angriff, Wurf, Abklingzeit und Effekte bleiben gleich.
  - `EquipSkin` prüft: Gibt es den Skin? Besitzt der Spieler ihn? Dann tauscht der Server das Karambit in StarterGear (Respawn), Backpack oder Hand. Er rüstet es wieder aus, wenn es in der Hand war.
  - Spieler-Attribut `EquippedSkin` = ausgerüsteter Skin. Tool-Attribut `SkinId` am Skin-Tool.
- **Client:** Seit 08.12.2026 stehen die Skins im [[UI-Shop]] (Kachel „Shop“ links, Modul `HWKClient.ItemShop`), Abschnitt „Messer-Skins“. Das alte Fenster mit der lila Kachel „Skins“ liegt in `ServerStorage.Archiv_HWKSkins`.
  - Eine Karte pro Skin, ohne „Standard“: pendelnde 3D-Vorschau, Name, Beschreibung, Preis in Robux. Dazu ein Knopf: „Ausrüsten“ oder „Ablegen“ (zurück zum normalen Karambit).
  - Unten der gelbe Hinweis „Testphase: alles gratis“. Die Meldung oben kommt vom Server.
- **Überall sichtbar:** Ego-Ansicht (Viewmodel), Hotbar-Bild, geworfenes Karambit (auch bei anderen Spielern), Tool in der Hand für andere.
- **Daten:** Besitz und Auswahl leben nur während der Sitzung. Nach dem Verlassen ist wieder „Standard“ ausgerüstet. Speichern kommt später.

### Neuen Skin anlegen
Einen Eintrag in `ReplicatedStorage.HWK.SkinCatalog` ergänzen. Mehr ist nicht nötig:
```lua
{
	Id = "GoldClaw",            -- eindeutig, ohne Leerzeichen
	Name = "Goldene Kralle",
	Description = "Kurzer Text für die Karte.",
	PriceRobux = 299,
	ProductId = nil,            -- später: ID des Developer Products
	Colors = { Blade = Color3.fromRGB(230, 190, 60), Violet = Color3.fromRGB(200, 40, 40) },
},
```
- `Colors = {}` heißt: Originalfarben aus dem Builder (violett).
- `Colors = nil` heißt: das bisherige Karambit-Modell. So ist „Standard“ gebaut.
- Farbnamen: `Blade`, `Engraving`, `Frame`, `FrameDark`, `Grip`, `GripRibs`, `VioletDark`, `Violet`, `VioletLight`, `Eye`, `Shadow` (siehe `KarambitBuilder.Config.Colors`).

### Später: Kauf mit Robux
1. Im Creator Dashboard pro Skin ein Developer Product anlegen, die ID bei `ProductId` eintragen.
2. Im `SkinCatalog`: `TestModeFree = false`.
3. In `SkinService.init` den markierten Block `ProcessReceipt` aktivieren. Achtung: Im ganzen Spiel darf es nur einen `ProcessReceipt` geben.
4. In `HWKClient.ItemShop` an der markierten Stelle `MarketplaceService:PromptProductPurchase` einbauen.
5. Vorher Besitz im DataStore speichern, sonst ist der Kauf nach dem Verlassen weg.

## Scripts
Anleitung: Welches Skript gehört in welchen Service?

| Script | Art | Ort | Aufgabe |
|---|---|---|---|
| SkinCatalog | ModuleScript | `ReplicatedStorage.HWK.SkinCatalog` | Liste der Skins, `TestModeFree`, `DefaultSkinId` (Server und Client lesen sie) |
| KarambitBuilder | ModuleScript | `ServerScriptService.HWK.KarambitBuilder` | baut das Krallen-Karambit aus Parts (Ranis Datei, unverändert bis auf den Kopf-Kommentar) |
| SkinService | ModuleScript | `ServerScriptService.HWK.SkinService` | Skins bauen, `EquipSkin` prüfen, Messer tauschen, `ProcessReceipt` (vorbereitet) |
| Main | Script | `ServerScriptService.HWK.Main` | `SkinService.init()` als Erstes, `SkinService.setup(player)` vor dem Startmesser |
| KnifeShop | ModuleScript | `ServerScriptService.HWK.KnifeShop` | `give` nimmt das Karambit mit Skin (`SkinService.template`) |
| EquipSkin | RemoteFunction | `ReplicatedStorage.HWK.Remotes.EquipSkin` | Client fragt, Server antwortet (ok, Text) |
| ItemShop | ModuleScript | `StarterPlayer.StarterPlayerScripts.HWKClient.ItemShop` | Skin-Karten im [[UI-Shop]] (seit 08.12.2026; vorher `HWKSkins`, jetzt in `ServerStorage.Archiv_HWKSkins`) |
| Assets | ModuleScript | `ReplicatedStorage.HWK.Assets` | `knifeModel(name, skin)` holt `KnifeModels.Karambit_<Id>` |
| UIKit, Fx, HWKWeapons, Hotbar | – | wie bisher | geben die Skin-Id weiter (Vorschau, Wurf, Viewmodel, Hotbar) |

- Die Skin-Modelle für die Clients (`ReplicatedStorage.HWK.KnifeModels.Karambit_<Id>`) baut der Server beim Start. In Studio liegen sie nicht.
- Im **StarterPack** liegt kein Messer. Der Server verteilt es (`KnifeShop.give`).
- Die Original-Dateien in `Materialien/Reaver Carambit Model v1` sind ein eigenständiges System. Sie hätten ein zweites Karambit ohne Angriff verteilt. Deshalb ist ihr Inhalt in das HWK-System eingebaut und nicht 1:1 kopiert.

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]] (Server entscheidet, Client zeigt an)
- Verwandt: [[Messer-Shop]], [[Waffen]]

## Offene Punkte
- [ ] Besitz und Auswahl im DataStore speichern (mit [[05_Aufgaben/Backlog|Daten speichern]])
- [ ] Robux-Kauf aktivieren (Schritte oben), Developer Products anlegen (Rani)
- [x] „Standard“ bleibt das bisherige Karambit, nicht das graue Krallen-Karambit aus der Vorlage (Ranis Entscheidung, 08.12.2026). Falls sich das ändert: beim Standard-Eintrag die grauen `Colors` aus der Original-Datei eintragen.
- [ ] Weitere Skins (auch für Shuriken und Machete?)

## Notizen
- Playtest 08.12.2026 per MCP, echte Klicks:
  - Fenster über die Kachel geöffnet.
  - „Violette Kralle“ mit dem Karambit in der Hand ausgerüstet: Messer sofort getauscht, Ego-Ansicht und Hotbar violett, Meldung „Violette Kralle ausgerüstet!“.
  - Geworfenes Karambit ist violett.
  - Respawn: Skin bleibt.
  - Zurück zu „Karambit“ klappt.
  - Immer genau ein Karambit, auch nach schnellem Hin- und Herwechseln.
  - Abgelehnt: unbekannte Id, falscher Typ, ungekaufter Skin ohne Testmodus.
  - Konsole ohne neue Fehler. Gespeichert (Version 142).
- 08.12.2026: Kachel „Skins“ und Fenster „Messer-Skins“ entfernt, die Skins stehen jetzt im [[UI-Shop]] (Ranis Auftrag). Playtest ok, Version 153.
- Das Krallen-Karambit ist auf etwa 0,53 seiner Builder-Größe verkleinert (rund 2 Studs statt 4). Die Studs-Noppen sieht man deshalb kaum.
