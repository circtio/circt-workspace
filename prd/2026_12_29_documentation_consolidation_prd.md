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
- [x] Verify clean and preview builds, Ruby checks, links, search, simulations and accessibility.
- [x] Publish the component and update this workspace pin.
- [x] Publish the site and check the live documentation and old addresses.
- [x] Verify interactive Linux shell output on both cores.
- [ ] Release the corrected verification guidance and check its source link.

## Verification record

- The former site had separate HTML references, its own Markdown guides
  and no public directory in the docs component. The new
  [documentation map](https://github.com/circtio/circt-docs/blob/main/docs/contributing/coverage.md)
  records the 19 manual paths and the root reference, all 55 guide paths
  and 19 redirects. Comparing GitHub's rendered HTML for both revisions
  confirmed all 737 previous section IDs. All 1,476 relative links in
  the 105 files resolved. The offline checker verified 2,234 links
  across the component, workspace and website checkouts.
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
  WebKit. After making search wait for indexing, all 73 documentation
  pages appeared by title in WebKit, Firefox and Chromium.
- [Documentation checks](https://github.com/circtio/circt-docs/actions/runs/52628510686)
  passed on `5064385`. All 135 public Ruby examples and the archived
  introduction ran with the full native setup. The compiled RV32 core
  booted the bundled xv6 guest, executed `echo 42` and returned to the
  prompt.
- The Apple II throughput benchmark starts different adapters at different
  points in reset. Supplying the same reset sequence to all three produced
  matching PCs at all 140,304 master tick observations in a separate replay.
- The initial workspace hygiene check found a retired export method in
  the migration table. Describing the operation by purpose and retaining
  the link to the historical names in the changelog resolved it.
- The CPU8 guide used to stack the instruments at 1,360 pixels. The
  desktop grid now keeps the schematic to the left of the waveform
  at 1,280 pixels. At clock 15 the ALU produces 8 while ACC holds 3.
  ACC takes 8 at clock 16. The store drives 8 at address 15 on clock 18.
  The site test checks those values by selecting the actual probe
  and moving through the captured samples.
- The clean build checked 7,882 internal links and 304 GitHub paths.
  The 73 documentation pages contain 38 interactive examples. All
  57 documented component interfaces matched the SDK, and the embed guide
  covered all 12 widget definitions. All 56 chapter downloads passed
  against the installed gems and again with Verilog export enabled.
  All 568 automated accessibility scans passed, including the two
  documentation themes and keyboard scrolling in wide code examples.
- The [workspace suite](https://github.com/circtio/circt-workspace/actions/runs/52628569209)
  passed all five jobs at `9bbe2aac`, which pins `circt-docs` at
  `5064385`. A separate run passed 33 RISC-V privilege and device
  checks.
- [GitHub Pages](https://github.com/circtio/circt-io/actions/runs/52631000078)
  published `94930d8`. All 73 live [documentation](https://circt.io/docs/)
  pages matched the build, including the [technical reference](https://circt.io/docs/reference/)
  and 191 existing website section IDs. All 19 old addresses redirected
  without JavaScript. With JavaScript enabled the browser copied the
  original Ruby source and ran the 12 migrated embeds at phone and
  desktop widths. This included the [counter example](https://circt.io/examples/counter.html).
- The Linux reference led to a false positive in the boot regression.
  The shell matcher stripped the space from `# ` and matched `#2`
  in the kernel version before init. The recorded pipeline run ended
  after the init message. A fixture replay reproduced the early return.
  The revised check searches after init, sends `echo 42` and requires
  the result on a separate line and another prompt. Replays with a
  prompt in the same batch and a later batch passed. An echo without a
  command result failed as expected. No hardware or guest code changed.
- Both the single-cycle and pipelined RV32 models booted the bundled
  Linux image and produced `/ # echo 42`, `42` and a fresh `/ #` prompt
  on separate lines. Run the two checks with
  `RSPEC_QUIET_OUTPUT=0 bundle exec rspec --tag slow spec/examples/riscv/linux_boot_milestones_spec.rb`.
  The [updated reference](https://github.com/circtio/circt-docs/blob/c783f2f9a90e05cd998cb2ba6963bba3ecaae808/docs/public/reference/risc-v.md#linux-handoff)
  describes this protocol. Its [documentation checks](https://github.com/circtio/circt-docs/actions/runs/52634282920)
  passed. All 136 Ruby blocks ran again with the new revision.
