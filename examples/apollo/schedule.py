# SPDX-License-Identifier: MIT
"""Compile the AGC's delayed gates from Verilator's elaborated hardware graph.

The FPGA pinout uses a small vocabulary of cells. The NOR gates all sample
on SIM_CLK's falling edge and publish together on its rising edge. Only
buffer cells and wired reductions are combinational. The C++ scheduler
can therefore group independent updates in 64-bit masks, with one shared
event list for the next rising edge.
"""
from collections import defaultdict, deque
from dataclasses import dataclass
from functools import lru_cache
from hashlib import sha256
import json
import os
from pathlib import Path

from hardware import call

# The clocking, memory semantics and pinout below specialize the staged
# RTL, never the rope image. Fall back to VSystem::eval after HDL edits.
HARDWARE = "5c43046c31dc8753cfcc1996f27e833be1098998eb6c22bd4d3f6b03b07a8ebd"


@dataclass
class Gate:
    kind: str
    iv: int
    inputs: list


def compile_network(rtl):
    source = b"\0".join(Path(p).read_bytes() for p in rtl if not str(p).startswith("-"))
    header = Path("agc_schedule.hpp")
    if os.environ.get("APOLLO_REFERENCE") == "1" or sha256(source).hexdigest() != HARDWARE:
        header.write_text("#define APOLLO_REFERENCE\n")
        return

    tree = Path("apollo.tree.json")
    call("verilator", "--json-only", "--json-only-output", tree, "--Mdir", "agc",
         "--no-timing", "--top-module", "Apollo", "--threads", "1", "-Wno-fatal",
         "--x-initial", "0", "--x-assign", "0", "-DSYNTHESIS", *rtl)
    modules = {m["addr"]: m for m in json.loads(tree.read_text())["modulesp"]
               if m["type"] == "MODULE"}
    gates, buses = collect(modules)
    with header.open("w") as stream:
        emit(stream, gates, buses)


def bit(node):
    assert node["type"] == "CONST" and node["name"] in ("1'h0", "1'h1")
    return int(node["name"][-1])


def variables(module):
    return {v["addr"]: v for v in module["stmtsp"] if v["type"] == "VAR"}


def parameter(module, name):
    var = next(v for v in variables(module).values() if v["name"] == name)
    return bit(var["valuep"][0])


def cells(modules, parent, nets):
    """Resolve named or positional ports by following Verilator's references."""
    for cell in parent["stmtsp"]:
        if cell["type"] != "CELL":
            continue
        module = modules[cell["modp"]]
        ports = variables(module)
        pins = {}
        for pin in cell["pinsp"]:
            port = ports[pin["modVarp"]]
            if pin["exprp"]:
                expr = pin["exprp"][0]
                wire = nets[expr["name"]] if expr["type"] == "VARREF" else bit(expr)
            else:
                wire = 0 if port["direction"] == "INPUT" else None
            pins[port["name"]] = wire
        yield cell["name"], module, pins


def terms(expr, nets):
    if expr["type"] == "VARREF":
        return [nets[expr["name"]]]
    assert expr["type"] in ("AND", "OR")
    return terms(expr["lhsp"][0], nets) + terms(expr["rhsp"][0], nets)


