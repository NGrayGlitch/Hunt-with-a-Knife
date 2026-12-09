---
typ: system
status: fertig
erstellt: 2026-12-07
tags: [system]
---
# Waffen

## Ziel
Mit den Messern aus dem [[Messer-Shop]] angreifen: Karambit und Machete schlagen zu, der Shuriken wird geworfen. Später treffen sie Tiere, jetzt nur die Übungspuppe.

## Aufbau
- **Zuschlagen** (Karambit, Machete): Klick oder Tippen → `Tool.Activated` auf dem Server. Der Server prüft die Abklingzeit, startet die Animation, spielt den Sound und sucht dann in einem Kasten vor dem Spieler (`GetPartBoundsInBox`) nach Humanoids.
  - Machete: eingebaute Roblox-Schlag-Animation (`toolanim` = `Slash`).
  - Karambit (Tool-Attribut `CustomSlash`): **eigener Spezialschlag**, siehe unten.
- **Karambit-Spezialschlag** (07.12.2026, Modul `ReplicatedStorage.HWK.SlashFx`):
  - Animation **per Script, ohne hochgeladenes Asset**. Schlüsselbilder drehen Schulter, Ellbogen, Handgelenk und Hüfte zusätzlich zur Roblox-Animation über `Motor6D.Transform`, in `RunService.Stepped`. Wichtig: `C0` ist in aktuellen Roblox-Versionen für Scripts gesperrt („read only“).
  - Zwei Schläge im Wechsel: Hieb von rechts nach links, dann Rückhand von links nach rechts. Dauer 0,4 s, die Klinge ist bei 0,1 bis 0,18 s vorne. Das passt zum Treffer-Zeitpunkt des Servers bei 0,12 s.
  - Der eigene Schlag startet sofort im Tool (`SlashInput`, mit der gleichen Abklingzeit wie der Server). Andere Spieler sehen ihn über das RemoteEvent `SlashFx`.
  - VFX beim Schlag: Klingen-Trail (cyan → lila), Glanz-Stern an der Spitze, die Leuchte der Klinge blitzt auf.
  - VFX beim Treffer (`HitEffect` mit Stil `Karambit`): zwei gekreuzte Schnitt-Striche (cyan und lila), ein Lichtblitz und cyan-lila Funken, dazu wie immer die Schadenszahl.
- **Werfen** (Shuriken): Das LocalScript `ThrowInput` im Tool schickt die Klickposition (`ThrowKnife`). Der Server prüft Typ, ob der Shuriken ausgerüstet ist, und die Abklingzeit. Danach fliegt eine Kopie geradeaus und prüft jeden Frame per Raycast, ob sie etwas trifft. Der Shuriken in der Hand ist während der Abklingzeit unsichtbar.
- **Treffer:** `Humanoid:TakeDamage`. Alle Clients bekommen `HitEffect` und zeigen Funken und eine rote Schadenszahl. Trifft ein Wurf nur den Boden, gibt es kleine Funken ohne Zahl und der Shuriken steckt kurz fest.
- **Headshot** (07.12.2026): Ein Treffer am Teil `Head` macht zufällig 10 bis 20 % mehr Schaden (`Config.headshot = { min = 1.10, max = 1.20 }`). Der Wert wird auf ganze Zahlen gerundet und bleibt dabei im Bereich: Karambit 11–12 statt 10, Shuriken 17–18 statt 15, Machete 33–36 statt 30.
  - Würfe: Der Server schaut, ob der Raycast den `Head` trifft.
  - Schläge: Der Client schickt mit `Attack` Kamera-Position und Blickrichtung mit. Der Server prüft per Raycast, ob die Kamera auf einen Kopf zielt. Der Ursprung darf höchstens 20 Studs vom eigenen Kopf weg sein. Getroffen wird weiter nur, was in der Schlag-Box liegt.
  - Anzeige: rote Zahl mit gelbem „HEADSHOT!“ darüber, größer und etwas länger sichtbar (`Fx.damage(..., isHead)`). Dazu ein kurzer Klick-Sound für den Angreifer.
  - Die Schadenszahl kommt jetzt immer vom Server, weil nur er den Bonus würfelt. Funken und Treffer-Sound zeigt der Angreifer weiter sofort selbst. `HitEffect` hat dafür zwei neue Werte: `isHead` und `own`. Bei `own` kommt nur die Zahl.
  - `Weapons.headshotDamage` prüft sich beim Serverstart selbst (assert).
