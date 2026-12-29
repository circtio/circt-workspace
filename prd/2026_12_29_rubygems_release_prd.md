# Publish the Ruby SDK and board libraries

## Status

In Progress

## Context

The split workspace builds the Ruby libraries as 25 gems. The public
`circt` package initially offers only the `0.0.1.pre.1` verifier.
A new user should be able to install the SDK without checking out sources.

## Goals and non-goals

Publish the tested `0.1.0.pre.1` artifacts for 17 SDK gems and eight
example gems. Verify an ordinary installation from RubyGems and document
the public entry points. Keep the source-only Ruby interpreter available.
Other language SDKs and the website have separate release schedules.

## Phases and exit criteria

- [ ] **1. Publish.** Reproduce a missing public release. Check each archive
  against the pinned sources, publish dependencies first, and require all
  25 registry checksums to match the built gems.
- [ ] **2. Install.** Start outside the checkout with an empty gem home.
  Check that no CIRCT libraries are available. Install the umbrellas from
  RubyGems and exercise the SDK, boards, compiler and simulation from
  installed files. Verify the dependency versions and files.
- [ ] **3. Document.** Locate the obsolete checkout-only instructions.
  Replace them with tested installation and setup examples while retaining
  contributor instructions. Check the links and workspace pins.

## Release rehearsal

The prerelease was missing from RubyGems at the start of the release.
The archived gems matched 513 files from the pinned public sources.
A temporary gem index resolved 17 SDK gems from `circt` and all 25 from
`circt-examples`. Bundler also resolved all 25 from the staged files.

The two smaller installs ran with an empty tool path. The DSL package
ran the inverter, and the educational CPU loaded 5. The full SDK ran
the documented half adder and a clocked register with the native and
gate interpreters. Import, Ruby raising, re-elaboration and native
simulation passed with the installed gems.

## Acceptance criteria

Both umbrella installs resolve without local path dependencies. A user
can run a Ruby circuit and a board from the public gems. The documented
compiled path uses the pinned CIRCT tools.

## Risks and mitigations

Check ownership and stop on an unexpected registry version or digest.
Check gem paths and downloads in temporary directories to prevent an
existing bundle or checkout from hiding a missing file. Keep native and
board prerequisites explicit.
