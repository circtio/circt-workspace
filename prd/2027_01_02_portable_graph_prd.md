# Portable hardware graphs in JavaScript, IRB and Node

**Completed · 2 January 2027**

## Context

Ruby generators elaborate into ordered `circt.construction.v2` modules. The
existing JavaScript client begins at MLIR. The existing Rust simulators read
lowered execution plans. An interactive frontend should be able to build and
step an elaborated design before any compiler tools are installed.

## Goals and non-goals

Share the existing typed construction contract across frontends. Run the
same graph in-process from IRB and Node with no compiler or Ruby-to-JS bridge.
Keep compilation through the native builder and CIRCT available separately.
Cover the Ruby example catalog in JavaScript. The browser simulator continues
to ship and load the Ruby-generated artifacts. This work does not change the
released SDKs or the browser build.

## Phases and exit criteria

1. Build a JavaScript DSL. Start with a failing generator test. Add typed
   signals, operations, parameters, aggregates, clocked state, memory and
   hierarchy. Validate graphs with the existing native builder and compare
   them with independently elaborated Ruby examples. Exit when the same
   graph can drive compilation without a frontend-specific lowering.
2. Implement `circt-graph-interpreter` in the runtime repository. Start
   with common vectors and rejected graphs. Check combinational settling,
   signed and wide arithmetic, clock edges, reset, memory timing and instance
   isolation. Exit when Rust steps both frontend graphs without CIRCT.
3. Bind interactive sessions in Ruby and Node. Test the native ABI and
   lifecycle before adding language conveniences. Exercise fresh installs,
   repeated requests and errors after close. Exit when the same tests run
   from both interactive shells without a worker process or compiler.
4. Exercise the JavaScript example set. Check CPU8, MOS 6502, Apple II,
   Game Boy, both RISC-V CPUs, ao486, SPARC64 and the packet router. Verify
   module boundaries, representative workloads, regeneration and standalone
   installations. Exit after independent reference comparisons and CI.
5. Verify lifetime and build isolation. Reproduce leaked graph sessions
   on worker exit and termination, then make each native binding release
   the sessions it opened. Keep the parent session live. Test the DSL
   without the graph gem and run nested software callbacks. Verify that
   browser plans still match a clean build from the Ruby frontend.

## Acceptance and risks

* Reloading a graph must preserve types, hierarchy, state and source locations.
  Graph files carry data only. Reject unsupported operations with a location.
* Test arithmetic beyond JavaScript's safe integer range and above 64 bits.
  Compare the same clocks, inputs and outputs between clients and existing
  reference engines. Include startup, feedback and masked writes.
* Keep simulator state in session handles. Exercise invalid inputs, out-of-range
  accesses, cross-instance contamination, resets and cleanup.
* Avoid release interference by using independent worktrees on
  `codex/portable-graph`. Verify the browser build still consumes Ruby.

## Implementation checklist

- [x] JavaScript DSL and native builder checks.
- [x] Rust graph simulation and differential tests.
- [x] IRB and Node bindings, install tests and documentation.
- [x] JavaScript examples, integration pins and matching CI.
- [x] Worker lifecycle checks and reproducible Ruby browser plans.

## Evidence

* Fifteen independently authored JavaScript designs match their Ruby graphs
  after removing source locations. Both clients replay 226 reference vectors.
  The workspace matrix also compiles the JavaScript counter with the host
  and compares the backends on counter and conditional-update sequences.
* The runtime tests compare incremental and full evaluation. Six processor
  traces cover 102,336 samples. The W1 trace compares 3,984 bus observations
  against both the staged RTL and the design raised into Ruby.
* Standalone package tests use IRB and Node with compiler tools off PATH.
  Only software simulation callbacks select Ruby automatically. Missing
  native libraries and unsupported hardware report errors. The installed
  gem probes clear the build-time library override.
* Independent packages resume a high clock and nested register values across
  Ruby, Node and Ruby again. A Node-generated RAM resumes in Ruby with its
  original inputs, unwritten words and changed memory intact.
* The standalone board installation initially selected Ruby for CPU8. The
  five board gems now install the graph binding. Checks cover both implicit
  Rust selection and explicit, dependency-free Ruby. Generator declaration
  and compilation continue to work without loading either interpreter.
