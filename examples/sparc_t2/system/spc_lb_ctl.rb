# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: spc_lb_ctl.v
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

# design/sys/iop/spc/rtl/spc_lb_ctl.v:40 (fixed configuration)
class SpcLbCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spc_lb_ctl"
  end

  input :l2clk
  input :tcu_pce_ov
  input :scan_in
  output :scan_out
  input :aclk
  input :bclk
  input :scan_en
  input :se_scancollar_in
  input :se_scancollar_out
  input :clk_stop
  input :test_mode
  input :wmr_protect
  input :array_wr_inhibit
  input :io_si, width: 2
  input :mbist_si
  output :io_so, width: 2
  output :mbist_so
  input :lbist_start
  input :lbist_pgm
  output :lbist_done
  output :lbist_run
  input :channel_so, width: 16
  input :mb_channel_so
  output :channel_si, width: 16
  output :mb_channel_si
  output :core_aclk
  output :core_bclk
  output :core_scan_en
  output :core_scan_en_wmr
  output :core_se_sc_in
  output :core_se_sc_out
  output :core_clk_stop
  output :core_awi
  input :slow_cmp_sync_en
  output :core_isolate

  wire :pce_ov
  wire :stop
  wire :lb_int_clk_stop
  wire :se
  wire :siclk
  wire :soclk
  wire :clock_enable
  wire :lbcontrol_out, width: 5
  wire :lbl2clk
  wire :l1clk_pm1
  wire :frl1clk
  wire :lb_clkstop_reg_scanin
  wire :lb_clkstop_reg_scanout
  wire :lb_iocmpsyncen_reg_scanin
  wire :lb_iocmpsyncen_reg_scanout
  wire :io_cmp_sync_en_local
  wire :lb_control_reg_scanin
  wire :lb_control_reg_scanout
  wire :lbcontrol_new, width: 5
  wire :reset
  wire :lb_done
  wire :load_default
  wire :load_pgm
  wire :capclk_done
  wire :init_done
  wire :init_cycle
  wire :vect_count_equal
  wire :capture_mode
  wire :vect_unload_done
  wire :lb_shftpgm_reg_scanin
  wire :lb_shftpgm_reg_scanout
  wire :shft_pgm_new, width: 15
  wire :shft_pgm_out, width: 15
  wire :lb_shftcnt_reg_scanin
  wire :lb_shftcnt_reg_scanout
  wire :shft_cnt_new, width: 19
  wire :shft_cnt_out, width: 19
  wire :shift_chains
  wire :shft_count_equal
  wire :capclk_cycle
  wire :lb_capclkcnt_reg_scanin
  wire :lb_capclkcnt_reg_scanout
  wire :capclk_cnt_new, width: 5
  wire :capclk_cnt_out, width: 5
  wire :lb_vectpgm_reg_scanin
  wire :lb_vectpgm_reg_scanout
  wire :vect_pgm_new, width: 16
  wire :vect_pgm_out, width: 16
  wire :lb_vectorcnt_reg_scanin
  wire :lb_vectorcnt_reg_scanout
  wire :vect_cnt_new, width: 16
  wire :vect_cnt_out, width: 16
  wire :increase_vect_cnt
  wire :lb_clk_stop
  wire :lb_scan_en
  wire :lb_aclk
  wire :lb_bclk
  wire :lb_prpg_reg_scanin
  wire :lb_prpg_reg_scanout
  wire :prpg_new, width: 24
  wire :prpg_out, width: 24
  wire :prpg_run
  wire :prpg_calc, width: 24
  wire :prpg_xor7_out
  wire :prpg_xor2_out
  wire :prpg_xor1_out
  wire :lb_misr_reg_scanin
  wire :lb_misr_reg_scanout
  wire :misr_new, width: 24
  wire :misr_out, width: 24
  wire :misr_run
  wire :misr_calc, width: 24
  wire :misr_xor7_out
  wire :misr_ch, width: 16
  wire :misr_xor2_out
  wire :misr_xor1_out
  wire :ch_byp, width: 16
  wire :lb_cb_reg_scanin
  wire :lb_cb_reg_scanout
  wire :cb_new, width: 16
  wire :cb_out, width: 16
  wire :lb_done_reg_scanin
  wire :lb_done_reg_scanout
  wire :spare_scanin
  wire :spare_scanout
  wire :lb_control_reg_dout, width: 5
  wire :lb_shftpgm_reg_dout, width: 15
  wire :lb_shftcnt_reg_dout, width: 19
  wire :lb_capclkcnt_reg_dout, width: 5
  wire :lb_vectpgm_reg_dout, width: 16
  wire :lb_vectorcnt_reg_dout, width: 16
  wire :lb_prpg_reg_dout, width: 24
  wire :lb_misr_reg_dout, width: 24
  wire :lb_cb_reg_dout, width: 16
  wire :lbcontrol_new_0_0
  wire :lbcontrol_new_1_1
  wire :lbcontrol_new_3_3
  wire :lbcontrol_new_4_4
  wire :prpg_calc_22_0, width: 23
  wire :misr_calc_0_0
  wire :misr_calc_1_1
  wire :misr_calc_2_2
  wire :misr_calc_3_3
  wire :misr_calc_4_4
  wire :misr_calc_5_5
  wire :misr_calc_6_6
  wire :misr_calc_7_7
  wire :misr_calc_8_8
  wire :misr_calc_9_9
  wire :misr_calc_10_10
  wire :misr_calc_11_11
  wire :misr_calc_12_12
  wire :misr_calc_13_13
  wire :misr_calc_14_14
  wire :misr_calc_15_15
  wire :misr_calc_22_16, width: 7
  wire :channel_si_0_0
  wire :channel_si_1_1
  wire :channel_si_2_2
  wire :channel_si_3_3
  wire :channel_si_4_4
  wire :channel_si_5_5
  wire :channel_si_6_6
  wire :channel_si_7_7
  wire :channel_si_8_8
  wire :channel_si_9_9
  wire :channel_si_10_10
  wire :channel_si_11_11
  wire :channel_si_12_12
  wire :channel_si_13_13
  wire :channel_si_14_14
  wire :channel_si_15_15
  wire :misr_ch_0_0
  wire :misr_ch_1_1
  wire :misr_ch_2_2
  wire :misr_ch_3_3
  wire :misr_ch_4_4
  wire :misr_ch_5_5
  wire :misr_ch_6_6
  wire :misr_ch_7_7
  wire :misr_ch_8_8
  wire :misr_ch_9_9
  wire :misr_ch_10_10
  wire :misr_ch_11_11
  wire :misr_ch_12_12
  wire :misr_ch_13_13
  wire :misr_ch_14_14
  wire :misr_ch_15_15
  wire :io_so_0_0
  wire :io_so_1_1

  instance :lb_clkstop_reg, SpcLbCtlmsffCtlMacroWidth1
  port :clk_stop => [:lb_clkstop_reg, :din]
  port :frl1clk => [:lb_clkstop_reg, :l1clk]
  port :lb_clkstop_reg_scanin => [:lb_clkstop_reg, :scan_in]
  port :siclk => [:lb_clkstop_reg, :siclk]
  port :soclk => [:lb_clkstop_reg, :soclk]
  port [:lb_clkstop_reg, :dout] => :lb_int_clk_stop
  port [:lb_clkstop_reg, :scan_out] => :lb_clkstop_reg_scanout

  instance :lb_iocmpsyncen_reg, SpcLbCtlmsffCtlMacroWidth1
  port :slow_cmp_sync_en => [:lb_iocmpsyncen_reg, :din]
  port :l1clk_pm1 => [:lb_iocmpsyncen_reg, :l1clk]
  port :lb_iocmpsyncen_reg_scanin => [:lb_iocmpsyncen_reg, :scan_in]
  port :siclk => [:lb_iocmpsyncen_reg, :siclk]
  port :soclk => [:lb_iocmpsyncen_reg, :soclk]
  port [:lb_iocmpsyncen_reg, :dout] => :io_cmp_sync_en_local
  port [:lb_iocmpsyncen_reg, :scan_out] => :lb_iocmpsyncen_reg_scanout

  instance :lb_control_reg, SpcLbCtlmsffCtlMacroWidth5
  port :lbcontrol_new => [:lb_control_reg, :din]
  port :l1clk_pm1 => [:lb_control_reg, :l1clk]
  port :lb_control_reg_scanin => [:lb_control_reg, :scan_in]
  port :siclk => [:lb_control_reg, :siclk]
  port :soclk => [:lb_control_reg, :soclk]
  port [:lb_control_reg, :dout] => :lb_control_reg_dout
  port [:lb_control_reg, :scan_out] => :lb_control_reg_scanout

  instance :lb_shftpgm_reg, SpcLbCtlmsffCtlMacroWidth15
  port :shft_pgm_new => [:lb_shftpgm_reg, :din]
  port :l1clk_pm1 => [:lb_shftpgm_reg, :l1clk]
  port :lb_shftpgm_reg_scanin => [:lb_shftpgm_reg, :scan_in]
  port :siclk => [:lb_shftpgm_reg, :siclk]
  port :soclk => [:lb_shftpgm_reg, :soclk]
  port [:lb_shftpgm_reg, :dout] => :lb_shftpgm_reg_dout
  port [:lb_shftpgm_reg, :scan_out] => :lb_shftpgm_reg_scanout

  instance :lb_shftcnt_reg, SpcLbCtlmsffCtlMacroWidth19
  port :shft_cnt_new => [:lb_shftcnt_reg, :din]
  port :l1clk_pm1 => [:lb_shftcnt_reg, :l1clk]
  port :lb_shftcnt_reg_scanin => [:lb_shftcnt_reg, :scan_in]
  port :siclk => [:lb_shftcnt_reg, :siclk]
  port :soclk => [:lb_shftcnt_reg, :soclk]
  port [:lb_shftcnt_reg, :dout] => :lb_shftcnt_reg_dout
  port [:lb_shftcnt_reg, :scan_out] => :lb_shftcnt_reg_scanout

  instance :lb_capclkcnt_reg, SpcLbCtlmsffCtlMacroWidth5
  port :capclk_cnt_new => [:lb_capclkcnt_reg, :din]
  port :l1clk_pm1 => [:lb_capclkcnt_reg, :l1clk]
  port :lb_capclkcnt_reg_scanin => [:lb_capclkcnt_reg, :scan_in]
  port :siclk => [:lb_capclkcnt_reg, :siclk]
  port :soclk => [:lb_capclkcnt_reg, :soclk]
  port [:lb_capclkcnt_reg, :dout] => :lb_capclkcnt_reg_dout
  port [:lb_capclkcnt_reg, :scan_out] => :lb_capclkcnt_reg_scanout

  instance :lb_vectpgm_reg, SpcLbCtlmsffCtlMacroWidth16
  port :vect_pgm_new => [:lb_vectpgm_reg, :din]
  port :l1clk_pm1 => [:lb_vectpgm_reg, :l1clk]
  port :lb_vectpgm_reg_scanin => [:lb_vectpgm_reg, :scan_in]
  port :siclk => [:lb_vectpgm_reg, :siclk]
  port :soclk => [:lb_vectpgm_reg, :soclk]
  port [:lb_vectpgm_reg, :dout] => :lb_vectpgm_reg_dout
  port [:lb_vectpgm_reg, :scan_out] => :lb_vectpgm_reg_scanout

  instance :lb_vectorcnt_reg, SpcLbCtlmsffCtlMacroWidth16
  port :vect_cnt_new => [:lb_vectorcnt_reg, :din]
  port :l1clk_pm1 => [:lb_vectorcnt_reg, :l1clk]
  port :lb_vectorcnt_reg_scanin => [:lb_vectorcnt_reg, :scan_in]
  port :siclk => [:lb_vectorcnt_reg, :siclk]
  port :soclk => [:lb_vectorcnt_reg, :soclk]
  port [:lb_vectorcnt_reg, :dout] => :lb_vectorcnt_reg_dout
  port [:lb_vectorcnt_reg, :scan_out] => :lb_vectorcnt_reg_scanout

  instance :lb_prpg_reg, SpcLbCtlmsffCtlMacroWidth24
  port :prpg_new => [:lb_prpg_reg, :din]
  port :l1clk_pm1 => [:lb_prpg_reg, :l1clk]
  port :lb_prpg_reg_scanin => [:lb_prpg_reg, :scan_in]
  port :siclk => [:lb_prpg_reg, :siclk]
  port :soclk => [:lb_prpg_reg, :soclk]
  port [:lb_prpg_reg, :dout] => :lb_prpg_reg_dout
  port [:lb_prpg_reg, :scan_out] => :lb_prpg_reg_scanout

  instance :lb_misr_reg, SpcLbCtlmsffCtlMacroWidth24
  port :misr_new => [:lb_misr_reg, :din]
  port :l1clk_pm1 => [:lb_misr_reg, :l1clk]
  port :lb_misr_reg_scanin => [:lb_misr_reg, :scan_in]
  port :siclk => [:lb_misr_reg, :siclk]
  port :soclk => [:lb_misr_reg, :soclk]
  port [:lb_misr_reg, :dout] => :lb_misr_reg_dout
  port [:lb_misr_reg, :scan_out] => :lb_misr_reg_scanout

  instance :lb_cb_reg, SpcLbCtlmsffCtlMacroWidth16
  port :cb_new => [:lb_cb_reg, :din]
  port :l1clk_pm1 => [:lb_cb_reg, :l1clk]
  port :lb_cb_reg_scanin => [:lb_cb_reg, :scan_in]
  port :siclk => [:lb_cb_reg, :siclk]
  port :soclk => [:lb_cb_reg, :soclk]
  port [:lb_cb_reg, :dout] => :lb_cb_reg_dout
  port [:lb_cb_reg, :scan_out] => :lb_cb_reg_scanout

  instance :lb_done_reg, SpcLbCtlmsffCtlMacroEn1Width1
  port :lb_done => [:lb_done_reg, :din]
  port :io_cmp_sync_en_local => [:lb_done_reg, :en]
  port :l1clk_pm1 => [:lb_done_reg, :l1clk]
  port :lb_done_reg_scanin => [:lb_done_reg, :scan_in]
  port :siclk => [:lb_done_reg, :siclk]
  port :soclk => [:lb_done_reg, :soclk]
  port [:lb_done_reg, :dout] => :lbist_done
  port [:lb_done_reg, :scan_out] => :lb_done_reg_scanout

  instance :spare, SpcLbCtlspareCtlMacroNum3
  port :l1clk_pm1 => [:spare, :l1clk]
  port :spare_scanin => [:spare, :scan_in]
  port :siclk => [:spare, :siclk]
  port :soclk => [:spare, :soclk]
  port [:spare, :scan_out] => :spare_scanout

  behavior do
    l1clk_pm1 <= lit(0, width: 1)
    frl1clk <= lit(0, width: 1)
    pce_ov <= tcu_pce_ov
    stop <= lb_int_clk_stop
    se <= scan_en
    siclk <= aclk
    soclk <= bclk
    clock_enable <= ((lbist_start | lbcontrol_out[1]) | lbist_done)
    reset <= (lbcontrol_out[0] & (~lbcontrol_out[1]))
    lbist_run <= ((lbcontrol_out[1] & (~lb_done)) & (~test_mode))
    load_default <= (reset & (~lbcontrol_out[2]))
    load_pgm <= (reset & lbcontrol_out[2])
    init_done <= (lbcontrol_out[1] & lbcontrol_out[3])
    init_cycle <= (lbist_run & (~init_done))
    vect_unload_done <= lbcontrol_out[4]
    shft_pgm_new <= mux(load_default, lit(0x2000, width: 15), shft_pgm_out)
    _shft_cnt_new_1 = mux(shift_chains, (shft_cnt_out + lit(1, width: 19)).resize(19), mux(capclk_done, lit(0, width: 19), shft_cnt_out))
    shft_cnt_new <= mux(load_default, lit(0x20000, width: 19), mux(load_pgm, cat(shft_pgm_out, lit(0, width: 4)), _shft_cnt_new_1))
    shft_count_equal <= (shft_cnt_out[18..4] == shft_pgm_out)
    shift_chains <= ((lbist_run & (~shft_count_equal)) & (~capclk_cycle))
    capclk_cnt_new <= mux(reset, lit(18, width: 5), mux(capclk_cycle, (capclk_cnt_out + lit(1, width: 5)).resize(5), capclk_cnt_out))
    capclk_cycle <= ((shft_count_equal | (reset & shft_count_equal)) & lbist_run)
    capclk_done <= (capclk_cnt_out == lit(31, width: 5))
    vect_pgm_new <= mux(load_default, lit(3, width: 16), vect_pgm_out)
    vect_count_equal <= (vect_cnt_out == vect_pgm_out)
    vect_cnt_new <= mux(reset, lit(0, width: 16), mux(increase_vect_cnt, (vect_cnt_out + lit(1, width: 16)).resize(16), vect_cnt_out))
    lb_done <= ((vect_cnt_out[15] | vect_unload_done) & lbcontrol_out[1])
    increase_vect_cnt <= ((lbist_run & capclk_done) & (~init_cycle))
    core_clk_stop <= ((lbist_run & lb_clk_stop) | clk_stop)
    core_scan_en <= mux(lbist_run, lb_scan_en, scan_en)
    core_scan_en_wmr <= mux(wmr_protect, lit(0, width: 1), core_scan_en)
    core_se_sc_in <= mux(lbist_run, lb_scan_en, se_scancollar_in)
    core_se_sc_out <= mux(lbist_run, lit(1, width: 1), se_scancollar_out)
    core_awi <= ((lbist_run & capclk_cycle) | array_wr_inhibit)
    lb_clk_stop <= ((~(capclk_cnt_out == lit(17, width: 5))) & (~(capclk_cnt_out == lit(18, width: 5))))
    core_aclk <= mux(lbist_run, lb_aclk, aclk)
    core_bclk <= mux(lbist_run, lb_bclk, bclk)
    lb_aclk <= (shft_cnt_out[3..0] == lit(7, width: 4))
    _lb_bclk_2 = (((~(shft_cnt_out[3..0] == lit(15, width: 4))) & (~(capclk_cnt_out == lit(14, width: 5)))) & (~(capclk_cnt_out == lit(15, width: 5))))
    _lb_bclk_3 = ((_lb_bclk_2 & (~(capclk_cnt_out == lit(16, width: 5)))) & (~(capclk_cnt_out == lit(17, width: 5))))
    _lb_bclk_4 = ((_lb_bclk_3 & (~(capclk_cnt_out == lit(18, width: 5)))) & (~(capclk_cnt_out == lit(19, width: 5))))
    _lb_bclk_5 = ((_lb_bclk_4 & (~(capclk_cnt_out == lit(20, width: 5)))) & (~(capclk_cnt_out == lit(21, width: 5))))
    lb_bclk <= ((_lb_bclk_5 & (~(capclk_cnt_out == lit(22, width: 5)))) & (~(capclk_cnt_out == lit(23, width: 5))))
    _lb_scan_en_6 = (((~(capclk_cnt_out == lit(7, width: 5))) & (~(capclk_cnt_out == lit(8, width: 5)))) & (~(capclk_cnt_out == lit(9, width: 5))))
    _lb_scan_en_7 = ((_lb_scan_en_6 & (~(capclk_cnt_out == lit(10, width: 5)))) & (~(capclk_cnt_out == lit(11, width: 5))))
    _lb_scan_en_8 = ((_lb_scan_en_7 & (~(capclk_cnt_out == lit(12, width: 5)))) & (~(capclk_cnt_out == lit(13, width: 5))))
    _lb_scan_en_9 = ((_lb_scan_en_8 & (~(capclk_cnt_out == lit(14, width: 5)))) & (~(capclk_cnt_out == lit(15, width: 5))))
    _lb_scan_en_10 = ((_lb_scan_en_9 & (~(capclk_cnt_out == lit(16, width: 5)))) & (~(capclk_cnt_out == lit(17, width: 5))))
    _lb_scan_en_11 = ((_lb_scan_en_10 & (~(capclk_cnt_out == lit(18, width: 5)))) & (~(capclk_cnt_out == lit(19, width: 5))))
    _lb_scan_en_12 = ((_lb_scan_en_11 & (~(capclk_cnt_out == lit(20, width: 5)))) & (~(capclk_cnt_out == lit(21, width: 5))))
    _lb_scan_en_13 = ((_lb_scan_en_12 & (~(capclk_cnt_out == lit(22, width: 5)))) & (~(capclk_cnt_out == lit(23, width: 5))))
    _lb_scan_en_14 = ((_lb_scan_en_13 & (~(capclk_cnt_out == lit(24, width: 5)))) & (~(capclk_cnt_out == lit(25, width: 5))))
    _lb_scan_en_15 = ((_lb_scan_en_14 & (~(capclk_cnt_out == lit(26, width: 5)))) & (~(capclk_cnt_out == lit(27, width: 5))))
    _lb_scan_en_16 = ((_lb_scan_en_15 & (~(capclk_cnt_out == lit(28, width: 5)))) & (~(capclk_cnt_out == lit(29, width: 5))))
    lb_scan_en <= ((_lb_scan_en_16 & (~(capclk_cnt_out == lit(30, width: 5)))) & (~(capclk_cnt_out == lit(31, width: 5))))
    capture_mode <= ((((~lb_aclk) & (~lb_bclk)) & (~lb_scan_en)) & (~lb_clk_stop))
    prpg_new <= mux(load_default, lit(0x111111, width: 24), mux(load_pgm, prpg_out, mux(prpg_run, prpg_calc, prpg_out)))
    prpg_xor7_out <= (prpg_out[7] ^ prpg_xor2_out)
    prpg_xor2_out <= (prpg_out[2] ^ prpg_xor1_out)
    prpg_xor1_out <= (prpg_out[1] ^ prpg_out[0])
    prpg_run <= ((((~core_bclk) & lbist_run) & init_done) & (~capclk_cycle))
    misr_new <= mux(reset, lit(0, width: 24), mux(misr_run, misr_calc, misr_out))
    misr_run <= ((((core_aclk & lbist_run) & init_done) & (~capclk_cycle)) & reduce_or(vect_cnt_out))
    misr_xor7_out <= (misr_out[7] ^ misr_xor2_out)
    misr_xor2_out <= (misr_out[2] ^ misr_xor1_out)
    misr_xor1_out <= (misr_out[1] ^ misr_out[0])
    mb_channel_si <= mux(lbist_run, channel_so[0], mbist_si)
    mbist_so <= mb_channel_so
    cb_new <= mux(load_default, lit(0, width: 16), cb_out)
    ch_byp <= cb_out
    core_isolate <= (scan_en | lbist_run)
    lb_clkstop_reg_scanin <= scan_in
    lb_iocmpsyncen_reg_scanin <= lb_clkstop_reg_scanout
    lb_control_reg_scanin <= lb_iocmpsyncen_reg_scanout
    lb_shftpgm_reg_scanin <= lb_control_reg_scanout
    lb_shftcnt_reg_scanin <= lb_shftpgm_reg_scanout
    lb_capclkcnt_reg_scanin <= lb_shftcnt_reg_scanout
    lb_vectpgm_reg_scanin <= lb_capclkcnt_reg_scanout
    lb_vectorcnt_reg_scanin <= lb_vectpgm_reg_scanout
    lb_prpg_reg_scanin <= lb_vectorcnt_reg_scanout
    lb_misr_reg_scanin <= lb_prpg_reg_scanout
    lb_cb_reg_scanin <= lb_misr_reg_scanout
    lb_done_reg_scanin <= lb_cb_reg_scanout
    spare_scanin <= lb_done_reg_scanout
    scan_out <= spare_scanout
    lbcontrol_out <= lb_control_reg_dout
    shft_pgm_out <= lb_shftpgm_reg_dout
    shft_cnt_out <= lb_shftcnt_reg_dout
    capclk_cnt_out <= lb_capclkcnt_reg_dout
    vect_pgm_out <= lb_vectpgm_reg_dout
    vect_cnt_out <= lb_vectorcnt_reg_dout
    prpg_out <= lb_prpg_reg_dout
    misr_out <= lb_misr_reg_dout
    cb_out <= lb_cb_reg_dout
    lbcontrol_new_0_0 <= mux(io_cmp_sync_en_local, lbist_start, lbcontrol_out[0])
    lbcontrol_new_1_1 <= lbcontrol_out[0]
    lbcontrol_new_3_3 <= mux(reset, lit(0, width: 1), mux(capclk_done, lit(1, width: 1), lbcontrol_out[3]))
    lbcontrol_new_4_4 <= mux(reset, lit(0, width: 1), mux((vect_count_equal & capture_mode), lit(1, width: 1), lbcontrol_out[4]))
    lbcontrol_new <= cat(lbcontrol_new_4_4, lbcontrol_new_3_3, lbist_pgm, lbcontrol_new_1_1, lbcontrol_new_0_0)
    prpg_calc_22_0 <= prpg_out[23..1]
    prpg_calc <= cat(prpg_xor7_out, prpg_calc_22_0)
    misr_calc_0_0 <= (misr_out[1] ^ misr_ch_0_0)
    misr_calc_1_1 <= (misr_out[2] ^ misr_ch_1_1)
    misr_calc_2_2 <= (misr_out[3] ^ misr_ch_2_2)
    misr_calc_3_3 <= (misr_out[4] ^ misr_ch_3_3)
    misr_calc_4_4 <= (misr_out[5] ^ misr_ch_4_4)
    misr_calc_5_5 <= (misr_out[6] ^ misr_ch_5_5)
    misr_calc_6_6 <= (misr_out[7] ^ misr_ch_6_6)
    misr_calc_7_7 <= (misr_out[8] ^ misr_ch_7_7)
    misr_calc_8_8 <= (misr_out[9] ^ misr_ch_8_8)
    misr_calc_9_9 <= (misr_out[10] ^ misr_ch_9_9)
    misr_calc_10_10 <= (misr_out[11] ^ misr_ch_10_10)
    misr_calc_11_11 <= (misr_out[12] ^ misr_ch_11_11)
    misr_calc_12_12 <= (misr_out[13] ^ misr_ch_12_12)
    misr_calc_13_13 <= (misr_out[14] ^ misr_ch_13_13)
    misr_calc_14_14 <= (misr_out[15] ^ misr_ch_14_14)
    misr_calc_15_15 <= (misr_out[16] ^ misr_ch_15_15)
    misr_calc_22_16 <= misr_out[23..17]
    misr_calc <= cat(
      misr_xor7_out, misr_calc_22_16, misr_calc_15_15, misr_calc_14_14, misr_calc_13_13,
      misr_calc_12_12, misr_calc_11_11, misr_calc_10_10, misr_calc_9_9, misr_calc_8_8, misr_calc_7_7,
      misr_calc_6_6, misr_calc_5_5, misr_calc_4_4, misr_calc_3_3, misr_calc_2_2, misr_calc_1_1,
      misr_calc_0_0
    )
    channel_si_0_0 <= mux(lbist_run, prpg_out[0], channel_so[1])
    channel_si_1_1 <= mux(lbist_run, prpg_out[1], channel_so[2])
    channel_si_2_2 <= mux(lbist_run, prpg_out[2], channel_so[3])
    channel_si_3_3 <= mux(lbist_run, prpg_out[3], io_si[0])
    channel_si_4_4 <= mux(lbist_run, prpg_out[4], channel_so[5])
    channel_si_5_5 <= mux(lbist_run, prpg_out[5], channel_so[6])
    channel_si_6_6 <= mux(lbist_run, prpg_out[6], channel_so[7])
    channel_si_7_7 <= mux(lbist_run, prpg_out[7], channel_so[8])
    channel_si_8_8 <= mux(lbist_run, prpg_out[8], channel_so[9])
    channel_si_9_9 <= mux(lbist_run, prpg_out[9], channel_so[10])
    channel_si_10_10 <= mux(lbist_run, prpg_out[10], channel_so[11])
    channel_si_11_11 <= mux(lbist_run, prpg_out[11], channel_so[12])
    channel_si_12_12 <= mux(lbist_run, prpg_out[12], channel_so[13])
    channel_si_13_13 <= mux(lbist_run, prpg_out[13], channel_so[14])
    channel_si_14_14 <= mux(lbist_run, prpg_out[14], mux(wmr_protect, lit(0, width: 1), channel_so[15]))
    channel_si_15_15 <= mux(lbist_run, prpg_out[15], io_si[1])
    channel_si <= cat(
      channel_si_15_15, channel_si_14_14, channel_si_13_13, channel_si_12_12, channel_si_11_11,
      channel_si_10_10, channel_si_9_9, channel_si_8_8, channel_si_7_7, channel_si_6_6,
      channel_si_5_5, channel_si_4_4, channel_si_3_3, channel_si_2_2, channel_si_1_1, channel_si_0_0
    )
    misr_ch_0_0 <= (mb_channel_so & (~ch_byp[0]))
    misr_ch_1_1 <= (channel_so[1] & (~ch_byp[1]))
    misr_ch_2_2 <= (channel_so[2] & (~ch_byp[2]))
    misr_ch_3_3 <= (channel_so[3] & (~ch_byp[3]))
    misr_ch_4_4 <= (channel_so[4] & (~ch_byp[4]))
    misr_ch_5_5 <= (channel_so[5] & (~ch_byp[5]))
    misr_ch_6_6 <= (channel_so[6] & (~ch_byp[6]))
    misr_ch_7_7 <= (channel_so[7] & (~ch_byp[7]))
    misr_ch_8_8 <= (channel_so[8] & (~ch_byp[8]))
    misr_ch_9_9 <= (channel_so[9] & (~ch_byp[9]))
    misr_ch_10_10 <= (channel_so[10] & (~ch_byp[10]))
    misr_ch_11_11 <= (channel_so[11] & (~ch_byp[11]))
    misr_ch_12_12 <= (channel_so[12] & (~ch_byp[12]))
    misr_ch_13_13 <= (channel_so[13] & (~ch_byp[13]))
    misr_ch_14_14 <= (channel_so[14] & (~ch_byp[14]))
    misr_ch_15_15 <= (channel_so[15] & (~ch_byp[15]))
    misr_ch <= cat(
      misr_ch_15_15, misr_ch_14_14, misr_ch_13_13, misr_ch_12_12, misr_ch_11_11, misr_ch_10_10,
      misr_ch_9_9, misr_ch_8_8, misr_ch_7_7, misr_ch_6_6, misr_ch_5_5, misr_ch_4_4, misr_ch_3_3,
      misr_ch_2_2, misr_ch_1_1, misr_ch_0_0
    )
    io_so_0_0 <= channel_so[0]
    io_so_1_1 <= channel_so[4]
    io_so <= cat(io_so_1_1, io_so_0_0)
  end
end
