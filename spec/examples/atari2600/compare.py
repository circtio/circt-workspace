# SPDX-License-Identifier: MIT
"""Compare the optimized Atari board with a separately Verilated stock console.

Run python3 spec/examples/atari2600/compare.py with the example's build tools.
"""
from pathlib import Path
import re
import subprocess
import sys
import tempfile

here = Path(__file__).resolve().parent
board = here.parents[2] / "examples" / "atari2600"
with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp) / "work"
    obj = work / "obj"
    subprocess.run([board / "bin/atari2600", "build", "--rtl-only", "--out", tmp, "--keep"], check=True)
    # A changed scheduler must select full eval(), even with unchanged RTL.
    sys.path.insert(0, str(work))
    import recipe
    flags = recipe.scheduler_flags(obj)
    if not flags:
        raise RuntimeError("This test requires the reviewed Verilator 5.048 schedule")
    with tempfile.NamedTemporaryFile(dir=obj, prefix="VSystem_unreviewed", suffix=".cpp"):
        if recipe.scheduler_flags(obj):
            raise RuntimeError("Unrecognized scheduler incorrectly enabled")

    # Compare every named hardware field, including the 6502 register file
    # and RIOT RAM, without comparing C++ pointers or structure padding.
    header = (obj / "VSystem___024root.h").read_text()
    fields = re.findall(r"\b(atari2600__DOT__\w+);", header)
    if not fields:
        raise RuntimeError("Missing internal RTL fields")
    (work / "fields.inc").write_text("".join(f"FIELD({name});\n" for name in fields))

    # Read the original files directly, without the recipe's taps or scheduler.
    stock = [board / "reference/src" / (name + ".v") for name in ("atari2600", "6502", "ALU", "PIA", "TIA")]
    subprocess.run([
        "verilator", "--cc", "--build", "--top-module", "atari2600", "--prefix", "VStock",
        "--threads", "1", "--no-timing", "--x-initial", "0", "--x-assign", "0",
        "-Wno-fatal", "-DSYNTHESIS", *stock,
        "-CFLAGS", f"-std=c++17 -I{work} -I{obj} {' '.join(flags)}",
        "--exe", here / "compare.cpp", *sorted(obj.glob("VSystem*.cpp")),
    ], cwd=tmp, check=True)
    subprocess.run([Path(tmp) / "obj_dir/VStock"], check=True)
