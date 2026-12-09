---
typ: konzept
status: in-arbeit
erstellt: 2026-12-07
tags: [spiel]
---
# Spielkonzept: Hunt with a Knife

> [!note] Stand 07.12.2026 – Ranis Vorgaben
> - **Name: Hunt with a Knife** (Ranis Entscheidung am 07.12.2026)
> - Hervorgegangen aus der Karambit-Idee ([[06_Ideen/Tierjagd mit Waffen]]), aber **Messer allgemein**, nicht nur Karambits.
> - Es gibt **sehr viele verschiedene Messer**. Man kauft sie im **Shop**.
> - Um die gebaute Fläche herum kommen **Bäume (Wald)**, dort leben **Tiere**. Die jagt man mit dem Messer.
> - **Zwei Shops im Spawn-Bereich:** ein Kauf-Shop (Messer mit Coins) und ein Verkaufs-Shop (Tiere gegen Gems). Siehe [[Messer-Shop]], [[Verkaufs-Shop]].
> - Ein erlegtes Tier kann man:
>   - auf den **eigenen Plot stellen** → es erzeugt dort **Coins**
>   - im Shop **verkaufen** → man bekommt **Gems**
> - **Zwei Währungen:**
>   - **Coins** (normal, früher „Geld“ genannt): damit kauft man **Messer** im Shop
>   - **Gems** (die stärkere Währung): damit kauft man **Upgrades für einzelne Messer**
> - **Ersetzt die Eier AG komplett** (Rani, 07.12.2026). Alt: [[08_Archiv/Spielkonzept Eier AG]]. Fisch-Idee verworfen ([[08_Archiv/Fish for Fish]]).

## Eine Zeile
Kauf dir ein Messer, jag Tiere im Wald und entscheide: Tier auf den Plot (Coins) oder verkaufen (Gems für Messer-Upgrades).

## Genre
- Sammeln + Jagen + Upgraden (Simulator)

## Zielgruppe
- 9–14 Jahre, viel am Handy, spielt gern mit Freunden

## Kernschleife
1. Im Shop (Spawn) ein Messer mit **Coins** kaufen.
2. In den Wald gehen und ein Tier jagen.
3. Das Tier entweder **auf den Plot stellen** (bringt dauerhaft Coins) oder **im Shop verkaufen** (bringt Gems).
4. Mit Coins bessere Messer kaufen, mit Gems das eigene Messer upgraden.
5. Stärkere Tiere jagen.

Spannende Entscheidung: Tier behalten (Coins über Zeit) oder verkaufen (Gems sofort).

## Entscheidungen
Wer entschieden hat, steht dahinter. Was Claude entschieden hat, kann Rani jederzeit ändern.

| Datum | Entscheidung | Von |
|---|---|---|
| 07.12.2026 | Messer-Jagd ersetzt die Eier AG komplett, Fisch-Idee verworfen | Rani |
| 07.12.2026 | Name **Hunt with a Knife** (statt Claudes Vorschlägen, siehe unten) | Rani |
| 07.12.2026 | Zwei Shops im Spawn: einer zum Kaufen, einer zum Verkaufen | Rani |
| 07.12.2026 | Den Wald erst später bauen | Rani |
| 07.12.2026 | Messer kauft man **nur am Stand**. Über die Shop-Kachel kann man sie überall ansehen, aber nicht kaufen. (Seit 08.12. zeigt die Kachel keine Messer mehr, siehe unten.) | Rani |
| 07.12.2026 | Startmesser Karambit gratis, dazu Shuriken (50) und Machete (250) | Claude |
| 07.12.2026 | Ranis alte NPC-Shops (`Workspace.Shops`) bleiben unverändert, die neuen Stände stehen woanders | Claude |
| 07.12.2026 | Zum Testen startet jeder mit 3 Platzhalter-Hasen. Sie kommen weg, sobald es echte Tiere gibt. | Claude |
| 07.12.2026 | Solange es keine Tiere gibt, treffen die Waffen eine **Übungspuppe** | Claude |
| 07.12.2026 | Karambit-Animation per Script, ohne hochgeladenes Asset | Claude |
| 07.12.2026 | Headshot = 10–20 % mehr Schaden, der Server würfelt | Rani (Wunsch), Claude (Umsetzung) |
| 07.12.2026 | Tag-und-Nacht-Zyklus 12 Minuten (`Config.dayNight`) | Claude |
| 07.12.2026 | Schneesturm ist erst einmal nur Optik (Nebel, weniger Sicht) | Claude |
| 08.12.2026 | Skins für das Karambit: Skin-Shop mit „Violette Kralle“. Jetzt gratis, später für Robux → [[Skin-Shop]] | Rani |
| 08.12.2026 | Skins ändern nur die Optik, das Skin-Modell wird auf die Größe des Karambits gebracht | Claude |
| 08.12.2026 | Skin „Standard“ bleibt das bisherige Karambit (nicht das graue Krallen-Karambit aus der Vorlage) | Rani |
| 08.12.2026 | Kachel „Skins“ entfernt. Die Kachel „Shop“ öffnet einen UI-Shop für Robux-Items, vorerst nur mit dem Karambit-Skin. Messer gibt es nur am Stand (E) → [[UI-Shop]] | Rani |
| 08.12.2026 | Knife Shop und Animal Market im Stil von Ranis neuem Stand. Sie öffnen nur über die Fläche davor, kein E mehr. Die Fenster bleiben, wie sie sind. Die Vorlage kommt nach `ServerStorage.Vorlagen` → [[Messer-Shop]], [[Verkaufs-Shop]] | Rani |
| 08.12.2026 | ~~Animal Market: Auf die Fläche laufen verkauft alle Tiere sofort (kein Fenster)~~ Ersetzt durch Ranis Wunsch: Ein Fenster fragt „Sell all …?“ → [[Verkaufs-Shop]] | Rani |
| 08.12.2026 | Alle Texte im Spiel auf Englisch, Notizen bleiben Deutsch | Rani |
| 08.12.2026 | Inspect-Animation mit Y für jede Waffe, nur zum Anschauen. Nochmal Y startet sie neu → [[Waffen]] | Rani |
| 09.12.2026 | Neue Waffen Kunai und Butterfly. Alle Tiere laufen im ganzen Wald. Gym mit Laufband und Bizeps-Curl. Stats-Menü links → [[Waffen]], [[Tiere im Wald]], [[Gym]], [[Stats]] | Rani |
| 09.12.2026 | Preise: Kunai $150, Butterfly $400. Stats 1–100. Strength erhöht den Schaden bis ×2,98, Speed das Tempo bis 30,85 | Claude |
| 09.12.2026 | Health und Stamina gibt es als Stats, aber noch kein Gerät dafür. Stats werden noch nicht gespeichert | Claude |
| 09.12.2026 | Curl-Bewegung und Tier-Animationen per Script, ohne hochgeladene Animationen | Claude |

