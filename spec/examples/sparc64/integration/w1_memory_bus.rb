# frozen_string_literal: true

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

  # Keep the standard S1 timing and memory ABI. Refresh the board library
  # if the adapter or any source in the W1 hierarchy changes.
  class Runner < RHDL::Examples::SPARC64::ArcilatorRunner
    def initialize(design:, import_dir:)
      @board = design
      super(import_dir: import_dir, import_top: 'W1MemoryBus')
    end

    private

    def dependency_paths
      super + [__FILE__]
    end

    def resolve_source_mlir_input!
      path = File.join(build_dir, 'W1MemoryBus.raised.mlir')
      RHDL::Codegen::AtomicFile.write(path) { |io| io.write(@board.mlir) }
      path
    end
  end
end
