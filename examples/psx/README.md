# Sony PlayStation

## Prism

Steer with Left and Right, zoom with Up and Down, press Cross to freeze or resume
rotation and Start to restore the original view. Watch GTE commands and GP0 writes
while the GPU builds the next view.

Open `?runner=psx&demo=prism&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples psx demo --png prism.png
```

At 100,000 CPU clocks the display has flipped twice. Expect 96 geometry commands
and 380 GP0 writes. The first Cross press keeps the same crystal orientation on the
second frame. Save the panel with `--png prism.png`.

## Hardware and program

MiSTer’s PSX top runs the R3000, COP2, GPU and controller interface. Host memory
supplies uncached boot ROM, main RAM and VRAM. The panel follows the 320×240,
15-bit view at each display start. CD, memory cards, BIOS services and audio
playback are outside this demo.

GNU mipsel-linux-gnu binutils assemble `guest/prism.s` at $BFC00000. The boot image
projects and shades 24 faces per frame, sends triangles to the GPU and reads a
digital controller through SIO. The host services the uncached CPU path and the
GPU’s VRAM port. Video comes from VRAM at the GP1 display origin. Programs needing
CD media, cached line fills, general DMA or BIOS services require more host
support.

The Open ROM button and the CLI’s `--rom` option accept a 512 KiB .rom boot image.
Reset keeps the local file in the worker. Eject restores the built-in demo. Loading
another runner discards the file.

Use `--panel output.raw` for the hardware output. RGBA8, 320 × 240 decoded from
15-bit VRAM.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. The VHDL stage uses GHDL
5.0.1 synthesis. WebAssembly builds also require Emscripten (tested with 3.1.69).

Build just the program and write `psx.bin` without the FPGA checkout.

```sh
examples/psx/bin/psx build --rom-only --out tmp/psx
```

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/psx/reference
examples/psx/bin/psx check
```

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/psx`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[MiSTer-devel/PSX_MiSTer at 63e2dd67b952](https://github.com/MiSTer-devel/PSX_MiSTer/tree/63e2dd67b9524312af0c26c0ea8280f1ec010e96)

MiSTer PSX, GPL-2.0.
