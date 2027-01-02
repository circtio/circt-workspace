# Agent guide for `circt-workspace`

This file is the working guide for coding agents in this repository.

Initialize the component checkouts with `git submodule update --init --recursive -- packages`. Run `ruby packages/circt-workspace/verify.rb` to compare their HEADs with the workspace pins. Commit component edits inside the owning checkout. The parent Git repository records only the selected revision. See [the project map](packages/circt-workspace/README.md).
`CLAUDE.md` is a symlink to this file.

## Default Process

1. Understand the request and constraints.
2. Find existing design docs (`prd/`, issue notes, prior PRDs) before creating new ones.
3. Use phased planning plus red/green testing for implementation.
4. Ship incrementally and keep status/checklists current.

## PRD Process

### When To Use A PRD

Create or update a PRD when work involves one or more of:

1. Multiple phases or milestones.
2. Cross-cutting changes across subsystems.
3. Non-obvious tradeoffs, risk, or unclear scope.
4. New test strategy, migration, or rollout criteria.

For very small, single-file fixes, a brief in-message plan is enough.

### Where To Put It

1. Store in `prd/`.
2. Use naming: `YYYY_MM_DD_<topic>_prd.md` (or `_prd.md` when explicitly requested).

### Required Sections

1. Status (`Proposed`, `In Progress`, `Completed` + date when completed).
2. Context.
3. Goals and non-goals.
4. Phased plan with clear red/green steps.
5. Exit criteria per phase.
6. Acceptance criteria for full completion.
7. Risks and mitigations.
8. Implementation checklist with phase checkboxes.

## Red/Green Execution Rules

For each phase:

1. **Red**
   - Add failing tests or a failing reproducible check first.
   - Capture the baseline failure signal.
2. **Green**
   - Implement the minimum change set needed to pass the new tests.
   - Re-run targeted tests and immediate regression checks.
3. **Refactor**
   - Refactor only after green.
   - Keep behavior unchanged during refactor.

Do not mark a phase complete until its exit criteria are met.

## Testing Gates

Run gates from specific to broad:

1. Unit/op-level tests for changed behavior.
2. Integration tests across touched boundaries.
3. End-to-end/runtime parity checks where relevant.
4. CI-facing or task-level command checks (rake tasks, linters, smoke scripts) for touched workflows.

If a gate cannot run locally, document exactly what was not run and why.

## Completion Criteria

Treat work as complete only when all are true:

1. Phase checklist items are updated.
2. New/updated tests are green.
3. Regressions in touched areas are checked.
4. PRD status reflects reality (`Completed` only when fully done).


## Project Summary

RHDL is a Ruby HDL toolkit with:
- DSL-based hardware component definitions
- multiple simulation backends (Ruby, IR interpreter/JIT/compiler, netlist, Verilator flows)
- CLI tooling for diagrams, exports, synthesis, and example system runners
- example systems: MOS6502, Apple II, Game Boy, and RISC-V (including xv6 workflows)
- web simulator (WASM + browser UI)
- desktop app (Electrobun wrapper for the web simulator)

## Canonical Entry Points

