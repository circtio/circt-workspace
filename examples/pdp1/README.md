# DEC PDP-1

## Phosphor figures

Hold a switch while the beam draws. Left selects increment 1, Right 5 and Trace 7.
The default increment is 3. The other coordinate always advances by 2. Fading
depends on plotted dots, so slowing the clock preserves the figure.

Open `?runner=pdp1&demo=figures&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples pdp1 demo --png figures.png
```

After 3,300,000 clocks the program in `guest/figures.py` has issued 525 display
operations. Save the spot intensities with `--png trace.png`.

## Hardware and program

The FPG1 CPU runs an 18-bit program from writable 4K core memory. Device 07 drives
the point display. A test-word input sets the horizontal increment. The hardware
multiply option, paper tape and typewriter are inactive.

An original 18-bit program reads two indexed sine samples in one’s complement,
performs DPY and reads the front-panel test word. The adapter supplies core memory,
a portable divider and phosphor persistence. A 1,024 × 1,024 point display maps to
a 256 × 256 intensity buffer.

Use `--panel output.raw` for the hardware output. One byte of intensity per point,
256 × 256 in raster order.

Each 5 µs memory slot occupies 250 FPGA clocks at 50 MHz. During Run the
staged sequencer advances over idle counter values up to the next named
state, memory strobe or display event. Each active state and each single
debugger step still uses the original clock. Fades follow beam strobes even
when the display refresh rate differs from the plotting rate.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. WebAssembly builds also
require Emscripten (tested with 3.1.69).

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/pdp1/reference
examples/pdp1/bin/pdp1 check
```

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/pdp1`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[hrvach/fpg1 at d89023632b47](https://github.com/hrvach/fpg1/tree/d89023632b475a1338dcf0bbca16fd05cdffb28f)

FPG1 by Hrvoje Čavrak, MIT. The display program and phosphor persistence model are
original.
