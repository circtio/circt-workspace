# SPDX-License-Identifier: MIT
import runpy
from hardware import ref, replace, bootrom

CHIPS = """amiga_clk minimig minimig_bankmapper minimig_m68k_bridge minimig_sram_bridge
minimig_syscontrol cart gary gayle ide userio cdtv_bridge cdtv_nvram
agnus agnus_audiodma agnus_beamcounter agnus_bitplanedma agnus_blitter agnus_blitter_adrgen
agnus_blitter_barrelshifter agnus_blitter_fill agnus_blitter_minterm agnus_copper agnus_diskdma
agnus_refresh agnus_spritedma cia_int cia_timera cia_timerb cia_timerd ciaa ciab
denise denise_bitplane_shifter denise_bitplanes denise_collision denise_colortable
denise_hamgenerator denise_playfields denise_spritepriority denise_sprites denise_sprites_shifter
paula paula_audio paula_audio_channel paula_audio_mixer paula_audio_volume paula_floppy
paula_floppy_fifo paula_intcontroller paula_uart
A2065/a2065 A2065/a2065_ddr3_mailbox A2065/a2065_ddram A2065/a2065_ddram_arbiter A2065/a2065_regfile
MiSTerFloppyFifo MiSTerFloppyPLL MiSTerFloppyRAWIO MiSTerFloppySHUGART
MiSTerFloppyVirtualFluxDrive MiSTerFloppyi2c"""
SV = """fx68k/fx68k fx68k/fx68kAlu fx68k/uaddrPla sim/system/sim_lib/dpram
fpga-toccata/toccata fpga-toccata/toccata_capture fpga-toccata/toccata_fifo
fpga-toccata/toccata_playback fpga-toccata/toccata_volume"""
RTL = ["rtl/" + x + ".v" for x in CHIPS.split()] + ["rtl/" + x + ".sv" for x in SV.split()]
FILES = [*RTL, "rtl/fx68k/microrom.mem", "rtl/fx68k/nanorom.mem", "rtl/fx68k/fx68k.txt"]
LICENSE = None  # GPL in COPYING and the retained headers
GUEST = ["cove.s", "scene.py", "boot.ld"]
EXTRA = ["harbour.sv"]


def assemble():
    runpy.run_path("guest/scene.py")
    bootrom("m68k-linux-gnu", "cove.s", ["-m68000", "--register-prefix-optional"])


def prepare():
    # Do not spend four PAL frames holding the external power-on reset.
    # Drive the same counter once per scanline instead of once per frame.
    replace(ref / "rtl/minimig.v", ".cnt(sof)", ".cnt(AGNUS1.hpos == 9'd8)")
    # These clocked Copper strobes must all observe their pre-edge values.
    # Blocking writes race the instruction pointer reload in Verilator.
    for signal in ("copjmp1", "copjmp2", "strobe1", "strobe2", "strobe"):
        replace(ref / "rtl/agnus_copper.v", signal + " = ", signal + " <= ")
    # Keep the original processor control stores available without a WASM filesystem.
    cpu = ref / "rtl/fx68k"
    for store, register in [("microrom", "uRam"), ("nanorom", "nRam")]:
        words = (cpu / (store + ".mem")).read_text().split()
        include = "\n".join(f"{register}[{i}] = {len(v)}'b{v};" for i, v in enumerate(words))
        replace(cpu / "fx68k.sv", f'$readmemb("{store}.mem", {register});', include)
    return ["--no-assert-case", "-Wno-PINMISSING", "-Wno-WIDTH", "-Wno-TIMESCALEMOD", "-Wno-BLKANDNBLK",
            "-Wno-UNOPTFLAT", "-Wno-IMPLICIT", "-Wno-PROCASSWIRE", "-Ireference/rtl",
            "harbour.sv", *(ref / f for f in RTL)]
