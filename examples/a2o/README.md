# IBM A2O

Run the single-thread A2O POWER core with IBM's LiteX Wishbone bridge.
Watch two instruction-completion lanes and the tags that distinguish
successive trips through the 32-entry completion queue.

## Start in Ruby

From the workspace root, after installing the bundle, run the small
[rename and age circuit](raised/a2o_tags.rb) without any external RTL.
The dispatch mask contains one valid bit for each lane. Two valid lanes
advance each tag by two. The slot number runs from 0 to 31. The high bit
toggles on wrap, so the next value after 31 is 64, and 95 is followed
by 0. The demo reverses the input pair after an idle cycle to show how
the comparator treats a newer first instruction.

```sh
bundle exec ruby exe/rhdl examples a2o demo
git submodule update --init --depth 1 -- examples/a2o/reference
bundle exec examples/a2o/bin/a2o source
```

Use the [pinned compiler](https://github.com/circtio/circt-docs/blob/main/docs/public/installation/dev-environment.md#install-the-pinned-compiler)
and set `CIRCT_SLANG_PYTHON` to an interpreter with `pyslang==10.0.0`
for import and verification. Use Icarus Verilog for the hardware check.

```sh
work=$(mktemp -d)
bundle exec examples/a2o/bin/a2o verify
bundle exec examples/a2o/bin/a2o import --out "$work/tags"
bundle exec examples/a2o/bin/a2o export --input "$work/tags" --out "$work/rtl"
bundle exec examples/a2o/bin/a2o check --input "$work/tags"
```

The importer specializes
[the incrementer](raised/iuq_cpl_ctrl_inc.rb) and
[the comparator](raised/tri_agecmp.rb) for the LiteX parameters
`ITAG_SIZE_ENC=7` and `CPL_Q_DEPTH=32`. The
[testbench](simulation/tags_tb.sv) compares all 65,536 combinations
of the two seven-bit tags and lane mask against IBM's parameterized
modules. This includes encodings outside the normal queue range.

## Run the processor

Use Verilator 5.048 with a C++ toolchain and Make. `run` builds the
reference alone. `compare` also substitutes the two Ruby exports in
the Verilog hierarchy, at the two rename incrementers and seven
comparators in completion control and the store queue.

```sh
bundle exec examples/a2o/bin/a2o compare --out "$work/board" --jobs 2
```

The [guest](simulation/main.cpp) uses `mtspr`, `eratwe` and `isync` to
map the first MiB of data as cache inhibited. The loop adds 1 through N,
stores at 0x1000, loads that word, adds one and stores at 0x1040.
The harness supplies 16 KiB of big-endian memory and one wait cycle per
32-bit Wishbone word. It stops after the second write is acknowledged.
The short run should write 15 and 16. The long run should write 703 and
704 and cross both tag boundaries.

The [validator](utilities/source.rb) checks the completed instruction
addresses, the encoded tag of every completion, the dual-completion count
and the ordered memory operations. Look for `C0` and `C1` in
`reference/wrap.log` and `ruby/wrap.log`. Each line records a decimal
cycle, then a lane, a hexadecimal byte address and a hexadecimal tag.
At cycle 671 the first lane completes tag 0x5f and the second completes
tag 0. `DONE` records the last cycle, the total completions and the number
of cycles in which both lanes completed an instruction.

| Run | N | Last cycle | Completions | Dual completions | Events |
| --- | ---: | ---: | ---: | ---: | ---: |
| short | 5 | 489 | 33 | 10 | 108 |
| wrap | 37 | 1,289 | 129 | 42 | 332 |

## Edit the complete core and bridge

Use `--system` to work with [a2owb](system/a2owb.rb). The
[inventory](system/hierarchy.json) maps 301 module definitions to 932
specializations, instantiated 38,049 times including the top. This covers
instruction fetch, renaming, issue, execution, load/store, translation,
completion, the register files and the Wishbone bridge.

```sh
bundle exec examples/a2o/bin/a2o verify --system
bundle exec examples/a2o/bin/a2o import --system --out "$work/a2owb"
bundle exec examples/a2o/bin/a2o export --system --input "$work/a2owb" --out "$work/hardware"
bundle exec examples/a2o/bin/a2o compare --system --input "$work/a2owb" --out "$work/system" --jobs 2
bundle exec examples/a2o/bin/a2o replay --build "$work/system" --out "$work/sweep" --sweep
```

The last command checks both binary hashes and reruns the trusted local
builds for every N from 1 to 63. Omit `--sweep` to repeat just `short`
and `wrap`.

The second build uses the exported hardware and C++ harness alone.
Both builds bring the CP2 completion signals out to ordinary observation
ports. The [import adapter](utilities/system.rb) packs arrays of wires,
sizes initialization constants and combines two masked writes to the
same CAM row. It names the otherwise floating inputs tied to zero in
this configuration, including disabled second-thread, power, debug and
scan connections. Multi-clock RAMs use Verilator's zero initialization.
This tests the two-state, single-thread configuration with scan off.

## Bridge timing and provenance

In the pinned `a2l2wb.v` a blocking assignment updates the store-data
power token inside the rising-edge block. With Verilator 5.048 the first
store captured stale byte enables and never reached Wishbone. Both
builds use the same two nonblocking assignments for the reset and
capture of `std_tkn_q` in a temporary copy. This keeps the previous
cycle's token visible while the bridge samples the data. The reference
includes this bridge adjustment. All CPU logic in that build comes from
[OpenPOWER's A2O](https://github.com/OpenPOWERFoundation/a2o/tree/d8d9fb6a9967ee51398db03f10dea8f6fbd662be/dev/verilog).

The Ruby translations use the [Apache 2.0 license](LICENSE.Apache-2.0)
with [IBM's modified terms](LICENSE). See those terms for the separate
OpenPOWER licensing requirements for physical implementations.
The data mapping sequence is adapted from
[IBM's boot code](https://github.com/OpenPOWERFoundation/a2o/blob/d8d9fb6a9967ee51398db03f10dea8f6fbd662be/dev/src/asm/boot.s#L171-L183),
© IBM Corp. 2020, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
The example selects cache-inhibited access and omits the other mappings.