- `packages/circt-workspace/projects.json` maps the 15 project roots.
  Keep each project's sibling dependencies and standalone workflow together.
  Run `bundle exec rake packages:verify` after changing the graph or guides.
  Use [isolated snapshots](packages/circt-workspace/README.md#test-an-isolated-component)
  when checking a component outside the checkout.
- Edit SDK and board sources in `packages/circt-rb{,-examples}/gems/`.
  Legacy directory links are for compatibility. Use canonical paths with Git.
- `packages/circt-rb/gems/circt-cli/exe/circt` routes commands. `exe/rhdl`
  provides the checkout compatibility entry point.
- `Rakefile`: development/test/build automation
- `packages/circt-rb/gems/circt-cli/lib/rhdl/cli/tasks/` holds reusable
  tasks. Checkout build and benchmark tasks remain in `lib/rhdl/cli/tasks/`.
- After moving files across gems, run `bundle exec rake packages:check`.
  For compiled interfaces add `packages:contracts` and `packages:native`.
- `examples/*/bin/*`: example-specific runnable binaries

## Current CLI Surface

Top-level commands (`rhdl --help`):
- `tui`
- `diagram`
- `export`
- `import`
- `gates`
- `examples`
- `disk`
- `generate`
- `clean`
- `regenerate`
- `hygiene`

`rhdl examples` subcommands:
- `mos6502`
- `apple2`
- `gameboy`
- `riscv`
- `riscv-mini`
- `ao486`
- `sparc64`
- `sparc-t1`
- `sparc-t2`
- `a2o`
- `boom`
- `nvdla`

Notes:
- `rhdl examples apple2` defaults to Ruby. Use `--mode ir --sim compile` for native execution.
- `rhdl examples gameboy import` and `rhdl examples ao486 import` require `--out DIR`.
- `rhdl examples sparc64 import` defaults to `s1_top`. Use `--top W1` for the Wishbone interconnect.
- [Historical systems](examples/common/retro/README.md) use `examples ID demo`
  for the checked-in worker model, `build` for native Verilator and `check` for
  comparison. Regenerate bindings after installing changed web assets.
- `rhdl examples sparc-t1` targets Sun's eight-core OpenSPARC chip8 system.
  See [the example](examples/sparc_t1/README.md) for the submodule, tool setup and diagnostics.
- `sparc-t2`, `a2o`, `boom` and `nvdla` default to an editable unit demo. Use `check` to
  compare that unit with Icarus and `compare --out DIR` for Verilator runs.
  The `--system` flag on `import`, `verify`, `export` and `compare` selects the
  whole configured design. Use new or empty build directories.
  Use `replay --build DIR --out NEW_DIR` on trusted local comparison
  outputs. Add `--sweep` for the extended program inputs.
- Regenerate the AO486, SPARC64 and OpenSPARC T1 trees in a scratch directory with `bundle exec ruby packages/circt-workspace/verify_imports.rb`.
  These imports require a Python environment with `pyslang==10.0.0` selected via `CIRCT_SLANG_PYTHON`.
- `bundle exec examples/riscv_mini/bin/riscv-mini check` verifies the two Chisel Core configurations.
- `rhdl examples gameboy` execs `examples/gameboy/bin/gameboy`.
- `rhdl examples riscv` execs `examples/riscv/bin/riscv`.
- RISC-V defaults to `--mode ir --sim compile`.
- RISC-V `--xv6` forces UART I/O mode.

## Current Rake Tasks

Use `bundle exec rake -T` to inspect full task list.

Choose the [smallest relevant test level](https://github.com/circtio/circt-docs/blob/main/docs/contributing/verification.md#test-levels).
Use a file or example first. Stop when the change is covered. Each larger
level includes the smaller ones, so avoid running all three in order.

- `bundle exec rake`, `bundle exec rake spec` and `bundle exec rake pspec` default to short.
- Use `bundle exec rake 'spec:short[gameboy]'` for fast checks in one system.
- Use `bundle exec rake 'pspec:med[riscv]'` for ordinary integration checks.
- Use a targeted slow example for a specific cold build, boot or gameplay change.
  Reserve `bundle exec rake pspec:full` for changes requiring the entire hardware matrix or an explicit request.
- Each of `spec` and `pspec` accepts `:short`, `:med`, or `:full` and an optional scope.
  Scopes include `all`, `lib`, `hdl`, `ao486`, `gameboy`, `mos6502`, `apple2`, `riscv`,
  `riscv_mini`, `sparc64`, `sparc_t1`, `sparc_t2`, `a2o`, `boom` and `nvdla`.
  The older `spec[scope]` and `pspec[scope]` commands run all regular files in that scope, including expensive setup.
- In `web/` use `bun test <file>`, then `bun run test:short` for units,
  `bun run test:med` for normal browser checks or `bun run test:full` for the complete suite.
  See [browser prerequisites](https://github.com/circtio/circt-docs/blob/main/docs/contributing/tools-web.md#browser-tests).

Spec benchmarks:
- `bundle exec rake spec:bench[all,20]`
- `bundle exec rake spec:bench[gameboy,20]`
- `bundle exec rake spec:bench[riscv,20]`

Simulation benchmarks:
- `bundle exec rake bench`
- `bundle exec rake bench[mos6502,5000000]`
- `bundle exec rake bench[apple2,5000000]`
- `bundle exec rake bench[gameboy,1000]`
- `bundle exec rake bench[ir,5000000]`
- `bundle exec rake bench:web[apple2,5000000]`
- `bundle exec rake bench:web[riscv,100000]`

Other:
- `bundle exec rake native:build`
- `bundle exec rake native:check`
- `bundle exec rake web:build`
- `bundle exec rake web:bundle`
- `bundle exec rake web:bundle:prod`
- `bundle exec rake web:generate`
- `bundle exec rake web:start`

Desktop (Electrobun):
- `bundle exec rake desktop:install`
- `bundle exec rake desktop:dev`
- `bundle exec rake desktop:build`
- `bundle exec rake desktop:release`
- `bundle exec rake desktop:clean`

Do not document or introduce non-existent tasks like `rake hdl:*`, `rake diagrams:*`, or `rake generate_all`.

## Repository Structure (Practical)

- `lib/rhdl/`: core library and shared CLI task classes
- `examples/`: runnable systems and utilities
  - `examples/apple2/`
  - `examples/mos6502/`
  - `examples/gameboy/`
  - `examples/riscv/`
- `spec/`: tests, generally mirroring implementation paths
- `docs/`: link to the circt-docs user guides
- `web/`: browser simulator app (TypeScript, bundled with Bun)
  - `web/app/`: application source (`.ts` files)
  - `web/test/`: tests (`bun test`)
  - `web/build.ts`: Bun build script
  - `web/dist/`: bundled output (gitignored)
  - `web/desktop/`: Electrobun desktop app wrapper

## Documentation Source of Truth

- Author all public guides and technical reference pages under
  `packages/circt-docs/docs/public/`. Use explicit relative `.md` links.
  The website renders this tree under `/docs/` from the workspace pin.
- Keep board details in `docs/public/reference/`, including `risc-v.md` for
  xv6 and `web-simulator.md` for browser architecture. Keep contributor
  procedures, build instructions for maintainers and language previews
  in `docs/contributing/`. The old flat manual paths are link indexes.
- Use `git -C packages/circt-docs` to inspect or stage source changes.
  Link to the published guides or the component's GitHub URL from other
  projects. The `docs/` symlink in this workspace is for local use.
- Check `ruby packages/circt-docs/test/links.rb .` before promoting a pin.
  Follow the [publishing procedure](https://github.com/circtio/circt-docs/blob/main/docs/contributing/index.md#publishing-the-guides).

When changing user-facing behavior:
1. Update `README.md` (top-level usage/docs links).
2. Update the corresponding guide in `packages/circt-docs/docs/public/` and pin its published commit.
3. Update CLI `--help` text if command semantics changed.

## Coding Guidelines for Agents

1. Prefer minimal, targeted changes.
2. Keep CLI task logic in shared task classes where applicable:
   - `lib/rhdl/cli/tasks/*.rb`
3. Keep example-runner behavior in example utilities:
   - `examples/<system>/utilities/tasks/*`
   - `examples/<system>/utilities/runners/*`
4. Add/update tests alongside code changes.
5. Mirror source/test paths where possible.
6. Avoid introducing stale docs or command aliases that are not implemented.

## Testing Expectations

Before finishing a change, run the smallest relevant test set first, then broaden as needed.
If test dependencies are missing, install or build them before running the affected tests.

Examples:
- RISC-V runner/task changes:
  - `bundle exec rspec spec/examples/riscv/utilities/tasks/run_task_spec.rb`
- CLI task changes:
  - `bundle exec rspec spec/rhdl/cli/tasks/<task>_spec.rb`
- RISC-V integration changes affecting several components
  - `bundle exec rake 'spec:med[riscv]'`

If a native backend is unavailable (for example IR compiler extension), tests should fail clearly or be conditionally skipped with explicit reason.

## Common Pitfalls to Avoid

- Do not assume docs are current; verify command names in `exe/rhdl` and `Rakefile`.
- Do not introduce or keep broken README/doc links.
- Do not force raw terminal mode behavior unless explicitly intended.
- For interactive runners, ensure `Ctrl+C` handling and mode toggles work in normal terminal usage.

## Quick Validation Checklist

For CLI/doc changes:
1. `rhdl <command> --help` text matches behavior.
2. README command snippets are executable as written.
3. `rg` shows no stale links/references after doc moves.

For runner changes:
1. Headless mode still works.
2. Interactive controls still work (`Ctrl+C`, escape/command mode).
3. Debug output path is visible when debug mode is enabled.
