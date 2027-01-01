# Real-time historical machines under 5 MHz

Status: In Progress, 2027-01-01

## Context

The [historical systems](2027_01_01_historic_systems_prd.md) use a mix of
hardware clock domains. The [Game Boy work](2026_12_27_gameboy_native_clock_prd.md)
showed that evaluation headroom and presenting complete frames both matter.
Measure real guest progress on the existing Verilator hardware and in Chromium.

## Goals and non-goals

Improve throughput of the seven systems below 5 MHz in the earlier comparison.
Use the same workloads, unmodified pins, guest data, reset state, board-tick
accounting and timebases. Keep single-clock stepping and arbitrary input
changes. Do not substitute an emulator, specialize behavior to demo outputs,
drop simulated work, or replay saved outputs. Other machines, changing ROMs,
and deploying to production are outside this change.

| Machine | Rate to reproduce | Board rate required | Prior browser board Hz |
| --- | --- | ---: | ---: |
| Atari 2600 | NTSC 6507, 1.193 MHz | 4,772,727 | 4,685,858 |
| Apollo AGC | 2.048 MHz crystal | 50,000,000 | 54,176 |
| PDP-1 | 200,000 memory slots/s | 50,000,000 | 15,664,146 |
| Intel 4004 | 750 kHz | 750,000 | 14,290,956 |
| YM2151 | 3.579545 MHz, 55,930 stereo pairs/s | 3,579,545 | 1,171,196 |
| HP-35 | 3,500 microinstructions/s | 7,192 on the script | 2,795,196 |
| Altair 8800 | 2 MHz 8080, cycle-weighted instruction trace | 25,164,883 on the script | 8,535,736 |

Also compare Altair against the 27 MHz replica clock. Its CPU runs on every
22nd tick with two enables per machine cycle. Report raw rates separately.
The HP-35 uses 56,262 decode events in 115,610 script ticks. Its serial
oscillator is 196 kHz. Intel 4004 and HP-35 begin over target, so verify
their margins and regressions. SNES uses a 21.477 MHz master reference.

## Plan, red/green checks and exits

1. Record pre-change throughput and identify the hot clock domains. Exit
   with a reproducible failing timing test and reference images and pins.
2. Improve execution on the five below-target boards. Compare the exact
   pin, memory and panel outputs against stock at partial boundaries,
   around control transitions, after reset and over sustained workloads.
   Exit with faster builds or recorded evidence for the limiting resource.
3. Reproduce player bottlenecks. Improve live scheduling, bounded latency
   and ordered Atari display updates while preserving debugger and input.
   Exit with unit and browser regressions, plus actual presentation results.
4. Rebuild installed artifacts with source and notices, verify CLI, worker,
   integration, browser bundle, guides and pins. Repeat the measurements
   on the same host and publish the reached rates and remaining limits.

## Acceptance

Compare native and worker median ticks per wall second with the original
rates after conversion. Report the live player separately. Check the whole
machine with debugger access enabled, branch-safe input, unchanged programs
and accurate cycle counters. Identify any misses without redefining targets.

## Risks and mitigations

Multiple clocks, write strobes and subtle state transitions require differential
testing at irregular command boundaries. Bind any optimized schedules to the
checked input RTL. Validate under single steps and ordinary run batches.
Shared host time varies, so repeat measurements, distinguish direct and live
tests, and preserve the results even when thresholds are missed.

## Implementation checklist

- [x] Prior benchmark and failing targets
- [x] Hardware execution, partial steps, and reference parity
- [x] Player throughput and control latency
- [x] Rebuild, verification, documentation and measured results
- [x] Check 4004 Replay with a smaller input lock. Isolate rendering time
      from worker time, require superseding resets to keep their lock and
      keep blocking all hardware inputs on interactive panels. Measure
      from the same dispatch point and confirm first runs separately.

- [ ] Test whether a paced board can recover a run of short delays without
      losing guest time or producing a long burst of unpaced clocks. Measure
      the effect of bounded recovery, and retain the existing behavior after
      a hidden tab or a single long suspension.

## Implementation and evidence

- Baseline clock checks missed five targets. All five new builds retain a
  path for modified HDL. Apollo compiles the Verilator cell graph to banks
  of delayed gates. Its divider and T01–T12 network use reachable transitions,
  with the feedback wire sampled at run time. Atari evaluates the reached
  clock phases. PDP-1 and Altair stop clock folding at the next sequencer,
  memory or peripheral event. The YM2151 uses packed storage for the JT51
  delay line and a guarded one-edge evaluator.
- Comparing the installed WebAssembly with the previous packages passed
  5,038 checkpoints. Shortening a run by one tick failed the budget check.
  Separate PDP-1 and Altair tests covered 5,000,000 and 21,384,000 clocks.
  The PDP-1 test detected an injected one-clock error at clock 970. The
  Atari regression checks clock phases and inputs against another Verilator
  build. The Yamaha check includes frequent register writes and an edited
  HDL fixture. The Apollo test compared 250,000 clocks on each of Luminary
  099 and a randomized rope, including the timing-ring input and core RAM.
