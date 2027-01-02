#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Build a historical machine from its standalone source distribution."""
import argparse
import hashlib
from concurrent.futures import ThreadPoolExecutor
import json
import os
from pathlib import Path
import shlex
import shutil
import subprocess
import sys
import tempfile

sys.dont_write_bytecode = True
import processor
from hardware import call


def compile_model(meta, obj, out, args, wasm):
    inc = Path(subprocess.check_output(["verilator", "--getenv", "VERILATOR_ROOT"],
                                      text=True).strip()) / "include"
    units = [Path("bridge.cpp"), inc / "verilated.cpp", inc / "verilated_threads.cpp"]
    if wasm:
        units.append(Path("compat.cpp"))
        flags = processor.compile_flags(obj, inc)
        if args.clang:
            flags = [args.clang, *shlex.split(subprocess.check_output([*flags, "--cflags"], text=True))]
    else:
        flags = [os.environ.get("CXX", "c++"), "-O1", *processor.compile_flags(obj, inc)[2:]]
        flags.remove("-DVL_IGNORE_UNKNOWN_ARCH")
        # GCC requires the design header to be the first include for PCH.
        flags.remove("-include")
        flags.remove("cstdint")
    units += sorted(obj.glob("VSystem*.cpp"))
    # Precompile the common headers once on large builds.
    pch = None
    if wasm and len(units) > 12:
        pch = obj / "hardware.pch"
        call(*flags, "-x", "c++-header", obj / "VSystem__pch.h", "-o", pch)

    elif not wasm and len(units) > 12 and "clang" not in flags[0]:
        call(*flags, "-x", "c++-header", obj / "VSystem__pch.h", "-o", obj / "VSystem__pch.h.gch")

    def compile_one(src):
        dest = obj / (src.stem + ".o")
        extra = ["-include-pch", pch] if pch and src.parent == obj else []
        call(*flags, *extra, "-c", src, "-o", dest)
        return dest

    print("Building", meta["id"], "wasm" if wasm else "native", len(units), "units", flush=True)
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        objects = list(pool.map(compile_one, units))
    if wasm:
        processor.EXPORTS.extend(["retro_input", "retro_panel", "retro_size", "retro_load"])
        processor.link(meta["id"], objects, out / (meta["id"] + "_verilator.wasm"))
    else:
        call(flags[0], "-pthread", *objects, "-o", out / meta["id"])


def build(out, args):
    import recipe
    meta = json.loads(Path("model.json").read_text())
    board, top = meta["id"], meta["top"]
    processor.MODELS[board] = (top, None, "VSystem")
    ports = processor.port_directory(board, Path("pins.def").read_text())
    (out / "ports.json").write_text(ports + "\n")
    Path("guest.hpp").write_text(
        f'constexpr unsigned batch_size = {meta["batch"]}, panel_size = {meta["panel"]}, '
        f'test_cycles = {meta["run"]};\n')
    if hasattr(recipe, "assemble"):
        recipe.assemble()
        shutil.copyfile("demo.bin", out / (board + ".bin"))
    elif args.rom_only:
        raise ValueError("This design has no external ROM")
    if args.rom_only:
        return
    rtl = recipe.prepare()
    flags = ["--no-timing", "--top-module", top, "--prefix", "VSystem", "--threads", "1",
             "-Wno-fatal", "--x-initial", "0", "--x-assign", "0", "--output-split", "12000",
             "--output-split-cfuncs", "400", "-DSYNTHESIS", *rtl]
    obj = Path.cwd() / "obj"
    call("verilator", "--cc", "--Mdir", obj, *flags)
    if args.graph:
        from structure import hierarchy
        graph = hierarchy(flags, json.loads(ports))
        (out / "hierarchy.json").write_text(json.dumps(graph, separators=(",", ":")) + "\n")
    if not args.rtl_only:
        if args.native or not args.wasm:
            compile_model(meta, obj, out, args, False)
        if args.wasm:
            compile_model(meta, obj, out, args, True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("-j", "--jobs", type=int, default=2)
    parser.add_argument("--native", action="store_true", help="Build native executable (default)")
    parser.add_argument("--wasm", action="store_true", help="Build standalone Verilator module with Emscripten")
    parser.add_argument("--clang", help="Optional path to clang++ from the active Emscripten SDK")
    parser.add_argument("--graph", action="store_true", help="Export a structural overview from the RTL")
    parser.add_argument("--rtl-only", action="store_true", help="Check elaboration only")
    parser.add_argument("--rom-only", action="store_true", help="Assemble guest and exit")
    parser.add_argument("--modified", action="store_true", help="Allow edits to the unpacked source files")
    parser.add_argument("--keep", action="store_true", help="Keep intermediate files for debugging")
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("jobs must be positive")
    out = args.output.resolve()
    out.mkdir(parents=True, exist_ok=True)
    source = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as work:
        scratch = out / "work" if args.keep else Path(work) / "work"
        if scratch.exists():
            scratch = Path(tempfile.mkdtemp(prefix="work-", dir=out))
        if args.keep:
            print("Preserving build in", scratch, flush=True)
        # Only copy the distribution inputs, even if output is inside source.
        for line in (source / "SHA256SUMS").read_text().splitlines():
            expected, name = line.split("  ", 1)
            path = Path(name)
            if path.is_absolute() or ".." in path.parts:
                raise ValueError("Invalid source file")
            data = (source / path).read_bytes()
            if not args.modified and hashlib.sha256(data).hexdigest() != expected:
                raise ValueError(f"Changed {path}. For local experiments, pass --modified")
            (scratch / path).parent.mkdir(exist_ok=True, parents=True)
            (scratch / path).write_bytes(data)
        os.chdir(scratch)
        build(out, args)
