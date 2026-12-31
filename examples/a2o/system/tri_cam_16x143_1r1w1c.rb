# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2022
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
#
# //********************************************************************
# //* TITLE: I-ERAT CAM Tri-Library Model
# //* NAME: tri_cam_16x143_1r1w1c
# //********************************************************************
#
# // sim version, clk1x

# dev/verilog/trilib/tri_cam_16x143_1r1w1c.v:40 (fixed configuration)
class TriCam16x1431r1w1c < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "tri_cam_16x143_1r1w1c"
  end

  input :gnd
  input :vdd
  input :vcs
  input :clk
  input :rst
  input :tc_ccflush_dc
  input :tc_scan_dis_dc_b
  input :tc_scan_diag_dc
  input :tc_lbist_en_dc
  input :an_ac_atpg_en_dc
  input :lcb_d_mode_dc
  input :lcb_clkoff_dc_b
  input :lcb_act_dis_dc
  input :lcb_mpw1_dc_b, width: 4
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc, width: 4
  input :pc_sg_2
  input :pc_func_slp_sl_thold_2
  input :pc_func_slp_nsl_thold_2
  input :pc_regf_slp_sl_thold_2
  input :pc_time_sl_thold_2
  input :pc_fce_2
  input :func_scan_in
  output :func_scan_out
  input :regfile_scan_in, width: 5
  output :regfile_scan_out, width: 5
  input :time_scan_in
  output :time_scan_out
  input :rd_val
  input :rd_val_late
  input :rw_entry, width: 4
  input :wr_array_data, width: 68
  input :wr_cam_data, width: 84
  input :wr_array_val, width: 2
  input :wr_cam_val, width: 2
  input :wr_val_early
  input :comp_request
  input :comp_addr, width: 52
  input :addr_enable, width: 2
  input :comp_pgsize, width: 3
  input :pgsize_enable
  input :comp_class, width: 2
  input :class_enable, width: 3
  input :comp_extclass, width: 2
  input :extclass_enable, width: 2
  input :comp_state, width: 2
  input :state_enable, width: 2
  input :comp_thdid, width: 4
  input :thdid_enable, width: 2
  input :comp_pid, width: 8
  input :pid_enable
  input :comp_invalidate
  input :flash_invalidate
  output :array_cmp_data, width: 68
  output :rd_array_data, width: 68
  output :cam_cmp_data, width: 84
  output :cam_hit
  output :cam_hit_entry, width: 4
  output :entry_match, width: 16
  output :entry_valid, width: 16
  output :rd_cam_data, width: 84
  input :bypass_mux_enab_np1
  input :bypass_attr_np1, width: 21
  output :attr_np2, width: 21
  output :rpn_np2, width: 30

  wire :bram0_addra, width: 9
  wire :bram0_addrb, width: 9
  wire :bram1_addra, width: 11
  wire :bram1_addrb, width: 11
  wire :bram2_addra, width: 10
  wire :bram2_addrb, width: 10
  wire :bram0_wea
  wire :bram1_wea
  wire :bram2_wea
  wire :array_cmp_data_bram, width: 56
  wire :array_cmp_data_bramp, width: 7
  wire :comp_addr_np1_d, width: 30
  wire :comp_addr_np1_q, width: 30
  wire :rpn_np2_d, width: 30
  wire :rpn_np2_q, width: 30
  wire :attr_np2_d, width: 21
  wire :attr_np2_q, width: 21
  wire :entry0_epn_d, width: 52
  wire :entry0_epn_q, width: 52
  wire :entry0_xbit_d
  wire :entry0_xbit_q
  wire :entry0_size_d, width: 3
  wire :entry0_size_q, width: 3
  wire :entry0_v_d
  wire :entry0_v_q
  wire :entry0_thdid_d, width: 4
  wire :entry0_thdid_q, width: 4
  wire :entry0_class_d, width: 2
  wire :entry0_class_q, width: 2
  wire :entry0_extclass_d, width: 2
  wire :entry0_extclass_q, width: 2
  wire :entry0_hv_d
  wire :entry0_hv_q
  wire :entry0_ds_d
  wire :entry0_ds_q
  wire :entry0_pid_d, width: 8
  wire :entry0_pid_q, width: 8
  wire :entry0_cmpmask_d, width: 9
  wire :entry0_cmpmask_q, width: 9
  wire :entry0_parity_d, width: 10
  wire :entry0_parity_q, width: 10
  wire :wr_entry0_sel, width: 2
  wire :entry0_inval
  wire :entry0_v_muxsel, width: 2
  wire :entry0_cam_vec, width: 84
  wire :entry1_epn_d, width: 52
  wire :entry1_epn_q, width: 52
  wire :entry1_xbit_d
  wire :entry1_xbit_q
  wire :entry1_size_d, width: 3
  wire :entry1_size_q, width: 3
  wire :entry1_v_d
  wire :entry1_v_q
  wire :entry1_thdid_d, width: 4
  wire :entry1_thdid_q, width: 4
  wire :entry1_class_d, width: 2
  wire :entry1_class_q, width: 2
  wire :entry1_extclass_d, width: 2
  wire :entry1_extclass_q, width: 2
  wire :entry1_hv_d
  wire :entry1_hv_q
  wire :entry1_ds_d
  wire :entry1_ds_q
  wire :entry1_pid_d, width: 8
  wire :entry1_pid_q, width: 8
  wire :entry1_cmpmask_d, width: 9
  wire :entry1_cmpmask_q, width: 9
  wire :entry1_parity_d, width: 10
  wire :entry1_parity_q, width: 10
  wire :wr_entry1_sel, width: 2
  wire :entry1_inval
  wire :entry1_v_muxsel, width: 2
  wire :entry1_cam_vec, width: 84
  wire :entry2_epn_d, width: 52
  wire :entry2_epn_q, width: 52
  wire :entry2_xbit_d
  wire :entry2_xbit_q
  wire :entry2_size_d, width: 3
  wire :entry2_size_q, width: 3
  wire :entry2_v_d
  wire :entry2_v_q
  wire :entry2_thdid_d, width: 4
  wire :entry2_thdid_q, width: 4
  wire :entry2_class_d, width: 2
  wire :entry2_class_q, width: 2
  wire :entry2_extclass_d, width: 2
  wire :entry2_extclass_q, width: 2
  wire :entry2_hv_d
  wire :entry2_hv_q
  wire :entry2_ds_d
  wire :entry2_ds_q
  wire :entry2_pid_d, width: 8
  wire :entry2_pid_q, width: 8
  wire :entry2_cmpmask_d, width: 9
  wire :entry2_cmpmask_q, width: 9
  wire :entry2_parity_d, width: 10
  wire :entry2_parity_q, width: 10
  wire :wr_entry2_sel, width: 2
  wire :entry2_inval
  wire :entry2_v_muxsel, width: 2
  wire :entry2_cam_vec, width: 84
  wire :entry3_epn_d, width: 52
  wire :entry3_epn_q, width: 52
  wire :entry3_xbit_d
  wire :entry3_xbit_q
  wire :entry3_size_d, width: 3
  wire :entry3_size_q, width: 3
  wire :entry3_v_d
  wire :entry3_v_q
  wire :entry3_thdid_d, width: 4
  wire :entry3_thdid_q, width: 4
  wire :entry3_class_d, width: 2
  wire :entry3_class_q, width: 2
  wire :entry3_extclass_d, width: 2
  wire :entry3_extclass_q, width: 2
  wire :entry3_hv_d
  wire :entry3_hv_q
  wire :entry3_ds_d
  wire :entry3_ds_q
  wire :entry3_pid_d, width: 8
  wire :entry3_pid_q, width: 8
  wire :entry3_cmpmask_d, width: 9
  wire :entry3_cmpmask_q, width: 9
  wire :entry3_parity_d, width: 10
  wire :entry3_parity_q, width: 10
  wire :wr_entry3_sel, width: 2
  wire :entry3_inval
  wire :entry3_v_muxsel, width: 2
  wire :entry3_cam_vec, width: 84
  wire :entry4_epn_d, width: 52
  wire :entry4_epn_q, width: 52
  wire :entry4_xbit_d
  wire :entry4_xbit_q
  wire :entry4_size_d, width: 3
  wire :entry4_size_q, width: 3
  wire :entry4_v_d
  wire :entry4_v_q
  wire :entry4_thdid_d, width: 4
  wire :entry4_thdid_q, width: 4
  wire :entry4_class_d, width: 2
  wire :entry4_class_q, width: 2
  wire :entry4_extclass_d, width: 2
  wire :entry4_extclass_q, width: 2
  wire :entry4_hv_d
  wire :entry4_hv_q
  wire :entry4_ds_d
  wire :entry4_ds_q
  wire :entry4_pid_d, width: 8
  wire :entry4_pid_q, width: 8
  wire :entry4_cmpmask_d, width: 9
  wire :entry4_cmpmask_q, width: 9
  wire :entry4_parity_d, width: 10
  wire :entry4_parity_q, width: 10
  wire :wr_entry4_sel, width: 2
  wire :entry4_inval
  wire :entry4_v_muxsel, width: 2
  wire :entry4_cam_vec, width: 84
  wire :entry5_epn_d, width: 52
  wire :entry5_epn_q, width: 52
  wire :entry5_xbit_d
  wire :entry5_xbit_q
  wire :entry5_size_d, width: 3
  wire :entry5_size_q, width: 3
  wire :entry5_v_d
  wire :entry5_v_q
  wire :entry5_thdid_d, width: 4
  wire :entry5_thdid_q, width: 4
  wire :entry5_class_d, width: 2
  wire :entry5_class_q, width: 2
  wire :entry5_extclass_d, width: 2
  wire :entry5_extclass_q, width: 2
  wire :entry5_hv_d
  wire :entry5_hv_q
  wire :entry5_ds_d
  wire :entry5_ds_q
  wire :entry5_pid_d, width: 8
  wire :entry5_pid_q, width: 8
  wire :entry5_cmpmask_d, width: 9
  wire :entry5_cmpmask_q, width: 9
  wire :entry5_parity_d, width: 10
  wire :entry5_parity_q, width: 10
  wire :wr_entry5_sel, width: 2
  wire :entry5_inval
  wire :entry5_v_muxsel, width: 2
  wire :entry5_cam_vec, width: 84
  wire :entry6_epn_d, width: 52
  wire :entry6_epn_q, width: 52
  wire :entry6_xbit_d
  wire :entry6_xbit_q
  wire :entry6_size_d, width: 3
  wire :entry6_size_q, width: 3
  wire :entry6_v_d
  wire :entry6_v_q
  wire :entry6_thdid_d, width: 4
  wire :entry6_thdid_q, width: 4
  wire :entry6_class_d, width: 2
  wire :entry6_class_q, width: 2
  wire :entry6_extclass_d, width: 2
  wire :entry6_extclass_q, width: 2
  wire :entry6_hv_d
  wire :entry6_hv_q
  wire :entry6_ds_d
  wire :entry6_ds_q
  wire :entry6_pid_d, width: 8
  wire :entry6_pid_q, width: 8
  wire :entry6_cmpmask_d, width: 9
  wire :entry6_cmpmask_q, width: 9
  wire :entry6_parity_d, width: 10
  wire :entry6_parity_q, width: 10
  wire :wr_entry6_sel, width: 2
  wire :entry6_inval
  wire :entry6_v_muxsel, width: 2
  wire :entry6_cam_vec, width: 84
  wire :entry7_epn_d, width: 52
  wire :entry7_epn_q, width: 52
  wire :entry7_xbit_d
  wire :entry7_xbit_q
  wire :entry7_size_d, width: 3
  wire :entry7_size_q, width: 3
  wire :entry7_v_d
  wire :entry7_v_q
  wire :entry7_thdid_d, width: 4
  wire :entry7_thdid_q, width: 4
  wire :entry7_class_d, width: 2
  wire :entry7_class_q, width: 2
  wire :entry7_extclass_d, width: 2
  wire :entry7_extclass_q, width: 2
  wire :entry7_hv_d
  wire :entry7_hv_q
  wire :entry7_ds_d
  wire :entry7_ds_q
  wire :entry7_pid_d, width: 8
  wire :entry7_pid_q, width: 8
  wire :entry7_cmpmask_d, width: 9
  wire :entry7_cmpmask_q, width: 9
  wire :entry7_parity_d, width: 10
  wire :entry7_parity_q, width: 10
  wire :wr_entry7_sel, width: 2
  wire :entry7_inval
  wire :entry7_v_muxsel, width: 2
  wire :entry7_cam_vec, width: 84
  wire :entry8_epn_d, width: 52
  wire :entry8_epn_q, width: 52
  wire :entry8_xbit_d
  wire :entry8_xbit_q
  wire :entry8_size_d, width: 3
  wire :entry8_size_q, width: 3
  wire :entry8_v_d
  wire :entry8_v_q
  wire :entry8_thdid_d, width: 4
  wire :entry8_thdid_q, width: 4
  wire :entry8_class_d, width: 2
  wire :entry8_class_q, width: 2
  wire :entry8_extclass_d, width: 2
  wire :entry8_extclass_q, width: 2
  wire :entry8_hv_d
  wire :entry8_hv_q
  wire :entry8_ds_d
  wire :entry8_ds_q
  wire :entry8_pid_d, width: 8
  wire :entry8_pid_q, width: 8
  wire :entry8_cmpmask_d, width: 9
  wire :entry8_cmpmask_q, width: 9
  wire :entry8_parity_d, width: 10
  wire :entry8_parity_q, width: 10
  wire :wr_entry8_sel, width: 2
  wire :entry8_inval
  wire :entry8_v_muxsel, width: 2
  wire :entry8_cam_vec, width: 84
  wire :entry9_epn_d, width: 52
  wire :entry9_epn_q, width: 52
  wire :entry9_xbit_d
  wire :entry9_xbit_q
  wire :entry9_size_d, width: 3
  wire :entry9_size_q, width: 3
  wire :entry9_v_d
  wire :entry9_v_q
  wire :entry9_thdid_d, width: 4
  wire :entry9_thdid_q, width: 4
  wire :entry9_class_d, width: 2
  wire :entry9_class_q, width: 2
  wire :entry9_extclass_d, width: 2
  wire :entry9_extclass_q, width: 2
  wire :entry9_hv_d
  wire :entry9_hv_q
  wire :entry9_ds_d
  wire :entry9_ds_q
  wire :entry9_pid_d, width: 8
  wire :entry9_pid_q, width: 8
  wire :entry9_cmpmask_d, width: 9
  wire :entry9_cmpmask_q, width: 9
  wire :entry9_parity_d, width: 10
  wire :entry9_parity_q, width: 10
  wire :wr_entry9_sel, width: 2
  wire :entry9_inval
  wire :entry9_v_muxsel, width: 2
  wire :entry9_cam_vec, width: 84
  wire :entry10_epn_d, width: 52
  wire :entry10_epn_q, width: 52
  wire :entry10_xbit_d
  wire :entry10_xbit_q
  wire :entry10_size_d, width: 3
  wire :entry10_size_q, width: 3
  wire :entry10_v_d
  wire :entry10_v_q
  wire :entry10_thdid_d, width: 4
  wire :entry10_thdid_q, width: 4
  wire :entry10_class_d, width: 2
  wire :entry10_class_q, width: 2
  wire :entry10_extclass_d, width: 2
  wire :entry10_extclass_q, width: 2
  wire :entry10_hv_d
  wire :entry10_hv_q
  wire :entry10_ds_d
  wire :entry10_ds_q
  wire :entry10_pid_d, width: 8
  wire :entry10_pid_q, width: 8
  wire :entry10_cmpmask_d, width: 9
  wire :entry10_cmpmask_q, width: 9
  wire :entry10_parity_d, width: 10
  wire :entry10_parity_q, width: 10
  wire :wr_entry10_sel, width: 2
  wire :entry10_inval
  wire :entry10_v_muxsel, width: 2
  wire :entry10_cam_vec, width: 84
  wire :entry11_epn_d, width: 52
  wire :entry11_epn_q, width: 52
  wire :entry11_xbit_d
  wire :entry11_xbit_q
  wire :entry11_size_d, width: 3
  wire :entry11_size_q, width: 3
  wire :entry11_v_d
  wire :entry11_v_q
  wire :entry11_thdid_d, width: 4
  wire :entry11_thdid_q, width: 4
  wire :entry11_class_d, width: 2
  wire :entry11_class_q, width: 2
  wire :entry11_extclass_d, width: 2
  wire :entry11_extclass_q, width: 2
  wire :entry11_hv_d
  wire :entry11_hv_q
  wire :entry11_ds_d
  wire :entry11_ds_q
  wire :entry11_pid_d, width: 8
  wire :entry11_pid_q, width: 8
  wire :entry11_cmpmask_d, width: 9
  wire :entry11_cmpmask_q, width: 9
  wire :entry11_parity_d, width: 10
  wire :entry11_parity_q, width: 10
  wire :wr_entry11_sel, width: 2
  wire :entry11_inval
  wire :entry11_v_muxsel, width: 2
  wire :entry11_cam_vec, width: 84
  wire :entry12_epn_d, width: 52
  wire :entry12_epn_q, width: 52
  wire :entry12_xbit_d
  wire :entry12_xbit_q
  wire :entry12_size_d, width: 3
  wire :entry12_size_q, width: 3
  wire :entry12_v_d
  wire :entry12_v_q
  wire :entry12_thdid_d, width: 4
  wire :entry12_thdid_q, width: 4
  wire :entry12_class_d, width: 2
  wire :entry12_class_q, width: 2
  wire :entry12_extclass_d, width: 2
  wire :entry12_extclass_q, width: 2
  wire :entry12_hv_d
  wire :entry12_hv_q
  wire :entry12_ds_d
  wire :entry12_ds_q
  wire :entry12_pid_d, width: 8
  wire :entry12_pid_q, width: 8
  wire :entry12_cmpmask_d, width: 9
  wire :entry12_cmpmask_q, width: 9
  wire :entry12_parity_d, width: 10
  wire :entry12_parity_q, width: 10
  wire :wr_entry12_sel, width: 2
  wire :entry12_inval
  wire :entry12_v_muxsel, width: 2
  wire :entry12_cam_vec, width: 84
  wire :entry13_epn_d, width: 52
  wire :entry13_epn_q, width: 52
  wire :entry13_xbit_d
  wire :entry13_xbit_q
  wire :entry13_size_d, width: 3
  wire :entry13_size_q, width: 3
  wire :entry13_v_d
  wire :entry13_v_q
  wire :entry13_thdid_d, width: 4
  wire :entry13_thdid_q, width: 4
  wire :entry13_class_d, width: 2
  wire :entry13_class_q, width: 2
  wire :entry13_extclass_d, width: 2
  wire :entry13_extclass_q, width: 2
  wire :entry13_hv_d
  wire :entry13_hv_q
  wire :entry13_ds_d
  wire :entry13_ds_q
  wire :entry13_pid_d, width: 8
  wire :entry13_pid_q, width: 8
  wire :entry13_cmpmask_d, width: 9
  wire :entry13_cmpmask_q, width: 9
  wire :entry13_parity_d, width: 10
  wire :entry13_parity_q, width: 10
  wire :wr_entry13_sel, width: 2
  wire :entry13_inval
  wire :entry13_v_muxsel, width: 2
  wire :entry13_cam_vec, width: 84
  wire :entry14_epn_d, width: 52
  wire :entry14_epn_q, width: 52
  wire :entry14_xbit_d
  wire :entry14_xbit_q
  wire :entry14_size_d, width: 3
  wire :entry14_size_q, width: 3
  wire :entry14_v_d
  wire :entry14_v_q
  wire :entry14_thdid_d, width: 4
  wire :entry14_thdid_q, width: 4
  wire :entry14_class_d, width: 2
  wire :entry14_class_q, width: 2
  wire :entry14_extclass_d, width: 2
  wire :entry14_extclass_q, width: 2
  wire :entry14_hv_d
  wire :entry14_hv_q
  wire :entry14_ds_d
  wire :entry14_ds_q
  wire :entry14_pid_d, width: 8
  wire :entry14_pid_q, width: 8
  wire :entry14_cmpmask_d, width: 9
  wire :entry14_cmpmask_q, width: 9
  wire :entry14_parity_d, width: 10
  wire :entry14_parity_q, width: 10
  wire :wr_entry14_sel, width: 2
  wire :entry14_inval
  wire :entry14_v_muxsel, width: 2
  wire :entry14_cam_vec, width: 84
  wire :entry15_epn_d, width: 52
  wire :entry15_epn_q, width: 52
  wire :entry15_xbit_d
  wire :entry15_xbit_q
  wire :entry15_size_d, width: 3
  wire :entry15_size_q, width: 3
  wire :entry15_v_d
  wire :entry15_v_q
  wire :entry15_thdid_d, width: 4
  wire :entry15_thdid_q, width: 4
  wire :entry15_class_d, width: 2
  wire :entry15_class_q, width: 2
  wire :entry15_extclass_d, width: 2
  wire :entry15_extclass_q, width: 2
  wire :entry15_hv_d
  wire :entry15_hv_q
  wire :entry15_ds_d
  wire :entry15_ds_q
  wire :entry15_pid_d, width: 8
  wire :entry15_pid_q, width: 8
  wire :entry15_cmpmask_d, width: 9
  wire :entry15_cmpmask_q, width: 9
  wire :entry15_parity_d, width: 10
  wire :entry15_parity_q, width: 10
  wire :wr_entry15_sel, width: 2
  wire :entry15_inval
  wire :entry15_v_muxsel, width: 2
  wire :entry15_cam_vec, width: 84
  wire :cam_cmp_data_muxsel, width: 5
  wire :rd_cam_data_muxsel, width: 5
  wire :cam_cmp_data_np1, width: 84
  wire :array_cmp_data_np1, width: 68
  wire :wr_array_data_bram, width: 73
  wire :rd_array_data_d_std, width: 73
  wire :array_cmp_data_bram_std, width: 56
  wire :array_cmp_data_bramp_std, width: 7
  wire :rd_array_data_d, width: 68
  wire :rd_array_data_q, width: 68
  wire :cam_cmp_data_d, width: 84
  wire :cam_cmp_data_q, width: 84
  wire :cam_cmp_parity_d, width: 10
  wire :cam_cmp_parity_q, width: 10
  wire :rd_cam_data_d, width: 84
  wire :rd_cam_data_q, width: 84
  wire :entry_match_d, width: 16
  wire :entry_match_q, width: 16
  wire :match_vec, width: 16
  wire :cam_hit_entry_d, width: 4
  wire :cam_hit_entry_q, width: 4
  wire :cam_hit_d
  wire :cam_hit_q
  wire :toggle_d
  wire :toggle_q
  wire :toggle2x_d
  wire :toggle2x_q
  wire :unused
  wire :i, width: 32
  wire :loc_0_dat, width: 63
  wire :loc_1_dat, width: 63
  wire :loc_2_dat, width: 63
  wire :loc_3_dat, width: 63
  wire :loc_4_dat, width: 63
  wire :loc_5_dat, width: 63
  wire :loc_6_dat, width: 63
  wire :loc_7_dat, width: 63
  wire :loc_8_dat, width: 63
  wire :loc_9_dat, width: 63
  wire :loc_10_dat, width: 63
  wire :loc_11_dat, width: 63
  wire :loc_12_dat, width: 63
  wire :loc_13_dat, width: 63
  wire :loc_14_dat, width: 63
  wire :loc_15_dat, width: 63
  wire :mem_write_en
  wire :mem_write_data, width: 63
  wire :matchline_comb0_entry_cmpmask, width: 4
  wire :matchline_comb0_entry_xbitmask, width: 4
  wire :matchline_comb0_match
  wire :matchline_comb1_entry_cmpmask, width: 4
  wire :matchline_comb1_entry_xbitmask, width: 4
  wire :matchline_comb1_match
  wire :matchline_comb2_entry_cmpmask, width: 4
  wire :matchline_comb2_entry_xbitmask, width: 4
  wire :matchline_comb2_match
  wire :matchline_comb3_entry_cmpmask, width: 4
  wire :matchline_comb3_entry_xbitmask, width: 4
  wire :matchline_comb3_match
  wire :matchline_comb4_entry_cmpmask, width: 4
  wire :matchline_comb4_entry_xbitmask, width: 4
  wire :matchline_comb4_match
  wire :matchline_comb5_entry_cmpmask, width: 4
  wire :matchline_comb5_entry_xbitmask, width: 4
  wire :matchline_comb5_match
  wire :matchline_comb6_entry_cmpmask, width: 4
  wire :matchline_comb6_entry_xbitmask, width: 4
  wire :matchline_comb6_match
  wire :matchline_comb7_entry_cmpmask, width: 4
  wire :matchline_comb7_entry_xbitmask, width: 4
  wire :matchline_comb7_match
  wire :matchline_comb8_entry_cmpmask, width: 4
  wire :matchline_comb8_entry_xbitmask, width: 4
  wire :matchline_comb8_match
  wire :matchline_comb9_entry_cmpmask, width: 4
  wire :matchline_comb9_entry_xbitmask, width: 4
  wire :matchline_comb9_match
  wire :matchline_comb10_entry_cmpmask, width: 4
  wire :matchline_comb10_entry_xbitmask, width: 4
  wire :matchline_comb10_match
  wire :matchline_comb11_entry_cmpmask, width: 4
  wire :matchline_comb11_entry_xbitmask, width: 4
  wire :matchline_comb11_match
  wire :matchline_comb12_entry_cmpmask, width: 4
  wire :matchline_comb12_entry_xbitmask, width: 4
  wire :matchline_comb12_match
  wire :matchline_comb13_entry_cmpmask, width: 4
  wire :matchline_comb13_entry_xbitmask, width: 4
  wire :matchline_comb13_match
  wire :matchline_comb14_entry_cmpmask, width: 4
  wire :matchline_comb14_entry_xbitmask, width: 4
  wire :matchline_comb14_match
  wire :matchline_comb15_entry_cmpmask, width: 4
  wire :matchline_comb15_entry_xbitmask, width: 4
  wire :matchline_comb15_match
  wire :wr_entry0_sel_0_0
  wire :wr_entry0_sel_1_1
  wire :entry0_epn_d_19_0, width: 20
  wire :entry0_epn_d_51_20, width: 32
  wire :entry0_parity_d_0_0
  wire :entry0_parity_d_1_1
  wire :entry0_parity_d_2_2
  wire :entry0_parity_d_5_3, width: 3
  wire :entry0_parity_d_9_6, width: 4
  wire :wr_entry1_sel_0_0
  wire :wr_entry1_sel_1_1
  wire :entry1_epn_d_19_0, width: 20
  wire :entry1_epn_d_51_20, width: 32
  wire :entry1_parity_d_0_0
  wire :entry1_parity_d_1_1
  wire :entry1_parity_d_2_2
  wire :entry1_parity_d_5_3, width: 3
  wire :entry1_parity_d_9_6, width: 4
  wire :wr_entry2_sel_0_0
  wire :wr_entry2_sel_1_1
  wire :entry2_epn_d_19_0, width: 20
  wire :entry2_epn_d_51_20, width: 32
  wire :entry2_parity_d_0_0
  wire :entry2_parity_d_1_1
  wire :entry2_parity_d_2_2
  wire :entry2_parity_d_5_3, width: 3
  wire :entry2_parity_d_9_6, width: 4
  wire :wr_entry3_sel_0_0
  wire :wr_entry3_sel_1_1
  wire :entry3_epn_d_19_0, width: 20
  wire :entry3_epn_d_51_20, width: 32
  wire :entry3_parity_d_0_0
  wire :entry3_parity_d_1_1
  wire :entry3_parity_d_2_2
  wire :entry3_parity_d_5_3, width: 3
  wire :entry3_parity_d_9_6, width: 4
  wire :wr_entry4_sel_0_0
  wire :wr_entry4_sel_1_1
  wire :entry4_epn_d_19_0, width: 20
  wire :entry4_epn_d_51_20, width: 32
  wire :entry4_parity_d_0_0
  wire :entry4_parity_d_1_1
  wire :entry4_parity_d_2_2
  wire :entry4_parity_d_5_3, width: 3
  wire :entry4_parity_d_9_6, width: 4
  wire :wr_entry5_sel_0_0
  wire :wr_entry5_sel_1_1
  wire :entry5_epn_d_19_0, width: 20
  wire :entry5_epn_d_51_20, width: 32
  wire :entry5_parity_d_0_0
  wire :entry5_parity_d_1_1
  wire :entry5_parity_d_2_2
  wire :entry5_parity_d_5_3, width: 3
  wire :entry5_parity_d_9_6, width: 4
  wire :wr_entry6_sel_0_0
  wire :wr_entry6_sel_1_1
  wire :entry6_epn_d_19_0, width: 20
  wire :entry6_epn_d_51_20, width: 32
  wire :entry6_parity_d_0_0
  wire :entry6_parity_d_1_1
  wire :entry6_parity_d_2_2
  wire :entry6_parity_d_5_3, width: 3
  wire :entry6_parity_d_9_6, width: 4
  wire :wr_entry7_sel_0_0
  wire :wr_entry7_sel_1_1
  wire :entry7_epn_d_19_0, width: 20
  wire :entry7_epn_d_51_20, width: 32
  wire :entry7_parity_d_0_0
  wire :entry7_parity_d_1_1
  wire :entry7_parity_d_2_2
  wire :entry7_parity_d_5_3, width: 3
  wire :entry7_parity_d_9_6, width: 4
  wire :wr_entry8_sel_0_0
  wire :wr_entry8_sel_1_1
  wire :entry8_epn_d_19_0, width: 20
  wire :entry8_epn_d_51_20, width: 32
  wire :entry8_parity_d_0_0
  wire :entry8_parity_d_1_1
  wire :entry8_parity_d_2_2
  wire :entry8_parity_d_5_3, width: 3
  wire :entry8_parity_d_9_6, width: 4
  wire :wr_entry9_sel_0_0
  wire :wr_entry9_sel_1_1
  wire :entry9_epn_d_19_0, width: 20
  wire :entry9_epn_d_51_20, width: 32
  wire :entry9_parity_d_0_0
  wire :entry9_parity_d_1_1
  wire :entry9_parity_d_2_2
  wire :entry9_parity_d_5_3, width: 3
  wire :entry9_parity_d_9_6, width: 4
  wire :wr_entry10_sel_0_0
  wire :wr_entry10_sel_1_1
  wire :entry10_epn_d_19_0, width: 20
  wire :entry10_epn_d_51_20, width: 32
  wire :entry10_parity_d_0_0
  wire :entry10_parity_d_1_1
  wire :entry10_parity_d_2_2
  wire :entry10_parity_d_5_3, width: 3
  wire :entry10_parity_d_9_6, width: 4
  wire :wr_entry11_sel_0_0
  wire :wr_entry11_sel_1_1
  wire :entry11_epn_d_19_0, width: 20
  wire :entry11_epn_d_51_20, width: 32
  wire :entry11_parity_d_0_0
  wire :entry11_parity_d_1_1
  wire :entry11_parity_d_2_2
  wire :entry11_parity_d_5_3, width: 3
  wire :entry11_parity_d_9_6, width: 4
  wire :wr_entry12_sel_0_0
  wire :wr_entry12_sel_1_1
  wire :entry12_epn_d_19_0, width: 20
  wire :entry12_epn_d_51_20, width: 32
  wire :entry12_parity_d_0_0
  wire :entry12_parity_d_1_1
  wire :entry12_parity_d_2_2
  wire :entry12_parity_d_5_3, width: 3
  wire :entry12_parity_d_9_6, width: 4
  wire :wr_entry13_sel_0_0
  wire :wr_entry13_sel_1_1
  wire :entry13_epn_d_19_0, width: 20
  wire :entry13_epn_d_51_20, width: 32
  wire :entry13_parity_d_0_0
  wire :entry13_parity_d_1_1
  wire :entry13_parity_d_2_2
  wire :entry13_parity_d_5_3, width: 3
  wire :entry13_parity_d_9_6, width: 4
  wire :wr_entry14_sel_0_0
  wire :wr_entry14_sel_1_1
  wire :entry14_epn_d_19_0, width: 20
  wire :entry14_epn_d_51_20, width: 32
  wire :entry14_parity_d_0_0
  wire :entry14_parity_d_1_1
  wire :entry14_parity_d_2_2
  wire :entry14_parity_d_5_3, width: 3
  wire :entry14_parity_d_9_6, width: 4
  wire :wr_entry15_sel_0_0
  wire :wr_entry15_sel_1_1
  wire :entry15_epn_d_19_0, width: 20
  wire :entry15_epn_d_51_20, width: 32
  wire :entry15_parity_d_0_0
  wire :entry15_parity_d_1_1
  wire :entry15_parity_d_2_2
  wire :entry15_parity_d_5_3, width: 3
  wire :entry15_parity_d_9_6, width: 4
  wire :array_cmp_data_np1_67_17, width: 51
  wire :rd_array_data_d_6_0, width: 7
  wire :rd_array_data_d_16_7, width: 10
  wire :rd_array_data_d_31_17, width: 15
  wire :rd_array_data_d_37_32, width: 6
  wire :rd_array_data_d_67_38, width: 30
  wire :rpn_np2_d_3_0, width: 4
  wire :rpn_np2_d_7_4, width: 4
  wire :rpn_np2_d_11_8, width: 4
  wire :rpn_np2_d_17_12, width: 6
  wire :rpn_np2_d_29_18, width: 12
  wire :rd_array_data_d_std_6_0, width: 7
  wire :rd_array_data_d_std_72_17, width: 56

  memory :mem, depth: 16, width: 63, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  sync_write :mem, clock: :clk, enable: :mem_write_en,
             addr: :bram0_addra, data: :mem_write_data

  instance :matchline_comb0, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb0, :addr_in]
  port :addr_enable => [:matchline_comb0, :addr_enable]
  port :comp_pgsize => [:matchline_comb0, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb0, :pgsize_enable]
  port :entry0_size_q => [:matchline_comb0, :entry_size]
  port :matchline_comb0_entry_cmpmask => [:matchline_comb0, :entry_cmpmask]
  port :entry0_xbit_q => [:matchline_comb0, :entry_xbit]
  port :matchline_comb0_entry_xbitmask => [:matchline_comb0, :entry_xbitmask]
  port :entry0_epn_q => [:matchline_comb0, :entry_epn]
  port :comp_class => [:matchline_comb0, :comp_class]
  port :entry0_class_q => [:matchline_comb0, :entry_class]
  port :class_enable => [:matchline_comb0, :class_enable]
  port :comp_extclass => [:matchline_comb0, :comp_extclass]
  port :entry0_extclass_q => [:matchline_comb0, :entry_extclass]
  port :extclass_enable => [:matchline_comb0, :extclass_enable]
  port :comp_state => [:matchline_comb0, :comp_state]
  port :entry0_hv_q => [:matchline_comb0, :entry_hv]
  port :entry0_ds_q => [:matchline_comb0, :entry_ds]
  port :state_enable => [:matchline_comb0, :state_enable]
  port :entry0_thdid_q => [:matchline_comb0, :entry_thdid]
  port :comp_thdid => [:matchline_comb0, :comp_thdid]
  port :thdid_enable => [:matchline_comb0, :thdid_enable]
  port :entry0_pid_q => [:matchline_comb0, :entry_pid]
  port :comp_pid => [:matchline_comb0, :comp_pid]
  port :pid_enable => [:matchline_comb0, :pid_enable]
  port :entry0_v_q => [:matchline_comb0, :entry_v]
  port :comp_invalidate => [:matchline_comb0, :comp_invalidate]
  port [:matchline_comb0, :match] => :matchline_comb0_match

  instance :matchline_comb1, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb1, :addr_in]
  port :addr_enable => [:matchline_comb1, :addr_enable]
  port :comp_pgsize => [:matchline_comb1, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb1, :pgsize_enable]
  port :entry1_size_q => [:matchline_comb1, :entry_size]
  port :matchline_comb1_entry_cmpmask => [:matchline_comb1, :entry_cmpmask]
  port :entry1_xbit_q => [:matchline_comb1, :entry_xbit]
  port :matchline_comb1_entry_xbitmask => [:matchline_comb1, :entry_xbitmask]
  port :entry1_epn_q => [:matchline_comb1, :entry_epn]
  port :comp_class => [:matchline_comb1, :comp_class]
  port :entry1_class_q => [:matchline_comb1, :entry_class]
  port :class_enable => [:matchline_comb1, :class_enable]
  port :comp_extclass => [:matchline_comb1, :comp_extclass]
  port :entry1_extclass_q => [:matchline_comb1, :entry_extclass]
  port :extclass_enable => [:matchline_comb1, :extclass_enable]
  port :comp_state => [:matchline_comb1, :comp_state]
  port :entry1_hv_q => [:matchline_comb1, :entry_hv]
  port :entry1_ds_q => [:matchline_comb1, :entry_ds]
  port :state_enable => [:matchline_comb1, :state_enable]
  port :entry1_thdid_q => [:matchline_comb1, :entry_thdid]
  port :comp_thdid => [:matchline_comb1, :comp_thdid]
  port :thdid_enable => [:matchline_comb1, :thdid_enable]
  port :entry1_pid_q => [:matchline_comb1, :entry_pid]
  port :comp_pid => [:matchline_comb1, :comp_pid]
  port :pid_enable => [:matchline_comb1, :pid_enable]
  port :entry1_v_q => [:matchline_comb1, :entry_v]
  port :comp_invalidate => [:matchline_comb1, :comp_invalidate]
  port [:matchline_comb1, :match] => :matchline_comb1_match

  instance :matchline_comb2, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb2, :addr_in]
  port :addr_enable => [:matchline_comb2, :addr_enable]
  port :comp_pgsize => [:matchline_comb2, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb2, :pgsize_enable]
  port :entry2_size_q => [:matchline_comb2, :entry_size]
  port :matchline_comb2_entry_cmpmask => [:matchline_comb2, :entry_cmpmask]
  port :entry2_xbit_q => [:matchline_comb2, :entry_xbit]
  port :matchline_comb2_entry_xbitmask => [:matchline_comb2, :entry_xbitmask]
  port :entry2_epn_q => [:matchline_comb2, :entry_epn]
  port :comp_class => [:matchline_comb2, :comp_class]
  port :entry2_class_q => [:matchline_comb2, :entry_class]
  port :class_enable => [:matchline_comb2, :class_enable]
  port :comp_extclass => [:matchline_comb2, :comp_extclass]
  port :entry2_extclass_q => [:matchline_comb2, :entry_extclass]
  port :extclass_enable => [:matchline_comb2, :extclass_enable]
  port :comp_state => [:matchline_comb2, :comp_state]
  port :entry2_hv_q => [:matchline_comb2, :entry_hv]
  port :entry2_ds_q => [:matchline_comb2, :entry_ds]
  port :state_enable => [:matchline_comb2, :state_enable]
  port :entry2_thdid_q => [:matchline_comb2, :entry_thdid]
  port :comp_thdid => [:matchline_comb2, :comp_thdid]
  port :thdid_enable => [:matchline_comb2, :thdid_enable]
  port :entry2_pid_q => [:matchline_comb2, :entry_pid]
  port :comp_pid => [:matchline_comb2, :comp_pid]
  port :pid_enable => [:matchline_comb2, :pid_enable]
  port :entry2_v_q => [:matchline_comb2, :entry_v]
  port :comp_invalidate => [:matchline_comb2, :comp_invalidate]
  port [:matchline_comb2, :match] => :matchline_comb2_match

  instance :matchline_comb3, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb3, :addr_in]
  port :addr_enable => [:matchline_comb3, :addr_enable]
  port :comp_pgsize => [:matchline_comb3, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb3, :pgsize_enable]
  port :entry3_size_q => [:matchline_comb3, :entry_size]
  port :matchline_comb3_entry_cmpmask => [:matchline_comb3, :entry_cmpmask]
  port :entry3_xbit_q => [:matchline_comb3, :entry_xbit]
  port :matchline_comb3_entry_xbitmask => [:matchline_comb3, :entry_xbitmask]
  port :entry3_epn_q => [:matchline_comb3, :entry_epn]
  port :comp_class => [:matchline_comb3, :comp_class]
  port :entry3_class_q => [:matchline_comb3, :entry_class]
  port :class_enable => [:matchline_comb3, :class_enable]
  port :comp_extclass => [:matchline_comb3, :comp_extclass]
  port :entry3_extclass_q => [:matchline_comb3, :entry_extclass]
  port :extclass_enable => [:matchline_comb3, :extclass_enable]
  port :comp_state => [:matchline_comb3, :comp_state]
  port :entry3_hv_q => [:matchline_comb3, :entry_hv]
  port :entry3_ds_q => [:matchline_comb3, :entry_ds]
  port :state_enable => [:matchline_comb3, :state_enable]
  port :entry3_thdid_q => [:matchline_comb3, :entry_thdid]
  port :comp_thdid => [:matchline_comb3, :comp_thdid]
  port :thdid_enable => [:matchline_comb3, :thdid_enable]
  port :entry3_pid_q => [:matchline_comb3, :entry_pid]
  port :comp_pid => [:matchline_comb3, :comp_pid]
  port :pid_enable => [:matchline_comb3, :pid_enable]
  port :entry3_v_q => [:matchline_comb3, :entry_v]
  port :comp_invalidate => [:matchline_comb3, :comp_invalidate]
  port [:matchline_comb3, :match] => :matchline_comb3_match

  instance :matchline_comb4, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb4, :addr_in]
  port :addr_enable => [:matchline_comb4, :addr_enable]
  port :comp_pgsize => [:matchline_comb4, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb4, :pgsize_enable]
  port :entry4_size_q => [:matchline_comb4, :entry_size]
  port :matchline_comb4_entry_cmpmask => [:matchline_comb4, :entry_cmpmask]
  port :entry4_xbit_q => [:matchline_comb4, :entry_xbit]
  port :matchline_comb4_entry_xbitmask => [:matchline_comb4, :entry_xbitmask]
  port :entry4_epn_q => [:matchline_comb4, :entry_epn]
  port :comp_class => [:matchline_comb4, :comp_class]
  port :entry4_class_q => [:matchline_comb4, :entry_class]
  port :class_enable => [:matchline_comb4, :class_enable]
  port :comp_extclass => [:matchline_comb4, :comp_extclass]
  port :entry4_extclass_q => [:matchline_comb4, :entry_extclass]
  port :extclass_enable => [:matchline_comb4, :extclass_enable]
  port :comp_state => [:matchline_comb4, :comp_state]
  port :entry4_hv_q => [:matchline_comb4, :entry_hv]
  port :entry4_ds_q => [:matchline_comb4, :entry_ds]
  port :state_enable => [:matchline_comb4, :state_enable]
  port :entry4_thdid_q => [:matchline_comb4, :entry_thdid]
  port :comp_thdid => [:matchline_comb4, :comp_thdid]
  port :thdid_enable => [:matchline_comb4, :thdid_enable]
  port :entry4_pid_q => [:matchline_comb4, :entry_pid]
  port :comp_pid => [:matchline_comb4, :comp_pid]
  port :pid_enable => [:matchline_comb4, :pid_enable]
  port :entry4_v_q => [:matchline_comb4, :entry_v]
  port :comp_invalidate => [:matchline_comb4, :comp_invalidate]
  port [:matchline_comb4, :match] => :matchline_comb4_match

  instance :matchline_comb5, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb5, :addr_in]
  port :addr_enable => [:matchline_comb5, :addr_enable]
  port :comp_pgsize => [:matchline_comb5, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb5, :pgsize_enable]
  port :entry5_size_q => [:matchline_comb5, :entry_size]
  port :matchline_comb5_entry_cmpmask => [:matchline_comb5, :entry_cmpmask]
  port :entry5_xbit_q => [:matchline_comb5, :entry_xbit]
  port :matchline_comb5_entry_xbitmask => [:matchline_comb5, :entry_xbitmask]
  port :entry5_epn_q => [:matchline_comb5, :entry_epn]
  port :comp_class => [:matchline_comb5, :comp_class]
  port :entry5_class_q => [:matchline_comb5, :entry_class]
  port :class_enable => [:matchline_comb5, :class_enable]
  port :comp_extclass => [:matchline_comb5, :comp_extclass]
  port :entry5_extclass_q => [:matchline_comb5, :entry_extclass]
  port :extclass_enable => [:matchline_comb5, :extclass_enable]
  port :comp_state => [:matchline_comb5, :comp_state]
  port :entry5_hv_q => [:matchline_comb5, :entry_hv]
  port :entry5_ds_q => [:matchline_comb5, :entry_ds]
  port :state_enable => [:matchline_comb5, :state_enable]
  port :entry5_thdid_q => [:matchline_comb5, :entry_thdid]
  port :comp_thdid => [:matchline_comb5, :comp_thdid]
  port :thdid_enable => [:matchline_comb5, :thdid_enable]
  port :entry5_pid_q => [:matchline_comb5, :entry_pid]
  port :comp_pid => [:matchline_comb5, :comp_pid]
  port :pid_enable => [:matchline_comb5, :pid_enable]
  port :entry5_v_q => [:matchline_comb5, :entry_v]
  port :comp_invalidate => [:matchline_comb5, :comp_invalidate]
  port [:matchline_comb5, :match] => :matchline_comb5_match

  instance :matchline_comb6, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb6, :addr_in]
  port :addr_enable => [:matchline_comb6, :addr_enable]
  port :comp_pgsize => [:matchline_comb6, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb6, :pgsize_enable]
  port :entry6_size_q => [:matchline_comb6, :entry_size]
  port :matchline_comb6_entry_cmpmask => [:matchline_comb6, :entry_cmpmask]
  port :entry6_xbit_q => [:matchline_comb6, :entry_xbit]
  port :matchline_comb6_entry_xbitmask => [:matchline_comb6, :entry_xbitmask]
  port :entry6_epn_q => [:matchline_comb6, :entry_epn]
  port :comp_class => [:matchline_comb6, :comp_class]
  port :entry6_class_q => [:matchline_comb6, :entry_class]
  port :class_enable => [:matchline_comb6, :class_enable]
  port :comp_extclass => [:matchline_comb6, :comp_extclass]
  port :entry6_extclass_q => [:matchline_comb6, :entry_extclass]
  port :extclass_enable => [:matchline_comb6, :extclass_enable]
  port :comp_state => [:matchline_comb6, :comp_state]
  port :entry6_hv_q => [:matchline_comb6, :entry_hv]
  port :entry6_ds_q => [:matchline_comb6, :entry_ds]
  port :state_enable => [:matchline_comb6, :state_enable]
  port :entry6_thdid_q => [:matchline_comb6, :entry_thdid]
  port :comp_thdid => [:matchline_comb6, :comp_thdid]
  port :thdid_enable => [:matchline_comb6, :thdid_enable]
  port :entry6_pid_q => [:matchline_comb6, :entry_pid]
  port :comp_pid => [:matchline_comb6, :comp_pid]
  port :pid_enable => [:matchline_comb6, :pid_enable]
  port :entry6_v_q => [:matchline_comb6, :entry_v]
  port :comp_invalidate => [:matchline_comb6, :comp_invalidate]
  port [:matchline_comb6, :match] => :matchline_comb6_match

  instance :matchline_comb7, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb7, :addr_in]
  port :addr_enable => [:matchline_comb7, :addr_enable]
  port :comp_pgsize => [:matchline_comb7, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb7, :pgsize_enable]
  port :entry7_size_q => [:matchline_comb7, :entry_size]
  port :matchline_comb7_entry_cmpmask => [:matchline_comb7, :entry_cmpmask]
  port :entry7_xbit_q => [:matchline_comb7, :entry_xbit]
  port :matchline_comb7_entry_xbitmask => [:matchline_comb7, :entry_xbitmask]
  port :entry7_epn_q => [:matchline_comb7, :entry_epn]
  port :comp_class => [:matchline_comb7, :comp_class]
  port :entry7_class_q => [:matchline_comb7, :entry_class]
  port :class_enable => [:matchline_comb7, :class_enable]
  port :comp_extclass => [:matchline_comb7, :comp_extclass]
  port :entry7_extclass_q => [:matchline_comb7, :entry_extclass]
  port :extclass_enable => [:matchline_comb7, :extclass_enable]
  port :comp_state => [:matchline_comb7, :comp_state]
  port :entry7_hv_q => [:matchline_comb7, :entry_hv]
  port :entry7_ds_q => [:matchline_comb7, :entry_ds]
  port :state_enable => [:matchline_comb7, :state_enable]
  port :entry7_thdid_q => [:matchline_comb7, :entry_thdid]
  port :comp_thdid => [:matchline_comb7, :comp_thdid]
  port :thdid_enable => [:matchline_comb7, :thdid_enable]
  port :entry7_pid_q => [:matchline_comb7, :entry_pid]
  port :comp_pid => [:matchline_comb7, :comp_pid]
  port :pid_enable => [:matchline_comb7, :pid_enable]
  port :entry7_v_q => [:matchline_comb7, :entry_v]
  port :comp_invalidate => [:matchline_comb7, :comp_invalidate]
  port [:matchline_comb7, :match] => :matchline_comb7_match

  instance :matchline_comb8, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb8, :addr_in]
  port :addr_enable => [:matchline_comb8, :addr_enable]
  port :comp_pgsize => [:matchline_comb8, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb8, :pgsize_enable]
  port :entry8_size_q => [:matchline_comb8, :entry_size]
  port :matchline_comb8_entry_cmpmask => [:matchline_comb8, :entry_cmpmask]
  port :entry8_xbit_q => [:matchline_comb8, :entry_xbit]
  port :matchline_comb8_entry_xbitmask => [:matchline_comb8, :entry_xbitmask]
  port :entry8_epn_q => [:matchline_comb8, :entry_epn]
  port :comp_class => [:matchline_comb8, :comp_class]
  port :entry8_class_q => [:matchline_comb8, :entry_class]
  port :class_enable => [:matchline_comb8, :class_enable]
  port :comp_extclass => [:matchline_comb8, :comp_extclass]
  port :entry8_extclass_q => [:matchline_comb8, :entry_extclass]
  port :extclass_enable => [:matchline_comb8, :extclass_enable]
  port :comp_state => [:matchline_comb8, :comp_state]
  port :entry8_hv_q => [:matchline_comb8, :entry_hv]
  port :entry8_ds_q => [:matchline_comb8, :entry_ds]
  port :state_enable => [:matchline_comb8, :state_enable]
  port :entry8_thdid_q => [:matchline_comb8, :entry_thdid]
  port :comp_thdid => [:matchline_comb8, :comp_thdid]
  port :thdid_enable => [:matchline_comb8, :thdid_enable]
  port :entry8_pid_q => [:matchline_comb8, :entry_pid]
  port :comp_pid => [:matchline_comb8, :comp_pid]
  port :pid_enable => [:matchline_comb8, :pid_enable]
  port :entry8_v_q => [:matchline_comb8, :entry_v]
  port :comp_invalidate => [:matchline_comb8, :comp_invalidate]
  port [:matchline_comb8, :match] => :matchline_comb8_match

  instance :matchline_comb9, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb9, :addr_in]
  port :addr_enable => [:matchline_comb9, :addr_enable]
  port :comp_pgsize => [:matchline_comb9, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb9, :pgsize_enable]
  port :entry9_size_q => [:matchline_comb9, :entry_size]
  port :matchline_comb9_entry_cmpmask => [:matchline_comb9, :entry_cmpmask]
  port :entry9_xbit_q => [:matchline_comb9, :entry_xbit]
  port :matchline_comb9_entry_xbitmask => [:matchline_comb9, :entry_xbitmask]
  port :entry9_epn_q => [:matchline_comb9, :entry_epn]
  port :comp_class => [:matchline_comb9, :comp_class]
  port :entry9_class_q => [:matchline_comb9, :entry_class]
  port :class_enable => [:matchline_comb9, :class_enable]
  port :comp_extclass => [:matchline_comb9, :comp_extclass]
  port :entry9_extclass_q => [:matchline_comb9, :entry_extclass]
  port :extclass_enable => [:matchline_comb9, :extclass_enable]
  port :comp_state => [:matchline_comb9, :comp_state]
  port :entry9_hv_q => [:matchline_comb9, :entry_hv]
  port :entry9_ds_q => [:matchline_comb9, :entry_ds]
  port :state_enable => [:matchline_comb9, :state_enable]
  port :entry9_thdid_q => [:matchline_comb9, :entry_thdid]
  port :comp_thdid => [:matchline_comb9, :comp_thdid]
  port :thdid_enable => [:matchline_comb9, :thdid_enable]
  port :entry9_pid_q => [:matchline_comb9, :entry_pid]
  port :comp_pid => [:matchline_comb9, :comp_pid]
  port :pid_enable => [:matchline_comb9, :pid_enable]
  port :entry9_v_q => [:matchline_comb9, :entry_v]
  port :comp_invalidate => [:matchline_comb9, :comp_invalidate]
  port [:matchline_comb9, :match] => :matchline_comb9_match

  instance :matchline_comb10, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb10, :addr_in]
  port :addr_enable => [:matchline_comb10, :addr_enable]
  port :comp_pgsize => [:matchline_comb10, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb10, :pgsize_enable]
  port :entry10_size_q => [:matchline_comb10, :entry_size]
  port :matchline_comb10_entry_cmpmask => [:matchline_comb10, :entry_cmpmask]
  port :entry10_xbit_q => [:matchline_comb10, :entry_xbit]
  port :matchline_comb10_entry_xbitmask => [:matchline_comb10, :entry_xbitmask]
  port :entry10_epn_q => [:matchline_comb10, :entry_epn]
  port :comp_class => [:matchline_comb10, :comp_class]
  port :entry10_class_q => [:matchline_comb10, :entry_class]
  port :class_enable => [:matchline_comb10, :class_enable]
  port :comp_extclass => [:matchline_comb10, :comp_extclass]
  port :entry10_extclass_q => [:matchline_comb10, :entry_extclass]
  port :extclass_enable => [:matchline_comb10, :extclass_enable]
  port :comp_state => [:matchline_comb10, :comp_state]
  port :entry10_hv_q => [:matchline_comb10, :entry_hv]
  port :entry10_ds_q => [:matchline_comb10, :entry_ds]
  port :state_enable => [:matchline_comb10, :state_enable]
  port :entry10_thdid_q => [:matchline_comb10, :entry_thdid]
  port :comp_thdid => [:matchline_comb10, :comp_thdid]
  port :thdid_enable => [:matchline_comb10, :thdid_enable]
  port :entry10_pid_q => [:matchline_comb10, :entry_pid]
  port :comp_pid => [:matchline_comb10, :comp_pid]
  port :pid_enable => [:matchline_comb10, :pid_enable]
  port :entry10_v_q => [:matchline_comb10, :entry_v]
  port :comp_invalidate => [:matchline_comb10, :comp_invalidate]
  port [:matchline_comb10, :match] => :matchline_comb10_match

  instance :matchline_comb11, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb11, :addr_in]
  port :addr_enable => [:matchline_comb11, :addr_enable]
  port :comp_pgsize => [:matchline_comb11, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb11, :pgsize_enable]
  port :entry11_size_q => [:matchline_comb11, :entry_size]
  port :matchline_comb11_entry_cmpmask => [:matchline_comb11, :entry_cmpmask]
  port :entry11_xbit_q => [:matchline_comb11, :entry_xbit]
  port :matchline_comb11_entry_xbitmask => [:matchline_comb11, :entry_xbitmask]
  port :entry11_epn_q => [:matchline_comb11, :entry_epn]
  port :comp_class => [:matchline_comb11, :comp_class]
  port :entry11_class_q => [:matchline_comb11, :entry_class]
  port :class_enable => [:matchline_comb11, :class_enable]
  port :comp_extclass => [:matchline_comb11, :comp_extclass]
  port :entry11_extclass_q => [:matchline_comb11, :entry_extclass]
  port :extclass_enable => [:matchline_comb11, :extclass_enable]
  port :comp_state => [:matchline_comb11, :comp_state]
  port :entry11_hv_q => [:matchline_comb11, :entry_hv]
  port :entry11_ds_q => [:matchline_comb11, :entry_ds]
  port :state_enable => [:matchline_comb11, :state_enable]
  port :entry11_thdid_q => [:matchline_comb11, :entry_thdid]
  port :comp_thdid => [:matchline_comb11, :comp_thdid]
  port :thdid_enable => [:matchline_comb11, :thdid_enable]
  port :entry11_pid_q => [:matchline_comb11, :entry_pid]
  port :comp_pid => [:matchline_comb11, :comp_pid]
  port :pid_enable => [:matchline_comb11, :pid_enable]
  port :entry11_v_q => [:matchline_comb11, :entry_v]
  port :comp_invalidate => [:matchline_comb11, :comp_invalidate]
  port [:matchline_comb11, :match] => :matchline_comb11_match

  instance :matchline_comb12, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb12, :addr_in]
  port :addr_enable => [:matchline_comb12, :addr_enable]
  port :comp_pgsize => [:matchline_comb12, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb12, :pgsize_enable]
  port :entry12_size_q => [:matchline_comb12, :entry_size]
  port :matchline_comb12_entry_cmpmask => [:matchline_comb12, :entry_cmpmask]
  port :entry12_xbit_q => [:matchline_comb12, :entry_xbit]
  port :matchline_comb12_entry_xbitmask => [:matchline_comb12, :entry_xbitmask]
  port :entry12_epn_q => [:matchline_comb12, :entry_epn]
  port :comp_class => [:matchline_comb12, :comp_class]
  port :entry12_class_q => [:matchline_comb12, :entry_class]
  port :class_enable => [:matchline_comb12, :class_enable]
  port :comp_extclass => [:matchline_comb12, :comp_extclass]
  port :entry12_extclass_q => [:matchline_comb12, :entry_extclass]
  port :extclass_enable => [:matchline_comb12, :extclass_enable]
  port :comp_state => [:matchline_comb12, :comp_state]
  port :entry12_hv_q => [:matchline_comb12, :entry_hv]
  port :entry12_ds_q => [:matchline_comb12, :entry_ds]
  port :state_enable => [:matchline_comb12, :state_enable]
  port :entry12_thdid_q => [:matchline_comb12, :entry_thdid]
  port :comp_thdid => [:matchline_comb12, :comp_thdid]
  port :thdid_enable => [:matchline_comb12, :thdid_enable]
  port :entry12_pid_q => [:matchline_comb12, :entry_pid]
  port :comp_pid => [:matchline_comb12, :comp_pid]
  port :pid_enable => [:matchline_comb12, :pid_enable]
  port :entry12_v_q => [:matchline_comb12, :entry_v]
  port :comp_invalidate => [:matchline_comb12, :comp_invalidate]
  port [:matchline_comb12, :match] => :matchline_comb12_match

  instance :matchline_comb13, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb13, :addr_in]
  port :addr_enable => [:matchline_comb13, :addr_enable]
  port :comp_pgsize => [:matchline_comb13, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb13, :pgsize_enable]
  port :entry13_size_q => [:matchline_comb13, :entry_size]
  port :matchline_comb13_entry_cmpmask => [:matchline_comb13, :entry_cmpmask]
  port :entry13_xbit_q => [:matchline_comb13, :entry_xbit]
  port :matchline_comb13_entry_xbitmask => [:matchline_comb13, :entry_xbitmask]
  port :entry13_epn_q => [:matchline_comb13, :entry_epn]
  port :comp_class => [:matchline_comb13, :comp_class]
  port :entry13_class_q => [:matchline_comb13, :entry_class]
  port :class_enable => [:matchline_comb13, :class_enable]
  port :comp_extclass => [:matchline_comb13, :comp_extclass]
  port :entry13_extclass_q => [:matchline_comb13, :entry_extclass]
  port :extclass_enable => [:matchline_comb13, :extclass_enable]
  port :comp_state => [:matchline_comb13, :comp_state]
  port :entry13_hv_q => [:matchline_comb13, :entry_hv]
  port :entry13_ds_q => [:matchline_comb13, :entry_ds]
  port :state_enable => [:matchline_comb13, :state_enable]
  port :entry13_thdid_q => [:matchline_comb13, :entry_thdid]
  port :comp_thdid => [:matchline_comb13, :comp_thdid]
  port :thdid_enable => [:matchline_comb13, :thdid_enable]
  port :entry13_pid_q => [:matchline_comb13, :entry_pid]
  port :comp_pid => [:matchline_comb13, :comp_pid]
  port :pid_enable => [:matchline_comb13, :pid_enable]
  port :entry13_v_q => [:matchline_comb13, :entry_v]
  port :comp_invalidate => [:matchline_comb13, :comp_invalidate]
  port [:matchline_comb13, :match] => :matchline_comb13_match

  instance :matchline_comb14, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb14, :addr_in]
  port :addr_enable => [:matchline_comb14, :addr_enable]
  port :comp_pgsize => [:matchline_comb14, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb14, :pgsize_enable]
  port :entry14_size_q => [:matchline_comb14, :entry_size]
  port :matchline_comb14_entry_cmpmask => [:matchline_comb14, :entry_cmpmask]
  port :entry14_xbit_q => [:matchline_comb14, :entry_xbit]
  port :matchline_comb14_entry_xbitmask => [:matchline_comb14, :entry_xbitmask]
  port :entry14_epn_q => [:matchline_comb14, :entry_epn]
  port :comp_class => [:matchline_comb14, :comp_class]
  port :entry14_class_q => [:matchline_comb14, :entry_class]
  port :class_enable => [:matchline_comb14, :class_enable]
  port :comp_extclass => [:matchline_comb14, :comp_extclass]
  port :entry14_extclass_q => [:matchline_comb14, :entry_extclass]
  port :extclass_enable => [:matchline_comb14, :extclass_enable]
  port :comp_state => [:matchline_comb14, :comp_state]
  port :entry14_hv_q => [:matchline_comb14, :entry_hv]
  port :entry14_ds_q => [:matchline_comb14, :entry_ds]
  port :state_enable => [:matchline_comb14, :state_enable]
  port :entry14_thdid_q => [:matchline_comb14, :entry_thdid]
  port :comp_thdid => [:matchline_comb14, :comp_thdid]
  port :thdid_enable => [:matchline_comb14, :thdid_enable]
  port :entry14_pid_q => [:matchline_comb14, :entry_pid]
  port :comp_pid => [:matchline_comb14, :comp_pid]
  port :pid_enable => [:matchline_comb14, :pid_enable]
  port :entry14_v_q => [:matchline_comb14, :entry_v]
  port :comp_invalidate => [:matchline_comb14, :comp_invalidate]
  port [:matchline_comb14, :match] => :matchline_comb14_match

  instance :matchline_comb15, TriCam16x1431r1w1cMatchline
  port :comp_addr => [:matchline_comb15, :addr_in]
  port :addr_enable => [:matchline_comb15, :addr_enable]
  port :comp_pgsize => [:matchline_comb15, :comp_pgsize]
  port :pgsize_enable => [:matchline_comb15, :pgsize_enable]
  port :entry15_size_q => [:matchline_comb15, :entry_size]
  port :matchline_comb15_entry_cmpmask => [:matchline_comb15, :entry_cmpmask]
  port :entry15_xbit_q => [:matchline_comb15, :entry_xbit]
  port :matchline_comb15_entry_xbitmask => [:matchline_comb15, :entry_xbitmask]
  port :entry15_epn_q => [:matchline_comb15, :entry_epn]
  port :comp_class => [:matchline_comb15, :comp_class]
  port :entry15_class_q => [:matchline_comb15, :entry_class]
  port :class_enable => [:matchline_comb15, :class_enable]
  port :comp_extclass => [:matchline_comb15, :comp_extclass]
  port :entry15_extclass_q => [:matchline_comb15, :entry_extclass]
  port :extclass_enable => [:matchline_comb15, :extclass_enable]
  port :comp_state => [:matchline_comb15, :comp_state]
  port :entry15_hv_q => [:matchline_comb15, :entry_hv]
  port :entry15_ds_q => [:matchline_comb15, :entry_ds]
  port :state_enable => [:matchline_comb15, :state_enable]
  port :entry15_thdid_q => [:matchline_comb15, :entry_thdid]
  port :comp_thdid => [:matchline_comb15, :comp_thdid]
  port :thdid_enable => [:matchline_comb15, :thdid_enable]
  port :entry15_pid_q => [:matchline_comb15, :entry_pid]
  port :comp_pid => [:matchline_comb15, :comp_pid]
  port :pid_enable => [:matchline_comb15, :pid_enable]
  port :entry15_v_q => [:matchline_comb15, :entry_v]
  port :comp_invalidate => [:matchline_comb15, :comp_invalidate]
  port [:matchline_comb15, :match] => :matchline_comb15_match

  sequential clock: :clk do
    cam_cmp_data_q <= mux(rst, lit(0, width: 84), cam_cmp_data_d)
    cam_cmp_parity_q <= mux(rst, lit(0, width: 10), cam_cmp_parity_d)
    rd_cam_data_q <= mux(rst, lit(0, width: 84), rd_cam_data_d)
    rd_array_data_q <= mux(rst, lit(0, width: 68), rd_array_data_d)
    entry_match_q <= mux(rst, lit(0, width: 16), entry_match_d)
    cam_hit_entry_q <= mux(rst, lit(0, width: 4), cam_hit_entry_d)
    cam_hit_q <= mux(rst, lit(0, width: 1), cam_hit_d)
    comp_addr_np1_q <= mux(rst, lit(0, width: 30), comp_addr_np1_d)
    rpn_np2_q <= mux(rst, lit(0, width: 30), rpn_np2_d)
    attr_np2_q <= mux(rst, lit(0, width: 21), attr_np2_d)
    entry0_size_q <= mux(rst, lit(0, width: 3), entry0_size_d)
    entry0_xbit_q <= mux(rst, lit(0, width: 1), entry0_xbit_d)
    entry0_epn_q <= mux(rst, lit(0, width: 52), entry0_epn_d)
    entry0_class_q <= mux(rst, lit(0, width: 2), entry0_class_d)
    entry0_extclass_q <= mux(rst, lit(0, width: 2), entry0_extclass_d)
    entry0_hv_q <= mux(rst, lit(0, width: 1), entry0_hv_d)
    entry0_ds_q <= mux(rst, lit(0, width: 1), entry0_ds_d)
    entry0_thdid_q <= mux(rst, lit(0, width: 4), entry0_thdid_d)
    entry0_pid_q <= mux(rst, lit(0, width: 8), entry0_pid_d)
    entry0_v_q <= mux(rst, lit(0, width: 1), entry0_v_d)
    entry0_parity_q <= mux(rst, lit(0, width: 10), entry0_parity_d)
    entry0_cmpmask_q <= mux(rst, lit(0, width: 9), entry0_cmpmask_d)
    entry1_size_q <= mux(rst, lit(0, width: 3), entry1_size_d)
    entry1_xbit_q <= mux(rst, lit(0, width: 1), entry1_xbit_d)
    entry1_epn_q <= mux(rst, lit(0, width: 52), entry1_epn_d)
    entry1_class_q <= mux(rst, lit(0, width: 2), entry1_class_d)
    entry1_extclass_q <= mux(rst, lit(0, width: 2), entry1_extclass_d)
    entry1_hv_q <= mux(rst, lit(0, width: 1), entry1_hv_d)
    entry1_ds_q <= mux(rst, lit(0, width: 1), entry1_ds_d)
    entry1_thdid_q <= mux(rst, lit(0, width: 4), entry1_thdid_d)
    entry1_pid_q <= mux(rst, lit(0, width: 8), entry1_pid_d)
    entry1_v_q <= mux(rst, lit(0, width: 1), entry1_v_d)
    entry1_parity_q <= mux(rst, lit(0, width: 10), entry1_parity_d)
    entry1_cmpmask_q <= mux(rst, lit(0, width: 9), entry1_cmpmask_d)
    entry2_size_q <= mux(rst, lit(0, width: 3), entry2_size_d)
    entry2_xbit_q <= mux(rst, lit(0, width: 1), entry2_xbit_d)
    entry2_epn_q <= mux(rst, lit(0, width: 52), entry2_epn_d)
    entry2_class_q <= mux(rst, lit(0, width: 2), entry2_class_d)
    entry2_extclass_q <= mux(rst, lit(0, width: 2), entry2_extclass_d)
    entry2_hv_q <= mux(rst, lit(0, width: 1), entry2_hv_d)
    entry2_ds_q <= mux(rst, lit(0, width: 1), entry2_ds_d)
    entry2_thdid_q <= mux(rst, lit(0, width: 4), entry2_thdid_d)
    entry2_pid_q <= mux(rst, lit(0, width: 8), entry2_pid_d)
    entry2_v_q <= mux(rst, lit(0, width: 1), entry2_v_d)
    entry2_parity_q <= mux(rst, lit(0, width: 10), entry2_parity_d)
    entry2_cmpmask_q <= mux(rst, lit(0, width: 9), entry2_cmpmask_d)
    entry3_size_q <= mux(rst, lit(0, width: 3), entry3_size_d)
    entry3_xbit_q <= mux(rst, lit(0, width: 1), entry3_xbit_d)
    entry3_epn_q <= mux(rst, lit(0, width: 52), entry3_epn_d)
    entry3_class_q <= mux(rst, lit(0, width: 2), entry3_class_d)
    entry3_extclass_q <= mux(rst, lit(0, width: 2), entry3_extclass_d)
    entry3_hv_q <= mux(rst, lit(0, width: 1), entry3_hv_d)
    entry3_ds_q <= mux(rst, lit(0, width: 1), entry3_ds_d)
    entry3_thdid_q <= mux(rst, lit(0, width: 4), entry3_thdid_d)
    entry3_pid_q <= mux(rst, lit(0, width: 8), entry3_pid_d)
    entry3_v_q <= mux(rst, lit(0, width: 1), entry3_v_d)
    entry3_parity_q <= mux(rst, lit(0, width: 10), entry3_parity_d)
    entry3_cmpmask_q <= mux(rst, lit(0, width: 9), entry3_cmpmask_d)
    entry4_size_q <= mux(rst, lit(0, width: 3), entry4_size_d)
    entry4_xbit_q <= mux(rst, lit(0, width: 1), entry4_xbit_d)
    entry4_epn_q <= mux(rst, lit(0, width: 52), entry4_epn_d)
    entry4_class_q <= mux(rst, lit(0, width: 2), entry4_class_d)
    entry4_extclass_q <= mux(rst, lit(0, width: 2), entry4_extclass_d)
    entry4_hv_q <= mux(rst, lit(0, width: 1), entry4_hv_d)
    entry4_ds_q <= mux(rst, lit(0, width: 1), entry4_ds_d)
    entry4_thdid_q <= mux(rst, lit(0, width: 4), entry4_thdid_d)
    entry4_pid_q <= mux(rst, lit(0, width: 8), entry4_pid_d)
    entry4_v_q <= mux(rst, lit(0, width: 1), entry4_v_d)
    entry4_parity_q <= mux(rst, lit(0, width: 10), entry4_parity_d)
    entry4_cmpmask_q <= mux(rst, lit(0, width: 9), entry4_cmpmask_d)
    entry5_size_q <= mux(rst, lit(0, width: 3), entry5_size_d)
    entry5_xbit_q <= mux(rst, lit(0, width: 1), entry5_xbit_d)
    entry5_epn_q <= mux(rst, lit(0, width: 52), entry5_epn_d)
    entry5_class_q <= mux(rst, lit(0, width: 2), entry5_class_d)
    entry5_extclass_q <= mux(rst, lit(0, width: 2), entry5_extclass_d)
    entry5_hv_q <= mux(rst, lit(0, width: 1), entry5_hv_d)
    entry5_ds_q <= mux(rst, lit(0, width: 1), entry5_ds_d)
    entry5_thdid_q <= mux(rst, lit(0, width: 4), entry5_thdid_d)
    entry5_pid_q <= mux(rst, lit(0, width: 8), entry5_pid_d)
    entry5_v_q <= mux(rst, lit(0, width: 1), entry5_v_d)
    entry5_parity_q <= mux(rst, lit(0, width: 10), entry5_parity_d)
    entry5_cmpmask_q <= mux(rst, lit(0, width: 9), entry5_cmpmask_d)
    entry6_size_q <= mux(rst, lit(0, width: 3), entry6_size_d)
    entry6_xbit_q <= mux(rst, lit(0, width: 1), entry6_xbit_d)
    entry6_epn_q <= mux(rst, lit(0, width: 52), entry6_epn_d)
    entry6_class_q <= mux(rst, lit(0, width: 2), entry6_class_d)
    entry6_extclass_q <= mux(rst, lit(0, width: 2), entry6_extclass_d)
    entry6_hv_q <= mux(rst, lit(0, width: 1), entry6_hv_d)
    entry6_ds_q <= mux(rst, lit(0, width: 1), entry6_ds_d)
    entry6_thdid_q <= mux(rst, lit(0, width: 4), entry6_thdid_d)
    entry6_pid_q <= mux(rst, lit(0, width: 8), entry6_pid_d)
    entry6_v_q <= mux(rst, lit(0, width: 1), entry6_v_d)
    entry6_parity_q <= mux(rst, lit(0, width: 10), entry6_parity_d)
    entry6_cmpmask_q <= mux(rst, lit(0, width: 9), entry6_cmpmask_d)
    entry7_size_q <= mux(rst, lit(0, width: 3), entry7_size_d)
    entry7_xbit_q <= mux(rst, lit(0, width: 1), entry7_xbit_d)
    entry7_epn_q <= mux(rst, lit(0, width: 52), entry7_epn_d)
    entry7_class_q <= mux(rst, lit(0, width: 2), entry7_class_d)
    entry7_extclass_q <= mux(rst, lit(0, width: 2), entry7_extclass_d)
    entry7_hv_q <= mux(rst, lit(0, width: 1), entry7_hv_d)
    entry7_ds_q <= mux(rst, lit(0, width: 1), entry7_ds_d)
    entry7_thdid_q <= mux(rst, lit(0, width: 4), entry7_thdid_d)
    entry7_pid_q <= mux(rst, lit(0, width: 8), entry7_pid_d)
    entry7_v_q <= mux(rst, lit(0, width: 1), entry7_v_d)
    entry7_parity_q <= mux(rst, lit(0, width: 10), entry7_parity_d)
    entry7_cmpmask_q <= mux(rst, lit(0, width: 9), entry7_cmpmask_d)
    entry8_size_q <= mux(rst, lit(0, width: 3), entry8_size_d)
    entry8_xbit_q <= mux(rst, lit(0, width: 1), entry8_xbit_d)
    entry8_epn_q <= mux(rst, lit(0, width: 52), entry8_epn_d)
    entry8_class_q <= mux(rst, lit(0, width: 2), entry8_class_d)
    entry8_extclass_q <= mux(rst, lit(0, width: 2), entry8_extclass_d)
    entry8_hv_q <= mux(rst, lit(0, width: 1), entry8_hv_d)
    entry8_ds_q <= mux(rst, lit(0, width: 1), entry8_ds_d)
    entry8_thdid_q <= mux(rst, lit(0, width: 4), entry8_thdid_d)
    entry8_pid_q <= mux(rst, lit(0, width: 8), entry8_pid_d)
    entry8_v_q <= mux(rst, lit(0, width: 1), entry8_v_d)
    entry8_parity_q <= mux(rst, lit(0, width: 10), entry8_parity_d)
    entry8_cmpmask_q <= mux(rst, lit(0, width: 9), entry8_cmpmask_d)
    entry9_size_q <= mux(rst, lit(0, width: 3), entry9_size_d)
    entry9_xbit_q <= mux(rst, lit(0, width: 1), entry9_xbit_d)
    entry9_epn_q <= mux(rst, lit(0, width: 52), entry9_epn_d)
    entry9_class_q <= mux(rst, lit(0, width: 2), entry9_class_d)
    entry9_extclass_q <= mux(rst, lit(0, width: 2), entry9_extclass_d)
    entry9_hv_q <= mux(rst, lit(0, width: 1), entry9_hv_d)
    entry9_ds_q <= mux(rst, lit(0, width: 1), entry9_ds_d)
    entry9_thdid_q <= mux(rst, lit(0, width: 4), entry9_thdid_d)
    entry9_pid_q <= mux(rst, lit(0, width: 8), entry9_pid_d)
    entry9_v_q <= mux(rst, lit(0, width: 1), entry9_v_d)
    entry9_parity_q <= mux(rst, lit(0, width: 10), entry9_parity_d)
    entry9_cmpmask_q <= mux(rst, lit(0, width: 9), entry9_cmpmask_d)
    entry10_size_q <= mux(rst, lit(0, width: 3), entry10_size_d)
    entry10_xbit_q <= mux(rst, lit(0, width: 1), entry10_xbit_d)
    entry10_epn_q <= mux(rst, lit(0, width: 52), entry10_epn_d)
    entry10_class_q <= mux(rst, lit(0, width: 2), entry10_class_d)
    entry10_extclass_q <= mux(rst, lit(0, width: 2), entry10_extclass_d)
    entry10_hv_q <= mux(rst, lit(0, width: 1), entry10_hv_d)
    entry10_ds_q <= mux(rst, lit(0, width: 1), entry10_ds_d)
    entry10_thdid_q <= mux(rst, lit(0, width: 4), entry10_thdid_d)
    entry10_pid_q <= mux(rst, lit(0, width: 8), entry10_pid_d)
    entry10_v_q <= mux(rst, lit(0, width: 1), entry10_v_d)
    entry10_parity_q <= mux(rst, lit(0, width: 10), entry10_parity_d)
    entry10_cmpmask_q <= mux(rst, lit(0, width: 9), entry10_cmpmask_d)
    entry11_size_q <= mux(rst, lit(0, width: 3), entry11_size_d)
    entry11_xbit_q <= mux(rst, lit(0, width: 1), entry11_xbit_d)
    entry11_epn_q <= mux(rst, lit(0, width: 52), entry11_epn_d)
    entry11_class_q <= mux(rst, lit(0, width: 2), entry11_class_d)
    entry11_extclass_q <= mux(rst, lit(0, width: 2), entry11_extclass_d)
    entry11_hv_q <= mux(rst, lit(0, width: 1), entry11_hv_d)
    entry11_ds_q <= mux(rst, lit(0, width: 1), entry11_ds_d)
    entry11_thdid_q <= mux(rst, lit(0, width: 4), entry11_thdid_d)
    entry11_pid_q <= mux(rst, lit(0, width: 8), entry11_pid_d)
    entry11_v_q <= mux(rst, lit(0, width: 1), entry11_v_d)
    entry11_parity_q <= mux(rst, lit(0, width: 10), entry11_parity_d)
    entry11_cmpmask_q <= mux(rst, lit(0, width: 9), entry11_cmpmask_d)
    entry12_size_q <= mux(rst, lit(0, width: 3), entry12_size_d)
    entry12_xbit_q <= mux(rst, lit(0, width: 1), entry12_xbit_d)
    entry12_epn_q <= mux(rst, lit(0, width: 52), entry12_epn_d)
    entry12_class_q <= mux(rst, lit(0, width: 2), entry12_class_d)
    entry12_extclass_q <= mux(rst, lit(0, width: 2), entry12_extclass_d)
    entry12_hv_q <= mux(rst, lit(0, width: 1), entry12_hv_d)
    entry12_ds_q <= mux(rst, lit(0, width: 1), entry12_ds_d)
    entry12_thdid_q <= mux(rst, lit(0, width: 4), entry12_thdid_d)
    entry12_pid_q <= mux(rst, lit(0, width: 8), entry12_pid_d)
    entry12_v_q <= mux(rst, lit(0, width: 1), entry12_v_d)
    entry12_parity_q <= mux(rst, lit(0, width: 10), entry12_parity_d)
    entry12_cmpmask_q <= mux(rst, lit(0, width: 9), entry12_cmpmask_d)
    entry13_size_q <= mux(rst, lit(0, width: 3), entry13_size_d)
    entry13_xbit_q <= mux(rst, lit(0, width: 1), entry13_xbit_d)
    entry13_epn_q <= mux(rst, lit(0, width: 52), entry13_epn_d)
    entry13_class_q <= mux(rst, lit(0, width: 2), entry13_class_d)
    entry13_extclass_q <= mux(rst, lit(0, width: 2), entry13_extclass_d)
    entry13_hv_q <= mux(rst, lit(0, width: 1), entry13_hv_d)
    entry13_ds_q <= mux(rst, lit(0, width: 1), entry13_ds_d)
    entry13_thdid_q <= mux(rst, lit(0, width: 4), entry13_thdid_d)
    entry13_pid_q <= mux(rst, lit(0, width: 8), entry13_pid_d)
    entry13_v_q <= mux(rst, lit(0, width: 1), entry13_v_d)
    entry13_parity_q <= mux(rst, lit(0, width: 10), entry13_parity_d)
    entry13_cmpmask_q <= mux(rst, lit(0, width: 9), entry13_cmpmask_d)
    entry14_size_q <= mux(rst, lit(0, width: 3), entry14_size_d)
    entry14_xbit_q <= mux(rst, lit(0, width: 1), entry14_xbit_d)
    entry14_epn_q <= mux(rst, lit(0, width: 52), entry14_epn_d)
    entry14_class_q <= mux(rst, lit(0, width: 2), entry14_class_d)
    entry14_extclass_q <= mux(rst, lit(0, width: 2), entry14_extclass_d)
    entry14_hv_q <= mux(rst, lit(0, width: 1), entry14_hv_d)
    entry14_ds_q <= mux(rst, lit(0, width: 1), entry14_ds_d)
    entry14_thdid_q <= mux(rst, lit(0, width: 4), entry14_thdid_d)
    entry14_pid_q <= mux(rst, lit(0, width: 8), entry14_pid_d)
    entry14_v_q <= mux(rst, lit(0, width: 1), entry14_v_d)
    entry14_parity_q <= mux(rst, lit(0, width: 10), entry14_parity_d)
    entry14_cmpmask_q <= mux(rst, lit(0, width: 9), entry14_cmpmask_d)
    entry15_size_q <= mux(rst, lit(0, width: 3), entry15_size_d)
    entry15_xbit_q <= mux(rst, lit(0, width: 1), entry15_xbit_d)
    entry15_epn_q <= mux(rst, lit(0, width: 52), entry15_epn_d)
    entry15_class_q <= mux(rst, lit(0, width: 2), entry15_class_d)
    entry15_extclass_q <= mux(rst, lit(0, width: 2), entry15_extclass_d)
    entry15_hv_q <= mux(rst, lit(0, width: 1), entry15_hv_d)
    entry15_ds_q <= mux(rst, lit(0, width: 1), entry15_ds_d)
    entry15_thdid_q <= mux(rst, lit(0, width: 4), entry15_thdid_d)
    entry15_pid_q <= mux(rst, lit(0, width: 8), entry15_pid_d)
    entry15_v_q <= mux(rst, lit(0, width: 1), entry15_v_d)
    entry15_parity_q <= mux(rst, lit(0, width: 10), entry15_parity_d)
    entry15_cmpmask_q <= mux(rst, lit(0, width: 9), entry15_cmpmask_d)
  end

  behavior do
    loc_0_dat <= mem_read_expr(:mem, lit(0, width: 32), width: 63)
    loc_1_dat <= mem_read_expr(:mem, lit(1, width: 32), width: 63)
    loc_2_dat <= mem_read_expr(:mem, lit(2, width: 32), width: 63)
    loc_3_dat <= mem_read_expr(:mem, lit(3, width: 32), width: 63)
    loc_4_dat <= mem_read_expr(:mem, lit(4, width: 32), width: 63)
    loc_5_dat <= mem_read_expr(:mem, lit(5, width: 32), width: 63)
    loc_6_dat <= mem_read_expr(:mem, lit(6, width: 32), width: 63)
    loc_7_dat <= mem_read_expr(:mem, lit(7, width: 32), width: 63)
    loc_8_dat <= mem_read_expr(:mem, lit(8, width: 32), width: 63)
    loc_9_dat <= mem_read_expr(:mem, lit(9, width: 32), width: 63)
    loc_10_dat <= mem_read_expr(:mem, lit(10, width: 32), width: 63)
    loc_11_dat <= mem_read_expr(:mem, lit(11, width: 32), width: 63)
    loc_12_dat <= mem_read_expr(:mem, lit(12, width: 32), width: 63)
    loc_13_dat <= mem_read_expr(:mem, lit(13, width: 32), width: 63)
    loc_14_dat <= mem_read_expr(:mem, lit(14, width: 32), width: 63)
    loc_15_dat <= mem_read_expr(:mem, lit(15, width: 32), width: 63)
    comp_addr_np1_d <= comp_addr[29..0]
    cam_hit_d <= ((match_vec != lit(0, width: 16)) & (comp_request == lit(1, width: 1)))
    _cam_hit_entry_d_1 = (cat(matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match) == lit(1, width: 4))
    _cam_hit_entry_d_2 = cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match
    )
    _cam_hit_entry_d_3 = cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match
    )
    _cam_hit_entry_d_4 = cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match, matchline_comb6_match
    )
    _cam_hit_entry_d_5 = cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match, matchline_comb6_match, matchline_comb7_match
    )
    _cam_hit_entry_d_6 = cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match, matchline_comb6_match, matchline_comb7_match,
      matchline_comb8_match
    )
    _cam_hit_entry_d_7 = cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match, matchline_comb6_match, matchline_comb7_match,
      matchline_comb8_match, matchline_comb9_match
    )
    _cam_hit_entry_d_8 = cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match, matchline_comb6_match, matchline_comb7_match,
      matchline_comb8_match, matchline_comb9_match, matchline_comb10_match
    )
    _cam_hit_entry_d_9 = cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match, matchline_comb6_match, matchline_comb7_match,
      matchline_comb8_match, matchline_comb9_match, matchline_comb10_match, matchline_comb11_match
    )
    _cam_hit_entry_d_10 = cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match, matchline_comb6_match, matchline_comb7_match,
      matchline_comb8_match, matchline_comb9_match, matchline_comb10_match, matchline_comb11_match,
      matchline_comb12_match
    )
    _cam_hit_entry_d_11 = cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match, matchline_comb6_match, matchline_comb7_match,
      matchline_comb8_match, matchline_comb9_match, matchline_comb10_match, matchline_comb11_match,
      matchline_comb12_match, matchline_comb13_match
    )
    _cam_hit_entry_d_12 = cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match, matchline_comb6_match, matchline_comb7_match,
      matchline_comb8_match, matchline_comb9_match, matchline_comb10_match, matchline_comb11_match,
      matchline_comb12_match, matchline_comb13_match, matchline_comb14_match
    )
    _cam_hit_entry_d_13 = mux((_cam_hit_entry_d_12 == lit(1, width: 15)), lit(14, width: 4), mux((match_vec == lit(1, width: 16)), lit(15, width: 4), lit(0, width: 4)))
    _cam_hit_entry_d_14 = mux((_cam_hit_entry_d_10 == lit(1, width: 13)), lit(12, width: 4), mux((_cam_hit_entry_d_11 == lit(1, width: 14)), lit(13, width: 4), _cam_hit_entry_d_13))
    _cam_hit_entry_d_15 = mux((_cam_hit_entry_d_8 == lit(1, width: 11)), lit(10, width: 4), mux((_cam_hit_entry_d_9 == lit(1, width: 12)), lit(11, width: 4), _cam_hit_entry_d_14))
    _cam_hit_entry_d_16 = mux((_cam_hit_entry_d_6 == lit(1, width: 9)), lit(8, width: 4), mux((_cam_hit_entry_d_7 == lit(1, width: 10)), lit(9, width: 4), _cam_hit_entry_d_15))
    _cam_hit_entry_d_17 = mux((_cam_hit_entry_d_4 == lit(1, width: 7)), lit(6, width: 4), mux((_cam_hit_entry_d_5 == lit(1, width: 8)), lit(7, width: 4), _cam_hit_entry_d_16))
    _cam_hit_entry_d_18 = mux((_cam_hit_entry_d_2 == lit(1, width: 5)), lit(4, width: 4), mux((_cam_hit_entry_d_3 == lit(1, width: 6)), lit(5, width: 4), _cam_hit_entry_d_17))
    _cam_hit_entry_d_19 = mux((cat(matchline_comb0_match, matchline_comb1_match, matchline_comb2_match) == lit(1, width: 3)), lit(2, width: 4), mux(_cam_hit_entry_d_1, lit(3, width: 4), _cam_hit_entry_d_18))
    cam_hit_entry_d <= mux((cat(matchline_comb0_match, matchline_comb1_match) == lit(1, width: 2)), lit(1, width: 4), _cam_hit_entry_d_19)
    entry_match_d <= mux((comp_request == lit(1, width: 1)), match_vec, lit(0, width: 16))
    entry0_xbit_d <= mux((wr_entry0_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry0_xbit_q)
    entry0_size_d <= mux((wr_entry0_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry0_size_q)
    entry0_class_d <= mux((wr_entry0_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry0_class_q)
    entry0_extclass_d <= mux((wr_entry0_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry0_extclass_q)
    entry0_hv_d <= mux((wr_entry0_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry0_hv_q)
    entry0_ds_d <= mux((wr_entry0_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry0_ds_q)
    entry0_pid_d <= mux((wr_entry0_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry0_pid_q)
    entry0_cmpmask_d <= mux((wr_entry0_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry0_cmpmask_q)
    entry1_xbit_d <= mux((wr_entry1_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry1_xbit_q)
    entry1_size_d <= mux((wr_entry1_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry1_size_q)
    entry1_class_d <= mux((wr_entry1_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry1_class_q)
    entry1_extclass_d <= mux((wr_entry1_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry1_extclass_q)
    entry1_hv_d <= mux((wr_entry1_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry1_hv_q)
    entry1_ds_d <= mux((wr_entry1_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry1_ds_q)
    entry1_pid_d <= mux((wr_entry1_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry1_pid_q)
    entry1_cmpmask_d <= mux((wr_entry1_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry1_cmpmask_q)
    entry2_xbit_d <= mux((wr_entry2_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry2_xbit_q)
    entry2_size_d <= mux((wr_entry2_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry2_size_q)
    entry2_class_d <= mux((wr_entry2_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry2_class_q)
    entry2_extclass_d <= mux((wr_entry2_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry2_extclass_q)
    entry2_hv_d <= mux((wr_entry2_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry2_hv_q)
    entry2_ds_d <= mux((wr_entry2_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry2_ds_q)
    entry2_pid_d <= mux((wr_entry2_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry2_pid_q)
    entry2_cmpmask_d <= mux((wr_entry2_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry2_cmpmask_q)
    entry3_xbit_d <= mux((wr_entry3_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry3_xbit_q)
    entry3_size_d <= mux((wr_entry3_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry3_size_q)
    entry3_class_d <= mux((wr_entry3_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry3_class_q)
    entry3_extclass_d <= mux((wr_entry3_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry3_extclass_q)
    entry3_hv_d <= mux((wr_entry3_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry3_hv_q)
    entry3_ds_d <= mux((wr_entry3_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry3_ds_q)
    entry3_pid_d <= mux((wr_entry3_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry3_pid_q)
    entry3_cmpmask_d <= mux((wr_entry3_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry3_cmpmask_q)
    entry4_xbit_d <= mux((wr_entry4_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry4_xbit_q)
    entry4_size_d <= mux((wr_entry4_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry4_size_q)
    entry4_class_d <= mux((wr_entry4_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry4_class_q)
    entry4_extclass_d <= mux((wr_entry4_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry4_extclass_q)
    entry4_hv_d <= mux((wr_entry4_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry4_hv_q)
    entry4_ds_d <= mux((wr_entry4_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry4_ds_q)
    entry4_pid_d <= mux((wr_entry4_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry4_pid_q)
    entry4_cmpmask_d <= mux((wr_entry4_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry4_cmpmask_q)
    entry5_xbit_d <= mux((wr_entry5_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry5_xbit_q)
    entry5_size_d <= mux((wr_entry5_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry5_size_q)
    entry5_class_d <= mux((wr_entry5_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry5_class_q)
    entry5_extclass_d <= mux((wr_entry5_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry5_extclass_q)
    entry5_hv_d <= mux((wr_entry5_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry5_hv_q)
    entry5_ds_d <= mux((wr_entry5_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry5_ds_q)
    entry5_pid_d <= mux((wr_entry5_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry5_pid_q)
    entry5_cmpmask_d <= mux((wr_entry5_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry5_cmpmask_q)
    entry6_xbit_d <= mux((wr_entry6_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry6_xbit_q)
    entry6_size_d <= mux((wr_entry6_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry6_size_q)
    entry6_class_d <= mux((wr_entry6_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry6_class_q)
    entry6_extclass_d <= mux((wr_entry6_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry6_extclass_q)
    entry6_hv_d <= mux((wr_entry6_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry6_hv_q)
    entry6_ds_d <= mux((wr_entry6_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry6_ds_q)
    entry6_pid_d <= mux((wr_entry6_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry6_pid_q)
    entry6_cmpmask_d <= mux((wr_entry6_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry6_cmpmask_q)
    entry7_xbit_d <= mux((wr_entry7_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry7_xbit_q)
    entry7_size_d <= mux((wr_entry7_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry7_size_q)
    entry7_class_d <= mux((wr_entry7_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry7_class_q)
    entry7_extclass_d <= mux((wr_entry7_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry7_extclass_q)
    entry7_hv_d <= mux((wr_entry7_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry7_hv_q)
    entry7_ds_d <= mux((wr_entry7_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry7_ds_q)
    entry7_pid_d <= mux((wr_entry7_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry7_pid_q)
    entry7_cmpmask_d <= mux((wr_entry7_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry7_cmpmask_q)
    entry8_xbit_d <= mux((wr_entry8_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry8_xbit_q)
    entry8_size_d <= mux((wr_entry8_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry8_size_q)
    entry8_class_d <= mux((wr_entry8_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry8_class_q)
    entry8_extclass_d <= mux((wr_entry8_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry8_extclass_q)
    entry8_hv_d <= mux((wr_entry8_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry8_hv_q)
    entry8_ds_d <= mux((wr_entry8_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry8_ds_q)
    entry8_pid_d <= mux((wr_entry8_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry8_pid_q)
    entry8_cmpmask_d <= mux((wr_entry8_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry8_cmpmask_q)
    entry9_xbit_d <= mux((wr_entry9_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry9_xbit_q)
    entry9_size_d <= mux((wr_entry9_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry9_size_q)
    entry9_class_d <= mux((wr_entry9_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry9_class_q)
    entry9_extclass_d <= mux((wr_entry9_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry9_extclass_q)
    entry9_hv_d <= mux((wr_entry9_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry9_hv_q)
    entry9_ds_d <= mux((wr_entry9_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry9_ds_q)
    entry9_pid_d <= mux((wr_entry9_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry9_pid_q)
    entry9_cmpmask_d <= mux((wr_entry9_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry9_cmpmask_q)
    entry10_xbit_d <= mux((wr_entry10_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry10_xbit_q)
    entry10_size_d <= mux((wr_entry10_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry10_size_q)
    entry10_class_d <= mux((wr_entry10_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry10_class_q)
    entry10_extclass_d <= mux((wr_entry10_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry10_extclass_q)
    entry10_hv_d <= mux((wr_entry10_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry10_hv_q)
    entry10_ds_d <= mux((wr_entry10_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry10_ds_q)
    entry10_pid_d <= mux((wr_entry10_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry10_pid_q)
    entry10_cmpmask_d <= mux((wr_entry10_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry10_cmpmask_q)
    entry11_xbit_d <= mux((wr_entry11_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry11_xbit_q)
    entry11_size_d <= mux((wr_entry11_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry11_size_q)
    entry11_class_d <= mux((wr_entry11_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry11_class_q)
    entry11_extclass_d <= mux((wr_entry11_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry11_extclass_q)
    entry11_hv_d <= mux((wr_entry11_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry11_hv_q)
    entry11_ds_d <= mux((wr_entry11_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry11_ds_q)
    entry11_pid_d <= mux((wr_entry11_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry11_pid_q)
    entry11_cmpmask_d <= mux((wr_entry11_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry11_cmpmask_q)
    entry12_xbit_d <= mux((wr_entry12_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry12_xbit_q)
    entry12_size_d <= mux((wr_entry12_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry12_size_q)
    entry12_class_d <= mux((wr_entry12_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry12_class_q)
    entry12_extclass_d <= mux((wr_entry12_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry12_extclass_q)
    entry12_hv_d <= mux((wr_entry12_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry12_hv_q)
    entry12_ds_d <= mux((wr_entry12_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry12_ds_q)
    entry12_pid_d <= mux((wr_entry12_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry12_pid_q)
    entry12_cmpmask_d <= mux((wr_entry12_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry12_cmpmask_q)
    entry13_xbit_d <= mux((wr_entry13_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry13_xbit_q)
    entry13_size_d <= mux((wr_entry13_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry13_size_q)
    entry13_class_d <= mux((wr_entry13_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry13_class_q)
    entry13_extclass_d <= mux((wr_entry13_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry13_extclass_q)
    entry13_hv_d <= mux((wr_entry13_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry13_hv_q)
    entry13_ds_d <= mux((wr_entry13_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry13_ds_q)
    entry13_pid_d <= mux((wr_entry13_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry13_pid_q)
    entry13_cmpmask_d <= mux((wr_entry13_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry13_cmpmask_q)
    entry14_xbit_d <= mux((wr_entry14_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry14_xbit_q)
    entry14_size_d <= mux((wr_entry14_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry14_size_q)
    entry14_class_d <= mux((wr_entry14_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry14_class_q)
    entry14_extclass_d <= mux((wr_entry14_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry14_extclass_q)
    entry14_hv_d <= mux((wr_entry14_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry14_hv_q)
    entry14_ds_d <= mux((wr_entry14_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry14_ds_q)
    entry14_pid_d <= mux((wr_entry14_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry14_pid_q)
    entry14_cmpmask_d <= mux((wr_entry14_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry14_cmpmask_q)
    entry15_xbit_d <= mux((wr_entry15_sel_1_1 == lit(1, width: 1)), wr_cam_data[31], entry15_xbit_q)
    entry15_size_d <= mux((wr_entry15_sel_1_1 == lit(1, width: 1)), wr_cam_data[30..28], entry15_size_q)
    entry15_class_d <= mux((wr_entry15_sel_1_1 == lit(1, width: 1)), wr_cam_data[22..21], entry15_class_q)
    entry15_extclass_d <= mux((wr_entry15_sel_0_0 == lit(1, width: 1)), wr_cam_data[20..19], entry15_extclass_q)
    entry15_hv_d <= mux((wr_entry15_sel_0_0 == lit(1, width: 1)), wr_cam_data[18], entry15_hv_q)
    entry15_ds_d <= mux((wr_entry15_sel_0_0 == lit(1, width: 1)), wr_cam_data[17], entry15_ds_q)
    entry15_pid_d <= mux((wr_entry15_sel_0_0 == lit(1, width: 1)), wr_cam_data[16..9], entry15_pid_q)
    entry15_cmpmask_d <= mux((wr_entry15_sel_1_1 == lit(1, width: 1)), wr_cam_data[8..0], entry15_cmpmask_q)
    entry0_inval <= ((comp_invalidate & matchline_comb0_match) | flash_invalidate)
    entry0_v_muxsel <= cat(entry0_inval, wr_entry0_sel_1_1)
    entry0_v_d <= case_expr(entry0_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry0_v_q, width: 1)
    entry0_thdid_d <= mux((wr_entry0_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry0_thdid_q)
    entry1_inval <= ((comp_invalidate & matchline_comb1_match) | flash_invalidate)
    entry1_v_muxsel <= cat(entry1_inval, wr_entry1_sel_1_1)
    entry1_v_d <= case_expr(entry1_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry1_v_q, width: 1)
    entry1_thdid_d <= mux((wr_entry1_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry1_thdid_q)
    entry2_inval <= ((comp_invalidate & matchline_comb2_match) | flash_invalidate)
    entry2_v_muxsel <= cat(entry2_inval, wr_entry2_sel_1_1)
    entry2_v_d <= case_expr(entry2_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry2_v_q, width: 1)
    entry2_thdid_d <= mux((wr_entry2_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry2_thdid_q)
    entry3_inval <= ((comp_invalidate & matchline_comb3_match) | flash_invalidate)
    entry3_v_muxsel <= cat(entry3_inval, wr_entry3_sel_1_1)
    entry3_v_d <= case_expr(entry3_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry3_v_q, width: 1)
    entry3_thdid_d <= mux((wr_entry3_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry3_thdid_q)
    entry4_inval <= ((comp_invalidate & matchline_comb4_match) | flash_invalidate)
    entry4_v_muxsel <= cat(entry4_inval, wr_entry4_sel_1_1)
    entry4_v_d <= case_expr(entry4_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry4_v_q, width: 1)
    entry4_thdid_d <= mux((wr_entry4_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry4_thdid_q)
    entry5_inval <= ((comp_invalidate & matchline_comb5_match) | flash_invalidate)
    entry5_v_muxsel <= cat(entry5_inval, wr_entry5_sel_1_1)
    entry5_v_d <= case_expr(entry5_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry5_v_q, width: 1)
    entry5_thdid_d <= mux((wr_entry5_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry5_thdid_q)
    entry6_inval <= ((comp_invalidate & matchline_comb6_match) | flash_invalidate)
    entry6_v_muxsel <= cat(entry6_inval, wr_entry6_sel_1_1)
    entry6_v_d <= case_expr(entry6_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry6_v_q, width: 1)
    entry6_thdid_d <= mux((wr_entry6_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry6_thdid_q)
    entry7_inval <= ((comp_invalidate & matchline_comb7_match) | flash_invalidate)
    entry7_v_muxsel <= cat(entry7_inval, wr_entry7_sel_1_1)
    entry7_v_d <= case_expr(entry7_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry7_v_q, width: 1)
    entry7_thdid_d <= mux((wr_entry7_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry7_thdid_q)
    entry8_inval <= ((comp_invalidate & matchline_comb8_match) | flash_invalidate)
    entry8_v_muxsel <= cat(entry8_inval, wr_entry8_sel_1_1)
    entry8_v_d <= case_expr(entry8_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry8_v_q, width: 1)
    entry8_thdid_d <= mux((wr_entry8_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry8_thdid_q)
    entry9_inval <= ((comp_invalidate & matchline_comb9_match) | flash_invalidate)
    entry9_v_muxsel <= cat(entry9_inval, wr_entry9_sel_1_1)
    entry9_v_d <= case_expr(entry9_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry9_v_q, width: 1)
    entry9_thdid_d <= mux((wr_entry9_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry9_thdid_q)
    entry10_inval <= ((comp_invalidate & matchline_comb10_match) | flash_invalidate)
    entry10_v_muxsel <= cat(entry10_inval, wr_entry10_sel_1_1)
    entry10_v_d <= case_expr(entry10_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry10_v_q, width: 1)
    entry10_thdid_d <= mux((wr_entry10_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry10_thdid_q)
    entry11_inval <= ((comp_invalidate & matchline_comb11_match) | flash_invalidate)
    entry11_v_muxsel <= cat(entry11_inval, wr_entry11_sel_1_1)
    entry11_v_d <= case_expr(entry11_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry11_v_q, width: 1)
    entry11_thdid_d <= mux((wr_entry11_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry11_thdid_q)
    entry12_inval <= ((comp_invalidate & matchline_comb12_match) | flash_invalidate)
    entry12_v_muxsel <= cat(entry12_inval, wr_entry12_sel_1_1)
    entry12_v_d <= case_expr(entry12_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry12_v_q, width: 1)
    entry12_thdid_d <= mux((wr_entry12_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry12_thdid_q)
    entry13_inval <= ((comp_invalidate & matchline_comb13_match) | flash_invalidate)
    entry13_v_muxsel <= cat(entry13_inval, wr_entry13_sel_1_1)
    entry13_v_d <= case_expr(entry13_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry13_v_q, width: 1)
    entry13_thdid_d <= mux((wr_entry13_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry13_thdid_q)
    entry14_inval <= ((comp_invalidate & matchline_comb14_match) | flash_invalidate)
    entry14_v_muxsel <= cat(entry14_inval, wr_entry14_sel_1_1)
    entry14_v_d <= case_expr(entry14_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry14_v_q, width: 1)
    entry14_thdid_d <= mux((wr_entry14_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry14_thdid_q)
    entry15_inval <= ((comp_invalidate & matchline_comb15_match) | flash_invalidate)
    entry15_v_muxsel <= cat(entry15_inval, wr_entry15_sel_1_1)
    entry15_v_d <= case_expr(entry15_v_muxsel, {
      2 => lit(0, width: 1),
      3 => lit(0, width: 1),
      1 => wr_cam_data[27]
    }, default: entry15_v_q, width: 1)
    entry15_thdid_d <= mux((wr_entry15_sel_1_1 == lit(1, width: 1)), wr_cam_data[26..23], entry15_thdid_q)
    entry0_cam_vec <= cat(
      entry0_epn_q, entry0_xbit_q, entry0_size_q, entry0_v_q, entry0_thdid_q, entry0_class_q,
      entry0_extclass_q, entry0_hv_q, entry0_ds_q, entry0_pid_q, entry0_cmpmask_q
    )
    entry1_cam_vec <= cat(
      entry1_epn_q, entry1_xbit_q, entry1_size_q, entry1_v_q, entry1_thdid_q, entry1_class_q,
      entry1_extclass_q, entry1_hv_q, entry1_ds_q, entry1_pid_q, entry1_cmpmask_q
    )
    entry2_cam_vec <= cat(
      entry2_epn_q, entry2_xbit_q, entry2_size_q, entry2_v_q, entry2_thdid_q, entry2_class_q,
      entry2_extclass_q, entry2_hv_q, entry2_ds_q, entry2_pid_q, entry2_cmpmask_q
    )
    entry3_cam_vec <= cat(
      entry3_epn_q, entry3_xbit_q, entry3_size_q, entry3_v_q, entry3_thdid_q, entry3_class_q,
      entry3_extclass_q, entry3_hv_q, entry3_ds_q, entry3_pid_q, entry3_cmpmask_q
    )
    entry4_cam_vec <= cat(
      entry4_epn_q, entry4_xbit_q, entry4_size_q, entry4_v_q, entry4_thdid_q, entry4_class_q,
      entry4_extclass_q, entry4_hv_q, entry4_ds_q, entry4_pid_q, entry4_cmpmask_q
    )
    entry5_cam_vec <= cat(
      entry5_epn_q, entry5_xbit_q, entry5_size_q, entry5_v_q, entry5_thdid_q, entry5_class_q,
      entry5_extclass_q, entry5_hv_q, entry5_ds_q, entry5_pid_q, entry5_cmpmask_q
    )
    entry6_cam_vec <= cat(
      entry6_epn_q, entry6_xbit_q, entry6_size_q, entry6_v_q, entry6_thdid_q, entry6_class_q,
      entry6_extclass_q, entry6_hv_q, entry6_ds_q, entry6_pid_q, entry6_cmpmask_q
    )
    entry7_cam_vec <= cat(
      entry7_epn_q, entry7_xbit_q, entry7_size_q, entry7_v_q, entry7_thdid_q, entry7_class_q,
      entry7_extclass_q, entry7_hv_q, entry7_ds_q, entry7_pid_q, entry7_cmpmask_q
    )
    entry8_cam_vec <= cat(
      entry8_epn_q, entry8_xbit_q, entry8_size_q, entry8_v_q, entry8_thdid_q, entry8_class_q,
      entry8_extclass_q, entry8_hv_q, entry8_ds_q, entry8_pid_q, entry8_cmpmask_q
    )
    entry9_cam_vec <= cat(
      entry9_epn_q, entry9_xbit_q, entry9_size_q, entry9_v_q, entry9_thdid_q, entry9_class_q,
      entry9_extclass_q, entry9_hv_q, entry9_ds_q, entry9_pid_q, entry9_cmpmask_q
    )
    entry10_cam_vec <= cat(
      entry10_epn_q, entry10_xbit_q, entry10_size_q, entry10_v_q, entry10_thdid_q, entry10_class_q,
      entry10_extclass_q, entry10_hv_q, entry10_ds_q, entry10_pid_q, entry10_cmpmask_q
    )
    entry11_cam_vec <= cat(
      entry11_epn_q, entry11_xbit_q, entry11_size_q, entry11_v_q, entry11_thdid_q, entry11_class_q,
      entry11_extclass_q, entry11_hv_q, entry11_ds_q, entry11_pid_q, entry11_cmpmask_q
    )
    entry12_cam_vec <= cat(
      entry12_epn_q, entry12_xbit_q, entry12_size_q, entry12_v_q, entry12_thdid_q, entry12_class_q,
      entry12_extclass_q, entry12_hv_q, entry12_ds_q, entry12_pid_q, entry12_cmpmask_q
    )
    entry13_cam_vec <= cat(
      entry13_epn_q, entry13_xbit_q, entry13_size_q, entry13_v_q, entry13_thdid_q, entry13_class_q,
      entry13_extclass_q, entry13_hv_q, entry13_ds_q, entry13_pid_q, entry13_cmpmask_q
    )
    entry14_cam_vec <= cat(
      entry14_epn_q, entry14_xbit_q, entry14_size_q, entry14_v_q, entry14_thdid_q, entry14_class_q,
      entry14_extclass_q, entry14_hv_q, entry14_ds_q, entry14_pid_q, entry14_cmpmask_q
    )
    entry15_cam_vec <= cat(
      entry15_epn_q, entry15_xbit_q, entry15_size_q, entry15_v_q, entry15_thdid_q, entry15_class_q,
      entry15_extclass_q, entry15_hv_q, entry15_ds_q, entry15_pid_q, entry15_cmpmask_q
    )
    cam_cmp_data_muxsel <= cat((~comp_request), cam_hit_entry_d)
    cam_cmp_data_d <= case_expr(cam_cmp_data_muxsel, {
      0 => entry0_cam_vec,
      1 => entry1_cam_vec,
      2 => entry2_cam_vec,
      3 => entry3_cam_vec,
      4 => entry4_cam_vec,
      5 => entry5_cam_vec,
      6 => entry6_cam_vec,
      7 => entry7_cam_vec,
      8 => entry8_cam_vec,
      9 => entry9_cam_vec,
      10 => entry10_cam_vec,
      11 => entry11_cam_vec,
      12 => entry12_cam_vec,
      13 => entry13_cam_vec,
      14 => entry14_cam_vec,
      15 => entry15_cam_vec
    }, default: cam_cmp_data_q, width: 84)
    cam_cmp_data_np1 <= cam_cmp_data_q
    rd_cam_data_muxsel <= cat((~rd_val), rw_entry)
    rd_cam_data_d <= case_expr(rd_cam_data_muxsel, {
      0 => entry0_cam_vec,
      1 => entry1_cam_vec,
      2 => entry2_cam_vec,
      3 => entry3_cam_vec,
      4 => entry4_cam_vec,
      5 => entry5_cam_vec,
      6 => entry6_cam_vec,
      7 => entry7_cam_vec,
      8 => entry8_cam_vec,
      9 => entry9_cam_vec,
      10 => entry10_cam_vec,
      11 => entry11_cam_vec,
      12 => entry12_cam_vec,
      13 => entry13_cam_vec,
      14 => entry14_cam_vec,
      15 => entry15_cam_vec
    }, default: rd_cam_data_q, width: 84)
    cam_cmp_parity_d <= case_expr(cam_cmp_data_muxsel, {
      0 => entry0_parity_q,
      1 => entry1_parity_q,
      2 => entry2_parity_q,
      3 => entry3_parity_q,
      4 => entry4_parity_q,
      5 => entry5_parity_q,
      6 => entry6_parity_q,
      7 => entry7_parity_q,
      8 => entry8_parity_q,
      9 => entry9_parity_q,
      10 => entry10_parity_q,
      11 => entry11_parity_q,
      12 => entry12_parity_q,
      13 => entry13_parity_q,
      14 => entry14_parity_q,
      15 => entry15_parity_q
    }, default: cam_cmp_parity_q, width: 10)
    array_cmp_data <= array_cmp_data_np1
    _attr_np2_d_20 = (cat(array_cmp_data_bram[21..16], array_cmp_data_bram[14..0]) & (~bypass_mux_enab_np1).replicate(21))
    attr_np2_d <= ((bypass_attr_np1 & bypass_mux_enab_np1.replicate(21)) | _attr_np2_d_20)
    rpn_np2 <= rpn_np2_q
    attr_np2 <= attr_np2_q
    bram0_wea <= wr_array_val[1]
    bram1_wea <= wr_array_val[0]
    bram2_wea <= wr_array_val[0]
    mem_write_en <= (bram0_wea | bram1_wea)
    mem_write_data <= cat(
      mux(bram0_wea, wr_array_data_bram[72..17], mem_read_expr(:mem, bram0_addra, width: 63)[62..7]),
      mux(bram1_wea, wr_array_data_bram[6..0], mem_read_expr(:mem, bram0_addra, width: 63)[6..0])
    )
    array_cmp_data_bram_std <= mem_read_expr(:mem, bram0_addrb, width: 63)[62..7]
    array_cmp_data_bramp_std <= mem_read_expr(:mem, bram0_addrb, width: 63)[6..0]
    wr_array_data_bram <= cat(
      lit(0, width: 2), wr_array_data[67..38], lit(0, width: 2), wr_array_data[37..32],
      lit(0, width: 1), wr_array_data[31..17], wr_array_data[16..7], wr_array_data[6..0]
    )
    array_cmp_data_bram <= array_cmp_data_bram_std
    array_cmp_data_bramp <= array_cmp_data_bramp_std
    rd_array_data <= rd_array_data_q
    cam_cmp_data <= cam_cmp_data_q
    rd_cam_data <= rd_cam_data_q
    entry_match <= entry_match_q
    cam_hit_entry <= cam_hit_entry_q
    cam_hit <= cam_hit_q
    func_scan_out <= func_scan_in
    regfile_scan_out <= regfile_scan_in
    time_scan_out <= time_scan_in
    _unused_21 = cat(
      gnd, vdd, vcs, tc_ccflush_dc, tc_scan_dis_dc_b, tc_scan_diag_dc, tc_lbist_en_dc,
      an_ac_atpg_en_dc, lcb_d_mode_dc, lcb_clkoff_dc_b, lcb_act_dis_dc, lcb_mpw1_dc_b, lcb_mpw2_dc_b,
      lcb_delay_lclkr_dc, pc_sg_2, pc_func_slp_sl_thold_2, pc_func_slp_nsl_thold_2,
      pc_regf_slp_sl_thold_2, pc_time_sl_thold_2, pc_fce_2, array_cmp_data_bram[55..54],
      array_cmp_data_bram[23..22], array_cmp_data_bram[15], wr_array_data_bram[16..7],
      cam_cmp_data_np1[83..9], cam_cmp_data_np1[4..0],
      mem_read_expr(:mem, bram0_addra, width: 63)[62..61],
      mem_read_expr(:mem, bram0_addra, width: 63)[30..29],
      mem_read_expr(:mem, bram0_addra, width: 63)[22], lit(0, width: 10), rd_val_late, wr_val_early
    )
    unused <= reduce_or(_unused_21)
    matchline_comb0_entry_cmpmask <= entry0_cmpmask_q[8..5]
    matchline_comb0_entry_xbitmask <= entry0_cmpmask_q[4..1]
    matchline_comb1_entry_cmpmask <= entry1_cmpmask_q[8..5]
    matchline_comb1_entry_xbitmask <= entry1_cmpmask_q[4..1]
    matchline_comb2_entry_cmpmask <= entry2_cmpmask_q[8..5]
    matchline_comb2_entry_xbitmask <= entry2_cmpmask_q[4..1]
    matchline_comb3_entry_cmpmask <= entry3_cmpmask_q[8..5]
    matchline_comb3_entry_xbitmask <= entry3_cmpmask_q[4..1]
    matchline_comb4_entry_cmpmask <= entry4_cmpmask_q[8..5]
    matchline_comb4_entry_xbitmask <= entry4_cmpmask_q[4..1]
    matchline_comb5_entry_cmpmask <= entry5_cmpmask_q[8..5]
    matchline_comb5_entry_xbitmask <= entry5_cmpmask_q[4..1]
    matchline_comb6_entry_cmpmask <= entry6_cmpmask_q[8..5]
    matchline_comb6_entry_xbitmask <= entry6_cmpmask_q[4..1]
    matchline_comb7_entry_cmpmask <= entry7_cmpmask_q[8..5]
    matchline_comb7_entry_xbitmask <= entry7_cmpmask_q[4..1]
    matchline_comb8_entry_cmpmask <= entry8_cmpmask_q[8..5]
    matchline_comb8_entry_xbitmask <= entry8_cmpmask_q[4..1]
    matchline_comb9_entry_cmpmask <= entry9_cmpmask_q[8..5]
    matchline_comb9_entry_xbitmask <= entry9_cmpmask_q[4..1]
    matchline_comb10_entry_cmpmask <= entry10_cmpmask_q[8..5]
    matchline_comb10_entry_xbitmask <= entry10_cmpmask_q[4..1]
    matchline_comb11_entry_cmpmask <= entry11_cmpmask_q[8..5]
    matchline_comb11_entry_xbitmask <= entry11_cmpmask_q[4..1]
    matchline_comb12_entry_cmpmask <= entry12_cmpmask_q[8..5]
    matchline_comb12_entry_xbitmask <= entry12_cmpmask_q[4..1]
    matchline_comb13_entry_cmpmask <= entry13_cmpmask_q[8..5]
    matchline_comb13_entry_xbitmask <= entry13_cmpmask_q[4..1]
    matchline_comb14_entry_cmpmask <= entry14_cmpmask_q[8..5]
    matchline_comb14_entry_xbitmask <= entry14_cmpmask_q[4..1]
    matchline_comb15_entry_cmpmask <= entry15_cmpmask_q[8..5]
    matchline_comb15_entry_xbitmask <= entry15_cmpmask_q[4..1]
    wr_entry0_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(0, width: 4)))
    wr_entry0_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(0, width: 4)))
    wr_entry0_sel <= cat(wr_entry0_sel_1_1, wr_entry0_sel_0_0)
    entry0_epn_d_19_0 <= mux((wr_entry0_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry0_epn_q[19..0])
    entry0_epn_d_51_20 <= mux((wr_entry0_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry0_epn_q[51..20])
    entry0_epn_d <= cat(entry0_epn_d_51_20, entry0_epn_d_19_0)
    entry0_parity_d_0_0 <= mux((wr_entry0_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry0_parity_q[0])
    entry0_parity_d_1_1 <= mux((wr_entry0_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry0_parity_q[1])
    entry0_parity_d_2_2 <= mux((wr_entry0_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry0_parity_q[2])
    entry0_parity_d_5_3 <= mux((wr_entry0_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry0_parity_q[5..3])
    entry0_parity_d_9_6 <= mux((wr_entry0_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry0_parity_q[9..6])
    entry0_parity_d <= cat(
      entry0_parity_d_9_6, entry0_parity_d_5_3, entry0_parity_d_2_2, entry0_parity_d_1_1,
      entry0_parity_d_0_0
    )
    wr_entry1_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(1, width: 4)))
    wr_entry1_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(1, width: 4)))
    wr_entry1_sel <= cat(wr_entry1_sel_1_1, wr_entry1_sel_0_0)
    entry1_epn_d_19_0 <= mux((wr_entry1_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry1_epn_q[19..0])
    entry1_epn_d_51_20 <= mux((wr_entry1_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry1_epn_q[51..20])
    entry1_epn_d <= cat(entry1_epn_d_51_20, entry1_epn_d_19_0)
    entry1_parity_d_0_0 <= mux((wr_entry1_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry1_parity_q[0])
    entry1_parity_d_1_1 <= mux((wr_entry1_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry1_parity_q[1])
    entry1_parity_d_2_2 <= mux((wr_entry1_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry1_parity_q[2])
    entry1_parity_d_5_3 <= mux((wr_entry1_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry1_parity_q[5..3])
    entry1_parity_d_9_6 <= mux((wr_entry1_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry1_parity_q[9..6])
    entry1_parity_d <= cat(
      entry1_parity_d_9_6, entry1_parity_d_5_3, entry1_parity_d_2_2, entry1_parity_d_1_1,
      entry1_parity_d_0_0
    )
    wr_entry2_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(2, width: 4)))
    wr_entry2_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(2, width: 4)))
    wr_entry2_sel <= cat(wr_entry2_sel_1_1, wr_entry2_sel_0_0)
    entry2_epn_d_19_0 <= mux((wr_entry2_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry2_epn_q[19..0])
    entry2_epn_d_51_20 <= mux((wr_entry2_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry2_epn_q[51..20])
    entry2_epn_d <= cat(entry2_epn_d_51_20, entry2_epn_d_19_0)
    entry2_parity_d_0_0 <= mux((wr_entry2_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry2_parity_q[0])
    entry2_parity_d_1_1 <= mux((wr_entry2_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry2_parity_q[1])
    entry2_parity_d_2_2 <= mux((wr_entry2_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry2_parity_q[2])
    entry2_parity_d_5_3 <= mux((wr_entry2_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry2_parity_q[5..3])
    entry2_parity_d_9_6 <= mux((wr_entry2_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry2_parity_q[9..6])
    entry2_parity_d <= cat(
      entry2_parity_d_9_6, entry2_parity_d_5_3, entry2_parity_d_2_2, entry2_parity_d_1_1,
      entry2_parity_d_0_0
    )
    wr_entry3_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(3, width: 4)))
    wr_entry3_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(3, width: 4)))
    wr_entry3_sel <= cat(wr_entry3_sel_1_1, wr_entry3_sel_0_0)
    entry3_epn_d_19_0 <= mux((wr_entry3_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry3_epn_q[19..0])
    entry3_epn_d_51_20 <= mux((wr_entry3_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry3_epn_q[51..20])
    entry3_epn_d <= cat(entry3_epn_d_51_20, entry3_epn_d_19_0)
    entry3_parity_d_0_0 <= mux((wr_entry3_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry3_parity_q[0])
    entry3_parity_d_1_1 <= mux((wr_entry3_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry3_parity_q[1])
    entry3_parity_d_2_2 <= mux((wr_entry3_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry3_parity_q[2])
    entry3_parity_d_5_3 <= mux((wr_entry3_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry3_parity_q[5..3])
    entry3_parity_d_9_6 <= mux((wr_entry3_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry3_parity_q[9..6])
    entry3_parity_d <= cat(
      entry3_parity_d_9_6, entry3_parity_d_5_3, entry3_parity_d_2_2, entry3_parity_d_1_1,
      entry3_parity_d_0_0
    )
    wr_entry4_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(4, width: 4)))
    wr_entry4_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(4, width: 4)))
    wr_entry4_sel <= cat(wr_entry4_sel_1_1, wr_entry4_sel_0_0)
    entry4_epn_d_19_0 <= mux((wr_entry4_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry4_epn_q[19..0])
    entry4_epn_d_51_20 <= mux((wr_entry4_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry4_epn_q[51..20])
    entry4_epn_d <= cat(entry4_epn_d_51_20, entry4_epn_d_19_0)
    entry4_parity_d_0_0 <= mux((wr_entry4_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry4_parity_q[0])
    entry4_parity_d_1_1 <= mux((wr_entry4_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry4_parity_q[1])
    entry4_parity_d_2_2 <= mux((wr_entry4_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry4_parity_q[2])
    entry4_parity_d_5_3 <= mux((wr_entry4_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry4_parity_q[5..3])
    entry4_parity_d_9_6 <= mux((wr_entry4_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry4_parity_q[9..6])
    entry4_parity_d <= cat(
      entry4_parity_d_9_6, entry4_parity_d_5_3, entry4_parity_d_2_2, entry4_parity_d_1_1,
      entry4_parity_d_0_0
    )
    wr_entry5_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(5, width: 4)))
    wr_entry5_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(5, width: 4)))
    wr_entry5_sel <= cat(wr_entry5_sel_1_1, wr_entry5_sel_0_0)
    entry5_epn_d_19_0 <= mux((wr_entry5_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry5_epn_q[19..0])
    entry5_epn_d_51_20 <= mux((wr_entry5_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry5_epn_q[51..20])
    entry5_epn_d <= cat(entry5_epn_d_51_20, entry5_epn_d_19_0)
    entry5_parity_d_0_0 <= mux((wr_entry5_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry5_parity_q[0])
    entry5_parity_d_1_1 <= mux((wr_entry5_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry5_parity_q[1])
    entry5_parity_d_2_2 <= mux((wr_entry5_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry5_parity_q[2])
    entry5_parity_d_5_3 <= mux((wr_entry5_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry5_parity_q[5..3])
    entry5_parity_d_9_6 <= mux((wr_entry5_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry5_parity_q[9..6])
    entry5_parity_d <= cat(
      entry5_parity_d_9_6, entry5_parity_d_5_3, entry5_parity_d_2_2, entry5_parity_d_1_1,
      entry5_parity_d_0_0
    )
    wr_entry6_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(6, width: 4)))
    wr_entry6_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(6, width: 4)))
    wr_entry6_sel <= cat(wr_entry6_sel_1_1, wr_entry6_sel_0_0)
    entry6_epn_d_19_0 <= mux((wr_entry6_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry6_epn_q[19..0])
    entry6_epn_d_51_20 <= mux((wr_entry6_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry6_epn_q[51..20])
    entry6_epn_d <= cat(entry6_epn_d_51_20, entry6_epn_d_19_0)
    entry6_parity_d_0_0 <= mux((wr_entry6_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry6_parity_q[0])
    entry6_parity_d_1_1 <= mux((wr_entry6_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry6_parity_q[1])
    entry6_parity_d_2_2 <= mux((wr_entry6_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry6_parity_q[2])
    entry6_parity_d_5_3 <= mux((wr_entry6_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry6_parity_q[5..3])
    entry6_parity_d_9_6 <= mux((wr_entry6_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry6_parity_q[9..6])
    entry6_parity_d <= cat(
      entry6_parity_d_9_6, entry6_parity_d_5_3, entry6_parity_d_2_2, entry6_parity_d_1_1,
      entry6_parity_d_0_0
    )
    wr_entry7_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(7, width: 4)))
    wr_entry7_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(7, width: 4)))
    wr_entry7_sel <= cat(wr_entry7_sel_1_1, wr_entry7_sel_0_0)
    entry7_epn_d_19_0 <= mux((wr_entry7_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry7_epn_q[19..0])
    entry7_epn_d_51_20 <= mux((wr_entry7_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry7_epn_q[51..20])
    entry7_epn_d <= cat(entry7_epn_d_51_20, entry7_epn_d_19_0)
    entry7_parity_d_0_0 <= mux((wr_entry7_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry7_parity_q[0])
    entry7_parity_d_1_1 <= mux((wr_entry7_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry7_parity_q[1])
    entry7_parity_d_2_2 <= mux((wr_entry7_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry7_parity_q[2])
    entry7_parity_d_5_3 <= mux((wr_entry7_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry7_parity_q[5..3])
    entry7_parity_d_9_6 <= mux((wr_entry7_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry7_parity_q[9..6])
    entry7_parity_d <= cat(
      entry7_parity_d_9_6, entry7_parity_d_5_3, entry7_parity_d_2_2, entry7_parity_d_1_1,
      entry7_parity_d_0_0
    )
    wr_entry8_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(8, width: 4)))
    wr_entry8_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(8, width: 4)))
    wr_entry8_sel <= cat(wr_entry8_sel_1_1, wr_entry8_sel_0_0)
    entry8_epn_d_19_0 <= mux((wr_entry8_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry8_epn_q[19..0])
    entry8_epn_d_51_20 <= mux((wr_entry8_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry8_epn_q[51..20])
    entry8_epn_d <= cat(entry8_epn_d_51_20, entry8_epn_d_19_0)
    entry8_parity_d_0_0 <= mux((wr_entry8_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry8_parity_q[0])
    entry8_parity_d_1_1 <= mux((wr_entry8_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry8_parity_q[1])
    entry8_parity_d_2_2 <= mux((wr_entry8_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry8_parity_q[2])
    entry8_parity_d_5_3 <= mux((wr_entry8_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry8_parity_q[5..3])
    entry8_parity_d_9_6 <= mux((wr_entry8_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry8_parity_q[9..6])
    entry8_parity_d <= cat(
      entry8_parity_d_9_6, entry8_parity_d_5_3, entry8_parity_d_2_2, entry8_parity_d_1_1,
      entry8_parity_d_0_0
    )
    wr_entry9_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(9, width: 4)))
    wr_entry9_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(9, width: 4)))
    wr_entry9_sel <= cat(wr_entry9_sel_1_1, wr_entry9_sel_0_0)
    entry9_epn_d_19_0 <= mux((wr_entry9_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry9_epn_q[19..0])
    entry9_epn_d_51_20 <= mux((wr_entry9_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry9_epn_q[51..20])
    entry9_epn_d <= cat(entry9_epn_d_51_20, entry9_epn_d_19_0)
    entry9_parity_d_0_0 <= mux((wr_entry9_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry9_parity_q[0])
    entry9_parity_d_1_1 <= mux((wr_entry9_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry9_parity_q[1])
    entry9_parity_d_2_2 <= mux((wr_entry9_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry9_parity_q[2])
    entry9_parity_d_5_3 <= mux((wr_entry9_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry9_parity_q[5..3])
    entry9_parity_d_9_6 <= mux((wr_entry9_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry9_parity_q[9..6])
    entry9_parity_d <= cat(
      entry9_parity_d_9_6, entry9_parity_d_5_3, entry9_parity_d_2_2, entry9_parity_d_1_1,
      entry9_parity_d_0_0
    )
    wr_entry10_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(10, width: 4)))
    wr_entry10_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(10, width: 4)))
    wr_entry10_sel <= cat(wr_entry10_sel_1_1, wr_entry10_sel_0_0)
    entry10_epn_d_19_0 <= mux((wr_entry10_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry10_epn_q[19..0])
    entry10_epn_d_51_20 <= mux((wr_entry10_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry10_epn_q[51..20])
    entry10_epn_d <= cat(entry10_epn_d_51_20, entry10_epn_d_19_0)
    entry10_parity_d_0_0 <= mux((wr_entry10_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry10_parity_q[0])
    entry10_parity_d_1_1 <= mux((wr_entry10_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry10_parity_q[1])
    entry10_parity_d_2_2 <= mux((wr_entry10_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry10_parity_q[2])
    entry10_parity_d_5_3 <= mux((wr_entry10_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry10_parity_q[5..3])
    entry10_parity_d_9_6 <= mux((wr_entry10_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry10_parity_q[9..6])
    entry10_parity_d <= cat(
      entry10_parity_d_9_6, entry10_parity_d_5_3, entry10_parity_d_2_2, entry10_parity_d_1_1,
      entry10_parity_d_0_0
    )
    wr_entry11_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(11, width: 4)))
    wr_entry11_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(11, width: 4)))
    wr_entry11_sel <= cat(wr_entry11_sel_1_1, wr_entry11_sel_0_0)
    entry11_epn_d_19_0 <= mux((wr_entry11_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry11_epn_q[19..0])
    entry11_epn_d_51_20 <= mux((wr_entry11_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry11_epn_q[51..20])
    entry11_epn_d <= cat(entry11_epn_d_51_20, entry11_epn_d_19_0)
    entry11_parity_d_0_0 <= mux((wr_entry11_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry11_parity_q[0])
    entry11_parity_d_1_1 <= mux((wr_entry11_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry11_parity_q[1])
    entry11_parity_d_2_2 <= mux((wr_entry11_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry11_parity_q[2])
    entry11_parity_d_5_3 <= mux((wr_entry11_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry11_parity_q[5..3])
    entry11_parity_d_9_6 <= mux((wr_entry11_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry11_parity_q[9..6])
    entry11_parity_d <= cat(
      entry11_parity_d_9_6, entry11_parity_d_5_3, entry11_parity_d_2_2, entry11_parity_d_1_1,
      entry11_parity_d_0_0
    )
    wr_entry12_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(12, width: 4)))
    wr_entry12_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(12, width: 4)))
    wr_entry12_sel <= cat(wr_entry12_sel_1_1, wr_entry12_sel_0_0)
    entry12_epn_d_19_0 <= mux((wr_entry12_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry12_epn_q[19..0])
    entry12_epn_d_51_20 <= mux((wr_entry12_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry12_epn_q[51..20])
    entry12_epn_d <= cat(entry12_epn_d_51_20, entry12_epn_d_19_0)
    entry12_parity_d_0_0 <= mux((wr_entry12_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry12_parity_q[0])
    entry12_parity_d_1_1 <= mux((wr_entry12_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry12_parity_q[1])
    entry12_parity_d_2_2 <= mux((wr_entry12_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry12_parity_q[2])
    entry12_parity_d_5_3 <= mux((wr_entry12_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry12_parity_q[5..3])
    entry12_parity_d_9_6 <= mux((wr_entry12_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry12_parity_q[9..6])
    entry12_parity_d <= cat(
      entry12_parity_d_9_6, entry12_parity_d_5_3, entry12_parity_d_2_2, entry12_parity_d_1_1,
      entry12_parity_d_0_0
    )
    wr_entry13_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(13, width: 4)))
    wr_entry13_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(13, width: 4)))
    wr_entry13_sel <= cat(wr_entry13_sel_1_1, wr_entry13_sel_0_0)
    entry13_epn_d_19_0 <= mux((wr_entry13_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry13_epn_q[19..0])
    entry13_epn_d_51_20 <= mux((wr_entry13_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry13_epn_q[51..20])
    entry13_epn_d <= cat(entry13_epn_d_51_20, entry13_epn_d_19_0)
    entry13_parity_d_0_0 <= mux((wr_entry13_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry13_parity_q[0])
    entry13_parity_d_1_1 <= mux((wr_entry13_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry13_parity_q[1])
    entry13_parity_d_2_2 <= mux((wr_entry13_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry13_parity_q[2])
    entry13_parity_d_5_3 <= mux((wr_entry13_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry13_parity_q[5..3])
    entry13_parity_d_9_6 <= mux((wr_entry13_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry13_parity_q[9..6])
    entry13_parity_d <= cat(
      entry13_parity_d_9_6, entry13_parity_d_5_3, entry13_parity_d_2_2, entry13_parity_d_1_1,
      entry13_parity_d_0_0
    )
    wr_entry14_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(14, width: 4)))
    wr_entry14_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(14, width: 4)))
    wr_entry14_sel <= cat(wr_entry14_sel_1_1, wr_entry14_sel_0_0)
    entry14_epn_d_19_0 <= mux((wr_entry14_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry14_epn_q[19..0])
    entry14_epn_d_51_20 <= mux((wr_entry14_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry14_epn_q[51..20])
    entry14_epn_d <= cat(entry14_epn_d_51_20, entry14_epn_d_19_0)
    entry14_parity_d_0_0 <= mux((wr_entry14_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry14_parity_q[0])
    entry14_parity_d_1_1 <= mux((wr_entry14_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry14_parity_q[1])
    entry14_parity_d_2_2 <= mux((wr_entry14_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry14_parity_q[2])
    entry14_parity_d_5_3 <= mux((wr_entry14_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry14_parity_q[5..3])
    entry14_parity_d_9_6 <= mux((wr_entry14_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry14_parity_q[9..6])
    entry14_parity_d <= cat(
      entry14_parity_d_9_6, entry14_parity_d_5_3, entry14_parity_d_2_2, entry14_parity_d_1_1,
      entry14_parity_d_0_0
    )
    wr_entry15_sel_0_0 <= ((wr_cam_val[0] == lit(1, width: 1)) & (rw_entry == lit(15, width: 4)))
    wr_entry15_sel_1_1 <= ((wr_cam_val[1] == lit(1, width: 1)) & (rw_entry == lit(15, width: 4)))
    wr_entry15_sel <= cat(wr_entry15_sel_1_1, wr_entry15_sel_0_0)
    entry15_epn_d_19_0 <= mux((wr_entry15_sel_1_1 == lit(1, width: 1)), wr_cam_data[51..32], entry15_epn_q[19..0])
    entry15_epn_d_51_20 <= mux((wr_entry15_sel_1_1 == lit(1, width: 1)), wr_cam_data[83..52], entry15_epn_q[51..20])
    entry15_epn_d <= cat(entry15_epn_d_51_20, entry15_epn_d_19_0)
    entry15_parity_d_0_0 <= mux((wr_entry15_sel_0_0 == lit(1, width: 1)), wr_array_data[7], entry15_parity_q[0])
    entry15_parity_d_1_1 <= mux((wr_entry15_sel_0_0 == lit(1, width: 1)), wr_array_data[8], entry15_parity_q[1])
    entry15_parity_d_2_2 <= mux((wr_entry15_sel_1_1 == lit(1, width: 1)), wr_array_data[9], entry15_parity_q[2])
    entry15_parity_d_5_3 <= mux((wr_entry15_sel_1_1 == lit(1, width: 1)), wr_array_data[12..10], entry15_parity_q[5..3])
    entry15_parity_d_9_6 <= mux((wr_entry15_sel_1_1 == lit(1, width: 1)), wr_array_data[16..13], entry15_parity_q[9..6])
    entry15_parity_d <= cat(
      entry15_parity_d_9_6, entry15_parity_d_5_3, entry15_parity_d_2_2, entry15_parity_d_1_1,
      entry15_parity_d_0_0
    )
    array_cmp_data_np1_67_17 <= cat(array_cmp_data_bram[53..24], array_cmp_data_bram[21..16], array_cmp_data_bram[14..0])
    array_cmp_data_np1 <= cat(array_cmp_data_np1_67_17, cam_cmp_parity_q, array_cmp_data_bramp)
    rd_array_data_d_6_0 <= rd_array_data_d_std_6_0
    rd_array_data_d_16_7 <= case_expr(rd_cam_data_muxsel, {
      0 => entry0_parity_q,
      1 => entry1_parity_q,
      2 => entry2_parity_q,
      3 => entry3_parity_q,
      4 => entry4_parity_q,
      5 => entry5_parity_q,
      6 => entry6_parity_q,
      7 => entry7_parity_q,
      8 => entry8_parity_q,
      9 => entry9_parity_q,
      10 => entry10_parity_q,
      11 => entry11_parity_q,
      12 => entry12_parity_q,
      13 => entry13_parity_q,
      14 => entry14_parity_q,
      15 => entry15_parity_q
    }, default: rd_array_data_q[16..7], width: 10)
    rd_array_data_d_31_17 <= mem_read_expr(:mem, bram0_addra, width: 63)[21..7]
    rd_array_data_d_37_32 <= mem_read_expr(:mem, bram0_addra, width: 63)[28..23]
    rd_array_data_d_67_38 <= mem_read_expr(:mem, bram0_addra, width: 63)[60..31]
    rd_array_data_d <= cat(
      rd_array_data_d_67_38, rd_array_data_d_37_32, rd_array_data_d_31_17, rd_array_data_d_16_7,
      rd_array_data_d_6_0
    )
    rpn_np2_d_3_0 <= ((comp_addr_np1_q[3..0] & ((~cam_cmp_data_np1[5]) | bypass_mux_enab_np1).replicate(4)) | (array_cmp_data_bram[27..24] & (cam_cmp_data_np1[5] & (~bypass_mux_enab_np1)).replicate(4)))
    rpn_np2_d_7_4 <= ((comp_addr_np1_q[7..4] & ((~cam_cmp_data_np1[6]) | bypass_mux_enab_np1).replicate(4)) | (array_cmp_data_bram[31..28] & (cam_cmp_data_np1[6] & (~bypass_mux_enab_np1)).replicate(4)))
    rpn_np2_d_11_8 <= ((comp_addr_np1_q[11..8] & ((~cam_cmp_data_np1[7]) | bypass_mux_enab_np1).replicate(4)) | (array_cmp_data_bram[35..32] & (cam_cmp_data_np1[7] & (~bypass_mux_enab_np1)).replicate(4)))
    rpn_np2_d_17_12 <= ((comp_addr_np1_q[17..12] & ((~cam_cmp_data_np1[8]) | bypass_mux_enab_np1).replicate(6)) | (array_cmp_data_bram[41..36] & (cam_cmp_data_np1[8] & (~bypass_mux_enab_np1)).replicate(6)))
    rpn_np2_d_29_18 <= ((comp_addr_np1_q[29..18] & bypass_mux_enab_np1.replicate(12)) | (array_cmp_data_bram[53..42] & (~bypass_mux_enab_np1).replicate(12)))
    rpn_np2_d <= cat(rpn_np2_d_29_18, rpn_np2_d_17_12, rpn_np2_d_11_8, rpn_np2_d_7_4, rpn_np2_d_3_0)
    bram0_addra <= cat(lit(0, width: 5), rw_entry)
    bram1_addra <= cat(lit(0, width: 7), rw_entry)
    bram2_addra <= cat(lit(0, width: 6), rw_entry)
    bram0_addrb <= cat(lit(0, width: 5), cam_hit_entry_q)
    bram1_addrb <= cat(lit(0, width: 7), cam_hit_entry_q)
    bram2_addrb <= cat(lit(0, width: 6), cam_hit_entry_q)
    rd_array_data_d_std_6_0 <= mem_read_expr(:mem, bram0_addra, width: 63)[6..0]
    rd_array_data_d_std_72_17 <= mem_read_expr(:mem, bram0_addra, width: 63)[62..7]
    rd_array_data_d_std <= cat(rd_array_data_d_std_72_17, lit(0, width: 10), rd_array_data_d_std_6_0)
    entry_valid <= cat(
      entry0_v_q, entry1_v_q, entry2_v_q, entry3_v_q, entry4_v_q, entry5_v_q, entry6_v_q, entry7_v_q,
      entry8_v_q, entry9_v_q, entry10_v_q, entry11_v_q, entry12_v_q, entry13_v_q, entry14_v_q,
      entry15_v_q
    )
    match_vec <= cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match, matchline_comb6_match, matchline_comb7_match,
      matchline_comb8_match, matchline_comb9_match, matchline_comb10_match, matchline_comb11_match,
      matchline_comb12_match, matchline_comb13_match, matchline_comb14_match, matchline_comb15_match
    )
  end
end
