# One typed construction path and standalone Ruby simulation

## Status

In Progress

## Context and goals

Both Ruby dialects describe hardware. Their native construction paths originally emitted
different FIRRTL versions with separate sizing, naming and state handling. The frontend
gem also loaded the interpreter and depended on the compiler when used from IRB.
Preserve existing designs, API calls, hardware behavior, port names and source locations
while moving compiled hardware to the typed builder and making pure Ruby simulation
independently installable. Keep existing graph inputs and direct FIRRTL/MLIR imports.

Cross-style instantiation, language redesign, new backends, releases, deployment and
merging to main are out of scope. Work across repositories stays on
`codex/unified-typed-builder` pending review.

## Phases and exit criteria

1. **Construction.** Red on the old compiler with two new version and graph equivalence
   checks alongside 28 passing builder checks. Convert legacy graphs, fragments and
   wrappers to typed construction operations, run the shared FIRRTL 7 writer, and verify
   graph validation, naming, arithmetic widths, state, memory and diagnostics. Exit when
   builder and conformance tests pass with one production emitter.
2. **Ruby packages.** Reproduce the missing independent interpreter install and compiler
   loading from the frontend. Split common support, frontend and interpreter code, keep
   compiler entry points lazy, and include both capabilities in the umbrella. Exit when
   isolated installs prove dependency boundaries, standalone IRB behavior and combined use.
3. **Ruby integration.** Capture failed parity and provenance checks. Cover existing
   language features including hierarchy, parameter specialization, wrappers and source
   maps. Exit when Ruby, native and exported designs agree and existing imports rebuild
   from source.
4. **Consumers and verification.** Reproduce stale fixtures, bundle and browser artifacts.
   Refresh verified outputs, test real systems, document package selection, update
   dependency pins and run the affected CI suites. Exit when branch revisions are
   consistent and the affected workflows pass.

## Acceptance and risk controls

Require typed construction for both Ruby APIs, exercised on fresh builds. Compare
generated hardware to independent vectors and to the previous implementation where
appropriate. Keep historical input fixtures readable. Avoid hiding failures behind
cached source imports, a second emitter or implicit compiler loading. Check large designs
for expression growth, recursion, memory cost and source-map drift. Test package installs
with isolated gem paths so ambient workspace dependencies cannot mask omissions.

## Implementation checklist

- [ ] Shared typed builder and backward-compatible construction entry points
- [ ] Standalone Ruby simulation and dependency isolation
- [ ] Frontend and system parity
- [ ] Consumer artifacts, documentation, branch pins and verification
