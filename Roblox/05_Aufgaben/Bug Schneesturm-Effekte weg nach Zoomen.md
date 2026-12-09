---
typ: bug
status: fertig
erstellt: 2026-12-08
tags: [bug]
---
# Bug Schneesturm-Effekte weg nach Zoomen

## Problem
- Rani, 08.12.2026: Der Schneesturm ist verbuggt. Wenn man ein bisschen rein- und rauszoomt, verschwinden die Effekte. Nur die Schneeflocken und der Nebel bleiben.
- System: [[Wetter-Events]]

## Fehlermeldung
```
(keine, Roblox meldet dabei nichts)
```

## Ursache
- **Roblox simuliert Partikel nur, solange das Teil, an dem der Emitter hängt, im Bild ist** (Roblox-Mitarbeiter im DevForum bestätigt).
- Der fallende Schnee kam aus einer flachen Platte (`HWK_LocalSnow`, 50 × 1 × 50) 24 Studs **über** der Kamera. Beim Zoomen oder Neigen rutschte die Platte aus dem Bild. Dann entstanden keine neuen Flocken mehr, und der Schnee in der Welt war weg.
- Die Bildschirm-Flocken (UI) und der Nebel (Licht) sind keine Partikel. Darum blieben sie.
- Im MCP-Test war der Fehler nicht zu sehen, weil Studio dort nur wenige Bilder rendert.

## Lösung
- 08.12.2026 in `StarterPlayerScripts.HWKWorld`: `HWK_LocalSnow` ist jetzt ein großer Kasten (70 × 44 × 70), der die Kamera **umschließt**. Damit ist er nie außerhalb des Bildes.
- Die Flocken entstehen im ganzen Kasten (`Shape = Box`, `ShapeStyle = Volume`), nicht mehr nur an der Unterseite.
- Playtest: ganz raus- und reingezoomt, Kamera geneigt. Der Schnee fällt weiter, die Kamera ist immer im Kasten, keine neuen Fehler. Gespeichert.
- Beim Regen (`HWK_LocalRain`) steckt dieselbe Ursache drin, er wurde nicht umgebaut. Siehe [[05_Aufgaben/Backlog]].

## Quellen
- [Particle emitter particles abruptly disappear after not looking at them (DevForum)](https://devforum.roblox.com/t/particle-emitter-particles-abruptly-disappear-after-not-looking-at-them/3247949)
- [ParticleEmitters parented to Attachments get culled when the Attachment is no longer visible (DevForum)](https://devforum.roblox.com/t/particleemitters-parented-to-attachments-get-culled-when-the-attachment-is-no-longer-visible/1769724)
