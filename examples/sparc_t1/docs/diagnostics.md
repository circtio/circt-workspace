# Sun chip8 diagnostics

These commands assemble the original OpenSPARC T1 1.7 programs for the eight-core
chip8 configuration. Both the reference RTL and the hardware compiled from Ruby
consume the same images. The reference submodule stays read-only.

## Linux setup

Run the following from the workspace root on an x86-64 Ubuntu 24.04 or newer
GitHub Actions runner with Ruby set up. The private installer uses the runner's
compiler and Make, Perl, Git, Bash, curl, tar and `dpkg-deb`. Choose a new directory
and a simple `TMPDIR` path without spaces for the upstream Midas scripts.

```bash
git submodule update --init -- examples/sparc_t1/reference
export CIRCT_T1_TOOLS="$RUNNER_TEMP/t1-tools"
examples/sparc_t1/bin/setup-diagnostics "$CIRCT_T1_TOOLS"
bundle exec rake deps:verilator
unset VERILATOR_ROOT VERILATOR_BIN
export PATH="$HOME/.local/opt/verilator-5.048/bin:$PATH"
verilator --version
```

For a local build, set `RUNNER_TEMP` to a private directory first. On Actions,
save the prefix for subsequent steps with
`echo "CIRCT_T1_TOOLS=$CIRCT_T1_TOOLS" >> "$GITHUB_ENV"`.
Select the simulator path again in any fresh shell or step running the
comparison. The installer runs without sudo. It keeps the diagnostic Perl,
assembler and linker private. It leaves the package database and shell
profile untouched.

- [debian.sha256](../utilities/diagnostics/debian.sha256) pins the 15 binary
  packages to Debian 13.8's signed amd64 index. The installer verifies each
  SHA-256 before extracting it. These packages supply GNU SPARC64 binutils 2.44,
  a matching Perl 5.40 and Bit::Vector, parser generators, GMP and libelf.
- `deps:verilator` installs Verilator 5.048 separately. The SDK checks both
  the compiler and runtime headers before compiling each chip. The original
  RTL uses timed reset, so the reference build enables Verilator's timing
  scheduler. Replaying saved binaries needs no compiler.
- [The native build](../tools/diagnostics/build) checks the Sun Goldfinger
  sources against the pinned Git tree and builds version 1.11. It builds GNU M4
  revision `9a929c868ac6fbc6afa159b42096248f25de38b5` with GMP for `mpeval`.
  The source archive SHA-256 is
  `c12cc95add4ce26b0ce29d624a2faa386b2e90d8f5648a9d01e9bd98009ccda1`.
- For an offline install, set `CIRCT_T1_ARCHIVES` to a flat directory
  containing the listed `.deb` files by basename and the pinned `m4.tar.gz`.
  The same checks run before each extraction.

If the build prerequisites, cross-binutils and Perl dependencies are already
available locally, `examples/sparc_t1/tools/diagnostics/build "$CIRCT_T1_TOOLS"`
builds just M4 and Goldfinger in a new prefix.

## Assemble and verify

```bash
diag=examples/sparc_t1/bin/diagnostics
images="$(mktemp -d)"
"$diag" --out "$images/red" red_pcr_pic:chip8_mini
"$diag" --out "$images/tso" tso_fs8cvs:chip8
"$diag" --check "$images/red"
"$diag" --check "$images/tso"
"$diag" --out "$images/tlb" red_tlb:chip8_mini
"$diag" --check "$images/tlb"
"$diag" --out "$images/fitod" fitod_rnd_near:chip8_full
"$diag" --out "$images/fitos" fitos_rnd_near:chip8_full
"$diag" --check "$images/fitod"
"$diag" --check "$images/fitos"
```

Assembly uses Sun's Midas 3.30, boot code and trap handlers, with `CIOP` and
`FAST_BOOT` enabled. TSO and the two floating-point programs use `SYNC_THREADS`.
TSO also sets `THREAD_COUNT=32` and Sun's `-allow_tsb_conflicts`.
GNU as spells Sun's `%hsys_tick_cmpr` register
`%hstick_cmpr`. A linker adapter keeps named empty sections for Goldfinger.
The diagnostic source files and memory layout remain unchanged.

The output contains `diag.s`, `diag.exe`, `mem.image`, `symbol.tbl`, `diag.ev`,
the upstream license and a SHA-256 manifest. The check command validates an
existing image without rebuilding. It also checks the combined source,
memory, symbols and hooks against a known build of each pinned program.

