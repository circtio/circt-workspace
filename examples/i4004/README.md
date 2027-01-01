# Intel 4004

## Fibonacci on four wires

Each RAM cell shows one sum in decimal and binary. The carry flag identifies the
exact additions that wrapped. Pause during an instruction to see the multiplexed
data bus.

Open `?runner=i4004&demo=fibonacci&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples i4004 demo
```

After 1,672 clocks the model has written 16 characters to the 4002 and checked 16
readbacks against the output port. The low nibbles sum to 99. The first 256 clocks
load the program ROM.

## Hardware and program

One 4004, one 256-byte 4001 and a 4002 share the multiplexed four-bit bus. The host
programs the 4001 through its debug port during reset. No PYNQ AXI peripherals.

`guest/fibonacci.py` emits 4004 opcodes. `mcs4.sv` connects the three chips to the
four-bit shared bus. The board checks the data write and carry before checking each
output, then stops on the sixteenth term.

Use `--panel output.raw` for the hardware output. Sixteen byte pairs, each
containing a nibble and its carry-out.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. WebAssembly builds also
require Emscripten (tested with 3.1.69).

Build just the program and write `i4004.bin` without the FPGA checkout.

```sh
examples/i4004/bin/i4004 build --rom-only --out tmp/i4004
```

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/i4004/reference
examples/i4004/bin/i4004 check
```

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/i4004`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[argueta-xyz/mcs-4-pynq at c9af390d1c1f](https://github.com/argueta-xyz/mcs-4-pynq/tree/c9af390d1c1ff37327ebef935976c4a5558399be)

MCS-4 PYNQ by Argueta et al., Mozilla Public License 2.0. See LICENSE.hardware and
source headers.
