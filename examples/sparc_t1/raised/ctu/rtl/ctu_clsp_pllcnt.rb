# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_pllcnt.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_pllcnt.v:28 (fixed configuration)
class CtuClspPllcnt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_pllcnt"
  end

  input :physical_accelerate
  output :pll_locked_jl
  output :pll_reset_ref_l
  output :pll_reset_ref_dly1_l
  input :pll_raw_clk_out
  input :io_pwron_rst_l
  input :testmode_l
  input :wrm_rst_ref
  input :wrm_rst_fc_ref
  input :tst_rst_ref
  input :bypclksel

  wire :wrm_rst_ref_dly2_l
  wire :wrm_rst_ref_fc_dly1
  wire :wrm_rst_ref_fc_dly2_l
  wire :tst_rst_ref_dly1
  wire :tst_rst_ref_dly2_l
  wire :tst_rst_ld
  wire :wrm_rst_ld
  wire :wrm_rst_fc_ld
  wire :por_rst_ld
  wire :relock
  wire :pll_lck_cnt_init_nxt, width: 15
  wire :pll_lck_cnt_init, width: 15
  wire :pll_lck_cnt_ld_nxt
  wire :pll_lck_cnt_ld_1sht
  wire :pwron_rst_l_d1
  wire :pwron_rst_l_d2
  wire :por_rst_1sht
  wire :pll_locked_ref
  wire :fc_dcnt_dn
  wire :fc_dcnt_ld
  wire :fc_dcnt_ld_nxt
  wire :fc_dcnt_en
  wire :fc_dcnt_nxt, width: 3
  wire :fc_dcnt, width: 3
  wire :pll_rst_cnt_dn
  wire :pll_rst_cnt_nxt, width: 7
  wire :pll_rst_cnt, width: 7
  wire :pll_rst_cnt_en
  wire :pll_lck_cnt_dn
  wire :pll_lck_cnt_nxt, width: 15
  wire :pll_lck_cnt, width: 15
  wire :pll_lck_cnt_en
  wire :pll_reset_ref_dly1_pre_l
  wire :bypclksel_sync
  wire :pll_reset_short_l
  wire :pll_reset_short_l_nxt
  wire :pll_reset_dly1_l_nxt
  wire :pll_reset_dly1_l
  wire :pll_reset_dly2_l
  wire :pll_reset_ref_l_nxt
  wire :pll_reset_ref_dly1_l_nxt
  wire :rstsm, width: 5
  wire :nxt_rstsm, width: 5
  wire :wrm_rst_ref_dly1
  wire :u_wrm_rst_dly2_l_din
  wire :u_wrm_rst_fc_dly2_l_din
  wire :u_tst_rst_dly2_l_din
  wire :u_rstsm_4_1_din, width: 4
  wire :u_rstsm_4_1_q, width: 4
  wire :u_rstsm_0_din
  wire :u_rstsm_0_q

  instance :u_bypclksel, CtuSynchronizer177
  port [:u_bypclksel, :syncdata] => :bypclksel_sync
  port :pll_raw_clk_out => [:u_bypclksel, :clk]
  port :bypclksel => [:u_bypclksel, :presyncdata]

  instance :u_pwron_rst_l, CtuSynchronizer177
  port [:u_pwron_rst_l, :syncdata] => :pwron_rst_l_d1
  port :pll_raw_clk_out => [:u_pwron_rst_l, :clk]
  port :io_pwron_rst_l => [:u_pwron_rst_l, :presyncdata]

  instance :u_pll_locked_jl, CtuSynchRefJl
  port [:u_pll_locked_jl, :syncdata] => :pll_locked_jl
  port :pll_raw_clk_out => [:u_pll_locked_jl, :pll_raw_clk_out]
  port :pll_locked_ref => [:u_pll_locked_jl, :presyncdata]

  instance :u_wrm_rst_dly1_l, DffNs, SIZE: 1
  port :wrm_rst_ref => [:u_wrm_rst_dly1_l, :din]
  port :pll_raw_clk_out => [:u_wrm_rst_dly1_l, :clk]
  port [:u_wrm_rst_dly1_l, :q] => :wrm_rst_ref_dly1

  instance :u_wrm_rst_dly2_l, DffNs, SIZE: 1
  port :u_wrm_rst_dly2_l_din => [:u_wrm_rst_dly2_l, :din]
  port :pll_raw_clk_out => [:u_wrm_rst_dly2_l, :clk]
  port [:u_wrm_rst_dly2_l, :q] => :wrm_rst_ref_dly2_l

  instance :u_wrm_rst_fc_dly, DffNs, SIZE: 1
  port :wrm_rst_fc_ref => [:u_wrm_rst_fc_dly, :din]
  port :pll_raw_clk_out => [:u_wrm_rst_fc_dly, :clk]
  port [:u_wrm_rst_fc_dly, :q] => :wrm_rst_ref_fc_dly1

  instance :u_wrm_rst_fc_dly2_l, DffNs, SIZE: 1
  port :u_wrm_rst_fc_dly2_l_din => [:u_wrm_rst_fc_dly2_l, :din]
  port :pll_raw_clk_out => [:u_wrm_rst_fc_dly2_l, :clk]
  port [:u_wrm_rst_fc_dly2_l, :q] => :wrm_rst_ref_fc_dly2_l

  instance :u_tst_rst_dly1, DffNs, SIZE: 1
  port :tst_rst_ref => [:u_tst_rst_dly1, :din]
  port :pll_raw_clk_out => [:u_tst_rst_dly1, :clk]
  port [:u_tst_rst_dly1, :q] => :tst_rst_ref_dly1

  instance :u_tst_rst_dly2_l, DffNs, SIZE: 1
  port :u_tst_rst_dly2_l_din => [:u_tst_rst_dly2_l, :din]
  port :pll_raw_clk_out => [:u_tst_rst_dly2_l, :clk]
  port [:u_tst_rst_dly2_l, :q] => :tst_rst_ref_dly2_l

  instance :u_pll_lck_cnt_init, DffrlAsyncNs198, SIZE: 15
  port :pll_lck_cnt_init_nxt => [:u_pll_lck_cnt_init, :din]
  port :pll_raw_clk_out => [:u_pll_lck_cnt_init, :clk]
  port :io_pwron_rst_l => [:u_pll_lck_cnt_init, :rst_l]
  port [:u_pll_lck_cnt_init, :q] => :pll_lck_cnt_init

  instance :u_pll_lck_cnt_ld, DffNs, SIZE: 1
  port :pll_lck_cnt_ld_nxt => [:u_pll_lck_cnt_ld, :din]
  port :pll_raw_clk_out => [:u_pll_lck_cnt_ld, :clk]
  port [:u_pll_lck_cnt_ld, :q] => :pll_lck_cnt_ld_1sht

  instance :u_por_rst_ff_d, DffNs, SIZE: 1
  port :pwron_rst_l_d1 => [:u_por_rst_ff_d, :din]
  port :pll_raw_clk_out => [:u_por_rst_ff_d, :clk]
  port [:u_por_rst_ff_d, :q] => :pwron_rst_l_d2

  instance :u_pll_rst_cnt, DffrlAsyncNs36, SIZE: 7
  port :pll_rst_cnt_nxt => [:u_pll_rst_cnt, :din]
  port :pll_raw_clk_out => [:u_pll_rst_cnt, :clk]
  port :io_pwron_rst_l => [:u_pll_rst_cnt, :rst_l]
  port [:u_pll_rst_cnt, :q] => :pll_rst_cnt

  instance :u_pll_lck_cnt, DffrlAsyncNs198, SIZE: 15
  port :pll_lck_cnt_nxt => [:u_pll_lck_cnt, :din]
  port :pll_raw_clk_out => [:u_pll_lck_cnt, :clk]
  port :io_pwron_rst_l => [:u_pll_lck_cnt, :rst_l]
  port [:u_pll_lck_cnt, :q] => :pll_lck_cnt

  instance :u_fc_dcnt, DffrlAsyncNs8, SIZE: 3
  port :fc_dcnt_nxt => [:u_fc_dcnt, :din]
  port :pll_raw_clk_out => [:u_fc_dcnt, :clk]
  port :io_pwron_rst_l => [:u_fc_dcnt, :rst_l]
  port [:u_fc_dcnt, :q] => :fc_dcnt

  instance :u_rstsm_4_1, DffrlAsyncNs182, SIZE: 4
  port :u_rstsm_4_1_din => [:u_rstsm_4_1, :din]
  port :pll_raw_clk_out => [:u_rstsm_4_1, :clk]
  port :io_pwron_rst_l => [:u_rstsm_4_1, :rst_l]
  port [:u_rstsm_4_1, :q] => :u_rstsm_4_1_q

  instance :u_rstsm_0, DffslAsyncNs169, SIZE: 1
  port :u_rstsm_0_din => [:u_rstsm_0, :din]
  port :pll_raw_clk_out => [:u_rstsm_0, :clk]
  port :io_pwron_rst_l => [:u_rstsm_0, :set_l]
  port [:u_rstsm_0, :q] => :u_rstsm_0_q

  instance :u_fc_dcnt_ld, DffrlAsyncNs, SIZE: 1
  port :fc_dcnt_ld_nxt => [:u_fc_dcnt_ld, :din]
  port :pll_raw_clk_out => [:u_fc_dcnt_ld, :clk]
  port :io_pwron_rst_l => [:u_fc_dcnt_ld, :rst_l]
  port [:u_fc_dcnt_ld, :q] => :fc_dcnt_ld

  instance :u_pll_reset_dly1_l, DffslAsyncNs169, SIZE: 1
  port :pll_reset_dly1_l_nxt => [:u_pll_reset_dly1_l, :din]
  port :pll_raw_clk_out => [:u_pll_reset_dly1_l, :clk]
  port :io_pwron_rst_l => [:u_pll_reset_dly1_l, :set_l]
  port [:u_pll_reset_dly1_l, :q] => :pll_reset_dly1_l

  instance :u_pll_reset_dly2_l, DffslAsyncNs169, SIZE: 1
  port :pll_reset_dly1_l => [:u_pll_reset_dly2_l, :din]
  port :pll_raw_clk_out => [:u_pll_reset_dly2_l, :clk]
  port :io_pwron_rst_l => [:u_pll_reset_dly2_l, :set_l]
  port [:u_pll_reset_dly2_l, :q] => :pll_reset_dly2_l

  instance :u_pll_reset_short, DffslAsyncNs169, SIZE: 1
  port :pll_reset_short_l_nxt => [:u_pll_reset_short, :din]
  port :pll_raw_clk_out => [:u_pll_reset_short, :clk]
  port :io_pwron_rst_l => [:u_pll_reset_short, :set_l]
  port [:u_pll_reset_short, :q] => :pll_reset_short_l

  instance :u_pll_reset_ref_l, DffslAsyncNs169, SIZE: 1
  port :pll_reset_ref_l_nxt => [:u_pll_reset_ref_l, :din]
  port :pll_raw_clk_out => [:u_pll_reset_ref_l, :clk]
  port :io_pwron_rst_l => [:u_pll_reset_ref_l, :set_l]
  port [:u_pll_reset_ref_l, :q] => :pll_reset_ref_l

  instance :u_pll_reset_ref_dly1_l, DffslAsyncNs169, SIZE: 1
  port :pll_reset_ref_dly1_l_nxt => [:u_pll_reset_ref_dly1_l, :din]
  port :pll_raw_clk_out => [:u_pll_reset_ref_dly1_l, :clk]
  port :io_pwron_rst_l => [:u_pll_reset_ref_dly1_l, :set_l]
  port [:u_pll_reset_ref_dly1_l, :q] => :pll_reset_ref_dly1_pre_l

  behavior do
    wrm_rst_ld <= (wrm_rst_ref_dly1 & wrm_rst_ref_dly2_l)
    wrm_rst_fc_ld <= (wrm_rst_ref_fc_dly1 & wrm_rst_ref_fc_dly2_l)
    tst_rst_ld <= (tst_rst_ref_dly1 & tst_rst_ref_dly2_l)
    por_rst_ld <= (~pll_reset_ref_l)
    _pll_lck_cnt_init_nxt_1 = mux((lit(1, width: 1) == tst_rst_ld), lit(0x100, width: 15), mux((lit(1, width: 1) == (por_rst_ld & bypclksel_sync)), lit(16, width: 15), pll_lck_cnt_init))
    pll_lck_cnt_init_nxt <= mux((lit(1, width: 1) == ((por_rst_ld & (~bypclksel_sync)) | wrm_rst_fc_ld)), lit(0x7b00, width: 15), mux((lit(1, width: 1) == wrm_rst_ld), lit(0x7d0, width: 15), _pll_lck_cnt_init_nxt_1))
    pll_lck_cnt_ld_nxt <= (((tst_rst_ld | wrm_rst_ld) | por_rst_ld) | wrm_rst_ld)
    relock <= ((tst_rst_ld | wrm_rst_ld) | wrm_rst_fc_ld)
    por_rst_1sht <= (pwron_rst_l_d1 & (~pwron_rst_l_d2))
    pll_rst_cnt_dn <= (pll_rst_cnt == lit(127, width: 7))
    _pll_rst_cnt_nxt_2 = mux(pll_reset_ref_l, lit(0, width: 7), mux(pll_rst_cnt_en, (pll_rst_cnt + lit(1, width: 7)).resize(7), pll_rst_cnt))
    pll_rst_cnt_nxt <= mux((physical_accelerate & (pll_rst_cnt == lit(2, width: 7))), lit(96, width: 7), _pll_rst_cnt_nxt_2)
    pll_lck_cnt_dn <= ((~reduce_or(pll_lck_cnt[14..1])) & pll_lck_cnt[0])
    _pll_lck_cnt_nxt_3 = (((pll_lck_cnt == lit(0x7b00, width: 15)) | (pll_lck_cnt == lit(0x7d0, width: 15))) | (pll_lck_cnt == lit(0x100, width: 15)))
    _pll_lck_cnt_nxt_4 = mux(pll_lck_cnt_ld_1sht, pll_lck_cnt_init, mux(pll_lck_cnt_en, (pll_lck_cnt - lit(1, width: 15)), pll_lck_cnt))
    pll_lck_cnt_nxt <= mux((physical_accelerate & _pll_lck_cnt_nxt_3), lit(89, width: 15), _pll_lck_cnt_nxt_4)
    fc_dcnt_dn <= (fc_dcnt == lit(2, width: 3))
    fc_dcnt_nxt <= mux(fc_dcnt_ld, lit(0, width: 3), mux(fc_dcnt_en, (fc_dcnt + lit(1, width: 3)).resize(3), fc_dcnt))
    _nxt_rstsm_5 = mux((lit(1, width: 1) == u_rstsm_4_1_q[3]), mux(fc_dcnt_dn, lit(2, width: 5), lit(16, width: 5)), lit(0, width: 5))
    _nxt_rstsm_6 = mux((lit(1, width: 1) == u_rstsm_4_1_q[2]), mux(relock, mux(wrm_rst_fc_ref, lit(16, width: 5), lit(4, width: 5)), lit(8, width: 5)), _nxt_rstsm_5)
    _nxt_rstsm_7 = mux((lit(1, width: 1) == u_rstsm_4_1_q[1]), mux(pll_lck_cnt_dn, lit(8, width: 5), lit(4, width: 5)), _nxt_rstsm_6)
    _nxt_rstsm_8 = mux((lit(1, width: 1) == u_rstsm_4_1_q[0]), mux(pll_rst_cnt_dn, lit(4, width: 5), lit(2, width: 5)), _nxt_rstsm_7)
    nxt_rstsm <= mux((lit(1, width: 1) == u_rstsm_0_q), mux(por_rst_1sht, lit(2, width: 5), lit(1, width: 5)), _nxt_rstsm_8)
    pll_rst_cnt_en <= u_rstsm_4_1_q[0]
    pll_lck_cnt_en <= u_rstsm_4_1_q[1]
    fc_dcnt_en <= u_rstsm_4_1_q[3]
    fc_dcnt_ld_nxt <= (nxt_rstsm[4] & u_rstsm_4_1_q[2])
    pll_reset_dly1_l_nxt <= (~nxt_rstsm[1])
    pll_reset_short_l_nxt <= ((((nxt_rstsm[0] | nxt_rstsm[2]) | nxt_rstsm[3]) | nxt_rstsm[4]) | u_rstsm_4_1_q[2])
    pll_reset_ref_l_nxt <= (pll_reset_short_l | pll_reset_dly2_l)
    pll_reset_ref_dly1_l_nxt <= (pll_reset_short_l & pll_reset_dly2_l)
    pll_reset_ref_dly1_l <= mux(testmode_l, pll_reset_ref_dly1_pre_l, lit(1, width: 1))
    pll_locked_ref <= u_rstsm_4_1_q[2]
    u_wrm_rst_dly2_l_din <= (~wrm_rst_ref_dly1)
    u_wrm_rst_fc_dly2_l_din <= (~wrm_rst_ref_fc_dly1)
    u_tst_rst_dly2_l_din <= (~tst_rst_ref_dly1)
    u_rstsm_4_1_din <= nxt_rstsm[4..1]
    u_rstsm_0_din <= nxt_rstsm[0]
    rstsm <= cat(u_rstsm_4_1_q, u_rstsm_0_q)
  end
end
