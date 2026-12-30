# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_eclccr.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_eclccr.v:28 (fixed configuration)
class SparcExuEclccr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_eclccr"
  end

  output :exu_ifu_cc_d, width: 8
  output :exu_tlu_ccr0_w, width: 8
  output :exu_tlu_ccr1_w, width: 8
  output :exu_tlu_ccr2_w, width: 8
  output :exu_tlu_ccr3_w, width: 8
  input :clk
  input :se
  input :alu_xcc_e, width: 4
  input :alu_icc_e, width: 4
  input :tid_d, width: 2
  input :thrdec_d, width: 4
  input :thr_match_dm
  input :thr_match_de
  input :tid_w, width: 2
  input :thr_w, width: 4
  input :ifu_exu_kill_e
  input :ifu_exu_setcc_d
  input :byp_ecl_wrccr_data_w, width: 8
  input :wb_ccr_wrccr_w
  input :wb_ccr_setcc_g
  input :divcntl_ccr_cc_w2, width: 8
  input :wb_ccr_thr_g, width: 2
  input :tlu_exu_cwpccr_update_m
  input :tlu_exu_ccr_m, width: 8
  input :ifu_exu_inst_vld_w
  input :ifu_tlu_flush_w
  input :early_flush_w

  wire :partial_cc_d, width: 8
  wire :alu_cc_e, width: 8
  wire :alu_cc_m, width: 8
  wire :alu_cc_w, width: 8
  wire :exu_ifu_cc_w, width: 8
  wire :setcc_e
  wire :setcc_m
  wire :setcc_w
  wire :valid_setcc_e
  wire :valid_setcc_m
  wire :valid_setcc_w
  wire :setcc_w2
  wire :ccrin_thr0, width: 8
  wire :ccrin_thr1, width: 8
  wire :ccrin_thr2, width: 8
  wire :ccrin_thr3, width: 8
  wire :ccr_d, width: 8
  wire :ccr_thr0, width: 8
  wire :ccr_thr1, width: 8
  wire :ccr_thr2, width: 8
  wire :ccr_thr3, width: 8
  wire :use_alu_cc
  wire :use_ccr
  wire :use_cc_e
  wire :use_cc_m
  wire :use_cc_w
  wire :tid_dxorw, width: 2
  wire :thrmatch_w
  wire :thr_w2, width: 2
  wire :thr0_w2
  wire :thr1_w2
  wire :thr2_w2
  wire :thr3_w2
  wire :wen_thr0_w
  wire :wen_thr0_w2
  wire :wen_thr1_w
  wire :wen_thr1_w2
  wire :wen_thr2_w
  wire :wen_thr2_w2
  wire :wen_thr3_w
  wire :wen_thr3_w2
  wire :wen_thr0_l
  wire :wen_thr1_l
  wire :wen_thr2_l
  wire :wen_thr3_l
  wire :bypass_cc_w
  wire :ccr_m, width: 8
  wire :dff_setcc_d2e_si
  wire :dff_cc_e2m_q, width: 8
  wire :dff_cc_e2m_si, width: 8
  wire :dff_setcc_e2m_si
  wire :mux_ccr_m_dout, width: 8
  wire :mux_ccr_m_sel0
  wire :dff_cc_m2w_q, width: 8
  wire :dff_cc_m2w_si, width: 8
  wire :dff_setcc_m2w_si
  wire :mux_ccrin_cc_dout, width: 8
  wire :setcc_g2w2_din, width: 3
  wire :setcc_g2w2_q, width: 3
  wire :setcc_g2w2_si, width: 3
  wire :mux_ccrin0_dout, width: 8
  wire :mux_ccrin1_dout, width: 8
  wire :mux_ccrin2_dout, width: 8
  wire :mux_ccrin3_dout, width: 8
  wire :dff_ccr_thr0_q, width: 8
  wire :dff_ccr_thr0_si, width: 8
  wire :dff_ccr_thr1_q, width: 8
  wire :dff_ccr_thr1_si, width: 8
  wire :dff_ccr_thr2_q, width: 8
  wire :dff_ccr_thr2_si, width: 8
  wire :dff_ccr_thr3_q, width: 8
  wire :dff_ccr_thr3_si, width: 8
  wire :mux_ccr_out_dout, width: 8
  wire :mux_ccr_out_sel0
  wire :mux_ccr_out_sel1
  wire :mux_ccr_out_sel2
  wire :mux_ccr_out_sel3
  wire :mux_ccr_bypass1_dout, width: 8

  instance :dff_setcc_d2e, DffS0, SIZE: 1
  port :ifu_exu_setcc_d => [:dff_setcc_d2e, :din]
  port :clk => [:dff_setcc_d2e, :clk]
  port [:dff_setcc_d2e, :q] => :setcc_e
  port :se => [:dff_setcc_d2e, :se]
  port :dff_setcc_d2e_si => [:dff_setcc_d2e, :si]

  instance :dff_cc_e2m, DffS99, SIZE: 8
  port :alu_cc_e => [:dff_cc_e2m, :din]
  port :clk => [:dff_cc_e2m, :clk]
  port [:dff_cc_e2m, :q] => :dff_cc_e2m_q
  port :se => [:dff_cc_e2m, :se]
  port :dff_cc_e2m_si => [:dff_cc_e2m, :si]

  instance :dff_setcc_e2m, DffS0, SIZE: 1
  port :valid_setcc_e => [:dff_setcc_e2m, :din]
  port :clk => [:dff_setcc_e2m, :clk]
  port [:dff_setcc_e2m, :q] => :setcc_m
  port :se => [:dff_setcc_e2m, :se]
  port :dff_setcc_e2m_si => [:dff_setcc_e2m, :si]

  instance :mux_ccr_m, Mux2ds121, SIZE: 8
  port [:mux_ccr_m, :dout] => :mux_ccr_m_dout
  port :alu_cc_m => [:mux_ccr_m, :in0]
  port :tlu_exu_ccr_m => [:mux_ccr_m, :in1]
  port :mux_ccr_m_sel0 => [:mux_ccr_m, :sel0]
  port :tlu_exu_cwpccr_update_m => [:mux_ccr_m, :sel1]

  instance :dff_cc_m2w, DffS99, SIZE: 8
  port :ccr_m => [:dff_cc_m2w, :din]
  port :clk => [:dff_cc_m2w, :clk]
  port [:dff_cc_m2w, :q] => :dff_cc_m2w_q
  port :se => [:dff_cc_m2w, :se]
  port :dff_cc_m2w_si => [:dff_cc_m2w, :si]

  instance :dff_setcc_m2w, DffS0, SIZE: 1
  port :valid_setcc_m => [:dff_setcc_m2w, :din]
  port :clk => [:dff_setcc_m2w, :clk]
  port [:dff_setcc_m2w, :q] => :setcc_w
  port :se => [:dff_setcc_m2w, :se]
  port :dff_setcc_m2w_si => [:dff_setcc_m2w, :si]

  instance :mux_ccrin_cc, Mux2ds121, SIZE: 8
  port [:mux_ccrin_cc, :dout] => :mux_ccrin_cc_dout
  port :byp_ecl_wrccr_data_w => [:mux_ccrin_cc, :in0]
  port :alu_cc_w => [:mux_ccrin_cc, :in1]
  port :wb_ccr_wrccr_w => [:mux_ccrin_cc, :sel0]
  port :use_alu_cc => [:mux_ccrin_cc, :sel1]

  instance :setcc_g2w2, DffS67, SIZE: 3
  port :setcc_g2w2_din => [:setcc_g2w2, :din]
  port :clk => [:setcc_g2w2, :clk]
  port [:setcc_g2w2, :q] => :setcc_g2w2_q
  port :se => [:setcc_g2w2, :se]
  port :setcc_g2w2_si => [:setcc_g2w2, :si]

  instance :mux_ccrin0, Mux3ds313, SIZE: 8
  port [:mux_ccrin0, :dout] => :mux_ccrin0_dout
  port :exu_ifu_cc_w => [:mux_ccrin0, :in0]
  port :divcntl_ccr_cc_w2 => [:mux_ccrin0, :in1]
  port :ccr_thr0 => [:mux_ccrin0, :in2]
  port :wen_thr0_w => [:mux_ccrin0, :sel0]
  port :wen_thr0_w2 => [:mux_ccrin0, :sel1]
  port :wen_thr0_l => [:mux_ccrin0, :sel2]

  instance :mux_ccrin1, Mux3ds313, SIZE: 8
  port [:mux_ccrin1, :dout] => :mux_ccrin1_dout
  port :exu_ifu_cc_w => [:mux_ccrin1, :in0]
  port :divcntl_ccr_cc_w2 => [:mux_ccrin1, :in1]
  port :ccr_thr1 => [:mux_ccrin1, :in2]
  port :wen_thr1_w => [:mux_ccrin1, :sel0]
  port :wen_thr1_w2 => [:mux_ccrin1, :sel1]
  port :wen_thr1_l => [:mux_ccrin1, :sel2]

  instance :mux_ccrin2, Mux3ds313, SIZE: 8
  port [:mux_ccrin2, :dout] => :mux_ccrin2_dout
  port :exu_ifu_cc_w => [:mux_ccrin2, :in0]
  port :divcntl_ccr_cc_w2 => [:mux_ccrin2, :in1]
  port :ccr_thr2 => [:mux_ccrin2, :in2]
  port :wen_thr2_w => [:mux_ccrin2, :sel0]
  port :wen_thr2_w2 => [:mux_ccrin2, :sel1]
  port :wen_thr2_l => [:mux_ccrin2, :sel2]

  instance :mux_ccrin3, Mux3ds313, SIZE: 8
  port [:mux_ccrin3, :dout] => :mux_ccrin3_dout
  port :exu_ifu_cc_w => [:mux_ccrin3, :in0]
  port :divcntl_ccr_cc_w2 => [:mux_ccrin3, :in1]
  port :ccr_thr3 => [:mux_ccrin3, :in2]
  port :wen_thr3_w => [:mux_ccrin3, :sel0]
  port :wen_thr3_w2 => [:mux_ccrin3, :sel1]
  port :wen_thr3_l => [:mux_ccrin3, :sel2]

  instance :dff_ccr_thr0, DffS99, SIZE: 8
  port :ccrin_thr0 => [:dff_ccr_thr0, :din]
  port :clk => [:dff_ccr_thr0, :clk]
  port [:dff_ccr_thr0, :q] => :dff_ccr_thr0_q
  port :se => [:dff_ccr_thr0, :se]
  port :dff_ccr_thr0_si => [:dff_ccr_thr0, :si]

  instance :dff_ccr_thr1, DffS99, SIZE: 8
  port :ccrin_thr1 => [:dff_ccr_thr1, :din]
  port :clk => [:dff_ccr_thr1, :clk]
  port [:dff_ccr_thr1, :q] => :dff_ccr_thr1_q
  port :se => [:dff_ccr_thr1, :se]
  port :dff_ccr_thr1_si => [:dff_ccr_thr1, :si]

  instance :dff_ccr_thr2, DffS99, SIZE: 8
  port :ccrin_thr2 => [:dff_ccr_thr2, :din]
  port :clk => [:dff_ccr_thr2, :clk]
  port [:dff_ccr_thr2, :q] => :dff_ccr_thr2_q
  port :se => [:dff_ccr_thr2, :se]
  port :dff_ccr_thr2_si => [:dff_ccr_thr2, :si]

  instance :dff_ccr_thr3, DffS99, SIZE: 8
  port :ccrin_thr3 => [:dff_ccr_thr3, :din]
  port :clk => [:dff_ccr_thr3, :clk]
  port [:dff_ccr_thr3, :q] => :dff_ccr_thr3_q
  port :se => [:dff_ccr_thr3, :se]
  port :dff_ccr_thr3_si => [:dff_ccr_thr3, :si]

  instance :mux_ccr_out, Mux4ds139, SIZE: 8
  port [:mux_ccr_out, :dout] => :mux_ccr_out_dout
  port :ccr_thr0 => [:mux_ccr_out, :in0]
  port :ccr_thr1 => [:mux_ccr_out, :in1]
  port :ccr_thr2 => [:mux_ccr_out, :in2]
  port :ccr_thr3 => [:mux_ccr_out, :in3]
  port :mux_ccr_out_sel0 => [:mux_ccr_out, :sel0]
  port :mux_ccr_out_sel1 => [:mux_ccr_out, :sel1]
  port :mux_ccr_out_sel2 => [:mux_ccr_out, :sel2]
  port :mux_ccr_out_sel3 => [:mux_ccr_out, :sel3]

  instance :mux_ccr_bypass1, Mux3ds313, SIZE: 8
  port [:mux_ccr_bypass1, :dout] => :mux_ccr_bypass1_dout
  port :ccr_d => [:mux_ccr_bypass1, :in0]
  port :alu_cc_m => [:mux_ccr_bypass1, :in1]
  port :alu_cc_w => [:mux_ccr_bypass1, :in2]
  port :use_ccr => [:mux_ccr_bypass1, :sel0]
  port :use_cc_m => [:mux_ccr_bypass1, :sel1]
  port :use_cc_w => [:mux_ccr_bypass1, :sel2]

  behavior do
    alu_cc_e <= cat(alu_xcc_e, alu_icc_e)
    valid_setcc_e <= (setcc_e & (~ifu_exu_kill_e))
    valid_setcc_m <= (setcc_m | tlu_exu_cwpccr_update_m)
    bypass_cc_w <= (ifu_exu_inst_vld_w & setcc_w)
    valid_setcc_w <= ((((~ifu_tlu_flush_w) & (~early_flush_w)) & ifu_exu_inst_vld_w) & (setcc_w | wb_ccr_wrccr_w))
    use_alu_cc <= (~wb_ccr_wrccr_w)
    thr0_w2 <= ((~thr_w2[1]) & (~thr_w2[0]))
    thr1_w2 <= ((~thr_w2[1]) & thr_w2[0])
    thr2_w2 <= (thr_w2[1] & (~thr_w2[0]))
    thr3_w2 <= (thr_w2[1] & thr_w2[0])
    wen_thr0_w <= ((thr_w[0] & valid_setcc_w) & (~wen_thr0_w2))
    wen_thr0_w2 <= (thr0_w2 & setcc_w2)
    wen_thr0_l <= (~(wen_thr0_w | wen_thr0_w2))
    wen_thr1_w <= ((thr_w[1] & valid_setcc_w) & (~wen_thr1_w2))
    wen_thr1_w2 <= (thr1_w2 & setcc_w2)
    wen_thr1_l <= (~(wen_thr1_w | wen_thr1_w2))
    wen_thr2_w <= ((thr_w[2] & valid_setcc_w) & (~wen_thr2_w2))
    wen_thr2_w2 <= (thr2_w2 & setcc_w2)
    wen_thr2_l <= (~(wen_thr2_w | wen_thr2_w2))
    wen_thr3_w <= ((thr_w[3] & valid_setcc_w) & (~wen_thr3_w2))
    wen_thr3_w2 <= (thr3_w2 & setcc_w2)
    wen_thr3_l <= (~(wen_thr3_w | wen_thr3_w2))
    exu_ifu_cc_d <= mux(use_cc_e, alu_cc_e, partial_cc_d)
    use_cc_e <= (valid_setcc_e & thr_match_de)
    use_cc_m <= (setcc_m & thr_match_dm)
    use_cc_w <= ((bypass_cc_w & thrmatch_w) & (~use_cc_m))
    use_ccr <= (~(use_cc_m | use_cc_w))
    tid_dxorw <= (tid_w ^ tid_d)
    thrmatch_w <= (~(tid_dxorw[1] | tid_dxorw[0]))
    exu_tlu_ccr0_w <= ccr_thr0
    exu_tlu_ccr1_w <= ccr_thr1
    exu_tlu_ccr2_w <= ccr_thr2
    exu_tlu_ccr3_w <= ccr_thr3
    dff_setcc_d2e_si <= lit(0, width: 1)
    alu_cc_m <= dff_cc_e2m_q
    dff_cc_e2m_si <= lit(0, width: 8)
    dff_setcc_e2m_si <= lit(0, width: 1)
    ccr_m <= mux_ccr_m_dout
    mux_ccr_m_sel0 <= (~tlu_exu_cwpccr_update_m)
    alu_cc_w <= dff_cc_m2w_q
    dff_cc_m2w_si <= lit(0, width: 8)
    dff_setcc_m2w_si <= lit(0, width: 1)
    exu_ifu_cc_w <= mux_ccrin_cc_dout
    setcc_g2w2_din <= cat(wb_ccr_setcc_g, wb_ccr_thr_g)
    thr_w2 <= setcc_g2w2_q[1..0]
    setcc_w2 <= setcc_g2w2_q[2]
    setcc_g2w2_si <= lit(0, width: 3)
    ccrin_thr0 <= mux_ccrin0_dout
    ccrin_thr1 <= mux_ccrin1_dout
    ccrin_thr2 <= mux_ccrin2_dout
    ccrin_thr3 <= mux_ccrin3_dout
    ccr_thr0 <= dff_ccr_thr0_q
    dff_ccr_thr0_si <= lit(0, width: 8)
    ccr_thr1 <= dff_ccr_thr1_q
    dff_ccr_thr1_si <= lit(0, width: 8)
    ccr_thr2 <= dff_ccr_thr2_q
    dff_ccr_thr2_si <= lit(0, width: 8)
    ccr_thr3 <= dff_ccr_thr3_q
    dff_ccr_thr3_si <= lit(0, width: 8)
    ccr_d <= mux_ccr_out_dout
    mux_ccr_out_sel0 <= thrdec_d[0]
    mux_ccr_out_sel1 <= thrdec_d[1]
    mux_ccr_out_sel2 <= thrdec_d[2]
    mux_ccr_out_sel3 <= thrdec_d[3]
    partial_cc_d <= mux_ccr_bypass1_dout
  end
end
