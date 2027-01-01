# MITS Altair 8800

## Light ribbon

Toggle A15–A8 to change the sense switches read by IN FF. Stop waits for an
instruction boundary. Use Examine with the switch address, set A7–A0 to a byte and
choose Deposit. Next examines the following byte. Run resumes execution at the
selected address.

Open `?runner=altair8800&demo=ribbon&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples altair8800 demo
```

After 1,200,000 clocks the program in `guest/ribbon.py` has produced 39 port writes
and 419 correctly framed serial bytes. The panel has latched 228 complete scans.

## Hardware and program

The complete Tang Nano design includes an 8080, 64 KiB RAM, 88-2SIO, panel
controller, debouncers and serial shift registers. The adapter drives physical
switches and samples the LEDs and UART at the board pins.

The adapter clocks the input shift register, holds each command and release for
eleven simulated milliseconds each, and decodes 8N1 from the TX pin. The staged RTL
lets the CPU use RAM during Single Step, including operand fetches. It stops at
instruction boundaries in turbo mode. The memory viewer mirrors the falling-edge
RAM writes.

Use `--panel output.raw` for the hardware output. A 512-byte circular UART buffer,
oldest retained character at max(0, chars − 512) modulo 512.

The 27 MHz board enables its CPU every 22 clocks in the regular mode.
During Run, the staged RTL advances idle divider spans up to the next CPU,
serial, front-panel or debounce edge. The adapter also stops at UART bit samples
and command boundaries. Repeated writes on the same RAM address preserve the synchronous read
value on both the first and subsequent falling edges. Reset, switch pulses
and single steps keep their original clocks. Turbo is a switch on the replica, independent of the
web simulator's speed setting.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. WebAssembly builds also
require Emscripten (tested with 3.1.69).

Build just the program and write `altair8800.bin` without the FPGA checkout.

```sh
examples/altair8800/bin/altair8800 build --rom-only --out tmp/altair8800
```

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/altair8800/reference
examples/altair8800/bin/altair8800 check
```

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/altair8800`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[charlesmmorais/altair8800-tang-nano-20k at fe1b518a759e](https://github.com/charlesmmorais/altair8800-tang-nano-20k/tree/fe1b518a759e905fde9b487f76efe189994525d6)

Altair 8800 for Tang Nano 20K by Charles Morais Magalhães, MIT.
