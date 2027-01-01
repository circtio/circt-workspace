# SPDX-License-Identifier: MIT
import os
import re
from hardware import ref, replace, array, cartridge

FILES = ["src/" + file + ".v" for file in ("atari2600", "6502", "ALU", "PIA", "TIA", "palette_24bpp")]
TIMED = True
EXTRA = ["clock.hpp"]


def assemble():
    cartridge("harvest.s")


def scheduler_flags(obj):
    from clocked import reviewed
    # Check the *actual* generated model, including its event ordering, split
    # functions and register layout. A different Verilator build may emit a
    # different number of register groups for the same source and version.
    model = sorted(obj.glob("VSystem*.h")) + sorted(obj.glob("VSystem*.cpp"))
    if reviewed(model, "c5fd5c3d0330c0b237139ac3550964ce06f7dbb5ce9a2fc465911ca1a75f6387"):
        return ["-DATARI_SYNCHRONOUS"]
    return []


def prepare():
    import processor
    from clocked import enable, reviewed
    enable(video=True)
    colours = re.findall(r"ntsc_palette\[\d+\]\s*=\s*24'h([0-9a-fA-F]{6})", (ref / FILES[-1]).read_text())
    assert len(colours) == 128
    array("ntsc", (int(c, 16) for c in colours), 32)
    # Passive taps on RIOT RAM, corresponding to the guest's three counters.
    replace(ref / FILES[0], "module atari2600 (", "module atari2600 (output [23:0] taps,")
    replace(ref / FILES[0], "endmodule", "assign taps = {ram[2],ram[1],ram[0]};\nendmodule")
    rtl = [ref / name for name in FILES[:-1]]
    # Only use the single-clock schedule reviewed in clock.hpp for this
    # exact elaboration input. Locally modified RTL gets full event scheduling.
    if not reviewed(rtl, "ff861677fbdafb83ed12532786a3efa9a5dcfff307018cca8d5468c01d2fe95e"):
        return rtl
    # The standalone builder asks for compile flags after Verilation. Scope
    # the generated-code check to this board's build process.
    base_flags = processor.compile_flags
    processor.compile_flags = lambda obj, inc: [*base_flags(obj, inc), *scheduler_flags(obj)]
    # Specialize the idle bus path across Emscripten's compilation units.
    os.environ["EMCC_CFLAGS"] = (os.environ.get("EMCC_CFLAGS", "") + " -flto=full").strip()
    # Keep each transition together so the compiler can share intermediates.
    return ["--output-split-cfuncs", "0", "-fno-dfg", *rtl]


GUEST = ["harvest.s", "cart.cfg"]
