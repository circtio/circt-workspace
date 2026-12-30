# Running the ao486 CPU

[The editable Ruby design](raised/ao486.rb) starts at the x86 reset vector.
The workspace PC supplies RAM, interrupt handling, disk access, keyboard
input and the text display on the host. It also patches the guest BIOS at
load time for the supported boot path. This setup exercises real CPU
instructions and does not reproduce every chip on the MiSTer board.

## Boot the PC

Run these commands from the workspace root after installing the
[pinned CIRCT tools](https://github.com/circtio/circt-docs/blob/main/docs/public/installation/dev-environment.md#install-the-pinned-compiler)
and native simulators.

```sh
bundle exec circt examples ao486 --mode verilog --bios --dos
```

Wait for the DOS prompt, then enter `VER`. A successful boot reports
`MS-DOS Version 6.22`. To run a bounded BIOS smoke check without opening
the interactive display, use the default native Rust backend.

```sh
bundle exec circt examples ao486 --bios --headless --cycles 1500
```

A bounded run can finish silently before the guest prints a prompt.
All three backends start from the same Ruby component files and compile
them through FIRRTL. Python and the original RTL are only needed for
regeneration or reference checks.

| Mode | CPU simulation |
| --- | --- |
| `--mode ir` (default) | Native Rust compiler, with `--sim jit` or `--sim interpret` available |
| `--mode verilog` | Verilator on the SystemVerilog exported from the Ruby design |
| `--mode circt` | Arcilator on the lowered hardware MLIR |

## Edit or regenerate the CPU

The [source report](raised/import_report.json) records the original
definition and its source locations for each emitted component. The
[registered multiplier](raised/simple_mult.rb) preserves width parameters.
Modules labeled `fixed` represent the elaborated instance configuration.
The project targets synthesizable two-state behavior. The report lists
registers without initial values under `startup_unknown`. For example,
the multiplier captures its inputs on the first rising edge. Its output
is unknown until the second. The [arithmetic tests](../../spec/examples/ao486/import/editable_arithmetic_spec.rb)
check that startup window in the original RTL and compare every valid product.

The multiplier defaults to the CPU's 33-bit inputs and 66-bit output.
The upstream declaration defaults to 1, 1 and 2 bits, recorded under
`declared_defaults`. Try a smaller instance from the workspace with
`bundle exec ruby`. This example runs in the Ruby interpreter.

```ruby
require 'circt/dsl'
require File.expand_path('examples/ao486/raised/simple_mult')

mult = SimpleMult.new('product', widtha: 3, widthb: 5, widthp: 8)
mult.set_input(:a, 0b110) # -2 as a three-bit signed input
mult.set_input(:b, 7)
[0, 1, 0, 1].each do |level|
  mult.set_input(:clk, level)
  mult.propagate
end
puts mult.get_output(:out).to_s(16) # f2, or -14 in eight bits
```

For a whole-CPU edit, change the Ruby files directly or copy
`examples/ao486/raised` and set `AO486_RUBY_DIR` to the copy. Keep
`import_report.json` alongside the components. The runtime hashes the
report and each Ruby module it lists, so edits to nested components
invalidate compiled models.
[The whole-CPU edit test](../../spec/examples/ao486/import/roundtrip_spec.rb)
changes the multiplier in a temporary package and checks the changed
value stored by a guest `IMUL` instruction.

To regenerate from [MiSTer's pinned ao486 source](https://github.com/MiSTer-devel/ao486_MiSTer/tree/7429fac61c51356d88a1caed49d079f7ce439479),
initialize the reference submodule and install `pyslang` for the source
reader. Staging also needs the system `patch` command.

```sh
git submodule update --init examples/ao486/reference
python3 -m venv .venv
.venv/bin/python -m pip install pyslang==10.0.0
export CIRCT_SLANG_PYTHON="$PWD/.venv/bin/python"
bundle exec circt examples ao486 import --out tmp/ao486 --workspace tmp/ao486-rtl
diff -ru examples/ao486/raised tmp/ao486
```

Review the diff before replacing any local edits. Regeneration reuses the
previous report to identify generated Ruby files. It refuses to overwrite
unrelated files or follow symlinks at its destinations. The retained
workspace contains the staged Verilog translation unit used for source import.
The importer reads the Quartus project, adds the two shared RAM models
and applies [the observer](patches/observe.patch) and
[RAM control defaults](patches/ram_defaults.patch) to staged copies.
The original checkout is untouched. The report includes source and staged
SHA-256 hashes. Each line-map pair gives the first staged and original
line of a consecutive run. A null original line marks inserted text.

## Check behavior against the RTL

```sh
bundle exec circt examples ao486 parity
bundle exec circt examples ao486 verify
```

The parity command compiles the staged RTL independently in Verilator.
It assembles guest programs with `llvm-mc` and `llvm-objcopy`, replays
the bus inputs on the source-raised CPU, and compares every output at
both clock levels after the first reset edge. The checks include signed
and unsigned multiplication, memory writes, instruction fetches and
writeback. Verification also regenerates the package in a temporary
directory and checks the import paths.

For per-module comparisons, install Icarus Verilog and run the following.
These tests exercise the 47 upstream CPU definitions and all configurations
of the two memory models. The full import suite includes a
[three-backend comparison](../../spec/examples/ao486/import/cpu_parity_verilator_runtime_spec.rb).
It compiles each backend once, reloads each guest for every check, and compares
fetches, instruction retirement, final memory and register values on Rust,
Verilator and Arcilator.

```sh
INCLUDE_SLOW_TESTS=1 RHDL_FAIL_ON_PENDING=1 bundle exec rspec spec/examples/ao486/import
```

## Separate board project

`--top system` selects MiSTer's mixed-language `system.v`. It requires
explicit `--model NAME=FILE` bindings for `dpram`, `dpram_difclk` and
`gh_uart_16550`. Even with those bindings, the strict Moore importer
currently rejects signals used before their declaration in `soc/dma.v`.
The command reports that failure. Board-level parity remains unverified.

See [LICENSE.rtl](LICENSE.rtl) for the upstream RTL notices.
