# Boot MS-DOS 6.22 on the AO486 board

The full-system runner starts at reset and executes the workspace BIOS on
MiSTer's `rtl/system.v`. The CPU, caches, VGA, floppy controller, DMA, PIC,
PIT, RTC and keyboard controller all run in HDL. The same C++ code drives
the external pins in native Verilator and in the browser's WebAssembly
worker. The two builds share the [board implementation](https://github.com/circtio/circt-web/tree/d723c5e244704d811bcb736c7913b718056c3413/tools/ao486/system).

## Native console

From the workspace root on Linux, install Python 3.9+, GHDL with Verilog
synthesis support, Verilator 5.048, Make and a C++17 compiler. The tested
toolchain uses GHDL 5.0.1 and Clang 19. Use `bundle exec rake deps:verilator`
and follow its PATH instructions. Both the CPU-only runner and the full
board check the compiler and runtime headers. Set `CXX` if needed.

```sh
git submodule update --init packages/circt-web examples/ao486/reference
examples/ao486/bin/ao486-system
```

The first run compiles the board. Later runs reuse the compiled objects.
The terminal shows the VGA text page. At the final `A:\>` prompt, type
`VER` and press Return. Input uses US ASCII lines. Ctrl+D on an empty line
exits. Noninteractive runs stop at the prompt. You can also use
`ruby -Ilib exe/rhdl examples ao486 system` in a configured workspace.
The CLI launches the C++ executable once. Ruby takes no part in the clock loop.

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

For a profile-guided build, install Clang, its compiler-rt profile runtime
and the matching LLVM tools. The first run builds a training binary,
executes 450,000 clocks of the BIOS locally and rebuilds with the profile.
The benchmark starts from reset and excludes both builds and training.
Run the same command again to reuse the cached profile and objects.

```sh
CXX=clang++-19 LLVM_PROFDATA=llvm-profdata-19 examples/ao486/bin/ao486-system --pgo --benchmark
```

## Browser

In the web build pinned here, choose **Demos → Booting MS-DOS** or
open `?runner=ao486&demo=dos`. The page loads both ROMs and the floppy
automatically. Use **Max** and keep the tab visible. The first VGA text
takes time to appear. DDR requests and VGA frames show progress during
POST. The browser uses the same startup key and supports `&startupKey=off`.

The **System** map shows all 17 direct instances of `system.v` and the
external DDR bus. Each count starts at reset. The bars show events in the
last six seconds of running time. Even a single port access between two
screen updates appears in the count. Select a device for its definition
and choose **Explore** to open its live schematic. Unused peripherals
stay idle. The two IDE controllers have no drives attached.

For a like-for-like comparison with native, build and test the production
worker in Chromium. The UI measurement includes display and input handling.

```sh
git submodule update --init packages/circt-visualizer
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

The CPU-only command `examples/ao486/bin/ao486 --dos` loads the firmware
if needed. It also accepts `--bios --dos`. Choose `-m verilog` for Verilator
or `-m circt` for Arcilator. Both run complete batches of clock edges,
memory, disk, keyboard, timer and interrupt handling inside the
[compiled PC host](utilities/runners/pc.hpp). The Ruby launcher supplies
input and reads results between batches. The default IR backend uses its
own native runtime. All three support the startup key and `--no-startup-key`.

Choose **AO486 · CPU only** or open `?runner=ao486_cpu&demo=dos-cpu` in
the browser. The worker compiles the same PC host to WebAssembly. Older
`?runner=ao486&board=cpu&demo=dos` links still work. This model uses BIOS
shortcuts and simulated PC devices. It reaches DOS in fewer guest clocks
than the board running the full power-on tests.

### CPU-only benchmark

The measurements below record the earlier 5.032 build. Use the same
commands with 5.048 to measure the current checkout.

From the workspace root, run the following with the configured bundle.
Append `--arcilator` or `--no-startup-key` to change one setting at a time.

```sh
bundle exec ruby -Ilib examples/ao486/bench/boot.rb > /tmp/ao486-cpu.jsonl
```

The CPU-only runner reached the prompt **4.22× faster** in a
[16-boot comparison](bench/cpu-controls.json). Each row shows four cold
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

To reproduce the controls, keep the same workspace packages and use
the AO486 runner files from
[`e39f2229`](https://github.com/circtio/circt-workspace/tree/e39f222917f512ff0b55631a999ee057f75a24b7)
in a separate checkout for the Ruby loop. Copy `bench/boot.rb` to the
same path there. In each checkout, compare `--public-flat-rw` with the
[generated probe list](utilities/runners/verilator_probes.rb) as the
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
