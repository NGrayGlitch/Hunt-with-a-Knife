---
typ: system
status: verworfen
erstellt: 2026-12-06
tags: [system]
---
# Verarbeitungskette

## Ziel
Man sieht, wie aus Eiern Geld wird: Käfig → Rohr → Laufband → Mitarbeiter packen Kartons → Einsammelplattform. Das Geld kommt nicht sofort, man muss es abholen.

## Aufbau
- Welt: `Workspace.Business.Chain`
  - `Sammelrohr`: Glas, über dem Gang, z = -16, Höhe 12
  - `Fallrohr`: bei x = 30
  - Bänder `Zulauf`, `Verbindung` und `Ablauf`
  - dazu das alte `Conveyor`-Band (z = 14.5), `Workers` (3 Figuren) und `CollectPlatform`
- Ablauf:
  1. [[Eierfabrik]] schickt alle 2 s pro Käfig ein sichtbares Ei los. Attribut `Value` = so viele Eier stecken darin.
  2. Das Ei fährt hoch ins Rohr, über den Gang, durchs Fallrohr aufs Zulauf-Band und zum Packtisch.
  3. Dort warten höchstens 8 Eier sichtbar (`Config.maxQueue`). Mehr Eier werden ins letzte gelegt, es geht nichts verloren.
  4. Ein freier Mitarbeiter packt, sobald 6 Eier da sind oder das vorderste Ei 6 s wartet:
     - Die Eier fliegen auf den Karton, der Mitarbeiter beugt sich 3 s lang immer wieder zum Band.
     - Dann ist der Karton zu (dunkler, mit Klebeband), und die Eier-Anzeige sinkt.
  5. Der Karton fährt übers Band zur Plattform.
     - Dort kommen Eier × $1 × Bonus dazu.
     - Bonus = `Config.incomeMultiplier`: Stockwerke aus dem [[Hochhaus]] und [[Rebirth]].
  6. Das Geld sammelt sich im Attribut `Stored` an `Workspace.Business`. Die Zahl steht über der Plattform.
  7. Der Besitzer stellt sich drauf und bekommt das Geld. Steht er schon drauf, kommt neues Geld gleich dazu.
- Bewegung: TweenService auf dem Server, geradlinig von Wegpunkt zu Wegpunkt
  - Eier fliegen mit 14 Studs/s, Kartons mit 8 Studs/s.
- Reset (Rebirth, Spieler geht): Alles Laufende wird gelöscht, die Plattform ist wieder leer. Ein Zähler `generation` lässt laufende Bewegungen abbrechen.

## Scripts
| Script | Ort | Aufgabe |
|---|---|---|
| Chain | `ServerScriptService.Systems.Chain` | Eier, Packtisch, Mitarbeiter, Kartons, Plattform |
| Pads | `ServerScriptService.Systems.Pads` | Plattform zum Einsammeln |
| Config | `ReplicatedStorage.Shared.Config` | `eggInterval`, `eggsPerCarton`, `packTime`, `maxQueue` |

## Benötigtes Wissen
- [[03_Luau-Wissen/Code-Regeln]]
- [[Attribute]]
- TweenService

## Offene Punkte
- [ ] Mehr Mitarbeiter anheuern = schneller packen (eventuell Kauffläche)
- [ ] Mitarbeiter laufen noch nicht herum, sie beugen sich nur
- [ ] Wegpunkte stehen als Zahlen im Script. Wenn Rani Rohr oder Bänder verschiebt, müssen die Zahlen mit.

## Notizen
- Entscheidung „Kartons verpacken“ ist ein Vorschlag, Rani kann ändern (siehe [[Spielkonzept Eier AG]]).
