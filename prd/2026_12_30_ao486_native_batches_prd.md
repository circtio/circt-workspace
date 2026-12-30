# AO486 CPU batches and full-board throughput

## Status

Completed on 2026-12-30. Follow-up to the [CPU DOS boot](2026_03_09_ao486_cpu_top_dos_runner_prd.md)
and [full board](2026_12_30_ao486_full_system_dos_prd.md) work.

## Context

The CPU-only Verilator and Arcilator runners use a Ruby loop to handle both
edges, memory, and PC devices. A 12,000-clock keyboard and disk test crosses
the native boundary 26,942 times on each backend. The 6502 runner already
executes a batch per call. The CPU-only web adapter has a similar loop in
JavaScript. The separate full board runs in compiled code but its complete
BIOS startup and peripherals require many more clocks.

## Goals and non-goals

* Give the CPU-only HDL runners the standard native batch interface. Retain
  the signal API, disks, display, keyboard, host timing and guest behavior.
* Use the same compiled PC in the CPU-only browser worker. Keep full-system
  HDL as the default for the DOS demo.
* Increase full-board simulation throughput without changing the hardware
  boundary, clock frequencies, reset, firmware, media or startup policy.
* Offer both AO486 models in the web runner picker. Make all the devices in
  system.v visible during a run, including devices that DOS leaves idle.
* Keep the IR engines and the dedicated parity harnesses in their existing roles.

## Phases and exit criteria

1. [x] Capture the failing native call count and a baseline guest run. Move
   both edges and host devices into one shared compiled runner. Check that
   a single call through the ABI matches split execution including input,
   disk, PC history and interrupts. Run the native integration suite.
2. [x] Demonstrate the missing batch entry point in the CPU-only web model.
   Exercise the compiled implementation from the worker, verify keyboard
   timing, boot progress, reset, read-only media and a working guest shell.
3. [x] Measure the original full board. Evaluate optimized native builds,
   keep only reproducible improvements and reject any guest checkpoint
   difference. Test the selected build and its cache.
4. [x] Show the missing devices with a test against the generated hierarchy.
   Count hardware events in the compiled loop. Sample the counters in the
   existing worker snapshots. Verify all 17 instances and external memory,
   selection, links, pause, reset and live activity during a DOS boot.
5. [x] Repeat cold boots with identical media and sampling, verify command
   output, record methodology, results and tradeoffs. Check CLI and web
   workflows, pin the web revision and leave the branches available for review.

## Acceptance criteria

A normal CPU-only batch must not call back into a host language on each
clock. Both models must run from reset to the post-AUTOEXEC prompt and
execute VER and ECHO CIRCT. Preserve startup key opt-out and user priority.
Compare unchanged guest state at fixed checkpoints before and after tuning
each model separately. Report simulated clocks per wall second and actual
wall time, with compilation outside timed runs.
The System view must catch transfers that occur between UI updates without
recording a waveform. A quiet device remains quiet. Every selectable device
must lead to its hardware in the schematic. Existing DOS links still boot.

## Risks and mitigations

Keep one authoritative host per HDL backend pair. Test raw and mapped
memory, byte enables, IRQ acknowledgement timing and the first beat of a
cache-line fill. Exercise warm reset and custom media. Invalidate native
objects when any compiled header or optimization option changes. Interleave
timings on the same vCPU and report variability when the VM is busy.
Use actual bus strobes and device selects, with wrap-safe cumulative counts.
Keep the simpler CPU-only map and check both narrow and wide viewports.

## Validation record

* The clock-crossing regression counted 26,942 calls in the original
  12,000-cycle DOS keyboard and disk test and one in both new runners.
  Split runs match a complete batch, including RAM, interrupt handling
  and disk history. Native serial output preserves NUL and FFh bytes.
* The [CPU-only trial data](../examples/ao486/bench/cpu-boot.json)
  records six cold boots. Verilator 5.032 improved from 39,824 to 167,747
  clocks per second at the prompt. Each screen hash and sampled PC agreed.
  The change combines the compiled PC loop and selective Verilator probes.
