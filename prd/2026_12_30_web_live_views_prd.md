# Live simulator views and machine programs

**Status** Completed 2026-12-31

## Context

Before this change, System showed the board, display and activity. The
component browser and schematic had a separate selection, and Editor ran
hardware exercises. The new views let someone explore a running board
through its microarchitecture and circuits, or load a small program and see
how the same machine runs it.

## Goals and non-goals

- Let users compose the live System view. Show Controller, Display, Sound,
  Diagram, Schematic, Memory and Waveforms independently, using one machine.
- Open a device in a block-only Hierarchy view. Offer source for real component
  definitions and instances wherever a source is present.
- Preserve the wired, zoomable schematic with its minimap. Place related circuits
  together and expose board and microarchitecture boundaries with a toggle.
- Assemble target programs, export bytes and line maps, load them on the selected
  board, follow source and pause the clock on a mapped instruction. Keep existing
  signal breakpoints, ROMs and machine examples available. Keep Ruby in the
  simulator Terminal and retire the Ruby workspace and half-adder regression.
- Keep website widget behavior unchanged. Do not invent
  missing hardware, measurements, source, run paths or device capabilities.
  HDL source is structural. An instruction address identifies guest code.

## Phased plan and exit criteria

- [x] 1. Reproduce missing assembly and machine load paths in tests. Add target
  assemblers, line diagnostics, memory loaders and source-aware stops. Exit
  when the packaged hardware executes the resulting bytes, stops in a large
  batch at the mapped PC and can leave the stop and return to it.
- [x] 2. Reproduce missing source controls, add the machine editor, downloads,
  independent follow state and breakpoint gutter. Exit when browser tests cover
  editing, builds, stale source handling, program load, pause, resume and reset.
- [x] 3. Check block navigation and outline behavior against fixtures first.
  Add shared hierarchy, source and schematic integration. Exit when diagram
  drill-down, sources, real wiring, stable grouping and navigation pass.
- [x] 4. Check panel combinations and old links before integrating the System
  controls. Exit when enabled views update, disabled views stop painting,
  full tabs still work and view changes preserve the machine.
- [x] 5. Check existing tests and documentation against the feature. Correct
  regressions, document limits, verify the production bundle, run browser
  and component suites and pin the component branches in the workspace.
- [x] 6. Reproduce obsolete editor controls, URL handling and bundle assets.
  Remove the two modes and Vim from the browser and build. Exit when Editor
  opens assembly directly, old exercise links respect the selected view,
  Terminal runs mirb independently, and browser and packaging checks pass.

## Acceptance criteria

All ten built-in machine presets remain usable. Prove execution with observable
guest writes or pins. Use the same clock in every visible panel. A breakpoint
must work even if the editor is hidden. Following is optional and must not
move the caret or overwrite edits. Exercise cold starts, toggles, narrow
screens, navigation, switches between runners and the standard build.

## Risks and mitigations

- Ruby and the hardware exercises shared a runtime. Retain the terminal worker,
  interactive state and one-shot commands. Check a fresh build without Vim
  and keep the separate downloadable hardware labs intact.
- Samples can skip instructions. Check stops inside the worker or exact clock
  loop, handle held PC values and distinguish data from instructions.
- A stale memory image may have different addresses. Bind the line map and
  breakpoints to the installed image and invalidate them at replacement.
- Keep media unmodified, reject impossible images before changing hardware,
  and reuse the board's own reset and memory interface.
- Expensive hidden views can slow running demos. Keep wiring and tracing lazy
  and reuse existing panels. Validate visibility and production performance.
- Disconnected sources and repeated hardware instances can obscure navigation.
  Use instance identities, real definitions and explicit availability.

## Implementation notes and verification

- The previous Editor could run Ruby examples only. Target instruction tests
  and compiled-worker tests now check binaries, source maps, writes and
  cold resets on 24 combinations of machine and backend. They cover
  adjacent identical opcodes, taken branches, pipeline bubbles, the
  6502 reset jump, x86 segment bases and W1's two execute-valid signals.
- A frame-level check would skip short loops. The simulator checks stops at each
  eligible clock, including the current instruction, and skips only the
  current occurrence on resume. F10 marks instruction starts with one
  bit per program byte. It steps up to 8,192 clocks. Following a source line
  preserves the caret and the Memory tab's Follow PC setting.
- The editor tests exercise downloads, F9, F10, returning to a paused line,
  edits, self-modified data and direct writes into code. They also check
  draft retention, switching runners and a narrow phone viewport.
- A paste that exceeded 262,144 characters could leave a valid but incomplete
  program. The editor rejects the entire paste and keeps the installed map.
  Browser tests exercise selection, paste, undo and redo. A separate 65,536-byte
  CPU8 image stopped on line 65,517 at `0xFFFC`, stepped to `0xFFFD` and
  stopped again on the next visit. The source and map scrolled together.
- Selecting components in System now uses the same hierarchy as the full
  diagram. Tests cover instance and definition links, DDR pins, filtering
  and paging. The W1 model includes 8,579 instances. The RV32 pipeline
  ships its own 20 source definitions for standalone builds.
- The routed AO486 board contains 14,528 symbols and 15,703 nets. Browser
  tests cover outline changes, minimap travel, zoom and reuse of the canvas.
  Visibility checks cover the seven System toggles, shared clock, samples
  with recording off, hidden panels, and returning to the diagram.
