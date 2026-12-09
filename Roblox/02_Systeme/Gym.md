---
typ: system
status: fertig
erstellt: 2026-12-09
tags: [system]
---
# Gym

## Ziel
Geräte, an denen man seine [[Stats]] steigert (Ranis Auftrag, 09.12.2026):
- **Laufband** → Speed
- **Preacher Curl** (Bizeps-Curl mit SZ-Stange an der Schrägbank, nach Ranis Bild) → Strength

## Aufbau
- **Welt:** `Workspace.Gym`, Boden mit gelben Streifen und Schild „GYM“. Man steht beim Training mit Blick nach −Z.
  - `Treadmill` (Attribut `Stat = "Speed"`): Gestell, Band mit Lamellen, die laufen, solange jemand trainiert.
  - `CurlBench` (Attribut `Stat = "Strength"`): Sitz, schräges Armpolster (42°), Ablage mit Stange (`CurlBar`).
  - Unsichtbare Hilfsteile: `Stand` (wo man steht), `Exit` (wo man danach steht), `PromptPart` mit ProximityPrompt „Train Speed“ / „Train Strength“.
- **Server** (`Gym`):
  - Start über den Prompt (E): Waffe weg, Gerät belegt (`User`), Prompt aus.
  - Laufband: Der Spieler wird auf dem Band festgehalten (Root verankert).
  - Curl: Der Spieler setzt sich auf die Bank. Die Stange verschwindet von der Ablage und hängt an der rechten Hand.
  - Pro Wiederholung gibt `Stats.add` +1: Laufband alle 1,0 s, Curl alle 1,5 s (`Config.gym.rep`).
  - Stopp: Tod, Respawn, Aufstehen vom Sitz oder Remote `GymLeave`. Danach steht man am `Exit`, die Stange liegt wieder auf der Ablage.
- **Client** (`HWKGym`):
  - Feld unten in der Mitte: „SPEED 4“ und je nach Gerät „Press SPACE to stop“, „Tap STOP to finish“ oder „Press A to stop“. Dazu ein roter STOP-Knopf.
  - „+1 Speed“-Popups mit Sound.
  - Laufband: Die eigene Lauf-Animation des Avatars spielt (sieht jeder).
  - Curl: Die Arme bewegen sich per Script (Schulter 48°, Ellbogen beugt sich im Takt der Wiederholung). Das rechnet jeder Client selbst für alle Spieler mit `Training == "Strength"`. Es gibt kein hochgeladenes Asset.
  - Leertaste oder A am Controller beendet das Training. Wer eine Waffe nimmt, hört auch auf.

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Gym | `ServerScriptService.HWK.Gym` | Start, Stopp, Wiederholungen, Stange in der Hand |
| HWKGym | `StarterPlayer.StarterPlayerScripts.HWKGym` | Feld, Popups, Lauf-Animation, Curl-Bewegung, Band |
| GymLeave | `ReplicatedStorage.HWK.Remotes.GymLeave` | RemoteEvent: Training beenden |
| Stats | `ServerScriptService.HWK.Stats` | Werte erhöhen → [[Stats]] |
| Config | `ReplicatedStorage.HWK.Config` | `gym.rep` |

## Benötigtes Wissen
- [[03_Luau-Wissen/Animation per Script mit Motor6D.Transform]] (neue Avatare haben `AnimationConstraint`-Gelenke; `.Transform` geht dort genauso)
- [[03_Luau-Wissen/Code-Regeln]]

## Offene Punkte
- [ ] Geräte für Health und Stamina
- [ ] Mehrere Geräte pro Art, wenn viele Spieler gleichzeitig trainieren wollen (jetzt: ein Spieler pro Gerät)
- [ ] Rani prüft die Curl-Haltung im Spiel (gemessen, aber nicht als Bild gesehen: Screenshots aus Studio zeigen die 3D-Ansicht dunkel)

## Notizen
- Playtest 09.12.2026:
  - Laufband: Die Füße stehen auf dem Band, die Lauf-Animation spielt, Speed steigt. Nach dem Stopp ist das Tempo 17,5 (Speed gestiegen).
  - Curl: Der Spieler sitzt, die Stange ist mittig zwischen beiden Händen, und der Ellbogen liegt über dem Polster. Die Hände gehen 3,9 bis 5,2 Studs hoch. Aufstehen setzt alles zurück.
  - Konsole ohne Fehler.
