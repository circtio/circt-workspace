# frozen_string_literal: true

module SparcT1
  module Physical
    # cmp_clk.v and slam_init.v select the 2:14:12 CMP:DRAM:JBus ratio
    # independently of the CPU's +fast_boot and +no_slam_init switches.
    # Keep both reset profiles and all controller state machines present.
    module Reset
      SELECT = { 'physical_accelerate' => 'input' }.freeze
      WAIT = SELECT.merge('physical_dram_queue_empty' => 'input').freeze
      CTU_CHILDREN = %w[ctu_clsp_creg ctu_clsp_ctrl ctu_clsp_clkctrl ctu_clsp_pllcnt ctu_clsp_clkgn].freeze
      DIVISORS = { 'c' => "5'd2", 'd' => "5'd14", 'j' => "5'd12" }.freeze
      MULT = { 'c' => "13'd168", 'd' => "10'd24", 'j' => "10'd28" }.freeze
      VECTORS = { 'c' => "15'b000_001_0000_0001_1", 'd' => "15'b010_010_0001_0001_0",
                  'j' => "15'b000_100_0001_0001_0" }.freeze
      module_function

      def prepare(name, text, record)
        case name
        when 'iop'
          record.call(:reset, 'Gate the accelerated DRAM reset on all four real channel queues becoming empty')
          text = Physical.ports(text, 'OpenSPARCT1', SELECT.merge('physical_dram_queue_empty' => 'output'))
          text = Physical.connect(text, 'ctu', 'ctu', WAIT)
          text = Physical.replace(text, 'output physical_dram_queue_empty;', <<~SV)
            output physical_dram_queue_empty;
            wire [1:0] dram_queue_idle;
            assign physical_dram_queue_empty = &dram_queue_idle;
          SV
          %w[dram02 dram13].each_with_index do |instance, bank|
            text = Physical.replace(text, /^[ \t]*dram\s+#{instance}\s*\(/) do |call|
              "#{call}.physical_dram_queue_empty(dram_queue_idle[#{bank}]), "
            end
          end
          text
        when 'ctu', 'ctu_clsp', *CTU_CHILDREN, 'ctu_clsp_clkgn_shadreg'
          record.call(:reset, 'Select Sun chip8 counter and ratio overrides or original unaccelerated reset')
          pins = %w[ctu ctu_clsp ctu_clsp_ctrl].include?(name) ? WAIT : SELECT
          controller(name, Physical.ports(text, name, pins))
        else
          text
        end
      end

      def controller(name, text)
        case name
        when 'ctu'
          Physical.connect(text, 'ctu_clsp', 'ctu_clsp', WAIT)
        when 'ctu_clsp'
          CTU_CHILDREN.each do |child|
            text = Physical.connect(text, child, "u_#{child}", child == 'ctu_clsp_ctrl' ? WAIT : SELECT)
          end
          text
        when 'ctu_clsp_clkgn'
          Physical.connect(text, 'ctu_clsp_clkgn_shadreg', 'u_ctu_clsp_clkgn_shadreg', SELECT)
        when 'ctu_clsp_pllcnt'
          text = skip(text, 'pll_rst_cnt', "pll_rst_cnt == 7'h02", "7'h60")
          skip(text, 'pll_lck_cnt', "pll_lck_cnt == 15'h7b00 || pll_lck_cnt == 15'h7d0 || pll_lck_cnt == 15'h100", "15'h59")
        when 'ctu_clsp_clkctrl'
          skip(text, 'clk_dcnt', "clk_dcnt == 7'h01", "7'h7e")
        when 'ctu_clsp_ctrl'
          text = skip(text, 'efc_rd_cnt', "efc_rd_cnt == 13'h1d", "13'h1ed5")
          skip(text, 'dram_grst_cnt', "dram_grst_cnt == 12'h0f || (dram_grst_cnt == 12'h62c && !physical_dram_queue_empty)", "12'h62c")
        else
          ratios(text, name == 'ctu_clsp_creg' ? 'reg' : 'shadreg')
        end
      end

      def skip(text, name, condition, value)
        Physical.replace(text, /assign\s+#{name}_nxt\s*=/) do |driver|
          "#{driver} (physical_accelerate && (#{condition})) ? #{value} :"
        end
      end

      def overrides(bank)
        values = {}
        DIVISORS.each do |domain, divisor|
          values["reg_#{domain}div"] = divisor if bank == 'reg'
          values["#{bank}_div_#{domain}mult"] = MULT.fetch(domain)
          values["#{bank}_#{domain}div_vec"] = VECTORS.fetch(domain)
        end
        { 'j' => [4, 5, 2, 2, 2], 'd' => [5, 6, 1, 1, 1] }.each do |domain, delays|
          %w[init period tx0 tx1 tx2].zip(delays) do |field, ticks|
            values["#{domain}sync_#{bank}_#{field}"] = "5'd#{ticks}"
          end
        end
        values
      end

      def ratios(text, bank)
        nets = []
        assignments = []
        overrides(bank).each do |signal, value|
          width = text[/^\s*(?:wire|output)\s+(\[\d+:0\])\s+#{signal}\s*;/, 1]
          raise "Expected clock ratio net #{signal}" unless width

          nets << "wire #{width} normal_#{signal};"
          assignments << "assign #{signal} = physical_accelerate ? #{value} : normal_#{signal};"
          drivers = /(\.q\s*\(\s*|^[ \t]*assign\s+)#{signal}\b/
          raise "Missing driver for #{signal}" unless text.match?(drivers)

          text = text.gsub(drivers, "\\1normal_#{signal}")
        end
        text = Physical.replace(text, 'input physical_accelerate;', "input physical_accelerate;\n#{nets.join("\n")}")
        Physical.replace(text, /^endmodule\b/, assignments.join("\n") + "\nendmodule")
      end
    end
  end
end
