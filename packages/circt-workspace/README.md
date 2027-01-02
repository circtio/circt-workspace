# Project map

[projects.json](projects.json) records the sibling source dependencies
for the 15 circtio projects. The parent [workspace](../../README.md)
contains this directory and pins the other 14 repositories with Git
submodules. The Git tree is the authoritative record of tested revisions.
Each repository's README covers its standalone setup.

| Project | Owns |
| --- | --- |
| [circt-contracts](https://github.com/circtio/circt-contracts) | Model and source map schemas, plan envelope |
| [circt-conformance](https://github.com/circtio/circt-conformance) | Language-neutral input and output vectors |
| [circt-host](https://github.com/circtio/circt-host) | Shared Rust compiler, isolated CIRCT workers, C API and backend lowering |
| [circt-runtime](https://github.com/circtio/circt-runtime) | Rust graph interpreter, compiled simulation engines, FFI, traces, plans and WebAssembly |
| [circt-rb](https://github.com/circtio/circt-rb) | Twenty SDK gems, including the Ruby frontend, graph binding, pure Ruby interpreter and CLI |
| [circt-rb-examples](https://github.com/circtio/circt-rb-examples) | Seven optional board libraries and the examples umbrella |
| [circt-js](https://github.com/circtio/circt-js) | JavaScript SDK with `@circt/circt` and individual `@circt/core` and `@circt/sim` packages |
| [circt-js-examples](https://github.com/circtio/circt-js-examples) | Editable JavaScript board generators, two RTL imports, a packet router and counter testbench |
| [circt-rs](https://github.com/circtio/circt-rs) | Rust frontend and compiler client |
| [circt-rs-examples](https://github.com/circtio/circt-rs-examples) | Rust register and counter examples |
| [circt-visualizer](https://github.com/circtio/circt-visualizer) | Shared schematic rendering library |
| [circt-web](https://github.com/circtio/circt-web) | Browser UI, simulation workers and checked-in WebAssembly |
| [circt-desktop](https://github.com/circtio/circt-desktop) | Electrobun shell and verified web bundle consumer |
| [circt-docs](https://github.com/circtio/circt-docs) | Public guides, technical reference, contributor procedures and Ruby emitter example |
| [circt-workspace](https://github.com/circtio/circt-workspace) | Pinned projects, board runners, shared fixtures, integration tests and CI |

## Select a check

Run commands from the workspace root. Start with the smallest check
covering your change. The [CI workflow](../../.github/workflows/tests.yml)
runs package, compiler and system checks independently.

| Command | Coverage |
| --- | --- |
| `ruby packages/circt-workspace/verify.rb` | Compare local revisions and project URLs to the Git pins and repository map before installing gems |
| `bundle exec rake packages:verify` | Also check cross-project documentation links, headings and screenshots |
| `ruby --disable-gems packages/circt-workspace/verify_chisel.rb` | Compare the pinned Chisel source inventory to the typed API and test table |
| `BACKENDS=ruby bundle exec rake packages:chisel` | Check ChiselSim traces, typed generators and the packet router without compiler tools |
| `bundle exec rake packages:chisel packages:chisel_advanced` | Test the portable examples on six engines and exercise formal checks, RTL and the object model |
| `bundle exec rake packages:check` | Strict gem builds and isolated SDK and board installs |
| `bundle exec rake packages:contracts` | Validate live manifests, source maps and execution plans |
| `bundle exec rake packages:compile_components` | Compile the library, reusable IP and handwritten examples individually without the Ruby interpreter. Check that the RISC-V software peripherals report the location of each callback. |
| `bundle exec rake packages:replay_boards` | Compile Game Boy, MOS6502, Apple II, CPU8, both RISC-V CPUs and ao486 without the Ruby interpreter. Verify the handwritten boards’ output locations and replay every typed request through Rust and the host for identical FIRRTL, sources and latch policy. |
| `BOARDS=sparc64 bundle exec rake packages:replay_boards` | Run the larger SPARC64 replay separately. Set `BOARDS` to a comma-separated selection to check specific designs |
| `bundle exec rake packages:native` | Native builds, exported HDL, source-language round trips and saved models |
| `bundle exec rake packages:matrix` | Compare Ruby, FIRRTL, JavaScript and Rust counters and check legacy Ruby conditionals across six engines |
| `bundle exec rake spec:short` | Fast project regressions including two checks against the [Apple II reference](../../README.md#rake-tasks) |
| `bundle exec rake hygiene:check web:check` | Repository layout, model inputs, simulator binaries, checkpoints and browser bundle |

Native builds require stable Rust, Cargo, a C++17 compiler and the pinned
CIRCT distribution. The [cross-language matrix](https://github.com/circtio/circt-conformance)
also needs Node.js 20.6 or newer, npm, tar, Arcilator and Verilator. The
[web build](https://github.com/circtio/circt-web) uses Bun. Run
`bundle exec rake -T` to list tasks.

The matrix runs in an isolated SDK installation. It checks Ruby and
JavaScript graphs with the same in-process Rust interpreter, then compares
five compiler inputs against a pure Ruby reference on the lowered Rust
interpreter, JIT, compiler, Arcilator and Verilator. It also checks 3,584
pin vectors on all seven engines, for 25,088 conditional checks. These cover
clocked expression widths, negative literals, and ordered writes in both
forms of the combinational DSL. Sampling both clock phases checks that
registers hold their previous values until the rising edge.

After building both bindings, run
`bundle exec ruby packages/circt-workspace/graph_exchange.rb` from the
workspace root. It pauses a Ruby session with the clock high, resumes it
in Node, and sends the next register state back to Ruby. A second graph
checks RAM writes and unknown words in the other direction. Transfer the
original graph with its snapshot. The runtime binds each snapshot to the
exact graph bytes, including source locations.

The board replay task captures each fresh Ruby build, including batches
of child modules. It writes the requests and emitted FIRRTL to a temporary
directory and runs the [Rust conformance example](../circt-host/crates/circt-builder/examples/conformance.rs)
against the same hierarchy. This checks the compiler path. Use the board
simulation tests to verify program behavior.

## Keep revisions reproducible

Develop inside a component checkout on a branch. Publish that component
revision first. In the parent repository, stage the updated submodule
path and review `git diff --cached --submodule=log`. Run the affected
integration tests, commit the pin and verify the new workspace commit.
A detached HEAD inside an initialized submodule is expected. Save local
edits there before updating the workspace.

Use `git -C packages/circt-web status` for browser files, for example.
Git in the parent tracks only the selected submodule commit. Legacy links
such as `web/` are available to scripts. Keep symlinks enabled.

The Ruby installation checks copy only the required third-party gems
and compiled extensions into a temporary gem home. They ignore installed
SDKs and boards, along with `CIRCT_WORKSPACE_ROOT`, `CIRCT_EXAMPLES_ROOT`
and `RHDL_MINIMAL_RUNTIME` in the test programs.

## Test an isolated component

Run `ruby packages/circt-workspace/verify.rb` before installing gems. It
checks the source tree, build order, platform workflows and linked sources.
Each entry in [projects.json](projects.json) lists its direct dependencies
under `requires`. Declare independent test oracles under `test_requires`.
For example, the JavaScript example CI compares its modules against Ruby.
The JavaScript source snapshot includes only build dependencies, so that
its generators and simulation tests can run on machines without Ruby.
The web package's `desktop` link is optional. A web-only build can run
without the desktop shell.

Use `--snapshot` to export a project's committed files and all required
siblings to a new directory. For example, this exercises all the Ruby
gems from their own Gemfiles with no source files from the parent workspace.

```sh
out=$(mktemp -d)
ruby packages/circt-workspace/verify.rb --snapshot circt-rb-examples "$out/ruby"
(cd "$out/ruby/circt-rb" && bundle install && ruby test/packages.rb)
(cd "$out/ruby/circt-rb-examples" && bundle install && ruby ../circt-rb/test/packages.rb)
```

The export uses Git and tar. All required Git objects must already be
available locally. It never fetches missing objects or replaces an existing
directory. It omits Git history, local build output and uncommitted
edits. Commit changes to dependency metadata, source links and workflow
definitions before exporting. Dependency installation may need network
access. To check another component, replace `circt-rb-examples` with its
project name and follow that project's README.

## Origin

The component histories were initially extracted from
[skryl/rhdl at the source revision](https://github.com/skryl/rhdl/tree/2a450ee8b60cf9f73b798569f3a3db2f3c2dc91f).
The workspace also includes the [follow-up checks](https://github.com/skryl/rhdl/tree/19e8bec5a94105d487d4568f20c915e0e176dbf0)
for isolated exports and Ruby compatibility. Historical component
commits have an `Original-commit` trailer pointing
to the corresponding source revision. The [stable monorepo](https://github.com/skryl/rhdl/tree/circt-mlir-stable-2026-12-28)
remains available separately.
