# Editable HDL imports

**Status** In progress, 2026-12-30. All changes stay on feature branches pending merge approval.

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
- [ ] **SPARC64 after ao486.** Exercise both W1 and the dual-core s1_top configuration.
  Compare the 190-file inventory, 240 directly covered modules and the full elaborated
  hierarchy. Test FIFO capacity, forwarding, resets, all single-worker benchmarks,
  both hardware strand witnesses, the exact shared-memory protocol, corrupted data
  and missing-core failures. Check each acknowledged Wishbone transfer.
- [x] **Chisel.** Fail on an untranslated upstream riscv-mini Core first. Raise the
  two elaborated RV32I configurations separately. Exercise register file timing,
  the simple program and all 41 upstream ISA tests against independent simulation.
- [ ] **Web after native comparisons.** Prove the previous builds bypassed Ruby.
  Rebuild both Verilator binaries from the tracked sources and verify the DOS prompt,
  VER, ECHO, two-core results and deterministic replay. Check the desktop bundle,
  corresponding source, license notices, CLI, guides and CI regeneration.

## Verification record

- The pinned host reads the Moore and FIRRTL dialects through the CIRCT C API.
  The Verilog tests compare changed widths with the original RTL in Icarus at
  3, 5, 37 and 65 bits. Initializers and asynchronous resets agree on both
  clock phases at 2, 4 and 39 bits, including a list with reset before clock.
  Edited constant encodings change the state machine. The FIRRTL tests check both read-under-write policies and reject unmodeled IR.
- The 54 ao486 classes regenerate byte for byte. The per-source checks use
  Icarus to cover all 47 source files and two device models. Six programs
  exercised original and raised CPU outputs across both clock phases.
  Rust, Arcilator and Verilator passed the fetch, register and memory checks.
  Editing the multiplier in the checked-in hierarchy changed the x86 store.
- Both SPARC profiles regenerate with complete source manifests. Their
  490 CPU files are identical and shared in the checkout. The cell tests
  exercise 17 parameterized definitions across 264 specializations and
  change SIZE to 131 bits. W1 compiles all 493 modules from Ruby, including
  the additional top and two bus modules. Icarus matches every output
  of its Wishbone fabric at 642 sampling points, including all eight masters,
  all eight targets, simultaneous requests, and reset. The 490-module
  processor and bridge matched 14,533 acknowledgments over seven scenarios
  on the native Rust compiler, Arcilator and Verilator. The 493-module W1
  profile matched the same transfers through its memory adapter in Arcilator.
  The reference in each case is an independent build of the staged CPU RTL.
  A repeat Mandelbrot run after the sieve exposed stale RAM after switching
  guest images. The loaders now clear reused program and stack regions.
- Berkeley riscv-mini at `3eda724c437c73f3192fcbaaf76ae93b5eb870b0` produces
  eight editable classes for each of the area and simple configurations.
  All 41 upstream ISA programs matched the Chisel-emitted Verilator reference
  on each of five candidate backends for each configuration (410 comparisons,
  118,300 cycles). The CLI regenerates both trees before running the comparison.
  A separate test runs both ALUs without gems or an external compiler.
  Comparing the complete core on the Ruby interpreter exposed an early
  clock sample on aggregate inputs and missing behavior dispatch on
  sequential classes. Tests cover both fixes. The two Ruby configurations
  now pass the 41-cycle simple program with gems disabled.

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
