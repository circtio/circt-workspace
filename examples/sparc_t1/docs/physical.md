# OpenSPARC T1 chip8 board

[Source](../utilities/source.rb) follows `tools/src/sims/chip8.config` at
`cd7329b3334928e865d70918eabaf988c33e7fd6`. Its 45 design lists select
`MODEL_CMP8`, all eight SPARC cores, the FPU, CCX, four L2 banks, both
dual-channel DRAM controllers and the original CTU, EFC and pad banks.
`FPGA_SYN` is off. The full system uses Sun's `OpenSPARCT1` top.

## Digital boundary

The [driver](../simulation/main.cpp) uses the same [board](../simulation/physical/board.hpp)
for timed Sun RTL and SystemVerilog compiled from raised Ruby. It merges board
events, pending Verilator events and retirement samples in picoseconds, then
reevaluates the chip until the package pins settle.

* **Clocks.** The board supplies the 200 MHz differential JBus clock, the
  raw clock delayed by 300 ps and a [VCO](../simulation/physical/pll.hpp)
  driven by PLL reset and feedback. The CTU retains the dividers and gates.
  The timed reference keeps Sun's 10 ps clock-header delay. In raised hardware
  `phase_10ps` samples the gated clocks after global repeaters update.
* **Cold reset.** Power-on reset asserts at 703 ps and releases on JBus rising
  edge 15. JTAG reset releases on the second falling TCK edge. JBus reset
  releases 20 cycles after all 37 clock enables assert. `Board::ready()` marks
  that edge. Global reset, fuse distribution and CPU wakeup follow in hardware.
  `physical_accelerate` selects the counter jumps and 2:14:12 CMP, DRAM and
  JBus divisors in `slam_init.v`, independently of CPU `fast_boot`.
  `Board(false)` keeps the long counters and 4:16:16 divisors.
* **Pads.** [Staging](../utilities/physical/pads.rb) splits receive data, drive
  data, output enables and invalid controls. The board resolves JBus pull-ups
  and package readback externally. Conflicting active bus drivers, invalid
  controls after reset and disagreeing clock replicas fail the run. After
  cold reset, four consecutive JBus rising edges with the same pack at
  `3'b111` signal a fatal DOK request. The board stops and identifies that
  pack. DDR strobes retain the 1250 ps post-mux delay.
* **Fuses and SSI.** The default image starts with `0xe60000ff`, enabling
  all eight cores. Other rows start at zero. The reference uses Sun's delayed
  array read. The raised array uses a 45 ns acknowledgment. The
  [serial device](../simulation/physical/ssi.hpp) serves boot bytes in
  `0xfff0000000..0xffffffffff`. It checks alignment, initialization and odd
  parity and uses the deterministic `+off_random_sys` turnaround.
* **DDR2.** With `fast_boot` set, the [controller setup](../utilities/physical/dram.rb)
  applies Sun's `cmp_dram.v` power-up settings for four channels, four ranks
  and `+SYSTEM_DV_MATCH=2`. The original queue sends initialization commands.
  L2 starts disabled. The [DIMM model](../simulation/physical/boot_memory.hpp)
  observes mode, ACTIVATE and READ on each channel's CK pins. It returns
  four beats of [image data and check bits](../simulation/physical/dram_image.hpp)
  on DQ and CB with all 36 DQS strobes. Internal DRAM requests are trace
  observations only. They do not trigger a response.

## Reproduce the checks

Start in the workspace root with Ruby 3.3, Bundler, Python 3, a C++17
compiler and Icarus Verilog (`iverilog` and `vvp`). Follow the
[compiler and host setup](../../../README.md#compile-and-simulate), then run

```sh
git submodule update --init -- examples/sparc_t1/reference
python3 -m venv .venv
.venv/bin/python -m pip install pyslang==10.0.0
export CIRCT_SLANG_PYTHON="$PWD/.venv/bin/python"
bundle exec rspec spec/examples/sparc_t1/source_spec.rb spec/examples/sparc_t1/physical
```

The [specs](../../../spec/examples/sparc_t1/physical) compare every VCO edge
through lock at both divisors with Sun's original PLL, exercise 8192 input
patterns per receiver type and compare 65,536 seeded random samples. The SSI
test exchanges real MOSI and MISO bits through the JBI controller, CTU divider
and three HSTL pads on each implementation. It checks four read sizes and
a byte write with readback. The DDR checks compare controller startup with
and without Sun's power-up forces over 850 clocks. They also compare strobe
timing and column order for two adjacent read bursts with Sun's `dimm.v`.
[Full diagnostic setup](diagnostics.md) is separate.

Both runs share board assumptions. These checks cover digital cold startup,
serial traffic and DDR2 bootstrap reads. They leave warm reset, arbitrary
frequency changes and physical timing margins unverified. DTL and HSTL
drivers settle before the next sample without modeling the 1 ps output
slew, analog strength or metastability.
External JBus devices are idle. The DIMMs support the diagnostic read path.
Writes, reads of uninitialized data and unsupported burst lengths fail the run.
