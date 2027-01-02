# Historical hardware examples

Each example pairs pinned HDL with a board adapter and a small program.
Choose **Projects → Hardware archive** in the local simulator to try a
board. **Open in simulator** continues the same run in the debugger.
**Demos → Game ROMs** lists the four gaming programs.
The [user guide](https://github.com/circtio/circt-docs/blob/main/docs/public/reference/historical-systems.md)
covers the controls and includes an Altair programming exercise.

| Runner | Program | Visible result |
| --- | --- | --- |
| [atari2600](../../atari2600/README.md) | Orbit Harvest | Steer a skimmer. The TIA detects the catch. |
| [apollo](../../apollo/README.md) | Luminary 099 | Watch time pulses, rope reads and erasable memory writes during startup. |
| [cray1](../../cray1/README.md) | Vector wake | A Cray VI processor doubles and stores 64 elements. |
| [pdp1](../../pdp1/README.md) | Phosphor figures | Change the plot with the PDP-1 test switches. |
| [amiga](../../amiga/README.md) | Copper Cove | Steer a sprite under a skyline colored by the Copper. |
| [i4004](../../i4004/README.md) | Fibonacci on four wires | Follow each carry and 4002 RAM readback. |
| [ym2151](../../ym2151/README.md) | Four operators | Inspect and play 16,384 stereo sample pairs. |
| [pdp11](../../pdp11/README.md) | Rule 90 | Read the cellular automaton from a DL11 terminal. |
| [psx](../../psx/README.md) | Prism | Spin, zoom or freeze a crystal rendered by the GTE and GPU. |
| [hp35](../../hp35/README.md) | The 3–4–5 triangle | A timed key sequence computes a hypotenuse. Try another calculation. |
| [altair8800](../../altair8800/README.md) | Light ribbon | Control the serial pattern or enter an 8080 program on the panel. |
| [snes](../../snes/README.md) | Firefly Grove | Fly through the trees and collect glimmers. |

## Run the installed model

Run these commands from the workspace with the packages initialized. The direct
executable needs Python 3.10+ and Node 22+ or Bun. The demo uses the installed
WebAssembly and works without the upstream Git checkout.

```sh
examples/atari2600/bin/atari2600 demo --png harvest.png
bundle exec circt examples psx demo --input 16 --png still.png
bundle exec circt examples ym2151 demo --wav operators.wav
bundle exec circt examples pdp11 demo --panel rule90.txt
```

The JSON includes clock count, status and probes. Status 0 means the machine is
still live, 1 indicates a checked result, 2 a failed check and 3 a timeout.
With default input and clock budget, `demo` verifies the checkpoints in the
installed provenance record. Use `--cycles N` to select a different budget.
The finite diagnostics stop on completion. `--panel FILE` saves the raw board
buffer at that clock. Each example documents its layout.

Video controllers accept combinations of Left (1), Right (2), Up (4), Down (8),
Action (16), Start (32) and Select (64) where implemented. On Atari, Start
presses Game Reset and Select presses Game Select. Start the SNES example with
`--input 18 --cycles 1570000` to collect a glimmer. The HP-35 takes a key code
plus one. The Altair takes sixteen switches and momentary commands in the upper
bits. See `board.hpp` and `pins.def` in each directory.

## Measure clock rates

From the workspace root with Node 22 or later, run the packaged WebAssembly
models and verify their checkpoints. Each line gives the median board Hz,
the individual trials and the ratio to the playback target. These are direct
execution rates. The full simulator also pays for messaging and display.

```sh
node examples/common/retro/check-timing.mjs
node examples/common/retro/check-timing.mjs --trials 7 atari2600 pdp1
cd packages/circt-web
bun run build:prod
bun run bench:historical
HISTORIC_SPEED=normal HISTORIC_MS=8000 bun run bench:historical atari2600
HISTORIC_VIEW=archive HISTORIC_SPEED=normal bun run bench:historical
```

The Node check accepts `--candidate DIR` and `--reference DIR` for directories
containing `<id>_verilator.wasm`. Comparing a new build to a previous set
checks clocks, signals, panel bytes, inputs and memory at irregular cycle
boundaries. Add `--require-realtime` to exit nonzero on a timing miss.
Wall time varies with the host. The Apollo replica's 50 MHz gate clock is
particularly demanding.

The [clock guide](https://github.com/circtio/circt-docs/blob/main/docs/public/reference/historical-systems.md#compare-board-and-hardware-clocks)
lists the conversion for each machine. The 4004 script is only 1,672 cycles
long. Compare the repeated CPU trials with the first and replay times in
the browser. Atari's `canvasFps` counts distinct frame submissions to the
display, which can exceed a physical monitor's refresh rate. PlayStation
`updatesPerSecond` measures the GP1 display-start commands counted in
[`board.hpp`](../../psx/board.hpp). The guest can switch pages several
times within a refresh. The default view is System. Choose
`HISTORIC_VIEW=archive` to measure the preview worker with a paused
RISC-V project in the background.

For a more detailed comparison, use the native build prerequisites below.
The Atari, Apollo, PDP-1 and Yamaha tests build a separate reference from the
pinned hardware. The Altair test compares the installed worker's processor
module with a second instance stepping one clock at a time. It also accepts
`--reference DIR`.

```sh
python3 spec/examples/atari2600/compare.py
python3 spec/examples/apollo/compare.py
python3 spec/examples/pdp1/compare.py
python3 spec/examples/ym2151/compare.py
node spec/examples/altair8800/compare.mjs
```

## Rebuild an open program

```sh
examples/snes/bin/snes build --rom-only --out tmp/cart
examples/snes/bin/snes demo --rom tmp/cart/snes.bin --png grove.png
```

This path needs no HDL or browser build. The Atari and SNES programs use
`ca65` and `ld65` from cc65. The Amiga and PlayStation use GNU binutils with
the `m68k-linux-gnu-` and `mipsel-linux-gnu-` prefixes respectively.
The 4004 and Altair program builders use Python alone. Their binary outputs
are available for inspection. The four gaming boards accept `--rom FILE`.
Amiga and PlayStation take boot firmware, with no disk or CD loading.
The supplied ROMs are original MIT-licensed programs.

## Check the cartridges in independent emulators

The optional `examples/common/retro/check-cartridge.cpp` test takes the two cartridge programs through
controller and display checks in a second implementation. The test uses the
libretro header and the Linux shared libraries for Stella 7.0 and bsnes-mercury
v094 Accuracy. Supply the paths to local builds in `LIBRETRO_INCLUDE`, `STELLA`
and `BSNES`. The last two must be absolute paths to the corresponding `.so` files.
The simulators themselves have no dependency on either of these emulators.

```sh
mkdir -p tmp
c++ -std=c++17 -I"$LIBRETRO_INCLUDE" examples/common/retro/check-cartridge.cpp "$STELLA" -o tmp/check-atari
tmp/check-atari atari2600 packages/circt-web/assets/processors/atari2600/demo.bin
c++ -std=c++17 -I"$LIBRETRO_INCLUDE" examples/common/retro/check-cartridge.cpp "$BSNES" -o tmp/check-snes
tmp/check-snes snes packages/circt-web/assets/processors/snes/demo.bin
```

Stella checks that Right and Fire move the skimmer and produce a catch.
The SNES test holds Right and B to score, steers back and presses Start.
It compares the reset scene against the MiSTer frame at 1,070,000 clocks.
The reference is the FNV-1a checksum of the red, green and blue components
in raster order, each reduced to five bits and stored in one byte. The
test detects invisible layers even when the controller and score still work.
Both tests assume the default options and timings of the named core versions.

## Build the hardware

Install Verilator 5.048, a C++17 compiler and the guest tools above.
The PDP-11, HP-35, PlayStation and SNES also use GHDL 5.0.1 with synthesis.
For the browser use Emscripten (tested with 3.1.69).
Initialize only the selected board. All changes to upstream HDL take place
in an isolated staging directory. For example, from the workspace root run

```sh
git submodule update --init -- examples/atari2600/reference
examples/atari2600/bin/atari2600 build --out tmp/atari-native
tmp/atari-native/atari2600 --input 2
examples/atari2600/bin/atari2600 check -j 3
```

Use `build --rtl-only --graph` to inspect elaboration, `build --wasm` to build
only WebAssembly, or `--keep` to retain the intermediate files. To reuse a
known Emscripten clang installation across compile units, pass its actual
`clang++` path via `--clang`. Each check compares native and WebAssembly pin
values and panel bytes, resets the browser model and compares the new run,
then checks the expected observations in `board.json`.

### Install a reviewed change

```sh
examples/atari2600/bin/atari2600 check --install
python3 examples/common/retro/bindings.py
python3 examples/common/retro/bindings.py --check
bundle exec rspec spec/examples/historic_spec.rb
cd packages/circt-web
bun run typecheck
bun run build:prod
bun run verify:bundle
bun test test/components/processors/history.test.ts
RHDL_REQUIRE_CHROMIUM=1 RHDL_TEST_DIST_ONLY=1 bun test test/integration/historical.test.ts
```

Install all affected models before generating the bindings. The catalog
in `systems.json` tracks the upstream URL, revision and entry file.
`check --install` requires a clean reference at that revision. It writes the
model to `assets/pkg` and its source, notices, pin directory, structural
view, demo files and provenance to `assets/processors/<id>`. Gallery images
come directly from the default hardware run. The two-level structural view
follows direct connections and samples representative instances in large
arrays. The Verilator model runs the full configured logic.

A browser **Model source** download includes the selected upstream files and
all build inputs. Extract the archive, enter `processor` and run
`python3 rebuild.py ../out --native --wasm --graph`. The build checks its
`SHA256SUMS` before elaboration. Use `--modified` for intentional edits.
The packaged `NOTICE` identifies the upstream revision and licensing. Keep
the corresponding source and notices alongside any redistributed model.