def collect(modules):
    top = next(m for m in modules.values() if m["name"] == "Apollo")
    nets = {v["name"]: v["name"] for v in variables(top).values()}
    for node in top["stmtsp"]:
        if node["type"] == "INITIALSTATIC":
            assign = node["stmtsp"][0]
            literal = assign["rhsp"][0]
            if literal["name"] in ("1'h0", "1'h1"):
                nets[assign["lhsp"][0]["name"]] = bit(literal)

    # The fixture holds p4VDC high and drives all three PIPA axes together.
    alias = {"p4VSW": ("SBYREL_n", 0)}
    for sign in "pm":
        for axis in "YZ":
            alias["PIPA" + axis + sign] = ("PIPAX" + sign, 0)

    graph, memory = {}, {}
    for name, module, ports in cells(modules, top, nets):
        local = {v["name"]: ports.get(v["name"], name + "." + v["name"])
                 for v in variables(module).values()}
        for stmt in module["stmtsp"]:
            if stmt["type"] == "ALWAYS":
                assign = stmt["stmtsp"][0]
                expr = assign["rhsp"][0]
                y = local[assign["lhsp"][0]["name"]]
                if expr["type"] == "VARREF":
                    alias[y] = (local[expr["name"]], 0)
                else:
                    graph[y] = Gate(expr["type"], 0, terms(expr, local))
        for _, chip, pins in cells(modules, module, local):
            if chip["origName"] in ("SST39VF200A", "MR0A16A"):
                memory[chip["origName"]] = pins
                continue
            assert chip["origName"].startswith("U74")
            for _, gate, wires in cells(modules, chip, dict(vrst=None, **pins)):
                y = wires["y"]
                if y is None:
                    continue
                kind = gate["origName"]
                if kind.startswith("nor_"):
                    assert wires["clk"] == "SIM_CLK"
                    inputs = [wires[k] for k in "abcd" if k in wires]
                    op = "INV" if len(inputs) == 1 else "NOR"
                    graph[y] = Gate(op, parameter(gate, "iv"), inputs)
                elif kind == "od_buf":
                    alias[y] = (wires["a"], 1 - parameter(gate, "od_value"))
                elif kind == "tri_buf":
                    alias[y + "!oe"] = (wires["oe_n"], 1)
                    graph[y] = Gate("AND", 0, [wires["a"], y + "!oe"])
                else:
                    raise ValueError("Unexpected cell " + kind)

    # The two memory chips share sixteen wired-OR sense lines. The fixture
    # supplies the OR of enabled rope and core data on each line.
    rom, ram = memory["SST39VF200A"], memory["MR0A16A"]
    data = [("DQL" if i < 8 else "DQU") + str(i) for i in range(16)]
    for i, pin in enumerate(data):
        alias[ram[pin]] = (0, 0)
        alias[rom[f"DQ{i}"]] = (f"sense{i}", 0)
    for key in ["CLOCK", "PIPAXp", "PIPAXm", "DKEND", *(f"sense{i}" for i in range(16))]:
        graph[key] = Gate("IN", 0, [])

    def bus(prefix, width):
        return [prefix + f"{i + 1:02d}" for i in range(width)]

    outputs = dict(
        phase=bus("MT", 12), s=bus("agc.S", 12), lines=bus("MWL", 16),
        channel=bus("RLYB", 11) + ["RYWD12", "RYWD13", "RYWD14", "RYWD16"],
        rope_addr=[rom[f"A{i}"] for i in range(17)],
        read_addr=[ram[f"A{i}"] for i in range(11)],
        write_word=[ram[pin + "_in"] for pin in data],
        signals=["MGOJAM", "MNISQ", "PIPDAT", "PIPASW", "CLK",
                 rom["OE_n"], rom["CE_n"], ram["W_n"], ram["G_n"], ram["E_n"]])

    # As in synthesis, only clocks and cells in the fan-in of a probe,
    # fixture or memory pin affect the observable circuit.
    live = set()

    def resolve(name):
        inverted = 0
        while name in alias:
            name, polarity = alias[name]
            inverted ^= polarity
        if isinstance(name, int):
            return (0, name ^ inverted)
        if name not in live:
            live.add(name)
            gate = graph[name]
            gate.inputs = [resolve(t) for t in gate.inputs]
        return (name, inverted)

    probes = {k: [resolve(t) for t in wires] for k, wires in outputs.items()}
    return {k: v for k, v in graph.items() if k in live}, probes


