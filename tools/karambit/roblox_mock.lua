--[[
	Minimal Roblox API mock (Vector3, CFrame, Color3, Enum, Instance).

	Only used by tools/karambit/export.py to run the model builders outside of
	Roblox Studio (to export .rbxmx files and render previews). It implements
	just the subset of the API the builders use. Plain Lua 5.1 so it runs in
	the same dialect family as Luau.
]]

local mock = {}

------------------------------------------------------------------------
-- Vector3
------------------------------------------------------------------------
local Vector3 = {}
local V3 = {}
local V3methods = {}

local function v3(x, y, z)
	return setmetatable({ X = x or 0, Y = y or 0, Z = z or 0 }, V3)
end

V3.__index = function(self, key)
	if key == "Magnitude" then
		return math.sqrt(self.X * self.X + self.Y * self.Y + self.Z * self.Z)
	elseif key == "Unit" then
		local m = math.sqrt(self.X * self.X + self.Y * self.Y + self.Z * self.Z)
		if m == 0 then
			return v3(0, 0, 0)
		end
		return v3(self.X / m, self.Y / m, self.Z / m)
	end
	return V3methods[key]
end
V3.__add = function(a, b)
	return v3(a.X + b.X, a.Y + b.Y, a.Z + b.Z)
end
V3.__sub = function(a, b)
	return v3(a.X - b.X, a.Y - b.Y, a.Z - b.Z)
end
V3.__unm = function(a)
	return v3(-a.X, -a.Y, -a.Z)
end
V3.__mul = function(a, b)
	if type(a) == "number" then
		return v3(a * b.X, a * b.Y, a * b.Z)
	elseif type(b) == "number" then
		return v3(a.X * b, a.Y * b, a.Z * b)
	end
	return v3(a.X * b.X, a.Y * b.Y, a.Z * b.Z)
end
V3.__div = function(a, b)
	if type(b) == "number" then
		return v3(a.X / b, a.Y / b, a.Z / b)
	end
	return v3(a.X / b.X, a.Y / b.Y, a.Z / b.Z)
end
V3.__eq = function(a, b)
	return a.X == b.X and a.Y == b.Y and a.Z == b.Z
end
V3.__tostring = function(a)
	return string.format("%g, %g, %g", a.X, a.Y, a.Z)
end

function V3methods.Dot(a, b)
	return a.X * b.X + a.Y * b.Y + a.Z * b.Z
end
function V3methods.Cross(a, b)
	return v3(a.Y * b.Z - a.Z * b.Y, a.Z * b.X - a.X * b.Z, a.X * b.Y - a.Y * b.X)
end
function V3methods.Lerp(a, b, t)
	return a + (b - a) * t
end

Vector3.new = v3
Vector3.zero = v3(0, 0, 0)
Vector3.xAxis = v3(1, 0, 0)
Vector3.yAxis = v3(0, 1, 0)
Vector3.zAxis = v3(0, 0, 1)
mock.Vector3 = Vector3

------------------------------------------------------------------------
-- CFrame (position + row-major 3x3 rotation matrix)
------------------------------------------------------------------------
local CFrame = {}
local CF = {}
local CFmethods = {}

local function cf(x, y, z, r)
	return setmetatable({ _p = v3(x, y, z), _r = r }, CF)
end

local IDENTITY = { 1, 0, 0, 0, 1, 0, 0, 0, 1 }

CF.__index = function(self, key)
	local r = self._r
	if key == "Position" or key == "p" then
		return self._p
	elseif key == "X" then
		return self._p.X
	elseif key == "Y" then
		return self._p.Y
	elseif key == "Z" then
		return self._p.Z
	elseif key == "RightVector" or key == "XVector" then
		return v3(r[1], r[4], r[7])
	elseif key == "UpVector" or key == "YVector" then
		return v3(r[2], r[5], r[8])
	elseif key == "ZVector" then
		return v3(r[3], r[6], r[9])
	elseif key == "LookVector" then
		return v3(-r[3], -r[6], -r[9])
	end
	return CFmethods[key]
end

local function matmul(a, b)
	local o = {}
	for i = 0, 2 do
		for j = 0, 2 do
			o[i * 3 + j + 1] = a[i * 3 + 1] * b[j + 1] + a[i * 3 + 2] * b[3 + j + 1] + a[i * 3 + 3] * b[6 + j + 1]
		end
	end
	return o
end

local function rotate(r, v)
	return v3(
		r[1] * v.X + r[2] * v.Y + r[3] * v.Z,
		r[4] * v.X + r[5] * v.Y + r[6] * v.Z,
		r[7] * v.X + r[8] * v.Y + r[9] * v.Z
	)
end

CF.__mul = function(a, b)
	if getmetatable(b) == CF then
		local p = rotate(a._r, b._p) + a._p
		return cf(p.X, p.Y, p.Z, matmul(a._r, b._r))
	elseif getmetatable(b) == V3 then
		return rotate(a._r, b) + a._p
	end
	error("CFrame * unsupported operand")
