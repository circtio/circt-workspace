# Promote the typed SDK, simulator and guides to main

## Status

Source integration completed on 2027-01-01. RubyGems and npm publication deferred.

## Context

The native core and typed generator branches passed integration. The production
site used the previous workspace. The published Ruby preview predates the FIRRTL
path. The JavaScript packages can run together through npm workspaces.

## Goals and non-goals

Promote the tested history and pin the site and simulator to the new workspace.
Keep source dependencies synchronized. Leave the historical RHDL project unchanged.
The Rust client reached crates.io at `0.1.0-alpha.1` before the release scope
changed. The Ruby and JavaScript source updates require no further registry uploads.

## Plan, checks and exit criteria

- [x] **Promote the workspace.** Compare the production heads with the release
  branches. Verify fast-forward ancestry and move each component before the
  workspace that consumes it. The initial integration used the same commits as
  the successful branch run.
- [x] **Exercise the published guides.** Reproduce the missing class in the
  second buffered-adder example. Save the first block as a Ruby file and
  require it from the test. Run all 124 executable examples. The remaining
  17 passed syntax checks in the compiled documentation suite.
- [x] **Test package boundaries.** Check clean installs against the release
  archives. The SDK and board installs matched all 25 Ruby archives and 658
  files. The installed compiler imported RTL, re-elaborated Ruby and verified
  FIRRTL and native simulation. A new Cargo home downloaded the matching
  crate and compiled a 9-bit counter and a 16-bit register. The offline
  JavaScript preview passed its examples, TypeScript and counter checks.
- [x] **Regenerate widget references.** Reproduce the stale probe manifest.
  Compare all 176 changed source links against the new Ruby commit IDs.
  Rebuild and check the widget models and browser tests.

## Acceptance criteria

Each component resolves at its intended revision. Ruby source dependencies agree
on `0.2.0.pre.1`. The public RubyGems instructions still select `0.1.0.pre.1`.
The site builds the simulator, embedded widgets, six books and guide examples
from matching sources.

## Rollout and risks

Pin the resulting workspace commit in `circt-io/site/workspace.rev`. Pages
keeps the previous deployment until the site checks pass. Confirm the production
simulator binaries, interactive examples and documentation against the selected
revision. Restore the preceding pin if the rollout needs to be reversed.
