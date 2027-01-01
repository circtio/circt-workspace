# Typed Ruby hardware and Chisel SDK conformance

**Status** Completed on the feature branches on 2027-01-01. The parity work completed on 2026-12-31. The latest integration includes the MNIST simulator changes from `main`.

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

- The [native core](https://github.com/circtio/circt-host/actions/runs/52968027385) and [Ruby SDK](https://github.com/circtio/circt-rb/actions/runs/52968094715) passed on Linux x64 and Apple Silicon. A clean Linux install included `FileCheck` and `circt-bmc` and passed the advanced suite. The pinned release has no shared Intel Mac archive. Documented the source build and checked platform selection. An Intel build remains unverified.
- The Rust workspace passed 95 tests including the normally ignored tests. Regenerated C bindings matched, Clippy passed, and a 193-bit model saved by C replayed in Ruby on each of the five native engines. The old builder, all 20 worker operations and both construction formats remain covered.
- Installed 17 SDK gems and eight example gems in isolation, checked a Linux platform gem and exercised the Ruby interpreter without compiler tools. A separate Ruby 3.1.2 run with an empty tool path passed the portable scripts, the buffered adder, the queue and both packet routers. The existing cross-language matrix passed 40 frontend and backend combinations across 520 vectors.

### Independent behavior

- [ChiselSim](https://github.com/circtio/circt-conformance/actions/runs/52968030934) generated 2,210 observations across ten circuits using Chisel 7.17.0, Scala 2.13.18 and Verilator. All six engines matched, including the signed minimum, wrapping negation, mixed signed products, pipeline fill, conditional locks, explicit release and a reset pulse between independent clock edges. The reference circuits have no dependency on the Ruby implementations. A separate replay with the reset pulse removed failed at the first affected row with 104 instead of 165.
- Comparisons exposed reversed MixedVec packing, wrong mux-cell input order and a Verilator keyword collision. Kept regressions for each. Diagnostics also cover undriven leaves, incomplete interfaces, invalid enum codes, clock kinds, truncation and unknown constants.
- A separate arithmetic sweep covered 1,736 combinations of nonzero three-bit and five-bit signed operands and eight shift amounts on every engine. Compared division, remainders, wrapping, widening, bit operations and shifts with integer results. A second sweep tested 1-, 3-, 6- and 13-bit data paths across all 16 rotation amounts, including one-hot conversions, Gray encoding, scans, counts and carry-save addition. Each engine matched all 14,719 specified results.
- Router scoreboards delivered 185 and 158 packets in order in the two configurations on all engines. A local queue sweep exercised 56 combinations of depth, pipelining, empty bypass and storage in Ruby and eight single-entry configurations on each compiled engine.
- A clock raised during a settle-only evaluation exposed different sampling behavior in the engines. The test harness now preserves clock-as-data while controlling storage edges. The independent comparisons use ordinary, uninstrumented FIRRTL exports.

### Verification and tools

- Exercised timeout, seed replay, VCD capture, nested checks, coverage, temporal failures and reset. Verilator ran linked DPI and external RTL. Icarus verified force and release. The bounded prover accepted a correct guarantee and reported counterexamples for both a bad implementation and a bad caller.
- Dynamic file names exposed an illegal HW string assignment in optimized SystemVerilog. Preserving both uses of the formatted name during lowering fixed it. Verilator wrote and flushed exactly the two expected files.
- An odd bus address selected a nonexistent entry in one-element vectors and memories. The tool-free reference originally missed 32 of 48 reads and writes. A compiled write-first read returned `768` instead of `769`. ChiselSim selected entry zero for all addresses. Using zero in both forms of the Ruby generator fixed the issue. All 144 storage rows now include independent one-lane and one-word results and pass on all six engines.
- The source check compares all 289 inventory entries with the pinned Chisel source archive. The workspace resolves 49 capability groups, 165 public Ruby entry points and 33 test references.
- The touched RSpec files passed 435 examples. The workspace guide check verified 2,469 links including cross-repository links to the feature branches. Development tools are stubbed in the status-format tests and probed separately on a real installation.

### Existing systems

- Regeneration matched the checked-in sources and provenance for ao486 (54 Ruby files), S1 (490), W1 (493) and eight-core OpenSPARC T1 (1,369). Both riscv-mini configurations matched their pinned upstream generator with the project's own Chisel and Java versions. Six directed ISA programs per configuration produced 1,743 identical cycles in each Verilator comparison.
- The new FIRRTL reader rejected variadic concatenation in version 5.1. The legacy producer now emits balanced binary concatenations. Browser tests also exposed a newer LLVM optimizer hint and an extra standalone Arcilator driver. Native and browser model builds now select the same embedded evaluation interface.
- Both standalone source archives rebuilt their checked-in WebAssembly binaries byte for byte. All 15 board provenance examples, 62 board component tests, three wave RAM tests and six RV32 pipeline tests passed. Checked the source locations for 176 widget links and reproduced the five browser models and metadata with a release build.
- The production bundle check verified 12 simulator binaries and the Game Boy firmware, cartridge and checkpoint set. The compiler, Arcilator and Verilator reached the same title, menu and first level. Each checkpoint restored on a separate simulator and reproduced the next 1,024 dots. Each backend reached the same display on frame 801.

## Integration

`bundle exec rake packages:verify` checked all 14 pinned projects together. The [workspace workflow](https://github.com/circtio/circt-workspace/actions/workflows/tests.yml?query=branch%3Acodex%2Fchisel-parity) runs the long system tests on the feature branch. Its compiler job checks the handwritten generators alongside the CPU jobs. The [standalone web workflow](https://github.com/circtio/circt-web/actions/runs/52994530751) uses the same browser assets. Check the results for the proposed revisions before merging.

### Integration follow-up

The first [integration run](https://github.com/circtio/circt-workspace/actions/runs/52951260980) exposed three packed SystemVerilog regressions. On FIRRTL 5.1, a balanced concatenation introduced a common subexpression with another output and CSE dropped the latter's source location. In the memory cases the new SystemVerilog emitter spilled a constant array initializer to a wire. Icarus rejected the aggregate syntax. Disabling optimization only exposed an undriven value at time zero.

The native exporter now keeps source locations on output declarations and reads result locations after common subexpression elimination. SystemVerilog generation packs initialized array registers on an export copy. The canonical hardware keeps its array types. The entire affected integration group passed locally with 237 examples and no failures.

Regenerating the browser models then exposed a 128-bit register update for Game Boy wave RAM. The scheduler now checks the enable, address, data and hold behavior of every lane before replacing the update with a byte write. All 28 scheduler examples passed, including the 16 addresses with writes enabled and disabled and four incorrect layouts that must be rejected. A small boot program reads the preset bytes from FF30 through FF3F, updates all 16 in a permuted order and reads them back on each of the three WebAssembly engines. Five state captures matched between scheduled and ordinary Verilator evaluation. A negative check swapped adjacent addresses and failed on all three engines.

The broader code generation run exposed one more exact FIRRTL fixture and three timeouts during concurrent builds. Updated the fixture to require the output location as well as the connection location. Separate text and bytecode examples kept all the checks and passed in 2.1 and 6.1 seconds under the original ten-second limit. The three-word memory test and the test with 50,000 unused assignments also passed separately under their original limits. The same-seed rerun against the release build passed all 825 code generation examples in 11 minutes and 46 seconds.

The [second integration run](https://github.com/circtio/circt-workspace/actions/runs/52960568637) caught a register lookup failure before the first simulation step. A port's source label could hide the register name when collecting source locations. The private worker protocol now returns output locations separately. The source map combines the locations when displaying the signal. A shared reset register with two output labels preserved all three locations and the value `0xfffc` after a bytecode round trip. The ten native plan examples passed with CI seed 47148. The public C ABI and saved model format are unchanged.

The same run stopped 51 ao486 comparisons while compiling their shared, independent Verilog reference. Replaying the identical intermediate bytecode with automatic clock port inference enabled reproduced 12 invalid casts of multi-bit data to a clock. Keeping the declared Verilog port types allowed the reference to compile while the registers retained explicit internal clock conversions. The test suite now checks a leaf with 80 data inputs and a clock, as well as callers that explicitly request clock ports. The local compiler job replay passed all 278 examples with seed 47148. All 176 ao486 import examples, including the slow comparisons, then passed locally with seed 36607. The independent program checks ran Game of Life, Mandelbrot, prime sieve and both multiply-and-store programs on Arcilator, the Rust compiler and Verilator.

The full ao486 DOS test separately exposed a compiler mismatch in the standalone Arcilator runner. Clang 19 could not parse the `nocreateundeforpoison` attribute emitted by the pinned toolchain. The installer now checks for `opt` and `llc` in the CIRCT distribution, and the runner uses those exact binaries for optimization and code generation. The Rust compiler, Verilator and Arcilator all booted MS-DOS 6.22 and accepted keyboard input. Arcilator also passed the reset vector and BIOS check. The 64 focused dependency and ao486 examples passed.

Apple II and SPARC64 also preferred the system compiler on macOS. A cross-compile of the Apple II model with Clang 19 failed at the same attribute. Both runners now select `llc` first and pass the Apple Silicon target triple. All 25 runner and build examples passed, including the macOS command checks. Linux also passed the full S1 Arcilator build and 19 Apple II examples, including the program counter and register comparison against Verilator.

The browser provenance check caught the change to the ao486 runner. Rebuilding the board produced the same WebAssembly, port map and hierarchy and updated only the source hash and the corresponding provenance digest. The fresh compilation of all 54 modules matched. All 15 provenance and 56 ao486 browser component checks passed.

The [third integration run](https://github.com/circtio/circt-workspace/actions/runs/52981116928) passed the native and browser comparisons but failed on `require 'rhdl'` in the terminal. A fresh WebAssembly build reproduced the error. The embedded mruby lacks the `Regexp` class that typed generators use for format and identifier validation. Keep the terminal on the existing component API. Standard Ruby still loads the typed API even in minimal mode. Rebuilt both interpreters from the gem sources and verified the production terminal in Chromium, including parameter overrides and persistent sessions. The tool-free Ruby and IRB tests also passed. Rechecked all 25 installed packages with the [updated Ruby SDK](https://github.com/circtio/circt-rb/actions/runs/52994163793). A fresh extraction of the updated ao486 archive reproduced the same binary and matched the new receipt. All 176 widget links resolved to the expected source lines.

The [fourth integration run](https://github.com/circtio/circt-workspace/actions/runs/52994594059) passed all extended CPU, package and browser checks, including the terminal. The parallel suite reported one failure in 6,953 examples. Icarus 12 aborted on a packed assignment pattern while compiling the valid-bit array in `bw_r_rf16x32`. The isolated core boot test already disabled packed arrays for the MBIST ROM. Selecting this lowering option in the T1 comparison helper covers both designs and keeps the normal export for Verilator. The original Sun RTL, expected values, Ruby raising step and production compiler defaults remain unchanged. Seed 12775 reproduced the failure locally. All 29 examples in the nine suites that share the helper then passed with the same seed, including isolated core boot in all three modes and the JBI Verilator comparison.

The [color-coded compatibility table](https://github.com/circtio/circt-docs/blob/codex/chisel-parity/docs/public/reference/chisel-compatibility.md#reading-the-evidence) separates the standard workflow from specialized execution targets. The verifier checks all 37 green and 12 yellow ratings and the summary totals. Seventeen groups cite independent ChiselSim traces. The seven additional migration, experimental and runtime gaps sit outside the 49 groups. A local negative test rejected eight changes to colors, counts, targets or API names. The [standalone guide check](https://github.com/circtio/circt-docs/actions/runs/53015866703) passed. The workspace checked 2,471 links across 170 guides. The temporary checkout with the additional processor experiments checked 2,562 links across 176 guides.

### Processor integration

The upstream workspace added processor and accelerator examples while the native core and typed API were in development. The original Python implementation of the importer gained ten regression tests after that implementation moved into the native core. Running those tests at workspace revision `305dac4f` against the branch exposed five failures. Generated procedure locations did not match Moore, independent partial writes produced a false latch, a packed connection introduced a false combinational loop and constant division in a loop bound was unsupported.

- [x] Match the ten new importer regressions through the native path. Keep the original source and diagnostics checks.
- [x] Check compatibility with the current processor examples and the latest web and documentation changes. Keep the proposed revisions separate from `main`.

The Slang adapter records the enclosing generate blocks and source span of each procedure. Rust checks that a Moore event or write belongs to the procedure before matching a shared block location. Combinational assignments distinguish bits written on every path from bits written on any path. Overlapping drivers, holes in a used range and inferred latches still fail. Packed child connections retain their names unless the importer has to trace individual lanes to resolve feedback. Signed loop constants truncate division toward zero.

A larger 8,193-entry table overflowed the stack in the native request. The importer now walks the alternatives in priority order and joins them in reverse, keeping the first match when wildcards overlap. The 257-entry and 8,193-entry cases both import and run as Ruby. All 79 Verilog source examples passed with seed 28721.

A temporary integration checkout combined the feature branches with `circt-workspace` at `305dac4f`, `circt-rb` at `ca9cc59`, `circt-web` at `334732b` and `circt-docs` at `b437ed6`. It passed 49 processor examples and checked 2,560 links across 176 guides. The unit comparisons with independent RTL covered 8,192 BOOM branch and rename cycles, 65,536 A2O tag vectors, 8,192 OpenSPARC T2 picker transactions, instruction fills in all four ways, both T2 register-file ports and 69,632 NVDLA CMAC pipeline slots.

The full BOOM, T2 and NVDLA regenerations reproduced all 218, 2,755 and 339 modules, respectively. The A2O comparison identified five different specialization numbers in the `tri_rlmreg_p` family. Running both compilers on the same staged input showed that the numbers changed in the Moore modules. For example, `cp2_async_int_latch` instantiates `tri_rlmreg_p_290` on firtool 1.143 and `tri_rlmreg_p_289` on 1.162. Substituting just the five names for diagnosis accounted for every byte in the 932 Ruby modules and every entry in the sorted hierarchy. The importer keeps the compiler's names. The initial regeneration ran in the temporary checkout. A clean `verify --system` on the staged reference then matched every byte including the hierarchy, with the usual importer and no substitutions.

The staged A2O build used different binaries for the upstream source and the full Ruby export. Both matched on the two smoke tests and on 18,711 events across all 63 sweep cases. The staged browser input matched this export in both FIRRTL and SystemVerilog. Chromium also ran the BOOM and NVDLA experiments and the complete eight-core T1 barrier test in the temporary checkout. The T1 worker reported 32 good traps and 128 stores at 27,168 clocks. All 129 L2 byte checks passed. The branch reconciliation below brings those projects and their validated assets into the feature branches.

Fresh FIRRTL and SystemVerilog exports for all five experiments matched the browser build inputs. Across BOOM, A2O, T2 and NVDLA, separate Verilator builds of the upstream RTL and the Ruby export agreed on 74,795 events from 345 cases. All six browser checks passed for the desktop and mobile layouts, including the T1 barrier. Ten additional program checks passed in the combined production bundle.

## Reconcile the feature branches with main

**Status** Completed on `codex/chisel-parity` on 2026-12-31. The original [parity revision](https://github.com/circtio/circt-workspace/actions/runs/53016634058) passed 11 jobs including 6,953 parallel examples. The following integration work brings the subsequent changes from `main` into these feature branches. Changes to `main` and publication remain separate decisions.

The feature branches now include the workspace at `80e56e86`, the Ruby SDK at `ca9cc59f`, the guides at `e14508f2` and the simulator at `334732b8`. Each merge preserved both lines of history. The resulting workspace combines the native importer, typed frontend and processor examples with the version and source checks for each distributed artifact.

- [x] Review the four delete/modify conflicts from the Python importer. Exercise the corresponding native tests, the merged CLI, installed gems and standalone guides. Keep the original generated-process and lane checks and the expanded ROM regression.
- [x] Reproduce the A2O specialization change and check the complete Ruby tree against a fresh import. Validate all four processor examples and enable their extended CI comparisons on this branch.
- [x] Reconcile the simulator assets. Resolve widget links from the new pins, rebuild the ao486 source archive, verify fresh processor exports, check the production bundle and run real browser programs.
- [x] Pin the reconciled components and verify the integration from an independent checkout. Check that all upstream heads are ancestors of the proposed revisions. Require the complete workspace workflow before merge approval.

A content-only merge can leave old FIRRTL, SystemVerilog, source archives or browser digests. Validate generated artifacts against the current sources and keep the original, independent Verilog oracles. The upstream Python importer has been superseded. Retain the Slang adapter and the native implementation with the tests from both branches.

The merged importer regenerated the entire A2O tree from the IBM reference at `d8d9fb6a`. The 932 Ruby modules and the hierarchy match the independent integration checkout byte for byte. Renaming five specializations and sorting the module lists accounts for the entire difference from `main`. All 79 importer tests and 159 processor and CLI tests passed. Icarus agreed with the Ruby exports on 8,192 BOOM cycles, 65,536 A2O tag vectors, 8,192 T2 picker transactions, T2 fills and register-file reads, and 69,632 NVDLA pipeline slots.

A clean checkout with `LC_ALL=C` exposed an encoding error in the shared component loader. The A2O files include UTF-8 copyright notices, and Ruby had used the process locale before scanning the source. The loader now reads UTF-8 explicitly. A new demo test reproduced the exception before the fix. Afterward all 165 loader, processor and CLI examples passed, and BOOM, A2O, T2 and NVDLA ran with an ASCII locale, RubyGems disabled and no external commands on `PATH`.

The independent checkout fetched all 14 pinned components. The checks covered 2,562 links across 176 guides, 49 Chisel capability groups, 165 public APIs and 33 test references. An IRB session exercised an eight-cycle queue trace without loading native code. The Ruby package tests exercised all 25 local gems.

The refreshed widget catalog resolves 176 links to 16 source files. The standalone ao486 archive reproduced its binary, metadata, hierarchy, source archive and browser bindings byte for byte. Fresh exports of BOOM, A2O, NVDLA, T1 and T2 matched the inputs used to compile their WebAssembly models. Repackaging those builds changed only the T2 guide and its checksums relative to the integration checkout. The production build verified the simulator binaries and Game Boy checkpoints. Chromium exercised the processor demos, Game Boy, ao486, the embedded widgets and the rebuilt Ruby terminal.

The integration workflow runs the four new hardware comparisons and workload sweeps on the feature branch, alongside the existing CPU, Sun diagnostics and cross-backend tests. Follow the run in [GitHub Actions](https://github.com/circtio/circt-workspace/actions/workflows/tests.yml?query=branch%3Acodex%2Fchisel-parity). These changes remain on the feature branches pending approval.

### MNIST integration

**Status** Completed on the feature branches on 2027-01-01.

The [first reconciled workspace](https://github.com/circtio/circt-workspace/actions/runs/53054051650) passed 15 jobs, including 7,004 parallel Ruby examples. All 895 web core and component tests passed locally, including the tests requiring generated assets and the complete live T1 model.

During that verification, the workspace at `f447ffc6`, guides at `d268ae4` and simulator at `0fb8963` added the five-layer MNIST network. The existing feature binary lacks the classifier interface. The incoming binary uses a different FIRRTL and SystemVerilog export. Neither binary alone represents the combined design.

- [x] Rebuild the board with the current Ruby export and upstream classifier inputs. Check the helper digests for all five boards and reproduce the NVDLA binary from the packaged source.
- [x] Check the filter and classifier with the independent reference, fresh exports, browser worker and packaged simulator. Keep the raw image input independent of the expected labels.
- [x] Verify guides, resolved pins and a fresh checkout. Include the asset-dependent web tests in the workspace workflow.

The implementation and dataset provenance are recorded in the [MNIST plan](2027_01_01_nvdla_mnist_prd.md).

The new source archive reproduces the MNIST WebAssembly binary and port map byte for byte. The other four boards use the same hardware, WebAssembly and archives as the preceding revision. Only their packaging helper digests changed. All 39 targeted Ruby tests passed. The merged documentation passed 2,570 link checks across 176 guides. Chromium tested drawing at phone width, pausing at the layer interrupt, reading scores back from memory and running the original filters.

The previous workspace run executed the web tests before generating their inputs. That skipped 28 tests and an optional T1 check. The workspace now runs those tests after `web:check`, requires the generated fixtures and enables the T1 check when the full chip8 comparison is selected. The standalone and local short test defaults stay unchanged.

Independent native builds of the NVIDIA RTL and the Ruby design matched on 120,928 events across the ten digits and twelve filter inputs. The native build and the browser archive use the same FIRRTL and SystemVerilog. The independent calculation on the full test split reproduced the score digest in the MNIST plan. The browser model matched all ten scores on each of the first twelve test images.
