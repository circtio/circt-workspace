# Original OpenSPARC T1 hardware import

**Status** Completed 2026-12-30. CI repeats the hardware comparisons on the new toolchain.

## Context

The smaller W1 project pairs two cores with a Wishbone bridge. Sun released
a different system in OpenSPARC T1 1.7. Its chip8 profile contains the eight
SPARC cores, 32 strands, shared floating-point unit, crossbar, four L2 banks,
memory controllers, I/O, clock, reset and eFuse logic. The [preceding
import](2026_12_30_source_raising_prd.md) passed the [workspace suite](https://github.com/circtio/circt-workspace/actions/runs/52725067604)
and the cold native comparisons before this work began.

## Goals and non-goals

Raise the full chip8 digital design from the original release with the shared
Moore and Slang frontend. Keep its hierarchy and editable Ruby in the example.
Check the same Sun diagnostics on independent RTL and hardware freshly compiled
from that Ruby. Identify specialized configurations, initialization, physical
models and any unavailable modes. Analog signoff, timing closure, external
peripherals and proprietary SAS or Vera execution are outside this scope.

## Phases, exit criteria and checklist

- [x] **Pin the reference.** First fail on a missing original submodule and
  chip8 source list. Verify the revision and release contents, then require
  all eight CPU instances and the original controller and cache banks.
- [x] **Prepare the design.** Reproduce each unsupported construct before
  translating it. Preserve provenance for every input and specialization,
  including clock and I/O adapters. Require functional tests against Sun's
  cells for phase changes, memory masks, reset and bus behavior.
- [x] **Raise all eight cores.** Start with failure to elaborate the real
  top. Require all active instances, a deterministic source report, editable
  Ruby and a fresh FIRRTL and HW export with the complete chip hierarchy.
  Reject missing definitions, accidental stubs and silently dropped paths.
  Give a source location for each fixed parameter specialization and for
  long Ruby expressions split across lines.
- [x] **Build diagnostics.** Start with missing upstream images. Generate
  real input images, symbols, expected masks and traps for original Sun
  tests. Reject unsupported events, missing or contradictory expectations
  and malformed input. Retain attribution and original licenses.
- [x] **Compare execution.** Fail on a bad trap, missing strand, incomplete
  trace or incorrect memory result. Use the same images and monitoring
  contract on independent reference RTL and on the new Ruby build. Exercise
  a short boot case and a self-checking 32-strand workload.
- [x] **Repeatability.** Exercise regeneration from a clean checkout,
  including a negative control for edited hardware. Publish the commands,
  timing profile, test scope and known limitations in the guides and CLI.
  Check regeneration and the short suite before integration. Run the
  long comparisons in GitHub Actions.

## Acceptance criteria

A reviewer can initialize the pinned submodule, regenerate the full system,
modify the generated Ruby, compile without reading the original operations,
and rerun both versions of the named Sun tests. Require all requested strands
to retire correctly. An instance count, successful compilation or a
single-core program on its own cannot establish whole-system correctness.

## Evidence

The submodule pins `cd7329b3334928e865d70918eabaf988c33e7fd6`. All 11,057
regular files in its 1.7 tree matched the Sun distribution archived by
Oracle (SHA-256 `6a966b2d5f06665c3cf26f0559c1a8cb1467887492356d2d1482312a04d04451`).
The chip8 configuration resolves 45 file lists, 720 compilation inputs and
12 included sources. The first complete source import produced 1,369 Ruby
definitions for 193,578 instances including the top.

Of the 732 Verilog and header inputs, 494 were unchanged on both paths,
76 changed only during import, 98 used different adaptations and 64 had
identical changes. A test rejects substituting the import profile for
the timed reference. The whole-chip comparison alone cannot detect an
error in a shared adaptation.

All 1,369 Ruby classes compiled through FIRRTL into 1,369 HW modules.
The first complete export failed the feedback check on nine JBus pad
paths. Moving external pulls and resolution to the shared board exposed
the correct signal boundary and permitted verification without flattening
the die. Tests now cover the held low clock phase, both reset modes,
asynchronous and synchronous memory paths and two-state wildcard cases.
An independent edit changed a new-width mux output from 0x41 to 0x23.

All five selected Sun diagnostic images build from assembly. The L2 tests check
304 array bindings and reproduce 147 watched rows across the two builds.
The first Ruby-derived run matched RED but stalled on the first core
availability load. A disabled read replaced the previous JBI packet
before its consumer sampled it. The 65- and 81-bit SRAM adapters now
capture the read on the correct edge. The consumer regression runs
against Sun's array under Icarus and the compiled Ruby under Verilator.

The rebuilt candidate and the staged Sun reference matched byte for byte
on the program, L2 preload data, W-stage and DRAM traces and cache results.
`red_pcr_pic` took 12,652 cycles with 51 W-stage events and 57 DDR reads.
All 32 strands passed `tso_fs8cvs` in 27,168 cycles with 21,053 W-stage
events, 18 DDR reads and 129 correct bytes. After enabling the original
JBI error monitors, the reference repeated both results without a trace
difference.

On strand 0, `red_tlb` wrote and read back all 64 entries in each of
the instruction and data TLBs. Both simulators reached the hypervisor
good trap in 250,974 cycles. All 1,572 W-stage events and 1,705 DDR
read requests matched.

On strand 0, `fitod_rnd_near` passed seven integer conversions in 10,835
cycles with 662 W-stage events. `fitos_rnd_near` passed 45 conversions in
16,569 cycles with 1,954 events. Each run had 18 DDR reads. Sun uses ICC
for the result and status branches, so those checks cover the low 32
bits of each difference. The runner also verifies the final 16 bytes in L2.
The diagnostic runner now assembles every selected image before starting
the native build and accepts one `--diagnostic` per requested program.

Independent Icarus runs matched the checked-in Ruby CPU across 798
cycles and the FPU across 170 samples. Of 557 classes from definitions
with parameters, 474 preserve reusable widths and 83 retain fixed
configurations. These represent 26 of the 86 parameterized source
definitions. The import check counts both classes and source definitions
and groups fixed classes by the first unsupported construct. The reusable
cells ran in the Ruby interpreter at their
original widths and again at 131 bits, with all observable outputs
compared against the original Verilog.

Forwarding width parameters changed nine wrappers in the emitted chip8
SystemVerilog. The other 1,381 emitted module bodies were byte-identical
to the earlier chip8 build. For a separate check at the original widths,
we compared the before and after HW MLIR for each wrapper using
`circt-lec`. Each unchanged child register output became a symbolic input,
and every child input was included in the observed outputs. All nine
combinational comparisons passed. Forcing the first child's data input
low on one side made each comparison fail. This check covers the wrapper
logic at the selected configuration. It does not establish equivalence
of all states of the entire system.

The scoped test tasks passed 67 short, 172 medium and 191 full examples.
The tiers are cumulative. The short task passed both sequentially and
in parallel. A system call trace confirmed that the sequential short run
opened no Sun source file and used no HDL compiler. All eight CLI checks
passed separately. The full run used a fresh installation of the Sun
diagnostic tools and the SDK's pinned Verilator 5.048.

The move to 5.048 exposed a problem at cycle zero on both full L2 binding
tests and on the Sun chip. Verilator reported a flattened DPI range of
`[0:0]` for a 156-bit SRAM word. The loader now checks the actual packed
range in the registered scope. Both L2 profiles passed the port and
live readback tests. A wrong width fails at the binding check. The tests
also reject a substituted top-level file and changes to the export while
the build reports progress.

We also changed the CPU in a copy of the generated Ruby, setting reserved
bit 3 of the PCR read path. The first 44 W-stage events matched, including
the delay slot of Sun's check. At event 45, cycle 11,812, the reference
entered `pic` at `0x2ddec0` and the edited CPU entered `bad_end` at
`0x2dded8`. Sun's CPU reached the good trap at `0x82000`. The modified
CPU reached the bad trap at `0x82020` and the runner withheld a passing
comparison. The first full edit check used Verilator 5.032.

With the final SDK, a fresh import matched all 1,369 files and their
provenance. The short rerun passed all 67 T1 tests and 52 CLI and importer
checks. On pushes to main that change chip8, and on a manual run with
`native_imports`, [CI](../.github/workflows/tests.yml) repeats the full
edit check and both default programs. It passes the two executable files
and their build hashes to separate TLB and floating-point jobs. Each job
checks those hashes and runs the same Sun programs on both simulators.
With Verilator 5.048, the [baseline](https://github.com/circtio/circt-workspace/actions/runs/52834110636/job/163551298220),
[edited CPU](https://github.com/circtio/circt-workspace/actions/runs/52834110636/job/163551298295),
[TLB](https://github.com/circtio/circt-workspace/actions/runs/52834110636/job/163563026892)
and [floating-point jobs](https://github.com/circtio/circt-workspace/actions/runs/52834110636/job/163563026889)
passed. Their build receipts matched the staged sources, generated Ruby,
FIRRTL, HW MLIR and SystemVerilog from the local build. The edited CPU
again diverged at W event 45. All five unmodified programs matched the
counts and traces above.

## Risks and mitigations

Use the exact chip8 configuration to keep reduced FPGA modes separate.
Check every modeled electrical boundary, distinguish uninitialized state
from valid data, and retain active logic inside simulation pragmas. Compare
clock phases and cache layout with Sun's verification environment. Keep
vendor sources immutable and build tools in isolated directories. Test
unit-level changes before the expensive system replay.