* Component CI covers 86 generator configurations, 192 module shapes,
  packet-router traffic, and fresh imports from the pinned ao486 and W1
  sources. JavaScript consumers run without Ruby. Browser artifacts and
  their Ruby build inputs remain on the existing path.
* An independent check against the pure Ruby interpreter found 177 incorrect
  values across 19 configurations when the JS harness zeroed all registers.
  Using the declared simulation defaults fixed all 8,916 output observations,
  including the Apple II vertical counter before reset. The hardware graphs
  remain unchanged.
* The first regular suite found stale state after reset release and invalid
  module names in isolated SPARC imports. Both bindings now settle pending
  inputs before direct register and memory access. Tests check writes on a
  live clock, and the Game Boy video tests check the VBlank boundary with
  the Rust and Ruby interpreters independently.
* The SDK checks 32 operations at 24 signed and 24 unsigned widths, from
  1 to 257 bits. All 124,416 results agreed with independent JavaScript
  BigInt calculations, including division by zero and shifts past the
  operand width.
* The `test:rtl` commands in `circt-js-examples` build the staged upstream
  files with Verilator 5.048. Two x86 programs matched at all 46 output
  pins over 1,320 half-cycles, including Avalon stalls and port writes.
  Two-core W1 matched at all 38 pins over 664 half-cycles. A separate
  run loaded the 54 Ruby ao486 modules and 493 Ruby W1 modules through
  the graph gem. All 85,952 output observations matched Verilator and
  JavaScript for the same inputs.
* The [regular workspace suite](https://github.com/circtio/circt-workspace/actions/runs/53286341032)
  passed 6,938 examples with pending tests treated as failures. The
  short run passed 2,402 examples with the pinned Apple II reference.
  A clean JavaScript snapshot passed 239 checks with no skips. It
  contained neither Ruby project.
* From IRB and Node with an empty PATH, the CPU8 harness in each SDK loaded
  42 into the accumulator, advanced the program counter to 2 and halted
  on the next instruction. Both sessions used their local Rust libraries.
  The web simulator stayed on the Ruby-generated build.
* A worker that opened three simulations, closed the middle one and
  exited left two handles live in Rust. This also happened on forced
  termination. The Node-API binding now registers the session ID from
  each successful open before returning to JavaScript. Its native
  finalizer releases outstanding sessions in either case. Both tests
  passed in the checkout and in an isolated npm install, with the
  parent simulation still usable.
* The two guides ran in IRB and Node. A saved four-bit count of 13
  resumed at 13, then wrapped to 3 after six cycles. An independently
  generated five-bit counter reached 19 with the same stimulus.
* A RubyGems session with only the reference packages installed used to
  default to Ruby if it could not load the graph gem. Repeated attempts to
  run hardware now raise an installation error. Explicit reference mode
  and software callbacks still work. Two connected software devices and
  a clocked device shared one Ruby hierarchy, preserving instance names
  and sampling the previous outputs once per commit.
* The cross-language check also paused a JavaScript CPU8 mid-instruction,
  with the clock high and the accumulator still zero. Resuming in Ruby
  captured 42 and halted with exactly the same snapshot as uninterrupted
  execution in Node. Injecting an extra edge failed this check.
* In a separate continuation test, Node paused CPU8, MOS 6502, Apple II,
  Game Boy, single-cycle and pipelined RISC-V, ao486 and two-core W1
  during their program or bus tests. Ruby restored each JS graph and
  snapshot, then replayed the remaining inputs in batches of 64. Across
  3,684 input rows, all 70,481 observed values and all eight final
  snapshots matched uninterrupted execution in Node. Both processes ran
  with empty search paths and their own Rust libraries.
* Rebuilding the Ruby web plans here with the release compiler reproduced
  the complete CPU8, Apple II, MOS 6502, Game Boy and RISC-V plans byte
  for byte. All 36 WebAssembly files, the execution plans and the Game
  Boy checkpoints are identical to the Ruby release.
* The widget check initially rejected 176 links to earlier Ruby commits.
  The probe manifest now references the pinned revisions. All 194 signal
  names, excerpts and line ranges matched their sources in 19 files.
  Run `ruby web/tools/widget_probes.rb --check` to verify the links before
  compiling anything. The complete check also verified the schematics,
  model files and all six program images.
