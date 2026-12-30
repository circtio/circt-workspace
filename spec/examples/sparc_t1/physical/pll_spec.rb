# frozen_string_literal: true

require_relative 'support'

RSpec.describe 'OpenSPARC T1 oscillator' do
  include T1PhysicalSupport

  # Independently divide the VCO by J and return it to the PLL, including
  # enough delay to exercise both gross suppression and all four fine taps.
  def reference(j)
    tb = <<~SV
      module tb;
        reg clk;
        reg rst_n=1, feedback=0;
        wire vco;
        integer pulses=0;
        bw_pll dut(.pll_sys_clk({~clk,clk}), .pll_arst_l(rst_n), .pll_bypass(1'b0),
          .pll_clamp_fltr(1'b0), .pll_div1(6'b0), .pll_div2(6'b0), .pll_div3(6'b0),
          .vdd_pll(1'b1), .testmode(1'b0), .vreg_seldb_l(1'b0), .pll_char_in(1'b0),
          .l2clk(feedback), .pll_vco_out(vco));
        initial begin
          #1 force dut.jdiv = #{j};
          #910 clk=0;
          forever #2500 clk = !clk;
        end
        initial begin
          #703 rst_n=0; #72708 rst_n=1;
          #926589;
          if (!dut.edge_locked) $fatal(1, "Sun PLL did not lock");
          $finish;
        end
        always @(vco) if ($time > 73411) $display("%0d %b",$time,vco);
        always @(posedge vco) if ($time > 73411) begin
          pulses=pulses+1;
          if (pulses==#{j / 2}) begin
            pulses=0;
            feedback <= #51 !feedback;
          end
        end
      endmodule
    SV
    run_icarus(sun('analog/bw_pll/rtl/bw_pll.v'), tb).lines.grep(/^\d+ [01]$/)
  end

  def observed(j)
    Dir.mktmpdir('t1-pll') do |dir|
      file = File.join(dir, 'pll.cpp')
      exe = File.join(dir, 'pll')
      File.write(file, <<~CPP)
        #include "simulation/physical/pll.hpp"
        #include <algorithm>
        #include <cassert>
        #include <iostream>
        int main() {
          sparc_t1::physical::Pll pll(#{j == 12});
          int pulses = 0;
          uint64_t ref_at = 73411, fb_at = UINT64_MAX;
          bool clk = false, feedback = false, vco = false;
          while (true) {
            const auto now = std::min({pll.next_time(), ref_at, fb_at});
            if (now >= 1000000) break;
            const bool edge = now == ref_at;
            if (edge) { clk = !clk; ref_at += 2500; }
            if (now == fb_at) { feedback = !feedback; fb_at = UINT64_MAX; }
            pll.advance(now, edge && clk, edge && !clk);
            pll.observe(now, true, feedback, false);
            if (vco != pll.clock()) {
              vco = pll.clock();
              std::cout << now << " " << vco << "\\n";
              if (vco && ++pulses == #{j / 2}) {
                pulses = 0;
                fb_at = now + 51;
              }
            }
          }
          assert(pll.locked());
        }
      CPP
      command('c++', '-std=c++17', '-Wall', '-Wextra', '-Werror', '-I', T1PhysicalSupport::ROOT, file, '-o', exe)
      command(exe).lines
    end
  end

  [12, 16].each do |j|
    it "matches every unmodified Sun VCO transition through phase lock at J=#{j}" do
      expected = reference(j)
      actual = observed(j)
      expect(expected.size).to be > 4000
      mismatch = expected.each_index.find { |i| expected[i] != actual[i] }
      expect(mismatch).to be_nil, "First difference at edge #{mismatch}, expected #{expected[mismatch.to_i]} got #{actual[mismatch.to_i]}"
      expect(actual.size).to eq(expected.size)
    end
  end
end
