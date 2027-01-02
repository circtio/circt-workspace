# Portable hardware graphs in JavaScript, IRB and Node

**In Progress · 2 January 2027**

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

- [ ] JavaScript DSL and native builder checks.
- [ ] Rust graph simulation and differential tests.
- [ ] IRB and Node bindings, install tests and documentation.
- [ ] JavaScript examples, integration pins and matching CI.
