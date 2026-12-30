# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../examples/sparc64/utilities/runners/headless_runner'

module Sparc64W1MemoryBus
  # W1 broadcasts the granted address and write data to every target.
  # Only its decoded RAM and boot ROM strobes select host memory. The
  # Ethernet master and unused peripheral responses remain idle.
  def self.wrap(board)
    Class.new(RHDL::Sim::Component) do
      include RHDL::DSL::Behavior

      def self.verilog_module_name
        'W1MemoryBus'
      end

      input :sys_clock_i
      input :sys_reset_i
      input :eth_irq_i
      input :wbm_ack_i
      input :wbm_data_i, width: 64
      output :wbm_cycle_o
      output :wbm_strobe_o
      output :wbm_we_o
      output :wbm_addr_o, width: 64
      output :wbm_data_o, width: 64
      output :wbm_sel_o, width: 8
      wire :ram
      wire :prom
      wire :off
      wire :no_lanes, width: 8
      wire :no_data, width: 64

      instance :board, board
      port :sys_clock_i => [:board, :wb_clk_i]
      port :sys_reset_i => [:board, :wb_rst_i]
      port :eth_irq_i => [:board, :eth_irq]
      port [:board, :s0_cyc_o] => :wbm_cycle_o
      port [:board, :s0_adr_o] => :wbm_addr_o
      port [:board, :s0_dat_o] => :wbm_data_o
      port [:board, :s0_sel_o] => :wbm_sel_o
      port [:board, :s0_we_o] => :wbm_we_o
      port [:board, :s0_stb_o] => :ram
      port [:board, :s1_stb_o] => :prom
      port :no_data => [:board, :m1_dat_i]
      port :no_data => [:board, :m1_adr_i]
      port :no_lanes => [:board, :m1_sel_i]
      %i[m1_we_i m1_cyc_i m1_stb_i m1_cab_i].each { |pin| port :off => [:board, pin] }
      5.times do |target|
        port (target < 2 ? :wbm_data_i : :no_data) => [:board, :"s#{target}_dat_i"]
        port (target < 2 ? :wbm_ack_i : :off) => [:board, :"s#{target}_ack_i"]
        next if target.zero?

        port :off => [:board, :"s#{target}_err_i"]
        port :off => [:board, :"s#{target}_rty_i"]
      end

      behavior do
        off <= lit(0, width: 1)
        no_lanes <= lit(0, width: 8)
        no_data <= lit(0, width: 64)
        wbm_strobe_o <= (ram | prom)
      end
    end
  end
end

RSpec.describe 'SPARC64 W1 board', slow: true, timeout: 5400 do
  include Sparc64IntegrationSupport
  include Sparc64WishboneProtocol

  # Use the standard memory, bus timing and ELF loader. Only the top-level
  # interface differs from the bare CPU. Include the adapter in the build
  # dependencies along with all 493 checked-in components.
  def build_board
    loader = RHDL::Examples::SPARC64::Integration::ImportLoader
    board = loader.load_component_class(top: 'W1')
    design = Sparc64W1MemoryBus.wrap(board).to_circt_design(top_name: 'W1MemoryBus', fresh: true)
    expect(design.source_map.values.uniq).to eq([:generated])
    modules = design.mlir.scan(/hw\.module @([\w$]+)/).flatten
    expect(modules.size).to eq(494)
    expect(modules).to include('W1MemoryBus', 'W1', 's1_top', 'wb_conbus_top', 'wb_conbus_arb')

    runner = Class.new(RHDL::Examples::SPARC64::ArcilatorRunner) do
      private

      def dependency_paths
        super + [__FILE__]
      end

      define_method(:resolve_source_mlir_input!) do
        path = File.join(build_dir, 'W1MemoryBus.raised.mlir')
        RHDL::Codegen::AtomicFile.write(path) { |io| io.write(design.mlir) }
        path
      end
    end
    backend = runner.new(import_dir: loader.source_import_dir(top: 'W1'), import_top: 'W1MemoryBus')
    build_headless_runner(mode: :arcilator, runner: backend)
  end

  def boot(runner)
    program = runner.load_benchmark(:dual_core_sum_squares)
    result = runner.run_until_complete(max_cycles: program.max_cycles, batch_cycles: 257)
    expect(result.except(:wishbone_trace)).to include(
      completed: true, timeout: false, boot_handoff_seen: true, mailbox_value: 1027,
      mailbox_status: 1, secondary_core_parked: false, unmapped_accesses: []
    )
    expect(runner.wishbone_trace.length).to be >= program.min_transactions
    [87, 940].each_with_index do |partial, core|
      witness, sum, total = runner.read_memory(0x1040 + 32 * core, 24).pack('C*').unpack('Q>*')
      expect(witness & 0x3f01).to eq((core << 10) | 1)
      expect([sum, total]).to eq([partial, 1027])
    end
    runner.wishbone_trace
  end

  it 'boots both cores through the raised interconnect and preserves every memory transaction' do
    skip_unless_program_toolchain!
    skip_unless_arcilator!
    skip_unless_verilator!
    skip_unless_firtool!

    actual = boot(build_board)
    reference = boot(build_parity_runner(artifact: :staged_verilog_verilator))
    expect_acknowledgments!(reference, actual, 'W1 RAM and PROM')
  end
end
