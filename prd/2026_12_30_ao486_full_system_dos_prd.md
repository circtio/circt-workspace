# AO486 board-level DOS boot

## Status

Completed 2026-12-30 on `feature/ao486-full-system`.

## Context

The existing DOS demo Verilates the ao486 CPU. Its browser worker and native
host provide PC services outside the HDL, and the original system importer
substitutes stubs for key devices. The upstream MiSTer reference also ships
a system top with the CPU, caches, chipset, graphics and device RTL wired
together.

## Goals and non-goals

* Run the pinned system.v with functioning HDL controllers on native
  Verilator and in the browser. Share the clock loop and external interfaces.
* Start at reset, boot the workspace DOS disk by default, type through PS/2,
  and display the real VGA text plane. Retain the CPU-only demo for comparison.
* Send a single Backspace during DOS startup on both boards and all three
  legacy native backends. Respect manual input and allow the original wait.
* Measure comparable cold guest boots including POST. Exclude compilation
  and downloads from the model comparison. Also measure UI navigation time.
* Keep the FPGA-specific MiSTer shell, physical DDR, disk backing store and
  external keyboard outside the DUT. No DOS command emulation, BIOS service
  intercepts, boot snapshots, disk preloading into guest RAM or widget changes.

## Plan and acceptance checks

1. [x] Reproduce the missing board in the current builds. Elaborate system.v
   with firmware-independent RAM primitives and the supplied VHDL peripherals.
   Check that all controller instances are present in the elaborated design.
2. [x] Exercise external memory, storage and PS/2 handshakes with device tests.
   Integrate a batched native runner and check actual BIOS, controller activity,
   VGA output, the final prompt after AUTOEXEC and an interactive VER response.
3. [x] Use the same model in WASM. Exercise the worker and UI, default media,
   reset, legacy selection, input and existing hardware tests.
4. [x] Benchmark through identical guest milestones, compare checkpoints and
   record the toolchain, clock settings, limitations and reproduction commands.
5. [x] Skip the DOS key delay automatically on the full system and the
   legacy CPU paths. Verify one key per reset, manual input priority,
   opt-out and the same DOS command output with and without the key.

Each step begins with a failing check, then adds the implementation, reruns
the check and verifies nearby code paths. A boot passes when the guest
executes VER, prints MS-DOS Version 6.22 and returns to the prompt.

## Risks and mitigations

Vendor RAM semantics, mixed-language elaboration, cache-fill timing, disk
management and keyboard serial timing can separately cause a stall. Expose
read-only observations of the actual pins, assert transfer counts and
compare the two targets at the same cycles. Sample UI snapshots between
bounded batches. Keep the previous CPU-only path available for comparison.

## Verification notes

* Red. The original CPU WebAssembly module lacks system.v disk mounting
  and batched execution, and the import-only SoC flow uses placeholder
  devices. The first direct build stalled on VGA retrace. The initial
  RTC implementation then failed the update-in-progress check.
* Green. The elaborated XML contains all 17 direct board instances.
  Clocked local accumulator initializers are now staged at module scope.
  The hardware checks cover pixel and RTC clock enables, memory timing,
  serial loopback, write protection, sector data and PS/2 translation.
* The default browser demo uses the full board and mounts verified media.
  The production UI passed a cold boot, VER via the display keyboard,
  ECHO CIRCT via Send line, pause, step and reset. A gallery test that
  expected a floppy read in 30 seconds now checks real DDR activity
  during POST. The boot test checks the first read and the DMA and IRQ6
  counters. All 765 web unit tests passed with the workspace fixtures.
  The production suite passed 854 tests, skipped 27 widget tests and had
  no failures. The TypeScript and bundle checks passed. A separate
  two-boot test on the preview used a manual key, then reset and let the
  automatic key fire. Both boots answered VER. The browser fetched each
  ROM and disk only once.
* DOS took 37 BIOS timer ticks to finish checking for keys. Sending Enter
  ended the wait but also submitted an extra line. Backspace on the first
  timer interrupt after CONFIG.SYS produced the same prompt, VER and ECHO
  VGA text, attributes and cursor as waiting. Native Verilator reached the
  final prompt at 18,750,000 clocks with the key and 77,980,000 without it.
  The model saw the key press and release as two IRQ1 acknowledgements.
* The CPU-only web and native runners observe the DOS key poll through
  their existing BIOS adapters. User input cancels the automatic key.
  A reset rearms it. The native CPU path also checks the exact disk digest
  before using the known CONFIG.SYS location.
* The original CPU reset left the old prompt on screen and jumped into
  memory DOS had reused at 7C00. Reloading the boot sector from the
  mounted drive, restoring the BIOS handoff and clearing the text page
  fixed the second boot. A two-boot Verilator run selected the bundled
  disk from the second slot, accepted VER, swapped disks while running,
  reset and accepted VER again. Each boot used one automatic key.
* A separate CPU-only Verilator comparison sampled every 100,000 clocks
  until both post-AUTOEXEC prompt lines appeared. The default took
  7.5 million clocks and the opt-out took 9.4 million. The guest text
  matched at the prompt and after VER and ECHO CIRCT. This check ran
  alongside other tests, so it compares guest clocks only.
* With only `--dos`, the CPU runner previously installed service stubs
  without a reset vector. Selecting a boot disk now loads the firmware
  if needed. Tests cover an explicit BIOS, selection before the first
  clock, mounting during a BIOS run, ROM versus RAM and a short image.
  A headless `-m verilog --dos` command reached the prompt. Regenerating
  the CPU browser's BIOS patches produced the same bytes.
* 165 regular examples and all nine opt-in slow examples passed across
  the CLI, runners and integration suite. Verilator, Arcilator and compiled
  IR booted the disk with the automatic key and ran VER. The IR interpreter
  and JIT ran a short x86 program that read the CONFIG.SYS sector and
  received AX = 0E08h from INT 16h. Each CPU backend waited for manual
  input with the shortcut disabled. The legacy Chromium demo booted with
  the key enabled and disabled.
  A native terminal test ran VER and ECHO READY, then exited on Ctrl+D.
  The native pin tests and a rebuild from the downloadable source
  archive passed. The archive reproduced the WebAssembly binary byte
  for byte. GCC and Clang gave the same guest checkpoints and DOS text.
  A fresh build of the launcher from tracked files passed all eight
  checkpoints and verified the responses to VER and ECHO CIRCT.
* RuboCop reported 231 findings across the changed Ruby files, down from
  238 on the base branch. The new startup key spec had no findings.
* The [12 timed boots](https://github.com/circtio/circt-web/blob/7a77aa188cc221b30e8a8ab24c2bd49f4c9ec6e7/tools/ao486/system/README.md#benchmark)
  ran sequentially. Three-trial medians to the prompt were 122.4 seconds
  native, 153.5 seconds in the production worker and 170.2 seconds from
  local navigation to the visible prompt. With the startup key disabled,
  one control per target took 489.9, 668.9 and 720.1 seconds, respectively.
  All eight fixed guest checkpoints matched between native and the worker.
