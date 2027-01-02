# Project navigation and the hardware archive

## Status

Completed 2027-01-02.

## Context

The [twelve historical systems](2027_01_01_historic_systems_prd.md) already use
the simulator's worker, instruments and [board clocks](2027_01_01_realtime_historic_prd.md).
A dropdown obscures useful ways to find a project. The user approved a Projects
sidebar with autocomplete, a separate archive for trying hardware, and a Settings
shortcut that remains accessible with the sidebar closed.

## Goals and non-goals

- Search real project presets, show recent choices and load a selected design.
  Keep the existing Settings, demos, debugger, terminal and share links usable.
- Browse all twelve live historical boards with the approved instrument layout,
  keyboard and touch controls, clock information, signals and source links.
- Keep the selected board alive when opening it in System. Preserve the original
  session on Back, including a paused clock and any program loaded locally.
- Reuse the production asset, verification and execution paths. The offline
  prototype, new hardware builds and third-party game ROMs are outside
  this change. The site publishes the archive by pinning the workspace.

## Phased plan and exit criteria

1. **Navigation.** Reproduce the missing project list, search and toolbar gear.
   Implement a searchable project panel with shortcut and touch access. Exit
   when selection, settings, backend controls and drawer focus work on both
   desktop and compact screens.
2. **Archive.** Check that direct archive links and controls are initially
   absent. Render the hardware catalog with the existing instruments and pins.
   Exit when all twelve designs run from their own assets, expose their clocks
   and signals and respond to controls.
3. **Session handoff.** Start with a browser check that cannot yet enter the
   archive or carry a paused preview into the simulator. Integrate with the
   real worker and runner initializer. Exit when Back, Open, history, quick
   switches, load failure and local media preserve the intended state.
4. **Verification.** Migrate interactions that target the replaced dropdown,
   update guides and check the production build. Exit on the targeted and
   broader browser tests, type checking, component checks and correct pins.

## Acceptance criteria

- Opening Settings works through the sidebar, toolbar and keyboard. Closing it
  restores the user's layout and current search. Projects are available even
  when the terminal is open.
- The archive has a stable link for each supported board. Invalid names never
  select an arbitrary path. Only one preview may run alongside a held session.
- A paused preview opens with the identical full clock count and display. It
  remains inspectable, steppable and resumable. Back does not discard the
  original board. A failed preview does not prevent a return.
- Normal and Max use committed hardware clocks. A transition releases held
  input and stops old workers. No local media is placed in a URL or uploaded.

## Risks and mitigations

- Acting on a late load can replace a newer choice. Cancel superseded work,
  check ownership at async boundaries and verify with delayed responses.
- Rebooting a model loses state. Adopt the resident worker through the regular
  initializer and check its signal, memory and clock state in the simulator.
- Hidden panels can keep handling keys. Limit event scope, restore focus and
  check keyboard, touch, small screens and browser history.
- A UI change can break other runners. Preserve the workflows for backend
  changes and demo links and run the established integration checks.

## Implementation checklist

- [x] Project sidebar, autocomplete, Settings and compact layout
- [x] Archive screen, links, signal and playback controls
- [x] Held sessions, preview adoption, failure and history handling
- [x] Browser migration, regression checks, docs, build and pins

## Implementation and verification

The desktop sidebar opens on Projects. A compact screen starts with the
drawer closed and preserves the desktop preference. The toolbar gear,
sidebar Settings button and keyboard shortcut share the same controls.
The three most recent projects and the custom IR draft stay in the tab.

Each machine has an `#archive/<id>` route. Direct entry starts one worker.
The archive renders the current machine from its existing snapshots.
Previewing another machine pauses the original and starts a disposable
worker. Opening that machine transfers the paused worker and its verified
bundle to the simulator. It resumes only if it was running. Returning to
the previous project releases the preview and its controls.

### Findings

- The first browser test found no archive in the shell. The runner tests
  also caught preview downloads overwriting the editor and a second
  download at Open. Preparation now leaves the original project intact.
- Cross-view checks found a missing cartridge name and Altair switch
  positions. Both belong to the live board. A separate test caught Eject
  using the generic reset sequence. Media commands now go to the board.
- The keyboard test caught a blurred Pause button and checked returning
  through a previous archive URL after opening another board. An older
  query must never replace the project the user chose to keep.
- Disabling the whole panel during each clock command forced a layout
  pass on Replay. The controls now reject overlapping actions without
  blurring the active button. Reset still locks interactive inputs.
  A focused keyboard test catches even a transient loss of focus.
- The component-only checkout lacks generated Apple II and CPU8 hardware.
  Projects and Demos use the packaged catalog. The RV32 pipeline provides
  a startup project and IR sample when the respective defaults are absent.
- The new sidebar exposed four pixels of overflow on the Altair at 1420 ×
  940. Tightening spacing on short panels also fixed the Apollo and HP-35
  at nearby widths. All 12 machines fit in both views at 32 widths from
  320 to 1920 pixels.
- The Atari cartridge test read the clock while Pause still had a frame
  in flight. Waiting for Paused before comparing clocks preserved the
  exact assertion and passed ten consecutive runs.
- A frame every four seconds used to read as 2.5 FPS in a 400 ms clock
  window. The independent picture counter now measures 0.25 FPS. A
  stopped signal ages out, and pause and reset clear both meters.
  The PlayStation panel labels GP1 display starts separately because
  multiple page changes can occur between two vertical syncs.