def divider(gates):
    """Compile the oscillator-only NOR subgraph to an exact transition table.

    A state contains the gate outputs and every one-edge inertial inhibit.
    Explore both legal half-periods from every reachable boundary, so this
    table is independent of the oscillator phase accumulator and the guest.
    """
    roots = ["PHS2_n", "PHS3_n", "PHS4_n", "RT_n", "TT_n", "CT_n", "WT_n",
             "__A02_1__OVFSTB_n", "__A02_1__EVNSET_n", "__A02_1__RINGA_n",
             "__A02_1__RINGB_n", "__A02_NET_146", "SB0_n", "SB1_n", "SB2_n",
             "P04_n", "__A19_2__CNTRSB_n"]
    todo = ["agc." + k for k in roots] + ["CLK"]
    nodes = {"CLOCK"}
    while todo:
        name = todo.pop()
        if name in nodes:
            continue
        nodes.add(name)
        assert gates[name].kind in ("NOR", "INV")
        todo.extend(t for t, _ in gates[name].inputs if t)

    names = sorted(nodes - {"CLOCK"})
    ids = {name: i for i, name in enumerate(names + ["CLOCK"])}
    iv = sum(gates[k].iv << i for i, k in enumerate(names))
    inertial = sum(1 << i for i, k in enumerate(names) if gates[k].kind == "NOR")

    def pins(k):
        source = gates[k].inputs
        assert all(not p for t, p in source if t in nodes or k in nodes)
        return sum(1 << ids[t] for t in {s for s, _ in source if s in nodes})

    masks = [pins(k) for k in names]
    targets = sorted(k for k in gates if k not in nodes and pins(k))
    assert len(targets) <= 128 and all(gates[k].kind in ("NOR", "INV") for k in targets)
    driven = [pins(k) for k in targets]
    assert all(m < 1 << ids["CLOCK"] for m in driven)
    for k in targets:
        gates[k].inputs = [(s, p) for s, p in gates[k].inputs if s not in nodes]

    initial = (iv, 0)
    index = {initial: 0}
    edges = {}

    def edge(state, clock):
        if (state, clock) not in edges:
            before, inhibited = state
            inputs = before | (clock << ids["CLOCK"])
            result = sum(1 << i for i, m in enumerate(masks) if not inputs & m)
            changed = (result ^ before) & ~inhibited
            after = before ^ changed
            step = (after, inertial & changed & ~(after ^ iv))
            edges[state, clock] = index.setdefault(step, len(index)), step
        return edges[state, clock][1]

    # The first rising SIM_CLK has no preceding falling edge.
    first = initial
    for _ in range(11):
        first = edge(first, 0)
    todo = deque([(first, 1)])
    seen = set()
    while todo:
        state, level = todo.popleft()
        if (state, level) in seen:
            continue
        seen.add((state, level))
        for _ in range(12):
            state = edge(state, level)
        todo.append((state, 1 - level))
        todo.append((edge(state, level), 1 - level))

    assert len(index) < 65535
    rows = []
    for state in index:
        before = state[0]
        enable = sum(1 << i for i, m in enumerate(driven) if not before & m)
        pulse = (before >> ids["CLK"]) & 1
        rows.append((enable, pulse, [edges.get((state, c), (65535,))[0] for c in (0, 1)]))
    for name in nodes:
        del gates[name]
    gates["CLK"] = Gate("IN", rows[0][1], [])
    return rows, targets


def pack_ring(transitions, outputs):
    """Pack disjoint sparse rows into shared ranges of a one-read table.

    The two input levels are adjacent selectors for each divider class.
    Every reachable selector has an entry. A cell gives the next row offset
    and the index of an XOR mask on the outgoing wires, including probes.
    """
    offsets = [0] * len(outputs)
    actions = {0: 0}
    cells = {}
    first_free = 0
    for src in sorted(transitions, key=lambda k: -len(transitions[k])):
        row = transitions[src]
        offset = max(0, first_free - min(row))
        while any(offset + key in cells for key in row):
            offset += 2
        offsets[src] = offset
        for key, dest in row.items():
            bits = outputs[src] ^ outputs[dest]
            cells[offset + key] = dest, actions.setdefault(bits, len(actions))
        while first_free in cells:
            first_free += 1

    assert max(cells) < 65536 and len(actions) <= 65536
    table = [0] * (max(cells) + 1)
    masks = list(actions)
    for i, (dest, action) in cells.items():
        table[i] = offsets[dest] | (action << 16)
    for src, row in transitions.items():
        for key, dest in row.items():
            word = table[offsets[src] + key]
            assert word & 65535 == offsets[dest]
            assert masks[word >> 16] == outputs[src] ^ outputs[dest]
    return offsets[0], table, masks


