# From Chisel to editable Ruby with riscv-mini

This example imports Berkeley’s [three-stage RV32I Core](https://github.com/ucb-bar/riscv-mini/tree/3eda724c437c73f3192fcbaaf76ae93b5eb870b0).
It keeps the CPU, register file and machine CSRs inside the design. The test harness
provides separate instruction and data memories at the cache interfaces. The larger
Tile, its caches and external memory bus are outside the test.

## Inspect the generated hardware

[Emit.scala](Emit.scala) elaborates two **fixed configurations** independently.
Change a Scala generator parameter upstream and elaborate again to create another
configuration. The import does not reconstruct arbitrary Scala generators.

| Directory | Chisel constructor | ALU and branches |
| --- | --- | --- |
| [hardware/area](hardware/area) | `MiniConfig().core` | Area optimized |
| [hardware/simple](hardware/simple) | `CoreConfig(xlen = 32)` | Straightforward operators |

Start with the [register file](hardware/area/reg_file.rb), which has two combinational
read ports, a clocked write port and hardwired x0. Then follow the
[datapath](hardware/area/datapath.rb) connections to the
[controller](hardware/area/control.rb) through [Core](hardware/area/core.rb).
The [manifest](hardware/manifest.json) maps user-named signals to upstream Scala
locations and records the configuration, FIRRTL digest and uninitialized state.
The generated sources retain the upstream [BSD license](hardware/LICENSE).

Some FIRRTL locations point inside the Chisel library. To follow
`ctrlSignals_0` through `ctrlSignals_12` from `Lookup.scala` back to the
decoder, see the [ListLookup call](https://github.com/ucb-bar/riscv-mini/blob/3eda724c437c73f3192fcbaaf76ae93b5eb870b0/src/main/scala/mini/Control.scala#L147).
For `next_pc`, follow `Mux.scala` to the [MuxCase call](https://github.com/ucb-bar/riscv-mini/blob/3eda724c437c73f3192fcbaaf76ae93b5eb870b0/src/main/scala/mini/Datapath.scala#L81)
in the datapath.

The reader parses Chisel's CHIRRTL with firtool, infers memory ports, widths and
resets in CIRCT, and walks the typed FIRRTL operations. Ruby generation happens
before lowering to HW. Bundle fields retain their effective direction. Nested
field paths become underscore-separated members in the current Ruby Bundle DSL.
The emitted source uses named wires, muxes for ordered conditional connects,
clocked updates and explicit memories.

## Run from a workspace checkout

Start with `bundle exec rake 'spec:short[riscv_mini]'`. It runs both
imported ALUs in a new Ruby process with an empty tool path and gems disabled.
It checks the twelve ALU operations, including signed and unsigned comparisons.

For the remaining tests, install the [pinned CIRCT tools](https://github.com/circtio/circt-docs/blob/main/docs/circt.md)
and native Rust interpreter. `bundle exec rake 'spec:med[riscv_mini]'`
also checks both branch units, register-file timing and a Ruby-only edit
that changes the model ID and behavior. To exercise the reader and Arcilator
alongside the project, run the following tests.

~~~sh
bundle exec rspec spec/examples/riscv_mini/core_spec.rb \
  spec/rhdl/codegen/circt/source_firrtl_spec.rb spec/rhdl/sim/arcilator_hierarchy_spec.rb
~~~

Regeneration and independent comparison also require Git, JDK 17, Coursier
(cs on PATH), access to Maven Central on the first run, and Verilator with a
C++ toolchain for simulation. The project resolves Scala 2.13.7, Chisel 6.2.0
and its matching compiler plugin. It checks the upstream revision before compiling.

~~~sh
git submodule update --init examples/riscv_mini/reference
bundle exec examples/riscv_mini/bin/riscv-mini check
bundle exec examples/riscv_mini/bin/riscv-mini verify
bundle exec examples/riscv_mini/bin/riscv-mini verify --suite isa --backend all
~~~

The check regenerates both trees in a temporary directory and compares every
file. Verify includes that check. It runs six directed programs by default.
The ISA suite runs [all 41 selected upstream tests](https://github.com/ucb-bar/riscv-mini/blob/3eda724c437c73f3192fcbaaf76ae93b5eb870b0/src/test/scala/mini/TestConfig.scala)
on both configurations. Select `ruby` to simulate the editable hierarchy directly.
The five compiled choices are `interpreter`, `jit`, `compiler`, `arcilator` and
`verilator`. Use `all` to compare all six candidates. The Ruby candidate is
the slowest, so start with the default native interpreter when iterating.
Verification still needs the Chisel tools and Verilator to regenerate the
sources and build the reference. No RISC-V cross-compiler is required.

To inspect a new translation without overwriting edits, use an empty destination.

~~~sh
bundle exec examples/riscv_mini/bin/riscv-mini generate --out tmp/mini-regenerated
diff -ru examples/riscv_mini/hardware tmp/mini-regenerated
~~~

## What the comparison measures

Chisel independently emits SystemVerilog for the [Verilator oracle](reference_main.cpp).
For compiled backends a separate process loads the checked-in components, requests
a fresh FIRRTL build and verifies every module was generated. The Ruby interpreter
runs in its own process with an empty tool path, drives the same ports and samples
all register inputs before committing the clock edge. Each candidate and the
reference use independent memories and the same guest image. They compare every cycle from reset release
through the completion write, including valid fetch addresses, data requests,
selected write lanes, aborts and the host result. Invalid ports and unselected
byte lanes carry no comparable data.

[The upstream harness](https://github.com/ucb-bar/riscv-mini/blob/3eda724c437c73f3192fcbaaf76ae93b5eb870b0/src/test/scala/mini/CoreTests.scala) supplies
a 4 MiB image to each memory. Each 128-bit hex row contains four 32-bit words,
least-significant first. Reads take one cycle and sample the previous word on a
write. The first fetch must be at 0x200. The simple test must signal success
within 100 cycles and each other test within 15,000.

The archived core targets user ISA 2.0 and privileged architecture 1.7. It uses
the historical mtohost CSR at 0x780, with success indicated by 1. These tests
cover two-state operation with deterministic zero startup and four reset clocks.
Uninitialized registers and untouched memory are unspecified in hardware.
The suite does not establish four-state equivalence or current ISA compliance.
