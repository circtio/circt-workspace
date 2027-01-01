# SPDX-License-Identifier: MIT
"""Helpers for the pin-compatible FPGA adapters in each recipe."""
from pathlib import Path
import subprocess

ref = Path("reference")


def call(*args, **options):
    subprocess.run(args, check=True, **options)


def replace(path, old, new):
    """Make a reviewed, required substitution only in the private build copy."""
    path = Path(path)
    text = path.read_text()
    if old not in text:
        raise ValueError(f"Cannot find {old!r} in {path}")
    path.write_text(text.replace(old, new))


def vhdl(files, top, name="netlist.v", args=()):
    opts = ["--std=08", "-fsynopsys", "-frelaxed"]
    call("ghdl", "-a", *opts, *files)
    with Path(name).open("w") as stream:
        call("ghdl", "synth", *opts, "--out=verilog", "--no-formal", "--latches",
             *args, top, stdout=stream)
    return name


def array(name, values, bits=8):
    words = list(map(hex, values))
    if not words:
        raise ValueError("Empty array " + name)
    with Path("guest.hpp").open("a") as dest:
        dest.write(f"constexpr uint{bits}_t {name}[] = {{\n")
        for i in range(0, len(words), 16):
            dest.write(", ".join(words[i:i + 16]) + ",\n")
        dest.write("};\n")


def cartridge(source):
    call("ca65", "guest/" + source, "-o", "cart.o")
    call("ld65", "-C", "guest/cart.cfg", "cart.o", "-o", "demo.bin")
    array("rom", Path("demo.bin").read_bytes())


def bootrom(cpu, source, flags=()):
    call(cpu + "-as", *flags, "guest/" + source, "-o", "boot.o")
    call(cpu + "-ld", "-T", "guest/boot.ld", "boot.o", "-o", "boot.elf")
    call(cpu + "-objcopy", "-O", "binary", "boot.elf", "demo.bin")
    array("rom", Path("demo.bin").read_bytes())
