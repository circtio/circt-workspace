# System architecture books and reproducible hardware experiments

## Status

Completed · 2026-12-29

## Context

The twenty standalone articles start unrelated programs and omit the interfaces between components. Readers need a continuous execution trace, an explanation of the actual Ruby design and a way to reproduce and alter each result. A jump to a late instruction must restore all state, including memory and peripheral input.

## Goals and non-goals

Publish six books in the engineering section. Follow one small, complete program through each existing implementation. Connect the processor to the system, cover important alternate paths and return to a larger workload where available. Include a component map, source excerpts and runnable Ruby checks. Share program images and named checkpoints between browser, articles and tests. Retain all existing article links and standalone widgets. Exclude parallel implementations, invented traces, new ROM dependencies and unreleased language examples.

## Phases and exit criteria

1. Reproduce unvalidated checkpoints and insufficient visibility into processor internals. Add a typed program catalog, Ruby-generated images, real probe connections, bounded seek and independent verification. Exit when every named stop and edited input replays identically in the shipped model and previous presets remain usable.
2. Reproduce missing program controls and a loss of execution position on embedding. Add checkpoint navigation, stimulus editing, selected probe sets and a return to the chapter state. Exit when the web component and an iframe show the same measured samples on phones and desktop, with no state changes from isolated tests.
3. Demonstrate the missing book pages, chapter count, diagrams and labs. Write 7, 8, 8, 10, 11 and 12 chapters for digital logic, CPU8, the 6502, Apple II, Game Boy and RISC-V. Build navigation, connected architecture drawings and verified links to pinned Ruby sources. Exit when all 56 downloads pass and every deliberate fault fails as described.
4. Check routing, mobile reading, keyboard operation, accessibility and cross-browser layout on the consumer. Verify standalone widgets, the full simulator and the media-enabled build. Pin the published projects in dependency order, then publish the site and check live routes and program checkpoints.

## Acceptance criteria

Every book begins with system goals, interfaces, block responsibilities and the full program. Every chapter opens at a measured point, pairs selected schematic connections and waveforms, accepts edited inputs and allows independent tests. Source links identify real code. No demonstrated logic depends on the result of a recorded simulation or on a second implementation in the browser. Installation, earlier bookmarks, feed and search continue to work.

## Risks and mitigations

Bound clock budgets and history, use independent simulation workers, validate inputs by program, verify artwork at narrow widths and retain text alternatives. Check emitted images against Ruby and test both paths of important branches. Distinguish external host behavior and model limitations from hardware in the text.

## Implementation checklist

- [x] Program fixtures, validation, simulation and probes
- [x] Live checkpoint controls and embed tests
- [x] Books, navigation, diagrams, downloads and source checks
- [x] Regression testing, accessibility, release pins and deployed verification

## Verification record

- The original site failed the 56-chapter contract. The new builder checks each primary experiment against its program catalog, validates source files and line numbers, and composes each download from the shared Ruby program and chapter assertions.
- The checkpoint tests first rejected the new presets. The six adapters now boot the fixed program images and reproduce each named observation after edits, reverse seeks and restores. A 6502 breakpoint and the CPU8 renderer preview stop independently of the halt pin.
- The workspace model generator verified all six program images, 12 diagrams and the source ranges and widths of their probes. The visualizer passed 29 tests. The web package passed 653 component checks in the workspace, 649 in a standalone checkout and three media-free browser tests. The four additional cases use the workspace's optional media.
- Embedded browser checks exercise restore, input editing, isolated verification, breakpoint navigation, clock and probe sharing, and the live versus historical readings. The documentation repository verified 663 links.
- The [workspace release](https://github.com/circtio/circt-workspace/actions/runs/52590786330) passed all five jobs. The four parallel RSpec groups ran 6,293 examples with no failures. The complete web suite passed 722 tests with media. The one test for a build without media passed separately.
- The [first Pages deployment of the books](https://github.com/circtio/circt-io/actions/runs/52593828094) used workspace revision `fcc5cae4d897b45e80167066f2da0fb066c3555c`. It checked 7,636 internal links, 110 GitHub paths, all chapter URLs and 534 accessibility scans. The same 56 labs passed from a checkout and from the published Ruby gems. Each deliberate fault triggered the expected failure.
- Chromium, Firefox and WebKit opened every chapter at desktop and phone widths. Replaying each exported iframe reproduced the edited inputs, execution point, probe selection and readings. A delayed command test exposed a race when a restore and an edit shared clock 23. Waiting for a new worker sample and checking each input passed 16 delayed replays.
- On [circt.io](https://circt.io/blog/), 214 pages and files matched the release checks. All 56 standalone experiments showed the intended probes at the named execution points. A separate origin verified the same checkpoints, trace history, reverse steps and restores. The five board links launched the expected full simulators. All 38 timing table controls worked at phone width.
- The CPU8 renderer reached its first character at clock 1,054. The Game Boy check compared 31 pairs of frames. The RISC-V browser runner booted xv6 and returned a line containing only `rhdl_io_ok` and a new shell prompt after the echo command. The chapter keeps that full-system run separate from the short interrupt trace.
