--[[
	SkinService  (Script, ServerScriptService)
	==========================================

	Gibt jedem Spieler sein Karambit im ausgewählten Skin und verarbeitet die
	Shop-Anfragen vom Client.

	- Beim Start wird für jeden Skin aus SkinCatalog ein Tool (Vorlage in
	  ServerStorage.KnifeSkins) und ein Vorschau-Modell (für den Shop in
	  ReplicatedStorage.SkinShop.Previews) gebaut.
	- Jeder Spieler startet mit SkinCatalog.DefaultSkinId.
	- Das Messer liegt in Backpack UND StarterGear, damit es nach dem
	  Respawn wieder da ist. Deshalb darf im StarterPack KEIN Karambit liegen.
	- Remotes in ReplicatedStorage.SkinShop:
	    GetState  (RemoteFunction) -> { Equipped, Owned, TestModeFree }
	    EquipSkin (RemoteFunction) -> (ok, fehlermeldung)

	Hinweis: Besitz und Auswahl werden noch nicht gespeichert (kein
	DataStore). Nach dem Neubeitritt hat jeder wieder den Standard-Skin.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local KarambitBuilder = require(ReplicatedStorage:WaitForChild("KarambitBuilder"))
local SkinCatalog = require(ReplicatedStorage:WaitForChild("SkinCatalog"))

local KNIFE_ATTRIBUTE = "SkinId" -- markiert Karambit-Tools (gesetzt von KarambitBuilder)

------------------------------------------------------------------------
-- Vorlagen und Vorschauen bauen
------------------------------------------------------------------------
local templateFolder = Instance.new("Folder")
templateFolder.Name = "KnifeSkins"
templateFolder.Parent = ServerStorage

local shopFolder = Instance.new("Folder")
shopFolder.Name = "SkinShop"

local previewFolder = Instance.new("Folder")
previewFolder.Name = "Previews"
previewFolder.Parent = shopFolder

local templates = {}
for _, skin in ipairs(SkinCatalog.Skins) do
	local tool = KarambitBuilder.buildTool(skin)
	tool.Name = "Karambit"
	tool.Parent = templateFolder
	templates[skin.Id] = tool

	-- Vorschau: verankert, Profil in der X/Y-Ebene um den Ursprung
	local preview = KarambitBuilder.buildModel(CFrame.new(0, 0, 0), skin)
	preview.Name = skin.Id
	preview.Parent = previewFolder
end

local getState = Instance.new("RemoteFunction")
getState.Name = "GetState"
getState.Parent = shopFolder

local equipSkin = Instance.new("RemoteFunction")
equipSkin.Name = "EquipSkin"
equipSkin.Parent = shopFolder

shopFolder.Parent = ReplicatedStorage -- erst jetzt sichtbar, wenn alles fertig ist

------------------------------------------------------------------------
-- Besitz
------------------------------------------------------------------------
local ownedSkins = {} -- [player] = { [skinId] = true }

local function ownsSkin(player, skin)
	if SkinCatalog.TestModeFree or (skin.PriceRobux or 0) <= 0 then
		return true
	end
	local owned = ownedSkins[player]
	return owned ~= nil and owned[skin.Id] == true
end

-- Für den späteren Robux-Kauf: nach erfolgreichem Kauf aufrufen.
local function grantSkin(player, skinId)
	ownedSkins[player] = ownedSkins[player] or {}
	ownedSkins[player][skinId] = true
end

--[[ SPÄTER (Robux): Developer Products verarbeiten, z. B.
local MarketplaceService = game:GetService("MarketplaceService")
MarketplaceService.ProcessReceipt = function(receipt)
	local player = Players:GetPlayerByUserId(receipt.PlayerId)
	local skin = SkinCatalog.getByProductId(receipt.ProductId)
	if not player or not skin then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	grantSkin(player, skin.Id) -- und dauerhaft im DataStore speichern!
	return Enum.ProductPurchaseDecision.PurchaseGranted
end
]]

------------------------------------------------------------------------
-- Messer geben / tauschen
------------------------------------------------------------------------
local function removeKnives(container)
	if not container then
		return false
	end
	local hadEquipped = false
	for _, child in ipairs(container:GetChildren()) do
		if child:IsA("Tool") and child:GetAttribute(KNIFE_ATTRIBUTE) ~= nil then
			if container:IsA("Model") then
				hadEquipped = true -- lag in der Hand (Character)
			end
			child:Destroy()
		end
	end
	return hadEquipped
end

local function giveKnife(player)
	local skinId = player:GetAttribute("EquippedSkin") or SkinCatalog.DefaultSkinId
	local template = templates[skinId] or templates[SkinCatalog.DefaultSkinId]

	-- Für jeden Respawn
	local starterGear = player:FindFirstChild("StarterGear")
	removeKnives(starterGear)
	if starterGear then
		template:Clone().Parent = starterGear
	end

	-- Sofort (falls der Charakter schon da ist)
	local backpack = player:FindFirstChild("Backpack")
	local character = player.Character
	removeKnives(backpack)
	local wasEquipped = removeKnives(character)
	if backpack then
		local knife = template:Clone()
		knife.Parent = backpack
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if wasEquipped and humanoid then
			humanoid:EquipTool(knife) -- war in der Hand -> neuer Skin auch
		end
	end
end

------------------------------------------------------------------------
-- Remotes
------------------------------------------------------------------------
getState.OnServerInvoke = function(player)
	local owned = {}
	for _, skin in ipairs(SkinCatalog.Skins) do
		if ownsSkin(player, skin) then
			table.insert(owned, skin.Id)
		end
	end
	return {
		Equipped = player:GetAttribute("EquippedSkin") or SkinCatalog.DefaultSkinId,
		Owned = owned,
		TestModeFree = SkinCatalog.TestModeFree,
	}
end

equipSkin.OnServerInvoke = function(player, skinId)
	if type(skinId) ~= "string" then
		return false, "Ungültiger Skin."
	end
	local skin = SkinCatalog.get(skinId)
	if not skin then
		return false, "Diesen Skin gibt es nicht."
	end
	if not ownsSkin(player, skin) then
		return false, "Diesen Skin besitzt du noch nicht."
	end
	player:SetAttribute("EquippedSkin", skin.Id)
	giveKnife(player)
	return true
end

------------------------------------------------------------------------
-- Spieler
------------------------------------------------------------------------
local function onPlayerAdded(player)
	player:SetAttribute("EquippedSkin", SkinCatalog.DefaultSkinId)
	ownedSkins[player] = {}
	player:WaitForChild("StarterGear")
	giveKnife(player)
end

Players.PlayerAdded:Connect(onPlayerAdded)
for _, player in ipairs(Players:GetPlayers()) do
	task.spawn(onPlayerAdded, player)
end

Players.PlayerRemoving:Connect(function(player)
	ownedSkins[player] = nil
end)

