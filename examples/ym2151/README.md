# Yamaha YM2151

## Four operators

Run the measurement and press Play tone to hear the captured output. Two traces
show the left and right operator slots. The CLI can save the same measurement with
`--wav operators.wav`.

Open `?runner=ym2151&demo=operators&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples ym2151 demo --wav operators.wav
```

The diagnostic waits for the busy flag between register writes. It keys off after
12,288 samples and finishes after 16,384 stereo pairs. Expect 31 register writes
and a peak of 3,624 on each channel.

## Hardware and program

The eight-channel JT51 receives a clock, half-rate operator enable and
memory-mapped writes on channel zero. A single isolated hardware test tone
exercises the four operators. No recording or song data.

`guest/operators.py` configures algorithm 4 on channel zero. The capture uses the
sample strobe at 3,579,545 / 64 Hz. The WAVE header rounds to the closest integer
sample rate. No recorded audio is involved.

Use `--panel output.raw` for the hardware output. Signed 16-bit little-endian PCM,
interleaved left then right.

## Simulation timing

One board tick is one 3,579,545 Hz master clock. The operator enable alternates
on successive ticks. JT51 uses only rising edges. In the simulation copy each
clock toggle represents one rising edge. This saves an evaluation to lower
the clock between pulses. Disabled ticks still lower the sample strobe.
Reset, reset release and the tick after each bus write always clock the
register, LFO and timer latches.

`jt51_sh.v` implements JT51's delays as packed words or circular buffers.
Each enable shifts in one word, including during reset. The reset mask is
sampled on the clock because reset only changes on disabled ticks here.
The original bit-sliced implementation remains in `reference/hdl`.

The schedule requires the reviewed HDL and shifter. Editing a chip file in
`reference/hdl` selects the complete upstream design, including its shifter.
Editing only the local `jt51_sh.v` keeps that version in the build. Both
kinds of edits restore low and high clock evaluation on every master tick,
including power-on reset and disabled operator slots.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. WebAssembly builds also
require Emscripten (tested with 3.1.69).

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/ym2151/reference
examples/ym2151/bin/ym2151 check
```

For a clock-by-clock comparison with the pinned RTL, run
`python3 spec/examples/ym2151/compare.py` from the workspace root. This
checks all nine chip outputs for the diagnostic and a second run that writes
every register with varying data and delays. The reference receives every
master clock edge. The test also verifies that editing either shifter
selects full clock evaluation. Both runs use native Verilator and require Make.

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/ym2151`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[jotego/jt51 at 2ca6601e6e69](https://github.com/jotego/jt51/tree/2ca6601e6e69e1a3a529920506ee0657ccd30513)

JT51 by José Tejada Gómez, GPLv3. This diagnostic uses original register settings.