The target names below link to the original assembly. Sun's
[TSO list](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/cmp8_tso_basic.diaglist#L23)
names `tso_false_sharing_8c_veryshort.s` as `tso_fs8cvs` and sets the finish
mask to `ffffffff`. The suffix after the colon identifies a Sun diagnostic
group. All five tests use the same eight-core chip.

| Original target | Required strands | Cycle limit | `mem.image` SHA-256 |
| --- | --- | --- | --- |
| [`red_pcr_pic:chip8_mini`](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/assembly/arch/prm/rst/red/red_pcr_pic.s) | 0 | 100,000 | `a8ce0bbe4fdfa99a6367bbb5b76baa5e6eac6c34a9aaf30a23eb4fe22be6a975` |
| [`red_tlb:chip8_mini`](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/assembly/arch/prm/rst/red/red_tlb.s) | 0 | 500,000 | `baef306b2f169ee9b2ee7f26cb5be89a5a1d270e8ced43b5de54aa2e849e8f98` |
| [`fitod_rnd_near:chip8_full`](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/assembly/arch/fp/tst2s/fitod_rnd_near.s) | 0 | 500,000 | `266a05d1f0f5838dde9c0ec88b08cc92e3db7f52433040954a1e48ccc1751666` |
| [`fitos_rnd_near:chip8_full`](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/assembly/arch/fp/tst2s/fitos_rnd_near.s) | 0 | 500,000 | `4b421f8c1af8ada42ef3609d8996ee12c2196759e5442ae95df6ecb5dc0d97a8` |
| [`tso_fs8cvs:chip8`](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/assembly/tso_diags/tso_false_sharing_8c_veryshort.s) | 0–31 | 3,000,000 | `17d13e3e439a679fe780bd7bb681cbf5cdb736e921003274ef30f8fba8fc622b` |

## Execution checks

All five programs start at `0x40020`. The writeback observer tracks the physical
address through holds and rollbacks using Sun's `verif/env/cmp/pc_cmp.v`.
The trap check requires the low 48 bits of the virtual PC to agree with
the 40-bit physical PC from the verified symbol table.

| Event | Virtual PC | Physical PC |
| --- | --- | --- |
| Hyperprivileged good | `0x82000` | `0x82000` |
| Hyperprivileged bad | `0x82020` | `0x82020` |
| Normal good | `0x122000` | `0x1000122000` |
| Normal bad | `0x122020` | `0x1000122020` |

Each strand contributes one bit to the finish mask. A bad trap on any strand
fails the run. The four warm-reset and print hooks listed in `diag.ev` are
outside these fast-boot paths. Executing one is an error.

Each row in `retire.tsv` is one of Sun's W-stage observations, including
faults and retries. It does not necessarily represent an instruction that
committed. The physical PC column retains the IFQ bits visible to
`pc_cmp.v` even on a flush or a fetch that skips translation. For example,
the IFU can use the second word of an aligned pair without another ITLB
access. At those specific instructions the checker accepts the observed
virtual page bits as well as the translated page. See `sparc_ifu_fcl.v`
lines 1147–1150, 1327–1341 and 2730–2736, and `bw_r_tlb.v` lines 475–494.
The reference and candidate must still agree on every raw bit and cycle.

The [trace checks](../utilities/diagnostics/witness.rb) start with the eight
instructions at `Power_On_Reset`, including the jump delay slot. Strand 0
in `red_pcr_pic` jumps to `check`, reaches `read_pic` and `set_red`,
takes `RED_Mode_Other_Reset`, then reaches `pcr`, `pic` and the hypervisor
good trap. The checker requires all 51 steps, including both comparison
branches and their delay slots.

In `red_tlb` strand 0 writes each of 64 instruction and data TLB slots via
address space identifiers (ASIs) `0x55` and `0x5d`. After a memory barrier it
enters RED mode, reads back each slot and compares the result to
`0x800000000000`. Bit 47 is the used bit, set even though the written
translation is invalid. The check requires all 1,572 writeback events,
including both conditional branches on each row. The program reaches
the hypervisor good trap directly after the last loop delay slot and
the three instructions in `MY_PASS`. The longer TLB program runs only
with `--diagnostic red_tlb:chip8_mini`.

In TSO every strand reads core availability and executes the `brnz` delay
slot. Strand 0 alone falls through and executes the 31 `INT_VEC_DIS` stores
in order. Each peer may first appear only after its corresponding store.
Peers branch to `skip_start_th`. These checks use the instruction addresses
from `symbol.tbl`. The barrier loops must execute complete four-instruction
`LDSTUB` and `LDUB` sequences, with one counter update per strand. All 32
strands must reach the counter store before any strand can leave the polling
loop. The checker allows any number of complete retries and interleaving between
strands.

Each TSO strand enters its own `th_main_N`. The first `loop1` event faults.
Sun's `pc_cmp.v` observes untranslated PC bits on this flush, with both
addresses equal to `0x20000334`. The trace must show the fast data TLB miss
vector at `0x80d00`, the handler through `retry`, then a reissue at physical
address `0x1130000334`. Exactly four translated stores per strand count,
including this reissue. The checker follows every iteration, the final
load and comparison, the branches, `check_done` and the normal good trap.
Completed strands may only execute their good-trap loop while
waiting for the remaining strands and stores.

TSO additionally requires barrier byte `0x20` at PA `0x4c540` and one big-endian
word `0x60000003 + 8*t` at PA `0x1170000000 + 4*t` for each strand `t`.
The observer checks live L2 tags across all 12 ways, VUAD parity and word
ECC before accepting any byte. The comparison also requires identical
raw L2 rows in both results. A missing dirty bit can leave every byte
correct while letting the cache discard a modified line on eviction.
The loader expands explicit zero runs and
uses deterministic way allocation. The supported images fit in L2 with
no replacement.

Before touching a row, the [L2 loader](../simulation/l2/preload.hpp)
checks each of the 304 array names, its write access, word range, row
bounds and storage size. For Verilator 5.048 the registered packed range
gives the actual word width. The flattened DPI range can read `[0:0]`
even for a 156-bit word. The [binding tests](../../../spec/examples/sparc_t1/l2/verilator_spec.rb)
exercise both models through their RTL ports and reject a mismatched
array width before parsing its data.

Sun's power-on reset sets L2 bypass in all four banks. The board loads
both the DIMMs and the L2 arrays before releasing reset and leaves that
bypass bit under hardware control. The first L2 read request must be for PA
`0x40020` and arrive by the first writeback. Both RED programs use DDR2 throughout.
TSO and the two floating-point tests write the four L2 control registers
in their reset handler and can then hit the preloaded lines. The runner records
the cycle, channel and physical address of each L2 read request in `dram.tsv`
and compares the trace digests. The chip receives data only through its DDR2
pins. The driver requires physical read activity and rejects writes to the
DIMMs. It compares requests at the L2 interface, without tracing every
command on the physical bus. The loader zero-fills gaps within each populated
64-byte line. Reading an absent line fails the run.

### Floating-point conversions

Sun's [chip8_full group](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/chip8.diaglist#L63-L75)
selects the same eight-core hardware and fast boot. Its
[diagnostic list](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/cmp_basic.diaglist#L364-L375)
includes both [conversion programs](https://github.com/changeyourname/OpenSPARC_T1/tree/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/assembly/arch/fp/tst2s)
with a [500,000-cycle limit](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/cmp_basic.diaglist#L244).
Both run on strand 0. The default single-strand startup dispatches no peers.

* [FITOD](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/assembly/arch/fp/tst2s/fitod_rnd_near.s)
  converts seven signed 32-bit integers to double precision.
* [FITOS](https://github.com/changeyourname/OpenSPARC_T1/blob/cd7329b3334928e865d70918eabaf988c33e7fd6/OpenSPARCT1.1.7/verif/diag/assembly/arch/fp/tst2s/fitos_rnd_near.s)
  converts 45 integers to single precision with round-to-nearest.
  Thirty-three conversions set the inexact flag.

The first user fetch at `0x20000000` reports PA zero on an instruction TLB
miss. The checker requires the handler at `0x80c80` and the retry at
PA `0x1130000000`. The first load of the floating-point status register (FSR)
at `0x200000b4` takes a data TLB miss, then retries at PA `0x11300000b4`.

The checker follows each conversion, the stores of the result and FSR,
both comparison branches and the loop back edge.
Each program branches to `test_fail` on a mismatch. Sun's `bne,a` tests
the 32-bit integer condition codes. The program checks only the low
32 bits of each FSR and FITOD result. The generation test checks all
of Sun's expected values and exception flags against host conversions.

Both programs finish with −2³¹. The driver checks all 16 bytes at
`.MAIN.scratch` in L2, including a zero FSR at offset 8. FITOD must leave
`0xc1e0000000000000` at PA `0x1170000098`. FITOS must leave `0xcf000000`
at PA `0x11700002e0` followed by four untouched zero bytes. The two
hardware traces and raw L2 readbacks must agree.

## Focused CI gate

With the workspace gems, pinned CIRCT and Slang tools, Icarus and Verilator
available, run the following after setup.

```bash
INCLUDE_SLOW_TESTS=1 RHDL_FAIL_ON_PENDING=1 \
  bundle exec rspec spec/examples/sparc_t1/{diagnostics,l2}
```

This exercises fresh program generation, rejection of corrupted inputs,
Sun's physical-PC monitor, its C++ L2 preload algorithm and both models'
SRAM interfaces. Full chip execution and retirement comparison are separate
checks.

## Startup monitors

The full reference stage follows Sun's `verif/env/cmp/cmp_top.v` lines
1052–1059 for five startup reports. It enables the three collision reports
in `bw_rf_16x65` and the margin reports in `bw_rf_16x65` and `bw_rf_16x81`
at the first rising edge of the internal `jbus_grst_l` after assertion.
In two-state simulation, uninitialized active-low read and write selects
look enabled, and the margin pins read zero before the JBI CSR samples
reset. Sun's `jbi_csr.v` lines 409–418 set the margin to `10101`.

The checks stay enabled after that edge, including during later resets.
Standalone cell tests retain them from the start. This gate affects only
the error reports. The arrays still see the original controls, including
the collision assignment to the read data.

## DDR2 geometry and check bits

`simulation/physical/dram_image.hpp` holds the big-endian memory image at
the DDR2 pins. Sun's `chip8.config` selects four channels and stacked
dual-rank DIMMs. Each channel uses eight banks, 15 row bits and 11 column
bits. The table follows `design/sys/iop/dram/rtl/dram_addr_gen.v`, where
`PA` is the byte address. Braces concatenate bit fields.

| Pin or field | Address mapping |
| --- | --- |
| Channel | `PA[7:6]` |
| Chip select index | `{PA[36], PA[35]}` for rank and stack |
| Row | `PA[34:20]` |
| Bank | `PA[10:8] ^ PA[20:18] ^ PA[30:28]` |
| Column | `{PA[19:11], PA[5:4]}` |
| Byte within a 16-byte beat | `PA[3:0]` |

On a column command, `ADDR[10]` controls auto-precharge. The column
uses `{ADDR[11], ADDR[9:0]}`. A burst increments the low two column
bits modulo four. In `verif/env/cmp/ch_mem.v`, DIMM0 carries the
first eight bytes on `DQ[127:64]` and DIMM1 carries the rest on
`DQ[63:0]`. Each supplies eight check bits on its half of `CB[15:0]`.

Sun's `dram_ecc_gen.v` forms four check symbols over 32 nibbles using
GF(16) with polynomial `x⁴ + x + 1`. Odd parity of `PA[39:8]` inverts
all 16 check bits. Image loading computes these bits only for a complete
beat. The standalone image rejects uninitialized or partial beats. Its tests
can store supplied check bits to exercise a bad code. The board used for
these diagnostics rejects external writes. SSI bytes at
`0xfff0000000` and above belong to the serial boot image.

`diagnostics/dram_image_spec.rb` compares the mapping and check bits to
the original Verilog under Icarus. The slow `diagnostics/sun_dram_spec.rb`
also assembles all five images and uses `cal_4channel`, `hamming` and
`addr_parity` directly from Sun's `tools/pli/mem/mem.c`. It checks all
13,792 PCR/PIC, 13,784 TLB, 13,800 FITOD, 13,836 FITOS and 14,120 TSO
DRAM beats, including data on chip select 2.

## Clock, cache and JBus monitors in the reference

The [reference stage](../utilities/stage.rb) retains 39 Sun `$error` calls
inside clock and test unit (CTU), L2 tag and L2 data simulation regions.
These check clock selection and timing, miss and writeback buffer limits,
and cache column and way conflicts. The CTU path points to
`OpenSPARCT1.ctu`. Sun's event controls, delays and comparisons against X
remain in the reference source. Verilator still evaluates a two-state model.

Sun's `tools/pli/utility/mon_pli.c` line 444 always prints the error but stops
only when reporting is enabled. Following `verif/env/cmp/cmp_top.v` lines
1052–1059, these checks print during startup and become fatal on the first
rising edge of `jbus_grst_l` after it has been sampled low. They remain
fatal through later resets. The raised design omits these simulation checks.

The reference also preserves the JBus interface (JBI) checks. It replaces
53 calls to Sun's `$dispmon` with tag 49 by reset-gated `$error` calls and
the single tag 0 message by `$display`. This follows the enable sequence in
`verif/env/cmp/cmp_top.v` and the tag handling in
`verif/env/iss/pli/monitor/c/monitor.cc`. JBI errors become fatal after
the rising edge of `PWRON_RST_L` followed by a rising edge of `J_RST_L`.
Asserting `J_RST_L` low again suppresses JBI errors until release.
Six JBI checks involve X values, which limits their coverage in Verilator.

Run `bundle exec rspec spec/examples/sparc_t1/reference_monitors_spec.rb`
to compare the retained calls with the original sources. Icarus exercises
a cache buffer overflow and JBI FIFO violations before release, after
release and during a second reset.
A separate CTU probe checks that sampled X and zero behave differently
when a bus changes before the required two JBus cycles have elapsed.