* The [four-way comparison](../examples/ao486/bench/cpu-controls.json)
  kept the compiler, imported Verilog, benchmark and vCPU fixed. Each
  build took every run position once. All 16 boots matched at all six
  checkpoints. The median fell from 191.6 to 125.1 seconds by batching
  alone with the old Verilator settings, then to 45.5 seconds by limiting
  probe visibility. The Ruby loop took 101.1 seconds with those same
  probes. The combined improvement in median boot time was 4.22×.
* Three full boots apiece with five native builds and the web worker
  matched all eight fixed hardware checkpoints, including `VER` and
  `ECHO CIRCT`. Median prompt time fell from 130.0 seconds for the
  previous build to 101.2 with Verilator 5.048 and Clang profile-guided
  optimization. The same-version gains from profiling were 1.10× on
  5.032 and 1.12× on 5.048. Compilation and training are outside the
  timing window. The worker took 170.2 seconds. The visible full system
  took 192.7 seconds from navigation and the CPU-only demo took 71.1.
* The full-board demo showed 15 active devices by the DOS prompt on
  all three runs. The BIOS accessed both serial ports and both IDE
  controllers. Joystick, sound and MIDI remained idle during this boot.
* With the automatic key disabled, the full board took 410.7 seconds
  native with PGO, 646.0 in the worker and 730.8 in the visible app.
  The CPU-only UI took 85.6 seconds. The full-board worker again matched
  all eight native checkpoints. The final prompt and command responses
  matched the VGA checksums from the automatic runs.
* A synthetic reset ROM reads all 14 controller groups in one worker
  batch. A four-byte VGA load originally produced eight events because
  the cache holds the read line high for two clocks per byte. Sampling
  the controller's accepted reads produces four. Interrupt counts use
  the controller selection and IRQ bits so a guest can remap its PIC.
* The System gallery test exercises the full board and CPU-only links.
  Both models boot with their bundled read-only disk. The browser test
  checks the VGA console, PS/2 keyboard, DMA, interrupt and sector counts,
  single-step, reset and schematic navigation.
* In the production build, all 18 map buttons opened the correct
  schematics and returned with the paused clock and totals unchanged.
  Checked layouts from 320 to 1440 pixels wide. The WebAssembly modules
  before and after instrumentation matched PC and VGA checksums at
  17 checkpoints through the first four million clocks.
* Three more pairs compared the two WebAssembly modules through the
  prompt and both DOS commands. PC and VGA checksums agreed at all
  93 samples per pair. The change in time inside the compiled model
  ranged from −1.7% to +2.4% at the prompt. The
  [recorded measurements](https://github.com/circtio/circt-web/blob/24c9c0c367103b140a5fc8340deaa7f5a5186f74/bench/results/ao486-system-activity.json)
  include event totals and a separate visible UI trial for each model.
* The production web suite passed 871 tests. Its 27 gated cases cover
  the separate website widgets. All seven AO486 integration tests
  also passed with the startup key disabled. The full board rebuilt
  from the published source archive with byte-identical WebAssembly,
  pins, hierarchy and archive. The integration checks covered the
  native command-line entry point and both browser demos.
* Verilator and Arcilator reached the same CPU-only prompt at 7,360,000
  clocks and matched the screen and PC after both commands. With the key
  disabled, Verilator reached the same screen at 9,270,000 clocks.
* The slow tree-import check flagged 43 modules when comparing expression
  trees after FIRRTL optimization. Applied the [FIRRTL test strategy](2026_12_29_firrtl_transition_prd.md)
  to the whole import. Check every driver before lowering, then compare
  all 72 layouts and the 60 modules with outputs against the original
  import in simulation. The other 12 are input-only declarations in that
  importer. The native and web Verilator runners use the actual board RTL.
  Regressions cover clocked state, changed reset data and cache requests
  after the 128-row startup sequence.
  All 175 importer examples passed with the slow tests enabled.
