# Cray-1

## Vector wake

Watch V1 load with 64 input samples. Integer vector addition doubles each element
into V2. The graph overlays the source and result so a missing transfer leaves a
visible hole.

Open `?runner=cray1&demo=wake&speed=max` in the web simulator.
From the workspace root, use Node 22+ or Bun to run the installed model.

```sh
bundle exec ruby exe/rhdl examples cray1 demo
```

The exchange package and instruction sequence in `guest/wake.py` finish after 178
clocks. All 64 writes must target consecutive word addresses 128–191 and equal the
doubled 64-bit inputs. The final sum is 21,952.

## Hardware and program

Cray VI's single CPU with the full functional unit configuration and register files
executes Cray-1 parcels. A host memory board supplies an exchange package,
instruction parcels and data bursts. No I/O processors or multiprocessor network.

The selected CPU is the Cray VI implementation in the upstream Cray-XMP_CPU
directory. This workload uses the Cray-1 instruction set on one processor. The
1,024-word board memory supplies instruction parcels and a one-clock
acknowledgement pipeline.

Use `--panel output.raw` for the hardware output. Two arrays of 64 little-endian
16-bit samples for V1 and V2. Checks use the full words.

## Rebuild

Use Python 3.10+, Verilator 5.048 and a C++17 compiler. WebAssembly builds also
require Emscripten (tested with 3.1.69).

Compare native and browser outputs in the workspace.

```sh
git submodule update --init -- examples/cray1/reference
examples/cray1/bin/cray1 check
```

The standalone Model source archive includes the required HDL. In its
`processor` directory run `python3 rebuild.py ../out` and `../out/cray1`.
Append `--wasm` to build the browser module or `--modified` to try local edits.
The recipe applies its changes to a temporary copy.

## Source

[Zorislav-Shoyat/Cray-on-FPGA at 9f5fc1317731](https://github.com/Zorislav-Shoyat/Cray-on-FPGA/tree/9f5fc1317731e4bb7caacac3c30a6a0108bff1ac)

Cray-on-FPGA by Zorislav Shoyat, based on the Cray replica by Chris Fenton. GPLv3.
See the original headers.
