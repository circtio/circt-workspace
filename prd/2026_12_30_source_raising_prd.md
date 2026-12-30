# Editable HDL imports

**Status** Completed 2026-12-30. The [integration run](https://github.com/circtio/circt-workspace/actions/runs/52725067604)
passed before the [eight-core T1 import](2026_12_30_sparct1_import_prd.md)
and the [full-board ao486 cutover](2026_12_30_ao486_raised_boards_prd.md).
The results below describe that first integration.

## Context and goals

The previous example importers start with flattened or specialized HW dialect operations.
Production runners can read that hardware directly, so existing comparisons can miss a
broken Ruby translation. Preserve control flow and generator expressions before lowering.
The original RTL remains an independent behavioral reference.

## Phases and gates

- [x] **Source interfaces.** First reproduce the missing SDK method and loss of type,
  source span and control flow. Retain typed Moore and Slang information and typed
  CHIRRTL/FIRRTL before lowering. Reject unsupported behavior with source diagnostics.
  Require fresh generated Ruby and changed behavior after a source edit.
- [x] **ao486.** First exercise signed products at widths the importer has never seen.
  Cover the multiplier and its parent, memory primitives and the whole CPU. Reject
  omitted logic. Compare the 47 source definitions, two memory models, fetch and
  writeback traces, compact programs and memory operations. All production backends
  must compile the checked-in Ruby. Preserve the host PC and its peripherals.
- [x] **SPARC64 after ao486.** Exercise both W1 and the dual-core s1_top configuration.
  Compare the 190-file inventory, 240 directly covered modules and the full elaborated
  hierarchy. Test FIFO capacity, forwarding, resets, all single-worker benchmarks,
  both hardware strand witnesses, the exact shared-memory protocol, corrupted data
  and missing-core failures. Check each acknowledged Wishbone transfer.
- [x] **Chisel.** Fail on an untranslated upstream riscv-mini Core first. Raise the
  two elaborated RV32I configurations separately. Exercise register file timing,
  the simple program and all 41 upstream ISA tests against independent simulation.
- [x] **Web after native comparisons.** Prove the previous builds bypassed Ruby.
  Rebuild both Verilator binaries from the tracked sources and verify the DOS prompt,
  VER, ECHO, two-core results and deterministic replay. Check the desktop bundle,
  corresponding source, license notices, CLI, guides and CI regeneration.

## Verification record

- The pinned host reads the Moore and FIRRTL dialects through the CIRCT C API.
  The Verilog tests compare changed widths with the original RTL in Icarus at
  3, 5, 37 and 65 bits. Initializers and asynchronous resets agree on both
  clock phases at 2, 4 and 39 bits, including a list with reset before clock.
  Edited constant encodings change the state machine. The FIRRTL tests check
  both read-under-write policies and reject unmodeled IR. The Verilog tests
  check four-state operands hidden in folded constants, enum members, functions,
  repeated instances and generate choices, including a valid integer override
  with an unused four-state default. CLI checks cover report paths that alias
  a source file, a supplied model or a generated Ruby class.
- Arithmetic tests cover context-sensitive sign and zero extension through
  unary operators, sign casts and mixed expressions. A narrow arithmetic
  shift used to discard high count bits. An implicit resize of a reduction
  raised an exception in Ruby. Both now agree with Icarus using the full
  count and a one-bit reduction result. The packed-array tests cover
  ascending and descending ranges, variable reads and writes, nested bits
  and non-byte strides. Both the Ruby interpreter and a fresh FIRRTL export
  match Icarus. For variable indexed ranges of packed words, the pinned
  Icarus aborts on the original syntax. The independent test uses equivalent
  bit offsets written directly in Verilog for this case.
- A separate arithmetic probe combined 40 expressions across nine pairs
  of input and result widths. Icarus 12 returned zero for the maximum
  65-bit unsigned dividend divided by one, including in a standalone
  Verilog reproducer. With 65-bit inputs and 36-bit results it disagreed
  with Verilator on the same 24 of 154 rows for both designs. Verilator
  5.032 on the original and fresh exports and the Ruby interpreter all
  agreed on all 154 rows. This was a manual check.
- A second round trip through optimized HW dialect exposed an accidental
  feedback loop in the MMU. The Ruby emitter now keeps a dotted instance
  result distinct from every existing wire, including numbered suffixes.
  A two-module regression reproduces it without the large SPARC64 build.
- The 54 ao486 classes regenerate byte for byte. The per-source checks use
  Icarus to cover all 47 source files and two device models. The multiplier
  remains parameterized. The FIFO, memory models and the enclosing CPU
  document their fixed configurations. Every known output bit must agree
  with Icarus. X bits are restricted to startup, specific pipeline depths
  and inactive bus payloads. Those bits must match the two-state reference.
  Six programs exercised original and raised CPU outputs across both clock phases.
  Rust, Arcilator and Verilator passed the fetch, register and memory checks.
  Editing the multiplier in the checked-in hierarchy changed the x86 store.
  On the full PC each of the three native backends booted DOS 6.22 and
  returned the expected version after keyboard input.
- Both SPARC profiles regenerate with complete source manifests. Their
  490 CPU files are identical and shared in the checkout. The cell tests
  exercise 17 parameterized definitions across 264 specializations and
  change SIZE to 131 bits. W1 compiles all 493 modules from Ruby, including
  the additional top and two bus modules. Icarus matches every output
  of its Wishbone fabric at 642 sampling points, including all eight masters,
  all eight targets, simultaneous requests, and reset. The 490-module
  processor and bridge matched 14,533 acknowledgments over 61,651 cycles
  across seven scenarios on the native Rust compiler, Arcilator and Verilator.
  The 493-module W1 profile matched the same transfers through its memory
  adapter in Arcilator.
  The reference in each case is an independent build of the staged CPU RTL.
  A repeat Mandelbrot run after the sieve exposed stale RAM after switching
  guest images. The loaders now clear reused program and stack regions.
  The Rust JIT also matched all 835 acknowledged transfers of the
  3,663-cycle W1 dual-core run and returned 1,027.
  The original boot profile has 492 classes. The 190-file sweep compared
  all 240 original module definitions. The register-file wrapper selects
  its header from the elaborated pins when the original source retains
  alternate thread-count declarations. Verilator 5.020 rejected seven
  Wishbone address overrides written as unsized decimal constants. The
  wrapper now sizes each address with its recorded decode width. Tests
  also reject a value that would truncate. The extra class in the fast-boot
  W1 profile specializes the startup counter. The fetch control wiring test
  follows all four lanes from the register through the mux and inverter.
  The Rust comparison now starts the production runner with an isolated
  Ruby tree. It checks the actual FIRRTL origin and optimization settings
  on the plan passed to the compiler.
- Berkeley riscv-mini at `3eda724c437c73f3192fcbaaf76ae93b5eb870b0` produces
  eight editable classes for each of the area and simple configurations.
  The CLI regenerates both trees before running the comparison. For each
  configuration, 41 upstream ISA programs cover 11,830 cycles against a
  Verilator build of the Chisel-emitted RTL. Five candidates start with
  fresh FIRRTL. Running the Ruby hierarchy directly adds a sixth candidate
  for a total of 492 program comparisons and 141,960 cycles. Every
  sampled cycle matched in the two-configuration run.
  A separate test runs both ALUs without gems or an external compiler.
  Comparing the complete core on the Ruby interpreter exposed an early
  clock sample on aggregate inputs and missing behavior dispatch on
  sequential classes. Tests cover both fixes. The two Ruby configurations
  now pass the 41-cycle simple program with gems disabled.
- The browser builds read the checked-in Ruby for the 54-module ao486 CPU
  and the 490-module SPARC64 processor and bridge. The web verifier compares
  each source digest, FIRRTL, MLIR, emitted Verilog and explorer tree with a
  fresh compilation. It regenerates the C++ wrappers and pin tables, and
  checks both adapters, compatibility code and build settings. Both
  boards initially accepted an edited adapter with stale WebAssembly.
  Regression tests now reject those edits. The rebuilt ao486 binary
  remained byte-identical. A separate audit covers 95 build inputs and
  12 other WebAssembly simulators. The SPARC64 source archive contains the RTL, patches, raised
  Ruby, build inputs, scripts and license notices.
- All 752 web unit tests, 47 packaged Chromium tests and the embedded Ruby
  terminal test passed. The browser exercised DOS keyboard and line input,
  `VER`, `ECHO`, pause, step and reset. The SPARC64 guest verified a distinct
  result from each core and the final shared-memory result of 1,027.
  The terminal test checks a vector length and a computed width under two
  sets of parameter overrides. It caught a difference between mruby and
  MRI when transforming a hash.

## Acceptance, risks and boundaries

Tests load only generated component files in a clean process. Changes to them must
invalidate cached compilation. Build from original inputs into temporary directories
and compare regenerated trees in CI without overwriting the editable checkout.
Preserve the reference revisions, patch profiles and explicit external model bindings.
Report fixed configurations, startup unknowns and unsupported X/Z-dependent behavior.
Do not infer a working system from file counts, normalized IR or successful parsing.
Use focused tests while iterating, then explicit hardware gates with no silent skips.

The full FPGA peripherals, recovering arbitrary Scala generators, general four-state
simulation and extracting a shared native frontend core are outside this change.
