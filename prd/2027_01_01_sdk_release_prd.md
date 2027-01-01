# Release the typed SDK and deploy the simulator

## Status

In progress, 2027-01-01.

## Context

The native core and typed generator workspace passed integration on the release branches.
The live site still points at an earlier workspace. The published Ruby SDK predates the
FIRRTL path and the Rust preview predates the compiler changes. The scoped JavaScript
packages have no publicly installable version.

## Goals and non-goals

Promote the tested history, pin the site and simulator to a published workspace, and
ship the SDKs with the versions and dependency pins used by consumers. Use prereleases.
Keep example-only repositories private to the package build when their manifests
exclude them from distribution. Leave the historical RHDL project unchanged.

## Plan and implementation checklist

- [x] **Promote the workspace.** Confirm that production differs from the release head.
  Require fast-forward ancestry in every repository and compare each published commit
  with the tested workspace tree. Component pins precede the workspace update.
- [ ] **Build and test the site.** Reproduce the production binary difference and run the
  site checks in a new worktree. Resolve any failing examples. Require the live
  documentation, simulator, embeds and pinned binaries to match the new deployment.
- [ ] **Release the packages.** Check for absent versions and reproduce any install or
  packaging failures. Test isolated archives and publish in dependency order.
  Require the public archives to match the release and work in fresh projects.
- [ ] **Check production.** Reconcile all release pins, run integration and the Pages
  checks, then verify the public site and documented installs without local overrides.

## Acceptance criteria

Each public dependency resolves its intended prerelease. The installed SDKs can exercise
real circuits. The deployed simulator processes input and the rendered guides link to
the correct revisions. Record unresolved external release gates separately.

## Risks and mitigations

Respect registry MFA and ownership restrictions. Verify exact versions and archive
hashes before retrying a publish. Preserve concurrent upstream changes and the existing
site until a complete build passes its checks. The prior workspace pin allows rollback.