### Checks

- The integrated Chromium run passed 24 checks across the simulator
  workspace, project sidebar, historical instruments and archive.
- The complete web suite against the final production bundle passed
  1,085 tests across 208 files. The suite skipped 27 opt-in widget checks,
  two full DOS boots and two long T1 runs. The regular suite exercised
  both xv6 boots, the UART terminal and the debugger.
- A separate pass opened every board in the simulator, checked the same
  worker and clock on return to the archive, and stepped that board.
  Only the selected worker remained after each transfer.
- A sustained PDP-1 preview crossed the 32-bit hardware counter boundary.
  The debugger opened at 4,342,605,074 board clocks with identical canvas
  pixels and the same worker. Step reached 4,342,605,075 in both views.
- A clean local build under `/simulator/` served all 12 guides, 12 source
  archives with matching digests, 60 credit and license files and six
  matching demo images. The check also reloaded a deep link.
- The site accessibility rules passed 82 scans covering both themes,
  desktop and phone displays, open drawers and the simulator tools.
- TypeScript, the production bundle, the twelve machine bindings and
  both workflow files passed their checks. The link checker verified
  2,499 links across 186 guides. All 14 workspace package pins match
  the corresponding component checkouts.
- A clean component checkout using just tracked web assets passed 41
  project, archive, instrument, timing and packaging tests. The standalone
  CI check for stamped binaries also passed.

### Release integration

The updated processor packager rejected the older recorded digest during
standalone verification. Running the current packager on all twelve boards
reproduced the same source archives, demo files and simulator binaries.
Only the packaging records and their bindings changed.

The merged simulator keeps Verilator and Max as the workspace defaults.
The standalone export passed 57 checks, including the phone controls for
every machine and the paused clock handoff. It skipped two full DOS boots
and one extended T1 check. All 28 historical workspace checks passed.

The Pages workflow builds the selected workspace and checks the archive
against the links in the published guide. It pauses the PDP-1, opens it
in the debugger at the same clock and steps it once before deployment.

### Measuring the archive

Run the [browser benchmark](../examples/common/retro/README.md#measure-clock-rates)
with `HISTORIC_VIEW=archive`. A paused RV32 pipeline stays in the simulator.
The preview uses the same verified hardware files, speed controls and
instrument as a user session. The benchmark measures the clocks committed
by the worker. Frame counts come from the model, and a separate check
counts the distinct pictures submitted to the canvas.

The final samples ran one at a time after the test suite exited, in
Chromium 145 at 1420 × 940. The following board clocks per second come
from 8.2-second windows after one second of warmup. Use
`HISTORIC_SPEED=normal` for Original and `HISTORIC_SPEED=max` for Max.
The [board conversions](2027_01_01_realtime_historic_prd.md) explain
which clock each number measures. Host speed and load affect the results.

| Machine | Target | Original | Max |
| --- | ---: | ---: | ---: |
| Atari 2600 | 4,772,727 | 4,503,616 | 10,760,414 |
| Apollo AGC | 50,000,000 | 19,754,725 | 21,142,994 |
| PDP-1 | 50,000,000 | 49,995,396 | 153,429,474 |
| HP-35 | 7,192 | 7,190 | 2,684,082 |
| Altair 8800 | 27,000,000 | 26,992,306 | 97,732,277 |

Apollo reached 42.3% of its timing target at Max. The other four
continuing programs had enough throughput at Max to reach their
original speeds. The Atari produced 56.94 FPS at Original and 136.19
FPS at Max. The canvas received all 483 Original and 1,116 Max pictures
in order. Another short Original sample during the test suite reached
60.51 FPS. The sustained 30-second Original check recorded 4,772,637
board clocks per second and 60.407 FPS. All 1,814 frames reached the
canvas in order.

For finite demos, time the first advance through the final worker reply,
then take the median of three replays. These milliseconds exclude the
initial download and setup. Every run reached the checked final state.

| Machine | Board clocks | Original first | Original replay | Max first | Max replay |
| --- | ---: | ---: | ---: | ---: | ---: |
| Intel 4004 | 1,672 | 11.225 | 0.745 | 14.805 | 0.490 |
| Yamaha YM2151 | 1,048,832 | 354.465 | 287.115 | 127.390 | 123.865 |
| PDP-11/70 | 10,885 | — | — | 164.140 | 153.925 |
| Cray-1 | 178 | — | — | 23.290 | 1.895 |

The 4004 program takes 2.23 ms at its original clock. Its first run
exceeded that time in both modes. The median replay was faster even
including worker messaging. The PDP-11 and Cray-1 have no calibrated
Original mode.

The three larger gaming models each ran for 30 seconds at Max after
a one-second warmup.

| Machine | Board clocks/s | Display events | Events/s | Distinct canvas updates |
| --- | ---: | --- | ---: | ---: |
| Amiga | 366,306 | 20 frames | 0.667 | 20 |
| PlayStation | 36,227 | 23 GP1 display starts | 0.766 | 23 |
| Super Nintendo | 204,481 | 17 frames | 0.567 | 17 |

On the PlayStation, the [adapter](../examples/psx/board.hpp) counts GPU
display-start commands. The Super Nintendo counts the end of active
video and the Amiga counts vertical beam wraps. A physical monitor can
present fewer pictures than a canvas receives.
