# SonicBOOM

Run a Berkeley out-of-order RV64 core in Chipyard's `SmallBoomV3Config`.
The test instantiates `BoomTile` with its frontend, branch predictor,
execution units, reorder buffer, load/store unit and caches. The
[board](simulation/board.sv) drives hart 0 with no interrupts and
observes branch events and retiring instructions.

## Explore branch recovery

Start at the workspace root with the Ruby bundle installed.

```sh
bundle exec ruby exe/rhdl examples boom demo
git submodule update --init --depth 1 -- examples/boom/reference
bundle exec examples/boom/bin/boom source
```

The demo checkpoints twice, allocates integer registers, recovers the
younger branch and shows which register becomes available again.
[The exercise circuit](utilities/rename.sv) connects three editable blocks
so the user can step them together.

- The [branch mask](raised/branch_mask_generation_logic.rb) assigns up to
  eight unresolved branch tags and filters them on resolution or flush.
- The [free list](raised/rename_free_list.rb) reserves physical register
  zero and tracks allocations since each branch checkpoint.
- The [busy table](raised/rename_busy_table.rb) reports two source
  dependencies and accepts up to three writebacks per cycle.

Use the [pinned compiler](https://github.com/circtio/circt-docs/blob/main/docs/public/installation/dev-environment.md#install-the-pinned-compiler).
For import and verification set `CIRCT_SLANG_PYTHON` to an interpreter
with `pyslang==10.0.0`. Install Icarus Verilog for `check`.

```sh
work=$(mktemp -d)
bundle exec examples/boom/bin/boom verify
bundle exec examples/boom/bin/boom import --out "$work/rename"
bundle exec examples/boom/bin/boom export --input "$work/rename" --out "$work/rtl"
bundle exec examples/boom/bin/boom check --input "$work/rename"
```

The [testbench](simulation/rename_tb.sv) compares all meaningful outputs
against the three original SystemVerilog blocks on both sides of 8,192
rising edges. It primes the eight checkpoints before exercising recovery.
The destination bits are ignored when no physical register is available.

## Run the tile

With Verilator 5.048, a C++ toolchain and Make, use `run` for the
reference or `compare` for both builds. The second build replaces the
three original modules within BOOM's own pipeline. The standalone
exercise circuit is used only for the block-level checks.

```sh
bundle exec examples/boom/bin/boom compare --out "$work/tile" --jobs 2
```

The [RV64 program](simulation/main.cpp) starts at 0x10000. It loads N
from a cold cache line at 0x80000000 and branches around a summation
loop. It stores the result in that cache line, loads it back, increments
it, and writes both answers through two ordered mailbox stores.

| Case | N | First response latency | Mailbox values |
| --- | ---: | ---: | --- |
| fallthrough | 1 | 1 cycle | 1, 2 |
| short | 5 | 1 cycle | 15, 16 |
| delayed | 37 | 5 cycles | 703, 704 |

Check the two `delayed.log` files in the output directory. A `C` event
contains the ROB head index and the instruction word read from BOOM's
debug instruction memory. A `B` event contains branch allocation, tag,
live mask, resolution mask and misprediction. `A`, `D` and `E` are
TileLink handshakes. `W` reports a mailbox write. The
[validator](utilities/source.rb) requires the complete in-order stream,
a cold fill and grant acknowledgement, branch resolution and both correct
results. In `fallthrough` the branch exits immediately as predicted.
In `short` and `delayed` the core must recover from a misprediction.
`DONE` records the last cycle, the number of retiring instructions and
the number of mispredictions.

## Edit the full tile

Start with [BoomTile](system/boom_tile.rb) or [BoomCore](system/boom_core.rb).
The [hierarchy](system/hierarchy.json) maps 218 editable classes to their
source files. The design has 327 instances including the tile itself.
The example can export that whole tree directly from Ruby.

```sh
work=$(mktemp -d)
bundle exec examples/boom/bin/boom verify --system
bundle exec examples/boom/bin/boom import --system --out "$work/boom"
bundle exec examples/boom/bin/boom export --system --input "$work/boom" --out "$work/rtl"
bundle exec examples/boom/bin/boom compare --system --input "$work/boom" --out "$work/test"
bundle exec examples/boom/bin/boom replay --build "$work/test" --out "$work/sweep" --sweep
```

The comparison builds the original tile and a second tile entirely
from Ruby, with the same external board and TileLink manager. On the
pinned versions the runs produce 51 matching events through cycle 136
for `fallthrough`, 75 through cycle 190 for `short` and 241 through
cycle 374 for `delayed`. The logs and
`summary.json` include the observations needed to check a local edit.

Use `replay` on trusted local comparison builds. It checks both binary
hashes before running the programs again. With `--sweep` it checks 18
loop lengths at eight memory latencies from 1 to 32 cycles. Rerun
`compare` to compile new edits.

The [import adapter](utilities/system.rb) selects 201 modules from
Chipyard's hierarchy and adds the 17 SRAM models described below. For
the two-state import it removes three passive simulation assertions and
uses zero for the 15 disabled memory read ports that return unknown data
in four-state simulation. The original RTL retains the assertions.

## Configuration and limits

The board uses the [generated RTL](https://github.com/whitfija/boom-rtl-reference/tree/700ee91a2c604969668521fdf702450b12e280eb/rtl)
pinned in the reference submodule. Its
[provenance](https://github.com/whitfija/boom-rtl-reference/blob/700ee91a2c604969668521fdf702450b12e280eb/PROVENANCE.txt)
identifies [Chipyard](https://github.com/ucb-bar/chipyard/tree/157dd69e49b9866be2bf8db390ee78bc38cd4438)
and [BOOM](https://github.com/riscv-boom/riscv-boom/tree/ba03175e0a3cf5c0d5a7f14d385ac1c8998c4428)
and records firtool 1.75.0 for the original Chisel generation. This
example starts from that SystemVerilog. The corresponding notices are
[BOOM](LICENSE) and [Chipyard](LICENSE.Chipyard). Chipyard also pins
[Rocket Chip](https://github.com/chipsalliance/rocket-chip/tree/ece7b9ad544b07df39cd13b6fd7236562a26355d)
([Berkeley](LICENSE.Berkeley), [SiFive](LICENSE.SiFive)) and
[HardFloat](https://github.com/ucb-bar/berkeley-hardfloat/tree/0ecaef097ce2accbd16a61613699450ed5533f29)
([license](LICENSE.HardFloat)).

The generated source includes memory wrappers but omits their 17
external SRAM implementations. Both builds use the same
[synchronous models](simulation/memories.sv). They hold the last read
when disabled and return the old word on a same-edge read and write.
The [memory test](simulation/memories_tb.sv) checks both port conventions.

The single-client TileLink manager services one request at a time.
It supplies boot ROM, one cacheable line and two 32-bit result registers
at the serial peripheral's address, 0x10020000. The short program needs
no evictions, probes, coherent peers, or real UART. An unexpected release
or architectural exception fails the run. These are two-state functional
tests with `SYNTHESIS` defined.
