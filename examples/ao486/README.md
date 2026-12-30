# Boot MS-DOS 6.22 on the AO486 board

The full-system runner starts at reset and executes the workspace BIOS on
MiSTer's `rtl/system.v`. The CPU, caches, VGA, floppy controller, DMA, PIC,
PIT, RTC and keyboard controller all run in HDL. The same C++ code drives
the external pins in native Verilator and in the browser's WebAssembly
worker. The two builds share the [board implementation](https://github.com/circtio/circt-web/tree/d33c8926762721ce3856e005acd3e4d992afabba/tools/ao486/system).

## Native console

From the workspace root on Linux, install Python 3.9+, GHDL with Verilog
synthesis support, Verilator, Make and a C++17 compiler. The tested versions
are GHDL 5.0.1, Verilator 5.032 and 5.048, and Clang 19. Set `CXX` if needed.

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
```

## Measured time to the DOS prompt

On the test VM, the visible browser boot took **2 minutes 50 seconds**
with the automatic key and **12 minutes** with the full wait. Native
Verilator took **2 minutes 2 seconds** and **8 minutes 10 seconds**,
respectively. These compare the median of three default cold boots
with one full-wait control per target. See the
[timings and hardware counters](https://github.com/circtio/circt-web/blob/d33c8926762721ce3856e005acd3e4d992afabba/tools/ao486/system/README.md#benchmark)
and [browser screenshot](https://github.com/circtio/circt-web/blob/d33c8926762721ce3856e005acd3e4d992afabba/bench/results/ao486-system.png).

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

From the workspace root, run the following with the configured bundle.
Append `--arcilator` or `--no-startup-key` to change one setting at a time.

```sh
bundle exec ruby -Ilib examples/ao486/bench/boot.rb > /tmp/ao486-cpu.jsonl
```

On one pinned vCPU, three paired cold boots with Verilator 5.032 gave
these [timings and guest checksums](bench/cpu-boot.json). The older
runner used Ruby for every edge. The new runner batches the PC host and
retains only the Verilator probes needed by the runner. Both sampled the
screen every 10,000 clocks, excluding compilation, media loading and reset.

| CPU-only implementation | Median to prompt | Range | Clocks per second |
| --- | ---: | ---: | ---: |
| Ruby clock loop | 184.8 s | 175.0–215.9 s | 39,824 |
| Native batch | 43.9 s | 42.4–49.1 s | 167,747 |

That is **4.21×** the throughput. The guest reached the prompt at 7.36
million clocks, finished `VER` at 7.97 million and finished `ECHO CIRCT`
at 8.55 million in every run. The PC and display hash matched at all six
checkpoints. The benchmark measures both changes together. For a comparison
on the older revision, copy the benchmark script into the same path in
[`e39f2229`](https://github.com/circtio/circt-workspace/tree/e39f222917f512ff0b55631a999ee057f75a24b7)
and run it in a separate checkout with the same toolchain.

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
