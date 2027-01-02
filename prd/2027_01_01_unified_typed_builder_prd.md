# One typed construction path and standalone Ruby simulation

## Status

Completed 2027-01-02. Awaiting approval to merge.

## Context and goals

Both Ruby dialects describe hardware. Their native construction paths originally emitted
different FIRRTL versions with separate sizing, naming and state handling. The frontend
gem also loaded the interpreter and depended on the compiler when used from IRB.
Preserve existing designs, API calls, hardware behavior, port names and source locations
while moving compiled hardware to the typed builder and making pure Ruby simulation
independently installable. Keep existing graph inputs and direct FIRRTL/MLIR imports.

Cross-style instantiation, language redesign, new backends, releases, deployment and
merging to main are out of scope. Work across repositories stays on
`codex/unified-typed-builder` pending review.

## Phases and exit criteria

1. **Construction.** Red on the old compiler with two new version and graph equivalence
   checks alongside 28 passing builder checks. Convert legacy graphs, fragments and
   wrappers to typed construction operations, run the shared FIRRTL 7 writer, and verify
   graph validation, naming, arithmetic widths, state, memory and diagnostics. Exit when
   builder and conformance tests pass with one production emitter.
2. **Ruby packages.** Reproduce the missing independent interpreter install and compiler
   loading from the frontend. Split common support, frontend and interpreter code, keep
   compiler entry points lazy, and include both capabilities in the umbrella. Exit when
   isolated installs prove dependency boundaries, standalone IRB behavior and combined use.
3. **Ruby integration.** Capture failed parity and provenance checks. Cover existing
   language features including hierarchy, parameter specialization, wrappers and source
   maps. Exit when Ruby, native and exported designs agree and existing imports rebuild
   from source.
4. **Consumers and verification.** Reproduce stale fixtures, bundle and browser artifacts.
   Refresh verified outputs, test real systems, document package selection, update
   dependency pins and run the affected CI suites. Exit when branch revisions are
   consistent and the affected workflows pass.

## Acceptance and risk controls

Require typed construction for both Ruby APIs, exercised on fresh builds. Compare
generated hardware to independent vectors and to the previous implementation where
appropriate. Keep historical input fixtures readable. Avoid hiding failures behind
cached source imports, a second emitter or implicit compiler loading. Check large designs
for expression growth, recursion, memory cost and source-map drift. Test package installs
with isolated gem paths so ambient workspace dependencies cannot mask omissions.

## Verification record

### Reviewed revisions

The links compare each implementation with its starting revision on main.
All eight workflows passed. The workspace passed all 15 jobs, including
7,056 examples across four parallel Ruby workers with no failures or pending
examples. Counts below include focused reruns of some of the same tests.

