--[[
	KarambitBuilder  (ModuleScript)
	===============================

	Baut ein Karambit-Messer im Roblox-Blocky-Stil – nur aus normalen Parts
	und WedgeParts mit Studs-Oberflächen. Vorlage: silberne Krallenklinge mit
	drei Zacken und dunkler Gravur, violette Akzente, schwarzer Griff,
	Fingerring.

	VERWENDUNG (z. B. in einem Script in ServerScriptService):

		local KarambitBuilder = require(game.ReplicatedStorage.KarambitBuilder)

		-- 1) Als Tool (für StarterPack / Backpack):
		local tool = KarambitBuilder.buildTool()
		tool.Parent = game.StarterPack

		-- 2) Als verankertes Schaumodell (z. B. Shop-Vitrine):
		local model = KarambitBuilder.buildModel(CFrame.new(0, 5, 0))
		model.Parent = workspace

	KOORDINATEN
		Alle Maße sind in Studs (bei Config.Scale = 1). Das Messer liegt im
		"Profil" – einer flachen Ebene wie auf dem Referenzbild:
			x = Längsrichtung (negativ = Klinge links, positiv = Ring rechts)
			y = nach oben
			(0, 0) = Mitte des schwarzen Griffs (dort hält die Hand)
		Die Dicke (Tiefe) jedes Teils steht in Config.Thickness.

	TEILE ANPASSEN
		Farben, Material, Größe und Dicken: siehe "EINSTELLUNGEN".
		Form einzelner Bereiche: siehe "MODELLDATEN" – jeder Eintrag ist mit
		dem Bereich kommentiert (Klinge, Zacken, Gravur, Schnabel, Griff, Ring).
]]

local KarambitBuilder = {}

