# Changelog

All notable changes to RHDL will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Breaking changes

- Design compilation now requires CIRCT `firtool-1.162.0`, including native simulator payloads and netlists. Pure Ruby simulation, compatible saved models and legacy runtime JSON can run without the CIRCT toolchain.
- Inspect the design returned by `CIRCT.compile` with `design.top`, `design.flat`, `design.firrtl` and `design.mlir`. The separate synthesis tree and Ruby MLIR writer have been removed. See the [migration guide](packages/circt-docs/docs/public/introduction/migration.md).
- Rebuild the native host with ABI 2. It accepts `circt.construction.v2` graphs, FIRRTL and MLIR. The formatless fixed-width builder and v1 requests have been retired.
- The browser runs compiled hardware models in workers. Use `circt-sim-ruby` in local IRB for interactive Ruby. The embedded Ruby engine and its browser console commands have been removed.
- Verilog import uses `circt-verilog`. Export uses `firtool` by default. A failed batch export now exits with an error.
- The checked-in web simulator binaries are paired with regenerated designs. CI verifies the pairings and runs the binaries before deployment.

The workspace retains its local `rhdl` development descriptor. The
public SDK uses the `circt` package name.

### FIRRTL frontend

- Ruby elaborates each component specialization once per request. The interpreter evaluates that graph, and the Rust builder writes FIRRTL 7.0 for CIRCT to lower to verified hardware MLIR.
- `CIRCT::Component` accepts optional `type:` annotations, flipped interfaces, synchronous memories and reusable IP. Use `clocked!` for an implicit clock and reset. Hardware `+` keeps the carry by default. Use `add_wrap` for wrapping arithmetic, `add_full` for a full-width sum or `self.add` to choose an inherited policy.
- `CIRCT::Test` runs the same stimulus on the Ruby interpreter and five compiled engines. New [ChiselSim checks](packages/circt-workspace/chisel.rb) compare handwritten generators against independent upstream traces. See the [target table](packages/circt-docs/docs/public/reference/chisel-compatibility.md) for RTL, object model and bounded formal checks.
- Read `design.firrtl` to inspect the exact compiler input. Use `CIRCT.compile(text, frontend: :firrtl)` to compile a circuit from another frontend. Pass a class to elaborate from source, a live instance to include its memory state or a definition to reuse its graph.
- The CLI can export individual circuits or a whole component library with `circt export --lang firrtl`. Batch output defaults to `export/firrtl/`.
- Vector and bundle ports keep their structure in FIRRTL. Simulation clients still address individual pins. See the [compiler guide](https://github.com/circtio/circt-docs/blob/main/docs/public/reference/compiler.md#compile-firrtl) for clocks, memory images, latch handling and source locations.
- Out-of-range memory accesses now read zero and discard writes in both Ruby and compiled designs. Previously, a wide address could alias a valid word or grow the Ruby array.
- Ruby and compiled designs agree on exclusive slices and case labels. In both directions, `...` excludes the final endpoint. Use `..` to include it. A case label outside the selector range no longer wraps around to a different value.
- Ruby subtraction wraps at the width of the wider operand before the result is widened. Chained operations on a case expression now keep the declared result width. Negative parameter bindings keep their sign through FIRRTL and MLIR replay.
- Giving a Ruby expression a local name now preserves its width, including the carry bit when adding operands of different widths.
- The MOS 6502 control unit exports Verilog from its Ruby state machine. The module keeps its name. Its ports and behavior now match the compiled design, and generated internal names can differ from the old handwritten template.
- The browser simulator ships rebuilt models and Game Boy checkpoints. Tracing during schematic layout keeps the worker canvas, signal labels and static legend mounted.

### Library releases

- Ruby `0.3.0.pre.1` ships 20 SDK gems and eight example gems. The new
  `circt-graph-interpreter` runs hardware in-process on Rust by default.
  Install stable Rust and Cargo before installing the SDK or board gems.
  Ruby callbacks keep using the Ruby simulator. Use `backend: :ruby` for
  reference checks or install just `circt-sim-ruby` for a pure Ruby shell.

- The Ruby `0.2.0.pre.1` release contains 19 SDK gems and eight example gems.
  Use `gem install circt-sim-ruby -v 0.2.0.pre.1` for the standalone interpreter.
  It depends only on `circt-dsl` and `circt-support`. Upgrading a project
  that instantiates components with only `circt-dsl` requires adding
  `circt-sim-ruby` or the full `circt` gem.
- The Rust `circt` crate and its examples use `0.1.0-alpha.2`.
  The client continues to accept MLIR text and bytecode. Its public API is unchanged.

### RubyGems prerelease 0.1.0.pre.1

- [`circt`](https://rubygems.org/gems/circt/versions/0.1.0.pre.1) adds the Ruby
  frontend, compiler, simulation adapters and CLI to the earlier verifier.
  Install the 17 matching SDK gems with `gem install circt --pre`.
- [`circt-examples`](https://rubygems.org/gems/circt-examples/versions/0.1.0.pre.1)
  groups seven optional hardware libraries. Install them with
  `gem install circt-examples --pre`. The workspace supplies the complete
  board runners and reference checkouts.

### Project layout

- The [workspace](packages/circt-workspace/README.md) pins 14 public
  component repositories. Initialize them with
  `git submodule update --init --recursive -- packages` before installing
  the 27 SDK and board gems from the workspace Gemfile.
- Run the [quick start](README.md#quick-start) with just Ruby. The reference
  interpreter works with RubyGems disabled. The checkout's Rake tasks block
  releases of the local `rhdl` development descriptor.
- Use `bundle exec rake packages:verify` to check the component revisions,
  project dependencies and documentation links. The [isolated export](packages/circt-workspace/README.md#test-an-isolated-component)
  reads committed sources and their dependencies without fetching code.
- The [developer guides](https://github.com/circtio/circt-docs) and screenshots
  live together. Existing local `docs/` paths work through a symlink.

### CIRCT API migration

| Earlier call or type | Use now |
| --- | --- |
| `component.to_ir` as a Ruby object | `component.to_circt_design.top` for a verified module, `component.elaborate` to inspect a generator before compilation. |
| Standalone MLIR for a hierarchy | `component.to_mlir_hierarchy` or `component.to_circt_design.mlir` includes the top and its dependencies. |
| `component.collect_submodule_specs` | `component.to_circt_design.modules` and `design.component_names` preserve every parameter specialization. |
| `component.to_flat_ir` | `component.to_circt_design.flat` returns the flattened typed module. |
| `component.to_circt` as FIRRTL | `component.export(:firrtl)` or `design.firrtl`. |
| `Codegen.all_to_verilog` and `Codegen.export_all_to_files` | Pass the selected classes to `CIRCT::Codegen.export_verilog(classes)` or `CIRCT::Codegen.export_to_files(classes, directory)`. Use `circt export --all` to export the CLI catalog. |
| Ruby IR package or hand-encoded simulation hashes | Pass a verified `Design` to `RHDL::Sim::Session.open` with an explicit backend. Save a `Model` directory to run again without CIRCT. |
| Runtime JSON | `design.runtime_json` provides a runtime projection when an engine requires one. |
| Direct Rust text reader | Compile MLIR on the host. Load the resulting binary plan with `input_format: :plan`. |
| `RHDL::Codegen::IR::IrSimulator` | `RHDL::Sim::Native::IR::Simulator` with `backend: :interpreter`, `:jit` or `:compiler`. |
| Direct Verilog emission | `component.to_verilog` exports the hierarchy with `firtool`. |

### Added

- A verified `to_circt_design` result can supply MLIR, a binary simulation plan, Verilog and a gate netlist from the same hierarchy. See the [compilation guide](https://github.com/circtio/circt-docs/blob/main/docs/circt.md).
- The [Game Boy web simulator](https://github.com/circtio/circt-docs/blob/main/docs/web_simulator.md#game-boy-runner) runs the handwritten design with a live LCD, keyboard input and touch controls. It starts Prince of Persia on Verilator. Arcilator and the Rust compiler can resume the same scenes. The [Chromium benchmark](https://github.com/circtio/circt-docs/blob/main/docs/performance.md#game-boy-in-chromium) compares simulation and display performance.
- The [extension guide](https://github.com/circtio/circt-docs/blob/main/docs/circt.md#extending-the-toolchain) connects a JavaScript emitter and a standalone lookup-table backend. Saved models can include source locations for diagnostics.
- The [Game Boy replay](https://github.com/circtio/circt-docs/blob/main/docs/gameboy.md#prince-of-persia-gameplay) exercises the staged reference, direct import, freshly raised RHDL and handwritten hardware with scripted inputs.
- The [SPARC64 dual-core check](examples/sparc64/README.md) verifies guest results and communication through shared memory.
- The [AO486 CLI](https://github.com/circtio/circt-docs/blob/main/docs/cli.md#examples-ao486-command) runs the CPU-top import, bounded parity and DOS workflows.
- Added a dedicated xv6 workflow section to `docs/riscv.md` for RISC-V:
  - source tree layout
  - local artifact generation via `examples/riscv/software/build_xv6.sh`
  - xv6 readiness/shell spec commands
  - boot tracer usage
  - current web runner integration status

### Changed

- Arcilator sessions and board runners call the initializer recorded in the state layout. Packed register presets and logical resets keep their separate values.
- Game Boy traces read the T80 program counter, instruction and bus signals through named ports across direct and regenerated models.
- The [Apple II CLI](https://github.com/circtio/circt-docs/blob/main/docs/cli.md#examples-apple-ii-command) now accepts the runner's Ruby, IR and CIRCT mode names. Existing `--mode hdl` commands select Ruby or the requested native IR backend.
- Updated RISC-V docs to include xv6 compatibility coverage and direct commands for `xv6_readiness_spec` and `xv6_shell_io_spec`.
- All [web simulator presets](https://github.com/circtio/circt-docs/blob/main/docs/web_simulator.md#simulation-workers) now run the hardware clock in a worker on supported browsers. The schematic uses separate workers for layout and drawing. Hidden panels stop rendering while requested traces continue to record.
- The [signal viewer](https://github.com/circtio/circt-docs/blob/main/docs/web_simulator.md#panel-visibility-and-tracing) can now export sampled board pins from Arcilator and Verilator alongside the existing Rust tracing support.
- Updated top-level README documentation links/descriptions to include RISC-V + xv6 workflow guidance.
- Clarified `.gitignore` intent for local `examples/riscv/software/bin/` xv6 build outputs.

## [1.0.0] - 2025-01-18

### Added

- Initial stable release as a Ruby gem
- Gate-level HDL simulation with signal propagation
- MOS 6502 CPU implementation (behavioral model)
- HDL export to Verilog
- Interactive terminal GUI (TUI) for debugging
- Diagram generation (SVG, PNG, DOT formats)
- Component library:
  - Logic gates (AND, OR, XOR, NOT, NAND, NOR, XNOR, Buffer, Tristate)
  - Arithmetic (Adder, Subtractor, Multiplier, Divider, ALU, Comparator)
  - Sequential (D/T/JK/SR flip-flops, Register, Counter, ProgramCounter)
  - Combinational (Mux, Demux, Decoder, Encoder, BarrelShifter)
  - Memory (RAM, ROM, RegisterFile, Stack, FIFO)
- Gate-level synthesis for 53 HDL components
- Parallel test execution support
- Apple II terminal emulator demo
