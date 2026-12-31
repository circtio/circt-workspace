# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_pic_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_pic_ctl.v:35 (fixed configuration)
class LsuPicCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_pic_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :lmc_pcx_rq_vld
  input :lmc_asi_rq_vld
  input :lmc_ld_rq_p3
  input :lmc_ld_no_req_p4
  input :tlb_cache_hit_b
  input :dcc_early_ld_b
  input :sbc_asi_rq_p3
  input :sbc_pcx_rq_p3
  input :sbc_st_atomic_p2
  input :sbc_st_rq_p2
  input :sbc_pic_kill_store_p4_
  input :sbc_indet_block_p3
  input :sbs_stb_full, width: 8
  input :asc_pid_ack
  input :dcc_asi_rtn_vld, width: 8
  input :lsu_ring_ctl
  input :lsu_misc_pmen
  output :pic_ld_pcx_sel_p4
  output :pic_st_pcx_sel_p3
  output :pic_st_pcx_sel_p4
  output :pic_st_asi_sel_p3
  output :pic_st_asi_p4
  output :pic_ld_asi_p4
  output :pic_st_sel_p3
  output :pic_asi_sel_p4
  output :pic_asi_req
  output :pic_casa_squash_req
  output :pic_early_ld_b_sel_p3
  output :pic_no_load_p3
  output :pic_asi_busy
  input :l15_lsu_grant
  output :lsu_l15_valid
  output :lsu_l15_lock
  output :lsu_asi_clken

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :stb_full_in
  wire :dff_stb_full_scanin
  wire :dff_stb_full_scanout
  wire :stb_full
  wire :favor_count_inc, width: 2
  wire :favor_count, width: 2
  wire :inc_count
  wire :st_rq_p3
  wire :no_ldst_p3
  wire :asi_busy
  wire :cancel_store_req_p3
  wire :ld_pcx_sel_p3
  wire :ld_asi_sel_p3
  wire :clear_count
  wire :favor_count_in, width: 2
  wire :dff_st_favor_scanin
  wire :dff_st_favor_scanout
  wire :st_favor_p2
  wire :st_block_ld_p2
  wire :st_favor_p3
  wire :st_block_ld_p3
  wire :cancel_store_req_p2
  wire :unqual_no_load_p2
  wire :pcx_atm_p3
  wire :block_casa_p3
  wire :dff_pic_p2_scanin
  wire :dff_pic_p2_scanout
  wire :st_atomic_p3
  wire :unqual_no_load_p3
  wire :early_ld_miss_b
  wire :pipe_load_req
  wire :fifo_empty
  wire :fifo_full
  wire :pcx_atm_p4
  wire :block_casa_p4
  wire :ld_sel_p3
  wire :st_sel_p3
  wire :early_ld_b_sel_p3
  wire :st_pcx_sel_p3
  wire :st_asi_sel_p3
  wire :any_pcx_sel_p3
  wire :dff_pcx_p4_scanin
  wire :dff_pcx_p4_scanout
  wire :ld_pcx_sel_p4
  wire :st_pcx_sel_p4
  wire :early_ld_b_sel_pa
  wire :cas2_select_p4
  wire :cas2_select_p3
  wire :dff_cas_select_scanin
  wire :dff_cas_select_scanout
  wire :last_early_inv
  wire :fifo_count_next, width: 2
  wire :fifo_count, width: 2
  wire :dff_fifo_count_scanin
  wire :dff_fifo_count_scanout
  wire :dff_asi_ack_scanin
  wire :dff_asi_ack_scanout
  wire :asi_ack
  wire :dff_asi_sel_pa_scanin
  wire :dff_asi_sel_pa_scanout
  wire :asi_req_ax
  wire :kill_asi_st_p5
  wire :asi_req_ax_next
  wire :kill_asi_st_p4
  wire :dff_asi_req_scanin
  wire :dff_asi_req_scanout
  wire :kill_store_p5_
  wire :kill_store_p5__unused
  wire :asi_dec, width: 2
  wire :asi_count_dec, width: 5
  wire :asi_count, width: 5
  wire :asi_count_in, width: 5
  wire :asi_clken_next
  wire :dff_asi_pm_scanin
  wire :dff_asi_pm_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :dff_st_favor_din, width: 4
  wire :dff_st_favor_dout, width: 4
  wire :dff_pic_p2_din, width: 4
  wire :dff_pic_p2_dout, width: 4
  wire :dff_pcx_p4_din, width: 5
  wire :dff_pcx_p4_dout, width: 5
  wire :dff_fifo_count_dout, width: 2
  wire :dff_asi_sel_pa_din, width: 2
  wire :dff_asi_sel_pa_dout, width: 2
  wire :dff_asi_req_din, width: 3
  wire :dff_asi_req_dout, width: 3
  wire :dff_asi_pm_din, width: 6
  wire :dff_asi_pm_dout, width: 6
  wire :fifo_count_next_0_0
  wire :fifo_count_next_1_1

  instance :clkgen, LsuPicCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :dff_stb_full, LsuPicCtlMsffCtlMacroWidth1
  port :stb_full_in => [:dff_stb_full, :din]
  port :l1clk => [:dff_stb_full, :l1clk]
  port :dff_stb_full_scanin => [:dff_stb_full, :scan_in]
  port :siclk => [:dff_stb_full, :siclk]
  port :soclk => [:dff_stb_full, :soclk]
  port [:dff_stb_full, :dout] => :stb_full
  port [:dff_stb_full, :scan_out] => :dff_stb_full_scanout

  instance :dff_st_favor, LsuPicCtlMsffCtlMacroWidth4
  port :dff_st_favor_din => [:dff_st_favor, :din]
  port :l1clk => [:dff_st_favor, :l1clk]
  port :dff_st_favor_scanin => [:dff_st_favor, :scan_in]
  port :siclk => [:dff_st_favor, :siclk]
  port :soclk => [:dff_st_favor, :soclk]
  port [:dff_st_favor, :dout] => :dff_st_favor_dout
  port [:dff_st_favor, :scan_out] => :dff_st_favor_scanout

  instance :dff_pic_p2, LsuPicCtlMsffCtlMacroWidth4
  port :dff_pic_p2_din => [:dff_pic_p2, :din]
  port :l1clk => [:dff_pic_p2, :l1clk]
  port :dff_pic_p2_scanin => [:dff_pic_p2, :scan_in]
  port :siclk => [:dff_pic_p2, :siclk]
  port :soclk => [:dff_pic_p2, :soclk]
  port [:dff_pic_p2, :dout] => :dff_pic_p2_dout
  port [:dff_pic_p2, :scan_out] => :dff_pic_p2_scanout

  instance :dff_pcx_p4, LsuPicCtlMsffCtlMacroWidth5
  port :dff_pcx_p4_din => [:dff_pcx_p4, :din]
  port :l1clk => [:dff_pcx_p4, :l1clk]
  port :dff_pcx_p4_scanin => [:dff_pcx_p4, :scan_in]
  port :siclk => [:dff_pcx_p4, :siclk]
  port :soclk => [:dff_pcx_p4, :soclk]
  port [:dff_pcx_p4, :dout] => :dff_pcx_p4_dout
  port [:dff_pcx_p4, :scan_out] => :dff_pcx_p4_scanout

  instance :dff_cas_select, LsuPicCtlMsffCtlMacroWidth1
  port :cas2_select_p3 => [:dff_cas_select, :din]
  port :l1clk => [:dff_cas_select, :l1clk]
  port :dff_cas_select_scanin => [:dff_cas_select, :scan_in]
  port :siclk => [:dff_cas_select, :siclk]
  port :soclk => [:dff_cas_select, :soclk]
  port [:dff_cas_select, :dout] => :cas2_select_p4
  port [:dff_cas_select, :scan_out] => :dff_cas_select_scanout

  instance :dff_fifo_count, LsuPicCtlMsffCtlMacroWidth2
  port :fifo_count_next => [:dff_fifo_count, :din]
  port :l1clk => [:dff_fifo_count, :l1clk]
  port :dff_fifo_count_scanin => [:dff_fifo_count, :scan_in]
  port :siclk => [:dff_fifo_count, :siclk]
  port :soclk => [:dff_fifo_count, :soclk]
  port [:dff_fifo_count, :dout] => :dff_fifo_count_dout
  port [:dff_fifo_count, :scan_out] => :dff_fifo_count_scanout

  instance :dff_asi_ack, LsuPicCtlMsffCtlMacroWidth1
  port :asc_pid_ack => [:dff_asi_ack, :din]
  port :l1clk => [:dff_asi_ack, :l1clk]
  port :dff_asi_ack_scanin => [:dff_asi_ack, :scan_in]
  port :siclk => [:dff_asi_ack, :siclk]
  port :soclk => [:dff_asi_ack, :soclk]
  port [:dff_asi_ack, :dout] => :asi_ack
  port [:dff_asi_ack, :scan_out] => :dff_asi_ack_scanout

  instance :dff_asi_sel_pa, LsuPicCtlMsffCtlMacroWidth2
  port :dff_asi_sel_pa_din => [:dff_asi_sel_pa, :din]
  port :l1clk => [:dff_asi_sel_pa, :l1clk]
  port :dff_asi_sel_pa_scanin => [:dff_asi_sel_pa, :scan_in]
  port :siclk => [:dff_asi_sel_pa, :siclk]
  port :soclk => [:dff_asi_sel_pa, :soclk]
  port [:dff_asi_sel_pa, :dout] => :dff_asi_sel_pa_dout
  port [:dff_asi_sel_pa, :scan_out] => :dff_asi_sel_pa_scanout

  instance :dff_asi_req, LsuPicCtlMsffCtlMacroWidth3
  port :dff_asi_req_din => [:dff_asi_req, :din]
  port :l1clk => [:dff_asi_req, :l1clk]
  port :dff_asi_req_scanin => [:dff_asi_req, :scan_in]
  port :siclk => [:dff_asi_req, :siclk]
  port :soclk => [:dff_asi_req, :soclk]
  port [:dff_asi_req, :dout] => :dff_asi_req_dout
  port [:dff_asi_req, :scan_out] => :dff_asi_req_scanout

  instance :dff_asi_pm, LsuPicCtlMsffCtlMacroWidth6
  port :dff_asi_pm_din => [:dff_asi_pm, :din]
  port :l1clk => [:dff_asi_pm, :l1clk]
  port :dff_asi_pm_scanin => [:dff_asi_pm, :scan_in]
  port :siclk => [:dff_asi_pm, :siclk]
  port :soclk => [:dff_asi_pm, :soclk]
  port [:dff_asi_pm, :dout] => :dff_asi_pm_dout
  port [:dff_asi_pm, :scan_out] => :dff_asi_pm_scanout

  instance :spares, LsuPicCtlSpareCtlMacroNum1
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    se <= tcu_scan_en
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    stb_full_in <= reduce_or(sbs_stb_full)
    favor_count_inc <= (favor_count + lit(1, width: 2)).resize(2)
    _inc_count_1 = (((st_rq_p3 & (~pic_st_sel_p3)) & (~no_ldst_p3)) & (~((sbc_asi_rq_p3 & asi_busy) & (pic_st_asi_p4 | lmc_asi_rq_vld))))
    inc_count <= (_inc_count_1 | (cancel_store_req_p3 & (ld_pcx_sel_p3 | ld_asi_sel_p3)))
    clear_count <= (st_rq_p3 & pic_st_sel_p3)
    favor_count_in <= ((~clear_count).replicate(2) & mux(inc_count, favor_count_inc, favor_count))
    st_favor_p2 <= (((reduce_and(favor_count) | (favor_count[0] & (stb_full | sbc_st_atomic_p2))) & inc_count) | (st_favor_p3 & (~pic_st_sel_p3)))
    st_block_ld_p2 <= (((st_favor_p3 & st_rq_p3) & (~pic_st_sel_p3)) | (st_block_ld_p3 & (~pic_st_sel_p3)))
    cancel_store_req_p2 <= ((st_rq_p3 & (~pic_st_sel_p3)) & (~cancel_store_req_p3))
    unqual_no_load_p2 <= (((((st_favor_p2 & sbc_st_rq_p2) & (~cancel_store_req_p2)) | st_block_ld_p2) | pcx_atm_p3) | block_casa_p3)
    early_ld_miss_b <= (dcc_early_ld_b & (~tlb_cache_hit_b))
    pipe_load_req <= (early_ld_miss_b & (~lmc_ld_rq_p3))
    block_casa_p3 <= ((st_atomic_p3 & (~cancel_store_req_p3)) & (~fifo_empty))
    pic_no_load_p3 <= (((unqual_no_load_p3 | fifo_full) | block_casa_p3) | sbc_indet_block_p3)
    no_ldst_p3 <= (((pcx_atm_p4 | fifo_full) | block_casa_p4) | sbc_indet_block_p3)
    ld_sel_p3 <= ((lmc_ld_rq_p3 | early_ld_miss_b) & (~pic_no_load_p3))
    _st_sel_p3_2 = (((st_rq_p3 & (st_favor_p3 | (~(lmc_ld_rq_p3 | early_ld_miss_b)))) & (~block_casa_p3)) & (~no_ldst_p3))
    st_sel_p3 <= (_st_sel_p3_2 & (~cancel_store_req_p3))
    early_ld_b_sel_p3 <= ((ld_sel_p3 & (~lmc_ld_rq_p3)) & early_ld_miss_b)
    ld_pcx_sel_p3 <= (ld_sel_p3 & (lmc_pcx_rq_vld | pipe_load_req))
    st_pcx_sel_p3 <= (st_sel_p3 & sbc_pcx_rq_p3)
    ld_asi_sel_p3 <= ((ld_sel_p3 & lmc_asi_rq_vld) & (~asi_busy))
    st_asi_sel_p3 <= ((st_sel_p3 & sbc_asi_rq_p3) & (~asi_busy))
    pic_st_asi_sel_p3 <= st_asi_sel_p3
    pic_st_sel_p3 <= (st_pcx_sel_p3 | st_asi_sel_p3)
    pic_st_pcx_sel_p3 <= st_pcx_sel_p3
    pic_early_ld_b_sel_p3 <= early_ld_b_sel_p3
    any_pcx_sel_p3 <= ((ld_pcx_sel_p3 | st_pcx_sel_p3) | pcx_atm_p4)
    pcx_atm_p3 <= (st_pcx_sel_p3 & st_atomic_p3)
    pic_ld_pcx_sel_p4 <= (ld_pcx_sel_p4 | cas2_select_p4)
    pic_st_pcx_sel_p4 <= st_pcx_sel_p4
    lsu_l15_valid <= (((ld_pcx_sel_p4 & (~lmc_ld_no_req_p4)) | cas2_select_p4) | pic_st_pcx_sel_p4)
    pic_casa_squash_req <= pcx_atm_p4
    lsu_l15_lock <= pcx_atm_p4
    cas2_select_p3 <= pcx_atm_p4
    last_early_inv <= (early_ld_b_sel_pa & (~lsu_l15_valid))
    fifo_full <= (fifo_count[1] & (~l15_lsu_grant))
    fifo_empty <= ((~fifo_count[1]) & ((~fifo_count[0]) | l15_lsu_grant))
    pic_asi_sel_p4 <= (pic_ld_asi_p4 | pic_st_asi_p4)
    pic_asi_req <= ((pic_asi_sel_p4 | asi_req_ax) & (~kill_asi_st_p5))
    asi_req_ax_next <= ((pic_asi_sel_p4 | (asi_req_ax & (~asi_ack))) & (~kill_asi_st_p5))
    kill_asi_st_p4 <= (pic_st_asi_p4 & (~sbc_pic_kill_store_p4_))
    kill_store_p5__unused <= kill_store_p5_
    asi_busy <= ((pic_asi_sel_p4 | asi_req_ax) & (~asi_ack))
    pic_asi_busy <= asi_busy
    asi_dec <= (cat(lit(0, width: 1), reduce_or(dcc_asi_rtn_vld)) + cat(lit(0, width: 1), kill_asi_st_p5)).resize(2)
    asi_count_dec <= (asi_count - cat(lit(0, width: 3), asi_dec))
    asi_count_in <= (asi_count_dec + cat(lit(0, width: 4), (ld_asi_sel_p3 | st_asi_sel_p3))).resize(5)
    asi_clken_next <= (((((~lsu_misc_pmen) | ld_asi_sel_p3) | st_asi_sel_p3) | reduce_or(asi_count)) | (lsu_asi_clken & (~lsu_ring_ctl)))
    dff_stb_full_scanin <= scan_in
    dff_st_favor_scanin <= dff_stb_full_scanout
    dff_pic_p2_scanin <= dff_st_favor_scanout
    dff_pcx_p4_scanin <= dff_pic_p2_scanout
    dff_cas_select_scanin <= dff_pcx_p4_scanout
    dff_fifo_count_scanin <= dff_cas_select_scanout
    dff_asi_ack_scanin <= dff_fifo_count_scanout
    dff_asi_sel_pa_scanin <= dff_asi_ack_scanout
    dff_asi_req_scanin <= dff_asi_sel_pa_scanout
    dff_asi_pm_scanin <= dff_asi_req_scanout
    spares_scanin <= dff_asi_pm_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    dff_st_favor_din <= cat(st_favor_p2, st_block_ld_p2, favor_count_in)
    favor_count <= dff_st_favor_dout[1..0]
    st_block_ld_p3 <= dff_st_favor_dout[2]
    st_favor_p3 <= dff_st_favor_dout[3]
    dff_pic_p2_din <= cat(sbc_st_atomic_p2, unqual_no_load_p2, sbc_st_rq_p2, cancel_store_req_p2)
    cancel_store_req_p3 <= dff_pic_p2_dout[0]
    st_rq_p3 <= dff_pic_p2_dout[1]
    unqual_no_load_p3 <= dff_pic_p2_dout[2]
    st_atomic_p3 <= dff_pic_p2_dout[3]
    dff_pcx_p4_din <= cat(ld_pcx_sel_p3, st_pcx_sel_p3, early_ld_b_sel_p3, pcx_atm_p3, block_casa_p3)
    block_casa_p4 <= dff_pcx_p4_dout[0]
    pcx_atm_p4 <= dff_pcx_p4_dout[1]
    early_ld_b_sel_pa <= dff_pcx_p4_dout[2]
    st_pcx_sel_p4 <= dff_pcx_p4_dout[3]
    ld_pcx_sel_p4 <= dff_pcx_p4_dout[4]
    fifo_count <= dff_fifo_count_dout
    dff_asi_sel_pa_din <= cat(ld_asi_sel_p3, st_asi_sel_p3)
    pic_st_asi_p4 <= dff_asi_sel_pa_dout[0]
    pic_ld_asi_p4 <= dff_asi_sel_pa_dout[1]
    dff_asi_req_din <= cat(asi_req_ax_next, sbc_pic_kill_store_p4_, kill_asi_st_p4)
    kill_asi_st_p5 <= dff_asi_req_dout[0]
    kill_store_p5_ <= dff_asi_req_dout[1]
    asi_req_ax <= dff_asi_req_dout[2]
    dff_asi_pm_din <= cat(asi_clken_next, asi_count_in)
    asi_count <= dff_asi_pm_dout[4..0]
    lsu_asi_clken <= dff_asi_pm_dout[5]
    _fifo_count_next_0_0_3 = (((fifo_count[0] & (~last_early_inv)) & (~(any_pcx_sel_p3 ^ l15_lsu_grant))) | (((~fifo_count[0]) & any_pcx_sel_p3) & (~l15_lsu_grant)))
    _fifo_count_next_0_0_4 = (_fifo_count_next_0_0_3 | (((~fifo_count[0]) & last_early_inv) & ((~l15_lsu_grant) | any_pcx_sel_p3)))
    _fifo_count_next_0_0_5 = (_fifo_count_next_0_0_4 | ((((~fifo_count[0]) & (~any_pcx_sel_p3)) & l15_lsu_grant) & (~last_early_inv)))
    fifo_count_next_0_0 <= (_fifo_count_next_0_0_5 | ((any_pcx_sel_p3 & (~l15_lsu_grant)) & last_early_inv))
    fifo_count_next_1_1 <= (((fifo_count[1] & (~last_early_inv)) & (any_pcx_sel_p3 | (~l15_lsu_grant))) | (((fifo_count[0] & any_pcx_sel_p3) & (~l15_lsu_grant)) & (~last_early_inv)))
    fifo_count_next <= cat(fifo_count_next_1_1, fifo_count_next_0_0)
  end
end