end
CF.__add = function(a, b)
	local p = a._p + b
	return cf(p.X, p.Y, p.Z, a._r)
end
CF.__sub = function(a, b)
	local p = a._p - b
	return cf(p.X, p.Y, p.Z, a._r)
end
CF.__tostring = function(a)
	return table.concat({ a:GetComponents() }, ", ")
end

function CFmethods.Inverse(self)
	local r = self._r
	local t = { r[1], r[4], r[7], r[2], r[5], r[8], r[3], r[6], r[9] }
	local p = rotate(t, self._p)
	return cf(-p.X, -p.Y, -p.Z, t)
end
function CFmethods.ToObjectSpace(self, other)
	return self:Inverse() * other
end
function CFmethods.ToWorldSpace(self, other)
	return self * other
end
function CFmethods.PointToObjectSpace(self, v)
	return self:Inverse() * v
end
function CFmethods.PointToWorldSpace(self, v)
	return self * v
end
function CFmethods.VectorToWorldSpace(self, v)
	return rotate(self._r, v)
end
function CFmethods.VectorToObjectSpace(self, v)
	return rotate(self:Inverse()._r, v)
end
function CFmethods.GetComponents(self)
	local r = self._r
	return self._p.X, self._p.Y, self._p.Z, r[1], r[2], r[3], r[4], r[5], r[6], r[7], r[8], r[9]
end

function CFrame.new(a, b, c, ...)
	local extra = { ... }
	if a == nil then
		return cf(0, 0, 0, IDENTITY)
	elseif type(a) == "table" then
		return cf(a.X, a.Y, a.Z, IDENTITY)
	elseif #extra == 9 then
		return cf(a, b, c, extra)
	end
	return cf(a, b, c, IDENTITY)
end

function CFrame.fromMatrix(pos, vx, vy, vz)
	vz = vz or vx:Cross(vy).Unit
	return cf(pos.X, pos.Y, pos.Z, { vx.X, vy.X, vz.X, vx.Y, vy.Y, vz.Y, vx.Z, vy.Z, vz.Z })
end

local function rx(a)
	local c, s = math.cos(a), math.sin(a)
	return { 1, 0, 0, 0, c, -s, 0, s, c }
end
local function ry(a)
	local c, s = math.cos(a), math.sin(a)
	return { c, 0, s, 0, 1, 0, -s, 0, c }
end
local function rz(a)
	local c, s = math.cos(a), math.sin(a)
	return { c, -s, 0, s, c, 0, 0, 0, 1 }
end

function CFrame.Angles(x, y, z)
	return cf(0, 0, 0, matmul(matmul(rx(x), ry(y)), rz(z)))
end
CFrame.fromEulerAnglesXYZ = CFrame.Angles
CFrame.identity = cf(0, 0, 0, IDENTITY)
mock.CFrame = CFrame

------------------------------------------------------------------------
-- Color3
------------------------------------------------------------------------
local Color3 = {}
local C3 = {}
C3.__index = C3
C3.__tostring = function(c)
	return string.format("Color3(%g, %g, %g)", c.R, c.G, c.B)
end
function Color3.new(r, g, b)
	return setmetatable({ R = r or 0, G = g or 0, B = b or 0 }, C3)
end
function Color3.fromRGB(r, g, b)
	return Color3.new((r or 0) / 255, (g or 0) / 255, (b or 0) / 255)
end
function C3.Lerp(a, b, t)
	return Color3.new(a.R + (b.R - a.R) * t, a.G + (b.G - a.G) * t, a.B + (b.B - a.B) * t)
end
mock.Color3 = Color3

------------------------------------------------------------------------
-- Enum (only the values the exporter needs to know)
------------------------------------------------------------------------
local ENUM_VALUES = {
	Material = {
		Plastic = 256, SmoothPlastic = 272, Neon = 288, Wood = 512, Slate = 800, Concrete = 816,
		CorrodedMetal = 1040, DiamondPlate = 1056, Foil = 1072, Metal = 1088, Fabric = 1312,
		Glass = 1568, ForceField = 1584,
	},
	SurfaceType = {
		Smooth = 0, Glue = 1, Weld = 2, Studs = 3, Inlet = 4, Universal = 5, Hinge = 6, Motor = 7,
		SteppingMotor = 8, SmoothNoOutlines = 10,
	},
	PartType = { Ball = 0, Block = 1, Cylinder = 2, Wedge = 3, CornerWedge = 4 },
	NormalId = { Right = 0, Top = 1, Back = 2, Left = 3, Bottom = 4, Front = 5 },
}

local Enum = {}
for enumName, items in pairs(ENUM_VALUES) do
	local enumTable = {}
	for itemName, value in pairs(items) do
		enumTable[itemName] = { EnumType = enumName, Name = itemName, Value = value }
	end
	setmetatable(enumTable, {
		__index = function(_, key)
			error("Enum." .. enumName .. "." .. tostring(key) .. " is not known to the mock")
		end,
	})
	Enum[enumName] = enumTable
