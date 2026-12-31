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

# dev/verilog/work/iuq_bp.v:31 (fixed configuration)
class IuqBp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_bp"
  end

  input :iu2_0_bh0_rd_data, width: 2
  input :iu2_1_bh0_rd_data, width: 2
  input :iu2_2_bh0_rd_data, width: 2
  input :iu2_3_bh0_rd_data, width: 2
  input :iu2_0_bh1_rd_data, width: 2
  input :iu2_1_bh1_rd_data, width: 2
  input :iu2_2_bh1_rd_data, width: 2
  input :iu2_3_bh1_rd_data, width: 2
  input :iu2_0_bh2_rd_data
  input :iu2_1_bh2_rd_data
  input :iu2_2_bh2_rd_data
  input :iu2_3_bh2_rd_data
  output :iu0_bh0_rd_addr, width: 10
  output :iu0_bh1_rd_addr, width: 10
  output :iu0_bh2_rd_addr, width: 9
  output :iu0_bh0_rd_act
  output :iu0_bh1_rd_act
  output :iu0_bh2_rd_act
  output :ex5_bh0_wr_data, width: 2
  output :ex5_bh1_wr_data, width: 2
  output :ex5_bh2_wr_data
  output :ex5_bh0_wr_addr, width: 10
  output :ex5_bh1_wr_addr, width: 10
  output :ex5_bh2_wr_addr, width: 9
  output :ex5_bh0_wr_act, width: 4
  output :ex5_bh1_wr_act, width: 4
  output :ex5_bh2_wr_act, width: 4
  output :iu0_btb_rd_addr, width: 6
  output :iu0_btb_rd_act
  input :iu2_btb_rd_data, width: 64
  output :ex5_btb_wr_addr, width: 6
  output :ex5_btb_wr_act
  output :ex5_btb_wr_data, width: 64
  input :ic_bp_iu0_val
  input :ic_bp_iu0_ifar, width: 10
  input :ic_bp_iu2_val, width: 4
  input :ic_bp_iu2_ifar, width: 20
  input :ic_bp_iu2_error, width: 3
  input :ic_bp_iu2_2ucode
  input :ic_bp_iu2_flush
  input :ic_bp_iu3_flush
  input :ic_bp_iu3_ecc_err
  input :ic_bp_iu2_0_instr, width: 36
  input :ic_bp_iu2_1_instr, width: 36
  input :ic_bp_iu2_2_instr, width: 36
  input :ic_bp_iu2_3_instr, width: 36
  output :bp_ib_iu3_val, width: 4
  output :bp_ib_iu3_ifar, width: 20
  output :bp_ib_iu3_bta, width: 20
  output :bp_ib_iu3_0_instr, width: 70
  output :bp_ib_iu3_1_instr, width: 70
  output :bp_ib_iu3_2_instr, width: 70
  output :bp_ib_iu3_3_instr, width: 70
  output :bp_ic_iu3_hold
  output :bp_ic_iu2_redirect
  output :bp_ic_iu3_redirect
  output :bp_ic_iu4_redirect
  output :bp_ic_redirect_ifar, width: 20
  input :cp_bp_ifar, width: 20
  input :cp_bp_val
  input :cp_bp_bh0_hist, width: 2
  input :cp_bp_bh1_hist, width: 2
  input :cp_bp_bh2_hist, width: 2
  input :cp_bp_br_pred
  input :cp_bp_br_taken
  input :cp_bp_bh_update
  input :cp_bp_bcctr
  input :cp_bp_bclr
  input :cp_bp_getNIA
  input :cp_bp_group
  input :cp_bp_lk
  input :cp_bp_bh, width: 2
  input :cp_bp_bta, width: 20
  input :cp_bp_gshare, width: 10
  input :cp_bp_ls_ptr, width: 3
  input :cp_bp_btb_hist, width: 2
  input :cp_bp_btb_entry
  input :br_iu_gshare, width: 18
  input :br_iu_ls_ptr, width: 3
  input :br_iu_ls_data, width: 20
  input :br_iu_ls_update
  input :iu_flush
  input :br_iu_redirect
  input :cp_flush
  input :ib_ic_iu4_redirect
  input :uc_iu4_flush
  input :spr_bp_config, width: 6
  input :spr_bp_size, width: 2
  input :xu_iu_msr_de
  input :xu_iu_dbcr0_icmp
  input :xu_iu_dbcr0_brt
  input :xu_iu_iac1_en
  input :xu_iu_iac2_en
  input :xu_iu_iac3_en
  input :xu_iu_iac4_en
  input :lq_iu_spr_dbcr3_ivc
  input :xu_iu_single_instr_mode
  input :spr_single_issue
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_iu_sg_2
  input :pc_iu_func_sl_thold_2
  input :clkoff_b
  input :act_dis
  input :tc_ac_ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in, width: 2
  output :scan_out, width: 2

  wire :fuse_en
  wire :bp_dy_en
  wire :bp_st_en
  wire :bp_bt_en
  wire :bp_gs_mode, width: 2
  wire :bp_config_d, width: 7
  wire :bp_config_q, width: 7
  wire :iu0_bh_ti0gs0_rd_addr, width: 10
  wire :iu0_bh_ti0gs1_rd_addr, width: 10
  wire :iu0_bh_ti0gs2_rd_addr, width: 9
  wire :iu0_gshare0, width: 10
  wire :iu0_gshare1, width: 10
  wire :iu0_gshare2, width: 9
  wire :ex5_bh_ti0gs0_wr_addr, width: 10
  wire :ex5_bh_ti0gs1_wr_addr, width: 10
  wire :ex5_bh_ti0gs2_wr_addr, width: 9
  wire :ex5_gshare0, width: 10
  wire :ex5_gshare1, width: 10
  wire :ex5_gshare2, width: 9
  wire :ex5_bh_wr_act, width: 4
  wire :gshare_act
  wire :gshare_taken
  wire :gshare_shift, width: 5
  wire :gshare_shift1, width: 5
  wire :gshare_shift2, width: 5
  wire :gshare_shift3, width: 5
  wire :gshare_shift4, width: 5
  wire :gshare_shift0_d, width: 5
  wire :gshare_shift0_q, width: 5
  wire :cp_gshare_shift
  wire :cp_gshare_taken
  wire :cp_gshare_d, width: 16
  wire :cp_gshare_q, width: 16
  wire :gshare_d, width: 16
  wire :gshare_q, width: 16
  wire :iu1_gshare_d, width: 10
  wire :iu1_gshare_q, width: 10
  wire :iu2_gshare_d, width: 10
  wire :iu2_gshare_q, width: 10
  wire :iu2_0_bh_pred
  wire :iu2_1_bh_pred
  wire :iu2_2_bh_pred
  wire :iu2_3_bh_pred
  wire :iu2_0_bh0_hist, width: 2
  wire :iu2_1_bh0_hist, width: 2
  wire :iu2_2_bh0_hist, width: 2
  wire :iu2_3_bh0_hist, width: 2
  wire :iu2_0_bh1_hist, width: 2
  wire :iu2_1_bh1_hist, width: 2
  wire :iu2_2_bh1_hist, width: 2
  wire :iu2_3_bh1_hist, width: 2
  wire :iu2_0_bh2_hist
  wire :iu2_1_bh2_hist
  wire :iu2_2_bh2_hist
  wire :iu2_3_bh2_hist
  wire :iu2_fuse, width: 4
  wire :iu2_uc, width: 4
  wire :iu2_br_val, width: 4
  wire :iu2_br_hard, width: 4
  wire :iu2_hint_val, width: 4
  wire :iu2_hint, width: 4
  wire :iu2_bh_pred, width: 4
  wire :iu2_bh_update, width: 4
  wire :iu2_br_dynamic, width: 4
  wire :iu2_br_static, width: 4
  wire :iu2_br_pred, width: 4
  wire :iu2_instr_pri, width: 34
  wire :iu2_lnk, width: 20
  wire :iu2_btb, width: 20
  wire :iu2_ls_ptr, width: 3
  wire :iu2_btb_tag, width: 20
  wire :iu2_btb_link
  wire :iu2_btb_hist, width: 2
  wire :iu2_btb_entry, width: 4
  wire :iu1_flush
  wire :iu2_flush
  wire :iu2_redirect
  wire :iu3_btb_redirect_d
  wire :iu3_btb_redirect_q
  wire :iu3_btb_misdirect_d
  wire :iu3_btb_misdirect_q
  wire :iu3_btb_link_d
  wire :iu3_btb_link_q
  wire :iu0_btb_hist_new, width: 2
  wire :iu0_btb_hist_out, width: 128
  wire :iu0_btb_hist_act
  wire :iu0_btb_hist_d, width: 128
  wire :iu0_btb_hist_q, width: 128
  wire :iu1_btb_hist_d, width: 2
  wire :iu1_btb_hist_q, width: 2
  wire :iu2_btb_hist_d, width: 2
  wire :iu2_btb_hist_q, width: 2
  wire :ex5_btb_hist_out, width: 128
  wire :ex5_btb_hist, width: 2
  wire :ex5_btb_repl_cnt, width: 2
  wire :ex5_btb_repl_new, width: 2
  wire :ex5_btb_repl_out, width: 128
  wire :ex5_btb_repl_d, width: 128
  wire :ex5_btb_repl_q, width: 128
  wire :iu3_b_d
  wire :iu3_b_q
  wire :iu3_bd, width: 20
  wire :iu3_li, width: 20
  wire :iu3_act
  wire :iu3_instr_act, width: 4
  wire :iu3_bh_update, width: 4
  wire :iu3_br_pred, width: 4
  wire :iu3_bh_d, width: 2
  wire :iu3_bh_q, width: 2
  wire :iu3_lk_d
  wire :iu3_lk_q
  wire :iu3_aa_d
  wire :iu3_aa_q
  wire :iu3_bclr_d
  wire :iu3_bclr_q
  wire :iu3_bcctr_d
  wire :iu3_bcctr_q
  wire :iu3_opcode_d, width: 6
  wire :iu3_opcode_q, width: 6
  wire :iu3_bo_d, width: 5
  wire :iu3_bo_q, width: 5
  wire :iu3_bi_d, width: 5
  wire :iu3_bi_q, width: 5
  wire :iu3_getNIA
  wire :iu3_tar_d, width: 24
  wire :iu3_tar_q, width: 24
  wire :iu3_abs, width: 20
  wire :iu3_ifar_d, width: 20
  wire :iu3_ifar_q, width: 20
  wire :iu3_ifar_pri_d, width: 2
  wire :iu3_ifar_pri_q, width: 2
  wire :iu3_off, width: 20
  wire :iu3_bta, width: 20
  wire :iu3_lnk_d, width: 20
  wire :iu3_lnk_q, width: 20
  wire :iu3_btb_d, width: 20
  wire :iu3_btb_q, width: 20
  wire :iu3_nfg_d, width: 20
  wire :iu3_nfg_q, width: 20
  wire :iu3_pr_val_d
  wire :iu3_pr_val_q
  wire :iu3_val_d, width: 4
  wire :iu3_val_q, width: 4
  wire :iu3_0_instr_d, width: 61
  wire :iu3_0_instr_q, width: 61
  wire :iu3_1_instr_d, width: 61
  wire :iu3_1_instr_q, width: 61
  wire :iu3_2_instr_d, width: 61
  wire :iu3_2_instr_q, width: 61
  wire :iu3_3_instr_d, width: 61
  wire :iu3_3_instr_q, width: 61
  wire :bp_ib_iu3_bta_val
  wire :iu3_flush
  wire :iu3_redirect
  wire :iu3_redirect_early
  wire :iu4_flush
  wire :iu4_redirect_ifar_d, width: 20
  wire :iu4_redirect_ifar_q, width: 20
  wire :iu4_redirect_d
  wire :iu4_redirect_q
  wire :iu4_redirect_act
  wire :iu4_act
  wire :iu4_ls_push_d
  wire :iu4_ls_push_q
  wire :iu4_ls_pop_d
  wire :iu4_ls_pop_q
  wire :iu4_ifar_d, width: 20
  wire :iu4_ifar_q, width: 20
  wire :ex5_ifar_d, width: 20
  wire :ex5_ifar_q, width: 20
  wire :ex5_val_d
  wire :ex5_val_q
  wire :ex5_bh_update_d
  wire :ex5_bh_update_q
  wire :ex5_gshare_d, width: 10
  wire :ex5_gshare_q, width: 10
  wire :ex5_bh0_hist_d, width: 2
  wire :ex5_bh0_hist_q, width: 2
  wire :ex5_bh1_hist_d, width: 2
  wire :ex5_bh1_hist_q, width: 2
  wire :ex5_bh2_hist_d, width: 2
  wire :ex5_bh2_hist_q, width: 2
  wire :ex5_br_pred_d
  wire :ex5_br_pred_q
  wire :ex5_br_taken_d
  wire :ex5_br_taken_q
  wire :ex5_bcctr_d
  wire :ex5_bcctr_q
  wire :ex5_bclr_d
  wire :ex5_bclr_q
  wire :ex5_getNIA_d
  wire :ex5_getNIA_q
  wire :ex5_group_d
  wire :ex5_group_q
  wire :ex5_lk_d
  wire :ex5_lk_q
  wire :ex5_bh_d, width: 2
  wire :ex5_bh_q, width: 2
  wire :ex5_bta_d, width: 20
  wire :ex5_bta_q, width: 20
  wire :ex5_ls_ptr_d, width: 8
  wire :ex5_ls_ptr_q, width: 8
  wire :ex5_btb_hist_d, width: 2
  wire :ex5_btb_hist_q, width: 2
  wire :ex5_btb_entry_d
  wire :ex5_btb_entry_q
  wire :ex5_ls_push_d
  wire :ex5_ls_push_q
  wire :ex5_ls_pop_d
  wire :ex5_ls_pop_q
  wire :ex6_ls_ptr_act
  wire :ex6_ls_t0_ptr_d, width: 8
  wire :ex6_ls_t0_ptr_q, width: 8
  wire :ex5_flush_d
  wire :ex5_flush_q
  wire :ex5_bh0_dec
  wire :ex5_bh0_inc
  wire :ex5_bh1_dec
  wire :ex5_bh1_inc
  wire :ex5_bh2_dec
  wire :ex5_bh2_inc
  wire :ex5_bh0_wr_en
  wire :ex5_bh1_wr_en
  wire :ex5_bh2_wr_en
  wire :iu5_ls_t0_ptr_d, width: 8
  wire :iu5_ls_t0_ptr_q, width: 8
  wire :iu5_ls_ptr_act
  wire :iu4_ls_update
  wire :ex5_ls_update
  wire :ex5_repair
  wire :iu4_nia, width: 20
  wire :ex5_nia, width: 20
  wire :iu5_ls_t00_d, width: 20
  wire :iu5_ls_t00_q, width: 20
  wire :iu5_ls_t01_d, width: 20
  wire :iu5_ls_t01_q, width: 20
  wire :iu5_ls_t02_d, width: 20
  wire :iu5_ls_t02_q, width: 20
  wire :iu5_ls_t03_d, width: 20
  wire :iu5_ls_t03_q, width: 20
  wire :iu5_ls_t04_d, width: 20
  wire :iu5_ls_t04_q, width: 20
  wire :iu5_ls_t05_d, width: 20
  wire :iu5_ls_t05_q, width: 20
  wire :iu5_ls_t06_d, width: 20
  wire :iu5_ls_t06_q, width: 20
  wire :iu5_ls_t07_d, width: 20
  wire :iu5_ls_t07_q, width: 20
  wire :iu5_ls_t0_act, width: 8
  wire :ex6_ls_t00_d, width: 20
  wire :ex6_ls_t00_q, width: 20
  wire :ex6_ls_t01_d, width: 20
  wire :ex6_ls_t01_q, width: 20
  wire :ex6_ls_t02_d, width: 20
  wire :ex6_ls_t02_q, width: 20
  wire :ex6_ls_t03_d, width: 20
  wire :ex6_ls_t03_q, width: 20
  wire :ex6_ls_t04_d, width: 20
  wire :ex6_ls_t04_q, width: 20
  wire :ex6_ls_t05_d, width: 20
  wire :ex6_ls_t05_q, width: 20
  wire :ex6_ls_t06_d, width: 20
  wire :ex6_ls_t06_q, width: 20
  wire :ex6_ls_t07_d, width: 20
  wire :ex6_ls_t07_q, width: 20
  wire :ex6_ls_t0_act, width: 8
  wire :br_iu_redirect_q
  wire :cp_flush_q
  wire :iu_flush_q
  wire :br_iu_gshare_d, width: 18
  wire :br_iu_gshare_q, width: 18
  wire :br_iu_ls_ptr_d, width: 8
  wire :br_iu_ls_ptr_q, width: 8
  wire :br_iu_ls_data_d, width: 20
  wire :br_iu_ls_data_q, width: 20
  wire :br_iu_ls_update_d
  wire :br_iu_ls_update_q
  wire :xnop, width: 32
  wire :tiup
  wire :tidn
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :siv0, width: 625
  wire :sov0, width: 625
  wire :siv1, width: 730
  wire :sov1, width: 730
  wire :iu0_val
  wire :iu3_gs_count_next, width: 2
  wire :iu3_gs_count, width: 2
  wire :iu3_gs_counts, width: 6
  wire :iu3_gs_count0, width: 2
  wire :iu3_gs_count1, width: 2
  wire :iu3_gs_count2, width: 2
  wire :iu3_gs_count3, width: 2
  wire :iu3_gs_pos, width: 3
  wire :cp_gs_count, width: 2
  wire :cp_gs_count_d, width: 2
  wire :cp_gs_count_q, width: 2
  wire :cp_gs_taken
  wire :cp_gs_taken_d
  wire :cp_gs_taken_q
  wire :cp_gs_group
  wire :iu3_gs_pos_d, width: 3
  wire :iu3_gs_pos_q, width: 3
  wire :iu2_gs_pos_d, width: 3
  wire :iu2_gs_pos_q, width: 3
  wire :iu1_gs_pos_d, width: 3
  wire :iu1_gs_pos_q, width: 3
  wire :ex5_bh0_hist, width: 2
  wire :ex5_bh1_hist, width: 2
  wire :bcache_bh0_hist, width: 2
  wire :bcache_bh1_hist, width: 2
  wire :bcache_bh0_wr_data, width: 2
  wire :bcache_bh1_wr_data, width: 2
  wire :bcache_wr_addr, width: 12
  wire :bcache_data_new, width: 16
  wire :bcache_data0_d, width: 16
  wire :bcache_data0_q, width: 16
  wire :bcache_data1_d, width: 16
  wire :bcache_data1_q, width: 16
  wire :bcache_data2_d, width: 16
  wire :bcache_data2_q, width: 16
  wire :bcache_data3_d, width: 16
  wire :bcache_data3_q, width: 16
  wire :bcache_data4_d, width: 16
  wire :bcache_data4_q, width: 16
  wire :bcache_data5_d, width: 16
  wire :bcache_data5_q, width: 16
  wire :bcache_data6_d, width: 16
  wire :bcache_data6_q, width: 16
  wire :bcache_data7_d, width: 16
  wire :bcache_data7_q, width: 16
  wire :bcache_hit, width: 8
  wire :bcache_shift, width: 8
  wire :xhdl2_repl_cnt_0_id, width: 6
  wire :xhdl2_repl_cnt_1_id, width: 6
  wire :xhdl2_repl_cnt_2_id, width: 6
  wire :xhdl2_repl_cnt_3_id, width: 6
  wire :xhdl2_repl_cnt_4_id, width: 6
  wire :xhdl2_repl_cnt_5_id, width: 6
  wire :xhdl2_repl_cnt_6_id, width: 6
  wire :xhdl2_repl_cnt_7_id, width: 6
  wire :xhdl2_repl_cnt_8_id, width: 6
  wire :xhdl2_repl_cnt_9_id, width: 6
  wire :xhdl2_repl_cnt_10_id, width: 6
  wire :xhdl2_repl_cnt_11_id, width: 6
  wire :xhdl2_repl_cnt_12_id, width: 6
  wire :xhdl2_repl_cnt_13_id, width: 6
  wire :xhdl2_repl_cnt_14_id, width: 6
  wire :xhdl2_repl_cnt_15_id, width: 6
  wire :xhdl2_repl_cnt_16_id, width: 6
  wire :xhdl2_repl_cnt_17_id, width: 6
  wire :xhdl2_repl_cnt_18_id, width: 6
  wire :xhdl2_repl_cnt_19_id, width: 6
  wire :xhdl2_repl_cnt_20_id, width: 6
  wire :xhdl2_repl_cnt_21_id, width: 6
  wire :xhdl2_repl_cnt_22_id, width: 6
  wire :xhdl2_repl_cnt_23_id, width: 6
  wire :xhdl2_repl_cnt_24_id, width: 6
  wire :xhdl2_repl_cnt_25_id, width: 6
  wire :xhdl2_repl_cnt_26_id, width: 6
  wire :xhdl2_repl_cnt_27_id, width: 6
  wire :xhdl2_repl_cnt_28_id, width: 6
  wire :xhdl2_repl_cnt_29_id, width: 6
  wire :xhdl2_repl_cnt_30_id, width: 6
  wire :xhdl2_repl_cnt_31_id, width: 6
  wire :xhdl2_repl_cnt_32_id, width: 6
  wire :xhdl2_repl_cnt_33_id, width: 6
  wire :xhdl2_repl_cnt_34_id, width: 6
  wire :xhdl2_repl_cnt_35_id, width: 6
  wire :xhdl2_repl_cnt_36_id, width: 6
  wire :xhdl2_repl_cnt_37_id, width: 6
  wire :xhdl2_repl_cnt_38_id, width: 6
  wire :xhdl2_repl_cnt_39_id, width: 6
  wire :xhdl2_repl_cnt_40_id, width: 6
  wire :xhdl2_repl_cnt_41_id, width: 6
  wire :xhdl2_repl_cnt_42_id, width: 6
  wire :xhdl2_repl_cnt_43_id, width: 6
  wire :xhdl2_repl_cnt_44_id, width: 6
  wire :xhdl2_repl_cnt_45_id, width: 6
  wire :xhdl2_repl_cnt_46_id, width: 6
  wire :xhdl2_repl_cnt_47_id, width: 6
  wire :xhdl2_repl_cnt_48_id, width: 6
  wire :xhdl2_repl_cnt_49_id, width: 6
  wire :xhdl2_repl_cnt_50_id, width: 6
  wire :xhdl2_repl_cnt_51_id, width: 6
  wire :xhdl2_repl_cnt_52_id, width: 6
  wire :xhdl2_repl_cnt_53_id, width: 6
  wire :xhdl2_repl_cnt_54_id, width: 6
  wire :xhdl2_repl_cnt_55_id, width: 6
  wire :xhdl2_repl_cnt_56_id, width: 6
  wire :xhdl2_repl_cnt_57_id, width: 6
  wire :xhdl2_repl_cnt_58_id, width: 6
  wire :xhdl2_repl_cnt_59_id, width: 6
  wire :xhdl2_repl_cnt_60_id, width: 6
  wire :xhdl2_repl_cnt_61_id, width: 6
  wire :xhdl2_repl_cnt_62_id, width: 6
  wire :xhdl2_repl_cnt_63_id, width: 6
  wire :xhdl3_btb_hist_0_id, width: 6
  wire :xhdl3_btb_hist_1_id, width: 6
  wire :xhdl3_btb_hist_2_id, width: 6
  wire :xhdl3_btb_hist_3_id, width: 6
  wire :xhdl3_btb_hist_4_id, width: 6
  wire :xhdl3_btb_hist_5_id, width: 6
  wire :xhdl3_btb_hist_6_id, width: 6
  wire :xhdl3_btb_hist_7_id, width: 6
  wire :xhdl3_btb_hist_8_id, width: 6
  wire :xhdl3_btb_hist_9_id, width: 6
  wire :xhdl3_btb_hist_10_id, width: 6
  wire :xhdl3_btb_hist_11_id, width: 6
  wire :xhdl3_btb_hist_12_id, width: 6
  wire :xhdl3_btb_hist_13_id, width: 6
  wire :xhdl3_btb_hist_14_id, width: 6
  wire :xhdl3_btb_hist_15_id, width: 6
  wire :xhdl3_btb_hist_16_id, width: 6
  wire :xhdl3_btb_hist_17_id, width: 6
  wire :xhdl3_btb_hist_18_id, width: 6
  wire :xhdl3_btb_hist_19_id, width: 6
  wire :xhdl3_btb_hist_20_id, width: 6
  wire :xhdl3_btb_hist_21_id, width: 6
  wire :xhdl3_btb_hist_22_id, width: 6
  wire :xhdl3_btb_hist_23_id, width: 6
  wire :xhdl3_btb_hist_24_id, width: 6
  wire :xhdl3_btb_hist_25_id, width: 6
  wire :xhdl3_btb_hist_26_id, width: 6
  wire :xhdl3_btb_hist_27_id, width: 6
  wire :xhdl3_btb_hist_28_id, width: 6
  wire :xhdl3_btb_hist_29_id, width: 6
  wire :xhdl3_btb_hist_30_id, width: 6
  wire :xhdl3_btb_hist_31_id, width: 6
  wire :xhdl3_btb_hist_32_id, width: 6
  wire :xhdl3_btb_hist_33_id, width: 6
  wire :xhdl3_btb_hist_34_id, width: 6
  wire :xhdl3_btb_hist_35_id, width: 6
  wire :xhdl3_btb_hist_36_id, width: 6
  wire :xhdl3_btb_hist_37_id, width: 6
  wire :xhdl3_btb_hist_38_id, width: 6
  wire :xhdl3_btb_hist_39_id, width: 6
  wire :xhdl3_btb_hist_40_id, width: 6
  wire :xhdl3_btb_hist_41_id, width: 6
  wire :xhdl3_btb_hist_42_id, width: 6
  wire :xhdl3_btb_hist_43_id, width: 6
  wire :xhdl3_btb_hist_44_id, width: 6
  wire :xhdl3_btb_hist_45_id, width: 6
  wire :xhdl3_btb_hist_46_id, width: 6
  wire :xhdl3_btb_hist_47_id, width: 6
  wire :xhdl3_btb_hist_48_id, width: 6
  wire :xhdl3_btb_hist_49_id, width: 6
  wire :xhdl3_btb_hist_50_id, width: 6
  wire :xhdl3_btb_hist_51_id, width: 6
  wire :xhdl3_btb_hist_52_id, width: 6
  wire :xhdl3_btb_hist_53_id, width: 6
  wire :xhdl3_btb_hist_54_id, width: 6
  wire :xhdl3_btb_hist_55_id, width: 6
  wire :xhdl3_btb_hist_56_id, width: 6
  wire :xhdl3_btb_hist_57_id, width: 6
  wire :xhdl3_btb_hist_58_id, width: 6
  wire :xhdl3_btb_hist_59_id, width: 6
  wire :xhdl3_btb_hist_60_id, width: 6
  wire :xhdl3_btb_hist_61_id, width: 6
  wire :xhdl3_btb_hist_62_id, width: 6
  wire :xhdl3_btb_hist_63_id, width: 6
  wire :iu0_btb_hist_reg_scin, width: 128
  wire :iu0_btb_hist_reg_scout, width: 128
  wire :iu0_btb_hist_reg_dout, width: 128
  wire :iu1_btb_hist_reg_scin, width: 2
  wire :iu1_btb_hist_reg_scout, width: 2
  wire :iu1_btb_hist_reg_dout, width: 2
  wire :iu2_btb_hist_reg_scin, width: 2
  wire :iu2_btb_hist_reg_scout, width: 2
  wire :iu2_btb_hist_reg_dout, width: 2
  wire :gshare_reg_scin, width: 16
  wire :gshare_reg_scout, width: 16
  wire :gshare_reg_dout, width: 16
  wire :gshare_shift0_reg_scin, width: 5
  wire :gshare_shift0_reg_scout, width: 5
  wire :gshare_shift0_reg_dout, width: 5
  wire :cp_gshare_reg_scin, width: 16
  wire :cp_gshare_reg_scout, width: 16
  wire :cp_gshare_reg_dout, width: 16
  wire :cp_gs_count_reg_scin, width: 2
  wire :cp_gs_count_reg_scout, width: 2
  wire :cp_gs_count_reg_dout, width: 2
  wire :cp_gs_taken_reg_scin
  wire :cp_gs_taken_reg_scout
  wire :iu1_gs_pos_reg_scin, width: 3
  wire :iu1_gs_pos_reg_scout, width: 3
  wire :iu1_gs_pos_reg_dout, width: 3
  wire :iu2_gs_pos_reg_scin, width: 3
  wire :iu2_gs_pos_reg_scout, width: 3
  wire :iu2_gs_pos_reg_dout, width: 3
  wire :iu3_gs_pos_reg_scin, width: 3
  wire :iu3_gs_pos_reg_scout, width: 3
  wire :iu3_gs_pos_reg_dout, width: 3
  wire :iu1_gshare_reg_scin, width: 10
  wire :iu1_gshare_reg_scout, width: 10
  wire :iu1_gshare_reg_dout, width: 10
  wire :iu2_gshare_reg_scin, width: 10
  wire :iu2_gshare_reg_scout, width: 10
  wire :iu2_gshare_reg_dout, width: 10
  wire :iu3_bh_reg_scin, width: 2
  wire :iu3_bh_reg_scout, width: 2
  wire :iu3_bh_reg_dout, width: 2
  wire :iu3_lk_reg_scin
  wire :iu3_lk_reg_scout
  wire :iu3_aa_reg_scin
  wire :iu3_aa_reg_scout
  wire :iu3_b_reg_scin
  wire :iu3_b_reg_scout
  wire :iu3_bclr_reg_scin
  wire :iu3_bclr_reg_scout
  wire :iu3_bcctr_reg_scin
  wire :iu3_bcctr_reg_scout
  wire :iu3_opcode_reg_scin, width: 6
  wire :iu3_opcode_reg_scout, width: 6
  wire :iu3_opcode_reg_dout, width: 6
  wire :iu3_bo_reg_scin, width: 5
  wire :iu3_bo_reg_scout, width: 5
  wire :iu3_bo_reg_dout, width: 5
  wire :iu3_bi_reg_scin, width: 5
  wire :iu3_bi_reg_scout, width: 5
  wire :iu3_bi_reg_dout, width: 5
  wire :iu3_tar_reg_scin, width: 24
  wire :iu3_tar_reg_scout, width: 24
  wire :iu3_tar_reg_dout, width: 24
  wire :iu3_ifar_reg_scin, width: 20
  wire :iu3_ifar_reg_scout, width: 20
  wire :iu3_ifar_reg_dout, width: 20
  wire :iu3_ifar_pri_reg_scin, width: 2
  wire :iu3_ifar_pri_reg_scout, width: 2
  wire :iu3_ifar_pri_reg_dout, width: 2
  wire :iu3_pr_val_reg_scin
  wire :iu3_pr_val_reg_scout
  wire :iu3_lnk_reg_scin, width: 20
  wire :iu3_lnk_reg_scout, width: 20
  wire :iu3_btb_reg_scin, width: 20
  wire :iu3_btb_reg_scout, width: 20
  wire :iu3_val_reg_scin, width: 4
  wire :iu3_val_reg_scout, width: 4
  wire :iu3_val_reg_dout, width: 4
  wire :iu3_0_instr_reg_act
  wire :iu3_0_instr_reg_scin, width: 61
  wire :iu3_0_instr_reg_scout, width: 61
  wire :iu3_1_instr_reg_act
  wire :iu3_1_instr_reg_scin, width: 61
  wire :iu3_1_instr_reg_scout, width: 61
  wire :iu3_2_instr_reg_act
  wire :iu3_2_instr_reg_scin, width: 61
  wire :iu3_2_instr_reg_scout, width: 61
  wire :iu3_3_instr_reg_act
  wire :iu3_3_instr_reg_scin, width: 61
  wire :iu3_3_instr_reg_scout, width: 61
  wire :iu3_btb_redirect_reg_scin
  wire :iu3_btb_redirect_reg_scout
  wire :iu3_btb_misdirect_reg_scin
  wire :iu3_btb_misdirect_reg_scout
  wire :iu3_btb_link_reg_scin
  wire :iu3_btb_link_reg_scout
  wire :iu3_nfg_reg_scin, width: 20
  wire :iu3_nfg_reg_scout, width: 20
  wire :iu3_nfg_reg_dout, width: 20
  wire :iu4_redirect_ifar_reg_scin, width: 20
  wire :iu4_redirect_ifar_reg_scout, width: 20
  wire :iu4_redirect_ifar_reg_dout, width: 20
  wire :iu4_redirect_reg_scin
  wire :iu4_redirect_reg_scout
  wire :iu4_ls_push_reg_scin
  wire :iu4_ls_push_reg_scout
  wire :iu4_ls_pop_reg_scin
  wire :iu4_ls_pop_reg_scout
  wire :iu4_ifar_reg_scin, width: 20
  wire :iu4_ifar_reg_scout, width: 20
  wire :iu4_ifar_reg_dout, width: 20
  wire :iu5_ls_t0_ptr_reg_scin, width: 8
  wire :iu5_ls_t0_ptr_reg_scout, width: 8
  wire :iu5_ls_t0_ptr_reg_dout, width: 8
  wire :iu5_ls_t00_reg_act
  wire :iu5_ls_t00_reg_scin, width: 20
  wire :iu5_ls_t00_reg_scout, width: 20
  wire :iu5_ls_t00_reg_dout, width: 20
  wire :iu5_ls_t01_reg_act
  wire :iu5_ls_t01_reg_scin, width: 20
  wire :iu5_ls_t01_reg_scout, width: 20
  wire :iu5_ls_t01_reg_dout, width: 20
  wire :iu5_ls_t02_reg_act
  wire :iu5_ls_t02_reg_scin, width: 20
  wire :iu5_ls_t02_reg_scout, width: 20
  wire :iu5_ls_t02_reg_dout, width: 20
  wire :iu5_ls_t03_reg_act
  wire :iu5_ls_t03_reg_scin, width: 20
  wire :iu5_ls_t03_reg_scout, width: 20
  wire :iu5_ls_t03_reg_dout, width: 20
  wire :iu5_ls_t04_reg_act
  wire :iu5_ls_t04_reg_scin, width: 20
  wire :iu5_ls_t04_reg_scout, width: 20
  wire :iu5_ls_t04_reg_dout, width: 20
  wire :iu5_ls_t05_reg_act
  wire :iu5_ls_t05_reg_scin, width: 20
  wire :iu5_ls_t05_reg_scout, width: 20
  wire :iu5_ls_t05_reg_dout, width: 20
  wire :iu5_ls_t06_reg_act
  wire :iu5_ls_t06_reg_scin, width: 20
  wire :iu5_ls_t06_reg_scout, width: 20
  wire :iu5_ls_t06_reg_dout, width: 20
  wire :iu5_ls_t07_reg_act
  wire :iu5_ls_t07_reg_scin, width: 20
  wire :iu5_ls_t07_reg_scout, width: 20
  wire :iu5_ls_t07_reg_dout, width: 20
  wire :ex6_ls_t00_reg_act
  wire :ex6_ls_t00_reg_scin, width: 20
  wire :ex6_ls_t00_reg_scout, width: 20
  wire :ex6_ls_t00_reg_dout, width: 20
  wire :ex6_ls_t01_reg_act
  wire :ex6_ls_t01_reg_scin, width: 20
  wire :ex6_ls_t01_reg_scout, width: 20
  wire :ex6_ls_t01_reg_dout, width: 20
  wire :ex6_ls_t02_reg_act
  wire :ex6_ls_t02_reg_scin, width: 20
  wire :ex6_ls_t02_reg_scout, width: 20
  wire :ex6_ls_t02_reg_dout, width: 20
  wire :ex6_ls_t03_reg_act
  wire :ex6_ls_t03_reg_scin, width: 20
  wire :ex6_ls_t03_reg_scout, width: 20
  wire :ex6_ls_t03_reg_dout, width: 20
  wire :ex6_ls_t04_reg_act
  wire :ex6_ls_t04_reg_scin, width: 20
  wire :ex6_ls_t04_reg_scout, width: 20
  wire :ex6_ls_t04_reg_dout, width: 20
  wire :ex6_ls_t05_reg_act
  wire :ex6_ls_t05_reg_scin, width: 20
  wire :ex6_ls_t05_reg_scout, width: 20
  wire :ex6_ls_t05_reg_dout, width: 20
  wire :ex6_ls_t06_reg_act
  wire :ex6_ls_t06_reg_scin, width: 20
  wire :ex6_ls_t06_reg_scout, width: 20
  wire :ex6_ls_t06_reg_dout, width: 20
  wire :ex6_ls_t07_reg_act
  wire :ex6_ls_t07_reg_scin, width: 20
  wire :ex6_ls_t07_reg_scout, width: 20
  wire :ex6_ls_t07_reg_dout, width: 20
  wire :ex5_val_reg_scin
  wire :ex5_val_reg_scout
  wire :ex5_ifar_reg_scin, width: 20
  wire :ex5_ifar_reg_scout, width: 20
  wire :ex5_ifar_reg_dout, width: 20
  wire :ex5_bh_update_reg_scin
  wire :ex5_bh_update_reg_scout
  wire :ex5_gshare_reg_scin, width: 10
  wire :ex5_gshare_reg_scout, width: 10
  wire :ex5_gshare_reg_dout, width: 10
  wire :ex5_bh0_hist_reg_scin, width: 2
  wire :ex5_bh0_hist_reg_scout, width: 2
  wire :ex5_bh0_hist_reg_dout, width: 2
  wire :ex5_bh1_hist_reg_scin, width: 2
  wire :ex5_bh1_hist_reg_scout, width: 2
  wire :ex5_bh1_hist_reg_dout, width: 2
  wire :ex5_bh2_hist_reg_scin, width: 2
  wire :ex5_bh2_hist_reg_scout, width: 2
  wire :ex5_bh2_hist_reg_dout, width: 2
  wire :ex5_br_pred_reg_scin
  wire :ex5_br_pred_reg_scout
  wire :ex5_br_taken_reg_scin
  wire :ex5_br_taken_reg_scout
  wire :ex5_bcctr_reg_scin
  wire :ex5_bcctr_reg_scout
  wire :ex5_bclr_reg_scin
  wire :ex5_bclr_reg_scout
  wire :ex5_getNIA_reg_scin
  wire :ex5_getNIA_reg_scout
  wire :ex5_lk_reg_scin
  wire :ex5_lk_reg_scout
  wire :ex5_bh_reg_scin, width: 2
  wire :ex5_bh_reg_scout, width: 2
  wire :ex5_bh_reg_dout, width: 2
  wire :ex5_bta_reg_scin, width: 20
  wire :ex5_bta_reg_scout, width: 20
  wire :ex5_bta_reg_dout, width: 20
  wire :ex5_ls_ptr_reg_scin, width: 8
  wire :ex5_ls_ptr_reg_scout, width: 8
  wire :ex5_ls_ptr_reg_dout, width: 8
  wire :ex5_btb_hist_reg_scin, width: 2
  wire :ex5_btb_hist_reg_scout, width: 2
  wire :ex5_btb_hist_reg_dout, width: 2
  wire :ex5_btb_entry_reg_scin
  wire :ex5_btb_entry_reg_scout
  wire :ex5_btb_repl_reg_scin, width: 128
  wire :ex5_btb_repl_reg_scout, width: 128
  wire :ex5_btb_repl_reg_dout, width: 128
  wire :ex5_ls_push_reg_scin
  wire :ex5_ls_push_reg_scout
  wire :ex5_ls_pop_reg_scin
  wire :ex5_ls_pop_reg_scout
  wire :ex5_group_reg_scin
  wire :ex5_group_reg_scout
  wire :ex5_flush_reg_scin
  wire :ex5_flush_reg_scout
  wire :ex6_ls_t0_ptr_reg_scin, width: 8
  wire :ex6_ls_t0_ptr_reg_scout, width: 8
  wire :ex6_ls_t0_ptr_reg_dout, width: 8
  wire :bp_config_reg_scin, width: 7
  wire :bp_config_reg_scout, width: 7
  wire :bp_config_reg_dout, width: 7
  wire :br_iu_gshare_reg_scin, width: 18
  wire :br_iu_gshare_reg_scout, width: 18
  wire :br_iu_gshare_reg_dout, width: 18
  wire :br_iu_ls_ptr_reg_scin, width: 8
  wire :br_iu_ls_ptr_reg_scout, width: 8
  wire :br_iu_ls_ptr_reg_dout, width: 8
  wire :br_iu_ls_data_reg_scin, width: 20
  wire :br_iu_ls_data_reg_scout, width: 20
  wire :br_iu_ls_data_reg_dout, width: 20
  wire :br_iu_ls_update_reg_scin
  wire :br_iu_ls_update_reg_scout
  wire :br_iu_redirect_reg_scin
  wire :br_iu_redirect_reg_scout
  wire :cp_flush_reg_scin
  wire :cp_flush_reg_scout
  wire :iu_flush_reg_scin
  wire :iu_flush_reg_scout
  wire :bcache_data0_reg_act
  wire :bcache_data0_reg_scin, width: 16
  wire :bcache_data0_reg_scout, width: 16
  wire :bcache_data0_reg_dout, width: 16
  wire :bcache_data1_reg_act
  wire :bcache_data1_reg_scin, width: 16
  wire :bcache_data1_reg_scout, width: 16
  wire :bcache_data1_reg_dout, width: 16
  wire :bcache_data2_reg_act
  wire :bcache_data2_reg_scin, width: 16
  wire :bcache_data2_reg_scout, width: 16
  wire :bcache_data2_reg_dout, width: 16
  wire :bcache_data3_reg_act
  wire :bcache_data3_reg_scin, width: 16
  wire :bcache_data3_reg_scout, width: 16
  wire :bcache_data3_reg_dout, width: 16
  wire :bcache_data4_reg_act
  wire :bcache_data4_reg_scin, width: 16
  wire :bcache_data4_reg_scout, width: 16
  wire :bcache_data4_reg_dout, width: 16
  wire :bcache_data5_reg_act
  wire :bcache_data5_reg_scin, width: 16
  wire :bcache_data5_reg_scout, width: 16
  wire :bcache_data5_reg_dout, width: 16
  wire :bcache_data6_reg_act
  wire :bcache_data6_reg_scin, width: 16
  wire :bcache_data6_reg_scout, width: 16
  wire :bcache_data6_reg_dout, width: 16
  wire :bcache_data7_reg_act
  wire :bcache_data7_reg_scin, width: 16
  wire :bcache_data7_reg_scout, width: 16
  wire :bcache_data7_reg_dout, width: 16
  wire :perv_2to1_reg_din, width: 2
  wire :perv_2to1_reg_q, width: 2
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2
  wire :bp_config_d_0_0
  wire :ex5_ls_ptr_d_0_0
  wire :ex5_ls_ptr_d_1_1
  wire :ex5_ls_ptr_d_2_2
  wire :ex5_ls_ptr_d_3_3
  wire :ex5_ls_ptr_d_4_4
  wire :ex5_ls_ptr_d_5_5
  wire :ex5_ls_ptr_d_6_6
  wire :ex5_ls_ptr_d_7_7
  wire :br_iu_ls_ptr_d_0_0
  wire :br_iu_ls_ptr_d_1_1
  wire :br_iu_ls_ptr_d_2_2
  wire :br_iu_ls_ptr_d_3_3
  wire :br_iu_ls_ptr_d_4_4
  wire :br_iu_ls_ptr_d_5_5
  wire :br_iu_ls_ptr_d_6_6
  wire :br_iu_ls_ptr_d_7_7
  wire :ex5_bh_wr_act_0_0
  wire :ex5_bh_wr_act_1_1
  wire :ex5_bh_wr_act_2_2
  wire :ex5_bh_wr_act_3_3
  wire :bcache_hit_0_0
  wire :bcache_hit_1_1
  wire :bcache_hit_2_2
  wire :bcache_hit_3_3
  wire :bcache_hit_4_4
  wire :bcache_hit_5_5
  wire :bcache_hit_6_6
  wire :bcache_hit_7_7
  wire :bcache_shift_0_0
  wire :bcache_shift_1_1
  wire :bcache_shift_2_2
  wire :bcache_shift_3_3
  wire :bcache_shift_4_4
  wire :bcache_shift_5_5
  wire :bcache_shift_6_6
  wire :bcache_shift_7_7
  wire :gshare_d_5_0, width: 6
  wire :gshare_d_12_6, width: 7
  wire :gshare_d_15_13, width: 3
  wire :iu3_gs_counts_1_0, width: 2
  wire :iu3_gs_counts_3_2, width: 2
  wire :iu3_gs_counts_5_4, width: 2
  wire :cp_gshare_d_5_0, width: 6
  wire :cp_gshare_d_12_6, width: 7
  wire :cp_gshare_d_15_13, width: 3
  wire :iu3_bd_0_0
  wire :iu3_bd_1_1
  wire :iu3_bd_2_2
  wire :iu3_bd_3_3
  wire :iu3_bd_4_4
  wire :iu3_bd_5_5
  wire :iu3_bd_6_6
  wire :iu3_bd_7_7
  wire :iu3_bd_8_8
  wire :iu3_bd_9_9
  wire :iu3_bd_10_10
  wire :iu3_bd_11_11
  wire :iu3_bd_12_12
  wire :iu3_bd_13_13
  wire :iu3_bd_14_14
  wire :iu3_bd_15_15
  wire :iu3_bd_16_16
  wire :iu3_bd_17_17
  wire :iu3_bd_18_18
  wire :iu3_bd_19_19
  wire :iu3_li_0_0
  wire :iu3_li_1_1
  wire :iu3_li_2_2
  wire :iu3_li_3_3
  wire :iu3_li_4_4
  wire :iu3_li_5_5
  wire :iu3_li_6_6
  wire :iu3_li_7_7
  wire :iu3_li_8_8
  wire :iu3_li_9_9
  wire :iu3_li_10_10
  wire :iu3_li_11_11
  wire :iu3_li_12_12
  wire :iu3_li_13_13
  wire :iu3_li_14_14
  wire :iu3_li_15_15
  wire :iu3_li_16_16
  wire :iu3_li_17_17
  wire :iu3_li_18_18
  wire :iu3_li_19_19
  wire :iu3_val_d_0_0
  wire :iu3_val_d_1_1
  wire :iu3_val_d_2_2
  wire :iu3_val_d_3_3
  wire :iu3_0_instr_d_2_2
  wire :iu3_0_instr_d_3_3
  wire :iu3_0_instr_d_4_4
  wire :iu3_0_instr_d_27_27
  wire :iu3_0_instr_d_28_28
  wire :iu3_0_instr_d_60_29, width: 32
  wire :iu3_1_instr_d_2_2
  wire :iu3_1_instr_d_3_3
  wire :iu3_1_instr_d_4_4
  wire :iu3_1_instr_d_27_27
  wire :iu3_1_instr_d_28_28
  wire :iu3_1_instr_d_60_29, width: 32
  wire :iu3_2_instr_d_2_2
  wire :iu3_2_instr_d_3_3
  wire :iu3_2_instr_d_4_4
  wire :iu3_2_instr_d_27_27
  wire :iu3_2_instr_d_28_28
  wire :iu3_2_instr_d_60_29, width: 32
  wire :iu3_3_instr_d_2_2
  wire :iu3_3_instr_d_3_3
  wire :iu3_3_instr_d_4_4
  wire :iu3_3_instr_d_27_27
  wire :iu3_3_instr_d_28_28
  wire :iu3_3_instr_d_60_29, width: 32
  wire :iu2_btb_entry_0_0
  wire :iu2_btb_entry_1_1
  wire :iu2_btb_entry_2_2
  wire :iu2_btb_entry_3_3
  wire :ex5_btb_repl_d_1_0, width: 2
  wire :ex5_btb_repl_d_3_2, width: 2
  wire :ex5_btb_repl_d_5_4, width: 2
  wire :ex5_btb_repl_d_7_6, width: 2
  wire :ex5_btb_repl_d_9_8, width: 2
  wire :ex5_btb_repl_d_11_10, width: 2
  wire :ex5_btb_repl_d_13_12, width: 2
  wire :ex5_btb_repl_d_15_14, width: 2
  wire :ex5_btb_repl_d_17_16, width: 2
  wire :ex5_btb_repl_d_19_18, width: 2
  wire :ex5_btb_repl_d_21_20, width: 2
  wire :ex5_btb_repl_d_23_22, width: 2
  wire :ex5_btb_repl_d_25_24, width: 2
  wire :ex5_btb_repl_d_27_26, width: 2
  wire :ex5_btb_repl_d_29_28, width: 2
  wire :ex5_btb_repl_d_31_30, width: 2
  wire :ex5_btb_repl_d_33_32, width: 2
  wire :ex5_btb_repl_d_35_34, width: 2
  wire :ex5_btb_repl_d_37_36, width: 2
  wire :ex5_btb_repl_d_39_38, width: 2
  wire :ex5_btb_repl_d_41_40, width: 2
  wire :ex5_btb_repl_d_43_42, width: 2
  wire :ex5_btb_repl_d_45_44, width: 2
  wire :ex5_btb_repl_d_47_46, width: 2
  wire :ex5_btb_repl_d_49_48, width: 2
  wire :ex5_btb_repl_d_51_50, width: 2
  wire :ex5_btb_repl_d_53_52, width: 2
  wire :ex5_btb_repl_d_55_54, width: 2
  wire :ex5_btb_repl_d_57_56, width: 2
  wire :ex5_btb_repl_d_59_58, width: 2
  wire :ex5_btb_repl_d_61_60, width: 2
  wire :ex5_btb_repl_d_63_62, width: 2
  wire :ex5_btb_repl_d_65_64, width: 2
  wire :ex5_btb_repl_d_67_66, width: 2
  wire :ex5_btb_repl_d_69_68, width: 2
  wire :ex5_btb_repl_d_71_70, width: 2
  wire :ex5_btb_repl_d_73_72, width: 2
  wire :ex5_btb_repl_d_75_74, width: 2
  wire :ex5_btb_repl_d_77_76, width: 2
  wire :ex5_btb_repl_d_79_78, width: 2
  wire :ex5_btb_repl_d_81_80, width: 2
  wire :ex5_btb_repl_d_83_82, width: 2
  wire :ex5_btb_repl_d_85_84, width: 2
  wire :ex5_btb_repl_d_87_86, width: 2
  wire :ex5_btb_repl_d_89_88, width: 2
  wire :ex5_btb_repl_d_91_90, width: 2
  wire :ex5_btb_repl_d_93_92, width: 2
  wire :ex5_btb_repl_d_95_94, width: 2
  wire :ex5_btb_repl_d_97_96, width: 2
  wire :ex5_btb_repl_d_99_98, width: 2
  wire :ex5_btb_repl_d_101_100, width: 2
  wire :ex5_btb_repl_d_103_102, width: 2
  wire :ex5_btb_repl_d_105_104, width: 2
  wire :ex5_btb_repl_d_107_106, width: 2
  wire :ex5_btb_repl_d_109_108, width: 2
  wire :ex5_btb_repl_d_111_110, width: 2
  wire :ex5_btb_repl_d_113_112, width: 2
  wire :ex5_btb_repl_d_115_114, width: 2
  wire :ex5_btb_repl_d_117_116, width: 2
  wire :ex5_btb_repl_d_119_118, width: 2
  wire :ex5_btb_repl_d_121_120, width: 2
  wire :ex5_btb_repl_d_123_122, width: 2
  wire :ex5_btb_repl_d_125_124, width: 2
  wire :ex5_btb_repl_d_127_126, width: 2
  wire :ex5_btb_repl_out_0_0
  wire :ex5_btb_repl_out_1_1
  wire :ex5_btb_repl_out_2_2
  wire :ex5_btb_repl_out_3_3
  wire :ex5_btb_repl_out_4_4
  wire :ex5_btb_repl_out_5_5
  wire :ex5_btb_repl_out_6_6
  wire :ex5_btb_repl_out_7_7
  wire :ex5_btb_repl_out_8_8
  wire :ex5_btb_repl_out_9_9
  wire :ex5_btb_repl_out_10_10
  wire :ex5_btb_repl_out_11_11
  wire :ex5_btb_repl_out_12_12
  wire :ex5_btb_repl_out_13_13
  wire :ex5_btb_repl_out_14_14
  wire :ex5_btb_repl_out_15_15
  wire :ex5_btb_repl_out_16_16
  wire :ex5_btb_repl_out_17_17
  wire :ex5_btb_repl_out_18_18
  wire :ex5_btb_repl_out_19_19
  wire :ex5_btb_repl_out_20_20
  wire :ex5_btb_repl_out_21_21
  wire :ex5_btb_repl_out_22_22
  wire :ex5_btb_repl_out_23_23
  wire :ex5_btb_repl_out_24_24
  wire :ex5_btb_repl_out_25_25
  wire :ex5_btb_repl_out_26_26
  wire :ex5_btb_repl_out_27_27
  wire :ex5_btb_repl_out_28_28
  wire :ex5_btb_repl_out_29_29
  wire :ex5_btb_repl_out_30_30
  wire :ex5_btb_repl_out_31_31
  wire :ex5_btb_repl_out_32_32
  wire :ex5_btb_repl_out_33_33
  wire :ex5_btb_repl_out_34_34
  wire :ex5_btb_repl_out_35_35
  wire :ex5_btb_repl_out_36_36
  wire :ex5_btb_repl_out_37_37
  wire :ex5_btb_repl_out_38_38
  wire :ex5_btb_repl_out_39_39
  wire :ex5_btb_repl_out_40_40
  wire :ex5_btb_repl_out_41_41
  wire :ex5_btb_repl_out_42_42
  wire :ex5_btb_repl_out_43_43
  wire :ex5_btb_repl_out_44_44
  wire :ex5_btb_repl_out_45_45
  wire :ex5_btb_repl_out_46_46
  wire :ex5_btb_repl_out_47_47
  wire :ex5_btb_repl_out_48_48
  wire :ex5_btb_repl_out_49_49
  wire :ex5_btb_repl_out_50_50
  wire :ex5_btb_repl_out_51_51
  wire :ex5_btb_repl_out_52_52
  wire :ex5_btb_repl_out_53_53
  wire :ex5_btb_repl_out_54_54
  wire :ex5_btb_repl_out_55_55
  wire :ex5_btb_repl_out_56_56
  wire :ex5_btb_repl_out_57_57
  wire :ex5_btb_repl_out_58_58
  wire :ex5_btb_repl_out_59_59
  wire :ex5_btb_repl_out_60_60
  wire :ex5_btb_repl_out_61_61
  wire :ex5_btb_repl_out_62_62
  wire :ex5_btb_repl_out_63_63
  wire :ex5_btb_repl_out_64_64
  wire :ex5_btb_repl_out_65_65
  wire :ex5_btb_repl_out_66_66
  wire :ex5_btb_repl_out_67_67
  wire :ex5_btb_repl_out_68_68
  wire :ex5_btb_repl_out_69_69
  wire :ex5_btb_repl_out_70_70
  wire :ex5_btb_repl_out_71_71
  wire :ex5_btb_repl_out_72_72
  wire :ex5_btb_repl_out_73_73
  wire :ex5_btb_repl_out_74_74
  wire :ex5_btb_repl_out_75_75
  wire :ex5_btb_repl_out_76_76
  wire :ex5_btb_repl_out_77_77
  wire :ex5_btb_repl_out_78_78
  wire :ex5_btb_repl_out_79_79
  wire :ex5_btb_repl_out_80_80
  wire :ex5_btb_repl_out_81_81
  wire :ex5_btb_repl_out_82_82
  wire :ex5_btb_repl_out_83_83
  wire :ex5_btb_repl_out_84_84
  wire :ex5_btb_repl_out_85_85
  wire :ex5_btb_repl_out_86_86
  wire :ex5_btb_repl_out_87_87
  wire :ex5_btb_repl_out_88_88
  wire :ex5_btb_repl_out_89_89
  wire :ex5_btb_repl_out_90_90
  wire :ex5_btb_repl_out_91_91
  wire :ex5_btb_repl_out_92_92
  wire :ex5_btb_repl_out_93_93
  wire :ex5_btb_repl_out_94_94
  wire :ex5_btb_repl_out_95_95
  wire :ex5_btb_repl_out_96_96
  wire :ex5_btb_repl_out_97_97
  wire :ex5_btb_repl_out_98_98
  wire :ex5_btb_repl_out_99_99
  wire :ex5_btb_repl_out_100_100
  wire :ex5_btb_repl_out_101_101
  wire :ex5_btb_repl_out_102_102
  wire :ex5_btb_repl_out_103_103
  wire :ex5_btb_repl_out_104_104
  wire :ex5_btb_repl_out_105_105
  wire :ex5_btb_repl_out_106_106
  wire :ex5_btb_repl_out_107_107
  wire :ex5_btb_repl_out_108_108
  wire :ex5_btb_repl_out_109_109
  wire :ex5_btb_repl_out_110_110
  wire :ex5_btb_repl_out_111_111
  wire :ex5_btb_repl_out_112_112
  wire :ex5_btb_repl_out_113_113
  wire :ex5_btb_repl_out_114_114
  wire :ex5_btb_repl_out_115_115
  wire :ex5_btb_repl_out_116_116
  wire :ex5_btb_repl_out_117_117
  wire :ex5_btb_repl_out_118_118
  wire :ex5_btb_repl_out_119_119
  wire :ex5_btb_repl_out_120_120
  wire :ex5_btb_repl_out_121_121
  wire :ex5_btb_repl_out_122_122
  wire :ex5_btb_repl_out_123_123
  wire :ex5_btb_repl_out_124_124
  wire :ex5_btb_repl_out_125_125
  wire :ex5_btb_repl_out_126_126
  wire :ex5_btb_repl_out_127_127
  wire :iu0_btb_hist_d_1_0, width: 2
  wire :iu0_btb_hist_d_3_2, width: 2
  wire :iu0_btb_hist_d_5_4, width: 2
  wire :iu0_btb_hist_d_7_6, width: 2
  wire :iu0_btb_hist_d_9_8, width: 2
  wire :iu0_btb_hist_d_11_10, width: 2
  wire :iu0_btb_hist_d_13_12, width: 2
  wire :iu0_btb_hist_d_15_14, width: 2
  wire :iu0_btb_hist_d_17_16, width: 2
  wire :iu0_btb_hist_d_19_18, width: 2
  wire :iu0_btb_hist_d_21_20, width: 2
  wire :iu0_btb_hist_d_23_22, width: 2
  wire :iu0_btb_hist_d_25_24, width: 2
  wire :iu0_btb_hist_d_27_26, width: 2
  wire :iu0_btb_hist_d_29_28, width: 2
  wire :iu0_btb_hist_d_31_30, width: 2
  wire :iu0_btb_hist_d_33_32, width: 2
  wire :iu0_btb_hist_d_35_34, width: 2
  wire :iu0_btb_hist_d_37_36, width: 2
  wire :iu0_btb_hist_d_39_38, width: 2
  wire :iu0_btb_hist_d_41_40, width: 2
  wire :iu0_btb_hist_d_43_42, width: 2
  wire :iu0_btb_hist_d_45_44, width: 2
  wire :iu0_btb_hist_d_47_46, width: 2
  wire :iu0_btb_hist_d_49_48, width: 2
  wire :iu0_btb_hist_d_51_50, width: 2
  wire :iu0_btb_hist_d_53_52, width: 2
  wire :iu0_btb_hist_d_55_54, width: 2
  wire :iu0_btb_hist_d_57_56, width: 2
  wire :iu0_btb_hist_d_59_58, width: 2
  wire :iu0_btb_hist_d_61_60, width: 2
  wire :iu0_btb_hist_d_63_62, width: 2
  wire :iu0_btb_hist_d_65_64, width: 2
  wire :iu0_btb_hist_d_67_66, width: 2
  wire :iu0_btb_hist_d_69_68, width: 2
  wire :iu0_btb_hist_d_71_70, width: 2
  wire :iu0_btb_hist_d_73_72, width: 2
  wire :iu0_btb_hist_d_75_74, width: 2
  wire :iu0_btb_hist_d_77_76, width: 2
  wire :iu0_btb_hist_d_79_78, width: 2
  wire :iu0_btb_hist_d_81_80, width: 2
  wire :iu0_btb_hist_d_83_82, width: 2
  wire :iu0_btb_hist_d_85_84, width: 2
  wire :iu0_btb_hist_d_87_86, width: 2
  wire :iu0_btb_hist_d_89_88, width: 2
  wire :iu0_btb_hist_d_91_90, width: 2
  wire :iu0_btb_hist_d_93_92, width: 2
  wire :iu0_btb_hist_d_95_94, width: 2
  wire :iu0_btb_hist_d_97_96, width: 2
  wire :iu0_btb_hist_d_99_98, width: 2
  wire :iu0_btb_hist_d_101_100, width: 2
  wire :iu0_btb_hist_d_103_102, width: 2
  wire :iu0_btb_hist_d_105_104, width: 2
  wire :iu0_btb_hist_d_107_106, width: 2
  wire :iu0_btb_hist_d_109_108, width: 2
  wire :iu0_btb_hist_d_111_110, width: 2
  wire :iu0_btb_hist_d_113_112, width: 2
  wire :iu0_btb_hist_d_115_114, width: 2
  wire :iu0_btb_hist_d_117_116, width: 2
  wire :iu0_btb_hist_d_119_118, width: 2
  wire :iu0_btb_hist_d_121_120, width: 2
  wire :iu0_btb_hist_d_123_122, width: 2
  wire :iu0_btb_hist_d_125_124, width: 2
  wire :iu0_btb_hist_d_127_126, width: 2
  wire :iu0_btb_hist_out_0_0
  wire :iu0_btb_hist_out_1_1
  wire :iu0_btb_hist_out_2_2
  wire :iu0_btb_hist_out_3_3
  wire :iu0_btb_hist_out_4_4
  wire :iu0_btb_hist_out_5_5
  wire :iu0_btb_hist_out_6_6
  wire :iu0_btb_hist_out_7_7
  wire :iu0_btb_hist_out_8_8
  wire :iu0_btb_hist_out_9_9
  wire :iu0_btb_hist_out_10_10
  wire :iu0_btb_hist_out_11_11
  wire :iu0_btb_hist_out_12_12
  wire :iu0_btb_hist_out_13_13
  wire :iu0_btb_hist_out_14_14
  wire :iu0_btb_hist_out_15_15
  wire :iu0_btb_hist_out_16_16
  wire :iu0_btb_hist_out_17_17
  wire :iu0_btb_hist_out_18_18
  wire :iu0_btb_hist_out_19_19
  wire :iu0_btb_hist_out_20_20
  wire :iu0_btb_hist_out_21_21
  wire :iu0_btb_hist_out_22_22
  wire :iu0_btb_hist_out_23_23
  wire :iu0_btb_hist_out_24_24
  wire :iu0_btb_hist_out_25_25
  wire :iu0_btb_hist_out_26_26
  wire :iu0_btb_hist_out_27_27
  wire :iu0_btb_hist_out_28_28
  wire :iu0_btb_hist_out_29_29
  wire :iu0_btb_hist_out_30_30
  wire :iu0_btb_hist_out_31_31
  wire :iu0_btb_hist_out_32_32
  wire :iu0_btb_hist_out_33_33
  wire :iu0_btb_hist_out_34_34
  wire :iu0_btb_hist_out_35_35
  wire :iu0_btb_hist_out_36_36
  wire :iu0_btb_hist_out_37_37
  wire :iu0_btb_hist_out_38_38
  wire :iu0_btb_hist_out_39_39
  wire :iu0_btb_hist_out_40_40
  wire :iu0_btb_hist_out_41_41
  wire :iu0_btb_hist_out_42_42
  wire :iu0_btb_hist_out_43_43
  wire :iu0_btb_hist_out_44_44
  wire :iu0_btb_hist_out_45_45
  wire :iu0_btb_hist_out_46_46
  wire :iu0_btb_hist_out_47_47
  wire :iu0_btb_hist_out_48_48
  wire :iu0_btb_hist_out_49_49
  wire :iu0_btb_hist_out_50_50
  wire :iu0_btb_hist_out_51_51
  wire :iu0_btb_hist_out_52_52
  wire :iu0_btb_hist_out_53_53
  wire :iu0_btb_hist_out_54_54
  wire :iu0_btb_hist_out_55_55
  wire :iu0_btb_hist_out_56_56
  wire :iu0_btb_hist_out_57_57
  wire :iu0_btb_hist_out_58_58
  wire :iu0_btb_hist_out_59_59
  wire :iu0_btb_hist_out_60_60
  wire :iu0_btb_hist_out_61_61
  wire :iu0_btb_hist_out_62_62
  wire :iu0_btb_hist_out_63_63
  wire :iu0_btb_hist_out_64_64
  wire :iu0_btb_hist_out_65_65
  wire :iu0_btb_hist_out_66_66
  wire :iu0_btb_hist_out_67_67
  wire :iu0_btb_hist_out_68_68
  wire :iu0_btb_hist_out_69_69
  wire :iu0_btb_hist_out_70_70
  wire :iu0_btb_hist_out_71_71
  wire :iu0_btb_hist_out_72_72
  wire :iu0_btb_hist_out_73_73
  wire :iu0_btb_hist_out_74_74
  wire :iu0_btb_hist_out_75_75
  wire :iu0_btb_hist_out_76_76
  wire :iu0_btb_hist_out_77_77
  wire :iu0_btb_hist_out_78_78
  wire :iu0_btb_hist_out_79_79
  wire :iu0_btb_hist_out_80_80
  wire :iu0_btb_hist_out_81_81
  wire :iu0_btb_hist_out_82_82
  wire :iu0_btb_hist_out_83_83
  wire :iu0_btb_hist_out_84_84
  wire :iu0_btb_hist_out_85_85
  wire :iu0_btb_hist_out_86_86
  wire :iu0_btb_hist_out_87_87
  wire :iu0_btb_hist_out_88_88
  wire :iu0_btb_hist_out_89_89
  wire :iu0_btb_hist_out_90_90
  wire :iu0_btb_hist_out_91_91
  wire :iu0_btb_hist_out_92_92
  wire :iu0_btb_hist_out_93_93
  wire :iu0_btb_hist_out_94_94
  wire :iu0_btb_hist_out_95_95
  wire :iu0_btb_hist_out_96_96
  wire :iu0_btb_hist_out_97_97
  wire :iu0_btb_hist_out_98_98
  wire :iu0_btb_hist_out_99_99
  wire :iu0_btb_hist_out_100_100
  wire :iu0_btb_hist_out_101_101
  wire :iu0_btb_hist_out_102_102
  wire :iu0_btb_hist_out_103_103
  wire :iu0_btb_hist_out_104_104
  wire :iu0_btb_hist_out_105_105
  wire :iu0_btb_hist_out_106_106
  wire :iu0_btb_hist_out_107_107
  wire :iu0_btb_hist_out_108_108
  wire :iu0_btb_hist_out_109_109
  wire :iu0_btb_hist_out_110_110
  wire :iu0_btb_hist_out_111_111
  wire :iu0_btb_hist_out_112_112
  wire :iu0_btb_hist_out_113_113
  wire :iu0_btb_hist_out_114_114
  wire :iu0_btb_hist_out_115_115
  wire :iu0_btb_hist_out_116_116
  wire :iu0_btb_hist_out_117_117
  wire :iu0_btb_hist_out_118_118
  wire :iu0_btb_hist_out_119_119
  wire :iu0_btb_hist_out_120_120
  wire :iu0_btb_hist_out_121_121
  wire :iu0_btb_hist_out_122_122
  wire :iu0_btb_hist_out_123_123
  wire :iu0_btb_hist_out_124_124
  wire :iu0_btb_hist_out_125_125
  wire :iu0_btb_hist_out_126_126
  wire :iu0_btb_hist_out_127_127
  wire :ex5_btb_hist_out_0_0
  wire :ex5_btb_hist_out_1_1
  wire :ex5_btb_hist_out_2_2
  wire :ex5_btb_hist_out_3_3
  wire :ex5_btb_hist_out_4_4
  wire :ex5_btb_hist_out_5_5
  wire :ex5_btb_hist_out_6_6
  wire :ex5_btb_hist_out_7_7
  wire :ex5_btb_hist_out_8_8
  wire :ex5_btb_hist_out_9_9
  wire :ex5_btb_hist_out_10_10
  wire :ex5_btb_hist_out_11_11
  wire :ex5_btb_hist_out_12_12
  wire :ex5_btb_hist_out_13_13
  wire :ex5_btb_hist_out_14_14
  wire :ex5_btb_hist_out_15_15
  wire :ex5_btb_hist_out_16_16
  wire :ex5_btb_hist_out_17_17
  wire :ex5_btb_hist_out_18_18
  wire :ex5_btb_hist_out_19_19
  wire :ex5_btb_hist_out_20_20
  wire :ex5_btb_hist_out_21_21
  wire :ex5_btb_hist_out_22_22
  wire :ex5_btb_hist_out_23_23
  wire :ex5_btb_hist_out_24_24
  wire :ex5_btb_hist_out_25_25
  wire :ex5_btb_hist_out_26_26
  wire :ex5_btb_hist_out_27_27
  wire :ex5_btb_hist_out_28_28
  wire :ex5_btb_hist_out_29_29
  wire :ex5_btb_hist_out_30_30
  wire :ex5_btb_hist_out_31_31
  wire :ex5_btb_hist_out_32_32
  wire :ex5_btb_hist_out_33_33
  wire :ex5_btb_hist_out_34_34
  wire :ex5_btb_hist_out_35_35
  wire :ex5_btb_hist_out_36_36
  wire :ex5_btb_hist_out_37_37
  wire :ex5_btb_hist_out_38_38
  wire :ex5_btb_hist_out_39_39
  wire :ex5_btb_hist_out_40_40
  wire :ex5_btb_hist_out_41_41
  wire :ex5_btb_hist_out_42_42
  wire :ex5_btb_hist_out_43_43
  wire :ex5_btb_hist_out_44_44
  wire :ex5_btb_hist_out_45_45
  wire :ex5_btb_hist_out_46_46
  wire :ex5_btb_hist_out_47_47
  wire :ex5_btb_hist_out_48_48
  wire :ex5_btb_hist_out_49_49
  wire :ex5_btb_hist_out_50_50
  wire :ex5_btb_hist_out_51_51
  wire :ex5_btb_hist_out_52_52
  wire :ex5_btb_hist_out_53_53
  wire :ex5_btb_hist_out_54_54
  wire :ex5_btb_hist_out_55_55
  wire :ex5_btb_hist_out_56_56
  wire :ex5_btb_hist_out_57_57
  wire :ex5_btb_hist_out_58_58
  wire :ex5_btb_hist_out_59_59
  wire :ex5_btb_hist_out_60_60
  wire :ex5_btb_hist_out_61_61
  wire :ex5_btb_hist_out_62_62
  wire :ex5_btb_hist_out_63_63
  wire :ex5_btb_hist_out_64_64
  wire :ex5_btb_hist_out_65_65
  wire :ex5_btb_hist_out_66_66
  wire :ex5_btb_hist_out_67_67
  wire :ex5_btb_hist_out_68_68
  wire :ex5_btb_hist_out_69_69
  wire :ex5_btb_hist_out_70_70
  wire :ex5_btb_hist_out_71_71
  wire :ex5_btb_hist_out_72_72
  wire :ex5_btb_hist_out_73_73
  wire :ex5_btb_hist_out_74_74
  wire :ex5_btb_hist_out_75_75
  wire :ex5_btb_hist_out_76_76
  wire :ex5_btb_hist_out_77_77
  wire :ex5_btb_hist_out_78_78
  wire :ex5_btb_hist_out_79_79
  wire :ex5_btb_hist_out_80_80
  wire :ex5_btb_hist_out_81_81
  wire :ex5_btb_hist_out_82_82
  wire :ex5_btb_hist_out_83_83
  wire :ex5_btb_hist_out_84_84
  wire :ex5_btb_hist_out_85_85
  wire :ex5_btb_hist_out_86_86
  wire :ex5_btb_hist_out_87_87
  wire :ex5_btb_hist_out_88_88
  wire :ex5_btb_hist_out_89_89
  wire :ex5_btb_hist_out_90_90
  wire :ex5_btb_hist_out_91_91
  wire :ex5_btb_hist_out_92_92
  wire :ex5_btb_hist_out_93_93
  wire :ex5_btb_hist_out_94_94
  wire :ex5_btb_hist_out_95_95
  wire :ex5_btb_hist_out_96_96
  wire :ex5_btb_hist_out_97_97
  wire :ex5_btb_hist_out_98_98
  wire :ex5_btb_hist_out_99_99
  wire :ex5_btb_hist_out_100_100
  wire :ex5_btb_hist_out_101_101
  wire :ex5_btb_hist_out_102_102
  wire :ex5_btb_hist_out_103_103
  wire :ex5_btb_hist_out_104_104
  wire :ex5_btb_hist_out_105_105
  wire :ex5_btb_hist_out_106_106
  wire :ex5_btb_hist_out_107_107
  wire :ex5_btb_hist_out_108_108
  wire :ex5_btb_hist_out_109_109
  wire :ex5_btb_hist_out_110_110
  wire :ex5_btb_hist_out_111_111
  wire :ex5_btb_hist_out_112_112
  wire :ex5_btb_hist_out_113_113
  wire :ex5_btb_hist_out_114_114
  wire :ex5_btb_hist_out_115_115
  wire :ex5_btb_hist_out_116_116
  wire :ex5_btb_hist_out_117_117
  wire :ex5_btb_hist_out_118_118
  wire :ex5_btb_hist_out_119_119
  wire :ex5_btb_hist_out_120_120
  wire :ex5_btb_hist_out_121_121
  wire :ex5_btb_hist_out_122_122
  wire :ex5_btb_hist_out_123_123
  wire :ex5_btb_hist_out_124_124
  wire :ex5_btb_hist_out_125_125
  wire :ex5_btb_hist_out_126_126
  wire :ex5_btb_hist_out_127_127
  wire :iu3_nfg_d_19_2, width: 18
  wire :scan_out_0_0
  wire :scan_out_1_1

  instance :iu0_btb_hist_reg, TriRlmregP49
  port :vdd => [:iu0_btb_hist_reg, :vd]
  port :gnd => [:iu0_btb_hist_reg, :gd]
  port :clk => [:iu0_btb_hist_reg, :clk]
  port :rst => [:iu0_btb_hist_reg, :rst]
  port :iu0_btb_hist_act => [:iu0_btb_hist_reg, :act]
  port :force_t => [:iu0_btb_hist_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu0_btb_hist_reg, :thold_b]
  port :d_mode => [:iu0_btb_hist_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu0_btb_hist_reg, :sg]
  port :delay_lclkr => [:iu0_btb_hist_reg, :delay_lclkr]
  port :mpw1_b => [:iu0_btb_hist_reg, :mpw1_b]
  port :mpw2_b => [:iu0_btb_hist_reg, :mpw2_b]
  port :iu0_btb_hist_reg_scin => [:iu0_btb_hist_reg, :scin]
  port :iu0_btb_hist_d => [:iu0_btb_hist_reg, :din]
  port [:iu0_btb_hist_reg, :scout] => :iu0_btb_hist_reg_scout
  port [:iu0_btb_hist_reg, :dout] => :iu0_btb_hist_reg_dout

  instance :iu1_btb_hist_reg, TriRlmregP13
  port :vdd => [:iu1_btb_hist_reg, :vd]
  port :gnd => [:iu1_btb_hist_reg, :gd]
  port :clk => [:iu1_btb_hist_reg, :clk]
  port :rst => [:iu1_btb_hist_reg, :rst]
  port :tiup => [:iu1_btb_hist_reg, :act]
  port :force_t => [:iu1_btb_hist_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu1_btb_hist_reg, :thold_b]
  port :d_mode => [:iu1_btb_hist_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu1_btb_hist_reg, :sg]
  port :delay_lclkr => [:iu1_btb_hist_reg, :delay_lclkr]
  port :mpw1_b => [:iu1_btb_hist_reg, :mpw1_b]
  port :mpw2_b => [:iu1_btb_hist_reg, :mpw2_b]
  port :iu1_btb_hist_reg_scin => [:iu1_btb_hist_reg, :scin]
  port :iu1_btb_hist_d => [:iu1_btb_hist_reg, :din]
  port [:iu1_btb_hist_reg, :scout] => :iu1_btb_hist_reg_scout
  port [:iu1_btb_hist_reg, :dout] => :iu1_btb_hist_reg_dout

  instance :iu2_btb_hist_reg, TriRlmregP13
  port :vdd => [:iu2_btb_hist_reg, :vd]
  port :gnd => [:iu2_btb_hist_reg, :gd]
  port :clk => [:iu2_btb_hist_reg, :clk]
  port :rst => [:iu2_btb_hist_reg, :rst]
  port :tiup => [:iu2_btb_hist_reg, :act]
  port :force_t => [:iu2_btb_hist_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu2_btb_hist_reg, :thold_b]
  port :d_mode => [:iu2_btb_hist_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu2_btb_hist_reg, :sg]
  port :delay_lclkr => [:iu2_btb_hist_reg, :delay_lclkr]
  port :mpw1_b => [:iu2_btb_hist_reg, :mpw1_b]
  port :mpw2_b => [:iu2_btb_hist_reg, :mpw2_b]
  port :iu2_btb_hist_reg_scin => [:iu2_btb_hist_reg, :scin]
  port :iu2_btb_hist_d => [:iu2_btb_hist_reg, :din]
  port [:iu2_btb_hist_reg, :scout] => :iu2_btb_hist_reg_scout
  port [:iu2_btb_hist_reg, :dout] => :iu2_btb_hist_reg_dout

  instance :gshare_reg, TriRlmregP47
  port :vdd => [:gshare_reg, :vd]
  port :gnd => [:gshare_reg, :gd]
  port :clk => [:gshare_reg, :clk]
  port :rst => [:gshare_reg, :rst]
  port :gshare_act => [:gshare_reg, :act]
  port :force_t => [:gshare_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:gshare_reg, :thold_b]
  port :d_mode => [:gshare_reg, :d_mode]
  port :pc_iu_sg_0 => [:gshare_reg, :sg]
  port :delay_lclkr => [:gshare_reg, :delay_lclkr]
  port :mpw1_b => [:gshare_reg, :mpw1_b]
  port :mpw2_b => [:gshare_reg, :mpw2_b]
  port :gshare_reg_scin => [:gshare_reg, :scin]
  port :gshare_d => [:gshare_reg, :din]
  port [:gshare_reg, :scout] => :gshare_reg_scout
  port [:gshare_reg, :dout] => :gshare_reg_dout

  instance :gshare_shift0_reg, TriRlmregP19
  port :vdd => [:gshare_shift0_reg, :vd]
  port :gnd => [:gshare_shift0_reg, :gd]
  port :clk => [:gshare_shift0_reg, :clk]
  port :rst => [:gshare_shift0_reg, :rst]
  port :tiup => [:gshare_shift0_reg, :act]
  port :force_t => [:gshare_shift0_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:gshare_shift0_reg, :thold_b]
  port :d_mode => [:gshare_shift0_reg, :d_mode]
  port :pc_iu_sg_0 => [:gshare_shift0_reg, :sg]
  port :delay_lclkr => [:gshare_shift0_reg, :delay_lclkr]
  port :mpw1_b => [:gshare_shift0_reg, :mpw1_b]
  port :mpw2_b => [:gshare_shift0_reg, :mpw2_b]
  port :gshare_shift0_reg_scin => [:gshare_shift0_reg, :scin]
  port :gshare_shift0_d => [:gshare_shift0_reg, :din]
  port [:gshare_shift0_reg, :scout] => :gshare_shift0_reg_scout
  port [:gshare_shift0_reg, :dout] => :gshare_shift0_reg_dout

  instance :cp_gshare_reg, TriRlmregP47
  port :vdd => [:cp_gshare_reg, :vd]
  port :gnd => [:cp_gshare_reg, :gd]
  port :clk => [:cp_gshare_reg, :clk]
  port :rst => [:cp_gshare_reg, :rst]
  port :tiup => [:cp_gshare_reg, :act]
  port :force_t => [:cp_gshare_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_gshare_reg, :thold_b]
  port :d_mode => [:cp_gshare_reg, :d_mode]
  port :pc_iu_sg_0 => [:cp_gshare_reg, :sg]
  port :delay_lclkr => [:cp_gshare_reg, :delay_lclkr]
  port :mpw1_b => [:cp_gshare_reg, :mpw1_b]
  port :mpw2_b => [:cp_gshare_reg, :mpw2_b]
  port :cp_gshare_reg_scin => [:cp_gshare_reg, :scin]
  port :cp_gshare_d => [:cp_gshare_reg, :din]
  port [:cp_gshare_reg, :scout] => :cp_gshare_reg_scout
  port [:cp_gshare_reg, :dout] => :cp_gshare_reg_dout

  instance :cp_gs_count_reg, TriRlmregP13
  port :vdd => [:cp_gs_count_reg, :vd]
  port :gnd => [:cp_gs_count_reg, :gd]
  port :clk => [:cp_gs_count_reg, :clk]
  port :rst => [:cp_gs_count_reg, :rst]
  port :tiup => [:cp_gs_count_reg, :act]
  port :force_t => [:cp_gs_count_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_gs_count_reg, :thold_b]
  port :d_mode => [:cp_gs_count_reg, :d_mode]
  port :pc_iu_sg_0 => [:cp_gs_count_reg, :sg]
  port :delay_lclkr => [:cp_gs_count_reg, :delay_lclkr]
  port :mpw1_b => [:cp_gs_count_reg, :mpw1_b]
  port :mpw2_b => [:cp_gs_count_reg, :mpw2_b]
  port :cp_gs_count_reg_scin => [:cp_gs_count_reg, :scin]
  port :cp_gs_count_d => [:cp_gs_count_reg, :din]
  port [:cp_gs_count_reg, :scout] => :cp_gs_count_reg_scout
  port [:cp_gs_count_reg, :dout] => :cp_gs_count_reg_dout

  instance :cp_gs_taken_reg, TriRlmlatchP
  port :vdd => [:cp_gs_taken_reg, :vd]
  port :gnd => [:cp_gs_taken_reg, :gd]
  port :clk => [:cp_gs_taken_reg, :clk]
  port :rst => [:cp_gs_taken_reg, :rst]
  port :iu3_act => [:cp_gs_taken_reg, :act]
  port :force_t => [:cp_gs_taken_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_gs_taken_reg, :thold_b]
  port :d_mode => [:cp_gs_taken_reg, :d_mode]
  port :pc_iu_sg_0 => [:cp_gs_taken_reg, :sg]
  port :delay_lclkr => [:cp_gs_taken_reg, :delay_lclkr]
  port :mpw1_b => [:cp_gs_taken_reg, :mpw1_b]
  port :mpw2_b => [:cp_gs_taken_reg, :mpw2_b]
  port :cp_gs_taken_reg_scin => [:cp_gs_taken_reg, :scin]
  port :cp_gs_taken_d => [:cp_gs_taken_reg, :din]
  port [:cp_gs_taken_reg, :scout] => :cp_gs_taken_reg_scout
  port [:cp_gs_taken_reg, :dout] => :cp_gs_taken_q

  instance :iu1_gs_pos_reg, TriRlmregP22
  port :vdd => [:iu1_gs_pos_reg, :vd]
  port :gnd => [:iu1_gs_pos_reg, :gd]
  port :clk => [:iu1_gs_pos_reg, :clk]
  port :rst => [:iu1_gs_pos_reg, :rst]
  port :tiup => [:iu1_gs_pos_reg, :act]
  port :force_t => [:iu1_gs_pos_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu1_gs_pos_reg, :thold_b]
  port :d_mode => [:iu1_gs_pos_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu1_gs_pos_reg, :sg]
  port :delay_lclkr => [:iu1_gs_pos_reg, :delay_lclkr]
  port :mpw1_b => [:iu1_gs_pos_reg, :mpw1_b]
  port :mpw2_b => [:iu1_gs_pos_reg, :mpw2_b]
  port :iu1_gs_pos_reg_scin => [:iu1_gs_pos_reg, :scin]
  port :iu1_gs_pos_d => [:iu1_gs_pos_reg, :din]
  port [:iu1_gs_pos_reg, :scout] => :iu1_gs_pos_reg_scout
  port [:iu1_gs_pos_reg, :dout] => :iu1_gs_pos_reg_dout

  instance :iu2_gs_pos_reg, TriRlmregP22
  port :vdd => [:iu2_gs_pos_reg, :vd]
  port :gnd => [:iu2_gs_pos_reg, :gd]
  port :clk => [:iu2_gs_pos_reg, :clk]
  port :rst => [:iu2_gs_pos_reg, :rst]
  port :tiup => [:iu2_gs_pos_reg, :act]
  port :force_t => [:iu2_gs_pos_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu2_gs_pos_reg, :thold_b]
  port :d_mode => [:iu2_gs_pos_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu2_gs_pos_reg, :sg]
  port :delay_lclkr => [:iu2_gs_pos_reg, :delay_lclkr]
  port :mpw1_b => [:iu2_gs_pos_reg, :mpw1_b]
  port :mpw2_b => [:iu2_gs_pos_reg, :mpw2_b]
  port :iu2_gs_pos_reg_scin => [:iu2_gs_pos_reg, :scin]
  port :iu2_gs_pos_d => [:iu2_gs_pos_reg, :din]
  port [:iu2_gs_pos_reg, :scout] => :iu2_gs_pos_reg_scout
  port [:iu2_gs_pos_reg, :dout] => :iu2_gs_pos_reg_dout

  instance :iu3_gs_pos_reg, TriRlmregP22
  port :vdd => [:iu3_gs_pos_reg, :vd]
  port :gnd => [:iu3_gs_pos_reg, :gd]
  port :clk => [:iu3_gs_pos_reg, :clk]
  port :rst => [:iu3_gs_pos_reg, :rst]
  port :tiup => [:iu3_gs_pos_reg, :act]
  port :force_t => [:iu3_gs_pos_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_gs_pos_reg, :thold_b]
  port :d_mode => [:iu3_gs_pos_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_gs_pos_reg, :sg]
  port :delay_lclkr => [:iu3_gs_pos_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_gs_pos_reg, :mpw1_b]
  port :mpw2_b => [:iu3_gs_pos_reg, :mpw2_b]
  port :iu3_gs_pos_reg_scin => [:iu3_gs_pos_reg, :scin]
  port :iu3_gs_pos_d => [:iu3_gs_pos_reg, :din]
  port [:iu3_gs_pos_reg, :scout] => :iu3_gs_pos_reg_scout
  port [:iu3_gs_pos_reg, :dout] => :iu3_gs_pos_reg_dout

  instance :iu1_gshare_reg, TriRlmregP15
  port :vdd => [:iu1_gshare_reg, :vd]
  port :gnd => [:iu1_gshare_reg, :gd]
  port :clk => [:iu1_gshare_reg, :clk]
  port :rst => [:iu1_gshare_reg, :rst]
  port :tiup => [:iu1_gshare_reg, :act]
  port :force_t => [:iu1_gshare_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu1_gshare_reg, :thold_b]
  port :d_mode => [:iu1_gshare_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu1_gshare_reg, :sg]
  port :delay_lclkr => [:iu1_gshare_reg, :delay_lclkr]
  port :mpw1_b => [:iu1_gshare_reg, :mpw1_b]
  port :mpw2_b => [:iu1_gshare_reg, :mpw2_b]
  port :iu1_gshare_reg_scin => [:iu1_gshare_reg, :scin]
  port :iu1_gshare_d => [:iu1_gshare_reg, :din]
  port [:iu1_gshare_reg, :scout] => :iu1_gshare_reg_scout
  port [:iu1_gshare_reg, :dout] => :iu1_gshare_reg_dout

  instance :iu2_gshare_reg, TriRlmregP15
  port :vdd => [:iu2_gshare_reg, :vd]
  port :gnd => [:iu2_gshare_reg, :gd]
  port :clk => [:iu2_gshare_reg, :clk]
  port :rst => [:iu2_gshare_reg, :rst]
  port :tiup => [:iu2_gshare_reg, :act]
  port :force_t => [:iu2_gshare_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu2_gshare_reg, :thold_b]
  port :d_mode => [:iu2_gshare_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu2_gshare_reg, :sg]
  port :delay_lclkr => [:iu2_gshare_reg, :delay_lclkr]
  port :mpw1_b => [:iu2_gshare_reg, :mpw1_b]
  port :mpw2_b => [:iu2_gshare_reg, :mpw2_b]
  port :iu2_gshare_reg_scin => [:iu2_gshare_reg, :scin]
  port :iu2_gshare_d => [:iu2_gshare_reg, :din]
  port [:iu2_gshare_reg, :scout] => :iu2_gshare_reg_scout
  port [:iu2_gshare_reg, :dout] => :iu2_gshare_reg_dout

  instance :iu3_bh_reg, TriRlmregP13
  port :vdd => [:iu3_bh_reg, :vd]
  port :gnd => [:iu3_bh_reg, :gd]
  port :clk => [:iu3_bh_reg, :clk]
  port :rst => [:iu3_bh_reg, :rst]
  port :iu3_act => [:iu3_bh_reg, :act]
  port :force_t => [:iu3_bh_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_bh_reg, :thold_b]
  port :d_mode => [:iu3_bh_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_bh_reg, :sg]
  port :delay_lclkr => [:iu3_bh_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_bh_reg, :mpw1_b]
  port :mpw2_b => [:iu3_bh_reg, :mpw2_b]
  port :iu3_bh_reg_scin => [:iu3_bh_reg, :scin]
  port :iu3_bh_d => [:iu3_bh_reg, :din]
  port [:iu3_bh_reg, :scout] => :iu3_bh_reg_scout
  port [:iu3_bh_reg, :dout] => :iu3_bh_reg_dout

  instance :iu3_lk_reg, TriRlmlatchP
  port :vdd => [:iu3_lk_reg, :vd]
  port :gnd => [:iu3_lk_reg, :gd]
  port :clk => [:iu3_lk_reg, :clk]
  port :rst => [:iu3_lk_reg, :rst]
  port :iu3_act => [:iu3_lk_reg, :act]
  port :force_t => [:iu3_lk_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_lk_reg, :thold_b]
  port :d_mode => [:iu3_lk_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_lk_reg, :sg]
  port :delay_lclkr => [:iu3_lk_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_lk_reg, :mpw1_b]
  port :mpw2_b => [:iu3_lk_reg, :mpw2_b]
  port :iu3_lk_reg_scin => [:iu3_lk_reg, :scin]
  port :iu3_lk_d => [:iu3_lk_reg, :din]
  port [:iu3_lk_reg, :scout] => :iu3_lk_reg_scout
  port [:iu3_lk_reg, :dout] => :iu3_lk_q

  instance :iu3_aa_reg, TriRlmlatchP
  port :vdd => [:iu3_aa_reg, :vd]
  port :gnd => [:iu3_aa_reg, :gd]
  port :clk => [:iu3_aa_reg, :clk]
  port :rst => [:iu3_aa_reg, :rst]
  port :iu3_act => [:iu3_aa_reg, :act]
  port :force_t => [:iu3_aa_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_aa_reg, :thold_b]
  port :d_mode => [:iu3_aa_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_aa_reg, :sg]
  port :delay_lclkr => [:iu3_aa_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_aa_reg, :mpw1_b]
  port :mpw2_b => [:iu3_aa_reg, :mpw2_b]
  port :iu3_aa_reg_scin => [:iu3_aa_reg, :scin]
  port :iu3_aa_d => [:iu3_aa_reg, :din]
  port [:iu3_aa_reg, :scout] => :iu3_aa_reg_scout
  port [:iu3_aa_reg, :dout] => :iu3_aa_q

  instance :iu3_b_reg, TriRlmlatchP
  port :vdd => [:iu3_b_reg, :vd]
  port :gnd => [:iu3_b_reg, :gd]
  port :clk => [:iu3_b_reg, :clk]
  port :rst => [:iu3_b_reg, :rst]
  port :iu3_act => [:iu3_b_reg, :act]
  port :force_t => [:iu3_b_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_b_reg, :thold_b]
  port :d_mode => [:iu3_b_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_b_reg, :sg]
  port :delay_lclkr => [:iu3_b_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_b_reg, :mpw1_b]
  port :mpw2_b => [:iu3_b_reg, :mpw2_b]
  port :iu3_b_reg_scin => [:iu3_b_reg, :scin]
  port :iu3_b_d => [:iu3_b_reg, :din]
  port [:iu3_b_reg, :scout] => :iu3_b_reg_scout
  port [:iu3_b_reg, :dout] => :iu3_b_q

  instance :iu3_bclr_reg, TriRlmlatchP
  port :vdd => [:iu3_bclr_reg, :vd]
  port :gnd => [:iu3_bclr_reg, :gd]
  port :clk => [:iu3_bclr_reg, :clk]
  port :rst => [:iu3_bclr_reg, :rst]
  port :iu3_act => [:iu3_bclr_reg, :act]
  port :force_t => [:iu3_bclr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_bclr_reg, :thold_b]
  port :d_mode => [:iu3_bclr_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_bclr_reg, :sg]
  port :delay_lclkr => [:iu3_bclr_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_bclr_reg, :mpw1_b]
  port :mpw2_b => [:iu3_bclr_reg, :mpw2_b]
  port :iu3_bclr_reg_scin => [:iu3_bclr_reg, :scin]
  port :iu3_bclr_d => [:iu3_bclr_reg, :din]
  port [:iu3_bclr_reg, :scout] => :iu3_bclr_reg_scout
  port [:iu3_bclr_reg, :dout] => :iu3_bclr_q

  instance :iu3_bcctr_reg, TriRlmlatchP
  port :vdd => [:iu3_bcctr_reg, :vd]
  port :gnd => [:iu3_bcctr_reg, :gd]
  port :clk => [:iu3_bcctr_reg, :clk]
  port :rst => [:iu3_bcctr_reg, :rst]
  port :iu3_act => [:iu3_bcctr_reg, :act]
  port :force_t => [:iu3_bcctr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_bcctr_reg, :thold_b]
  port :d_mode => [:iu3_bcctr_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_bcctr_reg, :sg]
  port :delay_lclkr => [:iu3_bcctr_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_bcctr_reg, :mpw1_b]
  port :mpw2_b => [:iu3_bcctr_reg, :mpw2_b]
  port :iu3_bcctr_reg_scin => [:iu3_bcctr_reg, :scin]
  port :iu3_bcctr_d => [:iu3_bcctr_reg, :din]
  port [:iu3_bcctr_reg, :scout] => :iu3_bcctr_reg_scout
  port [:iu3_bcctr_reg, :dout] => :iu3_bcctr_q

  instance :iu3_opcode_reg, TriRlmregP3
  port :vdd => [:iu3_opcode_reg, :vd]
  port :gnd => [:iu3_opcode_reg, :gd]
  port :clk => [:iu3_opcode_reg, :clk]
  port :rst => [:iu3_opcode_reg, :rst]
  port :iu3_act => [:iu3_opcode_reg, :act]
  port :force_t => [:iu3_opcode_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_opcode_reg, :thold_b]
  port :d_mode => [:iu3_opcode_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_opcode_reg, :sg]
  port :delay_lclkr => [:iu3_opcode_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_opcode_reg, :mpw1_b]
  port :mpw2_b => [:iu3_opcode_reg, :mpw2_b]
  port :iu3_opcode_reg_scin => [:iu3_opcode_reg, :scin]
  port :iu3_opcode_d => [:iu3_opcode_reg, :din]
  port [:iu3_opcode_reg, :scout] => :iu3_opcode_reg_scout
  port [:iu3_opcode_reg, :dout] => :iu3_opcode_reg_dout

  instance :iu3_bo_reg, TriRlmregP19
  port :vdd => [:iu3_bo_reg, :vd]
  port :gnd => [:iu3_bo_reg, :gd]
  port :clk => [:iu3_bo_reg, :clk]
  port :rst => [:iu3_bo_reg, :rst]
  port :iu3_act => [:iu3_bo_reg, :act]
  port :force_t => [:iu3_bo_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_bo_reg, :thold_b]
  port :d_mode => [:iu3_bo_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_bo_reg, :sg]
  port :delay_lclkr => [:iu3_bo_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_bo_reg, :mpw1_b]
  port :mpw2_b => [:iu3_bo_reg, :mpw2_b]
  port :iu3_bo_reg_scin => [:iu3_bo_reg, :scin]
  port :iu3_bo_d => [:iu3_bo_reg, :din]
  port [:iu3_bo_reg, :scout] => :iu3_bo_reg_scout
  port [:iu3_bo_reg, :dout] => :iu3_bo_reg_dout

  instance :iu3_bi_reg, TriRlmregP19
  port :vdd => [:iu3_bi_reg, :vd]
  port :gnd => [:iu3_bi_reg, :gd]
  port :clk => [:iu3_bi_reg, :clk]
  port :rst => [:iu3_bi_reg, :rst]
  port :iu3_act => [:iu3_bi_reg, :act]
  port :force_t => [:iu3_bi_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_bi_reg, :thold_b]
  port :d_mode => [:iu3_bi_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_bi_reg, :sg]
  port :delay_lclkr => [:iu3_bi_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_bi_reg, :mpw1_b]
  port :mpw2_b => [:iu3_bi_reg, :mpw2_b]
  port :iu3_bi_reg_scin => [:iu3_bi_reg, :scin]
  port :iu3_bi_d => [:iu3_bi_reg, :din]
  port [:iu3_bi_reg, :scout] => :iu3_bi_reg_scout
  port [:iu3_bi_reg, :dout] => :iu3_bi_reg_dout

  instance :iu3_tar_reg, TriRlmregP66
  port :vdd => [:iu3_tar_reg, :vd]
  port :gnd => [:iu3_tar_reg, :gd]
  port :clk => [:iu3_tar_reg, :clk]
  port :rst => [:iu3_tar_reg, :rst]
  port :iu3_act => [:iu3_tar_reg, :act]
  port :force_t => [:iu3_tar_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_tar_reg, :thold_b]
  port :d_mode => [:iu3_tar_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_tar_reg, :sg]
  port :delay_lclkr => [:iu3_tar_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_tar_reg, :mpw1_b]
  port :mpw2_b => [:iu3_tar_reg, :mpw2_b]
  port :iu3_tar_reg_scin => [:iu3_tar_reg, :scin]
  port :iu3_tar_d => [:iu3_tar_reg, :din]
  port [:iu3_tar_reg, :scout] => :iu3_tar_reg_scout
  port [:iu3_tar_reg, :dout] => :iu3_tar_reg_dout

  instance :iu3_ifar_reg, TriRlmregP30
  port :vdd => [:iu3_ifar_reg, :vd]
  port :gnd => [:iu3_ifar_reg, :gd]
  port :clk => [:iu3_ifar_reg, :clk]
  port :rst => [:iu3_ifar_reg, :rst]
  port :iu3_act => [:iu3_ifar_reg, :act]
  port :force_t => [:iu3_ifar_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_ifar_reg, :thold_b]
  port :d_mode => [:iu3_ifar_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_ifar_reg, :sg]
  port :delay_lclkr => [:iu3_ifar_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_ifar_reg, :mpw1_b]
  port :mpw2_b => [:iu3_ifar_reg, :mpw2_b]
  port :iu3_ifar_reg_scin => [:iu3_ifar_reg, :scin]
  port :iu3_ifar_d => [:iu3_ifar_reg, :din]
  port [:iu3_ifar_reg, :scout] => :iu3_ifar_reg_scout
  port [:iu3_ifar_reg, :dout] => :iu3_ifar_reg_dout

  instance :iu3_ifar_pri_reg, TriRlmregP13
  port :vdd => [:iu3_ifar_pri_reg, :vd]
  port :gnd => [:iu3_ifar_pri_reg, :gd]
  port :clk => [:iu3_ifar_pri_reg, :clk]
  port :rst => [:iu3_ifar_pri_reg, :rst]
  port :iu3_act => [:iu3_ifar_pri_reg, :act]
  port :force_t => [:iu3_ifar_pri_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_ifar_pri_reg, :thold_b]
  port :d_mode => [:iu3_ifar_pri_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_ifar_pri_reg, :sg]
  port :delay_lclkr => [:iu3_ifar_pri_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_ifar_pri_reg, :mpw1_b]
  port :mpw2_b => [:iu3_ifar_pri_reg, :mpw2_b]
  port :iu3_ifar_pri_reg_scin => [:iu3_ifar_pri_reg, :scin]
  port :iu3_ifar_pri_d => [:iu3_ifar_pri_reg, :din]
  port [:iu3_ifar_pri_reg, :scout] => :iu3_ifar_pri_reg_scout
  port [:iu3_ifar_pri_reg, :dout] => :iu3_ifar_pri_reg_dout

  instance :iu3_pr_val_reg, TriRlmlatchP
  port :vdd => [:iu3_pr_val_reg, :vd]
  port :gnd => [:iu3_pr_val_reg, :gd]
  port :clk => [:iu3_pr_val_reg, :clk]
  port :rst => [:iu3_pr_val_reg, :rst]
  port :tiup => [:iu3_pr_val_reg, :act]
  port :force_t => [:iu3_pr_val_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_pr_val_reg, :thold_b]
  port :d_mode => [:iu3_pr_val_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_pr_val_reg, :sg]
  port :delay_lclkr => [:iu3_pr_val_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_pr_val_reg, :mpw1_b]
  port :mpw2_b => [:iu3_pr_val_reg, :mpw2_b]
  port :iu3_pr_val_reg_scin => [:iu3_pr_val_reg, :scin]
  port :iu3_pr_val_d => [:iu3_pr_val_reg, :din]
  port [:iu3_pr_val_reg, :scout] => :iu3_pr_val_reg_scout
  port [:iu3_pr_val_reg, :dout] => :iu3_pr_val_q

  instance :iu3_lnk_reg, TriRlmregP30
  port :vdd => [:iu3_lnk_reg, :vd]
  port :gnd => [:iu3_lnk_reg, :gd]
  port :clk => [:iu3_lnk_reg, :clk]
  port :rst => [:iu3_lnk_reg, :rst]
  port :iu3_act => [:iu3_lnk_reg, :act]
  port :force_t => [:iu3_lnk_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_lnk_reg, :thold_b]
  port :d_mode => [:iu3_lnk_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_lnk_reg, :sg]
  port :delay_lclkr => [:iu3_lnk_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_lnk_reg, :mpw1_b]
  port :mpw2_b => [:iu3_lnk_reg, :mpw2_b]
  port :iu3_lnk_reg_scin => [:iu3_lnk_reg, :scin]
  port :iu3_lnk_d => [:iu3_lnk_reg, :din]
  port [:iu3_lnk_reg, :scout] => :iu3_lnk_reg_scout
  port [:iu3_lnk_reg, :dout] => :iu3_lnk_q

  instance :iu3_btb_reg, TriRlmregP30
  port :vdd => [:iu3_btb_reg, :vd]
  port :gnd => [:iu3_btb_reg, :gd]
  port :clk => [:iu3_btb_reg, :clk]
  port :rst => [:iu3_btb_reg, :rst]
  port :iu3_act => [:iu3_btb_reg, :act]
  port :force_t => [:iu3_btb_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_btb_reg, :thold_b]
  port :d_mode => [:iu3_btb_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_btb_reg, :sg]
  port :delay_lclkr => [:iu3_btb_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_btb_reg, :mpw1_b]
  port :mpw2_b => [:iu3_btb_reg, :mpw2_b]
  port :iu3_btb_reg_scin => [:iu3_btb_reg, :scin]
  port :iu3_btb_d => [:iu3_btb_reg, :din]
  port [:iu3_btb_reg, :scout] => :iu3_btb_reg_scout
  port [:iu3_btb_reg, :dout] => :iu3_btb_q

  instance :iu3_val_reg, TriRlmregP14
  port :vdd => [:iu3_val_reg, :vd]
  port :gnd => [:iu3_val_reg, :gd]
  port :clk => [:iu3_val_reg, :clk]
  port :rst => [:iu3_val_reg, :rst]
  port :tiup => [:iu3_val_reg, :act]
  port :force_t => [:iu3_val_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_val_reg, :thold_b]
  port :d_mode => [:iu3_val_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_val_reg, :sg]
  port :delay_lclkr => [:iu3_val_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_val_reg, :mpw1_b]
  port :mpw2_b => [:iu3_val_reg, :mpw2_b]
  port :iu3_val_reg_scin => [:iu3_val_reg, :scin]
  port :iu3_val_d => [:iu3_val_reg, :din]
  port [:iu3_val_reg, :scout] => :iu3_val_reg_scout
  port [:iu3_val_reg, :dout] => :iu3_val_reg_dout

  instance :iu3_0_instr_reg, TriRlmregP118
  port :vdd => [:iu3_0_instr_reg, :vd]
  port :gnd => [:iu3_0_instr_reg, :gd]
  port :clk => [:iu3_0_instr_reg, :clk]
  port :rst => [:iu3_0_instr_reg, :rst]
  port :iu3_0_instr_reg_act => [:iu3_0_instr_reg, :act]
  port :force_t => [:iu3_0_instr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_0_instr_reg, :thold_b]
  port :d_mode => [:iu3_0_instr_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_0_instr_reg, :sg]
  port :delay_lclkr => [:iu3_0_instr_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_0_instr_reg, :mpw1_b]
  port :mpw2_b => [:iu3_0_instr_reg, :mpw2_b]
  port :iu3_0_instr_reg_scin => [:iu3_0_instr_reg, :scin]
  port :iu3_0_instr_d => [:iu3_0_instr_reg, :din]
  port [:iu3_0_instr_reg, :scout] => :iu3_0_instr_reg_scout
  port [:iu3_0_instr_reg, :dout] => :iu3_0_instr_q

  instance :iu3_1_instr_reg, TriRlmregP118
  port :vdd => [:iu3_1_instr_reg, :vd]
  port :gnd => [:iu3_1_instr_reg, :gd]
  port :clk => [:iu3_1_instr_reg, :clk]
  port :rst => [:iu3_1_instr_reg, :rst]
  port :iu3_1_instr_reg_act => [:iu3_1_instr_reg, :act]
  port :force_t => [:iu3_1_instr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_1_instr_reg, :thold_b]
  port :d_mode => [:iu3_1_instr_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_1_instr_reg, :sg]
  port :delay_lclkr => [:iu3_1_instr_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_1_instr_reg, :mpw1_b]
  port :mpw2_b => [:iu3_1_instr_reg, :mpw2_b]
  port :iu3_1_instr_reg_scin => [:iu3_1_instr_reg, :scin]
  port :iu3_1_instr_d => [:iu3_1_instr_reg, :din]
  port [:iu3_1_instr_reg, :scout] => :iu3_1_instr_reg_scout
  port [:iu3_1_instr_reg, :dout] => :iu3_1_instr_q

  instance :iu3_2_instr_reg, TriRlmregP118
  port :vdd => [:iu3_2_instr_reg, :vd]
  port :gnd => [:iu3_2_instr_reg, :gd]
  port :clk => [:iu3_2_instr_reg, :clk]
  port :rst => [:iu3_2_instr_reg, :rst]
  port :iu3_2_instr_reg_act => [:iu3_2_instr_reg, :act]
  port :force_t => [:iu3_2_instr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_2_instr_reg, :thold_b]
  port :d_mode => [:iu3_2_instr_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_2_instr_reg, :sg]
  port :delay_lclkr => [:iu3_2_instr_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_2_instr_reg, :mpw1_b]
  port :mpw2_b => [:iu3_2_instr_reg, :mpw2_b]
  port :iu3_2_instr_reg_scin => [:iu3_2_instr_reg, :scin]
  port :iu3_2_instr_d => [:iu3_2_instr_reg, :din]
  port [:iu3_2_instr_reg, :scout] => :iu3_2_instr_reg_scout
  port [:iu3_2_instr_reg, :dout] => :iu3_2_instr_q

  instance :iu3_3_instr_reg, TriRlmregP118
  port :vdd => [:iu3_3_instr_reg, :vd]
  port :gnd => [:iu3_3_instr_reg, :gd]
  port :clk => [:iu3_3_instr_reg, :clk]
  port :rst => [:iu3_3_instr_reg, :rst]
  port :iu3_3_instr_reg_act => [:iu3_3_instr_reg, :act]
  port :force_t => [:iu3_3_instr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_3_instr_reg, :thold_b]
  port :d_mode => [:iu3_3_instr_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_3_instr_reg, :sg]
  port :delay_lclkr => [:iu3_3_instr_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_3_instr_reg, :mpw1_b]
  port :mpw2_b => [:iu3_3_instr_reg, :mpw2_b]
  port :iu3_3_instr_reg_scin => [:iu3_3_instr_reg, :scin]
  port :iu3_3_instr_d => [:iu3_3_instr_reg, :din]
  port [:iu3_3_instr_reg, :scout] => :iu3_3_instr_reg_scout
  port [:iu3_3_instr_reg, :dout] => :iu3_3_instr_q

  instance :iu3_btb_redirect_reg, TriRlmlatchP
  port :vdd => [:iu3_btb_redirect_reg, :vd]
  port :gnd => [:iu3_btb_redirect_reg, :gd]
  port :clk => [:iu3_btb_redirect_reg, :clk]
  port :rst => [:iu3_btb_redirect_reg, :rst]
  port :tiup => [:iu3_btb_redirect_reg, :act]
  port :force_t => [:iu3_btb_redirect_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_btb_redirect_reg, :thold_b]
  port :d_mode => [:iu3_btb_redirect_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_btb_redirect_reg, :sg]
  port :delay_lclkr => [:iu3_btb_redirect_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_btb_redirect_reg, :mpw1_b]
  port :mpw2_b => [:iu3_btb_redirect_reg, :mpw2_b]
  port :iu3_btb_redirect_reg_scin => [:iu3_btb_redirect_reg, :scin]
  port :iu3_btb_redirect_d => [:iu3_btb_redirect_reg, :din]
  port [:iu3_btb_redirect_reg, :scout] => :iu3_btb_redirect_reg_scout
  port [:iu3_btb_redirect_reg, :dout] => :iu3_btb_redirect_q

  instance :iu3_btb_misdirect_reg, TriRlmlatchP
  port :vdd => [:iu3_btb_misdirect_reg, :vd]
  port :gnd => [:iu3_btb_misdirect_reg, :gd]
  port :clk => [:iu3_btb_misdirect_reg, :clk]
  port :rst => [:iu3_btb_misdirect_reg, :rst]
  port :tiup => [:iu3_btb_misdirect_reg, :act]
  port :force_t => [:iu3_btb_misdirect_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_btb_misdirect_reg, :thold_b]
  port :d_mode => [:iu3_btb_misdirect_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_btb_misdirect_reg, :sg]
  port :delay_lclkr => [:iu3_btb_misdirect_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_btb_misdirect_reg, :mpw1_b]
  port :mpw2_b => [:iu3_btb_misdirect_reg, :mpw2_b]
  port :iu3_btb_misdirect_reg_scin => [:iu3_btb_misdirect_reg, :scin]
  port :iu3_btb_misdirect_d => [:iu3_btb_misdirect_reg, :din]
  port [:iu3_btb_misdirect_reg, :scout] => :iu3_btb_misdirect_reg_scout
  port [:iu3_btb_misdirect_reg, :dout] => :iu3_btb_misdirect_q

  instance :iu3_btb_link_reg, TriRlmlatchP
  port :vdd => [:iu3_btb_link_reg, :vd]
  port :gnd => [:iu3_btb_link_reg, :gd]
  port :clk => [:iu3_btb_link_reg, :clk]
  port :rst => [:iu3_btb_link_reg, :rst]
  port :iu3_act => [:iu3_btb_link_reg, :act]
  port :force_t => [:iu3_btb_link_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_btb_link_reg, :thold_b]
  port :d_mode => [:iu3_btb_link_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_btb_link_reg, :sg]
  port :delay_lclkr => [:iu3_btb_link_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_btb_link_reg, :mpw1_b]
  port :mpw2_b => [:iu3_btb_link_reg, :mpw2_b]
  port :iu3_btb_link_reg_scin => [:iu3_btb_link_reg, :scin]
  port :iu3_btb_link_d => [:iu3_btb_link_reg, :din]
  port [:iu3_btb_link_reg, :scout] => :iu3_btb_link_reg_scout
  port [:iu3_btb_link_reg, :dout] => :iu3_btb_link_q

  instance :iu3_nfg_reg, TriRlmregP30
  port :vdd => [:iu3_nfg_reg, :vd]
  port :gnd => [:iu3_nfg_reg, :gd]
  port :clk => [:iu3_nfg_reg, :clk]
  port :rst => [:iu3_nfg_reg, :rst]
  port :iu3_act => [:iu3_nfg_reg, :act]
  port :force_t => [:iu3_nfg_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_nfg_reg, :thold_b]
  port :d_mode => [:iu3_nfg_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu3_nfg_reg, :sg]
  port :delay_lclkr => [:iu3_nfg_reg, :delay_lclkr]
  port :mpw1_b => [:iu3_nfg_reg, :mpw1_b]
  port :mpw2_b => [:iu3_nfg_reg, :mpw2_b]
  port :iu3_nfg_reg_scin => [:iu3_nfg_reg, :scin]
  port :iu3_nfg_d => [:iu3_nfg_reg, :din]
  port [:iu3_nfg_reg, :scout] => :iu3_nfg_reg_scout
  port [:iu3_nfg_reg, :dout] => :iu3_nfg_reg_dout

  instance :iu4_redirect_ifar_reg, TriRlmregP30
  port :vdd => [:iu4_redirect_ifar_reg, :vd]
  port :gnd => [:iu4_redirect_ifar_reg, :gd]
  port :clk => [:iu4_redirect_ifar_reg, :clk]
  port :rst => [:iu4_redirect_ifar_reg, :rst]
  port :iu4_redirect_act => [:iu4_redirect_ifar_reg, :act]
  port :force_t => [:iu4_redirect_ifar_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_redirect_ifar_reg, :thold_b]
  port :d_mode => [:iu4_redirect_ifar_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu4_redirect_ifar_reg, :sg]
  port :delay_lclkr => [:iu4_redirect_ifar_reg, :delay_lclkr]
  port :mpw1_b => [:iu4_redirect_ifar_reg, :mpw1_b]
  port :mpw2_b => [:iu4_redirect_ifar_reg, :mpw2_b]
  port :iu4_redirect_ifar_reg_scin => [:iu4_redirect_ifar_reg, :scin]
  port :iu4_redirect_ifar_d => [:iu4_redirect_ifar_reg, :din]
  port [:iu4_redirect_ifar_reg, :scout] => :iu4_redirect_ifar_reg_scout
  port [:iu4_redirect_ifar_reg, :dout] => :iu4_redirect_ifar_reg_dout

  instance :iu4_redirect_reg, TriRlmlatchP
  port :vdd => [:iu4_redirect_reg, :vd]
  port :gnd => [:iu4_redirect_reg, :gd]
  port :clk => [:iu4_redirect_reg, :clk]
  port :rst => [:iu4_redirect_reg, :rst]
  port :tiup => [:iu4_redirect_reg, :act]
  port :force_t => [:iu4_redirect_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_redirect_reg, :thold_b]
  port :d_mode => [:iu4_redirect_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu4_redirect_reg, :sg]
  port :delay_lclkr => [:iu4_redirect_reg, :delay_lclkr]
  port :mpw1_b => [:iu4_redirect_reg, :mpw1_b]
  port :mpw2_b => [:iu4_redirect_reg, :mpw2_b]
  port :iu4_redirect_reg_scin => [:iu4_redirect_reg, :scin]
  port :iu4_redirect_d => [:iu4_redirect_reg, :din]
  port [:iu4_redirect_reg, :scout] => :iu4_redirect_reg_scout
  port [:iu4_redirect_reg, :dout] => :iu4_redirect_q

  instance :iu4_ls_push_reg, TriRlmlatchP
  port :vdd => [:iu4_ls_push_reg, :vd]
  port :gnd => [:iu4_ls_push_reg, :gd]
  port :clk => [:iu4_ls_push_reg, :clk]
  port :rst => [:iu4_ls_push_reg, :rst]
  port :tiup => [:iu4_ls_push_reg, :act]
  port :force_t => [:iu4_ls_push_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ls_push_reg, :thold_b]
  port :d_mode => [:iu4_ls_push_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ls_push_reg, :sg]
  port :delay_lclkr => [:iu4_ls_push_reg, :delay_lclkr]
  port :mpw1_b => [:iu4_ls_push_reg, :mpw1_b]
  port :mpw2_b => [:iu4_ls_push_reg, :mpw2_b]
  port :iu4_ls_push_reg_scin => [:iu4_ls_push_reg, :scin]
  port :iu4_ls_push_d => [:iu4_ls_push_reg, :din]
  port [:iu4_ls_push_reg, :scout] => :iu4_ls_push_reg_scout
  port [:iu4_ls_push_reg, :dout] => :iu4_ls_push_q

  instance :iu4_ls_pop_reg, TriRlmlatchP
  port :vdd => [:iu4_ls_pop_reg, :vd]
  port :gnd => [:iu4_ls_pop_reg, :gd]
  port :clk => [:iu4_ls_pop_reg, :clk]
  port :rst => [:iu4_ls_pop_reg, :rst]
  port :tiup => [:iu4_ls_pop_reg, :act]
  port :force_t => [:iu4_ls_pop_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ls_pop_reg, :thold_b]
  port :d_mode => [:iu4_ls_pop_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ls_pop_reg, :sg]
  port :delay_lclkr => [:iu4_ls_pop_reg, :delay_lclkr]
  port :mpw1_b => [:iu4_ls_pop_reg, :mpw1_b]
  port :mpw2_b => [:iu4_ls_pop_reg, :mpw2_b]
  port :iu4_ls_pop_reg_scin => [:iu4_ls_pop_reg, :scin]
  port :iu4_ls_pop_d => [:iu4_ls_pop_reg, :din]
  port [:iu4_ls_pop_reg, :scout] => :iu4_ls_pop_reg_scout
  port [:iu4_ls_pop_reg, :dout] => :iu4_ls_pop_q

  instance :iu4_ifar_reg, TriRlmregP30
  port :vdd => [:iu4_ifar_reg, :vd]
  port :gnd => [:iu4_ifar_reg, :gd]
  port :clk => [:iu4_ifar_reg, :clk]
  port :rst => [:iu4_ifar_reg, :rst]
  port :iu4_act => [:iu4_ifar_reg, :act]
  port :force_t => [:iu4_ifar_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ifar_reg, :thold_b]
  port :d_mode => [:iu4_ifar_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ifar_reg, :sg]
  port :delay_lclkr => [:iu4_ifar_reg, :delay_lclkr]
  port :mpw1_b => [:iu4_ifar_reg, :mpw1_b]
  port :mpw2_b => [:iu4_ifar_reg, :mpw2_b]
  port :iu4_ifar_reg_scin => [:iu4_ifar_reg, :scin]
  port :iu4_ifar_d => [:iu4_ifar_reg, :din]
  port [:iu4_ifar_reg, :scout] => :iu4_ifar_reg_scout
  port [:iu4_ifar_reg, :dout] => :iu4_ifar_reg_dout

  instance :iu5_ls_t0_ptr_reg, TriRlmregP119
  port :vdd => [:iu5_ls_t0_ptr_reg, :vd]
  port :gnd => [:iu5_ls_t0_ptr_reg, :gd]
  port :clk => [:iu5_ls_t0_ptr_reg, :clk]
  port :rst => [:iu5_ls_t0_ptr_reg, :rst]
  port :iu5_ls_ptr_act => [:iu5_ls_t0_ptr_reg, :act]
  port :force_t => [:iu5_ls_t0_ptr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ls_t0_ptr_reg, :thold_b]
  port :d_mode => [:iu5_ls_t0_ptr_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ls_t0_ptr_reg, :sg]
  port :delay_lclkr => [:iu5_ls_t0_ptr_reg, :delay_lclkr]
  port :mpw1_b => [:iu5_ls_t0_ptr_reg, :mpw1_b]
  port :mpw2_b => [:iu5_ls_t0_ptr_reg, :mpw2_b]
  port :iu5_ls_t0_ptr_reg_scin => [:iu5_ls_t0_ptr_reg, :scin]
  port :iu5_ls_t0_ptr_d => [:iu5_ls_t0_ptr_reg, :din]
  port [:iu5_ls_t0_ptr_reg, :scout] => :iu5_ls_t0_ptr_reg_scout
  port [:iu5_ls_t0_ptr_reg, :dout] => :iu5_ls_t0_ptr_reg_dout

  instance :iu5_ls_t00_reg, TriRlmregP30
  port :vdd => [:iu5_ls_t00_reg, :vd]
  port :gnd => [:iu5_ls_t00_reg, :gd]
  port :clk => [:iu5_ls_t00_reg, :clk]
  port :rst => [:iu5_ls_t00_reg, :rst]
  port :iu5_ls_t00_reg_act => [:iu5_ls_t00_reg, :act]
  port :force_t => [:iu5_ls_t00_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ls_t00_reg, :thold_b]
  port :d_mode => [:iu5_ls_t00_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ls_t00_reg, :sg]
  port :delay_lclkr => [:iu5_ls_t00_reg, :delay_lclkr]
  port :mpw1_b => [:iu5_ls_t00_reg, :mpw1_b]
  port :mpw2_b => [:iu5_ls_t00_reg, :mpw2_b]
  port :iu5_ls_t00_reg_scin => [:iu5_ls_t00_reg, :scin]
  port :iu5_ls_t00_d => [:iu5_ls_t00_reg, :din]
  port [:iu5_ls_t00_reg, :scout] => :iu5_ls_t00_reg_scout
  port [:iu5_ls_t00_reg, :dout] => :iu5_ls_t00_reg_dout

  instance :iu5_ls_t01_reg, TriRlmregP30
  port :vdd => [:iu5_ls_t01_reg, :vd]
  port :gnd => [:iu5_ls_t01_reg, :gd]
  port :clk => [:iu5_ls_t01_reg, :clk]
  port :rst => [:iu5_ls_t01_reg, :rst]
  port :iu5_ls_t01_reg_act => [:iu5_ls_t01_reg, :act]
  port :force_t => [:iu5_ls_t01_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ls_t01_reg, :thold_b]
  port :d_mode => [:iu5_ls_t01_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ls_t01_reg, :sg]
  port :delay_lclkr => [:iu5_ls_t01_reg, :delay_lclkr]
  port :mpw1_b => [:iu5_ls_t01_reg, :mpw1_b]
  port :mpw2_b => [:iu5_ls_t01_reg, :mpw2_b]
  port :iu5_ls_t01_reg_scin => [:iu5_ls_t01_reg, :scin]
  port :iu5_ls_t01_d => [:iu5_ls_t01_reg, :din]
  port [:iu5_ls_t01_reg, :scout] => :iu5_ls_t01_reg_scout
  port [:iu5_ls_t01_reg, :dout] => :iu5_ls_t01_reg_dout

  instance :iu5_ls_t02_reg, TriRlmregP30
  port :vdd => [:iu5_ls_t02_reg, :vd]
  port :gnd => [:iu5_ls_t02_reg, :gd]
  port :clk => [:iu5_ls_t02_reg, :clk]
  port :rst => [:iu5_ls_t02_reg, :rst]
  port :iu5_ls_t02_reg_act => [:iu5_ls_t02_reg, :act]
  port :force_t => [:iu5_ls_t02_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ls_t02_reg, :thold_b]
  port :d_mode => [:iu5_ls_t02_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ls_t02_reg, :sg]
  port :delay_lclkr => [:iu5_ls_t02_reg, :delay_lclkr]
  port :mpw1_b => [:iu5_ls_t02_reg, :mpw1_b]
  port :mpw2_b => [:iu5_ls_t02_reg, :mpw2_b]
  port :iu5_ls_t02_reg_scin => [:iu5_ls_t02_reg, :scin]
  port :iu5_ls_t02_d => [:iu5_ls_t02_reg, :din]
  port [:iu5_ls_t02_reg, :scout] => :iu5_ls_t02_reg_scout
  port [:iu5_ls_t02_reg, :dout] => :iu5_ls_t02_reg_dout

  instance :iu5_ls_t03_reg, TriRlmregP30
  port :vdd => [:iu5_ls_t03_reg, :vd]
  port :gnd => [:iu5_ls_t03_reg, :gd]
  port :clk => [:iu5_ls_t03_reg, :clk]
  port :rst => [:iu5_ls_t03_reg, :rst]
  port :iu5_ls_t03_reg_act => [:iu5_ls_t03_reg, :act]
  port :force_t => [:iu5_ls_t03_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ls_t03_reg, :thold_b]
  port :d_mode => [:iu5_ls_t03_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ls_t03_reg, :sg]
  port :delay_lclkr => [:iu5_ls_t03_reg, :delay_lclkr]
  port :mpw1_b => [:iu5_ls_t03_reg, :mpw1_b]
  port :mpw2_b => [:iu5_ls_t03_reg, :mpw2_b]
  port :iu5_ls_t03_reg_scin => [:iu5_ls_t03_reg, :scin]
  port :iu5_ls_t03_d => [:iu5_ls_t03_reg, :din]
  port [:iu5_ls_t03_reg, :scout] => :iu5_ls_t03_reg_scout
  port [:iu5_ls_t03_reg, :dout] => :iu5_ls_t03_reg_dout

  instance :iu5_ls_t04_reg, TriRlmregP30
  port :vdd => [:iu5_ls_t04_reg, :vd]
  port :gnd => [:iu5_ls_t04_reg, :gd]
  port :clk => [:iu5_ls_t04_reg, :clk]
  port :rst => [:iu5_ls_t04_reg, :rst]
  port :iu5_ls_t04_reg_act => [:iu5_ls_t04_reg, :act]
  port :force_t => [:iu5_ls_t04_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ls_t04_reg, :thold_b]
  port :d_mode => [:iu5_ls_t04_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ls_t04_reg, :sg]
  port :delay_lclkr => [:iu5_ls_t04_reg, :delay_lclkr]
  port :mpw1_b => [:iu5_ls_t04_reg, :mpw1_b]
  port :mpw2_b => [:iu5_ls_t04_reg, :mpw2_b]
  port :iu5_ls_t04_reg_scin => [:iu5_ls_t04_reg, :scin]
  port :iu5_ls_t04_d => [:iu5_ls_t04_reg, :din]
  port [:iu5_ls_t04_reg, :scout] => :iu5_ls_t04_reg_scout
  port [:iu5_ls_t04_reg, :dout] => :iu5_ls_t04_reg_dout

  instance :iu5_ls_t05_reg, TriRlmregP30
  port :vdd => [:iu5_ls_t05_reg, :vd]
  port :gnd => [:iu5_ls_t05_reg, :gd]
  port :clk => [:iu5_ls_t05_reg, :clk]
  port :rst => [:iu5_ls_t05_reg, :rst]
  port :iu5_ls_t05_reg_act => [:iu5_ls_t05_reg, :act]
  port :force_t => [:iu5_ls_t05_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ls_t05_reg, :thold_b]
  port :d_mode => [:iu5_ls_t05_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ls_t05_reg, :sg]
  port :delay_lclkr => [:iu5_ls_t05_reg, :delay_lclkr]
  port :mpw1_b => [:iu5_ls_t05_reg, :mpw1_b]
  port :mpw2_b => [:iu5_ls_t05_reg, :mpw2_b]
  port :iu5_ls_t05_reg_scin => [:iu5_ls_t05_reg, :scin]
  port :iu5_ls_t05_d => [:iu5_ls_t05_reg, :din]
  port [:iu5_ls_t05_reg, :scout] => :iu5_ls_t05_reg_scout
  port [:iu5_ls_t05_reg, :dout] => :iu5_ls_t05_reg_dout

  instance :iu5_ls_t06_reg, TriRlmregP30
  port :vdd => [:iu5_ls_t06_reg, :vd]
  port :gnd => [:iu5_ls_t06_reg, :gd]
  port :clk => [:iu5_ls_t06_reg, :clk]
  port :rst => [:iu5_ls_t06_reg, :rst]
  port :iu5_ls_t06_reg_act => [:iu5_ls_t06_reg, :act]
  port :force_t => [:iu5_ls_t06_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ls_t06_reg, :thold_b]
  port :d_mode => [:iu5_ls_t06_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ls_t06_reg, :sg]
  port :delay_lclkr => [:iu5_ls_t06_reg, :delay_lclkr]
  port :mpw1_b => [:iu5_ls_t06_reg, :mpw1_b]
  port :mpw2_b => [:iu5_ls_t06_reg, :mpw2_b]
  port :iu5_ls_t06_reg_scin => [:iu5_ls_t06_reg, :scin]
  port :iu5_ls_t06_d => [:iu5_ls_t06_reg, :din]
  port [:iu5_ls_t06_reg, :scout] => :iu5_ls_t06_reg_scout
  port [:iu5_ls_t06_reg, :dout] => :iu5_ls_t06_reg_dout

  instance :iu5_ls_t07_reg, TriRlmregP30
  port :vdd => [:iu5_ls_t07_reg, :vd]
  port :gnd => [:iu5_ls_t07_reg, :gd]
  port :clk => [:iu5_ls_t07_reg, :clk]
  port :rst => [:iu5_ls_t07_reg, :rst]
  port :iu5_ls_t07_reg_act => [:iu5_ls_t07_reg, :act]
  port :force_t => [:iu5_ls_t07_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ls_t07_reg, :thold_b]
  port :d_mode => [:iu5_ls_t07_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ls_t07_reg, :sg]
  port :delay_lclkr => [:iu5_ls_t07_reg, :delay_lclkr]
  port :mpw1_b => [:iu5_ls_t07_reg, :mpw1_b]
  port :mpw2_b => [:iu5_ls_t07_reg, :mpw2_b]
  port :iu5_ls_t07_reg_scin => [:iu5_ls_t07_reg, :scin]
  port :iu5_ls_t07_d => [:iu5_ls_t07_reg, :din]
  port [:iu5_ls_t07_reg, :scout] => :iu5_ls_t07_reg_scout
  port [:iu5_ls_t07_reg, :dout] => :iu5_ls_t07_reg_dout

  instance :ex6_ls_t00_reg, TriRlmregP30
  port :vdd => [:ex6_ls_t00_reg, :vd]
  port :gnd => [:ex6_ls_t00_reg, :gd]
  port :clk => [:ex6_ls_t00_reg, :clk]
  port :rst => [:ex6_ls_t00_reg, :rst]
  port :ex6_ls_t00_reg_act => [:ex6_ls_t00_reg, :act]
  port :force_t => [:ex6_ls_t00_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex6_ls_t00_reg, :thold_b]
  port :d_mode => [:ex6_ls_t00_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex6_ls_t00_reg, :sg]
  port :delay_lclkr => [:ex6_ls_t00_reg, :delay_lclkr]
  port :mpw1_b => [:ex6_ls_t00_reg, :mpw1_b]
  port :mpw2_b => [:ex6_ls_t00_reg, :mpw2_b]
  port :ex6_ls_t00_reg_scin => [:ex6_ls_t00_reg, :scin]
  port :ex6_ls_t00_d => [:ex6_ls_t00_reg, :din]
  port [:ex6_ls_t00_reg, :scout] => :ex6_ls_t00_reg_scout
  port [:ex6_ls_t00_reg, :dout] => :ex6_ls_t00_reg_dout

  instance :ex6_ls_t01_reg, TriRlmregP30
  port :vdd => [:ex6_ls_t01_reg, :vd]
  port :gnd => [:ex6_ls_t01_reg, :gd]
  port :clk => [:ex6_ls_t01_reg, :clk]
  port :rst => [:ex6_ls_t01_reg, :rst]
  port :ex6_ls_t01_reg_act => [:ex6_ls_t01_reg, :act]
  port :force_t => [:ex6_ls_t01_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex6_ls_t01_reg, :thold_b]
  port :d_mode => [:ex6_ls_t01_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex6_ls_t01_reg, :sg]
  port :delay_lclkr => [:ex6_ls_t01_reg, :delay_lclkr]
  port :mpw1_b => [:ex6_ls_t01_reg, :mpw1_b]
  port :mpw2_b => [:ex6_ls_t01_reg, :mpw2_b]
  port :ex6_ls_t01_reg_scin => [:ex6_ls_t01_reg, :scin]
  port :ex6_ls_t01_d => [:ex6_ls_t01_reg, :din]
  port [:ex6_ls_t01_reg, :scout] => :ex6_ls_t01_reg_scout
  port [:ex6_ls_t01_reg, :dout] => :ex6_ls_t01_reg_dout

  instance :ex6_ls_t02_reg, TriRlmregP30
  port :vdd => [:ex6_ls_t02_reg, :vd]
  port :gnd => [:ex6_ls_t02_reg, :gd]
  port :clk => [:ex6_ls_t02_reg, :clk]
  port :rst => [:ex6_ls_t02_reg, :rst]
  port :ex6_ls_t02_reg_act => [:ex6_ls_t02_reg, :act]
  port :force_t => [:ex6_ls_t02_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex6_ls_t02_reg, :thold_b]
  port :d_mode => [:ex6_ls_t02_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex6_ls_t02_reg, :sg]
  port :delay_lclkr => [:ex6_ls_t02_reg, :delay_lclkr]
  port :mpw1_b => [:ex6_ls_t02_reg, :mpw1_b]
  port :mpw2_b => [:ex6_ls_t02_reg, :mpw2_b]
  port :ex6_ls_t02_reg_scin => [:ex6_ls_t02_reg, :scin]
  port :ex6_ls_t02_d => [:ex6_ls_t02_reg, :din]
  port [:ex6_ls_t02_reg, :scout] => :ex6_ls_t02_reg_scout
  port [:ex6_ls_t02_reg, :dout] => :ex6_ls_t02_reg_dout

  instance :ex6_ls_t03_reg, TriRlmregP30
  port :vdd => [:ex6_ls_t03_reg, :vd]
  port :gnd => [:ex6_ls_t03_reg, :gd]
  port :clk => [:ex6_ls_t03_reg, :clk]
  port :rst => [:ex6_ls_t03_reg, :rst]
  port :ex6_ls_t03_reg_act => [:ex6_ls_t03_reg, :act]
  port :force_t => [:ex6_ls_t03_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex6_ls_t03_reg, :thold_b]
  port :d_mode => [:ex6_ls_t03_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex6_ls_t03_reg, :sg]
  port :delay_lclkr => [:ex6_ls_t03_reg, :delay_lclkr]
  port :mpw1_b => [:ex6_ls_t03_reg, :mpw1_b]
  port :mpw2_b => [:ex6_ls_t03_reg, :mpw2_b]
  port :ex6_ls_t03_reg_scin => [:ex6_ls_t03_reg, :scin]
  port :ex6_ls_t03_d => [:ex6_ls_t03_reg, :din]
  port [:ex6_ls_t03_reg, :scout] => :ex6_ls_t03_reg_scout
  port [:ex6_ls_t03_reg, :dout] => :ex6_ls_t03_reg_dout

  instance :ex6_ls_t04_reg, TriRlmregP30
  port :vdd => [:ex6_ls_t04_reg, :vd]
  port :gnd => [:ex6_ls_t04_reg, :gd]
  port :clk => [:ex6_ls_t04_reg, :clk]
  port :rst => [:ex6_ls_t04_reg, :rst]
  port :ex6_ls_t04_reg_act => [:ex6_ls_t04_reg, :act]
  port :force_t => [:ex6_ls_t04_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex6_ls_t04_reg, :thold_b]
  port :d_mode => [:ex6_ls_t04_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex6_ls_t04_reg, :sg]
  port :delay_lclkr => [:ex6_ls_t04_reg, :delay_lclkr]
  port :mpw1_b => [:ex6_ls_t04_reg, :mpw1_b]
  port :mpw2_b => [:ex6_ls_t04_reg, :mpw2_b]
  port :ex6_ls_t04_reg_scin => [:ex6_ls_t04_reg, :scin]
  port :ex6_ls_t04_d => [:ex6_ls_t04_reg, :din]
  port [:ex6_ls_t04_reg, :scout] => :ex6_ls_t04_reg_scout
  port [:ex6_ls_t04_reg, :dout] => :ex6_ls_t04_reg_dout

  instance :ex6_ls_t05_reg, TriRlmregP30
  port :vdd => [:ex6_ls_t05_reg, :vd]
  port :gnd => [:ex6_ls_t05_reg, :gd]
  port :clk => [:ex6_ls_t05_reg, :clk]
  port :rst => [:ex6_ls_t05_reg, :rst]
  port :ex6_ls_t05_reg_act => [:ex6_ls_t05_reg, :act]
  port :force_t => [:ex6_ls_t05_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex6_ls_t05_reg, :thold_b]
  port :d_mode => [:ex6_ls_t05_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex6_ls_t05_reg, :sg]
  port :delay_lclkr => [:ex6_ls_t05_reg, :delay_lclkr]
  port :mpw1_b => [:ex6_ls_t05_reg, :mpw1_b]
  port :mpw2_b => [:ex6_ls_t05_reg, :mpw2_b]
  port :ex6_ls_t05_reg_scin => [:ex6_ls_t05_reg, :scin]
  port :ex6_ls_t05_d => [:ex6_ls_t05_reg, :din]
  port [:ex6_ls_t05_reg, :scout] => :ex6_ls_t05_reg_scout
  port [:ex6_ls_t05_reg, :dout] => :ex6_ls_t05_reg_dout

  instance :ex6_ls_t06_reg, TriRlmregP30
  port :vdd => [:ex6_ls_t06_reg, :vd]
  port :gnd => [:ex6_ls_t06_reg, :gd]
  port :clk => [:ex6_ls_t06_reg, :clk]
  port :rst => [:ex6_ls_t06_reg, :rst]
  port :ex6_ls_t06_reg_act => [:ex6_ls_t06_reg, :act]
  port :force_t => [:ex6_ls_t06_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex6_ls_t06_reg, :thold_b]
  port :d_mode => [:ex6_ls_t06_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex6_ls_t06_reg, :sg]
  port :delay_lclkr => [:ex6_ls_t06_reg, :delay_lclkr]
  port :mpw1_b => [:ex6_ls_t06_reg, :mpw1_b]
  port :mpw2_b => [:ex6_ls_t06_reg, :mpw2_b]
  port :ex6_ls_t06_reg_scin => [:ex6_ls_t06_reg, :scin]
  port :ex6_ls_t06_d => [:ex6_ls_t06_reg, :din]
  port [:ex6_ls_t06_reg, :scout] => :ex6_ls_t06_reg_scout
  port [:ex6_ls_t06_reg, :dout] => :ex6_ls_t06_reg_dout

  instance :ex6_ls_t07_reg, TriRlmregP30
  port :vdd => [:ex6_ls_t07_reg, :vd]
  port :gnd => [:ex6_ls_t07_reg, :gd]
  port :clk => [:ex6_ls_t07_reg, :clk]
  port :rst => [:ex6_ls_t07_reg, :rst]
  port :ex6_ls_t07_reg_act => [:ex6_ls_t07_reg, :act]
  port :force_t => [:ex6_ls_t07_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex6_ls_t07_reg, :thold_b]
  port :d_mode => [:ex6_ls_t07_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex6_ls_t07_reg, :sg]
  port :delay_lclkr => [:ex6_ls_t07_reg, :delay_lclkr]
  port :mpw1_b => [:ex6_ls_t07_reg, :mpw1_b]
  port :mpw2_b => [:ex6_ls_t07_reg, :mpw2_b]
  port :ex6_ls_t07_reg_scin => [:ex6_ls_t07_reg, :scin]
  port :ex6_ls_t07_d => [:ex6_ls_t07_reg, :din]
  port [:ex6_ls_t07_reg, :scout] => :ex6_ls_t07_reg_scout
  port [:ex6_ls_t07_reg, :dout] => :ex6_ls_t07_reg_dout

  instance :ex5_val_reg, TriRlmlatchP
  port :vdd => [:ex5_val_reg, :vd]
  port :gnd => [:ex5_val_reg, :gd]
  port :clk => [:ex5_val_reg, :clk]
  port :rst => [:ex5_val_reg, :rst]
  port :tiup => [:ex5_val_reg, :act]
  port :force_t => [:ex5_val_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_val_reg, :thold_b]
  port :d_mode => [:ex5_val_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_val_reg, :sg]
  port :delay_lclkr => [:ex5_val_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_val_reg, :mpw1_b]
  port :mpw2_b => [:ex5_val_reg, :mpw2_b]
  port :ex5_val_reg_scin => [:ex5_val_reg, :scin]
  port :ex5_val_d => [:ex5_val_reg, :din]
  port [:ex5_val_reg, :scout] => :ex5_val_reg_scout
  port [:ex5_val_reg, :dout] => :ex5_val_q

  instance :ex5_ifar_reg, TriRlmregP30
  port :vdd => [:ex5_ifar_reg, :vd]
  port :gnd => [:ex5_ifar_reg, :gd]
  port :clk => [:ex5_ifar_reg, :clk]
  port :rst => [:ex5_ifar_reg, :rst]
  port :ex5_val_d => [:ex5_ifar_reg, :act]
  port :force_t => [:ex5_ifar_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_ifar_reg, :thold_b]
  port :d_mode => [:ex5_ifar_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_ifar_reg, :sg]
  port :delay_lclkr => [:ex5_ifar_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_ifar_reg, :mpw1_b]
  port :mpw2_b => [:ex5_ifar_reg, :mpw2_b]
  port :ex5_ifar_reg_scin => [:ex5_ifar_reg, :scin]
  port :ex5_ifar_d => [:ex5_ifar_reg, :din]
  port [:ex5_ifar_reg, :scout] => :ex5_ifar_reg_scout
  port [:ex5_ifar_reg, :dout] => :ex5_ifar_reg_dout

  instance :ex5_bh_update_reg, TriRlmlatchP
  port :vdd => [:ex5_bh_update_reg, :vd]
  port :gnd => [:ex5_bh_update_reg, :gd]
  port :clk => [:ex5_bh_update_reg, :clk]
  port :rst => [:ex5_bh_update_reg, :rst]
  port :ex5_val_d => [:ex5_bh_update_reg, :act]
  port :force_t => [:ex5_bh_update_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_bh_update_reg, :thold_b]
  port :d_mode => [:ex5_bh_update_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_bh_update_reg, :sg]
  port :delay_lclkr => [:ex5_bh_update_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_bh_update_reg, :mpw1_b]
  port :mpw2_b => [:ex5_bh_update_reg, :mpw2_b]
  port :ex5_bh_update_reg_scin => [:ex5_bh_update_reg, :scin]
  port :ex5_bh_update_d => [:ex5_bh_update_reg, :din]
  port [:ex5_bh_update_reg, :scout] => :ex5_bh_update_reg_scout
  port [:ex5_bh_update_reg, :dout] => :ex5_bh_update_q

  instance :ex5_gshare_reg, TriRlmregP15
  port :vdd => [:ex5_gshare_reg, :vd]
  port :gnd => [:ex5_gshare_reg, :gd]
  port :clk => [:ex5_gshare_reg, :clk]
  port :rst => [:ex5_gshare_reg, :rst]
  port :ex5_val_d => [:ex5_gshare_reg, :act]
  port :force_t => [:ex5_gshare_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_gshare_reg, :thold_b]
  port :d_mode => [:ex5_gshare_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_gshare_reg, :sg]
  port :delay_lclkr => [:ex5_gshare_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_gshare_reg, :mpw1_b]
  port :mpw2_b => [:ex5_gshare_reg, :mpw2_b]
  port :ex5_gshare_reg_scin => [:ex5_gshare_reg, :scin]
  port :ex5_gshare_d => [:ex5_gshare_reg, :din]
  port [:ex5_gshare_reg, :scout] => :ex5_gshare_reg_scout
  port [:ex5_gshare_reg, :dout] => :ex5_gshare_reg_dout

  instance :ex5_bh0_hist_reg, TriRlmregP13
  port :vdd => [:ex5_bh0_hist_reg, :vd]
  port :gnd => [:ex5_bh0_hist_reg, :gd]
  port :clk => [:ex5_bh0_hist_reg, :clk]
  port :rst => [:ex5_bh0_hist_reg, :rst]
  port :ex5_val_d => [:ex5_bh0_hist_reg, :act]
  port :force_t => [:ex5_bh0_hist_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_bh0_hist_reg, :thold_b]
  port :d_mode => [:ex5_bh0_hist_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_bh0_hist_reg, :sg]
  port :delay_lclkr => [:ex5_bh0_hist_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_bh0_hist_reg, :mpw1_b]
  port :mpw2_b => [:ex5_bh0_hist_reg, :mpw2_b]
  port :ex5_bh0_hist_reg_scin => [:ex5_bh0_hist_reg, :scin]
  port :ex5_bh0_hist_d => [:ex5_bh0_hist_reg, :din]
  port [:ex5_bh0_hist_reg, :scout] => :ex5_bh0_hist_reg_scout
  port [:ex5_bh0_hist_reg, :dout] => :ex5_bh0_hist_reg_dout

  instance :ex5_bh1_hist_reg, TriRlmregP13
  port :vdd => [:ex5_bh1_hist_reg, :vd]
  port :gnd => [:ex5_bh1_hist_reg, :gd]
  port :clk => [:ex5_bh1_hist_reg, :clk]
  port :rst => [:ex5_bh1_hist_reg, :rst]
  port :ex5_val_d => [:ex5_bh1_hist_reg, :act]
  port :force_t => [:ex5_bh1_hist_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_bh1_hist_reg, :thold_b]
  port :d_mode => [:ex5_bh1_hist_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_bh1_hist_reg, :sg]
  port :delay_lclkr => [:ex5_bh1_hist_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_bh1_hist_reg, :mpw1_b]
  port :mpw2_b => [:ex5_bh1_hist_reg, :mpw2_b]
  port :ex5_bh1_hist_reg_scin => [:ex5_bh1_hist_reg, :scin]
  port :ex5_bh1_hist_d => [:ex5_bh1_hist_reg, :din]
  port [:ex5_bh1_hist_reg, :scout] => :ex5_bh1_hist_reg_scout
  port [:ex5_bh1_hist_reg, :dout] => :ex5_bh1_hist_reg_dout

  instance :ex5_bh2_hist_reg, TriRlmregP13
  port :vdd => [:ex5_bh2_hist_reg, :vd]
  port :gnd => [:ex5_bh2_hist_reg, :gd]
  port :clk => [:ex5_bh2_hist_reg, :clk]
  port :rst => [:ex5_bh2_hist_reg, :rst]
  port :ex5_val_d => [:ex5_bh2_hist_reg, :act]
  port :force_t => [:ex5_bh2_hist_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_bh2_hist_reg, :thold_b]
  port :d_mode => [:ex5_bh2_hist_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_bh2_hist_reg, :sg]
  port :delay_lclkr => [:ex5_bh2_hist_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_bh2_hist_reg, :mpw1_b]
  port :mpw2_b => [:ex5_bh2_hist_reg, :mpw2_b]
  port :ex5_bh2_hist_reg_scin => [:ex5_bh2_hist_reg, :scin]
  port :ex5_bh2_hist_d => [:ex5_bh2_hist_reg, :din]
  port [:ex5_bh2_hist_reg, :scout] => :ex5_bh2_hist_reg_scout
  port [:ex5_bh2_hist_reg, :dout] => :ex5_bh2_hist_reg_dout

  instance :ex5_br_pred_reg, TriRlmlatchP
  port :vdd => [:ex5_br_pred_reg, :vd]
  port :gnd => [:ex5_br_pred_reg, :gd]
  port :clk => [:ex5_br_pred_reg, :clk]
  port :rst => [:ex5_br_pred_reg, :rst]
  port :ex5_val_d => [:ex5_br_pred_reg, :act]
  port :force_t => [:ex5_br_pred_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_br_pred_reg, :thold_b]
  port :d_mode => [:ex5_br_pred_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_br_pred_reg, :sg]
  port :delay_lclkr => [:ex5_br_pred_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_br_pred_reg, :mpw1_b]
  port :mpw2_b => [:ex5_br_pred_reg, :mpw2_b]
  port :ex5_br_pred_reg_scin => [:ex5_br_pred_reg, :scin]
  port :ex5_br_pred_d => [:ex5_br_pred_reg, :din]
  port [:ex5_br_pred_reg, :scout] => :ex5_br_pred_reg_scout
  port [:ex5_br_pred_reg, :dout] => :ex5_br_pred_q

  instance :ex5_br_taken_reg, TriRlmlatchP
  port :vdd => [:ex5_br_taken_reg, :vd]
  port :gnd => [:ex5_br_taken_reg, :gd]
  port :clk => [:ex5_br_taken_reg, :clk]
  port :rst => [:ex5_br_taken_reg, :rst]
  port :ex5_val_d => [:ex5_br_taken_reg, :act]
  port :force_t => [:ex5_br_taken_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_br_taken_reg, :thold_b]
  port :d_mode => [:ex5_br_taken_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_br_taken_reg, :sg]
  port :delay_lclkr => [:ex5_br_taken_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_br_taken_reg, :mpw1_b]
  port :mpw2_b => [:ex5_br_taken_reg, :mpw2_b]
  port :ex5_br_taken_reg_scin => [:ex5_br_taken_reg, :scin]
  port :ex5_br_taken_d => [:ex5_br_taken_reg, :din]
  port [:ex5_br_taken_reg, :scout] => :ex5_br_taken_reg_scout
  port [:ex5_br_taken_reg, :dout] => :ex5_br_taken_q

  instance :ex5_bcctr_reg, TriRlmlatchP
  port :vdd => [:ex5_bcctr_reg, :vd]
  port :gnd => [:ex5_bcctr_reg, :gd]
  port :clk => [:ex5_bcctr_reg, :clk]
  port :rst => [:ex5_bcctr_reg, :rst]
  port :ex5_val_d => [:ex5_bcctr_reg, :act]
  port :force_t => [:ex5_bcctr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_bcctr_reg, :thold_b]
  port :d_mode => [:ex5_bcctr_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_bcctr_reg, :sg]
  port :delay_lclkr => [:ex5_bcctr_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_bcctr_reg, :mpw1_b]
  port :mpw2_b => [:ex5_bcctr_reg, :mpw2_b]
  port :ex5_bcctr_reg_scin => [:ex5_bcctr_reg, :scin]
  port :ex5_bcctr_d => [:ex5_bcctr_reg, :din]
  port [:ex5_bcctr_reg, :scout] => :ex5_bcctr_reg_scout
  port [:ex5_bcctr_reg, :dout] => :ex5_bcctr_q

  instance :ex5_bclr_reg, TriRlmlatchP
  port :vdd => [:ex5_bclr_reg, :vd]
  port :gnd => [:ex5_bclr_reg, :gd]
  port :clk => [:ex5_bclr_reg, :clk]
  port :rst => [:ex5_bclr_reg, :rst]
  port :ex5_val_d => [:ex5_bclr_reg, :act]
  port :force_t => [:ex5_bclr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_bclr_reg, :thold_b]
  port :d_mode => [:ex5_bclr_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_bclr_reg, :sg]
  port :delay_lclkr => [:ex5_bclr_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_bclr_reg, :mpw1_b]
  port :mpw2_b => [:ex5_bclr_reg, :mpw2_b]
  port :ex5_bclr_reg_scin => [:ex5_bclr_reg, :scin]
  port :ex5_bclr_d => [:ex5_bclr_reg, :din]
  port [:ex5_bclr_reg, :scout] => :ex5_bclr_reg_scout
  port [:ex5_bclr_reg, :dout] => :ex5_bclr_q

  instance :ex5_getNIA_reg, TriRlmlatchP
  port :vdd => [:ex5_getNIA_reg, :vd]
  port :gnd => [:ex5_getNIA_reg, :gd]
  port :clk => [:ex5_getNIA_reg, :clk]
  port :rst => [:ex5_getNIA_reg, :rst]
  port :ex5_val_d => [:ex5_getNIA_reg, :act]
  port :force_t => [:ex5_getNIA_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_getNIA_reg, :thold_b]
  port :d_mode => [:ex5_getNIA_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_getNIA_reg, :sg]
  port :delay_lclkr => [:ex5_getNIA_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_getNIA_reg, :mpw1_b]
  port :mpw2_b => [:ex5_getNIA_reg, :mpw2_b]
  port :ex5_getNIA_reg_scin => [:ex5_getNIA_reg, :scin]
  port :ex5_getNIA_d => [:ex5_getNIA_reg, :din]
  port [:ex5_getNIA_reg, :scout] => :ex5_getNIA_reg_scout
  port [:ex5_getNIA_reg, :dout] => :ex5_getNIA_q

  instance :ex5_lk_reg, TriRlmlatchP
  port :vdd => [:ex5_lk_reg, :vd]
  port :gnd => [:ex5_lk_reg, :gd]
  port :clk => [:ex5_lk_reg, :clk]
  port :rst => [:ex5_lk_reg, :rst]
  port :ex5_val_d => [:ex5_lk_reg, :act]
  port :force_t => [:ex5_lk_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_lk_reg, :thold_b]
  port :d_mode => [:ex5_lk_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_lk_reg, :sg]
  port :delay_lclkr => [:ex5_lk_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_lk_reg, :mpw1_b]
  port :mpw2_b => [:ex5_lk_reg, :mpw2_b]
  port :ex5_lk_reg_scin => [:ex5_lk_reg, :scin]
  port :ex5_lk_d => [:ex5_lk_reg, :din]
  port [:ex5_lk_reg, :scout] => :ex5_lk_reg_scout
  port [:ex5_lk_reg, :dout] => :ex5_lk_q

  instance :ex5_bh_reg, TriRlmregP13
  port :vdd => [:ex5_bh_reg, :vd]
  port :gnd => [:ex5_bh_reg, :gd]
  port :clk => [:ex5_bh_reg, :clk]
  port :rst => [:ex5_bh_reg, :rst]
  port :ex5_val_d => [:ex5_bh_reg, :act]
  port :force_t => [:ex5_bh_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_bh_reg, :thold_b]
  port :d_mode => [:ex5_bh_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_bh_reg, :sg]
  port :delay_lclkr => [:ex5_bh_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_bh_reg, :mpw1_b]
  port :mpw2_b => [:ex5_bh_reg, :mpw2_b]
  port :ex5_bh_reg_scin => [:ex5_bh_reg, :scin]
  port :ex5_bh_d => [:ex5_bh_reg, :din]
  port [:ex5_bh_reg, :scout] => :ex5_bh_reg_scout
  port [:ex5_bh_reg, :dout] => :ex5_bh_reg_dout

  instance :ex5_bta_reg, TriRlmregP30
  port :vdd => [:ex5_bta_reg, :vd]
  port :gnd => [:ex5_bta_reg, :gd]
  port :clk => [:ex5_bta_reg, :clk]
  port :rst => [:ex5_bta_reg, :rst]
  port :ex5_val_d => [:ex5_bta_reg, :act]
  port :force_t => [:ex5_bta_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_bta_reg, :thold_b]
  port :d_mode => [:ex5_bta_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_bta_reg, :sg]
  port :delay_lclkr => [:ex5_bta_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_bta_reg, :mpw1_b]
  port :mpw2_b => [:ex5_bta_reg, :mpw2_b]
  port :ex5_bta_reg_scin => [:ex5_bta_reg, :scin]
  port :ex5_bta_d => [:ex5_bta_reg, :din]
  port [:ex5_bta_reg, :scout] => :ex5_bta_reg_scout
  port [:ex5_bta_reg, :dout] => :ex5_bta_reg_dout

  instance :ex5_ls_ptr_reg, TriRlmregP16
  port :vdd => [:ex5_ls_ptr_reg, :vd]
  port :gnd => [:ex5_ls_ptr_reg, :gd]
  port :clk => [:ex5_ls_ptr_reg, :clk]
  port :rst => [:ex5_ls_ptr_reg, :rst]
  port :ex5_val_d => [:ex5_ls_ptr_reg, :act]
  port :force_t => [:ex5_ls_ptr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_ls_ptr_reg, :thold_b]
  port :d_mode => [:ex5_ls_ptr_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_ls_ptr_reg, :sg]
  port :delay_lclkr => [:ex5_ls_ptr_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_ls_ptr_reg, :mpw1_b]
  port :mpw2_b => [:ex5_ls_ptr_reg, :mpw2_b]
  port :ex5_ls_ptr_reg_scin => [:ex5_ls_ptr_reg, :scin]
  port :ex5_ls_ptr_d => [:ex5_ls_ptr_reg, :din]
  port [:ex5_ls_ptr_reg, :scout] => :ex5_ls_ptr_reg_scout
  port [:ex5_ls_ptr_reg, :dout] => :ex5_ls_ptr_reg_dout

  instance :ex5_btb_hist_reg, TriRlmregP13
  port :vdd => [:ex5_btb_hist_reg, :vd]
  port :gnd => [:ex5_btb_hist_reg, :gd]
  port :clk => [:ex5_btb_hist_reg, :clk]
  port :rst => [:ex5_btb_hist_reg, :rst]
  port :ex5_val_d => [:ex5_btb_hist_reg, :act]
  port :force_t => [:ex5_btb_hist_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_btb_hist_reg, :thold_b]
  port :d_mode => [:ex5_btb_hist_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_btb_hist_reg, :sg]
  port :delay_lclkr => [:ex5_btb_hist_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_btb_hist_reg, :mpw1_b]
  port :mpw2_b => [:ex5_btb_hist_reg, :mpw2_b]
  port :ex5_btb_hist_reg_scin => [:ex5_btb_hist_reg, :scin]
  port :ex5_btb_hist_d => [:ex5_btb_hist_reg, :din]
  port [:ex5_btb_hist_reg, :scout] => :ex5_btb_hist_reg_scout
  port [:ex5_btb_hist_reg, :dout] => :ex5_btb_hist_reg_dout

  instance :ex5_btb_entry_reg, TriRlmlatchP
  port :vdd => [:ex5_btb_entry_reg, :vd]
  port :gnd => [:ex5_btb_entry_reg, :gd]
  port :clk => [:ex5_btb_entry_reg, :clk]
  port :rst => [:ex5_btb_entry_reg, :rst]
  port :tiup => [:ex5_btb_entry_reg, :act]
  port :force_t => [:ex5_btb_entry_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_btb_entry_reg, :thold_b]
  port :d_mode => [:ex5_btb_entry_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_btb_entry_reg, :sg]
  port :delay_lclkr => [:ex5_btb_entry_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_btb_entry_reg, :mpw1_b]
  port :mpw2_b => [:ex5_btb_entry_reg, :mpw2_b]
  port :ex5_btb_entry_reg_scin => [:ex5_btb_entry_reg, :scin]
  port :ex5_btb_entry_d => [:ex5_btb_entry_reg, :din]
  port [:ex5_btb_entry_reg, :scout] => :ex5_btb_entry_reg_scout
  port [:ex5_btb_entry_reg, :dout] => :ex5_btb_entry_q

  instance :ex5_btb_repl_reg, TriRlmregP49
  port :vdd => [:ex5_btb_repl_reg, :vd]
  port :gnd => [:ex5_btb_repl_reg, :gd]
  port :clk => [:ex5_btb_repl_reg, :clk]
  port :rst => [:ex5_btb_repl_reg, :rst]
  port :ex5_val_q => [:ex5_btb_repl_reg, :act]
  port :force_t => [:ex5_btb_repl_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_btb_repl_reg, :thold_b]
  port :d_mode => [:ex5_btb_repl_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_btb_repl_reg, :sg]
  port :delay_lclkr => [:ex5_btb_repl_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_btb_repl_reg, :mpw1_b]
  port :mpw2_b => [:ex5_btb_repl_reg, :mpw2_b]
  port :ex5_btb_repl_reg_scin => [:ex5_btb_repl_reg, :scin]
  port :ex5_btb_repl_d => [:ex5_btb_repl_reg, :din]
  port [:ex5_btb_repl_reg, :scout] => :ex5_btb_repl_reg_scout
  port [:ex5_btb_repl_reg, :dout] => :ex5_btb_repl_reg_dout

  instance :ex5_ls_push_reg, TriRlmlatchP
  port :vdd => [:ex5_ls_push_reg, :vd]
  port :gnd => [:ex5_ls_push_reg, :gd]
  port :clk => [:ex5_ls_push_reg, :clk]
  port :rst => [:ex5_ls_push_reg, :rst]
  port :tiup => [:ex5_ls_push_reg, :act]
  port :force_t => [:ex5_ls_push_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_ls_push_reg, :thold_b]
  port :d_mode => [:ex5_ls_push_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_ls_push_reg, :sg]
  port :delay_lclkr => [:ex5_ls_push_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_ls_push_reg, :mpw1_b]
  port :mpw2_b => [:ex5_ls_push_reg, :mpw2_b]
  port :ex5_ls_push_reg_scin => [:ex5_ls_push_reg, :scin]
  port :ex5_ls_push_d => [:ex5_ls_push_reg, :din]
  port [:ex5_ls_push_reg, :scout] => :ex5_ls_push_reg_scout
  port [:ex5_ls_push_reg, :dout] => :ex5_ls_push_q

  instance :ex5_ls_pop_reg, TriRlmlatchP
  port :vdd => [:ex5_ls_pop_reg, :vd]
  port :gnd => [:ex5_ls_pop_reg, :gd]
  port :clk => [:ex5_ls_pop_reg, :clk]
  port :rst => [:ex5_ls_pop_reg, :rst]
  port :tiup => [:ex5_ls_pop_reg, :act]
  port :force_t => [:ex5_ls_pop_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_ls_pop_reg, :thold_b]
  port :d_mode => [:ex5_ls_pop_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_ls_pop_reg, :sg]
  port :delay_lclkr => [:ex5_ls_pop_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_ls_pop_reg, :mpw1_b]
  port :mpw2_b => [:ex5_ls_pop_reg, :mpw2_b]
  port :ex5_ls_pop_reg_scin => [:ex5_ls_pop_reg, :scin]
  port :ex5_ls_pop_d => [:ex5_ls_pop_reg, :din]
  port [:ex5_ls_pop_reg, :scout] => :ex5_ls_pop_reg_scout
  port [:ex5_ls_pop_reg, :dout] => :ex5_ls_pop_q

  instance :ex5_group_reg, TriRlmlatchP
  port :vdd => [:ex5_group_reg, :vd]
  port :gnd => [:ex5_group_reg, :gd]
  port :clk => [:ex5_group_reg, :clk]
  port :rst => [:ex5_group_reg, :rst]
  port :tiup => [:ex5_group_reg, :act]
  port :force_t => [:ex5_group_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_group_reg, :thold_b]
  port :d_mode => [:ex5_group_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_group_reg, :sg]
  port :delay_lclkr => [:ex5_group_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_group_reg, :mpw1_b]
  port :mpw2_b => [:ex5_group_reg, :mpw2_b]
  port :ex5_group_reg_scin => [:ex5_group_reg, :scin]
  port :ex5_group_d => [:ex5_group_reg, :din]
  port [:ex5_group_reg, :scout] => :ex5_group_reg_scout
  port [:ex5_group_reg, :dout] => :ex5_group_q

  instance :ex5_flush_reg, TriRlmlatchP
  port :vdd => [:ex5_flush_reg, :vd]
  port :gnd => [:ex5_flush_reg, :gd]
  port :clk => [:ex5_flush_reg, :clk]
  port :rst => [:ex5_flush_reg, :rst]
  port :tiup => [:ex5_flush_reg, :act]
  port :force_t => [:ex5_flush_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex5_flush_reg, :thold_b]
  port :d_mode => [:ex5_flush_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex5_flush_reg, :sg]
  port :delay_lclkr => [:ex5_flush_reg, :delay_lclkr]
  port :mpw1_b => [:ex5_flush_reg, :mpw1_b]
  port :mpw2_b => [:ex5_flush_reg, :mpw2_b]
  port :ex5_flush_reg_scin => [:ex5_flush_reg, :scin]
  port :ex5_flush_d => [:ex5_flush_reg, :din]
  port [:ex5_flush_reg, :scout] => :ex5_flush_reg_scout
  port [:ex5_flush_reg, :dout] => :ex5_flush_q

  instance :ex6_ls_t0_ptr_reg, TriRlmregP119
  port :vdd => [:ex6_ls_t0_ptr_reg, :vd]
  port :gnd => [:ex6_ls_t0_ptr_reg, :gd]
  port :clk => [:ex6_ls_t0_ptr_reg, :clk]
  port :rst => [:ex6_ls_t0_ptr_reg, :rst]
  port :ex6_ls_ptr_act => [:ex6_ls_t0_ptr_reg, :act]
  port :force_t => [:ex6_ls_t0_ptr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ex6_ls_t0_ptr_reg, :thold_b]
  port :d_mode => [:ex6_ls_t0_ptr_reg, :d_mode]
  port :pc_iu_sg_0 => [:ex6_ls_t0_ptr_reg, :sg]
  port :delay_lclkr => [:ex6_ls_t0_ptr_reg, :delay_lclkr]
  port :mpw1_b => [:ex6_ls_t0_ptr_reg, :mpw1_b]
  port :mpw2_b => [:ex6_ls_t0_ptr_reg, :mpw2_b]
  port :ex6_ls_t0_ptr_reg_scin => [:ex6_ls_t0_ptr_reg, :scin]
  port :ex6_ls_t0_ptr_d => [:ex6_ls_t0_ptr_reg, :din]
  port [:ex6_ls_t0_ptr_reg, :scout] => :ex6_ls_t0_ptr_reg_scout
  port [:ex6_ls_t0_ptr_reg, :dout] => :ex6_ls_t0_ptr_reg_dout

  instance :bp_config_reg, TriRlmregP31
  port :vdd => [:bp_config_reg, :vd]
  port :gnd => [:bp_config_reg, :gd]
  port :clk => [:bp_config_reg, :clk]
  port :rst => [:bp_config_reg, :rst]
  port :tiup => [:bp_config_reg, :act]
  port :force_t => [:bp_config_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:bp_config_reg, :thold_b]
  port :d_mode => [:bp_config_reg, :d_mode]
  port :pc_iu_sg_0 => [:bp_config_reg, :sg]
  port :delay_lclkr => [:bp_config_reg, :delay_lclkr]
  port :mpw1_b => [:bp_config_reg, :mpw1_b]
  port :mpw2_b => [:bp_config_reg, :mpw2_b]
  port :bp_config_reg_scin => [:bp_config_reg, :scin]
  port :bp_config_d => [:bp_config_reg, :din]
  port [:bp_config_reg, :scout] => :bp_config_reg_scout
  port [:bp_config_reg, :dout] => :bp_config_reg_dout

  instance :br_iu_gshare_reg, TriRlmregP120
  port :vdd => [:br_iu_gshare_reg, :vd]
  port :gnd => [:br_iu_gshare_reg, :gd]
  port :clk => [:br_iu_gshare_reg, :clk]
  port :rst => [:br_iu_gshare_reg, :rst]
  port :tiup => [:br_iu_gshare_reg, :act]
  port :force_t => [:br_iu_gshare_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:br_iu_gshare_reg, :thold_b]
  port :d_mode => [:br_iu_gshare_reg, :d_mode]
  port :pc_iu_sg_0 => [:br_iu_gshare_reg, :sg]
  port :delay_lclkr => [:br_iu_gshare_reg, :delay_lclkr]
  port :mpw1_b => [:br_iu_gshare_reg, :mpw1_b]
  port :mpw2_b => [:br_iu_gshare_reg, :mpw2_b]
  port :br_iu_gshare_reg_scin => [:br_iu_gshare_reg, :scin]
  port :br_iu_gshare_d => [:br_iu_gshare_reg, :din]
  port [:br_iu_gshare_reg, :scout] => :br_iu_gshare_reg_scout
  port [:br_iu_gshare_reg, :dout] => :br_iu_gshare_reg_dout

  instance :br_iu_ls_ptr_reg, TriRlmregP16
  port :vdd => [:br_iu_ls_ptr_reg, :vd]
  port :gnd => [:br_iu_ls_ptr_reg, :gd]
  port :clk => [:br_iu_ls_ptr_reg, :clk]
  port :rst => [:br_iu_ls_ptr_reg, :rst]
  port :tiup => [:br_iu_ls_ptr_reg, :act]
  port :force_t => [:br_iu_ls_ptr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:br_iu_ls_ptr_reg, :thold_b]
  port :d_mode => [:br_iu_ls_ptr_reg, :d_mode]
  port :pc_iu_sg_0 => [:br_iu_ls_ptr_reg, :sg]
  port :delay_lclkr => [:br_iu_ls_ptr_reg, :delay_lclkr]
  port :mpw1_b => [:br_iu_ls_ptr_reg, :mpw1_b]
  port :mpw2_b => [:br_iu_ls_ptr_reg, :mpw2_b]
  port :br_iu_ls_ptr_reg_scin => [:br_iu_ls_ptr_reg, :scin]
  port :br_iu_ls_ptr_d => [:br_iu_ls_ptr_reg, :din]
  port [:br_iu_ls_ptr_reg, :scout] => :br_iu_ls_ptr_reg_scout
  port [:br_iu_ls_ptr_reg, :dout] => :br_iu_ls_ptr_reg_dout

  instance :br_iu_ls_data_reg, TriRlmregP30
  port :vdd => [:br_iu_ls_data_reg, :vd]
  port :gnd => [:br_iu_ls_data_reg, :gd]
  port :clk => [:br_iu_ls_data_reg, :clk]
  port :rst => [:br_iu_ls_data_reg, :rst]
  port :tiup => [:br_iu_ls_data_reg, :act]
  port :force_t => [:br_iu_ls_data_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:br_iu_ls_data_reg, :thold_b]
  port :d_mode => [:br_iu_ls_data_reg, :d_mode]
  port :pc_iu_sg_0 => [:br_iu_ls_data_reg, :sg]
  port :delay_lclkr => [:br_iu_ls_data_reg, :delay_lclkr]
  port :mpw1_b => [:br_iu_ls_data_reg, :mpw1_b]
  port :mpw2_b => [:br_iu_ls_data_reg, :mpw2_b]
  port :br_iu_ls_data_reg_scin => [:br_iu_ls_data_reg, :scin]
  port :br_iu_ls_data_d => [:br_iu_ls_data_reg, :din]
  port [:br_iu_ls_data_reg, :scout] => :br_iu_ls_data_reg_scout
  port [:br_iu_ls_data_reg, :dout] => :br_iu_ls_data_reg_dout

  instance :br_iu_ls_update_reg, TriRlmlatchP
  port :vdd => [:br_iu_ls_update_reg, :vd]
  port :gnd => [:br_iu_ls_update_reg, :gd]
  port :clk => [:br_iu_ls_update_reg, :clk]
  port :rst => [:br_iu_ls_update_reg, :rst]
  port :tiup => [:br_iu_ls_update_reg, :act]
  port :force_t => [:br_iu_ls_update_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:br_iu_ls_update_reg, :thold_b]
  port :d_mode => [:br_iu_ls_update_reg, :d_mode]
  port :pc_iu_sg_0 => [:br_iu_ls_update_reg, :sg]
  port :delay_lclkr => [:br_iu_ls_update_reg, :delay_lclkr]
  port :mpw1_b => [:br_iu_ls_update_reg, :mpw1_b]
  port :mpw2_b => [:br_iu_ls_update_reg, :mpw2_b]
  port :br_iu_ls_update_reg_scin => [:br_iu_ls_update_reg, :scin]
  port :br_iu_ls_update_d => [:br_iu_ls_update_reg, :din]
  port [:br_iu_ls_update_reg, :scout] => :br_iu_ls_update_reg_scout
  port [:br_iu_ls_update_reg, :dout] => :br_iu_ls_update_q

  instance :br_iu_redirect_reg, TriRlmlatchP
  port :vdd => [:br_iu_redirect_reg, :vd]
  port :gnd => [:br_iu_redirect_reg, :gd]
  port :clk => [:br_iu_redirect_reg, :clk]
  port :rst => [:br_iu_redirect_reg, :rst]
  port :tiup => [:br_iu_redirect_reg, :act]
  port :force_t => [:br_iu_redirect_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:br_iu_redirect_reg, :thold_b]
  port :d_mode => [:br_iu_redirect_reg, :d_mode]
  port :pc_iu_sg_0 => [:br_iu_redirect_reg, :sg]
  port :delay_lclkr => [:br_iu_redirect_reg, :delay_lclkr]
  port :mpw1_b => [:br_iu_redirect_reg, :mpw1_b]
  port :mpw2_b => [:br_iu_redirect_reg, :mpw2_b]
  port :br_iu_redirect_reg_scin => [:br_iu_redirect_reg, :scin]
  port :br_iu_redirect => [:br_iu_redirect_reg, :din]
  port [:br_iu_redirect_reg, :scout] => :br_iu_redirect_reg_scout
  port [:br_iu_redirect_reg, :dout] => :br_iu_redirect_q

  instance :cp_flush_reg, TriRlmlatchP
  port :vdd => [:cp_flush_reg, :vd]
  port :gnd => [:cp_flush_reg, :gd]
  port :clk => [:cp_flush_reg, :clk]
  port :rst => [:cp_flush_reg, :rst]
  port :tiup => [:cp_flush_reg, :act]
  port :force_t => [:cp_flush_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_flush_reg, :thold_b]
  port :d_mode => [:cp_flush_reg, :d_mode]
  port :pc_iu_sg_0 => [:cp_flush_reg, :sg]
  port :delay_lclkr => [:cp_flush_reg, :delay_lclkr]
  port :mpw1_b => [:cp_flush_reg, :mpw1_b]
  port :mpw2_b => [:cp_flush_reg, :mpw2_b]
  port :cp_flush_reg_scin => [:cp_flush_reg, :scin]
  port :cp_flush => [:cp_flush_reg, :din]
  port [:cp_flush_reg, :scout] => :cp_flush_reg_scout
  port [:cp_flush_reg, :dout] => :cp_flush_q

  instance :iu_flush_reg, TriRlmlatchP
  port :vdd => [:iu_flush_reg, :vd]
  port :gnd => [:iu_flush_reg, :gd]
  port :clk => [:iu_flush_reg, :clk]
  port :rst => [:iu_flush_reg, :rst]
  port :tiup => [:iu_flush_reg, :act]
  port :force_t => [:iu_flush_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu_flush_reg, :thold_b]
  port :d_mode => [:iu_flush_reg, :d_mode]
  port :pc_iu_sg_0 => [:iu_flush_reg, :sg]
  port :delay_lclkr => [:iu_flush_reg, :delay_lclkr]
  port :mpw1_b => [:iu_flush_reg, :mpw1_b]
  port :mpw2_b => [:iu_flush_reg, :mpw2_b]
  port :iu_flush_reg_scin => [:iu_flush_reg, :scin]
  port :iu_flush => [:iu_flush_reg, :din]
  port [:iu_flush_reg, :scout] => :iu_flush_reg_scout
  port [:iu_flush_reg, :dout] => :iu_flush_q

  instance :bcache_data0_reg, TriRlmregP47
  port :vdd => [:bcache_data0_reg, :vd]
  port :gnd => [:bcache_data0_reg, :gd]
  port :clk => [:bcache_data0_reg, :clk]
  port :rst => [:bcache_data0_reg, :rst]
  port :bcache_data0_reg_act => [:bcache_data0_reg, :act]
  port :force_t => [:bcache_data0_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:bcache_data0_reg, :thold_b]
  port :d_mode => [:bcache_data0_reg, :d_mode]
  port :pc_iu_sg_0 => [:bcache_data0_reg, :sg]
  port :delay_lclkr => [:bcache_data0_reg, :delay_lclkr]
  port :mpw1_b => [:bcache_data0_reg, :mpw1_b]
  port :mpw2_b => [:bcache_data0_reg, :mpw2_b]
  port :bcache_data0_reg_scin => [:bcache_data0_reg, :scin]
  port :bcache_data0_d => [:bcache_data0_reg, :din]
  port [:bcache_data0_reg, :scout] => :bcache_data0_reg_scout
  port [:bcache_data0_reg, :dout] => :bcache_data0_reg_dout

  instance :bcache_data1_reg, TriRlmregP47
  port :vdd => [:bcache_data1_reg, :vd]
  port :gnd => [:bcache_data1_reg, :gd]
  port :clk => [:bcache_data1_reg, :clk]
  port :rst => [:bcache_data1_reg, :rst]
  port :bcache_data1_reg_act => [:bcache_data1_reg, :act]
  port :force_t => [:bcache_data1_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:bcache_data1_reg, :thold_b]
  port :d_mode => [:bcache_data1_reg, :d_mode]
  port :pc_iu_sg_0 => [:bcache_data1_reg, :sg]
  port :delay_lclkr => [:bcache_data1_reg, :delay_lclkr]
  port :mpw1_b => [:bcache_data1_reg, :mpw1_b]
  port :mpw2_b => [:bcache_data1_reg, :mpw2_b]
  port :bcache_data1_reg_scin => [:bcache_data1_reg, :scin]
  port :bcache_data1_d => [:bcache_data1_reg, :din]
  port [:bcache_data1_reg, :scout] => :bcache_data1_reg_scout
  port [:bcache_data1_reg, :dout] => :bcache_data1_reg_dout

  instance :bcache_data2_reg, TriRlmregP47
  port :vdd => [:bcache_data2_reg, :vd]
  port :gnd => [:bcache_data2_reg, :gd]
  port :clk => [:bcache_data2_reg, :clk]
  port :rst => [:bcache_data2_reg, :rst]
  port :bcache_data2_reg_act => [:bcache_data2_reg, :act]
  port :force_t => [:bcache_data2_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:bcache_data2_reg, :thold_b]
  port :d_mode => [:bcache_data2_reg, :d_mode]
  port :pc_iu_sg_0 => [:bcache_data2_reg, :sg]
  port :delay_lclkr => [:bcache_data2_reg, :delay_lclkr]
  port :mpw1_b => [:bcache_data2_reg, :mpw1_b]
  port :mpw2_b => [:bcache_data2_reg, :mpw2_b]
  port :bcache_data2_reg_scin => [:bcache_data2_reg, :scin]
  port :bcache_data2_d => [:bcache_data2_reg, :din]
  port [:bcache_data2_reg, :scout] => :bcache_data2_reg_scout
  port [:bcache_data2_reg, :dout] => :bcache_data2_reg_dout

  instance :bcache_data3_reg, TriRlmregP47
  port :vdd => [:bcache_data3_reg, :vd]
  port :gnd => [:bcache_data3_reg, :gd]
  port :clk => [:bcache_data3_reg, :clk]
  port :rst => [:bcache_data3_reg, :rst]
  port :bcache_data3_reg_act => [:bcache_data3_reg, :act]
  port :force_t => [:bcache_data3_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:bcache_data3_reg, :thold_b]
  port :d_mode => [:bcache_data3_reg, :d_mode]
  port :pc_iu_sg_0 => [:bcache_data3_reg, :sg]
  port :delay_lclkr => [:bcache_data3_reg, :delay_lclkr]
  port :mpw1_b => [:bcache_data3_reg, :mpw1_b]
  port :mpw2_b => [:bcache_data3_reg, :mpw2_b]
  port :bcache_data3_reg_scin => [:bcache_data3_reg, :scin]
  port :bcache_data3_d => [:bcache_data3_reg, :din]
  port [:bcache_data3_reg, :scout] => :bcache_data3_reg_scout
  port [:bcache_data3_reg, :dout] => :bcache_data3_reg_dout

  instance :bcache_data4_reg, TriRlmregP47
  port :vdd => [:bcache_data4_reg, :vd]
  port :gnd => [:bcache_data4_reg, :gd]
  port :clk => [:bcache_data4_reg, :clk]
  port :rst => [:bcache_data4_reg, :rst]
  port :bcache_data4_reg_act => [:bcache_data4_reg, :act]
  port :force_t => [:bcache_data4_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:bcache_data4_reg, :thold_b]
  port :d_mode => [:bcache_data4_reg, :d_mode]
  port :pc_iu_sg_0 => [:bcache_data4_reg, :sg]
  port :delay_lclkr => [:bcache_data4_reg, :delay_lclkr]
  port :mpw1_b => [:bcache_data4_reg, :mpw1_b]
  port :mpw2_b => [:bcache_data4_reg, :mpw2_b]
  port :bcache_data4_reg_scin => [:bcache_data4_reg, :scin]
  port :bcache_data4_d => [:bcache_data4_reg, :din]
  port [:bcache_data4_reg, :scout] => :bcache_data4_reg_scout
  port [:bcache_data4_reg, :dout] => :bcache_data4_reg_dout

  instance :bcache_data5_reg, TriRlmregP47
  port :vdd => [:bcache_data5_reg, :vd]
  port :gnd => [:bcache_data5_reg, :gd]
  port :clk => [:bcache_data5_reg, :clk]
  port :rst => [:bcache_data5_reg, :rst]
  port :bcache_data5_reg_act => [:bcache_data5_reg, :act]
  port :force_t => [:bcache_data5_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:bcache_data5_reg, :thold_b]
  port :d_mode => [:bcache_data5_reg, :d_mode]
  port :pc_iu_sg_0 => [:bcache_data5_reg, :sg]
  port :delay_lclkr => [:bcache_data5_reg, :delay_lclkr]
  port :mpw1_b => [:bcache_data5_reg, :mpw1_b]
  port :mpw2_b => [:bcache_data5_reg, :mpw2_b]
  port :bcache_data5_reg_scin => [:bcache_data5_reg, :scin]
  port :bcache_data5_d => [:bcache_data5_reg, :din]
  port [:bcache_data5_reg, :scout] => :bcache_data5_reg_scout
  port [:bcache_data5_reg, :dout] => :bcache_data5_reg_dout

  instance :bcache_data6_reg, TriRlmregP47
  port :vdd => [:bcache_data6_reg, :vd]
  port :gnd => [:bcache_data6_reg, :gd]
  port :clk => [:bcache_data6_reg, :clk]
  port :rst => [:bcache_data6_reg, :rst]
  port :bcache_data6_reg_act => [:bcache_data6_reg, :act]
  port :force_t => [:bcache_data6_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:bcache_data6_reg, :thold_b]
  port :d_mode => [:bcache_data6_reg, :d_mode]
  port :pc_iu_sg_0 => [:bcache_data6_reg, :sg]
  port :delay_lclkr => [:bcache_data6_reg, :delay_lclkr]
  port :mpw1_b => [:bcache_data6_reg, :mpw1_b]
  port :mpw2_b => [:bcache_data6_reg, :mpw2_b]
  port :bcache_data6_reg_scin => [:bcache_data6_reg, :scin]
  port :bcache_data6_d => [:bcache_data6_reg, :din]
  port [:bcache_data6_reg, :scout] => :bcache_data6_reg_scout
  port [:bcache_data6_reg, :dout] => :bcache_data6_reg_dout

  instance :bcache_data7_reg, TriRlmregP47
  port :vdd => [:bcache_data7_reg, :vd]
  port :gnd => [:bcache_data7_reg, :gd]
  port :clk => [:bcache_data7_reg, :clk]
  port :rst => [:bcache_data7_reg, :rst]
  port :bcache_data7_reg_act => [:bcache_data7_reg, :act]
  port :force_t => [:bcache_data7_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:bcache_data7_reg, :thold_b]
  port :d_mode => [:bcache_data7_reg, :d_mode]
  port :pc_iu_sg_0 => [:bcache_data7_reg, :sg]
  port :delay_lclkr => [:bcache_data7_reg, :delay_lclkr]
  port :mpw1_b => [:bcache_data7_reg, :mpw1_b]
  port :mpw2_b => [:bcache_data7_reg, :mpw2_b]
  port :bcache_data7_reg_scin => [:bcache_data7_reg, :scin]
  port :bcache_data7_d => [:bcache_data7_reg, :din]
  port [:bcache_data7_reg, :scout] => :bcache_data7_reg_scout
  port [:bcache_data7_reg, :dout] => :bcache_data7_reg_dout

  instance :perv_2to1_reg, TriPlat33
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat33
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor, TriLcbor
  port :clkoff_b => [:perv_lcbor, :clkoff_b]
  port :pc_iu_func_sl_thold_0 => [:perv_lcbor, :thold]
  port :pc_iu_sg_0 => [:perv_lcbor, :sg]
  port :act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :pc_iu_func_sl_thold_0_b

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    bp_dy_en <= bp_config_q[6]
    bp_st_en <= bp_config_q[5]
    bp_bt_en <= bp_config_q[4]
    fuse_en <= (bp_config_q[3] & (~bp_config_q[0]))
    bp_gs_mode <= bp_config_q[2..1]
    ex5_flush_d <= (cp_flush_q & iu_flush_q)
    ex5_ifar_d <= cp_bp_ifar
    ex5_val_d <= (cp_bp_val & (~cp_flush_q))
    ex5_bh0_hist_d <= cp_bp_bh0_hist
    ex5_bh1_hist_d <= cp_bp_bh1_hist
    ex5_bh2_hist_d <= cp_bp_bh2_hist
    ex5_br_pred_d <= cp_bp_br_pred
    ex5_br_taken_d <= cp_bp_br_taken
    ex5_bh_update_d <= cp_bp_bh_update
    ex5_gshare_d <= cp_bp_gshare
    ex5_bcctr_d <= cp_bp_bcctr
    ex5_bclr_d <= cp_bp_bclr
    ex5_getNIA_d <= cp_bp_getNIA
    ex5_group_d <= cp_bp_group
    ex5_lk_d <= cp_bp_lk
    ex5_bh_d <= cp_bp_bh
    ex5_bta_d <= cp_bp_bta
    ex5_btb_hist_d <= cp_bp_btb_hist
    ex5_btb_entry_d <= cp_bp_btb_entry
    br_iu_gshare_d <= br_iu_gshare
    br_iu_ls_data_d <= br_iu_ls_data
    br_iu_ls_update_d <= br_iu_ls_update
    iu0_bh0_rd_act <= iu0_val
    iu0_bh1_rd_act <= iu0_val
    iu0_bh2_rd_act <= iu0_val
    iu0_val <= (ic_bp_iu0_val & (~iu1_flush))
    iu0_bh_ti0gs0_rd_addr <= (ic_bp_iu0_ifar ^ iu0_gshare0)
    iu0_bh_ti0gs1_rd_addr <= (ic_bp_iu0_ifar ^ iu0_gshare1)
    iu0_bh_ti0gs2_rd_addr <= (ic_bp_iu0_ifar[8..0] ^ iu0_gshare2)
    iu0_bh0_rd_addr <= iu0_bh_ti0gs0_rd_addr
    iu0_bh1_rd_addr <= iu0_bh_ti0gs1_rd_addr
    iu0_bh2_rd_addr <= iu0_bh_ti0gs2_rd_addr
    iu0_gshare0 <= gshare_q[15..6]
    iu0_gshare1 <= gshare_q[15..6]
    iu0_gshare2 <= case_expr(bp_gs_mode, {
      2 => cat(gshare_q[15..10], lit(0, width: 3)),
      1 => cat(gshare_q[15..14], lit(0, width: 7))
    }, default: lit(0, width: 9), width: 9)
    iu1_gshare_d <= gshare_q[15..6]
    iu2_gshare_d <= iu1_gshare_q
    ex5_bh0_wr_act <= (ex5_bh0_wr_en.replicate(4) & ex5_bh_wr_act)
    ex5_bh1_wr_act <= (ex5_bh1_wr_en.replicate(4) & ex5_bh_wr_act)
    ex5_bh2_wr_act <= (ex5_bh2_wr_en.replicate(4) & ex5_bh_wr_act)
    ex5_bh_ti0gs0_wr_addr <= (ex5_ifar_q[11..2] ^ ex5_gshare0)
    ex5_bh_ti0gs1_wr_addr <= (ex5_ifar_q[11..2] ^ ex5_gshare1)
    ex5_bh_ti0gs2_wr_addr <= (ex5_ifar_q[10..2] ^ ex5_gshare2)
    ex5_bh0_wr_addr <= ex5_bh_ti0gs0_wr_addr
    ex5_bh1_wr_addr <= ex5_bh_ti0gs1_wr_addr
    ex5_bh2_wr_addr <= ex5_bh_ti0gs2_wr_addr
    ex5_gshare0 <= ex5_gshare_q
    ex5_gshare1 <= ex5_gshare_q
    ex5_gshare2 <= case_expr(bp_gs_mode, {
      2 => cat(ex5_gshare_q[9..4], lit(0, width: 3)),
      1 => cat(ex5_gshare_q[9..8], lit(0, width: 7))
    }, default: lit(0, width: 9), width: 9)
    ex5_bh0_dec <= (((ex5_br_taken_q == lit(0, width: 1)) & (ex5_bh0_hist != lit(0, width: 2))) & (ex5_bh2_hist_q[1] == lit(0, width: 1)))
    ex5_bh1_dec <= (((ex5_br_taken_q == lit(0, width: 1)) & (ex5_bh1_hist != lit(0, width: 2))) & (ex5_bh2_hist_q[1] == lit(1, width: 1)))
    ex5_bh2_dec <= ((ex5_br_taken_q == lit(0, width: 1)) & (ex5_bh2_hist_q[1] != lit(0, width: 1)))
    ex5_bh0_inc <= (((ex5_br_taken_q == lit(1, width: 1)) & (ex5_bh0_hist != lit(3, width: 2))) & (ex5_bh2_hist_q[1] == lit(0, width: 1)))
    ex5_bh1_inc <= (((ex5_br_taken_q == lit(1, width: 1)) & (ex5_bh1_hist != lit(3, width: 2))) & (ex5_bh2_hist_q[1] == lit(1, width: 1)))
    ex5_bh2_inc <= ((ex5_br_taken_q == lit(1, width: 1)) & (ex5_bh2_hist_q[1] != lit(1, width: 1)))
    bcache_bh0_wr_data <= mux((ex5_bh0_inc == lit(1, width: 1)), (ex5_bh0_hist + lit(1, width: 2)).resize(2), mux((ex5_bh0_dec == lit(1, width: 1)), (ex5_bh0_hist - lit(1, width: 2)), ex5_bh0_hist))
    bcache_bh1_wr_data <= mux((ex5_bh1_inc == lit(1, width: 1)), (ex5_bh1_hist + lit(1, width: 2)).resize(2), mux((ex5_bh1_dec == lit(1, width: 1)), (ex5_bh1_hist - lit(1, width: 2)), ex5_bh1_hist))
    ex5_bh2_wr_data <= ex5_br_taken_q
    ex5_bh0_wr_en <= (((ex5_val_q == lit(1, width: 1)) & (ex5_bh_update_q == lit(1, width: 1))) & (ex5_bh2_hist_q[1] == lit(0, width: 1)))
    ex5_bh1_wr_en <= (((ex5_val_q == lit(1, width: 1)) & (ex5_bh_update_q == lit(1, width: 1))) & (ex5_bh2_hist_q[1] == lit(1, width: 1)))
    ex5_bh2_wr_en <= ((ex5_val_q == lit(1, width: 1)) & (ex5_bh_update_q == lit(1, width: 1)))
    ex5_bh0_hist <= mux(reduce_or(bcache_hit), bcache_bh0_hist, ex5_bh0_hist_q)
    ex5_bh1_hist <= mux(reduce_or(bcache_hit), bcache_bh1_hist, ex5_bh1_hist_q)
    ex5_bh0_wr_data <= bcache_bh0_wr_data
    ex5_bh1_wr_data <= bcache_bh1_wr_data
    bcache_wr_addr <= cat(ex5_bh_ti0gs0_wr_addr, ex5_ifar_q[1..0])
    bcache_data_new <= cat(bcache_wr_addr, bcache_bh0_wr_data, bcache_bh1_wr_data)
    bcache_data0_d <= mux(bcache_shift_7_7, bcache_data1_q, bcache_data0_q)
    bcache_data1_d <= mux(bcache_shift_6_6, bcache_data2_q, bcache_data1_q)
    bcache_data2_d <= mux(bcache_shift_5_5, bcache_data3_q, bcache_data2_q)
    bcache_data3_d <= mux(bcache_shift_4_4, bcache_data4_q, bcache_data3_q)
    bcache_data4_d <= mux(bcache_shift_3_3, bcache_data5_q, bcache_data4_q)
    bcache_data5_d <= mux(bcache_shift_2_2, bcache_data6_q, bcache_data5_q)
    bcache_data6_d <= mux(bcache_shift_1_1, bcache_data7_q, bcache_data6_q)
    bcache_data7_d <= mux(bcache_shift_0_0, bcache_data_new, bcache_data7_q)
    _bcache_bh0_hist_1 = mux(bcache_hit_1_1, bcache_data6_q[3..2], mux(bcache_hit_0_0, bcache_data7_q[3..2], lit(0, width: 2)))
    _bcache_bh0_hist_2 = mux(bcache_hit_3_3, bcache_data4_q[3..2], mux(bcache_hit_2_2, bcache_data5_q[3..2], _bcache_bh0_hist_1))
    _bcache_bh0_hist_3 = mux(bcache_hit_5_5, bcache_data2_q[3..2], mux(bcache_hit_4_4, bcache_data3_q[3..2], _bcache_bh0_hist_2))
    bcache_bh0_hist <= mux(bcache_hit_7_7, bcache_data0_q[3..2], mux(bcache_hit_6_6, bcache_data1_q[3..2], _bcache_bh0_hist_3))
    _bcache_bh1_hist_4 = mux(bcache_hit_1_1, bcache_data6_q[1..0], mux(bcache_hit_0_0, bcache_data7_q[1..0], lit(0, width: 2)))
    _bcache_bh1_hist_5 = mux(bcache_hit_3_3, bcache_data4_q[1..0], mux(bcache_hit_2_2, bcache_data5_q[1..0], _bcache_bh1_hist_4))
    _bcache_bh1_hist_6 = mux(bcache_hit_5_5, bcache_data2_q[1..0], mux(bcache_hit_4_4, bcache_data3_q[1..0], _bcache_bh1_hist_5))
    bcache_bh1_hist <= mux(bcache_hit_7_7, bcache_data0_q[1..0], mux(bcache_hit_6_6, bcache_data1_q[1..0], _bcache_bh1_hist_6))
    _gshare_shift0_d_7 = mux((br_iu_redirect_q & (br_iu_gshare_q[1..0] == lit(3, width: 2))), lit(2, width: 5), mux(iu3_val_q[3], lit(16, width: 5), gshare_shift0_q))
    _gshare_shift0_d_8 = mux((br_iu_redirect_q & (br_iu_gshare_q[1..0] == lit(2, width: 2))), lit(4, width: 5), _gshare_shift0_d_7)
    _gshare_shift0_d_9 = mux((br_iu_redirect_q & (br_iu_gshare_q[1..0] == lit(1, width: 2))), lit(8, width: 5), _gshare_shift0_d_8)
    _gshare_shift0_d_10 = mux((br_iu_redirect_q & (br_iu_gshare_q[1..0] == lit(0, width: 2))), lit(16, width: 5), _gshare_shift0_d_9)
    _gshare_shift0_d_11 = mux((ex5_repair & (cp_gs_count_d == lit(2, width: 2))), lit(4, width: 5), mux((ex5_repair & (cp_gs_count_d == lit(3, width: 2))), lit(2, width: 5), _gshare_shift0_d_10))
    gshare_shift0_d <= mux((ex5_repair & (cp_gs_count_d == lit(0, width: 2))), lit(16, width: 5), mux((ex5_repair & (cp_gs_count_d == lit(1, width: 2))), lit(8, width: 5), _gshare_shift0_d_11))
    gshare_shift1 <= mux(((iu3_val_q[3] & iu3_0_instr_q[27]) == lit(1, width: 1)), cat(lit(0, width: 1), gshare_shift0_q[4..1]), gshare_shift0_q)
    gshare_shift2 <= mux(((iu3_val_q[2] & iu3_1_instr_q[27]) == lit(1, width: 1)), cat(lit(0, width: 1), gshare_shift1[4..1]), gshare_shift1)
    gshare_shift3 <= mux(((iu3_val_q[1] & iu3_2_instr_q[27]) == lit(1, width: 1)), cat(lit(0, width: 1), gshare_shift2[4..1]), gshare_shift2)
    gshare_shift4 <= mux(((iu3_val_q[0] & iu3_3_instr_q[27]) == lit(1, width: 1)), cat(lit(0, width: 1), gshare_shift3[4..1]), gshare_shift3)
    gshare_shift <= ((~iu3_flush).replicate(5) & gshare_shift4)
    gshare_taken <= reduce_or(((iu3_val_q & iu3_bh_update) & iu3_br_pred))
    iu3_gs_count_next <= mux(iu3_gs_pos[0], iu3_gs_count, gshare_q[1..0])
    _iu3_gs_count_12 = mux((gshare_shift[2] == lit(1, width: 1)), lit(2, width: 2), mux((gshare_shift[3] == lit(1, width: 1)), lit(1, width: 2), lit(0, width: 2)))
    iu3_gs_count <= mux((gshare_shift[0] == lit(1, width: 1)), lit(3, width: 2), mux((gshare_shift[1] == lit(1, width: 1)), lit(3, width: 2), _iu3_gs_count_12))
    iu1_gs_pos_d <= mux(iu0_val, lit(4, width: 3), lit(0, width: 3))
    iu2_gs_pos_d <= mux(iu0_val, cat(lit(0, width: 1), iu1_gs_pos_q[2..1]), iu1_gs_pos_q)
    iu3_gs_pos_d <= mux(iu2_redirect, lit(4, width: 3), mux(iu0_val, cat(lit(0, width: 1), iu2_gs_pos_q[2..1]), iu2_gs_pos_q))
    iu3_gs_pos <= (iu3_gs_pos_q & (iu3_val_q[3] & (~iu3_flush)).replicate(3))
    iu3_gs_count0 <= mux((gshare_shift1[3] == lit(1, width: 1)), lit(1, width: 2), lit(0, width: 2))
    iu3_gs_count1 <= mux((gshare_shift2[2] == lit(1, width: 1)), lit(2, width: 2), mux((gshare_shift2[3] == lit(1, width: 1)), lit(1, width: 2), lit(0, width: 2)))
    _iu3_gs_count2_13 = mux((gshare_shift3[2] == lit(1, width: 1)), lit(2, width: 2), mux((gshare_shift3[3] == lit(1, width: 1)), lit(1, width: 2), lit(0, width: 2)))
    iu3_gs_count2 <= mux((gshare_shift3[1] == lit(1, width: 1)), lit(3, width: 2), _iu3_gs_count2_13)
    _iu3_gs_count3_14 = mux((gshare_shift4[2] == lit(1, width: 1)), lit(2, width: 2), mux((gshare_shift4[3] == lit(1, width: 1)), lit(1, width: 2), lit(0, width: 2)))
    iu3_gs_count3 <= mux((gshare_shift4[0] == lit(1, width: 1)), lit(3, width: 2), mux((gshare_shift4[1] == lit(1, width: 1)), lit(3, width: 2), _iu3_gs_count3_14))
    gshare_act <= tiup
    cp_gshare_shift <= (ex5_val_q & ex5_bh_update_q)
    cp_gshare_taken <= (ex5_val_q & ex5_br_taken_q)
    cp_gs_group <= (cp_gshare_taken | ex5_group_q)
    cp_gs_count <= mux((cp_gs_count_q == lit(3, width: 2)), lit(3, width: 2), mux(cp_gshare_shift, (cp_gs_count_q + lit(1, width: 2)).resize(2), cp_gs_count_q))
    cp_gs_count_d <= mux(cp_gs_group, lit(0, width: 2), cp_gs_count)
    cp_gs_taken <= (cp_gshare_taken | cp_gs_taken_q)
    cp_gs_taken_d <= mux(cp_gs_group, lit(0, width: 1), cp_gs_taken)
    iu2_0_bh0_hist <= case_expr(ic_bp_iu2_ifar[1..0], {
      3 => iu2_3_bh0_rd_data,
      2 => iu2_2_bh0_rd_data,
      1 => iu2_1_bh0_rd_data
    }, default: iu2_0_bh0_rd_data, width: 2)
    iu2_1_bh0_hist <= case_expr(ic_bp_iu2_ifar[1..0], {
      2 => iu2_3_bh0_rd_data,
      1 => iu2_2_bh0_rd_data
    }, default: iu2_1_bh0_rd_data, width: 2)
    iu2_2_bh0_hist <= mux((ic_bp_iu2_ifar[1..0] == lit(1, width: 2)), iu2_3_bh0_rd_data, iu2_2_bh0_rd_data)
    iu2_3_bh0_hist <= iu2_3_bh0_rd_data
    iu2_0_bh1_hist <= case_expr(ic_bp_iu2_ifar[1..0], {
      3 => iu2_3_bh1_rd_data,
      2 => iu2_2_bh1_rd_data,
      1 => iu2_1_bh1_rd_data
    }, default: iu2_0_bh1_rd_data, width: 2)
    iu2_1_bh1_hist <= case_expr(ic_bp_iu2_ifar[1..0], {
      2 => iu2_3_bh1_rd_data,
      1 => iu2_2_bh1_rd_data
    }, default: iu2_1_bh1_rd_data, width: 2)
    iu2_2_bh1_hist <= mux((ic_bp_iu2_ifar[1..0] == lit(1, width: 2)), iu2_3_bh1_rd_data, iu2_2_bh1_rd_data)
    iu2_3_bh1_hist <= iu2_3_bh1_rd_data
    iu2_0_bh2_hist <= case_expr(ic_bp_iu2_ifar[1..0], {
      3 => iu2_3_bh2_rd_data,
      2 => iu2_2_bh2_rd_data,
      1 => iu2_1_bh2_rd_data
    }, default: iu2_0_bh2_rd_data, width: 1)
    iu2_1_bh2_hist <= case_expr(ic_bp_iu2_ifar[1..0], {
      2 => iu2_3_bh2_rd_data,
      1 => iu2_2_bh2_rd_data
    }, default: iu2_1_bh2_rd_data, width: 1)
    iu2_2_bh2_hist <= mux((ic_bp_iu2_ifar[1..0] == lit(1, width: 2)), iu2_3_bh2_rd_data, iu2_2_bh2_rd_data)
    iu2_3_bh2_hist <= iu2_3_bh2_rd_data
    iu2_0_bh_pred <= ((iu2_0_bh0_hist[1] & (iu2_0_bh2_hist == lit(0, width: 1))) | (iu2_0_bh1_hist[1] & (iu2_0_bh2_hist == lit(1, width: 1))))
    iu2_1_bh_pred <= ((iu2_1_bh0_hist[1] & (iu2_1_bh2_hist == lit(0, width: 1))) | (iu2_1_bh1_hist[1] & (iu2_1_bh2_hist == lit(1, width: 1))))
    iu2_2_bh_pred <= ((iu2_2_bh0_hist[1] & (iu2_2_bh2_hist == lit(0, width: 1))) | (iu2_2_bh1_hist[1] & (iu2_2_bh2_hist == lit(1, width: 1))))
    iu2_3_bh_pred <= ((iu2_3_bh0_hist[1] & (iu2_3_bh2_hist == lit(0, width: 1))) | (iu2_3_bh1_hist[1] & (iu2_3_bh2_hist == lit(1, width: 1))))
    iu2_uc <= (cat(ic_bp_iu2_0_instr[2], ic_bp_iu2_1_instr[2], ic_bp_iu2_2_instr[2], ic_bp_iu2_3_instr[2]) & (~cat(ic_bp_iu2_0_instr[3], ic_bp_iu2_1_instr[3], ic_bp_iu2_2_instr[3], ic_bp_iu2_3_instr[3])))
    _iu2_fuse_15 = (fuse_en.replicate(4) & cat(ic_bp_iu2_0_instr[1], ic_bp_iu2_1_instr[1], ic_bp_iu2_2_instr[1], ic_bp_iu2_3_instr[1]))
    iu2_fuse <= (_iu2_fuse_15 & (~cat(ic_bp_iu2_0_instr[3], ic_bp_iu2_1_instr[3], ic_bp_iu2_2_instr[3], ic_bp_iu2_3_instr[3])))
    iu2_br_val <= cat(ic_bp_iu2_0_instr[3], ic_bp_iu2_1_instr[3], ic_bp_iu2_2_instr[3], ic_bp_iu2_3_instr[3])
    iu2_br_hard <= cat(ic_bp_iu2_0_instr[2], ic_bp_iu2_1_instr[2], ic_bp_iu2_2_instr[2], ic_bp_iu2_3_instr[2])
    iu2_hint_val <= cat(ic_bp_iu2_0_instr[1], ic_bp_iu2_1_instr[1], ic_bp_iu2_2_instr[1], ic_bp_iu2_3_instr[1])
    iu2_hint <= cat(ic_bp_iu2_0_instr[0], ic_bp_iu2_1_instr[0], ic_bp_iu2_2_instr[0], ic_bp_iu2_3_instr[0])
    iu2_bh_pred <= cat(iu2_0_bh_pred, iu2_1_bh_pred, iu2_2_bh_pred, iu2_3_bh_pred)
    iu2_br_dynamic <= (bp_dy_en.replicate(4) & (~(iu2_br_hard | iu2_hint_val)))
    iu2_br_static <= ((bp_st_en & (~bp_dy_en)).replicate(4) & (~(iu2_br_hard | iu2_hint_val)))
    iu2_br_pred <= ((ic_bp_iu2_val & iu2_br_val) & (((iu2_br_hard | (iu2_hint_val & iu2_hint)) | (iu2_br_dynamic & iu2_bh_pred)) | iu2_br_static))
    iu2_bh_update <= (iu2_br_val & iu2_br_dynamic)
    _iu2_instr_pri_16 = mux((iu2_br_pred[2] == lit(1, width: 1)), ic_bp_iu2_1_instr[35..2], mux((iu2_br_pred[1] == lit(1, width: 1)), ic_bp_iu2_2_instr[35..2], ic_bp_iu2_3_instr[35..2]))
    iu2_instr_pri <= mux((iu2_br_pred[3] == lit(1, width: 1)), ic_bp_iu2_0_instr[35..2], _iu2_instr_pri_16)
    _iu3_ifar_pri_d_17 = mux((iu2_br_pred[1] == lit(1, width: 1)), (ic_bp_iu2_ifar[1..0] + lit(2, width: 2)).resize(2), (ic_bp_iu2_ifar[1..0] + lit(3, width: 2)).resize(2))
    _iu3_ifar_pri_d_18 = mux((iu2_br_pred[2] == lit(1, width: 1)), (ic_bp_iu2_ifar[1..0] + lit(1, width: 2)).resize(2), _iu3_ifar_pri_d_17)
    iu3_ifar_pri_d <= mux((iu2_br_pred[3] == lit(1, width: 1)), ic_bp_iu2_ifar[1..0], _iu3_ifar_pri_d_18)
    _iu3_bclr_d_19 = ((ic_bp_iu2_0_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_0_instr[14..5] == lit(16, width: 10)))
    _iu3_bclr_d_20 = ((ic_bp_iu2_1_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_1_instr[14..5] == lit(16, width: 10)))
    _iu3_bclr_d_21 = ((ic_bp_iu2_2_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_2_instr[14..5] == lit(16, width: 10)))
    _iu3_bclr_d_22 = ((ic_bp_iu2_3_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_3_instr[14..5] == lit(16, width: 10)))
    _iu3_bclr_d_23 = mux((iu2_br_pred[2] == lit(1, width: 1)), _iu3_bclr_d_20, mux((iu2_br_pred[1] == lit(1, width: 1)), _iu3_bclr_d_21, _iu3_bclr_d_22))
    iu3_bclr_d <= mux((iu2_br_pred[3] == lit(1, width: 1)), _iu3_bclr_d_19, _iu3_bclr_d_23)
    _iu3_bcctr_d_24 = ((ic_bp_iu2_0_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_0_instr[14..5] == lit(0x230, width: 10)))
    _iu3_bcctr_d_25 = ((ic_bp_iu2_0_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_0_instr[14..5] == lit(0x210, width: 10)))
    _iu3_bcctr_d_26 = ((ic_bp_iu2_1_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_1_instr[14..5] == lit(0x230, width: 10)))
    _iu3_bcctr_d_27 = ((ic_bp_iu2_1_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_1_instr[14..5] == lit(0x210, width: 10)))
    _iu3_bcctr_d_28 = ((ic_bp_iu2_2_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_2_instr[14..5] == lit(0x230, width: 10)))
    _iu3_bcctr_d_29 = ((ic_bp_iu2_2_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_2_instr[14..5] == lit(0x210, width: 10)))
    _iu3_bcctr_d_30 = ((ic_bp_iu2_3_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_3_instr[14..5] == lit(0x230, width: 10)))
    _iu3_bcctr_d_31 = ((ic_bp_iu2_3_instr[35..30] == lit(19, width: 6)) & (ic_bp_iu2_3_instr[14..5] == lit(0x210, width: 10)))
    _iu3_bcctr_d_32 = mux((iu2_br_pred[1] == lit(1, width: 1)), (_iu3_bcctr_d_28 | _iu3_bcctr_d_29), (_iu3_bcctr_d_30 | _iu3_bcctr_d_31))
    iu3_bcctr_d <= mux((iu2_br_pred[3] == lit(1, width: 1)), (_iu3_bcctr_d_24 | _iu3_bcctr_d_25), mux((iu2_br_pred[2] == lit(1, width: 1)), (_iu3_bcctr_d_26 | _iu3_bcctr_d_27), _iu3_bcctr_d_32))
    iu3_b_d <= iu2_instr_pri[0]
    iu3_tar_d <= iu2_instr_pri[27..4]
    iu3_bh_d <= iu2_instr_pri[14..13]
    iu3_lk_d <= iu2_instr_pri[2]
    iu3_aa_d <= iu2_instr_pri[3]
    iu3_pr_val_d <= ((reduce_or(iu2_br_pred) & (~iu2_flush)) & (~ic_bp_iu2_error[2]))
    iu3_opcode_d <= iu2_instr_pri[33..28]
    iu3_bo_d <= iu2_instr_pri[27..23]
    iu3_bi_d <= iu2_instr_pri[22..18]
    _iu3_getnia_33 = (((iu3_opcode_q == lit(16, width: 6)) & (iu3_bo_q == lit(20, width: 5))) & (iu3_bi_q == lit(31, width: 5)))
    iu3_getNIA <= (((_iu3_getnia_33 & (iu3_bd == lit(1, width: 20))) & (iu3_aa_q == lit(0, width: 1))) & (iu3_lk_q == lit(1, width: 1)))
    iu3_abs <= mux((iu3_b_q == lit(1, width: 1)), iu3_li, iu3_bd)
    iu3_off <= (iu3_abs + cat(iu3_ifar_q[19..2], iu3_ifar_pri_q)).resize(20)
    iu3_bta <= mux((iu3_aa_q == lit(1, width: 1)), iu3_abs, iu3_off)
    xnop <= lit(0x68000000, width: 32)
    iu3_act <= ic_bp_iu2_val[3]
    iu3_instr_act <= ic_bp_iu2_val
    iu3_ifar_d <= ic_bp_iu2_ifar
    iu3_br_pred <= cat(iu3_0_instr_q[28], iu3_1_instr_q[28], iu3_2_instr_q[28], iu3_3_instr_q[28])
    iu3_bh_update <= cat(iu3_0_instr_q[27], iu3_1_instr_q[27], iu3_2_instr_q[27], iu3_3_instr_q[27])
    iu1_flush <= (iu2_flush | iu2_redirect)
    _iu2_flush_34 = (((((iu_flush_q | br_iu_redirect_q) | ic_bp_iu2_flush) | ic_bp_iu3_flush) | iu3_redirect) | iu4_redirect_q)
    iu2_flush <= ((_iu2_flush_34 | ib_ic_iu4_redirect) | uc_iu4_flush)
    iu3_flush <= (((((iu_flush_q | br_iu_redirect_q) | ic_bp_iu3_flush) | iu4_redirect_q) | ib_ic_iu4_redirect) | uc_iu4_flush)
    iu4_flush <= (((iu_flush_q | br_iu_redirect_q) | ib_ic_iu4_redirect) | uc_iu4_flush)
    ex5_ls_push_d <= ((((ex5_val_d & ex5_br_taken_d) & (~ex5_bclr_d)) & ex5_lk_d) & (~ex5_getNIA_d))
    ex5_ls_pop_d <= (((ex5_val_d & ex5_br_taken_d) & ex5_bclr_d) & (ex5_bh_d == lit(0, width: 2)))
    _ex6_ls_t0_ptr_d_35 = mux(((ex5_ls_push_q == lit(0, width: 1)) & (ex5_ls_pop_q == lit(1, width: 1))), cat(ex5_ls_ptr_q[6..0], ex5_ls_ptr_q[7]), ex6_ls_t0_ptr_q)
    ex6_ls_t0_ptr_d <= mux(((ex5_ls_push_q == lit(1, width: 1)) & (ex5_ls_pop_q == lit(0, width: 1))), cat(ex5_ls_ptr_q[0], ex5_ls_ptr_q[7..1]), _ex6_ls_t0_ptr_d_35)
    ex6_ls_ptr_act <= (ex5_ls_push_q ^ ex5_ls_pop_q)
    ex5_ls_update <= ex5_ls_push_q
    ex5_nia <= (ex5_ifar_q + lit(1, width: 20)).resize(20)
    ex6_ls_t00_d <= mux((ex5_ls_update == lit(1, width: 1)), ex5_nia, ex6_ls_t00_q)
    ex6_ls_t01_d <= mux((ex5_ls_update == lit(1, width: 1)), ex5_nia, ex6_ls_t01_q)
    ex6_ls_t02_d <= mux((ex5_ls_update == lit(1, width: 1)), ex5_nia, ex6_ls_t02_q)
    ex6_ls_t03_d <= mux((ex5_ls_update == lit(1, width: 1)), ex5_nia, ex6_ls_t03_q)
    ex6_ls_t04_d <= mux((ex5_ls_update == lit(1, width: 1)), ex5_nia, ex6_ls_t04_q)
    ex6_ls_t05_d <= mux((ex5_ls_update == lit(1, width: 1)), ex5_nia, ex6_ls_t05_q)
    ex6_ls_t06_d <= mux((ex5_ls_update == lit(1, width: 1)), ex5_nia, ex6_ls_t06_q)
    ex6_ls_t07_d <= mux((ex5_ls_update == lit(1, width: 1)), ex5_nia, ex6_ls_t07_q)
    ex6_ls_t0_act <= mux((ex5_ls_update == lit(1, width: 1)), ex6_ls_t0_ptr_d, lit(0, width: 8))
    iu4_ls_push_d <= ((((iu3_pr_val_q & (~iu3_flush)) & (~iu3_bclr_q)) & iu3_lk_q) & (~iu3_getNIA))
    iu4_ls_pop_d <= (((iu3_pr_val_q & (~iu3_flush)) & iu3_bclr_q) & (iu3_bh_q == lit(0, width: 2)))
    ex5_repair <= ex5_flush_q
    _iu5_ls_t0_ptr_d_36 = mux(((iu4_ls_push_q == lit(0, width: 1)) & (iu4_ls_pop_q == lit(1, width: 1))), cat(iu5_ls_t0_ptr_q[6..0], iu5_ls_t0_ptr_q[7]), iu5_ls_t0_ptr_q)
    _iu5_ls_t0_ptr_d_37 = mux(((iu4_ls_push_q == lit(1, width: 1)) & (iu4_ls_pop_q == lit(0, width: 1))), cat(iu5_ls_t0_ptr_q[0], iu5_ls_t0_ptr_q[7..1]), _iu5_ls_t0_ptr_d_36)
    iu5_ls_t0_ptr_d <= mux((ex5_repair == lit(1, width: 1)), ex6_ls_t0_ptr_d, mux((br_iu_redirect_q == lit(1, width: 1)), br_iu_ls_ptr_q, _iu5_ls_t0_ptr_d_37))
    iu5_ls_ptr_act <= ((br_iu_redirect_q | ex5_repair) | (~iu4_flush))
    iu4_ls_update <= (iu4_ls_push_q & (~iu4_flush))
    iu4_ifar_d <= cat(iu3_ifar_q[19..2], iu3_ifar_pri_q)
    iu4_act <= (iu3_pr_val_q & iu3_lk_q)
    iu4_nia <= (iu4_ifar_q + lit(1, width: 20)).resize(20)
    _iu5_ls_t00_d_38 = mux(((br_iu_redirect_q == lit(1, width: 1)) & (br_iu_ls_update_q == lit(1, width: 1))), br_iu_ls_data_q, mux((iu4_ls_update == lit(1, width: 1)), iu4_nia, iu5_ls_t00_q))
    iu5_ls_t00_d <= mux((ex5_repair == lit(1, width: 1)), ex6_ls_t00_d, _iu5_ls_t00_d_38)
    _iu5_ls_t01_d_39 = mux(((br_iu_redirect_q == lit(1, width: 1)) & (br_iu_ls_update_q == lit(1, width: 1))), br_iu_ls_data_q, mux((iu4_ls_update == lit(1, width: 1)), iu4_nia, iu5_ls_t01_q))
    iu5_ls_t01_d <= mux((ex5_repair == lit(1, width: 1)), ex6_ls_t01_d, _iu5_ls_t01_d_39)
    _iu5_ls_t02_d_40 = mux(((br_iu_redirect_q == lit(1, width: 1)) & (br_iu_ls_update_q == lit(1, width: 1))), br_iu_ls_data_q, mux((iu4_ls_update == lit(1, width: 1)), iu4_nia, iu5_ls_t02_q))
    iu5_ls_t02_d <= mux((ex5_repair == lit(1, width: 1)), ex6_ls_t02_d, _iu5_ls_t02_d_40)
    _iu5_ls_t03_d_41 = mux(((br_iu_redirect_q == lit(1, width: 1)) & (br_iu_ls_update_q == lit(1, width: 1))), br_iu_ls_data_q, mux((iu4_ls_update == lit(1, width: 1)), iu4_nia, iu5_ls_t03_q))
    iu5_ls_t03_d <= mux((ex5_repair == lit(1, width: 1)), ex6_ls_t03_d, _iu5_ls_t03_d_41)
    _iu5_ls_t04_d_42 = mux(((br_iu_redirect_q == lit(1, width: 1)) & (br_iu_ls_update_q == lit(1, width: 1))), br_iu_ls_data_q, mux((iu4_ls_update == lit(1, width: 1)), iu4_nia, iu5_ls_t04_q))
    iu5_ls_t04_d <= mux((ex5_repair == lit(1, width: 1)), ex6_ls_t04_d, _iu5_ls_t04_d_42)
    _iu5_ls_t05_d_43 = mux(((br_iu_redirect_q == lit(1, width: 1)) & (br_iu_ls_update_q == lit(1, width: 1))), br_iu_ls_data_q, mux((iu4_ls_update == lit(1, width: 1)), iu4_nia, iu5_ls_t05_q))
    iu5_ls_t05_d <= mux((ex5_repair == lit(1, width: 1)), ex6_ls_t05_d, _iu5_ls_t05_d_43)
    _iu5_ls_t06_d_44 = mux(((br_iu_redirect_q == lit(1, width: 1)) & (br_iu_ls_update_q == lit(1, width: 1))), br_iu_ls_data_q, mux((iu4_ls_update == lit(1, width: 1)), iu4_nia, iu5_ls_t06_q))
    iu5_ls_t06_d <= mux((ex5_repair == lit(1, width: 1)), ex6_ls_t06_d, _iu5_ls_t06_d_44)
    _iu5_ls_t07_d_45 = mux(((br_iu_redirect_q == lit(1, width: 1)) & (br_iu_ls_update_q == lit(1, width: 1))), br_iu_ls_data_q, mux((iu4_ls_update == lit(1, width: 1)), iu4_nia, iu5_ls_t07_q))
    iu5_ls_t07_d <= mux((ex5_repair == lit(1, width: 1)), ex6_ls_t07_d, _iu5_ls_t07_d_45)
    _iu5_ls_t0_act_46 = ((iu4_ls_push_q == lit(1, width: 1)) | ((br_iu_redirect_q == lit(1, width: 1)) & (br_iu_ls_update_q == lit(1, width: 1))))
    iu5_ls_t0_act <= mux((ex5_repair == lit(1, width: 1)), lit(255, width: 8), mux(_iu5_ls_t0_act_46, iu5_ls_t0_ptr_d, lit(0, width: 8)))
    _iu2_lnk_47 = ((iu5_ls_t0_ptr_q[7].replicate(20) & iu5_ls_t00_q) | (iu5_ls_t0_ptr_q[6].replicate(20) & iu5_ls_t01_q))
    _iu2_lnk_48 = ((_iu2_lnk_47 | (iu5_ls_t0_ptr_q[5].replicate(20) & iu5_ls_t02_q)) | (iu5_ls_t0_ptr_q[4].replicate(20) & iu5_ls_t03_q))
    _iu2_lnk_49 = ((_iu2_lnk_48 | (iu5_ls_t0_ptr_q[3].replicate(20) & iu5_ls_t04_q)) | (iu5_ls_t0_ptr_q[2].replicate(20) & iu5_ls_t05_q))
    iu2_lnk <= ((_iu2_lnk_49 | (iu5_ls_t0_ptr_q[1].replicate(20) & iu5_ls_t06_q)) | (iu5_ls_t0_ptr_q[0].replicate(20) & iu5_ls_t07_q))
    _iu2_ls_ptr_50 = ((iu5_ls_t0_ptr_q[7].replicate(3) & lit(0, width: 3)) | (iu5_ls_t0_ptr_q[6].replicate(3) & lit(1, width: 3)))
    _iu2_ls_ptr_51 = ((_iu2_ls_ptr_50 | (iu5_ls_t0_ptr_q[5].replicate(3) & lit(2, width: 3))) | (iu5_ls_t0_ptr_q[4].replicate(3) & lit(3, width: 3)))
    _iu2_ls_ptr_52 = ((_iu2_ls_ptr_51 | (iu5_ls_t0_ptr_q[3].replicate(3) & lit(4, width: 3))) | (iu5_ls_t0_ptr_q[2].replicate(3) & lit(5, width: 3)))
    iu2_ls_ptr <= ((_iu2_ls_ptr_52 | (iu5_ls_t0_ptr_q[1].replicate(3) & lit(6, width: 3))) | (iu5_ls_t0_ptr_q[0].replicate(3) & lit(7, width: 3)))
    iu0_btb_rd_act <= ic_bp_iu0_val
    iu0_btb_rd_addr <= ic_bp_iu0_ifar[5..0]
    iu2_btb <= iu2_btb_rd_data[63..44]
    iu2_btb_tag <= iu2_btb_rd_data[43..24]
    iu2_btb_link <= iu2_btb_rd_data[23]
    iu2_btb_hist <= iu2_btb_hist_q
    _ex5_btb_repl_new_53 = (((ex5_btb_repl_cnt == lit(0, width: 2)) | (ex5_bcctr_q == lit(1, width: 1))) | ((ex5_bclr_q == lit(1, width: 1)) & (ex5_bh_q != lit(0, width: 2))))
    _ex5_btb_repl_new_54 = (((ex5_btb_entry_q == lit(0, width: 1)) & (ex5_br_taken_q == lit(1, width: 1))) & _ex5_btb_repl_new_53)
    _ex5_btb_repl_new_55 = (((ex5_btb_entry_q == lit(0, width: 1)) & (ex5_br_taken_q == lit(1, width: 1))) & (ex5_btb_repl_cnt != lit(0, width: 2)))
    _ex5_btb_repl_new_56 = cat(
      ex5_btb_hist_out_127_127, ex5_btb_hist_out_126_126, ex5_btb_hist_out_125_125,
      ex5_btb_hist_out_124_124, ex5_btb_hist_out_123_123, ex5_btb_hist_out_122_122,
      ex5_btb_hist_out_121_121, ex5_btb_hist_out_120_120, ex5_btb_hist_out_119_119,
      ex5_btb_hist_out_118_118, ex5_btb_hist_out_117_117, ex5_btb_hist_out_116_116,
      ex5_btb_hist_out_115_115, ex5_btb_hist_out_114_114, ex5_btb_hist_out_113_113,
      ex5_btb_hist_out_112_112, ex5_btb_hist_out_111_111, ex5_btb_hist_out_110_110,
      ex5_btb_hist_out_109_109, ex5_btb_hist_out_108_108, ex5_btb_hist_out_107_107,
      ex5_btb_hist_out_106_106, ex5_btb_hist_out_105_105, ex5_btb_hist_out_104_104,
      ex5_btb_hist_out_103_103, ex5_btb_hist_out_102_102, ex5_btb_hist_out_101_101,
      ex5_btb_hist_out_100_100, ex5_btb_hist_out_99_99, ex5_btb_hist_out_98_98,
      ex5_btb_hist_out_97_97, ex5_btb_hist_out_96_96, ex5_btb_hist_out_95_95, ex5_btb_hist_out_94_94,
      ex5_btb_hist_out_93_93, ex5_btb_hist_out_92_92, ex5_btb_hist_out_91_91, ex5_btb_hist_out_90_90,
      ex5_btb_hist_out_89_89, ex5_btb_hist_out_88_88, ex5_btb_hist_out_87_87, ex5_btb_hist_out_86_86,
      ex5_btb_hist_out_85_85, ex5_btb_hist_out_84_84, ex5_btb_hist_out_83_83, ex5_btb_hist_out_82_82,
      ex5_btb_hist_out_81_81, ex5_btb_hist_out_80_80, ex5_btb_hist_out_79_79, ex5_btb_hist_out_78_78,
      ex5_btb_hist_out_77_77, ex5_btb_hist_out_76_76, ex5_btb_hist_out_75_75, ex5_btb_hist_out_74_74,
      ex5_btb_hist_out_73_73, ex5_btb_hist_out_72_72, ex5_btb_hist_out_71_71, ex5_btb_hist_out_70_70,
      ex5_btb_hist_out_69_69, ex5_btb_hist_out_68_68, ex5_btb_hist_out_67_67, ex5_btb_hist_out_66_66,
      ex5_btb_hist_out_65_65, ex5_btb_hist_out_64_64
    )
    _ex5_btb_repl_new_57 = ((ex5_bcctr_q == lit(1, width: 1)) | ((ex5_bclr_q == lit(1, width: 1)) & (ex5_bh_q != lit(0, width: 2))))
    _ex5_btb_repl_new_58 = (((ex5_br_taken_q == lit(1, width: 1)) & (reduce_or(_ex5_btb_repl_new_56) == lit(1, width: 1))) & _ex5_btb_repl_new_57)
    _ex5_btb_repl_new_59 = (((ex5_br_taken_q == lit(1, width: 1)) & (reduce_or(_ex5_btb_repl_new_56) == lit(1, width: 1))) & (ex5_btb_repl_cnt != lit(3, width: 2)))
    _ex5_btb_repl_new_60 = mux(_ex5_btb_repl_new_58, lit(3, width: 2), mux(_ex5_btb_repl_new_59, (ex5_btb_repl_cnt + lit(1, width: 2)).resize(2), ex5_btb_repl_cnt))
    ex5_btb_repl_new <= mux(_ex5_btb_repl_new_54, lit(1, width: 2), mux(_ex5_btb_repl_new_55, (ex5_btb_repl_cnt - lit(1, width: 2)), _ex5_btb_repl_new_60))
    xhdl2_repl_cnt_0_id <= lit(0, width: 6)
    xhdl2_repl_cnt_1_id <= lit(1, width: 6)
    xhdl2_repl_cnt_2_id <= lit(2, width: 6)
    xhdl2_repl_cnt_3_id <= lit(3, width: 6)
    xhdl2_repl_cnt_4_id <= lit(4, width: 6)
    xhdl2_repl_cnt_5_id <= lit(5, width: 6)
    xhdl2_repl_cnt_6_id <= lit(6, width: 6)
    xhdl2_repl_cnt_7_id <= lit(7, width: 6)
    xhdl2_repl_cnt_8_id <= lit(8, width: 6)
    xhdl2_repl_cnt_9_id <= lit(9, width: 6)
    xhdl2_repl_cnt_10_id <= lit(10, width: 6)
    xhdl2_repl_cnt_11_id <= lit(11, width: 6)
    xhdl2_repl_cnt_12_id <= lit(12, width: 6)
    xhdl2_repl_cnt_13_id <= lit(13, width: 6)
    xhdl2_repl_cnt_14_id <= lit(14, width: 6)
    xhdl2_repl_cnt_15_id <= lit(15, width: 6)
    xhdl2_repl_cnt_16_id <= lit(16, width: 6)
    xhdl2_repl_cnt_17_id <= lit(17, width: 6)
    xhdl2_repl_cnt_18_id <= lit(18, width: 6)
    xhdl2_repl_cnt_19_id <= lit(19, width: 6)
    xhdl2_repl_cnt_20_id <= lit(20, width: 6)
    xhdl2_repl_cnt_21_id <= lit(21, width: 6)
    xhdl2_repl_cnt_22_id <= lit(22, width: 6)
    xhdl2_repl_cnt_23_id <= lit(23, width: 6)
    xhdl2_repl_cnt_24_id <= lit(24, width: 6)
    xhdl2_repl_cnt_25_id <= lit(25, width: 6)
    xhdl2_repl_cnt_26_id <= lit(26, width: 6)
    xhdl2_repl_cnt_27_id <= lit(27, width: 6)
    xhdl2_repl_cnt_28_id <= lit(28, width: 6)
    xhdl2_repl_cnt_29_id <= lit(29, width: 6)
    xhdl2_repl_cnt_30_id <= lit(30, width: 6)
    xhdl2_repl_cnt_31_id <= lit(31, width: 6)
    xhdl2_repl_cnt_32_id <= lit(32, width: 6)
    xhdl2_repl_cnt_33_id <= lit(33, width: 6)
    xhdl2_repl_cnt_34_id <= lit(34, width: 6)
    xhdl2_repl_cnt_35_id <= lit(35, width: 6)
    xhdl2_repl_cnt_36_id <= lit(36, width: 6)
    xhdl2_repl_cnt_37_id <= lit(37, width: 6)
    xhdl2_repl_cnt_38_id <= lit(38, width: 6)
    xhdl2_repl_cnt_39_id <= lit(39, width: 6)
    xhdl2_repl_cnt_40_id <= lit(40, width: 6)
    xhdl2_repl_cnt_41_id <= lit(41, width: 6)
    xhdl2_repl_cnt_42_id <= lit(42, width: 6)
    xhdl2_repl_cnt_43_id <= lit(43, width: 6)
    xhdl2_repl_cnt_44_id <= lit(44, width: 6)
    xhdl2_repl_cnt_45_id <= lit(45, width: 6)
    xhdl2_repl_cnt_46_id <= lit(46, width: 6)
    xhdl2_repl_cnt_47_id <= lit(47, width: 6)
    xhdl2_repl_cnt_48_id <= lit(48, width: 6)
    xhdl2_repl_cnt_49_id <= lit(49, width: 6)
    xhdl2_repl_cnt_50_id <= lit(50, width: 6)
    xhdl2_repl_cnt_51_id <= lit(51, width: 6)
    xhdl2_repl_cnt_52_id <= lit(52, width: 6)
    xhdl2_repl_cnt_53_id <= lit(53, width: 6)
    xhdl2_repl_cnt_54_id <= lit(54, width: 6)
    xhdl2_repl_cnt_55_id <= lit(55, width: 6)
    xhdl2_repl_cnt_56_id <= lit(56, width: 6)
    xhdl2_repl_cnt_57_id <= lit(57, width: 6)
    xhdl2_repl_cnt_58_id <= lit(58, width: 6)
    xhdl2_repl_cnt_59_id <= lit(59, width: 6)
    xhdl2_repl_cnt_60_id <= lit(60, width: 6)
    xhdl2_repl_cnt_61_id <= lit(61, width: 6)
    xhdl2_repl_cnt_62_id <= lit(62, width: 6)
    xhdl2_repl_cnt_63_id <= lit(63, width: 6)
    _ex5_btb_repl_cnt_61 = cat(
      ex5_btb_repl_out_127_127, ex5_btb_repl_out_126_126, ex5_btb_repl_out_125_125,
      ex5_btb_repl_out_124_124, ex5_btb_repl_out_123_123, ex5_btb_repl_out_122_122,
      ex5_btb_repl_out_121_121, ex5_btb_repl_out_120_120, ex5_btb_repl_out_119_119,
      ex5_btb_repl_out_118_118, ex5_btb_repl_out_117_117, ex5_btb_repl_out_116_116,
      ex5_btb_repl_out_115_115, ex5_btb_repl_out_114_114, ex5_btb_repl_out_113_113,
      ex5_btb_repl_out_112_112, ex5_btb_repl_out_111_111, ex5_btb_repl_out_110_110,
      ex5_btb_repl_out_109_109, ex5_btb_repl_out_108_108, ex5_btb_repl_out_107_107,
      ex5_btb_repl_out_106_106, ex5_btb_repl_out_105_105, ex5_btb_repl_out_104_104,
      ex5_btb_repl_out_103_103, ex5_btb_repl_out_102_102, ex5_btb_repl_out_101_101,
      ex5_btb_repl_out_100_100, ex5_btb_repl_out_99_99, ex5_btb_repl_out_98_98,
      ex5_btb_repl_out_97_97, ex5_btb_repl_out_96_96, ex5_btb_repl_out_95_95, ex5_btb_repl_out_94_94,
      ex5_btb_repl_out_93_93, ex5_btb_repl_out_92_92, ex5_btb_repl_out_91_91, ex5_btb_repl_out_90_90,
      ex5_btb_repl_out_89_89, ex5_btb_repl_out_88_88, ex5_btb_repl_out_87_87, ex5_btb_repl_out_86_86,
      ex5_btb_repl_out_85_85, ex5_btb_repl_out_84_84, ex5_btb_repl_out_83_83, ex5_btb_repl_out_82_82,
      ex5_btb_repl_out_81_81, ex5_btb_repl_out_80_80, ex5_btb_repl_out_79_79, ex5_btb_repl_out_78_78,
      ex5_btb_repl_out_77_77, ex5_btb_repl_out_76_76, ex5_btb_repl_out_75_75, ex5_btb_repl_out_74_74,
      ex5_btb_repl_out_73_73, ex5_btb_repl_out_72_72, ex5_btb_repl_out_71_71, ex5_btb_repl_out_70_70,
      ex5_btb_repl_out_69_69, ex5_btb_repl_out_68_68, ex5_btb_repl_out_67_67, ex5_btb_repl_out_66_66,
      ex5_btb_repl_out_65_65, ex5_btb_repl_out_64_64
    )
    _ex5_btb_repl_cnt_62 = cat(
      ex5_btb_repl_out_63_63, ex5_btb_repl_out_62_62, ex5_btb_repl_out_61_61, ex5_btb_repl_out_60_60,
      ex5_btb_repl_out_59_59, ex5_btb_repl_out_58_58, ex5_btb_repl_out_57_57, ex5_btb_repl_out_56_56,
      ex5_btb_repl_out_55_55, ex5_btb_repl_out_54_54, ex5_btb_repl_out_53_53, ex5_btb_repl_out_52_52,
      ex5_btb_repl_out_51_51, ex5_btb_repl_out_50_50, ex5_btb_repl_out_49_49, ex5_btb_repl_out_48_48,
      ex5_btb_repl_out_47_47, ex5_btb_repl_out_46_46, ex5_btb_repl_out_45_45, ex5_btb_repl_out_44_44,
      ex5_btb_repl_out_43_43, ex5_btb_repl_out_42_42, ex5_btb_repl_out_41_41, ex5_btb_repl_out_40_40,
      ex5_btb_repl_out_39_39, ex5_btb_repl_out_38_38, ex5_btb_repl_out_37_37, ex5_btb_repl_out_36_36,
      ex5_btb_repl_out_35_35, ex5_btb_repl_out_34_34, ex5_btb_repl_out_33_33, ex5_btb_repl_out_32_32,
      ex5_btb_repl_out_31_31, ex5_btb_repl_out_30_30, ex5_btb_repl_out_29_29, ex5_btb_repl_out_28_28,
      ex5_btb_repl_out_27_27, ex5_btb_repl_out_26_26, ex5_btb_repl_out_25_25, ex5_btb_repl_out_24_24,
      ex5_btb_repl_out_23_23, ex5_btb_repl_out_22_22, ex5_btb_repl_out_21_21, ex5_btb_repl_out_20_20,
      ex5_btb_repl_out_19_19, ex5_btb_repl_out_18_18, ex5_btb_repl_out_17_17, ex5_btb_repl_out_16_16,
      ex5_btb_repl_out_15_15, ex5_btb_repl_out_14_14, ex5_btb_repl_out_13_13, ex5_btb_repl_out_12_12,
      ex5_btb_repl_out_11_11, ex5_btb_repl_out_10_10, ex5_btb_repl_out_9_9, ex5_btb_repl_out_8_8,
      ex5_btb_repl_out_7_7, ex5_btb_repl_out_6_6, ex5_btb_repl_out_5_5, ex5_btb_repl_out_4_4,
      ex5_btb_repl_out_3_3, ex5_btb_repl_out_2_2, ex5_btb_repl_out_1_1, ex5_btb_repl_out_0_0
    )
    ex5_btb_repl_cnt <= cat(reduce_or(_ex5_btb_repl_cnt_61), reduce_or(_ex5_btb_repl_cnt_62))
    _iu0_btb_hist_new_63 = (((ex5_val_q == lit(0, width: 1)) & (ex5_btb_entry_q == lit(1, width: 1))) & (ex5_btb_hist != lit(0, width: 2)))
    _iu0_btb_hist_new_64 = mux(((ex5_br_taken_q == lit(0, width: 1)) & (ex5_btb_hist != lit(0, width: 2))), (ex5_btb_hist - lit(1, width: 2)), ex5_btb_hist)
    _iu0_btb_hist_new_65 = mux(((ex5_br_taken_q == lit(1, width: 1)) & (ex5_btb_hist != lit(3, width: 2))), (ex5_btb_hist + lit(1, width: 2)).resize(2), _iu0_btb_hist_new_64)
    iu0_btb_hist_new <= mux(_iu0_btb_hist_new_63, (ex5_btb_hist - lit(1, width: 2)), mux(_ex5_btb_repl_new_54, lit(2, width: 2), _iu0_btb_hist_new_65))
    xhdl3_btb_hist_0_id <= lit(0, width: 6)
    xhdl3_btb_hist_1_id <= lit(1, width: 6)
    xhdl3_btb_hist_2_id <= lit(2, width: 6)
    xhdl3_btb_hist_3_id <= lit(3, width: 6)
    xhdl3_btb_hist_4_id <= lit(4, width: 6)
    xhdl3_btb_hist_5_id <= lit(5, width: 6)
    xhdl3_btb_hist_6_id <= lit(6, width: 6)
    xhdl3_btb_hist_7_id <= lit(7, width: 6)
    xhdl3_btb_hist_8_id <= lit(8, width: 6)
    xhdl3_btb_hist_9_id <= lit(9, width: 6)
    xhdl3_btb_hist_10_id <= lit(10, width: 6)
    xhdl3_btb_hist_11_id <= lit(11, width: 6)
    xhdl3_btb_hist_12_id <= lit(12, width: 6)
    xhdl3_btb_hist_13_id <= lit(13, width: 6)
    xhdl3_btb_hist_14_id <= lit(14, width: 6)
    xhdl3_btb_hist_15_id <= lit(15, width: 6)
    xhdl3_btb_hist_16_id <= lit(16, width: 6)
    xhdl3_btb_hist_17_id <= lit(17, width: 6)
    xhdl3_btb_hist_18_id <= lit(18, width: 6)
    xhdl3_btb_hist_19_id <= lit(19, width: 6)
    xhdl3_btb_hist_20_id <= lit(20, width: 6)
    xhdl3_btb_hist_21_id <= lit(21, width: 6)
    xhdl3_btb_hist_22_id <= lit(22, width: 6)
    xhdl3_btb_hist_23_id <= lit(23, width: 6)
    xhdl3_btb_hist_24_id <= lit(24, width: 6)
    xhdl3_btb_hist_25_id <= lit(25, width: 6)
    xhdl3_btb_hist_26_id <= lit(26, width: 6)
    xhdl3_btb_hist_27_id <= lit(27, width: 6)
    xhdl3_btb_hist_28_id <= lit(28, width: 6)
    xhdl3_btb_hist_29_id <= lit(29, width: 6)
    xhdl3_btb_hist_30_id <= lit(30, width: 6)
    xhdl3_btb_hist_31_id <= lit(31, width: 6)
    xhdl3_btb_hist_32_id <= lit(32, width: 6)
    xhdl3_btb_hist_33_id <= lit(33, width: 6)
    xhdl3_btb_hist_34_id <= lit(34, width: 6)
    xhdl3_btb_hist_35_id <= lit(35, width: 6)
    xhdl3_btb_hist_36_id <= lit(36, width: 6)
    xhdl3_btb_hist_37_id <= lit(37, width: 6)
    xhdl3_btb_hist_38_id <= lit(38, width: 6)
    xhdl3_btb_hist_39_id <= lit(39, width: 6)
    xhdl3_btb_hist_40_id <= lit(40, width: 6)
    xhdl3_btb_hist_41_id <= lit(41, width: 6)
    xhdl3_btb_hist_42_id <= lit(42, width: 6)
    xhdl3_btb_hist_43_id <= lit(43, width: 6)
    xhdl3_btb_hist_44_id <= lit(44, width: 6)
    xhdl3_btb_hist_45_id <= lit(45, width: 6)
    xhdl3_btb_hist_46_id <= lit(46, width: 6)
    xhdl3_btb_hist_47_id <= lit(47, width: 6)
    xhdl3_btb_hist_48_id <= lit(48, width: 6)
    xhdl3_btb_hist_49_id <= lit(49, width: 6)
    xhdl3_btb_hist_50_id <= lit(50, width: 6)
    xhdl3_btb_hist_51_id <= lit(51, width: 6)
    xhdl3_btb_hist_52_id <= lit(52, width: 6)
    xhdl3_btb_hist_53_id <= lit(53, width: 6)
    xhdl3_btb_hist_54_id <= lit(54, width: 6)
    xhdl3_btb_hist_55_id <= lit(55, width: 6)
    xhdl3_btb_hist_56_id <= lit(56, width: 6)
    xhdl3_btb_hist_57_id <= lit(57, width: 6)
    xhdl3_btb_hist_58_id <= lit(58, width: 6)
    xhdl3_btb_hist_59_id <= lit(59, width: 6)
    xhdl3_btb_hist_60_id <= lit(60, width: 6)
    xhdl3_btb_hist_61_id <= lit(61, width: 6)
    xhdl3_btb_hist_62_id <= lit(62, width: 6)
    xhdl3_btb_hist_63_id <= lit(63, width: 6)
    _iu1_btb_hist_d_66 = cat(
      iu0_btb_hist_out_127_127, iu0_btb_hist_out_126_126, iu0_btb_hist_out_125_125,
      iu0_btb_hist_out_124_124, iu0_btb_hist_out_123_123, iu0_btb_hist_out_122_122,
      iu0_btb_hist_out_121_121, iu0_btb_hist_out_120_120, iu0_btb_hist_out_119_119,
      iu0_btb_hist_out_118_118, iu0_btb_hist_out_117_117, iu0_btb_hist_out_116_116,
      iu0_btb_hist_out_115_115, iu0_btb_hist_out_114_114, iu0_btb_hist_out_113_113,
      iu0_btb_hist_out_112_112, iu0_btb_hist_out_111_111, iu0_btb_hist_out_110_110,
      iu0_btb_hist_out_109_109, iu0_btb_hist_out_108_108, iu0_btb_hist_out_107_107,
      iu0_btb_hist_out_106_106, iu0_btb_hist_out_105_105, iu0_btb_hist_out_104_104,
      iu0_btb_hist_out_103_103, iu0_btb_hist_out_102_102, iu0_btb_hist_out_101_101,
      iu0_btb_hist_out_100_100, iu0_btb_hist_out_99_99, iu0_btb_hist_out_98_98,
      iu0_btb_hist_out_97_97, iu0_btb_hist_out_96_96, iu0_btb_hist_out_95_95, iu0_btb_hist_out_94_94,
      iu0_btb_hist_out_93_93, iu0_btb_hist_out_92_92, iu0_btb_hist_out_91_91, iu0_btb_hist_out_90_90,
      iu0_btb_hist_out_89_89, iu0_btb_hist_out_88_88, iu0_btb_hist_out_87_87, iu0_btb_hist_out_86_86,
      iu0_btb_hist_out_85_85, iu0_btb_hist_out_84_84, iu0_btb_hist_out_83_83, iu0_btb_hist_out_82_82,
      iu0_btb_hist_out_81_81, iu0_btb_hist_out_80_80, iu0_btb_hist_out_79_79, iu0_btb_hist_out_78_78,
      iu0_btb_hist_out_77_77, iu0_btb_hist_out_76_76, iu0_btb_hist_out_75_75, iu0_btb_hist_out_74_74,
      iu0_btb_hist_out_73_73, iu0_btb_hist_out_72_72, iu0_btb_hist_out_71_71, iu0_btb_hist_out_70_70,
      iu0_btb_hist_out_69_69, iu0_btb_hist_out_68_68, iu0_btb_hist_out_67_67, iu0_btb_hist_out_66_66,
      iu0_btb_hist_out_65_65, iu0_btb_hist_out_64_64
    )
    _iu1_btb_hist_d_67 = cat(
      iu0_btb_hist_out_63_63, iu0_btb_hist_out_62_62, iu0_btb_hist_out_61_61, iu0_btb_hist_out_60_60,
      iu0_btb_hist_out_59_59, iu0_btb_hist_out_58_58, iu0_btb_hist_out_57_57, iu0_btb_hist_out_56_56,
      iu0_btb_hist_out_55_55, iu0_btb_hist_out_54_54, iu0_btb_hist_out_53_53, iu0_btb_hist_out_52_52,
      iu0_btb_hist_out_51_51, iu0_btb_hist_out_50_50, iu0_btb_hist_out_49_49, iu0_btb_hist_out_48_48,
      iu0_btb_hist_out_47_47, iu0_btb_hist_out_46_46, iu0_btb_hist_out_45_45, iu0_btb_hist_out_44_44,
      iu0_btb_hist_out_43_43, iu0_btb_hist_out_42_42, iu0_btb_hist_out_41_41, iu0_btb_hist_out_40_40,
      iu0_btb_hist_out_39_39, iu0_btb_hist_out_38_38, iu0_btb_hist_out_37_37, iu0_btb_hist_out_36_36,
      iu0_btb_hist_out_35_35, iu0_btb_hist_out_34_34, iu0_btb_hist_out_33_33, iu0_btb_hist_out_32_32,
      iu0_btb_hist_out_31_31, iu0_btb_hist_out_30_30, iu0_btb_hist_out_29_29, iu0_btb_hist_out_28_28,
      iu0_btb_hist_out_27_27, iu0_btb_hist_out_26_26, iu0_btb_hist_out_25_25, iu0_btb_hist_out_24_24,
      iu0_btb_hist_out_23_23, iu0_btb_hist_out_22_22, iu0_btb_hist_out_21_21, iu0_btb_hist_out_20_20,
      iu0_btb_hist_out_19_19, iu0_btb_hist_out_18_18, iu0_btb_hist_out_17_17, iu0_btb_hist_out_16_16,
      iu0_btb_hist_out_15_15, iu0_btb_hist_out_14_14, iu0_btb_hist_out_13_13, iu0_btb_hist_out_12_12,
      iu0_btb_hist_out_11_11, iu0_btb_hist_out_10_10, iu0_btb_hist_out_9_9, iu0_btb_hist_out_8_8,
      iu0_btb_hist_out_7_7, iu0_btb_hist_out_6_6, iu0_btb_hist_out_5_5, iu0_btb_hist_out_4_4,
      iu0_btb_hist_out_3_3, iu0_btb_hist_out_2_2, iu0_btb_hist_out_1_1, iu0_btb_hist_out_0_0
    )
    iu1_btb_hist_d <= cat(reduce_or(_iu1_btb_hist_d_66), reduce_or(_iu1_btb_hist_d_67))
    iu2_btb_hist_d <= iu1_btb_hist_q
    _ex5_btb_hist_68 = cat(
      ex5_btb_hist_out_63_63, ex5_btb_hist_out_62_62, ex5_btb_hist_out_61_61, ex5_btb_hist_out_60_60,
      ex5_btb_hist_out_59_59, ex5_btb_hist_out_58_58, ex5_btb_hist_out_57_57, ex5_btb_hist_out_56_56,
      ex5_btb_hist_out_55_55, ex5_btb_hist_out_54_54, ex5_btb_hist_out_53_53, ex5_btb_hist_out_52_52,
      ex5_btb_hist_out_51_51, ex5_btb_hist_out_50_50, ex5_btb_hist_out_49_49, ex5_btb_hist_out_48_48,
      ex5_btb_hist_out_47_47, ex5_btb_hist_out_46_46, ex5_btb_hist_out_45_45, ex5_btb_hist_out_44_44,
      ex5_btb_hist_out_43_43, ex5_btb_hist_out_42_42, ex5_btb_hist_out_41_41, ex5_btb_hist_out_40_40,
      ex5_btb_hist_out_39_39, ex5_btb_hist_out_38_38, ex5_btb_hist_out_37_37, ex5_btb_hist_out_36_36,
      ex5_btb_hist_out_35_35, ex5_btb_hist_out_34_34, ex5_btb_hist_out_33_33, ex5_btb_hist_out_32_32,
      ex5_btb_hist_out_31_31, ex5_btb_hist_out_30_30, ex5_btb_hist_out_29_29, ex5_btb_hist_out_28_28,
      ex5_btb_hist_out_27_27, ex5_btb_hist_out_26_26, ex5_btb_hist_out_25_25, ex5_btb_hist_out_24_24,
      ex5_btb_hist_out_23_23, ex5_btb_hist_out_22_22, ex5_btb_hist_out_21_21, ex5_btb_hist_out_20_20,
      ex5_btb_hist_out_19_19, ex5_btb_hist_out_18_18, ex5_btb_hist_out_17_17, ex5_btb_hist_out_16_16,
      ex5_btb_hist_out_15_15, ex5_btb_hist_out_14_14, ex5_btb_hist_out_13_13, ex5_btb_hist_out_12_12,
      ex5_btb_hist_out_11_11, ex5_btb_hist_out_10_10, ex5_btb_hist_out_9_9, ex5_btb_hist_out_8_8,
      ex5_btb_hist_out_7_7, ex5_btb_hist_out_6_6, ex5_btb_hist_out_5_5, ex5_btb_hist_out_4_4,
      ex5_btb_hist_out_3_3, ex5_btb_hist_out_2_2, ex5_btb_hist_out_1_1, ex5_btb_hist_out_0_0
    )
    ex5_btb_hist <= cat(reduce_or(_ex5_btb_repl_new_56), reduce_or(_ex5_btb_hist_68))
    _iu0_btb_hist_act_69 = ((ex5_btb_entry_q == lit(1, width: 1)) | (((ex5_btb_entry_q == lit(0, width: 1)) & ex5_br_taken_q) & _ex5_btb_repl_new_53))
    iu0_btb_hist_act <= (((ex5_val_q == lit(0, width: 1)) & (ex5_btb_entry_q == lit(1, width: 1))) | ((ex5_val_q == lit(1, width: 1)) & _iu0_btb_hist_act_69))
    ex5_btb_wr_data <= cat(
      ex5_bta_q, ex5_ifar_q, (ex5_bclr_q & (ex5_bh_q == lit(0, width: 2))),
      lit(0, width: 1).replicate(23)
    )
    ex5_btb_wr_addr <= ex5_ifar_q[7..2]
    _ex5_btb_wr_act_70 = (((ex5_btb_entry_q == lit(1, width: 1)) & ex5_br_taken_q) | (((ex5_btb_entry_q == lit(0, width: 1)) & ex5_br_taken_q) & _ex5_btb_repl_new_53))
    ex5_btb_wr_act <= ((ex5_val_q == lit(1, width: 1)) & _ex5_btb_wr_act_70)
    iu3_lnk_d <= iu2_lnk
    iu3_btb_d <= iu2_btb
    _iu2_redirect_71 = ((((bp_bt_en & ic_bp_iu2_val[3]) & (ic_bp_iu2_error == lit(0, width: 3))) & iu2_btb_hist[1]) & (ic_bp_iu2_ifar[19..8] == iu2_btb_tag[19..8]))
    iu2_redirect <= (_iu2_redirect_71 & ic_bp_iu2_ifar[1..0].ule(iu2_btb_tag[1..0]))
    iu3_btb_redirect_d <= (iu2_redirect & (~iu2_flush))
    iu3_btb_misdirect_d <= ((iu2_redirect & (~iu2_flush)) & (iu2_btb_tag[1..0] != iu3_ifar_pri_d))
    iu3_btb_link_d <= iu2_btb_link
    iu4_redirect_act <= iu3_redirect
    iu4_redirect_ifar_d <= iu3_bta
    _iu3_redirect_72 = (((iu3_bclr_q == lit(1, width: 1)) & (iu3_bh_q == lit(0, width: 2))) ^ (iu3_btb_link_q == lit(1, width: 1)))
    _iu3_redirect_73 = ((iu3_bcctr_q == lit(1, width: 1)) | ((iu3_bclr_q == lit(1, width: 1)) & (iu3_bh_q != lit(0, width: 2))))
    _iu3_redirect_74 = (((iu3_bclr_q == lit(1, width: 1)) & (iu3_bh_q == lit(0, width: 2))) & (iu3_btb_link_q == lit(1, width: 1)))
    _iu3_redirect_75 = (iu3_btb_misdirect_q & (~((_iu3_redirect_73 & (iu3_btb_link_q == lit(0, width: 1))) | _iu3_redirect_74)))
    iu3_redirect <= (((iu3_pr_val_q ^ iu3_btb_redirect_q) | (iu3_btb_redirect_q & _iu3_redirect_72)) | _iu3_redirect_75)
    iu3_redirect_early <= ((iu3_bclr_q | iu3_bcctr_q) | (~iu3_pr_val_q))
    iu4_redirect_d <= ((iu3_redirect & (~iu3_redirect_early)) & (~iu3_flush))
    _bp_ic_redirect_ifar_76 = (((iu3_redirect == lit(1, width: 1)) & (iu3_bclr_q == lit(1, width: 1))) & (iu3_bh_q == lit(0, width: 2)))
    _bp_ic_redirect_ifar_77 = mux((iu3_redirect == lit(1, width: 1)), iu3_btb_q, mux((iu2_btb_link == lit(1, width: 1)), iu3_lnk_d, iu3_btb_d))
    _bp_ic_redirect_ifar_78 = mux(((iu3_redirect == lit(1, width: 1)) & (iu3_pr_val_q == lit(0, width: 1))), iu3_nfg_q, mux(_bp_ic_redirect_ifar_76, iu3_lnk_q, _bp_ic_redirect_ifar_77))
    bp_ic_redirect_ifar <= mux((iu4_redirect_q == lit(1, width: 1)), iu4_redirect_ifar_q, _bp_ic_redirect_ifar_78)
    bp_ic_iu4_redirect <= iu4_redirect_q
    bp_ic_iu3_redirect <= iu3_redirect
    bp_ic_iu2_redirect <= iu2_redirect
    bp_ic_iu3_hold <= lit(0, width: 1)
    bp_ib_iu3_ifar <= iu3_ifar_q
    bp_ib_iu3_val <= ((~ic_bp_iu3_flush).replicate(4) & iu3_val_q)
    bp_ib_iu3_0_instr <= cat(
      iu3_0_instr_q[60..7], (iu3_0_instr_q[6] | ic_bp_iu3_ecc_err), iu3_0_instr_q[5..0],
      bp_ib_iu3_bta_val, iu3_gs_counts, iu3_gs_count0
    )
    bp_ib_iu3_1_instr <= cat(
      iu3_1_instr_q[60..7], (iu3_1_instr_q[6] | ic_bp_iu3_ecc_err), iu3_1_instr_q[5..0],
      bp_ib_iu3_bta_val, iu3_gs_counts, iu3_gs_count1
    )
    bp_ib_iu3_2_instr <= cat(
      iu3_2_instr_q[60..7], (iu3_2_instr_q[6] | ic_bp_iu3_ecc_err), iu3_2_instr_q[5..0],
      bp_ib_iu3_bta_val, iu3_gs_counts, iu3_gs_count2
    )
    bp_ib_iu3_3_instr <= cat(
      iu3_3_instr_q[60..7], (iu3_3_instr_q[6] | ic_bp_iu3_ecc_err), iu3_3_instr_q[5..0],
      bp_ib_iu3_bta_val, iu3_gs_counts, iu3_gs_count3
    )
    bp_ib_iu3_bta <= mux(((iu3_bclr_q == lit(1, width: 1)) & (iu3_bh_q == lit(0, width: 2))), iu3_lnk_q, iu3_btb_q)
    bp_ib_iu3_bta_val <= (~iu4_redirect_d)
    _siv0_79 = cat(
      iu0_btb_hist_reg_scout, iu1_btb_hist_reg_scout, iu2_btb_hist_reg_scout, gshare_reg_scout,
      gshare_shift0_reg_scout, cp_gshare_reg_scout, cp_gs_count_reg_scout, cp_gs_taken_reg_scout,
      iu1_gs_pos_reg_scout, iu2_gs_pos_reg_scout, iu3_gs_pos_reg_scout, iu1_gshare_reg_scout,
      iu2_gshare_reg_scout, iu3_bh_reg_scout, iu3_lk_reg_scout, iu3_aa_reg_scout, iu3_b_reg_scout,
      iu3_bclr_reg_scout, iu3_bcctr_reg_scout, iu3_opcode_reg_scout, iu3_bo_reg_scout,
      iu3_bi_reg_scout, iu3_tar_reg_scout, iu3_ifar_reg_scout, iu3_ifar_pri_reg_scout,
      iu3_pr_val_reg_scout, iu3_lnk_reg_scout, iu3_btb_reg_scout, iu3_nfg_reg_scout,
      iu3_val_reg_scout, iu3_0_instr_reg_scout, iu3_1_instr_reg_scout, iu3_2_instr_reg_scout,
      iu3_3_instr_reg_scout, iu3_btb_redirect_reg_scout, iu3_btb_misdirect_reg_scout,
      iu3_btb_link_reg_scout, iu4_redirect_ifar_reg_scout, iu4_redirect_reg_scout,
      iu4_ls_push_reg_scout, iu4_ls_pop_reg_scout, iu4_ifar_reg_scout[19..1]
    )
    siv0 <= cat(scan_in[1], _siv0_79)
    _siv1_80 = cat(
      iu5_ls_t0_ptr_reg_scout, iu5_ls_t00_reg_scout, iu5_ls_t01_reg_scout, iu5_ls_t02_reg_scout,
      iu5_ls_t03_reg_scout, iu5_ls_t04_reg_scout, iu5_ls_t05_reg_scout, iu5_ls_t06_reg_scout,
      iu5_ls_t07_reg_scout, ex6_ls_t00_reg_scout, ex6_ls_t01_reg_scout, ex6_ls_t02_reg_scout,
      ex6_ls_t03_reg_scout, ex6_ls_t04_reg_scout, ex6_ls_t05_reg_scout, ex6_ls_t06_reg_scout,
      ex6_ls_t07_reg_scout, ex5_val_reg_scout, ex5_ifar_reg_scout, ex5_bh_update_reg_scout,
      ex5_gshare_reg_scout, ex5_bh0_hist_reg_scout, ex5_bh1_hist_reg_scout, ex5_bh2_hist_reg_scout,
      ex5_br_pred_reg_scout, ex5_bcctr_reg_scout, ex5_bta_reg_scout, ex5_br_taken_reg_scout,
      ex5_ls_ptr_reg_scout, ex5_bclr_reg_scout, ex5_getNIA_reg_scout, ex5_group_reg_scout,
      ex5_lk_reg_scout, ex5_bh_reg_scout, ex5_ls_push_reg_scout, ex5_ls_pop_reg_scout,
      ex5_flush_reg_scout, ex5_btb_hist_reg_scout, ex5_btb_entry_reg_scout, ex5_btb_repl_reg_scout,
      ex6_ls_t0_ptr_reg_scout, bp_config_reg_scout, br_iu_gshare_reg_scout, br_iu_ls_ptr_reg_scout,
      br_iu_ls_data_reg_scout, br_iu_ls_update_reg_scout, br_iu_redirect_reg_scout,
      cp_flush_reg_scout, iu_flush_reg_scout, bcache_data0_reg_scout, bcache_data1_reg_scout,
      bcache_data2_reg_scout, bcache_data3_reg_scout, bcache_data4_reg_scout, bcache_data5_reg_scout,
      bcache_data6_reg_scout, bcache_data7_reg_scout[15..1]
    )
    siv1 <= cat(scan_in[0], _siv1_80)
    iu0_btb_hist_reg_scin <= cat(scan_in[1], iu0_btb_hist_reg_scout[127..1])
    iu0_btb_hist_q <= iu0_btb_hist_reg_dout
    iu1_btb_hist_reg_scin <= cat(iu0_btb_hist_reg_scout[0], iu1_btb_hist_reg_scout[1])
    iu1_btb_hist_q <= iu1_btb_hist_reg_dout
    iu2_btb_hist_reg_scin <= cat(iu1_btb_hist_reg_scout[0], iu2_btb_hist_reg_scout[1])
    iu2_btb_hist_q <= iu2_btb_hist_reg_dout
    gshare_reg_scin <= cat(iu2_btb_hist_reg_scout[0], gshare_reg_scout[15..1])
    gshare_q <= gshare_reg_dout
    gshare_shift0_reg_scin <= cat(gshare_reg_scout[0], gshare_shift0_reg_scout[4..1])
    gshare_shift0_q <= gshare_shift0_reg_dout
    cp_gshare_reg_scin <= cat(gshare_shift0_reg_scout[0], cp_gshare_reg_scout[15..1])
    cp_gshare_q <= cp_gshare_reg_dout
    cp_gs_count_reg_scin <= cat(cp_gshare_reg_scout[0], cp_gs_count_reg_scout[1])
    cp_gs_count_q <= cp_gs_count_reg_dout
    cp_gs_taken_reg_scin <= cp_gs_count_reg_scout[0]
    iu1_gs_pos_reg_scin <= cat(cp_gs_taken_reg_scout, iu1_gs_pos_reg_scout[2..1])
    iu1_gs_pos_q <= iu1_gs_pos_reg_dout
    iu2_gs_pos_reg_scin <= cat(iu1_gs_pos_reg_scout[0], iu2_gs_pos_reg_scout[2..1])
    iu2_gs_pos_q <= iu2_gs_pos_reg_dout
    iu3_gs_pos_reg_scin <= cat(iu2_gs_pos_reg_scout[0], iu3_gs_pos_reg_scout[2..1])
    iu3_gs_pos_q <= iu3_gs_pos_reg_dout
    iu1_gshare_reg_scin <= cat(iu3_gs_pos_reg_scout[0], iu1_gshare_reg_scout[9..1])
    iu1_gshare_q <= iu1_gshare_reg_dout
    iu2_gshare_reg_scin <= cat(iu1_gshare_reg_scout[0], iu2_gshare_reg_scout[9..1])
    iu2_gshare_q <= iu2_gshare_reg_dout
    iu3_bh_reg_scin <= cat(iu2_gshare_reg_scout[0], iu3_bh_reg_scout[1])
    iu3_bh_q <= iu3_bh_reg_dout
    iu3_lk_reg_scin <= iu3_bh_reg_scout[0]
    iu3_aa_reg_scin <= iu3_lk_reg_scout
    iu3_b_reg_scin <= iu3_aa_reg_scout
    iu3_bclr_reg_scin <= iu3_b_reg_scout
    iu3_bcctr_reg_scin <= iu3_bclr_reg_scout
    iu3_opcode_reg_scin <= cat(iu3_bcctr_reg_scout, iu3_opcode_reg_scout[5..1])
    iu3_opcode_q <= iu3_opcode_reg_dout
    iu3_bo_reg_scin <= cat(iu3_opcode_reg_scout[0], iu3_bo_reg_scout[4..1])
    iu3_bo_q <= iu3_bo_reg_dout
    iu3_bi_reg_scin <= cat(iu3_bo_reg_scout[0], iu3_bi_reg_scout[4..1])
    iu3_bi_q <= iu3_bi_reg_dout
    iu3_tar_reg_scin <= cat(iu3_bi_reg_scout[0], iu3_tar_reg_scout[23..1])
    iu3_tar_q <= iu3_tar_reg_dout
    iu3_ifar_reg_scin <= cat(iu3_tar_reg_scout[0], iu3_ifar_reg_scout[19..1])
    iu3_ifar_q <= iu3_ifar_reg_dout
    iu3_ifar_pri_reg_scin <= cat(iu3_ifar_reg_scout[0], iu3_ifar_pri_reg_scout[1])
    iu3_ifar_pri_q <= iu3_ifar_pri_reg_dout
    iu3_pr_val_reg_scin <= iu3_ifar_pri_reg_scout[0]
    iu3_lnk_reg_scin <= cat(iu3_pr_val_reg_scout, iu3_lnk_reg_scout[19..1])
    iu3_btb_reg_scin <= cat(iu3_lnk_reg_scout[0], iu3_btb_reg_scout[19..1])
    iu3_val_reg_scin <= cat(iu3_nfg_reg_scout[0], iu3_val_reg_scout[3..1])
    iu3_val_q <= iu3_val_reg_dout
    iu3_0_instr_reg_act <= iu3_instr_act[3]
    iu3_0_instr_reg_scin <= cat(iu3_val_reg_scout[0], iu3_0_instr_reg_scout[60..1])
    iu3_1_instr_reg_act <= iu3_instr_act[2]
    iu3_1_instr_reg_scin <= cat(iu3_0_instr_reg_scout[0], iu3_1_instr_reg_scout[60..1])
    iu3_2_instr_reg_act <= iu3_instr_act[1]
    iu3_2_instr_reg_scin <= cat(iu3_1_instr_reg_scout[0], iu3_2_instr_reg_scout[60..1])
    iu3_3_instr_reg_act <= iu3_instr_act[0]
    iu3_3_instr_reg_scin <= cat(iu3_2_instr_reg_scout[0], iu3_3_instr_reg_scout[60..1])
    iu3_btb_redirect_reg_scin <= iu3_3_instr_reg_scout[0]
    iu3_btb_misdirect_reg_scin <= iu3_btb_redirect_reg_scout
    iu3_btb_link_reg_scin <= iu3_btb_misdirect_reg_scout
    iu3_nfg_reg_scin <= cat(iu3_btb_reg_scout[0], iu3_nfg_reg_scout[19..1])
    iu3_nfg_q <= iu3_nfg_reg_dout
    iu4_redirect_ifar_reg_scin <= cat(iu3_btb_link_reg_scout, iu4_redirect_ifar_reg_scout[19..1])
    iu4_redirect_ifar_q <= iu4_redirect_ifar_reg_dout
    iu4_redirect_reg_scin <= iu4_redirect_ifar_reg_scout[0]
    iu4_ls_push_reg_scin <= iu4_redirect_reg_scout
    iu4_ls_pop_reg_scin <= iu4_ls_push_reg_scout
    iu4_ifar_reg_scin <= cat(iu4_ls_pop_reg_scout, iu4_ifar_reg_scout[19..1])
    iu4_ifar_q <= iu4_ifar_reg_dout
    iu5_ls_t0_ptr_reg_scin <= cat(scan_in[0], iu5_ls_t0_ptr_reg_scout[7..1])
    iu5_ls_t0_ptr_q <= iu5_ls_t0_ptr_reg_dout
    iu5_ls_t00_reg_act <= iu5_ls_t0_act[7]
    iu5_ls_t00_reg_scin <= cat(iu5_ls_t0_ptr_reg_scout[0], iu5_ls_t00_reg_scout[19..1])
    iu5_ls_t00_q <= iu5_ls_t00_reg_dout
    iu5_ls_t01_reg_act <= iu5_ls_t0_act[6]
    iu5_ls_t01_reg_scin <= cat(iu5_ls_t00_reg_scout[0], iu5_ls_t01_reg_scout[19..1])
    iu5_ls_t01_q <= iu5_ls_t01_reg_dout
    iu5_ls_t02_reg_act <= iu5_ls_t0_act[5]
    iu5_ls_t02_reg_scin <= cat(iu5_ls_t01_reg_scout[0], iu5_ls_t02_reg_scout[19..1])
    iu5_ls_t02_q <= iu5_ls_t02_reg_dout
    iu5_ls_t03_reg_act <= iu5_ls_t0_act[4]
    iu5_ls_t03_reg_scin <= cat(iu5_ls_t02_reg_scout[0], iu5_ls_t03_reg_scout[19..1])
    iu5_ls_t03_q <= iu5_ls_t03_reg_dout
    iu5_ls_t04_reg_act <= iu5_ls_t0_act[3]
    iu5_ls_t04_reg_scin <= cat(iu5_ls_t03_reg_scout[0], iu5_ls_t04_reg_scout[19..1])
    iu5_ls_t04_q <= iu5_ls_t04_reg_dout
    iu5_ls_t05_reg_act <= iu5_ls_t0_act[2]
    iu5_ls_t05_reg_scin <= cat(iu5_ls_t04_reg_scout[0], iu5_ls_t05_reg_scout[19..1])
    iu5_ls_t05_q <= iu5_ls_t05_reg_dout
    iu5_ls_t06_reg_act <= iu5_ls_t0_act[1]
    iu5_ls_t06_reg_scin <= cat(iu5_ls_t05_reg_scout[0], iu5_ls_t06_reg_scout[19..1])
    iu5_ls_t06_q <= iu5_ls_t06_reg_dout
    iu5_ls_t07_reg_act <= iu5_ls_t0_act[0]
    iu5_ls_t07_reg_scin <= cat(iu5_ls_t06_reg_scout[0], iu5_ls_t07_reg_scout[19..1])
    iu5_ls_t07_q <= iu5_ls_t07_reg_dout
    ex6_ls_t00_reg_act <= ex6_ls_t0_act[7]
    ex6_ls_t00_reg_scin <= cat(iu5_ls_t07_reg_scout[0], ex6_ls_t00_reg_scout[19..1])
    ex6_ls_t00_q <= ex6_ls_t00_reg_dout
    ex6_ls_t01_reg_act <= ex6_ls_t0_act[6]
    ex6_ls_t01_reg_scin <= cat(ex6_ls_t00_reg_scout[0], ex6_ls_t01_reg_scout[19..1])
    ex6_ls_t01_q <= ex6_ls_t01_reg_dout
    ex6_ls_t02_reg_act <= ex6_ls_t0_act[5]
    ex6_ls_t02_reg_scin <= cat(ex6_ls_t01_reg_scout[0], ex6_ls_t02_reg_scout[19..1])
    ex6_ls_t02_q <= ex6_ls_t02_reg_dout
    ex6_ls_t03_reg_act <= ex6_ls_t0_act[4]
    ex6_ls_t03_reg_scin <= cat(ex6_ls_t02_reg_scout[0], ex6_ls_t03_reg_scout[19..1])
    ex6_ls_t03_q <= ex6_ls_t03_reg_dout
    ex6_ls_t04_reg_act <= ex6_ls_t0_act[3]
    ex6_ls_t04_reg_scin <= cat(ex6_ls_t03_reg_scout[0], ex6_ls_t04_reg_scout[19..1])
    ex6_ls_t04_q <= ex6_ls_t04_reg_dout
    ex6_ls_t05_reg_act <= ex6_ls_t0_act[2]
    ex6_ls_t05_reg_scin <= cat(ex6_ls_t04_reg_scout[0], ex6_ls_t05_reg_scout[19..1])
    ex6_ls_t05_q <= ex6_ls_t05_reg_dout
    ex6_ls_t06_reg_act <= ex6_ls_t0_act[1]
    ex6_ls_t06_reg_scin <= cat(ex6_ls_t05_reg_scout[0], ex6_ls_t06_reg_scout[19..1])
    ex6_ls_t06_q <= ex6_ls_t06_reg_dout
    ex6_ls_t07_reg_act <= ex6_ls_t0_act[0]
    ex6_ls_t07_reg_scin <= cat(ex6_ls_t06_reg_scout[0], ex6_ls_t07_reg_scout[19..1])
    ex6_ls_t07_q <= ex6_ls_t07_reg_dout
    ex5_val_reg_scin <= ex6_ls_t07_reg_scout[0]
    ex5_ifar_reg_scin <= cat(ex5_val_reg_scout, ex5_ifar_reg_scout[19..1])
    ex5_ifar_q <= ex5_ifar_reg_dout
    ex5_bh_update_reg_scin <= ex5_ifar_reg_scout[0]
    ex5_gshare_reg_scin <= cat(ex5_bh_update_reg_scout, ex5_gshare_reg_scout[9..1])
    ex5_gshare_q <= ex5_gshare_reg_dout
    ex5_bh0_hist_reg_scin <= cat(ex5_gshare_reg_scout[0], ex5_bh0_hist_reg_scout[1])
    ex5_bh0_hist_q <= ex5_bh0_hist_reg_dout
    ex5_bh1_hist_reg_scin <= cat(ex5_bh0_hist_reg_scout[0], ex5_bh1_hist_reg_scout[1])
    ex5_bh1_hist_q <= ex5_bh1_hist_reg_dout
    ex5_bh2_hist_reg_scin <= cat(ex5_bh1_hist_reg_scout[0], ex5_bh2_hist_reg_scout[1])
    ex5_bh2_hist_q <= ex5_bh2_hist_reg_dout
    ex5_br_pred_reg_scin <= ex5_bh2_hist_reg_scout[0]
    ex5_br_taken_reg_scin <= ex5_bta_reg_scout[0]
    ex5_bcctr_reg_scin <= ex5_br_pred_reg_scout
    ex5_bclr_reg_scin <= ex5_ls_ptr_reg_scout[0]
    ex5_getNIA_reg_scin <= ex5_bclr_reg_scout
    ex5_lk_reg_scin <= ex5_group_reg_scout
    ex5_bh_reg_scin <= cat(ex5_lk_reg_scout, ex5_bh_reg_scout[1])
    ex5_bh_q <= ex5_bh_reg_dout
    ex5_bta_reg_scin <= cat(ex5_bcctr_reg_scout, ex5_bta_reg_scout[19..1])
    ex5_bta_q <= ex5_bta_reg_dout
    ex5_ls_ptr_reg_scin <= cat(ex5_br_taken_reg_scout, ex5_ls_ptr_reg_scout[7..1])
    ex5_ls_ptr_q <= ex5_ls_ptr_reg_dout
    ex5_btb_hist_reg_scin <= cat(ex5_flush_reg_scout, ex5_btb_hist_reg_scout[1])
    ex5_btb_hist_q <= ex5_btb_hist_reg_dout
    ex5_btb_entry_reg_scin <= ex5_btb_hist_reg_scout[0]
    ex5_btb_repl_reg_scin <= cat(ex5_btb_entry_reg_scout, ex5_btb_repl_reg_scout[127..1])
    ex5_btb_repl_q <= ex5_btb_repl_reg_dout
    ex5_ls_push_reg_scin <= ex5_bh_reg_scout[0]
    ex5_ls_pop_reg_scin <= ex5_ls_push_reg_scout
    ex5_group_reg_scin <= ex5_getNIA_reg_scout
    ex5_flush_reg_scin <= ex5_ls_pop_reg_scout
    ex6_ls_t0_ptr_reg_scin <= cat(ex5_btb_repl_reg_scout[0], ex6_ls_t0_ptr_reg_scout[7..1])
    ex6_ls_t0_ptr_q <= ex6_ls_t0_ptr_reg_dout
    bp_config_reg_scin <= cat(ex6_ls_t0_ptr_reg_scout[0], bp_config_reg_scout[6..1])
    bp_config_q <= bp_config_reg_dout
    br_iu_gshare_reg_scin <= cat(bp_config_reg_scout[0], br_iu_gshare_reg_scout[17..1])
    br_iu_gshare_q <= br_iu_gshare_reg_dout
    br_iu_ls_ptr_reg_scin <= cat(br_iu_gshare_reg_scout[0], br_iu_ls_ptr_reg_scout[7..1])
    br_iu_ls_ptr_q <= br_iu_ls_ptr_reg_dout
    br_iu_ls_data_reg_scin <= cat(br_iu_ls_ptr_reg_scout[0], br_iu_ls_data_reg_scout[19..1])
    br_iu_ls_data_q <= br_iu_ls_data_reg_dout
    br_iu_ls_update_reg_scin <= br_iu_ls_data_reg_scout[0]
    br_iu_redirect_reg_scin <= br_iu_ls_update_reg_scout
    cp_flush_reg_scin <= br_iu_redirect_reg_scout
    iu_flush_reg_scin <= cp_flush_reg_scout
    bcache_data0_reg_act <= bcache_shift_7_7
    bcache_data0_reg_scin <= cat(iu_flush_reg_scout, bcache_data0_reg_scout[15..1])
    bcache_data0_q <= bcache_data0_reg_dout
    bcache_data1_reg_act <= bcache_shift_6_6
    bcache_data1_reg_scin <= cat(bcache_data0_reg_scout[0], bcache_data1_reg_scout[15..1])
    bcache_data1_q <= bcache_data1_reg_dout
    bcache_data2_reg_act <= bcache_shift_5_5
    bcache_data2_reg_scin <= cat(bcache_data1_reg_scout[0], bcache_data2_reg_scout[15..1])
    bcache_data2_q <= bcache_data2_reg_dout
    bcache_data3_reg_act <= bcache_shift_4_4
    bcache_data3_reg_scin <= cat(bcache_data2_reg_scout[0], bcache_data3_reg_scout[15..1])
    bcache_data3_q <= bcache_data3_reg_dout
    bcache_data4_reg_act <= bcache_shift_3_3
    bcache_data4_reg_scin <= cat(bcache_data3_reg_scout[0], bcache_data4_reg_scout[15..1])
    bcache_data4_q <= bcache_data4_reg_dout
    bcache_data5_reg_act <= bcache_shift_2_2
    bcache_data5_reg_scin <= cat(bcache_data4_reg_scout[0], bcache_data5_reg_scout[15..1])
    bcache_data5_q <= bcache_data5_reg_dout
    bcache_data6_reg_act <= bcache_shift_1_1
    bcache_data6_reg_scin <= cat(bcache_data5_reg_scout[0], bcache_data6_reg_scout[15..1])
    bcache_data6_q <= bcache_data6_reg_dout
    bcache_data7_reg_act <= bcache_shift_0_0
    bcache_data7_reg_scin <= cat(bcache_data6_reg_scout[0], bcache_data7_reg_scout[15..1])
    bcache_data7_q <= bcache_data7_reg_dout
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_sg_2)
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[1]
    perv_1to0_reg_din <= cat(pc_iu_func_sl_thold_1, pc_iu_sg_1)
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[1]
    _bp_config_d_0_0_81 = (((((xu_iu_msr_de | xu_iu_dbcr0_icmp) | xu_iu_dbcr0_brt) | xu_iu_iac1_en) | xu_iu_iac2_en) | xu_iu_iac3_en)
    bp_config_d_0_0 <= ((((_bp_config_d_0_0_81 | xu_iu_iac4_en) | lq_iu_spr_dbcr3_ivc) | xu_iu_single_instr_mode) | spr_single_issue)
    bp_config_d <= cat(spr_bp_config, bp_config_d_0_0)
    ex5_ls_ptr_d_0_0 <= (cp_bp_ls_ptr == lit(7, width: 3))
    ex5_ls_ptr_d_1_1 <= (cp_bp_ls_ptr == lit(6, width: 3))
    ex5_ls_ptr_d_2_2 <= (cp_bp_ls_ptr == lit(5, width: 3))
    ex5_ls_ptr_d_3_3 <= (cp_bp_ls_ptr == lit(4, width: 3))
    ex5_ls_ptr_d_4_4 <= (cp_bp_ls_ptr == lit(3, width: 3))
    ex5_ls_ptr_d_5_5 <= (cp_bp_ls_ptr == lit(2, width: 3))
    ex5_ls_ptr_d_6_6 <= (cp_bp_ls_ptr == lit(1, width: 3))
    ex5_ls_ptr_d_7_7 <= (cp_bp_ls_ptr == lit(0, width: 3))
    ex5_ls_ptr_d <= cat(
      ex5_ls_ptr_d_7_7, ex5_ls_ptr_d_6_6, ex5_ls_ptr_d_5_5, ex5_ls_ptr_d_4_4, ex5_ls_ptr_d_3_3,
      ex5_ls_ptr_d_2_2, ex5_ls_ptr_d_1_1, ex5_ls_ptr_d_0_0
    )
    br_iu_ls_ptr_d_0_0 <= (br_iu_ls_ptr == lit(7, width: 3))
    br_iu_ls_ptr_d_1_1 <= (br_iu_ls_ptr == lit(6, width: 3))
    br_iu_ls_ptr_d_2_2 <= (br_iu_ls_ptr == lit(5, width: 3))
    br_iu_ls_ptr_d_3_3 <= (br_iu_ls_ptr == lit(4, width: 3))
    br_iu_ls_ptr_d_4_4 <= (br_iu_ls_ptr == lit(3, width: 3))
    br_iu_ls_ptr_d_5_5 <= (br_iu_ls_ptr == lit(2, width: 3))
    br_iu_ls_ptr_d_6_6 <= (br_iu_ls_ptr == lit(1, width: 3))
    br_iu_ls_ptr_d_7_7 <= (br_iu_ls_ptr == lit(0, width: 3))
    br_iu_ls_ptr_d <= cat(
      br_iu_ls_ptr_d_7_7, br_iu_ls_ptr_d_6_6, br_iu_ls_ptr_d_5_5, br_iu_ls_ptr_d_4_4,
      br_iu_ls_ptr_d_3_3, br_iu_ls_ptr_d_2_2, br_iu_ls_ptr_d_1_1, br_iu_ls_ptr_d_0_0
    )
    ex5_bh_wr_act_0_0 <= (ex5_ifar_q[1..0] == lit(3, width: 2))
    ex5_bh_wr_act_1_1 <= (ex5_ifar_q[1..0] == lit(2, width: 2))
    ex5_bh_wr_act_2_2 <= (ex5_ifar_q[1..0] == lit(1, width: 2))
    ex5_bh_wr_act_3_3 <= (ex5_ifar_q[1..0] == lit(0, width: 2))
    ex5_bh_wr_act <= cat(ex5_bh_wr_act_3_3, ex5_bh_wr_act_2_2, ex5_bh_wr_act_1_1, ex5_bh_wr_act_0_0)
    bcache_hit_0_0 <= ((ex5_val_q & ex5_bh_update_q) & (bcache_data7_q[15..4] == bcache_wr_addr))
    bcache_hit_1_1 <= ((ex5_val_q & ex5_bh_update_q) & (bcache_data6_q[15..4] == bcache_wr_addr))
    bcache_hit_2_2 <= ((ex5_val_q & ex5_bh_update_q) & (bcache_data5_q[15..4] == bcache_wr_addr))
    bcache_hit_3_3 <= ((ex5_val_q & ex5_bh_update_q) & (bcache_data4_q[15..4] == bcache_wr_addr))
    bcache_hit_4_4 <= ((ex5_val_q & ex5_bh_update_q) & (bcache_data3_q[15..4] == bcache_wr_addr))
    bcache_hit_5_5 <= ((ex5_val_q & ex5_bh_update_q) & (bcache_data2_q[15..4] == bcache_wr_addr))
    bcache_hit_6_6 <= ((ex5_val_q & ex5_bh_update_q) & (bcache_data1_q[15..4] == bcache_wr_addr))
    bcache_hit_7_7 <= ((ex5_val_q & ex5_bh_update_q) & (bcache_data0_q[15..4] == bcache_wr_addr))
    bcache_hit <= cat(
      bcache_hit_7_7, bcache_hit_6_6, bcache_hit_5_5, bcache_hit_4_4, bcache_hit_3_3, bcache_hit_2_2,
      bcache_hit_1_1, bcache_hit_0_0
    )
    bcache_shift_0_0 <= (ex5_val_q & ex5_bh_update_q)
    bcache_shift_1_1 <= ((ex5_val_q & ex5_bh_update_q) & (~bcache_hit_0_0))
    bcache_shift_2_2 <= ((ex5_val_q & ex5_bh_update_q) & (~reduce_or(cat(bcache_hit_1_1, bcache_hit_0_0))))
    bcache_shift_3_3 <= ((ex5_val_q & ex5_bh_update_q) & (~reduce_or(cat(bcache_hit_2_2, bcache_hit_1_1, bcache_hit_0_0))))
    bcache_shift_4_4 <= ((ex5_val_q & ex5_bh_update_q) & (~reduce_or(cat(bcache_hit_3_3, bcache_hit_2_2, bcache_hit_1_1, bcache_hit_0_0))))
    _bcache_shift_5_5_82 = (~reduce_or(cat(bcache_hit_4_4, bcache_hit_3_3, bcache_hit_2_2, bcache_hit_1_1, bcache_hit_0_0)))
    bcache_shift_5_5 <= ((ex5_val_q & ex5_bh_update_q) & _bcache_shift_5_5_82)
    _bcache_shift_6_6_83 = cat(
      bcache_hit_5_5, bcache_hit_4_4, bcache_hit_3_3, bcache_hit_2_2, bcache_hit_1_1, bcache_hit_0_0
    )
    bcache_shift_6_6 <= ((ex5_val_q & ex5_bh_update_q) & (~reduce_or(_bcache_shift_6_6_83)))
    _bcache_shift_7_7_84 = cat(
      bcache_hit_6_6, bcache_hit_5_5, bcache_hit_4_4, bcache_hit_3_3, bcache_hit_2_2, bcache_hit_1_1,
      bcache_hit_0_0
    )
    bcache_shift_7_7 <= ((ex5_val_q & ex5_bh_update_q) & (~reduce_or(_bcache_shift_7_7_84)))
    bcache_shift <= cat(
      bcache_shift_7_7, bcache_shift_6_6, bcache_shift_5_5, bcache_shift_4_4, bcache_shift_3_3,
      bcache_shift_2_2, bcache_shift_1_1, bcache_shift_0_0
    )
    _gshare_d_5_0_85 = mux(iu3_gs_pos[0], cat(gshare_q[5..2], iu3_gs_count), mux(iu0_val, cat(gshare_q[1..0], gshare_q[5..2]), gshare_q[5..0]))
    _gshare_d_5_0_86 = mux(iu3_gs_pos[2], cat(iu3_gs_count, gshare_q[3..0]), mux(iu3_gs_pos[1], cat(gshare_q[5..4], iu3_gs_count, gshare_q[1..0]), _gshare_d_5_0_85))
    _gshare_d_5_0_87 = mux((iu0_val & iu3_gs_pos[1]), cat(gshare_q[1..0], gshare_q[5..4], iu3_gs_count), mux((iu0_val & iu3_gs_pos[0]), cat(iu3_gs_count, gshare_q[5..2]), _gshare_d_5_0_86))
    _gshare_d_5_0_88 = mux((iu0_val & iu3_gs_pos[2]), cat(gshare_q[1..0], iu3_gs_count, gshare_q[3..2]), _gshare_d_5_0_87)
    _gshare_d_5_0_89 = mux((iu2_redirect & iu2_gs_pos_q[2]), gshare_q[5..0], mux((iu2_redirect & iu2_gs_pos_q[1]), cat(gshare_q[3..0], gshare_q[5..4]), _gshare_d_5_0_88))
    _gshare_d_5_0_90 = mux((iu2_redirect & iu3_gs_pos[0]), cat(gshare_q[3..2], iu3_gs_count, gshare_q[5..4]), _gshare_d_5_0_89)
    _gshare_d_5_0_91 = mux((iu2_redirect & iu3_gs_pos[1]), cat(gshare_q[5..4], iu3_gs_count, gshare_q[1..0]), _gshare_d_5_0_90)
    _gshare_d_5_0_92 = mux((iu3_redirect & iu3_gs_pos[1]), cat(iu3_gs_count, gshare_q[1..0], gshare_q[5..4]), mux((iu3_redirect & iu3_gs_pos[0]), cat(iu3_gs_count, gshare_q[5..2]), _gshare_d_5_0_91))
    _gshare_d_5_0_93 = mux(br_iu_redirect_q, br_iu_gshare_q[7..2], mux((iu3_redirect & iu3_gs_pos[2]), cat(iu3_gs_count, gshare_q[3..0]), _gshare_d_5_0_92))
    gshare_d_5_0 <= mux(ex5_repair, cp_gshare_d_5_0, _gshare_d_5_0_93)
    _gshare_d_12_6_94 = mux((iu0_val & (iu3_gs_count_next == lit(1, width: 2))), cat(gshare_q[13], gshare_q[12..7]), gshare_q[12..6])
    _gshare_d_12_6_95 = mux((iu0_val & (iu3_gs_count_next == lit(2, width: 2))), cat(gshare_q[13], lit(0, width: 1), gshare_q[12..8]), _gshare_d_12_6_94)
    _gshare_d_12_6_96 = mux((iu0_val & (iu3_gs_count_next == lit(3, width: 2))), cat(gshare_q[13], lit(0, width: 2), gshare_q[12..9]), _gshare_d_12_6_95)
    _gshare_d_12_6_97 = mux((br_iu_redirect_q == lit(1, width: 1)), br_iu_gshare_q[14..8], mux(iu3_redirect, iu2_gshare_q[6..0], mux(iu2_redirect, iu1_gshare_q[6..0], _gshare_d_12_6_96)))
    gshare_d_12_6 <= mux((ex5_repair == lit(1, width: 1)), cp_gshare_d_12_6, _gshare_d_12_6_97)
    _gshare_d_15_13_98 = mux(iu2_redirect, cat(lit(1, width: 1), iu1_gshare_q[8..7]), mux(iu0_val, cat(lit(0, width: 1), gshare_q[15..14]), gshare_q[15..13]))
    _gshare_d_15_13_99 = mux(br_iu_redirect_q, br_iu_gshare_q[17..15], mux(iu3_redirect, cat(iu3_pr_val_q, iu2_gshare_q[8..7]), _gshare_d_15_13_98))
    gshare_d_15_13 <= mux(ex5_repair, cp_gshare_d_15_13, _gshare_d_15_13_99)
    gshare_d <= cat(gshare_d_15_13, gshare_d_12_6, gshare_d_5_0)
    iu3_gs_counts_1_0 <= mux(iu3_gs_pos[2], gshare_q[5..4], mux(iu3_gs_pos[1], gshare_q[3..2], mux(iu3_gs_pos[0], gshare_q[1..0], lit(0, width: 2))))
    iu3_gs_counts_3_2 <= mux(iu3_gs_pos[2], gshare_q[1..0], mux(iu3_gs_pos[1], gshare_q[5..4], mux(iu3_gs_pos[0], gshare_q[3..2], lit(0, width: 2))))
    iu3_gs_counts_5_4 <= mux(iu3_gs_pos[2], gshare_q[3..2], mux(iu3_gs_pos[1], gshare_q[1..0], mux(iu3_gs_pos[0], gshare_q[5..4], lit(0, width: 2))))
    iu3_gs_counts <= cat(iu3_gs_counts_5_4, iu3_gs_counts_3_2, iu3_gs_counts_1_0)
    cp_gshare_d_5_0 <= mux(cp_gs_group, cat(cp_gs_count, cp_gshare_q[5..2]), cp_gshare_q[5..0])
    _cp_gshare_d_12_6_100 = mux((cp_gs_group & (cp_gshare_q[1..0] == lit(1, width: 2))), cat(cp_gshare_q[13], cp_gshare_q[11..6]), cp_gshare_q[12..6])
    _cp_gshare_d_12_6_101 = mux((cp_gs_group & (cp_gshare_q[1..0] == lit(2, width: 2))), cat(cp_gshare_q[13], lit(0, width: 1), cp_gshare_q[10..6]), _cp_gshare_d_12_6_100)
    cp_gshare_d_12_6 <= mux((cp_gs_group & (cp_gshare_q[1..0] == lit(3, width: 2))), cat(cp_gshare_q[13], lit(0, width: 2), cp_gshare_q[9..6]), _cp_gshare_d_12_6_101)
    cp_gshare_d_15_13 <= mux(cp_gs_group, cat(cp_gs_taken, cp_gshare_q[15..14]), cp_gshare_q[15..13])
    cp_gshare_d <= cat(cp_gshare_d_15_13, cp_gshare_d_12_6, cp_gshare_d_5_0)
    iu3_bd_0_0 <= iu3_tar_q[0]
    iu3_bd_1_1 <= iu3_tar_q[1]
    iu3_bd_2_2 <= iu3_tar_q[2]
    iu3_bd_3_3 <= iu3_tar_q[3]
    iu3_bd_4_4 <= iu3_tar_q[4]
    iu3_bd_5_5 <= iu3_tar_q[5]
    iu3_bd_6_6 <= iu3_tar_q[6]
    iu3_bd_7_7 <= iu3_tar_q[7]
    iu3_bd_8_8 <= iu3_tar_q[8]
    iu3_bd_9_9 <= iu3_tar_q[9]
    iu3_bd_10_10 <= iu3_tar_q[10]
    iu3_bd_11_11 <= iu3_tar_q[11]
    iu3_bd_12_12 <= iu3_tar_q[12]
    iu3_bd_13_13 <= iu3_tar_q[13]
    iu3_bd_14_14 <= iu3_tar_q[13]
    iu3_bd_15_15 <= iu3_tar_q[13]
    iu3_bd_16_16 <= iu3_tar_q[13]
    iu3_bd_17_17 <= iu3_tar_q[13]
    iu3_bd_18_18 <= iu3_tar_q[13]
    iu3_bd_19_19 <= iu3_tar_q[13]
    iu3_bd <= cat(
      iu3_bd_19_19, iu3_bd_18_18, iu3_bd_17_17, iu3_bd_16_16, iu3_bd_15_15, iu3_bd_14_14,
      iu3_bd_13_13, iu3_bd_12_12, iu3_bd_11_11, iu3_bd_10_10, iu3_bd_9_9, iu3_bd_8_8, iu3_bd_7_7,
      iu3_bd_6_6, iu3_bd_5_5, iu3_bd_4_4, iu3_bd_3_3, iu3_bd_2_2, iu3_bd_1_1, iu3_bd_0_0
    )
    iu3_li_0_0 <= iu3_tar_q[0]
    iu3_li_1_1 <= iu3_tar_q[1]
    iu3_li_2_2 <= iu3_tar_q[2]
    iu3_li_3_3 <= iu3_tar_q[3]
    iu3_li_4_4 <= iu3_tar_q[4]
    iu3_li_5_5 <= iu3_tar_q[5]
    iu3_li_6_6 <= iu3_tar_q[6]
    iu3_li_7_7 <= iu3_tar_q[7]
    iu3_li_8_8 <= iu3_tar_q[8]
    iu3_li_9_9 <= iu3_tar_q[9]
    iu3_li_10_10 <= iu3_tar_q[10]
    iu3_li_11_11 <= iu3_tar_q[11]
    iu3_li_12_12 <= iu3_tar_q[12]
    iu3_li_13_13 <= iu3_tar_q[13]
    iu3_li_14_14 <= iu3_tar_q[14]
    iu3_li_15_15 <= iu3_tar_q[15]
    iu3_li_16_16 <= iu3_tar_q[16]
    iu3_li_17_17 <= iu3_tar_q[17]
    iu3_li_18_18 <= iu3_tar_q[18]
    iu3_li_19_19 <= iu3_tar_q[19]
    iu3_li <= cat(
      iu3_li_19_19, iu3_li_18_18, iu3_li_17_17, iu3_li_16_16, iu3_li_15_15, iu3_li_14_14,
      iu3_li_13_13, iu3_li_12_12, iu3_li_11_11, iu3_li_10_10, iu3_li_9_9, iu3_li_8_8, iu3_li_7_7,
      iu3_li_6_6, iu3_li_5_5, iu3_li_4_4, iu3_li_3_3, iu3_li_2_2, iu3_li_1_1, iu3_li_0_0
    )
    iu3_val_d_0_0 <= (((~iu2_flush) & ic_bp_iu2_val[0]) & (ic_bp_iu2_error[2] | (((~iu2_br_pred[3]) & (~iu2_br_pred[2])) & (~iu2_br_pred[1]))))
    iu3_val_d_1_1 <= (((~iu2_flush) & ic_bp_iu2_val[1]) & (ic_bp_iu2_error[2] | ((~iu2_br_pred[3]) & (~iu2_br_pred[2]))))
    iu3_val_d_2_2 <= (((~iu2_flush) & ic_bp_iu2_val[2]) & (ic_bp_iu2_error[2] | (~iu2_br_pred[3])))
    iu3_val_d_3_3 <= ((~iu2_flush) & ic_bp_iu2_val[3])
    iu3_val_d <= cat(iu3_val_d_3_3, iu3_val_d_2_2, iu3_val_d_1_1, iu3_val_d_0_0)
    iu3_0_instr_d_2_2 <= iu2_btb_entry_3_3
    iu3_0_instr_d_3_3 <= (iu2_fuse[3] & (~ic_bp_iu2_error[2]))
    iu3_0_instr_d_4_4 <= ((iu2_uc[3] | ic_bp_iu2_2ucode) & (~ic_bp_iu2_error[2]))
    iu3_0_instr_d_27_27 <= (iu2_bh_update[3] & (~ic_bp_iu2_error[2]))
    iu3_0_instr_d_28_28 <= (iu2_br_pred[3] & (~ic_bp_iu2_error[2]))
    iu3_0_instr_d_60_29 <= mux((ic_bp_iu2_error[2] == lit(0, width: 1)), ic_bp_iu2_0_instr[35..4], xnop)
    iu3_0_instr_d <= cat(
      iu3_0_instr_d_60_29, iu3_0_instr_d_28_28, iu3_0_instr_d_27_27, iu2_0_bh0_hist, iu2_0_bh1_hist,
      iu2_0_bh2_hist, lit(0, width: 1), iu2_gshare_q, iu2_ls_ptr, ic_bp_iu2_error, iu3_0_instr_d_4_4,
      iu3_0_instr_d_3_3, iu3_0_instr_d_2_2, ic_bp_iu2_2ucode, lit(0, width: 1)
    )
    iu3_1_instr_d_2_2 <= iu2_btb_entry_2_2
    iu3_1_instr_d_3_3 <= (iu2_fuse[2] & (~ic_bp_iu2_error[2]))
    iu3_1_instr_d_4_4 <= (iu2_uc[2] & (~ic_bp_iu2_error[2]))
    iu3_1_instr_d_27_27 <= (iu2_bh_update[2] & (~ic_bp_iu2_error[2]))
    iu3_1_instr_d_28_28 <= (iu2_br_pred[2] & (~ic_bp_iu2_error[2]))
    iu3_1_instr_d_60_29 <= mux((ic_bp_iu2_error[2] == lit(0, width: 1)), ic_bp_iu2_1_instr[35..4], xnop)
    iu3_1_instr_d <= cat(
      iu3_1_instr_d_60_29, iu3_1_instr_d_28_28, iu3_1_instr_d_27_27, iu2_1_bh0_hist, iu2_1_bh1_hist,
      iu2_1_bh2_hist, lit(0, width: 1), iu2_gshare_q, iu2_ls_ptr, ic_bp_iu2_error, iu3_1_instr_d_4_4,
      iu3_1_instr_d_3_3, iu3_1_instr_d_2_2, ic_bp_iu2_2ucode, lit(0, width: 1)
    )
    iu3_2_instr_d_2_2 <= iu2_btb_entry_1_1
    iu3_2_instr_d_3_3 <= (iu2_fuse[1] & (~ic_bp_iu2_error[2]))
    iu3_2_instr_d_4_4 <= (iu2_uc[1] & (~ic_bp_iu2_error[2]))
    iu3_2_instr_d_27_27 <= (iu2_bh_update[1] & (~ic_bp_iu2_error[2]))
    iu3_2_instr_d_28_28 <= (iu2_br_pred[1] & (~ic_bp_iu2_error[2]))
    iu3_2_instr_d_60_29 <= mux((ic_bp_iu2_error[2] == lit(0, width: 1)), ic_bp_iu2_2_instr[35..4], xnop)
    iu3_2_instr_d <= cat(
      iu3_2_instr_d_60_29, iu3_2_instr_d_28_28, iu3_2_instr_d_27_27, iu2_2_bh0_hist, iu2_2_bh1_hist,
      iu2_2_bh2_hist, lit(0, width: 1), iu2_gshare_q, iu2_ls_ptr, ic_bp_iu2_error, iu3_2_instr_d_4_4,
      iu3_2_instr_d_3_3, iu3_2_instr_d_2_2, ic_bp_iu2_2ucode, lit(0, width: 1)
    )
    iu3_3_instr_d_2_2 <= iu2_btb_entry_0_0
    iu3_3_instr_d_3_3 <= (iu2_fuse[0] & (~ic_bp_iu2_error[2]))
    iu3_3_instr_d_4_4 <= (iu2_uc[0] & (~ic_bp_iu2_error[2]))
    iu3_3_instr_d_27_27 <= (iu2_bh_update[0] & (~ic_bp_iu2_error[2]))
    iu3_3_instr_d_28_28 <= (iu2_br_pred[0] & (~ic_bp_iu2_error[2]))
    iu3_3_instr_d_60_29 <= mux((ic_bp_iu2_error[2] == lit(0, width: 1)), ic_bp_iu2_3_instr[35..4], xnop)
    iu3_3_instr_d <= cat(
      iu3_3_instr_d_60_29, iu3_3_instr_d_28_28, iu3_3_instr_d_27_27, iu2_3_bh0_hist, iu2_3_bh1_hist,
      iu2_3_bh2_hist, lit(0, width: 1), iu2_gshare_q, iu2_ls_ptr, ic_bp_iu2_error, iu3_3_instr_d_4_4,
      iu3_3_instr_d_3_3, iu3_3_instr_d_2_2, ic_bp_iu2_2ucode, lit(0, width: 1)
    )
    iu2_btb_entry_0_0 <= ((ic_bp_iu2_ifar[19..2] == iu2_btb_tag[19..2]) & (iu2_btb_tag[1..0] == (ic_bp_iu2_ifar[1..0] + lit(3, width: 2)).resize(2)))
    iu2_btb_entry_1_1 <= ((ic_bp_iu2_ifar[19..2] == iu2_btb_tag[19..2]) & (iu2_btb_tag[1..0] == (ic_bp_iu2_ifar[1..0] + lit(2, width: 2)).resize(2)))
    iu2_btb_entry_2_2 <= ((ic_bp_iu2_ifar[19..2] == iu2_btb_tag[19..2]) & (iu2_btb_tag[1..0] == (ic_bp_iu2_ifar[1..0] + lit(1, width: 2)).resize(2)))
    iu2_btb_entry_3_3 <= ((ic_bp_iu2_ifar[19..2] == iu2_btb_tag[19..2]) & (iu2_btb_tag[1..0] == ic_bp_iu2_ifar[1..0]))
    iu2_btb_entry <= cat(iu2_btb_entry_3_3, iu2_btb_entry_2_2, iu2_btb_entry_1_1, iu2_btb_entry_0_0)
    ex5_btb_repl_d_1_0 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_63_id), ex5_btb_repl_new, ex5_btb_repl_q[1..0])
    ex5_btb_repl_d_3_2 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_62_id), ex5_btb_repl_new, ex5_btb_repl_q[3..2])
    ex5_btb_repl_d_5_4 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_61_id), ex5_btb_repl_new, ex5_btb_repl_q[5..4])
    ex5_btb_repl_d_7_6 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_60_id), ex5_btb_repl_new, ex5_btb_repl_q[7..6])
    ex5_btb_repl_d_9_8 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_59_id), ex5_btb_repl_new, ex5_btb_repl_q[9..8])
    ex5_btb_repl_d_11_10 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_58_id), ex5_btb_repl_new, ex5_btb_repl_q[11..10])
    ex5_btb_repl_d_13_12 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_57_id), ex5_btb_repl_new, ex5_btb_repl_q[13..12])
    ex5_btb_repl_d_15_14 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_56_id), ex5_btb_repl_new, ex5_btb_repl_q[15..14])
    ex5_btb_repl_d_17_16 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_55_id), ex5_btb_repl_new, ex5_btb_repl_q[17..16])
    ex5_btb_repl_d_19_18 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_54_id), ex5_btb_repl_new, ex5_btb_repl_q[19..18])
    ex5_btb_repl_d_21_20 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_53_id), ex5_btb_repl_new, ex5_btb_repl_q[21..20])
    ex5_btb_repl_d_23_22 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_52_id), ex5_btb_repl_new, ex5_btb_repl_q[23..22])
    ex5_btb_repl_d_25_24 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_51_id), ex5_btb_repl_new, ex5_btb_repl_q[25..24])
    ex5_btb_repl_d_27_26 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_50_id), ex5_btb_repl_new, ex5_btb_repl_q[27..26])
    ex5_btb_repl_d_29_28 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_49_id), ex5_btb_repl_new, ex5_btb_repl_q[29..28])
    ex5_btb_repl_d_31_30 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_48_id), ex5_btb_repl_new, ex5_btb_repl_q[31..30])
    ex5_btb_repl_d_33_32 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_47_id), ex5_btb_repl_new, ex5_btb_repl_q[33..32])
    ex5_btb_repl_d_35_34 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_46_id), ex5_btb_repl_new, ex5_btb_repl_q[35..34])
    ex5_btb_repl_d_37_36 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_45_id), ex5_btb_repl_new, ex5_btb_repl_q[37..36])
    ex5_btb_repl_d_39_38 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_44_id), ex5_btb_repl_new, ex5_btb_repl_q[39..38])
    ex5_btb_repl_d_41_40 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_43_id), ex5_btb_repl_new, ex5_btb_repl_q[41..40])
    ex5_btb_repl_d_43_42 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_42_id), ex5_btb_repl_new, ex5_btb_repl_q[43..42])
    ex5_btb_repl_d_45_44 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_41_id), ex5_btb_repl_new, ex5_btb_repl_q[45..44])
    ex5_btb_repl_d_47_46 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_40_id), ex5_btb_repl_new, ex5_btb_repl_q[47..46])
    ex5_btb_repl_d_49_48 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_39_id), ex5_btb_repl_new, ex5_btb_repl_q[49..48])
    ex5_btb_repl_d_51_50 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_38_id), ex5_btb_repl_new, ex5_btb_repl_q[51..50])
    ex5_btb_repl_d_53_52 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_37_id), ex5_btb_repl_new, ex5_btb_repl_q[53..52])
    ex5_btb_repl_d_55_54 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_36_id), ex5_btb_repl_new, ex5_btb_repl_q[55..54])
    ex5_btb_repl_d_57_56 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_35_id), ex5_btb_repl_new, ex5_btb_repl_q[57..56])
    ex5_btb_repl_d_59_58 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_34_id), ex5_btb_repl_new, ex5_btb_repl_q[59..58])
    ex5_btb_repl_d_61_60 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_33_id), ex5_btb_repl_new, ex5_btb_repl_q[61..60])
    ex5_btb_repl_d_63_62 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_32_id), ex5_btb_repl_new, ex5_btb_repl_q[63..62])
    ex5_btb_repl_d_65_64 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_31_id), ex5_btb_repl_new, ex5_btb_repl_q[65..64])
    ex5_btb_repl_d_67_66 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_30_id), ex5_btb_repl_new, ex5_btb_repl_q[67..66])
    ex5_btb_repl_d_69_68 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_29_id), ex5_btb_repl_new, ex5_btb_repl_q[69..68])
    ex5_btb_repl_d_71_70 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_28_id), ex5_btb_repl_new, ex5_btb_repl_q[71..70])
    ex5_btb_repl_d_73_72 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_27_id), ex5_btb_repl_new, ex5_btb_repl_q[73..72])
    ex5_btb_repl_d_75_74 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_26_id), ex5_btb_repl_new, ex5_btb_repl_q[75..74])
    ex5_btb_repl_d_77_76 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_25_id), ex5_btb_repl_new, ex5_btb_repl_q[77..76])
    ex5_btb_repl_d_79_78 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_24_id), ex5_btb_repl_new, ex5_btb_repl_q[79..78])
    ex5_btb_repl_d_81_80 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_23_id), ex5_btb_repl_new, ex5_btb_repl_q[81..80])
    ex5_btb_repl_d_83_82 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_22_id), ex5_btb_repl_new, ex5_btb_repl_q[83..82])
    ex5_btb_repl_d_85_84 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_21_id), ex5_btb_repl_new, ex5_btb_repl_q[85..84])
    ex5_btb_repl_d_87_86 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_20_id), ex5_btb_repl_new, ex5_btb_repl_q[87..86])
    ex5_btb_repl_d_89_88 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_19_id), ex5_btb_repl_new, ex5_btb_repl_q[89..88])
    ex5_btb_repl_d_91_90 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_18_id), ex5_btb_repl_new, ex5_btb_repl_q[91..90])
    ex5_btb_repl_d_93_92 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_17_id), ex5_btb_repl_new, ex5_btb_repl_q[93..92])
    ex5_btb_repl_d_95_94 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_16_id), ex5_btb_repl_new, ex5_btb_repl_q[95..94])
    ex5_btb_repl_d_97_96 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_15_id), ex5_btb_repl_new, ex5_btb_repl_q[97..96])
    ex5_btb_repl_d_99_98 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_14_id), ex5_btb_repl_new, ex5_btb_repl_q[99..98])
    ex5_btb_repl_d_101_100 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_13_id), ex5_btb_repl_new, ex5_btb_repl_q[101..100])
    ex5_btb_repl_d_103_102 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_12_id), ex5_btb_repl_new, ex5_btb_repl_q[103..102])
    ex5_btb_repl_d_105_104 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_11_id), ex5_btb_repl_new, ex5_btb_repl_q[105..104])
    ex5_btb_repl_d_107_106 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_10_id), ex5_btb_repl_new, ex5_btb_repl_q[107..106])
    ex5_btb_repl_d_109_108 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_9_id), ex5_btb_repl_new, ex5_btb_repl_q[109..108])
    ex5_btb_repl_d_111_110 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_8_id), ex5_btb_repl_new, ex5_btb_repl_q[111..110])
    ex5_btb_repl_d_113_112 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_7_id), ex5_btb_repl_new, ex5_btb_repl_q[113..112])
    ex5_btb_repl_d_115_114 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_6_id), ex5_btb_repl_new, ex5_btb_repl_q[115..114])
    ex5_btb_repl_d_117_116 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_5_id), ex5_btb_repl_new, ex5_btb_repl_q[117..116])
    ex5_btb_repl_d_119_118 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_4_id), ex5_btb_repl_new, ex5_btb_repl_q[119..118])
    ex5_btb_repl_d_121_120 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_3_id), ex5_btb_repl_new, ex5_btb_repl_q[121..120])
    ex5_btb_repl_d_123_122 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_2_id), ex5_btb_repl_new, ex5_btb_repl_q[123..122])
    ex5_btb_repl_d_125_124 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_1_id), ex5_btb_repl_new, ex5_btb_repl_q[125..124])
    ex5_btb_repl_d_127_126 <= mux((ex5_ifar_q[7..2] == xhdl2_repl_cnt_0_id), ex5_btb_repl_new, ex5_btb_repl_q[127..126])
    ex5_btb_repl_d <= cat(
      ex5_btb_repl_d_127_126, ex5_btb_repl_d_125_124, ex5_btb_repl_d_123_122, ex5_btb_repl_d_121_120,
      ex5_btb_repl_d_119_118, ex5_btb_repl_d_117_116, ex5_btb_repl_d_115_114, ex5_btb_repl_d_113_112,
      ex5_btb_repl_d_111_110, ex5_btb_repl_d_109_108, ex5_btb_repl_d_107_106, ex5_btb_repl_d_105_104,
      ex5_btb_repl_d_103_102, ex5_btb_repl_d_101_100, ex5_btb_repl_d_99_98, ex5_btb_repl_d_97_96,
      ex5_btb_repl_d_95_94, ex5_btb_repl_d_93_92, ex5_btb_repl_d_91_90, ex5_btb_repl_d_89_88,
      ex5_btb_repl_d_87_86, ex5_btb_repl_d_85_84, ex5_btb_repl_d_83_82, ex5_btb_repl_d_81_80,
      ex5_btb_repl_d_79_78, ex5_btb_repl_d_77_76, ex5_btb_repl_d_75_74, ex5_btb_repl_d_73_72,
      ex5_btb_repl_d_71_70, ex5_btb_repl_d_69_68, ex5_btb_repl_d_67_66, ex5_btb_repl_d_65_64,
      ex5_btb_repl_d_63_62, ex5_btb_repl_d_61_60, ex5_btb_repl_d_59_58, ex5_btb_repl_d_57_56,
      ex5_btb_repl_d_55_54, ex5_btb_repl_d_53_52, ex5_btb_repl_d_51_50, ex5_btb_repl_d_49_48,
      ex5_btb_repl_d_47_46, ex5_btb_repl_d_45_44, ex5_btb_repl_d_43_42, ex5_btb_repl_d_41_40,
      ex5_btb_repl_d_39_38, ex5_btb_repl_d_37_36, ex5_btb_repl_d_35_34, ex5_btb_repl_d_33_32,
      ex5_btb_repl_d_31_30, ex5_btb_repl_d_29_28, ex5_btb_repl_d_27_26, ex5_btb_repl_d_25_24,
      ex5_btb_repl_d_23_22, ex5_btb_repl_d_21_20, ex5_btb_repl_d_19_18, ex5_btb_repl_d_17_16,
      ex5_btb_repl_d_15_14, ex5_btb_repl_d_13_12, ex5_btb_repl_d_11_10, ex5_btb_repl_d_9_8,
      ex5_btb_repl_d_7_6, ex5_btb_repl_d_5_4, ex5_btb_repl_d_3_2, ex5_btb_repl_d_1_0
    )
    ex5_btb_repl_out_0_0 <= (ex5_btb_repl_q[0] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_63_id))
    ex5_btb_repl_out_1_1 <= (ex5_btb_repl_q[2] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_62_id))
    ex5_btb_repl_out_2_2 <= (ex5_btb_repl_q[4] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_61_id))
    ex5_btb_repl_out_3_3 <= (ex5_btb_repl_q[6] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_60_id))
    ex5_btb_repl_out_4_4 <= (ex5_btb_repl_q[8] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_59_id))
    ex5_btb_repl_out_5_5 <= (ex5_btb_repl_q[10] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_58_id))
    ex5_btb_repl_out_6_6 <= (ex5_btb_repl_q[12] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_57_id))
    ex5_btb_repl_out_7_7 <= (ex5_btb_repl_q[14] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_56_id))
    ex5_btb_repl_out_8_8 <= (ex5_btb_repl_q[16] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_55_id))
    ex5_btb_repl_out_9_9 <= (ex5_btb_repl_q[18] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_54_id))
    ex5_btb_repl_out_10_10 <= (ex5_btb_repl_q[20] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_53_id))
    ex5_btb_repl_out_11_11 <= (ex5_btb_repl_q[22] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_52_id))
    ex5_btb_repl_out_12_12 <= (ex5_btb_repl_q[24] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_51_id))
    ex5_btb_repl_out_13_13 <= (ex5_btb_repl_q[26] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_50_id))
    ex5_btb_repl_out_14_14 <= (ex5_btb_repl_q[28] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_49_id))
    ex5_btb_repl_out_15_15 <= (ex5_btb_repl_q[30] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_48_id))
    ex5_btb_repl_out_16_16 <= (ex5_btb_repl_q[32] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_47_id))
    ex5_btb_repl_out_17_17 <= (ex5_btb_repl_q[34] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_46_id))
    ex5_btb_repl_out_18_18 <= (ex5_btb_repl_q[36] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_45_id))
    ex5_btb_repl_out_19_19 <= (ex5_btb_repl_q[38] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_44_id))
    ex5_btb_repl_out_20_20 <= (ex5_btb_repl_q[40] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_43_id))
    ex5_btb_repl_out_21_21 <= (ex5_btb_repl_q[42] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_42_id))
    ex5_btb_repl_out_22_22 <= (ex5_btb_repl_q[44] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_41_id))
    ex5_btb_repl_out_23_23 <= (ex5_btb_repl_q[46] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_40_id))
    ex5_btb_repl_out_24_24 <= (ex5_btb_repl_q[48] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_39_id))
    ex5_btb_repl_out_25_25 <= (ex5_btb_repl_q[50] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_38_id))
    ex5_btb_repl_out_26_26 <= (ex5_btb_repl_q[52] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_37_id))
    ex5_btb_repl_out_27_27 <= (ex5_btb_repl_q[54] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_36_id))
    ex5_btb_repl_out_28_28 <= (ex5_btb_repl_q[56] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_35_id))
    ex5_btb_repl_out_29_29 <= (ex5_btb_repl_q[58] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_34_id))
    ex5_btb_repl_out_30_30 <= (ex5_btb_repl_q[60] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_33_id))
    ex5_btb_repl_out_31_31 <= (ex5_btb_repl_q[62] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_32_id))
    ex5_btb_repl_out_32_32 <= (ex5_btb_repl_q[64] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_31_id))
    ex5_btb_repl_out_33_33 <= (ex5_btb_repl_q[66] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_30_id))
    ex5_btb_repl_out_34_34 <= (ex5_btb_repl_q[68] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_29_id))
    ex5_btb_repl_out_35_35 <= (ex5_btb_repl_q[70] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_28_id))
    ex5_btb_repl_out_36_36 <= (ex5_btb_repl_q[72] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_27_id))
    ex5_btb_repl_out_37_37 <= (ex5_btb_repl_q[74] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_26_id))
    ex5_btb_repl_out_38_38 <= (ex5_btb_repl_q[76] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_25_id))
    ex5_btb_repl_out_39_39 <= (ex5_btb_repl_q[78] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_24_id))
    ex5_btb_repl_out_40_40 <= (ex5_btb_repl_q[80] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_23_id))
    ex5_btb_repl_out_41_41 <= (ex5_btb_repl_q[82] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_22_id))
    ex5_btb_repl_out_42_42 <= (ex5_btb_repl_q[84] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_21_id))
    ex5_btb_repl_out_43_43 <= (ex5_btb_repl_q[86] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_20_id))
    ex5_btb_repl_out_44_44 <= (ex5_btb_repl_q[88] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_19_id))
    ex5_btb_repl_out_45_45 <= (ex5_btb_repl_q[90] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_18_id))
    ex5_btb_repl_out_46_46 <= (ex5_btb_repl_q[92] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_17_id))
    ex5_btb_repl_out_47_47 <= (ex5_btb_repl_q[94] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_16_id))
    ex5_btb_repl_out_48_48 <= (ex5_btb_repl_q[96] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_15_id))
    ex5_btb_repl_out_49_49 <= (ex5_btb_repl_q[98] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_14_id))
    ex5_btb_repl_out_50_50 <= (ex5_btb_repl_q[100] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_13_id))
    ex5_btb_repl_out_51_51 <= (ex5_btb_repl_q[102] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_12_id))
    ex5_btb_repl_out_52_52 <= (ex5_btb_repl_q[104] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_11_id))
    ex5_btb_repl_out_53_53 <= (ex5_btb_repl_q[106] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_10_id))
    ex5_btb_repl_out_54_54 <= (ex5_btb_repl_q[108] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_9_id))
    ex5_btb_repl_out_55_55 <= (ex5_btb_repl_q[110] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_8_id))
    ex5_btb_repl_out_56_56 <= (ex5_btb_repl_q[112] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_7_id))
    ex5_btb_repl_out_57_57 <= (ex5_btb_repl_q[114] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_6_id))
    ex5_btb_repl_out_58_58 <= (ex5_btb_repl_q[116] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_5_id))
    ex5_btb_repl_out_59_59 <= (ex5_btb_repl_q[118] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_4_id))
    ex5_btb_repl_out_60_60 <= (ex5_btb_repl_q[120] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_3_id))
    ex5_btb_repl_out_61_61 <= (ex5_btb_repl_q[122] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_2_id))
    ex5_btb_repl_out_62_62 <= (ex5_btb_repl_q[124] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_1_id))
    ex5_btb_repl_out_63_63 <= (ex5_btb_repl_q[126] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_0_id))
    ex5_btb_repl_out_64_64 <= (ex5_btb_repl_q[1] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_63_id))
    ex5_btb_repl_out_65_65 <= (ex5_btb_repl_q[3] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_62_id))
    ex5_btb_repl_out_66_66 <= (ex5_btb_repl_q[5] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_61_id))
    ex5_btb_repl_out_67_67 <= (ex5_btb_repl_q[7] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_60_id))
    ex5_btb_repl_out_68_68 <= (ex5_btb_repl_q[9] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_59_id))
    ex5_btb_repl_out_69_69 <= (ex5_btb_repl_q[11] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_58_id))
    ex5_btb_repl_out_70_70 <= (ex5_btb_repl_q[13] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_57_id))
    ex5_btb_repl_out_71_71 <= (ex5_btb_repl_q[15] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_56_id))
    ex5_btb_repl_out_72_72 <= (ex5_btb_repl_q[17] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_55_id))
    ex5_btb_repl_out_73_73 <= (ex5_btb_repl_q[19] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_54_id))
    ex5_btb_repl_out_74_74 <= (ex5_btb_repl_q[21] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_53_id))
    ex5_btb_repl_out_75_75 <= (ex5_btb_repl_q[23] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_52_id))
    ex5_btb_repl_out_76_76 <= (ex5_btb_repl_q[25] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_51_id))
    ex5_btb_repl_out_77_77 <= (ex5_btb_repl_q[27] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_50_id))
    ex5_btb_repl_out_78_78 <= (ex5_btb_repl_q[29] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_49_id))
    ex5_btb_repl_out_79_79 <= (ex5_btb_repl_q[31] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_48_id))
    ex5_btb_repl_out_80_80 <= (ex5_btb_repl_q[33] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_47_id))
    ex5_btb_repl_out_81_81 <= (ex5_btb_repl_q[35] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_46_id))
    ex5_btb_repl_out_82_82 <= (ex5_btb_repl_q[37] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_45_id))
    ex5_btb_repl_out_83_83 <= (ex5_btb_repl_q[39] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_44_id))
    ex5_btb_repl_out_84_84 <= (ex5_btb_repl_q[41] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_43_id))
    ex5_btb_repl_out_85_85 <= (ex5_btb_repl_q[43] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_42_id))
    ex5_btb_repl_out_86_86 <= (ex5_btb_repl_q[45] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_41_id))
    ex5_btb_repl_out_87_87 <= (ex5_btb_repl_q[47] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_40_id))
    ex5_btb_repl_out_88_88 <= (ex5_btb_repl_q[49] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_39_id))
    ex5_btb_repl_out_89_89 <= (ex5_btb_repl_q[51] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_38_id))
    ex5_btb_repl_out_90_90 <= (ex5_btb_repl_q[53] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_37_id))
    ex5_btb_repl_out_91_91 <= (ex5_btb_repl_q[55] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_36_id))
    ex5_btb_repl_out_92_92 <= (ex5_btb_repl_q[57] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_35_id))
    ex5_btb_repl_out_93_93 <= (ex5_btb_repl_q[59] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_34_id))
    ex5_btb_repl_out_94_94 <= (ex5_btb_repl_q[61] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_33_id))
    ex5_btb_repl_out_95_95 <= (ex5_btb_repl_q[63] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_32_id))
    ex5_btb_repl_out_96_96 <= (ex5_btb_repl_q[65] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_31_id))
    ex5_btb_repl_out_97_97 <= (ex5_btb_repl_q[67] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_30_id))
    ex5_btb_repl_out_98_98 <= (ex5_btb_repl_q[69] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_29_id))
    ex5_btb_repl_out_99_99 <= (ex5_btb_repl_q[71] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_28_id))
    ex5_btb_repl_out_100_100 <= (ex5_btb_repl_q[73] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_27_id))
    ex5_btb_repl_out_101_101 <= (ex5_btb_repl_q[75] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_26_id))
    ex5_btb_repl_out_102_102 <= (ex5_btb_repl_q[77] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_25_id))
    ex5_btb_repl_out_103_103 <= (ex5_btb_repl_q[79] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_24_id))
    ex5_btb_repl_out_104_104 <= (ex5_btb_repl_q[81] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_23_id))
    ex5_btb_repl_out_105_105 <= (ex5_btb_repl_q[83] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_22_id))
    ex5_btb_repl_out_106_106 <= (ex5_btb_repl_q[85] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_21_id))
    ex5_btb_repl_out_107_107 <= (ex5_btb_repl_q[87] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_20_id))
    ex5_btb_repl_out_108_108 <= (ex5_btb_repl_q[89] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_19_id))
    ex5_btb_repl_out_109_109 <= (ex5_btb_repl_q[91] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_18_id))
    ex5_btb_repl_out_110_110 <= (ex5_btb_repl_q[93] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_17_id))
    ex5_btb_repl_out_111_111 <= (ex5_btb_repl_q[95] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_16_id))
    ex5_btb_repl_out_112_112 <= (ex5_btb_repl_q[97] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_15_id))
    ex5_btb_repl_out_113_113 <= (ex5_btb_repl_q[99] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_14_id))
    ex5_btb_repl_out_114_114 <= (ex5_btb_repl_q[101] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_13_id))
    ex5_btb_repl_out_115_115 <= (ex5_btb_repl_q[103] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_12_id))
    ex5_btb_repl_out_116_116 <= (ex5_btb_repl_q[105] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_11_id))
    ex5_btb_repl_out_117_117 <= (ex5_btb_repl_q[107] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_10_id))
    ex5_btb_repl_out_118_118 <= (ex5_btb_repl_q[109] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_9_id))
    ex5_btb_repl_out_119_119 <= (ex5_btb_repl_q[111] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_8_id))
    ex5_btb_repl_out_120_120 <= (ex5_btb_repl_q[113] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_7_id))
    ex5_btb_repl_out_121_121 <= (ex5_btb_repl_q[115] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_6_id))
    ex5_btb_repl_out_122_122 <= (ex5_btb_repl_q[117] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_5_id))
    ex5_btb_repl_out_123_123 <= (ex5_btb_repl_q[119] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_4_id))
    ex5_btb_repl_out_124_124 <= (ex5_btb_repl_q[121] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_3_id))
    ex5_btb_repl_out_125_125 <= (ex5_btb_repl_q[123] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_2_id))
    ex5_btb_repl_out_126_126 <= (ex5_btb_repl_q[125] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_1_id))
    ex5_btb_repl_out_127_127 <= (ex5_btb_repl_q[127] & (ex5_ifar_q[7..2] == xhdl2_repl_cnt_0_id))
    ex5_btb_repl_out <= cat(
      ex5_btb_repl_out_127_127, ex5_btb_repl_out_126_126, ex5_btb_repl_out_125_125,
      ex5_btb_repl_out_124_124, ex5_btb_repl_out_123_123, ex5_btb_repl_out_122_122,
      ex5_btb_repl_out_121_121, ex5_btb_repl_out_120_120, ex5_btb_repl_out_119_119,
      ex5_btb_repl_out_118_118, ex5_btb_repl_out_117_117, ex5_btb_repl_out_116_116,
      ex5_btb_repl_out_115_115, ex5_btb_repl_out_114_114, ex5_btb_repl_out_113_113,
      ex5_btb_repl_out_112_112, ex5_btb_repl_out_111_111, ex5_btb_repl_out_110_110,
      ex5_btb_repl_out_109_109, ex5_btb_repl_out_108_108, ex5_btb_repl_out_107_107,
      ex5_btb_repl_out_106_106, ex5_btb_repl_out_105_105, ex5_btb_repl_out_104_104,
      ex5_btb_repl_out_103_103, ex5_btb_repl_out_102_102, ex5_btb_repl_out_101_101,
      ex5_btb_repl_out_100_100, ex5_btb_repl_out_99_99, ex5_btb_repl_out_98_98,
      ex5_btb_repl_out_97_97, ex5_btb_repl_out_96_96, ex5_btb_repl_out_95_95, ex5_btb_repl_out_94_94,
      ex5_btb_repl_out_93_93, ex5_btb_repl_out_92_92, ex5_btb_repl_out_91_91, ex5_btb_repl_out_90_90,
      ex5_btb_repl_out_89_89, ex5_btb_repl_out_88_88, ex5_btb_repl_out_87_87, ex5_btb_repl_out_86_86,
      ex5_btb_repl_out_85_85, ex5_btb_repl_out_84_84, ex5_btb_repl_out_83_83, ex5_btb_repl_out_82_82,
      ex5_btb_repl_out_81_81, ex5_btb_repl_out_80_80, ex5_btb_repl_out_79_79, ex5_btb_repl_out_78_78,
      ex5_btb_repl_out_77_77, ex5_btb_repl_out_76_76, ex5_btb_repl_out_75_75, ex5_btb_repl_out_74_74,
      ex5_btb_repl_out_73_73, ex5_btb_repl_out_72_72, ex5_btb_repl_out_71_71, ex5_btb_repl_out_70_70,
      ex5_btb_repl_out_69_69, ex5_btb_repl_out_68_68, ex5_btb_repl_out_67_67, ex5_btb_repl_out_66_66,
      ex5_btb_repl_out_65_65, ex5_btb_repl_out_64_64, ex5_btb_repl_out_63_63, ex5_btb_repl_out_62_62,
      ex5_btb_repl_out_61_61, ex5_btb_repl_out_60_60, ex5_btb_repl_out_59_59, ex5_btb_repl_out_58_58,
      ex5_btb_repl_out_57_57, ex5_btb_repl_out_56_56, ex5_btb_repl_out_55_55, ex5_btb_repl_out_54_54,
      ex5_btb_repl_out_53_53, ex5_btb_repl_out_52_52, ex5_btb_repl_out_51_51, ex5_btb_repl_out_50_50,
      ex5_btb_repl_out_49_49, ex5_btb_repl_out_48_48, ex5_btb_repl_out_47_47, ex5_btb_repl_out_46_46,
      ex5_btb_repl_out_45_45, ex5_btb_repl_out_44_44, ex5_btb_repl_out_43_43, ex5_btb_repl_out_42_42,
      ex5_btb_repl_out_41_41, ex5_btb_repl_out_40_40, ex5_btb_repl_out_39_39, ex5_btb_repl_out_38_38,
      ex5_btb_repl_out_37_37, ex5_btb_repl_out_36_36, ex5_btb_repl_out_35_35, ex5_btb_repl_out_34_34,
      ex5_btb_repl_out_33_33, ex5_btb_repl_out_32_32, ex5_btb_repl_out_31_31, ex5_btb_repl_out_30_30,
      ex5_btb_repl_out_29_29, ex5_btb_repl_out_28_28, ex5_btb_repl_out_27_27, ex5_btb_repl_out_26_26,
      ex5_btb_repl_out_25_25, ex5_btb_repl_out_24_24, ex5_btb_repl_out_23_23, ex5_btb_repl_out_22_22,
      ex5_btb_repl_out_21_21, ex5_btb_repl_out_20_20, ex5_btb_repl_out_19_19, ex5_btb_repl_out_18_18,
      ex5_btb_repl_out_17_17, ex5_btb_repl_out_16_16, ex5_btb_repl_out_15_15, ex5_btb_repl_out_14_14,
      ex5_btb_repl_out_13_13, ex5_btb_repl_out_12_12, ex5_btb_repl_out_11_11, ex5_btb_repl_out_10_10,
      ex5_btb_repl_out_9_9, ex5_btb_repl_out_8_8, ex5_btb_repl_out_7_7, ex5_btb_repl_out_6_6,
      ex5_btb_repl_out_5_5, ex5_btb_repl_out_4_4, ex5_btb_repl_out_3_3, ex5_btb_repl_out_2_2,
      ex5_btb_repl_out_1_1, ex5_btb_repl_out_0_0
    )
    iu0_btb_hist_d_1_0 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_63_id), iu0_btb_hist_new, iu0_btb_hist_q[1..0])
    iu0_btb_hist_d_3_2 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_62_id), iu0_btb_hist_new, iu0_btb_hist_q[3..2])
    iu0_btb_hist_d_5_4 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_61_id), iu0_btb_hist_new, iu0_btb_hist_q[5..4])
    iu0_btb_hist_d_7_6 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_60_id), iu0_btb_hist_new, iu0_btb_hist_q[7..6])
    iu0_btb_hist_d_9_8 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_59_id), iu0_btb_hist_new, iu0_btb_hist_q[9..8])
    iu0_btb_hist_d_11_10 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_58_id), iu0_btb_hist_new, iu0_btb_hist_q[11..10])
    iu0_btb_hist_d_13_12 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_57_id), iu0_btb_hist_new, iu0_btb_hist_q[13..12])
    iu0_btb_hist_d_15_14 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_56_id), iu0_btb_hist_new, iu0_btb_hist_q[15..14])
    iu0_btb_hist_d_17_16 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_55_id), iu0_btb_hist_new, iu0_btb_hist_q[17..16])
    iu0_btb_hist_d_19_18 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_54_id), iu0_btb_hist_new, iu0_btb_hist_q[19..18])
    iu0_btb_hist_d_21_20 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_53_id), iu0_btb_hist_new, iu0_btb_hist_q[21..20])
    iu0_btb_hist_d_23_22 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_52_id), iu0_btb_hist_new, iu0_btb_hist_q[23..22])
    iu0_btb_hist_d_25_24 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_51_id), iu0_btb_hist_new, iu0_btb_hist_q[25..24])
    iu0_btb_hist_d_27_26 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_50_id), iu0_btb_hist_new, iu0_btb_hist_q[27..26])
    iu0_btb_hist_d_29_28 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_49_id), iu0_btb_hist_new, iu0_btb_hist_q[29..28])
    iu0_btb_hist_d_31_30 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_48_id), iu0_btb_hist_new, iu0_btb_hist_q[31..30])
    iu0_btb_hist_d_33_32 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_47_id), iu0_btb_hist_new, iu0_btb_hist_q[33..32])
    iu0_btb_hist_d_35_34 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_46_id), iu0_btb_hist_new, iu0_btb_hist_q[35..34])
    iu0_btb_hist_d_37_36 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_45_id), iu0_btb_hist_new, iu0_btb_hist_q[37..36])
    iu0_btb_hist_d_39_38 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_44_id), iu0_btb_hist_new, iu0_btb_hist_q[39..38])
    iu0_btb_hist_d_41_40 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_43_id), iu0_btb_hist_new, iu0_btb_hist_q[41..40])
    iu0_btb_hist_d_43_42 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_42_id), iu0_btb_hist_new, iu0_btb_hist_q[43..42])
    iu0_btb_hist_d_45_44 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_41_id), iu0_btb_hist_new, iu0_btb_hist_q[45..44])
    iu0_btb_hist_d_47_46 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_40_id), iu0_btb_hist_new, iu0_btb_hist_q[47..46])
    iu0_btb_hist_d_49_48 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_39_id), iu0_btb_hist_new, iu0_btb_hist_q[49..48])
    iu0_btb_hist_d_51_50 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_38_id), iu0_btb_hist_new, iu0_btb_hist_q[51..50])
    iu0_btb_hist_d_53_52 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_37_id), iu0_btb_hist_new, iu0_btb_hist_q[53..52])
    iu0_btb_hist_d_55_54 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_36_id), iu0_btb_hist_new, iu0_btb_hist_q[55..54])
    iu0_btb_hist_d_57_56 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_35_id), iu0_btb_hist_new, iu0_btb_hist_q[57..56])
    iu0_btb_hist_d_59_58 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_34_id), iu0_btb_hist_new, iu0_btb_hist_q[59..58])
    iu0_btb_hist_d_61_60 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_33_id), iu0_btb_hist_new, iu0_btb_hist_q[61..60])
    iu0_btb_hist_d_63_62 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_32_id), iu0_btb_hist_new, iu0_btb_hist_q[63..62])
    iu0_btb_hist_d_65_64 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_31_id), iu0_btb_hist_new, iu0_btb_hist_q[65..64])
    iu0_btb_hist_d_67_66 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_30_id), iu0_btb_hist_new, iu0_btb_hist_q[67..66])
    iu0_btb_hist_d_69_68 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_29_id), iu0_btb_hist_new, iu0_btb_hist_q[69..68])
    iu0_btb_hist_d_71_70 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_28_id), iu0_btb_hist_new, iu0_btb_hist_q[71..70])
    iu0_btb_hist_d_73_72 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_27_id), iu0_btb_hist_new, iu0_btb_hist_q[73..72])
    iu0_btb_hist_d_75_74 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_26_id), iu0_btb_hist_new, iu0_btb_hist_q[75..74])
    iu0_btb_hist_d_77_76 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_25_id), iu0_btb_hist_new, iu0_btb_hist_q[77..76])
    iu0_btb_hist_d_79_78 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_24_id), iu0_btb_hist_new, iu0_btb_hist_q[79..78])
    iu0_btb_hist_d_81_80 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_23_id), iu0_btb_hist_new, iu0_btb_hist_q[81..80])
    iu0_btb_hist_d_83_82 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_22_id), iu0_btb_hist_new, iu0_btb_hist_q[83..82])
    iu0_btb_hist_d_85_84 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_21_id), iu0_btb_hist_new, iu0_btb_hist_q[85..84])
    iu0_btb_hist_d_87_86 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_20_id), iu0_btb_hist_new, iu0_btb_hist_q[87..86])
    iu0_btb_hist_d_89_88 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_19_id), iu0_btb_hist_new, iu0_btb_hist_q[89..88])
    iu0_btb_hist_d_91_90 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_18_id), iu0_btb_hist_new, iu0_btb_hist_q[91..90])
    iu0_btb_hist_d_93_92 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_17_id), iu0_btb_hist_new, iu0_btb_hist_q[93..92])
    iu0_btb_hist_d_95_94 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_16_id), iu0_btb_hist_new, iu0_btb_hist_q[95..94])
    iu0_btb_hist_d_97_96 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_15_id), iu0_btb_hist_new, iu0_btb_hist_q[97..96])
    iu0_btb_hist_d_99_98 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_14_id), iu0_btb_hist_new, iu0_btb_hist_q[99..98])
    iu0_btb_hist_d_101_100 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_13_id), iu0_btb_hist_new, iu0_btb_hist_q[101..100])
    iu0_btb_hist_d_103_102 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_12_id), iu0_btb_hist_new, iu0_btb_hist_q[103..102])
    iu0_btb_hist_d_105_104 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_11_id), iu0_btb_hist_new, iu0_btb_hist_q[105..104])
    iu0_btb_hist_d_107_106 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_10_id), iu0_btb_hist_new, iu0_btb_hist_q[107..106])
    iu0_btb_hist_d_109_108 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_9_id), iu0_btb_hist_new, iu0_btb_hist_q[109..108])
    iu0_btb_hist_d_111_110 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_8_id), iu0_btb_hist_new, iu0_btb_hist_q[111..110])
    iu0_btb_hist_d_113_112 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_7_id), iu0_btb_hist_new, iu0_btb_hist_q[113..112])
    iu0_btb_hist_d_115_114 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_6_id), iu0_btb_hist_new, iu0_btb_hist_q[115..114])
    iu0_btb_hist_d_117_116 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_5_id), iu0_btb_hist_new, iu0_btb_hist_q[117..116])
    iu0_btb_hist_d_119_118 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_4_id), iu0_btb_hist_new, iu0_btb_hist_q[119..118])
    iu0_btb_hist_d_121_120 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_3_id), iu0_btb_hist_new, iu0_btb_hist_q[121..120])
    iu0_btb_hist_d_123_122 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_2_id), iu0_btb_hist_new, iu0_btb_hist_q[123..122])
    iu0_btb_hist_d_125_124 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_1_id), iu0_btb_hist_new, iu0_btb_hist_q[125..124])
    iu0_btb_hist_d_127_126 <= mux((ex5_ifar_q[7..2] == xhdl3_btb_hist_0_id), iu0_btb_hist_new, iu0_btb_hist_q[127..126])
    iu0_btb_hist_d <= cat(
      iu0_btb_hist_d_127_126, iu0_btb_hist_d_125_124, iu0_btb_hist_d_123_122, iu0_btb_hist_d_121_120,
      iu0_btb_hist_d_119_118, iu0_btb_hist_d_117_116, iu0_btb_hist_d_115_114, iu0_btb_hist_d_113_112,
      iu0_btb_hist_d_111_110, iu0_btb_hist_d_109_108, iu0_btb_hist_d_107_106, iu0_btb_hist_d_105_104,
      iu0_btb_hist_d_103_102, iu0_btb_hist_d_101_100, iu0_btb_hist_d_99_98, iu0_btb_hist_d_97_96,
      iu0_btb_hist_d_95_94, iu0_btb_hist_d_93_92, iu0_btb_hist_d_91_90, iu0_btb_hist_d_89_88,
      iu0_btb_hist_d_87_86, iu0_btb_hist_d_85_84, iu0_btb_hist_d_83_82, iu0_btb_hist_d_81_80,
      iu0_btb_hist_d_79_78, iu0_btb_hist_d_77_76, iu0_btb_hist_d_75_74, iu0_btb_hist_d_73_72,
      iu0_btb_hist_d_71_70, iu0_btb_hist_d_69_68, iu0_btb_hist_d_67_66, iu0_btb_hist_d_65_64,
      iu0_btb_hist_d_63_62, iu0_btb_hist_d_61_60, iu0_btb_hist_d_59_58, iu0_btb_hist_d_57_56,
      iu0_btb_hist_d_55_54, iu0_btb_hist_d_53_52, iu0_btb_hist_d_51_50, iu0_btb_hist_d_49_48,
      iu0_btb_hist_d_47_46, iu0_btb_hist_d_45_44, iu0_btb_hist_d_43_42, iu0_btb_hist_d_41_40,
      iu0_btb_hist_d_39_38, iu0_btb_hist_d_37_36, iu0_btb_hist_d_35_34, iu0_btb_hist_d_33_32,
      iu0_btb_hist_d_31_30, iu0_btb_hist_d_29_28, iu0_btb_hist_d_27_26, iu0_btb_hist_d_25_24,
      iu0_btb_hist_d_23_22, iu0_btb_hist_d_21_20, iu0_btb_hist_d_19_18, iu0_btb_hist_d_17_16,
      iu0_btb_hist_d_15_14, iu0_btb_hist_d_13_12, iu0_btb_hist_d_11_10, iu0_btb_hist_d_9_8,
      iu0_btb_hist_d_7_6, iu0_btb_hist_d_5_4, iu0_btb_hist_d_3_2, iu0_btb_hist_d_1_0
    )
    iu0_btb_hist_out_0_0 <= (iu0_btb_hist_q[0] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_63_id))
    iu0_btb_hist_out_1_1 <= (iu0_btb_hist_q[2] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_62_id))
    iu0_btb_hist_out_2_2 <= (iu0_btb_hist_q[4] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_61_id))
    iu0_btb_hist_out_3_3 <= (iu0_btb_hist_q[6] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_60_id))
    iu0_btb_hist_out_4_4 <= (iu0_btb_hist_q[8] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_59_id))
    iu0_btb_hist_out_5_5 <= (iu0_btb_hist_q[10] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_58_id))
    iu0_btb_hist_out_6_6 <= (iu0_btb_hist_q[12] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_57_id))
    iu0_btb_hist_out_7_7 <= (iu0_btb_hist_q[14] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_56_id))
    iu0_btb_hist_out_8_8 <= (iu0_btb_hist_q[16] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_55_id))
    iu0_btb_hist_out_9_9 <= (iu0_btb_hist_q[18] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_54_id))
    iu0_btb_hist_out_10_10 <= (iu0_btb_hist_q[20] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_53_id))
    iu0_btb_hist_out_11_11 <= (iu0_btb_hist_q[22] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_52_id))
    iu0_btb_hist_out_12_12 <= (iu0_btb_hist_q[24] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_51_id))
    iu0_btb_hist_out_13_13 <= (iu0_btb_hist_q[26] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_50_id))
    iu0_btb_hist_out_14_14 <= (iu0_btb_hist_q[28] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_49_id))
    iu0_btb_hist_out_15_15 <= (iu0_btb_hist_q[30] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_48_id))
    iu0_btb_hist_out_16_16 <= (iu0_btb_hist_q[32] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_47_id))
    iu0_btb_hist_out_17_17 <= (iu0_btb_hist_q[34] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_46_id))
    iu0_btb_hist_out_18_18 <= (iu0_btb_hist_q[36] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_45_id))
    iu0_btb_hist_out_19_19 <= (iu0_btb_hist_q[38] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_44_id))
    iu0_btb_hist_out_20_20 <= (iu0_btb_hist_q[40] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_43_id))
    iu0_btb_hist_out_21_21 <= (iu0_btb_hist_q[42] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_42_id))
    iu0_btb_hist_out_22_22 <= (iu0_btb_hist_q[44] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_41_id))
    iu0_btb_hist_out_23_23 <= (iu0_btb_hist_q[46] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_40_id))
    iu0_btb_hist_out_24_24 <= (iu0_btb_hist_q[48] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_39_id))
    iu0_btb_hist_out_25_25 <= (iu0_btb_hist_q[50] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_38_id))
    iu0_btb_hist_out_26_26 <= (iu0_btb_hist_q[52] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_37_id))
    iu0_btb_hist_out_27_27 <= (iu0_btb_hist_q[54] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_36_id))
    iu0_btb_hist_out_28_28 <= (iu0_btb_hist_q[56] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_35_id))
    iu0_btb_hist_out_29_29 <= (iu0_btb_hist_q[58] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_34_id))
    iu0_btb_hist_out_30_30 <= (iu0_btb_hist_q[60] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_33_id))
    iu0_btb_hist_out_31_31 <= (iu0_btb_hist_q[62] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_32_id))
    iu0_btb_hist_out_32_32 <= (iu0_btb_hist_q[64] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_31_id))
    iu0_btb_hist_out_33_33 <= (iu0_btb_hist_q[66] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_30_id))
    iu0_btb_hist_out_34_34 <= (iu0_btb_hist_q[68] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_29_id))
    iu0_btb_hist_out_35_35 <= (iu0_btb_hist_q[70] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_28_id))
    iu0_btb_hist_out_36_36 <= (iu0_btb_hist_q[72] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_27_id))
    iu0_btb_hist_out_37_37 <= (iu0_btb_hist_q[74] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_26_id))
    iu0_btb_hist_out_38_38 <= (iu0_btb_hist_q[76] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_25_id))
    iu0_btb_hist_out_39_39 <= (iu0_btb_hist_q[78] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_24_id))
    iu0_btb_hist_out_40_40 <= (iu0_btb_hist_q[80] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_23_id))
    iu0_btb_hist_out_41_41 <= (iu0_btb_hist_q[82] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_22_id))
    iu0_btb_hist_out_42_42 <= (iu0_btb_hist_q[84] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_21_id))
    iu0_btb_hist_out_43_43 <= (iu0_btb_hist_q[86] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_20_id))
    iu0_btb_hist_out_44_44 <= (iu0_btb_hist_q[88] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_19_id))
    iu0_btb_hist_out_45_45 <= (iu0_btb_hist_q[90] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_18_id))
    iu0_btb_hist_out_46_46 <= (iu0_btb_hist_q[92] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_17_id))
    iu0_btb_hist_out_47_47 <= (iu0_btb_hist_q[94] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_16_id))
    iu0_btb_hist_out_48_48 <= (iu0_btb_hist_q[96] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_15_id))
    iu0_btb_hist_out_49_49 <= (iu0_btb_hist_q[98] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_14_id))
    iu0_btb_hist_out_50_50 <= (iu0_btb_hist_q[100] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_13_id))
    iu0_btb_hist_out_51_51 <= (iu0_btb_hist_q[102] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_12_id))
    iu0_btb_hist_out_52_52 <= (iu0_btb_hist_q[104] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_11_id))
    iu0_btb_hist_out_53_53 <= (iu0_btb_hist_q[106] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_10_id))
    iu0_btb_hist_out_54_54 <= (iu0_btb_hist_q[108] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_9_id))
    iu0_btb_hist_out_55_55 <= (iu0_btb_hist_q[110] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_8_id))
    iu0_btb_hist_out_56_56 <= (iu0_btb_hist_q[112] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_7_id))
    iu0_btb_hist_out_57_57 <= (iu0_btb_hist_q[114] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_6_id))
    iu0_btb_hist_out_58_58 <= (iu0_btb_hist_q[116] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_5_id))
    iu0_btb_hist_out_59_59 <= (iu0_btb_hist_q[118] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_4_id))
    iu0_btb_hist_out_60_60 <= (iu0_btb_hist_q[120] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_3_id))
    iu0_btb_hist_out_61_61 <= (iu0_btb_hist_q[122] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_2_id))
    iu0_btb_hist_out_62_62 <= (iu0_btb_hist_q[124] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_1_id))
    iu0_btb_hist_out_63_63 <= (iu0_btb_hist_q[126] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_0_id))
    iu0_btb_hist_out_64_64 <= (iu0_btb_hist_q[1] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_63_id))
    iu0_btb_hist_out_65_65 <= (iu0_btb_hist_q[3] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_62_id))
    iu0_btb_hist_out_66_66 <= (iu0_btb_hist_q[5] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_61_id))
    iu0_btb_hist_out_67_67 <= (iu0_btb_hist_q[7] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_60_id))
    iu0_btb_hist_out_68_68 <= (iu0_btb_hist_q[9] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_59_id))
    iu0_btb_hist_out_69_69 <= (iu0_btb_hist_q[11] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_58_id))
    iu0_btb_hist_out_70_70 <= (iu0_btb_hist_q[13] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_57_id))
    iu0_btb_hist_out_71_71 <= (iu0_btb_hist_q[15] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_56_id))
    iu0_btb_hist_out_72_72 <= (iu0_btb_hist_q[17] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_55_id))
    iu0_btb_hist_out_73_73 <= (iu0_btb_hist_q[19] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_54_id))
    iu0_btb_hist_out_74_74 <= (iu0_btb_hist_q[21] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_53_id))
    iu0_btb_hist_out_75_75 <= (iu0_btb_hist_q[23] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_52_id))
    iu0_btb_hist_out_76_76 <= (iu0_btb_hist_q[25] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_51_id))
    iu0_btb_hist_out_77_77 <= (iu0_btb_hist_q[27] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_50_id))
    iu0_btb_hist_out_78_78 <= (iu0_btb_hist_q[29] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_49_id))
    iu0_btb_hist_out_79_79 <= (iu0_btb_hist_q[31] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_48_id))
    iu0_btb_hist_out_80_80 <= (iu0_btb_hist_q[33] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_47_id))
    iu0_btb_hist_out_81_81 <= (iu0_btb_hist_q[35] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_46_id))
    iu0_btb_hist_out_82_82 <= (iu0_btb_hist_q[37] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_45_id))
    iu0_btb_hist_out_83_83 <= (iu0_btb_hist_q[39] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_44_id))
    iu0_btb_hist_out_84_84 <= (iu0_btb_hist_q[41] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_43_id))
    iu0_btb_hist_out_85_85 <= (iu0_btb_hist_q[43] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_42_id))
    iu0_btb_hist_out_86_86 <= (iu0_btb_hist_q[45] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_41_id))
    iu0_btb_hist_out_87_87 <= (iu0_btb_hist_q[47] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_40_id))
    iu0_btb_hist_out_88_88 <= (iu0_btb_hist_q[49] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_39_id))
    iu0_btb_hist_out_89_89 <= (iu0_btb_hist_q[51] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_38_id))
    iu0_btb_hist_out_90_90 <= (iu0_btb_hist_q[53] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_37_id))
    iu0_btb_hist_out_91_91 <= (iu0_btb_hist_q[55] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_36_id))
    iu0_btb_hist_out_92_92 <= (iu0_btb_hist_q[57] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_35_id))
    iu0_btb_hist_out_93_93 <= (iu0_btb_hist_q[59] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_34_id))
    iu0_btb_hist_out_94_94 <= (iu0_btb_hist_q[61] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_33_id))
    iu0_btb_hist_out_95_95 <= (iu0_btb_hist_q[63] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_32_id))
    iu0_btb_hist_out_96_96 <= (iu0_btb_hist_q[65] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_31_id))
    iu0_btb_hist_out_97_97 <= (iu0_btb_hist_q[67] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_30_id))
    iu0_btb_hist_out_98_98 <= (iu0_btb_hist_q[69] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_29_id))
    iu0_btb_hist_out_99_99 <= (iu0_btb_hist_q[71] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_28_id))
    iu0_btb_hist_out_100_100 <= (iu0_btb_hist_q[73] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_27_id))
    iu0_btb_hist_out_101_101 <= (iu0_btb_hist_q[75] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_26_id))
    iu0_btb_hist_out_102_102 <= (iu0_btb_hist_q[77] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_25_id))
    iu0_btb_hist_out_103_103 <= (iu0_btb_hist_q[79] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_24_id))
    iu0_btb_hist_out_104_104 <= (iu0_btb_hist_q[81] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_23_id))
    iu0_btb_hist_out_105_105 <= (iu0_btb_hist_q[83] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_22_id))
    iu0_btb_hist_out_106_106 <= (iu0_btb_hist_q[85] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_21_id))
    iu0_btb_hist_out_107_107 <= (iu0_btb_hist_q[87] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_20_id))
    iu0_btb_hist_out_108_108 <= (iu0_btb_hist_q[89] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_19_id))
    iu0_btb_hist_out_109_109 <= (iu0_btb_hist_q[91] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_18_id))
    iu0_btb_hist_out_110_110 <= (iu0_btb_hist_q[93] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_17_id))
    iu0_btb_hist_out_111_111 <= (iu0_btb_hist_q[95] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_16_id))
    iu0_btb_hist_out_112_112 <= (iu0_btb_hist_q[97] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_15_id))
    iu0_btb_hist_out_113_113 <= (iu0_btb_hist_q[99] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_14_id))
    iu0_btb_hist_out_114_114 <= (iu0_btb_hist_q[101] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_13_id))
    iu0_btb_hist_out_115_115 <= (iu0_btb_hist_q[103] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_12_id))
    iu0_btb_hist_out_116_116 <= (iu0_btb_hist_q[105] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_11_id))
    iu0_btb_hist_out_117_117 <= (iu0_btb_hist_q[107] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_10_id))
    iu0_btb_hist_out_118_118 <= (iu0_btb_hist_q[109] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_9_id))
    iu0_btb_hist_out_119_119 <= (iu0_btb_hist_q[111] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_8_id))
    iu0_btb_hist_out_120_120 <= (iu0_btb_hist_q[113] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_7_id))
    iu0_btb_hist_out_121_121 <= (iu0_btb_hist_q[115] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_6_id))
    iu0_btb_hist_out_122_122 <= (iu0_btb_hist_q[117] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_5_id))
    iu0_btb_hist_out_123_123 <= (iu0_btb_hist_q[119] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_4_id))
    iu0_btb_hist_out_124_124 <= (iu0_btb_hist_q[121] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_3_id))
    iu0_btb_hist_out_125_125 <= (iu0_btb_hist_q[123] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_2_id))
    iu0_btb_hist_out_126_126 <= (iu0_btb_hist_q[125] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_1_id))
    iu0_btb_hist_out_127_127 <= (iu0_btb_hist_q[127] & (ic_bp_iu0_ifar[5..0] == xhdl3_btb_hist_0_id))
    iu0_btb_hist_out <= cat(
      iu0_btb_hist_out_127_127, iu0_btb_hist_out_126_126, iu0_btb_hist_out_125_125,
      iu0_btb_hist_out_124_124, iu0_btb_hist_out_123_123, iu0_btb_hist_out_122_122,
      iu0_btb_hist_out_121_121, iu0_btb_hist_out_120_120, iu0_btb_hist_out_119_119,
      iu0_btb_hist_out_118_118, iu0_btb_hist_out_117_117, iu0_btb_hist_out_116_116,
      iu0_btb_hist_out_115_115, iu0_btb_hist_out_114_114, iu0_btb_hist_out_113_113,
      iu0_btb_hist_out_112_112, iu0_btb_hist_out_111_111, iu0_btb_hist_out_110_110,
      iu0_btb_hist_out_109_109, iu0_btb_hist_out_108_108, iu0_btb_hist_out_107_107,
      iu0_btb_hist_out_106_106, iu0_btb_hist_out_105_105, iu0_btb_hist_out_104_104,
      iu0_btb_hist_out_103_103, iu0_btb_hist_out_102_102, iu0_btb_hist_out_101_101,
      iu0_btb_hist_out_100_100, iu0_btb_hist_out_99_99, iu0_btb_hist_out_98_98,
      iu0_btb_hist_out_97_97, iu0_btb_hist_out_96_96, iu0_btb_hist_out_95_95, iu0_btb_hist_out_94_94,
      iu0_btb_hist_out_93_93, iu0_btb_hist_out_92_92, iu0_btb_hist_out_91_91, iu0_btb_hist_out_90_90,
      iu0_btb_hist_out_89_89, iu0_btb_hist_out_88_88, iu0_btb_hist_out_87_87, iu0_btb_hist_out_86_86,
      iu0_btb_hist_out_85_85, iu0_btb_hist_out_84_84, iu0_btb_hist_out_83_83, iu0_btb_hist_out_82_82,
      iu0_btb_hist_out_81_81, iu0_btb_hist_out_80_80, iu0_btb_hist_out_79_79, iu0_btb_hist_out_78_78,
      iu0_btb_hist_out_77_77, iu0_btb_hist_out_76_76, iu0_btb_hist_out_75_75, iu0_btb_hist_out_74_74,
      iu0_btb_hist_out_73_73, iu0_btb_hist_out_72_72, iu0_btb_hist_out_71_71, iu0_btb_hist_out_70_70,
      iu0_btb_hist_out_69_69, iu0_btb_hist_out_68_68, iu0_btb_hist_out_67_67, iu0_btb_hist_out_66_66,
      iu0_btb_hist_out_65_65, iu0_btb_hist_out_64_64, iu0_btb_hist_out_63_63, iu0_btb_hist_out_62_62,
      iu0_btb_hist_out_61_61, iu0_btb_hist_out_60_60, iu0_btb_hist_out_59_59, iu0_btb_hist_out_58_58,
      iu0_btb_hist_out_57_57, iu0_btb_hist_out_56_56, iu0_btb_hist_out_55_55, iu0_btb_hist_out_54_54,
      iu0_btb_hist_out_53_53, iu0_btb_hist_out_52_52, iu0_btb_hist_out_51_51, iu0_btb_hist_out_50_50,
      iu0_btb_hist_out_49_49, iu0_btb_hist_out_48_48, iu0_btb_hist_out_47_47, iu0_btb_hist_out_46_46,
      iu0_btb_hist_out_45_45, iu0_btb_hist_out_44_44, iu0_btb_hist_out_43_43, iu0_btb_hist_out_42_42,
      iu0_btb_hist_out_41_41, iu0_btb_hist_out_40_40, iu0_btb_hist_out_39_39, iu0_btb_hist_out_38_38,
      iu0_btb_hist_out_37_37, iu0_btb_hist_out_36_36, iu0_btb_hist_out_35_35, iu0_btb_hist_out_34_34,
      iu0_btb_hist_out_33_33, iu0_btb_hist_out_32_32, iu0_btb_hist_out_31_31, iu0_btb_hist_out_30_30,
      iu0_btb_hist_out_29_29, iu0_btb_hist_out_28_28, iu0_btb_hist_out_27_27, iu0_btb_hist_out_26_26,
      iu0_btb_hist_out_25_25, iu0_btb_hist_out_24_24, iu0_btb_hist_out_23_23, iu0_btb_hist_out_22_22,
      iu0_btb_hist_out_21_21, iu0_btb_hist_out_20_20, iu0_btb_hist_out_19_19, iu0_btb_hist_out_18_18,
      iu0_btb_hist_out_17_17, iu0_btb_hist_out_16_16, iu0_btb_hist_out_15_15, iu0_btb_hist_out_14_14,
      iu0_btb_hist_out_13_13, iu0_btb_hist_out_12_12, iu0_btb_hist_out_11_11, iu0_btb_hist_out_10_10,
      iu0_btb_hist_out_9_9, iu0_btb_hist_out_8_8, iu0_btb_hist_out_7_7, iu0_btb_hist_out_6_6,
      iu0_btb_hist_out_5_5, iu0_btb_hist_out_4_4, iu0_btb_hist_out_3_3, iu0_btb_hist_out_2_2,
      iu0_btb_hist_out_1_1, iu0_btb_hist_out_0_0
    )
    ex5_btb_hist_out_0_0 <= (iu0_btb_hist_q[0] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_63_id))
    ex5_btb_hist_out_1_1 <= (iu0_btb_hist_q[2] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_62_id))
    ex5_btb_hist_out_2_2 <= (iu0_btb_hist_q[4] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_61_id))
    ex5_btb_hist_out_3_3 <= (iu0_btb_hist_q[6] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_60_id))
    ex5_btb_hist_out_4_4 <= (iu0_btb_hist_q[8] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_59_id))
    ex5_btb_hist_out_5_5 <= (iu0_btb_hist_q[10] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_58_id))
    ex5_btb_hist_out_6_6 <= (iu0_btb_hist_q[12] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_57_id))
    ex5_btb_hist_out_7_7 <= (iu0_btb_hist_q[14] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_56_id))
    ex5_btb_hist_out_8_8 <= (iu0_btb_hist_q[16] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_55_id))
    ex5_btb_hist_out_9_9 <= (iu0_btb_hist_q[18] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_54_id))
    ex5_btb_hist_out_10_10 <= (iu0_btb_hist_q[20] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_53_id))
    ex5_btb_hist_out_11_11 <= (iu0_btb_hist_q[22] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_52_id))
    ex5_btb_hist_out_12_12 <= (iu0_btb_hist_q[24] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_51_id))
    ex5_btb_hist_out_13_13 <= (iu0_btb_hist_q[26] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_50_id))
    ex5_btb_hist_out_14_14 <= (iu0_btb_hist_q[28] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_49_id))
    ex5_btb_hist_out_15_15 <= (iu0_btb_hist_q[30] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_48_id))
    ex5_btb_hist_out_16_16 <= (iu0_btb_hist_q[32] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_47_id))
    ex5_btb_hist_out_17_17 <= (iu0_btb_hist_q[34] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_46_id))
    ex5_btb_hist_out_18_18 <= (iu0_btb_hist_q[36] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_45_id))
    ex5_btb_hist_out_19_19 <= (iu0_btb_hist_q[38] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_44_id))
    ex5_btb_hist_out_20_20 <= (iu0_btb_hist_q[40] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_43_id))
    ex5_btb_hist_out_21_21 <= (iu0_btb_hist_q[42] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_42_id))
    ex5_btb_hist_out_22_22 <= (iu0_btb_hist_q[44] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_41_id))
    ex5_btb_hist_out_23_23 <= (iu0_btb_hist_q[46] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_40_id))
    ex5_btb_hist_out_24_24 <= (iu0_btb_hist_q[48] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_39_id))
    ex5_btb_hist_out_25_25 <= (iu0_btb_hist_q[50] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_38_id))
    ex5_btb_hist_out_26_26 <= (iu0_btb_hist_q[52] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_37_id))
    ex5_btb_hist_out_27_27 <= (iu0_btb_hist_q[54] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_36_id))
    ex5_btb_hist_out_28_28 <= (iu0_btb_hist_q[56] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_35_id))
    ex5_btb_hist_out_29_29 <= (iu0_btb_hist_q[58] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_34_id))
    ex5_btb_hist_out_30_30 <= (iu0_btb_hist_q[60] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_33_id))
    ex5_btb_hist_out_31_31 <= (iu0_btb_hist_q[62] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_32_id))
    ex5_btb_hist_out_32_32 <= (iu0_btb_hist_q[64] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_31_id))
    ex5_btb_hist_out_33_33 <= (iu0_btb_hist_q[66] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_30_id))
    ex5_btb_hist_out_34_34 <= (iu0_btb_hist_q[68] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_29_id))
    ex5_btb_hist_out_35_35 <= (iu0_btb_hist_q[70] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_28_id))
    ex5_btb_hist_out_36_36 <= (iu0_btb_hist_q[72] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_27_id))
    ex5_btb_hist_out_37_37 <= (iu0_btb_hist_q[74] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_26_id))
    ex5_btb_hist_out_38_38 <= (iu0_btb_hist_q[76] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_25_id))
    ex5_btb_hist_out_39_39 <= (iu0_btb_hist_q[78] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_24_id))
    ex5_btb_hist_out_40_40 <= (iu0_btb_hist_q[80] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_23_id))
    ex5_btb_hist_out_41_41 <= (iu0_btb_hist_q[82] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_22_id))
    ex5_btb_hist_out_42_42 <= (iu0_btb_hist_q[84] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_21_id))
    ex5_btb_hist_out_43_43 <= (iu0_btb_hist_q[86] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_20_id))
    ex5_btb_hist_out_44_44 <= (iu0_btb_hist_q[88] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_19_id))
    ex5_btb_hist_out_45_45 <= (iu0_btb_hist_q[90] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_18_id))
    ex5_btb_hist_out_46_46 <= (iu0_btb_hist_q[92] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_17_id))
    ex5_btb_hist_out_47_47 <= (iu0_btb_hist_q[94] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_16_id))
    ex5_btb_hist_out_48_48 <= (iu0_btb_hist_q[96] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_15_id))
    ex5_btb_hist_out_49_49 <= (iu0_btb_hist_q[98] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_14_id))
    ex5_btb_hist_out_50_50 <= (iu0_btb_hist_q[100] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_13_id))
    ex5_btb_hist_out_51_51 <= (iu0_btb_hist_q[102] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_12_id))
    ex5_btb_hist_out_52_52 <= (iu0_btb_hist_q[104] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_11_id))
    ex5_btb_hist_out_53_53 <= (iu0_btb_hist_q[106] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_10_id))
    ex5_btb_hist_out_54_54 <= (iu0_btb_hist_q[108] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_9_id))
    ex5_btb_hist_out_55_55 <= (iu0_btb_hist_q[110] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_8_id))
    ex5_btb_hist_out_56_56 <= (iu0_btb_hist_q[112] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_7_id))
    ex5_btb_hist_out_57_57 <= (iu0_btb_hist_q[114] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_6_id))
    ex5_btb_hist_out_58_58 <= (iu0_btb_hist_q[116] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_5_id))
    ex5_btb_hist_out_59_59 <= (iu0_btb_hist_q[118] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_4_id))
    ex5_btb_hist_out_60_60 <= (iu0_btb_hist_q[120] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_3_id))
    ex5_btb_hist_out_61_61 <= (iu0_btb_hist_q[122] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_2_id))
    ex5_btb_hist_out_62_62 <= (iu0_btb_hist_q[124] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_1_id))
    ex5_btb_hist_out_63_63 <= (iu0_btb_hist_q[126] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_0_id))
    ex5_btb_hist_out_64_64 <= (iu0_btb_hist_q[1] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_63_id))
    ex5_btb_hist_out_65_65 <= (iu0_btb_hist_q[3] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_62_id))
    ex5_btb_hist_out_66_66 <= (iu0_btb_hist_q[5] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_61_id))
    ex5_btb_hist_out_67_67 <= (iu0_btb_hist_q[7] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_60_id))
    ex5_btb_hist_out_68_68 <= (iu0_btb_hist_q[9] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_59_id))
    ex5_btb_hist_out_69_69 <= (iu0_btb_hist_q[11] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_58_id))
    ex5_btb_hist_out_70_70 <= (iu0_btb_hist_q[13] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_57_id))
    ex5_btb_hist_out_71_71 <= (iu0_btb_hist_q[15] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_56_id))
    ex5_btb_hist_out_72_72 <= (iu0_btb_hist_q[17] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_55_id))
    ex5_btb_hist_out_73_73 <= (iu0_btb_hist_q[19] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_54_id))
    ex5_btb_hist_out_74_74 <= (iu0_btb_hist_q[21] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_53_id))
    ex5_btb_hist_out_75_75 <= (iu0_btb_hist_q[23] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_52_id))
    ex5_btb_hist_out_76_76 <= (iu0_btb_hist_q[25] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_51_id))
    ex5_btb_hist_out_77_77 <= (iu0_btb_hist_q[27] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_50_id))
    ex5_btb_hist_out_78_78 <= (iu0_btb_hist_q[29] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_49_id))
    ex5_btb_hist_out_79_79 <= (iu0_btb_hist_q[31] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_48_id))
    ex5_btb_hist_out_80_80 <= (iu0_btb_hist_q[33] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_47_id))
    ex5_btb_hist_out_81_81 <= (iu0_btb_hist_q[35] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_46_id))
    ex5_btb_hist_out_82_82 <= (iu0_btb_hist_q[37] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_45_id))
    ex5_btb_hist_out_83_83 <= (iu0_btb_hist_q[39] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_44_id))
    ex5_btb_hist_out_84_84 <= (iu0_btb_hist_q[41] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_43_id))
    ex5_btb_hist_out_85_85 <= (iu0_btb_hist_q[43] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_42_id))
    ex5_btb_hist_out_86_86 <= (iu0_btb_hist_q[45] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_41_id))
    ex5_btb_hist_out_87_87 <= (iu0_btb_hist_q[47] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_40_id))
    ex5_btb_hist_out_88_88 <= (iu0_btb_hist_q[49] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_39_id))
    ex5_btb_hist_out_89_89 <= (iu0_btb_hist_q[51] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_38_id))
    ex5_btb_hist_out_90_90 <= (iu0_btb_hist_q[53] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_37_id))
    ex5_btb_hist_out_91_91 <= (iu0_btb_hist_q[55] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_36_id))
    ex5_btb_hist_out_92_92 <= (iu0_btb_hist_q[57] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_35_id))
    ex5_btb_hist_out_93_93 <= (iu0_btb_hist_q[59] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_34_id))
    ex5_btb_hist_out_94_94 <= (iu0_btb_hist_q[61] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_33_id))
    ex5_btb_hist_out_95_95 <= (iu0_btb_hist_q[63] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_32_id))
    ex5_btb_hist_out_96_96 <= (iu0_btb_hist_q[65] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_31_id))
    ex5_btb_hist_out_97_97 <= (iu0_btb_hist_q[67] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_30_id))
    ex5_btb_hist_out_98_98 <= (iu0_btb_hist_q[69] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_29_id))
    ex5_btb_hist_out_99_99 <= (iu0_btb_hist_q[71] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_28_id))
    ex5_btb_hist_out_100_100 <= (iu0_btb_hist_q[73] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_27_id))
    ex5_btb_hist_out_101_101 <= (iu0_btb_hist_q[75] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_26_id))
    ex5_btb_hist_out_102_102 <= (iu0_btb_hist_q[77] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_25_id))
    ex5_btb_hist_out_103_103 <= (iu0_btb_hist_q[79] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_24_id))
    ex5_btb_hist_out_104_104 <= (iu0_btb_hist_q[81] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_23_id))
    ex5_btb_hist_out_105_105 <= (iu0_btb_hist_q[83] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_22_id))
    ex5_btb_hist_out_106_106 <= (iu0_btb_hist_q[85] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_21_id))
    ex5_btb_hist_out_107_107 <= (iu0_btb_hist_q[87] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_20_id))
    ex5_btb_hist_out_108_108 <= (iu0_btb_hist_q[89] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_19_id))
    ex5_btb_hist_out_109_109 <= (iu0_btb_hist_q[91] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_18_id))
    ex5_btb_hist_out_110_110 <= (iu0_btb_hist_q[93] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_17_id))
    ex5_btb_hist_out_111_111 <= (iu0_btb_hist_q[95] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_16_id))
    ex5_btb_hist_out_112_112 <= (iu0_btb_hist_q[97] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_15_id))
    ex5_btb_hist_out_113_113 <= (iu0_btb_hist_q[99] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_14_id))
    ex5_btb_hist_out_114_114 <= (iu0_btb_hist_q[101] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_13_id))
    ex5_btb_hist_out_115_115 <= (iu0_btb_hist_q[103] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_12_id))
    ex5_btb_hist_out_116_116 <= (iu0_btb_hist_q[105] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_11_id))
    ex5_btb_hist_out_117_117 <= (iu0_btb_hist_q[107] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_10_id))
    ex5_btb_hist_out_118_118 <= (iu0_btb_hist_q[109] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_9_id))
    ex5_btb_hist_out_119_119 <= (iu0_btb_hist_q[111] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_8_id))
    ex5_btb_hist_out_120_120 <= (iu0_btb_hist_q[113] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_7_id))
    ex5_btb_hist_out_121_121 <= (iu0_btb_hist_q[115] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_6_id))
    ex5_btb_hist_out_122_122 <= (iu0_btb_hist_q[117] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_5_id))
    ex5_btb_hist_out_123_123 <= (iu0_btb_hist_q[119] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_4_id))
    ex5_btb_hist_out_124_124 <= (iu0_btb_hist_q[121] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_3_id))
    ex5_btb_hist_out_125_125 <= (iu0_btb_hist_q[123] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_2_id))
    ex5_btb_hist_out_126_126 <= (iu0_btb_hist_q[125] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_1_id))
    ex5_btb_hist_out_127_127 <= (iu0_btb_hist_q[127] & (ex5_ifar_q[7..2] == xhdl3_btb_hist_0_id))
    ex5_btb_hist_out <= cat(
      ex5_btb_hist_out_127_127, ex5_btb_hist_out_126_126, ex5_btb_hist_out_125_125,
      ex5_btb_hist_out_124_124, ex5_btb_hist_out_123_123, ex5_btb_hist_out_122_122,
      ex5_btb_hist_out_121_121, ex5_btb_hist_out_120_120, ex5_btb_hist_out_119_119,
      ex5_btb_hist_out_118_118, ex5_btb_hist_out_117_117, ex5_btb_hist_out_116_116,
      ex5_btb_hist_out_115_115, ex5_btb_hist_out_114_114, ex5_btb_hist_out_113_113,
      ex5_btb_hist_out_112_112, ex5_btb_hist_out_111_111, ex5_btb_hist_out_110_110,
      ex5_btb_hist_out_109_109, ex5_btb_hist_out_108_108, ex5_btb_hist_out_107_107,
      ex5_btb_hist_out_106_106, ex5_btb_hist_out_105_105, ex5_btb_hist_out_104_104,
      ex5_btb_hist_out_103_103, ex5_btb_hist_out_102_102, ex5_btb_hist_out_101_101,
      ex5_btb_hist_out_100_100, ex5_btb_hist_out_99_99, ex5_btb_hist_out_98_98,
      ex5_btb_hist_out_97_97, ex5_btb_hist_out_96_96, ex5_btb_hist_out_95_95, ex5_btb_hist_out_94_94,
      ex5_btb_hist_out_93_93, ex5_btb_hist_out_92_92, ex5_btb_hist_out_91_91, ex5_btb_hist_out_90_90,
      ex5_btb_hist_out_89_89, ex5_btb_hist_out_88_88, ex5_btb_hist_out_87_87, ex5_btb_hist_out_86_86,
      ex5_btb_hist_out_85_85, ex5_btb_hist_out_84_84, ex5_btb_hist_out_83_83, ex5_btb_hist_out_82_82,
      ex5_btb_hist_out_81_81, ex5_btb_hist_out_80_80, ex5_btb_hist_out_79_79, ex5_btb_hist_out_78_78,
      ex5_btb_hist_out_77_77, ex5_btb_hist_out_76_76, ex5_btb_hist_out_75_75, ex5_btb_hist_out_74_74,
      ex5_btb_hist_out_73_73, ex5_btb_hist_out_72_72, ex5_btb_hist_out_71_71, ex5_btb_hist_out_70_70,
      ex5_btb_hist_out_69_69, ex5_btb_hist_out_68_68, ex5_btb_hist_out_67_67, ex5_btb_hist_out_66_66,
      ex5_btb_hist_out_65_65, ex5_btb_hist_out_64_64, ex5_btb_hist_out_63_63, ex5_btb_hist_out_62_62,
      ex5_btb_hist_out_61_61, ex5_btb_hist_out_60_60, ex5_btb_hist_out_59_59, ex5_btb_hist_out_58_58,
      ex5_btb_hist_out_57_57, ex5_btb_hist_out_56_56, ex5_btb_hist_out_55_55, ex5_btb_hist_out_54_54,
      ex5_btb_hist_out_53_53, ex5_btb_hist_out_52_52, ex5_btb_hist_out_51_51, ex5_btb_hist_out_50_50,
      ex5_btb_hist_out_49_49, ex5_btb_hist_out_48_48, ex5_btb_hist_out_47_47, ex5_btb_hist_out_46_46,
      ex5_btb_hist_out_45_45, ex5_btb_hist_out_44_44, ex5_btb_hist_out_43_43, ex5_btb_hist_out_42_42,
      ex5_btb_hist_out_41_41, ex5_btb_hist_out_40_40, ex5_btb_hist_out_39_39, ex5_btb_hist_out_38_38,
      ex5_btb_hist_out_37_37, ex5_btb_hist_out_36_36, ex5_btb_hist_out_35_35, ex5_btb_hist_out_34_34,
      ex5_btb_hist_out_33_33, ex5_btb_hist_out_32_32, ex5_btb_hist_out_31_31, ex5_btb_hist_out_30_30,
      ex5_btb_hist_out_29_29, ex5_btb_hist_out_28_28, ex5_btb_hist_out_27_27, ex5_btb_hist_out_26_26,
      ex5_btb_hist_out_25_25, ex5_btb_hist_out_24_24, ex5_btb_hist_out_23_23, ex5_btb_hist_out_22_22,
      ex5_btb_hist_out_21_21, ex5_btb_hist_out_20_20, ex5_btb_hist_out_19_19, ex5_btb_hist_out_18_18,
      ex5_btb_hist_out_17_17, ex5_btb_hist_out_16_16, ex5_btb_hist_out_15_15, ex5_btb_hist_out_14_14,
      ex5_btb_hist_out_13_13, ex5_btb_hist_out_12_12, ex5_btb_hist_out_11_11, ex5_btb_hist_out_10_10,
      ex5_btb_hist_out_9_9, ex5_btb_hist_out_8_8, ex5_btb_hist_out_7_7, ex5_btb_hist_out_6_6,
      ex5_btb_hist_out_5_5, ex5_btb_hist_out_4_4, ex5_btb_hist_out_3_3, ex5_btb_hist_out_2_2,
      ex5_btb_hist_out_1_1, ex5_btb_hist_out_0_0
    )
    iu3_nfg_d_19_2 <= (ic_bp_iu2_ifar[19..2] + lit(1, width: 18)).resize(18)
    iu3_nfg_d <= cat(iu3_nfg_d_19_2, lit(0, width: 2))
    scan_out_0_0 <= bcache_data7_reg_scout[0]
    scan_out_1_1 <= iu4_ifar_reg_scout[0]
    scan_out <= cat(scan_out_1_1, scan_out_0_0)
    sov0 <= cat(
      iu0_btb_hist_reg_scout, iu1_btb_hist_reg_scout, iu2_btb_hist_reg_scout, gshare_reg_scout,
      gshare_shift0_reg_scout, cp_gshare_reg_scout, cp_gs_count_reg_scout, cp_gs_taken_reg_scout,
      iu1_gs_pos_reg_scout, iu2_gs_pos_reg_scout, iu3_gs_pos_reg_scout, iu1_gshare_reg_scout,
      iu2_gshare_reg_scout, iu3_bh_reg_scout, iu3_lk_reg_scout, iu3_aa_reg_scout, iu3_b_reg_scout,
      iu3_bclr_reg_scout, iu3_bcctr_reg_scout, iu3_opcode_reg_scout, iu3_bo_reg_scout,
      iu3_bi_reg_scout, iu3_tar_reg_scout, iu3_ifar_reg_scout, iu3_ifar_pri_reg_scout,
      iu3_pr_val_reg_scout, iu3_lnk_reg_scout, iu3_btb_reg_scout, iu3_nfg_reg_scout,
      iu3_val_reg_scout, iu3_0_instr_reg_scout, iu3_1_instr_reg_scout, iu3_2_instr_reg_scout,
      iu3_3_instr_reg_scout, iu3_btb_redirect_reg_scout, iu3_btb_misdirect_reg_scout,
      iu3_btb_link_reg_scout, iu4_redirect_ifar_reg_scout, iu4_redirect_reg_scout,
      iu4_ls_push_reg_scout, iu4_ls_pop_reg_scout, iu4_ifar_reg_scout
    )
    sov1 <= cat(
      iu5_ls_t0_ptr_reg_scout, iu5_ls_t00_reg_scout, iu5_ls_t01_reg_scout, iu5_ls_t02_reg_scout,
      iu5_ls_t03_reg_scout, iu5_ls_t04_reg_scout, iu5_ls_t05_reg_scout, iu5_ls_t06_reg_scout,
      iu5_ls_t07_reg_scout, ex6_ls_t00_reg_scout, ex6_ls_t01_reg_scout, ex6_ls_t02_reg_scout,
      ex6_ls_t03_reg_scout, ex6_ls_t04_reg_scout, ex6_ls_t05_reg_scout, ex6_ls_t06_reg_scout,
      ex6_ls_t07_reg_scout, ex5_val_reg_scout, ex5_ifar_reg_scout, ex5_bh_update_reg_scout,
      ex5_gshare_reg_scout, ex5_bh0_hist_reg_scout, ex5_bh1_hist_reg_scout, ex5_bh2_hist_reg_scout,
      ex5_br_pred_reg_scout, ex5_bcctr_reg_scout, ex5_bta_reg_scout, ex5_br_taken_reg_scout,
      ex5_ls_ptr_reg_scout, ex5_bclr_reg_scout, ex5_getNIA_reg_scout, ex5_group_reg_scout,
      ex5_lk_reg_scout, ex5_bh_reg_scout, ex5_ls_push_reg_scout, ex5_ls_pop_reg_scout,
      ex5_flush_reg_scout, ex5_btb_hist_reg_scout, ex5_btb_entry_reg_scout, ex5_btb_repl_reg_scout,
      ex6_ls_t0_ptr_reg_scout, bp_config_reg_scout, br_iu_gshare_reg_scout, br_iu_ls_ptr_reg_scout,
      br_iu_ls_data_reg_scout, br_iu_ls_update_reg_scout, br_iu_redirect_reg_scout,
      cp_flush_reg_scout, iu_flush_reg_scout, bcache_data0_reg_scout, bcache_data1_reg_scout,
      bcache_data2_reg_scout, bcache_data3_reg_scout, bcache_data4_reg_scout, bcache_data5_reg_scout,
      bcache_data6_reg_scout, bcache_data7_reg_scout
    )
  end
end