def timing_ring(gates, buses, rows, targets):
    """Compile the T01–T12 network with one unconstrained feedback input.

    The divider supplies the other clock enables. Explore both feedback
    levels at every reachable pair of states, independently of ROM and RAM.
    Like the divider, keep each NOR's inertial hold in the state.
    """
    feedback = "agc.__A02_NET_151"
    nodes = set()
    todo = [f"agc.T{i:02d}_n" for i in range(1, 13)] + ["agc.T12A"]
    while todo:
        name = todo.pop()
        if name in nodes or name == feedback:
            continue
        nodes.add(name)
        todo.extend(n for n, _ in gates[name].inputs if n)
    # Include downstream gates that depend only on the ring and divider.
    while more := {n for n, g in gates.items() if n not in nodes and n != feedback
                   and g.kind != "IN" and all(not k or k in nodes for k, _ in g.inputs)}:
        nodes.update(more)
    external = {n for k in nodes for n, _ in gates[k].inputs if n and n not in nodes}
    assert external == {feedback}
    outputs = sorted({n for k, g in gates.items() if k not in nodes for n, _ in g.inputs if n in nodes}
                     | {n for wires in buses.values() for n, _ in wires if n in nodes})
    delayed = sorted(k for k in nodes if gates[k].kind in ("INV", "NOR"))
    wired = sorted(nodes.difference(delayed))
    assert all(gates[k].kind == "AND" and all(n in delayed and not p for n, p in gates[k].inputs)
               for k in wired)
    index = {n: i for i, n in enumerate(delayed + wired + [feedback, 0])}
    terms = [set(gates[k].inputs) for k in delayed + wired]
    assert all(len({n for n, _ in pins}) == len(pins) for pins in terms)
    masks = [sum(1 << index[n] for n, _ in pins) for pins in terms]
    flips = [sum(1 << index[n] for n, p in pins if p) for pins in terms[:len(delayed)]]
    initial = sum(gates[k].iv << i for i, k in enumerate(delayed))
    inertial = sum(1 << i for i, k in enumerate(delayed) if gates[k].kind == "NOR")

    # The other divider targets stay in the ordinary clock banks. Rows
    # with the same ring enables can share a pair of transition selectors.
    pins = {k: i for i, k in enumerate(targets)}
    other = [k for k in targets if k not in nodes]
    controls, classes = [], {}
    for word, pulse, branches in rows:
        enable = sum(1 << i for i, k in enumerate(delayed) if k not in pins or word >> pins[k] & 1)
        selector = 2 * classes.setdefault(enable, len(classes))
        rest = sum(((word >> pins[k]) & 1) << i for i, k in enumerate(other))
        controls.append((rest, pulse, branches, selector))
    enables = list(classes)
    assert 2 * len(enables) <= 65536

    def settle(level):
        return level | sum(1 << i for i, m in enumerate(masks[len(delayed):], len(delayed))
                           if level & m == m)

    @lru_cache(None)
    def edge(state, key):
        level, held = state
        before = settle(level) | ((key & 1) << index[feedback])
        value = enables[key >> 1] & sum(1 << i for i, p in enumerate(flips)
                                        if not (before ^ p) & masks[i])
        changed = (level ^ value) & ~held
        after = level ^ changed
        return after, changed & inertial & ~(after ^ initial)

    start = (initial, 0)
    ids = {start: 0}
    transitions = defaultdict(dict)
    queue = deque([(start, 0)])
    seen = set(queue)
    while queue:
        state, clock = queue.popleft()
        _, _, branches, selector = controls[clock]
        for key in (selector, selector + 1):
            after = edge(state, key)
            transitions[ids[state]][key] = ids.setdefault(after, len(ids))
            for branch in branches:
                if branch != 65535 and (after, branch) not in seen:
                    queue.append((after, branch))
                    seen.add((after, branch))
    edge.cache_clear()

    values = []
    for level, _ in ids:
        ready = settle(level)
        values.append(sum(((ready >> index[k]) & 1) << i for i, k in enumerate(outputs)))
    for k in nodes:
        del gates[k]
    for i, k in enumerate(outputs):
        gates[k] = Gate("IN", (values[0] >> i) & 1, [])
    buses["signals"].append((feedback, 0))
    return controls, other, outputs, pack_ring(transitions, values)


def mask(value):
    return "{%#xULL, %#xULL}" % (value & ((1 << 64) - 1), value >> 64)


def reduce_graph(gates, probes, clocked):
    """Share identical delayed functions and remove proven constants.

    A NOR with constant-high input can only be tied low when it also
    powers up low. Preserve startup pulses, IV and the different inertial
    behavior of the single-input inverter. The clock-bank gates have
    implicit inputs from the oscillator, so leave them distinct.
    """
    while True:
        count = len(gates)
        known = {0: 0}
        aliases, seen = {}, {}
        for name, gate in gates.items():
            if name in clocked or gate.kind == "IN":
                continue
            terms = [known[n] ^ p for n, p in gate.inputs if n in known]
            complete = len(terms) == len(gate.inputs)
            if gate.kind == "AND":
                if complete or 0 in terms:
                    known[name] = int(all(terms))
            elif gate.kind == "OR":
                if complete or 1 in terms:
                    known[name] = int(any(terms))
            elif (complete or any(terms)) and gate.iv == int(not any(terms)):
                known[name] = gate.iv
            else:
                key = (gate.kind, gate.iv, frozenset(gate.inputs))
                aliases[name] = seen.setdefault(key, name)

        def resolve(pin):
            name, polarity = pin
            if name in known:
                return 0, known[name] ^ polarity
            return aliases.get(name, name), polarity

        for name, gate in gates.items():
            inputs = set(map(resolve, gate.inputs))
            if gate.kind in ("NOR", "INV"):
                inputs.discard((0, 0))
            gate.inputs = sorted(inputs, key=lambda pin: (str(pin[0]), pin[1]))

        live = set()
        todo = list(clocked)
        for name, pins in probes.items():
            probes[name] = list(map(resolve, pins))
            todo.extend(n for n, _ in probes[name] if n)
        while todo:
            name = todo.pop()
            if name in live:
                continue
            live.add(name)
            todo.extend(n for n, _ in gates[name].inputs if n)
        for name in list(gates):
            if name not in live:
                del gates[name]
        if len(gates) == count:
            return


