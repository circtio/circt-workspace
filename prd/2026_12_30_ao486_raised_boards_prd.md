# Use the raised ao486 CPU on both DOS boards

**Status** Completed 2026-12-30. CI repeats both DOS boot modes on the new toolchain.

## Context and scope

[Source raising](2026_12_30_source_raising_prd.md) moved the ao486 CPU and
its original browser demo onto the 54 editable Ruby components. During
[OpenSPARC T1 work](2026_12_30_sparct1_import_prd.md), the default branch
added a [MiSTer board](2026_12_30_ao486_full_system_dos_prd.md) and
[batched PC services](2026_12_30_ao486_native_batches_prd.md). Its full
board builds the Verilog CPU directly from the Quartus file list.

Both production demos should run the CPU compiled from the same Ruby.
Retain the board's original caches, memory, I/O controllers, PS/2
keyboard, floppy, VGA path and timing. Keep the host-assisted CPU-only
demo separate. Importing the remaining MiSTer board peripherals into
Ruby is outside the CPU milestone.

## Phases and gates

- [x] **Keep the current frontend and SDK.** Reproduce the competing
  mruby port implementations and compare them. Both fix the flattening
  and parameter lookup issues. Keep the validated implementation and
  run the upstream vector-port check from independently installed gems.
- [x] **Bring forward native PC support.** Resolve the conflicts over
  private Verilator probes. Test public FIRRTL observations, interrupts,
  initialization and startup input. Require the source-based tests and
  the new board tests to run without the old hardware import.
- [x] **Replace the CPU in the full board.** Detect the original raw CPU
  file list and reject stale or mixed builds. Compile from the editable
  Ruby and preserve a separate native reference with the upstream CPU.
  Reject production packaging from the reference path.
- [x] **Compare real boots.** Check the guest milestones from reset
  through VER and ECHO and the final display on both builds. A passing
  run requires the same PC, device activity and VGA checksum at every
  sampled milestone. Change a field to verify the comparison fails.
- [x] **Refresh the browser and verify release inputs.** After native
  parity, rebuild both DOS demos. Require fresh sources and provenance,
  verify the packaged browser and repeat the upstream input tests.
  Check the current SDK pins and documentation. Send the long tests to CI.
  Confirm that a linked checkout has the same build inputs as a direct
  checkout.

## Verification notes

The full system and the CPU-only runner compile the same 54-module CPU.
The native reference uses the original 104 HDL files and one include
directory. The raised version has 57 files and contains exactly one `ao486.sv`. The builder
snapshots 139 upstream files after checking their content and revision.
For a separate control we built the board as shipped in
[the previous implementation](https://github.com/circtio/circt-web/tree/a3271a0c7ef72c00d7c5067fd2e6e7f007e56e37/tools/ao486/system).
Across 134 staged HDL files the only differences on the new native reference
were the renamed board memory primitives and three read-only trace aliases.
The include directory option follows the memory declarations, which contain
no includes. All other source files occur in the same order.

The initial integration covered 356 ao486 tests, including the CLI.
All 187 importer and utility examples, 151 integration examples and
18 CLI examples passed across targeted runs. Two DOS keyboard checks
exceeded their 1,200-second limits while sharing CPUs with the large
chip builds. Both passed unchanged when run separately with a dedicated
worker. The Arcilator, Rust and Verilator CPU-only runners all booted
DOS and accepted keyboard input. The CLI help uses a separate import
directory to preserve edits to the checked-in Ruby.

The pin, UART, memory, VGA, audio, RTC and joystick tests passed on the
raised board with Verilator 5.032 and GHDL 5.0.1 and again with Ubuntu's
Verilator 5.020 and GHDL 4.1.0. Twelve Python tests cover the build and
comparison, including corruption of the input snapshot and one change
at a time to all 15 guest observations. The board job in
[workspace CI](../.github/workflows/tests.yml) runs both DOS startup modes.

Both native CPUs reached the same eight milestones under each startup
policy. The [boot results](../examples/ao486/README.md#native-console)
include the prompt and command clock counts. With the automatic key the
prompt followed two keyboard interrupts and one BIOS tick. Without it
there were zero keyboard interrupts and 37 ticks. The two builds matched
all 15 guest fields at each milestone and the final VGA text. The prompt,
`VER` and `ECHO CIRCT` checksums were 2881975231, 1304464249 and 393700173
for both startup policies. For an independent check, we ran the
untouched upstream executable with each policy. It matched all eight
checkpoints in each run, including the PC and all device counters.
The same fields matched the archived guest measurements.

The CPU and full-system browser builds share the same regenerated
FIRRTL, HW MLIR and SystemVerilog hashes. On 5.032, the
231-file source archive and the pinned standalone Ruby SDK reproduced
all six full-board artifacts byte for byte. This includes the 686,177-byte
WebAssembly model and the source archive itself. No firmware or guest
media was required for the build. The workspace verifies the CPU exports,
adapter inputs, host startup writes and archived sources before packaging.

The final Verilator 5.048 build passed the board tests and all 17 Python
checks. Both native CPUs reached `ECHO CIRCT` at 21,650,000 clocks with
the shortcut enabled. The full-board WebAssembly model is 666,654 bytes.
Its 234-file source archive matched the independent packaging check.
The CPU-only model is 479,656 bytes. The short local checks verified both
boards' source and ABI hashes. [The board job](https://github.com/circtio/circt-workspace/actions/runs/52834110636/job/163551169436)
reproduced the CPU build hashes and all 15 observations at each of the eight
checkpoints for both startup policies. The [browser job](https://github.com/circtio/circt-web/actions/runs/52834026923/job/163550726592)
verified both DOS demos and the two-core SPARC64 guest.

A linked checkout initially leaked build-specific paths into the browser
inputs. The SDK now normalizes the checkout prefix in source locations.
Both checkouts agree on all 96 build inputs. The package check verifies
the hashes of all 12 shared simulator binaries.

A production bundle check caught nine stale simulator hashes in the two
generated preset files. Regenerating both fixed the web and desktop bundle
checks. The short web tests now compare every binding with the build stamp
and the shipped binary. The refreshed Verilator checkpoint also passed
the Game Boy title, menu and first-level checks.

The first release check on GitHub exposed a second source of paths.
Cargo kept the linked directory in Rust panic locations for four
simulators. A test now exercises a checkout alias containing spaces.
The Rust compiler receives both the physical and linked path prefixes.
A fresh build through the alias reproduced all four direct-checkout
binaries byte for byte. The other eight outputs were unchanged. The
short tests and package checks reject a local source path even if
the recorded checksum matches.

## Risks and acceptance

A CPU-only check could miss a broken device interface. Test the actual
board with the DOS disk and keyboard. A hidden fallback could compare two
copies of the same Verilog. Inspect the staged file list, the exported
Ruby CPU, the pin bindings and the build identities. Report the sampled
milestones separately from any cycle-by-cycle CPU comparison. Keep the
old benchmark data labeled with the implementation it measured. Finish
with a workspace pinning tested commits that include the intervening
upstream changes. Update each dependency before its workspace pin.
