# OpenSPARC T2

Run Sun's OpenSPARC T2 1.3 FPGA system with one, two or eight active
strands. The system contains one T2 core, its two four-strand pickers, the
CCX crossbar and Wishbone bridges. The C++ harness supplies the clock and
memory. The FPGA configuration omits the server chip's other seven cores,
shared L2, DDR controllers and on-chip I/O. See [chip8](../sparc_t1/README.md)
for a different, eight-core T1 system.

## Start with the selectors

Run these commands at the workspace root after installing the Ruby bundle.
The first command runs two copies of the [Ruby thread selector](raised/pku_pck_ctl.rb)
without an external HDL tool or Sun checkout. Each four-bit mask selects
one ready strand. Cancelled picks leave the age order unchanged.

```sh
bundle exec examples/sparc_t2/bin/sparc-t2 demo
git submodule update --init --depth 1 -- examples/sparc_t2/reference
bundle exec examples/sparc_t2/bin/sparc-t2 source
```

Use the [compiler setup](https://github.com/circtio/circt-docs/blob/main/docs/public/installation/dev-environment.md)
with firtool 1.162.0. Set `CIRCT_SLANG_PYTHON` to a Python interpreter with
`pyslang==10.0.0` for import and verification. Icarus is needed for
`check`. Write outputs to fresh directories.

```sh
work=$(mktemp -d)
bundle exec examples/sparc_t2/bin/sparc-t2 import --out "$work/picker"
bundle exec examples/sparc_t2/bin/sparc-t2 verify
bundle exec examples/sparc_t2/bin/sparc-t2 export --out "$work/export"
bundle exec examples/sparc_t2/bin/sparc-t2 check
```

The import takes the original selection and LRU equations from
`pku_pck_ctl.v`. It converts the FPGA clock gate and eight-bit flop into
an enabled register with asynchronous clear. Scan shifting and spare
gates are outside the functional model. The [testbench](simulation/picker_tb.sv)
compares the raw pick, stored LRU and scan output before and after the
rising edge. It sweeps 8,192 combinations of normal, speculative and valid
masks and the power-saving bit, cancelling every fifth grant.

The same `check` command also tests the two instruction-cache SRAMs
from the full Ruby tree. The [fill test](simulation/fill_tb.sv) changes
the data after the clock rises, then reads both words back in all four
ways. It checks both the 17-bit and 16-bit halves against Sun's arrays.
The [register-file test](simulation/irf_tb.sv) writes through each
write port and reads all 72 bits back on three ports. It checks the
case where the previous write is still enabled as the read clock rises.

## Run the processor

Install Verilator 5.048. Use `run` for the original units, or `compare`
to build that system and then substitute the Ruby export at both picker
instances. The rest of the processor runs Sun's Verilog in both builds.

```sh
bundle exec examples/sparc_t2/bin/sparc-t2 compare --out "$work/board" --jobs 2
```

The [board adapter](utilities/source.rb) exposes the existing TCU enable
mask in place of the FPGA board's constant 1. It observes the eight pick
bits and reads the strand tag from each memory bridge. The
[guest](simulation/main.cpp) starts at 0x20, enables the instruction cache
through ASI 0x45 and reads its hardware strand ID through ASI 0x63. It sums
1 through N starting at that ID, stores the result at 0x1000 + 8 × ID,
loads it, adds one and stores 64 bytes farther on. The two stores go to
different banks. Every enabled strand must write its own pair in order.
The store buffer can forward a load, so a load need not produce a read
on the external bus.
For the eight-strand run, N is 7 and the final values are 29 through 36.
Both groups must pick in the same cycle at least once on multi-group runs.

Look for `PICK`, `TRACE` and `DONE` in the logs under `reference/` and
`ruby/` in the output directory. Each event must agree cycle for cycle.
`DONE` records the last cycle, the selected strand mask in hexadecimal
and the number of cycles in which both groups picked a strand.

| Run | N | Active strands | Last cycle | Two picks | Events |
| --- | ---: | --- | ---: | ---: | ---: |
| one | 5 | 0 | 453 | 0 | 64 |
| both_groups | 3 | 0 and 4 | 458 | 6 | 96 |
| eight | 7 | 0–7 | 637 | 192 | 348 |

This test covers functional two-state behavior with the tested clock
sequence. The 8 KiB memory supports aligned 64-bit transfers. Unexpected
I/O and unsupported accesses stop the run.

## Edit the complete FPGA system

Use `--system` to switch from the picker to [t2](system/t2.rb). The
[inventory](system/hierarchy.json) maps 2,755 Ruby classes to the FPGA
sources. Parameters account for the difference between 2,282 module
definitions and 2,755 specializations. The hierarchy contains 60,705
instances including the top, the core, both thread groups and the bridges.

```sh
bundle exec examples/sparc_t2/bin/sparc-t2 verify --system
bundle exec examples/sparc_t2/bin/sparc-t2 import --system --out "$work/t2"
bundle exec examples/sparc_t2/bin/sparc-t2 export --system --input "$work/t2" --out "$work/hardware"
bundle exec examples/sparc_t2/bin/sparc-t2 compare --system --input "$work/t2" --out "$work/system" --jobs 2
bundle exec examples/sparc_t2/bin/sparc-t2 replay --build "$work/system" --out "$work/sweep" --sweep
```

Use the last command on trusted local comparison builds. It checks both
binary hashes and runs seven loop lengths on 18 strand masks, including
each strand in isolation. Omit `--sweep` to repeat the three default runs.

The second build in this comparison uses only the SystemVerilog emitted
from Ruby and the C++ harness. The [import adapter](utilities/system.rb)
exposes the same observation ports, translates Verilog gate primitives,
and removes propagation delays and redundant clock drivers. It keeps the
clock-gating latches. The store-buffer and valid-bit read outputs update
after the rising edge so the next pipeline stage sees the previous result
on that edge. The integer register file checks for read/write conflicts
throughout the high phase as the write controls settle. The next stage
receives the read data captured at the falling edge. Instruction-cache
fills can also change during the high phase. The model holds the final
address, enable and data and writes the SRAM on the falling edge. The divider's
complementary selects allow the input latch to use the global clock
directly when the output mux bypasses the divider. Scan clocks are off.
Unknown data and unused scan pins are zero in the two-state model.
Manufacturing tests and physical clock timing are outside this example.

## Source

The pinned [mirror](https://github.com/hml1006/OpenSPARC-t2-comment/tree/62b33458c0e9503285c7c334b8eed7696592e571)
provides the 231 inputs in Sun's FPGA synthesis list. All 1,626 tracked
files under its design and libs directories matched the corresponding
files in [Oracle's T2 1.3 archive](https://download.oracle.com/technetwork/systems/opensparc/OpenSPARCT2.1.3.tar.bz2)
with SHA-256 `06069cfb54c96ffec3ab4629959a4b8f4b6abb024bfb833deea6159001aca2eb`.
Sun's hardware is covered by [GPLv2](GPLv2_License_OpenSPARCT2.txt).
See the original notices in the reference and Ruby files for the terms
of individual third-party modules.
