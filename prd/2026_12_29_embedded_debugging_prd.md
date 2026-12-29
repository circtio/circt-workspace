# Live simulation and verification in CIRCT embeds

## Status

Completed 2026-12-29

## Context

The inspector added in the interactive journal work starts on a manually drawn path. The CPU8 and handheld articles also ship precomputed tables. Readers need to see the compiled hardware respond to inputs and locate the first cycle where a result differs from an expectation.

## Goals and non-goals

Expose measured pins, history, replay and independent test cases in the browser. Make the same signals accessible to surrounding articles without sharing a worker or mutable simulator state. Show how developers and coding agents can reproduce checks in Ruby. Preserve stable embed URLs, demos and controls. Hosted code execution and new language implementations are out of scope.

## Plan and exit criteria

1. Reproduce missing trace subscriptions and dual frame replay on the existing widgets. Add bounded worker operations and host events. Exit when CPU8 reports every sampled clock and two independent handheld instances produce the known frame deltas.
2. Reproduce the path-first inspector and absence of testable assertions. Replace it with measured signal lanes, a time-indexed table, bounded run conditions and isolated tests. Exit when every preset runs independent cases, an incorrect expectation fails visibly and the interactive session remains intact.
3. Review the simulator shell and schematic with production board data. Reproduce readability, navigation and layout issues. Add a local typeface, accessible color themes and responsive control groups. Improve schematic selection, inspection and zoom behavior with targeted regression tests. Exit when both interfaces work together at phone and desktop sizes and preserve runner semantics and saved preferences.
4. Reproduce the missing connection between circuits and traces. Resolve selected pins to actual component ports, then show the schematic and waveforms side by side. Exit when each demo can select a signal from either view, the diagram follows the time cursor and the same pairs remain readable in a narrow embed.
5. Exercise the consuming site with the old recordings removed. Verify article controls, source links, the Ruby workflow, keyboard access, layouts and the standalone build. Exit when integration and publication checks pass.
6. On WebKit, reproduce a cold launch that requests the simulator twice and a search box that consumes Enter. Verify a single runner initialization, keyboard-driven probe changes and the editable exercise on Chromium, Firefox and WebKit. Check that legacy HTTP links retain the selected circuit on HTTPS.
7. Select gate inputs A and B on the waveform and compare the circuit drawings. Exit when the marker changes wires, stays clear of the gate body and selects the same signal in both directions.

## Acceptance criteria

All measured outputs come from compiled hardware. Tests compare actual results with independently specified expectations. History preserves missing values, real timestamps and documented units. A host can subscribe before load. The CPU8 program reaches the expected store cycle and the handheld comparison recomputes frames 801 through 831. The full simulator exposes live values, signal navigation and core controls with coherent visual states in both themes. The website uses published and reproducible component revisions.

## Risks and mitigations

Limit histories, steps and auxiliary lifetimes to bound mobile memory. Keep digests and origin checks intact. Test media-dependent operations separately from the portable build. Keep the original data only in regression fixtures.

## Implementation checklist

- [x] Host events and fresh comparisons
- [x] Signal inspection, breakpoints and independent tests
- [x] Simulator interface and themes
- [x] Schematic navigation and signal inspection
- [x] Linked schematic and waveform, probe search and shareable selections
- [x] Consumer verification and release pins
- [x] Cold starts, keyboard search and secure simulator links
- [x] Visible input and output probes on gate symbols and full adders

## Verification notes

The original embeds lacked a time cursor shared with a circuit drawing. Widget tests now select both ends of the interaction, including the CPU8 store at clocks 17 and 18. The model checks compare widths, source ranges, port connections and live values for all twelve demos. Board embeds show one connection per probe so the selected nets remain legible. The full simulator retains the hierarchy browser.

The layout checks cover 320-pixel frames, phone controls, keyboard selection and opening a probe dialog in a partially visible article. Standalone checks omit cartridge data and run the teaching programs. The media build also verifies paired handheld runs, clocked programs, the Ruby editor, both simulator themes and an xv6 shell.

Chromium selected all 164 probe IDs and matched each drawing and timing lane to the hardware trace. The site checks exercised 20 articles, 27 guide labs and 426 accessibility scans. The component pins in this checkout reproduce the verified build.

WebKit initially reloaded twice on a new installation and consumed Enter in the native signal list. Waiting for the isolation worker removed the extra reload. A key release now completes searches when no native submit occurs. Chromium, WebKit and Firefox verified the probe, clock transition, documentation expansion and editable Ruby regression. HTTP link tests retained the working URL on HTTPS.

The gate and adder drawings originally stayed identical when the probe moved between input pins. The selected net now carries a ring. The layout test checks the space between the OR gate, probe and output so the marker cannot be mistaken for an inverter. Chromium, Firefox and WebKit each verified all 164 wire and waveform pairs.
