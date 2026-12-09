---
typ: recherche
status: fertig
erstellt: 2026-12-05
tags: [recherche, tools, automatisierung]
---
# Entwicklungs-Workflow und Automatisierung

## 1. Roblox Studio MCP-Server (wichtigstes Werkzeug)
In Roblox Studio eingebaut. Damit kann Claude Code direkt in Studio arbeiten.

**Einschalten:** Studio → Assistant → … → Manage MCP Servers → *Enable Studio as MCP server*. Dort unter Quick connect *Claude Code* anschalten.

**Manuell (Windows):** Datei `.mcp.json` im Projektordner:
```json
{
  "mcpServers": {
    "Roblox_Studio": {
      "command": "cmd.exe",
      "args": ["/c", "%LOCALAPPDATA%\\Roblox\\mcp.bat"]
    }
  }
}
```
Danach Claude Code neu starten. Grüner Punkt in Studio = verbunden.

**Was Claude damit kann (Auswahl):**
- Scripts lesen, suchen, bearbeiten (`script_read`, `script_grep`, `multi_edit`)
- Spielbaum durchsuchen (`search_game_tree`, `inspect_instance`)
- Luau-Code ausführen (`execute_luau`)
- Playtest starten/stoppen, Ausgabe lesen, Screenshot (`start_stop_play`, `get_console_output`, `screen_capture`)
- Spieler steuern und Tasten drücken (Tests automatisieren)
- Modelle, Meshes, Animationen generieren, Assets suchen und einfügen
- Place speichern (`save_place`) – veröffentlicht **nie** automatisch

→ Damit kann Claude: Code schreiben → Playtest → Fehler lesen → fixen, in einer Schleife.

## 2. Rojo (Code als Dateien)
Synchronisiert Dateien auf dem PC mit Studio. Vorteil: Code liegt als `.luau`-Dateien vor, Git-Versionierung möglich.
- Installation über **Rokit** (Toolchain-Manager), dann Rojo-Plugin in Studio.
- `rojo serve` → Live-Sync.

## 3. Weitere Tools (später)
- **Wally:** Paketmanager für Luau-Bibliotheken
- **Selene:** findet Fehler im Code (Linter)
- **StyLua:** formatiert Code einheitlich
- **luau-lsp:** Autovervollständigung in VS Code
- **Git:** Versionen sichern

## 4. PhotoCraft (Bilder und Texturen für VFX)
- Bildbearbeitung (wie Photoshop), Open Source: https://github.com/storytold/photocraft
- Installiert am 2026-12-06: v0.24.1 portable in `%LOCALAPPDATA%\Programs\PhotoCraft`
- Als MCP-Server `photocraft` in Claude Code eingetragen (nur dieses Projekt). Claude darf den Projektordner lesen und nur nach `Assets/` schreiben.
- Zweck: Texturen und Flipbooks für ParticleEmitter, Beams und Trails erstellen.
- Mit offenem Fenster: in PhotoCraft unter *ArtCraft Launcher › Settings › AI agents* den Zugriff erlauben, sonst arbeitet Claude ohne Fenster im Hintergrund.

## 5. Claude-Code-Erweiterungen
Alle gelten für Ranis ganzen Account, also in jedem Chat. Stand 07.12.2026.

| Name | Was es macht | Wo es liegt |
|---|---|---|
| **Prompt Master** (eigene Mod) | Knopf „✨ Prompt Master“ über dem Eingabefeld: schreibt den groben Prompt im Eingabefeld in einen besseren um. „Undo“ holt den alten Text zurück. Kostet pro Klick einen kleinen Modell-Aufruf. | `C:\Users\rayro\.claude\plugin-sources\prompt-master` |
| **Fortschritt** (eigene Mod) | Zeigt „⏳ Fortschritt: X %“ über dem Eingabefeld und in der Statuszeile, solange Claude arbeitet. Gemessen an Claudes Aufgabenliste: erledigter Schritt = voll, laufender = halb. Am Ende „✅ 100 %“. | `C:\Users\rayro\.claude\plugin-sources\fortschritt` |
| **Ponytail** (Plugin von GitHub) | Claude schreibt so wenig Code wie möglich. Stufen `/ponytail lite`, `full`, `ultra`, aus mit „stop ponytail“. | `C:\Users\rayro\.claude\plugin-sources\ponytail-main` |

