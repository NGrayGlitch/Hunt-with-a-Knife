#!/usr/bin/env python3
"""Export the Karambit model to a Roblox model file (.rbxmx).

Runs src/ReplicatedStorage/KarambitBuilder.lua outside of Roblox Studio (with
the small API mock in roblox_mock.lua), then writes models/Karambit.rbxmx. In
Studio: right-click a service in the Explorer > "Insert from File..." and pick
the file.

The .rbxmx contains the finished Tool, with every part welded to "Handle" by
classic Weld objects. Re-run this script after editing KarambitBuilder.lua so
that the file stays in sync.

Requirements:
    pip install lupa            # embedded Lua interpreter
    pip install shapely         # only for --check (overlap test)

Usage:
    python tools/karambit/export.py                 # write models/Karambit.rbxmx
    python tools/karambit/export.py --check         # also look for flickering faces
    python tools/karambit/export.py --json out.json # also dump all parts as JSON
"""

from __future__ import annotations

import argparse
import json
import math
import sys
from pathlib import Path
from xml.sax.saxutils import escape

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
MODULE = REPO / "src" / "ReplicatedStorage" / "KarambitBuilder.lua"
MOCK = HERE / "roblox_mock.lua"
DEFAULT_OUT = REPO / "models" / "Karambit.rbxmx"

SERIALIZER = r"""
return function(root)
	local ids, nextId = {}, 0
	local function idOf(inst)
		if not ids[inst] then
			nextId = nextId + 1
			ids[inst] = nextId
		end
		return ids[inst]
	end
	local function value(v)
		if type(v) ~= "table" then
			return v
		end
		if rawget(v, "EnumType") then
			return { type = "Enum", enum = v.EnumType, name = v.Name, value = v.Value }
		elseif rawget(v, "_data") then
			return { type = "Ref", id = idOf(v) }
		elseif rawget(v, "_p") then
			return { type = "CFrame", value = { v:GetComponents() } }
		elseif rawget(v, "R") then
			return { type = "Color3", value = { v.R, v.G, v.B } }
		elseif rawget(v, "X") then
			return { type = "Vector3", value = { v.X, v.Y, v.Z } }
		end
		error("cannot serialize value")
	end
	local function walk(inst)
		local data = rawget(inst, "_data")
		local props, order = {}, {}
		for i, k in ipairs(data.order) do
			props[k] = value(data.props[k])
			order[i] = k
		end
		local children = {}
		for i, c in ipairs(data.children) do
			children[i] = walk(c)
		end
		return { id = idOf(inst), className = data.className, props = props, order = order, children = children }
	end
	return walk(root)
end
"""


# ----------------------------------------------------------------------------
# Running the Lua builder
# ----------------------------------------------------------------------------
def _lua():
    try:
        import lupa.lua51 as runtime
    except ImportError:  # older lupa without the versioned modules
        import lupa as runtime
    return runtime


def _to_python(obj):
    if _lua().lua_type(obj) != "table":
        return obj
    keys = list(obj.keys())
    if keys and all(isinstance(k, (int, float)) for k in keys):
        return [_to_python(obj[i]) for i in range(1, len(keys) + 1)]
    if not keys:
        return []
    return {k: _to_python(v) for k, v in obj.items()}


def build(mode: str = "tool", module: Path = MODULE, origin: tuple | None = None) -> dict:
    """Run the builder and return the instance tree as plain Python data.

    mode="tool"  -> KarambitBuilder.buildTool()
    mode="model" -> KarambitBuilder.buildModel(CFrame.new(*origin))
    """
    lua = _lua().LuaRuntime(unpack_returned_tuples=True)
    mock = lua.execute(MOCK.read_text(encoding="utf-8"))
    mock.install()
    builder = lua.execute(module.read_text(encoding="utf-8"))
    serialize = lua.execute(SERIALIZER)
    if mode == "tool":
        root = builder.buildTool()
    else:
        cf = lua.eval("CFrame.new")(*(origin or (0, 0, 0)))
        root = builder.buildModel(cf)
    return _to_python(serialize(root))


def walk(node):
    yield node
    for c in node["children"]:
        yield from walk(c)


def base_parts(tree: dict) -> list[dict]:
    return [n for n in walk(tree) if n["className"] in ("Part", "WedgePart")]


# ----------------------------------------------------------------------------
# .rbxmx writer
# ----------------------------------------------------------------------------
PROP_NAMES = {"Size": "size", "Color": "Color3uint8", "Shape": "shape"}
FLOAT_PROPS = {"Reflectance", "Transparency"}


def _num(x: float) -> str:
    x = float(x)
    if abs(x) < 1e-12:
        x = 0.0
    return "%.9g" % x


def _cframe_xml(name: str, comps) -> str:
    tags = ["X", "Y", "Z", "R00", "R01", "R02", "R10", "R11", "R12", "R20", "R21", "R22"]
    inner = "".join(f"<{t}>{_num(v)}</{t}>" for t, v in zip(tags, comps))
    return f'<CoordinateFrame name="{name}">{inner}</CoordinateFrame>'


