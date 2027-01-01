# SPDX-License-Identifier: MIT
from hardware import ref, array
import runpy

UNITS = """acc eg exp2lin exprom kon lfo lin2exp mmr mod noise_lfsr noise op pg phinc_rom
phrom pm reg_ch csr_op reg sh timers"""
FILES = ["hdl/jt51_" + name + ".v" for name in UNITS.split()] + ["hdl/jt51.v"]
GUEST = ["operators.py"]


def prepare():
    commands = runpy.run_path("guest/operators.py")["commands"]
    array("commands", (addr * 256 + data for addr, data in commands), 16)
    return [ref / name for name in FILES]
