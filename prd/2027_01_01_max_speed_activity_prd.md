# Verilator defaults and live hardware activity

**Status** In Progress

## Context

The simulator starts at Normal except for the DOS gallery links. Most generated
presets start with AOT, and three boards lack Verilator bindings. The overview
can miss short bursts between paints. Hierarchy only has device activity for
the full AO486.

## Goals and non-goals

Start each bundled board and gallery example on its matching Verilator build
at Max. Keep explicit speed choices and alternate engines available. Show
measured activity while exploring every machine, including finite demos.
Preserve the manual design interpreter, website widgets, guest programs, signal
tracing, editor stops and single stepping. Do not simulate activity from wall
time or imply that an unobserved circuit is idle.

## Phases and implementation checklist

- [x] **Defaults.** Reproduce Normal startup and missing Verilator selections
  with a catalog-wide test. Change the initial speed, links and preset sources.
  Exit when every included preset and gallery path selects Max and Verilator
  and shared Slow and Normal choices round-trip.
- [x] **Hardware.** Check for missing binaries and probe each board's actual
  signals. Export the standalone CPU8, MOS 6502 and five-stage RV32 RTL and
  build versioned WASM with their memory buses and guest I/O. Exit when the
  matched modules run their programs with working reset, stepping and probes,
  and the bundle verifies against the generated manifests.
- [x] **Activity.** Demonstrate missed events and missing diagram activity
  with real machines. Retain measured changes between paints and surface
  them in System and Hierarchy. Exit when each demonstration yields visible
  activity, pausing retains the result, and reset clears the history.
- [x] **Batched memory transactions.** Boot the RV32 Linux demo at Max.
  Reproduce the early allocator panic with an atomic update that gives
  different results when stepping and batching. Sample the write bus after
  the read has settled. Require matching sums and conditional stores on
  all four backends and a responsive Linux shell on Verilator.
- [x] **Current examples.** Refresh the upstream hardware before release.
  The new NVDLA digit recognition demo is missing from the original test
  matrix. Exercise all 18 links and check the live output count for both
  the packaged sample and a user drawing.
- [ ] **Verification and guidance.** Check existing guides and run the built
  application in Chromium. Correct stale instructions or regressions. Exit
  when the hardware matrix, web test suite and workspace checks pass.

## Acceptance criteria

Each shipped machine runs its own Verilated RTL by default, including gallery
and direct links. The default speed has no wall-clock pacer. An explicit
choice remains effective. Graphs react to actual changes without recording a
trace or advancing a paused machine. No device reuses another board's samples.

## Risks and mitigations

- Verify the Verilator version, binary hash and model association at build time.
- Keep clock and memory work in WASM. Limit UI work and avoid side-effecting
  device reads. Exercise short bursts, repeated values and paused views.
- Run existing demos and program stops as integration checks on the defaults.

## Validation notes

- Before the change, the gallery had mismatched backends, three machines
  without a Verilator model and no per-block history on most machines.
  The first Chromium gallery run opened 17 examples on 15 presets with
  the matching Verilator model at Max. Direct links showed changes in
  System and in Hierarchy with the machine paused or complete.
- The Max Linux boot exposed an atomic update using the prior read value.
  Two adds of 3 to 37 returned 37 and 3 in a batch instead of 37 and 40.
  Native Verilator and Arcilator pass the regression covering both add
  and conditional store. Native Verilator booted to a shell and returned
  42 for `echo 42` by 42.2 million cycles.
- Chromium at Max also returned 42 on Verilator, at 42.1 million cycles
  for Linux and 24.8 million for xv6. The simulator suite includes these
  checks as an opt-in browser test, alongside the short atomic cases.
- After refreshing NVDLA, all 18 demos passed the Chromium gallery check
  for Max, the matching Verilator binary, an active System chart and a
  non-empty history in Hierarchy. The MNIST test classified both sample
  and drawn images, checked 8,240 bytes and stopped at a layer boundary.
- The generated artifacts passed `web:verify` and all 113 targeted build
  and RISC-V tests passed. Guide validation checked 2,478 links.
