# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: gkt_ipc_ctl.v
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

# design/sys/iop/spc/gkt/rtl/gkt_ipc_ctl.v:35 (fixed configuration)
class GktIpcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "gkt_ipc_ctl"
  end

  input :tcu_scan_en
  input :l2clk
  input :lbist_run
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :lsu_gkt_pmen
  input :ifu_l15_valid
  input :mmu_l15_valid
  input :lsu_l15_valid
  input :spu_l15_valid
  input :ifu_l15_addr39_37, width: 3
  input :ifu_l15_addr8_6, width: 3
  input :mmu_l15_addr39_37, width: 3
  input :mmu_l15_addr8_6, width: 3
  input :lsu_l15_addr39_37, width: 3
  input :lsu_l15_addr8_6, width: 3
  input :spu_l15_addr39_37, width: 3
  input :spu_l15_addr8_6, width: 3
  input :lsu_l15_lock
  input :pcx_grant, width: 9
  input :ipd_optype, width: 9
  input :ncu_pm_ff
  input :ncu_ba01_ff
  input :ncu_ba23_ff
  input :ncu_ba45_ff
  input :ncu_ba67_ff
  output :ipc_v0_ifu_new
  output :ipc_v0_ifu_shft
  output :ipc_v0_ifu_hold
  output :ipc_v1_ifu_new
  output :ipc_v1_ifu_hold
  output :ipc_v0_mmu_new
  output :ipc_v0_mmu_shft
  output :ipc_v0_mmu_hold
  output :ipc_v1_mmu_new
  output :ipc_v1_mmu_hold
  output :ipc_v0_lsu_new
  output :ipc_v0_lsu_shft
  output :ipc_v0_lsu_hold
  output :ipc_v1_lsu_new
  output :ipc_v1_lsu_hold
  output :ipc_v0_spu_new
  output :ipc_v0_spu_shft
  output :ipc_v0_spu_hold
  output :ipc_v1_spu_new
  output :ipc_v1_spu_hold
  output :l15_ifu_grant
  output :l15_mmu_grant
  output :l15_lsu_grant
  output :l15_spu_grant
  output :ipc_sel_ndrop_ifu_l1
  output :ipc_sel_ndrop_mmu_l1
  output :ipc_sel_ndrop_lsu_l1
  output :ipc_sel_ndrop_spu_l1
  output :ipc_sel_drop_ifu_l1
  output :ipc_sel_drop_mmu_l1
  output :ipc_sel_drop_lsu_l1
  output :ipc_sel_drop_spu_l1
  output :ipc_dropreg_wen, width: 4
  output :ipc_pq_clken
  output :ipc_op_req_li, width: 9
  output :ipc_atm_req_li, width: 9
  output :l15_pmu_xbar_optype, width: 7

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :pmen_reg_scanin
  wire :pmen_reg_scanout
  wire :gkt_pmen
  wire :dff_ncu_pb_scanin
  wire :dff_ncu_pb_scanout
  wire :pm
  wire :ba01
  wire :ba23
  wire :ba45
  wire :ba67
  wire :sel8_pa8_in
  wire :sel8_pa7_in
  wire :sel8_1_in
  wire :sel7_pa7_in
  wire :sel7_pa7b_in
  wire :sel7_1_in
  wire :dff_pb_sel_scanin
  wire :dff_pb_sel_scanout
  wire :sel8_pa8
  wire :sel8_pa7
  wire :sel8_1
  wire :sel7_pa7
  wire :sel7_pa7b
  wire :sel7_1
  wire :v0_ifu_in
  wire :v0_ifu
  wire :ifu_shift
  wire :v1_ifu
  wire :v1_ifu_in
  wire :ifu_eff_addr_8
  wire :ifu_eff_addr_7
  wire :ifu_l15_io
  wire :ifu_l15_bank, width: 9
  wire :v0_ifu_req_in, width: 9
  wire :v1_ifu_req, width: 9
  wire :v0_ifu_req, width: 9
  wire :v1_ifu_req_in, width: 9
  wire :dff_ifu_req_v0_scanin
  wire :dff_ifu_req_v0_scanout
  wire :dff_ifu_req_v1_scanin
  wire :dff_ifu_req_v1_scanout
  wire :dff_ifu_v0_scanin
  wire :dff_ifu_v0_scanout
  wire :dff_ifu_v1_scanin
  wire :dff_ifu_v1_scanout
  wire :v0_mmu_in
  wire :v0_mmu
  wire :mmu_shift
  wire :v1_mmu
  wire :v1_mmu_in
  wire :mmu_eff_addr_8
  wire :mmu_eff_addr_7
  wire :mmu_l15_io
  wire :mmu_l15_bank, width: 9
  wire :v0_mmu_req_in, width: 9
  wire :v1_mmu_req, width: 9
  wire :v0_mmu_req, width: 9
  wire :v1_mmu_req_in, width: 9
  wire :dff_mmu_req_v0_scanin
  wire :dff_mmu_req_v0_scanout
  wire :dff_mmu_req_v1_scanin
  wire :dff_mmu_req_v1_scanout
  wire :dff_mmu_v0_scanin
  wire :dff_mmu_v0_scanout
  wire :dff_mmu_v1_scanin
  wire :dff_mmu_v1_scanout
  wire :v0_lsu_in
  wire :v0_lsu
  wire :lsu_shift
  wire :v1_lsu
  wire :v1_lsu_in
  wire :v0_lsu_lock_in
  wire :v1_lsu_lock
  wire :v0_lsu_lock
  wire :v1_lsu_lock_in
  wire :lsu_eff_addr_8
  wire :lsu_eff_addr_7
  wire :lsu_l15_io
  wire :lsu_l15_bank, width: 9
  wire :v0_lsu_req_in, width: 9
  wire :v1_lsu_req, width: 9
  wire :v0_lsu_req, width: 9
  wire :v1_lsu_req_in, width: 9
  wire :dff_lsu_req_v0_scanin
  wire :dff_lsu_req_v0_scanout
  wire :dff_lsu_req_v1_scanin
  wire :dff_lsu_req_v1_scanout
  wire :dff_lsu_v0_scanin
  wire :dff_lsu_v0_scanout
  wire :dff_lsu_v1_scanin
  wire :dff_lsu_v1_scanout
  wire :dff_lsu_lock_v0_scanin
  wire :dff_lsu_lock_v0_scanout
  wire :dff_lsu_lock_v1_scanin
  wire :dff_lsu_lock_v1_scanout
  wire :v0_spu_in
  wire :v0_spu
  wire :spu_shift
  wire :v1_spu
  wire :v1_spu_in
  wire :spu_eff_addr_8
  wire :spu_eff_addr_7
  wire :spu_l15_io
  wire :spu_l15_bank, width: 9
  wire :v0_spu_req_in, width: 9
  wire :v1_spu_req, width: 9
  wire :v0_spu_req, width: 9
  wire :v1_spu_req_in, width: 9
  wire :dff_spu_req_v0_scanin
  wire :dff_spu_req_v0_scanout
  wire :dff_spu_req_v1_scanin
  wire :dff_spu_req_v1_scanout
  wire :dff_spu_v0_scanin
  wire :dff_spu_v0_scanout
  wire :dff_spu_v1_scanin
  wire :dff_spu_v1_scanout
  wire :f_im_in
  wire :f_im
  wire :sel_ifu_l1
  wire :sel_mmu_l1
  wire :force_ifu
  wire :force_mmu
  wire :f_ls_in
  wire :f_ls
  wire :sel_lsu_l1
  wire :sel_spu_l1
  wire :force_lsu
  wire :force_spu
  wire :f_i_in
  wire :f_i
  wire :sel_ifu_mmu_l1
  wire :sel_lsu_spu_l1
  wire :force_ifu_mmu
  wire :force_lsu_spu
  wire :ifu_v
  wire :ipc_dropreg_valid, width: 4
  wire :mmu_v
  wire :lsu_v
  wire :spu_v
  wire :ipc_sel_ifu
  wire :lock_acc
  wire :ipc_sel_mmu
  wire :ipc_sel_lsu
  wire :ipc_sel_spu
  wire :ipc_sel_ifu_mmu
  wire :ipc_sel_lsu_spu
  wire :lock_acc_in
  wire :unit_sel_li, width: 4
  wire :pcxbuf_empty, width: 9
  wire :pqm_empty, width: 9
  wire :op_req_l1, width: 9
  wire :kill_lsu_atm_req, width: 9
  wire :kill_lsu_req
  wire :atm_req_li, width: 9
  wire :ipc_unit_sel_l1, width: 4
  wire :sel_repeat_li
  wire :sel_nrepeat_drop_li
  wire :sel_nrepeat_ndrop_li
  wire :sel_nrepeat_drop_unused
  wire :sel_nrepeat_ndrop_unused
  wire :req_nrepeat_drop_li, width: 9
  wire :dropreg0, width: 9
  wire :dropreg1, width: 9
  wire :dropreg2, width: 9
  wire :dropreg3, width: 9
  wire :req_nrepeat_ndrop_li, width: 9
  wire :atm_pq, width: 9
  wire :req_repeat_drop_li, width: 9
  wire :req_repeat_ndrop_li, width: 9
  wire :ifu_grant_li
  wire :mmu_grant_li
  wire :lsu_grant_li
  wire :spu_grant_li
  wire :lock_reg_scanin
  wire :lock_reg_scanout
  wire :favori_reg_scanin
  wire :favori_reg_scanout
  wire :favorim_reg_scanin
  wire :favorim_reg_scanout
  wire :favorls_reg_scanin
  wire :favorls_reg_scanout
  wire :sel_reg_scanin
  wire :sel_reg_scanout
  wire :grant_reg_scanin
  wire :grant_reg_scanout
  wire :ifu_grant_l1
  wire :mmu_grant_l1
  wire :lsu_grant_l1
  wire :spu_grant_l1
  wire :l1_atm_req_reg_scanin
  wire :l1_atm_req_reg_scanout
  wire :ipc_atm_l1, width: 9
  wire :req_nrepeat_drop_reg_scanin
  wire :req_nrepeat_drop_reg_scanout
  wire :req_nrepeat_drop_l1, width: 9
  wire :req_nrepeat_ndrop_reg_scanin
  wire :req_nrepeat_ndrop_reg_scanout
  wire :req_nrepeat_ndrop_l1, width: 9
  wire :req_repeat_drop_reg_scanin
  wire :req_repeat_drop_reg_scanout
  wire :ipc_req_repeat_drop_l1, width: 9
  wire :req_repeat_ndrop_reg_scanin
  wire :req_repeat_ndrop_reg_scanout
  wire :ipc_req_repeat_ndrop_l1, width: 9
  wire :ifu_ndropped_pa
  wire :mmu_ndropped_pa
  wire :lsu_ndropped_pa
  wire :spu_ndropped_pa
  wire :req_dropped
  wire :pqm_req_drop, width: 9
  wire :req_dropped_
  wire :req_dropped_lat
  wire :ipc_unit_sel_pa, width: 4
  wire :ipc_dropreg_valid_pa, width: 4
  wire :req_dropped_lat_
  wire :dropreg0_in, width: 9
  wire :dropreg1_in, width: 9
  wire :dropreg2_in, width: 9
  wire :dropreg3_in, width: 9
  wire :req_pq, width: 9
  wire :atm_pa, width: 9
  wire :ipc_pq_valid
  wire :ifu_ndropped_l1
  wire :mmu_ndropped_l1
  wire :lsu_ndropped_l1
  wire :spu_ndropped_l1
  wire :ifu_dropped_pa
  wire :mmu_dropped_pa
  wire :lsu_dropped_pa
  wire :spu_dropped_pa
  wire :ifu_success_pa
  wire :mmu_success_pa
  wire :lsu_success_pa
  wire :spu_success_pa
  wire :inc_ifu
  wire :max_count_reached
  wire :clear_ifu
  wire :hold_ifu
  wire :ifu_drop_cnt, width: 3
  wire :ifu_drop_cnt_lat, width: 3
  wire :inc_mmu
  wire :clear_mmu
  wire :hold_mmu
  wire :mmu_drop_cnt, width: 3
  wire :mmu_drop_cnt_lat, width: 3
  wire :inc_lsu
  wire :clear_lsu
  wire :hold_lsu
  wire :lsu_drop_cnt, width: 3
  wire :lsu_drop_cnt_lat, width: 3
  wire :inc_spu
  wire :clear_spu
  wire :hold_spu
  wire :spu_drop_cnt, width: 3
  wire :spu_drop_cnt_lat, width: 3
  wire :max_count_reached_in
  wire :force_ifu_in
  wire :force_mmu_in
  wire :force_lsu_in
  wire :force_spu_in
  wire :force_ifu_mmu_in
  wire :force_lsu_spu_in
  wire :drop_cnt_scanin
  wire :drop_cnt_scanout
  wire :force_req_scanin
  wire :force_req_scanout
  wire :ifetch_pkt
  wire :dload_pkt
  wire :dstore_pkt
  wire :sload_pkt
  wire :sstore_pkt
  wire :mmu_pkt
  wire :ma_pkt
  wire :pcx_pkt, width: 3
  wire :tid_pkt, width: 3
  wire :valid_pkt
  wire :req_pa, width: 9
  wire :xbar_optype, width: 7
  wire :dff_xbar_type_scanin
  wire :dff_xbar_type_scanout
  wire :dff_unit_sel_pa_type_scanin
  wire :dff_unit_sel_pa_type_scanout
  wire :dff_unit_ndrop_pa_scanin
  wire :dff_unit_ndrop_pa_scanout
  wire :dff_req_drop_lat_scanin
  wire :dff_req_drop_lat_scanout
  wire :dff_req_drop_latx_scanin
  wire :dff_req_drop_latx_scanout
  wire :dff_dropreg_valid_scanin
  wire :dff_dropreg_valid_scanout
  wire :dff_dropreg0_scanin
  wire :dff_dropreg0_scanout
  wire :dff_dropreg1_scanin
  wire :dff_dropreg1_scanout
  wire :dff_dropreg2_scanin
  wire :dff_dropreg2_scanout
  wire :dff_dropreg3_scanin
  wire :dff_dropreg3_scanout
  wire :dff_req_pa_scanin
  wire :dff_req_pa_scanout
  wire :dff_atm_pa_scanin
  wire :dff_atm_pa_scanout
  wire :pcx_grant_lb, width: 9
  wire :pqm0_scanin
  wire :pqm0_scanout
  wire :pqm1_scanin
  wire :pqm1_scanout
  wire :pqm2_scanin
  wire :pqm2_scanout
  wire :pqm3_scanin
  wire :pqm3_scanout
  wire :pqm4_scanin
  wire :pqm4_scanout
  wire :pqm5_scanin
  wire :pqm5_scanout
  wire :pqm6_scanin
  wire :pqm6_scanout
  wire :pqm7_scanin
  wire :pqm7_scanout
  wire :pqm8_scanin
  wire :pqm8_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :clkgen_l1en
  wire :dff_ncu_pb_din, width: 5
  wire :dff_ncu_pb_dout, width: 5
  wire :dff_pb_sel_din, width: 6
  wire :dff_pb_sel_dout, width: 6
  wire :dff_ifu_req_v0_dout, width: 9
  wire :dff_ifu_req_v1_dout, width: 9
  wire :dff_mmu_req_v0_dout, width: 9
  wire :dff_mmu_req_v1_dout, width: 9
  wire :dff_lsu_req_v0_dout, width: 9
  wire :dff_lsu_req_v1_dout, width: 9
  wire :dff_spu_req_v0_dout, width: 9
  wire :dff_spu_req_v1_dout, width: 9
  wire :sel_reg_din, width: 6
  wire :sel_reg_dout, width: 6
  wire :grant_reg_din, width: 4
  wire :grant_reg_dout, width: 4
  wire :l1_atm_req_reg_dout, width: 9
  wire :req_nrepeat_drop_reg_dout, width: 9
  wire :req_nrepeat_ndrop_reg_dout, width: 9
  wire :req_repeat_drop_reg_dout, width: 9
  wire :req_repeat_ndrop_reg_dout, width: 9
  wire :drop_cnt_din, width: 13
  wire :drop_cnt_dout, width: 13
  wire :force_req_din, width: 6
  wire :force_req_dout, width: 6
  wire :dff_xbar_type_dout, width: 7
  wire :dff_unit_sel_pa_type_dout, width: 4
  wire :dff_unit_ndrop_pa_din, width: 4
  wire :dff_unit_ndrop_pa_dout, width: 4
  wire :dff_dropreg_valid_dout, width: 4
  wire :dff_dropreg0_dout, width: 9
  wire :dff_dropreg1_dout, width: 9
  wire :dff_dropreg2_dout, width: 9
  wire :dff_dropreg3_dout, width: 9
  wire :dff_req_pa_dout, width: 9
  wire :dff_atm_pa_dout, width: 9
  wire :pqm0_pqm_req_drop
  wire :pqm0_pqm_empty
  wire :pqm0_spc_pcx_req_pq
  wire :pqm0_pcx_grant
  wire :pqm1_pqm_req_drop
  wire :pqm1_pqm_empty
  wire :pqm1_spc_pcx_req_pq
  wire :pqm1_pcx_grant
  wire :pqm2_pqm_req_drop
  wire :pqm2_pqm_empty
  wire :pqm2_spc_pcx_req_pq
  wire :pqm2_pcx_grant
  wire :pqm3_pqm_req_drop
  wire :pqm3_pqm_empty
  wire :pqm3_spc_pcx_req_pq
  wire :pqm3_pcx_grant
  wire :pqm4_pqm_req_drop
  wire :pqm4_pqm_empty
  wire :pqm4_spc_pcx_req_pq
  wire :pqm4_pcx_grant
  wire :pqm5_pqm_req_drop
  wire :pqm5_pqm_empty
  wire :pqm5_spc_pcx_req_pq
  wire :pqm5_pcx_grant
  wire :pqm6_pqm_req_drop
  wire :pqm6_pqm_empty
  wire :pqm6_spc_pcx_req_pq
  wire :pqm6_pcx_grant
  wire :pqm7_pqm_req_drop
  wire :pqm7_pqm_empty
  wire :pqm7_spc_pcx_req_pq
  wire :pqm7_pcx_grant
  wire :pqm8_pqm_req_drop
  wire :pqm8_pqm_empty
  wire :pqm8_spc_pcx_req_pq
  wire :pqm8_pcx_grant
  wire :ifu_l15_bank_0_0
  wire :ifu_l15_bank_1_1
  wire :ifu_l15_bank_2_2
  wire :ifu_l15_bank_3_3
  wire :ifu_l15_bank_4_4
  wire :ifu_l15_bank_5_5
  wire :ifu_l15_bank_6_6
  wire :ifu_l15_bank_7_7
  wire :mmu_l15_bank_0_0
  wire :mmu_l15_bank_1_1
  wire :mmu_l15_bank_2_2
  wire :mmu_l15_bank_3_3
  wire :mmu_l15_bank_4_4
  wire :mmu_l15_bank_5_5
  wire :mmu_l15_bank_6_6
  wire :mmu_l15_bank_7_7
  wire :lsu_l15_bank_0_0
  wire :lsu_l15_bank_1_1
  wire :lsu_l15_bank_2_2
  wire :lsu_l15_bank_3_3
  wire :lsu_l15_bank_4_4
  wire :lsu_l15_bank_5_5
  wire :lsu_l15_bank_6_6
  wire :lsu_l15_bank_7_7
  wire :spu_l15_bank_0_0
  wire :spu_l15_bank_1_1
  wire :spu_l15_bank_2_2
  wire :spu_l15_bank_3_3
  wire :spu_l15_bank_4_4
  wire :spu_l15_bank_5_5
  wire :spu_l15_bank_6_6
  wire :spu_l15_bank_7_7
  wire :ipc_dropreg_valid_0_0
  wire :ipc_dropreg_valid_1_1
  wire :ipc_dropreg_valid_2_2
  wire :ipc_dropreg_valid_3_3

  instance :clkgen, GktIpcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :pmen_reg, GktIpcCtlMsffCtlMacroWidth1
  port :lsu_gkt_pmen => [:pmen_reg, :din]
  port :l1clk => [:pmen_reg, :l1clk]
  port :pmen_reg_scanin => [:pmen_reg, :scan_in]
  port :siclk => [:pmen_reg, :siclk]
  port :soclk => [:pmen_reg, :soclk]
  port [:pmen_reg, :dout] => :gkt_pmen
  port [:pmen_reg, :scan_out] => :pmen_reg_scanout

  instance :dff_ncu_pb, GktIpcCtlMsffCtlMacroWidth5
  port :dff_ncu_pb_din => [:dff_ncu_pb, :din]
  port :l1clk => [:dff_ncu_pb, :l1clk]
  port :dff_ncu_pb_scanin => [:dff_ncu_pb, :scan_in]
  port :siclk => [:dff_ncu_pb, :siclk]
  port :soclk => [:dff_ncu_pb, :soclk]
  port [:dff_ncu_pb, :dout] => :dff_ncu_pb_dout
  port [:dff_ncu_pb, :scan_out] => :dff_ncu_pb_scanout

  instance :dff_pb_sel, GktIpcCtlMsffCtlMacroWidth6
  port :dff_pb_sel_din => [:dff_pb_sel, :din]
  port :l1clk => [:dff_pb_sel, :l1clk]
  port :dff_pb_sel_scanin => [:dff_pb_sel, :scan_in]
  port :siclk => [:dff_pb_sel, :siclk]
  port :soclk => [:dff_pb_sel, :soclk]
  port [:dff_pb_sel, :dout] => :dff_pb_sel_dout
  port [:dff_pb_sel, :scan_out] => :dff_pb_sel_scanout

  instance :dff_ifu_req_v0, GktIpcCtlMsffCtlMacroWidth9
  port :v0_ifu_req_in => [:dff_ifu_req_v0, :din]
  port :l1clk => [:dff_ifu_req_v0, :l1clk]
  port :dff_ifu_req_v0_scanin => [:dff_ifu_req_v0, :scan_in]
  port :siclk => [:dff_ifu_req_v0, :siclk]
  port :soclk => [:dff_ifu_req_v0, :soclk]
  port [:dff_ifu_req_v0, :dout] => :dff_ifu_req_v0_dout
  port [:dff_ifu_req_v0, :scan_out] => :dff_ifu_req_v0_scanout

  instance :dff_ifu_req_v1, GktIpcCtlMsffCtlMacroWidth9
  port :v1_ifu_req_in => [:dff_ifu_req_v1, :din]
  port :l1clk => [:dff_ifu_req_v1, :l1clk]
  port :dff_ifu_req_v1_scanin => [:dff_ifu_req_v1, :scan_in]
  port :siclk => [:dff_ifu_req_v1, :siclk]
  port :soclk => [:dff_ifu_req_v1, :soclk]
  port [:dff_ifu_req_v1, :dout] => :dff_ifu_req_v1_dout
  port [:dff_ifu_req_v1, :scan_out] => :dff_ifu_req_v1_scanout

  instance :dff_ifu_v0, GktIpcCtlMsffCtlMacroWidth1
  port :v0_ifu_in => [:dff_ifu_v0, :din]
  port :l1clk => [:dff_ifu_v0, :l1clk]
  port :dff_ifu_v0_scanin => [:dff_ifu_v0, :scan_in]
  port :siclk => [:dff_ifu_v0, :siclk]
  port :soclk => [:dff_ifu_v0, :soclk]
  port [:dff_ifu_v0, :dout] => :v0_ifu
  port [:dff_ifu_v0, :scan_out] => :dff_ifu_v0_scanout

  instance :dff_ifu_v1, GktIpcCtlMsffCtlMacroWidth1
  port :v1_ifu_in => [:dff_ifu_v1, :din]
  port :l1clk => [:dff_ifu_v1, :l1clk]
  port :dff_ifu_v1_scanin => [:dff_ifu_v1, :scan_in]
  port :siclk => [:dff_ifu_v1, :siclk]
  port :soclk => [:dff_ifu_v1, :soclk]
  port [:dff_ifu_v1, :dout] => :v1_ifu
  port [:dff_ifu_v1, :scan_out] => :dff_ifu_v1_scanout

  instance :dff_mmu_req_v0, GktIpcCtlMsffCtlMacroWidth9
  port :v0_mmu_req_in => [:dff_mmu_req_v0, :din]
  port :l1clk => [:dff_mmu_req_v0, :l1clk]
  port :dff_mmu_req_v0_scanin => [:dff_mmu_req_v0, :scan_in]
  port :siclk => [:dff_mmu_req_v0, :siclk]
  port :soclk => [:dff_mmu_req_v0, :soclk]
  port [:dff_mmu_req_v0, :dout] => :dff_mmu_req_v0_dout
  port [:dff_mmu_req_v0, :scan_out] => :dff_mmu_req_v0_scanout

  instance :dff_mmu_req_v1, GktIpcCtlMsffCtlMacroWidth9
  port :v1_mmu_req_in => [:dff_mmu_req_v1, :din]
  port :l1clk => [:dff_mmu_req_v1, :l1clk]
  port :dff_mmu_req_v1_scanin => [:dff_mmu_req_v1, :scan_in]
  port :siclk => [:dff_mmu_req_v1, :siclk]
  port :soclk => [:dff_mmu_req_v1, :soclk]
  port [:dff_mmu_req_v1, :dout] => :dff_mmu_req_v1_dout
  port [:dff_mmu_req_v1, :scan_out] => :dff_mmu_req_v1_scanout

  instance :dff_mmu_v0, GktIpcCtlMsffCtlMacroWidth1
  port :v0_mmu_in => [:dff_mmu_v0, :din]
  port :l1clk => [:dff_mmu_v0, :l1clk]
  port :dff_mmu_v0_scanin => [:dff_mmu_v0, :scan_in]
  port :siclk => [:dff_mmu_v0, :siclk]
  port :soclk => [:dff_mmu_v0, :soclk]
  port [:dff_mmu_v0, :dout] => :v0_mmu
  port [:dff_mmu_v0, :scan_out] => :dff_mmu_v0_scanout

  instance :dff_mmu_v1, GktIpcCtlMsffCtlMacroWidth1
  port :v1_mmu_in => [:dff_mmu_v1, :din]
  port :l1clk => [:dff_mmu_v1, :l1clk]
  port :dff_mmu_v1_scanin => [:dff_mmu_v1, :scan_in]
  port :siclk => [:dff_mmu_v1, :siclk]
  port :soclk => [:dff_mmu_v1, :soclk]
  port [:dff_mmu_v1, :dout] => :v1_mmu
  port [:dff_mmu_v1, :scan_out] => :dff_mmu_v1_scanout

  instance :dff_lsu_req_v0, GktIpcCtlMsffCtlMacroWidth9
  port :v0_lsu_req_in => [:dff_lsu_req_v0, :din]
  port :l1clk => [:dff_lsu_req_v0, :l1clk]
  port :dff_lsu_req_v0_scanin => [:dff_lsu_req_v0, :scan_in]
  port :siclk => [:dff_lsu_req_v0, :siclk]
  port :soclk => [:dff_lsu_req_v0, :soclk]
  port [:dff_lsu_req_v0, :dout] => :dff_lsu_req_v0_dout
  port [:dff_lsu_req_v0, :scan_out] => :dff_lsu_req_v0_scanout

  instance :dff_lsu_req_v1, GktIpcCtlMsffCtlMacroWidth9
  port :v1_lsu_req_in => [:dff_lsu_req_v1, :din]
  port :l1clk => [:dff_lsu_req_v1, :l1clk]
  port :dff_lsu_req_v1_scanin => [:dff_lsu_req_v1, :scan_in]
  port :siclk => [:dff_lsu_req_v1, :siclk]
  port :soclk => [:dff_lsu_req_v1, :soclk]
  port [:dff_lsu_req_v1, :dout] => :dff_lsu_req_v1_dout
  port [:dff_lsu_req_v1, :scan_out] => :dff_lsu_req_v1_scanout

  instance :dff_lsu_v0, GktIpcCtlMsffCtlMacroWidth1
  port :v0_lsu_in => [:dff_lsu_v0, :din]
  port :l1clk => [:dff_lsu_v0, :l1clk]
  port :dff_lsu_v0_scanin => [:dff_lsu_v0, :scan_in]
  port :siclk => [:dff_lsu_v0, :siclk]
  port :soclk => [:dff_lsu_v0, :soclk]
  port [:dff_lsu_v0, :dout] => :v0_lsu
  port [:dff_lsu_v0, :scan_out] => :dff_lsu_v0_scanout

  instance :dff_lsu_v1, GktIpcCtlMsffCtlMacroWidth1
  port :v1_lsu_in => [:dff_lsu_v1, :din]
  port :l1clk => [:dff_lsu_v1, :l1clk]
  port :dff_lsu_v1_scanin => [:dff_lsu_v1, :scan_in]
  port :siclk => [:dff_lsu_v1, :siclk]
  port :soclk => [:dff_lsu_v1, :soclk]
  port [:dff_lsu_v1, :dout] => :v1_lsu
  port [:dff_lsu_v1, :scan_out] => :dff_lsu_v1_scanout

  instance :dff_lsu_lock_v0, GktIpcCtlMsffCtlMacroWidth1
  port :v0_lsu_lock_in => [:dff_lsu_lock_v0, :din]
  port :l1clk => [:dff_lsu_lock_v0, :l1clk]
  port :dff_lsu_lock_v0_scanin => [:dff_lsu_lock_v0, :scan_in]
  port :siclk => [:dff_lsu_lock_v0, :siclk]
  port :soclk => [:dff_lsu_lock_v0, :soclk]
  port [:dff_lsu_lock_v0, :dout] => :v0_lsu_lock
  port [:dff_lsu_lock_v0, :scan_out] => :dff_lsu_lock_v0_scanout

  instance :dff_lsu_lock_v1, GktIpcCtlMsffCtlMacroWidth1
  port :v1_lsu_lock_in => [:dff_lsu_lock_v1, :din]
  port :l1clk => [:dff_lsu_lock_v1, :l1clk]
  port :dff_lsu_lock_v1_scanin => [:dff_lsu_lock_v1, :scan_in]
  port :siclk => [:dff_lsu_lock_v1, :siclk]
  port :soclk => [:dff_lsu_lock_v1, :soclk]
  port [:dff_lsu_lock_v1, :dout] => :v1_lsu_lock
  port [:dff_lsu_lock_v1, :scan_out] => :dff_lsu_lock_v1_scanout

  instance :dff_spu_req_v0, GktIpcCtlMsffCtlMacroWidth9
  port :v0_spu_req_in => [:dff_spu_req_v0, :din]
  port :l1clk => [:dff_spu_req_v0, :l1clk]
  port :dff_spu_req_v0_scanin => [:dff_spu_req_v0, :scan_in]
  port :siclk => [:dff_spu_req_v0, :siclk]
  port :soclk => [:dff_spu_req_v0, :soclk]
  port [:dff_spu_req_v0, :dout] => :dff_spu_req_v0_dout
  port [:dff_spu_req_v0, :scan_out] => :dff_spu_req_v0_scanout

  instance :dff_spu_req_v1, GktIpcCtlMsffCtlMacroWidth9
  port :v1_spu_req_in => [:dff_spu_req_v1, :din]
  port :l1clk => [:dff_spu_req_v1, :l1clk]
  port :dff_spu_req_v1_scanin => [:dff_spu_req_v1, :scan_in]
  port :siclk => [:dff_spu_req_v1, :siclk]
  port :soclk => [:dff_spu_req_v1, :soclk]
  port [:dff_spu_req_v1, :dout] => :dff_spu_req_v1_dout
  port [:dff_spu_req_v1, :scan_out] => :dff_spu_req_v1_scanout

  instance :dff_spu_v0, GktIpcCtlMsffCtlMacroWidth1
  port :v0_spu_in => [:dff_spu_v0, :din]
  port :l1clk => [:dff_spu_v0, :l1clk]
  port :dff_spu_v0_scanin => [:dff_spu_v0, :scan_in]
  port :siclk => [:dff_spu_v0, :siclk]
  port :soclk => [:dff_spu_v0, :soclk]
  port [:dff_spu_v0, :dout] => :v0_spu
  port [:dff_spu_v0, :scan_out] => :dff_spu_v0_scanout

  instance :dff_spu_v1, GktIpcCtlMsffCtlMacroWidth1
  port :v1_spu_in => [:dff_spu_v1, :din]
  port :l1clk => [:dff_spu_v1, :l1clk]
  port :dff_spu_v1_scanin => [:dff_spu_v1, :scan_in]
  port :siclk => [:dff_spu_v1, :siclk]
  port :soclk => [:dff_spu_v1, :soclk]
  port [:dff_spu_v1, :dout] => :v1_spu
  port [:dff_spu_v1, :scan_out] => :dff_spu_v1_scanout

  instance :lock_reg, GktIpcCtlMsffCtlMacroWidth1
  port :lock_acc_in => [:lock_reg, :din]
  port :l1clk => [:lock_reg, :l1clk]
  port :lock_reg_scanin => [:lock_reg, :scan_in]
  port :siclk => [:lock_reg, :siclk]
  port :soclk => [:lock_reg, :soclk]
  port [:lock_reg, :dout] => :lock_acc
  port [:lock_reg, :scan_out] => :lock_reg_scanout

  instance :favori_reg, GktIpcCtlMsffCtlMacroWidth1
  port :f_i_in => [:favori_reg, :din]
  port :l1clk => [:favori_reg, :l1clk]
  port :favori_reg_scanin => [:favori_reg, :scan_in]
  port :siclk => [:favori_reg, :siclk]
  port :soclk => [:favori_reg, :soclk]
  port [:favori_reg, :dout] => :f_i
  port [:favori_reg, :scan_out] => :favori_reg_scanout

  instance :favorim_reg, GktIpcCtlMsffCtlMacroWidth1
  port :f_im_in => [:favorim_reg, :din]
  port :l1clk => [:favorim_reg, :l1clk]
  port :favorim_reg_scanin => [:favorim_reg, :scan_in]
  port :siclk => [:favorim_reg, :siclk]
  port :soclk => [:favorim_reg, :soclk]
  port [:favorim_reg, :dout] => :f_im
  port [:favorim_reg, :scan_out] => :favorim_reg_scanout

  instance :favorls_reg, GktIpcCtlMsffCtlMacroWidth1
  port :f_ls_in => [:favorls_reg, :din]
  port :l1clk => [:favorls_reg, :l1clk]
  port :favorls_reg_scanin => [:favorls_reg, :scan_in]
  port :siclk => [:favorls_reg, :siclk]
  port :soclk => [:favorls_reg, :soclk]
  port [:favorls_reg, :dout] => :f_ls
  port [:favorls_reg, :scan_out] => :favorls_reg_scanout

  instance :sel_reg, GktIpcCtlMsffCtlMacroWidth6
  port :sel_reg_din => [:sel_reg, :din]
  port :l1clk => [:sel_reg, :l1clk]
  port :sel_reg_scanin => [:sel_reg, :scan_in]
  port :siclk => [:sel_reg, :siclk]
  port :soclk => [:sel_reg, :soclk]
  port [:sel_reg, :dout] => :sel_reg_dout
  port [:sel_reg, :scan_out] => :sel_reg_scanout

  instance :grant_reg, GktIpcCtlMsffCtlMacroWidth4
  port :grant_reg_din => [:grant_reg, :din]
  port :l1clk => [:grant_reg, :l1clk]
  port :grant_reg_scanin => [:grant_reg, :scan_in]
  port :siclk => [:grant_reg, :siclk]
  port :soclk => [:grant_reg, :soclk]
  port [:grant_reg, :dout] => :grant_reg_dout
  port [:grant_reg, :scan_out] => :grant_reg_scanout

  instance :l1_atm_req_reg, GktIpcCtlMsffCtlMacroWidth9
  port :atm_req_li => [:l1_atm_req_reg, :din]
  port :l1clk => [:l1_atm_req_reg, :l1clk]
  port :l1_atm_req_reg_scanin => [:l1_atm_req_reg, :scan_in]
  port :siclk => [:l1_atm_req_reg, :siclk]
  port :soclk => [:l1_atm_req_reg, :soclk]
  port [:l1_atm_req_reg, :dout] => :l1_atm_req_reg_dout
  port [:l1_atm_req_reg, :scan_out] => :l1_atm_req_reg_scanout

  instance :req_nrepeat_drop_reg, GktIpcCtlMsffCtlMacroWidth9
  port :req_nrepeat_drop_li => [:req_nrepeat_drop_reg, :din]
  port :l1clk => [:req_nrepeat_drop_reg, :l1clk]
  port :req_nrepeat_drop_reg_scanin => [:req_nrepeat_drop_reg, :scan_in]
  port :siclk => [:req_nrepeat_drop_reg, :siclk]
  port :soclk => [:req_nrepeat_drop_reg, :soclk]
  port [:req_nrepeat_drop_reg, :dout] => :req_nrepeat_drop_reg_dout
  port [:req_nrepeat_drop_reg, :scan_out] => :req_nrepeat_drop_reg_scanout

  instance :req_nrepeat_ndrop_reg, GktIpcCtlMsffCtlMacroWidth9
  port :req_nrepeat_ndrop_li => [:req_nrepeat_ndrop_reg, :din]
  port :l1clk => [:req_nrepeat_ndrop_reg, :l1clk]
  port :req_nrepeat_ndrop_reg_scanin => [:req_nrepeat_ndrop_reg, :scan_in]
  port :siclk => [:req_nrepeat_ndrop_reg, :siclk]
  port :soclk => [:req_nrepeat_ndrop_reg, :soclk]
  port [:req_nrepeat_ndrop_reg, :dout] => :req_nrepeat_ndrop_reg_dout
  port [:req_nrepeat_ndrop_reg, :scan_out] => :req_nrepeat_ndrop_reg_scanout

  instance :req_repeat_drop_reg, GktIpcCtlMsffCtlMacroWidth9
  port :req_repeat_drop_li => [:req_repeat_drop_reg, :din]
  port :l1clk => [:req_repeat_drop_reg, :l1clk]
  port :req_repeat_drop_reg_scanin => [:req_repeat_drop_reg, :scan_in]
  port :siclk => [:req_repeat_drop_reg, :siclk]
  port :soclk => [:req_repeat_drop_reg, :soclk]
  port [:req_repeat_drop_reg, :dout] => :req_repeat_drop_reg_dout
  port [:req_repeat_drop_reg, :scan_out] => :req_repeat_drop_reg_scanout

  instance :req_repeat_ndrop_reg, GktIpcCtlMsffCtlMacroWidth9
  port :req_repeat_ndrop_li => [:req_repeat_ndrop_reg, :din]
  port :l1clk => [:req_repeat_ndrop_reg, :l1clk]
  port :req_repeat_ndrop_reg_scanin => [:req_repeat_ndrop_reg, :scan_in]
  port :siclk => [:req_repeat_ndrop_reg, :siclk]
  port :soclk => [:req_repeat_ndrop_reg, :soclk]
  port [:req_repeat_ndrop_reg, :dout] => :req_repeat_ndrop_reg_dout
  port [:req_repeat_ndrop_reg, :scan_out] => :req_repeat_ndrop_reg_scanout

  instance :drop_cnt, GktIpcCtlMsffCtlMacroWidth13
  port :drop_cnt_din => [:drop_cnt, :din]
  port :l1clk => [:drop_cnt, :l1clk]
  port :drop_cnt_scanin => [:drop_cnt, :scan_in]
  port :siclk => [:drop_cnt, :siclk]
  port :soclk => [:drop_cnt, :soclk]
  port [:drop_cnt, :dout] => :drop_cnt_dout
  port [:drop_cnt, :scan_out] => :drop_cnt_scanout

  instance :force_req, GktIpcCtlMsffCtlMacroWidth6
  port :force_req_din => [:force_req, :din]
  port :l1clk => [:force_req, :l1clk]
  port :force_req_scanin => [:force_req, :scan_in]
  port :siclk => [:force_req, :siclk]
  port :soclk => [:force_req, :soclk]
  port [:force_req, :dout] => :force_req_dout
  port [:force_req, :scan_out] => :force_req_scanout

  instance :dff_xbar_type, GktIpcCtlMsffCtlMacroWidth7
  port :xbar_optype => [:dff_xbar_type, :din]
  port :l1clk => [:dff_xbar_type, :l1clk]
  port :dff_xbar_type_scanin => [:dff_xbar_type, :scan_in]
  port :siclk => [:dff_xbar_type, :siclk]
  port :soclk => [:dff_xbar_type, :soclk]
  port [:dff_xbar_type, :dout] => :dff_xbar_type_dout
  port [:dff_xbar_type, :scan_out] => :dff_xbar_type_scanout

  instance :dff_unit_sel_pa_type, GktIpcCtlMsffCtlMacroWidth4
  port :ipc_unit_sel_l1 => [:dff_unit_sel_pa_type, :din]
  port :l1clk => [:dff_unit_sel_pa_type, :l1clk]
  port :dff_unit_sel_pa_type_scanin => [:dff_unit_sel_pa_type, :scan_in]
  port :siclk => [:dff_unit_sel_pa_type, :siclk]
  port :soclk => [:dff_unit_sel_pa_type, :soclk]
  port [:dff_unit_sel_pa_type, :dout] => :dff_unit_sel_pa_type_dout
  port [:dff_unit_sel_pa_type, :scan_out] => :dff_unit_sel_pa_type_scanout

  instance :dff_unit_ndrop_pa, GktIpcCtlMsffCtlMacroWidth4
  port :dff_unit_ndrop_pa_din => [:dff_unit_ndrop_pa, :din]
  port :l1clk => [:dff_unit_ndrop_pa, :l1clk]
  port :dff_unit_ndrop_pa_scanin => [:dff_unit_ndrop_pa, :scan_in]
  port :siclk => [:dff_unit_ndrop_pa, :siclk]
  port :soclk => [:dff_unit_ndrop_pa, :soclk]
  port [:dff_unit_ndrop_pa, :dout] => :dff_unit_ndrop_pa_dout
  port [:dff_unit_ndrop_pa, :scan_out] => :dff_unit_ndrop_pa_scanout

  instance :dff_req_drop_lat, GktIpcCtlMsffCtlMacroWidth1
  port :req_dropped => [:dff_req_drop_lat, :din]
  port :l1clk => [:dff_req_drop_lat, :l1clk]
  port :dff_req_drop_lat_scanin => [:dff_req_drop_lat, :scan_in]
  port :siclk => [:dff_req_drop_lat, :siclk]
  port :soclk => [:dff_req_drop_lat, :soclk]
  port [:dff_req_drop_lat, :dout] => :req_dropped_lat
  port [:dff_req_drop_lat, :scan_out] => :dff_req_drop_lat_scanout

  instance :dff_req_drop_latx, GktIpcCtlMsffCtlMacroWidth1
  port :req_dropped_ => [:dff_req_drop_latx, :din]
  port :l1clk => [:dff_req_drop_latx, :l1clk]
  port :dff_req_drop_latx_scanin => [:dff_req_drop_latx, :scan_in]
  port :siclk => [:dff_req_drop_latx, :siclk]
  port :soclk => [:dff_req_drop_latx, :soclk]
  port [:dff_req_drop_latx, :dout] => :req_dropped_lat_
  port [:dff_req_drop_latx, :scan_out] => :dff_req_drop_latx_scanout

  instance :dff_dropreg_valid, GktIpcCtlMsffCtlMacroWidth4
  port :ipc_dropreg_valid => [:dff_dropreg_valid, :din]
  port :l1clk => [:dff_dropreg_valid, :l1clk]
  port :dff_dropreg_valid_scanin => [:dff_dropreg_valid, :scan_in]
  port :siclk => [:dff_dropreg_valid, :siclk]
  port :soclk => [:dff_dropreg_valid, :soclk]
  port [:dff_dropreg_valid, :dout] => :dff_dropreg_valid_dout
  port [:dff_dropreg_valid, :scan_out] => :dff_dropreg_valid_scanout

  instance :dff_dropreg0, GktIpcCtlMsffCtlMacroWidth9
  port :dropreg0_in => [:dff_dropreg0, :din]
  port :l1clk => [:dff_dropreg0, :l1clk]
  port :dff_dropreg0_scanin => [:dff_dropreg0, :scan_in]
  port :siclk => [:dff_dropreg0, :siclk]
  port :soclk => [:dff_dropreg0, :soclk]
  port [:dff_dropreg0, :dout] => :dff_dropreg0_dout
  port [:dff_dropreg0, :scan_out] => :dff_dropreg0_scanout

  instance :dff_dropreg1, GktIpcCtlMsffCtlMacroWidth9
  port :dropreg1_in => [:dff_dropreg1, :din]
  port :l1clk => [:dff_dropreg1, :l1clk]
  port :dff_dropreg1_scanin => [:dff_dropreg1, :scan_in]
  port :siclk => [:dff_dropreg1, :siclk]
  port :soclk => [:dff_dropreg1, :soclk]
  port [:dff_dropreg1, :dout] => :dff_dropreg1_dout
  port [:dff_dropreg1, :scan_out] => :dff_dropreg1_scanout

  instance :dff_dropreg2, GktIpcCtlMsffCtlMacroWidth9
  port :dropreg2_in => [:dff_dropreg2, :din]
  port :l1clk => [:dff_dropreg2, :l1clk]
  port :dff_dropreg2_scanin => [:dff_dropreg2, :scan_in]
  port :siclk => [:dff_dropreg2, :siclk]
  port :soclk => [:dff_dropreg2, :soclk]
  port [:dff_dropreg2, :dout] => :dff_dropreg2_dout
  port [:dff_dropreg2, :scan_out] => :dff_dropreg2_scanout

  instance :dff_dropreg3, GktIpcCtlMsffCtlMacroWidth9
  port :dropreg3_in => [:dff_dropreg3, :din]
  port :l1clk => [:dff_dropreg3, :l1clk]
  port :dff_dropreg3_scanin => [:dff_dropreg3, :scan_in]
  port :siclk => [:dff_dropreg3, :siclk]
  port :soclk => [:dff_dropreg3, :soclk]
  port [:dff_dropreg3, :dout] => :dff_dropreg3_dout
  port [:dff_dropreg3, :scan_out] => :dff_dropreg3_scanout

  instance :dff_req_pa, GktIpcCtlMsffCtlMacroWidth9
  port :op_req_l1 => [:dff_req_pa, :din]
  port :l1clk => [:dff_req_pa, :l1clk]
  port :dff_req_pa_scanin => [:dff_req_pa, :scan_in]
  port :siclk => [:dff_req_pa, :siclk]
  port :soclk => [:dff_req_pa, :soclk]
  port [:dff_req_pa, :dout] => :dff_req_pa_dout
  port [:dff_req_pa, :scan_out] => :dff_req_pa_scanout

  instance :dff_atm_pa, GktIpcCtlMsffCtlMacroWidth9
  port :atm_pq => [:dff_atm_pa, :din]
  port :l1clk => [:dff_atm_pa, :l1clk]
  port :dff_atm_pa_scanin => [:dff_atm_pa, :scan_in]
  port :siclk => [:dff_atm_pa, :siclk]
  port :soclk => [:dff_atm_pa, :soclk]
  port [:dff_atm_pa, :dout] => :dff_atm_pa_dout
  port [:dff_atm_pa, :scan_out] => :dff_atm_pa_scanout

  instance :pqm0, GktPqmCtl
  port :l1clk => [:pqm0, :l1clk]
  port :pqm0_scanin => [:pqm0, :scan_in]
  port :spc_aclk => [:pqm0, :spc_aclk]
  port :spc_bclk => [:pqm0, :spc_bclk]
  port [:pqm0, :scan_out] => :pqm0_scanout
  port [:pqm0, :pqm_req_drop] => :pqm0_pqm_req_drop
  port [:pqm0, :pqm_empty] => :pqm0_pqm_empty
  port :pqm0_spc_pcx_req_pq => [:pqm0, :spc_pcx_req_pq]
  port :pqm0_pcx_grant => [:pqm0, :pcx_grant]

  instance :pqm1, GktPqmCtl
  port :l1clk => [:pqm1, :l1clk]
  port :pqm1_scanin => [:pqm1, :scan_in]
  port :spc_aclk => [:pqm1, :spc_aclk]
  port :spc_bclk => [:pqm1, :spc_bclk]
  port [:pqm1, :scan_out] => :pqm1_scanout
  port [:pqm1, :pqm_req_drop] => :pqm1_pqm_req_drop
  port [:pqm1, :pqm_empty] => :pqm1_pqm_empty
  port :pqm1_spc_pcx_req_pq => [:pqm1, :spc_pcx_req_pq]
  port :pqm1_pcx_grant => [:pqm1, :pcx_grant]

  instance :pqm2, GktPqmCtl
  port :l1clk => [:pqm2, :l1clk]
  port :pqm2_scanin => [:pqm2, :scan_in]
  port :spc_aclk => [:pqm2, :spc_aclk]
  port :spc_bclk => [:pqm2, :spc_bclk]
  port [:pqm2, :scan_out] => :pqm2_scanout
  port [:pqm2, :pqm_req_drop] => :pqm2_pqm_req_drop
  port [:pqm2, :pqm_empty] => :pqm2_pqm_empty
  port :pqm2_spc_pcx_req_pq => [:pqm2, :spc_pcx_req_pq]
  port :pqm2_pcx_grant => [:pqm2, :pcx_grant]

  instance :pqm3, GktPqmCtl
  port :l1clk => [:pqm3, :l1clk]
  port :pqm3_scanin => [:pqm3, :scan_in]
  port :spc_aclk => [:pqm3, :spc_aclk]
  port :spc_bclk => [:pqm3, :spc_bclk]
  port [:pqm3, :scan_out] => :pqm3_scanout
  port [:pqm3, :pqm_req_drop] => :pqm3_pqm_req_drop
  port [:pqm3, :pqm_empty] => :pqm3_pqm_empty
  port :pqm3_spc_pcx_req_pq => [:pqm3, :spc_pcx_req_pq]
  port :pqm3_pcx_grant => [:pqm3, :pcx_grant]

  instance :pqm4, GktPqmCtl
  port :l1clk => [:pqm4, :l1clk]
  port :pqm4_scanin => [:pqm4, :scan_in]
  port :spc_aclk => [:pqm4, :spc_aclk]
  port :spc_bclk => [:pqm4, :spc_bclk]
  port [:pqm4, :scan_out] => :pqm4_scanout
  port [:pqm4, :pqm_req_drop] => :pqm4_pqm_req_drop
  port [:pqm4, :pqm_empty] => :pqm4_pqm_empty
  port :pqm4_spc_pcx_req_pq => [:pqm4, :spc_pcx_req_pq]
  port :pqm4_pcx_grant => [:pqm4, :pcx_grant]

  instance :pqm5, GktPqmCtl
  port :l1clk => [:pqm5, :l1clk]
  port :pqm5_scanin => [:pqm5, :scan_in]
  port :spc_aclk => [:pqm5, :spc_aclk]
  port :spc_bclk => [:pqm5, :spc_bclk]
  port [:pqm5, :scan_out] => :pqm5_scanout
  port [:pqm5, :pqm_req_drop] => :pqm5_pqm_req_drop
  port [:pqm5, :pqm_empty] => :pqm5_pqm_empty
  port :pqm5_spc_pcx_req_pq => [:pqm5, :spc_pcx_req_pq]
  port :pqm5_pcx_grant => [:pqm5, :pcx_grant]

  instance :pqm6, GktPqmCtl
  port :l1clk => [:pqm6, :l1clk]
  port :pqm6_scanin => [:pqm6, :scan_in]
  port :spc_aclk => [:pqm6, :spc_aclk]
  port :spc_bclk => [:pqm6, :spc_bclk]
  port [:pqm6, :scan_out] => :pqm6_scanout
  port [:pqm6, :pqm_req_drop] => :pqm6_pqm_req_drop
  port [:pqm6, :pqm_empty] => :pqm6_pqm_empty
  port :pqm6_spc_pcx_req_pq => [:pqm6, :spc_pcx_req_pq]
  port :pqm6_pcx_grant => [:pqm6, :pcx_grant]

  instance :pqm7, GktPqmCtl
  port :l1clk => [:pqm7, :l1clk]
  port :pqm7_scanin => [:pqm7, :scan_in]
  port :spc_aclk => [:pqm7, :spc_aclk]
  port :spc_bclk => [:pqm7, :spc_bclk]
  port [:pqm7, :scan_out] => :pqm7_scanout
  port [:pqm7, :pqm_req_drop] => :pqm7_pqm_req_drop
  port [:pqm7, :pqm_empty] => :pqm7_pqm_empty
  port :pqm7_spc_pcx_req_pq => [:pqm7, :spc_pcx_req_pq]
  port :pqm7_pcx_grant => [:pqm7, :pcx_grant]

  instance :pqm8, GktPqmCtl
  port :l1clk => [:pqm8, :l1clk]
  port :pqm8_scanin => [:pqm8, :scan_in]
  port :spc_aclk => [:pqm8, :spc_aclk]
  port :spc_bclk => [:pqm8, :spc_bclk]
  port [:pqm8, :scan_out] => :pqm8_scanout
  port [:pqm8, :pqm_req_drop] => :pqm8_pqm_req_drop
  port [:pqm8, :pqm_empty] => :pqm8_pqm_empty
  port :pqm8_spc_pcx_req_pq => [:pqm8, :spc_pcx_req_pq]
  port :pqm8_pcx_grant => [:pqm8, :pcx_grant]

  instance :spares, GktIpcCtlSpareCtlMacroNum5
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    sel8_pa8_in <= ((((ba67 & ba45) & ba23) & ba01) | (~pm))
    _sel8_pa7_in_1 = ((((((pm & ba67) & (~ba45)) & ba23) & (~ba01)) | ((((pm & (~ba67)) & ba45) & ba23) & (~ba01))) | ((((pm & ba67) & (~ba45)) & (~ba23)) & ba01))
    sel8_pa7_in <= (_sel8_pa7_in_1 | ((((pm & (~ba67)) & ba45) & (~ba23)) & ba01))
    _sel8_1_in_2 = (((((pm & ba67) & (~ba23)) & (~ba01)) | (((pm & ba45) & (~ba23)) & (~ba01))) | (((pm & ba67) & ba45) & (~ba01)))
    sel8_1_in <= (_sel8_1_in_2 | (((pm & ba67) & ba45) & (~ba23)))
    sel7_pa7_in <= ((((ba67 & ba45) | (ba23 & ba01)) | (ba67 & ba01)) | (~pm))
    sel7_pa7b_in <= ((((pm & (~ba67)) & ba45) & ba23) & (~ba01))
    sel7_1_in <= ((((pm & ba67) & (~ba45)) & (~ba01)) | (((pm & (~ba45)) & ba23) & (~ba01)))
    v0_ifu_in <= (((v0_ifu & (~ifu_shift)) | ifu_l15_valid) | v1_ifu)
    v1_ifu_in <= (((v1_ifu & (~ifu_shift)) | (v1_ifu & ifu_l15_valid)) | ((v0_ifu & ifu_l15_valid) & (~ifu_shift)))
    ipc_v0_ifu_new <= ((~v0_ifu) | ((v0_ifu & (~v1_ifu)) & ifu_shift))
    ipc_v0_ifu_shft <= (v1_ifu & ifu_shift)
    ipc_v0_ifu_hold <= (v0_ifu & (~ifu_shift))
    ipc_v1_ifu_new <= (((~v1_ifu) | ifu_shift) & v1_ifu_in)
    ipc_v1_ifu_hold <= ((v1_ifu & (~ifu_shift)) | (~v1_ifu_in))
    ifu_eff_addr_8 <= (((sel8_pa8 & ifu_l15_addr8_6[2]) | (sel8_pa7 & ifu_l15_addr8_6[1])) | sel8_1)
    ifu_eff_addr_7 <= (((sel7_pa7 & ifu_l15_addr8_6[1]) | (sel7_pa7b & (~ifu_l15_addr8_6[1]))) | sel7_1)
    ifu_l15_io <= (ifu_l15_addr39_37[2] & (~((~ifu_l15_addr39_37[1]) & ifu_l15_addr39_37[0])))
    _v0_ifu_req_in_3 = (((ipc_v0_ifu_new & ifu_l15_valid).replicate(9) & ifu_l15_bank) | (ipc_v0_ifu_shft.replicate(9) & v1_ifu_req))
    v0_ifu_req_in <= (_v0_ifu_req_in_3 | (ipc_v0_ifu_hold.replicate(9) & v0_ifu_req))
    v1_ifu_req_in <= (((ipc_v1_ifu_new & ifu_l15_valid).replicate(9) & ifu_l15_bank) | (ipc_v1_ifu_hold.replicate(9) & v1_ifu_req))
    v0_mmu_in <= (((v0_mmu & (~mmu_shift)) | mmu_l15_valid) | v1_mmu)
    v1_mmu_in <= (((v1_mmu & (~mmu_shift)) | (v1_mmu & mmu_l15_valid)) | ((v0_mmu & mmu_l15_valid) & (~mmu_shift)))
    ipc_v0_mmu_new <= ((~v0_mmu) | ((v0_mmu & (~v1_mmu)) & mmu_shift))
    ipc_v0_mmu_shft <= (v1_mmu & mmu_shift)
    ipc_v0_mmu_hold <= (v0_mmu & (~mmu_shift))
    ipc_v1_mmu_new <= (((~v1_mmu) | mmu_shift) & v1_mmu_in)
    ipc_v1_mmu_hold <= ((v1_mmu & (~mmu_shift)) | (~v1_mmu_in))
    mmu_eff_addr_8 <= (((sel8_pa8 & mmu_l15_addr8_6[2]) | (sel8_pa7 & mmu_l15_addr8_6[1])) | sel8_1)
    mmu_eff_addr_7 <= (((sel7_pa7 & mmu_l15_addr8_6[1]) | (sel7_pa7b & (~mmu_l15_addr8_6[1]))) | sel7_1)
    mmu_l15_io <= (mmu_l15_addr39_37[2] & (~((~mmu_l15_addr39_37[1]) & mmu_l15_addr39_37[0])))
    _v0_mmu_req_in_4 = (((ipc_v0_mmu_new & mmu_l15_valid).replicate(9) & mmu_l15_bank) | (ipc_v0_mmu_shft.replicate(9) & v1_mmu_req))
    v0_mmu_req_in <= (_v0_mmu_req_in_4 | (ipc_v0_mmu_hold.replicate(9) & v0_mmu_req))
    v1_mmu_req_in <= (((ipc_v1_mmu_new & mmu_l15_valid).replicate(9) & mmu_l15_bank) | (ipc_v1_mmu_hold.replicate(9) & v1_mmu_req))
    v0_lsu_in <= (((v0_lsu & (~lsu_shift)) | lsu_l15_valid) | v1_lsu)
    v1_lsu_in <= (((v1_lsu & (~lsu_shift)) | (v1_lsu & lsu_l15_valid)) | ((v0_lsu & lsu_l15_valid) & (~lsu_shift)))
    ipc_v0_lsu_new <= ((~v0_lsu) | ((v0_lsu & (~v1_lsu)) & lsu_shift))
    ipc_v0_lsu_shft <= (v1_lsu & lsu_shift)
    ipc_v0_lsu_hold <= (v0_lsu & (~lsu_shift))
    ipc_v1_lsu_new <= (((~v1_lsu) | lsu_shift) & v1_lsu_in)
    ipc_v1_lsu_hold <= ((v1_lsu & (~lsu_shift)) | (~v1_lsu_in))
    v0_lsu_lock_in <= ((((ipc_v0_lsu_new & lsu_l15_lock) & lsu_l15_valid) | (ipc_v0_lsu_shft & v1_lsu_lock)) | (ipc_v0_lsu_hold & v0_lsu_lock))
    v1_lsu_lock_in <= (((ipc_v1_lsu_new & lsu_l15_lock) & lsu_l15_valid) | (ipc_v1_lsu_hold & v1_lsu_lock))
    lsu_eff_addr_8 <= (((sel8_pa8 & lsu_l15_addr8_6[2]) | (sel8_pa7 & lsu_l15_addr8_6[1])) | sel8_1)
    lsu_eff_addr_7 <= (((sel7_pa7 & lsu_l15_addr8_6[1]) | (sel7_pa7b & (~lsu_l15_addr8_6[1]))) | sel7_1)
    lsu_l15_io <= (lsu_l15_addr39_37[2] & (~((~lsu_l15_addr39_37[1]) & lsu_l15_addr39_37[0])))
    _v0_lsu_req_in_5 = (((ipc_v0_lsu_new & lsu_l15_valid).replicate(9) & lsu_l15_bank) | (ipc_v0_lsu_shft.replicate(9) & v1_lsu_req))
    v0_lsu_req_in <= (_v0_lsu_req_in_5 | (ipc_v0_lsu_hold.replicate(9) & v0_lsu_req))
    v1_lsu_req_in <= (((ipc_v1_lsu_new & lsu_l15_valid).replicate(9) & lsu_l15_bank) | (ipc_v1_lsu_hold.replicate(9) & v1_lsu_req))
    v0_spu_in <= (((v0_spu & (~spu_shift)) | spu_l15_valid) | v1_spu)
    v1_spu_in <= (((v1_spu & (~spu_shift)) | (v1_spu & spu_l15_valid)) | ((v0_spu & spu_l15_valid) & (~spu_shift)))
    ipc_v0_spu_new <= ((~v0_spu) | ((v0_spu & (~v1_spu)) & spu_shift))
    ipc_v0_spu_shft <= (v1_spu & spu_shift)
    ipc_v0_spu_hold <= (v0_spu & (~spu_shift))
    ipc_v1_spu_new <= (((~v1_spu) | spu_shift) & v1_spu_in)
    ipc_v1_spu_hold <= ((v1_spu & (~spu_shift)) | (~v1_spu_in))
    spu_eff_addr_8 <= (((sel8_pa8 & spu_l15_addr8_6[2]) | (sel8_pa7 & spu_l15_addr8_6[1])) | sel8_1)
    spu_eff_addr_7 <= (((sel7_pa7 & spu_l15_addr8_6[1]) | (sel7_pa7b & (~spu_l15_addr8_6[1]))) | sel7_1)
    spu_l15_io <= (spu_l15_addr39_37[2] & (~((~spu_l15_addr39_37[1]) & spu_l15_addr39_37[0])))
    _v0_spu_req_in_6 = (((ipc_v0_spu_new & spu_l15_valid).replicate(9) & spu_l15_bank) | (ipc_v0_spu_shft.replicate(9) & v1_spu_req))
    v0_spu_req_in <= (_v0_spu_req_in_6 | (ipc_v0_spu_hold.replicate(9) & v0_spu_req))
    v1_spu_req_in <= (((ipc_v1_spu_new & spu_l15_valid).replicate(9) & spu_l15_bank) | (ipc_v1_spu_hold.replicate(9) & v1_spu_req))
    f_im_in <= ((((f_im & (~sel_ifu_l1)) | sel_mmu_l1) | force_ifu) & (~force_mmu))
    f_ls_in <= ((((f_ls & (~sel_lsu_l1)) | sel_spu_l1) | force_lsu) & (~force_spu))
    f_i_in <= ((((f_i & (~sel_ifu_mmu_l1)) | sel_lsu_spu_l1) | force_ifu_mmu) & (~force_lsu_spu))
    ifu_v <= (v0_ifu_in | ipc_dropreg_valid_0_0)
    mmu_v <= (v0_mmu_in | ipc_dropreg_valid_1_1)
    lsu_v <= (v0_lsu_in | ipc_dropreg_valid_2_2)
    spu_v <= (v0_spu_in | ipc_dropreg_valid_3_3)
    _ipc_sel_ifu_7 = (((((ifu_v & (~mmu_v)) & (~lsu_v)) & (~spu_v)) & (~lock_acc)) | ((((f_im_in & ifu_v) & (~lsu_v)) & (~spu_v)) & (~lock_acc)))
    ipc_sel_ifu <= ((_ipc_sel_ifu_7 | (((f_i_in & ifu_v) & (~mmu_v)) & (~lock_acc))) | (((f_i_in & f_im_in) & ifu_v) & (~lock_acc)))
    _ipc_sel_mmu_8 = ((((((~ifu_v) & mmu_v) & (~lsu_v)) & (~spu_v)) & (~lock_acc)) | (((((~f_im_in) & mmu_v) & (~lsu_v)) & (~spu_v)) & (~lock_acc)))
    ipc_sel_mmu <= ((_ipc_sel_mmu_8 | (((f_i_in & (~ifu_v)) & mmu_v) & (~lock_acc))) | (((f_i_in & (~f_im_in)) & mmu_v) & (~lock_acc)))
    _ipc_sel_lsu_9 = ((((((~ifu_v) & (~mmu_v)) & lsu_v) & (~spu_v)) | (((f_ls_in & (~ifu_v)) & (~mmu_v)) & lsu_v)) | (((~f_i_in) & lsu_v) & (~spu_v)))
    ipc_sel_lsu <= ((_ipc_sel_lsu_9 | (((~f_i_in) & f_ls_in) & lsu_v)) | (lsu_v & lock_acc))
    _ipc_sel_spu_10 = ((((((~ifu_v) & (~mmu_v)) & (~lsu_v)) & spu_v) & (~lock_acc)) | (((((~f_ls_in) & (~ifu_v)) & (~mmu_v)) & spu_v) & (~lock_acc)))
    ipc_sel_spu <= ((_ipc_sel_spu_10 | ((((~f_i_in) & (~lsu_v)) & spu_v) & (~lock_acc))) | ((((~f_i_in) & (~f_ls_in)) & spu_v) & (~lock_acc)))
    ipc_sel_ifu_mmu <= (ipc_sel_ifu | ipc_sel_mmu)
    ipc_sel_lsu_spu <= (ipc_sel_lsu | ipc_sel_spu)
    lock_acc_in <= (((ipc_sel_lsu & v0_lsu_lock_in) | lock_acc) & (~(ipc_sel_lsu & (~v0_lsu_lock_in))))
    unit_sel_li <= cat(ipc_sel_spu, ipc_sel_lsu, ipc_sel_mmu, ipc_sel_ifu)
    pcxbuf_empty <= (pqm_empty & (~op_req_l1))
    kill_lsu_atm_req <= ((v0_lsu_lock_in.replicate(9) & v0_lsu_req_in) & (~pcxbuf_empty))
    kill_lsu_req <= reduce_or(kill_lsu_atm_req)
    _atm_req_li_11 = (((ipc_sel_lsu & v0_lsu_lock_in) & (~(ipc_dropreg_valid_2_2 & (~sel_lsu_l1)))).replicate(9) & v0_lsu_req_in)
    atm_req_li <= (_atm_req_li_11 & pcxbuf_empty)
    sel_repeat_li <= ((((ipc_sel_ifu & sel_ifu_l1) | (ipc_sel_mmu & sel_mmu_l1)) | (ipc_sel_lsu & sel_lsu_l1)) | (ipc_sel_spu & sel_spu_l1))
    _sel_nrepeat_drop_li_12 = (((ipc_sel_ifu & (~sel_ifu_l1)) & ipc_dropreg_valid_0_0) | ((ipc_sel_mmu & (~sel_mmu_l1)) & ipc_dropreg_valid_1_1))
    sel_nrepeat_drop_li <= ((_sel_nrepeat_drop_li_12 | ((ipc_sel_lsu & (~sel_lsu_l1)) & ipc_dropreg_valid_2_2)) | ((ipc_sel_spu & (~sel_spu_l1)) & ipc_dropreg_valid_3_3))
    _sel_nrepeat_ndrop_li_13 = (((ipc_sel_ifu & (~sel_ifu_l1)) & (~ipc_dropreg_valid_0_0)) | ((ipc_sel_mmu & (~sel_mmu_l1)) & (~ipc_dropreg_valid_1_1)))
    sel_nrepeat_ndrop_li <= ((_sel_nrepeat_ndrop_li_13 | ((ipc_sel_lsu & (~sel_lsu_l1)) & (~ipc_dropreg_valid_2_2))) | ((ipc_sel_spu & (~sel_spu_l1)) & (~ipc_dropreg_valid_3_3)))
    sel_nrepeat_drop_unused <= sel_nrepeat_drop_li
    sel_nrepeat_ndrop_unused <= sel_nrepeat_ndrop_li
    _req_nrepeat_drop_li_14 = ((((ipc_sel_ifu & (~sel_ifu_l1)) & ipc_dropreg_valid_0_0).replicate(9) & dropreg0) | (((ipc_sel_mmu & (~sel_mmu_l1)) & ipc_dropreg_valid_1_1).replicate(9) & dropreg1))
    _req_nrepeat_drop_li_15 = (_req_nrepeat_drop_li_14 | (((ipc_sel_lsu & (~sel_lsu_l1)) & ipc_dropreg_valid_2_2).replicate(9) & dropreg2))
    req_nrepeat_drop_li <= (_req_nrepeat_drop_li_15 | (((ipc_sel_spu & (~sel_spu_l1)) & ipc_dropreg_valid_3_3).replicate(9) & dropreg3))
    _req_nrepeat_ndrop_li_16 = ((((ipc_sel_ifu & (~sel_ifu_l1)) & (~ipc_dropreg_valid_0_0)).replicate(9) & v0_ifu_req_in) | (((ipc_sel_mmu & (~sel_mmu_l1)) & (~ipc_dropreg_valid_1_1)).replicate(9) & v0_mmu_req_in))
    _req_nrepeat_ndrop_li_17 = ((((ipc_sel_lsu & (~sel_lsu_l1)) & (~ipc_dropreg_valid_2_2)).replicate(9) & v0_lsu_req_in) & (~kill_lsu_atm_req))
    req_nrepeat_ndrop_li <= ((_req_nrepeat_ndrop_li_16 | (_req_nrepeat_ndrop_li_17 & (~atm_pq))) | (((ipc_sel_spu & (~sel_spu_l1)) & (~ipc_dropreg_valid_3_3)).replicate(9) & v0_spu_req_in))
    req_repeat_drop_li <= (sel_repeat_li.replicate(9) & op_req_l1)
    _req_repeat_ndrop_li_18 = (((ipc_sel_ifu & sel_ifu_l1).replicate(9) & v0_ifu_req_in) | ((ipc_sel_mmu & sel_mmu_l1).replicate(9) & v0_mmu_req_in))
    _req_repeat_ndrop_li_19 = (_req_repeat_ndrop_li_18 | ((((ipc_sel_lsu & sel_lsu_l1).replicate(9) & v0_lsu_req_in) & (~kill_lsu_atm_req)) & (~atm_pq)))
    req_repeat_ndrop_li <= (_req_repeat_ndrop_li_19 | ((ipc_sel_spu & sel_spu_l1).replicate(9) & v0_spu_req_in))
    ifu_grant_li <= ((ipc_sel_ifu & v0_ifu_in) & (~(ipc_dropreg_valid_0_0 & (~sel_ifu_l1))))
    mmu_grant_li <= ((ipc_sel_mmu & v0_mmu_in) & (~(ipc_dropreg_valid_1_1 & (~sel_mmu_l1))))
    lsu_grant_li <= (((ipc_sel_lsu & v0_lsu_in) & (~kill_lsu_req)) & (~(ipc_dropreg_valid_2_2 & (~sel_lsu_l1))))
    spu_grant_li <= ((ipc_sel_spu & v0_spu_in) & (~(ipc_dropreg_valid_3_3 & (~sel_spu_l1))))
    l15_ifu_grant <= (ifu_grant_l1 & ifu_ndropped_pa)
    l15_mmu_grant <= (mmu_grant_l1 & mmu_ndropped_pa)
    l15_lsu_grant <= (lsu_grant_l1 & lsu_ndropped_pa)
    l15_spu_grant <= (spu_grant_l1 & spu_ndropped_pa)
    ifu_shift <= l15_ifu_grant
    mmu_shift <= l15_mmu_grant
    lsu_shift <= l15_lsu_grant
    spu_shift <= l15_spu_grant
    ipc_unit_sel_l1 <= cat(sel_spu_l1, sel_lsu_l1, sel_mmu_l1, sel_ifu_l1)
    req_dropped <= reduce_or(pqm_req_drop)
    req_dropped_ <= (~reduce_or(pqm_req_drop))
    ipc_dropreg_wen <= (~ipc_dropreg_valid)
    dropreg0_in <= ((sel_ifu_l1.replicate(9) & op_req_l1) | ((~sel_ifu_l1).replicate(9) & dropreg0))
    dropreg1_in <= ((sel_mmu_l1.replicate(9) & op_req_l1) | ((~sel_mmu_l1).replicate(9) & dropreg1))
    dropreg2_in <= ((sel_lsu_l1.replicate(9) & op_req_l1) | ((~sel_lsu_l1).replicate(9) & dropreg2))
    dropreg3_in <= ((sel_spu_l1.replicate(9) & op_req_l1) | ((~sel_spu_l1).replicate(9) & dropreg3))
    _op_req_l1_20 = ((req_dropped_lat.replicate(9) & ipc_req_repeat_drop_l1) | (req_dropped_lat_.replicate(9) & ipc_req_repeat_ndrop_l1))
    op_req_l1 <= ((_op_req_l1_20 | req_nrepeat_drop_l1) | req_nrepeat_ndrop_l1)
    _ipc_op_req_li_21 = ((req_dropped.replicate(9) & req_repeat_drop_li) | (req_dropped_.replicate(9) & req_repeat_ndrop_li))
    ipc_op_req_li <= ((_ipc_op_req_li_21 | req_nrepeat_drop_li) | req_nrepeat_ndrop_li)
    atm_pq <= (ipc_atm_l1 & (~(ipc_unit_sel_pa[2] & req_dropped_lat)).replicate(9))
    ipc_atm_req_li <= (atm_req_li & (~(sel_lsu_l1 & req_dropped)).replicate(9))
    req_pq <= (op_req_l1 | atm_pa)
    ipc_pq_valid <= reduce_or(req_pq)
    ipc_pq_clken <= (ipc_pq_valid | (~gkt_pmen))
    ifu_ndropped_l1 <= (~(sel_ifu_l1 & req_dropped))
    mmu_ndropped_l1 <= (~(sel_mmu_l1 & req_dropped))
    lsu_ndropped_l1 <= (~(sel_lsu_l1 & req_dropped))
    spu_ndropped_l1 <= (~(sel_spu_l1 & req_dropped))
    ipc_sel_ndrop_ifu_l1 <= (sel_ifu_l1 & (~ipc_dropreg_valid_0_0))
    ipc_sel_ndrop_mmu_l1 <= (sel_mmu_l1 & (~ipc_dropreg_valid_1_1))
    ipc_sel_ndrop_lsu_l1 <= (sel_lsu_l1 & (~ipc_dropreg_valid_2_2))
    ipc_sel_ndrop_spu_l1 <= (sel_spu_l1 & (~ipc_dropreg_valid_3_3))
    ipc_sel_drop_ifu_l1 <= (sel_ifu_l1 & ipc_dropreg_valid_0_0)
    ipc_sel_drop_mmu_l1 <= (sel_mmu_l1 & ipc_dropreg_valid_1_1)
    ipc_sel_drop_lsu_l1 <= (sel_lsu_l1 & ipc_dropreg_valid_2_2)
    ipc_sel_drop_spu_l1 <= (sel_spu_l1 & ipc_dropreg_valid_3_3)
    ifu_dropped_pa <= (ipc_unit_sel_pa[0] & req_dropped_lat)
    mmu_dropped_pa <= (ipc_unit_sel_pa[1] & req_dropped_lat)
    lsu_dropped_pa <= (ipc_unit_sel_pa[2] & req_dropped_lat)
    spu_dropped_pa <= (ipc_unit_sel_pa[3] & req_dropped_lat)
    ifu_success_pa <= (ipc_unit_sel_pa[0] & (~req_dropped_lat))
    mmu_success_pa <= (ipc_unit_sel_pa[1] & (~req_dropped_lat))
    lsu_success_pa <= (ipc_unit_sel_pa[2] & (~req_dropped_lat))
    spu_success_pa <= (ipc_unit_sel_pa[3] & (~req_dropped_lat))
    inc_ifu <= (ifu_dropped_pa & (~max_count_reached))
    clear_ifu <= ifu_success_pa
    hold_ifu <= ((~inc_ifu) & (~clear_ifu))
    _ifu_drop_cnt_22 = ((inc_ifu.replicate(3) & (ifu_drop_cnt_lat + lit(1, width: 3)).resize(3)) | (clear_ifu.replicate(3) & lit(0, width: 3)))
    ifu_drop_cnt <= (_ifu_drop_cnt_22 | (hold_ifu.replicate(3) & ifu_drop_cnt_lat))
    inc_mmu <= (mmu_dropped_pa & (~max_count_reached))
    clear_mmu <= mmu_success_pa
    hold_mmu <= ((~inc_mmu) & (~clear_mmu))
    _mmu_drop_cnt_23 = ((inc_mmu.replicate(3) & (mmu_drop_cnt_lat + lit(1, width: 3)).resize(3)) | (clear_mmu.replicate(3) & lit(0, width: 3)))
    mmu_drop_cnt <= (_mmu_drop_cnt_23 | (hold_mmu.replicate(3) & mmu_drop_cnt_lat))
    inc_lsu <= (lsu_dropped_pa & (~max_count_reached))
    clear_lsu <= lsu_success_pa
    hold_lsu <= ((~inc_lsu) & (~clear_lsu))
    _lsu_drop_cnt_24 = ((inc_lsu.replicate(3) & (lsu_drop_cnt_lat + lit(1, width: 3)).resize(3)) | (clear_lsu.replicate(3) & lit(0, width: 3)))
    lsu_drop_cnt <= (_lsu_drop_cnt_24 | (hold_lsu.replicate(3) & lsu_drop_cnt_lat))
    inc_spu <= (spu_dropped_pa & (~max_count_reached))
    clear_spu <= spu_success_pa
    hold_spu <= ((~inc_spu) & (~clear_spu))
    _spu_drop_cnt_25 = ((inc_spu.replicate(3) & (spu_drop_cnt_lat + lit(1, width: 3)).resize(3)) | (clear_spu.replicate(3) & lit(0, width: 3)))
    spu_drop_cnt <= (_spu_drop_cnt_25 | (hold_spu.replicate(3) & spu_drop_cnt_lat))
    _max_count_reached_in_26 = (((ifu_drop_cnt == lit(7, width: 3)) | (mmu_drop_cnt == lit(7, width: 3))) | (lsu_drop_cnt == lit(7, width: 3)))
    max_count_reached_in <= (_max_count_reached_in_26 | (spu_drop_cnt == lit(7, width: 3)))
    force_ifu_in <= (ifu_drop_cnt == lit(7, width: 3))
    force_mmu_in <= (mmu_drop_cnt == lit(7, width: 3))
    force_lsu_in <= (lsu_drop_cnt == lit(7, width: 3))
    force_spu_in <= (spu_drop_cnt == lit(7, width: 3))
    force_ifu_mmu_in <= (force_ifu_in | force_mmu_in)
    force_lsu_spu_in <= (force_lsu_in | force_spu_in)
    ifetch_pkt <= ipd_optype[7]
    dload_pkt <= (((((~ipd_optype[7]) & (~ipd_optype[6])) & (~ipd_optype[5])) & (~ipd_optype[4])) & (~ipd_optype[3]))
    dstore_pkt <= (((((~ipd_optype[7]) & (~ipd_optype[6])) & (~ipd_optype[5])) & (~ipd_optype[4])) & ipd_optype[3])
    sload_pkt <= (((((~ipd_optype[7]) & (~ipd_optype[6])) & ipd_optype[5]) & (~ipd_optype[4])) & (~ipd_optype[3]))
    sstore_pkt <= (((((~ipd_optype[7]) & (~ipd_optype[6])) & ipd_optype[5]) & (~ipd_optype[4])) & ipd_optype[3])
    mmu_pkt <= (ipd_optype[6] & (~ipd_optype[3]))
    ma_pkt <= ipd_optype[8]
    _pcx_pkt_27 = (((dload_pkt.replicate(3) & lit(0, width: 3)) | (dstore_pkt.replicate(3) & lit(1, width: 3))) | ((sload_pkt & (~ma_pkt)).replicate(3) & lit(2, width: 3)))
    _pcx_pkt_28 = ((_pcx_pkt_27 | ((sstore_pkt & (~ma_pkt)).replicate(3) & lit(3, width: 3))) | (mmu_pkt.replicate(3) & lit(4, width: 3)))
    _pcx_pkt_29 = ((_pcx_pkt_28 | (ifetch_pkt.replicate(3) & lit(5, width: 3))) | ((sload_pkt & ma_pkt).replicate(3) & lit(6, width: 3)))
    pcx_pkt <= (_pcx_pkt_29 | ((sstore_pkt & ma_pkt).replicate(3) & lit(7, width: 3)))
    tid_pkt <= ipd_optype[2..0]
    valid_pkt <= (reduce_or(req_pa) & (~req_dropped_lat))
    xbar_optype <= cat(valid_pkt, tid_pkt, pcx_pkt)
    pcx_grant_lb <= ((~lbist_run).replicate(9) & pcx_grant)
    pmen_reg_scanin <= scan_in
    dff_ncu_pb_scanin <= pmen_reg_scanout
    dff_pb_sel_scanin <= dff_ncu_pb_scanout
    dff_ifu_req_v0_scanin <= dff_pb_sel_scanout
    dff_ifu_req_v1_scanin <= dff_ifu_req_v0_scanout
    dff_ifu_v0_scanin <= dff_ifu_req_v1_scanout
    dff_ifu_v1_scanin <= dff_ifu_v0_scanout
    dff_mmu_req_v0_scanin <= dff_ifu_v1_scanout
    dff_mmu_req_v1_scanin <= dff_mmu_req_v0_scanout
    dff_mmu_v0_scanin <= dff_mmu_req_v1_scanout
    dff_mmu_v1_scanin <= dff_mmu_v0_scanout
    dff_lsu_req_v0_scanin <= dff_mmu_v1_scanout
    dff_lsu_req_v1_scanin <= dff_lsu_req_v0_scanout
    dff_lsu_v0_scanin <= dff_lsu_req_v1_scanout
    dff_lsu_v1_scanin <= dff_lsu_v0_scanout
    dff_lsu_lock_v0_scanin <= dff_lsu_v1_scanout
    dff_lsu_lock_v1_scanin <= dff_lsu_lock_v0_scanout
    dff_spu_req_v0_scanin <= dff_lsu_lock_v1_scanout
    dff_spu_req_v1_scanin <= dff_spu_req_v0_scanout
    dff_spu_v0_scanin <= dff_spu_req_v1_scanout
    dff_spu_v1_scanin <= dff_spu_v0_scanout
    lock_reg_scanin <= dff_spu_v1_scanout
    favori_reg_scanin <= lock_reg_scanout
    favorim_reg_scanin <= favori_reg_scanout
    favorls_reg_scanin <= favorim_reg_scanout
    sel_reg_scanin <= favorls_reg_scanout
    grant_reg_scanin <= sel_reg_scanout
    l1_atm_req_reg_scanin <= grant_reg_scanout
    req_nrepeat_drop_reg_scanin <= l1_atm_req_reg_scanout
    req_nrepeat_ndrop_reg_scanin <= req_nrepeat_drop_reg_scanout
    req_repeat_drop_reg_scanin <= req_nrepeat_ndrop_reg_scanout
    req_repeat_ndrop_reg_scanin <= req_repeat_drop_reg_scanout
    drop_cnt_scanin <= req_repeat_ndrop_reg_scanout
    force_req_scanin <= drop_cnt_scanout
    dff_xbar_type_scanin <= force_req_scanout
    dff_unit_sel_pa_type_scanin <= dff_xbar_type_scanout
    dff_unit_ndrop_pa_scanin <= dff_unit_sel_pa_type_scanout
    dff_req_drop_lat_scanin <= dff_unit_ndrop_pa_scanout
    dff_req_drop_latx_scanin <= dff_req_drop_lat_scanout
    dff_dropreg_valid_scanin <= dff_req_drop_latx_scanout
    dff_dropreg0_scanin <= dff_dropreg_valid_scanout
    dff_dropreg1_scanin <= dff_dropreg0_scanout
    dff_dropreg2_scanin <= dff_dropreg1_scanout
    dff_dropreg3_scanin <= dff_dropreg2_scanout
    dff_req_pa_scanin <= dff_dropreg3_scanout
    dff_atm_pa_scanin <= dff_req_pa_scanout
    pqm0_scanin <= dff_atm_pa_scanout
    pqm1_scanin <= pqm0_scanout
    pqm2_scanin <= pqm1_scanout
    pqm3_scanin <= pqm2_scanout
    pqm4_scanin <= pqm3_scanout
    pqm5_scanin <= pqm4_scanout
    pqm6_scanin <= pqm5_scanout
    pqm7_scanin <= pqm6_scanout
    pqm8_scanin <= pqm7_scanout
    spares_scanin <= pqm8_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    dff_ncu_pb_din <= cat(ncu_pm_ff, ncu_ba01_ff, ncu_ba23_ff, ncu_ba45_ff, ncu_ba67_ff)
    ba67 <= dff_ncu_pb_dout[0]
    ba45 <= dff_ncu_pb_dout[1]
    ba23 <= dff_ncu_pb_dout[2]
    ba01 <= dff_ncu_pb_dout[3]
    pm <= dff_ncu_pb_dout[4]
    dff_pb_sel_din <= cat(sel8_pa8_in, sel8_pa7_in, sel8_1_in, sel7_pa7_in, sel7_pa7b_in, sel7_1_in)
    sel7_1 <= dff_pb_sel_dout[0]
    sel7_pa7b <= dff_pb_sel_dout[1]
    sel7_pa7 <= dff_pb_sel_dout[2]
    sel8_1 <= dff_pb_sel_dout[3]
    sel8_pa7 <= dff_pb_sel_dout[4]
    sel8_pa8 <= dff_pb_sel_dout[5]
    v0_ifu_req <= dff_ifu_req_v0_dout
    v1_ifu_req <= dff_ifu_req_v1_dout
    v0_mmu_req <= dff_mmu_req_v0_dout
    v1_mmu_req <= dff_mmu_req_v1_dout
    v0_lsu_req <= dff_lsu_req_v0_dout
    v1_lsu_req <= dff_lsu_req_v1_dout
    v0_spu_req <= dff_spu_req_v0_dout
    v1_spu_req <= dff_spu_req_v1_dout
    sel_reg_din <= cat(ipc_sel_ifu, ipc_sel_mmu, ipc_sel_lsu, ipc_sel_spu, ipc_sel_ifu_mmu, ipc_sel_lsu_spu)
    sel_lsu_spu_l1 <= sel_reg_dout[0]
    sel_ifu_mmu_l1 <= sel_reg_dout[1]
    sel_spu_l1 <= sel_reg_dout[2]
    sel_lsu_l1 <= sel_reg_dout[3]
    sel_mmu_l1 <= sel_reg_dout[4]
    sel_ifu_l1 <= sel_reg_dout[5]
    grant_reg_din <= cat(ifu_grant_li, mmu_grant_li, lsu_grant_li, spu_grant_li)
    spu_grant_l1 <= grant_reg_dout[0]
    lsu_grant_l1 <= grant_reg_dout[1]
    mmu_grant_l1 <= grant_reg_dout[2]
    ifu_grant_l1 <= grant_reg_dout[3]
    ipc_atm_l1 <= l1_atm_req_reg_dout
    req_nrepeat_drop_l1 <= req_nrepeat_drop_reg_dout
    req_nrepeat_ndrop_l1 <= req_nrepeat_ndrop_reg_dout
    ipc_req_repeat_drop_l1 <= req_repeat_drop_reg_dout
    ipc_req_repeat_ndrop_l1 <= req_repeat_ndrop_reg_dout
    drop_cnt_din <= cat(max_count_reached_in, ifu_drop_cnt, mmu_drop_cnt, lsu_drop_cnt, spu_drop_cnt)
    spu_drop_cnt_lat <= drop_cnt_dout[2..0]
    lsu_drop_cnt_lat <= drop_cnt_dout[5..3]
    mmu_drop_cnt_lat <= drop_cnt_dout[8..6]
    ifu_drop_cnt_lat <= drop_cnt_dout[11..9]
    max_count_reached <= drop_cnt_dout[12]
    force_req_din <= cat(force_ifu_in, force_mmu_in, force_lsu_in, force_spu_in, force_ifu_mmu_in, force_lsu_spu_in)
    force_lsu_spu <= force_req_dout[0]
    force_ifu_mmu <= force_req_dout[1]
    force_spu <= force_req_dout[2]
    force_lsu <= force_req_dout[3]
    force_mmu <= force_req_dout[4]
    force_ifu <= force_req_dout[5]
    l15_pmu_xbar_optype <= dff_xbar_type_dout
    ipc_unit_sel_pa <= dff_unit_sel_pa_type_dout
    dff_unit_ndrop_pa_din <= cat(ifu_ndropped_l1, mmu_ndropped_l1, lsu_ndropped_l1, spu_ndropped_l1)
    spu_ndropped_pa <= dff_unit_ndrop_pa_dout[0]
    lsu_ndropped_pa <= dff_unit_ndrop_pa_dout[1]
    mmu_ndropped_pa <= dff_unit_ndrop_pa_dout[2]
    ifu_ndropped_pa <= dff_unit_ndrop_pa_dout[3]
    ipc_dropreg_valid_pa <= dff_dropreg_valid_dout
    dropreg0 <= dff_dropreg0_dout
    dropreg1 <= dff_dropreg1_dout
    dropreg2 <= dff_dropreg2_dout
    dropreg3 <= dff_dropreg3_dout
    req_pa <= dff_req_pa_dout
    atm_pa <= dff_atm_pa_dout
    pqm0_spc_pcx_req_pq <= req_pq[0]
    pqm0_pcx_grant <= pcx_grant_lb[0]
    pqm1_spc_pcx_req_pq <= req_pq[1]
    pqm1_pcx_grant <= pcx_grant_lb[1]
    pqm2_spc_pcx_req_pq <= req_pq[2]
    pqm2_pcx_grant <= pcx_grant_lb[2]
    pqm3_spc_pcx_req_pq <= req_pq[3]
    pqm3_pcx_grant <= pcx_grant_lb[3]
    pqm4_spc_pcx_req_pq <= req_pq[4]
    pqm4_pcx_grant <= pcx_grant_lb[4]
    pqm5_spc_pcx_req_pq <= req_pq[5]
    pqm5_pcx_grant <= pcx_grant_lb[5]
    pqm6_spc_pcx_req_pq <= req_pq[6]
    pqm6_pcx_grant <= pcx_grant_lb[6]
    pqm7_spc_pcx_req_pq <= req_pq[7]
    pqm7_pcx_grant <= pcx_grant_lb[7]
    pqm8_spc_pcx_req_pq <= req_pq[8]
    pqm8_pcx_grant <= pcx_grant_lb[8]
    ifu_l15_bank_0_0 <= ((((~ifu_l15_io) & (~ifu_eff_addr_8)) & (~ifu_eff_addr_7)) & (~ifu_l15_addr8_6[0]))
    ifu_l15_bank_1_1 <= ((((~ifu_l15_io) & (~ifu_eff_addr_8)) & (~ifu_eff_addr_7)) & ifu_l15_addr8_6[0])
    ifu_l15_bank_2_2 <= ((((~ifu_l15_io) & (~ifu_eff_addr_8)) & ifu_eff_addr_7) & (~ifu_l15_addr8_6[0]))
    ifu_l15_bank_3_3 <= ((((~ifu_l15_io) & (~ifu_eff_addr_8)) & ifu_eff_addr_7) & ifu_l15_addr8_6[0])
    ifu_l15_bank_4_4 <= ((((~ifu_l15_io) & ifu_eff_addr_8) & (~ifu_eff_addr_7)) & (~ifu_l15_addr8_6[0]))
    ifu_l15_bank_5_5 <= ((((~ifu_l15_io) & ifu_eff_addr_8) & (~ifu_eff_addr_7)) & ifu_l15_addr8_6[0])
    ifu_l15_bank_6_6 <= ((((~ifu_l15_io) & ifu_eff_addr_8) & ifu_eff_addr_7) & (~ifu_l15_addr8_6[0]))
    ifu_l15_bank_7_7 <= ((((~ifu_l15_io) & ifu_eff_addr_8) & ifu_eff_addr_7) & ifu_l15_addr8_6[0])
    ifu_l15_bank <= cat(
      ifu_l15_io, ifu_l15_bank_7_7, ifu_l15_bank_6_6, ifu_l15_bank_5_5, ifu_l15_bank_4_4,
      ifu_l15_bank_3_3, ifu_l15_bank_2_2, ifu_l15_bank_1_1, ifu_l15_bank_0_0
    )
    mmu_l15_bank_0_0 <= ((((~mmu_l15_io) & (~mmu_eff_addr_8)) & (~mmu_eff_addr_7)) & (~mmu_l15_addr8_6[0]))
    mmu_l15_bank_1_1 <= ((((~mmu_l15_io) & (~mmu_eff_addr_8)) & (~mmu_eff_addr_7)) & mmu_l15_addr8_6[0])
    mmu_l15_bank_2_2 <= ((((~mmu_l15_io) & (~mmu_eff_addr_8)) & mmu_eff_addr_7) & (~mmu_l15_addr8_6[0]))
    mmu_l15_bank_3_3 <= ((((~mmu_l15_io) & (~mmu_eff_addr_8)) & mmu_eff_addr_7) & mmu_l15_addr8_6[0])
    mmu_l15_bank_4_4 <= ((((~mmu_l15_io) & mmu_eff_addr_8) & (~mmu_eff_addr_7)) & (~mmu_l15_addr8_6[0]))
    mmu_l15_bank_5_5 <= ((((~mmu_l15_io) & mmu_eff_addr_8) & (~mmu_eff_addr_7)) & mmu_l15_addr8_6[0])
    mmu_l15_bank_6_6 <= ((((~mmu_l15_io) & mmu_eff_addr_8) & mmu_eff_addr_7) & (~mmu_l15_addr8_6[0]))
    mmu_l15_bank_7_7 <= ((((~mmu_l15_io) & mmu_eff_addr_8) & mmu_eff_addr_7) & mmu_l15_addr8_6[0])
    mmu_l15_bank <= cat(
      mmu_l15_io, mmu_l15_bank_7_7, mmu_l15_bank_6_6, mmu_l15_bank_5_5, mmu_l15_bank_4_4,
      mmu_l15_bank_3_3, mmu_l15_bank_2_2, mmu_l15_bank_1_1, mmu_l15_bank_0_0
    )
    lsu_l15_bank_0_0 <= ((((~lsu_l15_io) & (~lsu_eff_addr_8)) & (~lsu_eff_addr_7)) & (~lsu_l15_addr8_6[0]))
    lsu_l15_bank_1_1 <= ((((~lsu_l15_io) & (~lsu_eff_addr_8)) & (~lsu_eff_addr_7)) & lsu_l15_addr8_6[0])
    lsu_l15_bank_2_2 <= ((((~lsu_l15_io) & (~lsu_eff_addr_8)) & lsu_eff_addr_7) & (~lsu_l15_addr8_6[0]))
    lsu_l15_bank_3_3 <= ((((~lsu_l15_io) & (~lsu_eff_addr_8)) & lsu_eff_addr_7) & lsu_l15_addr8_6[0])
    lsu_l15_bank_4_4 <= ((((~lsu_l15_io) & lsu_eff_addr_8) & (~lsu_eff_addr_7)) & (~lsu_l15_addr8_6[0]))
    lsu_l15_bank_5_5 <= ((((~lsu_l15_io) & lsu_eff_addr_8) & (~lsu_eff_addr_7)) & lsu_l15_addr8_6[0])
    lsu_l15_bank_6_6 <= ((((~lsu_l15_io) & lsu_eff_addr_8) & lsu_eff_addr_7) & (~lsu_l15_addr8_6[0]))
    lsu_l15_bank_7_7 <= ((((~lsu_l15_io) & lsu_eff_addr_8) & lsu_eff_addr_7) & lsu_l15_addr8_6[0])
    lsu_l15_bank <= cat(
      lsu_l15_io, lsu_l15_bank_7_7, lsu_l15_bank_6_6, lsu_l15_bank_5_5, lsu_l15_bank_4_4,
      lsu_l15_bank_3_3, lsu_l15_bank_2_2, lsu_l15_bank_1_1, lsu_l15_bank_0_0
    )
    spu_l15_bank_0_0 <= ((((~spu_l15_io) & (~spu_eff_addr_8)) & (~spu_eff_addr_7)) & (~spu_l15_addr8_6[0]))
    spu_l15_bank_1_1 <= ((((~spu_l15_io) & (~spu_eff_addr_8)) & (~spu_eff_addr_7)) & spu_l15_addr8_6[0])
    spu_l15_bank_2_2 <= ((((~spu_l15_io) & (~spu_eff_addr_8)) & spu_eff_addr_7) & (~spu_l15_addr8_6[0]))
    spu_l15_bank_3_3 <= ((((~spu_l15_io) & (~spu_eff_addr_8)) & spu_eff_addr_7) & spu_l15_addr8_6[0])
    spu_l15_bank_4_4 <= ((((~spu_l15_io) & spu_eff_addr_8) & (~spu_eff_addr_7)) & (~spu_l15_addr8_6[0]))
    spu_l15_bank_5_5 <= ((((~spu_l15_io) & spu_eff_addr_8) & (~spu_eff_addr_7)) & spu_l15_addr8_6[0])
    spu_l15_bank_6_6 <= ((((~spu_l15_io) & spu_eff_addr_8) & spu_eff_addr_7) & (~spu_l15_addr8_6[0]))
    spu_l15_bank_7_7 <= ((((~spu_l15_io) & spu_eff_addr_8) & spu_eff_addr_7) & spu_l15_addr8_6[0])
    spu_l15_bank <= cat(
      spu_l15_io, spu_l15_bank_7_7, spu_l15_bank_6_6, spu_l15_bank_5_5, spu_l15_bank_4_4,
      spu_l15_bank_3_3, spu_l15_bank_2_2, spu_l15_bank_1_1, spu_l15_bank_0_0
    )
    ipc_dropreg_valid_0_0 <= ((req_dropped_lat & ipc_unit_sel_pa[0]) | (ipc_dropreg_valid_pa[0] & (~(ipc_unit_sel_pa[0] & req_dropped_lat_))))
    ipc_dropreg_valid_1_1 <= ((req_dropped_lat & ipc_unit_sel_pa[1]) | (ipc_dropreg_valid_pa[1] & (~(ipc_unit_sel_pa[1] & req_dropped_lat_))))
    ipc_dropreg_valid_2_2 <= ((req_dropped_lat & ipc_unit_sel_pa[2]) | (ipc_dropreg_valid_pa[2] & (~(ipc_unit_sel_pa[2] & req_dropped_lat_))))
    ipc_dropreg_valid_3_3 <= ((req_dropped_lat & ipc_unit_sel_pa[3]) | (ipc_dropreg_valid_pa[3] & (~(ipc_unit_sel_pa[3] & req_dropped_lat_))))
    ipc_dropreg_valid <= cat(ipc_dropreg_valid_3_3, ipc_dropreg_valid_2_2, ipc_dropreg_valid_1_1, ipc_dropreg_valid_0_0)
    pqm_req_drop <= cat(
      pqm8_pqm_req_drop, pqm7_pqm_req_drop, pqm6_pqm_req_drop, pqm5_pqm_req_drop, pqm4_pqm_req_drop,
      pqm3_pqm_req_drop, pqm2_pqm_req_drop, pqm1_pqm_req_drop, pqm0_pqm_req_drop
    )
    pqm_empty <= cat(
      pqm8_pqm_empty, pqm7_pqm_empty, pqm6_pqm_empty, pqm5_pqm_empty, pqm4_pqm_empty, pqm3_pqm_empty,
      pqm2_pqm_empty, pqm1_pqm_empty, pqm0_pqm_empty
    )
  end
end
