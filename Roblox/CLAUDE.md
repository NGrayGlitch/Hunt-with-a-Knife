# Second Brain – Roblox-Spielprojekt

Obsidian-Vault von Rani. Zweck: Ein Roblox-Spiel planen, bauen und dabei Luau lernen. Das Genre steht noch nicht fest (siehe [[01_Spiel/Spielkonzept]]).

## Zwei Bereiche
- **Ranis Bereich: `Rani/`** – nur Rani schreibt dort. Claude darf alles darin **lesen**, aber **nie** Dateien in `Rani/` anlegen, ändern, verschieben, umbenennen oder löschen. Auch keine Links, Tags oder Tippfehler-Korrekturen.
- **Claudes Bereich: alles andere** – Wissen und Arbeitsnotizen, die Claude immer wieder braucht. Claude pflegt diesen Bereich selbst.
- Ranis Notizen sind Ranis Wünsche und Entscheidungen. Bei Widerspruch zu Claudes Notizen gilt Ranis Version; Claude passt dann die eigenen Notizen an und sagt Bescheid.
- Vor Arbeit am Spiel kurz in `Rani/` nachsehen, ob es neue oder geänderte Notizen gibt, die betroffen sind.
- Will Claude etwas zu einer Notiz von Rani ergänzen: im Chat vorschlagen oder eine eigene Notiz in Claudes Bereich anlegen und darin auf Ranis Notiz verlinken.
- Aus Claudes Bereich darf auf Notizen in `Rani/` verlinkt werden.

## Arbeitsweise
- Notizen selbstständig ablegen, Links und Tags setzen, danach kurz sagen, was angelegt oder geändert wurde.
- Antworten auf Deutsch, knapp, mit Stichpunkten. Code-Begriffe bleiben Englisch (Service, Remote, Module).
- Nichts löschen (in Claudes Bereich). Altes kommt nach `08_Archiv`.
- Neue Notizen immer aus der passenden Vorlage in `_Templates` erstellen.

## Ordner
- `00_Inbox` – Unsortiertes. Wird regelmäßig einsortiert.
- `01_Spiel` – Spielkonzept, Game Design Document, Welt, Mechaniken, Monetarisierung.
- `02_Systeme` – Je ein Spielsystem pro Notiz (z.B. Inventar, Shop, Datenspeicherung). Enthält Ziel, Aufbau, Scripts, Status.
- `03_Luau-Wissen` – Gelerntes: Konzepte, Syntax, Muster, Code-Snippets, typische Fehler.
- `04_Roblox-API` – Notizen zu Services und Klassen (DataStoreService, RemoteEvent, ...).
- `05_Aufgaben` – Backlog, aktuelle Aufgaben, Changelog.
- `06_Ideen` – Rohe Ideen, werden bei Reife nach `01_Spiel` oder `02_Systeme` verschoben.
- `07_Ressourcen` – Links, Tutorials, Assets, Referenzspiele.
- `08_Archiv` – Erledigtes und Verworfenes.

## Regeln für Notizen
- Dateinamen: sprechend, Leerzeichen erlaubt, keine Sonderzeichen wie `/ \ : ? *`.
- Jede Notiz hat Frontmatter (`typ`, `status`, `erstellt`, `tags`).
- Mit `[[Wikilinks]]` verknüpfen: Systeme verlinken auf Luau-Wissen und API-Notizen, die sie nutzen.
- Code in Codeblöcken mit ```lua.
- Status-Werte: `idee`, `geplant`, `in-arbeit`, `fertig`, `verworfen`.
- Tags: `#system`, `#luau`, `#api`, `#bug`, `#idee`, `#lernen`.

## Wissen, das ich vor Entscheidungen lese
- [[07_Ressourcen/Recherche Erfolgsfaktoren]] und [[01_Spiel/Erfolgs-Checkliste]] – vor Design-Entscheidungen
- [[07_Ressourcen/Roblox-Algorithmus]] und [[07_Ressourcen/Benchmarks und Kennzahlen]] – bei Retention/Monetarisierung
- [[03_Luau-Wissen/Code-Regeln]] – bei jedem Code
- [[07_Ressourcen/Entwicklungs-Workflow]] – Tools und MCP

## Automatisierung mit Roblox Studio (MCP)
- Wenn der MCP-Server `Roblox_Studio` verbunden ist: Code direkt in Studio schreiben, dann Playtest starten, Konsole lesen, Fehler beheben, wiederholen.
- Nach jeder größeren Änderung `save_place`. Niemals veröffentlichen – das macht Rani selbst.
- Vor größeren Änderungen am Spiel kurz sagen, was geändert wird.
- Jedes neue System bekommt eine Notiz in `02_Systeme` mit den Script-Pfaden.

## Typische Aufträge
- "Leg das System X an" → Vorlage `System`, in `02_Systeme`, in [[Start]] und [[05_Aufgaben/Backlog]] eintragen.
- "Ich habe X gelernt" → Vorlage `Luau-Notiz`, in `03_Luau-Wissen`.
- "Inbox aufräumen" → Notizen einsortieren, Vorlage anwenden, Links setzen.
- "Session beenden" → Eintrag in [[05_Aufgaben/Changelog]] mit Datum.