### Namensideen (nicht gewählt)
Claudes Vorschläge vom 07.12.2026, bevor Rani „Hunt with a Knife“ gewählt hat: Blade Hunters, Wild Blades, Blade & Beast, Sharp Hunt, Knife Hunt Simulator, Knife Safari, Forest Blades, Upgrade Knife to Hunt, Karambit Hunters.
- Noch nicht geprüft: ob „Hunt with a Knife“ auf Roblox schon vergeben ist.

## Was es in Studio gibt (Stand 07.12.2026, Version 78)
**Von Rani gebaut:**
- Eingezäunte Fläche aus Felswänden (`Wall`), ungefähr x −180 bis 210, z −90 bis −390
- Darin mehrere gleich große Flächen (87 × 83), vermutlich Plots, und ein `SpawnLocation` bei (−44, −277)
- 3 Wasserfälle, ein paar Bäume, `Baumvorlage`, eine `Kuh`
- Shops mit NPC (`Workspace.Shops`, Free Model, braucht noch `ServerStorage.Modules`)

**Von Claude gebaut** (Prototyp, alles unter `HWK`):
- Kauf-Shop und Verkaufs-Shop östlich vom Spawn → [[Messer-Shop]], [[Verkaufs-Shop]]
- Coins, Gems und Tiere im HUD unten links → [[Geld und Gems]]. Kachel „Shop“ links für Robux-Items → [[UI-Shop]]
- 3 Messer: Karambit (zuschlagen, auch werfbar), Shuriken (werfen), Machete (zuschlagen), mit Headshots → [[Waffen]]
- Übungspuppe südlich der Shops → [[Waffen]]
- Tag und Nacht → [[Tag und Nacht]]
- Schneesturm als Wetter-Event → [[Wetter-Events]]
- Referenzbilder von Rani: [[07_Ressourcen/Referenzbilder]]

## Ranis neue Ideen (08.12.2026)
Tier-Mutationen bei Wetter, Monster in der Nacht, Biome, Tier-Index, Gym, Klassen, mehr Waffen → [[06_Ideen/Ideen und To-dos 08.12.2026]]

## Offene Fragen (für Rani)
- Wie viele Messer soll es insgesamt geben? Mit Seltenheiten?
- Was macht ein Upgrade: mehr Schaden, schneller, größere Reichweite, Aussehen?
- Welche Tiere? Werden sie stärker, je tiefer man in den Wald geht? Wehren sie sich oder laufen sie weg?
- Wie viele Tiere passen auf einen Plot? Bringen seltene Tiere mehr Coins?
- Plots: ein Plot pro Spieler, wie viele Spieler pro Server?
- Alleine oder mit Freunden jagen? PvP ja/nein?
- Soll der Schneesturm das Spiel beeinflussen, z. B. langsamer laufen oder mehr Gems?

Siehe auch: [[01_Spiel/Erfolgs-Checkliste]], [[05_Aufgaben/Backlog]], [[05_Aufgaben/Chat-Verlauf 06. bis 07.12.2026]]
