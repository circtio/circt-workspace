# SPDX-License-Identifier: MIT
"""Compare the scheduled PDP-1 board with the original RTL at 50 MHz."""
from pathlib import Path
import subprocess
import tempfile

here = Path(__file__).resolve().parent
board = here.parents[2] / "examples" / "pdp1"
with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp) / "work"
    obj = work / "obj"
    subprocess.run([board / "bin/pdp1", "build", "--rtl-only", "--out", tmp, "--keep"], check=True)
    # Read the stock sequencer directly, bypassing the recipe's timing changes.
    src = board / "reference/src"
    subprocess.run([
        "verilator", "--cc", "--build", "-j", "1", "--top-module", "cpu", "--prefix", "VStock",
        "--threads", "1", "--no-timing", "--x-initial", "0", "--x-assign", "0",
        "-Wno-fatal", "-DSYNTHESIS", src / "definitions.v", src / "cpu.v", board / "divider.v",
        "-CFLAGS", f"-std=c++17 -I{work} -I{obj}",
        "--exe", here / "compare.cpp", *sorted(obj.glob("VSystem*.cpp")),
    ], cwd=tmp, check=True)
    subprocess.run([Path(tmp) / "obj_dir/VStock"], check=True)
