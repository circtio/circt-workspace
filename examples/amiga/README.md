# Commodore Amiga

## Copper Cove

Steer with Left and Right. The boat is a pair of hardware sprites. Watch the Copper
activity in System, or open Memory at $4000 to inspect the list written by the
68000.

Open `?runner=amiga&demo=cove&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples amiga demo --png cove.png
```

After 1,730,000 board clocks expect three frame wraps, 19 custom-chip writes, 827
Copper grants and boat X = 256. Holding Left from reset moves the boat to 248. Save
the display with `--png cove.png`.

## Hardware and program

PAL Minimig OCS with the FX68K 68000, Agnus, Denise, Paula, both CIAs and the SRAM
bridge. Host RAM and a portable colour table replace FPGA memory. The power-on
delay counts four scanlines. Copper strobes are clocked together. Boots a
bare-metal ROM with no disks or MiSTer host services.

Use the GNU m68k-linux-gnu binutils to assemble `guest/cove.s`. `guest/scene.py`
builds the original bitplanes, sprites and Copper list. The 512 KiB boot image
includes its own reset vectors. The wrapper maps chip RAM and a boot ROM, supplies
four joystick directions and Fire, and samples Denise’s PAL video. The host
keeps a short directional tap asserted until a JOY1DAT read. Fire is sampled
through CIA-A port A. A 256 KiB ROM is mirrored. ADF, HDF and operating-system boot paths are not implemented.

The Open ROM button and the CLI’s `--rom` option accept a 256 or 512 KiB .rom boot
firmware. Reset keeps the local file in the worker. Eject restores the built-in
demo. Loading another runner discards the file.

Use `--panel output.raw` for the hardware output. RGBA8, 320 × 256 in raster order.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. WebAssembly builds also
require Emscripten (tested with 3.1.69).

Build just the program and write `amiga.bin` without the FPGA checkout.

```sh
examples/amiga/bin/amiga build --rom-only --out tmp/amiga
```

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/amiga/reference
examples/amiga/bin/amiga check
```

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/amiga`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[MiSTer-devel/Minimig-AGA_MiSTer at 484b1b904268](https://github.com/MiSTer-devel/Minimig-AGA_MiSTer/tree/484b1b9042684a97decaa1f4caea3f916484e580)

MiSTer Minimig-AGA, based on Minimig by Dennis van Weeren and the FX68K by Jorge
Cwik, GPLv3 or later. Hardware microcode retained.
