# AO486 board-level DOS boot

## Status

In progress, 2026-12-30. Work stays on feature/ao486-full-system.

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
4. [ ] Benchmark through identical guest milestones, compare checkpoints and
   record the toolchain, clock settings, limitations and reproduction commands.
5. [ ] Skip the DOS key delay automatically on the full system and the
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
