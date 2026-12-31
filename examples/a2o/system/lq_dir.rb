# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
# //  Description:  XU LSU L1 Data Directory Wrapper
# //*****************************************************************************
#
# // ##########################################################################################
# // VHDL Contents
# // 1) L1 D$ Directory Array
# // 2) Valid Register Array
# // 3) LRU Register Array
# // 4) Data Cache Control
# // 5) Flush Generation
# // 6) 8 way tag compare
# // 7) Parity Check
# // 8) Reload Update
# // ##########################################################################################

# dev/verilog/work/lq_dir.v:48 (fixed configuration)
class LqDir < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_dir"
  end

  input :dcc_dir_ex2_stg_act
  input :dcc_dir_ex3_stg_act
  input :dcc_dir_ex4_stg_act
  input :dcc_dir_ex5_stg_act
  input :dcc_dir_stq1_stg_act
  input :dcc_dir_stq2_stg_act
  input :dcc_dir_stq3_stg_act
  input :dcc_dir_stq4_stg_act
  input :dcc_dir_stq5_stg_act
  input :dcc_dir_binv2_ex2_stg_act
  input :dcc_dir_binv3_ex3_stg_act
  input :dcc_dir_binv4_ex4_stg_act
  input :dcc_dir_binv5_ex5_stg_act
  input :dcc_dir_binv6_ex6_stg_act
  input :byp_dir_ex2_rs1, width: 64
  input :byp_dir_ex2_rs2, width: 64
  input :dcc_dir_ex2_64bit_agen
  input :pc_lq_inj_dcachedir_ldp_parity
  input :pc_lq_inj_dcachedir_ldp_multihit
  input :pc_lq_inj_dcachedir_stp_parity
  input :pc_lq_inj_dcachedir_stp_multihit
  input :dcc_dir_ex2_binv_val
  input :dcc_dir_ex2_thrd_id
  input :dcc_dir_ex3_cache_acc
  input :dcc_dir_ex3_pfetch_val
  input :dcc_dir_ex3_lru_upd
  input :dcc_dir_ex3_lock_set
  input :dcc_dir_ex3_th_c
  input :dcc_dir_ex3_watch_set
  input :dcc_dir_ex3_larx_val
  input :dcc_dir_ex3_watch_chk
  input :dcc_dir_ex3_ddir_acc
  input :dcc_dir_ex4_load_val
  input :dcc_dir_ex4_p_addr, width: 30
  input :derat_dir_ex4_wimge_i
  input :dcc_dir_stq6_store_val
  input :dat_ctl_dcarr_perr_way, width: 8
  input :xu_lq_spr_xucr0_wlk
  input :xu_lq_spr_xucr0_dcdis
  input :xu_lq_spr_xucr0_clfc
  input :xu_lq_spr_xucr0_cls
  input :dcc_dir_spr_xucr2_rmt, width: 32
  input :dcc_dir_ex2_frc_align16
  input :dcc_dir_ex2_frc_align8
  input :dcc_dir_ex2_frc_align4
  input :dcc_dir_ex2_frc_align2
  input :lsq_ctl_stq1_val
  input :lsq_ctl_stq2_blk_req
  input :lsq_ctl_stq1_thrd_id
  input :lsq_ctl_rel1_thrd_id
  input :lsq_ctl_stq1_store_val
  input :lsq_ctl_stq1_ci
  input :lsq_ctl_stq1_lock_clr
  input :lsq_ctl_stq1_watch_clr
  input :lsq_ctl_stq1_l_fld, width: 2
  input :lsq_ctl_stq1_inval
  input :lsq_ctl_stq1_dci_val
  input :lsq_ctl_stq1_addr, width: 36
  input :lsq_ctl_rel1_clr_val
  input :lsq_ctl_rel1_set_val
  input :lsq_ctl_rel1_data_val
  input :lsq_ctl_rel1_back_inv
  input :lsq_ctl_rel2_blk_req
  input :lsq_ctl_rel1_tag, width: 4
  input :lsq_ctl_rel1_classid, width: 2
  input :lsq_ctl_rel1_lock_set
  input :lsq_ctl_rel1_watch_set
  input :lsq_ctl_rel2_upd_val
  input :lsq_ctl_rel3_l1dump_val
  input :lsq_ctl_rel3_clr_relq
  output :ctl_lsq_stq4_perr_reject
  output :ctl_dat_stq5_way_perr_inval, width: 8
  input :fgen_ex3_stg_flush
  input :fgen_ex4_cp_flush
  input :fgen_ex4_stg_flush
  input :fgen_ex5_stg_flush
  output :dir_arr_rd_addr0_01, width: 6
  output :dir_arr_rd_addr0_23, width: 6
  output :dir_arr_rd_addr0_45, width: 6
  output :dir_arr_rd_addr0_67, width: 6
  input :dir_arr_rd_data0, width: 272
  input :dir_arr_rd_data1, width: 272
  output :dir_arr_wr_enable, width: 4
  output :dir_arr_wr_way, width: 8
  output :dir_arr_wr_addr, width: 6
  output :dir_arr_wr_data, width: 34
  output :dir_dcc_ex2_eff_addr, width: 64
  output :dir_derat_ex2_eff_addr, width: 52
  output :dir_dcc_ex4_hit
  output :dir_dcc_ex4_miss
  output :ctl_dat_ex4_way_hit, width: 8
  output :dir_dcc_stq3_hit
  output :dir_dcc_ex5_cr_rslt
  output :ctl_perv_dir_perf_events, width: 5
  output :dir_dcc_rel3_dcarr_upd
  output :dir_dec_rel3_dir_wr_val
  output :dir_dec_rel3_dir_wr_addr, width: 6
  output :stq4_dcarr_way_en, width: 8
  output :lq_xu_spr_xucr0_cslc_xuop
  output :lq_xu_spr_xucr0_cslc_binv
  output :lq_xu_spr_xucr0_clo
  output :dir_dcc_ex4_way_tag_a, width: 30
  output :dir_dcc_ex4_way_tag_b, width: 30
  output :dir_dcc_ex4_way_tag_c, width: 30
  output :dir_dcc_ex4_way_tag_d, width: 30
  output :dir_dcc_ex4_way_tag_e, width: 30
  output :dir_dcc_ex4_way_tag_f, width: 30
  output :dir_dcc_ex4_way_tag_g, width: 30
  output :dir_dcc_ex4_way_tag_h, width: 30
  output :dir_dcc_ex4_way_par_a, width: 4
  output :dir_dcc_ex4_way_par_b, width: 4
  output :dir_dcc_ex4_way_par_c, width: 4
  output :dir_dcc_ex4_way_par_d, width: 4
  output :dir_dcc_ex4_way_par_e, width: 4
  output :dir_dcc_ex4_way_par_f, width: 4
  output :dir_dcc_ex4_way_par_g, width: 4
  output :dir_dcc_ex4_way_par_h, width: 4
  output :dir_dcc_ex5_way_a_dir, width: 3
  output :dir_dcc_ex5_way_b_dir, width: 3
  output :dir_dcc_ex5_way_c_dir, width: 3
  output :dir_dcc_ex5_way_d_dir, width: 3
  output :dir_dcc_ex5_way_e_dir, width: 3
  output :dir_dcc_ex5_way_f_dir, width: 3
  output :dir_dcc_ex5_way_g_dir, width: 3
  output :dir_dcc_ex5_way_h_dir, width: 3
  output :dir_dcc_ex5_dir_lru, width: 7
  output :dir_dcc_ex4_set_rel_coll
  output :dir_dcc_ex4_byp_restart
  output :dir_dcc_ex5_dir_perr_det
  output :dir_dcc_ex5_dc_perr_det
  output :dir_dcc_ex5_dir_perr_flush
  output :dir_dcc_ex5_dc_perr_flush
  output :dir_dcc_ex5_multihit_det
  output :dir_dcc_ex5_multihit_flush
  output :dir_dcc_stq4_dir_perr_det
  output :dir_dcc_stq4_multihit_det
  output :dir_dcc_ex5_stp_flush
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :sg_0
  input :func_sl_thold_0_b
  input :func_sl_force
  input :func_slp_sl_thold_0_b
  input :func_slp_sl_force
  input :func_nsl_thold_0_b
  input :func_nsl_force
  input :func_slp_nsl_thold_0_b
  input :func_slp_nsl_force
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :scan_in, width: 5
  output :scan_out, width: 5

  wire :ex2_eff_addr, width: 64
  wire :ex2_lwr_p_addr, width: 4
  wire :rel4_dir_wr_val_d
  wire :rel4_dir_wr_val_q
  wire :rel_way_val_a
  wire :rel_way_val_b
  wire :rel_way_val_c
  wire :rel_way_val_d
  wire :rel_way_val_e
  wire :rel_way_val_f
  wire :rel_way_val_g
  wire :rel_way_val_h
  wire :rel_way_lock_a
  wire :rel_way_lock_b
  wire :rel_way_lock_c
  wire :rel_way_lock_d
  wire :rel_way_lock_e
  wire :rel_way_lock_f
  wire :rel_way_lock_g
  wire :rel_way_lock_h
  wire :rel_way_clr_a
  wire :rel_way_clr_b
  wire :rel_way_clr_c
  wire :rel_way_clr_d
  wire :rel_way_clr_e
  wire :rel_way_clr_f
  wire :rel_way_clr_g
  wire :rel_way_clr_h
  wire :rel_way_wen_a
  wire :rel_way_wen_b
  wire :rel_way_wen_c
  wire :rel_way_wen_d
  wire :rel_way_wen_e
  wire :rel_way_wen_f
  wire :rel_way_wen_g
  wire :rel_way_wen_h
  wire :rel_way_upd_a
  wire :rel_way_upd_b
  wire :rel_way_upd_c
  wire :rel_way_upd_d
  wire :rel_way_upd_e
  wire :rel_way_upd_f
  wire :rel_way_upd_g
  wire :rel_way_upd_h
  wire :rel3_dir_wr_val
  wire :rel3_dir_wr_addr, width: 6
  wire :ex4_l1hit
  wire :ex4_l1miss
  wire :ex4_way_cmp_a
  wire :ex4_way_cmp_b
  wire :ex4_way_cmp_c
  wire :ex4_way_cmp_d
  wire :ex4_way_cmp_e
  wire :ex4_way_cmp_f
  wire :ex4_way_cmp_g
  wire :ex4_way_cmp_h
  wire :ex4_way_hit_a
  wire :ex4_way_hit_b
  wire :ex4_way_hit_c
  wire :ex4_way_hit_d
  wire :ex4_way_hit_e
  wire :ex4_way_hit_f
  wire :ex4_way_hit_g
  wire :ex4_way_hit_h
  wire :ex4_tag_perr_way, width: 8
  wire :spr_xucr0_dcdis_d
  wire :spr_xucr0_dcdis_q
  wire :spr_xucr0_cls_b
  wire :spr_xucr0_cls_d
  wire :spr_xucr0_cls_q
  wire :stq3_way_cmp_a
  wire :stq3_way_cmp_b
  wire :stq3_way_cmp_c
  wire :stq3_way_cmp_d
  wire :stq3_way_cmp_e
  wire :stq3_way_cmp_f
  wire :stq3_way_cmp_g
  wire :stq3_way_cmp_h
  wire :stq3_tag_way_perr, width: 8
  wire :stq3_way_hit_a
  wire :stq3_way_hit_b
  wire :stq3_way_hit_c
  wire :stq3_way_hit_d
  wire :stq3_way_hit_e
  wire :stq3_way_hit_f
  wire :stq3_way_hit_g
  wire :stq3_way_hit_h
  wire :stq3_miss
  wire :stq3_hit
  wire :stq1_lru_upd
  wire :stq2_ddir_acc
  wire :dir_arr_wr_way_int, width: 8
  wire :dir_arr_wr_addr_int, width: 6
  wire :dir_tag_scanout
  wire :tiup
  wire :siv, width: 3
  wire :sov, width: 3
  wire :unused
  wire :Mode64b_agen_ary_write_act_01
  wire :Mode64b_agen_ary_write_act_23
  wire :Mode64b_agen_ary_write_act_45
  wire :Mode64b_agen_ary_write_act_67
  wire :l1dcdv_lsq_ctl_stq1_addr, width: 6
  wire :l1dcdv_ex2_eff_addr, width: 6
  wire :l1dcdv_scan_in, width: 3
  wire :l1dcdv_scan_out, width: 3
  wire :l1dcdl_lsq_ctl_stq1_addr, width: 6
  wire :l1dcdl_ex2_eff_addr, width: 6
  wire :l1dcdl_scan_in
  wire :l1dcdl_scan_out
  wire :l1dcdt_scan_in
  wire :rel4_dir_wr_val_reg_scin
  wire :rel4_dir_wr_val_reg_scout
  wire :spr_xucr0_dcdis_reg_scin
  wire :spr_xucr0_dcdis_reg_scout
  wire :spr_xucr0_cls_reg_scin
  wire :spr_xucr0_cls_reg_scout
  wire :ex2_lwr_p_addr_0_0
  wire :ex2_lwr_p_addr_1_1
  wire :ex2_lwr_p_addr_2_2
  wire :ex2_lwr_p_addr_3_3
  wire :scan_out_0_0

  instance :Mode64b_agen, LqAgen
  port :byp_dir_ex2_rs1 => [:Mode64b_agen, :x]
  port :byp_dir_ex2_rs2 => [:Mode64b_agen, :y]
  port :dcc_dir_ex2_64bit_agen => [:Mode64b_agen, :mode64]
  port :spr_xucr0_cls_b => [:Mode64b_agen, :dir_ig_57_b]
  port [:Mode64b_agen, :sum_non_erat] => :ex2_eff_addr
  port [:Mode64b_agen, :sum] => :dir_derat_ex2_eff_addr
  port [:Mode64b_agen, :sum_arr_dir01] => :dir_arr_rd_addr0_01
  port [:Mode64b_agen, :sum_arr_dir23] => :dir_arr_rd_addr0_23
  port [:Mode64b_agen, :sum_arr_dir45] => :dir_arr_rd_addr0_45
  port [:Mode64b_agen, :sum_arr_dir67] => :dir_arr_rd_addr0_67
  port :dir_arr_wr_way_int => [:Mode64b_agen, :way]
  port :rel4_dir_wr_val_q => [:Mode64b_agen, :rel4_dir_wr_val]
  port [:Mode64b_agen, :ary_write_act_01] => :Mode64b_agen_ary_write_act_01
  port [:Mode64b_agen, :ary_write_act_23] => :Mode64b_agen_ary_write_act_23
  port [:Mode64b_agen, :ary_write_act_45] => :Mode64b_agen_ary_write_act_45
  port [:Mode64b_agen, :ary_write_act_67] => :Mode64b_agen_ary_write_act_67

  instance :l1dcdv, LqDirVal
  port :dcc_dir_ex2_stg_act => [:l1dcdv, :dcc_dir_ex2_stg_act]
  port :dcc_dir_ex3_stg_act => [:l1dcdv, :dcc_dir_ex3_stg_act]
  port :dcc_dir_ex4_stg_act => [:l1dcdv, :dcc_dir_ex4_stg_act]
  port :dcc_dir_stq1_stg_act => [:l1dcdv, :dcc_dir_stq1_stg_act]
  port :dcc_dir_stq2_stg_act => [:l1dcdv, :dcc_dir_stq2_stg_act]
  port :dcc_dir_stq3_stg_act => [:l1dcdv, :dcc_dir_stq3_stg_act]
  port :dcc_dir_stq4_stg_act => [:l1dcdv, :dcc_dir_stq4_stg_act]
  port :dcc_dir_stq5_stg_act => [:l1dcdv, :dcc_dir_stq5_stg_act]
  port :dcc_dir_binv2_ex2_stg_act => [:l1dcdv, :dcc_dir_binv2_ex2_stg_act]
  port :dcc_dir_binv3_ex3_stg_act => [:l1dcdv, :dcc_dir_binv3_ex3_stg_act]
  port :dcc_dir_binv4_ex4_stg_act => [:l1dcdv, :dcc_dir_binv4_ex4_stg_act]
  port :dcc_dir_binv5_ex5_stg_act => [:l1dcdv, :dcc_dir_binv5_ex5_stg_act]
  port :dcc_dir_binv6_ex6_stg_act => [:l1dcdv, :dcc_dir_binv6_ex6_stg_act]
  port :lsq_ctl_stq1_val => [:l1dcdv, :lsq_ctl_stq1_val]
  port :lsq_ctl_stq2_blk_req => [:l1dcdv, :lsq_ctl_stq2_blk_req]
  port :lsq_ctl_stq1_thrd_id => [:l1dcdv, :lsq_ctl_stq1_thrd_id]
  port :lsq_ctl_rel1_thrd_id => [:l1dcdv, :lsq_ctl_rel1_thrd_id]
  port :lsq_ctl_stq1_ci => [:l1dcdv, :lsq_ctl_stq1_ci]
  port :lsq_ctl_stq1_lock_clr => [:l1dcdv, :lsq_ctl_stq1_lock_clr]
  port :lsq_ctl_stq1_watch_clr => [:l1dcdv, :lsq_ctl_stq1_watch_clr]
  port :lsq_ctl_stq1_store_val => [:l1dcdv, :lsq_ctl_stq1_store_val]
  port :lsq_ctl_stq1_inval => [:l1dcdv, :lsq_ctl_stq1_inval]
  port :lsq_ctl_stq1_dci_val => [:l1dcdv, :lsq_ctl_stq1_dci_val]
  port :lsq_ctl_stq1_l_fld => [:l1dcdv, :lsq_ctl_stq1_l_fld]
  port :l1dcdv_lsq_ctl_stq1_addr => [:l1dcdv, :lsq_ctl_stq1_addr]
  port :lsq_ctl_rel1_clr_val => [:l1dcdv, :lsq_ctl_rel1_clr_val]
  port :lsq_ctl_rel1_set_val => [:l1dcdv, :lsq_ctl_rel1_set_val]
  port :lsq_ctl_rel1_back_inv => [:l1dcdv, :lsq_ctl_rel1_back_inv]
  port :lsq_ctl_rel2_blk_req => [:l1dcdv, :lsq_ctl_rel2_blk_req]
  port :lsq_ctl_rel1_lock_set => [:l1dcdv, :lsq_ctl_rel1_lock_set]
  port :lsq_ctl_rel1_watch_set => [:l1dcdv, :lsq_ctl_rel1_watch_set]
  port :lsq_ctl_rel2_upd_val => [:l1dcdv, :lsq_ctl_rel2_upd_val]
  port :lsq_ctl_rel3_l1dump_val => [:l1dcdv, :lsq_ctl_rel3_l1dump_val]
  port :dcc_dir_stq6_store_val => [:l1dcdv, :dcc_dir_stq6_store_val]
  port :rel_way_clr_a => [:l1dcdv, :rel_way_clr_a]
  port :rel_way_clr_b => [:l1dcdv, :rel_way_clr_b]
  port :rel_way_clr_c => [:l1dcdv, :rel_way_clr_c]
  port :rel_way_clr_d => [:l1dcdv, :rel_way_clr_d]
  port :rel_way_clr_e => [:l1dcdv, :rel_way_clr_e]
  port :rel_way_clr_f => [:l1dcdv, :rel_way_clr_f]
  port :rel_way_clr_g => [:l1dcdv, :rel_way_clr_g]
  port :rel_way_clr_h => [:l1dcdv, :rel_way_clr_h]
  port :rel_way_wen_a => [:l1dcdv, :rel_way_wen_a]
  port :rel_way_wen_b => [:l1dcdv, :rel_way_wen_b]
  port :rel_way_wen_c => [:l1dcdv, :rel_way_wen_c]
  port :rel_way_wen_d => [:l1dcdv, :rel_way_wen_d]
  port :rel_way_wen_e => [:l1dcdv, :rel_way_wen_e]
  port :rel_way_wen_f => [:l1dcdv, :rel_way_wen_f]
  port :rel_way_wen_g => [:l1dcdv, :rel_way_wen_g]
  port :rel_way_wen_h => [:l1dcdv, :rel_way_wen_h]
  port :xu_lq_spr_xucr0_clfc => [:l1dcdv, :xu_lq_spr_xucr0_clfc]
  port :spr_xucr0_dcdis_q => [:l1dcdv, :spr_xucr0_dcdis]
  port :spr_xucr0_cls_q => [:l1dcdv, :spr_xucr0_cls]
  port :dcc_dir_ex2_binv_val => [:l1dcdv, :dcc_dir_ex2_binv_val]
  port :dcc_dir_ex2_thrd_id => [:l1dcdv, :dcc_dir_ex2_thrd_id]
  port :l1dcdv_ex2_eff_addr => [:l1dcdv, :ex2_eff_addr]
  port :dcc_dir_ex3_cache_acc => [:l1dcdv, :dcc_dir_ex3_cache_acc]
  port :dcc_dir_ex3_pfetch_val => [:l1dcdv, :dcc_dir_ex3_pfetch_val]
  port :dcc_dir_ex3_lock_set => [:l1dcdv, :dcc_dir_ex3_lock_set]
  port :dcc_dir_ex3_th_c => [:l1dcdv, :dcc_dir_ex3_th_c]
  port :dcc_dir_ex3_watch_set => [:l1dcdv, :dcc_dir_ex3_watch_set]
  port :dcc_dir_ex3_larx_val => [:l1dcdv, :dcc_dir_ex3_larx_val]
  port :dcc_dir_ex3_watch_chk => [:l1dcdv, :dcc_dir_ex3_watch_chk]
  port :dcc_dir_ex4_load_val => [:l1dcdv, :dcc_dir_ex4_load_val]
  port :derat_dir_ex4_wimge_i => [:l1dcdv, :derat_dir_ex4_wimge_i]
  port :fgen_ex3_stg_flush => [:l1dcdv, :fgen_ex3_stg_flush]
  port :fgen_ex4_cp_flush => [:l1dcdv, :fgen_ex4_cp_flush]
  port :fgen_ex4_stg_flush => [:l1dcdv, :fgen_ex4_stg_flush]
  port :fgen_ex5_stg_flush => [:l1dcdv, :fgen_ex5_stg_flush]
  port :ex4_tag_perr_way => [:l1dcdv, :ex4_tag_perr_way]
  port :dat_ctl_dcarr_perr_way => [:l1dcdv, :dat_ctl_dcarr_perr_way]
  port :ex4_way_cmp_a => [:l1dcdv, :ex4_way_cmp_a]
  port :ex4_way_cmp_b => [:l1dcdv, :ex4_way_cmp_b]
  port :ex4_way_cmp_c => [:l1dcdv, :ex4_way_cmp_c]
  port :ex4_way_cmp_d => [:l1dcdv, :ex4_way_cmp_d]
  port :ex4_way_cmp_e => [:l1dcdv, :ex4_way_cmp_e]
  port :ex4_way_cmp_f => [:l1dcdv, :ex4_way_cmp_f]
  port :ex4_way_cmp_g => [:l1dcdv, :ex4_way_cmp_g]
  port :ex4_way_cmp_h => [:l1dcdv, :ex4_way_cmp_h]
  port :stq3_way_cmp_a => [:l1dcdv, :stq3_way_cmp_a]
  port :stq3_way_cmp_b => [:l1dcdv, :stq3_way_cmp_b]
  port :stq3_way_cmp_c => [:l1dcdv, :stq3_way_cmp_c]
  port :stq3_way_cmp_d => [:l1dcdv, :stq3_way_cmp_d]
  port :stq3_way_cmp_e => [:l1dcdv, :stq3_way_cmp_e]
  port :stq3_way_cmp_f => [:l1dcdv, :stq3_way_cmp_f]
  port :stq3_way_cmp_g => [:l1dcdv, :stq3_way_cmp_g]
  port :stq3_way_cmp_h => [:l1dcdv, :stq3_way_cmp_h]
  port :stq3_tag_way_perr => [:l1dcdv, :stq3_tag_way_perr]
  port :pc_lq_inj_dcachedir_ldp_multihit => [:l1dcdv, :pc_lq_inj_dcachedir_ldp_multihit]
  port :pc_lq_inj_dcachedir_stp_multihit => [:l1dcdv, :pc_lq_inj_dcachedir_stp_multihit]
  port [:l1dcdv, :dir_dcc_ex5_way_a_dir] => :dir_dcc_ex5_way_a_dir
  port [:l1dcdv, :dir_dcc_ex5_way_b_dir] => :dir_dcc_ex5_way_b_dir
  port [:l1dcdv, :dir_dcc_ex5_way_c_dir] => :dir_dcc_ex5_way_c_dir
  port [:l1dcdv, :dir_dcc_ex5_way_d_dir] => :dir_dcc_ex5_way_d_dir
  port [:l1dcdv, :dir_dcc_ex5_way_e_dir] => :dir_dcc_ex5_way_e_dir
  port [:l1dcdv, :dir_dcc_ex5_way_f_dir] => :dir_dcc_ex5_way_f_dir
  port [:l1dcdv, :dir_dcc_ex5_way_g_dir] => :dir_dcc_ex5_way_g_dir
  port [:l1dcdv, :dir_dcc_ex5_way_h_dir] => :dir_dcc_ex5_way_h_dir
  port [:l1dcdv, :ex4_way_hit_a] => :ex4_way_hit_a
  port [:l1dcdv, :ex4_way_hit_b] => :ex4_way_hit_b
  port [:l1dcdv, :ex4_way_hit_c] => :ex4_way_hit_c
  port [:l1dcdv, :ex4_way_hit_d] => :ex4_way_hit_d
  port [:l1dcdv, :ex4_way_hit_e] => :ex4_way_hit_e
  port [:l1dcdv, :ex4_way_hit_f] => :ex4_way_hit_f
  port [:l1dcdv, :ex4_way_hit_g] => :ex4_way_hit_g
  port [:l1dcdv, :ex4_way_hit_h] => :ex4_way_hit_h
  port [:l1dcdv, :ex4_miss] => :ex4_l1miss
  port [:l1dcdv, :ex4_hit] => :ex4_l1hit
  port [:l1dcdv, :dir_dcc_ex4_set_rel_coll] => :dir_dcc_ex4_set_rel_coll
  port [:l1dcdv, :dir_dcc_ex4_byp_restart] => :dir_dcc_ex4_byp_restart
  port [:l1dcdv, :dir_dcc_ex5_dir_perr_det] => :dir_dcc_ex5_dir_perr_det
  port [:l1dcdv, :dir_dcc_ex5_dc_perr_det] => :dir_dcc_ex5_dc_perr_det
  port [:l1dcdv, :dir_dcc_ex5_dir_perr_flush] => :dir_dcc_ex5_dir_perr_flush
  port [:l1dcdv, :dir_dcc_ex5_dc_perr_flush] => :dir_dcc_ex5_dc_perr_flush
  port [:l1dcdv, :dir_dcc_ex5_multihit_det] => :dir_dcc_ex5_multihit_det
  port [:l1dcdv, :dir_dcc_ex5_multihit_flush] => :dir_dcc_ex5_multihit_flush
  port [:l1dcdv, :dir_dcc_stq4_dir_perr_det] => :dir_dcc_stq4_dir_perr_det
  port [:l1dcdv, :dir_dcc_stq4_multihit_det] => :dir_dcc_stq4_multihit_det
  port [:l1dcdv, :dir_dcc_ex5_stp_flush] => :dir_dcc_ex5_stp_flush
  port [:l1dcdv, :ctl_perv_dir_perf_events] => :ctl_perv_dir_perf_events
  port [:l1dcdv, :lq_xu_spr_xucr0_cslc_xuop] => :lq_xu_spr_xucr0_cslc_xuop
  port [:l1dcdv, :lq_xu_spr_xucr0_cslc_binv] => :lq_xu_spr_xucr0_cslc_binv
  port [:l1dcdv, :dir_dcc_ex5_cr_rslt] => :dir_dcc_ex5_cr_rslt
  port [:l1dcdv, :stq2_ddir_acc] => :stq2_ddir_acc
  port [:l1dcdv, :stq3_way_hit_a] => :stq3_way_hit_a
  port [:l1dcdv, :stq3_way_hit_b] => :stq3_way_hit_b
  port [:l1dcdv, :stq3_way_hit_c] => :stq3_way_hit_c
  port [:l1dcdv, :stq3_way_hit_d] => :stq3_way_hit_d
  port [:l1dcdv, :stq3_way_hit_e] => :stq3_way_hit_e
  port [:l1dcdv, :stq3_way_hit_f] => :stq3_way_hit_f
  port [:l1dcdv, :stq3_way_hit_g] => :stq3_way_hit_g
  port [:l1dcdv, :stq3_way_hit_h] => :stq3_way_hit_h
  port [:l1dcdv, :stq3_miss] => :stq3_miss
  port [:l1dcdv, :stq3_hit] => :stq3_hit
  port [:l1dcdv, :ctl_lsq_stq4_perr_reject] => :ctl_lsq_stq4_perr_reject
  port [:l1dcdv, :ctl_dat_stq5_way_perr_inval] => :ctl_dat_stq5_way_perr_inval
  port [:l1dcdv, :rel_way_val_a] => :rel_way_val_a
  port [:l1dcdv, :rel_way_val_b] => :rel_way_val_b
  port [:l1dcdv, :rel_way_val_c] => :rel_way_val_c
  port [:l1dcdv, :rel_way_val_d] => :rel_way_val_d
  port [:l1dcdv, :rel_way_val_e] => :rel_way_val_e
  port [:l1dcdv, :rel_way_val_f] => :rel_way_val_f
  port [:l1dcdv, :rel_way_val_g] => :rel_way_val_g
  port [:l1dcdv, :rel_way_val_h] => :rel_way_val_h
  port [:l1dcdv, :rel_way_lock_a] => :rel_way_lock_a
  port [:l1dcdv, :rel_way_lock_b] => :rel_way_lock_b
  port [:l1dcdv, :rel_way_lock_c] => :rel_way_lock_c
  port [:l1dcdv, :rel_way_lock_d] => :rel_way_lock_d
  port [:l1dcdv, :rel_way_lock_e] => :rel_way_lock_e
  port [:l1dcdv, :rel_way_lock_f] => :rel_way_lock_f
  port [:l1dcdv, :rel_way_lock_g] => :rel_way_lock_g
  port [:l1dcdv, :rel_way_lock_h] => :rel_way_lock_h
  port :vdd => [:l1dcdv, :vdd]
  port :gnd => [:l1dcdv, :gnd]
  port :clk => [:l1dcdv, :clk]
  port :rst => [:l1dcdv, :rst]
  port :sg_0 => [:l1dcdv, :sg_0]
  port :func_sl_thold_0_b => [:l1dcdv, :func_sl_thold_0_b]
  port :func_sl_force => [:l1dcdv, :func_sl_force]
  port :func_slp_sl_thold_0_b => [:l1dcdv, :func_slp_sl_thold_0_b]
  port :func_slp_sl_force => [:l1dcdv, :func_slp_sl_force]
  port :func_nsl_thold_0_b => [:l1dcdv, :func_nsl_thold_0_b]
  port :func_nsl_force => [:l1dcdv, :func_nsl_force]
  port :func_slp_nsl_thold_0_b => [:l1dcdv, :func_slp_nsl_thold_0_b]
  port :func_slp_nsl_force => [:l1dcdv, :func_slp_nsl_force]
  port :d_mode_dc => [:l1dcdv, :d_mode_dc]
  port :delay_lclkr_dc => [:l1dcdv, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcdv, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcdv, :mpw2_dc_b]
  port :l1dcdv_scan_in => [:l1dcdv, :scan_in]
  port [:l1dcdv, :scan_out] => :l1dcdv_scan_out

  instance :l1dcdl, LqDirLru
  port :dcc_dir_ex2_stg_act => [:l1dcdl, :dcc_dir_ex2_stg_act]
  port :dcc_dir_ex3_stg_act => [:l1dcdl, :dcc_dir_ex3_stg_act]
  port :dcc_dir_ex4_stg_act => [:l1dcdl, :dcc_dir_ex4_stg_act]
  port :dcc_dir_ex5_stg_act => [:l1dcdl, :dcc_dir_ex5_stg_act]
  port :dcc_dir_stq1_stg_act => [:l1dcdl, :dcc_dir_stq1_stg_act]
  port :dcc_dir_stq2_stg_act => [:l1dcdl, :dcc_dir_stq2_stg_act]
  port :dcc_dir_stq3_stg_act => [:l1dcdl, :dcc_dir_stq3_stg_act]
  port :lsq_ctl_stq1_val => [:l1dcdl, :lsq_ctl_stq1_val]
  port :lsq_ctl_stq2_blk_req => [:l1dcdl, :lsq_ctl_stq2_blk_req]
  port :lsq_ctl_stq1_ci => [:l1dcdl, :lsq_ctl_stq1_ci]
  port :l1dcdl_lsq_ctl_stq1_addr => [:l1dcdl, :lsq_ctl_stq1_addr]
  port :lsq_ctl_rel1_clr_val => [:l1dcdl, :lsq_ctl_rel1_clr_val]
  port :lsq_ctl_rel1_set_val => [:l1dcdl, :lsq_ctl_rel1_set_val]
  port :lsq_ctl_rel1_data_val => [:l1dcdl, :lsq_ctl_rel1_data_val]
  port :lsq_ctl_rel2_blk_req => [:l1dcdl, :lsq_ctl_rel2_blk_req]
  port :lsq_ctl_rel1_lock_set => [:l1dcdl, :lsq_ctl_rel1_lock_set]
  port :lsq_ctl_rel1_classid => [:l1dcdl, :lsq_ctl_rel1_classid]
  port :lsq_ctl_rel1_tag => [:l1dcdl, :lsq_ctl_rel1_tag]
  port :lsq_ctl_rel3_clr_relq => [:l1dcdl, :lsq_ctl_rel3_clr_relq]
  port :stq1_lru_upd => [:l1dcdl, :stq1_lru_upd]
  port :stq3_way_hit_a => [:l1dcdl, :stq3_way_hit_a]
  port :stq3_way_hit_b => [:l1dcdl, :stq3_way_hit_b]
  port :stq3_way_hit_c => [:l1dcdl, :stq3_way_hit_c]
  port :stq3_way_hit_d => [:l1dcdl, :stq3_way_hit_d]
  port :stq3_way_hit_e => [:l1dcdl, :stq3_way_hit_e]
  port :stq3_way_hit_f => [:l1dcdl, :stq3_way_hit_f]
  port :stq3_way_hit_g => [:l1dcdl, :stq3_way_hit_g]
  port :stq3_way_hit_h => [:l1dcdl, :stq3_way_hit_h]
  port :stq3_hit => [:l1dcdl, :stq3_hit]
  port :rel_way_val_a => [:l1dcdl, :rel_way_val_a]
  port :rel_way_val_b => [:l1dcdl, :rel_way_val_b]
  port :rel_way_val_c => [:l1dcdl, :rel_way_val_c]
  port :rel_way_val_d => [:l1dcdl, :rel_way_val_d]
  port :rel_way_val_e => [:l1dcdl, :rel_way_val_e]
  port :rel_way_val_f => [:l1dcdl, :rel_way_val_f]
  port :rel_way_val_g => [:l1dcdl, :rel_way_val_g]
  port :rel_way_val_h => [:l1dcdl, :rel_way_val_h]
  port :rel_way_lock_a => [:l1dcdl, :rel_way_lock_a]
  port :rel_way_lock_b => [:l1dcdl, :rel_way_lock_b]
  port :rel_way_lock_c => [:l1dcdl, :rel_way_lock_c]
  port :rel_way_lock_d => [:l1dcdl, :rel_way_lock_d]
  port :rel_way_lock_e => [:l1dcdl, :rel_way_lock_e]
  port :rel_way_lock_f => [:l1dcdl, :rel_way_lock_f]
  port :rel_way_lock_g => [:l1dcdl, :rel_way_lock_g]
  port :rel_way_lock_h => [:l1dcdl, :rel_way_lock_h]
  port :l1dcdl_ex2_eff_addr => [:l1dcdl, :ex2_eff_addr]
  port :dcc_dir_ex3_cache_acc => [:l1dcdl, :dcc_dir_ex3_cache_acc]
  port :dcc_dir_ex3_lru_upd => [:l1dcdl, :dcc_dir_ex3_lru_upd]
  port :derat_dir_ex4_wimge_i => [:l1dcdl, :derat_dir_ex4_wimge_i]
  port :ex4_way_hit_a => [:l1dcdl, :ex4_way_hit_a]
  port :ex4_way_hit_b => [:l1dcdl, :ex4_way_hit_b]
  port :ex4_way_hit_c => [:l1dcdl, :ex4_way_hit_c]
  port :ex4_way_hit_d => [:l1dcdl, :ex4_way_hit_d]
  port :ex4_way_hit_e => [:l1dcdl, :ex4_way_hit_e]
  port :ex4_way_hit_f => [:l1dcdl, :ex4_way_hit_f]
  port :ex4_way_hit_g => [:l1dcdl, :ex4_way_hit_g]
  port :ex4_way_hit_h => [:l1dcdl, :ex4_way_hit_h]
  port :ex4_l1hit => [:l1dcdl, :ex4_hit]
  port :dcc_dir_spr_xucr2_rmt => [:l1dcdl, :dcc_dir_spr_xucr2_rmt]
  port :spr_xucr0_dcdis_q => [:l1dcdl, :spr_xucr0_dcdis]
  port :xu_lq_spr_xucr0_wlk => [:l1dcdl, :xu_lq_spr_xucr0_wlk]
  port :spr_xucr0_cls_q => [:l1dcdl, :spr_xucr0_cls]
  port :fgen_ex3_stg_flush => [:l1dcdl, :fgen_ex3_stg_flush]
  port :fgen_ex4_stg_flush => [:l1dcdl, :fgen_ex4_stg_flush]
  port :fgen_ex5_stg_flush => [:l1dcdl, :fgen_ex5_stg_flush]
  port [:l1dcdl, :rel_way_wen_a] => :rel_way_wen_a
  port [:l1dcdl, :rel_way_wen_b] => :rel_way_wen_b
  port [:l1dcdl, :rel_way_wen_c] => :rel_way_wen_c
  port [:l1dcdl, :rel_way_wen_d] => :rel_way_wen_d
  port [:l1dcdl, :rel_way_wen_e] => :rel_way_wen_e
  port [:l1dcdl, :rel_way_wen_f] => :rel_way_wen_f
  port [:l1dcdl, :rel_way_wen_g] => :rel_way_wen_g
  port [:l1dcdl, :rel_way_wen_h] => :rel_way_wen_h
  port [:l1dcdl, :rel_way_upd_a] => :rel_way_upd_a
  port [:l1dcdl, :rel_way_upd_b] => :rel_way_upd_b
  port [:l1dcdl, :rel_way_upd_c] => :rel_way_upd_c
  port [:l1dcdl, :rel_way_upd_d] => :rel_way_upd_d
  port [:l1dcdl, :rel_way_upd_e] => :rel_way_upd_e
  port [:l1dcdl, :rel_way_upd_f] => :rel_way_upd_f
  port [:l1dcdl, :rel_way_upd_g] => :rel_way_upd_g
  port [:l1dcdl, :rel_way_upd_h] => :rel_way_upd_h
  port [:l1dcdl, :rel_way_clr_a] => :rel_way_clr_a
  port [:l1dcdl, :rel_way_clr_b] => :rel_way_clr_b
  port [:l1dcdl, :rel_way_clr_c] => :rel_way_clr_c
  port [:l1dcdl, :rel_way_clr_d] => :rel_way_clr_d
  port [:l1dcdl, :rel_way_clr_e] => :rel_way_clr_e
  port [:l1dcdl, :rel_way_clr_f] => :rel_way_clr_f
  port [:l1dcdl, :rel_way_clr_g] => :rel_way_clr_g
  port [:l1dcdl, :rel_way_clr_h] => :rel_way_clr_h
  port [:l1dcdl, :rel3_dir_wr_val] => :rel3_dir_wr_val
  port [:l1dcdl, :rel3_dir_wr_addr] => :rel3_dir_wr_addr
  port [:l1dcdl, :dir_dcc_rel3_dcarr_upd] => :dir_dcc_rel3_dcarr_upd
  port [:l1dcdl, :stq4_dcarr_way_en] => :stq4_dcarr_way_en
  port [:l1dcdl, :dir_dcc_ex5_dir_lru] => :dir_dcc_ex5_dir_lru
  port [:l1dcdl, :lq_xu_spr_xucr0_clo] => :lq_xu_spr_xucr0_clo
  port :vdd => [:l1dcdl, :vdd]
  port :gnd => [:l1dcdl, :gnd]
  port :clk => [:l1dcdl, :clk]
  port :rst => [:l1dcdl, :rst]
  port :sg_0 => [:l1dcdl, :sg_0]
  port :func_sl_thold_0_b => [:l1dcdl, :func_sl_thold_0_b]
  port :func_sl_force => [:l1dcdl, :func_sl_force]
  port :func_nsl_thold_0_b => [:l1dcdl, :func_nsl_thold_0_b]
  port :func_nsl_force => [:l1dcdl, :func_nsl_force]
  port :d_mode_dc => [:l1dcdl, :d_mode_dc]
  port :delay_lclkr_dc => [:l1dcdl, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcdl, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcdl, :mpw2_dc_b]
  port :l1dcdl_scan_in => [:l1dcdl, :scan_in]
  port [:l1dcdl, :scan_out] => :l1dcdl_scan_out

  instance :l1dcdt, LqDirTag
  port :dcc_dir_binv3_ex3_stg_act => [:l1dcdt, :dcc_dir_binv3_ex3_stg_act]
  port :dcc_dir_stq1_stg_act => [:l1dcdt, :dcc_dir_stq1_stg_act]
  port :dcc_dir_stq2_stg_act => [:l1dcdt, :dcc_dir_stq2_stg_act]
  port :dcc_dir_stq3_stg_act => [:l1dcdt, :dcc_dir_stq3_stg_act]
  port :rel_way_upd_a => [:l1dcdt, :rel_way_upd_a]
  port :rel_way_upd_b => [:l1dcdt, :rel_way_upd_b]
  port :rel_way_upd_c => [:l1dcdt, :rel_way_upd_c]
  port :rel_way_upd_d => [:l1dcdt, :rel_way_upd_d]
  port :rel_way_upd_e => [:l1dcdt, :rel_way_upd_e]
  port :rel_way_upd_f => [:l1dcdt, :rel_way_upd_f]
  port :rel_way_upd_g => [:l1dcdt, :rel_way_upd_g]
  port :rel_way_upd_h => [:l1dcdt, :rel_way_upd_h]
  port :dcc_dir_ex2_binv_val => [:l1dcdt, :dcc_dir_ex2_binv_val]
  port :spr_xucr0_dcdis_q => [:l1dcdt, :spr_xucr0_dcdis]
  port :dcc_dir_ex4_p_addr => [:l1dcdt, :dcc_dir_ex4_p_addr]
  port :dcc_dir_ex3_ddir_acc => [:l1dcdt, :dcc_dir_ex3_ddir_acc]
  port :lsq_ctl_stq1_addr => [:l1dcdt, :lsq_ctl_stq1_addr]
  port :stq2_ddir_acc => [:l1dcdt, :stq2_ddir_acc]
  port :pc_lq_inj_dcachedir_ldp_parity => [:l1dcdt, :pc_lq_inj_dcachedir_ldp_parity]
  port :pc_lq_inj_dcachedir_stp_parity => [:l1dcdt, :pc_lq_inj_dcachedir_stp_parity]
  port :dir_arr_rd_data0 => [:l1dcdt, :dir_arr_rd_data0]
  port :dir_arr_rd_data1 => [:l1dcdt, :dir_arr_rd_data1]
  port [:l1dcdt, :dir_arr_wr_way] => :dir_arr_wr_way_int
  port [:l1dcdt, :dir_arr_wr_addr] => :dir_arr_wr_addr_int
  port [:l1dcdt, :dir_arr_wr_data] => :dir_arr_wr_data
  port [:l1dcdt, :ex4_way_cmp_a] => :ex4_way_cmp_a
  port [:l1dcdt, :ex4_way_cmp_b] => :ex4_way_cmp_b
  port [:l1dcdt, :ex4_way_cmp_c] => :ex4_way_cmp_c
  port [:l1dcdt, :ex4_way_cmp_d] => :ex4_way_cmp_d
  port [:l1dcdt, :ex4_way_cmp_e] => :ex4_way_cmp_e
  port [:l1dcdt, :ex4_way_cmp_f] => :ex4_way_cmp_f
  port [:l1dcdt, :ex4_way_cmp_g] => :ex4_way_cmp_g
  port [:l1dcdt, :ex4_way_cmp_h] => :ex4_way_cmp_h
  port [:l1dcdt, :ex4_tag_perr_way] => :ex4_tag_perr_way
  port [:l1dcdt, :dir_dcc_ex4_way_tag_a] => :dir_dcc_ex4_way_tag_a
  port [:l1dcdt, :dir_dcc_ex4_way_tag_b] => :dir_dcc_ex4_way_tag_b
  port [:l1dcdt, :dir_dcc_ex4_way_tag_c] => :dir_dcc_ex4_way_tag_c
  port [:l1dcdt, :dir_dcc_ex4_way_tag_d] => :dir_dcc_ex4_way_tag_d
  port [:l1dcdt, :dir_dcc_ex4_way_tag_e] => :dir_dcc_ex4_way_tag_e
  port [:l1dcdt, :dir_dcc_ex4_way_tag_f] => :dir_dcc_ex4_way_tag_f
  port [:l1dcdt, :dir_dcc_ex4_way_tag_g] => :dir_dcc_ex4_way_tag_g
  port [:l1dcdt, :dir_dcc_ex4_way_tag_h] => :dir_dcc_ex4_way_tag_h
  port [:l1dcdt, :dir_dcc_ex4_way_par_a] => :dir_dcc_ex4_way_par_a
  port [:l1dcdt, :dir_dcc_ex4_way_par_b] => :dir_dcc_ex4_way_par_b
  port [:l1dcdt, :dir_dcc_ex4_way_par_c] => :dir_dcc_ex4_way_par_c
  port [:l1dcdt, :dir_dcc_ex4_way_par_d] => :dir_dcc_ex4_way_par_d
  port [:l1dcdt, :dir_dcc_ex4_way_par_e] => :dir_dcc_ex4_way_par_e
  port [:l1dcdt, :dir_dcc_ex4_way_par_f] => :dir_dcc_ex4_way_par_f
  port [:l1dcdt, :dir_dcc_ex4_way_par_g] => :dir_dcc_ex4_way_par_g
  port [:l1dcdt, :dir_dcc_ex4_way_par_h] => :dir_dcc_ex4_way_par_h
  port [:l1dcdt, :stq3_way_cmp_a] => :stq3_way_cmp_a
  port [:l1dcdt, :stq3_way_cmp_b] => :stq3_way_cmp_b
  port [:l1dcdt, :stq3_way_cmp_c] => :stq3_way_cmp_c
  port [:l1dcdt, :stq3_way_cmp_d] => :stq3_way_cmp_d
  port [:l1dcdt, :stq3_way_cmp_e] => :stq3_way_cmp_e
  port [:l1dcdt, :stq3_way_cmp_f] => :stq3_way_cmp_f
  port [:l1dcdt, :stq3_way_cmp_g] => :stq3_way_cmp_g
  port [:l1dcdt, :stq3_way_cmp_h] => :stq3_way_cmp_h
  port [:l1dcdt, :stq3_tag_way_perr] => :stq3_tag_way_perr
  port :vdd => [:l1dcdt, :vdd]
  port :gnd => [:l1dcdt, :gnd]
  port :clk => [:l1dcdt, :clk]
  port :rst => [:l1dcdt, :rst]
  port :sg_0 => [:l1dcdt, :sg_0]
  port :func_sl_thold_0_b => [:l1dcdt, :func_sl_thold_0_b]
  port :func_sl_force => [:l1dcdt, :func_sl_force]
  port :func_slp_sl_thold_0_b => [:l1dcdt, :func_slp_sl_thold_0_b]
  port :func_slp_sl_force => [:l1dcdt, :func_slp_sl_force]
  port :d_mode_dc => [:l1dcdt, :d_mode_dc]
  port :delay_lclkr_dc => [:l1dcdt, :delay_lclkr_dc]
  port :mpw1_dc_b => [:l1dcdt, :mpw1_dc_b]
  port :mpw2_dc_b => [:l1dcdt, :mpw2_dc_b]
  port :l1dcdt_scan_in => [:l1dcdt, :scan_in]
  port [:l1dcdt, :scan_out] => :dir_tag_scanout

  instance :rel4_dir_wr_val_reg, TriRlmlatchP
  port :vdd => [:rel4_dir_wr_val_reg, :vd]
  port :gnd => [:rel4_dir_wr_val_reg, :gd]
  port :clk => [:rel4_dir_wr_val_reg, :clk]
  port :rst => [:rel4_dir_wr_val_reg, :rst]
  port :tiup => [:rel4_dir_wr_val_reg, :act]
  port :func_sl_force => [:rel4_dir_wr_val_reg, :force_t]
  port :func_sl_thold_0_b => [:rel4_dir_wr_val_reg, :thold_b]
  port :d_mode_dc => [:rel4_dir_wr_val_reg, :d_mode]
  port :sg_0 => [:rel4_dir_wr_val_reg, :sg]
  port :delay_lclkr_dc => [:rel4_dir_wr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel4_dir_wr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel4_dir_wr_val_reg, :mpw2_b]
  port :rel4_dir_wr_val_reg_scin => [:rel4_dir_wr_val_reg, :scin]
  port :rel4_dir_wr_val_d => [:rel4_dir_wr_val_reg, :din]
  port [:rel4_dir_wr_val_reg, :scout] => :rel4_dir_wr_val_reg_scout
  port [:rel4_dir_wr_val_reg, :dout] => :rel4_dir_wr_val_q

  instance :spr_xucr0_dcdis_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_dcdis_reg, :vd]
  port :gnd => [:spr_xucr0_dcdis_reg, :gd]
  port :clk => [:spr_xucr0_dcdis_reg, :clk]
  port :rst => [:spr_xucr0_dcdis_reg, :rst]
  port :tiup => [:spr_xucr0_dcdis_reg, :act]
  port :func_sl_force => [:spr_xucr0_dcdis_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_dcdis_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_dcdis_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_dcdis_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_dcdis_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_dcdis_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_dcdis_reg, :mpw2_b]
  port :spr_xucr0_dcdis_reg_scin => [:spr_xucr0_dcdis_reg, :scin]
  port :spr_xucr0_dcdis_d => [:spr_xucr0_dcdis_reg, :din]
  port [:spr_xucr0_dcdis_reg, :scout] => :spr_xucr0_dcdis_reg_scout
  port [:spr_xucr0_dcdis_reg, :dout] => :spr_xucr0_dcdis_q

  instance :spr_xucr0_cls_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_cls_reg, :vd]
  port :gnd => [:spr_xucr0_cls_reg, :gd]
  port :clk => [:spr_xucr0_cls_reg, :clk]
  port :rst => [:spr_xucr0_cls_reg, :rst]
  port :tiup => [:spr_xucr0_cls_reg, :act]
  port :func_sl_force => [:spr_xucr0_cls_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_cls_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_cls_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_cls_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_cls_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_cls_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_cls_reg, :mpw2_b]
  port :spr_xucr0_cls_reg_scin => [:spr_xucr0_cls_reg, :scin]
  port :spr_xucr0_cls_d => [:spr_xucr0_cls_reg, :din]
  port [:spr_xucr0_cls_reg, :scout] => :spr_xucr0_cls_reg_scout
  port [:spr_xucr0_cls_reg, :dout] => :spr_xucr0_cls_q

  behavior do
    tiup <= lit(1, width: 1)
    unused <= stq3_miss
    rel4_dir_wr_val_d <= rel3_dir_wr_val
    stq1_lru_upd <= (lsq_ctl_stq1_store_val & (~lsq_ctl_stq1_inval))
    spr_xucr0_dcdis_d <= xu_lq_spr_xucr0_dcdis
    spr_xucr0_cls_d <= xu_lq_spr_xucr0_cls
    spr_xucr0_cls_b <= (~spr_xucr0_cls_q)
    ctl_dat_ex4_way_hit <= cat(
      ex4_way_hit_a, ex4_way_hit_b, ex4_way_hit_c, ex4_way_hit_d, ex4_way_hit_e, ex4_way_hit_f,
      ex4_way_hit_g, ex4_way_hit_h
    )
    dir_arr_wr_way <= dir_arr_wr_way_int
    dir_arr_wr_addr <= dir_arr_wr_addr_int
    dir_dcc_ex2_eff_addr <= cat(ex2_eff_addr[63..4], ex2_lwr_p_addr)
    dir_dcc_stq3_hit <= stq3_hit
    dir_dcc_ex4_hit <= ex4_l1hit
    dir_dcc_ex4_miss <= ex4_l1miss
    dir_dec_rel3_dir_wr_val <= rel3_dir_wr_val
    dir_dec_rel3_dir_wr_addr <= rel3_dir_wr_addr
    siv <= cat(cat(spr_xucr0_dcdis_reg_scout, spr_xucr0_cls_reg_scout), dir_tag_scanout)
    l1dcdv_lsq_ctl_stq1_addr <= lsq_ctl_stq1_addr[5..0]
    l1dcdv_ex2_eff_addr <= ex2_eff_addr[11..6]
    l1dcdv_scan_in <= scan_in[4..2]
    l1dcdl_lsq_ctl_stq1_addr <= lsq_ctl_stq1_addr[5..0]
    l1dcdl_ex2_eff_addr <= ex2_eff_addr[11..6]
    l1dcdl_scan_in <= scan_in[1]
    l1dcdt_scan_in <= scan_in[0]
    rel4_dir_wr_val_reg_scin <= spr_xucr0_dcdis_reg_scout
    spr_xucr0_dcdis_reg_scin <= spr_xucr0_cls_reg_scout
    spr_xucr0_cls_reg_scin <= dir_tag_scanout
    _ex2_lwr_p_addr_0_0_1 = (((dcc_dir_ex2_frc_align16 | dcc_dir_ex2_frc_align8) | dcc_dir_ex2_frc_align4) | dcc_dir_ex2_frc_align2)
    ex2_lwr_p_addr_0_0 <= (ex2_eff_addr[0] & (~_ex2_lwr_p_addr_0_0_1))
    ex2_lwr_p_addr_1_1 <= (ex2_eff_addr[1] & (~((dcc_dir_ex2_frc_align16 | dcc_dir_ex2_frc_align8) | dcc_dir_ex2_frc_align4)))
    ex2_lwr_p_addr_2_2 <= (ex2_eff_addr[2] & (~(dcc_dir_ex2_frc_align16 | dcc_dir_ex2_frc_align8)))
    ex2_lwr_p_addr_3_3 <= (ex2_eff_addr[3] & (~dcc_dir_ex2_frc_align16))
    ex2_lwr_p_addr <= cat(ex2_lwr_p_addr_3_3, ex2_lwr_p_addr_2_2, ex2_lwr_p_addr_1_1, ex2_lwr_p_addr_0_0)
    scan_out_0_0 <= rel4_dir_wr_val_reg_scout
    scan_out <= cat(l1dcdv_scan_out, l1dcdl_scan_out, scan_out_0_0)
    dir_arr_wr_enable <= cat(
      self.Mode64b_agen_ary_write_act_01, self.Mode64b_agen_ary_write_act_23,
      self.Mode64b_agen_ary_write_act_45, self.Mode64b_agen_ary_write_act_67
    )
    sov <= cat(rel4_dir_wr_val_reg_scout, spr_xucr0_dcdis_reg_scout, spr_xucr0_cls_reg_scout)
  end
end
