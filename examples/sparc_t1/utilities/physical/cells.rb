# frozen_string_literal: true

module SparcT1
  module Physical
    module Cells
      ARRAY = /^[ \t]*(bw_u1_\w+)\s+(\w+)\s*\[SIZE-1:0\]\s*\(([^;]+)\)\s*;/
      module_function

      def prepare(name, text, record)
        if text.match?(/^[ \t]*supply[01]\s+(?:vdd|vss)\s*;/)
          record.call(:supply, 'Express ideal local VDD and VSS nets as explicit one-bit constants')
          text = text.gsub(/^([ \t]*)supply([01])\s+(vdd|vss)\s*;/) do
            "#{Regexp.last_match(1)}wire #{Regexp.last_match(3)} = 1'b#{Regexp.last_match(2)};"
          end
        end

        case name
        when 'bw_io_dtlhstl_rcv'
          record.call(:receiver, 'Declare output before readback and specialize the unreachable non-complementary enables')
          text = Physical.replace(text, /reg out;/, '')
          text = Physical.replace(text, /assign so = out;/, 'reg out; assign so = out;')
          Physical.replace(text, "default: out <= 1'bx;", "default: out <= 1'b0;")
        when 'bw_io_dtl_edgelogic', 'bw_io_hstl_edgelogic'
          # In each cell s3, s2, se_buf and s0 are mutually exclusive,
          # and their OR is one. Keep all wildcard cases and their order.
          record.call(:receiver, 'Specialize the unreachable default of the one-hot serial/bypass mux')
          Physical.replace(text, /default:\s*cmsi_l\s*=\s*1'bx;/, "default: cmsi_l = 1'b0;")
        when 'ctu_dft_bist', 'ctu_dft_jtag_tap'
          record.call(:invalid, 'Match --x-assign 0 for an unencoded BIST or TAP state')
          Physical.replace(text, /default:\s*next_\w+\s*=\s*\{\w+\{\K1'bx/, "1'b0")
        when 'ctu_clsp_pllcnt'
          record.call(:invalid, 'Match --x-assign 0 for an unencoded PLL reset state')
          text.gsub("nxt_rstsm = 5'bxxxxx;", "nxt_rstsm = 5'b00000;")
        when 'ctu_clsp_creg'
          record.call(:invalid, 'Match --x-assign 0 for invalid clock stop IDs on the JTAG bus')
          Physical.replace(text, /jtag_clsp_stop_id_decoded\s*=\s*\K31'bx+;/, "31'b0;")
        when 'ctu_lib', 'efc_lib'
          expected = name == 'ctu_lib' ? 9 : 1
          raise "Unexpected #{name} U1 array count" unless text.scan(ARRAY).size == expected

          record.call(:cell_array, 'Expand scalar U1 arrays by bit. Tie unused scan data low where scan enable is low')
          expand_arrays(text)
        when 'bw_ctu_clk_sync_mux'
          record.call(:scan, 'Tie off both unused scan inputs on the clocks with scan enable low')
          text.gsub(/\.sd\s*\(\)/, ".sd(1'b0)")
        else
          text
        end
      end

      def expand_arrays(text)
        text.gsub(ARRAY) do
          type, instance, ports = Regexp.last_match.captures
          index = "lane_#{instance}"
          # The only vector pins here are data and Q. In particular ck,
          # the inverted clock, both asynchronous controls and mux select
          # are broadcast to every element of the original instance array.
          ports = ports.gsub(/\.(sd|so|q|d[01]?|a|z)\s*\(\s*(\w+)(?:\[SIZE-1:0\])?\s*\)/) do
            ".#{Regexp.last_match(1)}(#{Regexp.last_match(2)}[#{index}])"
          end
          ports = ports.gsub(/\.sd\s*\(\)/, ".sd(1'b0)") if ports.match?(/\.se\s*\(1'b0\)/)
          <<~SV
            generate
              for (genvar #{index}=0; #{index}<SIZE; #{index}=#{index}+1) begin : gen_#{instance}
                #{type} #{instance} (#{ports});
              end
            endgenerate
          SV
        end
      end
    end
  end
end