def banks(gates, clocked):
    """Pack related fanouts together so a shared signal is one XOR."""
    timed = [k for k, g in gates.items() if k not in clocked and g.kind in ("NOR", "INV")]
    assert len(timed) <= 4096
    fanout = defaultdict(list)
    for k in timed:
        for source, _ in gates[k].inputs:
            if source:
                fanout[source].append(k)
    result = [[] for _ in range(64)]
    placed = set()
    for subset in sorted(fanout.values(), key=len, reverse=True) + [timed]:
        new = [k for k in subset if k not in placed]
        placed.update(new)
        while new:
            size = min(64, len(new))
            block = next((b for b in result if len(b) + size <= 64), None)
            if block is None:
                block = next(b for b in result if len(b) < 64)
                size = 64 - len(block)
            block.extend(new[:size])
            del new[:size]
    return result


def pack(blocks, gates, value, routes):
    """Assign each bank's inputs to four bit planes, one lane per gate.

    The four planes needn't have the same pin order in each lane. Choose
    a free plane for as many pins of each shared source as possible.
    Toggling that source then flips the whole corresponding mask.
    """
    planes, initial, inertial = [], [], []
    for b, names in enumerate(blocks):
        initial.append(sum(value(n) << i for i, n in enumerate(names)))
        inertial.append(sum(1 << i for i, n in enumerate(names) if gates[n].kind == "NOR"))
        sources = defaultdict(dict)
        high = (1 << 64) - (1 << len(names))  # keep unused lanes low
        for i, name in enumerate(names):
            for k, p in gates[name].inputs:
                if k:
                    assert i not in sources[k]
                    sources[k][i] = p
                elif p:
                    high |= 1 << i
        busy = [high, 0, 0, 0]
        levels = busy.copy()
        for source, pins in sorted(sources.items(), key=lambda pair: -len(pair[1])):
            remaining = sum(1 << i for i in pins)
            active = sum((value(source) ^ p) << i for i, p in pins.items())
            while remaining:
                slot = max(range(4), key=lambda j: (remaining & ~busy[j]).bit_count())
                part = remaining & ~busy[slot]
                assert part
                busy[slot] |= part
                levels[slot] |= part & active
                routes[source].append((4 * b + slot, part))
                remaining ^= part
        planes.extend(levels)
    return planes, initial, inertial


