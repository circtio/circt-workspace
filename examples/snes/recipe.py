# SPDX-License-Identifier: MIT
from pathlib import Path
import re
import runpy
from struct import pack

from hardware import ref, vhdl, call, array, replace

CPU = "P65816_pkg AddrGen BCDAdder AddSubBCD ALU MCode P65C816"
SOUND = "SPC700_pkg AddrGen AddSub BCDAdj ALU MCode MulDiv SPC700"
BOARD = "CPU SWRAM PPU_PKG PPU SMP CEGen DSP_PKG DSP SNES"
FILES = ["smpsim/dpram.vhd"] + [
    "rtl/" + folder + unit + ".vhd"
    for folder, group in (("65C816/", CPU), ("SPC700/", SOUND), ("", BOARD))
    for unit in group.split()
]
EXTRA = ["memory.vhd"]
GUEST = ["garden.s", "cart.cfg", "graphics.py"]


def assemble():
    runpy.run_path("guest/graphics.py")
    call("ca65", "guest/garden.s", "-o", "cart.o")
    call("ld65", "-C", "guest/cart.cfg", "cart.o", "-o", "demo.bin")
    rom = bytearray(Path("demo.bin").read_bytes())
    # The sum includes the checksum and its complement. The two dummy
    # words in the header already contribute the correct combined 510.
    checksum = sum(rom) & 65535
    rom[0x7fdc:0x7fe0] = pack("<HH", checksum ^ 65535, checksum)
    if len(rom) != 65536 or (sum(rom) & 65535) != checksum:
        raise ValueError("Unexpected LoROM header")
    Path("demo.bin").write_bytes(rom)
    array("rom", rom)


def prepare():
    # There is no intervening cartridge accessory. Feed the normal CPU bus
    # through directly in place of the optional SystemVerilog codes module.
    top = ref / "rtl/SNES.vhd"
    text = top.read_text()
    replace(top, text[text.index("GAMEGENIE :"):text.index("GENIE_DI <=")],
            "GENIE <= '0'; GENIE_DO <= (others => '0'); GG_AVAILABLE <= '0';\n\t")
    # Cover unknown std_logic values in four-way case statements.
    replace(ref / "rtl/CPU.vhd", 'when "11" => IRQ_TIME := H_TIME and V_TIME;',
            'when "11" => IRQ_TIME := H_TIME and V_TIME;\n\t\t\t\twhen others => IRQ_TIME := \'0\';')
    # Separate the independent left/right selectors for DSP echo memory.
    dsp = ref / "rtl/DSP.vhd"
    replace(dsp, "variable LR:", "variable LR, output_side:")
    text = dsp.read_text()
    left, right = text.index("LR := 0;"), text.index("when RS_SMP =>", text.index("LR := 0;"))
    replace(dsp, text[left:right], text[left:right].replace("LR", "output_side"))
    # Prefix instance names so generated wires such as cpu_do do not
    # collide with the VHDL signal of the same name.
    for unit in ("SNES", "SMP", "PPU"):
        file = ref / "rtl" / (unit + ".vhd")
        file.write_text(re.sub(r"(?im)^(\s*)(\w+)(\s*:\s*entity work\.)", r"\1u_\2\3", file.read_text()))
    net = vhdl(["memory.vhd", *(ref / file for file in FILES)], "SNES")
    return ["--language", "1364-2005", "-Wno-WIDTH", "-Wno-CASEINCOMPLETE",
            "-Wno-COMBDLY", "-Wno-UNOPTFLAT", net]
