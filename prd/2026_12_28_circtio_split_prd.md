# Split the CIRCT workspace from the reorganization branch

**Status** In progress, 2026-12-28

## Context

The source is skryl/rhdl at `2a450ee8b60cf9f73b798569f3a3db2f3c2dc91f`.
The branch `codex/circt-reorg` stays available and PR #267 is closed
without merging. The upstream monorepo stays at its verified MLIR
checkpoint `circt-mlir-stable-2026-12-28`.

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
- [ ] Delivery. Verify that each public destination is empty or already
  contains the exact intended history before the first push. Publish
  component commits before the workspace and verify the remote revisions.
- [ ] Announcement. After the public move is verified, link to the
  organization and workspace at the top of the upstream README in a
  separate documentation commit on `master`.

## Verification

The initial export found only three commits at the new runtime path.
Following the historical crate renames recovered 191 runtime commits.
The component histories have 1,210 commits across the 14 projects. Each
source tree at the branch tip matched its extracted files, modes and Git
object IDs. The workspace keeps the original 1,599 commits.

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
