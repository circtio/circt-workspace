# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_wseldp.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_wseldp.v:28 (fixed configuration)
class SparcIfuWseldp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_wseldp"
  end

  output :wsel_fdp_fetdata_s1, width: 34
  output :wsel_fdp_topdata_s1, width: 34
  output :wsel_mbist_icache_data, width: 68
  output :so
  input :rclk
  input :se
  input :si
  input :icd_wsel_fetdata_s1, width: 136
  input :icd_wsel_topdata_s1, width: 136
  input :itlb_wsel_waysel_s1, width: 4
  input :ifq_erb_asiway_f, width: 2

  wire :dec_asiway_s_l, width: 4
  wire :waysel_buf_s1, width: 4
  wire :asiway_s, width: 2
  wire :rdc_fetdata_s1, width: 34
  wire :rdc_topdata_s1, width: 34
  wire :erb_asidata_s, width: 34
  wire :asi_topdata_s, width: 34
  wire :clk
  wire :asiway_reg_si, width: 2
  wire :asid_mx_dout, width: 34
  wire :asid_mx_in0, width: 34
  wire :asid_mx_in1, width: 34
  wire :asid_mx_in2, width: 34
  wire :asid_mx_in3, width: 34
  wire :asid_mx_sel0_l
  wire :asid_mx_sel1_l
  wire :asid_mx_sel2_l
  wire :asid_mx_sel3_l
  wire :asitop_mx_dout, width: 34
  wire :asitop_mx_in0, width: 34
  wire :asitop_mx_in1, width: 34
  wire :asitop_mx_in2, width: 34
  wire :asitop_mx_in3, width: 34
  wire :asitop_mx_sel0_l
  wire :asitop_mx_sel1_l
  wire :asitop_mx_sel2_l
  wire :asitop_mx_sel3_l
  wire :dec_asiway_s_l_0_0
  wire :dec_asiway_s_l_1_1
  wire :dec_asiway_s_l_2_2
  wire :dec_asiway_s_l_3_3

  instance :asiway_reg, DffS76, SIZE: 2
  port :ifq_erb_asiway_f => [:asiway_reg, :din]
  port :clk => [:asiway_reg, :clk]
  port [:asiway_reg, :q] => :asiway_s
  port :se => [:asiway_reg, :se]
  port :asiway_reg_si => [:asiway_reg, :si]

  instance :asid_mx, DpMux4ds261, SIZE: 34
  port [:asid_mx, :dout] => :asid_mx_dout
  port :asid_mx_in0 => [:asid_mx, :in0]
  port :asid_mx_in1 => [:asid_mx, :in1]
  port :asid_mx_in2 => [:asid_mx, :in2]
  port :asid_mx_in3 => [:asid_mx, :in3]
  port :asid_mx_sel0_l => [:asid_mx, :sel0_l]
  port :asid_mx_sel1_l => [:asid_mx, :sel1_l]
  port :asid_mx_sel2_l => [:asid_mx, :sel2_l]
  port :asid_mx_sel3_l => [:asid_mx, :sel3_l]

  instance :asitop_mx, DpMux4ds261, SIZE: 34
  port [:asitop_mx, :dout] => :asitop_mx_dout
  port :asitop_mx_in0 => [:asitop_mx, :in0]
  port :asitop_mx_in1 => [:asitop_mx, :in1]
  port :asitop_mx_in2 => [:asitop_mx, :in2]
  port :asitop_mx_in3 => [:asitop_mx, :in3]
  port :asitop_mx_sel0_l => [:asitop_mx, :sel0_l]
  port :asitop_mx_sel1_l => [:asitop_mx, :sel1_l]
  port :asitop_mx_sel2_l => [:asitop_mx, :sel2_l]
  port :asitop_mx_sel3_l => [:asitop_mx, :sel3_l]

  behavior do
    clk <= rclk
    waysel_buf_s1 <= itlb_wsel_waysel_s1
    _rdc_fetdata_s1_1 = ((icd_wsel_fetdata_s1[33..0] & waysel_buf_s1[0].replicate(34)) | (icd_wsel_fetdata_s1[67..34] & waysel_buf_s1[1].replicate(34)))
    rdc_fetdata_s1 <= ((_rdc_fetdata_s1_1 | (icd_wsel_fetdata_s1[101..68] & waysel_buf_s1[2].replicate(34))) | (icd_wsel_fetdata_s1[135..102] & waysel_buf_s1[3].replicate(34)))
    _rdc_topdata_s1_2 = ((icd_wsel_topdata_s1[33..0] & waysel_buf_s1[0].replicate(34)) | (icd_wsel_topdata_s1[67..34] & waysel_buf_s1[1].replicate(34)))
    rdc_topdata_s1 <= ((_rdc_topdata_s1_2 | (icd_wsel_topdata_s1[101..68] & waysel_buf_s1[2].replicate(34))) | (icd_wsel_topdata_s1[135..102] & waysel_buf_s1[3].replicate(34)))
    wsel_fdp_fetdata_s1 <= rdc_fetdata_s1
    wsel_fdp_topdata_s1 <= rdc_topdata_s1
    wsel_mbist_icache_data <= cat(asi_topdata_s[33..32], erb_asidata_s[33..32], asi_topdata_s[31..0], erb_asidata_s[31..0])
    asiway_reg_si <= lit(0, width: 2)
    erb_asidata_s <= asid_mx_dout
    asid_mx_in0 <= icd_wsel_fetdata_s1[33..0]
    asid_mx_in1 <= icd_wsel_fetdata_s1[67..34]
    asid_mx_in2 <= icd_wsel_fetdata_s1[101..68]
    asid_mx_in3 <= icd_wsel_fetdata_s1[135..102]
    asid_mx_sel0_l <= dec_asiway_s_l_0_0
    asid_mx_sel1_l <= dec_asiway_s_l_1_1
    asid_mx_sel2_l <= dec_asiway_s_l_2_2
    asid_mx_sel3_l <= dec_asiway_s_l_3_3
    asi_topdata_s <= asitop_mx_dout
    asitop_mx_in0 <= icd_wsel_topdata_s1[33..0]
    asitop_mx_in1 <= icd_wsel_topdata_s1[67..34]
    asitop_mx_in2 <= icd_wsel_topdata_s1[101..68]
    asitop_mx_in3 <= icd_wsel_topdata_s1[135..102]
    asitop_mx_sel0_l <= dec_asiway_s_l_0_0
    asitop_mx_sel1_l <= dec_asiway_s_l_1_1
    asitop_mx_sel2_l <= dec_asiway_s_l_2_2
    asitop_mx_sel3_l <= dec_asiway_s_l_3_3
    dec_asiway_s_l_0_0 <= (~((~asiway_s[1]) & (~asiway_s[0])))
    dec_asiway_s_l_1_1 <= (~((~asiway_s[1]) & asiway_s[0]))
    dec_asiway_s_l_2_2 <= (~(asiway_s[1] & (~asiway_s[0])))
    dec_asiway_s_l_3_3 <= (~(asiway_s[1] & asiway_s[0]))
    dec_asiway_s_l <= cat(dec_asiway_s_l_3_3, dec_asiway_s_l_2_2, dec_asiway_s_l_1_1, dec_asiway_s_l_0_0)
    so <= lit(0, width: 1)
  end
end
