# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_rep_dp.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/fgu/rtl/fgu_rep_dp.v:35 (fixed configuration)
class FguRepDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_rep_dp"
  end

  input :fad_rs1_fmt_fx1, width: 64
  input :fad_rs2_fmt_fx1, width: 64
  output :fad_rs1_fmt_fx1_rep0, width: 64
  output :fad_rs1_fmt_fx1_rep01, width: 64
  output :fad_rs2_fmt_fx1_rep0, width: 64
  output :fad_rs2_fmt_fx1_rep01, width: 64
  output :fad_rs2_fmt_fx1_rep1, width: 64
  input :fdd_result, width: 52
  output :fdd_result_rep0, width: 52
  input :fpf_hi_bof_fx1
  input :fpf_lo_bof_fx1
  output :fpf_hi_bof_fx1_rep0
  output :fpf_lo_bof_fx1_rep0
  input :fpe_rs2_fmt_fx1
  output :fpe_rs2_fmt_fx1_b0_rep0
  input :mul_clken
  input :div_clken
  output :mul_clken_rep0
  output :mul_clken_rep01
  output :div_clken_rep0
  input :fac_div_valid_fx1
  input :fac_divq_valid_fx1
  input :fac_div_control_fx1, width: 5
  output :fac_div_valid_fx1_rep0
  output :fac_divq_valid_fx1_rep0
  output :fac_div_control_fx1_rep0, width: 5
  input :fdc_finish_int_early
  input :fdc_finish_fltd_early
  input :fdc_finish_flts_early
  output :fdc_finish_int_early_rep0
  output :fdc_finish_fltd_early_rep0
  output :fdc_finish_flts_early_rep0

  wire :rs1_fmt_rep0_dout, width: 64
  wire :rs1_fmt_rep01_dout, width: 64
  wire :rs2_fmt_rep0_dout, width: 64
  wire :rs2_fmt_rep01_dout, width: 64
  wire :rs2_fmt_rep1_dout, width: 64
  wire :fdd_res_rep0_dout, width: 52
  wire :bof_rep0_din, width: 2
  wire :bof_rep0_dout, width: 2
  wire :mul_clkenable_rep0_din, width: 2
  wire :mul_clkenable_rep0_dout, width: 2
  wire :div_control_rep0_din, width: 8
  wire :div_control_rep0_dout, width: 8
  wire :finish_early_rep0_din, width: 3
  wire :finish_early_rep0_dout, width: 3

  instance :rs1_fmt_rep0, FguRepDpBuffMacroRep1Width64
  port :fad_rs1_fmt_fx1 => [:rs1_fmt_rep0, :din]
  port [:rs1_fmt_rep0, :dout] => :rs1_fmt_rep0_dout

  instance :rs1_fmt_rep01, FguRepDpBuffMacroRep1Width64
  port :fad_rs1_fmt_fx1 => [:rs1_fmt_rep01, :din]
  port [:rs1_fmt_rep01, :dout] => :rs1_fmt_rep01_dout

  instance :rs2_fmt_rep0, FguRepDpBuffMacroRep1Width64
  port :fad_rs2_fmt_fx1 => [:rs2_fmt_rep0, :din]
  port [:rs2_fmt_rep0, :dout] => :rs2_fmt_rep0_dout

  instance :rs2_fmt_rep01, FguRepDpBuffMacroRep1Width64
  port :fad_rs2_fmt_fx1 => [:rs2_fmt_rep01, :din]
  port [:rs2_fmt_rep01, :dout] => :rs2_fmt_rep01_dout

  instance :rs2_fmt_rep1, FguRepDpBuffMacroRep1Stack88cWidth64
  port :fad_rs2_fmt_fx1_rep0 => [:rs2_fmt_rep1, :din]
  port [:rs2_fmt_rep1, :dout] => :rs2_fmt_rep1_dout

  instance :fdd_res_rep0, FguRepDpBuffMacroRep1Width52
  port :fdd_result => [:fdd_res_rep0, :din]
  port [:fdd_res_rep0, :dout] => :fdd_res_rep0_dout

  instance :bof_rep0, FguRepDpBuffMacroRep1Width2
  port :bof_rep0_din => [:bof_rep0, :din]
  port [:bof_rep0, :dout] => :bof_rep0_dout

  instance :fpe_fmt_rep0, FguRepDpBuffMacroRep1Width1
  port :fpe_rs2_fmt_fx1 => [:fpe_fmt_rep0, :din]
  port [:fpe_fmt_rep0, :dout] => :fpe_rs2_fmt_fx1_b0_rep0

  instance :mul_clkenable_rep0, FguRepDpBuffMacroRep1Width2
  port :mul_clkenable_rep0_din => [:mul_clkenable_rep0, :din]
  port [:mul_clkenable_rep0, :dout] => :mul_clkenable_rep0_dout

  instance :div_control_rep0, FguRepDpBuffMacroRep1Width8
  port :div_control_rep0_din => [:div_control_rep0, :din]
  port [:div_control_rep0, :dout] => :div_control_rep0_dout

  instance :finish_early_rep0, FguRepDpBuffMacroRep1Width3
  port :finish_early_rep0_din => [:finish_early_rep0, :din]
  port [:finish_early_rep0, :dout] => :finish_early_rep0_dout

  behavior do
    fad_rs1_fmt_fx1_rep0 <= rs1_fmt_rep0_dout
    fad_rs1_fmt_fx1_rep01 <= rs1_fmt_rep01_dout
    fad_rs2_fmt_fx1_rep0 <= rs2_fmt_rep0_dout
    fad_rs2_fmt_fx1_rep01 <= rs2_fmt_rep01_dout
    fad_rs2_fmt_fx1_rep1 <= rs2_fmt_rep1_dout
    fdd_result_rep0 <= fdd_res_rep0_dout
    bof_rep0_din <= cat(fpf_hi_bof_fx1, fpf_lo_bof_fx1)
    fpf_lo_bof_fx1_rep0 <= bof_rep0_dout[0]
    fpf_hi_bof_fx1_rep0 <= bof_rep0_dout[1]
    mul_clkenable_rep0_din <= cat(mul_clken, mul_clken)
    mul_clken_rep0 <= mul_clkenable_rep0_dout[0]
    mul_clken_rep01 <= mul_clkenable_rep0_dout[1]
    div_control_rep0_din <= cat(div_clken, fac_div_valid_fx1, fac_divq_valid_fx1, fac_div_control_fx1)
    fac_div_control_fx1_rep0 <= div_control_rep0_dout[4..0]
    fac_divq_valid_fx1_rep0 <= div_control_rep0_dout[5]
    fac_div_valid_fx1_rep0 <= div_control_rep0_dout[6]
    div_clken_rep0 <= div_control_rep0_dout[7]
    finish_early_rep0_din <= cat(fdc_finish_int_early, fdc_finish_fltd_early, fdc_finish_flts_early)
    fdc_finish_flts_early_rep0 <= finish_early_rep0_dout[0]
    fdc_finish_fltd_early_rep0 <= finish_early_rep0_dout[1]
    fdc_finish_int_early_rep0 <= finish_early_rep0_dout[2]
  end
end
