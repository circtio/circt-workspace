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
- [x] Regenerate the editable designs. Limit Python to Slang source extraction, and preserve explicit unsupported and fixed configurations.
- [ ] Compare fresh hardware against original RTL using the extended CPU jobs.
- [x] Run the shared backend matrix, saved models and direct C execution. Test invalid handles, worker failures and cache identity.
- [x] Verify prebuilt platform libraries and a locked source fallback. Check isolated packages, documentation and pins.
- [ ] Run long CPU and browser suites in [integration CI](https://github.com/circtio/circt-workspace/actions/workflows/tests.yml?query=branch%3Acodex%2Fnative-core).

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
- The first Linux SDK workflow ran an IRB release that already loaded Fiddle. The test now checks what the DSL adds. Reproduced a macOS installation-path mismatch with a symlinked temporary directory and verified package identity by filesystem object. The isolated package rejects changed binaries and headers. The Linux and Apple Silicon workflows passed, including a live native Arcilator session on each platform.
- The release compiler produced byte-identical RHDP artifacts and matching debugger metadata for all five browser inputs from a fresh cache. Tests of the new compiler outputs caught stale widget models and presets. Regenerated both and reran the tests, including 879 browser unit tests and three standalone widget scenarios in Chromium.
- Fresh compiles of the 54-module ao486 and 490-module S1 designs matched their shipped browser ABI and hierarchy records. Each started with editable Ruby and passed through FIRRTL. Fifteen standalone packaging tests checked these comparisons and their failure paths.
- Linux verification passed 76 Rust tests, Clippy, 2 CMake protocol tests, 2,488 short Ruby examples, 85 targeted compiler examples, 25 local gem installations and all 40 frontend and backend combinations over 520 pin vectors.
- All 27 ownership, construction and wrapper tests passed. A duplicated Ruby view no longer releases another view’s design during garbage collection. Async exceptions queued at the return from Fiddle now reach the caller after the C reply is released or the design has a Ruby owner. The independent Ruby interpreter and the generator agreed with the C width API on 368 operand and operator combinations.
- A plain Ruby shell failed to start when the compiler checkout existed but was empty. Ruby and IRB now work before the compiler is installed. Explicit source builds still reject missing files.
- The C register client and a separate Ruby process replayed the same saved artifacts on all five engines. A model prepared for another client uses its exact platform label. The Ruby loader continues to reject targets it did not request.
- Chromium verified the embedded Ruby terminal, editor, dual SPARC64 display and five-stage RISC-V pipeline including UART input.
- A cold run of each of the Rust compiler, Verilator and Arcilator Game Boy builds reached 57,332,728 dots. Title, menu and level one showed the expected displays. All nine checkpoint restores agreed with the continuous machines for another 1,024 dots.
- The RV32 pipeline check caught a stale model ID. Recompiling updated the model and its TypeScript binding while leaving the UART image identical. The production check verified 12 browser simulators. Rebuilding with the release compiler produced the same binaries and plans. All 176 widget source references resolved to the pinned SDK and example files.

## Compilation measurements

These are Linux CPU milliseconds for the parent and children, using the median of seven alternating single-CPU samples. The previous SDK and host were `1c8c5ac` and `abc955a`. The first native build measured here used `68549ce` and `932e219`. Both versions used Ruby 3.3.9, the pinned tools and the same Rust interpreter. The initial call in a new Ruby process reads FIRRTL and builds an interpreter model in an empty cache. A second call lowers the same FIRRTL and opens the existing model. Model creation time is included in the initial measurement.

| Input | Initial, previous | Initial, Rust core | Repeat, previous | Repeat, Rust core | Model creation, previous | Model creation, Rust core |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Bridge register | 684 | 878 | 313 | 411 | 11.5 | 3.9 |
| riscv-mini simple Core | 858 | 905 | 467 | 491 | 49.2 | 8.5 |

Generating a plan from verified hardware got faster. End-to-end compilation still costs more CPU on both inputs. Sample times varied during parallel builds. The counter and six program fixtures matched across 2,767 simulated cycles. MLIR, bytecode, source maps and RHDP execution payloads also matched. Only the cache identity and its checksum differ in the plan header.

A Linux execution trace showed one additional process per ordinary FIRRTL lowering. The isolated worker runs the CIRCT passes after parsing. The pinned C API lacks `strip-om` and `strip-emit`, so the core also invokes `circt-opt` to run the exact projection. Two compilations in one process now check each compiler version once and verify identical MLIR once. Reusing a design or reopening an already-built model avoids lowering.

## Risks and mitigations

Keep CIRCT handles inside a worker to avoid symbol collisions and terminate failed requests cleanly. Reject damaged and stale artifacts before use. Check both bytecode and source mapping, including top selection and memory presets. Check performance on shared expressions and large hierarchies. Compare the pure Ruby reference and independent expected values at each edge. Write failures and pending platform checks here before proposing integration.

## Approval boundary

Use short local checks, then the full integration workflow with native imports enabled. Test both riscv-mini configurations, ao486, W1, chip8 including 32 strands and a hardware edit, the two Game Boy designs and the existing board and browser regressions. Do not promote a workspace pin to main until the component revisions and checks have been reviewed.
