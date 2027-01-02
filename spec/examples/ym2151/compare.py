# SPDX-License-Identifier: MIT
"""Compare the simulated board with separately Verilated, unmodified JT51."""
from pathlib import Path
import subprocess
import sys
import tempfile

here = Path(__file__).resolve().parent
board = here.parents[2] / "examples" / "ym2151"
with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp) / "work"
    obj = work / "obj"
    subprocess.run([board / "bin/ym2151", "build", "--rtl-only", "--out", tmp, "--keep"], check=True)
    sys.path.insert(0, str(work))
    import recipe
    stock = [board / "reference" / name for name in recipe.FILES]
    # Edits to either version of the shifter must reach the build, with
    # ordinary low/high clock evaluation even on disabled operator slots.
    local = Path(tmp) / "jt51_sh.v"
    local.write_bytes((board / "reference/hdl/jt51_sh.v").read_bytes() + b"\n")
    edited = [local if path.name == local.name else path for path in stock]
    for files, shifter in [(edited, board / "jt51_sh.v"), (stock, local)]:
        selected, scheduled = recipe.select_rtl(files, shifter)
        if scheduled or local not in selected:
            raise RuntimeError("Local JT51 edits must use full clock evaluation")

    # Use the same compilation units, read from the pinned checkout directly.
    subprocess.run([
        "verilator", "--cc", "--build", "--top-module", "jt51", "--prefix", "VStock",
        "--threads", "1", "--no-timing", "--x-initial", "0", "--x-assign", "0",
        "-Wno-fatal", "-DSYNTHESIS", *stock,
        "-CFLAGS", f"-std=c++17 -I{work} -I{obj}",
        "--exe", here / "compare.cpp", *sorted(obj.glob("VSystem*.cpp")),
    ], cwd=tmp, check=True)
    subprocess.run([Path(tmp) / "obj_dir/VStock"], check=True)
