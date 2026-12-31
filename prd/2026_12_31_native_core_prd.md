# Shared native hardware compiler

**Status** In progress on `codex/native-core`. Each participating repository stays on its own branch pending review. No release publication or merge is included.

## Context and goals

Make the shared compiler callable from Rust and C. Preserve Ruby's DSL, independently executable interpreter and source printing. Retain the pinned toolchain for new designs, verified HW/Comb/Seq MLIR, model ABI 1, source map v1 and RHDP v1. Keep LLVM and CIRCT shared libraries outside the calling process. Preserve exact annotated FIRRTL replay, including the explicit latch mode. Defer new REPLs, JavaScript and Rust frontend features and new dialects.

A Linux probe compared six inputs (an asynchronous counter, conditional memory and both original and raised riscv-mini configurations). All six produced the same verified hardware bytes via Rust-driven C API lowering and the current Ruby compiler. Set firtool build mode explicitly to Default before selecting named value preservation. The library defaults to release mode and otherwise discards named wires. Re-exported FIRRTL loses SDK annotations and changes locations. Keep the actual parser input as the replay source.

## Implementation and acceptance checklist

For each phase, reproduce a failing test first, add the implementation, compare against an independent expectation or pre-migration result, and run the corresponding gate before retiring a path.

- [x] Capture the existing Ruby results, model and source-map contracts, shared conformance cases and representative timings. Fail if a native request cannot be completed without Ruby or if a saved model requires the compiler.
- [x] Bind the pinned C API inside Rust workers. Check symbols, layouts, diagnostics and exact hardware bytes for the six fixtures.
- [x] Compare all 15 host operations including errors and port ordering. Retire the two C++ helpers only after native parity.
- [x] Test hardware construction, parameter specialization, controls, memories, aggregates, signed widths and annotation replay. Require a C client to build a design.
- [x] Run the compiled Ruby path with the old emitter disabled. Preserve a completely independent Ruby reference path and tool-free model loading.
- [ ] Regenerate the editable designs and compare fresh hardware against original RTL. Limit Python to Slang source extraction, and preserve explicit unsupported and fixed configurations.
- [x] Run the shared backend matrix, saved models and direct C execution. Test invalid handles, worker failures and cache identity.
- [ ] Verify prebuilt platform libraries and a locked source fallback. Check isolated packages, documentation and pins. Run long CPU and browser suites in CI on the integration branch.

## Verification log

- On 2026-12-31 the baseline Ruby compiler passed 94 selected boundary tests. The new C header initially failed to compile the ownership and incrementer clients. Both now pass, including double-release, undersized-buffer and malformed-input tests.
- The native composition produced identical hardware assembly, verified bytecode, full source maps and zero-key RHDP images for a resettable annotated register, a conditional memory and four riscv-mini inputs. Exact FIRRTL matched across 343 generator comparisons and the larger CPU and board fixtures.
- A typed worker failed to parse a legal bundle field containing a dollar sign. The pinned upstream printer did not quote every bundle name when serializing a dialect type. The worker now restores quoting in the generic parser representation only where required. All eight aggregate tests pass.
- The replacement workers matched all 15 legacy operations byte for byte in the differential fixtures. The C++ sources are retired. The four native construction fixtures also exposed an omitted child input default in pure Ruby. Explicit zero and omitted inputs now have separate tests.
- The standalone C client built a model, released the design and context, and observed the expected register sequence on interpreter, JIT, compiler, Verilator and Arcilator. Ruby session and plan checks passed 27 examples. Synthesis and multi-root checks passed 19 examples after restoring source-backed labels and migrating synthesis.
- The Slang and Moore importer matched 111 reference elaborations. Generated sources and provenance matched ao486, SPARC64 s1_top and W1, OpenSPARC T1 and both riscv-mini configurations. The eight-core T1 comprised 1,369 definitions and 193,578 instances. This checks regeneration. The long execution comparisons remain a separate gate.

- Ruby, FIRRTL, JavaScript and Rust generators passed 40 backend and parameter combinations over 520 vectors. The C ABI passed 193-bit register checks on the three Rust engines. Six wrong-engine pairings were rejected. Twelve concurrent callers completed 960 batches, then released their session during a final set of in-flight requests.
- Source-level and hardware recovery have separate outputs. The source printer preserves generator structure. Fixed configurations can be rebuilt from the hardware graph. The native import guide exercises both from outside Ruby. Two riscv-mini configurations agreed with previously compiled Verilator oracles for all 41 upstream ISA programs and 11,830 cycles per configuration.
- Fixed a model cache hit that returned a different requested filename. Four concurrent builds now publish one immutable result. Invalid names, stale keys, changed source maps and partial builds have explicit failure tests. Worker requests borrow immutable buffers across the Ruby VM lock release.
- Removed redundant executable probes from the Ruby compilation path. Native verification checks executable identity for every lookup, caches up to 128 results within 16 MiB and never caches failures. Portable plan identity ignores editor backups and hidden files. A modified source file changes the identity.
- The pinned macOS LLVM binary only supports x86. Use native Clang to compile Arcilator IR on Apple Silicon and verify its architecture with a live model in the platform workflow. A Linux cross-build produced arm64 Mach-O objects from register, adder and memory fixtures.
- The first Linux SDK workflow ran an IRB release that already loaded Fiddle. The test now checks what the DSL adds. Reproduced a macOS installation-path mismatch with a symlinked temporary directory and verified package identity by filesystem object. The isolated package rejects changed binaries and headers.

## Risks and mitigations

Keep CIRCT handles inside a worker to avoid symbol collisions and terminate failed requests cleanly. Reject damaged and stale artifacts before use. Check both bytecode and source mapping, including top selection and memory presets. Check performance on shared expressions and large hierarchies. Compare the pure Ruby reference and independent expected values at each edge. Write failures and pending platform checks here before proposing integration.

## Approval boundary

Use short local checks, then the full integration workflow with native imports enabled. Test both riscv-mini configurations, ao486, W1, chip8 including 32 strands and a hardware edit, the two Game Boy designs and the existing board and browser regressions. Do not promote a workspace pin to main until the component revisions and checks have been reviewed.
