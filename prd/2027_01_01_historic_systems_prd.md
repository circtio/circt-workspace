# Twelve historical systems for the simulator

## Status

Completed in the workspace, 2027-01-01. Publication is separate.

## Context

The [processor experiments](2026_12_31_processor_web_demos_prd.md) already
support Verilator in the worker. The user selected twelve systems after
two rounds of native HDL experiments. They want complete machines where
available, including MiSTer cores, and open demo ROMs until they supply
their own games. Research benches for individual parts are useful
cross-checks but do not demonstrate a system boot.

## Goals and non-goals

- Use the selected hardware, including a CPU, memory and relevant devices
  for systems, and expose useful pins, memory and a visible result.
- Prefer full upstream systems. Document all changes to host the FPGA
  logic, exclusions, boot inputs, source revisions and observable limits.
- Supply original open guest code for gaming systems. Keep game images,
  firmware and recordings with unclear rights out of release archives.
- Use the simulator's URL, worker, stepping, reset and System views. Provide
  a native way to rerun each example and compare with its WebAssembly model.
- No production deployment in this change. Running arbitrary disks and
  recreating proprietary peripherals or firmware are outside this phase.

## Plan, red/green checks and exit criteria

1. **Build and ABI.** First run a catalog check without any records or
   binaries. Add pinned HDL sources, portable board glue and a reproducible
   native and WASM build. Exit when both backends give the same outcome
   on the first open cartridge and invalid inputs fail explicitly.
2. **Machines.** For each row below, start with a missing or failing
   end-to-end workload. Implement the board and guest. Exit on correct
   observed output after reset and a second run, never a synthetic replay.
3. **Browser.** Exercise the missing runners through the gallery and direct
   URLs before wiring them up. Exit on successful worker execution, useful
   live displays and controls on both desktop and narrow screens.
4. **Delivery.** Exercise the source and bundle checks, test clean builds
   and update the public guides and CLI. Exit when component pins verify
   and the tested asset set can be reproduced from reviewed source.

## Risks and mitigations

- Vendor IP and nonportable HDL. Substitute synthesizable memories and
  host devices with documented timing. Compare physical transactions and
  results before drawing conclusions about compatibility.
- Browser stalls. Lazy load per machine, use bounded batches and yield to
  pause. Clearly distinguish hardware clocks from frames and wall time.
- Media provenance. Assemble the open examples from source and enumerate
  release inputs. Keep uploaded media local to the browser.
- Size and licenses. Retain notices and portable corresponding source
  for each hardware build alongside the binary.

## Acceptance criteria and implementation checklist

- [x] Build, native checks, source packaging and browser ABI
- [x] Atari 2600
- [x] Apollo Guidance Computer
- [x] Cray-1
- [x] DEC PDP-1
- [x] Commodore Amiga
- [x] Intel 4004
- [x] Yamaha YM2151
- [x] DEC PDP-11/70
- [x] Sony PlayStation
- [x] HP-35
- [x] MITS Altair 8800
- [x] Super Nintendo
- [x] URL and gallery, worker, tracing and System views
- [x] Native and browser parity, docs, bundle checks and workspace pins

## Verification log

- Initial historic spec had 13 failures before the CLI and boards existed.
- Atari's 4 KiB cartridge changes position on joystick input and increments
  the catch counter on a collision. The loader rejects a zero-length ROM.
- Apollo's first 10,000 ticks give 17 MT01 and 18 MT12 pulses, also observed
  in the standalone Icarus simulation at 200 microseconds.
- The Cray trace exposed an initial request before write acknowledgement.
  The test now requires ordered transfers and all 64 results, sum 21,952.
- PDP-1 plots 525 dots after 3.3M clocks and changes the trace on switch input.
  These four targets passed native vs. WASM comparison including a second reset.
- The Amiga boot ROM renders a 320×256 frame. Holding left moves the boat
  from 256 to 248. The 4004 returns all sixteen terms through 4002 RAM.
- The YM2151 emits 16,384 stereo sample pairs from 31 register writes.
  W11 prints 16 rows through the DL11 remote port then halts.
  All eight systems passed the two-reset comparison.
- Prism boots at BFC00000. Two rendered frames require 96 GTE commands.
  Left changes the second render, Cross holds the first render.
- HP-35 computes 9, 16, 25 and 5. A manual keystroke overrides the sequence.
- Altair UART delivers 419 bytes without framing errors. Setting A15..A8
  to A5 changes the ribbon. Stop inhibits the CPU without stopping the panel.
  PlayStation, calculator and Altair all passed the two-reset comparison.
- SNES loads 4 bpp tile sets and 16×16 sprites via DMA. Two resets match in
  native and WebAssembly. Right + B moves the sprite from X 60 to 96 and
  collects the first glimmer at X 92. The score changes from 00 to 01.
- Browser baseline had fourteen failures before adding gallery entries,
  processor bindings, panel frames and worker commands.
- The packaged models passed native vs. WebAssembly checks and all twelve
  worker runs. The responsive gallery exposes all twelve historical boards
  and a filter for the four open ROMs. Manual HP-35 keys, Altair program
  entry, the JT51 diagnostic tone and all video panels work in Chromium.
- A breakpoint on the Atari frame counter stops at clock 9,890. The next
  step advances to 9,891. The browser test verifies the downloaded waveform,
  cartridge bytes, read-only memory, CPU, PIA and TIA in the hierarchy.
- Small test programs exercise both directions of F8, F6 and F4 bank
  switching and a 68000 joystick loop with the Copper disabled. The controller
  tests also keep sub-frame taps visible until a hardware poll.
- Source archives retain the selected upstream files, host changes, license
  texts and guest inputs. All four open ROMs rebuild byte for byte without
  a hardware checkout. Link verification, CLI dispatch, the production web
  build and desktop bundle checks passed. The workspace pins the CLI,
  guide, simulator and twelve HDL revisions together.
- External core checks caught an SNES startup issue. With an unspecified
  window mask, the score advanced even when layers were hidden. The first
  cartridge missed the reference render on all twelve bsnes-mercury Accuracy
  starts. Clearing both masks matched the 256×224 MiSTer RGB555 reference on
  twelve consecutive starts. Stella 7.0 separately verified an Atari catch.
  The optional libretro check is in `examples/common/retro/check-cartridge.cpp`.