- Der eigene Charakter wird nie getroffen.
- **Inspect** (Taste **Y**, 08.12.2026, Ranis Wunsch, Vorbild: Valorant-Inspect des Reaver-Karambits): Waffe in der Hand anschauen, nur Optik und nur in der eigenen Ego-Ansicht.
  - Karambit (3 s): Die Hand holt die Klinge in die Bildmitte und kippt sie langsam. Dann wirbelt sie zweimal um den Fingerring, das Handgelenk dreht sich, zum Schluss noch ein Wirbel zurück in die Hand mit Klick.
  - Machete (2,2 s): Die Klinge liegt quer durchs Bild und kippt zur Schneide, dann ein Wirbel und Fangen mit kleinem Kamera-Ruck.
  - Shuriken (1,8 s): Der Stern dreht auf der Fingerspitze immer schneller, dann ein Schnippen und Fangen.
  - Nochmal Y startet sie von vorn, weich aus der aktuellen Haltung. Ein Angriff oder Wurf bricht sie ab. Während eines Angriffs startet sie nicht.
  - Bewegungen: `WeaponAnims.<Waffe>.inspect` (keys + sounds). Der Selbsttest prüft, dass jede Waffe eine hat. Code: `inspect()` in `HWKWeapons`.
  - Taste: Geprüft wird der **Buchstabe** Y (`GetStringForKeyCode`), nicht `KeyCode.Y`. Auf der deutschen Tastatur ist die Y-Taste `KeyCode.Z`. Deshalb ging Inspect bei Rani nicht (behoben am 08.12.2026).
  - Haltungen gesucht mit dem Kamera-Attribut `HWK_Idle` (setzt die Ruhehaltung live) und `HWK_FreezeAt` (hält die Animation an).
- **Kunai und Butterfly** (09.12.2026, Ranis Auftrag): eingebaut wie die anderen Waffen, nur über `Config.knives`, `WeaponAnims`, `SlashFx` und die Modelle (`ServerStorage.HWK_Knives` und `ReplicatedStorage.HWK.KnifeModels`).
  - **Kunai** (nach Ranis Bild): schwarze Rauten-Klinge, weiß umwickelter Griff, Ring am Ende. Wird geworfen und fliegt mit der Spitze voran (`flight` in Config: kein Drehen, leichtes Rollen, steckt tiefer fest). Kombo: 3 Würfe, der 4. wirft einen Fächer aus 3 Kunais (14° Abstand).
  - **Butterfly**: zweiteiliger Griff, der beim Ausrüsten und in der Kombo aufklappt (Pose-Werte `flip` und `bite` in `WeaponAnims`). Schlägt zu wie das Karambit, Etikett FAST.
- **M1 verbessert** (09.12.2026, Vorbild: Ranis Valorant-Karambit-Video):
  - Karambit: Die Schläge 1 und 2 der Kombo drehen die Klinge jetzt einmal ganz um den Fingerring (360°).
  - **Dreh-Glanz:** Bei schnellen Drehungen leuchtet ein Bogen um den Ring an der Klingenspitze (Beams). Je schneller, desto länger der Bogen. Gilt für Nahkampf-Messer mit Ring (Karambit, Butterfly).
  - **Farbwechsel:** Jeder Karambit-Schlag hat die nächste Farbe: rot, türkis, blau, orange, grün (`colors.cycle` in Config). Trail, Sichel und Dreh-Glanz nehmen diese Farbe.
  - Flug-Verhalten je Wurfwaffe steht jetzt in Config (`flight`: Drehen, Neigung, Rollen, wie tief sie stecken bleibt). Der Shuriken dreht und summt (`flight.hum`).
- **Strength** (09.12.2026): Schaden × `Config.damageMult(Strength)`, vor dem Headshot-Bonus → [[Stats]].
- **Sprinten** mit Waffe: eigene Arm-Haltung → [[Sprinten]].
- **Übungspuppe** (`Workspace.HWK_Spawn.Uebungspuppe`, südlich der Shops): 100 HP, kann nicht sterben, heilt sich 2 s nach dem letzten Treffer.

Stand 09.12.2026 (Basis-Schaden bei Strength 1; die Abklingzeiten stehen je Kombo-Schritt in `Config.knives`):

| Messer | Art | Schaden | Reichweite |
|---|---|---|---|
| Karambit | zuschlagen | 10 | 6,5 |
| Shuriken | werfen | 15 | 90 (Tempo 120) |
| Kunai | werfen | 20 | 100 (Tempo 140) |
| Machete | zuschlagen | 30 | 8 |
| Butterfly | zuschlagen | 14 | 6,5 |

