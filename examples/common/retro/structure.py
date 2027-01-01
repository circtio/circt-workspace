# SPDX-License-Identifier: MIT
"""A two-level structural view of the elaborated design, with direct wires."""
from collections import Counter
from pathlib import Path
import re

from hardware import call


def read_modules(tree):
    # Verilator 5.048 writes one node per line. The full tree can be
    # hundreds of MB, so read just the declarations and direct edges.
    modules, types, typedefs = {}, {}, {}
    module = cell = None
    nodes = tuple('{"type":"' + kind + '"' for kind in
                  ("MODULE", "CELL", "BASICDTYPE", "REFDTYPE", "VAR", "PIN", "ASSIGNW"))
    fields = re.compile(r'"(\w+)":"([^"]*)"')
    direct = re.compile(r' *\{"type":"VARREF","name":"([^"]+)"')

    def wire(lines, edge):
        # Skip expressions, constants, slices and empty connections. The
        # first expression node must itself be a plain signal reference.
        if next(lines).strip() != f'"{edge}": [':
            return
        if match := direct.match(next(lines)):
            return match[1]

    with tree.open() as lines:
        for line in lines:
            if not line.lstrip().startswith(nodes):
                continue
            attrs = dict(fields.findall(line))
            kind, addr, name = attrs["type"], attrs["addr"], attrs["name"]
            if kind == "MODULE":
                module = dict(module_name=name, ports=[], children=[], edges={})
                cell = None
                modules[addr] = module
            elif kind == "BASICDTYPE":
                limits = attrs.get("range", "0:0").split(":")
                if len(limits) == 2:
                    types[addr] = abs(int(limits[0]) - int(limits[1])) + 1
            elif kind == "REFDTYPE":
                typedefs[addr] = attrs["refDTypep"]
            elif module and kind == "VAR" and attrs.get("direction") in ("INPUT", "OUTPUT"):
                module["ports"].append((name, attrs["direction"][:-3].lower(), attrs["dtypep"]))
            elif module and kind == "CELL":
                cell = {}
                module["children"].append((name, attrs["modp"], cell))
            elif cell is not None and kind == "PIN" and '"exprp": []' not in line:
                if signal := wire(lines, "exprp"):
                    cell[name] = signal
            elif module and kind == "ASSIGNW":
                if rhs := wire(lines, "rhsp"):
                    if next(lines).strip() == "]," and (lhs := wire(lines, "lhsp")):
                        module["edges"][lhs] = rhs

    def width(pointer):
        seen = set()
        while pointer in typedefs and pointer not in seen:
            seen.add(pointer)
            pointer = typedefs[pointer]
        return types.get(pointer, 1)

    for module in modules.values():
        module["ports"] = [(name, d, width(t)) for name, d, t in module["ports"]]
    return modules


def structure(tree, pins):
    modules = read_modules(tree)
    probes = {p["name"]: p["width"] for p in pins["ports"]}

    def expand(name, spec, depth):
        def rename(key):
            return "dut_" + key if depth == 0 and key in probes else key

        ports = [dict(name=rename(key), direction=d, width=w) for key, d, w in spec["ports"]]
        node = dict(name=name, module_name=spec["module_name"], ports=ports)
        if depth == 2:
            return node
        cells = [(k, v, c) for k, v, c in spec["children"] if v in modules]
        if len(cells) > 96:
            # Show one representative of each repeated gate in large arrays.
            node["counts"] = Counter(modules[v]["module_name"] for _, v, _ in cells)
            cells = list({v: (k, v, c) for k, v, c in cells}.values())

        sources = {k: w for k, d, w in spec["ports"] if d == "in"}
        edges = spec["edges"].copy()
        for inst, pointer, pins in cells:
            for port, direction, width in modules[pointer]["ports"]:
                if direction == "out" and port in pins:
                    key = inst + "." + port
                    sources[key] = width
                    edges[pins[port]] = key

        def source(target, width):
            seen = set()
            while target in edges and target not in seen:
                seen.add(target)
                target = edges[target]
            if sources.get(target) == width:
                return dict(kind="signal", name=rename(target), width=width)

        node.update(assigns=[], instances=[])
        for key, d, w in spec["ports"]:
            if d == "out" and (signal := source(key, w)):
                node["assigns"].append(dict(target=rename(key), expr=signal))
        for inst, pointer, pins in cells:
            part = expand(inst, modules[pointer], depth + 1)
            part["connections"] = []
            for key, d, w in modules[pointer]["ports"]:
                if d == "in" and (signal := source(pins.get(key), w)):
                    part["connections"].append(dict(port_name=key, direction=d, signal=signal))
            node["instances"].append(part)
        return node

    top = pins["name"]
    root = expand(top, next(m for m in modules.values() if m["module_name"] == top), 0)
    root["nets"] = [dict(name=name, width=width) for name, width in probes.items()]
    return root


def hierarchy(flags, pins):
    tree = Path("obj/design.json")
    call("verilator", "--json-only", "--json-only-output", tree, "--Mdir", "obj", *flags)
    return structure(tree, pins)
