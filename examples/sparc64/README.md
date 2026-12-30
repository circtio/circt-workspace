# Running both SPARC64 cores

The W1 FPGA design uses two physical [OpenSPARC T1 cores](raised/s1_top/T1-CPU/rtl/sparc.rb).
The [upstream S1 wrapper](https://github.com/freecores/sparc64soc/blob/9ed5e6cd18839fc5f2c234d99d6696d4813aee1e/os2wb/s1_top.v#L133-L298)
and its [Ruby translation](raised/s1_top/os2wb/s1_top.rb) instantiate
`sparc_0`, `sparc_1`, a shared floating-point unit and a Wishbone bridge.
Sun's [full OpenSPARC T1](https://www.oracle.com/servers/technologies/opensparc-t1-page.html)
has eight cores connected through a crossbar to a shared L2 cache and
four DDR2 memory controllers.

The W1 fast-boot configuration runs thread zero of each core,
hardware strands 0 and 4.

[Run the web demo](https://circt.io/simulator/?runner=sparc64&demo=triangle).
The [triangle guest](firmware/dual_core_triangle.s) uses Rule 90 to draw
alternating rows. Each core takes two steps at once by XORing the previous
row shifted left and right by two bits. The two middle terms cancel.
Core 0 starts with one bit at column 127. Core 1 starts with columns 126
and 128. No host calculation supplies the framebuffer.

The native regression guest `dual_core_sum_squares` assigns four distinct
inputs to each core. Each computes a
partial sum of squares, reads the peer's partial from shared RAM and writes its
own reduction. Core 0 waits for the second reduction and checks both answers
before signaling completion. The expected partials are 87 and 940, and the
combined result is 1,027.

This is a bare-metal test of the existing W1 fast-boot patches. It covers
one active strand on each physical core, shared RAM and the Wishbone bridge.
It does not exercise a full operating-system boot, every hardware thread or
general cache coherence. Verilator's `threads:` option controls host simulation
parallelism independently of how many cores run the guest.

See [NOTICE](NOTICE) for the original sources, authors and modifications.
The design includes code distributed under the [GPL v2](COPYING) and the
[LGPL v2.1](COPYING.LESSER). The Wishbone arbiter retains its separate
permission notice.

## Run the guest

Run from the repository root. Follow the [CIRCT setup](https://github.com/circtio/circt-docs/blob/main/docs/circt.md#install-the-compiler)
and put Arcilator, a C++ compiler, `llc`, SPARCV9-capable `llvm-mc`, `ld.lld`
and `llvm-objcopy` on `PATH`. The runtime starts from
[the checked-in Ruby](raised/s1_top/os2wb/s1_top.rb). The first run elaborates
the hierarchy and compiles it with Arcilator. You can edit the Ruby without
installing Slang or downloading the RTL.

```sh
bundle exec ruby -Ilib <<'RUBY'
require 'rhdl'
require './examples/sparc64/utilities/runners/headless_runner'

runner = RHDL::Examples::SPARC64::HeadlessRunner.new(mode: :arcilator, arcilator_source: :rhdl_mlir)
begin
  program = runner.load_benchmark(:dual_core_triangle)
  result = runner.run_until_complete(max_cycles: program.max_cycles)
  p result.slice(:cycles, :mailbox_status, :mailbox_value, :timeout, :unmapped_accesses)
  abort 'SPARC64 dual-core check failed' unless result[:completed] && !result[:timeout] &&
    result[:mailbox_status] == 1 && result[:mailbox_value] == program.expected_value &&
    result[:unmapped_accesses].empty?
ensure
  runner.close
end
RUBY
```

Use `mode: :verilog` for Ruby-generated SystemVerilog on Verilator 5.048 or
`mode: :ir, sim: :compile` for the native Rust compiler. Both start from
the same Ruby files. Pass `verilator_source: :staged_verilog` with
`mode: :verilog` to use the independent Verilator reference. This requires
the reference submodule described below. Its [probe list](utilities/runners/staged_probes.vlt)
keeps the wrapper signals visible while Verilator optimizes the other nets.
Build native extensions with
`bundle exec rake native:build native:check` before running the native
tests, especially after updating from a version without the W1 PROM mapping.

## Regenerate the editable Ruby

From a workspace with the pinned CIRCT tools, GNU `patch` and `diff`,
install Slang in a local virtual environment. The verifier compares both
profiles against fresh imports in temporary directories. It also checks
that both configurations produce identical Ruby for the entire processor.

```sh
git submodule update --init --recursive examples/sparc64/reference
python3 -m venv .venv
.venv/bin/python -m pip install pyslang==10.0.0
export CIRCT_SLANG_PYTHON="$PWD/.venv/bin/python"
bundle exec ruby packages/circt-workspace/verify_imports.rb s1_top W1
```

To keep regenerated files for review, run both commands.

```sh
bundle exec ruby exe/rhdl examples sparc64 import --top s1_top
bundle exec ruby exe/rhdl examples sparc64 import --top W1
```

Without `--out` the importer writes to `examples/sparc64/import/TOP`.
Use `--out DIR` to select another new or empty directory. For a repeat
run, `--clean` replaces only a complete previous import of the same top.
It refuses additional files, symlinks and the checked-in runtime trees.
If you set `--workspace`, use a separate new or empty directory.

The W1 tree in [raised](raised) includes the 490 CPU files in
[raised/s1_top](raised/s1_top). Edit a processor class there once and both
profiles use it. The board adds only the top, interconnect and arbiter.
When updating the checked-in files, review and copy `import/W1/` into
`raised/`. Keep the independent `import_report.json` and
`source_manifest.json` from `import/s1_top/` under `raised/s1_top/`.
Review removed files with Git and run the verifier again. Simulation
reads only the editable Ruby files.

The default `s1_top`
contains both CPU cores and the OpenSPARC-to-Wishbone bridge. The
[W1 simulation profile](raised/Top/w1.rb) retains the original CPU
and bus fabric and exposes the peripheral-facing Wishbone endpoints.
The board’s unavailable DRAM, flash, Ethernet, UART, PLL and debug IP
are external to this profile. It does not simulate a complete FPGA board.

The importer stages a single Verilog-2005 translation unit under
`source_rtl/`. Use `--workspace /tmp/sparc-stage --keep-workspace` to
inspect it. Slang and CIRCT’s Moore dialect read identical source paths,
defines and includes. `import_report.json` records module definitions,
source locations, parameter values, reusable or fixed configurations and
unknown startup state. `source_manifest.json` records file hashes before
and after staging, line mappings, model hashes and reviewed bindings.
A null origin marks a generated or changed line. Simulation needs neither
JSON file.

To use a single register, load the [base definition](raised/s1_top/T1-common/common/dff_s.rb)
before any numbered specialization. For example,
[`DffS237`](raised/s1_top/T1-common/common/dff_s_237.rb) inherits the
logic from `DffS`. Its Ruby default of 77 bits reproduces that instance in
the CPU. The declaration in Verilog defaults to one bit. Both classes take
`SIZE:` for a different width.

The `startup_unknown` list in each module records registers whose initial
hardware value is unspecified. A zero at the start of two-state simulation
does not establish a reset value. Clear the PCX FIFO before checking its
head, and wait for an enabled read of a previously written address before
checking tag RAM data. The cluster reset and debug outputs become valid on
the first falling edge of the forwarded clock.

### Cycle-level simulation assumptions

The reference is `freecores/sparc64soc` at
`9ed5e6cd18839fc5f2c234d99d6696d4813aee1e`. Both profiles use
`FPGA_SYN` and `NO_SCAN`. The minimal boot patches reduce the initial
memory clear and start thread zero at count 320. Pass `--no-fast-boot`
to regenerate with original reset timing and a separate `--out`.

* The [PCX FIFO](models/pcx_fifo.v) queues 32 packets of 130 bits.
  The [cache directory](models/cachedir.v) is a dual-port, synchronous
  256 × 29 tag RAM. The SignalTap probe has no outputs.
* The staged importer opens the two cores’ unused scan, test and fuse
  outputs and ties unused logic-analyzer bits low. The profile identifies
  each of the 13 unconnected inputs and 90 undriven test outputs by module
  and pin. No wildcard binding covers future signal names.
* The pinned FPGA configuration contains 46 audited invalid-result X
  literals, including disabled reads, conflicting writes and invalid mux
  selects. Their two-state value is zero, matching Verilator’s
  `--x-assign 0`. The profile checks hashes before making those edits.
  This model cannot establish correctness of X-dependent logic.
* The TLB samples its lookup inhibit on both clock edges and holds it
  between edges. The staged CAM lookup includes the tag array in its
  sensitivity list. The original FPGA source and line numbers appear
  under `event_controls` in the manifest.
* The FPGA fill queue uses a blocking write and an independent read on
  the same edge. The [forwarding patch](patches/source/dfq_forwarding.patch)
  makes Verilator’s write-first result explicit using a nonblocking write
  and a same-address bypass.
* Cycle simulation omits the physical `#10` clock delay in the active
  `FPGA_SYN` branch of `T1-common/common/cluster_header.v` at line 56.
  Reset and debug enable are still sampled on the falling clock edge.
  W1 also omits two `#1` propagation delays on the arbiter state register.
  The report lists each instruction, its replacement and both file hashes.
  The independent RTL keeps the original fill queue, delays and invalid
  results. Verilator runs with `--no-timing`, so this comparison checks
  cycle behavior and cannot establish physical timing or skew.

## Boot and memory protocol

The high power-on reset vector at physical address `0xFFF0000020` jumps to
DRAM at `0x10000`. The fast-boot secondary reaches the same entry through
the low boot shim. The PROM and guest are identical across backends. No
host code schedules the two strands. ASR26 supplies each CPU and thread ID.
The runner loads the same 64-byte boot image at the low DRAM aliases
`0` and `0x8000`, the legacy ROM base `0x3FFFFC000` and the W1 PROM
base `0xFFF0000000`. The native simulator maps the 8 MiB W1 window to
sparse ROM storage at the legacy base. Uninitialized ROM reads return zero.
The bridge acknowledges its power-on clear without overwriting the
protected low boot image.

Loading a benchmark resets the processor and trace, clears the control
block at `0x1000` through `0x107f` and clears program and stack RAM from
`0x10000` through `0x1ffff` before loading the guest. A fetch can extend
past the end of the image. For example, Mandelbrot reads `0x10138` on
a cache line fill. Clearing this region prevents that read from returning
bytes left by an earlier sieve run. A processor reset alone preserves RAM.

The table lists big-endian 64-bit words, except for the one-byte entry lock.

| Guest address | Meaning |
| --- | --- |
| `0x1000`, `0x1008` | Completion status and result. The guest writes the result first. |
| `0x1010` | Single-entry LDSTUB lock |
| `0x1020`, `0x1028` | Single-entry owner and parked strand ASR26 values |
| `0x1040`, `0x1048`, `0x1050` | Core 0 ASR26 and two arithmetic results for the sum-of-squares guest |
| `0x1060`, `0x1068`, `0x1070` | Core 1 ASR26 and two arithmetic results for the sum-of-squares guest |

For the triangle the slots at `0x1040` and `0x1060` each hold four words.
These are ASR26, the number of complete rows, a running XOR and the number
of verified rows. The framebuffer at `0x2000–0x2fff` holds 128 rows of
32 bytes each, with the high bit on the left. The code publishes each row
count only after all four words and the checksum have been stored.

The existing `prime_sieve`, `mandelbrot` and `game_of_life` programs still
elect one worker. The runner reports `single_entry_claimed` for a successful
claim. Reporting `secondary_core_parked` also requires the losing LDSTUB and
the two distinct hardware witnesses, including the store in the parking
branch's delay slot. Both cooperative guests bypass that election. Use
`Programs.all(include_multicore: true)` to include them in program discovery.

## Completion and clock counts

The runner counts completed clock cycles, including four reset cycles.
Arcilator's initial 100 reset clocks prepare the model before counting
begins. Wishbone events use zero-based cycle numbers and record only
acknowledged transfers. A store takes effect on its acknowledgment.
`batch_cycles` controls how often Ruby calls the backend. The runner
still stops on the first nonzero completion store within a batch.
Status 1 means success, all ones means guest failure, and zero means
the guest has yet to finish. Check `timeout` and `unmapped_accesses`
alongside status.

The triangle completes on clock 94,039 with 22,859 acknowledgments.
The two processors draw 729 and 1,458 lit cells respectively. The native
and browser models agree on all 4,096 framebuffer bytes. Both Verilator
builds use the C++ Wishbone loop for the shared RAM and completion check.
Ruby initializes the native model and requests clock batches. The browser
worker calls the loop compiled to WebAssembly.

On a shared Xeon Platinum 8573C, the production Chromium 145 simulator
drew the triangle in 11.57 seconds at Normal and a median of 11.04 seconds
over three Max replays (8,519 clocks/s). These runs include the worker
round trips and live display. Each replay used 160-clock batches. The
[paired browser benchmark](https://github.com/circtio/circt-web/blob/d723c5e244704d811bcb736c7913b718056c3413/bench/results/verilator-5-048.md)
ran the whole guest in one call at 16,981 clocks/s on 5.048. The staged
[native model](../../prd/2026_12_30_verilator_5_048_prd.md#measurements)
ran at 14,800 clocks per wall second and 21,427 clocks per CPU second
in a separate series. Host load varied between series.

The sum-of-squares guest completed in 3,663 counted cycles with 835
acknowledgments. Its final status write occurred at cycle 3,662.
The test checks both active strand IDs, eight input reads, separate
partial sums and peer reads, two independent reductions, then a single
completion after the result store.

## Regression checks

Run `bundle exec rspec spec/examples/sparc64/import/reusable_cells_spec.rb`
to exercise the 17 reusable cell definitions directly in Ruby. The test
instantiates all 264 specializations at their original widths and again
with `SIZE: 131`. It checks high bits, reset polarity and timing, enables,
disabled scan pins and every legal multiplexer selection.

For the per-module comparisons, run
`INCLUDE_SLOW_TESTS=1 RHDL_FAIL_ON_PENDING=1 bundle exec rspec spec/examples/sparc64/import/unit`.
The test imports W1 using its original boot sequence. It checks 190
source files and compares 240 module definitions against Verilator.
This profile produces 492 classes. The checked-in fast-boot profile
produces 493 because it adds a nine-bit startup counter.

The FIFO and tag RAM checks require Icarus Verilog (`iverilog` and `vvp`).
Each stimulus runs on the model RTL and on fresh SystemVerilog exported
from the checked-in Ruby. The FIFO test fills 32 entries with distinct
130-bit packets, accepts a simultaneous read and write when full, drains
through the pointer wrap and then checks asynchronous clear.

```bash
bundle exec rspec spec/examples/sparc64/import/{pcx_fifo,source_bundle,source_raising}_spec.rb
bundle exec rspec spec/examples/sparc64/runners/{arcilator_runner,headless_runner,ir_runner,multicore,program_image_builder,verilator_runner}_spec.rb
cargo test --manifest-path lib/rhdl/sim/native/ir/ir_interpreter/Cargo.toml --lib sparc64_
INCLUDE_SLOW_TESTS=1 bundle exec rspec spec/examples/sparc64/integration/{triangle,multicore,w1}_spec.rb
INCLUDE_SLOW_TESTS=1 bundle exec rspec spec/examples/sparc64/integration/{raised_source,source_reference,runtime_correctness,runtime_parity}_spec.rb
```

Set `CIRCT_SPARC64_RTL_CACHE`, `CIRCT_SPARC64_VERILATOR_CACHE` and
`CIRCT_SPARC64_ARC_CACHE` to keep the independent RTL, generated
SystemVerilog and Arcilator builds in separate persistent directories.
The native Arcilator harness observes the external pins needed for the
Wishbone trace. It omits the internal register and wire dump.

The [W1 program test](../../spec/examples/sparc64/integration/w1_spec.rb)
connects the board's RAM and boot PROM ports to the same memory model
used by the processor tests. It disables the Ethernet master and leaves
the other peripheral responses idle. Arcilator runs all seven scenarios
through the raised arbiter and interconnect. They cover three benchmarks,
the two-core sum, an intentionally corrupted operand and each core held
at boot in turn. The test checks the strand IDs and compares every
acknowledged transfer with the staged CPU in Verilator.

The opt-in multicore checks compare every acknowledged Wishbone transaction
against the independent RTL on Verilator. Three candidates compile the
raised Ruby with Arcilator, Verilator and the native Rust compiler.
`:rhdl_ir_compiler` starts in a temporary tree containing only Ruby files
and freshly elaborates all 490 modules. The suite also stalls each core
in turn at boot. The surviving strand publishes only its partial sum and
waits for its peer until the test stops at 5,000 cycles. Changing the last
operand on core 1 from 19 to 20 yields 1,066 and guest failure. Reloading
a single-entry benchmark after the cooperative guest checks that neither
core's state nor an earlier completion survives the image change.
