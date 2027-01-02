# SPDX-License-Identifier: MIT
from pathlib import Path
import re

from hardware import ref, replace, array, vhdl

FILES = ["src/" + name + ".vhd" for name in (
    "rom_pack", "ps2_keyboard_pack", "classic_pack", "bcd_alu_lut_pack", "bcd_alu", "classic")]
GUEST = ["triangle.keys"]
LICENSE = "LICENSE.md"


def prepare():
    keys = Path("guest/triangle.keys").read_text().splitlines()
    array("sequence", [int(k.split()[0], 8) for k in keys if k and not k.startswith("#")])
    source = (ref / FILES[0]).read_text().split("constant ROM_45", 1)[0]
    words = re.findall(r"""8#([0-7]+)#\s*=>\s*'([01])' & O"([0-7]+)"\s*""", source)
    if [int(w[0], 8) for w in words] != list(range(768)):
        raise ValueError("Unexpected HP-35 ROM layout")
    array("microcode", [int(hi + lo, 8) for _, hi, lo in words], 16)

    core = ref / FILES[-1]
    replace(core, ": RomType := ROM_45;", ": RomType := ROM_35;")
    replace(core, ': string := "HP45"', ': string := "HP35"')
    replace(core, "keycode_i   : in ", "tap_pc, tap_op : out std_logic_vector(9 downto 0);\n"
            "           keycode_i   : in ")
    replace(core, "\nbegin\n", "\nbegin\n  tap_pc <= std_logic_vector(romAddrR);\n  tap_op <= opcodeR;\n")
    return ["-Wno-WIDTH", "-Wno-CASEINCOMPLETE", vhdl([ref / f for f in FILES], "classic")]
