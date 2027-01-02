# SPDX-License-Identifier: MIT
from pathlib import Path
from hardware import ref, replace, array
import runpy

FILES = ["rtl/" + x + ".sv" for x in ("mcs4_pkg", "i4001", "i4002", "i4004")]
EXTRA = ["mcs4.sv"]
GUEST = ["fibonacci.py"]


def assemble():
    program = runpy.run_path("guest/fibonacci.py")["program"]
    Path("demo.bin").write_bytes(program)
    array("rom", program)


def prepare():
    replace(ref / FILES[1], '$readmemh(ROM_FILE, rom_array);', '// Loaded via dbg_wen during reset.')
    return [*(ref / name for name in FILES), "mcs4.sv"]
