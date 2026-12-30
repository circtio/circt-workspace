# OpenSPARC T1 processor and shared FPU

Sun's OpenSPARC T1 1.7 `chip8` configuration has eight cores with four strands
each and one shared FPU. The [importer](../utilities/importer.rb#L12-L17)
checks the instance counts, including eight integer register files and sixteen TLBs.

## Reproduce the processor checks

From the workspace root, follow the [compiler and host setup](../../../README.md#compile-and-simulate).
Install Python 3, Icarus Verilog (`iverilog` and `vvp`), Verilator 5 and
a C++ compiler with coroutine support. These checks need no SPARC cross-compiler.

```sh
git submodule update --init -- examples/sparc_t1/reference
python3 -m venv .venv
.venv/bin/python -m pip install pyslang==10.0.0
export CIRCT_SLANG_PYTHON="$PWD/.venv/bin/python"
export RHDL_FAIL_ON_PENDING=1
bundle exec rspec spec/examples/sparc_t1/processor \
  spec/examples/sparc_t1/l2/arrays_spec.rb \
  spec/examples/sparc_t1/diagnostics/physical_pc_spec.rb --order defined
INCLUDE_SLOW_TESTS=1 bundle exec rspec spec/examples/sparc_t1/processor --tag slow
```

The first RSpec command checks individual blocks. The second runs the
isolated CPU and the Verilator JBI packet test. To run just the packet test,
use `spec/examples/sparc_t1/processor/jbi_arrays_spec.rb` with the same slow-test flags.

[ProcessorParity](../../../spec/examples/sparc_t1/processor/parity.rb#L22-L52)
uses Sun's original Verilog under Icarus as the oracle. CIRCT Moore and
Slang inspect the staged sources, then the SDK raises them to editable Ruby
components and compiles fresh SystemVerilog through FIRRTL. Most comparisons
run the generated design under Icarus. The JBI consumer test uses Verilator
to catch differences in how simulators order latch and register updates.

## What the programs exercise

- [The isolated CPU test](../../../spec/examples/sparc_t1/processor/boot_spec.rb#L93-L157)
  drives core 6 at its PCX/CPX pins. Normal boot fetches single instructions
  from the I/O port at VA `0xfffff0000020`, PA `0xfff0000020`. Fast boot wakes
  four strands at `0x40020` and returns 32-byte lines in two beats. Both paths
  run a decrement loop with taken branches, fall-through and delay slots.
  A third simulation runs the eight RED reset words and checks the indirect
  jump to `0x2dde30`. Each run compares requests, valid payloads and
  writeback events cycle by cycle.
- [The FPU test](../../../spec/examples/sparc_t1/processor/fpu_spec.rb)
  sends two-packet operations for eight destination cores. It compares each
  CPX request and the 145-bit packet one cycle later, including the strand,
  single- or double-precision result and IEEE divide-by-zero flag.
- [Chip8 diagnostics](diagnostics.md) exercise the crossbar, L2 and board.

## Clock, reset and retirement

[Processor controls](../utilities/processor/controls.rb) route `fast_boot` to
`tlu.tdp`. Low retains Sun's `RSTVADDR_BASE`. High selects `34'h10`, which the
Icarus test forces directly in Sun's RTL for the two fast modes.

Sun's cluster headers delay the local clock by 10 ps. The timed reference
keeps that delay. The [raised headers](../utilities/processor.rb#L79-L95)
sample the driver on a `phase_10ps` pulse ten picoseconds after each global
clock transition, so the synchronizer sees the repeater's new value. The
[clock test](../../../spec/examples/sparc_t1/processor/clock_spec.rb#L33-L65)
samples all three header variants at 9 and 11 ps on both edges.

The CPU's `retire_valid`, `retire_strand`, `retire_pc` and `retire_pa` pins
observe Sun's [writeback condition](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/env/cmp/pc_cmp.v#L202-L204).
Killed and ECC-replayed instructions drop out. A faulting instruction can
still appear before its retry. Read the addresses only on valid events.
The [physical PC test](../../../spec/examples/sparc_t1/diagnostics/physical_pc_spec.rb#L25-L47)
compares the per-strand holds and rollbacks against Sun's `pc_cmp.v` lines
565–605. During reset the MMU is disabled, so the physical PC equals the
low 40 logical bits. See the [TSO witness](../utilities/diagnostics/witness.rb)
for the first fault and the instruction-fetch bypass cases after translation starts.

## Memory phase checks

The [processor memory adapter](../utilities/processor/memories.rb) records
line numbers relative to Sun's [SRAM sources](https://github.com/changeyourname/OpenSPARC_T1/tree/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/design/sys/iop/srams/rtl).

| Directed comparison | Phase and limits |
| --- | --- |
| [Integer register file](../../../spec/examples/sparc_t1/processor/strand_state_spec.rb#L40-L108) | `bw_r_irf.v` lines 2323–2405 sample four operands on the falling edge. Bypass flops consume them on the next rising edge. The raised model holds them in place of Sun's subsequent X. Ignore the held value during the high phase. |
| [Caches and TLB](../../../spec/examples/sparc_t1/processor/cache_arrays_spec.rb) | The D-cache latches its row while high and reads or writes four masked ways on the falling edge. Instruction tag and data sense latches open low, the valid-bit latch high. The TLB samples CAM inhibit on both edges and clears valid bits asynchronously. Keep lookups separate from writes because the raised asynchronous reads also respond to array changes. |
| [Trap stack and queues](../../../spec/examples/sparc_t1/processor/register_files_spec.rb) | The 32×80 stack latches commands low and applies them on a rising clock or reset release during high clock. The 32×152 queue holds its last output across reset transitions until a new read. The 16×160 queue writes on `wr_clk` rising edges using 20 byte and four interleaved word enables. |
| [Directory and miss buffers](../../../spec/examples/sparc_t1/processor/l2_arrays_spec.rb) | The directory compares a registered valid bitmap and commits writes on the falling edge. Keep `sctag_dir_in` data stable through the access. The [one-hot ports](../utilities/processor/buffer_ports.rb) use the inputs to the access flops on the same rising edge. `bw_r_cm16x40` compares the registered key directly. `bw_r_cm16x40b` compares on the falling edge and transfers on the next rise. |
| [L2 SRAMs](../../../spec/examples/sparc_t1/l2/arrays_spec.rb) | The [L2 adapter](../utilities/l2/arrays.rb) writes tags on falling edges and masked data and VUAD entries on rising edges. The first cycle of a two-cycle data read is invalid. Tests compare Sun, staged and regenerated RTL, including the expected invalid-bit masks and fuse clocks. |

Keep write enables inactive across reset release on the 16×128, 16×160
and 32×108 arrays. Sun's event lists include reset release (`bw_r_rf16x128d.v`
line 152, `bw_r_rf16x160.v` line 609 and `bw_r_rf32x108.v` line 298).
The raised write ports wait for a clock edge. These tests do not cover
replaying a pending write at reset release.

### JBI packet timing

The I/O bridge sends requests between clock domains through the
[65-bit SRAM](../raised/srams/rtl/bw_rf_16x65.rb). On a rising read
edge the [packet register](../raised/iobdg/c2i/rtl/c2i_sdp.rb) must
capture the previous read result, even when the new request disables
the port. [Sun's array](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/design/sys/iop/srams/rtl/bw_rf_16x65.v#L249-L268)
updates the result after that edge. With combinational feedback, Verilator
could instead capture the disabled port's all-ones value and lose a
`CORE_AVAIL` request.

The [65- and 81-bit adapters](../utilities/processor/memories.rb#L169-L203)
sample the low-phase address and enable latches on the rising read edge.
The new result passes through the high-phase output latch after the consumer
samples the previous packet. Independent clocks require non-colliding
accesses. In the shared-clock JBI and MONDO configurations, Sun disables
the three cross-clock checks with `#(1,1,1)`. A same-row read sees the
old word before the falling-edge write. The [consumer regression](../../../spec/examples/sparc_t1/processor/jbi_arrays_spec.rb#L9-L71)
checks disable, consecutive reads and both phases of that write. Separate
tests exercise the default parameters, scan shift, hold, bypass and listen port.

## Two-state model and limits

[The staging code](../utilities/stage.rb) verifies the reference Git revision and
each input against its original blob before preparing a fresh output directory.
The processor adapters leave the reference submodule unchanged.

| Area | Supported behavior and boundaries |
| --- | --- |
| [Result literals and diagnostics](../utilities/processor/simulation.rb) | Only reviewed result sites get a two-state value. Examples include disabled reads, invalid mux selects and conflicting accesses that yield X. X-dependent behavior and startup data outside valid phases have no defined two-state value. |
| [Open pins](../utilities/processor.rb) | Named unconnected scan inputs and undriven scan outputs have explicit defaults. The D-cache model declares redundant-row fuse readback without implementing the fuses. The two readback outputs represent an unprogrammed repair array. |
| [One-hot buffers](../utilities/processor/buffer_ports.rb) | Zero or multiple asserted word lines cannot select a write. Treat multiple selects and same-row read/write conflicts as invalid. |
| [Timing and checks](diagnostics.md#startup-monitors) | The raised model omits physical margins and simulation-only monitors. The staged Verilator reference uses case equality at reviewed X-only checks and enables five startup reports on the first JBus reset release. The independent Icarus runs use Sun's original checks. |

### When a zero can hide an error

In the pinned chip8 configuration, preprocessing the 199 Verilog inputs
handled by the processor adapters exposes 144 X literals in executable HDL.
Fifteen appear in diagnostics, 75 are individual result substitutions and 54
belong to the memory blocks whose ports or timing change. The reference
adapter also lists one diagnostic in an inactive `INNO_MUXEX` branch. This
inventory describes explicit literals. Floating pins and uninitialized
registers can still produce unknowns in a four-state simulator.

A TLB miss gives invalid read data. Only use the returned translation after
a unique hit. Multiple hits have a lasting effect in Sun's model. It assigns X
to the data of each matching row. The two-state profile writes zero to those
rows, so a subsequent read can also return zero. Treat multiple hits as an
invalid stimulus. The profile also substitutes zero when both integer write
ports target one register or when overlapping window swaps corrupt a bank.
The strand test instead checks the **legal** forwarding case where a write
commits on the same edge as a window save.

Start with reset asserted and prime stored data before reading it. The
processor tests reject X or Z in sampled transactions after reset, ignore
inactive payload bits and treat Icarus `$error` as a failure even when
`vvp` exits successfully. A passing trace covers the exercised transactions.
It cannot establish equivalence for uninitialized data, prohibited collisions,
arbitrary clock races or scan-chain manufacturing tests.

[source_manifest.json](../raised/source_manifest.json) records input and
staged SHA-256 hashes, configuration, per-file changes and pin policy.
Adapter line numbers refer to Sun's original release. Compiler locations in
[import_report.json](../raised/import_report.json) refer to staged files.
For each new adaptation, add a directed comparison against unmodified RTL.
