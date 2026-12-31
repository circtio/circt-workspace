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
# //
# //  Description:  XU LSU Store Data Rotator Wrapper
# //
# //*****************************************************************************
#
# // ##########################################################################################
# // VHDL Contents
# // 1) Load Queue
# // 2) Store Queue
# // 3) Load/Store Queue Control
# // ##########################################################################################

# dev/verilog/work/lq_imq.v:45 (fixed configuration)
class LqImq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_imq"
  end

  input :iu_lq_request
  input :iu_lq_cTag, width: 2
  input :iu_lq_ra, width: 38
  input :iu_lq_wimge, width: 5
  input :iu_lq_userdef, width: 4
  input :mm_lq_lsu_req
  input :mm_lq_lsu_ttype, width: 2
  input :mm_lq_lsu_wimge, width: 5
  input :mm_lq_lsu_u, width: 4
  input :mm_lq_lsu_addr, width: 42
  input :mm_lq_lsu_lpid, width: 8
  input :mm_lq_lsu_gs
  input :mm_lq_lsu_ind
  input :mm_lq_lsu_lbit
  output :lq_mm_lsu_token
  input :arb_imq_iuq_unit_sel
  input :arb_imq_mmq_unit_sel
  output :imq_arb_iuq_ld_req_avail
  output :imq_arb_iuq_tid, width: 2
  output :imq_arb_iuq_usr_def, width: 4
  output :imq_arb_iuq_wimge, width: 5
  output :imq_arb_iuq_p_addr, width: 42
  output :imq_arb_iuq_ttype, width: 6
  output :imq_arb_iuq_opSize, width: 3
  output :imq_arb_iuq_cTag, width: 5
  output :imq_arb_mmq_ld_req_avail
  output :imq_arb_mmq_st_req_avail
  output :imq_arb_mmq_tid, width: 2
  output :imq_arb_mmq_usr_def, width: 4
  output :imq_arb_mmq_wimge, width: 5
  output :imq_arb_mmq_p_addr, width: 42
  output :imq_arb_mmq_ttype, width: 6
  output :imq_arb_mmq_opSize, width: 3
  output :imq_arb_mmq_cTag, width: 5
  output :imq_arb_mmq_st_data, width: 16
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :sg_0
  input :func_sl_thold_0_b
  input :func_sl_force
  input :func_slp_sl_thold_0_b
  input :func_slp_sl_force
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :scan_in
  output :scan_out

  wire :iuq_entry_wrt_ptr, width: 4
  wire :entry_iuq_set_val, width: 4
  wire :entry_iuq_clr_val, width: 4
  wire :iuq_entry_val_d, width: 4
  wire :iuq_entry_val_q, width: 4
  wire :iuq_entry_p_addr_d, width: 152
  wire :iuq_entry_p_addr_q, width: 152
  wire :iuq_entry_cTag_d, width: 8
  wire :iuq_entry_cTag_q, width: 8
  wire :iuq_entry_wimge_d, width: 20
  wire :iuq_entry_wimge_q, width: 20
  wire :iuq_entry_usr_def_d, width: 16
  wire :iuq_entry_usr_def_q, width: 16
  wire :iuq_entry_tid_d, width: 8
  wire :iuq_entry_tid_q, width: 8
  wire :iuq_entry_seq_d, width: 12
  wire :iuq_entry_seq_q, width: 12
  wire :iuq_seq_d, width: 3
  wire :iuq_seq_q, width: 3
  wire :iuq_seq_incr, width: 3
  wire :iu_req_val
  wire :iu_req_tid, width: 2
  wire :iuq_seq_rd_d, width: 3
  wire :iuq_seq_rd_q, width: 3
  wire :iuq_seq_rd_incr, width: 3
  wire :iuq_entry_sel, width: 4
  wire :mmq_entry_wrt_ptr, width: 2
  wire :entry_mmq_set_val, width: 2
  wire :entry_mmq_clr_val, width: 2
  wire :mmq_entry_val_d, width: 2
  wire :mmq_entry_val_q, width: 2
  wire :mmq_entry_p_addr_d, width: 84
  wire :mmq_entry_p_addr_q, width: 84
  wire :mmq_entry_ttype_d, width: 4
  wire :mmq_entry_ttype_q, width: 4
  wire :mmq_entry_wimge_d, width: 10
  wire :mmq_entry_wimge_q, width: 10
  wire :mmq_entry_usr_def_d, width: 8
  wire :mmq_entry_usr_def_q, width: 8
  wire :mmq_entry_tid_d, width: 4
  wire :mmq_entry_tid_q, width: 4
  wire :mmq_entry_seq_d, width: 6
  wire :mmq_entry_seq_q, width: 6
  wire :mmq_entry_lpid_d, width: 16
  wire :mmq_entry_lpid_q, width: 16
  wire :mmq_entry_ind_d, width: 2
  wire :mmq_entry_ind_q, width: 2
  wire :mmq_entry_gs_d, width: 2
  wire :mmq_entry_gs_q, width: 2
  wire :mmq_entry_lbit_d, width: 2
  wire :mmq_entry_lbit_q, width: 2
  wire :mmq_ret_token_d
  wire :mmq_ret_token_q
  wire :mmq_seq_d, width: 3
  wire :mmq_seq_q, width: 3
  wire :mm_req_val
  wire :mm_req_tid, width: 2
  wire :mmq_req_sent
  wire :mmq_seq_incr, width: 3
  wire :mmq_seq_rd_d, width: 3
  wire :mmq_seq_rd_q, width: 3
  wire :mmq_seq_rd_incr, width: 3
  wire :mmq_entry_sel, width: 2
  wire :mmq_ttype_enc, width: 2
  wire :mmq_lpid, width: 8
  wire :mmq_ind
  wire :mmq_gs
  wire :mmq_lbit
  wire :iu_lq_int_act
  wire :iu_lq_request_d
  wire :iu_lq_request_q
  wire :iu_lq_cTag_d, width: 2
  wire :iu_lq_cTag_q, width: 2
  wire :iu_lq_ra_d, width: 38
  wire :iu_lq_ra_q, width: 38
  wire :iu_lq_wimge_d, width: 5
  wire :iu_lq_wimge_q, width: 5
  wire :iu_lq_userdef_d, width: 4
  wire :iu_lq_userdef_q, width: 4
  wire :mm_lq_int_act
  wire :mm_lq_lsu_req_d
  wire :mm_lq_lsu_req_q
  wire :mm_lq_lsu_ttype_d, width: 2
  wire :mm_lq_lsu_ttype_q, width: 2
  wire :mm_lq_lsu_wimge_d, width: 5
  wire :mm_lq_lsu_wimge_q, width: 5
  wire :mm_lq_lsu_u_d, width: 4
  wire :mm_lq_lsu_u_q, width: 4
  wire :mm_lq_lsu_addr_d, width: 42
  wire :mm_lq_lsu_addr_q, width: 42
  wire :mm_lq_lsu_lpid_d, width: 8
  wire :mm_lq_lsu_lpid_q, width: 8
  wire :mm_lq_lsu_gs_d
  wire :mm_lq_lsu_gs_q
  wire :mm_lq_lsu_ind_d
  wire :mm_lq_lsu_ind_q
  wire :mm_lq_lsu_lbit_d
  wire :mm_lq_lsu_lbit_q
  wire :tiup
  wire :tidn
  wire :siv, width: 488
  wire :sov, width: 488
  wire :iu_lq_request_reg_scin
  wire :iu_lq_request_reg_scout
  wire :iu_lq_cTag_reg_scin, width: 2
  wire :iu_lq_cTag_reg_scout, width: 2
  wire :iu_lq_ra_reg_scin, width: 38
  wire :iu_lq_ra_reg_scout, width: 38
  wire :iu_lq_wimge_reg_scin, width: 5
  wire :iu_lq_wimge_reg_scout, width: 5
  wire :iu_lq_userdef_reg_scin, width: 4
  wire :iu_lq_userdef_reg_scout, width: 4
  wire :mm_lq_lsu_req_reg_scin
  wire :mm_lq_lsu_req_reg_scout
  wire :mm_lq_lsu_ttype_reg_scin, width: 2
  wire :mm_lq_lsu_ttype_reg_scout, width: 2
  wire :mm_lq_lsu_addr_reg_scin, width: 42
  wire :mm_lq_lsu_addr_reg_scout, width: 42
  wire :mm_lq_lsu_wimge_reg_scin, width: 5
  wire :mm_lq_lsu_wimge_reg_scout, width: 5
  wire :mm_lq_lsu_u_reg_scin, width: 4
  wire :mm_lq_lsu_u_reg_scout, width: 4
  wire :mm_lq_lsu_lpid_reg_scin, width: 8
  wire :mm_lq_lsu_lpid_reg_scout, width: 8
  wire :mm_lq_lsu_gs_reg_scin
  wire :mm_lq_lsu_gs_reg_scout
  wire :mm_lq_lsu_ind_reg_scin
  wire :mm_lq_lsu_ind_reg_scout
  wire :mm_lq_lsu_lbit_reg_scin
  wire :mm_lq_lsu_lbit_reg_scout
  wire :iuq_entry_val_reg_scin, width: 4
  wire :iuq_entry_val_reg_scout, width: 4
  wire :iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_act
  wire :iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_scin, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_din, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_scout, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_dout, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_act
  wire :iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_scin, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_din, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_scout, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_dout, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_act
  wire :iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_scin, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_din, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_scout, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_dout, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_act
  wire :iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_scin, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_din, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_scout, width: 38
  wire :iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_dout, width: 38
  wire :iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_act
  wire :iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_scin, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_din, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_scout, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_dout, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_act
  wire :iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_scin, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_din, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_scout, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_dout, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_act
  wire :iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_scin, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_din, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_scout, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_dout, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_act
  wire :iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_scin, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_din, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_scout, width: 2
  wire :iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_dout, width: 2
  wire :iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_act
  wire :iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_scin, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_din, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_scout, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_dout, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_act
  wire :iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_scin, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_din, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_scout, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_dout, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_act
  wire :iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_scin, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_din, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_scout, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_dout, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_act
  wire :iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_scin, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_din, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_scout, width: 5
  wire :iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_dout, width: 5
  wire :iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_act
  wire :iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_scin, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_din, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_scout, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_dout, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_act
  wire :iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_scin, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_din, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_scout, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_dout, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_act
  wire :iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_scin, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_din, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_scout, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_dout, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_act
  wire :iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_scin, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_din, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_scout, width: 4
  wire :iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_dout, width: 4
  wire :iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_act
  wire :iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_scin, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_din, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_scout, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_dout, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_act
  wire :iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_scin, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_din, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_scout, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_dout, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_act
  wire :iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_scin, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_din, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_scout, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_dout, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_act
  wire :iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_scin, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_din, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_scout, width: 2
  wire :iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_dout, width: 2
  wire :iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_act
  wire :iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_scin, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_din, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_scout, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_dout, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_act
  wire :iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_scin, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_din, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_scout, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_dout, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_act
  wire :iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_scin, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_din, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_scout, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_dout, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_act
  wire :iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_scin, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_din, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_scout, width: 3
  wire :iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_dout, width: 3
  wire :iuq_seq_reg_scin, width: 3
  wire :iuq_seq_reg_scout, width: 3
  wire :iuq_seq_rd_reg_scin, width: 3
  wire :iuq_seq_rd_reg_scout, width: 3
  wire :mmq_entry_val_reg_scin, width: 2
  wire :mmq_entry_val_reg_scout, width: 2
  wire :mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_act
  wire :mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_scin, width: 42
  wire :mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_din, width: 42
  wire :mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_scout, width: 42
  wire :mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_dout, width: 42
  wire :mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_act
  wire :mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_scin, width: 42
  wire :mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_din, width: 42
  wire :mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_scout, width: 42
  wire :mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_dout, width: 42
  wire :mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_act
  wire :mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_scin, width: 2
  wire :mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_din, width: 2
  wire :mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_scout, width: 2
  wire :mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_dout, width: 2
  wire :mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_act
  wire :mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_scin, width: 2
  wire :mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_din, width: 2
  wire :mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_scout, width: 2
  wire :mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_dout, width: 2
  wire :mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_act
  wire :mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_scin, width: 5
  wire :mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_din, width: 5
  wire :mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_scout, width: 5
  wire :mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_dout, width: 5
  wire :mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_act
  wire :mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_scin, width: 5
  wire :mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_din, width: 5
  wire :mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_scout, width: 5
  wire :mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_dout, width: 5
  wire :mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_act
  wire :mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_scin, width: 4
  wire :mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_din, width: 4
  wire :mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_scout, width: 4
  wire :mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_dout, width: 4
  wire :mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_act
  wire :mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_scin, width: 4
  wire :mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_din, width: 4
  wire :mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_scout, width: 4
  wire :mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_dout, width: 4
  wire :mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_act
  wire :mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_scin, width: 2
  wire :mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_din, width: 2
  wire :mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_scout, width: 2
  wire :mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_dout, width: 2
  wire :mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_act
  wire :mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_scin, width: 2
  wire :mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_din, width: 2
  wire :mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_scout, width: 2
  wire :mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_dout, width: 2
  wire :mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_act
  wire :mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_scin, width: 3
  wire :mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_din, width: 3
  wire :mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_scout, width: 3
  wire :mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_dout, width: 3
  wire :mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_act
  wire :mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_scin, width: 3
  wire :mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_din, width: 3
  wire :mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_scout, width: 3
  wire :mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_dout, width: 3
  wire :mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_act
  wire :mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_scin, width: 8
  wire :mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_din, width: 8
  wire :mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_scout, width: 8
  wire :mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_dout, width: 8
  wire :mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_act
  wire :mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_scin, width: 8
  wire :mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_din, width: 8
  wire :mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_scout, width: 8
  wire :mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_dout, width: 8
  wire :mmq_entry_ind_reg_scin, width: 2
  wire :mmq_entry_ind_reg_scout, width: 2
  wire :mmq_entry_gs_reg_scin, width: 2
  wire :mmq_entry_gs_reg_scout, width: 2
  wire :mmq_entry_lbit_reg_scin, width: 2
  wire :mmq_entry_lbit_reg_scout, width: 2
  wire :mmq_ret_token_reg_scin
  wire :mmq_ret_token_reg_scout
  wire :mmq_seq_reg_scin, width: 3
  wire :mmq_seq_reg_scout, width: 3
  wire :mmq_seq_rd_reg_scin, width: 3
  wire :mmq_seq_rd_reg_scout, width: 3
  wire :iuq_entry_wrt_ptr_0_0
  wire :iuq_entry_wrt_ptr_1_1
  wire :iuq_entry_wrt_ptr_2_2
  wire :iuq_entry_wrt_ptr_3_3
  wire :entry_iuq_set_val_0_0
  wire :entry_iuq_set_val_1_1
  wire :entry_iuq_set_val_2_2
  wire :entry_iuq_set_val_3_3
  wire :entry_iuq_clr_val_0_0
  wire :entry_iuq_clr_val_1_1
  wire :entry_iuq_clr_val_2_2
  wire :entry_iuq_clr_val_3_3
  wire :iuq_entry_val_d_0_0
  wire :iuq_entry_val_d_1_1
  wire :iuq_entry_val_d_2_2
  wire :iuq_entry_val_d_3_3
  wire :iuq_entry_p_addr_d_37_0, width: 38
  wire :iuq_entry_p_addr_d_75_38, width: 38
  wire :iuq_entry_p_addr_d_113_76, width: 38
  wire :iuq_entry_p_addr_d_151_114, width: 38
  wire :iuq_entry_cTag_d_1_0, width: 2
  wire :iuq_entry_cTag_d_3_2, width: 2
  wire :iuq_entry_cTag_d_5_4, width: 2
  wire :iuq_entry_cTag_d_7_6, width: 2
  wire :iuq_entry_wimge_d_4_0, width: 5
  wire :iuq_entry_wimge_d_9_5, width: 5
  wire :iuq_entry_wimge_d_14_10, width: 5
  wire :iuq_entry_wimge_d_19_15, width: 5
  wire :iuq_entry_usr_def_d_3_0, width: 4
  wire :iuq_entry_usr_def_d_7_4, width: 4
  wire :iuq_entry_usr_def_d_11_8, width: 4
  wire :iuq_entry_usr_def_d_15_12, width: 4
  wire :iuq_entry_tid_d_1_0, width: 2
  wire :iuq_entry_tid_d_3_2, width: 2
  wire :iuq_entry_tid_d_5_4, width: 2
  wire :iuq_entry_tid_d_7_6, width: 2
  wire :iuq_entry_seq_d_2_0, width: 3
  wire :iuq_entry_seq_d_5_3, width: 3
  wire :iuq_entry_seq_d_8_6, width: 3
  wire :iuq_entry_seq_d_11_9, width: 3
  wire :iuq_entry_sel_0_0
  wire :iuq_entry_sel_1_1
  wire :iuq_entry_sel_2_2
  wire :iuq_entry_sel_3_3
  wire :mmq_entry_wrt_ptr_0_0
  wire :mmq_entry_wrt_ptr_1_1
  wire :entry_mmq_set_val_0_0
  wire :entry_mmq_set_val_1_1
  wire :entry_mmq_clr_val_0_0
  wire :entry_mmq_clr_val_1_1
  wire :mmq_entry_val_d_0_0
  wire :mmq_entry_val_d_1_1
  wire :mmq_entry_p_addr_d_41_0, width: 42
  wire :mmq_entry_p_addr_d_83_42, width: 42
  wire :mmq_entry_ttype_d_1_0, width: 2
  wire :mmq_entry_ttype_d_3_2, width: 2
  wire :mmq_entry_wimge_d_4_0, width: 5
  wire :mmq_entry_wimge_d_9_5, width: 5
  wire :mmq_entry_usr_def_d_3_0, width: 4
  wire :mmq_entry_usr_def_d_7_4, width: 4
  wire :mmq_entry_tid_d_1_0, width: 2
  wire :mmq_entry_tid_d_3_2, width: 2
  wire :mmq_entry_seq_d_2_0, width: 3
  wire :mmq_entry_seq_d_5_3, width: 3
  wire :mmq_entry_lpid_d_7_0, width: 8
  wire :mmq_entry_lpid_d_15_8, width: 8
  wire :mmq_entry_ind_d_0_0
  wire :mmq_entry_ind_d_1_1
  wire :mmq_entry_gs_d_0_0
  wire :mmq_entry_gs_d_1_1
  wire :mmq_entry_lbit_d_0_0
  wire :mmq_entry_lbit_d_1_1
  wire :mmq_entry_sel_0_0
  wire :mmq_entry_sel_1_1

  instance :iu_lq_request_reg, TriRlmregP29
  port :vdd => [:iu_lq_request_reg, :vd]
  port :gnd => [:iu_lq_request_reg, :gd]
  port :clk => [:iu_lq_request_reg, :clk]
  port :rst => [:iu_lq_request_reg, :rst]
  port :tiup => [:iu_lq_request_reg, :act]
  port :func_sl_force => [:iu_lq_request_reg, :force_t]
  port :func_sl_thold_0_b => [:iu_lq_request_reg, :thold_b]
  port :d_mode_dc => [:iu_lq_request_reg, :d_mode]
  port :sg_0 => [:iu_lq_request_reg, :sg]
  port :delay_lclkr_dc => [:iu_lq_request_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iu_lq_request_reg, :mpw1_b]
  port :mpw2_dc_b => [:iu_lq_request_reg, :mpw2_b]
  port :iu_lq_request_reg_scin => [:iu_lq_request_reg, :scin]
  port :iu_lq_request_d => [:iu_lq_request_reg, :din]
  port [:iu_lq_request_reg, :scout] => :iu_lq_request_reg_scout
  port [:iu_lq_request_reg, :dout] => :iu_lq_request_q

  instance :iu_lq_cTag_reg, TriRlmregP13
  port :vdd => [:iu_lq_cTag_reg, :vd]
  port :gnd => [:iu_lq_cTag_reg, :gd]
  port :clk => [:iu_lq_cTag_reg, :clk]
  port :rst => [:iu_lq_cTag_reg, :rst]
  port :iu_lq_int_act => [:iu_lq_cTag_reg, :act]
  port :func_sl_force => [:iu_lq_cTag_reg, :force_t]
  port :func_sl_thold_0_b => [:iu_lq_cTag_reg, :thold_b]
  port :d_mode_dc => [:iu_lq_cTag_reg, :d_mode]
  port :sg_0 => [:iu_lq_cTag_reg, :sg]
  port :delay_lclkr_dc => [:iu_lq_cTag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iu_lq_cTag_reg, :mpw1_b]
  port :mpw2_dc_b => [:iu_lq_cTag_reg, :mpw2_b]
  port :iu_lq_cTag_reg_scin => [:iu_lq_cTag_reg, :scin]
  port :iu_lq_cTag_d => [:iu_lq_cTag_reg, :din]
  port [:iu_lq_cTag_reg, :scout] => :iu_lq_cTag_reg_scout
  port [:iu_lq_cTag_reg, :dout] => :iu_lq_cTag_q

  instance :iu_lq_ra_reg, TriRlmregP46
  port :vdd => [:iu_lq_ra_reg, :vd]
  port :gnd => [:iu_lq_ra_reg, :gd]
  port :clk => [:iu_lq_ra_reg, :clk]
  port :rst => [:iu_lq_ra_reg, :rst]
  port :iu_lq_int_act => [:iu_lq_ra_reg, :act]
  port :func_sl_force => [:iu_lq_ra_reg, :force_t]
  port :func_sl_thold_0_b => [:iu_lq_ra_reg, :thold_b]
  port :d_mode_dc => [:iu_lq_ra_reg, :d_mode]
  port :sg_0 => [:iu_lq_ra_reg, :sg]
  port :delay_lclkr_dc => [:iu_lq_ra_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iu_lq_ra_reg, :mpw1_b]
  port :mpw2_dc_b => [:iu_lq_ra_reg, :mpw2_b]
  port :iu_lq_ra_reg_scin => [:iu_lq_ra_reg, :scin]
  port :iu_lq_ra_d => [:iu_lq_ra_reg, :din]
  port [:iu_lq_ra_reg, :scout] => :iu_lq_ra_reg_scout
  port [:iu_lq_ra_reg, :dout] => :iu_lq_ra_q

  instance :iu_lq_wimge_reg, TriRlmregP19
  port :vdd => [:iu_lq_wimge_reg, :vd]
  port :gnd => [:iu_lq_wimge_reg, :gd]
  port :clk => [:iu_lq_wimge_reg, :clk]
  port :rst => [:iu_lq_wimge_reg, :rst]
  port :iu_lq_int_act => [:iu_lq_wimge_reg, :act]
  port :func_sl_force => [:iu_lq_wimge_reg, :force_t]
  port :func_sl_thold_0_b => [:iu_lq_wimge_reg, :thold_b]
  port :d_mode_dc => [:iu_lq_wimge_reg, :d_mode]
  port :sg_0 => [:iu_lq_wimge_reg, :sg]
  port :delay_lclkr_dc => [:iu_lq_wimge_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iu_lq_wimge_reg, :mpw1_b]
  port :mpw2_dc_b => [:iu_lq_wimge_reg, :mpw2_b]
  port :iu_lq_wimge_reg_scin => [:iu_lq_wimge_reg, :scin]
  port :iu_lq_wimge_d => [:iu_lq_wimge_reg, :din]
  port [:iu_lq_wimge_reg, :scout] => :iu_lq_wimge_reg_scout
  port [:iu_lq_wimge_reg, :dout] => :iu_lq_wimge_q

  instance :iu_lq_userdef_reg, TriRlmregP14
  port :vdd => [:iu_lq_userdef_reg, :vd]
  port :gnd => [:iu_lq_userdef_reg, :gd]
  port :clk => [:iu_lq_userdef_reg, :clk]
  port :rst => [:iu_lq_userdef_reg, :rst]
  port :iu_lq_int_act => [:iu_lq_userdef_reg, :act]
  port :func_sl_force => [:iu_lq_userdef_reg, :force_t]
  port :func_sl_thold_0_b => [:iu_lq_userdef_reg, :thold_b]
  port :d_mode_dc => [:iu_lq_userdef_reg, :d_mode]
  port :sg_0 => [:iu_lq_userdef_reg, :sg]
  port :delay_lclkr_dc => [:iu_lq_userdef_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iu_lq_userdef_reg, :mpw1_b]
  port :mpw2_dc_b => [:iu_lq_userdef_reg, :mpw2_b]
  port :iu_lq_userdef_reg_scin => [:iu_lq_userdef_reg, :scin]
  port :iu_lq_userdef_d => [:iu_lq_userdef_reg, :din]
  port [:iu_lq_userdef_reg, :scout] => :iu_lq_userdef_reg_scout
  port [:iu_lq_userdef_reg, :dout] => :iu_lq_userdef_q

  instance :mm_lq_lsu_req_reg, TriRlmregP29
  port :vdd => [:mm_lq_lsu_req_reg, :vd]
  port :gnd => [:mm_lq_lsu_req_reg, :gd]
  port :clk => [:mm_lq_lsu_req_reg, :clk]
  port :rst => [:mm_lq_lsu_req_reg, :rst]
  port :tiup => [:mm_lq_lsu_req_reg, :act]
  port :func_slp_sl_force => [:mm_lq_lsu_req_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mm_lq_lsu_req_reg, :thold_b]
  port :d_mode_dc => [:mm_lq_lsu_req_reg, :d_mode]
  port :sg_0 => [:mm_lq_lsu_req_reg, :sg]
  port :delay_lclkr_dc => [:mm_lq_lsu_req_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mm_lq_lsu_req_reg, :mpw1_b]
  port :mpw2_dc_b => [:mm_lq_lsu_req_reg, :mpw2_b]
  port :mm_lq_lsu_req_reg_scin => [:mm_lq_lsu_req_reg, :scin]
  port :mm_lq_lsu_req_d => [:mm_lq_lsu_req_reg, :din]
  port [:mm_lq_lsu_req_reg, :scout] => :mm_lq_lsu_req_reg_scout
  port [:mm_lq_lsu_req_reg, :dout] => :mm_lq_lsu_req_q

  instance :mm_lq_lsu_ttype_reg, TriRlmregP13
  port :vdd => [:mm_lq_lsu_ttype_reg, :vd]
  port :gnd => [:mm_lq_lsu_ttype_reg, :gd]
  port :clk => [:mm_lq_lsu_ttype_reg, :clk]
  port :rst => [:mm_lq_lsu_ttype_reg, :rst]
  port :mm_lq_int_act => [:mm_lq_lsu_ttype_reg, :act]
  port :func_slp_sl_force => [:mm_lq_lsu_ttype_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mm_lq_lsu_ttype_reg, :thold_b]
  port :d_mode_dc => [:mm_lq_lsu_ttype_reg, :d_mode]
  port :sg_0 => [:mm_lq_lsu_ttype_reg, :sg]
  port :delay_lclkr_dc => [:mm_lq_lsu_ttype_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mm_lq_lsu_ttype_reg, :mpw1_b]
  port :mpw2_dc_b => [:mm_lq_lsu_ttype_reg, :mpw2_b]
  port :mm_lq_lsu_ttype_reg_scin => [:mm_lq_lsu_ttype_reg, :scin]
  port :mm_lq_lsu_ttype_d => [:mm_lq_lsu_ttype_reg, :din]
  port [:mm_lq_lsu_ttype_reg, :scout] => :mm_lq_lsu_ttype_reg_scout
  port [:mm_lq_lsu_ttype_reg, :dout] => :mm_lq_lsu_ttype_q

  instance :mm_lq_lsu_addr_reg, TriRlmregP50
  port :vdd => [:mm_lq_lsu_addr_reg, :vd]
  port :gnd => [:mm_lq_lsu_addr_reg, :gd]
  port :clk => [:mm_lq_lsu_addr_reg, :clk]
  port :rst => [:mm_lq_lsu_addr_reg, :rst]
  port :mm_lq_int_act => [:mm_lq_lsu_addr_reg, :act]
  port :func_slp_sl_force => [:mm_lq_lsu_addr_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mm_lq_lsu_addr_reg, :thold_b]
  port :d_mode_dc => [:mm_lq_lsu_addr_reg, :d_mode]
  port :sg_0 => [:mm_lq_lsu_addr_reg, :sg]
  port :delay_lclkr_dc => [:mm_lq_lsu_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mm_lq_lsu_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:mm_lq_lsu_addr_reg, :mpw2_b]
  port :mm_lq_lsu_addr_reg_scin => [:mm_lq_lsu_addr_reg, :scin]
  port :mm_lq_lsu_addr_d => [:mm_lq_lsu_addr_reg, :din]
  port [:mm_lq_lsu_addr_reg, :scout] => :mm_lq_lsu_addr_reg_scout
  port [:mm_lq_lsu_addr_reg, :dout] => :mm_lq_lsu_addr_q

  instance :mm_lq_lsu_wimge_reg, TriRlmregP19
  port :vdd => [:mm_lq_lsu_wimge_reg, :vd]
  port :gnd => [:mm_lq_lsu_wimge_reg, :gd]
  port :clk => [:mm_lq_lsu_wimge_reg, :clk]
  port :rst => [:mm_lq_lsu_wimge_reg, :rst]
  port :mm_lq_int_act => [:mm_lq_lsu_wimge_reg, :act]
  port :func_slp_sl_force => [:mm_lq_lsu_wimge_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mm_lq_lsu_wimge_reg, :thold_b]
  port :d_mode_dc => [:mm_lq_lsu_wimge_reg, :d_mode]
  port :sg_0 => [:mm_lq_lsu_wimge_reg, :sg]
  port :delay_lclkr_dc => [:mm_lq_lsu_wimge_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mm_lq_lsu_wimge_reg, :mpw1_b]
  port :mpw2_dc_b => [:mm_lq_lsu_wimge_reg, :mpw2_b]
  port :mm_lq_lsu_wimge_reg_scin => [:mm_lq_lsu_wimge_reg, :scin]
  port :mm_lq_lsu_wimge_d => [:mm_lq_lsu_wimge_reg, :din]
  port [:mm_lq_lsu_wimge_reg, :scout] => :mm_lq_lsu_wimge_reg_scout
  port [:mm_lq_lsu_wimge_reg, :dout] => :mm_lq_lsu_wimge_q

  instance :mm_lq_lsu_u_reg, TriRlmregP14
  port :vdd => [:mm_lq_lsu_u_reg, :vd]
  port :gnd => [:mm_lq_lsu_u_reg, :gd]
  port :clk => [:mm_lq_lsu_u_reg, :clk]
  port :rst => [:mm_lq_lsu_u_reg, :rst]
  port :mm_lq_int_act => [:mm_lq_lsu_u_reg, :act]
  port :func_slp_sl_force => [:mm_lq_lsu_u_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mm_lq_lsu_u_reg, :thold_b]
  port :d_mode_dc => [:mm_lq_lsu_u_reg, :d_mode]
  port :sg_0 => [:mm_lq_lsu_u_reg, :sg]
  port :delay_lclkr_dc => [:mm_lq_lsu_u_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mm_lq_lsu_u_reg, :mpw1_b]
  port :mpw2_dc_b => [:mm_lq_lsu_u_reg, :mpw2_b]
  port :mm_lq_lsu_u_reg_scin => [:mm_lq_lsu_u_reg, :scin]
  port :mm_lq_lsu_u_d => [:mm_lq_lsu_u_reg, :din]
  port [:mm_lq_lsu_u_reg, :scout] => :mm_lq_lsu_u_reg_scout
  port [:mm_lq_lsu_u_reg, :dout] => :mm_lq_lsu_u_q

  instance :mm_lq_lsu_lpid_reg, TriRlmregP16
  port :vdd => [:mm_lq_lsu_lpid_reg, :vd]
  port :gnd => [:mm_lq_lsu_lpid_reg, :gd]
  port :clk => [:mm_lq_lsu_lpid_reg, :clk]
  port :rst => [:mm_lq_lsu_lpid_reg, :rst]
  port :mm_lq_int_act => [:mm_lq_lsu_lpid_reg, :act]
  port :func_slp_sl_force => [:mm_lq_lsu_lpid_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mm_lq_lsu_lpid_reg, :thold_b]
  port :d_mode_dc => [:mm_lq_lsu_lpid_reg, :d_mode]
  port :sg_0 => [:mm_lq_lsu_lpid_reg, :sg]
  port :delay_lclkr_dc => [:mm_lq_lsu_lpid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mm_lq_lsu_lpid_reg, :mpw1_b]
  port :mpw2_dc_b => [:mm_lq_lsu_lpid_reg, :mpw2_b]
  port :mm_lq_lsu_lpid_reg_scin => [:mm_lq_lsu_lpid_reg, :scin]
  port :mm_lq_lsu_lpid_d => [:mm_lq_lsu_lpid_reg, :din]
  port [:mm_lq_lsu_lpid_reg, :scout] => :mm_lq_lsu_lpid_reg_scout
  port [:mm_lq_lsu_lpid_reg, :dout] => :mm_lq_lsu_lpid_q

  instance :mm_lq_lsu_gs_reg, TriRlmlatchP
  port :vdd => [:mm_lq_lsu_gs_reg, :vd]
  port :gnd => [:mm_lq_lsu_gs_reg, :gd]
  port :clk => [:mm_lq_lsu_gs_reg, :clk]
  port :rst => [:mm_lq_lsu_gs_reg, :rst]
  port :mm_lq_int_act => [:mm_lq_lsu_gs_reg, :act]
  port :func_slp_sl_force => [:mm_lq_lsu_gs_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mm_lq_lsu_gs_reg, :thold_b]
  port :d_mode_dc => [:mm_lq_lsu_gs_reg, :d_mode]
  port :sg_0 => [:mm_lq_lsu_gs_reg, :sg]
  port :delay_lclkr_dc => [:mm_lq_lsu_gs_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mm_lq_lsu_gs_reg, :mpw1_b]
  port :mpw2_dc_b => [:mm_lq_lsu_gs_reg, :mpw2_b]
  port :mm_lq_lsu_gs_reg_scin => [:mm_lq_lsu_gs_reg, :scin]
  port :mm_lq_lsu_gs_d => [:mm_lq_lsu_gs_reg, :din]
  port [:mm_lq_lsu_gs_reg, :scout] => :mm_lq_lsu_gs_reg_scout
  port [:mm_lq_lsu_gs_reg, :dout] => :mm_lq_lsu_gs_q

  instance :mm_lq_lsu_ind_reg, TriRlmlatchP
  port :vdd => [:mm_lq_lsu_ind_reg, :vd]
  port :gnd => [:mm_lq_lsu_ind_reg, :gd]
  port :clk => [:mm_lq_lsu_ind_reg, :clk]
  port :rst => [:mm_lq_lsu_ind_reg, :rst]
  port :mm_lq_int_act => [:mm_lq_lsu_ind_reg, :act]
  port :func_slp_sl_force => [:mm_lq_lsu_ind_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mm_lq_lsu_ind_reg, :thold_b]
  port :d_mode_dc => [:mm_lq_lsu_ind_reg, :d_mode]
  port :sg_0 => [:mm_lq_lsu_ind_reg, :sg]
  port :delay_lclkr_dc => [:mm_lq_lsu_ind_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mm_lq_lsu_ind_reg, :mpw1_b]
  port :mpw2_dc_b => [:mm_lq_lsu_ind_reg, :mpw2_b]
  port :mm_lq_lsu_ind_reg_scin => [:mm_lq_lsu_ind_reg, :scin]
  port :mm_lq_lsu_ind_d => [:mm_lq_lsu_ind_reg, :din]
  port [:mm_lq_lsu_ind_reg, :scout] => :mm_lq_lsu_ind_reg_scout
  port [:mm_lq_lsu_ind_reg, :dout] => :mm_lq_lsu_ind_q

  instance :mm_lq_lsu_lbit_reg, TriRlmlatchP
  port :vdd => [:mm_lq_lsu_lbit_reg, :vd]
  port :gnd => [:mm_lq_lsu_lbit_reg, :gd]
  port :clk => [:mm_lq_lsu_lbit_reg, :clk]
  port :rst => [:mm_lq_lsu_lbit_reg, :rst]
  port :mm_lq_int_act => [:mm_lq_lsu_lbit_reg, :act]
  port :func_slp_sl_force => [:mm_lq_lsu_lbit_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mm_lq_lsu_lbit_reg, :thold_b]
  port :d_mode_dc => [:mm_lq_lsu_lbit_reg, :d_mode]
  port :sg_0 => [:mm_lq_lsu_lbit_reg, :sg]
  port :delay_lclkr_dc => [:mm_lq_lsu_lbit_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mm_lq_lsu_lbit_reg, :mpw1_b]
  port :mpw2_dc_b => [:mm_lq_lsu_lbit_reg, :mpw2_b]
  port :mm_lq_lsu_lbit_reg_scin => [:mm_lq_lsu_lbit_reg, :scin]
  port :mm_lq_lsu_lbit_d => [:mm_lq_lsu_lbit_reg, :din]
  port [:mm_lq_lsu_lbit_reg, :scout] => :mm_lq_lsu_lbit_reg_scout
  port [:mm_lq_lsu_lbit_reg, :dout] => :mm_lq_lsu_lbit_q

  instance :iuq_entry_val_reg, TriRlmregP14
  port :vdd => [:iuq_entry_val_reg, :vd]
  port :gnd => [:iuq_entry_val_reg, :gd]
  port :clk => [:iuq_entry_val_reg, :clk]
  port :rst => [:iuq_entry_val_reg, :rst]
  port :tiup => [:iuq_entry_val_reg, :act]
  port :func_sl_force => [:iuq_entry_val_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_val_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_val_reg, :d_mode]
  port :sg_0 => [:iuq_entry_val_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_val_reg, :mpw2_b]
  port :iuq_entry_val_reg_scin => [:iuq_entry_val_reg, :scin]
  port :iuq_entry_val_d => [:iuq_entry_val_reg, :din]
  port [:iuq_entry_val_reg, :scout] => :iuq_entry_val_reg_scout
  port [:iuq_entry_val_reg, :dout] => :iuq_entry_val_q

  instance :iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, TriRlmregP46
  port :vdd => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :vd]
  port :gnd => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :gd]
  port :clk => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :clk]
  port :rst => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :rst]
  port :iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_act => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :act]
  port :func_sl_force => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :d_mode]
  port :sg_0 => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :mpw2_b]
  port :iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_scin => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :scin]
  port :iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_din => [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :din]
  port [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :scout] => :iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_scout
  port [:iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg, :dout] => :iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_dout

  instance :iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, TriRlmregP46
  port :vdd => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :vd]
  port :gnd => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :gd]
  port :clk => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :clk]
  port :rst => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :rst]
  port :iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_act => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :act]
  port :func_sl_force => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :d_mode]
  port :sg_0 => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :mpw2_b]
  port :iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_scin => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :scin]
  port :iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_din => [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :din]
  port [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :scout] => :iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_scout
  port [:iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg, :dout] => :iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_dout

  instance :iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, TriRlmregP46
  port :vdd => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :vd]
  port :gnd => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :gd]
  port :clk => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :clk]
  port :rst => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :rst]
  port :iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_act => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :act]
  port :func_sl_force => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :d_mode]
  port :sg_0 => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :mpw2_b]
  port :iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_scin => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :scin]
  port :iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_din => [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :din]
  port [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :scout] => :iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_scout
  port [:iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg, :dout] => :iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_dout

  instance :iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, TriRlmregP46
  port :vdd => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :vd]
  port :gnd => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :gd]
  port :clk => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :clk]
  port :rst => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :rst]
  port :iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_act => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :act]
  port :func_sl_force => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :d_mode]
  port :sg_0 => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :mpw2_b]
  port :iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_scin => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :scin]
  port :iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_din => [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :din]
  port [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :scout] => :iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_scout
  port [:iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg, :dout] => :iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_dout

  instance :iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, TriRlmregP13
  port :vdd => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :vd]
  port :gnd => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :gd]
  port :clk => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :clk]
  port :rst => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :rst]
  port :iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_act => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :act]
  port :func_sl_force => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :d_mode]
  port :sg_0 => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :mpw2_b]
  port :iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_scin => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :scin]
  port :iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_din => [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :din]
  port [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :scout] => :iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_scout
  port [:iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg, :dout] => :iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_dout

  instance :iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, TriRlmregP13
  port :vdd => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :vd]
  port :gnd => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :gd]
  port :clk => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :clk]
  port :rst => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :rst]
  port :iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_act => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :act]
  port :func_sl_force => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :d_mode]
  port :sg_0 => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :mpw2_b]
  port :iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_scin => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :scin]
  port :iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_din => [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :din]
  port [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :scout] => :iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_scout
  port [:iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg, :dout] => :iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_dout

  instance :iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, TriRlmregP13
  port :vdd => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :vd]
  port :gnd => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :gd]
  port :clk => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :clk]
  port :rst => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :rst]
  port :iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_act => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :act]
  port :func_sl_force => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :d_mode]
  port :sg_0 => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :mpw2_b]
  port :iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_scin => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :scin]
  port :iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_din => [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :din]
  port [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :scout] => :iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_scout
  port [:iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg, :dout] => :iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_dout

  instance :iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, TriRlmregP13
  port :vdd => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :vd]
  port :gnd => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :gd]
  port :clk => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :clk]
  port :rst => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :rst]
  port :iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_act => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :act]
  port :func_sl_force => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :d_mode]
  port :sg_0 => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :mpw2_b]
  port :iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_scin => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :scin]
  port :iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_din => [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :din]
  port [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :scout] => :iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_scout
  port [:iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg, :dout] => :iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_dout

  instance :iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, TriRlmregP19
  port :vdd => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :vd]
  port :gnd => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :gd]
  port :clk => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :clk]
  port :rst => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :rst]
  port :iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_act => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :act]
  port :func_sl_force => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :d_mode]
  port :sg_0 => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :mpw2_b]
  port :iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_scin => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :scin]
  port :iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_din => [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :din]
  port [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :scout] => :iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_scout
  port [:iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg, :dout] => :iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_dout

  instance :iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, TriRlmregP19
  port :vdd => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :vd]
  port :gnd => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :gd]
  port :clk => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :clk]
  port :rst => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :rst]
  port :iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_act => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :act]
  port :func_sl_force => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :d_mode]
  port :sg_0 => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :mpw2_b]
  port :iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_scin => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :scin]
  port :iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_din => [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :din]
  port [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :scout] => :iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_scout
  port [:iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg, :dout] => :iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_dout

  instance :iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, TriRlmregP19
  port :vdd => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :vd]
  port :gnd => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :gd]
  port :clk => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :clk]
  port :rst => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :rst]
  port :iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_act => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :act]
  port :func_sl_force => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :d_mode]
  port :sg_0 => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :mpw2_b]
  port :iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_scin => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :scin]
  port :iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_din => [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :din]
  port [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :scout] => :iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_scout
  port [:iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg, :dout] => :iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_dout

  instance :iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, TriRlmregP19
  port :vdd => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :vd]
  port :gnd => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :gd]
  port :clk => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :clk]
  port :rst => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :rst]
  port :iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_act => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :act]
  port :func_sl_force => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :d_mode]
  port :sg_0 => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :mpw2_b]
  port :iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_scin => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :scin]
  port :iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_din => [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :din]
  port [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :scout] => :iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_scout
  port [:iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg, :dout] => :iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_dout

  instance :iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, TriRlmregP14
  port :vdd => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :vd]
  port :gnd => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :gd]
  port :clk => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :clk]
  port :rst => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :rst]
  port :iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_act => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :act]
  port :func_sl_force => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :d_mode]
  port :sg_0 => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :mpw2_b]
  port :iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_scin => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :scin]
  port :iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_din => [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :din]
  port [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :scout] => :iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_scout
  port [:iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg, :dout] => :iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_dout

  instance :iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, TriRlmregP14
  port :vdd => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :vd]
  port :gnd => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :gd]
  port :clk => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :clk]
  port :rst => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :rst]
  port :iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_act => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :act]
  port :func_sl_force => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :d_mode]
  port :sg_0 => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :mpw2_b]
  port :iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_scin => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :scin]
  port :iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_din => [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :din]
  port [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :scout] => :iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_scout
  port [:iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg, :dout] => :iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_dout

  instance :iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, TriRlmregP14
  port :vdd => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :vd]
  port :gnd => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :gd]
  port :clk => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :clk]
  port :rst => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :rst]
  port :iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_act => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :act]
  port :func_sl_force => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :d_mode]
  port :sg_0 => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :mpw2_b]
  port :iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_scin => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :scin]
  port :iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_din => [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :din]
  port [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :scout] => :iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_scout
  port [:iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg, :dout] => :iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_dout

  instance :iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, TriRlmregP14
  port :vdd => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :vd]
  port :gnd => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :gd]
  port :clk => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :clk]
  port :rst => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :rst]
  port :iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_act => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :act]
  port :func_sl_force => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :d_mode]
  port :sg_0 => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :mpw2_b]
  port :iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_scin => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :scin]
  port :iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_din => [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :din]
  port [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :scout] => :iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_scout
  port [:iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg, :dout] => :iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_dout

  instance :iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, TriRlmregP13
  port :vdd => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :vd]
  port :gnd => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :gd]
  port :clk => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :clk]
  port :rst => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :rst]
  port :iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_act => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :act]
  port :func_sl_force => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :d_mode]
  port :sg_0 => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :mpw2_b]
  port :iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_scin => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :scin]
  port :iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_din => [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :din]
  port [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :scout] => :iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_scout
  port [:iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg, :dout] => :iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_dout

  instance :iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, TriRlmregP13
  port :vdd => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :vd]
  port :gnd => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :gd]
  port :clk => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :clk]
  port :rst => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :rst]
  port :iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_act => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :act]
  port :func_sl_force => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :d_mode]
  port :sg_0 => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :mpw2_b]
  port :iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_scin => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :scin]
  port :iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_din => [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :din]
  port [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :scout] => :iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_scout
  port [:iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg, :dout] => :iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_dout

  instance :iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, TriRlmregP13
  port :vdd => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :vd]
  port :gnd => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :gd]
  port :clk => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :clk]
  port :rst => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :rst]
  port :iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_act => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :act]
  port :func_sl_force => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :d_mode]
  port :sg_0 => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :mpw2_b]
  port :iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_scin => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :scin]
  port :iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_din => [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :din]
  port [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :scout] => :iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_scout
  port [:iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg, :dout] => :iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_dout

  instance :iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, TriRlmregP13
  port :vdd => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :vd]
  port :gnd => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :gd]
  port :clk => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :clk]
  port :rst => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :rst]
  port :iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_act => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :act]
  port :func_sl_force => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :d_mode]
  port :sg_0 => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :mpw2_b]
  port :iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_scin => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :scin]
  port :iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_din => [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :din]
  port [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :scout] => :iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_scout
  port [:iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg, :dout] => :iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_dout

  instance :iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, TriRlmregP22
  port :vdd => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :vd]
  port :gnd => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :gd]
  port :clk => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :clk]
  port :rst => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :rst]
  port :iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_act => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :act]
  port :func_sl_force => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :d_mode]
  port :sg_0 => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :mpw2_b]
  port :iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_scin => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :scin]
  port :iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_din => [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :din]
  port [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :scout] => :iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_scout
  port [:iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg, :dout] => :iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_dout

  instance :iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, TriRlmregP22
  port :vdd => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :vd]
  port :gnd => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :gd]
  port :clk => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :clk]
  port :rst => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :rst]
  port :iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_act => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :act]
  port :func_sl_force => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :d_mode]
  port :sg_0 => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :mpw2_b]
  port :iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_scin => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :scin]
  port :iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_din => [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :din]
  port [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :scout] => :iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_scout
  port [:iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg, :dout] => :iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_dout

  instance :iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, TriRlmregP22
  port :vdd => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :vd]
  port :gnd => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :gd]
  port :clk => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :clk]
  port :rst => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :rst]
  port :iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_act => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :act]
  port :func_sl_force => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :d_mode]
  port :sg_0 => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :mpw2_b]
  port :iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_scin => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :scin]
  port :iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_din => [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :din]
  port [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :scout] => :iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_scout
  port [:iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg, :dout] => :iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_dout

  instance :iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, TriRlmregP22
  port :vdd => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :vd]
  port :gnd => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :gd]
  port :clk => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :clk]
  port :rst => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :rst]
  port :iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_act => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :act]
  port :func_sl_force => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :thold_b]
  port :d_mode_dc => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :d_mode]
  port :sg_0 => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :sg]
  port :delay_lclkr_dc => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :mpw2_b]
  port :iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_scin => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :scin]
  port :iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_din => [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :din]
  port [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :scout] => :iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_scout
  port [:iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg, :dout] => :iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_dout

  instance :iuq_seq_reg, TriRlmregP22
  port :vdd => [:iuq_seq_reg, :vd]
  port :gnd => [:iuq_seq_reg, :gd]
  port :clk => [:iuq_seq_reg, :clk]
  port :rst => [:iuq_seq_reg, :rst]
  port :tiup => [:iuq_seq_reg, :act]
  port :func_sl_force => [:iuq_seq_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_seq_reg, :thold_b]
  port :d_mode_dc => [:iuq_seq_reg, :d_mode]
  port :sg_0 => [:iuq_seq_reg, :sg]
  port :delay_lclkr_dc => [:iuq_seq_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_seq_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_seq_reg, :mpw2_b]
  port :iuq_seq_reg_scin => [:iuq_seq_reg, :scin]
  port :iuq_seq_d => [:iuq_seq_reg, :din]
  port [:iuq_seq_reg, :scout] => :iuq_seq_reg_scout
  port [:iuq_seq_reg, :dout] => :iuq_seq_q

  instance :iuq_seq_rd_reg, TriRlmregP22
  port :vdd => [:iuq_seq_rd_reg, :vd]
  port :gnd => [:iuq_seq_rd_reg, :gd]
  port :clk => [:iuq_seq_rd_reg, :clk]
  port :rst => [:iuq_seq_rd_reg, :rst]
  port :tiup => [:iuq_seq_rd_reg, :act]
  port :func_sl_force => [:iuq_seq_rd_reg, :force_t]
  port :func_sl_thold_0_b => [:iuq_seq_rd_reg, :thold_b]
  port :d_mode_dc => [:iuq_seq_rd_reg, :d_mode]
  port :sg_0 => [:iuq_seq_rd_reg, :sg]
  port :delay_lclkr_dc => [:iuq_seq_rd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iuq_seq_rd_reg, :mpw1_b]
  port :mpw2_dc_b => [:iuq_seq_rd_reg, :mpw2_b]
  port :iuq_seq_rd_reg_scin => [:iuq_seq_rd_reg, :scin]
  port :iuq_seq_rd_d => [:iuq_seq_rd_reg, :din]
  port [:iuq_seq_rd_reg, :scout] => :iuq_seq_rd_reg_scout
  port [:iuq_seq_rd_reg, :dout] => :iuq_seq_rd_q

  instance :mmq_entry_val_reg, TriRlmregP13
  port :vdd => [:mmq_entry_val_reg, :vd]
  port :gnd => [:mmq_entry_val_reg, :gd]
  port :clk => [:mmq_entry_val_reg, :clk]
  port :rst => [:mmq_entry_val_reg, :rst]
  port :tiup => [:mmq_entry_val_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_val_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_val_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_val_reg, :d_mode]
  port :sg_0 => [:mmq_entry_val_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_val_reg, :mpw2_b]
  port :mmq_entry_val_reg_scin => [:mmq_entry_val_reg, :scin]
  port :mmq_entry_val_d => [:mmq_entry_val_reg, :din]
  port [:mmq_entry_val_reg, :scout] => :mmq_entry_val_reg_scout
  port [:mmq_entry_val_reg, :dout] => :mmq_entry_val_q

  instance :mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, TriRlmregP50
  port :vdd => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :vd]
  port :gnd => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :gd]
  port :clk => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :clk]
  port :rst => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :rst]
  port :mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_act => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :d_mode]
  port :sg_0 => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :mpw2_b]
  port :mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_scin => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :scin]
  port :mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_din => [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :din]
  port [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :scout] => :mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_scout
  port [:mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg, :dout] => :mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_dout

  instance :mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, TriRlmregP50
  port :vdd => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :vd]
  port :gnd => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :gd]
  port :clk => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :clk]
  port :rst => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :rst]
  port :mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_act => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :d_mode]
  port :sg_0 => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :mpw2_b]
  port :mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_scin => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :scin]
  port :mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_din => [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :din]
  port [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :scout] => :mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_scout
  port [:mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg, :dout] => :mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_dout

  instance :mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, TriRlmregP13
  port :vdd => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :vd]
  port :gnd => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :gd]
  port :clk => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :clk]
  port :rst => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :rst]
  port :mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_act => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :d_mode]
  port :sg_0 => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :mpw2_b]
  port :mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_scin => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :scin]
  port :mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_din => [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :din]
  port [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :scout] => :mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_scout
  port [:mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg, :dout] => :mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_dout

  instance :mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, TriRlmregP13
  port :vdd => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :vd]
  port :gnd => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :gd]
  port :clk => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :clk]
  port :rst => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :rst]
  port :mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_act => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :d_mode]
  port :sg_0 => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :mpw2_b]
  port :mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_scin => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :scin]
  port :mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_din => [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :din]
  port [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :scout] => :mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_scout
  port [:mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg, :dout] => :mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_dout

  instance :mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, TriRlmregP19
  port :vdd => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :vd]
  port :gnd => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :gd]
  port :clk => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :clk]
  port :rst => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :rst]
  port :mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_act => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :d_mode]
  port :sg_0 => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :mpw2_b]
  port :mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_scin => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :scin]
  port :mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_din => [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :din]
  port [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :scout] => :mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_scout
  port [:mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg, :dout] => :mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_dout

  instance :mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, TriRlmregP19
  port :vdd => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :vd]
  port :gnd => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :gd]
  port :clk => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :clk]
  port :rst => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :rst]
  port :mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_act => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :d_mode]
  port :sg_0 => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :mpw2_b]
  port :mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_scin => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :scin]
  port :mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_din => [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :din]
  port [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :scout] => :mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_scout
  port [:mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg, :dout] => :mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_dout

  instance :mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, TriRlmregP14
  port :vdd => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :vd]
  port :gnd => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :gd]
  port :clk => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :clk]
  port :rst => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :rst]
  port :mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_act => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :d_mode]
  port :sg_0 => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :mpw2_b]
  port :mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_scin => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :scin]
  port :mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_din => [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :din]
  port [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :scout] => :mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_scout
  port [:mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg, :dout] => :mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_dout

  instance :mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, TriRlmregP14
  port :vdd => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :vd]
  port :gnd => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :gd]
  port :clk => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :clk]
  port :rst => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :rst]
  port :mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_act => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :d_mode]
  port :sg_0 => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :mpw2_b]
  port :mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_scin => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :scin]
  port :mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_din => [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :din]
  port [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :scout] => :mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_scout
  port [:mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg, :dout] => :mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_dout

  instance :mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, TriRlmregP13
  port :vdd => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :vd]
  port :gnd => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :gd]
  port :clk => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :clk]
  port :rst => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :rst]
  port :mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_act => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :d_mode]
  port :sg_0 => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :mpw2_b]
  port :mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_scin => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :scin]
  port :mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_din => [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :din]
  port [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :scout] => :mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_scout
  port [:mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg, :dout] => :mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_dout

  instance :mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, TriRlmregP13
  port :vdd => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :vd]
  port :gnd => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :gd]
  port :clk => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :clk]
  port :rst => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :rst]
  port :mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_act => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :d_mode]
  port :sg_0 => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :mpw2_b]
  port :mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_scin => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :scin]
  port :mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_din => [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :din]
  port [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :scout] => :mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_scout
  port [:mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg, :dout] => :mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_dout

  instance :mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, TriRlmregP22
  port :vdd => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :vd]
  port :gnd => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :gd]
  port :clk => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :clk]
  port :rst => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :rst]
  port :mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_act => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :d_mode]
  port :sg_0 => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :mpw2_b]
  port :mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_scin => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :scin]
  port :mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_din => [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :din]
  port [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :scout] => :mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_scout
  port [:mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg, :dout] => :mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_dout

  instance :mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, TriRlmregP22
  port :vdd => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :vd]
  port :gnd => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :gd]
  port :clk => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :clk]
  port :rst => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :rst]
  port :mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_act => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :d_mode]
  port :sg_0 => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :mpw2_b]
  port :mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_scin => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :scin]
  port :mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_din => [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :din]
  port [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :scout] => :mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_scout
  port [:mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg, :dout] => :mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_dout

  instance :mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, TriRlmregP16
  port :vdd => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :vd]
  port :gnd => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :gd]
  port :clk => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :clk]
  port :rst => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :rst]
  port :mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_act => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :d_mode]
  port :sg_0 => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :mpw2_b]
  port :mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_scin => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :scin]
  port :mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_din => [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :din]
  port [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :scout] => :mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_scout
  port [:mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg, :dout] => :mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_dout

  instance :mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, TriRlmregP16
  port :vdd => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :vd]
  port :gnd => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :gd]
  port :clk => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :clk]
  port :rst => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :rst]
  port :mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_act => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :d_mode]
  port :sg_0 => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :mpw2_b]
  port :mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_scin => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :scin]
  port :mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_din => [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :din]
  port [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :scout] => :mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_scout
  port [:mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg, :dout] => :mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_dout

  instance :mmq_entry_ind_reg, TriRlmregP13
  port :vdd => [:mmq_entry_ind_reg, :vd]
  port :gnd => [:mmq_entry_ind_reg, :gd]
  port :clk => [:mmq_entry_ind_reg, :clk]
  port :rst => [:mmq_entry_ind_reg, :rst]
  port :tiup => [:mmq_entry_ind_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_ind_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_ind_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_ind_reg, :d_mode]
  port :sg_0 => [:mmq_entry_ind_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_ind_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_ind_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_ind_reg, :mpw2_b]
  port :mmq_entry_ind_reg_scin => [:mmq_entry_ind_reg, :scin]
  port :mmq_entry_ind_d => [:mmq_entry_ind_reg, :din]
  port [:mmq_entry_ind_reg, :scout] => :mmq_entry_ind_reg_scout
  port [:mmq_entry_ind_reg, :dout] => :mmq_entry_ind_q

  instance :mmq_entry_gs_reg, TriRlmregP13
  port :vdd => [:mmq_entry_gs_reg, :vd]
  port :gnd => [:mmq_entry_gs_reg, :gd]
  port :clk => [:mmq_entry_gs_reg, :clk]
  port :rst => [:mmq_entry_gs_reg, :rst]
  port :tiup => [:mmq_entry_gs_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_gs_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_gs_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_gs_reg, :d_mode]
  port :sg_0 => [:mmq_entry_gs_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_gs_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_gs_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_gs_reg, :mpw2_b]
  port :mmq_entry_gs_reg_scin => [:mmq_entry_gs_reg, :scin]
  port :mmq_entry_gs_d => [:mmq_entry_gs_reg, :din]
  port [:mmq_entry_gs_reg, :scout] => :mmq_entry_gs_reg_scout
  port [:mmq_entry_gs_reg, :dout] => :mmq_entry_gs_q

  instance :mmq_entry_lbit_reg, TriRlmregP13
  port :vdd => [:mmq_entry_lbit_reg, :vd]
  port :gnd => [:mmq_entry_lbit_reg, :gd]
  port :clk => [:mmq_entry_lbit_reg, :clk]
  port :rst => [:mmq_entry_lbit_reg, :rst]
  port :tiup => [:mmq_entry_lbit_reg, :act]
  port :func_slp_sl_force => [:mmq_entry_lbit_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_entry_lbit_reg, :thold_b]
  port :d_mode_dc => [:mmq_entry_lbit_reg, :d_mode]
  port :sg_0 => [:mmq_entry_lbit_reg, :sg]
  port :delay_lclkr_dc => [:mmq_entry_lbit_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_entry_lbit_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_entry_lbit_reg, :mpw2_b]
  port :mmq_entry_lbit_reg_scin => [:mmq_entry_lbit_reg, :scin]
  port :mmq_entry_lbit_d => [:mmq_entry_lbit_reg, :din]
  port [:mmq_entry_lbit_reg, :scout] => :mmq_entry_lbit_reg_scout
  port [:mmq_entry_lbit_reg, :dout] => :mmq_entry_lbit_q

  instance :mmq_ret_token_reg, TriRlmlatchP
  port :vdd => [:mmq_ret_token_reg, :vd]
  port :gnd => [:mmq_ret_token_reg, :gd]
  port :clk => [:mmq_ret_token_reg, :clk]
  port :rst => [:mmq_ret_token_reg, :rst]
  port :tiup => [:mmq_ret_token_reg, :act]
  port :func_slp_sl_force => [:mmq_ret_token_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_ret_token_reg, :thold_b]
  port :d_mode_dc => [:mmq_ret_token_reg, :d_mode]
  port :sg_0 => [:mmq_ret_token_reg, :sg]
  port :delay_lclkr_dc => [:mmq_ret_token_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_ret_token_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_ret_token_reg, :mpw2_b]
  port :mmq_ret_token_reg_scin => [:mmq_ret_token_reg, :scin]
  port :mmq_ret_token_d => [:mmq_ret_token_reg, :din]
  port [:mmq_ret_token_reg, :scout] => :mmq_ret_token_reg_scout
  port [:mmq_ret_token_reg, :dout] => :mmq_ret_token_q

  instance :mmq_seq_reg, TriRlmregP22
  port :vdd => [:mmq_seq_reg, :vd]
  port :gnd => [:mmq_seq_reg, :gd]
  port :clk => [:mmq_seq_reg, :clk]
  port :rst => [:mmq_seq_reg, :rst]
  port :tiup => [:mmq_seq_reg, :act]
  port :func_slp_sl_force => [:mmq_seq_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_seq_reg, :thold_b]
  port :d_mode_dc => [:mmq_seq_reg, :d_mode]
  port :sg_0 => [:mmq_seq_reg, :sg]
  port :delay_lclkr_dc => [:mmq_seq_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_seq_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_seq_reg, :mpw2_b]
  port :mmq_seq_reg_scin => [:mmq_seq_reg, :scin]
  port :mmq_seq_d => [:mmq_seq_reg, :din]
  port [:mmq_seq_reg, :scout] => :mmq_seq_reg_scout
  port [:mmq_seq_reg, :dout] => :mmq_seq_q

  instance :mmq_seq_rd_reg, TriRlmregP22
  port :vdd => [:mmq_seq_rd_reg, :vd]
  port :gnd => [:mmq_seq_rd_reg, :gd]
  port :clk => [:mmq_seq_rd_reg, :clk]
  port :rst => [:mmq_seq_rd_reg, :rst]
  port :tiup => [:mmq_seq_rd_reg, :act]
  port :func_slp_sl_force => [:mmq_seq_rd_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq_seq_rd_reg, :thold_b]
  port :d_mode_dc => [:mmq_seq_rd_reg, :d_mode]
  port :sg_0 => [:mmq_seq_rd_reg, :sg]
  port :delay_lclkr_dc => [:mmq_seq_rd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq_seq_rd_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq_seq_rd_reg, :mpw2_b]
  port :mmq_seq_rd_reg_scin => [:mmq_seq_rd_reg, :scin]
  port :mmq_seq_rd_d => [:mmq_seq_rd_reg, :din]
  port [:mmq_seq_rd_reg, :scout] => :mmq_seq_rd_reg_scout
  port [:mmq_seq_rd_reg, :dout] => :mmq_seq_rd_q

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    iu_lq_int_act <= reduce_or(iu_lq_request)
    iu_lq_request_d <= iu_lq_request
    iu_lq_cTag_d <= iu_lq_cTag
    iu_lq_ra_d <= iu_lq_ra
    iu_lq_wimge_d <= iu_lq_wimge
    iu_lq_userdef_d <= iu_lq_userdef
    mm_lq_int_act <= reduce_or(mm_lq_lsu_req)
    mm_lq_lsu_req_d <= mm_lq_lsu_req
    mm_lq_lsu_ttype_d <= mm_lq_lsu_ttype
    mm_lq_lsu_wimge_d <= mm_lq_lsu_wimge
    mm_lq_lsu_u_d <= mm_lq_lsu_u
    mm_lq_lsu_addr_d <= mm_lq_lsu_addr
    mm_lq_lsu_lpid_d <= mm_lq_lsu_lpid
    mm_lq_lsu_gs_d <= mm_lq_lsu_gs
    mm_lq_lsu_ind_d <= mm_lq_lsu_ind
    mm_lq_lsu_lbit_d <= mm_lq_lsu_lbit
    iu_req_tid <= ((lit(0, width: 32) & iu_lq_request_q.replicate(2).resize(32)) | lit(0, width: 32)).resize(2)
    mm_req_tid <= ((lit(0, width: 32) & mm_lq_lsu_req_q.replicate(2).resize(32)) | lit(0, width: 32)).resize(2)
    iuq_seq_incr <= (iuq_seq_q + lit(1, width: 3)).resize(3)
    iu_req_val <= reduce_or(iu_lq_request_q)
    iuq_seq_d <= mux((iu_req_val == lit(1, width: 1)), iuq_seq_incr, iuq_seq_q)
    iuq_seq_rd_incr <= (iuq_seq_rd_q + lit(1, width: 3)).resize(3)
    iuq_seq_rd_d <= mux((arb_imq_iuq_unit_sel == lit(1, width: 1)), iuq_seq_rd_incr, iuq_seq_rd_q)
    _imq_arb_iuq_usr_def_1 = (iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_dout & iuq_entry_sel_0_0.replicate(4))
    _imq_arb_iuq_usr_def_2 = (iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_dout & iuq_entry_sel_1_1.replicate(4))
    _imq_arb_iuq_usr_def_3 = (iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_dout & iuq_entry_sel_2_2.replicate(4))
    _imq_arb_iuq_usr_def_4 = (iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_dout & iuq_entry_sel_3_3.replicate(4))
    _imq_arb_iuq_usr_def_5 = (_imq_arb_iuq_usr_def_2 | (_imq_arb_iuq_usr_def_3 | (_imq_arb_iuq_usr_def_4 | lit(0, width: 4))))
    imq_arb_iuq_usr_def <= (_imq_arb_iuq_usr_def_1 | _imq_arb_iuq_usr_def_5)
    _imq_arb_iuq_wimge_6 = ((iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_dout & iuq_entry_sel_3_3.replicate(5)) | lit(0, width: 5))
    _imq_arb_iuq_wimge_7 = ((iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_dout & iuq_entry_sel_2_2.replicate(5)) | _imq_arb_iuq_wimge_6)
    _imq_arb_iuq_wimge_8 = ((iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_dout & iuq_entry_sel_1_1.replicate(5)) | _imq_arb_iuq_wimge_7)
    imq_arb_iuq_wimge <= ((iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_dout & iuq_entry_sel_0_0.replicate(5)) | _imq_arb_iuq_wimge_8)
    _imq_arb_iuq_p_addr_9 = (iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_dout & iuq_entry_sel_0_0.replicate(38))
    _imq_arb_iuq_p_addr_10 = (iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_dout & iuq_entry_sel_1_1.replicate(38))
    _imq_arb_iuq_p_addr_11 = (iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_dout & iuq_entry_sel_2_2.replicate(38))
    _imq_arb_iuq_p_addr_12 = (iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_dout & iuq_entry_sel_3_3.replicate(38))
    _imq_arb_iuq_p_addr_13 = (_imq_arb_iuq_p_addr_10 | (_imq_arb_iuq_p_addr_11 | (_imq_arb_iuq_p_addr_12 | lit(0, width: 38))))
    imq_arb_iuq_p_addr <= cat((_imq_arb_iuq_p_addr_9 | _imq_arb_iuq_p_addr_13), lit(0, width: 4))
    _imq_arb_iuq_ctag_14 = ((iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_dout & iuq_entry_sel_3_3.replicate(2)) | lit(0, width: 2))
    _imq_arb_iuq_ctag_15 = ((iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_dout & iuq_entry_sel_2_2.replicate(2)) | _imq_arb_iuq_ctag_14)
    _imq_arb_iuq_ctag_16 = ((iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_dout & iuq_entry_sel_1_1.replicate(2)) | _imq_arb_iuq_ctag_15)
    _imq_arb_iuq_ctag_17 = ((iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_dout & iuq_entry_sel_0_0.replicate(2)) | _imq_arb_iuq_ctag_16)
    imq_arb_iuq_cTag <= cat(lit(2, width: 3), _imq_arb_iuq_ctag_17)
    _imq_arb_iuq_tid_18 = ((iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_dout & iuq_entry_sel_3_3.replicate(2)) | lit(0, width: 2))
    _imq_arb_iuq_tid_19 = ((iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_dout & iuq_entry_sel_2_2.replicate(2)) | _imq_arb_iuq_tid_18)
    _imq_arb_iuq_tid_20 = ((iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_dout & iuq_entry_sel_1_1.replicate(2)) | _imq_arb_iuq_tid_19)
    imq_arb_iuq_tid <= ((iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_dout & iuq_entry_sel_0_0.replicate(2)) | _imq_arb_iuq_tid_20)
    imq_arb_iuq_ttype <= lit(0, width: 6)
    imq_arb_iuq_opSize <= lit(6, width: 3)
    imq_arb_iuq_ld_req_avail <= reduce_or(iuq_entry_val_q)
    mmq_req_sent <= arb_imq_mmq_unit_sel
    mmq_ret_token_d <= mmq_req_sent
    mmq_seq_incr <= (mmq_seq_q + lit(1, width: 3)).resize(3)
    mm_req_val <= reduce_or(mm_lq_lsu_req_q)
    mmq_seq_d <= mux((mm_req_val == lit(1, width: 1)), mmq_seq_incr, mmq_seq_q)
    mmq_seq_rd_incr <= (mmq_seq_rd_q + lit(1, width: 3)).resize(3)
    mmq_seq_rd_d <= mux((mmq_req_sent == lit(1, width: 1)), mmq_seq_rd_incr, mmq_seq_rd_q)
    _imq_arb_mmq_usr_def_21 = (mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_dout & mmq_entry_sel_0_0.replicate(4))
    _imq_arb_mmq_usr_def_22 = (mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_dout & mmq_entry_sel_1_1.replicate(4))
    imq_arb_mmq_usr_def <= (_imq_arb_mmq_usr_def_21 | (_imq_arb_mmq_usr_def_22 | lit(0, width: 4)))
    _imq_arb_mmq_wimge_23 = ((mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_dout & mmq_entry_sel_1_1.replicate(5)) | lit(0, width: 5))
    imq_arb_mmq_wimge <= ((mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_dout & mmq_entry_sel_0_0.replicate(5)) | _imq_arb_mmq_wimge_23)
    _imq_arb_mmq_p_addr_24 = (mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_dout & mmq_entry_sel_0_0.replicate(42))
    _imq_arb_mmq_p_addr_25 = (mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_dout & mmq_entry_sel_1_1.replicate(42))
    imq_arb_mmq_p_addr <= (_imq_arb_mmq_p_addr_24 | (_imq_arb_mmq_p_addr_25 | lit(0, width: 42)))
    _mmq_ttype_enc_26 = ((mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_dout & mmq_entry_sel_1_1.replicate(2)) | lit(0, width: 2))
    mmq_ttype_enc <= ((mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_dout & mmq_entry_sel_0_0.replicate(2)) | _mmq_ttype_enc_26)
    _mmq_lpid_27 = ((mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_dout & mmq_entry_sel_1_1.replicate(8)) | lit(0, width: 8))
    mmq_lpid <= ((mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_dout & mmq_entry_sel_0_0.replicate(8)) | _mmq_lpid_27)
    mmq_ind <= ((mmq_entry_ind_q[0] & mmq_entry_sel_0_0) | (mmq_entry_ind_q[1] & mmq_entry_sel_1_1))
    mmq_gs <= ((mmq_entry_gs_q[0] & mmq_entry_sel_0_0) | (mmq_entry_gs_q[1] & mmq_entry_sel_1_1))
    mmq_lbit <= ((mmq_entry_lbit_q[0] & mmq_entry_sel_0_0) | (mmq_entry_lbit_q[1] & mmq_entry_sel_1_1))
    _imq_arb_mmq_tid_28 = ((mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_dout & mmq_entry_sel_1_1.replicate(2)) | lit(0, width: 2))
    imq_arb_mmq_tid <= ((mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_dout & mmq_entry_sel_0_0.replicate(2)) | _imq_arb_mmq_tid_28)
    imq_arb_mmq_ttype <= case_expr(mmq_ttype_enc, {
      0 => lit(60, width: 6),
      1 => lit(59, width: 6)
    }, default: lit(2, width: 6), width: 6)
    imq_arb_mmq_cTag <= case_expr(mmq_ttype_enc, {
      2 => lit(12, width: 5),
      3 => lit(13, width: 5)
    }, default: lit(0, width: 5), width: 5)
    imq_arb_mmq_opSize <= lit(0, width: 3)
    imq_arb_mmq_ld_req_avail <= (reduce_or(mmq_entry_val_q) & mmq_ttype_enc[1])
    imq_arb_mmq_st_req_avail <= (reduce_or(mmq_entry_val_q) & (~mmq_ttype_enc[1]))
    imq_arb_mmq_st_data <= cat(mmq_lpid, lit(0, width: 5), mmq_ind, mmq_gs, mmq_lbit)
    lq_mm_lsu_token <= mmq_ret_token_q
    _siv_29 = cat(
      iu_lq_cTag_reg_scout, iu_lq_ra_reg_scout, iu_lq_wimge_reg_scout, iu_lq_userdef_reg_scout,
      mm_lq_lsu_req_reg_scout, mm_lq_lsu_ttype_reg_scout, mm_lq_lsu_addr_reg_scout,
      mm_lq_lsu_wimge_reg_scout, mm_lq_lsu_u_reg_scout, mm_lq_lsu_lpid_reg_scout,
      mm_lq_lsu_gs_reg_scout, mm_lq_lsu_ind_reg_scout, mm_lq_lsu_lbit_reg_scout,
      iuq_entry_val_reg_scout, iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_scout,
      iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_scout,
      iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_scout,
      iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_scout,
      iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_scout,
      iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_scout,
      iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_scout,
      iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_scout,
      iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_scout,
      iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_scout,
      iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_scout,
      iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_scout,
      iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_scout,
      iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_scout,
      iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_scout,
      iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_scout,
      iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_scout,
      iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_scout,
      iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_scout,
      iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_scout,
      iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_scout,
      iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_scout,
      iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_scout,
      iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_scout, iuq_seq_reg_scout, iuq_seq_rd_reg_scout,
      mmq_entry_val_reg_scout, mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_scout,
      mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_scout,
      mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_scout,
      mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_scout,
      mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_scout,
      mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_scout,
      mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_scout,
      mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_scout,
      mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_scout,
      mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_scout,
      mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_scout,
      mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_scout,
      mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_scout,
      mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_scout, mmq_entry_ind_reg_scout,
      mmq_entry_gs_reg_scout, mmq_entry_lbit_reg_scout, mmq_ret_token_reg_scout, mmq_seq_reg_scout,
      mmq_seq_rd_reg_scout
    )
    siv <= cat(_siv_29, scan_in)
    scan_out <= iu_lq_request_reg_scout
    iu_lq_request_reg_scin <= iu_lq_cTag_reg_scout[1]
    iu_lq_cTag_reg_scin <= cat(iu_lq_cTag_reg_scout[0], iu_lq_ra_reg_scout[37])
    iu_lq_ra_reg_scin <= cat(iu_lq_ra_reg_scout[36..0], iu_lq_wimge_reg_scout[4])
    iu_lq_wimge_reg_scin <= cat(iu_lq_wimge_reg_scout[3..0], iu_lq_userdef_reg_scout[3])
    iu_lq_userdef_reg_scin <= cat(iu_lq_userdef_reg_scout[2..0], mm_lq_lsu_req_reg_scout)
    mm_lq_lsu_req_reg_scin <= mm_lq_lsu_ttype_reg_scout[1]
    mm_lq_lsu_ttype_reg_scin <= cat(mm_lq_lsu_ttype_reg_scout[0], mm_lq_lsu_addr_reg_scout[41])
    mm_lq_lsu_addr_reg_scin <= cat(mm_lq_lsu_addr_reg_scout[40..0], mm_lq_lsu_wimge_reg_scout[4])
    mm_lq_lsu_wimge_reg_scin <= cat(mm_lq_lsu_wimge_reg_scout[3..0], mm_lq_lsu_u_reg_scout[3])
    mm_lq_lsu_u_reg_scin <= cat(mm_lq_lsu_u_reg_scout[2..0], mm_lq_lsu_lpid_reg_scout[7])
    mm_lq_lsu_lpid_reg_scin <= cat(mm_lq_lsu_lpid_reg_scout[6..0], mm_lq_lsu_gs_reg_scout)
    mm_lq_lsu_gs_reg_scin <= mm_lq_lsu_ind_reg_scout
    mm_lq_lsu_ind_reg_scin <= mm_lq_lsu_lbit_reg_scout
    mm_lq_lsu_lbit_reg_scin <= iuq_entry_val_reg_scout[3]
    iuq_entry_val_reg_scin <= cat(
      iuq_entry_val_reg_scout[2..0],
      iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_scout[37]
    )
    iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_act <= entry_iuq_set_val_3_3
    iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_scin <= cat(
      iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_scout[36..0],
      iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_scout[37]
    )
    iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_din <= iuq_entry_p_addr_d_151_114
    iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_act <= entry_iuq_set_val_2_2
    iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_scin <= cat(
      iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_scout[36..0],
      iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_scout[37]
    )
    iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_din <= iuq_entry_p_addr_d_113_76
    iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_act <= entry_iuq_set_val_1_1
    iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_scin <= cat(
      iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_scout[36..0],
      iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_scout[37]
    )
    iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_din <= iuq_entry_p_addr_d_75_38
    iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_act <= entry_iuq_set_val_0_0
    iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_scin <= cat(
      iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_scout[36..0],
      iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_scout[1]
    )
    iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_din <= iuq_entry_p_addr_d_37_0
    iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_act <= entry_iuq_set_val_3_3
    iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_scin <= cat(
      iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_scout[0],
      iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_scout[1]
    )
    iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_din <= iuq_entry_cTag_d_7_6
    iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_act <= entry_iuq_set_val_2_2
    iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_scin <= cat(
      iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_scout[0],
      iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_scout[1]
    )
    iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_din <= iuq_entry_cTag_d_5_4
    iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_act <= entry_iuq_set_val_1_1
    iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_scin <= cat(
      iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_scout[0],
      iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_scout[1]
    )
    iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_din <= iuq_entry_cTag_d_3_2
    iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_act <= entry_iuq_set_val_0_0
    iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_scin <= cat(
      iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_scout[0],
      iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_scout[4]
    )
    iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_din <= iuq_entry_cTag_d_1_0
    iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_act <= entry_iuq_set_val_3_3
    iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_scin <= cat(
      iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_scout[3..0],
      iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_scout[4]
    )
    iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_din <= iuq_entry_wimge_d_19_15
    iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_act <= entry_iuq_set_val_2_2
    iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_scin <= cat(
      iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_scout[3..0],
      iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_scout[4]
    )
    iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_din <= iuq_entry_wimge_d_14_10
    iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_act <= entry_iuq_set_val_1_1
    iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_scin <= cat(
      iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_scout[3..0],
      iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_scout[4]
    )
    iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_din <= iuq_entry_wimge_d_9_5
    iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_act <= entry_iuq_set_val_0_0
    iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_scin <= cat(
      iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_scout[3..0],
      iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_scout[3]
    )
    iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_din <= iuq_entry_wimge_d_4_0
    iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_act <= entry_iuq_set_val_3_3
    iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_scin <= cat(
      iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_scout[2..0],
      iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_scout[3]
    )
    iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_din <= iuq_entry_usr_def_d_15_12
    iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_act <= entry_iuq_set_val_2_2
    iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_scin <= cat(
      iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_scout[2..0],
      iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_scout[3]
    )
    iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_din <= iuq_entry_usr_def_d_11_8
    iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_act <= entry_iuq_set_val_1_1
    iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_scin <= cat(
      iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_scout[2..0],
      iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_scout[3]
    )
    iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_din <= iuq_entry_usr_def_d_7_4
    iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_act <= entry_iuq_set_val_0_0
    iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_scin <= cat(
      iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_scout[2..0],
      iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_scout[1]
    )
    iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_din <= iuq_entry_usr_def_d_3_0
    iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_act <= entry_iuq_set_val_3_3
    iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_scin <= cat(
      iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_scout[0],
      iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_scout[1]
    )
    iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_din <= iuq_entry_tid_d_7_6
    iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_act <= entry_iuq_set_val_2_2
    iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_scin <= cat(
      iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_scout[0],
      iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_scout[1]
    )
    iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_din <= iuq_entry_tid_d_5_4
    iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_act <= entry_iuq_set_val_1_1
    iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_scin <= cat(
      iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_scout[0],
      iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_scout[1]
    )
    iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_din <= iuq_entry_tid_d_3_2
    iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_act <= entry_iuq_set_val_0_0
    iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_scin <= cat(
      iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_scout[0],
      iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_scout[2]
    )
    iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_din <= iuq_entry_tid_d_1_0
    iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_act <= entry_iuq_set_val_3_3
    iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_scin <= cat(
      iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_scout[1..0],
      iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_scout[2]
    )
    iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_din <= iuq_entry_seq_d_11_9
    iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_act <= entry_iuq_set_val_2_2
    iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_scin <= cat(
      iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_scout[1..0],
      iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_scout[2]
    )
    iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_din <= iuq_entry_seq_d_8_6
    iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_act <= entry_iuq_set_val_1_1
    iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_scin <= cat(
      iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_scout[1..0],
      iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_scout[2]
    )
    iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_din <= iuq_entry_seq_d_5_3
    iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_act <= entry_iuq_set_val_0_0
    iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_scin <= cat(iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_scout[1..0], iuq_seq_reg_scout[2])
    iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_din <= iuq_entry_seq_d_2_0
    iuq_seq_reg_scin <= cat(iuq_seq_reg_scout[1..0], iuq_seq_rd_reg_scout[2])
    iuq_seq_rd_reg_scin <= cat(iuq_seq_rd_reg_scout[1..0], mmq_entry_val_reg_scout[1])
    mmq_entry_val_reg_scin <= cat(
      mmq_entry_val_reg_scout[0], mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_scout[41]
    )
    mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_act <= entry_mmq_set_val_1_1
    mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_scin <= cat(
      mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_scout[40..0],
      mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_scout[41]
    )
    mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_din <= mmq_entry_p_addr_d_83_42
    mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_act <= entry_mmq_set_val_0_0
    mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_scin <= cat(
      mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_scout[40..0],
      mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_scout[1]
    )
    mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_din <= mmq_entry_p_addr_d_41_0
    mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_act <= entry_mmq_set_val_1_1
    mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_scin <= cat(
      mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_scout[0],
      mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_scout[1]
    )
    mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_din <= mmq_entry_ttype_d_3_2
    mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_act <= entry_mmq_set_val_0_0
    mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_scin <= cat(
      mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_scout[0],
      mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_scout[4]
    )
    mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_din <= mmq_entry_ttype_d_1_0
    mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_act <= entry_mmq_set_val_1_1
    mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_scin <= cat(
      mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_scout[3..0],
      mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_scout[4]
    )
    mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_din <= mmq_entry_wimge_d_9_5
    mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_act <= entry_mmq_set_val_0_0
    mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_scin <= cat(
      mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_scout[3..0],
      mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_scout[3]
    )
    mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_din <= mmq_entry_wimge_d_4_0
    mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_act <= entry_mmq_set_val_1_1
    mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_scin <= cat(
      mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_scout[2..0],
      mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_scout[3]
    )
    mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_din <= mmq_entry_usr_def_d_7_4
    mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_act <= entry_mmq_set_val_0_0
    mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_scin <= cat(
      mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_scout[2..0],
      mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_scout[1]
    )
    mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_din <= mmq_entry_usr_def_d_3_0
    mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_act <= entry_mmq_set_val_1_1
    mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_scin <= cat(
      mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_scout[0],
      mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_scout[1]
    )
    mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_din <= mmq_entry_tid_d_3_2
    mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_act <= entry_mmq_set_val_0_0
    mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_scin <= cat(
      mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_scout[0],
      mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_scout[2]
    )
    mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_din <= mmq_entry_tid_d_1_0
    mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_act <= entry_mmq_set_val_1_1
    mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_scin <= cat(
      mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_scout[1..0],
      mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_scout[2]
    )
    mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_din <= mmq_entry_seq_d_5_3
    mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_act <= entry_mmq_set_val_0_0
    mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_scin <= cat(
      mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_scout[1..0],
      mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_scout[7]
    )
    mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_din <= mmq_entry_seq_d_2_0
    mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_act <= entry_mmq_set_val_1_1
    mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_scin <= cat(
      mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_scout[6..0],
      mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_scout[7]
    )
    mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_din <= mmq_entry_lpid_d_15_8
    mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_act <= entry_mmq_set_val_0_0
    mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_scin <= cat(mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_scout[6..0], mmq_entry_ind_reg_scout[1])
    mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_din <= mmq_entry_lpid_d_7_0
    mmq_entry_ind_reg_scin <= cat(mmq_entry_ind_reg_scout[0], mmq_entry_gs_reg_scout[1])
    mmq_entry_gs_reg_scin <= cat(mmq_entry_gs_reg_scout[0], mmq_entry_lbit_reg_scout[1])
    mmq_entry_lbit_reg_scin <= cat(mmq_entry_lbit_reg_scout[0], mmq_ret_token_reg_scout)
    mmq_ret_token_reg_scin <= mmq_seq_reg_scout[2]
    mmq_seq_reg_scin <= cat(mmq_seq_reg_scout[1..0], mmq_seq_rd_reg_scout[2])
    mmq_seq_rd_reg_scin <= cat(mmq_seq_rd_reg_scout[1..0], scan_in)
    iuq_entry_wrt_ptr_0_0 <= (reduce_and(iuq_entry_val_q[3..1]) & (~iuq_entry_val_q[0]))
    iuq_entry_wrt_ptr_1_1 <= (reduce_and(iuq_entry_val_q[3..2]) & (~iuq_entry_val_q[1]))
    iuq_entry_wrt_ptr_2_2 <= (reduce_and(iuq_entry_val_q[3]) & (~iuq_entry_val_q[2]))
    iuq_entry_wrt_ptr_3_3 <= (~iuq_entry_val_q[3])
    iuq_entry_wrt_ptr <= cat(iuq_entry_wrt_ptr_3_3, iuq_entry_wrt_ptr_2_2, iuq_entry_wrt_ptr_1_1, iuq_entry_wrt_ptr_0_0)
    entry_iuq_set_val_0_0 <= (iu_req_val & iuq_entry_wrt_ptr_0_0)
    entry_iuq_set_val_1_1 <= (iu_req_val & iuq_entry_wrt_ptr_1_1)
    entry_iuq_set_val_2_2 <= (iu_req_val & iuq_entry_wrt_ptr_2_2)
    entry_iuq_set_val_3_3 <= (iu_req_val & iuq_entry_wrt_ptr_3_3)
    entry_iuq_set_val <= cat(entry_iuq_set_val_3_3, entry_iuq_set_val_2_2, entry_iuq_set_val_1_1, entry_iuq_set_val_0_0)
    entry_iuq_clr_val_0_0 <= (arb_imq_iuq_unit_sel & iuq_entry_sel_0_0)
    entry_iuq_clr_val_1_1 <= (arb_imq_iuq_unit_sel & iuq_entry_sel_1_1)
    entry_iuq_clr_val_2_2 <= (arb_imq_iuq_unit_sel & iuq_entry_sel_2_2)
    entry_iuq_clr_val_3_3 <= (arb_imq_iuq_unit_sel & iuq_entry_sel_3_3)
    entry_iuq_clr_val <= cat(entry_iuq_clr_val_3_3, entry_iuq_clr_val_2_2, entry_iuq_clr_val_1_1, entry_iuq_clr_val_0_0)
    iuq_entry_val_d_0_0 <= case_expr(cat(entry_iuq_set_val_0_0, entry_iuq_clr_val_0_0), {
      2 => lit(1, width: 1),
      1 => lit(0, width: 1)
    }, default: iuq_entry_val_q[0], width: 1)
    iuq_entry_val_d_1_1 <= case_expr(cat(entry_iuq_set_val_1_1, entry_iuq_clr_val_1_1), {
      2 => lit(1, width: 1),
      1 => lit(0, width: 1)
    }, default: iuq_entry_val_q[1], width: 1)
    iuq_entry_val_d_2_2 <= case_expr(cat(entry_iuq_set_val_2_2, entry_iuq_clr_val_2_2), {
      2 => lit(1, width: 1),
      1 => lit(0, width: 1)
    }, default: iuq_entry_val_q[2], width: 1)
    iuq_entry_val_d_3_3 <= case_expr(cat(entry_iuq_set_val_3_3, entry_iuq_clr_val_3_3), {
      2 => lit(1, width: 1),
      1 => lit(0, width: 1)
    }, default: iuq_entry_val_q[3], width: 1)
    iuq_entry_val_d <= cat(iuq_entry_val_d_3_3, iuq_entry_val_d_2_2, iuq_entry_val_d_1_1, iuq_entry_val_d_0_0)
    iuq_entry_p_addr_d_37_0 <= mux((entry_iuq_set_val_0_0 == lit(1, width: 1)), iu_lq_ra_q, iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_dout)
    iuq_entry_p_addr_d_75_38 <= mux((entry_iuq_set_val_1_1 == lit(1, width: 1)), iu_lq_ra_q, iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_dout)
    iuq_entry_p_addr_d_113_76 <= mux((entry_iuq_set_val_2_2 == lit(1, width: 1)), iu_lq_ra_q, iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_dout)
    iuq_entry_p_addr_d_151_114 <= mux((entry_iuq_set_val_3_3 == lit(1, width: 1)), iu_lq_ra_q, iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_dout)
    iuq_entry_p_addr_d <= cat(
      iuq_entry_p_addr_d_151_114, iuq_entry_p_addr_d_113_76, iuq_entry_p_addr_d_75_38,
      iuq_entry_p_addr_d_37_0
    )
    iuq_entry_cTag_d_1_0 <= mux((entry_iuq_set_val_0_0 == lit(1, width: 1)), iu_lq_cTag_q, iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_dout)
    iuq_entry_cTag_d_3_2 <= mux((entry_iuq_set_val_1_1 == lit(1, width: 1)), iu_lq_cTag_q, iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_dout)
    iuq_entry_cTag_d_5_4 <= mux((entry_iuq_set_val_2_2 == lit(1, width: 1)), iu_lq_cTag_q, iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_dout)
    iuq_entry_cTag_d_7_6 <= mux((entry_iuq_set_val_3_3 == lit(1, width: 1)), iu_lq_cTag_q, iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_dout)
    iuq_entry_cTag_d <= cat(iuq_entry_cTag_d_7_6, iuq_entry_cTag_d_5_4, iuq_entry_cTag_d_3_2, iuq_entry_cTag_d_1_0)
    iuq_entry_wimge_d_4_0 <= mux((entry_iuq_set_val_0_0 == lit(1, width: 1)), iu_lq_wimge_q, iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_dout)
    iuq_entry_wimge_d_9_5 <= mux((entry_iuq_set_val_1_1 == lit(1, width: 1)), iu_lq_wimge_q, iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_dout)
    iuq_entry_wimge_d_14_10 <= mux((entry_iuq_set_val_2_2 == lit(1, width: 1)), iu_lq_wimge_q, iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_dout)
    iuq_entry_wimge_d_19_15 <= mux((entry_iuq_set_val_3_3 == lit(1, width: 1)), iu_lq_wimge_q, iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_dout)
    iuq_entry_wimge_d <= cat(
      iuq_entry_wimge_d_19_15, iuq_entry_wimge_d_14_10, iuq_entry_wimge_d_9_5, iuq_entry_wimge_d_4_0
    )
    iuq_entry_usr_def_d_3_0 <= mux((entry_iuq_set_val_0_0 == lit(1, width: 1)), iu_lq_userdef_q, iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_dout)
    iuq_entry_usr_def_d_7_4 <= mux((entry_iuq_set_val_1_1 == lit(1, width: 1)), iu_lq_userdef_q, iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_dout)
    iuq_entry_usr_def_d_11_8 <= mux((entry_iuq_set_val_2_2 == lit(1, width: 1)), iu_lq_userdef_q, iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_dout)
    iuq_entry_usr_def_d_15_12 <= mux((entry_iuq_set_val_3_3 == lit(1, width: 1)), iu_lq_userdef_q, iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_dout)
    iuq_entry_usr_def_d <= cat(
      iuq_entry_usr_def_d_15_12, iuq_entry_usr_def_d_11_8, iuq_entry_usr_def_d_7_4,
      iuq_entry_usr_def_d_3_0
    )
    iuq_entry_tid_d_1_0 <= mux((entry_iuq_set_val_0_0 == lit(1, width: 1)), iu_req_tid, iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_dout)
    iuq_entry_tid_d_3_2 <= mux((entry_iuq_set_val_1_1 == lit(1, width: 1)), iu_req_tid, iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_dout)
    iuq_entry_tid_d_5_4 <= mux((entry_iuq_set_val_2_2 == lit(1, width: 1)), iu_req_tid, iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_dout)
    iuq_entry_tid_d_7_6 <= mux((entry_iuq_set_val_3_3 == lit(1, width: 1)), iu_req_tid, iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_dout)
    iuq_entry_tid_d <= cat(iuq_entry_tid_d_7_6, iuq_entry_tid_d_5_4, iuq_entry_tid_d_3_2, iuq_entry_tid_d_1_0)
    iuq_entry_seq_d_2_0 <= mux((entry_iuq_set_val_0_0 == lit(1, width: 1)), iuq_seq_q, iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_dout)
    iuq_entry_seq_d_5_3 <= mux((entry_iuq_set_val_1_1 == lit(1, width: 1)), iuq_seq_q, iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_dout)
    iuq_entry_seq_d_8_6 <= mux((entry_iuq_set_val_2_2 == lit(1, width: 1)), iuq_seq_q, iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_dout)
    iuq_entry_seq_d_11_9 <= mux((entry_iuq_set_val_3_3 == lit(1, width: 1)), iuq_seq_q, iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_dout)
    iuq_entry_seq_d <= cat(iuq_entry_seq_d_11_9, iuq_entry_seq_d_8_6, iuq_entry_seq_d_5_3, iuq_entry_seq_d_2_0)
    iuq_entry_sel_0_0 <= ((iuq_seq_rd_q == iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_dout) & iuq_entry_val_q[0])
    iuq_entry_sel_1_1 <= ((iuq_seq_rd_q == iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_dout) & iuq_entry_val_q[1])
    iuq_entry_sel_2_2 <= ((iuq_seq_rd_q == iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_dout) & iuq_entry_val_q[2])
    iuq_entry_sel_3_3 <= ((iuq_seq_rd_q == iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_dout) & iuq_entry_val_q[3])
    iuq_entry_sel <= cat(iuq_entry_sel_3_3, iuq_entry_sel_2_2, iuq_entry_sel_1_1, iuq_entry_sel_0_0)
    mmq_entry_wrt_ptr_0_0 <= (reduce_and(mmq_entry_val_q[1]) & (~mmq_entry_val_q[0]))
    mmq_entry_wrt_ptr_1_1 <= (~mmq_entry_val_q[1])
    mmq_entry_wrt_ptr <= cat(mmq_entry_wrt_ptr_1_1, mmq_entry_wrt_ptr_0_0)
    entry_mmq_set_val_0_0 <= (mm_req_val & mmq_entry_wrt_ptr_0_0)
    entry_mmq_set_val_1_1 <= (mm_req_val & mmq_entry_wrt_ptr_1_1)
    entry_mmq_set_val <= cat(entry_mmq_set_val_1_1, entry_mmq_set_val_0_0)
    entry_mmq_clr_val_0_0 <= (mmq_req_sent & mmq_entry_sel_0_0)
    entry_mmq_clr_val_1_1 <= (mmq_req_sent & mmq_entry_sel_1_1)
    entry_mmq_clr_val <= cat(entry_mmq_clr_val_1_1, entry_mmq_clr_val_0_0)
    mmq_entry_val_d_0_0 <= case_expr(cat(entry_mmq_set_val_0_0, entry_mmq_clr_val_0_0), {
      2 => lit(1, width: 1),
      1 => lit(0, width: 1)
    }, default: mmq_entry_val_q[0], width: 1)
    mmq_entry_val_d_1_1 <= case_expr(cat(entry_mmq_set_val_1_1, entry_mmq_clr_val_1_1), {
      2 => lit(1, width: 1),
      1 => lit(0, width: 1)
    }, default: mmq_entry_val_q[1], width: 1)
    mmq_entry_val_d <= cat(mmq_entry_val_d_1_1, mmq_entry_val_d_0_0)
    mmq_entry_p_addr_d_41_0 <= mux((entry_mmq_set_val_0_0 == lit(1, width: 1)), mm_lq_lsu_addr_q, mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_dout)
    mmq_entry_p_addr_d_83_42 <= mux((entry_mmq_set_val_1_1 == lit(1, width: 1)), mm_lq_lsu_addr_q, mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_dout)
    mmq_entry_p_addr_d <= cat(mmq_entry_p_addr_d_83_42, mmq_entry_p_addr_d_41_0)
    mmq_entry_ttype_d_1_0 <= mux((entry_mmq_set_val_0_0 == lit(1, width: 1)), mm_lq_lsu_ttype_q, mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_dout)
    mmq_entry_ttype_d_3_2 <= mux((entry_mmq_set_val_1_1 == lit(1, width: 1)), mm_lq_lsu_ttype_q, mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_dout)
    mmq_entry_ttype_d <= cat(mmq_entry_ttype_d_3_2, mmq_entry_ttype_d_1_0)
    mmq_entry_wimge_d_4_0 <= mux((entry_mmq_set_val_0_0 == lit(1, width: 1)), mm_lq_lsu_wimge_q, mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_dout)
    mmq_entry_wimge_d_9_5 <= mux((entry_mmq_set_val_1_1 == lit(1, width: 1)), mm_lq_lsu_wimge_q, mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_dout)
    mmq_entry_wimge_d <= cat(mmq_entry_wimge_d_9_5, mmq_entry_wimge_d_4_0)
    mmq_entry_usr_def_d_3_0 <= mux((entry_mmq_set_val_0_0 == lit(1, width: 1)), mm_lq_lsu_u_q, mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_dout)
    mmq_entry_usr_def_d_7_4 <= mux((entry_mmq_set_val_1_1 == lit(1, width: 1)), mm_lq_lsu_u_q, mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_dout)
    mmq_entry_usr_def_d <= cat(mmq_entry_usr_def_d_7_4, mmq_entry_usr_def_d_3_0)
    mmq_entry_tid_d_1_0 <= mux((entry_mmq_set_val_0_0 == lit(1, width: 1)), mm_req_tid, mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_dout)
    mmq_entry_tid_d_3_2 <= mux((entry_mmq_set_val_1_1 == lit(1, width: 1)), mm_req_tid, mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_dout)
    mmq_entry_tid_d <= cat(mmq_entry_tid_d_3_2, mmq_entry_tid_d_1_0)
    mmq_entry_seq_d_2_0 <= mux((entry_mmq_set_val_0_0 == lit(1, width: 1)), mmq_seq_q, mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_dout)
    mmq_entry_seq_d_5_3 <= mux((entry_mmq_set_val_1_1 == lit(1, width: 1)), mmq_seq_q, mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_dout)
    mmq_entry_seq_d <= cat(mmq_entry_seq_d_5_3, mmq_entry_seq_d_2_0)
    mmq_entry_lpid_d_7_0 <= mux((entry_mmq_set_val_0_0 == lit(1, width: 1)), mm_lq_lsu_lpid_q, mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_dout)
    mmq_entry_lpid_d_15_8 <= mux((entry_mmq_set_val_1_1 == lit(1, width: 1)), mm_lq_lsu_lpid_q, mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_dout)
    mmq_entry_lpid_d <= cat(mmq_entry_lpid_d_15_8, mmq_entry_lpid_d_7_0)
    mmq_entry_ind_d_0_0 <= mux((entry_mmq_set_val_0_0 == lit(1, width: 1)), mm_lq_lsu_ind_q, mmq_entry_ind_q[0])
    mmq_entry_ind_d_1_1 <= mux((entry_mmq_set_val_1_1 == lit(1, width: 1)), mm_lq_lsu_ind_q, mmq_entry_ind_q[1])
    mmq_entry_ind_d <= cat(mmq_entry_ind_d_1_1, mmq_entry_ind_d_0_0)
    mmq_entry_gs_d_0_0 <= mux((entry_mmq_set_val_0_0 == lit(1, width: 1)), mm_lq_lsu_gs_q, mmq_entry_gs_q[0])
    mmq_entry_gs_d_1_1 <= mux((entry_mmq_set_val_1_1 == lit(1, width: 1)), mm_lq_lsu_gs_q, mmq_entry_gs_q[1])
    mmq_entry_gs_d <= cat(mmq_entry_gs_d_1_1, mmq_entry_gs_d_0_0)
    mmq_entry_lbit_d_0_0 <= mux((entry_mmq_set_val_0_0 == lit(1, width: 1)), mm_lq_lsu_lbit_q, mmq_entry_lbit_q[0])
    mmq_entry_lbit_d_1_1 <= mux((entry_mmq_set_val_1_1 == lit(1, width: 1)), mm_lq_lsu_lbit_q, mmq_entry_lbit_q[1])
    mmq_entry_lbit_d <= cat(mmq_entry_lbit_d_1_1, mmq_entry_lbit_d_0_0)
    mmq_entry_sel_0_0 <= ((mmq_seq_rd_q == mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_dout) & mmq_entry_val_q[0])
    mmq_entry_sel_1_1 <= ((mmq_seq_rd_q == mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_dout) & mmq_entry_val_q[1])
    mmq_entry_sel <= cat(mmq_entry_sel_1_1, mmq_entry_sel_0_0)
    sov <= cat(
      iu_lq_request_reg_scout, iu_lq_cTag_reg_scout, iu_lq_ra_reg_scout, iu_lq_wimge_reg_scout,
      iu_lq_userdef_reg_scout, mm_lq_lsu_req_reg_scout, mm_lq_lsu_ttype_reg_scout,
      mm_lq_lsu_addr_reg_scout, mm_lq_lsu_wimge_reg_scout, mm_lq_lsu_u_reg_scout,
      mm_lq_lsu_lpid_reg_scout, mm_lq_lsu_gs_reg_scout, mm_lq_lsu_ind_reg_scout,
      mm_lq_lsu_lbit_reg_scout, iuq_entry_val_reg_scout,
      iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_scout,
      iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_scout,
      iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_scout,
      iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_scout,
      iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_scout,
      iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_scout,
      iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_scout,
      iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_scout,
      iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_scout,
      iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_scout,
      iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_scout,
      iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_scout,
      iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_scout,
      iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_scout,
      iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_scout,
      iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_scout,
      iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_scout,
      iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_scout,
      iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_scout,
      iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_scout,
      iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_scout,
      iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_scout,
      iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_scout,
      iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_scout, iuq_seq_reg_scout, iuq_seq_rd_reg_scout,
      mmq_entry_val_reg_scout, mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_scout,
      mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_scout,
      mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_scout,
      mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_scout,
      mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_scout,
      mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_scout,
      mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_scout,
      mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_scout,
      mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_scout,
      mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_scout,
      mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_scout,
      mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_scout,
      mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_scout,
      mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_scout, mmq_entry_ind_reg_scout,
      mmq_entry_gs_reg_scout, mmq_entry_lbit_reg_scout, mmq_ret_token_reg_scout, mmq_seq_reg_scout,
      mmq_seq_rd_reg_scout
    )
    iuq_entry_p_addr_q <= cat(
      iuq_entry_p_addr_iuq_entry_p_addr_0_iuq_entry_p_addr_reg_dout,
      iuq_entry_p_addr_iuq_entry_p_addr_1_iuq_entry_p_addr_reg_dout,
      iuq_entry_p_addr_iuq_entry_p_addr_2_iuq_entry_p_addr_reg_dout,
      iuq_entry_p_addr_iuq_entry_p_addr_3_iuq_entry_p_addr_reg_dout
    )
    iuq_entry_cTag_q <= cat(
      iuq_entry_cTag_iuq_entry_cTag_0_iuq_entry_cTag_reg_dout,
      iuq_entry_cTag_iuq_entry_cTag_1_iuq_entry_cTag_reg_dout,
      iuq_entry_cTag_iuq_entry_cTag_2_iuq_entry_cTag_reg_dout,
      iuq_entry_cTag_iuq_entry_cTag_3_iuq_entry_cTag_reg_dout
    )
    iuq_entry_wimge_q <= cat(
      iuq_entry_wimge_iuq_entry_wimge_0_iuq_entry_wimge_reg_dout,
      iuq_entry_wimge_iuq_entry_wimge_1_iuq_entry_wimge_reg_dout,
      iuq_entry_wimge_iuq_entry_wimge_2_iuq_entry_wimge_reg_dout,
      iuq_entry_wimge_iuq_entry_wimge_3_iuq_entry_wimge_reg_dout
    )
    iuq_entry_usr_def_q <= cat(
      iuq_entry_usr_def_iuq_entry_usr_def_0_iuq_entry_usr_def_reg_dout,
      iuq_entry_usr_def_iuq_entry_usr_def_1_iuq_entry_usr_def_reg_dout,
      iuq_entry_usr_def_iuq_entry_usr_def_2_iuq_entry_usr_def_reg_dout,
      iuq_entry_usr_def_iuq_entry_usr_def_3_iuq_entry_usr_def_reg_dout
    )
    iuq_entry_tid_q <= cat(
      iuq_entry_tid_iuq_entry_tid_0_iuq_entry_tid_reg_dout,
      iuq_entry_tid_iuq_entry_tid_1_iuq_entry_tid_reg_dout,
      iuq_entry_tid_iuq_entry_tid_2_iuq_entry_tid_reg_dout,
      iuq_entry_tid_iuq_entry_tid_3_iuq_entry_tid_reg_dout
    )
    iuq_entry_seq_q <= cat(
      iuq_entry_seq_iuq_entry_seq_0_iuq_entry_seq_reg_dout,
      iuq_entry_seq_iuq_entry_seq_1_iuq_entry_seq_reg_dout,
      iuq_entry_seq_iuq_entry_seq_2_iuq_entry_seq_reg_dout,
      iuq_entry_seq_iuq_entry_seq_3_iuq_entry_seq_reg_dout
    )
    mmq_entry_p_addr_q <= cat(
      mmq_entry_p_addr_mmq_entry_p_addr_0_mmq_entry_p_addr_reg_dout,
      mmq_entry_p_addr_mmq_entry_p_addr_1_mmq_entry_p_addr_reg_dout
    )
    mmq_entry_ttype_q <= cat(
      mmq_entry_ttype_mmq_entry_ttype_0_mmq_entry_ttype_reg_dout,
      mmq_entry_ttype_mmq_entry_ttype_1_mmq_entry_ttype_reg_dout
    )
    mmq_entry_wimge_q <= cat(
      mmq_entry_wimge_mmq_entry_wimge_0_mmq_entry_wimge_reg_dout,
      mmq_entry_wimge_mmq_entry_wimge_1_mmq_entry_wimge_reg_dout
    )
    mmq_entry_usr_def_q <= cat(
      mmq_entry_usr_def_mmq_entry_usr_def_0_mmq_entry_usr_def_reg_dout,
      mmq_entry_usr_def_mmq_entry_usr_def_1_mmq_entry_usr_def_reg_dout
    )
    mmq_entry_tid_q <= cat(
      mmq_entry_tid_mmq_entry_tid_0_mmq_entry_tid_reg_dout,
      mmq_entry_tid_mmq_entry_tid_1_mmq_entry_tid_reg_dout
    )
    mmq_entry_seq_q <= cat(
      mmq_entry_seq_mmq_entry_seq_0_mmq_entry_seq_reg_dout,
      mmq_entry_seq_mmq_entry_seq_1_mmq_entry_seq_reg_dout
    )
    mmq_entry_lpid_q <= cat(
      mmq_entry_lpid_mmq_entry_lpid_0_mmq_entry_lpid_reg_dout,
      mmq_entry_lpid_mmq_entry_lpid_1_mmq_entry_lpid_reg_dout
    )
  end
end
