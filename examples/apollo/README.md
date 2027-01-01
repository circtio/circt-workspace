# Apollo Guidance Computer

## Luminary 099

Each row in System is a new time pulse, most recent first. Timing signals T01–T12
repeat during a memory cycle. Pause at a rope read and compare the octal S
register, physical rope address, last driven word lines and relay outputs.

Open `?runner=apollo&demo=luminary&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples apollo demo
```

After 25,000 FPGA ticks expect 43 T01 pulses, 44 T12 pulses, 31 rope reads and 19
core writes. The first 10,000 ticks give 17 T01 and 18 T12, matching the Icarus
fixture at 200 µs.

## Hardware and program

The FPGA gate network, channel 77 restart monitor, 2K erasable core and 36K fixed
rope use the repository's test-fixture sensor inputs. The 50 MHz clock models gate
delay, with a separate 2.048 MHz AGC clock. No spacecraft dynamics or landing
simulation.

The program comes from `roms/Luminary099.v`. The recipe uses the DE0-Nano gates
with explicit wired logic and the sensor levels from `test_agc.v`. `core_memory.v`
replaces the board RAM. The host supplies addressed rope words directly. Use the
signal monitor to follow initialization.

Use `--panel output.raw` for the hardware output. 32 rows of four little-endian
16-bit values, oldest first. Each has a one-hot phase, S register, word lines and
relay channel.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. WebAssembly builds also
require Emscripten (tested with 3.1.69).

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/apollo/reference
examples/apollo/bin/apollo check
```

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/apollo`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[virtualagc/agc_simulation at 95ebff500964](https://github.com/virtualagc/agc_simulation/tree/95ebff500964fc3b35065840a5298b7f0771e32f)

Mike Stewart's MIT-licensed AGC replica. The included Luminary 099 rope is the
Apollo 11 lunar module flight program from the Virtual AGC project.
