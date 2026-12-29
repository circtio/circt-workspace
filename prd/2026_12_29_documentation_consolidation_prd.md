# Shared documentation and public reference

## Status

In progress · 2026-12-29

## Context

The website has 55 public guides and 19 separately rendered reference pages.
The docs component has 19 manuals and a hardware reference. Both collections
describe the same SDK. The Pages job clones the component through this
workspace but builds a second set of guides from the site checkout.

## Goals and non-goals

Maintain the public Ruby guides, working examples and full technical reference
in the docs component. Keep contributor procedures and other language previews
available on GitHub. Preserve public routes, bookmarked sections and links from
component READMEs. Keep the books, navigation, embeds, rendering and publishing
in the site. No SDK, model, simulator or example program changes are required.

## Phases and exit criteria

1. Inventory the old headings, examples, lab configurations and routes. Reproduce
   the missing shared source and missing redirects. Establish one public tree
   and a map of legacy sections. Exit when GitHub links and anchors resolve.
2. Verify the manuals against code and tests. Consolidate the tutorials, retain
   implementation details in the reference, and merge all standalone examples.
   Exit when public examples run and links on GitHub and in rendered output work.
3. Stage the public tree from the workspace pin for the site. Exercise missing
   and incorrect pins, opt-in local edits and a clean build. Exit when stale
   local copies cannot shadow published material and no private paths leak.
4. Verify all routes, examples, interactions and accessibility before releasing
   docs, workspace and website in that order. Verify the published revision.

## Acceptance criteria

The old 55 guide paths and their headings remain available. Every standalone
reference address opens the section with its original example. The 80 existing
Ruby checks (including the archived introduction), 57 library interfaces,
12 widgets and all 56 chapter labs keep passing. The public reference and
search cover the current technical material. Updating a guide requires editing
one source and promoting its commit through the two pins.

## Risks and mitigations

GitHub and the site resolve relative links differently. Use explicit Markdown
filenames and check both renderings. Keep heading anchors at the former
GitHub locations. Check actual examples against the matching installed code.
Publish only the public tree from the pinned component. A previous site
commit restores its matching workspace and docs if a rollback is needed.

## Implementation checklist

- [x] Record the site and manual baselines. Shared public sources and standalone redirects were absent.
- [x] Consolidate guides, examples and technical references. Validate the coverage map.
- [ ] Verify clean and preview builds, Ruby checks, links, search, simulations and accessibility.
- [x] Publish the component and update this workspace pin.
- [ ] Publish the site and check the live documentation and old addresses.

## Verification record

- The former site had separate HTML references, its own Markdown guides
  and no public directory in the docs component. The new
  [documentation map](https://github.com/circtio/circt-docs/blob/main/docs/contributing/coverage.md)
  records the 19 manual paths and the root reference, all 55 guide paths
  and 19 redirects. GitHub-flavored Markdown parsing verified all 737
  previous heading IDs. The offline checker verified 2,234 links in
  the component, workspace and website checkouts.
- All 60 original guide examples and all 19 standalone examples retain
  their exact Ruby source and runtime requirements. The independent
  frontend example checked 16 vectors on each of five session adapters.
  The reference, including the board and tool APIs, adds 17 manuals.
- The release build rejects an incorrect pin and uncommitted public
  changes. The staging test covers a missing pin, untracked files,
  ignored drafts, symlinks and CI preview rejection.
- Opening the legacy addresses initially exposed extra whitespace in
  copied code. After fixing the copy handler, the clipboard matched
  all 19 original files at both widths. All 12 migrated embeds ran.
  A first search during index creation returned incomplete results in
  WebKit. The corrected search waits for indexing and passes in WebKit,
  Firefox and Chromium.
- [Documentation checks](https://github.com/circtio/circt-docs/actions/runs/52628510686)
  passed on `5064385`. All 135 public Ruby examples and the archived
  introduction ran with the full native setup. All 56 chapter downloads
  passed against the installed gems. The compiled RV32 core booted the
  bundled xv6 guest, executed `echo 42` and returned to the prompt.
- The Apple II throughput benchmark starts different adapters at different
  points in reset. Supplying the same reset sequence to all three produced
  matching PCs at all 140,304 master tick observations in a separate replay.
- The initial workspace hygiene check found a retired export method in
  the migration table. Describing the operation by purpose and retaining
  the link to the historical names in the changelog resolved it.
