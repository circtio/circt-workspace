# SPDX-License-Identifier: MIT
import re
from hardware import ref, replace, array, cartridge

FILES = ["src/" + file + ".v" for file in ("atari2600", "6502", "ALU", "PIA", "TIA", "palette_24bpp")]


def assemble():
    cartridge("harvest.s")


def prepare():
    colours = re.findall(r"ntsc_palette\[\d+\]\s*=\s*24'h([0-9a-fA-F]{6})", (ref / FILES[-1]).read_text())
    assert len(colours) == 128
    array("ntsc", (int(c, 16) for c in colours), 32)
    # Passive taps on RIOT RAM, corresponding to the guest's three counters.
    replace(ref / FILES[0], "module atari2600 (", "module atari2600 (output [23:0] taps,")
    replace(ref / FILES[0], "endmodule", "assign taps = {ram[2],ram[1],ram[0]};\nendmodule")
    return [ref / name for name in FILES[:-1]]


GUEST = ["harvest.s", "cart.cfg"]
