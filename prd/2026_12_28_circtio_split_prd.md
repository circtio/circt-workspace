# Split the CIRCT workspace from the reorganization branch

**Status** Completed, 2026-12-29

## Context

The component histories were extracted from skryl/rhdl at `2a450ee8`.
The workspace also incorporates the packaging and CI follow-up at
[`19e8bec5`](https://github.com/skryl/rhdl/commit/19e8bec5a94105d487d4568f20c915e0e176dbf0).
The branch `codex/circt-reorg` stays available and PR #267 is closed
without merging. The original code remains available at the verified
MLIR checkpoint `circt-mlir-stable-2026-12-28`.

## Goals and non-goals

Create 15 public repositories in circtio, preserve source history, and
make a complete development checkout reproducible with Git submodules.
Keep the Ruby interpreter, board runners and binary model contracts.
Keep publication of registry packages and a change to the deployed site
separate from the source migration.

## Phased plan and implementation checklist

- [x] History. Demonstrate why a package-only export loses prior source
  history. Extract each component with its old paths and verify file modes,
  object IDs and original-commit references before adapting it.
- [x] Independence. Reproduce broken links and checkout-relative builds.
  Add standalone setup, package metadata and local tests for each project.
  Exit when each works with just its declared siblings and prerequisites.
- [x] Integration. Reproduce missing packages with an empty checkout.
  Pin the projects as submodules. Exit when a fresh clone can verify every
  pin and run package, simulator and documentation checks.
- [x] Delivery. Verify that each public destination is empty or already
  contains the exact intended history before the first push. Publish
  component commits before the workspace and verify the remote revisions.
- [x] Announcement. After the public move is verified, link to the
  organization and workspace at the top of the upstream README in a
  separate documentation commit on `master`.

## Verification

The initial export found only three commits at the new runtime path.
Following the historical crate renames recovered 191 runtime commits.
The component histories have 1,210 commits across the 14 projects. Each
source tree at the branch tip matched its extracted files, modes and Git
object IDs. The workspace preserves the 1,599 original commits and the subsequent
branch changes.

Standalone installation covered the 17 Ruby SDK and eight example gems.
The JavaScript clients, browser, renderer, examples and desktop shell
passed 553 tests. Host, runtime, Rust examples, schema and WebAssembly
checks passed locally. A checkout with automatic line ending conversion
initially changed all 83 browser inputs. Git attributes now keep all 83
checksums stable.

A fresh clone from individual Git bundles rejected missing checkouts,
a stale revision and an incorrect repository URL. It verified all 14
pins, built the native engines and passed the cross-language matrix
with 30 combinations and 390 vectors. The installed-gem checks covered
the complete import, Ruby raising, MLIR generation and simulation path.
All five engines ran the documented inverter example.

The first strict short run skipped two Apple II audio tests. Fetching
the pinned Apple II reference fixed both. All 2,340 tests then passed.
The browser build verified the 12 simulator binaries and passed all 18
required Chromium integration checks. The independent repository
workflows passed actionlint.

The separate reorganization branch passed all 2,346 short tests and
[all five CI jobs](https://github.com/skryl/rhdl/actions/runs/52414970912).
The isolated package tests caught a missing Ruby 4.1 loader dependency.
The linked guides failed under the C locale. The independent bundles now
include tsort, and the guide checker reads UTF-8 under the C locale.
A local export of the desktop, web and visualization repositories passed
both type checks, 535 browser unit tests and three desktop tests.

All 14 component repositories passed their own GitHub Actions workflows.
A fresh clone of the [public workspace](https://github.com/circtio/circt-workspace/tree/06b71cca2207eeb5c9d3c84bc10ca5a3b9f2ce1b)
matched every component's origin, revision and commit count. Each of the
1,210 extracted commits has an `Original-commit` link to the corresponding
source commit in the workspace history. The public clone passed 138 focused
tests, the 25 installed-gem checks, the complete frontend matrix and
the import through Ruby to native simulation. All 83 source hashes
survived automatic line-ending conversion. The 12 simulator binaries
matched the branch byte for byte. The checkout also passed the 2,346
short examples with strict pending checks, and verified 628 links
across 69 guides. The working directory remained clean.

The [first workspace CI run](https://github.com/circtio/circt-workspace/actions/runs/52422301987)
passed all five jobs, including 6,293 regular examples and 18 Chromium
checks on the production build. The [move notice](https://github.com/skryl/rhdl/commit/cd4d66d3472d9da6d18bb4b3c1e169cb18d1bdca)
adds five lines at the top of the upstream README. Its only parent is
the stable checkpoint. All other files on `master` remained unchanged.

## Acceptance criteria

A clone of the workspace selects exactly the tested commits. Both the
tool-free Ruby interpreter and the compiled backends remain available.
A moved file retains an auditable link to its original commit. Independent
tests and integration checks can run without unpublished registry packages.
The monorepo default branch and the existing circt-io project are preserved.

## Risks and mitigations

- Checkout links can hide missing inputs. Use separate clean clones.
- Concurrent edits can race a migration. Use normal fast-forward pushes
  and verify remote refs before and after each operation.
- Multi-repository changes can drift. Review the gitlink diff, run the
  installed-frontend matrix and keep generated artifacts synchronized.
