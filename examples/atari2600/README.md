# Atari 2600

## Orbit Harvest

Use Left and Right to steer and Fire to pull the falling spark down faster. A catch
increments the score through the TIA collision latch. The three counters in the
panel tap locations $80–$82 in the demo’s RAM.

Open `?runner=atari2600&demo=harvest&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples atari2600 demo --png harvest.png
```

After 240,000 clocks expect three vertical syncs, ship X = 78 and spark Y = 70. A
brief Right tap moves the ship two pixels. Check the raster with `--png
harvest.png`.

## Hardware and program

A 6502, TIA, PIA and 128 bytes of RAM drive an NTSC raster. The host maps the
cartridge and samples the TIA palette output. It exposes one joystick and
the game switches. Paddles, additional RAM and TV overscan are omitted.

The program in `guest/harvest.s` fills 4 KiB at $F000. Rebuild it with ca65 and
ld65 from cc65. A 2 KiB image is mirrored. The display crops 160 × 192 visible
pixels and stretches them to 4:3. Counters specific to Orbit Harvest need not be
meaningful with another cartridge.

Use Open ROM or the CLI’s `--rom` option with a .bin or .a26 cartridge.
The mapper is inferred from the image size. A 2 or 4 KiB file is flat. For
8 KiB the F8 bank switches are at $1FF8–$1FF9, for 16 KiB the F6 switches
are at $1FF6–$1FF9, and for 32 KiB the F4 switches are at $1FF4–$1FFB.
Other schemes of the same size may fail. The last bank appears at power-on.
Memory shows the active 4 KiB window. Watch `bank` for the zero-based index.

For local cartridges use arrows, Z or Space for Fire, S for Game Select and
Enter for the console's Game Reset switch. The switch bits are 16 for Fire,
32 for Game Reset and 64 for Game Select. The simulator's Reset button reboots
the board and keeps the file. Eject restores the built-in demo. Loading another
runner discards the file.

Use `--panel output.raw` for the hardware output. RGBA8, 160 × 192 in raster order.

## Clocking

The FPGA design uses four board clocks per 6502 cycle and three TIA colour
clocks in that interval. Real time requires about 4,772,727 board clocks per
second. Orbit Harvest raises VSYNC every 260 lines after startup, or 79,008
board clocks. Other cartridges control their own frame length.

Reset and release use full event scheduling. After release the board can run
all four Verilator register groups directly on each rising edge. The mapper
still services every cartridge request before that edge. While the CPU holds
the bus between active phases, the adapter checks for flag and stall changes
before recomputing the CPU and bus outputs. TIA timing continues on every tick.

This schedule depends on the exact register layout and evaluation order.
The recipe checks both the RTL and the generated C++ sources and headers.
Any mismatch or a Verilator version other than 5.048 selects ordinary
`eval()` on both edges. WebAssembly builds use link-time optimization so
Clang can specialize the register logic on clocks with no CPU transaction.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. WebAssembly builds also
require Emscripten (tested with 3.1.69).

Build just the program and write `atari2600.bin` without the FPGA checkout.

```sh
examples/atari2600/bin/atari2600 build --rom-only --out tmp/atari2600
```

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/atari2600/reference
examples/atari2600/bin/atari2600 check
```

Run `python3 spec/examples/atari2600/compare.py` to compare every clock with
full event scheduling and a separately compiled copy of the original RTL.
The test covers randomized cartridge contents, all supported banks, joystick
changes, collisions, WSYNC stalls and counter rollover. It requires the
reviewed Verilator output so a fallback build cannot silently pass the test.

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/atari2600`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[rejunity/tiny-atari-2600 at 4682d2f60b97](https://github.com/rejunity/tiny-atari-2600/tree/4682d2f60b97fdd8346e5ace65ea7b1bf481d7a5)

tiny-atari-2600 by Renaldas Zioma. The CPU and ALU are by Arlet Ottens. See the
retained file headers.
