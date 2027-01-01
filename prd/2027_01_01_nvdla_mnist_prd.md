# Recognize handwritten digits with NVDLA

## Status

Completed 2027-01-01

## Context

The nv_small board runs one 8 × 8 convolution. A classifier needs trained
weights, a sequence of layers, signed output scores and a host that waits for
each layer to finish. The original inspector is useful for teaching the math
and has existing shared links.

## Goals and non-goals

Make MNIST classification the main NVDLA example. Use 28 × 28 grayscale
inputs, a compact trained INT8 CNN and real NVDLA transactions for every
learned layer. Let visitors load examples and draw a digit. Keep the filter
experiment accessible. Training runs offline. The web app needs neither a
dataset download nor an inference service. General network compilation and
handwriting recognition beyond single digits are out of scope.

## Phased plan and exit criteria

1. **Model.** Red when there are no weights, sample inputs or independent
   expected scores. Train on the MNIST training split, export a deterministic
   model and evaluate the quantized network on the full test split. Exit with
   reproducible artifacts, documented provenance and a passing reference
   test for all ten classes.
2. **Simulation.** Red when a digit cannot run on the Verilated design.
   Program the layers, verify the DMA data and check the final scores. Exit
   when the vendor and exported designs agree on each trace and independent
   arithmetic agrees on every output. Recheck the three filters.
3. **Web.** Red when the gallery lacks the classifier or the worker cannot
   accept a new drawing. Ship a reproducible board and an interactive demo
   with inspectable results. Exit with passing model, worker, browser and
   mobile checks, including reset, changed inputs and legacy filter links.
4. **Integration.** Red when usage, provenance or component pins are stale.
   Update the example, workspace and public guides. Exit when the documented
   commands, links, source rebuild and pins have been verified.

## Acceptance criteria

An offline build classifies genuine, held-out samples. The web worker runs
the same register program, weights and signed arithmetic. Show results from
the hardware writes and distinguish a checked calculation from a correct
classification. Measure accuracy separately over all 10,000 test images.
Do not input labels or precomputed scores to the network.

## Risks and mitigations

* Check quantization, layout, rounding and clipping independently. Treat
  missing writes, incomplete layers and failed checks as errors.
* Test changing inputs during or after a run and ensure old predictions
  cannot be mistaken for new ones. Keep drawings local.
* Preserve model and dataset provenance and include the regeneration tools
  in the distributed source. Reproduce the binary in a clean directory.

## Implementation checklist

- [x] Trained, quantized model and independent expectations
- [x] Native simulation and bus parity
- [x] Browser demo, worker and packaged board
- [x] Documentation, clean rebuild and pins

## Verification

* Two seeded CPU training runs reproduced the same 11,848 weights,
  five shifts, test indices and ten example images. The independent
  INT8 model got 9,940 of 10,000 held-out examples right.
* The packaged Verilator WebAssembly board classified all 10,000 images
  through the grayscale input, using 39,455 clocks and five interrupts
  per image. All 100,000 signed scores matched the independent model.
  Hardware accuracy was 99.40%. The score bytes in test order have
  SHA-256 `5f95e5bc4729aaad0308ee396a5064e81746b8bc50affbb59569d79985703ee8`.
* `compare --system` and `replay --sweep` agreed on 11,188 events per
  digit and 754 events per filter case. Ruby independently checked the
  five layer configurations, feature maps and final signed scores.
* Tests cover each layer boundary, all bundled images, replacement of a
  drawing during replay and the three legacy filters. Chromium and
  Firefox ran the classifier at desktop and phone widths. The archived
  source reproduced both the Wasm and the pin list byte for byte.
* All 14 workspace components matched their pins. The site build and
  simulator walkthrough passed locally. The first layer breakpoint
  stopped at clock 25,073 with 4,608 output bytes checked. Resuming
  exposed the same ten final scores in memory and on the board.
