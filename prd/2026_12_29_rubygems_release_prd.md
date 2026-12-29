# Publish the Ruby SDK and board libraries

## Status

Completed on 2026-12-29.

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

- [x] **1. Publish.** Reproduce a missing public release. Check each archive
  against the pinned sources, publish dependencies first, and require all
  25 registry checksums to match the built gems.
- [x] **2. Install.** Start outside the checkout with an empty gem home.
  Check that no CIRCT libraries are available. Install the umbrellas from
  RubyGems and exercise the SDK, boards, compiler and simulation from
  installed files. Verify the dependency versions and files.
- [x] **3. Document.** Locate the obsolete checkout-only instructions.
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

## Public release verification

RubyGems published the [SDK](https://rubygems.org/gems/circt/versions/0.1.0.pre.1)
and [examples](https://rubygems.org/gems/circt-examples/versions/0.1.0.pre.1)
with all 23 supporting gems. The registry metadata, version pins, owner,
SHA-256 digests and downloaded bytes matched the release checks.

- In a clean gem home, `gem install circt --pre` installed the 17 SDK
  gems. Each entry point loaded in a fresh process. The CLI, half adder,
  register, gate simulation, saved counters and full import through Ruby
  raising to native simulation passed on the public install.
- Adding `circt-examples` installed eight more CIRCT gems. A separate
  empty gem home with only `gem install circt-examples --pre` also resolved
  all 25 CIRCT gems. All 513 installed files matched the archives.
- The documented Gemfile resolved from RubyGems in a third project.
  Standalone `circt-dsl` and `circt-cpu8` installs ran without external
  tools. The public inverter, CPU and assembler examples returned the
  documented values.
- Clean installations on Ruby 3.1.2, 3.3.9 and 4.1.0 resolved all 25 CIRCT
  gems. Debian's minimal Ruby 3.1 installed the DSL by itself. Building
  `fiddle` for the full SDK failed until the matching Ruby development
  headers were available. The installation guides now list `ruby-dev`.
- The workspace check caught stale widget links after the SDK and example
  commits changed. Regenerating the source references updated 101 URLs.
  The model files and the displayed circuit code stayed identical.
  Run `bundle exec ruby web/tools/compile_widgets.rb --check` after
  `bundle exec rake web:check` when changing either pin.
- The initial unversioned SDK install briefly resolved the older preview
  during registry propagation. A new gem home resolved the full release
  once the index updated. Upgrading the verifier from `0.0.1.pre.1` preserved
  the identity design's MLIR bytecode and fingerprint.

## Acceptance criteria

Both umbrella installs resolve without local path dependencies. A user
can run a Ruby circuit and a board from the public gems. The documented
compiled path uses the pinned CIRCT tools.

## Risks and mitigations

Check ownership and stop on an unexpected registry version or digest.
Check gem paths and downloads in temporary directories to prevent an
existing bundle or checkout from hiding a missing file. Keep native and
board prerequisites explicit.
