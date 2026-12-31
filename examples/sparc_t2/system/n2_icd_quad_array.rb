# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_icd_sp_16p5kb_cust.v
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

# libs/tisram/core/n2_icd_sp_16p5kb_cust_l/n2_icd_sp_16p5kb_cust/rtl/n2_icd_sp_16p5kb_cust.v:5291 (fixed configuration)
class N2IcdQuadArray < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_icd_quad_array"
  end

  input :adr_ac_h, width: 6
  input :adr_ac_l, width: 6
  input :rd_en_a_l
  input :quaden_f_l
  input :wr_word_en_ac_l, width: 2
  input :wr_waysel0_ac_l, width: 8
  input :wr_waysel1_ac_l, width: 8
  input :din0_a, width: 33
  input :din1_a, width: 33
  input :red_d_ff, width: 5
  input :red_en_ff, width: 2
  input :rid_sel, width: 4
  input :red_arst_ff
  input :red_wen_ff
  input :rd_worden_ac_l, width: 2
  input :l1clk
  input :l1clk_fuse
  input :vnw_ary
  output :dout_wy0_bc, width: 33
  output :dout_wy1_bc, width: 33
  output :dout_wy2_bc, width: 33
  output :dout_wy3_bc, width: 33
  output :dout_wy4_bc, width: 33
  output :dout_wy5_bc, width: 33
  output :dout_wy6_bc, width: 33
  output :dout_wy7_bc, width: 33
  output :reg_d_lft_top, width: 5
  output :reg_en_lft_top, width: 2
  output :reg_d_rgt_top, width: 5
  output :reg_en_rgt_top, width: 2
  output :reg_d_lft_bot, width: 5
  output :reg_en_lft_bot, width: 2
  output :reg_d_rgt_bot, width: 5
  output :reg_en_rgt_bot, width: 2

  wire :red_write, width: 4
  wire :reg_d_lft_top_in, width: 5
  wire :reg_en_lft_top_in, width: 2
  wire :reg_d_rgt_top_in, width: 5
  wire :reg_en_rgt_top_in, width: 2
  wire :reg_d_lft_bot_in, width: 5
  wire :reg_en_lft_bot_in, width: 2
  wire :reg_d_rgt_bot_in, width: 5
  wire :reg_en_rgt_bot_in, width: 2
  wire :w3_to_w0_bank_wr_waysel0_ac_l, width: 4
  wire :w3_to_w0_bank_wr_waysel1_ac_l, width: 4
  wire :w3_to_w0_bank_dout_wy0_bc, width: 33
  wire :w3_to_w0_bank_dout_wy1_bc, width: 33
  wire :w3_to_w0_bank_dout_wy2_bc, width: 33
  wire :w3_to_w0_bank_dout_wy3_bc, width: 33
  wire :w7_to_w4_bank_wr_waysel0_ac_l, width: 4
  wire :w7_to_w4_bank_wr_waysel1_ac_l, width: 4
  wire :w7_to_w4_bank_dout_wy0_bc, width: 33
  wire :w7_to_w4_bank_dout_wy1_bc, width: 33
  wire :w7_to_w4_bank_dout_wy2_bc, width: 33
  wire :w7_to_w4_bank_dout_wy3_bc, width: 33

  instance :w3_to_w0_bank, N2IcdBank
  port :adr_ac_h => [:w3_to_w0_bank, :adr_ac_h]
  port :adr_ac_l => [:w3_to_w0_bank, :adr_ac_l]
  port :rd_en_a_l => [:w3_to_w0_bank, :rd_en_a_l]
  port :quaden_f_l => [:w3_to_w0_bank, :quaden_f_l]
  port :wr_word_en_ac_l => [:w3_to_w0_bank, :wr_word_en_ac_l]
  port :w3_to_w0_bank_wr_waysel0_ac_l => [:w3_to_w0_bank, :wr_waysel0_ac_l]
  port :w3_to_w0_bank_wr_waysel1_ac_l => [:w3_to_w0_bank, :wr_waysel1_ac_l]
  port :din0_a => [:w3_to_w0_bank, :din0_a]
  port :din1_a => [:w3_to_w0_bank, :din1_a]
  port :rd_worden_ac_l => [:w3_to_w0_bank, :rd_worden_ac_l]
  port :l1clk => [:w3_to_w0_bank, :l1clk]
  port :vnw_ary => [:w3_to_w0_bank, :vnw_ary]
  port :reg_d_lft_top => [:w3_to_w0_bank, :reg_d_lft]
  port :reg_d_rgt_top => [:w3_to_w0_bank, :reg_d_rgt]
  port :reg_en_lft_top => [:w3_to_w0_bank, :reg_en_lft]
  port :reg_en_rgt_top => [:w3_to_w0_bank, :reg_en_rgt]
  port [:w3_to_w0_bank, :dout_wy0_bc] => :w3_to_w0_bank_dout_wy0_bc
  port [:w3_to_w0_bank, :dout_wy1_bc] => :w3_to_w0_bank_dout_wy1_bc
  port [:w3_to_w0_bank, :dout_wy2_bc] => :w3_to_w0_bank_dout_wy2_bc
  port [:w3_to_w0_bank, :dout_wy3_bc] => :w3_to_w0_bank_dout_wy3_bc

  instance :w7_to_w4_bank, N2IcdBank
  port :adr_ac_h => [:w7_to_w4_bank, :adr_ac_h]
  port :adr_ac_l => [:w7_to_w4_bank, :adr_ac_l]
  port :rd_en_a_l => [:w7_to_w4_bank, :rd_en_a_l]
  port :quaden_f_l => [:w7_to_w4_bank, :quaden_f_l]
  port :wr_word_en_ac_l => [:w7_to_w4_bank, :wr_word_en_ac_l]
  port :w7_to_w4_bank_wr_waysel0_ac_l => [:w7_to_w4_bank, :wr_waysel0_ac_l]
  port :w7_to_w4_bank_wr_waysel1_ac_l => [:w7_to_w4_bank, :wr_waysel1_ac_l]
  port :din0_a => [:w7_to_w4_bank, :din0_a]
  port :din1_a => [:w7_to_w4_bank, :din1_a]
  port :rd_worden_ac_l => [:w7_to_w4_bank, :rd_worden_ac_l]
  port :l1clk => [:w7_to_w4_bank, :l1clk]
  port :vnw_ary => [:w7_to_w4_bank, :vnw_ary]
  port :reg_d_lft_bot => [:w7_to_w4_bank, :reg_d_lft]
  port :reg_d_rgt_bot => [:w7_to_w4_bank, :reg_d_rgt]
  port :reg_en_lft_bot => [:w7_to_w4_bank, :reg_en_lft]
  port :reg_en_rgt_bot => [:w7_to_w4_bank, :reg_en_rgt]
  port [:w7_to_w4_bank, :dout_wy0_bc] => :w7_to_w4_bank_dout_wy0_bc
  port [:w7_to_w4_bank, :dout_wy1_bc] => :w7_to_w4_bank_dout_wy1_bc
  port [:w7_to_w4_bank, :dout_wy2_bc] => :w7_to_w4_bank_dout_wy2_bc
  port [:w7_to_w4_bank, :dout_wy3_bc] => :w7_to_w4_bank_dout_wy3_bc

  behavior do
    red_write <= (red_wen_ff.replicate(4) & rid_sel)
    reg_d_lft_top_in <= mux(red_arst_ff, lit(0, width: 5), mux(red_write[2], red_d_ff, reg_d_lft_top))
    reg_en_lft_top_in <= mux(red_arst_ff, lit(0, width: 2), mux(red_write[2], red_en_ff, reg_en_lft_top))
    reg_d_rgt_top_in <= mux(red_arst_ff, lit(0, width: 5), mux(red_write[3], red_d_ff, reg_d_rgt_top))
    reg_en_rgt_top_in <= mux(red_arst_ff, lit(0, width: 2), mux(red_write[3], red_en_ff, reg_en_rgt_top))
    reg_d_lft_bot_in <= mux(red_arst_ff, lit(0, width: 5), mux(red_write[0], red_d_ff, reg_d_lft_bot))
    reg_en_lft_bot_in <= mux(red_arst_ff, lit(0, width: 2), mux(red_write[0], red_en_ff, reg_en_lft_bot))
    reg_d_rgt_bot_in <= mux(red_arst_ff, lit(0, width: 5), mux(red_write[1], red_d_ff, reg_d_rgt_bot))
    reg_en_rgt_bot_in <= mux(red_arst_ff, lit(0, width: 2), mux(red_write[1], red_en_ff, reg_en_rgt_bot))
    reg_d_lft_top <= mux((~l1clk_fuse), reg_d_lft_top_in, reg_d_lft_top)
    reg_en_lft_top <= mux((~l1clk_fuse), reg_en_lft_top_in, reg_en_lft_top)
    reg_d_rgt_top <= mux((~l1clk_fuse), reg_d_rgt_top_in, reg_d_rgt_top)
    reg_en_rgt_top <= mux((~l1clk_fuse), reg_en_rgt_top_in, reg_en_rgt_top)
    reg_d_lft_bot <= mux((~l1clk_fuse), reg_d_lft_bot_in, reg_d_lft_bot)
    reg_en_lft_bot <= mux((~l1clk_fuse), reg_en_lft_bot_in, reg_en_lft_bot)
    reg_d_rgt_bot <= mux((~l1clk_fuse), reg_d_rgt_bot_in, reg_d_rgt_bot)
    reg_en_rgt_bot <= mux((~l1clk_fuse), reg_en_rgt_bot_in, reg_en_rgt_bot)
    w3_to_w0_bank_wr_waysel0_ac_l <= wr_waysel0_ac_l[3..0]
    w3_to_w0_bank_wr_waysel1_ac_l <= wr_waysel1_ac_l[3..0]
    dout_wy0_bc <= w3_to_w0_bank_dout_wy0_bc
    dout_wy1_bc <= w3_to_w0_bank_dout_wy1_bc
    dout_wy2_bc <= w3_to_w0_bank_dout_wy2_bc
    dout_wy3_bc <= w3_to_w0_bank_dout_wy3_bc
    w7_to_w4_bank_wr_waysel0_ac_l <= wr_waysel0_ac_l[7..4]
    w7_to_w4_bank_wr_waysel1_ac_l <= wr_waysel1_ac_l[7..4]
    dout_wy4_bc <= w7_to_w4_bank_dout_wy0_bc
    dout_wy5_bc <= w7_to_w4_bank_dout_wy1_bc
    dout_wy6_bc <= w7_to_w4_bank_dout_wy2_bc
    dout_wy7_bc <= w7_to_w4_bank_dout_wy3_bc
  end
end
