---
typ: aufgaben
tags: [aufgaben]
---
# Backlog

## Jetzt
- [x] Bug: Schneesturm-Effekte verschwinden nach Rein- und Rauszoomen (08.12.2026, behoben) → [[Bug Schneesturm-Effekte weg nach Zoomen]]
- [ ] Regen (`HWK_LocalRain`) hat dieselbe Ursache wie der Schnee-Bug: Der Regen kann nach Zoomen aufhören. Gleich umbauen wie den Schnee.
- [ ] Wetter: Ein mit `/weather` gestartetes Event wird vom Zeitplan überschrieben (im Test wurde aus dem Schneesturm nach gut einer Minute ein Gewitter)
- [x] Skin-Shop für das Karambit mit „Violette Kralle“, Testphase gratis (08.12.2026) → [[Skin-Shop]]
- [x] Entscheiden: „Standard“-Skin bleibt das bisherige Karambit (Rani, 08.12.2026)
- [x] Shop umgebaut: Kachel „Skins“ weg, Kachel „Shop“ = UI-Shop für Robux-Items mit „Violette Kralle“, Messer nur am Stand (08.12.2026) → [[UI-Shop]]
- [ ] Rani testet den UI-Shop mit dem Skin → [[UI-Shop]]
- [x] Neue Stände für Knife Shop und Animal Market nach Ranis Vorlage, Öffnen über die Fläche (08.12.2026) → [[Messer-Shop]], [[Verkaufs-Shop]]
- [x] Inspect-Animation mit Y für alle Waffen (08.12.2026) → [[Waffen]]
- [x] Verkaufs-Fenster am Animal Market und Inspect-Fix für die deutsche Tastatur (08.12.2026) → [[Verkaufs-Shop]], [[Waffen]]
- [ ] Rani testet die neuen Stände, das Verkaufs-Fenster und die Inspect-Animation (Gefühl, Länge, Haltung)
- [ ] Handy: Touch-Knopf für Inspect fehlt (Y gibt es nur auf der Tastatur)
- [x] Entscheiden: Messer-Jagd ersetzt die Eier AG (07.12.2026)
- [x] Name: **Hunt with a Knife**, Kernschleife und 2 Währungen festgelegt (07.12.2026)
- [ ] Offene Fragen im [[Spielkonzept]] mit Rani klären
- [x] Prototyp: Kauf-Shop, Verkaufs-Shop, Geld + Gems, 3 Messer (07.12.2026) – [[Messer-Shop]], [[Verkaufs-Shop]], [[Geld und Gems]]
- [ ] Rani testet die Shops und die Messer
- [x] Messer schöner, Shops schöner, Zuschlagen/Werfen mit Treffer-Effekt, HUD beschriftet (07.12.2026) – [[Waffen]]
- [ ] Waffen am Handy testen → Anleitung in [[07_Ressourcen/Entwicklungs-Workflow]] (Abschnitt 7)
- [ ] Handy: Es fehlt ein Touch-Knopf für den Karambit-Wurf (nur Rechtsklick). Gefunden im Code am 08.12.2026. Sprinten hat seit 09.12.2026 einen SPRINT-Knopf.
- [x] Headshots, Tag und Nacht, Schneesturm, Shop und HUD im Referenz-Stil (07.12.2026) – [[Waffen]], [[Tag und Nacht]], [[Wetter-Events]], [[Messer-Shop]]
- [ ] Rani: Sound-Datei `rbxassetid://132021328530829` für das Spiel freigeben (Konsole meldet „keine Zugriffsberechtigung“, deshalb fehlen Sounds)
- [ ] Weitere Menü-Kacheln (Index, Upgrades, Rebirth), sobald es die Systeme gibt
- [x] Entscheiden: Messer auch von weit weg über die Shop-Kachel kaufen? → Nein, nur am Stand (Ranis Entscheidung, 07.12.2026)
- [ ] Wald mit Tieren um die Fläche
- [ ] Tiere auf den Plot stellen (Geld)
- [ ] Messer-Upgrades mit Gems
- [ ] Platzhalter-Hasen entfernen, sobald es echte Tiere gibt
- [ ] Rani: Die Shops in `Workspace.Shops` brauchen `ServerStorage.Modules`. Das fehlt, deshalb Fehler im Playtest.
- [ ] Rani baut die Welt mit der [[Bau-Palette]]
- [ ] Bau-Palette: Hühner-Zone durch Messer und Tiere ersetzen?