Alle Werte stehen in `Config.knives`. Bis 08.12.2026 standen hier Abklingzeiten (Karambit 0,45 s, Shuriken 0,9 s, Machete 0,8 s) und Karambit-Reichweite 6.

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Weapons | `ServerScriptService.HWK.Weapons` | zuschlagen, werfen, Treffer |
| Dummy | `ServerScriptService.HWK.Dummy` | Übungspuppe heilen |
| ThrowInput | `ServerStorage.HWK_Knives.Shuriken.ThrowInput` | Klickziel an den Server |
| SlashFx | `ReplicatedStorage.HWK.SlashFx` | Karambit-Animation und VFX (Client) |
| HWKWeapons | `StarterPlayerScripts.HWKWeapons` | Eingabe, Viewmodel, Animationen, sofortige Funken, `HitEffect` empfangen |
| Fx | `ReplicatedStorage.HWK.Fx` | Treffer-Effekte, Schadenszahl (auch Headshot) |
| Attack, ThrowKnife, HitEffect, SlashFx, Projectile | `ReplicatedStorage.HWK.Remotes` | RemoteEvents |
| Config | `ReplicatedStorage.HWK.Config` | `knives` (auch `flight`, `colors.cycle`), `headshot`, `damageMult` |
| WeaponAnims | `ReplicatedStorage.HWK.WeaponAnims` | Ego-Animationen je Waffe (idle, equip, combo, inspect; Butterfly mit `flip`/`bite`) |
| KnifeModels | `ReplicatedStorage.HWK.KnifeModels` | Modelle fürs Viewmodel und Würfe (auch Kunai, Butterfly) |

Hinweis 07.12.2026: Der Waffen-Code in Studio wurde nach dem Karambit-Eintrag oben umgebaut (eigenes Viewmodel, Remote `Attack`, `HWKWeapons`, `Fx`, Karambit per Rechtsklick werfbar). `SlashInput` liegt nur noch in `ServerStorage.HWK_Knives_Backup`. Die Tabelle zeigt den aktuellen Stand.

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]] (Server entscheidet, Client nie vertrauen)

## Offene Punkte
- [ ] Tiere als Ziele (gleicher Treffer-Code: alles mit Humanoid)
- [x] Eigene Animation für das Karambit (07.12.2026)
- [ ] Eigene Animationen für Machete und Shuriken
- [ ] Treffer-Sound
- [ ] Am Handy testen (Tippen = Activated)
- [ ] Inspect am Handy: Es gibt keinen Touch-Knopf für Y
- [ ] Inspect für andere sichtbar machen (jetzt nur in der eigenen Ego-Ansicht)?
- [ ] Butterfly: Andere Spieler sehen das Aufklappen nicht (nur in der eigenen Ego-Ansicht)
- [x] Kunai und Butterfly (09.12.2026)
- [x] M1 mit Dreh-Glanz und Farbwechsel (09.12.2026)

## Notizen
- Skins (08.12.2026): Viewmodel, Hotbar und geworfenes Messer zeigen den Skin. `Assets.knifeModel(name, skin)` holt dafür `KnifeModels.Karambit_<Id>`. Skin-Modelle haben kein Teil `Ring`; das Viewmodel dreht sie um das Attachment `Handle.RingPivot`. → [[Skin-Shop]]
- shortcut: Die Abklingzeit gilt pro Spieler für alle Waffen zusammen. Das reicht, solange man nur eine Waffe in der Hand hat.
- Playtest 07.12.2026: Karambit −10, Machete −30, Shuriken −15 an der Puppe. Nach 2 s volle HP.
- Playtest Headshot 07.12.2026 an der Übungspuppe:
  - Karambit am Kopf 5-mal: −12, −11, −12, −12, −11. Am Körper 2-mal −10.
  - Shuriken am Kopf 3-mal: −17, −18, −17. Am Körper −15.
  - „HEADSHOT!“-Anzeige per Code geprüft. Auf Screenshots aus Studio sind Billboard-Anzeigen nicht zu sehen.
- Playtest 09.12.2026:
  - Kunai und Butterfly: Hotbar mit Tasten 1–5 (Reihenfolge wie im Shop), Aufklappen, Kombos und Würfe gehen.
  - Der Dreh-Glanz sitzt genau an der Klingenspitze.
  - Farbwechsel rot → türkis → blau → orange.
  - Konsole ohne Fehler.
