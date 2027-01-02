# CIRCT workspace

[![Integration tests](https://github.com/circtio/circt-workspace/actions/workflows/tests.yml/badge.svg?branch=main)](https://github.com/circtio/circt-workspace/actions/workflows/tests.yml)
[circt.io](https://circt.io/) · [Blog](https://circt.io/blog/) · [Web simulator](https://circt.io/simulator/) · [Documentation](https://circt.io/docs/) · [Technical reference](https://circt.io/docs/reference/) · [Repository map](packages/circt-workspace/README.md)

CIRCT provides Ruby and JavaScript hardware generators, simulation backends
and a compiler for Verilog export and synthesis. Both frontends elaborate
the same typed graph. Run it in IRB or Node with the Rust interpreter, or
compile it through FIRRTL and CIRCT. Existing HDL can also be imported as
editable source. Start with the [developer guides](https://circt.io/docs/).

This workspace pins 14 component projects and includes board runners,
test fixtures, build tasks and integration tests. The Ruby interpreter
runs directly from the checkout without a compiler or native extensions.

Write hardware with `CIRCT::Component` and add `type:` where useful.
Ruby elaborates one graph for the interpreter and compiler. Rust checks
the graph and emits FIRRTL 7. LLVM CIRCT lowers it to hardware MLIR.
The default `+` keeps the carry. Use `add_wrap` to drop it, or override
`self.add` on a component family.

## Try typed hardware

The workspace pins the SDK, native builder, conformance vectors and
examples together. To try it with just Git and Ruby 3.1 or newer,
start in a fresh directory.

```sh
git clone --depth 1 https://github.com/circtio/circt-workspace.git
cd circt-workspace
git submodule update --init --depth 1 -- packages
RHDL_MINIMAL_RUNTIME=1 ruby --disable-gems -Ilib packages/circt-docs/examples/typed.rb
ruby --disable-gems packages/circt-workspace/verify_chisel.rb
```

The [buffered adder](https://github.com/circtio/circt-docs/blob/main/examples/typed.rb) runs in pure
Ruby. It tests a carry, backpressure and simultaneous queue operations.
The [migration guide](https://github.com/circtio/circt-docs/blob/main/docs/public/basics/typed-generators.md)
explains optional typing and how to choose the width of a sum. The
[compatibility table](https://github.com/circtio/circt-docs/blob/main/docs/public/reference/chisel-compatibility.md)
maps Chisel 7.17.0 capabilities to Ruby methods and executable tests.

After installing the [development dependencies](https://github.com/circtio/circt-docs/blob/main/docs/public/installation/dev-environment.md), run
`BACKENDS=ruby bundle exec rake packages:chisel` for the fast comparison.
Run `bundle exec rake packages:chisel packages:chisel_advanced` for all
six engines, the packet router, formal checks and RTL exports. Only
refreshing the independent ChiselSim traces requires Scala.

## Run the same graph in IRB and Node

In this checkout, use stable Rust, a C compiler, Ruby with Bundler and
Node.js 20.6 or newer with development headers. Build once from source.
The interactive sessions need no CIRCT compiler or subprocess.

```sh
bundle install
bundle exec rake 'native:build[graph]' 'native:check[graph]'
(cd packages/circt-js && npm ci --offline --ignore-scripts && npm run build:graph)
(cd packages/circt-js-examples && npm ci --offline --ignore-scripts && npm run test:graph)
```

Start `irb -Ilib -rcirct/graph_interpreter` at the root.
Try the [Ruby counter](packages/circt-rb/README.md) and inspect
`dut.backend` for `:graph`. In `packages/circt-js`, start `node` and try
the [JavaScript counter](packages/circt-js/README.md). The [board
examples](packages/circt-js-examples/README.md) run with Node alone after
the build. Ruby supplies an independent reference during CI.

Both bindings consume `circt.construction.v2` without translating it to a
lower-level runtime plan. A raw `CIRCT::GraphInterpreter.open` or
`openGraph` session can step clocks, read memories, drain verification
events, take a snapshot and restore it. Try [resuming a Ruby counter in
Node](packages/circt-docs/docs/contributing/graph-exchange.md).
Close the session when finished.
The web simulator continues to ship binaries compiled from Ruby sources.

## Select Ruby packages in the checkout

| Task | Packages | Ruby entry point |
| --- | --- | --- |
| Declare hardware and elaborate generators | `circt-dsl` | `require 'circt/dsl'` |
| Select the pure Ruby reference explicitly | `circt-sim-ruby`, which brings in the DSL | `require 'circt/sim/ruby'` |
| Step hardware in IRB | `circt-graph-interpreter` | `require 'circt/graph_interpreter'` |
| Compile a generator | `circt-dsl` and `circt-core` | Require `circt/dsl` and `circt/core` |
| Use the full SDK | `circt` | `require 'circt'` |

The first two configurations need only Ruby. Try `irb -Ilib -rcirct/sim/ruby`
from this directory. The full SDK defaults to Rust.
Software-only Ruby callbacks execute in Ruby. Missing native libraries
and unsupported hardware surface errors. Use `backend: :ruby` to run an
independent reference simulation deliberately.
See the [local installation guide](packages/circt-docs/docs/public/installation/ruby-sdk.md#install-the-standalone-interpreter)
to build the interpreter gems from source.

## Install from RubyGems

For a pure Ruby session, run `gem install circt-sim-ruby -v 0.3.0.pre.1`
and start `irb -rcirct/sim/ruby`. This installs three pure Ruby gems.

For the shared Rust interpreter alone, run
`gem install circt-graph-interpreter -v 0.3.0.pre.1` and start
`irb -rcirct/graph_interpreter`. The [full SDK](https://rubygems.org/gems/circt/versions/0.3.0.pre.1)
installs all 20 SDK gems, including both interpreters.

Use Ruby 3.1 or newer. Install stable Rust and Cargo to build the graph
interpreter during installation. Building `fiddle` requires a C compiler,
Make and the development headers for Ruby and libffi. For the system Ruby
on Debian or Ubuntu, install `build-essential`, `ruby-dev` and `libffi-dev`.

```sh
gem install circt -v 0.3.0.pre.1
ruby -rcirct -e 'puts CIRCT::VERSION'
circt --help
```

The version should be `0.3.0.pre.1`. Add the [seven board libraries](https://rubygems.org/gems/circt-examples/versions/0.3.0.pre.1)
with `gem install circt-examples -v 0.3.0.pre.1`. See the [Ruby installation guide](https://circt.io/docs/installation/ruby-sdk#install-from-rubygems)
for a Gemfile, the interpreter-only install and a circuit to try.

## Quick start

For a source checkout, use Git with symlinks enabled. Initialize the component repositories.
The larger third-party hardware and operating system checkouts are optional.

```sh
git clone https://github.com/circtio/circt-workspace.git
cd circt-workspace
git submodule update --init --recursive -- packages
ruby packages/circt-workspace/verify.rb
```

Run a one-bit inverter with Ruby 3.1 or later.

```sh
ruby --disable-gems -Ilib -rcirct/sim/ruby <<'RUBY'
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

For work with a coding agent, give it the [agent instructions](https://circt.io/docs/tools/coding-agents),
the relevant Ruby source and the expected pin values. The
[verification guide](https://circt.io/docs/tools/verification) describes how to
capture a failing input sequence and check the repair.

## Browser simulation and verification

Open **Demos** in the [web simulator](https://circt.io/simulator/) to
watch a running board in the **System** view. Try the
[486 booting MS-DOS](https://circt.io/simulator/?runner=ao486&demo=dos).
The simulator loads the BIOS and floppy automatically. Watch the CPU,
cache and memory during power-on, then follow the floppy transfers through
DMA. Select a device to see what its counter measures. Type `VER` at
the prompt to check the DOS version. The
[CPU-only demo](https://circt.io/simulator/?runner=ao486_cpu&demo=dos-cpu)
boots the same disk with host peripherals.

Both demos use the [editable Ruby CPU](examples/ao486/raised/ao486.rb).
The [full board](examples/ao486/README.md#native-console) connects that
CPU to MiSTer's HDL peripherals. To run it locally, install the pinned
CIRCT tools, GHDL and Verilator 5.048, initialize `examples/ao486/reference`
and run `examples/ao486/bin/ao486-system`. Both demos send a single Backspace
during the DOS startup key check. Use `--benchmark` to measure a cold
boot and verify two commands, or `--no-startup-key` for the full wait.
With Clang and its profiling tools installed, `--pgo` trains an optimized
native build on a short BIOS run.

To load a board yourself, select a runner and choose **Load**. Open
**Settings** to change the backend, clock or theme. Navigate the tab bar
with the arrow keys.
In **System**, select the live views and I/O panels to watch together.
Open a device in **Hierarchy** to inspect its blocks and source. In
**Schematic**, turn on **Group outlines** to see where those blocks sit
on the wired canvas. Use **Waveforms** for watches and signal stops.

Try **Editor** to assemble a starter, load the bytes into the
selected machine and pause at a line by clicking its number. **Follow source**
tracks the running code. The [simulator guide](https://circt.io/docs/simulation/browser-simulation)
covers keyboard controls, hierarchy navigation and VCD export.
Open **Terminal** and enter `help` to explore simulator commands. For
interactive Ruby, run `irb -Ilib -rcirct/sim/ruby` from the workspace root.

The [engineering books](https://circt.io/blog/) pair local Ruby tests with
compiled models. Start with the [program counter](https://circt.io/blog/series/foundations/)
or follow a program through the [CPU8](https://circt.io/blog/series/cpu8/),
[MOS 6502](https://circt.io/blog/series/mos-6502/),
[Apple II](https://circt.io/blog/series/apple-ii/),
[Game Boy](https://circt.io/blog/series/game-boy/) or
[RISC-V](https://circt.io/blog/series/risc-v/) implementation.

In the [CPU8 checksum](https://circt.io/blog/cpu8/), the CPU writes zero to
`$0D` at clock 32. Select `mem_write_en` in **Schematic** to inspect the
write strobe alongside the address and data. Change the data byte to
`0x05`. The write still occurs but the result is now eight. Expand
**Assertions** to compare the values. **Restore** replays the opening
inputs. **Tests** runs the regression suite in isolation. **CSV** exports
the trace or test results.

The [embed builder](https://circt.io/#embed) generates HTML for a model
and its initial inputs. Program embeds can also specify a named
`checkpoint` or an exact `tick`. In Inspect view, `probes` sets the signal order
and `probe` selects the highlighted wire and waveform.
The [host API](https://circt.io/docs/tools/embedding#host-controls-and-events)
supports `runUntil(signal, expected)` and `requestTrace()` in
`view="inspect"`, `runTests()` for isolated regression checks and
`compareFrames()` for paired Game Boy input replays.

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

Ruby elaborates the DSL and passes a construction batch to the shared
[Rust compiler and C API](https://github.com/circtio/circt-host). The
compiler builds annotated FIRRTL and runs the pinned CIRCT passes in
isolated workers. Each backend receives a verified HW, Comb and Seq design.
The Ruby interpreter stays independent of these tools and works in IRB.

Inspect the exact FIRRTL input with `design.firrtl` or replay it from another
frontend. The bytecode comparison below checks the entire lowered design.

```ruby
require 'circt'
design = CIRCT.compile(CIRCT::HDL::HalfAdder, frontend: :ruby, fresh: true)
replay = CIRCT.compile(design.firrtl, frontend: :firrtl)
raise 'Hardware changed' unless replay.bytecode == design.bytecode
```

To export the 16-bit ALU as a FIRRTL circuit, run
`bundle exec circt export --lang firrtl --out ./output arithmetic/alu_16bit`.

See the [FIRRTL guide](https://github.com/circtio/circt-docs/blob/main/docs/public/reference/compiler.md#compile-firrtl)
for source locations, memory initialization and feedback. The full SDK
includes the native compiler sources and builds them on first use.

New designs require the pinned [CIRCT](https://circt.llvm.org/) release
`firtool-1.162.0`. The `frontend.rb` example emits MLIR from a custom frontend and tests
all 16 inputs of a four-bit inverter. Select `jit`, `compiler`, `arcilator`
or `verilator` to use another engine. For the latter, install Verilator **5.048**
with `bundle exec rake deps:verilator` and follow its PATH instructions.
The [setup guide](https://github.com/circtio/circt-docs/blob/main/docs/public/installation/dev-environment.md#install-verilator-5048)
covers local builds and conflicting versions. The prebuilt browser models
run without Verilator installed.
A saved model can run without CIRCT on its matching runtime. The native
compiler backend also needs Rust and a linker when its code cache is cold.

## Projects

| Area | Repositories |
| --- | --- |
| Shared interfaces | [Contracts](https://github.com/circtio/circt-contracts) · [Conformance vectors](https://github.com/circtio/circt-conformance) |
| Compilation and simulation | [Rust compiler and C API](https://github.com/circtio/circt-host) · [Rust runtime and WASM](https://github.com/circtio/circt-runtime) |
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
  examples/sparc64/reference examples/sparc_t1/reference examples/sparc_t2/reference \
  examples/a2o/reference examples/boom/reference examples/nvdla/reference \
  examples/riscv_mini/reference examples/riscv/software/xv6
```

The Linux source tree is only needed to rebuild the Linux kernel.
See [board workflows](https://circt.io/docs/reference/#processors-and-systems)
and the [web simulator guide](https://circt.io/docs/reference/web-simulator).

## Edit imported hardware

Start with the [ao486 multiplier](examples/ao486/raised/simple_mult.rb),
the [SPARC64 register cell](examples/sparc64/raised/s1_top/T1-common/common/dff_s.rb),
the [OpenSPARC T1 multiplexer](examples/sparc_t1/raised/common/rtl/mux4ds.rb)
or [riscv-mini's register file](examples/riscv_mini/hardware/area/reg_file.rb).
The simulators compile the checked-in Ruby. Change it directly to experiment.
Each import records source locations, configuration and startup state.
For a Verilog module with fixed parameters, look up the module's
`fixed_reason` in `import_report.json` to see which statement prevented
the importer from recovering a reusable generator.
Use the original design as an independent reference when checking a change.

| Project | Input | Comparison |
| --- | --- | --- |
| [ao486](examples/ao486/README.md) | Verilog CPU and RAM models | Both clock phases, fetches and stores against RTL. DOS boot and keyboard input on the CPU and full board. |
| [SPARC64](examples/sparc64/README.md) | OpenSPARC cores, bridge and W1 interconnect | Wishbone transfers, single-worker programs and both hardware strands |
| [OpenSPARC T1](examples/sparc_t1/README.md) | Sun chip8 with eight cores and 32 strands | Per-strand writebacks, traps and L2 data on Sun’s reset and false-sharing tests, with optional TLB and floating-point conversions |
| [OpenSPARC T2](examples/sparc_t2/README.md) | One FPGA core with eight strands, two pickers and a CCX | Strand selection and tagged Wishbone transfers with one, two and eight strands |
| [IBM A2O](examples/a2o/README.md) | Single-thread POWER core with the LiteX bridge | Both completion lanes, instruction addresses, tag wrap and load/store results |
| [SonicBOOM](examples/boom/README.md) | Chipyard RV64 SmallBoomV3Config tile | Branch recovery, register renaming, retirement and TileLink transactions at two memory latencies |
| [NVIDIA NVDLA](examples/nvdla/README.md) | nv_small accelerator with 64 INT8 MAC lanes | Five-layer MNIST CNN, register writes, AXI transfers, feature maps and ten signed scores |
| [riscv-mini](examples/riscv_mini/README.md) | Two elaborated Berkeley Chisel cores | Cycle-by-cycle comparison across the RV32I suite |

Regeneration reads Verilog with Moore and Slang, or Chisel output through
CIRCT's FIRRTL dialect. The following checks compare fresh output in
temporary directories. Install the [pinned compiler and host](https://github.com/circtio/circt-docs/blob/main/docs/circt.md)
and initialize the references first. The Chisel check also uses JDK 17
and Coursier (`cs`).

```sh
python3 -m venv .venv
.venv/bin/python -m pip install pyslang==10.0.0
export CIRCT_SLANG_PYTHON="$PWD/.venv/bin/python"
bundle exec ruby packages/circt-workspace/verify_imports.rb
bundle exec ruby exe/rhdl examples riscv-mini check
```

To check only the eight-core system, run
`bundle exec ruby exe/rhdl examples sparc-t1 verify`.
See the [OpenSPARC T1 guide](examples/sparc_t1/README.md) for the two
native builds and the original assembly targets. The two-core W1 board
and the chip8 project use separate source trees and simulation harnesses.

### Try a complete hardware model in the browser

The [web simulator](https://circt.io/simulator/) runs the Verilated Ruby
exports in a worker. Choose a demo to run a fixed workload, then change
the input in **System** to compare the results.

The public site pins a specific workspace revision. To try the demos
from this checkout, use the [standalone web build](https://github.com/circtio/circt-web#test-the-web-ui-independently)
or run `bundle exec rake web:start` after `bundle exec rake web:check`.
Choose **Demos** or use the same query strings on your local simulator.

| Demo | What to watch |
| --- | --- |
| [OpenSPARC T1](https://circt.io/simulator/?runner=sparc_t1&demo=barrier) | Watch 32 strands meet at a barrier. Pause and choose **Recorded run** to scrub a native run while the live model stays paused. |
| [OpenSPARC T2](https://circt.io/simulator/?runner=sparc_t2&demo=strands) | Enable two strands from the same or different groups, then all eight. Compare dual picks and the rows written to memory. |
| [IBM A2O](https://circt.io/simulator/?runner=a2o&demo=chains) | Measure the span of four dependent or independent multiply completions. |
| [SonicBOOM](https://circt.io/simulator/?runner=boom&demo=pixels) | Count 16 lit pixels in three orders and compare branch recoveries. |
| [NVIDIA NVDLA](https://circt.io/simulator/?runner=nvdla&demo=mnist) | Draw a digit or choose an MNIST sample. Follow a five-layer CNN from the input through the feature maps to ten signed scores. [Inspect a single filter](https://circt.io/simulator/?runner=nvdla&demo=filters). |

The [web build guide](https://github.com/circtio/circt-web/tree/main/tools/processors)
explains how to reproduce the binaries and source archives.

### Run twelve historical systems

In the web simulator, choose **Projects → Hardware archive**. Try the
[PDP-1](https://circt.io/simulator/#archive/pdp1), pause the display and
choose **Open in simulator** to inspect the same clock in the debugger.
While previewing another machine, press **Escape** to return to your
project. The toolbar gear opens **Settings** even with Projects closed.

Choose **Demos → Game ROMs** for four original open programs on the
Atari 2600, Amiga, PlayStation and Super Nintendo.

The [examples and commands](examples/common/retro/README.md) also cover
the Apollo Guidance Computer, Cray-1 vector processor, PDP-1, Intel 4004,
Yamaha YM2151, PDP-11/70, HP-35 and Altair 8800.
The [controls and media guide](https://github.com/circtio/circt-docs/blob/main/docs/public/reference/historical-systems.md)
includes a program you can enter with the Altair switches.

Choose **Original** in the archive or **Normal** in the simulator to pace
the Atari 2600, Apollo, PDP-1, Intel 4004, YM2151, HP-35 or Altair 8800
against its hardware timebase. **Max** measures how
fast your machine can run it. The [clock checks](examples/common/retro/README.md#measure-clock-rates)
explain how to compare the board counter with the original system.

Run a packaged model with Python 3.10+ and Node 22+ or Bun. Only hardware
rebuilds need a reference checkout.

```sh
bundle exec ruby exe/rhdl examples atari2600 demo --png harvest.png
bundle exec ruby exe/rhdl examples ym2151 demo --wav operators.wav
bundle exec ruby exe/rhdl examples cray1 demo
```

### Explore T2, A2O, BOOM and NVDLA

Start with a small block in the Ruby simulator. These demos use the
checked-in Ruby and need no reference checkout or HDL compiler. With
only Ruby installed, run `ruby --disable-gems examples/boom/bin/boom demo`.
With the workspace bundle installed, use the CLI for all four.

```sh
bundle exec ruby exe/rhdl examples sparc-t2 demo
bundle exec ruby exe/rhdl examples a2o demo
bundle exec ruby exe/rhdl examples boom demo
bundle exec ruby exe/rhdl examples nvdla demo
```

After initializing the corresponding reference, use `verify` to reproduce
the Ruby, `check` for an Icarus comparison, and `compare` to run the same
programs on two Verilator 5.048 builds. By default the second build replaces
the demonstrated units inside the design. Add `--system` to work with
its complete Ruby hierarchy. For example, to test a local BOOM edit, run

```sh
work=$(mktemp -d)
bundle exec ruby exe/rhdl examples boom import --system --out "$work/tile"
# Edit a component in "$work/tile" before running the comparison.
bundle exec ruby exe/rhdl examples boom compare --system --input "$work/tile" --out "$work/run"
bundle exec ruby exe/rhdl examples boom replay --build "$work/run" --out "$work/sweep" --sweep
```

The last command reuses both executables to check 144 BOOM inputs.
The corresponding sweeps check 126 combinations of T2 strands and loop
lengths, all 63 A2O loop lengths, and 22 NVDLA inputs including all ten
digits and twelve filter cases.
Omit `--sweep` to repeat the default
programs. Only replay a trusted build. The recorded hashes detect a
changed binary but cannot establish who made it.

## Rake tasks

Run `bundle exec rake packages:verify` to check the pinned project
revisions, links between projects, standalone workflows and documentation.
Use [isolated snapshots](packages/circt-workspace/README.md#test-an-isolated-component)
to test one component with just its declared dependencies.

Start with the tests for the component you changed. The short suite
includes two Apple II audio tests that use Icarus Verilog and the
reference RTL. After installing the [test dependencies](https://github.com/circtio/circt-docs/blob/main/docs/contributing/verification.md#dependencies)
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
archives and compares Ruby, FIRRTL, JavaScript and Rust counters on five
compiled backends. It checks the JavaScript and Ruby construction graphs
on the shared Rust interpreter, plus 3,584 conditional vectors on seven
engines including the pure Ruby reference. The
[workspace guide](packages/circt-workspace/README.md) lists prerequisites
and explains how to update a pin. The [command reference](https://github.com/circtio/circt-docs/blob/main/docs/contributing/verification.md#rake-tasks)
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
