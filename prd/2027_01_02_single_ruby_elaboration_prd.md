# One Ruby elaborator with optional hardware types

**Completed · 2 January 2027**

## Context, goals and non-goals

Existing classic Ruby hardware source must run and compile unchanged. This includes declarations, parameterized generators, behavior and sequential blocks, memory and hierarchy syntax, and the constants or require paths those files actually use. Verify that the hardware still behaves correctly.

This is the only compatibility commitment. Migrate our own typed-only designs and consumers in the same change. Remove obsolete Ruby entry points, typed-only component classes, alternate construction formats, compatibility serializers and stored fixtures. Generated names, internal model layouts, compiler and simulator APIs, source-map schemas and artifact formats may change. Preserve explicit hardware contracts, including the named pins used by designs. Update tools and tests to consume the new representation.

Keep standalone CRuby simulation in `circt-sim-ruby` and support interactive use in IRB. Remove mruby throughout the project. Browser simulation continues to use compiled WebAssembly models. A future JavaScript frontend can target the same native construction interface. This project does not implement a JavaScript frontend or browser language console.

## Target architecture

```text
   Classic Ruby hardware source, with optional types
                         |
           circt-dsl · one Ruby elaborator
                         |
           One typed definition per module
                   /                 \
      circt-sim-ruby                circt-core
      CRuby and IRB            typed construction
                                        |
                                 Native builder
                                        |
                               FIRRTL 7 and CIRCT
                                        |
                       Simulation, RTL and browser builds
```

