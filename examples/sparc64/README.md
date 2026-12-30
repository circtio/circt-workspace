# Running both SPARC64 cores

The W1 reference contains two physical OpenSPARC cores. The fast-boot
configuration runs thread zero of each core, hardware strands 0 and 4.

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

## Run the guest

Run from the repository root. Follow the [CIRCT setup](https://github.com/circtio/circt-docs/blob/main/docs/circt.md#install-the-compiler)
and put Arcilator, a C++ compiler, `llc`, SPARCV9-capable `llvm-mc`, `ld.lld`
and `llvm-objcopy` on `PATH`. Initialize the reference with
`git submodule update --init --recursive examples/sparc64/reference`.
The first run imports W1 and compiles the simulation. Allow extra time
for a cold build. The following command executes the raised RHDL hierarchy
through generated MLIR and Arcilator.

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

For the patched reference RTL use `mode: :verilog, verilator_source: :staged_verilog`
with Verilator 5.048. The [native probe list](utilities/runners/staged_probes.vlt)
keeps the wrapper’s internal signals readable while allowing the compiler
to optimize the remaining nets. The raised Verilog path still has its own
signal layout. Use `mode: :ir, sim: :compile` for the imported runtime payload
on the native IR compiler. Build the native extensions with
`bundle exec rake native:build native:check` before running the native
tests, especially after updating from a version without the W1 PROM mapping.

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
block at `0x1000` through `0x107f` and loads the guest. A processor reset
alone preserves RAM. The table lists big-endian 64-bit words, except for
the one-byte entry lock.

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

```bash
bundle exec rspec spec/examples/sparc64/runners/{arcilator_runner,headless_runner,ir_runner,multicore,program_image_builder,verilator_runner}_spec.rb
cargo test --manifest-path lib/rhdl/sim/native/ir/ir_interpreter/Cargo.toml --lib sparc64_
INCLUDE_SLOW_TESTS=1 bundle exec rspec spec/examples/sparc64/integration/{triangle,multicore}_spec.rb
INCLUDE_SLOW_TESTS=1 bundle exec rspec spec/examples/sparc64/integration/{raised_source,runtime_correctness,runtime_parity}_spec.rb
```

The opt-in arithmetic checks compare every acknowledged Wishbone transaction
against staged RTL on Verilator. The five other paths use staged RTL on
Arcilator, raised MLIR on Arcilator, RHDL-generated Verilog on Verilator
and two native compiler inputs. `:imported_ir_compiler` uses the runtime
payload generated during HDL import. `:rhdl_ir_compiler` starts in a
temporary tree containing only the generated Ruby files, freshly elaborates
all 490 modules and compiles that design. The suite also stalls each core
in turn at boot. The surviving strand publishes only its partial sum and
waits for its peer until the test stops at 5,000 cycles. Changing the last
operand on core 1 from 19 to 20 yields 1,066 and guest failure. Reloading
a single-entry benchmark after the cooperative guest checks that neither
core's state nor an earlier completion survives the image change.
