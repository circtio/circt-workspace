# A dual-core Sierpiński triangle for the W1 web simulator

**Status** In Progress

## Context and goals

The existing SPARC64 demo ends in 3,663 clocks and displays a handful of
numbers. Replace it with a short visual program that shows both processors
working. Preserve old links and the native arithmetic test. Leave the HDL,
the other boards and the website widgets unchanged.

## Plan and acceptance criteria

- [x] 1. Add the missing two-core firmware test, then assemble a Rule 90
  program using the shared W1 boot code. Verify the guest on real W1
  hardware models. Check both hardware strand IDs and independent results.
- [x] 2. Test for partial rows, final stores, bad checksums, reset and replay.
  Package the new guest and display only committed rows from a single RAM
  snapshot. Compare every output bit against an independent scalar model.
- [ ] 3. Replace the gallery entry. Test the new and previous links, active
  system view, responsive layout and replay in production Chromium. Update
  usage and benchmark notes with measured clocks and observed speed.

## Risks and mitigations

A screen read can arrive midway through a 256-bit write. Publish each row
count after the last store and use that count to decide what to draw.
The staged native build also exposed every net for writes and slowed down
on 5.048. Limit read access to the signals used by the wrapper. Check all
46 public signal values and every transfer against the original model.
Keep verification separate from rendering. Pass only on the guest status
write, preserve timeouts and surface faults. Test narrow and wide displays.
