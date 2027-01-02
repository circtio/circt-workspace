# DEC PDP-11/70

## Rule 90 on the teletype

The first row contains one live cell. Each new cell is the XOR of the previous
row’s two neighbors. The rows on screen come from transmitted characters. Inspect
the terminal register or halt state in Waveforms.

Open `?runner=pdp11&demo=rule90&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples pdp11 demo
```

The program halts after 10,885 board clocks and 2,092 retired instructions. The
board checks all 288 bytes including CR and LF against an independent Rule 90
recurrence.

## Hardware and program

The W11a processor, MMU, internal bus and DL11 console run a bare-metal program
from 32 KiB of RAM. The host pulses the console start command and drains characters
using the DL11 remote access port. No disk or operating system.

`guest/rule90.py` emits PDP-11 instructions. `Eleven.vhd` starts the W11a via its
console interface and reads the DL11. The build uses explicit physical
instruction-bit indices for narrowed VHDL aliases and unique instance names for
GHDL synthesis.

Use `--panel output.raw` for the hardware output. 16 ASCII rows of 16 characters
plus CRLF.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. The VHDL stage uses GHDL
5.0.1 synthesis. WebAssembly builds also require Emscripten (tested with 3.1.69).

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/pdp11/reference
examples/pdp11/bin/pdp11 check
```

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/pdp11`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[wfjm/w11 at 7488b8cf110c](https://github.com/wfjm/w11/tree/7488b8cf110c8d106439bd5b7c1a8f84b7750ffb)

W11 by Walter F. J. Müller under GPLv3. The external memory and remote terminal
host use the original processor interfaces.
