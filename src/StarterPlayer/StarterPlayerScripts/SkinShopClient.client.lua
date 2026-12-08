--[[
	SkinShopClient  (LocalScript, StarterPlayer > StarterPlayerScripts)
	===================================================================

	Shop-Oberfläche für Messer-Skins. Unten links gibt es einen Button
	"Shop". Er öffnet ein Fenster mit allen Skins aus SkinCatalog: Vorschau,
	Name, Preis und ein Button zum Ausrüsten. Das Ausrüsten erledigt der
	Server (SkinService). Im Testmodus ist alles kostenlos.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local SkinCatalog = require(ReplicatedStorage:WaitForChild("SkinCatalog"))
local shopFolder = ReplicatedStorage:WaitForChild("SkinShop")
local previews = shopFolder:WaitForChild("Previews")
local getState = shopFolder:WaitForChild("GetState")
local equipSkin = shopFolder:WaitForChild("EquipSkin")

local COLORS = {
	Panel = Color3.fromRGB(28, 26, 36),
	Card = Color3.fromRGB(44, 40, 58),
	Accent = Color3.fromRGB(142, 63, 208),
	Equipped = Color3.fromRGB(70, 150, 90),
	Text = Color3.fromRGB(240, 238, 245),
	SubText = Color3.fromRGB(180, 175, 195),
}

local function corner(parent, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 8)
	c.Parent = parent
	return c
end

local function label(parent, text, size, color, bold)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Text = text
	l.TextSize = size
	l.TextColor3 = color or COLORS.Text
	l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextWrapped = true
	l.Parent = parent
	return l
end

------------------------------------------------------------------------
-- Grundgerüst
------------------------------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "SkinShop"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local openButton = Instance.new("TextButton")
openButton.Name = "OpenShop"
openButton.Size = UDim2.fromOffset(120, 44)
openButton.Position = UDim2.new(0, 16, 1, -60)
openButton.BackgroundColor3 = COLORS.Accent
openButton.Text = "Shop"
openButton.TextSize = 20
openButton.Font = Enum.Font.GothamBold
openButton.TextColor3 = COLORS.Text
openButton.Parent = gui
corner(openButton, 10)

local window = Instance.new("Frame")
window.Name = "Window"
window.AnchorPoint = Vector2.new(0.5, 0.5)
window.Position = UDim2.fromScale(0.5, 0.5)
window.Size = UDim2.fromOffset(560, 420)
window.BackgroundColor3 = COLORS.Panel
window.Visible = false
window.Parent = gui
corner(window, 12)

local title = label(window, "Messer-Shop", 24, COLORS.Text, true)
title.Position = UDim2.fromOffset(20, 14)
title.Size = UDim2.new(1, -80, 0, 30)

local hint = label(window, "", 14, COLORS.SubText)
hint.Position = UDim2.fromOffset(20, 44)
hint.Size = UDim2.new(1, -40, 0, 20)

local closeButton = Instance.new("TextButton")
closeButton.Name = "Close"
closeButton.Size = UDim2.fromOffset(36, 36)
closeButton.Position = UDim2.new(1, -50, 0, 12)
closeButton.BackgroundColor3 = COLORS.Card
closeButton.Text = "X"
closeButton.TextSize = 18
closeButton.Font = Enum.Font.GothamBold
closeButton.TextColor3 = COLORS.Text
closeButton.Parent = window
corner(closeButton, 8)

local list = Instance.new("ScrollingFrame")
list.Name = "List"
list.Position = UDim2.fromOffset(20, 76)
list.Size = UDim2.new(1, -40, 1, -96)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 6
list.AutomaticCanvasSize = Enum.AutomaticSize.Y
list.CanvasSize = UDim2.new()
list.Parent = window

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 10)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list

------------------------------------------------------------------------
-- Skin-Karten
------------------------------------------------------------------------
local cards = {} -- [skinId] = { button = TextButton, price = TextLabel }

local function makePreview(parent, skinId)
	local viewport = Instance.new("ViewportFrame")
	viewport.Size = UDim2.fromOffset(170, 100)
	viewport.Position = UDim2.fromOffset(8, 8)
	viewport.BackgroundColor3 = Color3.fromRGB(70, 64, 90)
	viewport.Ambient = Color3.fromRGB(170, 170, 180)
	viewport.LightColor = Color3.fromRGB(255, 255, 255)
	viewport.LightDirection = Vector3.new(-1, -1, -2)
	viewport.Parent = parent
	corner(viewport, 8)

	local source = previews:FindFirstChild(skinId)
	if not source then
		return viewport
	end
	local model = source:Clone()
	model.Parent = viewport

	-- Kamera vor das Profil (Messer liegt in der X/Y-Ebene)
	local boxCFrame, boxSize = model:GetBoundingBox()
	local camera = Instance.new("Camera")
	camera.FieldOfView = 30
	local distance = math.max(boxSize.X / 1.7, boxSize.Y) / (2 * math.tan(math.rad(15))) + boxSize.Z
	camera.CFrame = CFrame.new(boxCFrame.Position + Vector3.new(0, 0, distance), boxCFrame.Position)
	camera.Parent = viewport
	viewport.CurrentCamera = camera
	return viewport
end

local function setStatus(text)
	hint.Text = text
end

local refresh -- vorwärts deklariert

local function makeCard(skin, order)
	local card = Instance.new("Frame")
	card.Name = skin.Id
	card.LayoutOrder = order
	card.Size = UDim2.new(1, -8, 0, 116)
	card.BackgroundColor3 = COLORS.Card
	card.Parent = list
	corner(card, 10)

	makePreview(card, skin.Id)

	local name = label(card, skin.Name, 20, COLORS.Text, true)
	name.Position = UDim2.fromOffset(192, 10)
	name.Size = UDim2.new(1, -330, 0, 24)

	local desc = label(card, skin.Description or "", 14, COLORS.SubText)
	desc.Position = UDim2.fromOffset(192, 38)
	desc.Size = UDim2.new(1, -330, 0, 40)

	local price = label(card, "", 15, COLORS.SubText, true)
	price.Position = UDim2.fromOffset(192, 84)
	price.Size = UDim2.new(1, -330, 0, 20)

	local button = Instance.new("TextButton")
	button.Name = "Equip"
	button.Size = UDim2.fromOffset(120, 40)
	button.Position = UDim2.new(1, -132, 0.5, -20)
	button.BackgroundColor3 = COLORS.Accent
	button.Text = "Ausrüsten"
	button.TextSize = 16
	button.Font = Enum.Font.GothamBold
	button.TextColor3 = COLORS.Text
	button.AutoButtonColor = true
	button.Parent = card
	corner(button, 8)

	button.MouseButton1Click:Connect(function()
		if button.Text ~= "Ausrüsten" then
			return -- schon ausgerüstet, gesperrt oder Anfrage läuft
		end
		button.Text = "..."
		local called, ok, err = pcall(function()
			return equipSkin:InvokeServer(skin.Id)
		end)
		if not called then
			ok, err = false, nil
		end
		if ok then
			setStatus(skin.Name .. " ausgerüstet.")
		else
			setStatus(err or "Das hat nicht geklappt.")
		end
		refresh()
	end)

	cards[skin.Id] = { button = button, price = price }
end

refresh = function()
	local ok, state = pcall(function()
		return getState:InvokeServer()
	end)
	if not ok or type(state) ~= "table" then
		setStatus("Shop gerade nicht erreichbar.")
		return
	end
	local owned = {}
	for _, id in ipairs(state.Owned or {}) do
		owned[id] = true
	end
	if state.TestModeFree then
		setStatus("Testmodus: alle Skins sind kostenlos.")
	end
	for _, skin in ipairs(SkinCatalog.Skins) do
		local card = cards[skin.Id]
		if card then
			if state.TestModeFree or (skin.PriceRobux or 0) <= 0 then
				card.price.Text = (skin.PriceRobux or 0) > 0 and ("Kostenlos (Test) – später R$ " .. skin.PriceRobux)
					or "Kostenlos"
			else
				card.price.Text = "R$ " .. skin.PriceRobux
			end
			if state.Equipped == skin.Id then
				card.button.Text = "Ausgerüstet"
				card.button.BackgroundColor3 = COLORS.Equipped
				card.button.Active = false
			elseif owned[skin.Id] then
				card.button.Text = "Ausrüsten"
				card.button.BackgroundColor3 = COLORS.Accent
				card.button.Active = true
			else
				card.button.Text = "Gesperrt"
				card.button.BackgroundColor3 = COLORS.Card
				card.button.Active = false
			end
		end
	end
end

for i, skin in ipairs(SkinCatalog.Skins) do
	makeCard(skin, i)
end

openButton.MouseButton1Click:Connect(function()
	window.Visible = not window.Visible
	if window.Visible then
		refresh()
	end
end)

closeButton.MouseButton1Click:Connect(function()
	window.Visible = false
end)

gui.Parent = player:WaitForChild("PlayerGui")
