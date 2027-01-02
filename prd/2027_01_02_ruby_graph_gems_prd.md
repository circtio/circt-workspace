# Ruby graph interpreter release candidate

**Completed · 2 January 2027**

## Context and scope

The previous SDK and board packages require exactly `0.2.0.pre.1`. That
version predates the Rust graph interpreter. Prepare 20 SDK and eight example
gems at `0.3.0.pre.1` from the merged graph sources. Keep the pure Ruby shell
available separately. Leave the npm and Cargo releases unchanged.

## Plan and acceptance checks

- [x] **Resolve one version.** Reproduce the mismatch with the previous
  package set, then verify all 28 gemspecs, internal dependencies and frozen
  bundles at the candidate version.
- [x] **Test isolated installs.** Start without an SDK or a graph library.
  Install the three pure Ruby packages and run a circuit without tools.
  Build the graph extension from packaged sources, run IRB with an empty
  search path and replay a counter across wraparound. Install the full SDK
  and board packages. Check all entry points and run a CPU8 program to halt.
- [x] **Verify references.** Reproduce stale source links after moving the
  Ruby revisions. Regenerate just those links, compare widget outputs and
  run the guide examples against the installed gems.

## Publication safeguards

Wait for the release commits to pass CI. Upload the tested archives in
dependency order. If interrupted, resume only when earlier uploads match
their SHA-256 digests. Check the downloads, repeat isolated installation
from RubyGems and tag the two Ruby repositories at the tested revisions.