| Repository diff | Change | Passing run |
| --- | --- | --- |
| [circt-workspace](https://github.com/circtio/circt-workspace/compare/4c8dc02ed5c6fafedf879012333a5815759bd06d...c60c8f080befbe0978db2f3a04ecad0d867b995b) | Integration, pins and system regressions | [`c60c8f08`](https://github.com/circtio/circt-workspace/actions/runs/53217174355) |
| [circt-host](https://github.com/circtio/circt-host/compare/06a4714101fae26d115e00d7d176616720964d5a...aaea254f4fb6749b97d403c187884e26dc61b257) | Typed builder, FIRRTL emission and source locations | [`aaea254f`](https://github.com/circtio/circt-host/actions/runs/53197191982) |
| [circt-rb](https://github.com/circtio/circt-rb/compare/fbf8d55db01eac3eb1700fa471c9e0980139e178...2995e7f6bd6fbc2835cda60bc5f7f94e2ce2d852) | Frontend, reference interpreter and package boundaries | [`2995e7f6`](https://github.com/circtio/circt-rb/actions/runs/53214751079) |
| [circt-rb-examples](https://github.com/circtio/circt-rb-examples/compare/d38aeae2f9478a441d6673046d809adcf0a28016...23d660beccdd41e45dace9c759c2b6f62110e4a4) | Board dependencies and install checks | [`23d660be`](https://github.com/circtio/circt-rb-examples/actions/runs/53214795071) |
| [circt-contracts](https://github.com/circtio/circt-contracts/compare/c2a9fd6ef8292d742beeb46b72f98f44698bb7e9...ed67a3d45313b24958cf6626a0cb14829da92dd5) | Construction schemas and verification | [`ed67a3d4`](https://github.com/circtio/circt-contracts/actions/runs/53194176320) |
| [circt-conformance](https://github.com/circtio/circt-conformance/compare/4abf374b92f243e06de83e997cded2232ac693d8...00e0659db8f6baf98be1e45a712f9bcff28f5a52) | Replay fixtures and expected results | [`00e0659d`](https://github.com/circtio/circt-conformance/actions/runs/53194176763) |
| [circt-web](https://github.com/circtio/circt-web/compare/bdeead647e804fd5d0e65a81fab13cebf35e5482...e4a282ac902bb6327eecd75f1be3903c8663f1a3) | WebAssembly models, checkpoints and Ruby terminal | [`e4a282ac`](https://github.com/circtio/circt-web/actions/runs/53216930211) |
| [circt-docs](https://github.com/circtio/circt-docs/compare/dec92f8b75082c3670f3bb58e8f7b2be1bb8025f...af76e228cad0787ad8ac92410e88b5c565c3bd56) | Install and usage guides | [`af76e228`](https://github.com/circtio/circt-docs/actions/runs/53203234556) |

### Construction and source maps

- The native compiler accepts the original fixed-width requests and typed graphs.
  `cargo test --workspace --locked -- --include-ignored` passed 108 tests after the
  conversion. The branch also passed Clippy, Rustdoc, C header and binding checks.
  `bundle exec rake packages:replay_boards` and the separate `BOARDS=sparc64` run
  reproduced the same FIRRTL, files and latches from the two inputs for 601 modules.
- Four cold board builds exposed optimized-away driver locations. Port and bytecode
  checks now cover shared producers, forwarded outputs, flipped bundles, vectors
  and the original source digest. Independent ChiselSim vectors matched on Ruby
  and the compiled interpreter. The 8,193-entry import exceeded a 60-second cap
  during concurrent builds and passed alone with the same cap.
- Compared Apple II, Game Boy, MOS 6502 and RISC-V with the original compiler.
  All 57 modules retained their interfaces, hierarchy, external state, source
  digests and 2,745 signal paths. The maps retained 1,480 distinct source locations
  and gained 105. Seven paths dropped stale shared-expression locations. Two
  of those gained their own assignments. Output coverage rose from 79 of 94 to 93 of 94.
  The remaining Game Boy `debug_const_one` output is forwarded across two levels.
  Its SM83 pin has a location, while the top-level alias lacks one in both versions.
- Independently lowered the baseline and final FIRRTL with the same pinned
  `firtool` and compared all 65 SystemVerilog modules, including generated memories.
  38 matched textually. For the 27 changed modules Yosys 0.66 proved 7,002
  equivalence points. This covered 337 output ports and 429 driven child inputs.
  Each child was checked separately with its outputs shared between both parents.
  This module-level check assumes matching state and uses `async2sync`,
  `equiv_simple`, `equiv_induct` and `equiv_status -assert`. The direct FIRRTL
  check bypasses native ROM and preset handling. Simulation checks reset,
  boot and external devices separately.
- Repeated the module comparison on the native MLIR-to-SystemVerilog exports,
  including ROM and preset handling. Of the same 65 modules, 35 matched textually
  and 30 passed Yosys equivalence after conversion with sv2v 0.0.13. This check
  proved 13,499 points and covered 403 output ports and 647 child inputs under
  the same state assumption. All 32 initialization blocks matched textually.
  The two checks cover the same hardware at different stages.

### Package isolation and simulation

- Isolated installs covered 19 SDK gems and 8 board gems. In a new gem directory
  the support, frontend and interpreter gems ran the inverter in IRB. A separate
  frontend and compiler installation compiled both syntaxes without the interpreter.
  Use `ruby test/packages.rb` from the Ruby SDK checkout to repeat the package checks.
- `packages:check`, `packages:native` and `packages:matrix` passed from isolated gem
  directories. Four frontend inputs on five compiled engines agreed on 520 counter
  vectors. The router delivered 185 packets on the 3×2 configuration and 158 on 2×3
  on each of six engines under randomized backpressure.
- Ten ChiselSim traces passed on each of six engines
  (2,210 vectors per engine). An additional 21,504 checks covered mixed widths,
  branch priority, repeated writes, nested choices and clocked literals. Regression
  specs pin the legacy clocked rules independently of combinational sizing.
- The short suite caught stale tests for the removed emitter and branch helper.
  The cache tests now track normalization and typed emission. The branch test
  exercises the public sequential DSL. Removing a temporary pair and name copy per
  assignment reduced temporary allocations in the 50,000-signal export from
  about 100,500 to 600. That test passed in isolation under its original one-second
  guard and remained sensitive to concurrent board builds.
- The remaining timeout exposed a deduplication table built for 50,000 unused
  net declarations. Filtering unused nets first removed all 50,000 entries.
  The regression checks declaration order and first-width precedence for both
  symbol and string names. All 20 focused examples passed with the original limit.
  Two independent SDK loads produced identical plain and compact JSON in memory
  and on streams for four boards and 57 components (122 distinct payloads).
  Conflicting duplicate declarations and 1,000 unused declarations on each board
  also preserved the exact output.
- An API inventory across 27 Ruby types retained all 1,240 public method names
  and arities. All 68 dependency constraints resolved across the 27 packages.
  The shipped `SRLatch` preserved both original source lines and its latch label.
  With intentional latches enabled, optimizations can still discard source locations
  on adjacent forwarded aggregate fields. This also occurs on the baseline.
- An isolated source checkout exposed a missing namespace shim for `rhdl/dsl`.
  Both it and `circt/dsl` load without gems or tools, defer loading the simulator
  until instantiation and keep the compiler out of the reference session.

### Systems and browser models

- The W1 comparison ran the raised 494-module SPARC64 design on Arcilator and
  staged RTL on Verilator. All acknowledged memory transfers matched. Cold exports
  of T1, T2, A2O, BOOM and NVDLA reproduced the typed FIRRTL
  and SystemVerilog used for the browser builds.
- T1's eight-core WebAssembly model reached all 32 good traps and verified 129
  L2 bytes at cycle 27,168. A2O ran both ROM variants and T2 ran all three.
  The T1, A2O and T2 packages matched 1,369, 932 and 2,755 editable Ruby files,
  respectively. All five browser plans regenerated byte-for-byte with the
  optimized SDK and an empty cache.
- Each Game Boy WebAssembly backend matched the title, menu and Level 1 frames
  at the same checkpoints through 57,332,728 LCD dots. The Rust compiler,
  Arcilator and Verilator also passed their 1,024-dot resume checks. A second
  cold compile of the 76 imported Ruby source files produced byte-identical MLIR
  for the raised hardware gameplay test.
- All five paths in `spec/examples/gameboy/import/gameplay_spec.rb` passed
  the 17 hardware checkpoints through the lower chamber. The staged RTL,
  direct MLIR export and freshly raised Ruby agreed on LCD hashes, frame,
  scanline and PC through 808,658,176 system clocks. Handwritten Ruby on
  Verilator and Rust agreed with each other on those details. All five LCD
  hashes matched at each checkpoint using eight system clocks per LCD dot.
  This compares the same hardware frames as the existing test, including a
  room transition where the reference hardware differs from PyBoy by one pixel.
- Chromium booted both ao486 machines and ran `VER` and `ECHO` in DOS. The
  W1 hardware view and ao486 source integrity checks exceeded their timeouts
  during WebAssembly compilation and passed with unchanged limits on retry.
  A further 36 Chromium checks passed for input and display, backend switching,
  checkpoint restore, the Ruby terminal, embedded simulations and schematics.
- The production web check verified all 14 bundled simulators, firmware and
  Game Boy checkpoints. The workspace verified all 14 component pins, 49 Chisel
  capability groups, 165 public Ruby APIs, 33 test references and 2,582 links
  across 178 guides. Workflow lint, live contracts and repository hygiene passed.
- `RSPEC_SEED=17545 RHDL_FAIL_ON_PENDING=1 bundle exec rake spec:short`
  passed 2,562 examples across 184 files with default timeouts and no profiler.
  Earlier runs under concurrent builds exceeded the one-second wall limit even
  with the smaller table. Once those jobs finished, the same order also passed
  under instrumentation, which measured 170 ms elapsed for the export.
- The web short suite passed 915 tests and the gated full T1 diagnostic passed
  separately. In total 98 distinct Chromium checks passed, including 50 for
  live processor panels, hidden tabs, worker isolation, terminal, editor
  and schematic views. The live T1 worker completed 128 stores, released
  all 32 strands and verified all 129 bytes through the CPU panel.
- [Workspace CI](https://github.com/circtio/circt-workspace/actions/runs/53217174355)
  exercised the complete ao486 board through `VER` and `ECHO`. Original and raised
  T1 runs agreed on `red_pcr_pic`, `tso_fs8cvs`, `fitod_rnd_near`,
  `fitos_rnd_near` and `red_tlb`. The memory-ordering case retired 21,053
  instructions over 27,168 cycles, matching the browser model. The TLB
  diagnostic ran 250,974 cycles on each implementation.

## Implementation checklist

- [x] Shared typed builder and backward-compatible construction entry points
- [x] Standalone Ruby simulation and dependency isolation
- [x] Frontend and system parity
- [x] Consumer artifacts, documentation, branch pins and verification
