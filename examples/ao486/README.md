# Boot MS-DOS 6.22 on the AO486 board

Both [the full system](https://circt.io/simulator/?runner=ao486&demo=dos)
and [the CPU-only demo](https://circt.io/simulator/?runner=ao486_cpu&demo=dos-cpu)
start with the same [editable x86 CPU](raised/ao486.rb). CIRCT lowers
the 54 Ruby classes through FIRRTL. The full board connects the exported
CPU to MiSTer's [`rtl/system.v`](https://github.com/MiSTer-devel/ao486_MiSTer/blob/7429fac61c51356d88a1caed49d079f7ce439479/rtl/system.v)
and its HDL peripherals. The CPU-only runner supplies PC devices on
the host and uses a shorter BIOS path.

```mermaid
flowchart LR
    RTL["MiSTer CPU Verilog + RAM models"] -->|Import| RB["Editable Ruby CPU"]
    RB --> FIR["FIRRTL → HW MLIR"]
    FIR --> SV["SystemVerilog"]
    SV --> Board["MiSTer system.v + HDL peripherals"]
    Board --> Full["Verilator • native or WebAssembly"]
    SV --> V["Verilator"]
    FIR --> AR["Arcilator"]
    FIR --> RU["Rust simulation"]
    V --> PC["CPU-only PC host"]
    AR --> PC
    RU --> PC
```

The full-system runner starts at reset and executes the workspace BIOS.
The CPU, caches, VGA, floppy controller, DMA, PIC, PIT, RTC and keyboard
controller all run in HDL. Native Verilator and the browser's WebAssembly
worker use the same [C++ board implementation](https://github.com/circtio/circt-web/tree/1ecc1b2ee859b6d3d8fe767c8321ac31fc499a43/tools/ao486/system)
to drive the external pins.

## Native console

Use Linux with Ruby and Bundler, Python 3.9 or later, GHDL with Verilog
synthesis support, Verilator 5.048, Make and a C++17 compiler. Set `CXX` to
select a compiler. From the workspace root, initialize the projects
and install the [pinned CIRCT tools](https://github.com/circtio/circt-docs/blob/main/docs/public/installation/dev-environment.md#install-the-pinned-compiler).
The CPU-only runner and the full board check the compiler and its runtime headers.

```sh
git submodule update --init --recursive -- packages examples/ao486/reference
bundle install
bundle exec rake deps:circt deps:verilator
export PATH="$HOME/.local/opt/verilator-5.048/bin:$HOME/.local/bin:$PATH"
export LD_LIBRARY_PATH="$HOME/.local/lib:${LD_LIBRARY_PATH:-}"
bundle exec rake build:circt_host
examples/ao486/bin/ao486-system
```

The first run compiles the board. Later runs can reuse the compiled objects.
The terminal shows the VGA text page. At the final `A:\>` prompt, type
`VER` and press Return. Input uses US ASCII lines. Ctrl+D on an empty line
exits. Noninteractive runs stop at the prompt. You can also use
`bundle exec circt examples ao486 system` in a configured workspace.
The CLI launches the C++ executable once. The executable handles the clock loop.

The board boots [the workspace floppy](software/bin/MSDOS622_SOURCE.txt)
with the original workspace ROMs and 16 MiB of RAM. One Backspace travels
over PS/2 after DOS reads `CONFIG.SYS`. This skips the startup wait without
submitting an empty command. User input takes priority. Pass
`--no-startup-key` to measure the original 37 BIOS ticks. For a bounded
smoke test use `--cycles 10000`. For a cold-boot measurement use

```sh
examples/ao486/bin/ao486-system --benchmark > /tmp/ao486-native.jsonl
```

The benchmark verifies the post-`AUTOEXEC.BAT` prompt, `VER` and
`ECHO CIRCT` and exits nonzero on failure. Its JSON lines include guest
clocks, wall time, throughput and peripheral counts.

To check the same guest against the original MiSTer CPU, follow the
[full-board comparison](https://github.com/circtio/circt-web/blob/main/tools/ao486/system/README.md#run)
or run these commands from the workspace. The two builds have separate
caches. The last command compares all eight milestones and the final
screen, then writes the Ruby CPU trace for the browser benchmark.
Repeat the last command with `--no-startup-key` and a different output
file to check an unassisted boot.

```sh
export BUNDLE_GEMFILE="$PWD/Gemfile" CIRCT_WORKSPACE_ROOT="$PWD"
python3 packages/circt-web/tools/ao486/system/build.py --native --test
python3 packages/circt-web/tools/ao486/system/build.py --native --reference-cpu
python3 packages/circt-web/tools/ao486/system/test/compare_boot.py > /tmp/ao486-native.jsonl
```

The original and Ruby-derived CPUs produced the following matching
results on the full board with Verilator 5.032. With Verilator 5.048,
we repeated the Backspace run on both CPUs and observed the same eight
checkpoints and final VGA screen. [Workspace CI](../../.github/workflows/tests.yml)
runs both startup policies and stores the measurements in the `ao486-board`
artifact as `ao486-boot.jsonl` and `ao486-wait.jsonl`. Counts are cumulative
system clocks at the first 10,000-clock sample showing each result.

| Startup | DOS prompt | After `VER` | After `ECHO CIRCT` |
| --- | ---: | ---: | ---: |
| One Backspace | 18,750,000 | 19,560,000 | 21,650,000 |
| Wait for 37 BIOS ticks | 77,980,000 | 78,800,000 | 80,890,000 |

Each pair agreed on all 15 guest measurements per checkpoint, including
DMA traffic, keyboard interrupts and the VGA checksum. The two startup
modes produced the same three screen checksums despite the different
interrupt counts. These checkpoint comparisons complement the
[clock-by-clock CPU test](../../spec/examples/ao486/import/parity_spec.rb).

For a profile-guided build, install Clang, its compiler-rt profile runtime
and the matching LLVM tools. The first run builds a training binary,
executes 450,000 clocks of the BIOS locally and rebuilds with the profile.
The benchmark starts from reset and excludes both builds and training.
Run the same command again to reuse the cached profile and objects.

```sh
CXX=clang++-19 LLVM_PROFDATA=llvm-profdata-19 examples/ao486/bin/ao486-system --pgo --benchmark
```

## Browser

Choose **Demos → Booting MS-DOS** or
[open the full board](https://circt.io/simulator/?runner=ao486&demo=dos). The page loads both ROMs and the floppy
automatically. Use **Max** and keep the tab visible. The first VGA text
takes time to appear. DDR requests and VGA frames show progress during
POST. The browser uses the same startup key and supports `&startupKey=off`.

The **System** map shows all 17 direct instances of `system.v` and the
external DDR bus. Each count starts at reset. The bars show events in the
last six seconds of running time. Even a single port access between two
screen updates appears in the count. Select a device for its definition
and choose **Explore** to open its live schematic. Unused peripherals
stay idle. The two IDE controllers have no drives attached.

Use the native `--benchmark` output above to compare a matching full-system
worker in Chromium. These commands use the packaged WebAssembly binaries.
Run them from the workspace root with Bun installed. The UI measurement
includes display and input handling.

```sh
export CIRCT_WORKSPACE_ROOT="$PWD"
cd packages/circt-web
bun install --frozen-lockfile
bunx playwright install chromium --only-shell
bun run build:prod
bun run bench:ao486 --compare /tmp/ao486-native.jsonl
bun run bench:ao486 --ui
bun run bench:ao486 --ui --cpu-only
```

## Measured time to the DOS prompt

See the [paired browser runs](https://github.com/circtio/circt-web/blob/d723c5e244704d811bcb736c7913b718056c3413/bench/results/verilator-5-048.md)
for both 5.048 browser builds and the [native release comparison](../../prd/2026_12_30_verilator_5_048_prd.md#measurements)
for CPU time, elapsed time and host variability. The table below records
the earlier board optimization study. Its browser rows use 5.032.
Those runs used the upstream Verilog CPU. Use `--benchmark` to measure
the current board with the raised Ruby CPU.

Each row is the median of three full-board cold boots on a Linux VM
with an Intel Xeon Platinum 8573C. All include the automatic key and
exclude compilation. The visible browser time includes page navigation.

| Full system | Time to prompt | Simulated clocks per second |
| --- | ---: | ---: |
| Native Verilator 5.032 | 132.9 s | 141,044 |
| Native Verilator 5.032 with PGO | 121.4 s | 154,467 |
| Native Verilator 5.048 | 113.5 s | 165,264 |
| Native Verilator 5.048 with PGO | 101.2 s | 185,307 |
| Chromium worker | 170.2 s | 110,141 |
| Chromium with System visible | 192.7 s | 97,719 |

The previous native executable took 130.0 seconds on the same machine.
The fastest build ran the same boot **1.28×** as fast. Each native and
worker run reached the prompt at 18.75 million clocks. The CPU-only
browser demo took 71.1 seconds with its shorter BIOS path. Browser
rates use the running interval, excluding page load.

With `--no-startup-key`, the full board took 77.98 million clocks to
reach the same prompt. One control boot took 410.7 seconds on native
5.048 with PGO and 730.8 seconds in the browser with System visible.
The normal startup key saves 59.23 million system clocks. See the
[timings and hardware counters](https://github.com/circtio/circt-web/blob/d723c5e244704d811bcb736c7913b718056c3413/tools/ao486/system/README.md#benchmark)
and [browser screenshot](https://github.com/circtio/circt-web/blob/d723c5e244704d811bcb736c7913b718056c3413/bench/results/ao486-system.png).

## CPU-only runners

The [CPU-only demo](https://circt.io/simulator/?runner=ao486_cpu&demo=dos-cpu)
runs the same disk with host RAM, interrupt handling, disk access, keyboard
and text display. It patches the guest BIOS at load time for this boot path.
Choose **AO486 · CPU only** in the browser. Older
`?runner=ao486&board=cpu&demo=dos` links still work.

After installing the [native simulators](https://github.com/circtio/circt-docs/blob/main/docs/public/installation/dev-environment.md),
use the following commands from the workspace root. The CPU-only runner
can compile the checked-in Ruby without Python or the MiSTer checkout.

```sh
bundle exec circt examples ao486 --mode verilog --bios --dos
```

Wait for the DOS prompt, then enter `VER`. A successful boot reports
`MS-DOS Version 6.22`. To run a bounded BIOS smoke check without opening
the interactive display, use the default native Rust backend.

```sh
bundle exec circt examples ao486 --bios --headless --cycles 1500
```

A bounded run can finish silently before the guest prints a prompt.

| Mode | CPU simulation |
| --- | --- |
| `--mode ir` (default) | Native Rust compiler, with `--sim jit` or `--sim interpret` available |
| `--mode verilog` | Verilator on the SystemVerilog exported from the Ruby design |
| `--mode circt` | Arcilator on the lowered hardware MLIR |

`examples/ao486/bin/ao486 --dos` also loads the firmware automatically.
Verilator and Arcilator run batches of clock edges, memory, disk, keyboard,
timer and interrupt handling inside the [compiled PC host](utilities/runners/pc.hpp).
Ruby supplies input and reads results between batches. The CPU-only browser
worker uses the same PC host compiled to WebAssembly. The default IR
backend has its own native runtime. All three support `--no-startup-key`.

### CPU-only benchmark

The measurements below record the earlier 5.032 build. Use the same
commands with 5.048 to measure the current checkout.

From the workspace root, run the following with the configured bundle.
Append `--arcilator` or `--no-startup-key` to change one setting at a time.

```sh
bundle exec ruby -Ilib examples/ao486/bench/boot.rb > /tmp/ao486-cpu.jsonl
```

The [original 16-boot comparison](bench/cpu-controls.json) measured a
**4.22×** speedup to the DOS prompt. It used the earlier normalized
Verilog CPU for all four builds. Each row shows four cold
boots on the same vCPU with Verilator 5.032, Clang 19.1.7 and Ruby 3.3.8.
The screen was sampled every 10,000 clocks. Times exclude compilation,
media loading and reset. Each build ran once in each position in a round.

| PC host | Verilator signal access | Median to prompt | Range | Median rate |
| --- | --- | ---: | ---: | ---: |
| Ruby clock loop | All signals | 191.6 s | 177.7–226.1 s | 38.5 kHz |
| C++ batch | All signals | 125.1 s | 115.7–133.4 s | 58.9 kHz |
| Ruby clock loop | Selected probes | 101.1 s | 91.1–108.9 s | 72.8 kHz |
| C++ batch | Selected probes | 45.5 s | 43.8–48.9 s | 161.9 kHz |

Using median prompt times, moving the clock loop and PC devices into
C++ gave **1.53×** with the old signal settings. Limiting Verilator
to the probes the host uses gave another **2.75×** with C++ batching.
With the selected probes in both builds, batching alone gave **2.22×**.
The earlier [three paired trials](bench/cpu-boot.json) measured **4.21×**
for the two changes together.

Every run reached the prompt at 7.36 million clocks, finished `VER` at
7.97 million and finished `ECHO CIRCT` at 8.55 million. The program
counter and display hash matched at all six checkpoints.

To reproduce the controls, use the same workspace dependencies with
[`e39f2229`](https://github.com/circtio/circt-workspace/tree/e39f222917f512ff0b55631a999ee057f75a24b7)
for the Ruby loop and [`a238d534`](https://github.com/circtio/circt-workspace/tree/a238d534c01a595f369d2ae671627a8f9d228302)
for C++ batching. Use the same `bench/boot.rb` in both checkouts.
In each checkout, compare `--public-flat-rw` with the
[generated probe list](https://github.com/circtio/circt-workspace/blob/a238d534c01a595f369d2ae671627a8f9d228302/examples/ao486/utilities/runners/verilator_probes.rb) as the
only change to Verilator input. The Ruby control needs the new probe
generator for that second build. All four builds used identical
normalized Verilog.

The native CPU runner recognizes the bundled image by its contents. A copy
selected with `--dos-disk1 FILE` gets the same shortcut. Other images keep
their own startup behavior. A reset boots the selected disk again and
allows one new Backspace. Pressing a key before the shortcut cancels it
for that boot.

To check keyboard delivery across the CPU backends in a configured
workspace, run the following from the workspace root. The optional slow
tests also boot DOS and execute `VER` on Verilator, Arcilator and compiled
IR. The interpreter and JIT run a short program that reads the CONFIG.SYS
sector and checks the BIOS key code.

```sh
bundle exec rspec spec/examples/ao486/integration/startup_key_spec.rb
INCLUDE_SLOW_TESTS=1 bundle exec rspec spec/examples/ao486/integration/hdl_runtime_spec.rb \
  spec/examples/ao486/integration/verilator_runner_boot_smoke_spec.rb
```

## Edit or regenerate the CPU

The [source report](raised/import_report.json) records the original
definition and its source locations for each emitted component. The
[registered multiplier](raised/simple_mult.rb) preserves width parameters.
Of the nine classes with source parameters, only the multiplier accepts
new widths. Eight retain a fixed configuration. Look up `fixed_reason`
in the report to find the source expression that limited reuse.
The project targets synthesizable two-state behavior. The report lists
registers without initial values under `startup_unknown`. For example,
the multiplier captures its inputs on the first rising edge. Its output
is unknown until the second. The [arithmetic tests](../../spec/examples/ao486/import/editable_arithmetic_spec.rb)
check that startup window in the original RTL and compare every valid product.

The multiplier defaults to the CPU's 33-bit inputs and 66-bit output.
The upstream declaration defaults to 1, 1 and 2 bits, recorded under
`declared_defaults`. Try a smaller instance from the workspace with
`bundle exec ruby`. This example runs in the Ruby interpreter.

```ruby
require 'circt/dsl'
require File.expand_path('examples/ao486/raised/simple_mult')

mult = SimpleMult.new('product', widtha: 3, widthb: 5, widthp: 8)
mult.set_input(:a, 0b110) # -2 as a three-bit signed input
mult.set_input(:b, 7)
[0, 1, 0, 1].each do |level|
  mult.set_input(:clk, level)
  mult.propagate
end
puts mult.get_output(:out).to_s(16) # f2, or -14 in eight bits
```

To test a change on the CPU or the full native board, edit the Ruby files
directly or copy `examples/ao486/raised` and set `AO486_RUBY_DIR` to the
absolute path of the copy. Keep
`import_report.json` alongside the components. The runtime hashes the
report and each Ruby module it lists, so edits to nested components
invalidate compiled models.
[The whole-CPU edit test](../../spec/examples/ao486/import/roundtrip_spec.rb)
changes the multiplier in a temporary package and checks the changed
value stored by a guest `IMUL` instruction.

To regenerate from [MiSTer's pinned ao486 source](https://github.com/MiSTer-devel/ao486_MiSTer/tree/7429fac61c51356d88a1caed49d079f7ce439479),
initialize the reference submodule and install `pyslang` for the source
reader. Staging also needs the system `patch` command.

```sh
git submodule update --init examples/ao486/reference
python3 -m venv .venv
.venv/bin/python -m pip install pyslang==10.0.0
export CIRCT_SLANG_PYTHON="$PWD/.venv/bin/python"
bundle exec circt examples ao486 import --out tmp/ao486 --workspace tmp/ao486-rtl
diff -ru examples/ao486/raised tmp/ao486
```

Review the diff before replacing any local edits. Regeneration reuses the
previous report to identify generated Ruby files. It refuses to overwrite
unrelated files or follow symlinks at its destinations. The retained
workspace contains the staged Verilog translation unit used for source import.
The importer reads the Quartus project, adds the two shared RAM models
and applies [the observer](patches/observe.patch) and
[RAM control defaults](patches/ram_defaults.patch) to staged copies.
The original checkout is untouched. The report includes source and staged
SHA-256 hashes. Each line-map pair gives the first staged and original
line of a consecutive run. A null original line marks inserted text.

## Check behavior against the RTL

```sh
bundle exec circt examples ao486 parity
bundle exec circt examples ao486 verify
```

The parity command compiles the staged RTL independently in Verilator.
It assembles guest programs with `llvm-mc` and `llvm-objcopy`, replays
the bus inputs on the source-raised CPU, and compares every output at
both clock levels after the first reset edge. The checks include signed
and unsigned multiplication, memory writes, instruction fetches and
writeback. Verification also regenerates the package in a temporary
directory and checks the import paths.

For per-module comparisons, install Icarus Verilog and run the following.
These tests exercise the 47 upstream CPU definitions and all configurations
of the two memory models. The full import suite includes a
[three-backend comparison](../../spec/examples/ao486/import/cpu_parity_verilator_runtime_spec.rb).
It compiles each backend once, reloads each guest for every check, and compares
fetches, instruction retirement, final memory and register values on Rust,
Verilator and Arcilator.

```sh
INCLUDE_SLOW_TESTS=1 RHDL_FAIL_ON_PENDING=1 bundle exec rspec spec/examples/ao486/import
```

## Board import boundary

`examples ao486 system` runs the mixed-language board with the CPU
exported from Ruby. Its [board build](https://github.com/circtio/circt-web/tree/main/tools/ao486/system)
uses GHDL for VHDL and Verilator for the assembled system.

To build a separate native baseline with the original MiSTer CPU, run
this command from the workspace root. The `examples/ao486/bin/ao486-system` launcher
also accepts `--reference-cpu`. Browser builds always use the Ruby CPU.

```sh
python3 packages/circt-web/tools/ao486/system/build.py --workspace "$PWD" --native --reference-cpu
```

The separate `examples ao486 import --top system` command attempts to
translate the whole board to Ruby. It requires explicit `--model NAME=FILE`
bindings for `dpram`, `dpram_difclk` and `gh_uart_16550`. Even with
those bindings, the strict Moore importer currently rejects signals
used before their declaration in `soc/dma.v`. The DOS boot and CPU parity
checks cover the configurations above. They do not establish equivalence
for an all-Ruby translation of `system.v`.

See [LICENSE.rtl](LICENSE.rtl) for the upstream RTL notices.
