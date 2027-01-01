# SPDX-License-Identifier: MIT
"""Differentially check the scheduled AGC against both Verilator clock edges.

Run python3 spec/examples/apollo/compare.py with the example's build tools.
"""
import os
from pathlib import Path
import subprocess
import tempfile

here = Path(__file__).resolve().parent
board = here.parents[2] / "examples/apollo"
with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp) / "work"
    obj = work / "obj"
    subprocess.run([board / "bin/apollo", "build", "--rtl-only", "--out", tmp, "--keep"],
                   env={**os.environ, "APOLLO_REFERENCE": "0"}, check=True)
    # Make the rope writable only in this private test build. Both models
    # must work with a different program after a cold reset.
    guest = work / "guest.hpp"
    guest.write_text(guest.read_text().replace("constexpr uint16_t rope", "uint16_t rope"))
    subprocess.run(["make", "-s", "-f", "VSystem.mk", "OPT_FAST=-O1",
                    "libVSystem.a", "libverilated.a"], cwd=obj, check=True)
    inc = Path(subprocess.check_output(
        ["verilator", "--getenv", "VERILATOR_ROOT"], text=True).strip()) / "include"
    test = Path(tmp) / "compare"
    subprocess.run([os.environ.get("CXX", "c++"), "-O2", "-std=c++17", "-pthread",
                    f"-I{work}", f"-I{obj}", f"-I{inc}", f"-I{inc / 'vltstd'}",
                    here / "compare.cpp", obj / "libVSystem.a", obj / "libverilated.a",
                    "-o", test], check=True)
    subprocess.run([test], check=True)
