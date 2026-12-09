---
typ: luau
status: fertig
erstellt: 2026-12-05
tags: [luau, regeln]
---
# Code-Regeln für unser Spiel

Gilt für alles, was Claude oder Rani programmiert.

## Sicherheit
- **Server entscheidet.** Geld, Items, Schaden immer auf dem Server berechnen.
- **Dem Client nie vertrauen.** Alles, was über RemoteEvents kommt, prüfen (Typ, Wert, Abstand, Cooldown).
- Kaufbare Dinge nur über `MarketplaceService.ProcessReceipt` vergeben.

## Struktur
- `ServerScriptService` → Server-Logik
- `ReplicatedStorage` → geteilte ModuleScripts, Remotes
- `StarterPlayerScripts` / `StarterGui` → Client und UI
- Logik in **ModuleScripts**, wenige Haupt-Scripts, die sie laden.
- Ein System = ein Modul (siehe `02_Systeme`).

## Daten
- `DataStoreService` immer mit `pcall` und Wiederholungsversuchen.
- Beim Verlassen und regelmäßig speichern; bei Server-Shutdown `game:BindToClose` nutzen.
- Bei größeren Projekten eine bewährte Bibliothek (z.B. ProfileStore) erwägen.

## Stil
- Variablen in `camelCase`, Module in `PascalCase`.
- `task.wait` statt `wait`, `task.spawn` statt `spawn`.
- Typen nutzen, wo sinnvoll (`--!strict` oben im Script).
- Kommentare auf Deutsch, Code-Namen Englisch.

## Performance
- Keine Endlosschleifen ohne `task.wait`.
- Verbindungen (`:Connect`) wieder trennen, wenn nicht mehr nötig.
- Handy-Spieler mitdenken: wenige Parts, einfache Effekte.
