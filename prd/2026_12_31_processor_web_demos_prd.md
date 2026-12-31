# Four processor experiments in the web simulator

## Status

In Progress

## Context

The T2, A2O and BOOM examples now run as whole configured processors in
Verilator. T1 already has an eight-core diagnostic environment. The browser
needs small, observable programs, matching board devices and a practical way
to inspect a much longer T1 run. The existing SPARC64 runner uses W1.

## Goals and non-goals

- Run the Ruby-exported designs locally in the simulation worker. Expose
  useful signals, controlled comparisons and machine-checked results.
- Offer short, shareable experiments in the existing System view. Explain
  what was observed and distinguish recorded data from live execution.
- Keep W1 and the other runners working. Retain reproducible inputs, notices
  and source for every distributed model.
- Exclude arbitrary software loading, OS boot, new compilers and a mandatory
  cross-origin isolation requirement.

## Phased plan and exit criteria

1. **Models.** Red gate is a missing model, pins or source archive, or a
   mismatch against the native guest. Compile Verilator outputs and small
   synchronous board adapters to WebAssembly. Exit when a fresh instance
   and a reset can execute the selected guests with the native witnesses.
2. **Runner.** Red gate is a missing preset or worker advance that loses
   the completion cycle. Bind the four models, route only allowlisted
   choices and limit worker batches. Exit with stepping, reset, signals,
   trace, finish and read-only behavior covered.
3. **System view.** Red gate is a missing or incorrect experiment in a
   browser. Add a view for each program with alternative inputs where
   applicable. Exit after desktop and narrow-screen checks in a built app.
4. **Delivery.** Red gate is a missing asset or stale pin in the production
   build. Add integrity checks and public guides, verify the bundle and
   working component graph, then promote the components before the parent.
   Exit with verified remote revisions.

## Acceptance criteria

- All eight short variants agree with native clocks and values. T1 executes
  Sun's 32-strand program and checks the barrier and shared words in L2.
- The guest, current progress, success or failure and reset are apparent.
  Runs can be paused. Longer live work is clearly distinguished from any
  instant recorded example.
- Results describe these configurations. Thread counts refer to simulator
  workers, separate from the guest's cores and strands.

## Risks and mitigations

- Large binaries and startup time. Load a model only on selection. Keep
  the page responsive while the worker runs and show T1 boot progress.
- Misleading CPU comparisons. Compare like-for-like workloads within
  each board and report full elapsed clocks alongside local observations.
- Source drift. Pin the design, board and guest inputs, package corresponding
  source and check digests in the bundle. Preserve upstream notices.
- Remote changes during long builds. Refresh the target branches, merge
  changes and recheck affected gates before updating main.

## Implementation checklist

- [ ] Models and native parity
- [x] Presets and worker
- [x] Interactive System view and browser tests
- [ ] Bundle, guides, component revisions and publication
