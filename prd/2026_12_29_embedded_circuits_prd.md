# Live circuit diagrams and embeddable simulators

## Status

Completed, 2026-12-29

## Context

The published workspace separates rendering (`circt-visualizer`) from simulation
(`circt-web`). The homepage in `circt-io` needs working examples that visitors
can also embed elsewhere. The [worker](2026_12_27_web_simulation_workers_prd.md)
and [renderer visibility](2026_12_27_web_renderer_visibility_prd.md) requirements
also apply to these examples.

## Goals and non-goals

Show the logic, clock edges, processor state and display driven by actual
hardware models. Make individual examples portable to third-party pages.
Improve signal readability in the simulator. Preserve independent builds of
the three consuming repositories. Keep full simulator controls in the full
simulator. No changes to the archived monorepo, core ABI or registry releases.

## Phases, exit criteria and checklist

- [x] 1. Make circuit diagrams and traces legible. **Red** Exercise missing
  diagram and waveform APIs and unreadable live nets. **Green** Render named
  pins, gates, wiring and sampled values. Exit when renderer tests cover
  levels, buses, crossings, unusual labels and the web viewer uses live values.
  The unmodified package lacked SVG exports. Nine renderer tests, the explorer
  unit suite and Chromium checks for zoom, WebGL labels and visibility passed.
  The viewer now opens on a connected block and preserves the routed sheet.
- [x] 2. Build the web widgets. **Red** Exercise missing embed entry points and
  hardware vectors. **Green** Package the models and run them in workers with
  scoped controls. Exit when the reference vectors, browser interaction, focus,
  pause, failure, teardown and cross-origin checks pass.
  The original site had no widget entry point. A clean checkout
  passed 547 short checks. Five Chromium tests passed with the packaged
  media, including early commands, retry, visibility and clipboard fallback.
  The worker verifies the content hashes before running the actual models.
- [x] 3. Rebuild circt.io around the examples. **Red** Inspect the existing
  page for working examples, navigation and narrow screens. **Green** Mount
  the published embed API, verify the getting-started instructions and pin
  deployment inputs. Exit when desktop and mobile interactions, layout and
  link checks pass against the built site.
  The old landing page only offered illustrations. The new homepage embeds
  all eight demos. Chromium exercised probe selection, Ruby source lines,
  waveforms, copy and paste across origins and a full simulator step.
  The site build checked over 3,200 internal links across 125 HTML pages.
- [x] 4. Publish illustrated walkthroughs of CPU8, the standalone MOS 6502, Apple II,
  RISC-V and Game Boy. **Red** Verify that the old static pages cannot control
  a running design from prose. **Green** Connect prose controls and readouts to
  the actual models. Exit when each article demonstrates an observable result
  with real inputs and the sources behind it are linked.
  Each article now changes a running machine from the text. Chromium passed
  the five article interactions at a width of 320 pixels. Separate recordings
  matched all 44 CPU8 samples, 12 instruction boundaries and 31 paired Game
  Boy frames. The check caught deliberately altered recorded measurements.
  The Apple II and standalone 6502 have separate CPU implementations. An
  initial embed for the former could not show the standalone address
  generator. The new model passed both indirect jump paths with all 256
  high bytes and exposed the wrapped read even when the values matched.
- [x] 5. Publish and verify. **Red** Check for stale component references
  and missing assets. **Green** Update the workspace and Pages build,
  then test clean checkouts and the delivered user journeys. Exit when
  the pinned builds pass and the live links and embedded examples work.
  The [workspace tests](https://github.com/circtio/circt-workspace/actions/runs/52443259717)
  and [Pages build](https://github.com/circtio/circt-io/actions/runs/52446415358)
  passed. On [circt.io](https://circt.io/), Chromium ran all eight widgets
  on the site and from a second origin, advanced the Apple II clock and
  restored Game Boy Level 1. The homepage and the five articles also passed
  in Firefox and WebKit on Linux. All 68 sitemap routes served HTML, the
  feed matched the build and 35 browser assets matched byte for byte.
  The local build passed 230 automated accessibility scans.
  A separate test of copied iframe snippets exposed 89 pixels of overflow
  in the full adder at a width of 940 pixels. The
  [web fix](https://github.com/circtio/circt-web/actions/runs/52447291688)
  sizes each frame independently. Six Chromium integration tests passed.
  The corrected snippets fit all eight circuits at 29 widths from 300 to
  1,180 pixels in each of the three browsers.

## Acceptance criteria

An external static page can embed each example independently. The same
controls and models work on the homepage. Logic inputs change actual outputs,
single steps match the trace, processor state can be inspected, and the system
accepts input. The standard simulator and help pages remain reachable.
Each repository records how to reproduce its checks.

## Risks and mitigations

- Prevent stale or simulated stand-in data by checking the compiled models
  against hardware vectors and exercising the released Wasm in a browser.
- Limit download and CPU cost through lazy startup, worker isolation and
  offscreen suspension. Ensure focus loss releases held input.
- Treat labels and URL options as data. Check message senders and constrain
  cross-frame messages. Support keyboard operation and visible text values.
- Pin repository inputs and version the public embed path so another build
  cannot silently change the deployment.