- Die beiden eigenen Mods haben eine Entwicklungs-Version im Mods-Ordner der Session (`C:\Users\rayro\.claude\dev-mods\…`). Nach Änderungen muss die Kopie in `plugin-sources` neu eingespielt werden.
- Ponytail kam als Zip, weil Git nicht installiert ist. Updates also neu herunterladen.
- **Node.js** (LTS) ist seit dem 06.12.2026 installiert, Ponytails Hooks brauchen es.

## 6. Erfahrungen mit dem Studio-MCP
- Während eines Playtests kann Claude den Place nicht bearbeiten („Edit datamodel is not available in Play mode“). Erst stoppen.
- Im Test rendert Studio nur wenige Frames. Partikel wirken deshalb dünner als im echten Spiel, und `RenderStepped` feuert kaum. Für Tests `Heartbeat` nehmen.
- BillboardGuis (z. B. Schadenszahlen über Figuren) sind auf `screen_capture`-Bildern nicht zu sehen. Per Code prüfen.
- Die Spielfigur dreht sich immer zur Kamera. Zum Testen den Spieler so hinstellen, dass das Ziel in Blickrichtung liegt.
- **Partikel:** Roblox simuliert einen ParticleEmitter nur, solange sein Teil im Bild ist. Effekte, die der Kamera folgen (Schnee, Regen), brauchen deshalb ein Teil, das die Kamera umschließt. Im MCP-Test fällt so ein Fehler oft nicht auf. → [[Bug Schneesturm-Effekte weg nach Zoomen]]

## 7. Am Handy testen
Stand 08.12.2026, nach der Roblox-Doku (Quellen unten).

**A) Auf dem echten Handy** (nur so sieht man Leistung, Bedienung und Lesbarkeit wirklich):
1. In Studio **veröffentlichen**: *File › Publish to Roblox*. Das macht nur Rani. Claudes `save_place` speichert nur eine Version, auf dem Handy kommt davon nichts an.
2. Das Spiel bleibt dabei privat. Spielen können nur Rani, Leute mit Edit-Zugriff und eingeladene Early Testers. Öffentlich wird es erst mit „Release“ (Fragebogen zu Inhalten). Das ist zum Testen nicht nötig.
3. Auf der Spielseite (Creator Dashboard › Spiel öffnen) auf **Favorit** tippen.
4. Auf dem Handy die Roblox-App öffnen, mit demselben Konto. Unter **Favoriten** das Spiel starten.
5. Nach jeder Änderung in Studio neu veröffentlichen, sonst spielt das Handy den alten Stand.

**B) Device Simulator in Studio** (schnell, ohne Veröffentlichen):
- *Test › Device*: Handy-Modell und Hochformat oder Querformat wählen, dann Play.
- Zeigt Bildschirmgröße, Touch-Knöpfe und UI-Layout. Leistung zeigt er nicht, und die Speicherwerte sind stark übertrieben.
- Claude kann ihn per MCP steuern (Skill `rbx-device-simulator-lua`) und Screenshots machen.

**Worauf achten** (Roblox-Doku):
- Sind Knöpfe groß genug zum Tippen? Verdecken Fenster die Touch-Steuerung?
- Ist Text am Handy lesbar? Liegt etwas unter der Kamera-Aussparung oder am runden Rand?
- 10–15 Minuten spielen: Wird es langsamer, weil das Handy warm wird?
- Leistung: im Roblox-Menü *Einstellungen › Performance Stats* einschalten.
- Auch mit mobilen Daten testen, nicht nur im WLAN.

**In Hunt with a Knife:** Den grünen „+“-Knopf für Test-Coins gibt es nur in Studio. Auf dem Handy startet man deshalb mit 100 Coins.

Quellen: create.roblox.com/docs/performance-optimization/test-on-hardware, …/studio/testing-modes, …/production/publishing/publish-games-and-places

## Empfohlene Reihenfolge
1. Studio MCP aktivieren (sofort, kein Extra-Programm nötig)
2. Spielidee festlegen, Prototyp direkt über MCP bauen
3. Wenn das Projekt wächst: Rojo + Git dazu

## Quellen
- create.roblox.com/docs/studio/mcp
- create.roblox.com/docs/projects/external-tools
- DevForum: Studio MCP Server Updates (Feb 2026)