Use the current typed definition and value machinery as the foundation. The [verified baseline](https://github.com/circtio/circt-workspace/tree/e4d4dad83dc70e9b7a141b0033815501c7e18751) already has one native FIRRTL writer. It still has two Ruby elaborators. Remove that split at the point where hardware operations are created.

## Ruby syntax

```ruby
class Adder < CIRCT::Component
  input  :a, width: 8
  input  :b, width: 8, type: :uint
  output :sum, type: uint(9)

  behavior { sum <= a + b }
end
```

| Declaration | Meaning |
| --- | --- |
| `input :enable` | Existing one-bit input |
| `input :x, width: :bits` | Existing parameterized width |
| `input :x, width: 8, type: :sint` | Eight-bit signed input |
| `input :x, type: sint(8)` | Same input using a type object |
| `input :lanes, type: vec(4, uint(8))` | Four eight-bit lanes |
| `input :bus, type: bundle(data: uint(8), valid: bool)` | A structured input |

- Make `CIRCT::Component` the main generator class. Keep existing sequential syntax on the same machinery. Expose advanced operations, including clock domains, verification, external modules and reusable interfaces, through the unified API.
- Use one type resolver for ports, wires and state. Resolve symbolic widths and parameter defaults for each instance. Classic declarations without a type retain their existing sizing. An equivalent unsigned annotation must preserve the hardware.
- Reject conflicting widths, unsupported conversions and invalid direction changes at the user's declaration or connection. Use the typed signed operations for extension, comparisons and arithmetic shifts. Preserve explicit casts and classic literal rules.
- Resolve existing vector declarations and the new type constructor by argument shape. Preserve legacy connection hashes, including a pin named `type`. Test nested bundles, flipped fields, vector indices, parameter overrides and repeated instances.

### Component-defined arithmetic

Classic `+` keeps the carry. The expression object dispatches addition through the owning generator, which allows a family of components to choose a different rule.

```ruby
class WrappingComponent < CIRCT::Component
  def self.add(lhs, rhs)
    lhs.add_wrap(rhs)
  end
end
```

Expose `add_full` and `add_wrap` as direct operations that bypass the hook. Resolve the hook at elaboration time. Require a hardware value from the current definition and report recursive dispatch at the source location. Ordinary Ruby arithmetic on generator parameters remains unaffected. The interpreter and compiler consume the resulting operation without implementing the hook separately.

## Phased delivery

### 1. Remove mruby and browser Ruby execution

- Remove the `irb` and `mirb` browser commands, help entries, input modes, bridge, source builder, session handling specific to Ruby, worker, loader and bundled runtime. Keep simulator commands, the terminal renderer, serial consoles, DOS, debugging and hardware simulation workers.
- Delete the require shim, Ruby runtime packaging tasks, `web:mruby`, mruby source downloads, runtime manifests and mruby-only CI steps. Remove mruby branches from the frontend, support and interpreter gems. Retain Emscripten where actual hardware builds require it.
- Remove the desktop prebuild requirement and bundle checks for browser Ruby. Clean stale generated files, including `mruby.js`, `mruby.wasm`, `mirb.js`, `mirb.wasm`, `mirb_worker.js` and `mruby.version.json`. Invalidate affected caches and asset manifests.
- Update active installation guides, web and desktop docs and any affected site instructions. Retire Ruby-terminal tests and replace them with checks for missing runtime assets and working hardware consoles.

**Exit** — Clean and incremental builds, desktop packaging and browser tests run without mruby installed. Neither the distribution nor the browser's network requests contain a Ruby runtime. Standalone CRuby and IRB still work without native tools.

Clean and incremental distributions matched. The clean web output shrank from 165,261,467 to 162,357,357 bytes before rebuilding hardware models. The six removed runtime assets accounted for 2,863,724 bytes. The default JavaScript entry shrank from 538,404 to 535,246 bytes with gzip level 6. The desktop development package matched the web output. The browser checks exercised the CPU8 terminal, editor and workers without requesting a Ruby runtime.

### 2. Establish one declaration and type model

- Use the existing classic hardware corpus as the immutable source baseline. Record its hardware behavior, simulation vectors, port connections, build time, memory use and bundle sizes. Inventory typed-only consumers for migration.
- Convert classic declarations directly into typed records carrying names, directions, unresolved dimensions, defaults, aggregate paths and origins. Bind parameters and assign the resolved type once per specialization.
- Run paired tests for unannotated, partially annotated and fully annotated components. No declaration should require a compiler, external tool or simulator at load time.

**Exit** — Equivalent declarations resolve to the same interface. Parameterized siblings remain independent, and invalid declarations have source-located errors.

The frontend now resolves omitted types, symbolic widths and explicit ground or aggregate types on each specialization. The standalone SDK tests compare the same adder written three ways and exercise defaults, flipped bundles, aliased pins and invalid connections. Installing the frontend alone is sufficient to elaborate an interface.

### 3. Replace duplicate expression and hardware generation

- Build expressions, assignments and control flow with one value class and a single operation graph. Do not create a classic expression tree and then translate it.
- Implement width rules, integer coercion, literals, slices, concatenation, ordered writes, branch priority and the component addition hook. Test `255 + 1`, `255 + 255`, signed shifts, negative literals and chained arithmetic under each addition policy.
- Add sequential edges, resets, holds, latches, register initialization, memories, state machines, external modules and hierarchy. Carry user locations through every operation.
- Use indexed references, child-first traversal and bounded processing for large hierarchies. Keep each instance's mutable state separate from its definition. Re-evaluate mutable generator inputs before reusing compiled artifacts.

**Exit** — Every existing classic board elaborates directly. The generator executes once for a requested definition and its graph can feed either consumer without rerunning user code.

The interpreter and compiler now consume the same indexed definition. Ruby frames keep instance state separate and expose live wires to the debugger. Tests count generator executions, change parameters and live memory, and exercise independent register and memory state. A custom addition policy is resolved once during elaboration. The native writer and Ruby reference evaluate its resulting operation.

### 4. Migrate consumers and delete the old paths

- Move typed-only IP, including handshake, random and storage generators, the packet router and the verification harness, onto the unified API. Spell wrapping arithmetic explicitly where old typed code requires it. Remove `TypedRawComponent`, `TypedComponent` and other redundant public generator families after migration.
- Make the CRuby interpreter evaluate the same graph through separate simulation frames. Keep genuinely simulation-only callbacks explicit. Unsynthesizable behavior gets a precise diagnostic during compilation. Remove duplicate evaluation of synthesizable Ruby blocks.
- Make the compiler send one typed construction format directly to the native builder. Migrate the importers, test tooling, Rust and C clients, inspector, browser model generation and any active consumers of old formats. Preserve real FIRRTL, MLIR and RTL import functionality.
- Retire v1 construction, old fixed-width normalization, legacy graph replay and compatibility-only Ruby views. Remove old fixture readers, tests and version aliases after migrating current consumers. If a runtime transport is still needed for a supported backend, generate it from the shared graph at the backend boundary.
- Replace the board replay test's old request capture. Validate the typed request **before it enters Rust**. Today's native response alone cannot prove that Ruby skipped the old path.

**Exit** — One public Ruby generator model, one elaborator, one typed construction contract and one native FIRRTL writer. No automatic fallback, old-format routing or separate signedness and width calculations in the simulator.

The builder accepts `circt.construction.v2` through ABI 2. The old synthesis contexts, fixed-width decoder, handwritten MLIR reader and emitter, and duplicate clock scheduler are gone. Runtime and schematic consumers query a verified design. The board replay task checks requests before native dispatch, replays the result in Rust and compares FIRRTL, file names and latch policy. It verifies all 121 top-level output locations across CPU8, MOS 6502, Apple II, Game Boy and both RISC-V CPUs against their Ruby sources.

### 5. Verify and measure the reduction

- Compile every classic hardware source unchanged. Test the new annotations, custom addition, invalid inputs and pure Ruby execution. Verify IRB with no compiler and compilation without the interpreter.
- Run the six-engine vectors and independent module comparisons. Compare source locations against the actual user code. Rebuild models, firmware manifests and source offers where needed. Existing artifact bytes and incidental identifiers are free to change.
- Repeat the 17 Game Boy checkpoints across the five hardware paths, both ao486 DOS boots, W1 comparisons and Sun T1 diagnostics. Include T2, A2O, BOOM, NVDLA, RISC-V and the remaining browser hardware.
- Exercise worker isolation, the display, debugger, hardware terminals, schematics, widgets and desktop packaging without browser Ruby. Use the short suite during development and the extended hardware matrix for the cutover.

The following four Ruby areas contain 2,946 production lines in the baseline. They identify where to look for deletions. Some methods still implement hardware behavior that must move to the shared path.

| Area | Current lines | Disposition |
| --- | ---: | --- |
| Classic synthesis classes in `rhdl/synth/` | 1,014 | Remove the separate expression and synthesis contexts. |
| `rhdl/dsl/behavior.rb` | 956 | Retain required source syntax and delete duplicate evaluation. |
| `rhdl/dsl/codegen.rb` | 625 | Remove classic module construction and unused export entry points. |
| `rhdl/codegen/circt/native_builder.rb` | 351 | Replace the fixed-width encoder with the typed request boundary. |

**Exit** — Publish a review record with production lines added and removed by subsystem, separating moves, generated artifacts and tests. Compare compiler time, peak memory, reference stepping speed and browser download size on the same hardware. All affected component and workspace tests must pass.

## Testing and acceptance criteria

Each phase starts with a failing check. Run the smallest matching tests after changing the implementation, then the consumer and hardware comparisons. The completion gate is all five exits above on one pinned workspace. Use separate branches and keep each repository independently testable. Merge, releases and deployment require separate approval.

| Phase | Red check at the baseline | Green check |
| --- | --- | --- |
| 1 | Three interpreter files and six guides still refer to the browser runtime. A production build includes its artifacts. | No browser Ruby assets or commands, newly built and upgraded bundles pass, CRuby and IRB work. |
| 2 | An ordinary component lacks `.elaborate`. | One typed port model for ordinary, parameterized, annotated and aggregate ports. |
| 3 | A class-defined adder cannot set the behavior of hardware `+`. | Test full and wrapped results in the same design with both consumers. Verify a single execution of generator code. |
| 4 | Inspect the classic request entering Rust. It uses v1. | Capture only v2, reject the previous format, verify MLIR imports, source locations and independent instances. |
| 5 | Compare every new board to the recorded source and reference behavior. | Repeat hardware, browser, installed SDK and conformance checks. Record performance and change size. |

## Release checks

The release covers every public Ruby package at `0.2.0.pre.1` and the Rust
client at `0.1.0-alpha.2`. The Rust client still compiles MLIR with the pinned
tools. The host and simulator libraries travel with the source gems.

1. Regenerate all editable examples from pinned sources in empty directories.
   Compare complete inventories, including reports and source locations.
   Inspect any differences before updating checked-in files.
2. Fast-forward the reviewed revisions to main and verify the workspace pins.
   Run hardware comparisons and the complete test suite on matched revisions.
   Check the Cargo package and exact gem dependencies in isolation.
3. Resolve failures and rerun the affected checks before publishing any
   package. Publish dependencies before their consumers. Verify registry
   checksums and exercise fresh installs of the interpreter, SDK, board gems
   and Rust client.

## Review record

The comparison starts at [workspace e4d4dad8](https://github.com/circtio/circt-workspace/tree/e4d4dad83dc70e9b7a141b0033815501c7e18751) with its own pinned SDK and host. Each checkout used its matching ABI and the same CIRCT release. The handwritten circuit definitions were left intact. The changes in the board gems are in the runners, harnesses and CI pins.

### Production source changes

We counted changes against the component revisions in [the integration baseline](https://github.com/circtio/circt-workspace/tree/0077b2fb880f9d7c60fd27bd76fbf447602b2a6f), using Git line counts and 50% rename detection. This baseline includes the twelve additional historical boards. The counts exclude tests (including inline Rust tests), fixtures, documentation, build configuration, dependency pins and generated assets. The 316 lines moved intact from the Rust builder into the projection library contribute no additions or deletions.

| Area | Added | Removed | Net |
| --- | ---: | ---: | ---: |
| Ruby frontend | 1,788 | 5,547 | −3,759 |
| Ruby simulator | 364 | 2,979 | −2,615 |
| Ruby compiler | 248 | 2,497 | −2,249 |
| Import and raising | 157 | 7,301 | −7,144 |
| Other Ruby packages | 82 | 193 | −111 |
| Native host and builder | 1,005 | 2,753 | −1,748 |
| Rust runtime | 63 | 18 | +45 |
| Construction schemas | 83 | 154 | −71 |
| Examples and harnesses | 54 | 116 | −62 |
| Web and desktop | 163 | 1,642 | −1,479 |
| **Total** | **4,007** | **23,200** | **−19,193** |

Across the SDK gems, production Ruby fell from 48,852 to 32,974 lines.
The frontend accounts for 6,024 of those lines and the standalone reference
simulator for 999.

### Compile and step costs

Each run used a fresh Ruby process and compiled the same board through
verified hardware MLIR. The table reports the medians of three interleaved
trials on one shared Linux worker. CPU time sums the parent and child
processes. Peak resident memory measures the Ruby process alone. Each
trial checked the FIRRTL and MLIR digests against the corresponding tree.

| Design | CPU seconds before | After | Peak MiB before | After |
| --- | ---: | ---: | ---: | ---: |
| MOS 6502 | 1.59 | 2.39 | 48.46 | 59.95 |
| Apple II | 2.24 | 2.44 | 43.09 | 42.97 |
| Game Boy | 2.24 | 3.33 | 51.26 | 60.39 |
| RISC-V | 1.91 | 2.60 | 48.80 | 55.56 |

Cold compilation cost more CPU time on all four designs. These measurements
include contention from concurrent verification jobs. A separate 16-bit
counter benchmark drove both edges and checked the final count over 15
runs of 10,000 cycles. The reference simulator went from a median of 112 to
64 allocations per cycle and from 10,852 to 11,963 cycles per CPU second.

### Browser download size

For a controlled comparison, both web builds used the same generated bindings and 36 WebAssembly files. The release tree including source maps fell from 174,639,624 to 171,735,507 bytes. The JavaScript entry point fell from 575,211 to 572,147 bytes at gzip level 6. The six retired Ruby runtime files accounted for a further 839,263 compressed bytes. They loaded on demand, so removing them saves that transfer only for sessions that used them.

The clean production build with regenerated hardware measured 187,333,134
bytes. The larger source archives account for most of the increase. Its
36 WebAssembly files totaled 48,944,442 bytes, up from 47,834,216.
The 35 simulator binaries accounted for 48,521,397 bytes and the terminal
used 423,045 bytes. The Linux desktop package matched all 490 files in
the production bundle.

### Check the generated hardware

- Run `bundle exec rake packages:compile_components`. The compiler-only process loads the library, IP and example gems. It checks 149 standalone hardware configurations through the v2 request, FIRRTL 7 and verified MLIR. The generic PRNG gets a caller-supplied transition. The five RISC-V software peripherals must point to their actual callback if asked to compile. The baseline accepted the callback-based interrupt controller for compilation.
- Run `INCLUDE_SLOW_TESTS=1 bundle exec rspec spec/rhdl/codegen/circt/library_parity_spec.rb`. All 135 checks passed. For each of 57 components, drive identical complete input rows into Ruby and the compiled model. Repeat after converting to Verilog, importing in strict mode, raising to Ruby and compiling again. The suite also checks both clock levels, a short latch pulse and carry behavior.
- Run `bundle exec rake packages:matrix` for the installed clients. All 520 pin comparisons passed across 40 combinations of input, width and backend. Another 21,504 checks covered untyped statements, signed literals, assignment priority and clock edges on Ruby, the Rust interpreter, JIT, native compiler, Arcilator and Verilator.
- Run `bundle exec rake packages:chisel packages:chisel_advanced` for the upstream vectors, generators, formal examples and metadata. The independent ChiselSim traces supplied 2,210 expected rows per engine, 13,260 comparisons in total.

### Compare against the prior compiler

The Yosys check compared each module at its ports and at matched child connections. It required identical pin names, directions and widths. Five Game Boy specializations of two generators were aligned by child instance and compatible interface. Of 65 modules, 12 had identical generated RTL and 53 passed equivalence checks using `equiv_simple` and induction or a SAT miter for the RISC-V ALU. These checks assume matching initial state. The hardware traces separately exercise reset and startup behavior.

| System | Same RTL | Proved | Signals with a Ruby location before | After | Top outputs with locations after |
| --- | ---: | ---: | ---: | ---: | ---: |
| MOS 6502 | 0 | 13 | 244 / 355 | 354 / 381 | 14 / 14 |
| Apple II | 3 | 8 | 184 / 255 | 311 / 332 | 24 / 24 |
| Game Boy | 4 | 18 | 788 / 995 | 1,146 / 1,231 | 39 / 39 |
| RISC-V | 5 | 14 | 1,014 / 1,140 | 1,174 / 1,210 | 17 / 17 |
| Total | 12 | 53 | 2,230 / 2,745 | 2,985 / 3,154 | 94 / 94 |

The number of lowered signals changed. Each recorded source digest matched its file, and every mapped line fell within the source. Game Boy's `debug_const_one` gained the missing top-level location. `bundle exec rake packages:replay_boards` additionally checks CPU8 and pipelined RISC-V, for 121 of 121 outputs across the six handwritten boards.

### Reimport and integration evidence

The clean regenerations reproduced all 6,185 tracked Ruby files. Counts
include the reusable cells and the system configurations. The Game Boy
import additionally matched all 132 on-demand files, including 76 Ruby
sources, after normalizing temporary roots and GHDL timestamps.

| Project | Ruby files |
| --- | ---: |
| ao486 | 54 |
| SPARC64 W1 | 493 |
| OpenSPARC T1 | 1,369 |
| OpenSPARC T2 | 2,756 |
| A2O | 935 |
| BOOM | 222 |
| NVDLA | 340 |
| RISC-V Mini, both Chisel configurations | 16 |

The four regular RSpec shards ran 6,926 examples without failures.
With the host built from the release sources, a cold run of the short
suite passed all 2,398 examples in 8 minutes 51 seconds with seed 17545.
The MOS 6502 memory validation produced 13,260,512 bytes of
flattened RTL. The independent firtool pass alone took 10.7 to 11 seconds
against a 10-second limit. A cold run including the initial compile took
27.4 seconds. With different test order or CPU contention, any of the
four compiler and gate checks can pay for that first compilation. Those
checks now have a 45-second budget. All four passed in separate processes
with empty caches. The direct RAM tests retain the 10-second budget.

The RISC-V pipeline wrapper check compiled the single-cycle CPU a second
time and sometimes exceeded the same 10-second limit. Its isolation
assertion now runs alongside the single-cycle accessor checks. The pipeline
check went from 7.73 to 3.80 seconds in focused runs. The wrapper checks
use the real runner headers. All seven tests kept the original time limit.

The T1 wrapper bench follows the exported register that drives each
`q` output, so changes in private register names no longer invalidate
state initialization. All 332,216 vectors and 1,328,864 observations
agreed with Sun RTL on the complete chip export.

CI exposed a stale local host build. Its lowering source digest changed
the design IDs despite identical executable plans. The previous CPU8 AOT
binary rejected the new plan as intended. Rebuilding the host from the
pinned sources reproduced all five CI IDs. Two independent builds then
produced identical plans and AOT binaries for CPU8, Apple II, MOS 6502,
Game Boy and RISC-V. A compiler built from the installed gems reproduced
the executable contents of all five plans, with package source locations.

The web checks matched 203 compiler and source inputs and the 14 runner
binaries in the build stamp. Three Game Boy engines produced matching title,
menu and first-level display hashes through 57,333,752 dots. Each restored
checkpoint continued for a further 1,024 dots. Publication remains gated
on CI for the combined workspace revision.

## Risks and mitigations

- Preserve the signedness, implicit holds, initial memory, edge timing and explicit pins of real hardware. Run identical vectors on the pinned baseline and the new graph.
- Avoid a global cache of mutable user inputs. Share a specialization inside an elaboration, isolate every simulation frame and include live memory contents in compiled requests.
- Record peak memory on large imports. Keep the native boundary bounded by module batches and avoid expanding expression trees during serialization.
- Keep published builds working while the client and host move together. Test the SDK installed from the candidate pins and the pinned compiler. Never fall back to an older construction path.

## Implementation checklist

- [x] Remove embedded Ruby from build, web, desktop and Ruby packages.
- [x] Resolve declarations to a shared typed interface.
- [x] Elaborate all hardware into a single graph.
- [x] Migrate consumers, retire duplicate paths and verify the typed request boundary.
- [x] Run the acceptance matrix, measure changes and pin the reviewed components.
