# HP-35

## The 3–4–5 triangle

Run the 3 ENTER × 4 ENTER × + √ sequence. Each entered number is squared using the
RPN stack. Clicking a key switches to manual input. Focus the keypad to use digits,
Enter, arithmetic keys, R for square root and P for π. Reset restores the
demonstration.

Open `?runner=hp35&demo=hypotenuse&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples hp35 demo
```

At 115,610 board clocks the eight closures have produced 5. The intermediate
results are 9, 16 and 25. In manual mode, 7 ENTER 2 + should give 9.

## Hardware and program

The classic arithmetic core drives the display through its A and B registers. The
adapter supplies timed keyboard closures. It omits the FPGA clock manager and PS/2
keyboard.

`guest/triangle.keys` supplies octal key codes. Each closure lasts 1,200 testbench
clocks followed by 12,000 released clocks. The recipe selects the classic core’s
ROM_35 image and exports the ROM address and opcode. The memory viewer reads the
768 microinstructions.

Use `--panel output.raw` for the hardware output. 14 cells in display order, mask
in the high nibble and digit in the low nibble.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. The VHDL stage uses GHDL
5.0.1 synthesis. WebAssembly builds also require Emscripten (tested with 3.1.69).

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/hp35/reference
examples/hp35/bin/hp35 check
```

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/hp35`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[vhdlnerd/classicHp at 12f422ac858f](https://github.com/vhdlnerd/classicHp/tree/12f422ac858f875b07d32827cee57fcd23ff857e)

classicHp by Brian K. Nemetz, MIT. The calculator executes the HP-35 microcode
supplied with that design.
