# Boot MS-DOS 6.22 on the AO486 board

The full-system runner starts at reset and executes the workspace BIOS on
MiSTer's `rtl/system.v`. The CPU, caches, VGA, floppy controller, DMA, PIC,
PIT, RTC and keyboard controller all run in HDL. The same C++ code drives
the external pins in native Verilator and in the browser's WebAssembly
worker. The two builds share the [board implementation](https://github.com/circtio/circt-web/tree/7a77aa188cc221b30e8a8ab24c2bd49f4c9ec6e7/tools/ao486/system).

## Native console

From the workspace root on Linux, install Python 3.9+, GHDL with Verilog
synthesis support, Verilator, Make and a C++17 compiler. The tested versions
are GHDL 5.0.1, Verilator 5.032 and Clang 19. Set `CXX` if needed.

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

## Browser

In the web build pinned here, choose **Demos → Booting MS-DOS** or
open `?runner=ao486&demo=dos`. The page loads both ROMs and the floppy
automatically. Use **Max** and keep the tab visible. The first VGA text
takes time to appear. DDR requests and VGA frames show progress during
POST. The browser uses the same startup key and supports `&startupKey=off`.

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
[timings and hardware counters](https://github.com/circtio/circt-web/blob/7a77aa188cc221b30e8a8ab24c2bd49f4c9ec6e7/tools/ao486/system/README.md#benchmark)
and [browser screenshot](https://github.com/circtio/circt-web/blob/7a77aa188cc221b30e8a8ab24c2bd49f4c9ec6e7/bench/results/ao486-system.png).

## Other runners

The CPU-only command `examples/ao486/bin/ao486 --dos` loads the firmware
if needed. It also accepts `--bios --dos`. The CPU runners keep their
import, parity and host peripheral implementations. Verilator,
Arcilator and IR use the same automatic startup key for the bundled disk.
They accept `--no-startup-key` as well. In the browser, append `&board=cpu`
for the CPU-only comparison. The two hardware configurations have different
timing and boot paths. Compare like configurations when measuring speed.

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