------------------------------------------------------------------------
-- EINSTELLUNGEN
------------------------------------------------------------------------
local Config = {
	-- Gesamtgröße. 1 = ca. 4 Studs lang (Spitze bis Ring), 0.75 = ca. 3 Studs.
	Scale = 1,

	-- Material aller Teile. SmoothPlastic zeigt die Studs am deutlichsten;
	-- Enum.Material.Metal geht auch (dann wirken die Studs schwächer).
	Material = Enum.Material.SmoothPlastic,

	-- Oberfläche der beiden großen Seitenflächen (vorne/hinten).
	-- Studs = klassische Roblox-Noppen, Smooth = glatt.
	-- Hinweis: Roblox-Studs sind immer 1x1 Stud groß. Auf einem 4 Studs langen
	-- Messer sieht man sie deshalb nur auf den größeren Flächen (teilweise).
	StudSurface = Enum.SurfaceType.Studs,

	-- Optional (empfohlen): feines Studs-Muster als Textur auf ALLEN
	-- Seitenflächen. Lade assets/StudTexture.png aus diesem Repo in Roblox
	-- hoch (Asset Manager -> Import) und trage die ID ein, z. B.
	-- "rbxassetid://123456789". nil = aus (dann nur StudSurface).
	StudTexture = nil,
	StudTextureSize = 0.25, -- Kachelgröße in Studs (kleiner = feinere Studs)
	StudTextureTransparency = 0,

	Colors = {
		Blade = Color3.fromRGB(168, 168, 176), -- Klinge (Silbergrau #A8A8B0)
		Engraving = Color3.fromRGB(74, 74, 82), -- Gravur (Dunkelgrau #4A4A52)
		Frame = Color3.fromRGB(196, 198, 206), -- Griffrahmen + Ring (helles Silber)
		FrameDark = Color3.fromRGB(150, 151, 162), -- Hals vorne (im Schatten)
		Grip = Color3.fromRGB(26, 26, 26), -- Griffwicklung (Schwarz #1A1A1A)
		GripRibs = Color3.fromRGB(58, 58, 66), -- Rillen auf der Wicklung
		VioletDark = Color3.fromRGB(96, 42, 156), -- Violett-Verlauf (dunkel)
		Violet = Color3.fromRGB(142, 63, 208), -- Violett (#8E3FD0)
		VioletLight = Color3.fromRGB(184, 146, 228), -- Violett-Verlauf (hell)
		Eye = Color3.fromRGB(12, 12, 14), -- Auge im Schnabel
		Shadow = Color3.fromRGB(58, 44, 68), -- dunkle Kehle unter dem Schnabel
	},

	-- Glanz (0 = matt). Gilt für die metallischen Farben.
	Reflectance = {
		Blade = 0.12,
		Frame = 0.12,
		FrameDark = 0.08,
	},

	-- Dicke der Teile in Studs (Tiefe senkrecht zum Profil).
	Thickness = {
		Blade = 0.16, -- Klingenblatt
		Engraving = 0.2, -- Gravur (steht 0.02 über die Klinge hinaus)
		Accent = 0.22, -- dunkle Kehle
		Frame = 0.34, -- Griffrahmen
		Beak = 0.36, -- violetter Schnabel
		TopBar = 0.38, -- violette Oberkante des Griffs
		Grip = 0.4, -- schwarze Griffwicklung
		Ribs = 0.44, -- Rillen
		Detail = 0.42, -- Auge
		Ring = 0.3, -- Fingerring
	},

	-- Kleiner Dickenunterschied zwischen überlappenden Nachbarteilen gleicher
	-- Art, damit keine Flächen flimmern (Z-Fighting).
	LayerOffset = 0.012,

	-- Wie das Tool in der Hand liegt (Karambit-Griff: Ring oben am Zeigefinger,
	-- Klinge unten aus der Faust, nach vorne gebogen).
	Grip = {
		Position = { 0, 0 }, -- Haltepunkt im Profil (Studs)
		AxisAngle = -17, -- Neigung der Griffachse im Profil (Grad)
	},
}
KarambitBuilder.Config = Config

------------------------------------------------------------------------
-- MODELLDATEN
-- Punkte sind {x, y} im Profil (Studs). Formen:
--   polygon : Umriss (Eckpunkte der Reihe nach); wird automatisch in
--             Dreiecke zerlegt, jedes Dreieck = 1-2 WedgeParts
--   bar     : gerade Leiste (Block) von "from" nach "to" mit Breite "width"
--   strip   : Kette aus Blöcken entlang eines Linienzugs; die Kante liegt
--             genau auf dem Linienzug, die Breite geht zur Seite "side"
--   ring    : Ring aus Blöcken (Achteck), Mitte/Innen-/Außenradius
------------------------------------------------------------------------

local DESIGN = {
	--=== KLINGE ===========================================================
	-- Umriss des Klingenblatts (Spitze -> Rücken -> Griff -> Schneide).
	{
		section = "Klinge", name = "Klingenblatt", shape = "polygon",
		color = "Blade", thickness = "Blade", hitbox = true,
		points = {
			{ -2.273, -1.16 }, -- Spitze
			{ -2.335, -0.935 }, -- Rücken (Außenbogen) ...
			{ -2.342, -0.564 },
			{ -2.222, -0.189 },
			{ -2.076, 0.044 }, -- Fuß von Zacke 1
			{ -2.022, -0.025 }, -- Kerbe hinter Zacke 1
			{ -1.913, 0.015 },
			{ -1.742, 0.284 }, -- Fuß von Zacke 2
			{ -1.425, 0.36 }, -- Kerbe zwischen Zacke 2 und 3
			{ -1.295, 0.425 }, -- Fuß von Zacke 3
			{ -0.989, 0.451 },
			{ -0.782, 0.236 }, -- (unter dem Griffrahmen verdeckt)
			{ -0.778, -0.076 }, -- Kerbe vor dem Griff
			{ -0.811, -0.225 }, -- Haken unter dem Schnabel
			{ -1.258, -0.131 }, -- Schneide (Innenbogen) ...
			{ -1.636, -0.211 },
			{ -1.851, -0.367 },
			{ -2.076, -0.633 },
			{ -2.196, -0.876 },
		},
	},

	--=== ZACKEN (auf dem Klingenrücken) ===================================
	{ section = "Zacken", name = "Zacke1", shape = "polygon", color = "Blade", thickness = "Blade", hitbox = true,
		points = { { -2.076, 0.044 }, { -1.96, 0.142 }, { -2.022, -0.025 } } },
	-- Zacke 2 ist ein Haken, der sich nach rechts biegt
	{ section = "Zacken", name = "Zacke2", shape = "polygon", color = "Blade", thickness = "Blade", hitbox = true,
		points = { { -1.742, 0.284 }, { -1.364, 0.567 }, { -1.458, 0.411 }, { -1.425, 0.36 } } },
	{ section = "Zacken", name = "Zacke3", shape = "polygon", color = "Blade", thickness = "Blade", hitbox = true,
		points = { { -1.295, 0.425 }, { -1.142, 0.596 }, { -0.989, 0.451 } } },

	--=== GRAVUR (dunkles Zeichen auf der Klinge) ============================
	{ section = "Gravur", name = "Diagonale", shape = "bar", color = "Engraving", thickness = "Engraving", studs = false,
		from = { -1.865, -0.145 }, to = { -1.589, 0.229 }, width = 0.065 },
	{ section = "Gravur", name = "Oben", shape = "bar", color = "Engraving", thickness = "Engraving", studs = false,
		thicknessOffset = 0.012, from = { -1.615, 0.222 }, to = { -1.28, 0.295 }, width = 0.062 },
	{ section = "Gravur", name = "Rechts", shape = "bar", color = "Engraving", thickness = "Engraving", studs = false,
		from = { -1.284, 0.295 }, to = { -1.356, 0.149 }, width = 0.051 },
	{ section = "Gravur", name = "Mitte", shape = "bar", color = "Engraving", thickness = "Engraving", studs = false,
		thicknessOffset = 0.012, from = { -1.578, 0.095 }, to = { -1.207, 0.051 }, width = 0.047 },
	{ section = "Gravur", name = "Unten", shape = "bar", color = "Engraving", thickness = "Engraving", studs = false,
		from = { -1.553, 0.102 }, to = { -1.651, -0.036 }, width = 0.044 },

	--=== SCHNABEL (violetter Vogelkopf zwischen Klinge und Griff) =========
	{
		section = "Schnabel", name = "Schnabel", shape = "polygon",
		color = "Violet", thickness = "Beak",
		points = { { -1.236, 0.185 }, { -0.989, 0.444 }, { -0.873, 0.404 }, { -0.902, 0.236 } },
	},
	{ section = "Schnabel", name = "Auge", shape = "bar", color = "Eye", thickness = "Detail", studs = false,
		from = { -1.08, 0.302 }, to = { -1.011, 0.342 }, width = 0.029 },
	{ section = "Schnabel", name = "Kehle", shape = "bar", color = "Shadow", thickness = "Accent", studs = false,
		from = { -1.229, 0.171 }, to = { -0.818, 0.142 }, width = 0.051 },

	--=== GRIFF: Oberkante mit Violett-Verlauf ===============================
	{
		section = "Griff", name = "Oberkante", shape = "strip", thickness = "TopBar", side = "right",
		width = 0.109,
		points = { { -0.876, 0.404 }, { -0.636, 0.542 }, { -0.571, 0.651 }, { -0.076, 0.629 }, { 0.367, 0.484 }, { 0.709, 0.276 } },
		colors = { "VioletDark", "VioletDark", "Violet", "VioletLight", "Frame" },
	},

	--=== GRIFF: Rahmen (silber) ===========================================
	-- Bogen entlang der Oberkante und der rechten Seite bis zum Ring
	{
		section = "Griff", name = "Rahmen", shape = "strip", color = "Frame", thickness = "Frame", side = "right",
		width = 0.4,
		points = { { -0.953, 0.258 }, { -0.582, 0.593 }, { 0.356, 0.44 }, { 0.709, 0.276 }, { 0.891, -0.033 }, { 1.047, -0.185 } },
	},
	-- Unterkante zwischen Griff und Ring
	{
		section = "Griff", name = "Rahmen_Unten", shape = "strip", color = "Frame", thickness = "Frame", side = "left",
		thicknessOffset = 0.024, width = 0.327,
		points = { { 0.491, -0.331 }, { 0.524, -0.396 }, { 0.745, -0.458 }, { 0.836, -0.527 } },
	},
	-- Ansatz des Rahmens an der oberen linken Ringkante
	{ section = "Griff", name = "Rahmen_Ringansatz", shape = "bar", color = "Frame", thickness = "Frame",
		thicknessOffset = 0.018, from = { 0.798, -0.474 }, to = { 1.038, -0.234 }, width = 0.109 },
	-- Übergang Rahmen -> Ring (oben)
	{ section = "Griff", name = "Rahmen_Ring", shape = "bar", color = "Frame", thickness = "Frame",
		thicknessOffset = 0.006, from = { 0.982, -0.185 }, to = { 1.182, -0.287 }, width = 0.124 },
	-- Hals vorne (zwischen Schnabel und Wicklung) mit Dorn nach unten
	{ section = "Griff", name = "Hals", shape = "bar", color = "FrameDark", thickness = "Frame", thicknessOffset = 0.036,
		from = { -0.771, 0.098 }, to = { -0.473, 0.022 }, width = 0.345 },
	{ section = "Griff", name = "Dorn_Vorne", shape = "polygon", color = "Frame", thickness = "Frame",
		thicknessOffset = 0.024, points = { { -0.629, -0.105 }, { -0.575, -0.189 }, { -0.469, -0.073 } } },

	--=== GRIFF: schwarze Wicklung =========================================
	{ section = "Griff", name = "Handle", shape = "bar", color = "Grip", thickness = "Grip", handle = true,
		from = { -0.498, 0.12 }, to = { 0.309, 0.015 }, width = 0.291 },
	{
		section = "Griff", name = "Wicklung_Oben", shape = "strip", color = "Grip", thickness = "Grip", side = "right",
		thicknessOffset = 0.012, width = 0.145,
		points = { { -0.473, 0.229 }, { -0.291, 0.305 }, { 0.109, 0.327 }, { 0.298, 0.244 } },
	},
	{ section = "Griff", name = "Wicklung_Hinten", shape = "polygon", color = "Grip", thickness = "Grip",
		thicknessOffset = 0.036, points = { { 0.153, -0.113 }, { 0.495, -0.335 }, { 0.509, -0.164 }, { 0.371, 0.149 } } },

	-- Rillen der Wicklung
	{ section = "Griff", name = "Rille1", shape = "bar", color = "GripRibs", thickness = "Ribs", studs = false,
		from = { -0.342, 0.273 }, to = { -0.262, -0.018 }, width = 0.029 },
	{ section = "Griff", name = "Rille2", shape = "bar", color = "GripRibs", thickness = "Ribs", studs = false,
		from = { -0.124, 0.316 }, to = { -0.065, -0.058 }, width = 0.029 },
	{ section = "Griff", name = "Rille3", shape = "bar", color = "GripRibs", thickness = "Ribs", studs = false,
		from = { 0.109, 0.309 }, to = { 0.153, -0.102 }, width = 0.029 },
	{ section = "Griff", name = "Rille4", shape = "bar", color = "GripRibs", thickness = "Ribs", studs = false,
		from = { 0.305, 0.164 }, to = { 0.371, -0.255 }, width = 0.029 },

	--=== RING =============================================================
	{
		section = "Ring", name = "Fingerring", shape = "ring",
		color = "Frame", thickness = "Ring",
		center = { 1.244, -0.68 }, innerCenter = { 1.185, -0.691 }, innerRadius = 0.276, outerRadius = 0.407,
		segments = 8,
	},
	{ section = "Ring", name = "Flosse", shape = "polygon", color = "Frame", thickness = "Ring", thicknessOffset = 0.024,
		points = { { 1.255, -0.298 }, { 1.364, -0.175 }, { 1.484, -0.356 } } },
	{ section = "Ring", name = "Dorn_Unten", shape = "polygon", color = "Frame", thickness = "Ring", thicknessOffset = 0.024,
		points = { { 1.084, -1.076 }, { 1.236, -1.076 }, { 1.16, -1.189 } } },
}
KarambitBuilder.Design = DESIGN

------------------------------------------------------------------------
-- GEOMETRIE (ab hier muss normalerweise nichts geändert werden)
------------------------------------------------------------------------
local EPS = 1e-6
local MIN_PART_SIZE = 0.004
local NORMAL = Vector3.new(0, 0, 1) -- Profilnormale (Dickenrichtung)

local function vec(p, scale)
	return Vector3.new(p[1] * scale, p[2] * scale, 0)
end

local function cross2(o, a, b)
	return (a.X - o.X) * (b.Y - o.Y) - (a.Y - o.Y) * (b.X - o.X)
end

local function angleAt(a, b, c) -- Winkel bei b
	local u, v = (a - b).Unit, (c - b).Unit
	local d = math.max(-1, math.min(1, u:Dot(v)))
	return math.acos(d)
end

local function minAngle(a, b, c)
	return math.min(angleAt(c, a, b), angleAt(a, b, c), angleAt(b, c, a))
end

-- Zerlegt ein einfaches Polygon in Dreiecke (Ear-Clipping, bevorzugt
-- möglichst "dicke" Dreiecke).
local function triangulate(points)
	local n = #points
	local area = 0
	for i = 1, n do
		local p, q = points[i], points[i % n + 1]
		area = area + (p.X * q.Y - q.X * p.Y)
	end
	local idx = {}
	for i = 1, n do
		idx[i] = (area >= 0) and i or (n + 1 - i) -- gegen den Uhrzeigersinn
	end

	local tris = {}
	while #idx > 3 do
		local count = #idx
		local best, bestScore = nil, -1
		for i = 1, count do
			local ia, ib, ic = idx[(i - 2) % count + 1], idx[i], idx[i % count + 1]
			local a, b, c = points[ia], points[ib], points[ic]
			if cross2(a, b, c) > EPS then
				local isEar = true
				for j = 1, count do
					local k = idx[j]
					if k ~= ia and k ~= ib and k ~= ic then
						local p = points[k]
						if cross2(a, b, p) >= -EPS and cross2(b, c, p) >= -EPS and cross2(c, a, p) >= -EPS then
							isEar = false
							break
						end
					end
				end
				if isEar then
					local score = minAngle(a, b, c)
					if score > bestScore then
						best, bestScore = i, score
					end
				end
			end
		end
		if not best then
			error("KarambitBuilder: Polygon konnte nicht zerlegt werden (überschneidet sich der Umriss?)")
		end
		local ia, ib, ic = idx[(best - 2) % count + 1], idx[best], idx[best % count + 1]
		table.insert(tris, { points[ia], points[ib], points[ic] })
		table.remove(idx, best)
	end
	table.insert(tris, { points[idx[1]], points[idx[2]], points[idx[3]] })
	return tris
end

-- Liefert die Teile-Beschreibungen (Klasse, Größe, CFrame im Profil) für
-- einen Eintrag aus DESIGN. Ein Dreieck wird in zwei rechtwinklige Keile
-- (WedgeParts) zerlegt.
local function triangleSpecs(a, b, c, thickness)
	local ab, ac, bc = b - a, c - a, c - b
	local abd, acd, bcd = ab:Dot(ab), ac:Dot(ac), bc:Dot(bc)
	if abd > acd and abd > bcd then
		c, a = a, c
	elseif acd > bcd and acd > abd then
		a, b = b, a
	end
	ab, ac, bc = b - a, c - a, c - b

	local right = ac:Cross(ab).Unit
	local up = bc:Cross(right).Unit
	local back = bc.Unit
	local height = math.abs(ab:Dot(up))
	local specs = {}
	local depth1 = math.abs(ab:Dot(back))
	local depth2 = math.abs(ac:Dot(back))
	if height < MIN_PART_SIZE then
		return specs
	end
	if depth1 >= MIN_PART_SIZE then
		table.insert(specs, {
			className = "WedgePart",
			size = Vector3.new(thickness, height, depth1),
			cframe = CFrame.fromMatrix((a + b) / 2, right, up, back),
		})
	end
	if depth2 >= MIN_PART_SIZE then
		table.insert(specs, {
			className = "WedgePart",
			size = Vector3.new(thickness, height, depth2),
			cframe = CFrame.fromMatrix((a + c) / 2, -right, up, -back),
		})
	end
	return specs
end

-- Block mit Mittellinie p1 -> p2. Lokale Achsen: X = Länge, Y = Dicke,
-- Z = Breite. Dadurch liegen Top/Bottom (die Studs-Seiten) im Profil.
local function barSpec(p1, p2, width, thickness)
	local dir = p2 - p1
	local x = dir.Unit
	local y = NORMAL
	local z = x:Cross(y)
	return {
		className = "Part",
		size = Vector3.new(dir.Magnitude, thickness, width),
		cframe = CFrame.fromMatrix((p1 + p2) / 2, x, y, z),
	}
end

local function perpendicular(d, side)
	-- Einheitsvektor senkrecht zu d, zur Seite "side" ("right"/"left")
	if side == "left" then
		return Vector3.new(-d.Y, d.X, 0)
	end
	return Vector3.new(d.Y, -d.X, 0)
end

-- Kette aus Blöcken: die Außenkante folgt exakt dem Linienzug.
local function stripSpecs(points, width, side, thickness, offset)
	local specs = {}
	local n = #points
	for i = 1, n - 1 do
		local p1, p2 = points[i], points[i + 1]
		local d = (p2 - p1).Unit
		local extStart, extEnd = 0, 0
		-- Verlängerung an "einspringenden" Ecken, damit keine Lücke entsteht
		if i > 1 then
			local dPrev = (p1 - points[i - 1]).Unit
			local turn = dPrev.X * d.Y - dPrev.Y * d.X -- >0 = Linksknick
			local concave = (side == "right" and turn > 0) or (side == "left" and turn < 0)
			if concave then
				local theta = math.acos(math.max(-1, math.min(1, dPrev:Dot(d))))
				extStart = width * math.tan(theta / 2)
			end
		end
		if i < n - 1 then
			local dNext = (points[i + 2] - p2).Unit
			local turn = d.X * dNext.Y - d.Y * dNext.X
			local concave = (side == "right" and turn > 0) or (side == "left" and turn < 0)
			if concave then
				local theta = math.acos(math.max(-1, math.min(1, d:Dot(dNext))))
				extEnd = width * math.tan(theta / 2)
			end
		end
		local inward = perpendicular(d, side) * (width / 2)
		local a = p1 - d * extStart + inward
		local b = p2 + d * extEnd + inward
		local t = thickness + ((i % 2 == 0) and offset or 0)
		table.insert(specs, barSpec(a, b, width, t))
	end
	return specs
end

-- Ring aus N Blöcken (regelmäßiges N-Eck). Das Loch darf gegenüber dem
-- Außenrand verschoben sein (innerCenter), dann ist die Wand ungleich dick.
local function ringSpecs(center, innerCenter, innerR, outerR, segments, rotation, thickness, offset)
	local specs = {}
	local length = 2 * outerR * math.tan(math.pi / segments)
	for i = 0, segments - 1 do
		local ang = math.rad(rotation) + i * 2 * math.pi / segments
		local radial = Vector3.new(math.cos(ang), math.sin(ang), 0)
		local tangent = Vector3.new(-math.sin(ang), math.cos(ang), 0)
		local width = outerR - innerR + (center - innerCenter):Dot(radial)
		local c = center + radial * (outerR - width / 2)
		local t = thickness + ((i % 2 == 1) and offset or 0)
		table.insert(specs, barSpec(c - tangent * (length / 2), c + tangent * (length / 2), width, t))
	end
	return specs
end

local function specsForEntry(entry, scale)
	local th = entry.thickness
	if type(th) == "string" then
		th = Config.Thickness[th]
	end
	th = (th + (entry.thicknessOffset or 0)) * scale
	local offset = Config.LayerOffset * scale

	if entry.shape == "bar" then
		return { barSpec(vec(entry.from, scale), vec(entry.to, scale), entry.width * scale, th) }
	elseif entry.shape == "polygon" then
		local pts = {}
		for i, p in ipairs(entry.points) do
			pts[i] = vec(p, scale)
		end
		local specs = {}
		for _, tri in ipairs(triangulate(pts)) do
			for _, s in ipairs(triangleSpecs(tri[1], tri[2], tri[3], th)) do
				table.insert(specs, s)
			end
		end
		return specs
	elseif entry.shape == "strip" then
		local pts = {}
		for i, p in ipairs(entry.points) do
			pts[i] = vec(p, scale)
		end
		return stripSpecs(pts, entry.width * scale, entry.side or "right", th, offset)
	elseif entry.shape == "ring" then
		return ringSpecs(
			vec(entry.center, scale),
			vec(entry.innerCenter or entry.center, scale),
			entry.innerRadius * scale,
			entry.outerRadius * scale,
			entry.segments or 8,
			entry.rotation or 0,
			th,
			offset
		)
	end
	error("KarambitBuilder: unbekannte Form '" .. tostring(entry.shape) .. "'")
end

local ALL_FACES = { "TopSurface", "BottomSurface", "LeftSurface", "RightSurface", "FrontSurface", "BackSurface" }

-- Setzt die Oberflächen: die beiden großen Seitenflächen (vorne/hinten im
-- Profil) bekommen Studs, alle schmalen Kanten bleiben glatt.
local function applySurfaces(part, studs)
	for _, face in ipairs(ALL_FACES) do
		part[face] = Enum.SurfaceType.Smooth
	end
	if not studs then
		return
	end
	-- Mit Studs-Textur bleiben die Flächen glatt (die Textur zeigt die Studs).
	local surface = Config.StudTexture and Enum.SurfaceType.Smooth or Config.StudSurface
	local faces
	if part:IsA("WedgePart") then
		part.LeftSurface = surface
		part.RightSurface = surface
		faces = { Enum.NormalId.Left, Enum.NormalId.Right }
	else
		part.TopSurface = surface
		part.BottomSurface = surface
		faces = { Enum.NormalId.Top, Enum.NormalId.Bottom }
	end
	if Config.StudTexture then
		for _, face in ipairs(faces) do
			local tex = Instance.new("Texture")
			tex.Name = "Studs"
			tex.Texture = Config.StudTexture
			tex.Face = face
			tex.StudsPerTileU = Config.StudTextureSize * Config.Scale
			tex.StudsPerTileV = Config.StudTextureSize * Config.Scale
			tex.Transparency = Config.StudTextureTransparency
			tex.Parent = part
		end
	end
end

------------------------------------------------------------------------
-- BAUEN
------------------------------------------------------------------------

-- Farbtabelle für einen Skin: Config.Colors, überschrieben von skin.Colors.
-- Ein Skin ist eine Tabelle wie { Name = "...", Colors = { Blade = Color3... } }
-- (siehe SkinCatalog). Ohne Skin gelten die Farben aus Config.Colors.
local function resolveColors(skin)
	local colors = {}
	for key, value in pairs(Config.Colors) do
		colors[key] = value
	end
	if skin and skin.Colors then
		for key, value in pairs(skin.Colors) do
			colors[key] = value
		end
	end
	return colors
end

-- Erzeugt alle Teile. Gibt (handle, parts) zurück.
-- parent  : Instanz, in die die Bereichs-Modelle gelegt werden
-- origin  : CFrame des Profils in der Welt (x/y = Profil, z = Dicke)
-- anchored: true für statische Modelle, false für das Tool
-- skin    : optional, Skin-Tabelle mit Farben (siehe resolveColors)
function KarambitBuilder.buildParts(parent, origin, anchored, skin)
	local scale = Config.Scale
	local colors = resolveColors(skin)
	local sections = {}
	local handle = nil
	local parts = {}

	for _, entry in ipairs(DESIGN) do
		local specs = specsForEntry(entry, scale)
		for i, spec in ipairs(specs) do
			local part = Instance.new(spec.className)
			if entry.handle then
				part.Name = "Handle"
			elseif #specs > 1 then
				part.Name = entry.name .. "_" .. i
			else
				part.Name = entry.name
			end
			part.Size = spec.size
			part.CFrame = origin * spec.cframe
			local colorKey = entry.color
			if entry.colors then
				colorKey = entry.colors[math.min(i, #entry.colors)]
			end
			part.Color = colors[colorKey]
			part.Material = Config.Material
			part.Reflectance = Config.Reflectance[colorKey] or 0
			part.Anchored = anchored
			part.CanCollide = false
			part.CanTouch = entry.hitbox == true or entry.handle == true
			part.Massless = not entry.handle
			applySurfaces(part, entry.studs ~= false)

			if entry.handle then
				handle = part
				part.Parent = parent
			else
				local section = sections[entry.section]
				if not section then
					section = Instance.new("Model")
					section.Name = entry.section
					section.Parent = parent
					sections[entry.section] = section
				end
				part.Parent = section
			end
			table.insert(parts, part)
		end
	end
	return handle, parts
end

-- Verankertes Modell (z. B. als Deko oder im Shop). cframe = Lage des Messers.
function KarambitBuilder.buildModel(cframe, skin)
	local model = Instance.new("Model")
	model.Name = "Karambit"
	local handle = KarambitBuilder.buildParts(model, cframe or CFrame.new(0, 5, 0), true, skin)
	model.PrimaryPart = handle
	return model
end

-- Tool zum Ausrüsten. Alle Teile sind per WeldConstraint mit "Handle" verbunden.
function KarambitBuilder.buildTool(skin)
	local tool = Instance.new("Tool")
	tool.Name = "Karambit"
	tool.ToolTip = (skin and skin.Name) or "Karambit"
	if skin and skin.Id then
		tool:SetAttribute("SkinId", skin.Id)
	end
	tool.RequiresHandle = true
	tool.CanBeDropped = false

	local origin = CFrame.new(0, 2, 0)
	local handle, parts = KarambitBuilder.buildParts(tool, origin, false, skin)
	for _, part in ipairs(parts) do
		if part ~= handle then
			local weld = Instance.new("WeldConstraint")
			weld.Name = "Weld_" .. part.Name
			weld.Part0 = handle
			weld.Part1 = part
			weld.Parent = part
		end
	end

	-- Griffpunkt: Hand am Haltepunkt, Griffachse zeigt nach oben (Ring am
	-- Zeigefinger), die Klinge kommt unten aus der Faust und zeigt nach vorne.
	local scale = Config.Scale
	local angle = math.rad(Config.Grip.AxisAngle)
	local axis = Vector3.new(math.cos(angle), math.sin(angle), 0)
	local gripPos = Vector3.new(Config.Grip.Position[1] * scale, Config.Grip.Position[2] * scale, 0)
	local gripWorld = origin * CFrame.fromMatrix(gripPos, NORMAL, axis, NORMAL:Cross(axis))
	tool.Grip = handle.CFrame:ToObjectSpace(gripWorld)
	return tool
end

return KarambitBuilder
