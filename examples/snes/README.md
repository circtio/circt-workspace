# Super Nintendo

## Firefly Grove

Guide the firefly with the arrows. Hold B to double the step, collect the golden
glimmers and press Start to reset the score. The counters show PPU writes and the
score in the demo’s work RAM.

Open `?runner=snes&demo=grove&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples snes demo --png grove.png
```

At 1,070,000 clocks expect three frames and a firefly at (60, 104). Holding Right
and B from reset through 1,570,000 clocks reaches X = 96 and collects the first
glimmer. Save a frame with `--png grove.png`.

## Hardware and program

MiSTer’s system includes SCPU, 65C816, PPU, SMP, SPC700, DSP and work RAM
controller. The host provides memory banks and a LoROM cartridge without expansion
chips or save RAM. Displayed at 256×224 NTSC. Audio output is disconnected.

Build `guest/garden.s` with ca65 and ld65 from cc65. `guest/graphics.py` creates
original 4 bpp tiles, backgrounds and sprites. The recipe writes the LoROM checksum
and its complement. Use a headerless ROM-only cartridge in 32 KiB banks. The
wrapper provides work RAM, video RAM, sound RAM and serial controller data. It
bypasses the optional cheat device and does not drive save RAM or cartridge
expansion chips.

The Open ROM button and the CLI’s `--rom` option accept a 32 KiB–4 MiB .sfc LoROM.
Reset keeps the local file in the worker. Eject restores the built-in demo. Loading
another runner discards the file.

Use `--panel output.raw` for the hardware output. RGBA8, 256 × 224 in raster order.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. The VHDL stage uses GHDL
5.0.1 synthesis. WebAssembly builds also require Emscripten (tested with 3.1.69).

Build just the program and write `snes.bin` without the FPGA checkout.

```sh
examples/snes/bin/snes build --rom-only --out tmp/snes
```

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/snes/reference
examples/snes/bin/snes check
```

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/snes`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[MiSTer-devel/SNES_MiSTer at 03fd65267b8f](https://github.com/MiSTer-devel/SNES_MiSTer/tree/03fd65267b8fade7436e4680778dc0ed846985cc)

MiSTer SNES, GPL-3.0. Original cartridge, tiles and sprites.
