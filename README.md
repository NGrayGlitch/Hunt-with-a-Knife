# Hunt-with-a-Knife
This is the Code Repo for my Roblox Game Hunt with a Knife

## Karambit (Blocky-Modell)

![Vorschau des Karambits](docs/karambit/vorschau.png)

Ein Karambit im Roblox-Blocky-Stil, gebaut nur aus Parts und WedgeParts mit Studs:
silberne Krallenklinge mit drei Zacken und dunkler Gravur, violetter Schnabel und
Verlauf, schwarze Griffwicklung mit Rillen, achteckiger Fingerring.

| Datei | Inhalt |
| --- | --- |
| `models/Karambit.rbxmx` | Fertiges Tool zum direkten Einfügen in Roblox Studio |
| `src/ReplicatedStorage/KarambitBuilder.lua` | ModuleScript, das das Messer per Code baut (Farben, Größe usw. einstellbar) |
| `src/ReplicatedStorage/SkinCatalog.lua` | Liste der Messer-Skins für den Shop |
| `src/ServerScriptService/SkinService.server.lua` | Server: verteilt die Messer, rüstet Skins aus |
| `src/StarterPlayer/StarterPlayerScripts/SkinShopClient.client.lua` | Shop-Oberfläche |
| `assets/StudTexture.png` | Optionale Studs-Textur für deutlich sichtbare Studs |
| `tools/karambit/` | Export-Skript, das die `.rbxmx` aus dem Lua-Modul neu erzeugt |

### Skin-Shop (Testmodus: kostenlos)

Jeder Spieler startet mit dem normalen Karambit (Skin „Karambit“, schlichter Stahl).
Über den Button **Shop** unten links öffnet sich ein Fenster mit allen Skins
(Vorschau, Name, Preis). Mit **Ausrüsten** wird das Messer sofort gegen den Skin
getauscht, auch wenn man es gerade in der Hand hält, und bleibt nach dem Respawn erhalten.
Der Skin „Violette Kralle“ ist das Modell oben. Im Testmodus ist alles kostenlos.

Einrichten in Studio (Namen genau so übernehmen):

| Datei | Wohin | Typ |
| --- | --- | --- |
| `src/ReplicatedStorage/KarambitBuilder.lua` | ReplicatedStorage › `KarambitBuilder` | ModuleScript |
| `src/ReplicatedStorage/SkinCatalog.lua` | ReplicatedStorage › `SkinCatalog` | ModuleScript |
| `src/ServerScriptService/SkinService.server.lua` | ServerScriptService › `SkinService` | Script |
| `src/StarterPlayer/StarterPlayerScripts/SkinShopClient.client.lua` | StarterPlayer › StarterPlayerScripts › `SkinShopClient` | LocalScript |

Wichtig: Im `StarterPack` darf dann **kein** Karambit liegen, der Server verteilt die Messer selbst.

- Neue Skins: in `SkinCatalog.lua` einen Eintrag mit eigenen Farben ergänzen.
- Später für Robux verkaufen: `TestModeFree = false`, pro Skin ein Developer Product
  anlegen und die ID bei `ProductId` eintragen; die Kauf-Stelle ist in `SkinService`
  vorbereitet (`ProcessReceipt`). Besitz und Auswahl werden noch nicht gespeichert
  (dafür fehlt ein DataStore), nach dem Neubeitritt gilt wieder der Standard-Skin.

### Nur das Messer benutzen (ohne Shop)

**Variante A – Datei einfügen (am schnellsten)**
1. Im Explorer mit Rechtsklick auf `StarterPack` → *Insert from File…*
2. `models/Karambit.rbxmx` wählen. Das Tool „Karambit“ ist sofort ausrüstbar.

**Variante B – per Code bauen**
1. In `ReplicatedStorage` ein ModuleScript `KarambitBuilder` anlegen und den Inhalt von
   `src/ReplicatedStorage/KarambitBuilder.lua` hineinkopieren.
2. In einem Script in `ServerScriptService`:
   ```lua
   local KarambitBuilder = require(game.ReplicatedStorage.KarambitBuilder)
   KarambitBuilder.buildTool().Parent = game.StarterPack

   -- oder als verankertes Schaumodell (z. B. für einen Shop):
   -- KarambitBuilder.buildModel(CFrame.new(0, 5, 0)).Parent = workspace
   ```

### Studs

Roblox-Studs (`SurfaceType.Studs`) sind immer 1×1 Stud groß. Auf einem 4 Studs langen
Messer mit vielen schmalen Keilen sieht man sie deshalb nur teilweise (Bild oben links).
Für ein feines, überall sichtbares Studs-Muster (Bild oben rechts):

1. In Studio: *View → Asset Manager → Bulk Import* und `assets/StudTexture.png` hochladen.
2. Rechtsklick auf das Bild → *Copy ID to Clipboard*.
3. Die ID in `KarambitBuilder.lua` eintragen: `StudTexture = "rbxassetid://DEINE_ID"`.

Mit gesetzter Textur bekommen alle Seitenflächen eine `Texture`. Die Kachelgröße legt
`StudTextureSize` fest (Standard 0,25 Studs).

### Anpassen

Alle Einstellungen stehen oben in `KarambitBuilder.lua` unter **EINSTELLUNGEN**:

- `Scale`: Gesamtgröße. Bei `1` ist das Messer etwa 4 Studs lang, bei `0.75` etwa 3 Studs.
- `Colors`, `Material`, `Reflectance`: Farben und Oberfläche.
- `Thickness`: Dicke der einzelnen Bereiche.
- `Grip`: Haltepunkt und Winkel in der Hand. Voreingestellt ist der Karambit-Griff:
  Ring oben, Klinge unten aus der Faust nach vorne gebogen.

Die Form steht unter **MODELLDATEN**. Jeder Eintrag ist einem Bereich zugeordnet
(Klinge, Zacken, Gravur, Schnabel, Griff, Ring) und kommentiert. In Studio liegen die
Teile in gleichnamigen Modellen im Tool.

### Technische Daten

- 95 Teile (39 Blöcke, 56 Keile), alle per Weld mit `Handle` verbunden.
- Alle Teile sind `CanCollide = false`, alle außer `Handle` sind `Massless`.
- `CanTouch` ist nur bei Klinge, Zacken und `Handle` an. Damit kann man Treffer über
  `Touched` an der Klinge erkennen.

### `.rbxmx` neu erzeugen

Nach Änderungen an `KarambitBuilder.lua` (benötigt Python 3.9+):

```bash
pip install lupa shapely
python tools/karambit/export.py --check
```

Das Skript führt das Lua-Modul mit einer kleinen Roblox-API-Nachbildung aus, schreibt
`models/Karambit.rbxmx` und prüft, ob sich Flächen überlappen, die im Spiel flimmern
würden.
