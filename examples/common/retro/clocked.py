# SPDX-License-Identifier: MIT
"""Opt-in scheduling for a staged copy of the shared processor adapter."""
from hashlib import sha256
from pathlib import Path


def reviewed(paths, digest):
    """Permit counter folding only for the RTL with reviewed clock enables."""
    return sha256(b"\0".join(path.read_bytes() for path in paths)).hexdigest() == digest


def enable(*, video=False):
    """Keep the processor ABI. Count guest ticks, never host iterations.

    advance(n) must produce exactly the same state as k single clocks, for
    0 < k <= n. The adapter owns the tick counter. Video boards instead use
    the ordinary per-edge transition and yield at the first frame boundary
    in mode 2. In this mode the worker supplies its own wall-clock budget.
    """
    path = Path("adapter.cpp")
    text = path.read_text()
    begin = text.index("    unsigned events = 0;", text.index("unsigned processor_run("))
    end = text.index("    return board.cycles - start;", begin)
    if "if (board.step()) ++board.cycles;" not in text[begin:end]:
        raise ValueError("Unexpected processor adapter")
    init = "    const unsigned frame = board.frames;\n" if video else ""
    step = """if (!board.step()) { board.finish(false); break; }
        ++board.cycles;""" if video else """const unsigned budget = count - (board.cycles - start);
        const unsigned n = board.advance(budget);
        if (!n || n > budget) { board.finish(false); break; }
        board.cycles += n;"""
    stop = "        if (interactive == 2 && board.frames != frame) break;\n" if video else ""
    path.write_text(text[:begin] + init + f"""    // Continuous hardware, no test timeout. Unsigned tick deltas remain
    // exact over rollover. Power-on reset is independent of this counter.
    if (interactive == 1) count = std::min(count, Board::quantum);
    while (!board.status && board.cycles - start < count) {{
        {step}
        if (!board.status && p->context->gotFinish()) board.finish(false);
{stop}    }}
""" + text[end:])
