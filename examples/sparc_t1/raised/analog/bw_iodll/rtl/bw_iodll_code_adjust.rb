# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_iodll_code_adjust.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/analog/bw_iodll/rtl/bw_iodll_code_adjust.v:29 (fixed configuration)
class BwIodllCodeAdjust < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "bw_iodll_code_adjust"
  end

  output :s_percent_ctrl_out, width: 5
  output :so
  input :bypass_data, width: 5
  input :ddr_clk_in
  input :delay_ctrl, width: 3
  input :io_dll_bypass_l
  input :iodll_reset_l
  input :s_controller_out, width: 5
  input :se
  input :si

  wire :s_interim_out, width: 5

  sequential clock: :ddr_clk_in, reset: :iodll_reset_l, reset_active_low: true,
             reset_values: { s_percent_ctrl_out: 0, s_interim_out: 0 } do
    _s_percent_ctrl_out_1 = case_expr(s_controller_out, {
      31 => (s_controller_out - lit(1, width: 5)),
      0 => s_controller_out
    }, default: (s_controller_out - lit(3, width: 5)), width: 5)
    _s_percent_ctrl_out_2 = mux(((_s_percent_ctrl_out_1 == lit(0, width: 5)) | (_s_percent_ctrl_out_1 == lit(1, width: 5))), _s_percent_ctrl_out_1, (_s_percent_ctrl_out_1 - lit(1, width: 5)))
    _s_percent_ctrl_out_3 = case_expr(s_controller_out, {
      31 => (s_controller_out - lit(1, width: 5)),
      0 => s_controller_out
    }, default: (s_controller_out - lit(2, width: 5)), width: 5)
    _s_percent_ctrl_out_4 = mux((_s_percent_ctrl_out_3.ule(lit(8, width: 5)) & _s_percent_ctrl_out_3.uge(lit(1, width: 5))), (_s_percent_ctrl_out_3 - lit(1, width: 5)), _s_percent_ctrl_out_3)
    _s_percent_ctrl_out_5 = mux((_s_percent_ctrl_out_3.ule(lit(19, width: 5)) & _s_percent_ctrl_out_3.uge(lit(9, width: 5))), (_s_percent_ctrl_out_3 - lit(2, width: 5)), _s_percent_ctrl_out_4)
    _s_percent_ctrl_out_6 = mux((_s_percent_ctrl_out_3.ule(lit(31, width: 5)) & _s_percent_ctrl_out_3.uge(lit(20, width: 5))), (_s_percent_ctrl_out_3 - lit(3, width: 5)), _s_percent_ctrl_out_5)
    _s_percent_ctrl_out_7 = mux((s_controller_out == lit(0, width: 5)), s_controller_out, (s_controller_out - lit(1, width: 5)))
    _s_percent_ctrl_out_8 = case_expr(_s_percent_ctrl_out_7, {
      1 => (_s_percent_ctrl_out_7 - lit(1, width: 5)),
      0 => _s_percent_ctrl_out_7
    }, default: s_percent_ctrl_out, width: 5)
    _s_percent_ctrl_out_9 = mux((_s_percent_ctrl_out_7.ule(lit(5, width: 5)) & _s_percent_ctrl_out_7.uge(lit(2, width: 5))), (_s_percent_ctrl_out_7 - lit(2, width: 5)), _s_percent_ctrl_out_8)
    _s_percent_ctrl_out_10 = mux((_s_percent_ctrl_out_7.ule(lit(11, width: 5)) & _s_percent_ctrl_out_7.uge(lit(6, width: 5))), (_s_percent_ctrl_out_7 - lit(3, width: 5)), _s_percent_ctrl_out_9)
    _s_percent_ctrl_out_11 = mux((_s_percent_ctrl_out_7.ule(lit(16, width: 5)) & _s_percent_ctrl_out_7.uge(lit(12, width: 5))), (_s_percent_ctrl_out_7 - lit(4, width: 5)), _s_percent_ctrl_out_10)
    _s_percent_ctrl_out_12 = mux((_s_percent_ctrl_out_7.ule(lit(23, width: 5)) & _s_percent_ctrl_out_7.uge(lit(17, width: 5))), (_s_percent_ctrl_out_7 - lit(5, width: 5)), _s_percent_ctrl_out_11)
    _s_percent_ctrl_out_13 = mux((_s_percent_ctrl_out_7.ule(lit(31, width: 5)) & _s_percent_ctrl_out_7.uge(lit(24, width: 5))), (_s_percent_ctrl_out_7 - lit(6, width: 5)), _s_percent_ctrl_out_12)
    _s_percent_ctrl_out_14 = mux(((s_controller_out == lit(0, width: 5)) | (s_controller_out == lit(31, width: 5))), s_controller_out, (s_controller_out + lit(1, width: 5)).resize(5))
    _s_percent_ctrl_out_15 = (((_s_percent_ctrl_out_14 == lit(0, width: 5)) | (_s_percent_ctrl_out_14 == lit(1, width: 5))) | (_s_percent_ctrl_out_14 == lit(31, width: 5)))
    _s_percent_ctrl_out_16 = mux(_s_percent_ctrl_out_15, _s_percent_ctrl_out_14, (_s_percent_ctrl_out_14 + lit(1, width: 5)).resize(5))
    _s_percent_ctrl_out_17 = case_expr(s_controller_out, {
      1 => (s_controller_out - lit(1, width: 5)),
      0 => s_controller_out
    }, default: s_percent_ctrl_out, width: 5)
    _s_percent_ctrl_out_18 = mux((s_controller_out.ule(lit(10, width: 5)) & s_controller_out.uge(lit(2, width: 5))), (s_controller_out - lit(2, width: 5)), _s_percent_ctrl_out_17)
    _s_percent_ctrl_out_19 = mux((s_controller_out.ule(lit(18, width: 5)) & s_controller_out.uge(lit(11, width: 5))), (s_controller_out - lit(3, width: 5)), _s_percent_ctrl_out_18)
    _s_percent_ctrl_out_20 = mux((s_controller_out.ule(lit(25, width: 5)) & s_controller_out.uge(lit(19, width: 5))), (s_controller_out - lit(4, width: 5)), _s_percent_ctrl_out_19)
    _s_percent_ctrl_out_21 = mux((s_controller_out.ule(lit(31, width: 5)) & s_controller_out.uge(lit(26, width: 5))), (s_controller_out - lit(5, width: 5)), _s_percent_ctrl_out_20)
    _s_percent_ctrl_out_22 = case_expr(delay_ctrl, {
      7 => _s_percent_ctrl_out_2,
      6 => _s_percent_ctrl_out_6,
      5 => _s_percent_ctrl_out_13,
      4 => s_controller_out,
      3 => _s_percent_ctrl_out_16,
      2 => s_controller_out,
      1 => s_controller_out
    }, default: _s_percent_ctrl_out_21, width: 5)
    _s_percent_ctrl_out_23 = case_expr(bypass_data[0], {
      1 => _s_percent_ctrl_out_22,
      0 => s_controller_out
    }, default: s_percent_ctrl_out, width: 5)
    s_percent_ctrl_out <= mux((~io_dll_bypass_l), bypass_data, _s_percent_ctrl_out_23)
    _s_interim_out_24 = case_expr(delay_ctrl, {
      7 => _s_percent_ctrl_out_1,
      6 => _s_percent_ctrl_out_3,
      5 => _s_percent_ctrl_out_7,
      4 => s_controller_out,
      3 => _s_percent_ctrl_out_14
    }, default: s_controller_out, width: 5)
    s_interim_out <= mux((~io_dll_bypass_l), s_interim_out, mux((bypass_data[0] == lit(1, width: 1)), _s_interim_out_24, s_interim_out))
  end

  behavior do
    so <= lit(0, width: 1)
  end
end