def _matmul(a, b):
    return [sum(a[i * 3 + k] * b[k * 3 + j] for k in range(3)) for i in range(3) for j in range(3)]


def _cf_inverse(c):
    p, r = c[:3], c[3:]
    rt = [r[0], r[3], r[6], r[1], r[4], r[7], r[2], r[5], r[8]]
    pi = [-(rt[i * 3] * p[0] + rt[i * 3 + 1] * p[1] + rt[i * 3 + 2] * p[2]) for i in range(3)]
    return pi + rt


def _cf_mul(a, b):
    ra, rb = a[3:], b[3:]
    p = [ra[i * 3] * b[0] + ra[i * 3 + 1] * b[1] + ra[i * 3 + 2] * b[2] + a[i] for i in range(3)]
    return p + _matmul(ra, rb)


def _prop_xml(name: str, val, cls: str = "") -> str | None:
    xname = PROP_NAMES.get(name, name)
    if cls == "Texture":
        # Decal/Texture: "Texture" is Content, "Color3" is serialized as floats
        if name == "Texture":
            return f'<Content name="Texture"><url>{escape(val)}</url></Content>'
        if name == "Color3":
            r, g, b = val["value"]
            return f'<Color3 name="Color3"><R>{_num(r)}</R><G>{_num(g)}</G><B>{_num(b)}</B></Color3>'
        xname = name
    if isinstance(val, bool):
        return f'<bool name="{xname}">{"true" if val else "false"}</bool>'
    if isinstance(val, (int, float)):
        return f'<float name="{xname}">{_num(val)}</float>'
    if isinstance(val, str):
        return f'<string name="{xname}">{escape(val)}</string>'
    t = val["type"]
    if t == "Vector3":
        x, y, z = val["value"]
        return f'<Vector3 name="{xname}"><X>{_num(x)}</X><Y>{_num(y)}</Y><Z>{_num(z)}</Z></Vector3>'
    if t == "CFrame":
        return _cframe_xml(xname, val["value"])
    if t == "Color3":
        r, g, b = (max(0, min(255, round(c * 255))) for c in val["value"])
        packed = 0xFF000000 | (r << 16) | (g << 8) | b
        return f'<Color3uint8 name="{xname}">{packed}</Color3uint8>'
    if t == "Enum":
        return f'<token name="{xname}">{val["value"]}</token>'
    if t == "Ref":
        return f'<Ref name="{xname}">RBX{val["id"]}</Ref>'
    raise ValueError(f"unsupported property {name}: {val!r}")


def to_rbxmx(tree: dict) -> str:
    """Serialize the instance tree. WeldConstraints become classic Welds
    (their file format is simpler and long-established)."""
    by_id = {n["id"]: n for n in walk(tree)}
    lines = [
        '<roblox xmlns:xmime="http://www.w3.org/2005/05/xmlmime" '
        'xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" '
        'xsi:noNamespaceSchemaLocation="http://www.roblox.com/roblox.xsd" version="4">',
        "\t<External>null</External>",
        "\t<External>nil</External>",
    ]

    def emit(node, depth):
        ind = "\t" * depth
        cls = node["className"]
        props = dict(node["props"])
        order = list(node["order"])
        if cls == "WeldConstraint":
            cls = "Weld"
            p0 = by_id[props["Part0"]["id"]]["props"]["CFrame"]["value"]
            p1 = by_id[props["Part1"]["id"]]["props"]["CFrame"]["value"]
            props["C0"] = {"type": "CFrame", "value": _cf_mul(_cf_inverse(p0), p1)}
            props["C1"] = {"type": "CFrame", "value": [0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1]}
            order += ["C0", "C1"]
        if cls == "Part" and "Shape" not in props:
            props["Shape"] = {"type": "Enum", "value": 1}
            order.append("Shape")
        lines.append(f'{ind}<Item class="{cls}" referent="RBX{node["id"]}">')
        lines.append(f"{ind}\t<Properties>")
        for name in order:
            xml = _prop_xml(name, props[name], cls)
            if xml:
                lines.append(f"{ind}\t\t{xml}")
        lines.append(f"{ind}\t</Properties>")
        for c in node["children"]:
            emit(c, depth + 1)
        lines.append(f"{ind}</Item>")

    emit(tree, 1)
    lines.append("</roblox>")
    return "\n".join(lines) + "\n"


# ----------------------------------------------------------------------------
# Geometry helpers (corners / faces of Parts and WedgeParts)
# ----------------------------------------------------------------------------
def to_world(cf, v):
    r = cf[3:]
    return (
        r[0] * v[0] + r[1] * v[1] + r[2] * v[2] + cf[0],
        r[3] * v[0] + r[4] * v[1] + r[5] * v[2] + cf[1],
        r[6] * v[0] + r[7] * v[1] + r[8] * v[2] + cf[2],
    )