- Production runs with activity on and off covered ten demos, including
  both DOS paths and the W1 triangle. Each of the 18 AO486 devices has its
  own history of at most 48 samples. The memory strip uses at most 32 cells.
  These checks ran with VCD recording off.
- The AO486 CPU and board passed the opt-in DOS boot checks, including
  keyboard input, VER and ECHO. The full board rebuild matched the shipped
  WebAssembly byte for byte. Both xv6 shell tests reached a prompt.

## Build and review

- The simulator, examples and documentation were reviewed together on
  `feature/live-view-workbench` before publication on `main`.
- After incorporating the latest workspace and simulator build changes,
  the web build, TypeScript and desktop bundle checks passed. A linked
  checkout with a space in its path reproduced all five ahead-of-time
  compiler images byte for byte. The stamp matched all 96 inputs and
  12 outputs. The full board and W1 use Verilator 5.048.
- Standalone checks passed for 850 component tests, 27 Python tests and
  seven browser cases. Ruby checks passed for 82 web build examples,
  15 raised hardware examples and 20 Apple II board examples. Package
  verification covered all 14 components. The documentation check with the
  website verified 2,453 links in 159 guides.
- In a fresh browser, open `?runner=ao486&view=editor`. Select line 13
  (`lodsb`), load the program and choose Run twice. The board pauses with
  the first character visible. Next instruction lands on line 14. On W1
  either core can trigger the next stop. The preview checks repeated the
  stop, resume, memory and instruction steps on all ten presets. For
  each one, the downloaded source, binary and JSON map matched the build.
  The mapped address and instruction byte matched the stopped machine.
- A navigation test could read the initial tab heading while waiting for
  the first schematic render. The test now waits for the canvas and
  checks the selected module. It passed 12 consecutive cold starts.
- The Apple II board test checks that the PC and opcode agree on each
  rising edge of the instruction latch, including two visits to a jump
  at the same address. The previous board exposed no latch output.
- In the Apple II starter, a signal breakpoint on `pc_debug=0x803`
  paused at cycle 5. The line 6 breakpoint paused at cycle 13 while
  Waveforms was visible and cycle 31 while Schematic was visible. Trace
  recording on and off gave the same result.
- The full production suite passed 992 tests across 195 files with
  `CIRCT_TEST_DOS_BOOT=1 bun run test:full --timeout 120000`. There were
  no failures. All 27 skipped cases were optional website widget tests.
  The run included both DOS boots, both xv6 shell checks and the two-core
  W1 triangle.

## Assembly editor and Ruby terminal

- Before the change, `?view=memory&example=half-adder` opened Editor
  instead of Memory. The standalone AO486 test checks that Memory opens
  and the only editor is the selected machine's assembly program.
- Removed the two Ruby modes, duplicated terminal, editor waveform,
  exercise links and Vim dependency from both build paths. The five Vim
  files totaled 7,852,087 bytes. All 12 simulator binaries retained their
  previous hashes. Terminal keeps the optional mruby worker.
- In Chromium, a `mirb` session retained `n = 10` after hiding Terminal
  and switching views. `n + 5` returned `15`, `exit` returned to the
  simulator prompt and `mirb 6 * 7` returned `42`. The assembly draft
  was unchanged. The same commands worked at 320, 390 and 1,360 pixels.
- A clean standalone installation without Vim or mruby passed 850 unit
  tests, 27 Python tests and eight browser tests. The complete package
  passed the desktop bundle checks and all 82 web build examples. The
  linked website and guides passed 2,454 link checks across 159 guides.
- All ten machine presets reproduced the earlier source lines, physical
  addresses and clock counts for breakpoints, resume and Next instruction.
  Browser downloads matched the starter assembly, image and source map for
  every preset. The full workspace passed all 878 unit tests and all 21
  browser cases selected by the site workflow.
- The site now tests assembly and Terminal under the Pages prefix. All 56
  chapters, the two DOS boot paths, W1, xv6 and Game Boy restore passed.
  A guide from the refreshed workspace expected an external `Echo.sv` file
  and Slang. Its compiled example now creates its own input and the workflow
  installs the workspace's pinned reader. All 125 runnable guide examples
  passed, with 17 more checked for syntax.
- With the two editor modes removed, the full production run passed
  990 tests across 193 files with no failures. The 27 skips were the
  optional website widget cases. Both DOS runners completed `VER` and
  `ECHO` and both xv6 checks reached a shell. The site passed 580
  accessibility scans, including Editor and Terminal at two widths
  in both themes.

## Pages release verification

- The first Pages build caught 157 probe links pointing to the previous
  examples commit. Refreshing those revisions in `widgets/models/probes.json`
  left the probe definitions unchanged. All 194 links resolve to existing
  source lines across 19 files. The workspace check
  `bundle exec ruby web/tools/compile_widgets.rb --check` passed.
- On the public site, all 685 files matched the Pages artifact. Browser
  checks covered all ten machine presets, all 63 device links, both DOS
  boot paths and 608 accessibility scans. The xv6 shell accepted keyboard
  input and the 12 gallery demos started.
- Although each new tab name worked, Terminal help listed the older names
  and advertised JIT instead of the engines in the browser. A regression
  test failed on the missing names. Help and usage errors now share the
  tab list and the runner modes. The backend list comes from the same
  source as the menu. All 879 unit tests passed. Chromium verified the
  displayed commands against the tab bar and backend menu and checked
  the older aliases and the Ruby console.