- Over a longer 50,000,000-clock Apollo run, every exposed signal and panel
  byte matched the original at 1,000 checkpoints. Both runs reached 85,334
  T01s, 55,981 rope reads and 53,977 core writes with panel FNV 963413186.
- The previous System view submitted about ten Atari pictures per second
  while activity was throttled. Clocked snapshots now present all completed
  Atari pictures, including the schematic inset. Breakpoints retain priority
  at VSYNC and report a hit even on the terminal clock. Reset cancels stale
  Replay and Step commands. Timed boards rebase when a hidden tab returns.
- 28 historical RSpec examples passed. The web unit run passed 219 tests and
  browser integration passed 44. Each skipped its separate opt-in OpenSPARC
  T1 long run. Three targeted unit cases and 12 browser tests passed again
  after the final breakpoint change. Type checking, the production bundle,
  generated bindings and 2,495 guide links passed.

- During Replay, rendering a read-only board could take longer than the
  whole 4004 program. The first unit and browser checks caught the full
  panel becoming inert. The narrower lock blocks only the Run control
  when the panel has no other inputs. All reset paths use the same lock,
  so a superseding Reset cannot strand the control in a disabled state.
  The input lock still covered the Atari display throughout reset.
- Repeated the unit suite (219 passes) and all five integration files
  (44 passes) after the narrower lock, plus type and bundle checks. The
  two opt-in OpenSPARC T1 cases are separate from those counts.

## Measurements

On Linux x86-64 (AMD EPYC 9V74, Chromium 145, Verilator 5.048), the
isolated tests used medians of ten trials per build with two sweeps in
opposite orders. The visible System view kept the diagram open at 1420 ×
940. Each speed used three fresh pages, 1.25 s warmup and about 5.5 s
of sampling for continuing runs. For finite examples, start timing with
the first advance message and stop on the final worker reply. Host load
varies. The rates are **board MHz**, before clock conversion. The final
column compares equivalent guest progress with the original hardware.

| System | Native | Chromium worker | Visible Max | Normal | Worker / original |
| --- | ---: | ---: | ---: | ---: | ---: |
| Atari 2600 | 9.134 | 10.705 | 7.742 | 4.624 | 2.24× |
| Apollo AGC | 24.599 | 11.099 | 14.710 | 11.753 | 0.22× |
| PDP-1 | 155.691 | 254.040 | 172.369 | 49.206 | 5.08× |
| Intel 4004 | 9.191 | 12.299 | 0.419 | 0.326 | 16.40× |
| YM2151 | 8.575 | 7.394 | 4.055 | 2.644 | 2.07× |
| HP-35 | 2.401 | 2.735 | 1.744 | 0.007191 | 380.24× |
| Altair 8800 | 68.568 | 69.380 | 62.870 | 26.950 | 2.76× |

Six models met or exceeded real time in both isolated builds. Five did so
on the visible Max first runs. The 4004 and HP-35 used unchanged Wasm.
The isolated 4004 result covers 2,048 short programs per sample.

- Atari simulated 135.49 frames/s in the worker. Its 79,008-tick ROM
  produces 60.41 FPS at the original CPU rate (nominal NTSC 59.92).
  Canvas delivery improved from 9.97 to 97.99 FPS at Max and reached
  58.69 FPS at Normal. All 2,316 complete pictures reached the canvas in
  order. The three Max results varied from 55.57 to 104.96 FPS. Two
  separate 30 s runs delivered every frame at 74.48 FPS (Max) and
  54.30 FPS (Normal). A physical monitor can refresh more slowly.
- Apollo is still short of the 50 MHz required to model the gate delays.
  The isolated startup test covers 25,000 ticks. Across five 50,000,000-tick
  trials the worker sustained 15.605 MHz, equivalent to 639.2 kHz or 31.2%
  of the original crystal. A simulated second took 3.204 s. The longer
  native trials reached 20.228 MHz or 40.5% of the required clock.
  The scheduler must settle the remaining data-dependent transitions and
  sample external signals on the correct edges. The strict timing check
  fails only here.
- The 1,672-clock 4004 demo takes 2.229 ms at 750 kHz. The first run
  median at Max was 3.995 ms, down from 78.285 ms. One of three
  starts and all nine replays met the target. Median replay took 0.755 ms
  after the lock change, compared with 3.675 ms in the previous sweep and
  25.010 ms on the earlier baseline. The 1,048,832-clock Yamaha test
  took 258.630 and 175.135 ms at Max, against 293.007 ms on the original
  chip. At Normal its median first run took 396.645 ms and its median
  replay took 292.070 ms.
