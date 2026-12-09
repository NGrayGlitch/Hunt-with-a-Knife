--[[
	SkinCatalog  (ModuleScript, ReplicatedStorage)
	==============================================

	Liste aller Messer-Skins für den Shop. Server (SkinService) und Client
	(SkinShopClient) lesen beide diese Liste.

	Ein Skin färbt das Karambit aus KarambitBuilder um: "Colors" überschreibt
	einzelne Farben aus KarambitBuilder.Config.Colors. Ohne Eintrag gilt die
	Standardfarbe aus dem Builder (das ist der violette Look).

	NEUEN SKIN ANLEGEN
		Einen Eintrag in "Skins" ergänzen (eindeutige Id). Fertig – der Shop
		zeigt ihn automatisch an.

	SPÄTER FÜR ROBUX VERKAUFEN
		1. TestModeFree = false setzen.
		2. Für jeden kostenpflichtigen Skin ein Developer Product im Creator
		   Dashboard anlegen und dessen ID bei ProductId eintragen.
		3. In SkinService ist die Stelle für den Kauf markiert (ProcessReceipt).
]]

local SkinCatalog = {}

-- Testmodus: alle Skins sind kostenlos und sofort ausrüstbar.
SkinCatalog.TestModeFree = true

-- Skin, den jeder Spieler am Anfang hat.
SkinCatalog.DefaultSkinId = "Standard"

SkinCatalog.Skins = {
	{
		Id = "Standard",
		Name = "Karambit",
		Description = "Das normale Karambit aus Stahl.",
		PriceRobux = 0,
		ProductId = nil,
		-- Schlichter Stahl-Look: die violetten Akzente werden grau.
		Colors = {
			Engraving = Color3.fromRGB(128, 128, 136),
			VioletDark = Color3.fromRGB(70, 72, 80),
			Violet = Color3.fromRGB(96, 98, 108),
			VioletLight = Color3.fromRGB(132, 134, 144),
			Eye = Color3.fromRGB(40, 40, 44),
			Shadow = Color3.fromRGB(52, 52, 58),
		},
	},
	{
		Id = "VioletClaw",
		Name = "Violette Kralle",
		Description = "Silberne Krallenklinge mit Zacken, violettem Schnabel und Gravur.",
		PriceRobux = 199, -- Preis für später (im Testmodus kostenlos)
		ProductId = nil, -- später: ID des Developer Products
		Colors = {}, -- Originalfarben aus KarambitBuilder
	},
}

-- Skin per Id holen (nil, wenn es ihn nicht gibt).
function SkinCatalog.get(id)
	for _, skin in ipairs(SkinCatalog.Skins) do
		if skin.Id == id then
			return skin
		end
	end
	return nil
end

-- Skin per Developer-Product-Id holen (für den späteren Kauf).
function SkinCatalog.getByProductId(productId)
	for _, skin in ipairs(SkinCatalog.Skins) do
		if skin.ProductId == productId then
			return skin
		end
	end
	return nil
end

return SkinCatalog
