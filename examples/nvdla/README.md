# Handwritten digit recognition on NVIDIA NVDLA

[Run the MNIST demo](https://circt.io/simulator/?runner=nvdla&demo=mnist).
Choose a digit to run a held-out sample, or use **Draw** and **Classify**
to test your handwriting. The worker runs a trained five-layer convolutional
neural network on NVIDIA’s open [NVDLA hardware](https://github.com/nvdla/hw/tree/1a65f1f5b48268accaa47c95f95c2601918be095).
The panel shows the actual feature maps and ten signed scores read from
AXI memory. The highest score wins. Your drawing stays in the browser.

The example uses the `nv_small` configuration of `NV_nvdla`. It has 64
multiply-accumulate lanes, a control bus (CSB) and a 64-bit AXI memory
interface. The [editable system](system/nv_nvdla.rb) has 339 specialized
modules and 3,195 instances including the top.

This is a simulation of the public open hardware design. Current Jetson
and DRIVE products have their own DLA revisions. The example uses no
GPU, TensorRT, CUDA or proprietary firmware.

## Recognize a seven with Ruby

From the workspace root, run the following with Ruby alone.

```sh
ruby --disable-gems examples/nvdla/bin/nvdla demo
```

The demo prints the first MNIST test image and computes the four hidden
layers in [Ruby](utilities/mnist.rb). It clocks the [editable eight-lane
MAC](raised/nv_nvdla_cmac_core_mac.rb) for the final convolution. Each of
the ten kernels consumes 48 groups of eight products. The network gives
7 a score of 64. The runner-up, 2, scores 9.

```text
INT8 scores for digits 0–9   -32 -19 9 5 -51 -39 -92 64 -14 1
Prediction 7   Label 7
```

## Follow the CNN in hardware

In the web simulator and in Verilator, the accelerator runs all five
layers. The [host](simulation/accelerator.hpp) waits for each completion
interrupt, acknowledges it and switches register groups. Each layer
reads the preceding layer’s writes directly. The host checks the results
without writing any activations or scores.

| Layer | Kernel | Stride | Output | Address | Right shift | Interrupt at clock |
| --- | --- | ---: | --- | --- | ---: | ---: |
| 1 | 5 × 5 | 1 | 24 × 24 × 8 | `0x2000` | 9 | 25,073 |
| 2 | 4 × 4 | 2 | 11 × 11 × 16 | `0x4000` | 8 | 30,971 |
| 3 | 3 × 3 | 1 | 9 × 9 × 16 | `0x5000` | 8 | 35,223 |
| 4 | 3 × 3 | 2 | 4 × 4 × 24 | `0x6000` | 8 | 37,159 |
| 5 | 4 × 4 | 1 | 1 × 1 × 10 | `0x7000` | 8 | 39,455 |

The [network](simulation/mnist.hpp) has 11,848 signed INT8 weights and
no biases. Input bytes are shifted right one bit to fit 0–127. The
28 × 28 image starts at `0x0000` with one grayscale byte and seven
zero lanes per pixel. The hardware applies ReLU to the first four
layers. At each layer the SDP rounds ties away from zero and saturates
to INT8. The last layer keeps negative scores. Inspect `0x7000` through
`0x7009` for digits 0–9. Six more bytes pad the last eight-lane group.

One inference takes 378 control writes, 3,756 AXI reads and 1,030 AXI
writes. **Hardware verified** means that the board observed all five
interrupts and checked all 8,240 output bytes, including the padding.
An ambiguous drawing can still be misclassified. The quantized model
classifies 9,940 of the 10,000 MNIST test images correctly (99.40%).
This measures the standard test split. Drawings have different stroke
widths, shapes and spacing.

## Check the editable unit

With the workspace bundle installed, the Ruby demo is also available as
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
and checks their hashes and the driver sources. The default workloads
are MNIST test image 0 and three single-layer filters. The sweep covers
all ten digits and twelve combinations of filter and input. To edit the
entire design, use
`import --system --out DIR` and pass that directory to
`compare --system --input DIR --out OTHER_DIR`.

The [register program](simulation/layer.hpp) configures the convolution
DMA, sequence controller, two multiply arrays, accumulator and single
data processor (SDP). It enables consumers first, then starts DMA. The
[host](simulation/accelerator.hpp) clocks both interfaces together and
holds each memory response until the accelerator accepts it. The
[checker](utilities/layer.rb) compares every accepted transaction and
clock, checks the register program, and recomputes the signed outputs
from the original pixels and weights. See `summary.json` and the
`reference/*.log` and `ruby/*.log` traces. The default CNN run ends with

```text
DONE 39455 37326 3756 1030 8240 digit 7 scores -32 -19 9 5 -51 -39 -92 64 -14 1
```

## Inspect a single convolution

[Run the filter demo](https://circt.io/simulator/?runner=nvdla&demo=filters).
Choose **Identity**, **Edges** or **Sharpen**, then select an output pixel.
At pixel (3, 0) the edge filter produces 184 before clipping to 127.
The hardware supplies zeros outside the image.

Keep pixel (3, 0) selected, choose **Output 1** and then **Input 6**.
The kernel grid shows one slice of the weights. This input contributes
−17 to the total of 39. Select a different input to inspect its
contribution without rerunning the layer.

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

The checker recomputes all 512 signed output bytes. A passing filter
run ends with `DONE 9672 8453 144 64 512`.

## Reproduce the model and accuracy

Training, calibration and evaluation are optional. The [training script](utilities/mnist.py)
uses the 60,000 training images for 24 epochs with affine augmentation,
then calibrates the shifts on 2,048 training images. It quantizes each
layer’s weights separately. The ten built-in examples are the first
image of each class in the test split. Their labels never enter the
convolution. The [model files](simulation/mnist) hold the kernels in
output, input, row, column order, shifts, images and test indices.

Use Python 3.12 on Linux with the CPU build of PyTorch 2.8.0 and NumPy
2.3.5. From the workspace root, run the following to audit the checked-in
model without retraining. The script verifies the dataset’s SHA-256 and
the ten bundled images before scoring the entire test split.

```sh
work=$(mktemp -d)
python3.12 -m venv "$work/env"
py="$work/env/bin/python"
"$py" -m pip install numpy==2.3.5
"$py" -m pip install torch==2.8.0+cpu --index-url https://download.pytorch.org/whl/cpu
curl -fL https://storage.googleapis.com/tensorflow/tf-keras-datasets/mnist.npz -o "$work/mnist.npz"
model=examples/nvdla/simulation/mnist
script=examples/nvdla/utilities/mnist.py
"$py" "$script" "$work/mnist.npz" "$model" --vectors "$work/vectors"
```

To retrain, write to a fresh directory. The fixed seed is 417. Floating
point training can vary with the CPU and libraries. For a downloaded
**Model source** archive, the audit script is `example/utilities/mnist.py`
and the model files are in `guest/mnist`.

```sh
"$py" "$script" "$work/mnist.npz" "$work/trained" --train
diff -r "$model" "$work/trained"
```

With the [web dependencies](https://github.com/circtio/circt-web#test-the-web-ui-independently)
installed, the optional check below runs the browser’s Verilator module
on raw images and checks every score against the exported vectors. Try
a dozen images first. The full run simulates 394,550,000 clocks.

```sh
bun web/test/scripts/check_mnist.ts "$work/vectors" 0 12
bun web/test/scripts/check_mnist.ts "$work/vectors"
```

The SHA-256 of all 100,000 scores, in test order and then digit order,
is `5f95e5bc4729aaad0308ee396a5064e81746b8bc50affbb59569d79985703ee8`.

The bundled grayscale pixels are unchanged examples from [MNIST](https://storage.googleapis.com/tensorflow/tf-keras-datasets/mnist.npz)
by Yann LeCun, Corinna Cortes and Christopher J.C. Burges, derived from
NIST data and distributed under [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/).
The example stores those pixels as decimal bytes.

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
