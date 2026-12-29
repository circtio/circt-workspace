# Interactive engineering journal

## Status

Completed 2026-12-29

## Context

Software developers reading circt.io need a reproducible path from their first Ruby circuit to a complete, handwritten computer. The existing embeds cover eight designs, but observing an instruction or comparing two clock edges requires leaving the article.

## Goals and non-goals

- Reuse compiled designs in portable, opt-in inspection views. Keep the v1 controls, old links and default widgets usable.
- Connect block and timing views to the same sampled pins. Offer deterministic preset experiments for classroom use.
- Publish runnable Ruby labs, capability docs and five implementation series alongside the foundations. Keep other front ends on the roadmap.
- Do not execute untrusted Ruby in the browser, ship new game media or silently approximate hardware in page scripts.

## Phased plan and exit criteria

1. **Vector diagrams.** Red — test missing block, connection and comparison output. Green — add escaped, labelled SVG blocks, signal IDs, timestamps and cursor markers. Exit when unit tests and package build pass.
2. **Simulator.** Red — request unknown designs, presets and explicit runner routes, and test previously inaccessible signal paths. Green — compile the small components, expose sampled bus data, support validated presets and inspection, and test published embeds. Exit when design checks, type checks, worker controls and browser interaction tests pass.
3. **Journal integration.** Red — exercise missing series, labs, configurator and guide links. Green — build the site and guides from pinned components, validate labs against Ruby, and exercise interactions, links, search and accessibility. Exit when the published output passes the site checks at desktop and phone widths.

## Acceptance criteria

The same source and pins are inspectable in standalone embeds and articles. A selected historical sample stays distinct from live state. Each chapter teaches an observable hardware behavior and includes a local test. Deep links select the intended runner. The build verifies pinned dependencies, model freshness, and source links. The guide documents limits and fallback behavior.

## Risks and mitigations

Keep history bounded and omit framebuffers from it. Use allowlists for model assets and presets, with explicit failures for unavailable media. Load costly simulations on demand. Use keyboard-operable controls and text equivalents for charts. Retain the existing source of truth for each hardware implementation.

## Implementation checklist

- [x] Verify the vector renderer.
- [x] Verify simulator models, inspection and runner links.
- [x] Verify the published journal, documentation and workspace pins.

## Verification notes

- The initial renderer checks could not import a block renderer and had no
  comparison cursor. All 11 renderer tests and the package dry run now pass.
- Initial runner checks rejected valid project links. First tests also exposed
  missing CPU8 controls and an unavailable address at MOS 6502 reset.
  Coverage now checks the generated model, the actual read bus and historical
  values. Bad model responses come from the test HTTP server so a new worker
  cannot race the browser's request interceptor.
- The first integrated scans caught a missing role on byte displays, a code
  label with insufficient contrast and clipped standalone frames. The integrated
  scan passed at phone and desktop widths, including both documentation themes.
- `web:check`, the model freshness check, the production bundle and TypeScript
  passed. All 597 web unit tests and ten media-backed browser checks passed,
  including 215 standalone frame sizes. The separate cartridge-free smoke test
  also passed. The browser booted xv6 and received a UART shell response.
- All 20 downloaded labs, 80 Ruby documentation examples, 57 component
  interfaces, 12 embed definitions and 119 probe definitions were exercised.
  The counter trace downloaded from the browser passed the published Ruby
  check. The workspace verified 14 component revisions and 644 guide links.
- Verification covers assembled files and locally committed pins. Publishing
  requires making the component commits reachable before updating the
  workspace and then the website. No hosted deployment is part of these tests.
