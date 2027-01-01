# Shared native hardware compiler

**Status** In progress on `codex/native-core`. Each repository stays on its own development branch. Promotion to the default branches requires separate approval. No releases are included.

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
- [x] Compare fresh hardware against original RTL using the extended CPU jobs.
- [x] Run the shared backend matrix, saved models and direct C execution. Test invalid handles, worker failures and cache identity.
- [x] Verify prebuilt platform libraries and a locked source fallback. Check isolated packages, documentation and pins.
- [x] Run long CPU and browser suites in [integration CI](https://github.com/circtio/circt-workspace/actions/workflows/tests.yml?query=branch%3Acodex%2Fnative-core).
- [x] Verified the final parallel regression suite after the concatenation fixture update. All 11 jobs passed at [680eee30](https://github.com/circtio/circt-workspace/actions/runs/52908566700), including 6,929 parallel examples.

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
- The RV32 pipeline check caught a stale model ID. Recompiling updated the model and its TypeScript binding while leaving the UART image identical. The production check verified 12 browser simulators. Rebuilding with the release compiler produced the same binaries and plans.
- 28 local Chromium tests passed on the production build, covering worker and input switching, Game Boy checkpoint restore, widget controls, live signals, the two W1 cores and the RV32 UART. The 176 external widget source anchors resolve across 16 files.
- All eight component workflows passed on the development branches. The workspace verifier confirmed 14 submodule revisions and 2,444 documentation links in 168 guides. An isolated SDK snapshot passed the build target and reference shell checks.

## Extended integration checks

The [first integration run](https://github.com/circtio/circt-workspace/actions/runs/52891895923) found a redundant concatenation in the final regression suite. The extended CPU, backend and browser comparisons passed.

- The package job installed all 25 gems. The reference jobs passed on Ruby 3.1 and 4.1 with the tool search path disabled. A C client and the Ruby SDK replayed the same register model on interpreter, JIT, compiler, Arcilator and Verilator.
- Both MiSTer board comparisons reached the DOS prompt and executed `VER` and `ECHO`. The run with a single Backspace took 21,650,000 guest cycles. Waiting 37 BIOS ticks took 80,890,000 cycles.
- Both complete T1 machines passed `red_pcr_pic` in 12,652 cycles and `tso_fs8cvs` on 32 strands in 27,168 cycles with 21,053 retirements. A deliberate edit to a reserved PCR bit in the Ruby tree changed the expected branch and produced the expected bad trap on strand 0.
- The same T1 executables passed `red_tlb` in 250,974 cycles, `fitod_rnd_near` in 10,835 cycles and `fitos_rnd_near` in 16,569 cycles.
- Both riscv-mini configurations matched independently emitted Chisel RTL. The fresh ao486 and SPARC64 hardware checks and the 240-module SPARC64 boot comparison passed.
- The desktop tests, 75 packaged Chromium tests, live terminal checks and reproducible web build passed.

The first parallel run had one failure in 6,928 examples. The fixture sliced a 20-bit word into individual bits and reassembled it in the same order. CIRCT folded this to a wire and the simulated word was correct. The test expected the Rust generator to emit twenty separate operations. Coverage now includes both the identity case and a bit reversal that requires twenty distinct slices. Both cases check all one-hot inputs. The 103 focused examples passed. The compiler job also runs these two cases before the expensive end-to-end checks.

The development branches include the six machine labels and book links introduced upstream during the run. They retain the regenerated models, source links and checkpoints. The refreshed preset files matched a clean generation.

## Compilation measurements

These are median Linux CPU milliseconds for the parent and its children, measured over 21 paired trials on a single CPU with no parallel builds or browser tests. The order alternated within each pair. The previous SDK and host were `1c8c5ac` and `abc955a`. The native SDK and host were `30a31dd` and `7bdc3ff`. Both versions used Ruby 3.3.9, the pinned tools and the same Rust interpreter. The initial call in a new Ruby process reads FIRRTL and builds an interpreter model in an empty cache. A second call lowers the same FIRRTL and opens the existing model. Model creation time is included in the initial measurement.

| Input | Initial, previous | Initial, Rust core | Repeat, previous | Repeat, Rust core | Model creation, previous | Model creation, Rust core |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Bridge register | 822 | 892 | 382 | 443 | 18.8 | 4.4 |
| riscv-mini simple Core | 1,010 | 1,041 | 512 | 588 | 45.9 | 9.3 |

Generating a plan from verified hardware used 77–80% less CPU. The first compilation took 3–9% more CPU and a repeat took 15–16% more. There was substantial variation between samples on this shared machine. These timings describe compilation and model creation. The counter and six program fixtures matched across 2,767 simulated cycles. MLIR, bytecode, source maps and RHDP execution payloads also matched. Only the cache identity and its checksum differ in the plan header.

A Linux execution trace showed one additional process per ordinary FIRRTL lowering. The isolated worker runs the CIRCT passes after parsing. The pinned C API lacks `strip-om` and `strip-emit`, so the core also invokes `circt-opt` to run the exact projection. Two compilations in one process now check each compiler version once and verify identical MLIR once. Reusing a design or reopening an already-built model avoids lowering.

## Risks and mitigations

Keep CIRCT handles inside a worker to avoid symbol collisions and terminate failed requests cleanly. Reject damaged and stale artifacts before use. Check both bytecode and source mapping, including top selection and memory presets. Check performance on shared expressions and large hierarchies. Compare the pure Ruby reference and independent expected values at each edge. Write failures and pending platform checks here before proposing integration.

## Approval boundary

Use short local checks, then the full integration workflow with native imports enabled. Test both riscv-mini configurations, ao486, W1, chip8 including 32 strands and a hardware edit, the two Game Boy designs and the existing board and browser regressions. Do not promote a workspace pin to main until the component revisions and checks have been reviewed.