def emit(stream, gates, buses):
    def line(text):
        print("    " + text, file=stream)

    def array(decl, data):
        line(f"{decl}[{len(data)}] = {{")
        fmt = (lambda v: f"{v:#x}ULL") if "uint64_t" in decl else str
        for i in range(0, len(data), 8):
            line("    " + ", ".join(map(fmt, data[i:i + 8])) + ",")
        line("};")

    rows, targets = divider(gates)
    rows, targets, ring, (start, transitions, actions) = timing_ring(gates, buses, rows, targets)
    reduce_graph(gates, buses, set(targets))
    blocks = banks(gates, set(targets))
    packed = [n for group in blocks for n in group + [None] * (64 - len(group))]
    wired = [n for n, gate in gates.items() if gate.kind in ("AND", "OR")]
    inputs = [n for n, gate in gates.items() if gate.kind == "IN"]
    names = packed + targets + wired + inputs
    ids = {n: i for i, n in enumerate(names) if n}

    values = {0: 0}

    def value(name):
        if name not in values:
            gate = gates[name]
            if gate.kind in ("AND", "OR"):
                operation = all if gate.kind == "AND" else any
                values[name] = int(operation(value(n) ^ p for n, p in gate.inputs))
            else:
                values[name] = gate.iv
        return values[name]

    iv = sum(gates[k].iv << i for i, k in enumerate(targets))
    inertial = sum(1 << i for i, k in enumerate(targets) if gates[k].kind == "NOR")
    line(f"static constexpr unsigned nclock = {len(targets)};")
    line(f"static constexpr unsigned ring_bit = {len(buses['signals']) - 1};")
    line(f"unsigned ring_state = {start};")
    array("static constexpr uint32_t transition", transitions)
    line("struct Osc { uint64_t mask[2]; uint16_t next[2]; uint16_t pulse, selector; };")
    line("static constexpr Osc osc[] = {")
    for allowed, pulse, (low, high), selector in rows:
        line(f"    {{{mask(allowed)}, {{{low}, {high}}}, {pulse}, {selector}}},")
    line("};")
    line(f"static constexpr uint64_t start[2] = {mask(iv)}, bias[2] = {mask(inertial)};")
    line(f"uint64_t states[2] = {mask(iv)}, settled[2] = {{}};")

    routes = defaultdict(list)
    planes, initial, inert = pack(blocks, gates, value, routes)
    array("uint64_t plane", planes)
    array("static constexpr uint64_t initial", initial)
    array("static constexpr uint64_t inert", inert)

    # A route addresses a plane, a small input mask or a monitor bit.
    # For wired AND the input mask tracks *inactive* inputs, so both
    # reductions and NOR eligibility use the same zero-crossing test.
    other = targets + wired
    pins = []
    for pos, name in enumerate(other):
        gate = gates[name]
        assert len(gate.inputs) <= 32
        levels = 0
        for j, (n, p) in enumerate(gate.inputs):
            levels |= (value(n) ^ p ^ (gate.kind == "AND")) << j
            if n:
                routes[n].append((256 + pos, 1 << j))
        pins.append(levels)
    array("unsigned special", pins)
    enabled = sum(1 << i for i in range(len(targets)) if not pins[i])
    line(f"uint64_t eligible[2] = {mask(enabled)};")
    line(f"static constexpr unsigned nspecial = {len(other)};")

    outputs = []
    for name, wires in buses.items():
        line(f"static constexpr unsigned {name}_bus = {len(outputs)};")
        levels = 0
        for j, (n, p) in enumerate(wires):
            levels |= (value(n) ^ p) << j
            if n:
                routes[n].append((256 + len(other) + len(outputs), 1 << j))
        outputs.append(levels)
    array("unsigned buses", outputs)
    for n in inputs:
        if n in ring:
            continue
        line(f"static constexpr unsigned {n}_input = {ids[n]};")
    assert [ids[k] - ids["PIPAXp"] for k in ("PIPAXp", "PIPAXm", "DKEND")] == [0, 1, 2]
    assert all(ids[f"sense{i}"] == ids["sense0"] + i for i in range(16))

    # Adjacent ring outputs often share a fanout plane. Merge the XORs
    # before creating a packet for each distinct set of output changes.
    for action in actions:
        toggles = defaultdict(int)
        for i, wire in enumerate(ring):
            if action >> i & 1:
                for dest, bits in routes[wire]:
                    toggles[dest] ^= bits
        key = ("ring", action)
        routes[key] = [(d, m) for d, m in toggles.items() if m]
        names.append(key)

    # One 32-bit packet carries a 10-bit destination, a 10-bit XOR-mask
    # index and a 12-bit continuation. Most toggles have just one route.
    assert 256 + len(other) + len(outputs) < 1023
    patterns, head, tail = {0: 0}, [], [0]
    for n in names:
        packet = 0
        for dst, bits in reversed(routes[n]):
            if packet:
                tail.append(packet)
                packet = len(tail) - 1
            pattern = patterns.setdefault(bits, len(patterns))
            packet = (packet << 20) | (pattern << 10) | dst
        head.append(packet if routes[n] else 1023)
    assert len(patterns) <= 1024 and len(tail) <= 4096
    array("static constexpr uint32_t head", head[:-len(actions)])
    array("static constexpr uint32_t ring_head", head[-len(actions):])
    array("static constexpr uint32_t tail", tail)
    array("static constexpr uint64_t pattern", list(patterns))

    # Even if every clocked cell changes on the same edge, each wire
    # reduction can toggle at most once per arriving input change. Each
    # merged ring packet is covered by the individual ring outputs.
    def bound(name):
        return 1 + sum(bound(other[d - 256]) for d, _ in routes[name]
                       if 256 + len(targets) <= d < 256 + len(other))

    limit = sum(bound(n) for n in gates if n not in wired)
    line(f"uint32_t packets[{limit}];")
