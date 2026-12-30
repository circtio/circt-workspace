# OpenSPARC T1

This project translates Sun's **chip8** digital system from the OpenSPARC T1
1.7 release into editable Ruby. Start with the [top module](raised/rtl/open_sparct1.rb)
or a [parameterized four-input mux](raised/common/rtl/mux4ds.rb).

All eight SPARC cores are present. Each core has four hardware threads.
They share the CCX crossbar, FPU, four L2 banks, memory controllers and I/O
subsystem. The [SPARC64 project](../sparc64/README.md) covers the smaller
S1 and W1 Wishbone systems separately.

## Try the Ruby sources

From the workspace root, initialize the package submodules and install the
[pinned CIRCT tools](https://github.com/circtio/circt-docs/blob/main/docs/public/installation/dev-environment.md#install-the-pinned-compiler) and Ruby
dependencies. Use a new directory for every output. The following build reads only the Ruby hierarchy.
It does not require Slang or the Sun checkout.

```sh
export WORK="$(mktemp -d)"
bundle exec ruby exe/rhdl examples sparc-t1 export --out "$WORK/rtl"
```

The result contains `OpenSPARCT1.fir`, `OpenSPARCT1.mlir` and `OpenSPARCT1.sv`.
The top-level pins include the digital pad interface and observational
ports. Change a copy of the tree with `--input DIR` to keep your checkout
clean. The [editability test](../../spec/examples/sparc_t1/raised_spec.rb)
recompiles the mux at seven bits and changes the input selected by a control
word. It tests the new hardware in Icarus without any source report.

The importer elaborated 898 Verilog definitions into 1,369 Ruby classes.
The hierarchy has 193,578 instances counting the root. Of the 86 Verilog
definitions with parameters, 26 produced classes with reusable widths.
Counting classes gives a different picture because one definition can
appear at many widths.

| Ruby classes | What can be changed |
| --- | --- |
| 474 | These classes come from 26 definitions, including flip-flops, multiplexers, buffers and wrappers. They account for 55,787 instances. Pass `SIZE:` to reuse them at another width. |
| 83 | The source takes parameters. Ruby preserves the logic for the selected configuration. To change a parameter, re-elaborate the source or edit the logic. |
| 812 | The source definition has no parameters. You can edit the Ruby logic directly. |

The [import report](raised/import_report.json) records the source defaults
for reusable cells and flags unknown startup state in 351 classes.
For each of the 83 classes with fixed parameters, `fixed_reason`
identifies a constraint on changing the parameters and gives a source
file, line and column.

The [reusable cell test](../../spec/examples/sparc_t1/reusable_cells_spec.rb)
runs all 474 classes in the Ruby interpreter at their original widths and
at 131 bits. It compares every output with Sun's Verilog in Icarus on both
clock phases, starting with the first valid capture. For cells with no
outputs it checks the input width and value.

For a hierarchical example, open the [settable flip-flop](raised/jbi/jbi_mout/rtl/dffsle_ns.rb).
The wrapper forwards its width to a child register with `SIZE: :SIZE`.
The test resizes a three-bit version to 1, 5 and 67 bits. It compares
Sun's RTL against the Ruby interpreter, the Rust interpreter on freshly
generated MLIR and the SystemVerilog emitted through FIRRTL.

Once you have the pinned Sun checkout, compare all nine parameterized
wrappers in the complete chip export with the original cells in Icarus.

```sh
ruby examples/sparc_t1/tools/verify-wrappers "$WORK/rtl/OpenSPARCT1.sv"
```

The [checker](tools/verify-wrappers) sets each possible combination of
inputs and register contents at the widths used by chip8. It compares
the register pins and outputs before and after the rising edge, after the
falling edge and after reset release. All 332,216 binary combinations
must agree in each of the four phases. This covers the selected widths
and settled digital values. It excludes coincident clock and reset edges.

## Reproduce the import

The [importer](utilities/importer.rb) uses the same
`CIRCT::Import.from_source` and strict `CIRCT::Raise.to_dsl` calls as
the ao486 and SPARC64 projects. It checks the hierarchy before writing
any classes. The simulator loads those Ruby files and calls
`to_circt_design(fresh: true)`. It rejects modules that came from cached
compiler operations.

```sh
git submodule update --init --depth 1 -- examples/sparc_t1/reference
python3 -m venv "$WORK/slang"
"$WORK/slang/bin/python" -m pip install --only-binary=:all: pyslang==10.0.0
export CIRCT_SLANG_PYTHON="$WORK/slang/bin/python"
bundle exec ruby exe/rhdl examples sparc-t1 source
bundle exec ruby exe/rhdl examples sparc-t1 verify
```

`verify` stages a fresh checkout of the selected files in a temporary
directory, runs the Moore and Slang importer and compares every file.
`import --out "$WORK/raised"` saves a new tree for inspection.
`stage --profile raised --out "$WORK/staged"` saves the inputs used by
the importer, including the ordered `root.sv`, options and change log.
Use `--profile reference` to examine the independent timing model.

[The source manifest](raised/source_manifest.json) records all source
and staged hashes, defines, adaptations and open pin bindings. The 45 Sun
file lists select 720 compilation inputs and 12 included files. Of these
732 files, 494 enter the importer byte for byte. The staging scripts adapt
238 copies for SystemVerilog syntax, clock phases, memories, pad connections,
two-state behavior and monitoring. Each modified file has a recorded reason.
Ruby source coordinates refer to these staged files. The stage verifies
all inputs against the pinned Git tree before modifying copies.

The comparison has two preparation paths. The [reference check](../../spec/examples/sparc_t1/reference_monitors_spec.rb)
compares the SHA-256 of each prepared file with Sun's original and the import
manifest. In particular, the timed reference keeps Sun's TLB and instruction
cache arrays byte for byte.

| What happens to each original file | Files |
| --- | ---: |
| Unchanged on both paths | 494 |
| Changed only on the path to Ruby | 76 |
| Changed differently on each path | 98 |
| Same change on both paths | 64 |

The last group includes pad models, observation ports and syntax updates.
A mistake shared by both builds could go undetected in a whole-chip
comparison. The cell tests below compare selected models directly with
the original files.

## Run the Sun programs

On x86-64 Linux, install a C++ compiler with coroutine support, Perl and
Make. Install the [Sun diagnostic tools](docs/diagnostics.md) and the
same Verilator 5.048 release used by the other workspace simulators.
The native compilation is expensive. Start with two build workers and
reuse the binaries for subsequent executions.

```sh
export CIRCT_T1_TOOLS="$WORK/t1-tools"
examples/sparc_t1/bin/setup-diagnostics "$CIRCT_T1_TOOLS"
bundle exec rake deps:verilator
unset VERILATOR_ROOT VERILATOR_BIN
export PATH="$HOME/.local/opt/verilator-5.048/bin:$PATH"
bundle exec ruby exe/rhdl examples sparc-t1 build --jobs 2 --out "$WORK/build"
bundle exec ruby exe/rhdl examples sparc-t1 replay --build "$WORK/build" --out "$WORK/runs"
```

Use `compare --out "$WORK/clean"` for a clean run. It assembles and
validates the selected programs before building either simulator. Both
`compare` and `replay` run the following two tests by default. To choose
a subset, pass `--diagnostic NAME` once per program in the order to run.
Only replay a trusted build directory. Replay checks both binary hashes
and uses the current diagnostic builder and trace checks. Rebuild after
editing the board, RTL or Ruby hardware.

| Sun target | What the driver checks |
| --- | --- |
| `red_pcr_pic:chip8_mini` | Strand 0 starts at the fast vector, writes and reads the performance counter registers, enters RED mode and reaches the hypervisor good trap. |
| `tso_fs8cvs:chip8` | All 32 strands enter their own routines, each executes the false-sharing store loop four times and reaches the good trap. The driver verifies the barrier and all 128 result bytes in L2. |

The longer `red_tlb:chip8_mini` program is opt-in. It reads and writes all
64 entries of both translation lookaside buffers on strand 0, with L2
bypassed. Run it separately to reuse the same binaries.

```sh
bundle exec ruby exe/rhdl examples sparc-t1 replay --build "$WORK/build" \
  --diagnostic red_tlb:chip8_mini --out "$WORK/tlb"
```

Two more opt-in tests exercise the shared floating-point unit on strand 0.
Sun's [conversion programs](docs/diagnostics.md#floating-point-conversions)
compare signed integer conversions and exception flags, then the driver
checks the last result and status register in L2.

```sh
bundle exec ruby exe/rhdl examples sparc-t1 replay --build "$WORK/build" \
  --diagnostic fitod_rnd_near:chip8_full \
  --diagnostic fitos_rnd_near:chip8_full --out "$WORK/conversions"
```

The reference builds from the staged Sun Verilog with its original timed
local clocks. The candidate compiles the Ruby classes through FIRRTL,
HW MLIR and SystemVerilog. Both use the same board, image and L2 preload
contract. The chip starts with L2 bypass enabled and fetches its first
instruction from a DDR2 model through the package pins. Each execution
saves the memory requests in `dram.tsv` and the cycle, strand, virtual PC
and observed physical PC at writeback in `retire.tsv`. These are Sun's
W-stage events, including faulting accesses and retries. The runner checks the
ordered program steps, trap masks, timeouts and data before comparing
both traces. The build writes `sha256.json` with the identities of the
Ruby input tree, staged reference, simulation harness, FIRRTL, HW MLIR,
SystemVerilog and both binaries. Each `comparison.json` records those
hashes alongside the diagnostic image identity and observed results.
The `run_sha256` section covers both sets of simulator inputs, cycle counts,
cache readback and traces. The programs and L2 data must agree across runs.
Only the header selecting each simulator's L2 array bindings may differ.
The runner checks the files and executable hashes again before recording a pass.

When a push to `main` changes this project, [GitHub Actions](../../.github/workflows/tests.yml)
also runs the edited CPU check and reuses the two verified executables for
the TLB and floating-point programs. Select `native_imports` to request
the same comparisons from a manual workflow run.

For a day after the default comparison, the `chip8-pair` artifact contains
`reference/VT1`, `raised/VT1` and `sha256.json`. The subsequent jobs restore
the executable bits and run `replay` against that pair. Only use an artifact
from a trusted run on a compatible Linux host. The hashes detect a changed
executable but cannot authenticate a replacement manifest. The
`chip8-comparisons`, `chip8-TLB` and `chip8-floating-point` artifacts
include the observations and both traces for each passing diagnostic.

The following results come from Verilator 5.032 with Sun's fast boot
enabled. The runner compares the two executions directly. Its pass
criteria come from the diagnostic programs, so the counts here serve
as a reference for reproducing these runs.

| Sun test | Strands passed | Cycles | W-stage events | DRAM reads | Checked L2 bytes |
| --- | ---: | ---: | ---: | ---: | ---: |
| `red_pcr_pic` | 1 | 12,652 | 51 | 57 | 0 |
| `red_tlb` | 1 | 250,974 | 1,572 | 1,705 | 0 |
| `tso_fs8cvs` | 32 | 27,168 | 21,053 | 18 | 129 |
| `fitod_rnd_near` | 1 | 10,835 | 662 | 18 | 16 |
| `fitos_rnd_near` | 1 | 16,569 | 1,954 | 18 | 16 |

## Check that an edit reaches the CPU

The optional [negative control](tools/verify-edit) copies just the Ruby
sources, sets reserved bit 3 in the performance control register read path
and rebuilds both whole-chip simulators. Run it after the passing tests.
It costs another full native build.

```sh
bundle exec ruby examples/sparc_t1/tools/verify-edit "$WORK/pcr-edit"
```

In [Sun's counter test](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/assembly/arch/prm/rst/red/red_pcr_pic.s#L98-L116),
the processor reads the register and compares it with `0x222`. Both
traces must match through the branch delay slot. The original enters
`pic` and reaches the good trap. The edited CPU reads `0x22a`, branches
to `bad_end` and triggers a bad trap. The checker rejects unrelated
build and execution failures. It also fails if the edited run publishes
a passing comparison.

## What the comparison covers

The original external environment uses PLI, SAS and Vera. Here the board
implements the digital conditions for these tests. Both runs share
that model, so the [physical tests](docs/physical.md) also exercise individual
blocks against Sun's unmodified RTL. The [processor tests](docs/processor.md)
cover clocks, RAM ports, TLBs, register windows and FPU operations.
Isolated CPU runs exercise one strand at normal reset, four on the fast
vector and one on the RED-mode path.

* The selected configuration is two-state. Staged clock, SRAM and I/O
  adapters make specific timing and invalid-output choices. The shared
  importer rejects unsupported X/Z-dependent logic. Startup values are
  observable only after the design establishes valid state.
* The monitor samples the local IFU probes 11 ps after each active global
  CMP rising edge. This covers the enabled diagnostic clocks. Arbitrary
  core clock gating during a run would need additional checks.
* The board resolves split pad drivers, models clock phases and stops on
  conflicting drivers. Analog measurements, production scan, warm-reset
  recovery and physical pin timing are outside this comparison.
* The DDR2 model handles diagnostic reads from the input image. A read
  outside that image or a write to external memory stops the simulation.
  The false-sharing program enables L2 in software. Its writes remain in
  cache. General OS boot would need additional board support.
* Matching these programs establishes bounded execution parity. They do
  not supply an architectural proof, a complete regression of the original
  verification suite or a gate-level timing check.

## Choose a test level

From the workspace root, use the smallest suite that covers your change.

| Command | Coverage |
| --- | --- |
| `bundle exec rake 'spec:short[sparc_t1]'` | Import guards, build receipts, program steps and trace comparisons using local fixtures. These run without the Sun checkout or HDL tools. |
| `bundle exec rake 'spec:med[sparc_t1]'` | Adds the pinned source checks, hardware staging, the editable Ruby examples and block comparisons against Sun's RTL. |
| `RHDL_FAIL_ON_PENDING=1 bundle exec rake 'spec:full[sparc_t1]'` | After diagnostic setup, also runs the processor boot, all reusable cell comparisons, live L2 checks and Sun program generation. |

The whole-chip comparison and the edited-CPU check are separate commands.
Use [the Sun programs](#run-the-sun-programs) for changes that can affect
execution across multiple blocks.

## Source and license

The [submodule](https://github.com/changeyourname/OpenSPARC_T1/tree/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7)
pins a Git mirror of [Sun's release](https://www.oracle.com/servers/technologies/opensparc-t1-page.html).
All 11,057 regular files in the 1.7 tree matched the Oracle distribution
with SHA-256 `6a966b2d5f06665c3cf26f0559c1a8cb1467887492356d2d1482312a04d04451`.
The generated Ruby is derived from OpenSPARC T1, copyright © 2006 Sun
Microsystems, Inc. It carries the original source notices and is distributed
under the [GNU General Public License version 2](GPLv2_License_OpenSPARCT1.txt).
Refer to the upstream distribution for separate third-party and binary terms.
The project builds the needed tools from source or verified system packages.

To verify the mirror independently, run the following from the workspace
root. This optional check uses Python 3, bzip2 and Git. It compares the
complete commit even in a sparse checkout. It reads both archives without
installing or executing binaries from the release.

```sh
archive="$WORK/OpenSPARCT1.1.7.tar.bz2"
curl -fL https://download.oracle.com/technetwork/systems/opensparc/OpenSPARCT1.1.7.tar.bz2 -o "$archive"
examples/sparc_t1/tools/verify-release "$archive"
```

The file names and contents match. The executable bit differs on six
FPGA project files under `design/sys/edk*`. The chip8 build uses none
of those files.
