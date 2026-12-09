---
typ: protokoll
status: fertig
erstellt: 2026-12-07
tags: [aufgaben]
---
# Chat-Verlauf 06. bis 07.12.2026

Was in diesem langen Claude-Chat passiert ist, der Reihe nach. Details stehen in den verlinkten Notizen und im [[05_Aufgaben/Changelog]].

## 06.12.2026: Werkzeuge einrichten
- **Prompt-Master-Mod** gebaut: Ein Knopf „✨ Prompt Master“ über dem Eingabefeld schreibt einen groben Prompt in einen besseren um. Mit „Undo“ kommt der alte Text zurück. Später gab es einen Fix, weil das Umschreiben nach 10 s abbrach. → [[07_Ressourcen/Entwicklungs-Workflow#5. Claude-Code-Erweiterungen|Workflow]]
- **Ponytail** installiert (Plugin: „so wenig Code wie möglich“). Dafür war **Node.js** nötig, das ist jetzt auch installiert.
- **TikTok-Video** „How to make VFX using claude“: Claude konnte es nicht ansehen (Login-Sperre). Rani wollte die App aus dem Video: **PhotoCraft**. Installiert und als MCP-Server eingetragen. → [[07_Ressourcen/Entwicklungs-Workflow#4. PhotoCraft (Bilder und Texturen für VFX)|Workflow]]
- **Referenzspiele** recherchiert: Chicken Farm und Steal an Egg → [[07_Ressourcen/Referenzspiele Chicken Farm und Steal an Egg]]
- **Roblox-Studio-MCP** in Claude Code eingetragen. Danach war ein Neustart nötig.
- **Erster Prototyp „Meteoriten“** (in einer eigenen Session gebaut), danach Umbau zur **Eier AG**. Beides ist inzwischen verworfen → [[08_Archiv/Archiv]]

## 07.12.2026: Neue Richtung „Hunt with a Knife“
1. **Neue Grundlage:** Rani verwirft die Fisch-Idee. Es wird die Karambit-Idee, erweitert auf Messer allgemein: viele Messer, Tiere jagen, Messer upgraden.
2. **Eier AG entfernt** (Ranis Entscheidung): in Studio nach `ServerStorage.Archiv_EierAG`, Notizen nach `08_Archiv`. Version 36.
3. **Prompt Master für alle Chats** installiert.
4. **Namensideen:** Claude schlägt u. a. „Blade Hunters“ vor. Rani wählt **Hunt with a Knife** und beschreibt das Spiel: Fläche mit Wald drumherum, Tiere jagen, Shop im Spawn, Tier auf den Plot (Geld) oder verkaufen (Gems), Gems für Messer-Upgrades. → [[01_Spiel/Spielkonzept]]
5. **Erster Prototyp:** zwei Shops (kaufen und verkaufen), Geld und Gems im HUD, Karambit, Shuriken und Machete in der Hotbar. Version 54. → [[Messer-Shop]], [[Verkaufs-Shop]], [[Geld und Gems]]
6. **Optik und Waffen:** schönere Messer und Stände, Zuschlagen und Werfen mit Treffer-Effekt, Übungspuppe, HUD-Felder beschriftet. Rani hatte gefragt, was das orange Hasen-Feld bedeutet: Es zählt die Tiere, die man dabei hat. Version 58. → [[Waffen]]
7. **Karambit neu:** detailliertes Modell, Rückhandgriff, eigene Schlag-Animation per Script, Trail und Treffer-VFX in Cyan und Lila. Version 61. Gelernt: [[03_Luau-Wissen/Animation per Script mit Motor6D.Transform]]
8. **Fortschritts-Mod** gebaut und für alle Chats installiert: Über dem Eingabefeld steht „⏳ Fortschritt: X %“, während Claude arbeitet. → [[07_Ressourcen/Entwicklungs-Workflow#5. Claude-Code-Erweiterungen|Workflow]]
9. **Headshots, Tag und Nacht, Schneesturm, neues Shop-UI und HUD** nach Ranis drei Bildern. Version 78. → [[Waffen]], [[Tag und Nacht]], [[Wetter-Events]], [[Messer-Shop]], [[07_Ressourcen/Referenzbilder]]
10. **Shop-Kachel:** Rani entscheidet, dass man Messer **nur am Stand** kaufen kann.
11. **Alles in Obsidian übertragen** (diese Notiz).

## Ranis Fragen und die Antworten
| Frage | Antwort |
|---|---|
| Ersetzt die Messer-Idee die Eier AG? | Ja, Rani hat sie entfernen lassen. |
| Bleiben die alten NPC-Shops? | Ja, unverändert. Sie melden weiter den Fehler wegen `ServerStorage.Modules`. |
| Platzhalter-Tier zum Testen? | Ja, jeder startet mit 3 Hasen (je 5 Gems). |
| Worauf wirken die Waffen ohne Tiere? | Auf eine Übungspuppe mit 100 HP, die sich selbst heilt. |
| Animation hochladen oder per Script? | Per Script, ohne Upload. |
| Fortschritts-Mod: woran messen, wo anzeigen, überall aktiv? | An Claudes Aufgabenliste, über dem Eingabefeld und in der Statuszeile, ja (installiert). |
| Wo liegen die Verbesserungsvorschläge und Bilder? | Nur die 3 Bilder aus dem Chat sind angekommen, in `Rani/` lag nichts Neues. Jetzt gesichert unter [[07_Ressourcen/Referenzbilder]]. |
| Soll der Schneesturm das Spiel beeinflussen? | Erst einmal nur Optik. |
| Messer von überall über die Kachel kaufen? | Nein, nur am Stand (Rani). |

Alle Entscheidungen zum Spiel stehen gesammelt im [[01_Spiel/Spielkonzept#Entscheidungen|Spielkonzept]].

## Was noch offen ist
- **Sounds:** Die Sound-Datei `rbxassetid://132021328530829` ist für das Spiel nicht freigegeben. Das kann nur Rani in Studio ändern.
- **Alte NPC-Shops:** `ServerStorage.Modules` fehlt, deshalb gibt es im Playtest Fehler.
- **Noch nicht geprüft:** Handy, zwei Spieler gleichzeitig, wie dicht der Schnee im echten Spiel fällt.
- **Noch nicht gebaut:** Wald, Tiere, Plots, Upgrades, Speichern (DataStore). Siehe [[05_Aufgaben/Backlog]].
