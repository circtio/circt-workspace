# CIRCT workspace

[![Integration tests](https://github.com/circtio/circt-workspace/actions/workflows/tests.yml/badge.svg?branch=main)](https://github.com/circtio/circt-workspace/actions/workflows/tests.yml)
[circt.io](https://circt.io/) · [Interactive articles](https://circt.io/blog/) · [Web simulator](https://circt.io/simulator/) · [Developer guides](https://github.com/circtio/circt-docs) · [Repository map](packages/circt-workspace/README.md)

Design hardware in Ruby, test it with known inputs and follow a signal from
source to simulation. Swappable front ends share the MLIR compiler pipeline.
The [guides](https://circt.io/docs/) and labs start with Ruby. You can also
import existing HDL, raise it to editable Ruby and recompile for simulation,
Verilog export or synthesis.

Start with [one bit](https://circt.io/blog/series/foundations/), build a
[CPU8](https://circt.io/blog/series/cpu8/) or boot
[xv6 on RISC-V](https://circt.io/blog/series/risc-v/).
Each chapter pairs a downloadable Ruby lab with a running model. Use the
[embed builder](https://circt.io/#embed) to place a circuit, preset program
or signal inspector on your own page.

This repository pins the 14 component projects
and provides board runners, test fixtures, build tasks and integration
tests. The Ruby interpreter also runs directly in a shell without a
compiler or native extensions.

## Install from RubyGems

Use Ruby 3.1 or newer. The [`circt` prerelease](https://rubygems.org/gems/circt/versions/0.1.0.pre.1)
installs the 17 SDK gems together. Building `fiddle` requires a C compiler,
Make and the development headers for Ruby and libffi. For the system Ruby
on Debian or Ubuntu, install `build-essential`, `ruby-dev` and `libffi-dev`.

```sh
gem install circt --pre
ruby -rcirct -e 'puts CIRCT::VERSION'
circt --help
```

The version should be `0.1.0.pre.1`. Add the [seven board libraries](https://rubygems.org/gems/circt-examples/versions/0.1.0.pre.1)
with `gem install circt-examples --pre`. See the [Ruby installation guide](https://github.com/circtio/circt-docs/blob/main/docs/circt.md#install-the-ruby-sdk)
for a Gemfile, the interpreter-only install and a circuit to try.

## Quick start

For a source checkout, use Git with symlinks enabled. Start with the component repositories.
The larger third-party hardware and operating system checkouts are optional.

```sh
git clone https://github.com/circtio/circt-workspace.git
cd circt-workspace
git submodule update --init --recursive -- packages
ruby packages/circt-workspace/verify.rb
```

Try the Ruby frontend with just Ruby 3.1 or newer.

```sh
RHDL_MINIMAL_RUNTIME=1 ruby --disable-gems -Ilib -rcirct/dsl <<'RUBY'
class Inverter < CIRCT::Component
  input :a
  output :y
  behavior { y <= ~a }
end

gate = Inverter.new('demo')
[0, 1].each do |value|
  gate.set_input(:a, value)
  gate.propagate
  puts "#{value} -> #{gate.get_output(:y)}"
end
RUBY
```

The output is `0 -> 1` and `1 -> 0`. For an interactive session use
`RHDL_MINIMAL_RUNTIME=1 irb -Ilib -rcirct/dsl`.

## Compile and simulate

CI checks the Ruby interpreter on 3.1 and 4.1 and compiles designs on 3.3.
Install Bundler, a C++17 compiler, Make, the Ruby and libffi development
headers, stable Rust and Cargo. Use the workspace Gemfile to select the
local SDK and example gems for development. A workspace checkout
uses the pinned source versions even if the gems are already installed.

```sh
bundle install
bundle exec circt --help
bundle exec rake packages:check
bundle exec rake deps:circt
export PATH="$HOME/.local/bin:$PATH"
export LD_LIBRARY_PATH="$HOME/.local/lib:${LD_LIBRARY_PATH:-}"
bundle exec rake build:circt_host native:build native:check
bundle exec ruby packages/circt-docs/examples/frontend.rb interpreter
```

In this source checkout the Ruby frontend emits FIRRTL. CIRCT's `firtool`
lowers it to HW, Comb and Seq MLIR for the backends. You can inspect the
compiler input with `design.firrtl` or compile FIRRTL from another frontend.

```ruby
require 'circt'
design = CIRCT.compile(CIRCT::HDL::HalfAdder, frontend: :ruby, fresh: true)
replay = CIRCT.compile(design.firrtl, frontend: :firrtl)
raise 'Hardware changed' unless replay.bytecode == design.bytecode
```

To export the 16-bit ALU as a FIRRTL circuit, run
`bundle exec circt export --lang firrtl --out ./output arithmetic/alu_16bit`.

See the [FIRRTL guide](https://github.com/circtio/circt-docs/blob/main/docs/circt.md#compile-firrtl)
for source locations, memory initialization and feedback. The published
`0.1.0.pre.1` gems predate this compiler path.

New designs require the pinned [CIRCT](https://circt.llvm.org/) release
`firtool-1.143.0`. The `frontend.rb` example emits MLIR from a custom frontend and tests
all 16 inputs of a four-bit inverter. Select `jit`, `compiler`, `arcilator`
or `verilator` to use another engine. Verilator requires its own installation.
A saved model can run without CIRCT on its matching runtime. The native
compiler backend also needs Rust and a linker when its code cache is cold.

## Projects

| Area | Repositories |
| --- | --- |
| Shared interfaces | [Contracts](https://github.com/circtio/circt-contracts) · [Conformance vectors](https://github.com/circtio/circt-conformance) |
| Compilation and simulation | [Typed C++ host](https://github.com/circtio/circt-host) · [Rust runtime and WASM](https://github.com/circtio/circt-runtime) |
| Ruby | [SDK and interpreter](https://github.com/circtio/circt-rb) · [Hardware examples](https://github.com/circtio/circt-rb-examples) |
| JavaScript | [`@circt/circt` SDK](https://github.com/circtio/circt-js) · [Examples](https://github.com/circtio/circt-js-examples) |
| Rust | [SDK](https://github.com/circtio/circt-rs) · [Examples](https://github.com/circtio/circt-rs-examples) |
| Applications | [Visualizer](https://github.com/circtio/circt-visualizer) · [Web simulator](https://github.com/circtio/circt-web) · [Desktop](https://github.com/circtio/circt-desktop) |
| Integration | [Workspace](https://github.com/circtio/circt-workspace) · [Documentation](https://github.com/circtio/circt-docs) |

## Board references

Initialize only the inputs you need. For example, the Game Boy import
uses `git submodule update --init --recursive -- examples/gameboy/reference`.
To prepare the reference hardware and xv6 used by CI, run

```sh
git submodule update --init --recursive -- \
  examples/apple2/reference examples/ao486/reference examples/gameboy/reference \
  examples/sparc64/reference examples/riscv/software/xv6
```

The Linux source tree is only needed to rebuild the Linux kernel.
See [board workflows](https://github.com/circtio/circt-docs/blob/main/reference.md#examples)
and the [web simulator guide](https://github.com/circtio/circt-docs/blob/main/docs/web_simulator.md).

## Rake tasks

Run `bundle exec rake packages:verify` to check the pinned project
revisions, links between projects, standalone workflows and documentation.
Use [isolated snapshots](packages/circt-workspace/README.md#test-an-isolated-component)
to test one component with just its declared dependencies.

Start with the tests for the component you changed. The short suite
includes two Apple II audio tests that use Icarus Verilog and the
reference RTL. After installing the [test dependencies](https://github.com/circtio/circt-docs/blob/main/docs/circt.md#verify-the-transition)
and building the native simulators, run

```sh
git submodule update --init --depth 1 -- examples/apple2/reference
RHDL_FAIL_ON_PENDING=1 bundle exec rake spec:short
```

Use `bundle exec rake 'pspec:med[riscv]'` for broader integration
coverage of a board. Reserve `bundle exec rake pspec:full` for the
complete hardware matrix, including long imports, boots and gameplay
tests.

The optional `bundle exec rake packages:matrix` builds the local SDK
archives and compares Ruby, FIRRTL, JavaScript and Rust on five backends. The
[workspace guide](packages/circt-workspace/README.md) lists prerequisites
and explains how to update a pin. The [command reference](https://github.com/circtio/circt-docs/blob/main/reference.md#rake-tasks)
includes coverage, benchmarks and build tasks.

## Updating a checkout

Save local component changes first. After updating the workspace, run
`git submodule sync --recursive` and
`git submodule update --init --recursive -- packages`. Use `bundle install`
if the Gemfile or dependency lock changed. Check the pinned revisions with
`bundle exec rake packages:verify`.

The original [RHDL repository](https://github.com/skryl/rhdl) and its
[stable release checkpoint](https://github.com/skryl/rhdl/tree/circt-mlir-stable-2026-12-28)
remain available. This workspace descends from the separate
[reorganization branch](https://github.com/skryl/rhdl/tree/codex/circt-reorg).
The original RHDL namespace and CLI remain usable from the checkout.

[MIT license](LICENSE). Third-party projects and board software retain
their own terms.
