# SPDX-License-Identifier: MIT
from pathlib import Path
import re
import runpy

from hardware import ref, array

UNITS = """acc eg exp2lin exprom kon lfo lin2exp mmr mod noise_lfsr noise op pg phinc_rom
phrom pm reg_ch csr_op reg sh timers"""
FILES = ["hdl/jt51_" + name + ".v" for name in UNITS.split()] + ["hdl/jt51.v"]
EXTRA = ["jt51_sh.v"]
GUEST = ["operators.py"]
TIMED = True


def select_rtl(files, shifter):
    from clocked import reviewed
    # An edited chip can observe every clock or add falling-edge logic.
    # Preserve the original shifter too if the upstream design was edited.
    if not reviewed(files, "6eeef86495bac97d80c5fcd9c58a6802962feb79c02846fd2f712d80a434a9b2"):
        return files, False
    rtl = [shifter if path.name == "jt51_sh.v" else path for path in files]
    return rtl, reviewed([shifter], "26b1118cb6367de60e03ccc36b096cec3df1226ca49827a2575a78cb12013d00")


def prepare():
    commands = runpy.run_path("guest/operators.py")["commands"]
    array("commands", (addr * 256 + data for addr, data in commands), 16)
    rtl, scheduled = select_rtl([ref / name for name in FILES], Path("jt51_sh.v"))
    with Path("guest.hpp").open("a") as guest:
        guest.write(f"constexpr bool jt51_scheduled = {int(scheduled)};\n")
    if not scheduled:
        return rtl
    # JT51 only uses the rising edge. In the private simulation copy, let
    # each clock toggle represent one such edge, avoiding a second evaluation
    # just to lower the clock. Preserve all reset and enable conditions.
    for path in rtl:
        text = path.read_text()
        if re.search(r"\bnegedge\s+clk\b", text):
            raise ValueError(f"Unexpected falling clock edge in {path}")
        staged, count = re.subn(r"\bposedge\s+clk\b", "posedge clk or negedge clk", text)
        if count:
            path.write_text(staged)
    return ["--output-split-cfuncs", "0", *rtl]
