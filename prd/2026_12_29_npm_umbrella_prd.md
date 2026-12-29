# JavaScript SDK umbrella

## Status

Completed on 2026-12-29.

## Context

The Node.js SDK ships the compiler client and Arcilator driver separately.
The Ruby SDK already offers one public entry point for its components.

## Goals and non-goals

Expose the existing API and types through `@circt/circt` with exact internal
versions. Keep each smaller package independently usable. Keep native tools,
examples, browser code and rendering libraries outside the dependency tree.
Leave the compiler and simulator implementations unchanged.

## Phases and exit criteria

- [x] **1. Install and import.** The initial import failed with
  `ERR_MODULE_NOT_FOUND`. Add the workspace, named exports and declarations.
  Verify a clocked register, diagnostics, type checks and individual entry
  points.
- [x] **2. Distribution.** A missing declaration in a packed consumer
  produced TS7016. Install only the umbrella, resolve the two dependencies,
  check their versions and integrity, and run the documented example and
  strict TypeScript checks outside the source tree.
- [x] **3. Integration.** The counter could not resolve the new import
  without an explicit dependency. Declare the umbrella and use the sibling
  checkouts for local installs. Run the counter and shared vectors from a
  clean checkout and check the guides against the packed SDK.

## Acceptance criteria

One package supplies the same compiler, errors, version constant, simulator
and result types as the two supporting packages. Source builds remain
independent of registry publication. Release the compiler and simulator
before the umbrella when publishing to npm.

## Verification

- Node.js 20, 22 and 24 with npm 10, 11 and 12 respectively each passed
  10 SDK tests, three counter tests, two shared waveform tests and a
  standalone TypeScript 5.9.3 check. The npm 12 run initially failed
  because its pack report uses package names as keys. Reading the
  report values accepts both the array and the keyed format.
- An offline npm installation from the archives resolved a single copy of
  each package. The eight-bit adder returned 42 and wrapped 254 + 2 to 0.
- Clean public checkouts on Node.js 22 reproduced the SDK and example
  results. The two-bit counter emitted 1, 2, 3, 0, 1. The guide's sample
  emitted 42 and the register example emitted 0 followed by 42.

## Risks and mitigations

- Workspace links can hide packaging errors. CI installs the npm archives
  in isolation and checks both the runtime and TypeScript entry points.
- Mismatched dependency versions can load two error classes. Assert exact
  versions and object identity and exercise invalid input.
- An example can depend on a hoisted module by accident. Only import the
  public package it declares.
