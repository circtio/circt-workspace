# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_cmu_lsi_ctl.v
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

# design/sys/iop/spc/ifu/rtl/ifu_cmu_lsi_ctl.v:35 (fixed configuration)
class IfuCmuLsiCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_cmu_lsi_ctl"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :const_cpuid, width: 3
  input :mct_early_req
  input :ftu_cmiss, width: 8
  input :ftu_rep_way, width: 3
  input :ftu_thrx_un_cacheable
  input :ifu_l15_addr, width: 6
  input :csm_valid_req, width: 8
  input :l15_spc_data1, width: 128
  input :l15_spc_cpkt, width: 18
  input :l15_ifu_valid
  input :l15_ifu_grant
  input :lsu_ifu_ld_index, width: 6
  input :cmu_fill_paddr, width: 3
  input :mdp_lsi_nc_bit
  input :mdp_lsi_inv_bit
  input :mdp_lsi_rway, width: 3
  input :lsu_ifu_cmu_pmen
  output :lsc_fill_rtn1
  output :lsc_fill_rtn2
  output :lsc_req_sel, width: 8
  output :lsc_pending_req
  output :lsc_l15_valid, width: 8
  output :lsc_data_sel, width: 8
  output :cmu_any_data_ready
  output :cmu_any_un_cacheable
  output :cmu_data_ready, width: 8
  output :cmu_inst0_v
  output :cmu_inst1_v
  output :cmu_inst2_v
  output :cmu_inst3_v
  output :cmu_icache_invalidate
  output :cmu_icache_invalidate_way, width: 3
  output :cmu_icache_invalidate_index, width: 6
  output :cmu_evic_invalidate
  output :cmu_icache_inv_way1, width: 3
  output :cmu_inval_ack, width: 8
  output :cmu_l2_err, width: 2
  output :cmu_l2miss
  output :ifu_l15_valid
  output :ifu_l15_cpkt, width: 8
  output :lsc_clken
  output :ifu_lsu_if_vld
  output :ifu_lsu_if_tid, width: 3
  output :ifu_lsu_if_addr, width: 6
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :go_to_l15_empty
  wire :l15_one_buff_state
  wire :l15_empty_state
  wire :leave_l15_empty
  wire :next_l15_empty
  wire :next_l15_empty_
  wire :empty_state_reg_scanin
  wire :empty_state_reg_scanout
  wire :l15_empty_state_
  wire :go_to_l15_one_buff
  wire :l15_hold_state
  wire :leave_l15_one_buff
  wire :next_l15_one_buff
  wire :one_buff_state_reg_scanin
  wire :one_buff_state_reg_scanout
  wire :go_to_l15_hold
  wire :leave_l15_hold
  wire :next_l15_hold
  wire :l15_hold_state_reg_scanin
  wire :l15_hold_state_reg_scanout
  wire :gkt_room_avail_in
  wire :csm_rqv, width: 8
  wire :lsc_early_req
  wire :req_sel_tid, width: 3
  wire :cmiss_tid, width: 3
  wire :ifu_l15_valid_in
  wire :lsc_l15_valid_in, width: 8
  wire :ifu_l15_tid_in, width: 3
  wire :ifu_l15_rway_in, width: 3
  wire :ifu_l15_nc_in
  wire :ifu_l15_inv_in
  wire :tg0_selected_in
  wire :tg1_selected_in
  wire :ifu_l15_valid_reg_scanin
  wire :ifu_l15_valid_reg_scanout
  wire :tg0_selected
  wire :tg1_selected
  wire :lsc_l15_valid_reg_scanin
  wire :lsc_l15_valid_reg_scanout
  wire :lsc_l15_pre_valid, width: 8
  wire :lsc_req_sel_reg_scanin
  wire :lsc_req_sel_reg_scanout
  wire :lsc_req_sel_lat, width: 8
  wire :lsc_cpkt_reg_scanin
  wire :lsc_cpkt_reg_scanout
  wire :cpuid, width: 3
  wire :ifu_l15_rway, width: 3
  wire :ifu_l15_nc
  wire :ifu_l15_inv
  wire :ifu_l15_tid, width: 3
  wire :ifu_lsu_lat_scanin
  wire :ifu_lsu_lat_scanout
  wire :favor_tg1_in
  wire :favor_tg1
  wire :favour_bit_reg_scanin
  wire :favour_bit_reg_scanout
  wire :thr_ptr0, width: 4
  wire :thr_ptr0_lat, width: 4
  wire :thr_ptr0_lat_0_
  wire :thr_ptr1, width: 4
  wire :thr_ptr1_lat, width: 4
  wire :thr_ptr1_lat_4_
  wire :thr_ptr0_0_
  wire :thr_ptr1_4_
  wire :ptr0_reg_scanin
  wire :ptr0_reg_scanout
  wire :ptr1_reg_scanin
  wire :ptr1_reg_scanout
  wire :req_bit, width: 8
  wire :tg0_valid
  wire :tg1_valid
  wire :sel_tg1
  wire :reg_pmen_scanin
  wire :reg_pmen_scanout
  wire :ifu_pmen
  wire :l15_rtn_type, width: 4
  wire :fill_return
  wire :cmu_nc_f4b
  wire :second_pkt
  wire :second_pkt_in
  wire :sec_pkt_lat_scanin
  wire :sec_pkt_lat_scanout
  wire :cmu_l2_err_pkt1_in, width: 2
  wire :stg_r1_lat0_scanin
  wire :stg_r1_lat0_scanout
  wire :cmu_l2_err_pkt1, width: 2
  wire :cmu_l2miss_in
  wire :cmu_inst0_v_in
  wire :cmu_inst1_v_in
  wire :cmu_inst2_v_in
  wire :cmu_inst3_v_in
  wire :cmu_inst_reg_scanin
  wire :cmu_inst_reg_scanout
  wire :store_inval_vector, width: 32
  wire :evic_inv_vec_0, width: 32
  wire :evic_inv_vec_1, width: 32
  wire :take_strm_store_ack
  wire :take_store_ack
  wire :take_inval_ack
  wire :take_load_return
  wire :take_evic_inv
  wire :cmu_inval_ack_din, width: 8
  wire :inv_vector, width: 4
  wire :evic_i_inv_0_true
  wire :evic_inv_way0, width: 3
  wire :evic_i_inv_1_true
  wire :evic_inv_way1, width: 3
  wire :str_strm_invalidate
  wire :cross_invalidate
  wire :evic_invalidate_w0
  wire :evic_invalidate_w1
  wire :evic_invalidate_w01
  wire :evic_invalidate_any
  wire :evic_way0, width: 3
  wire :evic_index, width: 6
  wire :cmu_icache_invalidate_din
  wire :cmu_icache_invalidate_way_din, width: 3
  wire :cmu_icache_invalidate_index_din, width: 6
  wire :cmu_evic_invalidate_din
  wire :cmu_icache_inv_way1_din, width: 3
  wire :stg_r1_lat_scanin
  wire :stg_r1_lat_scanout
  wire :l15_spc_data_55_32_unused, width: 24
  wire :l15_spc_data_111_96_unused, width: 16
  wire :l15_spc_data_121_117_unused, width: 5
  wire :l15_spc_data_127_125_unused, width: 3
  wire :l15_spc_cpkt_1_0_unused, width: 2
  wire :l15_spc_cpkt_13_unused
  wire :spares_so_0
  wire :spares_scanout
  wire :spares_scanin
  wire :out
  wire :q
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :ifu_l15_valid_reg_din, width: 3
  wire :ifu_l15_valid_reg_dout, width: 3
  wire :lsc_l15_valid_reg_dout, width: 8
  wire :lsc_req_sel_reg_dout, width: 8
  wire :lsc_cpkt_reg_din, width: 11
  wire :lsc_cpkt_reg_dout, width: 11
  wire :ifu_lsu_lat_din, width: 10
  wire :ifu_lsu_lat_dout, width: 10
  wire :ptr0_reg_din, width: 4
  wire :ptr0_reg_dout, width: 4
  wire :ptr1_reg_din, width: 4
  wire :ptr1_reg_dout, width: 4
  wire :stg_r1_lat0_dout, width: 2
  wire :cmu_inst_reg_din, width: 4
  wire :cmu_inst_reg_dout, width: 4
  wire :stg_r1_lat_din, width: 22
  wire :stg_r1_lat_dout, width: 22
  wire :spares_spare0_buf_32x_in
  wire :spares_spare0_nand3_8x_in0
  wire :spares_spare0_nand3_8x_in1
  wire :spares_spare0_nand3_8x_in2
  wire :spares_spare0_inv_8x_in
  wire :spares_spare0_aoi22_4x_in10
  wire :spares_spare0_aoi22_4x_in11
  wire :spares_spare0_aoi22_4x_in00
  wire :spares_spare0_aoi22_4x_in01
  wire :spares_spare0_buf_8x_in
  wire :spares_spare0_oai22_4x_in10
  wire :spares_spare0_oai22_4x_in11
  wire :spares_spare0_oai22_4x_in00
  wire :spares_spare0_oai22_4x_in01
  wire :spares_spare0_inv_16x_in
  wire :spares_spare0_nand2_16x_in0
  wire :spares_spare0_nand2_16x_in1
  wire :spares_spare0_nor3_4x_in0
  wire :spares_spare0_nor3_4x_in1
  wire :spares_spare0_nor3_4x_in2
  wire :spares_spare0_nand2_8x_in0
  wire :spares_spare0_nand2_8x_in1
  wire :spares_spare0_buf_16x_in
  wire :spares_spare0_nor2_16x_in0
  wire :spares_spare0_nor2_16x_in1
  wire :spares_spare0_inv_32x_in
  wire :spares_spare1_flop_d
  wire :spares_spare1_buf_32x_in
  wire :spares_spare1_nand3_8x_in0
  wire :spares_spare1_nand3_8x_in1
  wire :spares_spare1_nand3_8x_in2
  wire :spares_spare1_inv_8x_in
  wire :spares_spare1_aoi22_4x_in10
  wire :spares_spare1_aoi22_4x_in11
  wire :spares_spare1_aoi22_4x_in00
  wire :spares_spare1_aoi22_4x_in01
  wire :spares_spare1_buf_8x_in
  wire :spares_spare1_oai22_4x_in10
  wire :spares_spare1_oai22_4x_in11
  wire :spares_spare1_oai22_4x_in00
  wire :spares_spare1_oai22_4x_in01
  wire :spares_spare1_inv_16x_in
  wire :spares_spare1_nand2_16x_in0
  wire :spares_spare1_nand2_16x_in1
  wire :spares_spare1_nor3_4x_in0
  wire :spares_spare1_nor3_4x_in1
  wire :spares_spare1_nor3_4x_in2
  wire :spares_spare1_nand2_8x_in0
  wire :spares_spare1_nand2_8x_in1
  wire :spares_spare1_buf_16x_in
  wire :spares_spare1_nor2_16x_in0
  wire :spares_spare1_nor2_16x_in1
  wire :spares_spare1_inv_32x_in
  wire :req_sel_tid_0_0
  wire :req_sel_tid_1_1
  wire :req_sel_tid_2_2
  wire :cmiss_tid_0_0
  wire :cmiss_tid_1_1
  wire :cmiss_tid_2_2
  wire :req_bit_0_0
  wire :req_bit_1_1
  wire :req_bit_2_2
  wire :req_bit_3_3
  wire :req_bit_4_4
  wire :req_bit_5_5
  wire :req_bit_6_6
  wire :req_bit_7_7
  wire :cmu_data_ready_0_0
  wire :cmu_data_ready_1_1
  wire :cmu_data_ready_2_2
  wire :cmu_data_ready_3_3
  wire :cmu_data_ready_4_4
  wire :cmu_data_ready_5_5
  wire :cmu_data_ready_6_6
  wire :cmu_data_ready_7_7
  wire :cmu_l2_err_0_0
  wire :cmu_l2_err_1_1
  wire :lsc_data_sel_0_0
  wire :lsc_data_sel_1_1
  wire :lsc_data_sel_2_2
  wire :lsc_data_sel_3_3
  wire :lsc_data_sel_4_4
  wire :lsc_data_sel_5_5
  wire :lsc_data_sel_6_6
  wire :lsc_data_sel_7_7
  wire :cmu_inval_ack_din_0_0
  wire :cmu_inval_ack_din_1_1
  wire :cmu_inval_ack_din_2_2
  wire :cmu_inval_ack_din_3_3
  wire :cmu_inval_ack_din_4_4
  wire :cmu_inval_ack_din_5_5
  wire :cmu_inval_ack_din_6_6
  wire :cmu_inval_ack_din_7_7
  wire :inv_vector_0_0
  wire :inv_vector_1_1
  wire :inv_vector_2_2
  wire :inv_vector_3_3
  wire :evic_inv_way0_0_0
  wire :evic_inv_way0_1_1
  wire :evic_inv_way0_2_2
  wire :evic_inv_way1_0_0
  wire :evic_inv_way1_1_1
  wire :evic_inv_way1_2_2

  instance :clkgen, IfuCmuLsiCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :empty_state_reg, IfuCmuLsiCtlMsffCtlMacroWidth1
  port :next_l15_empty_ => [:empty_state_reg, :din]
  port :l1clk => [:empty_state_reg, :l1clk]
  port :empty_state_reg_scanin => [:empty_state_reg, :scan_in]
  port :siclk => [:empty_state_reg, :siclk]
  port :soclk => [:empty_state_reg, :soclk]
  port [:empty_state_reg, :dout] => :l15_empty_state_
  port [:empty_state_reg, :scan_out] => :empty_state_reg_scanout

  instance :one_buff_state_reg, IfuCmuLsiCtlMsffCtlMacroWidth1
  port :next_l15_one_buff => [:one_buff_state_reg, :din]
  port :l1clk => [:one_buff_state_reg, :l1clk]
  port :one_buff_state_reg_scanin => [:one_buff_state_reg, :scan_in]
  port :siclk => [:one_buff_state_reg, :siclk]
  port :soclk => [:one_buff_state_reg, :soclk]
  port [:one_buff_state_reg, :dout] => :l15_one_buff_state
  port [:one_buff_state_reg, :scan_out] => :one_buff_state_reg_scanout

  instance :l15_hold_state_reg, IfuCmuLsiCtlMsffCtlMacroWidth1
  port :next_l15_hold => [:l15_hold_state_reg, :din]
  port :l1clk => [:l15_hold_state_reg, :l1clk]
  port :l15_hold_state_reg_scanin => [:l15_hold_state_reg, :scan_in]
  port :siclk => [:l15_hold_state_reg, :siclk]
  port :soclk => [:l15_hold_state_reg, :soclk]
  port [:l15_hold_state_reg, :dout] => :l15_hold_state
  port [:l15_hold_state_reg, :scan_out] => :l15_hold_state_reg_scanout

  instance :ifu_l15_valid_reg, IfuCmuLsiCtlMsffCtlMacroWidth3
  port :ifu_l15_valid_reg_din => [:ifu_l15_valid_reg, :din]
  port :l1clk => [:ifu_l15_valid_reg, :l1clk]
  port :ifu_l15_valid_reg_scanin => [:ifu_l15_valid_reg, :scan_in]
  port :siclk => [:ifu_l15_valid_reg, :siclk]
  port :soclk => [:ifu_l15_valid_reg, :soclk]
  port [:ifu_l15_valid_reg, :dout] => :ifu_l15_valid_reg_dout
  port [:ifu_l15_valid_reg, :scan_out] => :ifu_l15_valid_reg_scanout

  instance :lsc_l15_valid_reg, IfuCmuLsiCtlMsffCtlMacroWidth8
  port :lsc_l15_valid_in => [:lsc_l15_valid_reg, :din]
  port :l1clk => [:lsc_l15_valid_reg, :l1clk]
  port :lsc_l15_valid_reg_scanin => [:lsc_l15_valid_reg, :scan_in]
  port :siclk => [:lsc_l15_valid_reg, :siclk]
  port :soclk => [:lsc_l15_valid_reg, :soclk]
  port [:lsc_l15_valid_reg, :dout] => :lsc_l15_valid_reg_dout
  port [:lsc_l15_valid_reg, :scan_out] => :lsc_l15_valid_reg_scanout

  instance :lsc_req_sel_reg, IfuCmuLsiCtlMsffCtlMacroWidth8
  port :lsc_req_sel => [:lsc_req_sel_reg, :din]
  port :l1clk => [:lsc_req_sel_reg, :l1clk]
  port :lsc_req_sel_reg_scanin => [:lsc_req_sel_reg, :scan_in]
  port :siclk => [:lsc_req_sel_reg, :siclk]
  port :soclk => [:lsc_req_sel_reg, :soclk]
  port [:lsc_req_sel_reg, :dout] => :lsc_req_sel_reg_dout
  port [:lsc_req_sel_reg, :scan_out] => :lsc_req_sel_reg_scanout

  instance :lsc_cpkt_reg, IfuCmuLsiCtlMsffCtlMacroWidth11
  port :lsc_cpkt_reg_din => [:lsc_cpkt_reg, :din]
  port :l1clk => [:lsc_cpkt_reg, :l1clk]
  port :lsc_cpkt_reg_scanin => [:lsc_cpkt_reg, :scan_in]
  port :siclk => [:lsc_cpkt_reg, :siclk]
  port :soclk => [:lsc_cpkt_reg, :soclk]
  port [:lsc_cpkt_reg, :dout] => :lsc_cpkt_reg_dout
  port [:lsc_cpkt_reg, :scan_out] => :lsc_cpkt_reg_scanout

  instance :ifu_lsu_lat, IfuCmuLsiCtlMsffCtlMacroWidth10
  port :ifu_lsu_lat_din => [:ifu_lsu_lat, :din]
  port :l1clk => [:ifu_lsu_lat, :l1clk]
  port :ifu_lsu_lat_scanin => [:ifu_lsu_lat, :scan_in]
  port :siclk => [:ifu_lsu_lat, :siclk]
  port :soclk => [:ifu_lsu_lat, :soclk]
  port [:ifu_lsu_lat, :dout] => :ifu_lsu_lat_dout
  port [:ifu_lsu_lat, :scan_out] => :ifu_lsu_lat_scanout

  instance :favour_bit_reg, IfuCmuLsiCtlMsffCtlMacroWidth1
  port :favor_tg1_in => [:favour_bit_reg, :din]
  port :l1clk => [:favour_bit_reg, :l1clk]
  port :favour_bit_reg_scanin => [:favour_bit_reg, :scan_in]
  port :siclk => [:favour_bit_reg, :siclk]
  port :soclk => [:favour_bit_reg, :soclk]
  port [:favour_bit_reg, :dout] => :favor_tg1
  port [:favour_bit_reg, :scan_out] => :favour_bit_reg_scanout

  instance :ptr0_reg, IfuCmuLsiCtlMsffCtlMacroWidth4
  port :ptr0_reg_din => [:ptr0_reg, :din]
  port :l1clk => [:ptr0_reg, :l1clk]
  port :ptr0_reg_scanin => [:ptr0_reg, :scan_in]
  port :siclk => [:ptr0_reg, :siclk]
  port :soclk => [:ptr0_reg, :soclk]
  port [:ptr0_reg, :dout] => :ptr0_reg_dout
  port [:ptr0_reg, :scan_out] => :ptr0_reg_scanout

  instance :ptr1_reg, IfuCmuLsiCtlMsffCtlMacroWidth4
  port :ptr1_reg_din => [:ptr1_reg, :din]
  port :l1clk => [:ptr1_reg, :l1clk]
  port :ptr1_reg_scanin => [:ptr1_reg, :scan_in]
  port :siclk => [:ptr1_reg, :siclk]
  port :soclk => [:ptr1_reg, :soclk]
  port [:ptr1_reg, :dout] => :ptr1_reg_dout
  port [:ptr1_reg, :scan_out] => :ptr1_reg_scanout

  instance :reg_pmen, IfuCmuLsiCtlMsffCtlMacroWidth1
  port :lsu_ifu_cmu_pmen => [:reg_pmen, :din]
  port :l1clk => [:reg_pmen, :l1clk]
  port :reg_pmen_scanin => [:reg_pmen, :scan_in]
  port :siclk => [:reg_pmen, :siclk]
  port :soclk => [:reg_pmen, :soclk]
  port [:reg_pmen, :dout] => :ifu_pmen
  port [:reg_pmen, :scan_out] => :reg_pmen_scanout

  instance :sec_pkt_lat, IfuCmuLsiCtlMsffCtlMacroWidth1
  port :second_pkt_in => [:sec_pkt_lat, :din]
  port :l1clk => [:sec_pkt_lat, :l1clk]
  port :sec_pkt_lat_scanin => [:sec_pkt_lat, :scan_in]
  port :siclk => [:sec_pkt_lat, :siclk]
  port :soclk => [:sec_pkt_lat, :soclk]
  port [:sec_pkt_lat, :dout] => :second_pkt
  port [:sec_pkt_lat, :scan_out] => :sec_pkt_lat_scanout

  instance :stg_r1_lat0, IfuCmuLsiCtlMsffCtlMacroWidth2
  port :cmu_l2_err_pkt1_in => [:stg_r1_lat0, :din]
  port :l1clk => [:stg_r1_lat0, :l1clk]
  port :stg_r1_lat0_scanin => [:stg_r1_lat0, :scan_in]
  port :siclk => [:stg_r1_lat0, :siclk]
  port :soclk => [:stg_r1_lat0, :soclk]
  port [:stg_r1_lat0, :dout] => :stg_r1_lat0_dout
  port [:stg_r1_lat0, :scan_out] => :stg_r1_lat0_scanout

  instance :cmu_inst_reg, IfuCmuLsiCtlMsffCtlMacroWidth4
  port :cmu_inst_reg_din => [:cmu_inst_reg, :din]
  port :l1clk => [:cmu_inst_reg, :l1clk]
  port :cmu_inst_reg_scanin => [:cmu_inst_reg, :scan_in]
  port :siclk => [:cmu_inst_reg, :siclk]
  port :soclk => [:cmu_inst_reg, :soclk]
  port [:cmu_inst_reg, :dout] => :cmu_inst_reg_dout
  port [:cmu_inst_reg, :scan_out] => :cmu_inst_reg_scanout

  instance :stg_r1_lat, IfuCmuLsiCtlMsffCtlMacroWidth22
  port :stg_r1_lat_din => [:stg_r1_lat, :din]
  port :l1clk => [:stg_r1_lat, :l1clk]
  port :stg_r1_lat_scanin => [:stg_r1_lat, :scan_in]
  port :siclk => [:stg_r1_lat, :siclk]
  port :soclk => [:stg_r1_lat, :soclk]
  port [:stg_r1_lat, :dout] => :stg_r1_lat_dout
  port [:stg_r1_lat, :scan_out] => :stg_r1_lat_scanout

  instance :spares_spare0_flop, ClSc1Msff8x
  port [:spares_spare0_flop, :q] => :cmu_l2miss
  port [:spares_spare0_flop, :so] => :spares_so_0
  port :cmu_l2miss_in => [:spares_spare0_flop, :d]
  port :l1clk => [:spares_spare0_flop, :l1clk]
  port :stg_r1_lat_scanout => [:spares_spare0_flop, :si]
  port :siclk => [:spares_spare0_flop, :siclk]
  port :soclk => [:spares_spare0_flop, :soclk]

  instance :spares_spare0_buf_32x, ClU1Buf32x
  port :spares_spare0_buf_32x_in => [:spares_spare0_buf_32x, :_in]

  instance :spares_spare0_nand3_8x, ClU1Nand38x
  port :spares_spare0_nand3_8x_in0 => [:spares_spare0_nand3_8x, :in0]
  port :spares_spare0_nand3_8x_in1 => [:spares_spare0_nand3_8x, :in1]
  port :spares_spare0_nand3_8x_in2 => [:spares_spare0_nand3_8x, :in2]

  instance :spares_spare0_inv_8x, ClU1Inv8x
  port :spares_spare0_inv_8x_in => [:spares_spare0_inv_8x, :_in]

  instance :spares_spare0_aoi22_4x, ClU1Aoi224x
  port :spares_spare0_aoi22_4x_in10 => [:spares_spare0_aoi22_4x, :in10]
  port :spares_spare0_aoi22_4x_in11 => [:spares_spare0_aoi22_4x, :in11]
  port :spares_spare0_aoi22_4x_in00 => [:spares_spare0_aoi22_4x, :in00]
  port :spares_spare0_aoi22_4x_in01 => [:spares_spare0_aoi22_4x, :in01]

  instance :spares_spare0_buf_8x, ClU1Buf8x
  port :spares_spare0_buf_8x_in => [:spares_spare0_buf_8x, :_in]

  instance :spares_spare0_oai22_4x, ClU1Oai224x
  port :spares_spare0_oai22_4x_in10 => [:spares_spare0_oai22_4x, :in10]
  port :spares_spare0_oai22_4x_in11 => [:spares_spare0_oai22_4x, :in11]
  port :spares_spare0_oai22_4x_in00 => [:spares_spare0_oai22_4x, :in00]
  port :spares_spare0_oai22_4x_in01 => [:spares_spare0_oai22_4x, :in01]

  instance :spares_spare0_inv_16x, ClU1Inv16x
  port :spares_spare0_inv_16x_in => [:spares_spare0_inv_16x, :_in]

  instance :spares_spare0_nand2_16x, ClU1Nand216x
  port :spares_spare0_nand2_16x_in0 => [:spares_spare0_nand2_16x, :in0]
  port :spares_spare0_nand2_16x_in1 => [:spares_spare0_nand2_16x, :in1]

  instance :spares_spare0_nor3_4x, ClU1Nor34x
  port :spares_spare0_nor3_4x_in0 => [:spares_spare0_nor3_4x, :in0]
  port :spares_spare0_nor3_4x_in1 => [:spares_spare0_nor3_4x, :in1]
  port :spares_spare0_nor3_4x_in2 => [:spares_spare0_nor3_4x, :in2]

  instance :spares_spare0_nand2_8x, ClU1Nand28x
  port :spares_spare0_nand2_8x_in0 => [:spares_spare0_nand2_8x, :in0]
  port :spares_spare0_nand2_8x_in1 => [:spares_spare0_nand2_8x, :in1]

  instance :spares_spare0_buf_16x, ClU1Buf16x
  port :spares_spare0_buf_16x_in => [:spares_spare0_buf_16x, :_in]

  instance :spares_spare0_nor2_16x, ClU1Nor216x
  port :spares_spare0_nor2_16x_in0 => [:spares_spare0_nor2_16x, :in0]
  port :spares_spare0_nor2_16x_in1 => [:spares_spare0_nor2_16x, :in1]

  instance :spares_spare0_inv_32x, ClU1Inv32x
  port :spares_spare0_inv_32x_in => [:spares_spare0_inv_32x, :_in]

  instance :spares_spare1_flop, ClSc1Msff8x
  port [:spares_spare1_flop, :q] => :q
  port [:spares_spare1_flop, :so] => :spares_scanout
  port :spares_spare1_flop_d => [:spares_spare1_flop, :d]
  port :l1clk => [:spares_spare1_flop, :l1clk]
  port :spares_so_0 => [:spares_spare1_flop, :si]
  port :siclk => [:spares_spare1_flop, :siclk]
  port :soclk => [:spares_spare1_flop, :soclk]

  instance :spares_spare1_buf_32x, ClU1Buf32x
  port :spares_spare1_buf_32x_in => [:spares_spare1_buf_32x, :_in]

  instance :spares_spare1_nand3_8x, ClU1Nand38x
  port :spares_spare1_nand3_8x_in0 => [:spares_spare1_nand3_8x, :in0]
  port :spares_spare1_nand3_8x_in1 => [:spares_spare1_nand3_8x, :in1]
  port :spares_spare1_nand3_8x_in2 => [:spares_spare1_nand3_8x, :in2]

  instance :spares_spare1_inv_8x, ClU1Inv8x
  port :spares_spare1_inv_8x_in => [:spares_spare1_inv_8x, :_in]

  instance :spares_spare1_aoi22_4x, ClU1Aoi224x
  port :spares_spare1_aoi22_4x_in10 => [:spares_spare1_aoi22_4x, :in10]
  port :spares_spare1_aoi22_4x_in11 => [:spares_spare1_aoi22_4x, :in11]
  port :spares_spare1_aoi22_4x_in00 => [:spares_spare1_aoi22_4x, :in00]
  port :spares_spare1_aoi22_4x_in01 => [:spares_spare1_aoi22_4x, :in01]

  instance :spares_spare1_buf_8x, ClU1Buf8x
  port :spares_spare1_buf_8x_in => [:spares_spare1_buf_8x, :_in]

  instance :spares_spare1_oai22_4x, ClU1Oai224x
  port :spares_spare1_oai22_4x_in10 => [:spares_spare1_oai22_4x, :in10]
  port :spares_spare1_oai22_4x_in11 => [:spares_spare1_oai22_4x, :in11]
  port :spares_spare1_oai22_4x_in00 => [:spares_spare1_oai22_4x, :in00]
  port :spares_spare1_oai22_4x_in01 => [:spares_spare1_oai22_4x, :in01]

  instance :spares_spare1_inv_16x, ClU1Inv16x
  port :spares_spare1_inv_16x_in => [:spares_spare1_inv_16x, :_in]

  instance :spares_spare1_nand2_16x, ClU1Nand216x
  port :spares_spare1_nand2_16x_in0 => [:spares_spare1_nand2_16x, :in0]
  port :spares_spare1_nand2_16x_in1 => [:spares_spare1_nand2_16x, :in1]

  instance :spares_spare1_nor3_4x, ClU1Nor34x
  port :spares_spare1_nor3_4x_in0 => [:spares_spare1_nor3_4x, :in0]
  port :spares_spare1_nor3_4x_in1 => [:spares_spare1_nor3_4x, :in1]
  port :spares_spare1_nor3_4x_in2 => [:spares_spare1_nor3_4x, :in2]

  instance :spares_spare1_nand2_8x, ClU1Nand28x
  port :spares_spare1_nand2_8x_in0 => [:spares_spare1_nand2_8x, :in0]
  port :spares_spare1_nand2_8x_in1 => [:spares_spare1_nand2_8x, :in1]

  instance :spares_spare1_buf_16x, ClU1Buf16x
  port :spares_spare1_buf_16x_in => [:spares_spare1_buf_16x, :_in]

  instance :spares_spare1_nor2_16x, ClU1Nor216x
  port :spares_spare1_nor2_16x_in0 => [:spares_spare1_nor2_16x, :in0]
  port :spares_spare1_nor2_16x_in1 => [:spares_spare1_nor2_16x, :in1]

  instance :spares_spare1_inv_32x, ClU1Inv32x
  port :spares_spare1_inv_32x_in => [:spares_spare1_inv_32x, :_in]

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    go_to_l15_empty <= (((l15_one_buff_state & l15_ifu_grant) & (~ifu_l15_valid)) | (l15_empty_state & (~ifu_l15_valid)))
    leave_l15_empty <= (l15_empty_state & ifu_l15_valid)
    next_l15_empty <= (go_to_l15_empty & (~leave_l15_empty))
    next_l15_empty_ <= (~next_l15_empty)
    l15_empty_state <= (~l15_empty_state_)
    _go_to_l15_one_buff_1 = ((((l15_hold_state & l15_ifu_grant) & (~ifu_l15_valid)) | (l15_empty_state & ifu_l15_valid)) | ((l15_one_buff_state & (~ifu_l15_valid)) & (~l15_ifu_grant)))
    go_to_l15_one_buff <= (_go_to_l15_one_buff_1 | ((l15_one_buff_state & ifu_l15_valid) & l15_ifu_grant))
    leave_l15_one_buff <= (((l15_one_buff_state & l15_ifu_grant) & (~ifu_l15_valid)) | ((l15_one_buff_state & (~l15_ifu_grant)) & ifu_l15_valid))
    next_l15_one_buff <= (go_to_l15_one_buff & (~leave_l15_one_buff))
    _go_to_l15_hold_2 = (((l15_one_buff_state & ifu_l15_valid) & (~l15_ifu_grant)) | ((l15_hold_state & ifu_l15_valid) & l15_ifu_grant))
    go_to_l15_hold <= (_go_to_l15_hold_2 | (l15_hold_state & (~l15_ifu_grant)))
    leave_l15_hold <= ((l15_hold_state & (~ifu_l15_valid)) & l15_ifu_grant)
    next_l15_hold <= (go_to_l15_hold & (~leave_l15_hold))
    gkt_room_avail_in <= (next_l15_empty | next_l15_one_buff)
    csm_rqv <= (csm_valid_req & (~lsc_l15_valid))
    lsc_pending_req <= reduce_or(csm_rqv)
    lsc_early_req <= mct_early_req
    ifu_l15_valid_in <= ((lsc_pending_req | lsc_early_req) & gkt_room_avail_in)
    lsc_l15_valid_in <= ((lsc_pending_req.replicate(8) & lsc_req_sel) | ((~lsc_pending_req).replicate(8) & ftu_cmiss))
    ifu_l15_tid_in <= ((lsc_pending_req.replicate(3) & req_sel_tid) | ((~lsc_pending_req).replicate(3) & cmiss_tid))
    ifu_l15_rway_in <= ((lsc_pending_req.replicate(3) & mdp_lsi_rway) | ((~lsc_pending_req).replicate(3) & ftu_rep_way))
    ifu_l15_nc_in <= ((lsc_pending_req & mdp_lsi_nc_bit) | ((~lsc_pending_req) & ftu_thrx_un_cacheable))
    ifu_l15_inv_in <= (lsc_pending_req & mdp_lsi_inv_bit)
    tg0_selected_in <= (reduce_or(lsc_req_sel[3..0]) & gkt_room_avail_in)
    tg1_selected_in <= (reduce_or(lsc_req_sel[7..4]) & gkt_room_avail_in)
    lsc_l15_valid <= (lsc_l15_pre_valid & ifu_l15_valid.replicate(8))
    ifu_l15_cpkt <= cat(ifu_l15_nc, ifu_l15_inv, ifu_l15_rway, ifu_l15_tid)
    favor_tg1_in <= ((favor_tg1 & (~tg1_selected)) | tg0_selected)
    thr_ptr0 <= mux(tg0_selected, cat(lsc_req_sel_lat[2..0], lsc_req_sel_lat[3]), cat(thr_ptr0_lat[3..1], thr_ptr0_lat_0_))
    thr_ptr1 <= mux(tg1_selected, cat(lsc_req_sel_lat[6..4], lsc_req_sel_lat[7]), cat(thr_ptr1_lat[3..1], thr_ptr1_lat_4_))
    thr_ptr0_0_ <= (~thr_ptr0[0])
    thr_ptr1_4_ <= (~thr_ptr1[0])
    thr_ptr0_lat_0_ <= (~thr_ptr0_lat[0])
    thr_ptr1_lat_4_ <= (~thr_ptr1_lat[0])
    tg0_valid <= reduce_or(csm_rqv[3..0])
    tg1_valid <= reduce_or(csm_rqv[7..4])
    sel_tg1 <= ((favor_tg1_in & tg1_valid) | (~tg0_valid))
    _lsc_req_sel_3 = (sel_tg1.replicate(8) & cat(cat(req_bit_7_7, req_bit_6_6, req_bit_5_5, req_bit_4_4), lit(0, width: 4)))
    _lsc_req_sel_4 = ((~sel_tg1).replicate(8) & cat(lit(0, width: 4), cat(req_bit_3_3, req_bit_2_2, req_bit_1_1, req_bit_0_0)))
    lsc_req_sel <= (_lsc_req_sel_3 | _lsc_req_sel_4)
    lsc_clken <= (l15_ifu_valid | (~ifu_pmen))
    l15_rtn_type <= l15_spc_cpkt[17..14]
    fill_return <= ((((~l15_rtn_type[2]) & (~l15_rtn_type[1])) & l15_rtn_type[0]) & l15_ifu_valid)
    cmu_nc_f4b <= (l15_spc_cpkt[9] & l15_spc_cpkt[2])
    lsc_fill_rtn1 <= (fill_return & (~second_pkt))
    lsc_fill_rtn2 <= ((fill_return & second_pkt) | (fill_return & cmu_nc_f4b))
    second_pkt_in <= (((second_pkt & (~fill_return)) | (((~second_pkt) & fill_return) & (~cmu_nc_f4b))) & (~(second_pkt & fill_return)))
    cmu_any_data_ready <= lsc_fill_rtn2
    cmu_any_un_cacheable <= l15_spc_cpkt[9]
    cmu_l2_err_pkt1_in <= ((lsc_fill_rtn1.replicate(2) & l15_spc_cpkt[11..10]) & (~lsc_fill_rtn2.replicate(2)))
    cmu_l2miss_in <= (lsc_fill_rtn1 & l15_spc_cpkt[12])
    cmu_inst0_v_in <= lsc_fill_rtn2
    cmu_inst1_v_in <= (((~((cmu_fill_paddr[2] & cmu_fill_paddr[1]) & cmu_fill_paddr[0])) & (~cmu_nc_f4b)) & lsc_fill_rtn2)
    cmu_inst2_v_in <= (((~(cmu_fill_paddr[2] & cmu_fill_paddr[1])) & (~cmu_nc_f4b)) & lsc_fill_rtn2)
    _cmu_inst3_v_in_5 = ((~((cmu_fill_paddr[2] & cmu_fill_paddr[0]) | (cmu_fill_paddr[2] & cmu_fill_paddr[1]))) & (~cmu_nc_f4b))
    cmu_inst3_v_in <= (_cmu_inst3_v_in_5 & lsc_fill_rtn2)
    store_inval_vector <= l15_spc_data1[95..64]
    evic_inv_vec_0 <= l15_spc_data1[31..0]
    evic_inv_vec_1 <= l15_spc_data1[87..56]
    take_strm_store_ack <= (((((~l15_rtn_type[3]) & l15_rtn_type[2]) & l15_rtn_type[1]) & (~l15_rtn_type[0])) & l15_ifu_valid)
    _take_store_ack_6 = (((((~l15_rtn_type[3]) & l15_rtn_type[2]) & (~l15_rtn_type[1])) & (~l15_rtn_type[0])) & (~l15_spc_data1[124]))
    take_store_ack <= ((_take_store_ack_6 & (~l15_spc_data1[123])) & l15_ifu_valid)
    _take_inval_ack_7 = (((((~l15_rtn_type[3]) & l15_rtn_type[2]) & (~l15_rtn_type[1])) & (~l15_rtn_type[0])) & l15_spc_data1[124])
    take_inval_ack <= ((_take_inval_ack_7 & (~l15_spc_data1[123])) & l15_ifu_valid)
    take_load_return <= (((((~l15_rtn_type[3]) & (~l15_rtn_type[2])) & (~l15_rtn_type[1])) & (~l15_rtn_type[0])) & l15_ifu_valid)
    take_evic_inv <= (((((~l15_rtn_type[3]) & (~l15_rtn_type[2])) & l15_rtn_type[1]) & l15_rtn_type[0]) & l15_ifu_valid)
    _evic_i_inv_0_true_8 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_0[0]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_0[4]))
    _evic_i_inv_0_true_9 = ((_evic_i_inv_0_true_8 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_0[8])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & evic_inv_vec_0[12]))
    _evic_i_inv_0_true_10 = ((_evic_i_inv_0_true_9 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_0[16])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_0[20]))
    evic_i_inv_0_true <= ((_evic_i_inv_0_true_10 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_0[24])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & evic_inv_vec_0[28]))
    _evic_i_inv_1_true_11 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_1[0]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_1[4]))
    _evic_i_inv_1_true_12 = ((_evic_i_inv_1_true_11 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_1[8])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & evic_inv_vec_1[12]))
    _evic_i_inv_1_true_13 = ((_evic_i_inv_1_true_12 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_1[16])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_1[20]))
    evic_i_inv_1_true <= ((_evic_i_inv_1_true_13 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_1[24])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & evic_inv_vec_1[28]))
    str_strm_invalidate <= ((take_strm_store_ack | take_store_ack) & inv_vector_0_0)
    cross_invalidate <= (take_load_return & l15_spc_cpkt[5])
    evic_invalidate_w0 <= ((take_evic_inv & evic_i_inv_0_true) & (~evic_i_inv_1_true))
    evic_invalidate_w1 <= ((take_evic_inv & (~evic_i_inv_0_true)) & evic_i_inv_1_true)
    evic_invalidate_w01 <= ((take_evic_inv & evic_i_inv_0_true) & evic_i_inv_1_true)
    evic_invalidate_any <= (take_evic_inv & (evic_i_inv_0_true | evic_i_inv_1_true))
    _evic_way0_14 = ((evic_inv_way0 & evic_invalidate_w0.replicate(3)) | (evic_inv_way1 & evic_invalidate_w1.replicate(3)))
    evic_way0 <= (_evic_way0_14 | (evic_inv_way0 & evic_invalidate_w01.replicate(3)))
    _evic_index_15 = ((cat(l15_spc_data1[116..112], lit(0, width: 1)) & evic_invalidate_w01.replicate(6)) | (cat(l15_spc_data1[116..112], lit(0, width: 1)) & evic_invalidate_w0.replicate(6)))
    evic_index <= (_evic_index_15 | (cat(l15_spc_data1[116..112], lit(1, width: 1)) & evic_invalidate_w1.replicate(6)))
    cmu_icache_invalidate_din <= ((str_strm_invalidate | cross_invalidate) | evic_invalidate_any)
    _cmu_icache_invalidate_way_din_16 = ((cat(inv_vector_3_3, inv_vector_2_2, inv_vector_1_1) & str_strm_invalidate.replicate(3)) | (l15_spc_cpkt[4..2] & cross_invalidate.replicate(3)))
    cmu_icache_invalidate_way_din <= (_cmu_icache_invalidate_way_din_16 | (evic_way0 & evic_invalidate_any.replicate(3)))
    _cmu_icache_invalidate_index_din_17 = ((cat(l15_spc_data1[116..112], l15_spc_data1[122]) & str_strm_invalidate.replicate(6)) | (cat(l15_spc_data1[116..112], l15_spc_data1[122]) & take_inval_ack.replicate(6)))
    cmu_icache_invalidate_index_din <= ((_cmu_icache_invalidate_index_din_17 | (lsu_ifu_ld_index & cross_invalidate.replicate(6))) | (evic_index & evic_invalidate_any.replicate(6)))
    cmu_evic_invalidate_din <= evic_invalidate_w01
    cmu_icache_inv_way1_din <= evic_inv_way1
    l15_spc_data_55_32_unused <= l15_spc_data1[55..32]
    l15_spc_data_111_96_unused <= l15_spc_data1[111..96]
    l15_spc_data_121_117_unused <= l15_spc_data1[121..117]
    l15_spc_data_127_125_unused <= l15_spc_data1[127..125]
    l15_spc_cpkt_1_0_unused <= l15_spc_cpkt[1..0]
    l15_spc_cpkt_13_unused <= l15_spc_cpkt[13]
    empty_state_reg_scanin <= scan_in
    one_buff_state_reg_scanin <= empty_state_reg_scanout
    l15_hold_state_reg_scanin <= one_buff_state_reg_scanout
    ifu_l15_valid_reg_scanin <= l15_hold_state_reg_scanout
    lsc_l15_valid_reg_scanin <= ifu_l15_valid_reg_scanout
    lsc_req_sel_reg_scanin <= lsc_l15_valid_reg_scanout
    lsc_cpkt_reg_scanin <= lsc_req_sel_reg_scanout
    ifu_lsu_lat_scanin <= lsc_cpkt_reg_scanout
    favour_bit_reg_scanin <= ifu_lsu_lat_scanout
    ptr0_reg_scanin <= favour_bit_reg_scanout
    ptr1_reg_scanin <= ptr0_reg_scanout
    reg_pmen_scanin <= ptr1_reg_scanout
    sec_pkt_lat_scanin <= reg_pmen_scanout
    stg_r1_lat0_scanin <= sec_pkt_lat_scanout
    cmu_inst_reg_scanin <= stg_r1_lat0_scanout
    stg_r1_lat_scanin <= cmu_inst_reg_scanout
    spares_scanin <= stg_r1_lat_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    ifu_l15_valid_reg_din <= cat(ifu_l15_valid_in, tg0_selected_in, tg1_selected_in)
    tg1_selected <= ifu_l15_valid_reg_dout[0]
    tg0_selected <= ifu_l15_valid_reg_dout[1]
    ifu_l15_valid <= ifu_l15_valid_reg_dout[2]
    lsc_l15_pre_valid <= lsc_l15_valid_reg_dout
    lsc_req_sel_lat <= lsc_req_sel_reg_dout
    lsc_cpkt_reg_din <= cat(const_cpuid, ifu_l15_rway_in, ifu_l15_nc_in, ifu_l15_inv_in, ifu_l15_tid_in)
    ifu_l15_tid <= lsc_cpkt_reg_dout[2..0]
    ifu_l15_inv <= lsc_cpkt_reg_dout[3]
    ifu_l15_nc <= lsc_cpkt_reg_dout[4]
    ifu_l15_rway <= lsc_cpkt_reg_dout[7..5]
    cpuid <= lsc_cpkt_reg_dout[10..8]
    ifu_lsu_lat_din <= cat(ifu_l15_valid, ifu_l15_tid, ifu_l15_addr)
    ifu_lsu_if_addr <= ifu_lsu_lat_dout[5..0]
    ifu_lsu_if_tid <= ifu_lsu_lat_dout[8..6]
    ifu_lsu_if_vld <= ifu_lsu_lat_dout[9]
    ptr0_reg_din <= cat(thr_ptr0[3..1], thr_ptr0_0_)
    thr_ptr0_lat <= ptr0_reg_dout
    ptr1_reg_din <= cat(thr_ptr1[3..1], thr_ptr1_4_)
    thr_ptr1_lat <= ptr1_reg_dout
    cmu_l2_err_pkt1 <= stg_r1_lat0_dout
    cmu_inst_reg_din <= cat(cmu_inst0_v_in, cmu_inst1_v_in, cmu_inst2_v_in, cmu_inst3_v_in)
    cmu_inst3_v <= cmu_inst_reg_dout[0]
    cmu_inst2_v <= cmu_inst_reg_dout[1]
    cmu_inst1_v <= cmu_inst_reg_dout[2]
    cmu_inst0_v <= cmu_inst_reg_dout[3]
    stg_r1_lat_din <= cat(
      cmu_icache_invalidate_din, cmu_icache_invalidate_way_din, cmu_icache_invalidate_index_din,
      cmu_icache_inv_way1_din, cmu_evic_invalidate_din, cmu_inval_ack_din
    )
    cmu_inval_ack <= stg_r1_lat_dout[7..0]
    cmu_evic_invalidate <= stg_r1_lat_dout[8]
    cmu_icache_inv_way1 <= stg_r1_lat_dout[11..9]
    cmu_icache_invalidate_index <= stg_r1_lat_dout[17..12]
    cmu_icache_invalidate_way <= stg_r1_lat_dout[20..18]
    cmu_icache_invalidate <= stg_r1_lat_dout[21]
    spares_spare0_buf_32x_in <= lit(1, width: 1)
    spares_spare0_nand3_8x_in0 <= lit(1, width: 1)
    spares_spare0_nand3_8x_in1 <= lit(1, width: 1)
    spares_spare0_nand3_8x_in2 <= lit(1, width: 1)
    spares_spare0_inv_8x_in <= lit(1, width: 1)
    spares_spare0_aoi22_4x_in10 <= lit(1, width: 1)
    spares_spare0_aoi22_4x_in11 <= lit(1, width: 1)
    spares_spare0_aoi22_4x_in00 <= lit(1, width: 1)
    spares_spare0_aoi22_4x_in01 <= lit(1, width: 1)
    spares_spare0_buf_8x_in <= lit(1, width: 1)
    spares_spare0_oai22_4x_in10 <= lit(1, width: 1)
    spares_spare0_oai22_4x_in11 <= lit(1, width: 1)
    spares_spare0_oai22_4x_in00 <= lit(1, width: 1)
    spares_spare0_oai22_4x_in01 <= lit(1, width: 1)
    spares_spare0_inv_16x_in <= lit(1, width: 1)
    spares_spare0_nand2_16x_in0 <= lit(1, width: 1)
    spares_spare0_nand2_16x_in1 <= lit(1, width: 1)
    spares_spare0_nor3_4x_in0 <= lit(0, width: 1)
    spares_spare0_nor3_4x_in1 <= lit(0, width: 1)
    spares_spare0_nor3_4x_in2 <= lit(0, width: 1)
    spares_spare0_nand2_8x_in0 <= lit(1, width: 1)
    spares_spare0_nand2_8x_in1 <= lit(1, width: 1)
    spares_spare0_buf_16x_in <= lit(1, width: 1)
    spares_spare0_nor2_16x_in0 <= lit(0, width: 1)
    spares_spare0_nor2_16x_in1 <= lit(0, width: 1)
    spares_spare0_inv_32x_in <= lit(1, width: 1)
    spares_spare1_flop_d <= lit(0, width: 1)
    spares_spare1_buf_32x_in <= lit(1, width: 1)
    spares_spare1_nand3_8x_in0 <= lit(1, width: 1)
    spares_spare1_nand3_8x_in1 <= lit(1, width: 1)
    spares_spare1_nand3_8x_in2 <= lit(1, width: 1)
    spares_spare1_inv_8x_in <= lit(1, width: 1)
    spares_spare1_aoi22_4x_in10 <= lit(1, width: 1)
    spares_spare1_aoi22_4x_in11 <= lit(1, width: 1)
    spares_spare1_aoi22_4x_in00 <= lit(1, width: 1)
    spares_spare1_aoi22_4x_in01 <= lit(1, width: 1)
    spares_spare1_buf_8x_in <= lit(1, width: 1)
    spares_spare1_oai22_4x_in10 <= lit(1, width: 1)
    spares_spare1_oai22_4x_in11 <= lit(1, width: 1)
    spares_spare1_oai22_4x_in00 <= lit(1, width: 1)
    spares_spare1_oai22_4x_in01 <= lit(1, width: 1)
    spares_spare1_inv_16x_in <= lit(1, width: 1)
    spares_spare1_nand2_16x_in0 <= lit(1, width: 1)
    spares_spare1_nand2_16x_in1 <= lit(1, width: 1)
    spares_spare1_nor3_4x_in0 <= lit(0, width: 1)
    spares_spare1_nor3_4x_in1 <= lit(0, width: 1)
    spares_spare1_nor3_4x_in2 <= lit(0, width: 1)
    spares_spare1_nand2_8x_in0 <= lit(1, width: 1)
    spares_spare1_nand2_8x_in1 <= lit(1, width: 1)
    spares_spare1_buf_16x_in <= lit(1, width: 1)
    spares_spare1_nor2_16x_in0 <= lit(0, width: 1)
    spares_spare1_nor2_16x_in1 <= lit(0, width: 1)
    spares_spare1_inv_32x_in <= lit(1, width: 1)
    req_sel_tid_0_0 <= (((lsc_req_sel[1] | lsc_req_sel[3]) | lsc_req_sel[5]) | lsc_req_sel[7])
    req_sel_tid_1_1 <= (((lsc_req_sel[2] | lsc_req_sel[3]) | lsc_req_sel[6]) | lsc_req_sel[7])
    req_sel_tid_2_2 <= (((lsc_req_sel[4] | lsc_req_sel[5]) | lsc_req_sel[6]) | lsc_req_sel[7])
    req_sel_tid <= cat(req_sel_tid_2_2, req_sel_tid_1_1, req_sel_tid_0_0)
    cmiss_tid_0_0 <= (((ftu_cmiss[1] | ftu_cmiss[3]) | ftu_cmiss[5]) | ftu_cmiss[7])
    cmiss_tid_1_1 <= (((ftu_cmiss[2] | ftu_cmiss[3]) | ftu_cmiss[6]) | ftu_cmiss[7])
    cmiss_tid_2_2 <= (((ftu_cmiss[4] | ftu_cmiss[5]) | ftu_cmiss[6]) | ftu_cmiss[7])
    cmiss_tid <= cat(cmiss_tid_2_2, cmiss_tid_1_1, cmiss_tid_0_0)
    _req_bit_0_0_18 = (((((thr_ptr0[1] & (~csm_rqv[1])) & (~csm_rqv[2])) & (~csm_rqv[3])) & csm_rqv[0]) | (((thr_ptr0[2] & (~csm_rqv[2])) & (~csm_rqv[3])) & csm_rqv[0]))
    req_bit_0_0 <= ((_req_bit_0_0_18 | ((thr_ptr0[3] & (~csm_rqv[3])) & csm_rqv[0])) | (thr_ptr0[0] & csm_rqv[0]))
    _req_bit_1_1_19 = (((((thr_ptr0[2] & (~csm_rqv[2])) & (~csm_rqv[3])) & (~csm_rqv[0])) & csm_rqv[1]) | (((thr_ptr0[3] & (~csm_rqv[3])) & (~csm_rqv[0])) & csm_rqv[1]))
    req_bit_1_1 <= ((_req_bit_1_1_19 | ((thr_ptr0[0] & (~csm_rqv[0])) & csm_rqv[1])) | (thr_ptr0[1] & csm_rqv[1]))
    _req_bit_2_2_20 = (((((thr_ptr0[3] & (~csm_rqv[3])) & (~csm_rqv[0])) & (~csm_rqv[1])) & csm_rqv[2]) | (((thr_ptr0[0] & (~csm_rqv[0])) & (~csm_rqv[1])) & csm_rqv[2]))
    req_bit_2_2 <= ((_req_bit_2_2_20 | ((thr_ptr0[1] & (~csm_rqv[1])) & csm_rqv[2])) | (thr_ptr0[2] & csm_rqv[2]))
    _req_bit_3_3_21 = (((((thr_ptr0[0] & (~csm_rqv[0])) & (~csm_rqv[1])) & (~csm_rqv[2])) & csm_rqv[3]) | (((thr_ptr0[1] & (~csm_rqv[1])) & (~csm_rqv[2])) & csm_rqv[3]))
    req_bit_3_3 <= ((_req_bit_3_3_21 | ((thr_ptr0[2] & (~csm_rqv[2])) & csm_rqv[3])) | (thr_ptr0[3] & csm_rqv[3]))
    _req_bit_4_4_22 = (((((thr_ptr1[1] & (~csm_rqv[5])) & (~csm_rqv[6])) & (~csm_rqv[7])) & csm_rqv[4]) | (((thr_ptr1[2] & (~csm_rqv[6])) & (~csm_rqv[7])) & csm_rqv[4]))
    req_bit_4_4 <= ((_req_bit_4_4_22 | ((thr_ptr1[3] & (~csm_rqv[7])) & csm_rqv[4])) | (thr_ptr1[0] & csm_rqv[4]))
    _req_bit_5_5_23 = (((((thr_ptr1[2] & (~csm_rqv[6])) & (~csm_rqv[7])) & (~csm_rqv[4])) & csm_rqv[5]) | (((thr_ptr1[3] & (~csm_rqv[7])) & (~csm_rqv[4])) & csm_rqv[5]))
    req_bit_5_5 <= ((_req_bit_5_5_23 | ((thr_ptr1[0] & (~csm_rqv[4])) & csm_rqv[5])) | (thr_ptr1[1] & csm_rqv[5]))
    _req_bit_6_6_24 = (((((thr_ptr1[3] & (~csm_rqv[7])) & (~csm_rqv[4])) & (~csm_rqv[5])) & csm_rqv[6]) | (((thr_ptr1[0] & (~csm_rqv[4])) & (~csm_rqv[5])) & csm_rqv[6]))
    req_bit_6_6 <= ((_req_bit_6_6_24 | ((thr_ptr1[1] & (~csm_rqv[5])) & csm_rqv[6])) | (thr_ptr1[2] & csm_rqv[6]))
    _req_bit_7_7_25 = (((((thr_ptr1[0] & (~csm_rqv[4])) & (~csm_rqv[5])) & (~csm_rqv[6])) & csm_rqv[7]) | (((thr_ptr1[1] & (~csm_rqv[5])) & (~csm_rqv[6])) & csm_rqv[7]))
    req_bit_7_7 <= ((_req_bit_7_7_25 | ((thr_ptr1[2] & (~csm_rqv[6])) & csm_rqv[7])) | (thr_ptr1[3] & csm_rqv[7]))
    req_bit <= cat(
      req_bit_7_7, req_bit_6_6, req_bit_5_5, req_bit_4_4, req_bit_3_3, req_bit_2_2, req_bit_1_1,
      req_bit_0_0
    )
    cmu_data_ready_0_0 <= ((((~l15_spc_cpkt[8]) & (~l15_spc_cpkt[7])) & (~l15_spc_cpkt[6])) & lsc_fill_rtn2)
    cmu_data_ready_1_1 <= ((((~l15_spc_cpkt[8]) & (~l15_spc_cpkt[7])) & l15_spc_cpkt[6]) & lsc_fill_rtn2)
    cmu_data_ready_2_2 <= ((((~l15_spc_cpkt[8]) & l15_spc_cpkt[7]) & (~l15_spc_cpkt[6])) & lsc_fill_rtn2)
    cmu_data_ready_3_3 <= ((((~l15_spc_cpkt[8]) & l15_spc_cpkt[7]) & l15_spc_cpkt[6]) & lsc_fill_rtn2)
    cmu_data_ready_4_4 <= (((l15_spc_cpkt[8] & (~l15_spc_cpkt[7])) & (~l15_spc_cpkt[6])) & lsc_fill_rtn2)
    cmu_data_ready_5_5 <= (((l15_spc_cpkt[8] & (~l15_spc_cpkt[7])) & l15_spc_cpkt[6]) & lsc_fill_rtn2)
    cmu_data_ready_6_6 <= (((l15_spc_cpkt[8] & l15_spc_cpkt[7]) & (~l15_spc_cpkt[6])) & lsc_fill_rtn2)
    cmu_data_ready_7_7 <= (((l15_spc_cpkt[8] & l15_spc_cpkt[7]) & l15_spc_cpkt[6]) & lsc_fill_rtn2)
    cmu_data_ready <= cat(
      cmu_data_ready_7_7, cmu_data_ready_6_6, cmu_data_ready_5_5, cmu_data_ready_4_4,
      cmu_data_ready_3_3, cmu_data_ready_2_2, cmu_data_ready_1_1, cmu_data_ready_0_0
    )
    _cmu_l2_err_0_0_26 = (((l15_spc_cpkt[11] & l15_spc_cpkt[10]) | (cmu_l2_err_pkt1[1] & cmu_l2_err_pkt1[0])) | ((~l15_spc_cpkt[11]) & cmu_l2_err_pkt1[0]))
    cmu_l2_err_0_0 <= (_cmu_l2_err_0_0_26 | (l15_spc_cpkt[10] & (~cmu_l2_err_pkt1[1])))
    cmu_l2_err_1_1 <= (l15_spc_cpkt[11] | cmu_l2_err_pkt1[1])
    cmu_l2_err <= cat(cmu_l2_err_1_1, cmu_l2_err_0_0)
    lsc_data_sel_0_0 <= (((~cmu_fill_paddr[2]) & (~cmu_fill_paddr[1])) & (~cmu_fill_paddr[0]))
    lsc_data_sel_1_1 <= (((~cmu_fill_paddr[2]) & (~cmu_fill_paddr[1])) & cmu_fill_paddr[0])
    lsc_data_sel_2_2 <= (((~cmu_fill_paddr[2]) & cmu_fill_paddr[1]) & (~cmu_fill_paddr[0]))
    lsc_data_sel_3_3 <= (((~cmu_fill_paddr[2]) & cmu_fill_paddr[1]) & cmu_fill_paddr[0])
    lsc_data_sel_4_4 <= ((cmu_fill_paddr[2] & (~cmu_fill_paddr[1])) & (~cmu_fill_paddr[0]))
    lsc_data_sel_5_5 <= ((cmu_fill_paddr[2] & (~cmu_fill_paddr[1])) & cmu_fill_paddr[0])
    lsc_data_sel_6_6 <= ((cmu_fill_paddr[2] & cmu_fill_paddr[1]) & (~cmu_fill_paddr[0]))
    lsc_data_sel_7_7 <= ((cmu_fill_paddr[2] & cmu_fill_paddr[1]) & cmu_fill_paddr[0])
    lsc_data_sel <= cat(
      lsc_data_sel_7_7, lsc_data_sel_6_6, lsc_data_sel_5_5, lsc_data_sel_4_4, lsc_data_sel_3_3,
      lsc_data_sel_2_2, lsc_data_sel_1_1, lsc_data_sel_0_0
    )
    cmu_inval_ack_din_0_0 <= (take_inval_ack & (((~l15_spc_cpkt[8]) & (~l15_spc_cpkt[7])) & (~l15_spc_cpkt[6])))
    cmu_inval_ack_din_1_1 <= (take_inval_ack & (((~l15_spc_cpkt[8]) & (~l15_spc_cpkt[7])) & l15_spc_cpkt[6]))
    cmu_inval_ack_din_2_2 <= (take_inval_ack & (((~l15_spc_cpkt[8]) & l15_spc_cpkt[7]) & (~l15_spc_cpkt[6])))
    cmu_inval_ack_din_3_3 <= (take_inval_ack & (((~l15_spc_cpkt[8]) & l15_spc_cpkt[7]) & l15_spc_cpkt[6]))
    cmu_inval_ack_din_4_4 <= (take_inval_ack & ((l15_spc_cpkt[8] & (~l15_spc_cpkt[7])) & (~l15_spc_cpkt[6])))
    cmu_inval_ack_din_5_5 <= (take_inval_ack & ((l15_spc_cpkt[8] & (~l15_spc_cpkt[7])) & l15_spc_cpkt[6]))
    cmu_inval_ack_din_6_6 <= (take_inval_ack & ((l15_spc_cpkt[8] & l15_spc_cpkt[7]) & (~l15_spc_cpkt[6])))
    cmu_inval_ack_din_7_7 <= (take_inval_ack & ((l15_spc_cpkt[8] & l15_spc_cpkt[7]) & l15_spc_cpkt[6]))
    cmu_inval_ack_din <= cat(
      cmu_inval_ack_din_7_7, cmu_inval_ack_din_6_6, cmu_inval_ack_din_5_5, cmu_inval_ack_din_4_4,
      cmu_inval_ack_din_3_3, cmu_inval_ack_din_2_2, cmu_inval_ack_din_1_1, cmu_inval_ack_din_0_0
    )
    _inv_vector_0_0_27 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & store_inval_vector[0]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & store_inval_vector[4]))
    _inv_vector_0_0_28 = ((_inv_vector_0_0_27 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & store_inval_vector[8])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & store_inval_vector[12]))
    _inv_vector_0_0_29 = ((_inv_vector_0_0_28 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & store_inval_vector[16])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & store_inval_vector[20]))
    inv_vector_0_0 <= ((_inv_vector_0_0_29 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & store_inval_vector[24])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & store_inval_vector[28]))
    _inv_vector_1_1_30 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & store_inval_vector[1]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & store_inval_vector[5]))
    _inv_vector_1_1_31 = ((_inv_vector_1_1_30 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & store_inval_vector[9])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & store_inval_vector[13]))
    _inv_vector_1_1_32 = ((_inv_vector_1_1_31 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & store_inval_vector[17])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & store_inval_vector[21]))
    inv_vector_1_1 <= ((_inv_vector_1_1_32 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & store_inval_vector[25])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & store_inval_vector[29]))
    _inv_vector_2_2_33 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & store_inval_vector[2]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & store_inval_vector[6]))
    _inv_vector_2_2_34 = ((_inv_vector_2_2_33 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & store_inval_vector[10])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & store_inval_vector[14]))
    _inv_vector_2_2_35 = ((_inv_vector_2_2_34 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & store_inval_vector[18])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & store_inval_vector[22]))
    inv_vector_2_2 <= ((_inv_vector_2_2_35 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & store_inval_vector[26])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & store_inval_vector[30]))
    _inv_vector_3_3_36 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & store_inval_vector[3]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & store_inval_vector[7]))
    _inv_vector_3_3_37 = ((_inv_vector_3_3_36 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & store_inval_vector[11])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & store_inval_vector[15]))
    _inv_vector_3_3_38 = ((_inv_vector_3_3_37 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & store_inval_vector[19])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & store_inval_vector[23]))
    inv_vector_3_3 <= ((_inv_vector_3_3_38 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & store_inval_vector[27])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & store_inval_vector[31]))
    inv_vector <= cat(inv_vector_3_3, inv_vector_2_2, inv_vector_1_1, inv_vector_0_0)
    _evic_inv_way0_0_0_39 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_0[1]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_0[5]))
    _evic_inv_way0_0_0_40 = ((_evic_inv_way0_0_0_39 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_0[9])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & evic_inv_vec_0[13]))
    _evic_inv_way0_0_0_41 = ((_evic_inv_way0_0_0_40 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_0[17])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_0[21]))
    evic_inv_way0_0_0 <= ((_evic_inv_way0_0_0_41 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_0[25])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & evic_inv_vec_0[29]))
    _evic_inv_way0_1_1_42 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_0[2]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_0[6]))
    _evic_inv_way0_1_1_43 = ((_evic_inv_way0_1_1_42 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_0[10])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & evic_inv_vec_0[14]))
    _evic_inv_way0_1_1_44 = ((_evic_inv_way0_1_1_43 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_0[18])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_0[22]))
    evic_inv_way0_1_1 <= ((_evic_inv_way0_1_1_44 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_0[26])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & evic_inv_vec_0[30]))
    _evic_inv_way0_2_2_45 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_0[3]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_0[7]))
    _evic_inv_way0_2_2_46 = ((_evic_inv_way0_2_2_45 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_0[11])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & evic_inv_vec_0[15]))
    _evic_inv_way0_2_2_47 = ((_evic_inv_way0_2_2_46 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_0[19])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_0[23]))
    evic_inv_way0_2_2 <= ((_evic_inv_way0_2_2_47 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_0[27])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & evic_inv_vec_0[31]))
    evic_inv_way0 <= cat(evic_inv_way0_2_2, evic_inv_way0_1_1, evic_inv_way0_0_0)
    _evic_inv_way1_0_0_48 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_1[1]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_1[5]))
    _evic_inv_way1_0_0_49 = ((_evic_inv_way1_0_0_48 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_1[9])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & evic_inv_vec_1[13]))
    _evic_inv_way1_0_0_50 = ((_evic_inv_way1_0_0_49 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_1[17])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_1[21]))
    evic_inv_way1_0_0 <= ((_evic_inv_way1_0_0_50 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_1[25])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & evic_inv_vec_1[29]))
    _evic_inv_way1_1_1_51 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_1[2]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_1[6]))
    _evic_inv_way1_1_1_52 = ((_evic_inv_way1_1_1_51 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_1[10])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & evic_inv_vec_1[14]))
    _evic_inv_way1_1_1_53 = ((_evic_inv_way1_1_1_52 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_1[18])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_1[22]))
    evic_inv_way1_1_1 <= ((_evic_inv_way1_1_1_53 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_1[26])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & evic_inv_vec_1[30]))
    _evic_inv_way1_2_2_54 = (((((~cpuid[2]) & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_1[3]) | ((((~cpuid[2]) & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_1[7]))
    _evic_inv_way1_2_2_55 = ((_evic_inv_way1_2_2_54 | ((((~cpuid[2]) & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_1[11])) | ((((~cpuid[2]) & cpuid[1]) & cpuid[0]) & evic_inv_vec_1[15]))
    _evic_inv_way1_2_2_56 = ((_evic_inv_way1_2_2_55 | (((cpuid[2] & (~cpuid[1])) & (~cpuid[0])) & evic_inv_vec_1[19])) | (((cpuid[2] & (~cpuid[1])) & cpuid[0]) & evic_inv_vec_1[23]))
    evic_inv_way1_2_2 <= ((_evic_inv_way1_2_2_56 | (((cpuid[2] & cpuid[1]) & (~cpuid[0])) & evic_inv_vec_1[27])) | (((cpuid[2] & cpuid[1]) & cpuid[0]) & evic_inv_vec_1[31]))
    evic_inv_way1 <= cat(evic_inv_way1_2_2, evic_inv_way1_1_1, evic_inv_way1_0_0)
  end
end