## Als Nächstes
- [ ] Daten speichern (DataStore), damit Messer und Geld bleiben, auch gekaufte und ausgerüstete Skins
- [ ] Skins für Robux verkaufen (Developer Products, `ProcessReceipt` ist vorbereitet) → [[Skin-Shop]]

### Ranis Liste (08.12.2026)
Details und offene Fragen: [[Ideen und To-dos 08.12.2026]]
- Kampf und Waffen
  - [x] Mehr Waffen: Kunai und Butterfly (09.12.2026) → [[Waffen]]
  - [x] M1-Animationen und Effekte verbessern: Drehungen, Dreh-Glanz, Farbwechsel (09.12.2026) → [[Waffen]]
- Spieler und Training
  - [x] Sprinten verbessern: Arm-Haltung, Speed-Linien, Ausdauer (09.12.2026) → [[Sprinten]]
  - [x] Gym-Geräte: Laufband (Speed) und Preacher Curl (Strength) (09.12.2026) → [[Gym]]
  - [x] Stats-Menü mit Kachel links (09.12.2026) → [[Stats]]
  - [ ] Stats speichern (DataStore, zusammen mit Geld und Messern)
  - [ ] Gym-Geräte für Health und Stamina
  - [ ] Rani testet M1, Sprinten, Gym und Stats-Menü (Gefühl, Tempo, Balance)
  - [ ] Klassenauswahl am Anfang des Spiels
- Welt
  - [ ] Map größer machen
  - [ ] Wald vergrößern
- Tiere und Monster
  - [x] Alle Tiere zum Laufen bringen, so wie die Kuh, im ganzen Wald (09.12.2026) → [[Tiere im Wald]]
  - [x] `Kuh_Weiss` fehlt in Studio: Rani hat sie absichtlich gelöscht (09.12.2026)
  - [ ] Biom 1: Bei Wetter-Events bekommen Tiere Mutationen, nachts werden daraus Monster-Varianten, die angreifen (nicht zu krass)
  - [ ] Spätere Biome mit anderen Tieren, die angreifen, z. B. Wolf
  - [ ] Tier-Varianten je Wetter: Schnee (Kuh, Huhn, Schaf), Blitz (Kuh, Huhn)
  - [ ] Tiere abschießen und sammeln, mit Index
- Wirtschaft und System
  - [ ] Belohnungen auch in Coins, nicht nur in Gems
  - [ ] Danach: das Spielsystem richtig ausbauen

## Später
- [ ] Viele Zahlen auf dem Bildschirm: Multiplier, Geldzähler, Boosts, schwebende „+X“
- [ ] Mutationen mit dauerhafter Anzeige
- [x] Wetter-Events mit Banner und Countdown: Schneesturm (07.12.2026) – [[Wetter-Events]]
- [ ] Weitere Wetter-Events (wenige, gute) und Wind-Sound
- [ ] Shop mit Ranis UI-Vorlage (Server Luck, Bundles, Glücksrad, Gamepasses) → kommt in den [[UI-Shop]]
- [ ] Rarity-Farben nach Ranis Button-Vorlage (passt zu vielen Messern)
- [ ] Rebirth
- [ ] Tägliche Belohnung, Offline-Einkommen

## Verworfen
- Meteoriten-Prototyp und seine offenen Punkte → [[08_Archiv/Archiv]]
- Eier AG mit allen Aufgaben (07.12.2026) → [[08_Archiv/Archiv]]
