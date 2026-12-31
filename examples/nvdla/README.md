# NVIDIA Deep Learning Accelerator

Run an INT8 convolution on NVIDIA’s open [NVDLA hardware](https://github.com/nvdla/hw/tree/1a65f1f5b48268accaa47c95f95c2601918be095).
The example uses the `nv_small` configuration of `NV_nvdla`. It has 64
multiply-accumulate lanes, a control bus (CSB) and a 64-bit AXI memory
interface. The [editable system](system/nv_nvdla.rb) has 339 specialized
modules and 3,195 instances including the top.

[Run the filter demo](https://circt.io/simulator/?runner=nvdla&demo=filters).
Choose **Identity**, **Edges** or **Sharpen**, then select an output pixel.
The highlighted neighborhood and the signed filter coefficients explain
the sum. The displayed INT8 result comes from the accelerator’s memory
writes. At pixel (3, 0) the edge filter produces 184 before clipping to
127. The hardware supplies zeros outside the image.

To follow all eight inputs, keep pixel (3, 0) selected, choose **Output 1**
and then **Input 6**. The kernel grid shows one slice of the weights.
This input contributes −17 to the total of 39. Select a different input
to inspect its contribution without rerunning the layer.

This is a simulation of the public open hardware design. Current Jetson
and DRIVE products have their own DLA revisions. The example uses no
GPU, TensorRT, CUDA or proprietary firmware.

## Start with one multiply-accumulate unit

From the workspace root, run the following with Ruby alone.

```sh
ruby --disable-gems examples/nvdla/bin/nvdla demo
```

The [editable unit](raised/nv_nvdla_cmac_core_mac.rb) multiplies eight
pairs of signed bytes. The data and weight nonzero masks select lanes.
The three-stage pipeline produces −31 for all lanes, −3 for the low four
and −28 for the high four. An idle slot separates the latter two results.

With the workspace bundle installed, the same command is available as
`bundle exec ruby exe/rhdl examples nvdla demo`. Initialize the pinned
source only for commands that regenerate or compare hardware.

```sh
git submodule update --init --depth 1 -- examples/nvdla/reference
dla=examples/nvdla/bin/nvdla
bundle exec "$dla" source
work=$(mktemp -d)
bundle exec "$dla" verify
bundle exec "$dla" import --out "$work/mac"
bundle exec "$dla" export --input "$work/mac" --out "$work/rtl"
bundle exec "$dla" check --input "$work/mac"
```

Use the [workspace compiler](https://github.com/circtio/circt-docs/blob/main/docs/public/installation/dev-environment.md#install-the-pinned-compiler)
and set `CIRCT_SLANG_PYTHON` to Python with `pyslang==10.0.0`. The pinned
template tools need GNU Make, cpp, Perl and Python 3. The [Icarus
testbench](simulation/mac_tb.sv) compares all 65,536 signed byte pairs,
then 4,096 more pipeline slots with lane masks and idle cycles.

## Run the whole accelerator

Install Verilator 5.048, a C++ compiler and Make. Use the shell variables
above. Each output directory must be new or empty.

```sh
bundle exec "$dla" verify --system
bundle exec "$dla" export --system --out "$work/system-rtl"
bundle exec "$dla" compare --system --jobs 2 --out "$work/pair"
bundle exec "$dla" replay --build "$work/pair" --out "$work/sweep" --sweep
```

`run --out DIR` builds the vendor design alone. `compare --out DIR`
substitutes just the editable MAC inside that design. With `--system` the
second build uses the whole Ruby hierarchy exported through FIRRTL.
`--jobs` sets compiler parallelism. Replay executes trusted local binaries
and checks their hashes and the driver sources. The sweep covers three
filters and four inputs. To edit the entire design, use
`import --system --out DIR` and pass that directory to
`compare --system --input DIR --out OTHER_DIR`.

The [register program](simulation/layer.hpp) configures the convolution
DMA, sequence controller, two multiply arrays, accumulator and single
data processor (SDP). It enables consumers first, then starts DMA. The
[host](simulation/accelerator.hpp) clocks both interfaces together and
holds each memory response until the accelerator accepts it.

| Byte address | Contents | 64-bit transfers |
| --- | --- | ---: |
| `0x000` | 8 × 8 image with eight signed channels | 64 reads |
| `0x400` | Eight 3 × 3 × 8 kernels plus 64 bytes of alignment padding | 80 reads |
| `0x800` | 8 × 8 pixels with eight signed outputs each | 64 writes |

Channel zero uses the selected filter. The remaining seven kernels combine
signed samples from all eight channels. Every output goes through the
hardware accumulator and signed INT8 conversion. Pooling and channel
normalization are present in the design and idle for this layer.

With the supplied clock and memory timing, the host sees buffer clear
at clock 8,298. It issues the last of 70 configuration writes at 8,453
and observes the SDP interrupt at 9,672. This includes 1,219 clocks from
the final start write to the interrupt. These counts describe this
simulation setup.

The [Ruby checker](utilities/layer.rb) builds input words independently,
checks CSB handshakes and AXI addresses, IDs, data and responses, and
recomputes all 512 signed output bytes. The comparison also requires
every event to occur at the same clock in both models. See
`summary.json`, `reference/*.log` and `ruby/*.log` in the output directory.
A passing run ends with `DONE 9672 8453 144 64 512`.

## Hardware source and scope

The [source list](utilities/rtl-files.txt) selects the generated NVIDIA
templates and 36 of NVIDIA’s FPGA memory models from the same revision.
Both sides use those memory interfaces. ASIC test logic and physical
memory macro timing are outside the example. The configuration ROM
offsets are derived from the pinned SystemRDL register order.

The reference build compiles those Verilog files directly. For the Ruby
import, [normalization](utilities/normalize.py) orders declarations, splits
independently written lanes and resolves unknown literals to zero.
The [import configuration](utilities/system.rb) ties off six unused
lookup-table inputs in this configuration. The simulation covers the
direct INT8 path and the specified transactions. It does not establish
equivalence for arbitrary neural networks or clock ratios.

NVDLA Open Source Project. Copyright © 2016–2017 NVIDIA Corporation.
The modified hardware is distributed under the
[NVIDIA Open NVDLA License and Agreement v1.0](LICENSE).
