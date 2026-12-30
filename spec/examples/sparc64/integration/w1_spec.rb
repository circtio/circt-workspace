# frozen_string_literal: true

require 'spec_helper'
require_relative 'w1_memory_bus'

RSpec.describe 'SPARC64 W1 board', slow: true, timeout: 5400 do
  include Sparc64IntegrationSupport
  include Sparc64WishboneProtocol
  include Sparc64Multicore

  def build_board
    loader = RHDL::Examples::SPARC64::Integration::ImportLoader
    board = loader.load_component_class(top: 'W1')
    design = Sparc64W1MemoryBus.wrap(board).to_circt_design(top_name: 'W1MemoryBus', fresh: true)
    expect(design.source_map.values.uniq).to eq([:generated])
    expect(design.source_map.size).to eq(494)
    expect(design.source_map.keys).to include('W1MemoryBus', 'W1', 's1_top', 'wb_conbus_top', 'wb_conbus_arb')

    backend = Sparc64W1MemoryBus::Runner.new(design: design, import_dir: loader.source_import_dir(top: 'W1'))
    build_headless_runner(mode: :arcilator, runner: backend)
  end

  it 'preserves all acknowledged memory transfers through the raised interconnect' do
    skip_unless_program_toolchain!
    skip_unless_arcilator!
    skip_unless_verilator!
    skip_unless_firtool!

    candidate = build_board
    baseline = build_parity_runner(artifact: :staged_verilog_verilator)
    expect_multicore_match!(baseline, candidate, 'W1')
    sparc64_benchmark_names.each do |name|
      reference = expect_benchmark_trace!(baseline, name)
      actual = expect_benchmark_trace!(candidate, name)
      expect_acknowledgments!(reference, actual, "W1 #{name}")
    end
  end
end
