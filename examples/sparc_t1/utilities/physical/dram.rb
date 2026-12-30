# frozen_string_literal: true

module SparcT1
  module Physical
    # The functional DIMMs only see pin traffic if the environment starts
    # the real DRAM queue. Sun does this independently of +no_slam_init.
    module Dram
      module_function

      # cmp_dram.v:2778-2840 selects +SYSTEM_DV_MATCH=2, +STACK_DIMM,
      # +RANK_DIMM. Keep all software-configurable flops and their fanout.
      FORCES = {
        'que_data_del_cnt' => [3, "3'd2"],
        'rtw_dly_reg' => [4, "4'd0"],
        'que_rank1_present' => [1, "1'b1"],
        'chip_config_reg[0]' => [1, "1'b1"],
        'que_tot_ranks' => [3, "3'd4"],
        'dram_io_clk_enable' => [1, "1'b1", 'boot_clocks'],
        'que_cke_reg' => [1, "1'b1", 'boot_clocks'],
        'que_init' => [1, "1'b1", 'boot_init'],
        'que_bank_idle_cnt' => [5, "5'h1c", 'boot_idle']
      }.freeze

      def prepare(text, record)
        record.call(:dram, 'Apply the chip8 stacked four-rank and data delay settings, clock, CKE and POR forces under fast_boot')
        raise 'Missing chip8 DRAM profile selector' unless text.include?('input fast_boot;')

        declarations = ['reg boot_init = 1\'b0;', 'wire start_ddr = fast_boot && boot_init;']
        drivers = []
        FORCES.each do |signal, (width, value, select)|
          name = "normal_#{signal.delete_suffix('[0]')}"
          pattern = /(\.q\s*\(\s*)#{Regexp.escape(signal)}(?=\[|\s*\))/
          count = text.scan(pattern).size
          expected = %w[que_data_del_cnt que_tot_ranks].include?(signal) ? 2 : 1
          raise "Expected #{expected} DRAM drivers for #{signal}" unless count == expected

          text = text.gsub(pattern, "\\1#{name}")
          declarations << "wire #{width > 1 ? "[#{width - 1}:0] " : ''}#{name};"
          enable = select ? "(fast_boot && #{select})" : 'fast_boot'
          drivers << "assign #{signal} = #{enable} ? #{value} : #{name};"
        end
        text = text.sub('input fast_boot;', "input fast_boot;\n#{declarations.join("\n")}")
        # Sun's release returns que_init to its enabled flop. Capture
        # the forced one once reset lifts, then let state 9 clear it.
        text = text.sub('.din(que_init_in)', '.din(start_ddr | que_init_in)')
        text = text.sub('.en(que_init_en)', '.en(start_ddr | que_init_en)')
        # cmp_dram.v:2949-3041 applies these overrides at the rising
        # edge, then lets the native precharge, mode and refresh FSM run.
        # Its last if/else releases the bank idle count outside state E.
        text.sub(/^endmodule\b/, <<~SV.strip)
          reg boot_clocks = 1'b0;
          reg boot_idle = 1'b0;
          always @(posedge clk) begin
            boot_clocks <= 1'b1;
            if (que_pos == 5'h0 && !que_hw_selfrsh) boot_init <= 1'b1;
            else if (que_pos == 5'h1) boot_init <= 1'b0;
            boot_idle <= (que_pos == 5'he);
          end
          #{drivers.join("\n")}
          endmodule
        SV
      end
    end
  end
end
