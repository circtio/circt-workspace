# frozen_string_literal: true

module SparcT1
  module Physical
    module Clock
      PLL = {
        'pll_raw_clock' => 'input', 'pll_vco_clock' => 'input',
        'pll_feedback' => 'output', 'pll_bypassed' => 'output', 'pll_reset_n' => 'output'
      }.freeze
      STATUS = %w[physical_all_cken physical_cmp_clock physical_dram_clock physical_jbus_clock
                  physical_feedback_clock physical_pad_invalid]
               .to_h { |pin| [pin, 'output'] }.freeze
      GRID = { 'physical_clock_disagree' => 'output' }.freeze
      GRID_STATUS = { 'physical_ddr_clock_disagree' => 'output [3:0]', 'physical_jbus_clock_disagree' => 'output [2:0]' }.freeze
      DLL = { 'delay_src' => 'output', 'delayed' => 'input' }.freeze
      module_function

      def prepare(name, text, record, profile)
        case name
        when 'bw_pll'
          record.call(:pll, 'Schedule VCO, lock and raw clock in the harness. Keep bypass, reset and feedback in the CTU')
          pll(text)
        when 'ctu'
          record.call(:pll, 'Route analog clock and feedback pins to the active PLL instance')
          Physical.connect(Physical.ports(text, name, PLL), 'bw_pll', 'u_pll', PLL)
        when 'iop'
          record.call(:pll, 'Expose PLL, global clocks and the cmp_clk.v power-on clock-enable mask')
          monitor(text)
        when 'bw_clk_cl_ddr_ddr', 'bw_clk_cl_jbusl_jbus', 'bw_clk_cl_jbusr_jbus'
          record.call(:clock_grid, 'Check parallel clock drivers for disagreement at the chip boundary')
          grid(name, text)
        when /\Apad_(?:ddr[0-3]|jbus[lr])\z/
          record.call(:clock_grid, 'Route the redundant clock driver check from the pad bank')
          grid = name.start_with?('pad_ddr') ? 'bw_clk_cl_ddr_ddr' : "bw_clk_cl_#{name.delete_prefix('pad_')}_jbus"
          Physical.connect(Physical.ports(text, name, GRID), grid, /\w+/, GRID)
        when 'bw_ioslave_dl'
          record.call(:ddr_delay, 'Transport each post-mux DQS edge by 1250 ps. The unused scan chain is inactive')
          delay(text, profile)
        when /\Abw_io_ddr_6sig_x(?:2|2_async|4)\z/
          record.call(:ddr_delay, 'Pair each delay line with its physical DDR lane')
          delay_group(text, name.end_with?('4') ? 4 : 2)
        else
          profile == :raised ? phase(name, text, record) : text
        end
      end

      def pll(text)
        text = Physical.ports(text, 'bw_pll', PLL)
        Physical.replace(text, %r{//synopsys translate_off.*?//synopsys translate_on}m, <<~SV)
          assign pll_feedback = l2clk;
          assign pll_reset_n = pll_arst_l;
          assign pll_bypassed = pll_bypass;
          assign pll_raw_clk_out = pll_raw_clock;
          assign pll_vco_out = pll_vco_clock & pll_arst_l;
          assign pll_clk_out = pll_bypass ? pll_sys_clk[0] : pll_vco_out;
          assign pll_clk_out_l = ~pll_clk_out;
          assign pll_char_out = {~pll_char_in, pll_char_in};
        SV
      end

      def monitor(text)
        enables = text.scan(/^[ \t]*wire\s+(ctu_\w+_cken)\s*;/).flatten
        raise 'Expected all chip8 clock enables' unless enables.length == 37

        invalid = text.scan(/^output\s+(?:\[[^\]]+\]\s*)?(\w+_invalid);/).flatten
        raise 'Expected physical pad status' unless invalid.include?('J_AD_invalid')

        text = Physical.ports(text, 'OpenSPARCT1', PLL.merge(STATUS, GRID_STATUS))
        %w[pad_ddr0 pad_ddr1 pad_ddr2 pad_ddr3 pad_jbusl pad_jbusr pad_dbg].each_with_index do |pad, n|
          bank = pad == 'pad_dbg' ? 'pad_jbusl' : pad
          status = n < 4 ? "physical_ddr_clock_disagree[#{n}]" : "physical_jbus_clock_disagree[#{n - 4}]"
          text = Physical.replace(text, /^[ \t]*#{bank}\s+#{pad}\s*\(/) do |call|
            "#{call}.physical_clock_disagree(#{status}), "
          end
        end
        text = Physical.connect(text, 'ctu', 'ctu', PLL)
        Physical.replace(text, /^endmodule\b/, <<~SV.strip)
          assign physical_all_cken = &{#{enables.join(",\n  ")}};
          assign physical_cmp_clock = cmp_gclk;
          assign physical_jbus_clock = jbus_gclk;
          assign physical_dram_clock = dram_gclk;
          assign physical_feedback_clock = jbus_gclk_dup_out;
          assign physical_pad_invalid = |{#{invalid.join(",\n  ")}};
          endmodule
        SV
      end

      def grid(name, text)
        text = Physical.ports(text, name, GRID)
        if name == 'bw_clk_cl_ddr_ddr'
          text = Physical.replace(text, /(cluster_header_dup cluster_header1\b.*?\.rclk\s*)\(rclk\)/m, '\1(secondary_rclk)')
          text = Physical.replace(text, 'output physical_clock_disagree;', 'output physical_clock_disagree; wire secondary_rclk;')
          return Physical.replace(text, /^endmodule\b/, "assign physical_clock_disagree = rclk ^ secondary_rclk;\nendmodule")
        end

        count = 0
        text = text.gsub(/\.clkout\s*\(rclk\s*\)/) do
          count += 1
          ".clkout(grid_drivers[#{count - 1}])"
        end
        raise "Unexpected #{name} driver count" unless count == (name.include?('jbusl') ? 9 : 12)

        text = Physical.replace(text, 'output physical_clock_disagree;', <<~SV)
          output physical_clock_disagree;
          wire [#{count - 1}:0] grid_drivers;
        SV
        Physical.replace(text, /^endmodule\b/, <<~SV.strip)
          assign rclk = grid_drivers[0];
          assign physical_clock_disagree = |(grid_drivers ^ {#{count}{rclk}});
          endmodule
        SV
      end

      def phase(name, text, record)
        case name
        when 'bw_clk_cclk_hdr_48x', 'bw_clk_cclk_hdr_64x'
          record.call(:clock_phase, 'Sample the original clock gate 10 ps after each global clock edge')
          text = Physical.ports(text, name, 'phase_10ps' => 'input')
          Physical.replace(text, 'assign #10 clk = gclk & sync_enable;', <<~SV)
            reg local_clk;
            always @(posedge phase_10ps) local_clk <= gclk & sync_enable;
            assign clk = local_clk;
          SV
        when 'bw_clk_cclk_scanlasr_2x'
          record.call(:clock_latch, 'Keep the reset-transparent scan latch, including its low clock phase')
          Physical.replace(text, 'always @ ( ck or sd or r_l )', 'always_latch')
        else
          text
        end
      end

      def delay(text, profile)
        text = Physical.ports(text, 'bw_ioslave_dl', DLL)
        text = Physical.replace(text, 'parameter DELAY = 1250;', <<~SV)
          parameter DELAY = 1250;
          assign delay_src = dqs_in;
          assign so = 1'b0;
        SV
        return text if profile == :reference

        # In the reference, Sun's #DELAY evaluates independently of the
        # harness. The raised model receives that same transport delay on pins.
        Physical.replace(text, /reg\s+dqs_out;.*?(?=endmodule)/m, "assign dqs_out = delayed;\n")
      end

      def delay_group(text, count)
        count.times do |lane|
          text = Physical.replace(text, /bw_ioslave_dl io_slave_dl#{lane} \(/) do |call|
            "#{call}.delay_src(dqs_pad_delay_src[#{lane}]), .delayed(dqs_pad_delayed[#{lane}]), "
          end
        end
        text
      end
    end
  end
end
