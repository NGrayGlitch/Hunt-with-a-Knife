---
typ: luau
status: lernen
erstellt: 2026-12-07
tags: [luau, lernen]
---
# Animation per Script mit Motor6D.Transform

## Kurz erklärt
- Eine Animation kann man auch ohne hochgeladenes Animations-Asset abspielen: Ein LocalScript dreht die Gelenke (`Motor6D`) jeden Frame selbst.
- **`Motor6D.C0` darf man dafür nicht mehr benutzen.** In aktuellen Roblox-Versionen ist es für Scripts gesperrt („read only“).
- Stattdessen `Motor6D.Transform` setzen. Der Animator setzt `Transform` jeden Frame selbst zurück, deshalb muss das eigene Script danach laufen: in `RunService.Stepped`.
- Die eigene Drehung kommt **zusätzlich** zur normalen Roblox-Animation dazu.
- So ist der Karambit-Spezialschlag gebaut → [[02_Systeme/Waffen]] (Modul `ReplicatedStorage.HWK.SlashFx`).

## Beispiel
```lua
local RunService = game:GetService("RunService")

local shoulder = character:WaitForChild("RightUpperArm"):WaitForChild("RightShoulder") -- Motor6D
local start = os.clock()

local conn
conn = RunService.Stepped:Connect(function()
	local t = (os.clock() - start) / 0.4 -- Schlag dauert 0,4 s
	if t >= 1 then
		conn:Disconnect()
		return
	end
	local angle = math.sin(t * math.pi) * math.rad(70)
	shoulder.Transform = shoulder.Transform * CFrame.Angles(0, angle, 0)
end)
```

## Häufige Fehler
- `C0` setzen → Fehler „read only“, das Gelenk bewegt sich nicht.
- `Transform` in `RenderStepped` setzen: Im MCP-Test feuert das kaum, weil Studio im Hintergrund wenig rendert.
- Die Drehung einfach überschreiben statt mit `*` anhängen: Dann ist die normale Roblox-Animation an diesem Gelenk weg.
- Läuft gerade keine Roblox-Animation, setzt niemand `Transform` zurück. Dann dreht das Beispiel oben jeden Frame weiter. Der echte Code in `SlashFx` merkt sich deshalb, was er zuletzt geschrieben hat, und setzt am Ende den alten Wert zurück.

## Verwandt
- [[02_Systeme/Waffen]]
- [[03_Luau-Wissen/Code-Regeln]]
