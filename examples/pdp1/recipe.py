# SPDX-License-Identifier: MIT
from hardware import ref, array
import runpy

FILES = ["src/definitions.v", "src/cpu.v"]
GUEST = ["figures.py"]
EXTRA = ["divider.v"]


def prepare():
    array("program", runpy.run_path("guest/figures.py")["core"], 32)
    return [ref / FILES[0], ref / FILES[1], "divider.v"]