def part_faces(part: dict) -> list[list[tuple]]:
    """World-space polygons of all faces of a Part (block) or WedgePart."""
    cf = part["props"]["CFrame"]["value"]
    sx, sy, sz = (s / 2 for s in part["props"]["Size"]["value"])
    if part["className"] == "WedgePart":
        def v(x, y, z):
            return to_world(cf, (x, y, z))
        a0, b0, c0 = v(-sx, -sy, -sz), v(-sx, -sy, sz), v(-sx, sy, sz)
        a1, b1, c1 = v(sx, -sy, -sz), v(sx, -sy, sz), v(sx, sy, sz)
        return [[a0, b0, c0], [a1, b1, c1], [a0, a1, b1, b0], [b0, b1, c1, c0], [a0, a1, c1, c0]]
    c = {(i, j, k): to_world(cf, (i * sx, j * sy, k * sz)) for i in (-1, 1) for j in (-1, 1) for k in (-1, 1)}
    faces = []
    for axis in range(3):
        for sgn in (-1, 1):
            quad = []
            for u, w in ((-1, -1), (1, -1), (1, 1), (-1, 1)):
                key = [0, 0, 0]
                key[axis] = sgn
                key[(axis + 1) % 3] = u
                key[(axis + 2) % 3] = w
                quad.append(c[tuple(key)])
            faces.append(quad)
    return faces


def _sub(a, b):
    return (a[0] - b[0], a[1] - b[1], a[2] - b[2])


def _dot(a, b):
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


def _cross(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def _norm(a):
    m = math.sqrt(_dot(a, a))
    return (a[0] / m, a[1] / m, a[2] / m) if m > 1e-12 else (0.0, 0.0, 0.0)


def check_overlaps(parts: list[dict], min_area: float = 1e-4) -> list[str]:
    """Find coplanar faces that point the same way and overlap -> they flicker
    (z-fighting) in Roblox. Returns human-readable problems."""
    from shapely.geometry import Polygon

    entries = []
    for pi, part in enumerate(parts):
        faces = part_faces(part)
        allv = [v for f in faces for v in f]
        center = tuple(sum(v[i] for v in allv) / len(allv) for i in range(3))
        for f in faces:
            n = _norm(_cross(_sub(f[1], f[0]), _sub(f[2], f[0])))
            if n == (0.0, 0.0, 0.0):
                continue
            centroid = tuple(sum(v[i] for v in f) / len(f) for i in range(3))
            if _dot(n, _sub(centroid, center)) < 0:
                n = (-n[0], -n[1], -n[2])
            entries.append((pi, f, n, _dot(n, f[0])))

    buckets: dict = {}
    for e in entries:
        n, d = e[2], e[3]
        key = (round(n[0], 3), round(n[1], 3), round(n[2], 3), round(d, 3))
        buckets.setdefault(key, []).append(e)

    problems = []
    seen = set()
    for key, group in buckets.items():
        if len(group) < 2:
            continue
        for i in range(len(group)):
            for j in range(i + 1, len(group)):
                (pa, fa, na, da), (pb, fb, nb, db) = group[i], group[j]
                if pa == pb or _dot(na, nb) < 0.9999 or abs(da - db) > 1e-4:
                    continue
                u = _norm(_sub(fa[1], fa[0]))
                w = _cross(na, u)
                # Shrink both faces a hair: faces that only touch along an edge
                # must not count (exactly collinear edges confuse the overlay).
                poly_a = Polygon([(_dot(v, u), _dot(v, w)) for v in fa]).buffer(-2e-4)
                poly_b = Polygon([(_dot(v, u), _dot(v, w)) for v in fb]).buffer(-2e-4)
                if poly_a.is_empty or poly_b.is_empty:
                    continue
                area = poly_a.intersection(poly_b).area
                if area > min_area:
                    pair = tuple(sorted((pa, pb)))
                    if pair in seen:
                        continue
                    seen.add(pair)
                    problems.append(
                        f"{parts[pa]['props']['Name']} <-> {parts[pb]['props']['Name']}: "
                        f"{area:.4f} stud^2 overlapping coplanar faces"
                    )
    return problems


# ----------------------------------------------------------------------------
def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--out", type=Path, default=DEFAULT_OUT, help="output .rbxmx path")
    ap.add_argument("--json", type=Path, help="also write the parts (model mode, profile at origin) as JSON")
    ap.add_argument("--check", action="store_true", help="look for flickering (z-fighting) faces")
    args = ap.parse_args(argv)

    tool = build("tool")
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(to_rbxmx(tool), encoding="utf-8")

    parts = base_parts(tool)
    counts: dict = {}
    for p in parts:
        counts[p["className"]] = counts.get(p["className"], 0) + 1
    summary = ", ".join(f"{v} {k}" for k, v in sorted(counts.items()))
    print(f"wrote {args.out.relative_to(REPO) if args.out.is_relative_to(REPO) else args.out}: "
          f"{len(parts)} parts ({summary})")

    if args.json:
        model = build("model")
        args.json.write_text(json.dumps({"tool": tool, "model": model}), encoding="utf-8")
        print(f"wrote {args.json}")

    if args.check:
        problems = check_overlaps(parts)
        if problems:
            print(f"{len(problems)} overlap problem(s):")
            for p in problems:
                print("  " + p)
            return 1
        print("no overlapping coplanar faces")
    return 0


if __name__ == "__main__":
    sys.exit(main())