end
mock.Enum = Enum

------------------------------------------------------------------------
-- Instance
------------------------------------------------------------------------
local CLASS_PARENTS = {
	Part = { "BasePart", "PVInstance", "Instance" },
	WedgePart = { "BasePart", "PVInstance", "Instance" },
	Model = { "PVInstance", "Instance" },
	Tool = { "BackpackItem", "Model", "PVInstance", "Instance" },
	Folder = { "Instance" },
	WeldConstraint = { "Instance" },
	Weld = { "JointInstance", "Instance" },
	StringValue = { "ValueBase", "Instance" },
	Texture = { "Decal", "FaceInstance", "Instance" },
	RemoteFunction = { "Instance" },
	Humanoid = { "Instance" },
	Player = { "Instance" },
	Backpack = { "Instance" },
	StarterGear = { "Instance" },
	ModuleScript = { "LuaSourceContainer", "Instance" },
}

local Instance = {}
local INST = {}
local allInstances = {}

INST.__index = function(self, key)
	local data = rawget(self, "_data")
	local v = data.props[key]
	if v ~= nil then
		return v
	end
	if key == "ClassName" then
		return data.className
	elseif key == "Parent" then
		return data.parent
	end
	local method = Instance[key]
	if method then
		return method
	end
	local child = Instance.FindFirstChild(self, key)
	if child then
		return child
	end
	return nil
end

INST.__newindex = function(self, key, value)
	local data = rawget(self, "_data")
	if key == "Parent" then
		if data.parent then
			local siblings = rawget(data.parent, "_data").children
			for i, c in ipairs(siblings) do
				if c == self then
					table.remove(siblings, i)
					break
				end
			end
		end
		data.parent = value
		if value then
			table.insert(rawget(value, "_data").children, self)
		end
		return
	end
	if data.props[key] == nil then
		table.insert(data.order, key)
	end
	data.props[key] = value
end

INST.__tostring = function(self)
	return self.Name
end

function Instance.new(className, parent)
	assert(CLASS_PARENTS[className], "Instance.new: class '" .. tostring(className) .. "' not supported by mock")
	local obj = setmetatable({
		_data = { className = className, props = {}, order = {}, children = {}, parent = nil, attributes = {} },
	}, INST)
	obj.Name = className
	if parent then
		obj.Parent = parent
	end
	table.insert(allInstances, obj)
	return obj
end

function Instance.IsA(self, className)
	local data = rawget(self, "_data")
	if data.className == className then
		return true
	end
	for _, c in ipairs(CLASS_PARENTS[data.className]) do
		if c == className then
			return true
		end
	end
	return false
end

function Instance.GetChildren(self)
	local out = {}
	for i, c in ipairs(rawget(self, "_data").children) do
		out[i] = c
	end
	return out
end

function Instance.GetDescendants(self)
	local out = {}
	local function walk(o)
		for _, c in ipairs(rawget(o, "_data").children) do
			table.insert(out, c)
			walk(c)
		end
	end
	walk(self)
	return out
end

function Instance.FindFirstChild(self, name)
	for _, c in ipairs(rawget(self, "_data").children) do
		if rawget(c, "_data").props.Name == name then
			return c
		end
	end
	return nil
end

function Instance.GetPropertyNames(self)
	return rawget(self, "_data").order
end

function Instance.Destroy(self)
	self.Parent = nil
end

function Instance.SetAttribute(self, name, value)
	rawget(self, "_data").attributes[name] = value
end

function Instance.GetAttribute(self, name)
	return rawget(self, "_data").attributes[name]
end

function Instance.WaitForChild(self, name)
	local child = Instance.FindFirstChild(self, name)
	assert(child, "WaitForChild: '" .. tostring(name) .. "' fehlt (Mock wartet nicht)")
	return child
end

function Instance.FindFirstChildOfClass(self, className)
	for _, c in ipairs(rawget(self, "_data").children) do
		if rawget(c, "_data").className == className then
			return c
		end
	end
	return nil
end

function Instance.Clone(self)
	local data = rawget(self, "_data")
	local copy = Instance.new(data.className)
	for _, key in ipairs(data.order) do
		copy[key] = data.props[key]
	end
	for k, v in pairs(data.attributes) do
		rawget(copy, "_data").attributes[k] = v
	end
	for _, child in ipairs(data.children) do
		Instance.Clone(child).Parent = copy
	end
	return copy
end

mock.Instance = Instance

-- Install as globals.
function mock.install(env)
	env = env or _G
	env.Vector3 = Vector3
	env.CFrame = CFrame
	env.Color3 = Color3
	env.Enum = Enum
	env.Instance = Instance
	-- Luau has math.clamp; provide it so builders may use it.
	if not math.clamp then
		math.clamp = function(x, lo, hi)
			return math.max(lo, math.min(hi, x))
		end
	end
end

return mock
