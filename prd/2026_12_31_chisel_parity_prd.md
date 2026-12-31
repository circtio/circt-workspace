# Typed Ruby hardware and Chisel SDK conformance

**Status** Completed 2026-12-31 on `codex/chisel-parity`. The native-core revisions are the baseline. All repositories stay on feature branches pending merge approval.

## Context and goals

The native baseline at `680eee30` passed all 11 integration jobs, including 6,929 parallel examples and the independent CPU comparisons. Its compiler consumes concrete widths and its Ruby API grows addition by one bit. Chisel 7.17.0 supports inferred types and widths, aggregate direction and reusable interfaces. Chisel's plain addition wraps. Provide these capabilities through an opt-in Ruby API and a language-neutral construction contract. Keep existing examples, raised designs, the tool-free Ruby shell and saved model loading intact.

Chisel and Scala are independent test dependencies only. Defer new language clients, a shared interactive interpreter, private and experimental Scala APIs, deprecated APIs and separately maintained SoC projects. Pin changes to existing client previews are allowed. No publication or merges are included.

## Phases and exit criteria

Each phase starts with a failing check, adds behavior, then reruns the check and the surrounding tests. Record results here before checking a phase off.

- [x] Upgrade to the shared firtool-1.162.0 release. Test rejected versions, Linux and Apple Silicon installations, Intel source setup, binding regeneration and preserved replay.
- [x] Compare inferred and explicit width, signedness, literal, reset, enum and arithmetic rules against independent Chisel designs. Exercise both the native path and the pure Ruby shell.
- [x] Verify recursive aggregates, directions, parameters, connection precedence, conditionals and hierarchy. Reject invalid designs with source diagnostics.
- [x] Compare registers, clocks, reset, memory ports, masks and read-under-write behavior. Distinguish unspecified results from deterministic ones.
- [x] Run reusable IP and a packet router under backpressure, arbitration and different configurations. Test conservation, ordering and timing.
- [x] Verify the simulation API, stimulus, reset, randomized tests, failure diagnostics, assertion and coverage output.
- [x] Check advanced features with compatible simulation, formal or export tools and explicit capability diagnostics.
- [x] Verify the stable feature matrix, installed packages, guides, import regeneration, system tests and reproducible browser assets.

## Acceptance and risks

Use upstream Chisel 7.17.0 and the matching Scala compiler plugin for the independent oracle. Keep the existing riscv-mini project's own pinned upstream version. Test independent source implementations, including fresh Ruby elaboration through FIRRTL and verified hardware. Require matching portable traces on Ruby, the Rust interpreter, JIT, native compiler, Arcilator and Verilator. Document startup validity. Reject unsupported four-state behavior. Specialized capabilities require positive evidence from a capable tool and negative evidence on unsupported engines.

Track each stable public capability with its corresponding API and executable evidence. Unsupported rows stay open until resolved or explicitly accepted. Keep existing construction, saved model and ABI readers compatible. Test wide and signed ports without silent truncation. Use focused short checks locally, medium cross-component checks as needed and the complete matrix in CI. Refresh stamps only with their actual generated artifacts.

## Verification record

### Compiler and packaging

- The [native core](https://github.com/circtio/circt-host/actions/runs/52946193320) and [Ruby SDK](https://github.com/circtio/circt-rb/actions/runs/52946604228) passed on Linux x64 and Apple Silicon. A clean Linux install included `FileCheck` and `circt-bmc` and passed the advanced suite. The pinned release has no shared Intel Mac archive. Documented the source build and checked platform selection. An Intel build remains unverified.
- The Rust workspace passed 91 tests including the normally ignored tests. Regenerated C bindings matched, Clippy passed, and a 193-bit model saved by C replayed in Ruby on each of the five native engines. The old builder, all 15 worker operations and both construction formats remain covered.
- Installed 17 SDK gems and eight example gems in isolation, checked a Linux platform gem and exercised the Ruby interpreter without compiler tools. The existing cross-language matrix passed 40 frontend and backend combinations across 520 vectors.

### Independent behavior

- [ChiselSim](https://github.com/circtio/circt-conformance/actions/runs/52949948914) generated 2,210 observations across ten circuits using Chisel 7.17.0, Scala 2.13.18 and Verilator. All six engines matched, including the signed minimum, wrapping negation, mixed signed products, pipeline fill, conditional locks, explicit release and a reset pulse between independent clock edges. The reference circuits have no dependency on the Ruby implementations. A separate replay with the reset pulse removed failed at the first affected row with 104 instead of 165.
- Comparisons exposed reversed MixedVec packing, wrong mux-cell input order and a Verilator keyword collision. Kept regressions for each. Diagnostics also cover undriven leaves, incomplete interfaces, invalid enum codes, clock kinds, truncation and unknown constants.
- Router scoreboards delivered 185 and 158 packets in order in the two configurations on all engines. A local queue sweep exercised 56 combinations of depth, pipelining, empty bypass and storage in Ruby and eight single-entry configurations on each compiled engine.
- A clock raised during a settle-only evaluation exposed different sampling behavior in the engines. The test harness now preserves clock-as-data while controlling storage edges. The independent comparisons use ordinary, uninstrumented FIRRTL exports.

### Verification and tools

- Exercised timeout, seed replay, VCD capture, nested checks, coverage, temporal failures and reset. Verilator ran linked DPI and external RTL. Icarus verified force and release. The bounded prover accepted a correct guarantee and reported counterexamples for both a bad implementation and a bad caller.
- Dynamic file names exposed an illegal HW string assignment in optimized SystemVerilog. Preserving both uses of the formatted name during lowering fixed it. Verilator wrote and flushed exactly the two expected files.
- The source check compares all 289 inventory entries with the pinned Chisel source archive. The workspace resolves 49 capability groups, 165 public Ruby entry points and 33 test references.
- The touched RSpec files passed 435 examples. The workspace guide check verified 2,469 links including cross-repository links to the feature branches. Development tools are stubbed in the status-format tests and probed separately on a real installation.

### Existing systems

- Regeneration matched the checked-in sources and provenance for ao486 (54 Ruby files), S1 (490), W1 (493) and eight-core OpenSPARC T1 (1,369). Both riscv-mini configurations matched their pinned upstream generator with the project's own Chisel and Java versions.
- The new FIRRTL reader rejected variadic concatenation in version 5.1. The legacy producer now emits balanced binary concatenations. Browser tests also exposed a newer LLVM optimizer hint and an extra standalone Arcilator driver. Native and browser model builds now select the same embedded evaluation interface.
- Both standalone source archives rebuilt their checked-in WebAssembly binaries byte for byte. Checked the source locations for 176 widget links and reproduced the five browser models and metadata with a release build.
- The production bundle check verified 12 simulator binaries and the Game Boy firmware, cartridge and checkpoint set. The compiler, Arcilator and Verilator reached the same title, menu and first level. Each checkpoint restored on a separate simulator and reproduced the next 1,024 dots.

## Integration

`bundle exec rake packages:verify` checked all 14 pinned projects together. The [workspace workflow](https://github.com/circtio/circt-workspace/actions/workflows/tests.yml?query=branch%3Acodex%2Fchisel-parity) runs the long system tests on the feature branch. Its compiler job checks the handwritten generators alongside the CPU jobs. The [standalone web workflow](https://github.com/circtio/circt-web/actions/runs/52951166210) uses the same browser assets. Check the results for the proposed revisions before merging.
