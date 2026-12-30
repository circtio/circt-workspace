# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_oqctl.v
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

# design/sys/iop/sctag/rtl/sctag_oqctl.v:33 (fixed configuration)
class SctagOqctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_oqctl"
  end

  output :so
  output :sctag_cpx_req_cq, width: 8
  output :sctag_cpx_atom_cq
  output :oqctl_diag_acc_c8
  output :oqctl_rqtyp_rtn_c7, width: 4
  output :oqctl_cerr_ack_c7
  output :oqctl_uerr_ack_c7
  output :str_ld_hit_c7
  output :fwd_req_ret_c7
  output :atm_inst_ack_c7
  output :strst_ack_c7
  output :oqctl_int_ack_c7
  output :oqctl_imiss_hit_c8
  output :oqctl_pf_ack_c7
  output :oqctl_rmo_st_c7
  output :oqctl_l2_miss_c7
  output :mux1_sel_data_c7, width: 4
  output :mux_csr_sel_c7
  output :sel_inval_c7
  output :out_mux1_sel_c7, width: 3
  output :out_mux2_sel_c7, width: 3
  output :sel_array_out_l
  output :sel_mux1_c6, width: 4
  output :sel_mux2_c6, width: 4
  output :sel_mux3_c6
  output :mux_vec_sel_c6, width: 4
  output :oqarray_wr_en
  output :oqarray_rd_en
  output :oqarray_wr_ptr, width: 4
  output :oqarray_rd_ptr, width: 4
  output :oqctl_arbctl_full_px2
  output :oqctl_st_complete_c7
  input :arbdp_cpuid_c5, width: 3
  input :arbdp_int_bcast_c5
  input :decdp_strld_inst_c6
  input :decdp_atm_inst_c6
  input :decdp_pf_inst_c5
  input :arbctl_evict_c5
  input :dirdp_req_vec_c6, width: 8
  input :tagctl_imiss_hit_c5
  input :tagctl_ld_hit_c5
  input :tagctl_nonmem_comp_c6
  input :tagctl_st_ack_c5
  input :tagctl_strst_ack_c5
  input :tagctl_uerr_ack_c5
  input :tagctl_cerr_ack_c5
  input :tagctl_int_ack_c5
  input :tagctl_st_req_c5
  input :tagctl_fwd_req_ret_c5
  input :sel_rdma_inval_vec_c5
  input :tagctl_rdma_wr_comp_c4
  input :tagctl_store_inst_c5
  input :tagctl_fwd_req_ld_c6
  input :tagctl_rmo_st_ack_c5
  input :tagctl_inst_mb_c5
  input :tagctl_hit_c5
  input :arbctl_inst_l2data_vld_c6
  input :arbctl_inst_l2tag_vld_c6
  input :arbctl_inst_l2vuad_vld_c6
  input :arbctl_csr_rd_en_c7
  input :lkup_bank_ena_dcd_c4, width: 4
  input :lkup_bank_ena_icd_c4, width: 4
  input :rst_tri_en
  input :sehold
  input :cpx_sctag_grant_cx, width: 8
  input :arst_l
  input :grst_l
  input :si
  input :se
  input :rclk

  wire :int_bcast_c5
  wire :int_bcast_c6
  wire :dec_cpu_c5, width: 8
  wire :dec_cpu_c6, width: 8
  wire :dec_cpu_c7, width: 8
  wire :sel_stinv_req_c5
  wire :sel_stinv_req_c6
  wire :sel_inv_vec_c5
  wire :sel_inv_vec_c6
  wire :sel_dec_vec_c5
  wire :sel_dec_vec_c5_d1
  wire :sel_dec_vec_c6
  wire :sel_dec_vec_c6_d1
  wire :inval_vec_c6, width: 8
  wire :sel_req_out_c6, width: 4
  wire :req_out_c6, width: 8
  wire :req_out_c7, width: 8
  wire :imiss1_out_c6
  wire :imiss1_out_c7
  wire :imiss1_out_c8
  wire :imiss2_out_c6
  wire :imiss2_out_c7
  wire :imiss2_req_vec_c6, width: 8
  wire :imiss2_req_vec_c7, width: 8
  wire :c6_req_vld
  wire :c7_req_vld
  wire :sel_c7_req
  wire :sel_c7_req_d1
  wire :old_req_vld_d1
  wire :oq_count_nonzero_d1
  wire :mux1_sel_c7_req
  wire :mux1_sel_dec_vec_c6
  wire :mux1_sel_def_c6
  wire :mux1_sel_dec_vec_c7
  wire :imiss1_to_xbar_tmp_c6
  wire :imiss2_to_xbar_tmp_c6, width: 8
  wire :mux2_sel_inv_vec_c6
  wire :oq_count_nonzero
  wire :mux3_sel_oq_req
  wire :imiss1_oq_or_pipe
  wire :sel_old_req
  wire :imiss1_to_xbarq_c6
  wire :imiss1_to_xbarq_c7
  wire :imiss2_from_oq, width: 8
  wire :imiss2_oq_or_pipe, width: 8
  wire :req_to_xbarq_c6, width: 8
  wire :req_to_xbarq_c7, width: 8
  wire :imiss2_to_xbarq_c6, width: 8
  wire :imiss2_to_xbarq_c7, width: 8
  wire :mux2_req_vec_c6, width: 8
  wire :mux3_req_vec_c6, width: 8
  wire :mux1_req_vec_c6, width: 8
  wire :oq_count_p, width: 5
  wire :bcast_st_req_c6, width: 8
  wire :bcast_inval_req_c6, width: 8
  wire :bcast_req_c6
  wire :bcast_req_c7
  wire :bcast_req_pipe
  wire :bcast_req_oq_or_pipe
  wire :bcast_to_xbar_c6
  wire :bcast_to_xbar_c7
  wire :bcast_req_xbarqfull_c6, width: 8
  wire :req_to_que_in_xbarq_c7, width: 8
  wire :allow_new_req_bcast
  wire :allow_old_req_bcast
  wire :allow_req_c6
  wire :allow_req_c7
  wire :que_in_xbarq_c7, width: 8
  wire :old_req_vld
  wire :load_ret, width: 4
  wire :stack_ret, width: 4
  wire :imiss_err_or_int_rqtyp_c7, width: 4
  wire :st_req_c6
  wire :st_req_c7
  wire :int_req_sel_c7
  wire :fwd_req_ret_c6
  wire :int_ack_c6
  wire :int_ack_c7
  wire :ld_hit_c6
  wire :ld_hit_c7
  wire :strld_inst_c7
  wire :atm_inst_c7
  wire :strst_ack_c6
  wire :uerr_ack_c6
  wire :uerr_ack_c7
  wire :cerr_ack_c6
  wire :cerr_ack_c7
  wire :imiss_req_sel_c7
  wire :err_req_sel_c7
  wire :sel_evict_vec_c7
  wire :imiss_err_or_int_sel_c7
  wire :sel_st_ack_c7
  wire :sel_ld_ret_c7
  wire :rqtyp_rtn_c7, width: 4
  wire :inc_wr_ptr
  wire :inc_wr_ptr_d1
  wire :inc_rd_ptr
  wire :inc_rd_ptr_d1
  wire :wr_word_line, width: 16
  wire :rd_word_line, width: 16
  wire :enc_wr_ptr, width: 4
  wire :enc_rd_ptr, width: 4
  wire :enc_wr_ptr_d1, width: 4
  wire :enc_rd_ptr_d1, width: 4
  wire :wr_ptr, width: 16
  wire :wr_ptr_d1, width: 16
  wire :wr_ptr_lsby1, width: 16
  wire :wr_ptr0_n
  wire :wr_ptr0_n_d1
  wire :rd_ptr, width: 16
  wire :rd_ptr_d1, width: 16
  wire :rd_ptr_lsby1, width: 16
  wire :rd_ptr0_n
  wire :rd_ptr0_n_d1
  wire :sel_count_inc
  wire :sel_count_dec
  wire :sel_count_def
  wire :oq_count_plus_1, width: 5
  wire :oq_count_minus_1, width: 5
  wire :oq_count_reset_p, width: 5
  wire :oq_count_d1, width: 5
  wire :oq_count_plus_1_d1, width: 5
  wire :oq_count_minus_1_d1, width: 5
  wire :oqctl_full_px1
  wire :oq0_out, width: 12
  wire :oq1_out, width: 12
  wire :oq2_out, width: 12
  wire :oq3_out, width: 12
  wire :oq4_out, width: 12
  wire :oq5_out, width: 12
  wire :oq6_out, width: 12
  wire :oq7_out, width: 12
  wire :oq8_out, width: 12
  wire :oq9_out, width: 12
  wire :oq10_out, width: 12
  wire :oq11_out, width: 12
  wire :oq12_out, width: 12
  wire :oq13_out, width: 12
  wire :oq14_out, width: 12
  wire :oq15_out, width: 12
  wire :oq_rd_out, width: 8
  wire :imiss1_rd_out
  wire :imiss2_rd_out
  wire :oq_bcast_out
  wire :xbar0_cnt, width: 2
  wire :xbar0_cnt_p, width: 2
  wire :xbar0_cnt_plus1, width: 2
  wire :xbar0_cnt_minus1, width: 2
  wire :xbar1_cnt, width: 2
  wire :xbar1_cnt_p, width: 2
  wire :xbar1_cnt_plus1, width: 2
  wire :xbar1_cnt_minus1, width: 2
  wire :xbar2_cnt, width: 2
  wire :xbar2_cnt_p, width: 2
  wire :xbar2_cnt_plus1, width: 2
  wire :xbar2_cnt_minus1, width: 2
  wire :xbar3_cnt, width: 2
  wire :xbar3_cnt_p, width: 2
  wire :xbar3_cnt_plus1, width: 2
  wire :xbar3_cnt_minus1, width: 2
  wire :xbar4_cnt, width: 2
  wire :xbar4_cnt_p, width: 2
  wire :xbar4_cnt_plus1, width: 2
  wire :xbar4_cnt_minus1, width: 2
  wire :xbar5_cnt, width: 2
  wire :xbar5_cnt_p, width: 2
  wire :xbar5_cnt_plus1, width: 2
  wire :xbar5_cnt_minus1, width: 2
  wire :xbar6_cnt, width: 2
  wire :xbar6_cnt_p, width: 2
  wire :xbar6_cnt_plus1, width: 2
  wire :xbar6_cnt_minus1, width: 2
  wire :xbar7_cnt, width: 2
  wire :xbar7_cnt_p, width: 2
  wire :xbar7_cnt_plus1, width: 2
  wire :xbar7_cnt_minus1, width: 2
  wire :xbarq_full, width: 8
  wire :xbarq_cnt1, width: 8
  wire :inc_xbar_cnt, width: 8
  wire :dec_xbar_cnt, width: 8
  wire :nochange_xbar_cnt, width: 8
  wire :change_xbar_cnt, width: 8
  wire :oq_out_bit7, width: 16
  wire :oq_out_bit6, width: 16
  wire :oq_out_bit5, width: 16
  wire :oq_out_bit4, width: 16
  wire :oq_out_bit3, width: 16
  wire :oq_out_bit2, width: 16
  wire :oq_out_bit1, width: 16
  wire :oq_out_bit0, width: 16
  wire :imiss1_oq_out, width: 16
  wire :imiss2_oq_out, width: 16
  wire :bcast_oq_out, width: 16
  wire :evict_inv_vec, width: 8
  wire :rdma_oq_out, width: 16
  wire :oq_rdma_out
  wire :rdma_inv_c6
  wire :rdma_inv_c7
  wire :rdma_to_xbar_tmp_c6
  wire :rdma_oq_or_pipe
  wire :rdma_to_xbarq_c6
  wire :rdma_to_xbarq_c7
  wire :rdma_wr_comp_c5
  wire :dir_hit_c6
  wire :ack_idle_state_in_l
  wire :ack_idle_state_l
  wire :oqctl_st_complete_c6
  wire :rdma_state_in, width: 3
  wire :rdma_state, width: 3
  wire :rdma_req_sent_c7
  wire :oqctl_prev_data_c7
  wire :oqctl_sel_oq_c7
  wire :oqctl_sel_old_req_c7
  wire :oqctl_sel_inval_c6
  wire :store_inst_c6
  wire :store_inst_c7
  wire :diag_data_sel_c7
  wire :diag_tag_sel_c7
  wire :diag_vuad_sel_c7
  wire :diag_lddata_sel_c7
  wire :diag_ldtag_sel_c7
  wire :diag_ldvuad_sel_c7
  wire :diag_lddata_sel_c8
  wire :diag_ldtag_sel_c8
  wire :diag_ldvuad_sel_c8
  wire :diag_def_sel_c7
  wire :diag_def_sel_c8
  wire :fwd_req_vld_ld_c7
  wire :oqctl_sel_inval_c7
  wire :csr_reg_rd_en_c8
  wire :sel_old_data_c7
  wire :cpuid_c5, width: 3
  wire :inst_cpuid_c6, width: 3
  wire :dec_cpuid_c6, width: 7
  wire :dec_cpuid_c5, width: 7
  wire :lkup_bank_ena_dcd_c5, width: 4
  wire :lkup_bank_ena_icd_c5, width: 4
  wire :mux_vec_sel_c5, width: 4
  wire :mux_vec_sel_c6_unqual, width: 4
  wire :pf_inst_c6
  wire :pf_inst_c7
  wire :rmo_st_c6
  wire :rmo_st_c7
  wire :l2_miss_c5
  wire :l2_miss_c6
  wire :l2_miss_c7
  wire :enc_wr_ptr_d2, width: 4
  wire :inc_wr_ptr_d2
  wire :dbb_rst_l
  wire :inc_rd_ptr_d1_1
  wire :inc_rd_ptr_d1_2
  wire :inc_wr_ptr_d1_1
  wire :inc_wr_ptr_d1_2
  wire :st_ack_c6
  wire :st_ack_c7
  wire :oq_count_15_p
  wire :oq_count_15_d1
  wire :oq_count_16_p
  wire :oq_count_16_d1
  wire :wr_wl_disable
  wire :reset_flop_si
  wire :ff_int_bcast_c6_si
  wire :ff_dec_cpu_c6_q, width: 8
  wire :ff_dec_cpu_c6_si, width: 8
  wire :ff_dec_cpu_c7_q, width: 8
  wire :ff_dec_cpu_c7_si, width: 8
  wire :ff_sel_dec_vec_c7_si
  wire :ff_diag_acc_c8_si
  wire :ff_sel_stinv_req_c6_si
  wire :ff_sel_inv_vec_c6_si
  wire :ff_sel_dec_vec_c5_d1_si
  wire :mux_req_out_c6_dout, width: 8
  wire :mux_req_out_c6_in3, width: 8
  wire :mux_req_out_c6_sel0
  wire :mux_req_out_c6_sel1
  wire :mux_req_out_c6_sel2
  wire :mux_req_out_c6_sel3
  wire :ff_req_out_c7_q, width: 8
  wire :ff_req_out_c7_si, width: 8
  wire :ff_imiss1_out_c6_si
  wire :ff_imiss1_out_c7_si
  wire :ff_imiss1_out_c8_si
  wire :ff_imiss2_req_vec_c7_q, width: 8
  wire :ff_imiss2_req_vec_c7_si, width: 8
  wire :ff_c6_req_vld_si
  wire :ff_sel_c7_req_d1_si
  wire :mux_mux1_req_vec_c6_dout, width: 8
  wire :mux_mux1_req_vec_c6_in3, width: 8
  wire :mux_mux1_imiss1_c6_sel0
  wire :mux_mux1_imiss2_c6_dout, width: 8
  wire :mux_mux1_imiss2_c6_sel0
  wire :ff_rdma_inv_c7_si
  wire :mux_mux1_rdma_c6_sel0
  wire :mux_mux2_req_c6_dout, width: 8
  wire :mux_mux2_req_c6_sel0
  wire :mux_mux3_req_vec_c6_dout, width: 8
  wire :mux_mux3_req_vec_c6_sel0
  wire :mux_imiss1_oq_or_pipe_sel0
  wire :mux_rdma_oq_or_pipe_sel0
  wire :mux_imiss2_oq_or_pipe_dout, width: 8
  wire :mux_imiss2_oq_or_pipe_sel0
  wire :mux_req_to_xbar_c6_dout, width: 8
  wire :mux_req_to_xbar_c6_sel1
  wire :ff_xbar_req_c7_q, width: 8
  wire :ff_xbar_req_c7_si, width: 8
  wire :mux_imiss1_to_xbar_c6_sel1
  wire :ff_imiss1_to_xbarq_c7_si
  wire :mux_rdma_to_xbar_c6_sel1
  wire :ff_rdma_to_xbarq_c7_si
  wire :mux_imiss2_to_xbar_c6_dout, width: 8
  wire :mux_imiss2_to_xbar_c6_sel1
  wire :ff_imiss2_to_xbarq_c7_q, width: 8
  wire :ff_imiss2_to_xbarq_c7_si, width: 8
  wire :ff_bcast_req_c6_si
  wire :mux_bcast_req_pipe_sel1
  wire :mux_bcast_req_oq_or_pipe_sel0
  wire :mux_bcast_to_xbar_c6_sel1
  wire :ff_bcast_to_xbar_c7_si
  wire :mux_allow_req_c6_sel1
  wire :ff_allow_req_c7_si
  wire :ff_fwd_req_ret_c6_si
  wire :ff_fwd_req_ret_c7_si
  wire :ff_int_ack_c6_si
  wire :ff_int_ack_c7_si
  wire :ff_ld_hit_c6_si
  wire :ff_ld_hit_c7_si
  wire :ff_st_req_c6_si
  wire :ff_st_req_c7_si
  wire :ff_strst_ack_c6_si
  wire :ff_strst_ack_c7_si
  wire :ff_rmo_st_c6_si
  wire :ff_rmo_st_c7_si
  wire :ff_sel_inv_vec_c7_si
  wire :ff_uerr_ack_c6_si
  wire :ff_uerr_ack_c7_si
  wire :ff_st_ack_c6_si
  wire :ff_st_ack_c7_si
  wire :ff_cerr_ack_c6_si
  wire :ff_cerr_ack_c7_si
  wire :ff_strld_inst_c7_si
  wire :ff_atm_inst_c7_si
  wire :ff_l2_miss_c6_si
  wire :ff_l2_miss_c7_si
  wire :ff_pf_inst_c6_si
  wire :ff_pf_inst_c7_si
  wire :mux_load_ret_dout, width: 4
  wire :mux_load_ret_in0, width: 4
  wire :mux_load_ret_in1, width: 4
  wire :mux_load_ret_sel0
  wire :mux_stack_ret_dout, width: 4
  wire :mux_stack_ret_in0, width: 4
  wire :mux_stack_ret_in1, width: 4
  wire :mux_stack_ret_sel0
  wire :mux_imiss_err_or_intreq_c5_dout, width: 4
  wire :mux_imiss_err_or_intreq_c5_in0, width: 4
  wire :mux_imiss_err_or_intreq_c5_in1, width: 4
  wire :mux_imiss_err_or_intreq_c5_in2, width: 4
  wire :mux_req_type_c7_dout, width: 4
  wire :mux_req_type_c7_in2, width: 4
  wire :ff_inc_wr_ptr_d1_si
  wire :ff_inc_wr_ptr_d1_1_si
  wire :ff_inc_wr_ptr_d1_2_si
  wire :ff_enc_wr_ptr_d1_q, width: 4
  wire :ff_enc_wr_ptr_d1_si, width: 4
  wire :mux_wr_ptr_dout, width: 16
  wire :mux_wr_ptr_sel1
  wire :ff_wr_ptr15to1_d1_din, width: 15
  wire :ff_wr_ptr15to1_d1_q, width: 15
  wire :ff_wr_ptr15to1_d1_si, width: 15
  wire :ff_wr_ptr0_d1_si
  wire :ff_inc_rd_ptr_d1_si
  wire :ff_inc_rd_ptr_d1_1_si
  wire :ff_inc_rd_ptr_d1_2_si
  wire :mux_rd_ptr_dout, width: 16
  wire :mux_rd_ptr_sel1
  wire :ff_rd_ptr15to1_d1_din, width: 15
  wire :ff_rd_ptr15to1_d1_q, width: 15
  wire :ff_rd_ptr15to1_d1_si, width: 15
  wire :ff_rd_ptr0_d1_si
  wire :ff_enc_wr_ptr_d2_q, width: 4
  wire :ff_enc_wr_ptr_d2_si, width: 4
  wire :ff_enc_rd_ptr_d1_q, width: 4
  wire :ff_enc_rd_ptr_d1_si, width: 4
  wire :ff_inc_wr_ptr_d2_si
  wire :ff_oq_cnt_d1_q, width: 5
  wire :ff_oq_cnt_d1_si, width: 5
  wire :ff_oq_cnt_plus1_d1_q, width: 5
  wire :ff_oq_cnt_plus1_d1_si, width: 5
  wire :ff_oq_cnt_minus1_d1_q, width: 5
  wire :ff_oq_cnt_minus1_d1_si, width: 5
  wire :mux_oq_count_dout, width: 5
  wire :ff_oq_count_15_d1_si
  wire :ff_oq_count_16_d1_si
  wire :ff_oqctl_arbctl_full_px2_si
  wire :ff_oq_count_nonzero_d1_si
  wire :ff_old_req_vld_d1_si
  wire :ff_oq0_out_din, width: 12
  wire :ff_oq0_out_en
  wire :ff_oq0_out_q, width: 12
  wire :ff_oq0_out_si, width: 12
  wire :ff_oq1_out_din, width: 12
  wire :ff_oq1_out_en
  wire :ff_oq1_out_q, width: 12
  wire :ff_oq1_out_si, width: 12
  wire :ff_oq2_out_din, width: 12
  wire :ff_oq2_out_en
  wire :ff_oq2_out_q, width: 12
  wire :ff_oq2_out_si, width: 12
  wire :ff_oq3_out_din, width: 12
  wire :ff_oq3_out_en
  wire :ff_oq3_out_q, width: 12
  wire :ff_oq3_out_si, width: 12
  wire :ff_oq4_out_din, width: 12
  wire :ff_oq4_out_en
  wire :ff_oq4_out_q, width: 12
  wire :ff_oq4_out_si, width: 12
  wire :ff_oq5_out_din, width: 12
  wire :ff_oq5_out_en
  wire :ff_oq5_out_q, width: 12
  wire :ff_oq5_out_si, width: 12
  wire :ff_oq6_out_din, width: 12
  wire :ff_oq6_out_en
  wire :ff_oq6_out_q, width: 12
  wire :ff_oq6_out_si, width: 12
  wire :ff_oq7_out_din, width: 12
  wire :ff_oq7_out_en
  wire :ff_oq7_out_q, width: 12
  wire :ff_oq7_out_si, width: 12
  wire :ff_oq8_out_din, width: 12
  wire :ff_oq8_out_en
  wire :ff_oq8_out_q, width: 12
  wire :ff_oq8_out_si, width: 12
  wire :ff_oq9_out_din, width: 12
  wire :ff_oq9_out_en
  wire :ff_oq9_out_q, width: 12
  wire :ff_oq9_out_si, width: 12
  wire :ff_oq10_out_din, width: 12
  wire :ff_oq10_out_en
  wire :ff_oq10_out_q, width: 12
  wire :ff_oq10_out_si, width: 12
  wire :ff_oq11_out_din, width: 12
  wire :ff_oq11_out_en
  wire :ff_oq11_out_q, width: 12
  wire :ff_oq11_out_si, width: 12
  wire :ff_oq12_out_din, width: 12
  wire :ff_oq12_out_en
  wire :ff_oq12_out_q, width: 12
  wire :ff_oq12_out_si, width: 12
  wire :ff_oq13_out_din, width: 12
  wire :ff_oq13_out_en
  wire :ff_oq13_out_q, width: 12
  wire :ff_oq13_out_si, width: 12
  wire :ff_oq14_out_din, width: 12
  wire :ff_oq14_out_en
  wire :ff_oq14_out_q, width: 12
  wire :ff_oq14_out_si, width: 12
  wire :ff_oq15_out_din, width: 12
  wire :ff_oq15_out_en
  wire :ff_oq15_out_q, width: 12
  wire :ff_oq15_out_si, width: 12
  wire :mux_xbar0_cnt_dout, width: 2
  wire :mux_xbar0_cnt_sel0
  wire :mux_xbar0_cnt_sel1
  wire :ff_xbar0_en
  wire :ff_xbar0_q, width: 2
  wire :ff_xbar0_si, width: 2
  wire :mux_xbar1_cnt_dout, width: 2
  wire :mux_xbar1_cnt_sel0
  wire :mux_xbar1_cnt_sel1
  wire :ff_xbar1_en
  wire :ff_xbar1_q, width: 2
  wire :ff_xbar1_si, width: 2
  wire :mux_xbar2_cnt_dout, width: 2
  wire :mux_xbar2_cnt_sel0
  wire :mux_xbar2_cnt_sel1
  wire :ff_xbar2_en
  wire :ff_xbar2_q, width: 2
  wire :ff_xbar2_si, width: 2
  wire :mux_xbar3_cnt_dout, width: 2
  wire :mux_xbar3_cnt_sel0
  wire :mux_xbar3_cnt_sel1
  wire :ff_xbar3_en
  wire :ff_xbar3_q, width: 2
  wire :ff_xbar3_si, width: 2
  wire :mux_xbar4_cnt_dout, width: 2
  wire :mux_xbar4_cnt_sel0
  wire :mux_xbar4_cnt_sel1
  wire :ff_xbar4_en
  wire :ff_xbar4_q, width: 2
  wire :ff_xbar4_si, width: 2
  wire :mux_xbar5_cnt_dout, width: 2
  wire :mux_xbar5_cnt_sel0
  wire :mux_xbar5_cnt_sel1
  wire :ff_xbar5_en
  wire :ff_xbar5_q, width: 2
  wire :ff_xbar5_si, width: 2
  wire :mux_xbar6_cnt_dout, width: 2
  wire :mux_xbar6_cnt_sel0
  wire :mux_xbar6_cnt_sel1
  wire :ff_xbar6_en
  wire :ff_xbar6_q, width: 2
  wire :ff_xbar6_si, width: 2
  wire :mux_xbar7_cnt_dout, width: 2
  wire :mux_xbar7_cnt_sel0
  wire :mux_xbar7_cnt_sel1
  wire :ff_xbar7_en
  wire :ff_xbar7_q, width: 2
  wire :ff_xbar7_si, width: 2
  wire :ff_rdma_wr_comp_c5_si
  wire :ff_rdma_req_state_0_si
  wire :ff_rdma_state_din, width: 2
  wire :ff_rdma_state_q, width: 2
  wire :ff_rdma_state_si, width: 2
  wire :ff_oqctl_st_complete_c6_si
  wire :ff_store_inst_c6_si
  wire :ff_store_inst_c7_si
  wire :ff_csr_reg_rd_en_c8_si
  wire :ff_sel_inval_c7_si
  wire :ff_fwd_req_vld_ld_c7_si
  wire :ff_diag_data_sel_c7_si
  wire :ff_diag_lddata_sel_c8_si
  wire :ff_diag_tag_sel_c7_si
  wire :ff_diag_ldtag_sel_c8_si
  wire :ff_diag_vuad_sel_c7_si
  wire :ff_diag_ldvuad_sel_c8_si
  wire :ff_diag_def_sel_c8_si
  wire :ff_dirvec_cpuid_c6_q, width: 3
  wire :ff_dirvec_cpuid_c6_si, width: 3
  wire :mux_dirvec_cpuid_c5_dout, width: 3
  wire :mux_dirvec_cpuid_c5_sel0
  wire :ff_dec_cpuid_c6_q, width: 7
  wire :ff_dec_cpuid_c6_si, width: 7
  wire :ff_lkup_bank_ena_icd_c5_q, width: 4
  wire :ff_lkup_bank_ena_icd_c5_si, width: 4
  wire :ff_lkup_bank_ena_dcd_c5_q, width: 4
  wire :ff_lkup_bank_ena_dcd_c5_si, width: 4
  wire :ff_mux_vec_sel_c6_q, width: 4
  wire :ff_mux_vec_sel_c6_si, width: 4
  wire :dec_cpu_c5_0_0
  wire :dec_cpu_c5_1_1
  wire :dec_cpu_c5_2_2
  wire :dec_cpu_c5_3_3
  wire :dec_cpu_c5_4_4
  wire :dec_cpu_c5_5_5
  wire :dec_cpu_c5_6_6
  wire :dec_cpu_c5_7_7
  wire :sel_req_out_c6_1_1
  wire :sel_req_out_c6_2_2
  wire :sel_req_out_c6_3_3
  wire :oqctl_rqtyp_rtn_c7_0_0
  wire :oqctl_rqtyp_rtn_c7_1_1
  wire :oqctl_rqtyp_rtn_c7_2_2
  wire :oqctl_rqtyp_rtn_c7_3_3
  wire :enc_wr_ptr_0_0
  wire :enc_wr_ptr_1_1
  wire :enc_wr_ptr_2_2
  wire :enc_wr_ptr_3_3
  wire :wr_ptr_d1_0_0
  wire :enc_rd_ptr_0_0
  wire :enc_rd_ptr_1_1
  wire :enc_rd_ptr_2_2
  wire :enc_rd_ptr_3_3
  wire :rd_ptr_d1_0_0
  wire :oq_rd_out_0_0
  wire :oq_rd_out_1_1
  wire :oq_rd_out_2_2
  wire :oq_rd_out_3_3
  wire :oq_rd_out_4_4
  wire :oq_rd_out_5_5
  wire :oq_rd_out_6_6
  wire :oq_rd_out_7_7
  wire :xbarq_full_0_0
  wire :xbarq_full_1_1
  wire :xbarq_full_2_2
  wire :xbarq_full_3_3
  wire :xbarq_full_4_4
  wire :xbarq_full_5_5
  wire :xbarq_full_6_6
  wire :xbarq_full_7_7
  wire :xbarq_cnt1_0_0
  wire :xbarq_cnt1_1_1
  wire :xbarq_cnt1_2_2
  wire :xbarq_cnt1_3_3
  wire :xbarq_cnt1_4_4
  wire :xbarq_cnt1_5_5
  wire :xbarq_cnt1_6_6
  wire :xbarq_cnt1_7_7
  wire :inc_xbar_cnt_0_0
  wire :inc_xbar_cnt_1_1
  wire :inc_xbar_cnt_2_2
  wire :inc_xbar_cnt_3_3
  wire :inc_xbar_cnt_4_4
  wire :inc_xbar_cnt_5_5
  wire :inc_xbar_cnt_6_6
  wire :inc_xbar_cnt_7_7
  wire :dec_xbar_cnt_0_0
  wire :dec_xbar_cnt_1_1
  wire :dec_xbar_cnt_2_2
  wire :dec_xbar_cnt_3_3
  wire :dec_xbar_cnt_4_4
  wire :dec_xbar_cnt_5_5
  wire :dec_xbar_cnt_6_6
  wire :dec_xbar_cnt_7_7
  wire :nochange_xbar_cnt_0_0
  wire :nochange_xbar_cnt_1_1
  wire :nochange_xbar_cnt_2_2
  wire :nochange_xbar_cnt_3_3
  wire :nochange_xbar_cnt_4_4
  wire :nochange_xbar_cnt_5_5
  wire :nochange_xbar_cnt_6_6
  wire :nochange_xbar_cnt_7_7
  wire :change_xbar_cnt_0_0
  wire :change_xbar_cnt_1_1
  wire :change_xbar_cnt_2_2
  wire :change_xbar_cnt_3_3
  wire :change_xbar_cnt_4_4
  wire :change_xbar_cnt_5_5
  wire :change_xbar_cnt_6_6
  wire :change_xbar_cnt_7_7
  wire :rdma_state_in_0_0
  wire :rdma_state_in_1_1
  wire :rdma_state_in_2_2
  wire :rdma_state_0_0
  wire :mux1_sel_data_c7_0_0
  wire :mux1_sel_data_c7_1_1
  wire :mux1_sel_data_c7_2_2
  wire :mux1_sel_data_c7_3_3
  wire :out_mux1_sel_c7_2_2
  wire :out_mux2_sel_c7_1_1
  wire :out_mux2_sel_c7_2_2
  wire :dec_cpuid_c5_0_0
  wire :dec_cpuid_c5_1_1
  wire :dec_cpuid_c5_2_2
  wire :dec_cpuid_c5_3_3
  wire :dec_cpuid_c5_4_4
  wire :dec_cpuid_c5_5_5
  wire :dec_cpuid_c5_6_6
  wire :sel_mux1_c6_0_0
  wire :sel_mux1_c6_1_1
  wire :sel_mux1_c6_2_2
  wire :sel_mux1_c6_3_3
  wire :sel_mux2_c6_0_0
  wire :sel_mux2_c6_1_1
  wire :sel_mux2_c6_2_2
  wire :sel_mux2_c6_3_3
  wire :mux_vec_sel_c5_0_0
  wire :mux_vec_sel_c5_1_1
  wire :mux_vec_sel_c5_2_2
  wire :mux_vec_sel_c5_3_3
  wire :mux_vec_sel_c6_0_0
  wire :mux_vec_sel_c6_1_1
  wire :mux_vec_sel_c6_2_2
  wire :mux_vec_sel_c6_3_3

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_int_bcast_c6, DffS0, SIZE: 1
  port :int_bcast_c5 => [:ff_int_bcast_c6, :din]
  port :rclk => [:ff_int_bcast_c6, :clk]
  port [:ff_int_bcast_c6, :q] => :int_bcast_c6
  port :se => [:ff_int_bcast_c6, :se]
  port :ff_int_bcast_c6_si => [:ff_int_bcast_c6, :si]

  instance :ff_dec_cpu_c6, DffS99, SIZE: 8
  port :dec_cpu_c5 => [:ff_dec_cpu_c6, :din]
  port :rclk => [:ff_dec_cpu_c6, :clk]
  port [:ff_dec_cpu_c6, :q] => :ff_dec_cpu_c6_q
  port :se => [:ff_dec_cpu_c6, :se]
  port :ff_dec_cpu_c6_si => [:ff_dec_cpu_c6, :si]

  instance :ff_dec_cpu_c7, DffS99, SIZE: 8
  port :dec_cpu_c6 => [:ff_dec_cpu_c7, :din]
  port :rclk => [:ff_dec_cpu_c7, :clk]
  port [:ff_dec_cpu_c7, :q] => :ff_dec_cpu_c7_q
  port :se => [:ff_dec_cpu_c7, :se]
  port :ff_dec_cpu_c7_si => [:ff_dec_cpu_c7, :si]

  instance :ff_sel_dec_vec_c7, DffS0, SIZE: 1
  port :sel_dec_vec_c6 => [:ff_sel_dec_vec_c7, :din]
  port :rclk => [:ff_sel_dec_vec_c7, :clk]
  port [:ff_sel_dec_vec_c7, :q] => :sel_dec_vec_c6_d1
  port :se => [:ff_sel_dec_vec_c7, :se]
  port :ff_sel_dec_vec_c7_si => [:ff_sel_dec_vec_c7, :si]

  instance :ff_diag_acc_c8, DffS0, SIZE: 1
  port :sel_dec_vec_c6_d1 => [:ff_diag_acc_c8, :din]
  port :rclk => [:ff_diag_acc_c8, :clk]
  port [:ff_diag_acc_c8, :q] => :oqctl_diag_acc_c8
  port :se => [:ff_diag_acc_c8, :se]
  port :ff_diag_acc_c8_si => [:ff_diag_acc_c8, :si]

  instance :ff_sel_stinv_req_c6, DffS0, SIZE: 1
  port :sel_stinv_req_c5 => [:ff_sel_stinv_req_c6, :din]
  port :rclk => [:ff_sel_stinv_req_c6, :clk]
  port [:ff_sel_stinv_req_c6, :q] => :sel_stinv_req_c6
  port :se => [:ff_sel_stinv_req_c6, :se]
  port :ff_sel_stinv_req_c6_si => [:ff_sel_stinv_req_c6, :si]

  instance :ff_sel_inv_vec_c6, DffS0, SIZE: 1
  port :sel_inv_vec_c5 => [:ff_sel_inv_vec_c6, :din]
  port :rclk => [:ff_sel_inv_vec_c6, :clk]
  port [:ff_sel_inv_vec_c6, :q] => :sel_inv_vec_c6
  port :se => [:ff_sel_inv_vec_c6, :se]
  port :ff_sel_inv_vec_c6_si => [:ff_sel_inv_vec_c6, :si]

  instance :ff_sel_dec_vec_c5_d1, DffS0, SIZE: 1
  port :sel_dec_vec_c5 => [:ff_sel_dec_vec_c5_d1, :din]
  port :rclk => [:ff_sel_dec_vec_c5_d1, :clk]
  port [:ff_sel_dec_vec_c5_d1, :q] => :sel_dec_vec_c5_d1
  port :se => [:ff_sel_dec_vec_c5_d1, :se]
  port :ff_sel_dec_vec_c5_d1_si => [:ff_sel_dec_vec_c5_d1, :si]

  instance :mux_req_out_c6, Mux4ds139, SIZE: 8
  port [:mux_req_out_c6, :dout] => :mux_req_out_c6_dout
  port :dec_cpu_c6 => [:mux_req_out_c6, :in0]
  port :dec_cpu_c7 => [:mux_req_out_c6, :in1]
  port :inval_vec_c6 => [:mux_req_out_c6, :in2]
  port :mux_req_out_c6_in3 => [:mux_req_out_c6, :in3]
  port :mux_req_out_c6_sel0 => [:mux_req_out_c6, :sel0]
  port :mux_req_out_c6_sel1 => [:mux_req_out_c6, :sel1]
  port :mux_req_out_c6_sel2 => [:mux_req_out_c6, :sel2]
  port :mux_req_out_c6_sel3 => [:mux_req_out_c6, :sel3]

  instance :ff_req_out_c7, DffS99, SIZE: 8
  port :req_out_c6 => [:ff_req_out_c7, :din]
  port :rclk => [:ff_req_out_c7, :clk]
  port [:ff_req_out_c7, :q] => :ff_req_out_c7_q
  port :se => [:ff_req_out_c7, :se]
  port :ff_req_out_c7_si => [:ff_req_out_c7, :si]

  instance :ff_imiss1_out_c6, DffS0, SIZE: 1
  port :tagctl_imiss_hit_c5 => [:ff_imiss1_out_c6, :din]
  port :rclk => [:ff_imiss1_out_c6, :clk]
  port [:ff_imiss1_out_c6, :q] => :imiss1_out_c6
  port :se => [:ff_imiss1_out_c6, :se]
  port :ff_imiss1_out_c6_si => [:ff_imiss1_out_c6, :si]

  instance :ff_imiss1_out_c7, DffS0, SIZE: 1
  port :imiss1_out_c6 => [:ff_imiss1_out_c7, :din]
  port :rclk => [:ff_imiss1_out_c7, :clk]
  port [:ff_imiss1_out_c7, :q] => :imiss1_out_c7
  port :se => [:ff_imiss1_out_c7, :se]
  port :ff_imiss1_out_c7_si => [:ff_imiss1_out_c7, :si]

  instance :ff_imiss1_out_c8, DffS0, SIZE: 1
  port :imiss1_out_c7 => [:ff_imiss1_out_c8, :din]
  port :rclk => [:ff_imiss1_out_c8, :clk]
  port [:ff_imiss1_out_c8, :q] => :imiss1_out_c8
  port :se => [:ff_imiss1_out_c8, :se]
  port :ff_imiss1_out_c8_si => [:ff_imiss1_out_c8, :si]

  instance :ff_imiss2_req_vec_c7, DffS99, SIZE: 8
  port :imiss2_req_vec_c6 => [:ff_imiss2_req_vec_c7, :din]
  port :rclk => [:ff_imiss2_req_vec_c7, :clk]
  port [:ff_imiss2_req_vec_c7, :q] => :ff_imiss2_req_vec_c7_q
  port :se => [:ff_imiss2_req_vec_c7, :se]
  port :ff_imiss2_req_vec_c7_si => [:ff_imiss2_req_vec_c7, :si]

  instance :ff_c6_req_vld, DffS0, SIZE: 1
  port :c6_req_vld => [:ff_c6_req_vld, :din]
  port :rclk => [:ff_c6_req_vld, :clk]
  port [:ff_c6_req_vld, :q] => :c7_req_vld
  port :se => [:ff_c6_req_vld, :se]
  port :ff_c6_req_vld_si => [:ff_c6_req_vld, :si]

  instance :ff_sel_c7_req_d1, DffS0, SIZE: 1
  port :sel_c7_req => [:ff_sel_c7_req_d1, :din]
  port :rclk => [:ff_sel_c7_req_d1, :clk]
  port [:ff_sel_c7_req_d1, :q] => :sel_c7_req_d1
  port :se => [:ff_sel_c7_req_d1, :se]
  port :ff_sel_c7_req_d1_si => [:ff_sel_c7_req_d1, :si]

  instance :mux_mux1_req_vec_c6, Mux4ds139, SIZE: 8
  port [:mux_mux1_req_vec_c6, :dout] => :mux_mux1_req_vec_c6_dout
  port :req_out_c7 => [:mux_mux1_req_vec_c6, :in0]
  port :dec_cpu_c6 => [:mux_mux1_req_vec_c6, :in1]
  port :dec_cpu_c7 => [:mux_mux1_req_vec_c6, :in2]
  port :mux_mux1_req_vec_c6_in3 => [:mux_mux1_req_vec_c6, :in3]
  port :mux1_sel_c7_req => [:mux_mux1_req_vec_c6, :sel0]
  port :mux1_sel_dec_vec_c6 => [:mux_mux1_req_vec_c6, :sel1]
  port :mux1_sel_dec_vec_c7 => [:mux_mux1_req_vec_c6, :sel2]
  port :mux1_sel_def_c6 => [:mux_mux1_req_vec_c6, :sel3]

  instance :mux_mux1_imiss1_c6, Mux2ds77, SIZE: 1
  port [:mux_mux1_imiss1_c6, :dout] => :imiss1_to_xbar_tmp_c6
  port :imiss1_out_c6 => [:mux_mux1_imiss1_c6, :in0]
  port :imiss1_out_c7 => [:mux_mux1_imiss1_c6, :in1]
  port :mux_mux1_imiss1_c6_sel0 => [:mux_mux1_imiss1_c6, :sel0]
  port :sel_c7_req => [:mux_mux1_imiss1_c6, :sel1]

  instance :mux_mux1_imiss2_c6, Mux2ds121, SIZE: 8
  port [:mux_mux1_imiss2_c6, :dout] => :mux_mux1_imiss2_c6_dout
  port :imiss2_req_vec_c6 => [:mux_mux1_imiss2_c6, :in0]
  port :imiss2_req_vec_c7 => [:mux_mux1_imiss2_c6, :in1]
  port :mux_mux1_imiss2_c6_sel0 => [:mux_mux1_imiss2_c6, :sel0]
  port :sel_c7_req => [:mux_mux1_imiss2_c6, :sel1]

  instance :ff_rdma_inv_c7, DffS0, SIZE: 1
  port :rdma_inv_c6 => [:ff_rdma_inv_c7, :din]
  port :rclk => [:ff_rdma_inv_c7, :clk]
  port [:ff_rdma_inv_c7, :q] => :rdma_inv_c7
  port :se => [:ff_rdma_inv_c7, :se]
  port :ff_rdma_inv_c7_si => [:ff_rdma_inv_c7, :si]

  instance :mux_mux1_rdma_c6, Mux2ds77, SIZE: 1
  port [:mux_mux1_rdma_c6, :dout] => :rdma_to_xbar_tmp_c6
  port :rdma_inv_c6 => [:mux_mux1_rdma_c6, :in0]
  port :rdma_inv_c7 => [:mux_mux1_rdma_c6, :in1]
  port :mux_mux1_rdma_c6_sel0 => [:mux_mux1_rdma_c6, :sel0]
  port :sel_c7_req => [:mux_mux1_rdma_c6, :sel1]

  instance :mux_mux2_req_c6, Mux2ds121, SIZE: 8
  port [:mux_mux2_req_c6, :dout] => :mux_mux2_req_c6_dout
  port :mux1_req_vec_c6 => [:mux_mux2_req_c6, :in0]
  port :inval_vec_c6 => [:mux_mux2_req_c6, :in1]
  port :mux_mux2_req_c6_sel0 => [:mux_mux2_req_c6, :sel0]
  port :mux2_sel_inv_vec_c6 => [:mux_mux2_req_c6, :sel1]

  instance :mux_mux3_req_vec_c6, Mux2ds121, SIZE: 8
  port [:mux_mux3_req_vec_c6, :dout] => :mux_mux3_req_vec_c6_dout
  port :mux2_req_vec_c6 => [:mux_mux3_req_vec_c6, :in0]
  port :oq_rd_out => [:mux_mux3_req_vec_c6, :in1]
  port :mux_mux3_req_vec_c6_sel0 => [:mux_mux3_req_vec_c6, :sel0]
  port :mux3_sel_oq_req => [:mux_mux3_req_vec_c6, :sel1]

  instance :mux_imiss1_oq_or_pipe, Mux2ds77, SIZE: 1
  port [:mux_imiss1_oq_or_pipe, :dout] => :imiss1_oq_or_pipe
  port :imiss1_to_xbar_tmp_c6 => [:mux_imiss1_oq_or_pipe, :in0]
  port :imiss1_rd_out => [:mux_imiss1_oq_or_pipe, :in1]
  port :mux_imiss1_oq_or_pipe_sel0 => [:mux_imiss1_oq_or_pipe, :sel0]
  port :mux3_sel_oq_req => [:mux_imiss1_oq_or_pipe, :sel1]

  instance :mux_rdma_oq_or_pipe, Mux2ds77, SIZE: 1
  port [:mux_rdma_oq_or_pipe, :dout] => :rdma_oq_or_pipe
  port :rdma_to_xbar_tmp_c6 => [:mux_rdma_oq_or_pipe, :in0]
  port :oq_rdma_out => [:mux_rdma_oq_or_pipe, :in1]
  port :mux_rdma_oq_or_pipe_sel0 => [:mux_rdma_oq_or_pipe, :sel0]
  port :mux3_sel_oq_req => [:mux_rdma_oq_or_pipe, :sel1]

  instance :mux_imiss2_oq_or_pipe, Mux2ds121, SIZE: 8
  port [:mux_imiss2_oq_or_pipe, :dout] => :mux_imiss2_oq_or_pipe_dout
  port :imiss2_to_xbar_tmp_c6 => [:mux_imiss2_oq_or_pipe, :in0]
  port :imiss2_from_oq => [:mux_imiss2_oq_or_pipe, :in1]
  port :mux_imiss2_oq_or_pipe_sel0 => [:mux_imiss2_oq_or_pipe, :sel0]
  port :mux3_sel_oq_req => [:mux_imiss2_oq_or_pipe, :sel1]

  instance :mux_req_to_xbar_c6, Mux2ds121, SIZE: 8
  port [:mux_req_to_xbar_c6, :dout] => :mux_req_to_xbar_c6_dout
  port :req_to_xbarq_c7 => [:mux_req_to_xbar_c6, :in0]
  port :mux3_req_vec_c6 => [:mux_req_to_xbar_c6, :in1]
  port :sel_old_req => [:mux_req_to_xbar_c6, :sel0]
  port :mux_req_to_xbar_c6_sel1 => [:mux_req_to_xbar_c6, :sel1]

  instance :ff_xbar_req_c7, DffS99, SIZE: 8
  port :req_to_xbarq_c6 => [:ff_xbar_req_c7, :din]
  port :rclk => [:ff_xbar_req_c7, :clk]
  port [:ff_xbar_req_c7, :q] => :ff_xbar_req_c7_q
  port :se => [:ff_xbar_req_c7, :se]
  port :ff_xbar_req_c7_si => [:ff_xbar_req_c7, :si]

  instance :mux_imiss1_to_xbar_c6, Mux2ds77, SIZE: 1
  port [:mux_imiss1_to_xbar_c6, :dout] => :imiss1_to_xbarq_c6
  port :imiss1_to_xbarq_c7 => [:mux_imiss1_to_xbar_c6, :in0]
  port :imiss1_oq_or_pipe => [:mux_imiss1_to_xbar_c6, :in1]
  port :sel_old_req => [:mux_imiss1_to_xbar_c6, :sel0]
  port :mux_imiss1_to_xbar_c6_sel1 => [:mux_imiss1_to_xbar_c6, :sel1]

  instance :ff_imiss1_to_xbarq_c7, DffS0, SIZE: 1
  port :imiss1_to_xbarq_c6 => [:ff_imiss1_to_xbarq_c7, :din]
  port :rclk => [:ff_imiss1_to_xbarq_c7, :clk]
  port [:ff_imiss1_to_xbarq_c7, :q] => :imiss1_to_xbarq_c7
  port :se => [:ff_imiss1_to_xbarq_c7, :se]
  port :ff_imiss1_to_xbarq_c7_si => [:ff_imiss1_to_xbarq_c7, :si]

  instance :mux_rdma_to_xbar_c6, Mux2ds77, SIZE: 1
  port [:mux_rdma_to_xbar_c6, :dout] => :rdma_to_xbarq_c6
  port :rdma_to_xbarq_c7 => [:mux_rdma_to_xbar_c6, :in0]
  port :rdma_oq_or_pipe => [:mux_rdma_to_xbar_c6, :in1]
  port :sel_old_req => [:mux_rdma_to_xbar_c6, :sel0]
  port :mux_rdma_to_xbar_c6_sel1 => [:mux_rdma_to_xbar_c6, :sel1]

  instance :ff_rdma_to_xbarq_c7, DffS0, SIZE: 1
  port :rdma_to_xbarq_c6 => [:ff_rdma_to_xbarq_c7, :din]
  port :rclk => [:ff_rdma_to_xbarq_c7, :clk]
  port [:ff_rdma_to_xbarq_c7, :q] => :rdma_to_xbarq_c7
  port :se => [:ff_rdma_to_xbarq_c7, :se]
  port :ff_rdma_to_xbarq_c7_si => [:ff_rdma_to_xbarq_c7, :si]

  instance :mux_imiss2_to_xbar_c6, Mux2ds121, SIZE: 8
  port [:mux_imiss2_to_xbar_c6, :dout] => :mux_imiss2_to_xbar_c6_dout
  port :imiss2_to_xbarq_c7 => [:mux_imiss2_to_xbar_c6, :in0]
  port :imiss2_oq_or_pipe => [:mux_imiss2_to_xbar_c6, :in1]
  port :sel_old_req => [:mux_imiss2_to_xbar_c6, :sel0]
  port :mux_imiss2_to_xbar_c6_sel1 => [:mux_imiss2_to_xbar_c6, :sel1]

  instance :ff_imiss2_to_xbarq_c7, DffS99, SIZE: 8
  port :imiss2_to_xbarq_c6 => [:ff_imiss2_to_xbarq_c7, :din]
  port :rclk => [:ff_imiss2_to_xbarq_c7, :clk]
  port [:ff_imiss2_to_xbarq_c7, :q] => :ff_imiss2_to_xbarq_c7_q
  port :se => [:ff_imiss2_to_xbarq_c7, :se]
  port :ff_imiss2_to_xbarq_c7_si => [:ff_imiss2_to_xbarq_c7, :si]

  instance :ff_bcast_req_c6, DffS0, SIZE: 1
  port :bcast_req_c6 => [:ff_bcast_req_c6, :din]
  port :rclk => [:ff_bcast_req_c6, :clk]
  port [:ff_bcast_req_c6, :q] => :bcast_req_c7
  port :se => [:ff_bcast_req_c6, :se]
  port :ff_bcast_req_c6_si => [:ff_bcast_req_c6, :si]

  instance :mux_bcast_req_pipe, Mux2ds77, SIZE: 1
  port [:mux_bcast_req_pipe, :dout] => :bcast_req_pipe
  port :bcast_req_c7 => [:mux_bcast_req_pipe, :in0]
  port :bcast_req_c6 => [:mux_bcast_req_pipe, :in1]
  port :sel_c7_req => [:mux_bcast_req_pipe, :sel0]
  port :mux_bcast_req_pipe_sel1 => [:mux_bcast_req_pipe, :sel1]

  instance :mux_bcast_req_oq_or_pipe, Mux2ds77, SIZE: 1
  port [:mux_bcast_req_oq_or_pipe, :dout] => :bcast_req_oq_or_pipe
  port :bcast_req_pipe => [:mux_bcast_req_oq_or_pipe, :in0]
  port :oq_bcast_out => [:mux_bcast_req_oq_or_pipe, :in1]
  port :mux_bcast_req_oq_or_pipe_sel0 => [:mux_bcast_req_oq_or_pipe, :sel0]
  port :oq_count_nonzero => [:mux_bcast_req_oq_or_pipe, :sel1]

  instance :mux_bcast_to_xbar_c6, Mux2ds77, SIZE: 1
  port [:mux_bcast_to_xbar_c6, :dout] => :bcast_to_xbar_c6
  port :bcast_to_xbar_c7 => [:mux_bcast_to_xbar_c6, :in0]
  port :bcast_req_oq_or_pipe => [:mux_bcast_to_xbar_c6, :in1]
  port :sel_old_req => [:mux_bcast_to_xbar_c6, :sel0]
  port :mux_bcast_to_xbar_c6_sel1 => [:mux_bcast_to_xbar_c6, :sel1]

  instance :ff_bcast_to_xbar_c7, DffS0, SIZE: 1
  port :bcast_to_xbar_c6 => [:ff_bcast_to_xbar_c7, :din]
  port :rclk => [:ff_bcast_to_xbar_c7, :clk]
  port [:ff_bcast_to_xbar_c7, :q] => :bcast_to_xbar_c7
  port :se => [:ff_bcast_to_xbar_c7, :se]
  port :ff_bcast_to_xbar_c7_si => [:ff_bcast_to_xbar_c7, :si]

  instance :mux_allow_req_c6, Mux2ds77, SIZE: 1
  port [:mux_allow_req_c6, :dout] => :allow_req_c6
  port :allow_old_req_bcast => [:mux_allow_req_c6, :in0]
  port :allow_new_req_bcast => [:mux_allow_req_c6, :in1]
  port :sel_old_req => [:mux_allow_req_c6, :sel0]
  port :mux_allow_req_c6_sel1 => [:mux_allow_req_c6, :sel1]

  instance :ff_allow_req_c7, DffS0, SIZE: 1
  port :allow_req_c6 => [:ff_allow_req_c7, :din]
  port :rclk => [:ff_allow_req_c7, :clk]
  port [:ff_allow_req_c7, :q] => :allow_req_c7
  port :se => [:ff_allow_req_c7, :se]
  port :ff_allow_req_c7_si => [:ff_allow_req_c7, :si]

  instance :ff_fwd_req_ret_c6, DffS0, SIZE: 1
  port :tagctl_fwd_req_ret_c5 => [:ff_fwd_req_ret_c6, :din]
  port :rclk => [:ff_fwd_req_ret_c6, :clk]
  port [:ff_fwd_req_ret_c6, :q] => :fwd_req_ret_c6
  port :se => [:ff_fwd_req_ret_c6, :se]
  port :ff_fwd_req_ret_c6_si => [:ff_fwd_req_ret_c6, :si]

  instance :ff_fwd_req_ret_c7, DffS0, SIZE: 1
  port :fwd_req_ret_c6 => [:ff_fwd_req_ret_c7, :din]
  port :rclk => [:ff_fwd_req_ret_c7, :clk]
  port [:ff_fwd_req_ret_c7, :q] => :fwd_req_ret_c7
  port :se => [:ff_fwd_req_ret_c7, :se]
  port :ff_fwd_req_ret_c7_si => [:ff_fwd_req_ret_c7, :si]

  instance :ff_int_ack_c6, DffS0, SIZE: 1
  port :tagctl_int_ack_c5 => [:ff_int_ack_c6, :din]
  port :rclk => [:ff_int_ack_c6, :clk]
  port [:ff_int_ack_c6, :q] => :int_ack_c6
  port :se => [:ff_int_ack_c6, :se]
  port :ff_int_ack_c6_si => [:ff_int_ack_c6, :si]

  instance :ff_int_ack_c7, DffS0, SIZE: 1
  port :int_ack_c6 => [:ff_int_ack_c7, :din]
  port :rclk => [:ff_int_ack_c7, :clk]
  port [:ff_int_ack_c7, :q] => :int_ack_c7
  port :se => [:ff_int_ack_c7, :se]
  port :ff_int_ack_c7_si => [:ff_int_ack_c7, :si]

  instance :ff_ld_hit_c6, DffS0, SIZE: 1
  port :tagctl_ld_hit_c5 => [:ff_ld_hit_c6, :din]
  port :rclk => [:ff_ld_hit_c6, :clk]
  port [:ff_ld_hit_c6, :q] => :ld_hit_c6
  port :se => [:ff_ld_hit_c6, :se]
  port :ff_ld_hit_c6_si => [:ff_ld_hit_c6, :si]

  instance :ff_ld_hit_c7, DffS0, SIZE: 1
  port :ld_hit_c6 => [:ff_ld_hit_c7, :din]
  port :rclk => [:ff_ld_hit_c7, :clk]
  port [:ff_ld_hit_c7, :q] => :ld_hit_c7
  port :se => [:ff_ld_hit_c7, :se]
  port :ff_ld_hit_c7_si => [:ff_ld_hit_c7, :si]

  instance :ff_st_req_c6, DffS0, SIZE: 1
  port :tagctl_st_req_c5 => [:ff_st_req_c6, :din]
  port :rclk => [:ff_st_req_c6, :clk]
  port [:ff_st_req_c6, :q] => :st_req_c6
  port :se => [:ff_st_req_c6, :se]
  port :ff_st_req_c6_si => [:ff_st_req_c6, :si]

  instance :ff_st_req_c7, DffS0, SIZE: 1
  port :st_req_c6 => [:ff_st_req_c7, :din]
  port :rclk => [:ff_st_req_c7, :clk]
  port [:ff_st_req_c7, :q] => :st_req_c7
  port :se => [:ff_st_req_c7, :se]
  port :ff_st_req_c7_si => [:ff_st_req_c7, :si]

  instance :ff_strst_ack_c6, DffS0, SIZE: 1
  port :tagctl_strst_ack_c5 => [:ff_strst_ack_c6, :din]
  port :rclk => [:ff_strst_ack_c6, :clk]
  port [:ff_strst_ack_c6, :q] => :strst_ack_c6
  port :se => [:ff_strst_ack_c6, :se]
  port :ff_strst_ack_c6_si => [:ff_strst_ack_c6, :si]

  instance :ff_strst_ack_c7, DffS0, SIZE: 1
  port :strst_ack_c6 => [:ff_strst_ack_c7, :din]
  port :rclk => [:ff_strst_ack_c7, :clk]
  port [:ff_strst_ack_c7, :q] => :strst_ack_c7
  port :se => [:ff_strst_ack_c7, :se]
  port :ff_strst_ack_c7_si => [:ff_strst_ack_c7, :si]

  instance :ff_rmo_st_c6, DffS0, SIZE: 1
  port :tagctl_rmo_st_ack_c5 => [:ff_rmo_st_c6, :din]
  port :rclk => [:ff_rmo_st_c6, :clk]
  port [:ff_rmo_st_c6, :q] => :rmo_st_c6
  port :se => [:ff_rmo_st_c6, :se]
  port :ff_rmo_st_c6_si => [:ff_rmo_st_c6, :si]

  instance :ff_rmo_st_c7, DffS0, SIZE: 1
  port :rmo_st_c6 => [:ff_rmo_st_c7, :din]
  port :rclk => [:ff_rmo_st_c7, :clk]
  port [:ff_rmo_st_c7, :q] => :rmo_st_c7
  port :se => [:ff_rmo_st_c7, :se]
  port :ff_rmo_st_c7_si => [:ff_rmo_st_c7, :si]

  instance :ff_sel_inv_vec_c7, DffS0, SIZE: 1
  port :sel_inv_vec_c6 => [:ff_sel_inv_vec_c7, :din]
  port :rclk => [:ff_sel_inv_vec_c7, :clk]
  port [:ff_sel_inv_vec_c7, :q] => :sel_evict_vec_c7
  port :se => [:ff_sel_inv_vec_c7, :se]
  port :ff_sel_inv_vec_c7_si => [:ff_sel_inv_vec_c7, :si]

  instance :ff_uerr_ack_c6, DffS0, SIZE: 1
  port :tagctl_uerr_ack_c5 => [:ff_uerr_ack_c6, :din]
  port :rclk => [:ff_uerr_ack_c6, :clk]
  port [:ff_uerr_ack_c6, :q] => :uerr_ack_c6
  port :se => [:ff_uerr_ack_c6, :se]
  port :ff_uerr_ack_c6_si => [:ff_uerr_ack_c6, :si]

  instance :ff_uerr_ack_c7, DffS0, SIZE: 1
  port :uerr_ack_c6 => [:ff_uerr_ack_c7, :din]
  port :rclk => [:ff_uerr_ack_c7, :clk]
  port [:ff_uerr_ack_c7, :q] => :uerr_ack_c7
  port :se => [:ff_uerr_ack_c7, :se]
  port :ff_uerr_ack_c7_si => [:ff_uerr_ack_c7, :si]

  instance :ff_st_ack_c6, DffS0, SIZE: 1
  port :tagctl_st_ack_c5 => [:ff_st_ack_c6, :din]
  port :rclk => [:ff_st_ack_c6, :clk]
  port [:ff_st_ack_c6, :q] => :st_ack_c6
  port :se => [:ff_st_ack_c6, :se]
  port :ff_st_ack_c6_si => [:ff_st_ack_c6, :si]

  instance :ff_st_ack_c7, DffS0, SIZE: 1
  port :st_ack_c6 => [:ff_st_ack_c7, :din]
  port :rclk => [:ff_st_ack_c7, :clk]
  port [:ff_st_ack_c7, :q] => :st_ack_c7
  port :se => [:ff_st_ack_c7, :se]
  port :ff_st_ack_c7_si => [:ff_st_ack_c7, :si]

  instance :ff_cerr_ack_c6, DffS0, SIZE: 1
  port :tagctl_cerr_ack_c5 => [:ff_cerr_ack_c6, :din]
  port :rclk => [:ff_cerr_ack_c6, :clk]
  port [:ff_cerr_ack_c6, :q] => :cerr_ack_c6
  port :se => [:ff_cerr_ack_c6, :se]
  port :ff_cerr_ack_c6_si => [:ff_cerr_ack_c6, :si]

  instance :ff_cerr_ack_c7, DffS0, SIZE: 1
  port :cerr_ack_c6 => [:ff_cerr_ack_c7, :din]
  port :rclk => [:ff_cerr_ack_c7, :clk]
  port [:ff_cerr_ack_c7, :q] => :cerr_ack_c7
  port :se => [:ff_cerr_ack_c7, :se]
  port :ff_cerr_ack_c7_si => [:ff_cerr_ack_c7, :si]

  instance :ff_strld_inst_c7, DffS0, SIZE: 1
  port :decdp_strld_inst_c6 => [:ff_strld_inst_c7, :din]
  port :rclk => [:ff_strld_inst_c7, :clk]
  port [:ff_strld_inst_c7, :q] => :strld_inst_c7
  port :se => [:ff_strld_inst_c7, :se]
  port :ff_strld_inst_c7_si => [:ff_strld_inst_c7, :si]

  instance :ff_atm_inst_c7, DffS0, SIZE: 1
  port :decdp_atm_inst_c6 => [:ff_atm_inst_c7, :din]
  port :rclk => [:ff_atm_inst_c7, :clk]
  port [:ff_atm_inst_c7, :q] => :atm_inst_c7
  port :se => [:ff_atm_inst_c7, :se]
  port :ff_atm_inst_c7_si => [:ff_atm_inst_c7, :si]

  instance :ff_l2_miss_c6, DffS0, SIZE: 1
  port :l2_miss_c5 => [:ff_l2_miss_c6, :din]
  port :rclk => [:ff_l2_miss_c6, :clk]
  port [:ff_l2_miss_c6, :q] => :l2_miss_c6
  port :se => [:ff_l2_miss_c6, :se]
  port :ff_l2_miss_c6_si => [:ff_l2_miss_c6, :si]

  instance :ff_l2_miss_c7, DffS0, SIZE: 1
  port :l2_miss_c6 => [:ff_l2_miss_c7, :din]
  port :rclk => [:ff_l2_miss_c7, :clk]
  port [:ff_l2_miss_c7, :q] => :l2_miss_c7
  port :se => [:ff_l2_miss_c7, :se]
  port :ff_l2_miss_c7_si => [:ff_l2_miss_c7, :si]

  instance :ff_pf_inst_c6, DffS0, SIZE: 1
  port :decdp_pf_inst_c5 => [:ff_pf_inst_c6, :din]
  port :rclk => [:ff_pf_inst_c6, :clk]
  port [:ff_pf_inst_c6, :q] => :pf_inst_c6
  port :se => [:ff_pf_inst_c6, :se]
  port :ff_pf_inst_c6_si => [:ff_pf_inst_c6, :si]

  instance :ff_pf_inst_c7, DffS0, SIZE: 1
  port :pf_inst_c6 => [:ff_pf_inst_c7, :din]
  port :rclk => [:ff_pf_inst_c7, :clk]
  port [:ff_pf_inst_c7, :q] => :pf_inst_c7
  port :se => [:ff_pf_inst_c7, :se]
  port :ff_pf_inst_c7_si => [:ff_pf_inst_c7, :si]

  instance :mux_load_ret, Mux2ds94, SIZE: 4
  port [:mux_load_ret, :dout] => :mux_load_ret_dout
  port :mux_load_ret_in0 => [:mux_load_ret, :in0]
  port :mux_load_ret_in1 => [:mux_load_ret, :in1]
  port :mux_load_ret_sel0 => [:mux_load_ret, :sel0]
  port :fwd_req_ret_c7 => [:mux_load_ret, :sel1]

  instance :mux_stack_ret, Mux2ds94, SIZE: 4
  port [:mux_stack_ret, :dout] => :mux_stack_ret_dout
  port :mux_stack_ret_in0 => [:mux_stack_ret, :in0]
  port :mux_stack_ret_in1 => [:mux_stack_ret, :in1]
  port :mux_stack_ret_sel0 => [:mux_stack_ret, :sel0]
  port :fwd_req_ret_c7 => [:mux_stack_ret, :sel1]

  instance :mux_imiss_err_or_intreq_c5, Mux3ds92, SIZE: 4
  port [:mux_imiss_err_or_intreq_c5, :dout] => :mux_imiss_err_or_intreq_c5_dout
  port :mux_imiss_err_or_intreq_c5_in0 => [:mux_imiss_err_or_intreq_c5, :in0]
  port :mux_imiss_err_or_intreq_c5_in1 => [:mux_imiss_err_or_intreq_c5, :in1]
  port :mux_imiss_err_or_intreq_c5_in2 => [:mux_imiss_err_or_intreq_c5, :in2]
  port :imiss_req_sel_c7 => [:mux_imiss_err_or_intreq_c5, :sel0]
  port :int_req_sel_c7 => [:mux_imiss_err_or_intreq_c5, :sel1]
  port :err_req_sel_c7 => [:mux_imiss_err_or_intreq_c5, :sel2]

  instance :mux_req_type_c7, Mux4ds112, SIZE: 4
  port [:mux_req_type_c7, :dout] => :mux_req_type_c7_dout
  port :load_ret => [:mux_req_type_c7, :in0]
  port :stack_ret => [:mux_req_type_c7, :in1]
  port :mux_req_type_c7_in2 => [:mux_req_type_c7, :in2]
  port :imiss_err_or_int_rqtyp_c7 => [:mux_req_type_c7, :in3]
  port :sel_ld_ret_c7 => [:mux_req_type_c7, :sel0]
  port :sel_st_ack_c7 => [:mux_req_type_c7, :sel1]
  port :sel_evict_vec_c7 => [:mux_req_type_c7, :sel2]
  port :imiss_err_or_int_sel_c7 => [:mux_req_type_c7, :sel3]

  instance :ff_inc_wr_ptr_d1, DffrlS, SIZE: 1
  port :inc_wr_ptr => [:ff_inc_wr_ptr_d1, :din]
  port :rclk => [:ff_inc_wr_ptr_d1, :clk]
  port :dbb_rst_l => [:ff_inc_wr_ptr_d1, :rst_l]
  port [:ff_inc_wr_ptr_d1, :q] => :inc_wr_ptr_d1
  port :se => [:ff_inc_wr_ptr_d1, :se]
  port :ff_inc_wr_ptr_d1_si => [:ff_inc_wr_ptr_d1, :si]

  instance :ff_inc_wr_ptr_d1_1, DffrlS, SIZE: 1
  port :inc_wr_ptr => [:ff_inc_wr_ptr_d1_1, :din]
  port :rclk => [:ff_inc_wr_ptr_d1_1, :clk]
  port :dbb_rst_l => [:ff_inc_wr_ptr_d1_1, :rst_l]
  port [:ff_inc_wr_ptr_d1_1, :q] => :inc_wr_ptr_d1_1
  port :se => [:ff_inc_wr_ptr_d1_1, :se]
  port :ff_inc_wr_ptr_d1_1_si => [:ff_inc_wr_ptr_d1_1, :si]

  instance :ff_inc_wr_ptr_d1_2, DffrlS, SIZE: 1
  port :inc_wr_ptr => [:ff_inc_wr_ptr_d1_2, :din]
  port :rclk => [:ff_inc_wr_ptr_d1_2, :clk]
  port :dbb_rst_l => [:ff_inc_wr_ptr_d1_2, :rst_l]
  port [:ff_inc_wr_ptr_d1_2, :q] => :inc_wr_ptr_d1_2
  port :se => [:ff_inc_wr_ptr_d1_2, :se]
  port :ff_inc_wr_ptr_d1_2_si => [:ff_inc_wr_ptr_d1_2, :si]

  instance :ff_enc_wr_ptr_d1, DffS73, SIZE: 4
  port :enc_wr_ptr => [:ff_enc_wr_ptr_d1, :din]
  port :rclk => [:ff_enc_wr_ptr_d1, :clk]
  port [:ff_enc_wr_ptr_d1, :q] => :ff_enc_wr_ptr_d1_q
  port :se => [:ff_enc_wr_ptr_d1, :se]
  port :ff_enc_wr_ptr_d1_si => [:ff_enc_wr_ptr_d1, :si]

  instance :mux_wr_ptr, Mux2ds105, SIZE: 16
  port [:mux_wr_ptr, :dout] => :mux_wr_ptr_dout
  port :wr_ptr_lsby1 => [:mux_wr_ptr, :in0]
  port :wr_ptr_d1 => [:mux_wr_ptr, :in1]
  port :inc_wr_ptr_d1_1 => [:mux_wr_ptr, :sel0]
  port :mux_wr_ptr_sel1 => [:mux_wr_ptr, :sel1]

  instance :ff_wr_ptr15to1_d1, DffrlS140, SIZE: 15
  port :ff_wr_ptr15to1_d1_din => [:ff_wr_ptr15to1_d1, :din]
  port :rclk => [:ff_wr_ptr15to1_d1, :clk]
  port :dbb_rst_l => [:ff_wr_ptr15to1_d1, :rst_l]
  port [:ff_wr_ptr15to1_d1, :q] => :ff_wr_ptr15to1_d1_q
  port :se => [:ff_wr_ptr15to1_d1, :se]
  port :ff_wr_ptr15to1_d1_si => [:ff_wr_ptr15to1_d1, :si]

  instance :ff_wr_ptr0_d1, DffrlS, SIZE: 1
  port :wr_ptr0_n => [:ff_wr_ptr0_d1, :din]
  port :rclk => [:ff_wr_ptr0_d1, :clk]
  port :dbb_rst_l => [:ff_wr_ptr0_d1, :rst_l]
  port [:ff_wr_ptr0_d1, :q] => :wr_ptr0_n_d1
  port :se => [:ff_wr_ptr0_d1, :se]
  port :ff_wr_ptr0_d1_si => [:ff_wr_ptr0_d1, :si]

  instance :ff_inc_rd_ptr_d1, DffrlS, SIZE: 1
  port :inc_rd_ptr => [:ff_inc_rd_ptr_d1, :din]
  port :rclk => [:ff_inc_rd_ptr_d1, :clk]
  port :dbb_rst_l => [:ff_inc_rd_ptr_d1, :rst_l]
  port [:ff_inc_rd_ptr_d1, :q] => :inc_rd_ptr_d1
  port :se => [:ff_inc_rd_ptr_d1, :se]
  port :ff_inc_rd_ptr_d1_si => [:ff_inc_rd_ptr_d1, :si]

  instance :ff_inc_rd_ptr_d1_1, DffrlS, SIZE: 1
  port :inc_rd_ptr => [:ff_inc_rd_ptr_d1_1, :din]
  port :rclk => [:ff_inc_rd_ptr_d1_1, :clk]
  port :dbb_rst_l => [:ff_inc_rd_ptr_d1_1, :rst_l]
  port [:ff_inc_rd_ptr_d1_1, :q] => :inc_rd_ptr_d1_1
  port :se => [:ff_inc_rd_ptr_d1_1, :se]
  port :ff_inc_rd_ptr_d1_1_si => [:ff_inc_rd_ptr_d1_1, :si]

  instance :ff_inc_rd_ptr_d1_2, DffrlS, SIZE: 1
  port :inc_rd_ptr => [:ff_inc_rd_ptr_d1_2, :din]
  port :rclk => [:ff_inc_rd_ptr_d1_2, :clk]
  port :dbb_rst_l => [:ff_inc_rd_ptr_d1_2, :rst_l]
  port [:ff_inc_rd_ptr_d1_2, :q] => :inc_rd_ptr_d1_2
  port :se => [:ff_inc_rd_ptr_d1_2, :se]
  port :ff_inc_rd_ptr_d1_2_si => [:ff_inc_rd_ptr_d1_2, :si]

  instance :mux_rd_ptr, Mux2ds105, SIZE: 16
  port [:mux_rd_ptr, :dout] => :mux_rd_ptr_dout
  port :rd_ptr_lsby1 => [:mux_rd_ptr, :in0]
  port :rd_ptr_d1 => [:mux_rd_ptr, :in1]
  port :inc_rd_ptr_d1_1 => [:mux_rd_ptr, :sel0]
  port :mux_rd_ptr_sel1 => [:mux_rd_ptr, :sel1]

  instance :ff_rd_ptr15to1_d1, DffrlS140, SIZE: 15
  port :ff_rd_ptr15to1_d1_din => [:ff_rd_ptr15to1_d1, :din]
  port :rclk => [:ff_rd_ptr15to1_d1, :clk]
  port :dbb_rst_l => [:ff_rd_ptr15to1_d1, :rst_l]
  port [:ff_rd_ptr15to1_d1, :q] => :ff_rd_ptr15to1_d1_q
  port :se => [:ff_rd_ptr15to1_d1, :se]
  port :ff_rd_ptr15to1_d1_si => [:ff_rd_ptr15to1_d1, :si]

  instance :ff_rd_ptr0_d1, DffrlS, SIZE: 1
  port :rd_ptr0_n => [:ff_rd_ptr0_d1, :din]
  port :rclk => [:ff_rd_ptr0_d1, :clk]
  port :dbb_rst_l => [:ff_rd_ptr0_d1, :rst_l]
  port [:ff_rd_ptr0_d1, :q] => :rd_ptr0_n_d1
  port :se => [:ff_rd_ptr0_d1, :se]
  port :ff_rd_ptr0_d1_si => [:ff_rd_ptr0_d1, :si]

  instance :ff_enc_wr_ptr_d2, DffS73, SIZE: 4
  port :enc_wr_ptr_d1 => [:ff_enc_wr_ptr_d2, :din]
  port :rclk => [:ff_enc_wr_ptr_d2, :clk]
  port [:ff_enc_wr_ptr_d2, :q] => :ff_enc_wr_ptr_d2_q
  port :se => [:ff_enc_wr_ptr_d2, :se]
  port :ff_enc_wr_ptr_d2_si => [:ff_enc_wr_ptr_d2, :si]

  instance :ff_enc_rd_ptr_d1, DffS73, SIZE: 4
  port :enc_rd_ptr => [:ff_enc_rd_ptr_d1, :din]
  port :rclk => [:ff_enc_rd_ptr_d1, :clk]
  port [:ff_enc_rd_ptr_d1, :q] => :ff_enc_rd_ptr_d1_q
  port :se => [:ff_enc_rd_ptr_d1, :se]
  port :ff_enc_rd_ptr_d1_si => [:ff_enc_rd_ptr_d1, :si]

  instance :ff_inc_wr_ptr_d2, DffS0, SIZE: 1
  port :inc_wr_ptr_d1 => [:ff_inc_wr_ptr_d2, :din]
  port :rclk => [:ff_inc_wr_ptr_d2, :clk]
  port [:ff_inc_wr_ptr_d2, :q] => :inc_wr_ptr_d2
  port :se => [:ff_inc_wr_ptr_d2, :se]
  port :ff_inc_wr_ptr_d2_si => [:ff_inc_wr_ptr_d2, :si]

  instance :ff_oq_cnt_d1, DffrlS138, SIZE: 5
  port :oq_count_reset_p => [:ff_oq_cnt_d1, :din]
  port :rclk => [:ff_oq_cnt_d1, :clk]
  port :dbb_rst_l => [:ff_oq_cnt_d1, :rst_l]
  port [:ff_oq_cnt_d1, :q] => :ff_oq_cnt_d1_q
  port :se => [:ff_oq_cnt_d1, :se]
  port :ff_oq_cnt_d1_si => [:ff_oq_cnt_d1, :si]

  instance :ff_oq_cnt_plus1_d1, DffS101, SIZE: 5
  port :oq_count_plus_1 => [:ff_oq_cnt_plus1_d1, :din]
  port :rclk => [:ff_oq_cnt_plus1_d1, :clk]
  port [:ff_oq_cnt_plus1_d1, :q] => :ff_oq_cnt_plus1_d1_q
  port :se => [:ff_oq_cnt_plus1_d1, :se]
  port :ff_oq_cnt_plus1_d1_si => [:ff_oq_cnt_plus1_d1, :si]

  instance :ff_oq_cnt_minus1_d1, DffS101, SIZE: 5
  port :oq_count_minus_1 => [:ff_oq_cnt_minus1_d1, :din]
  port :rclk => [:ff_oq_cnt_minus1_d1, :clk]
  port [:ff_oq_cnt_minus1_d1, :q] => :ff_oq_cnt_minus1_d1_q
  port :se => [:ff_oq_cnt_minus1_d1, :se]
  port :ff_oq_cnt_minus1_d1_si => [:ff_oq_cnt_minus1_d1, :si]

  instance :mux_oq_count, Mux3ds137, SIZE: 5
  port [:mux_oq_count, :dout] => :mux_oq_count_dout
  port :oq_count_d1 => [:mux_oq_count, :in0]
  port :oq_count_minus_1_d1 => [:mux_oq_count, :in1]
  port :oq_count_plus_1_d1 => [:mux_oq_count, :in2]
  port :sel_count_def => [:mux_oq_count, :sel0]
  port :sel_count_dec => [:mux_oq_count, :sel1]
  port :sel_count_inc => [:mux_oq_count, :sel2]

  instance :ff_oq_count_15_d1, DffS0, SIZE: 1
  port :oq_count_15_p => [:ff_oq_count_15_d1, :din]
  port :rclk => [:ff_oq_count_15_d1, :clk]
  port [:ff_oq_count_15_d1, :q] => :oq_count_15_d1
  port :se => [:ff_oq_count_15_d1, :se]
  port :ff_oq_count_15_d1_si => [:ff_oq_count_15_d1, :si]

  instance :ff_oq_count_16_d1, DffS0, SIZE: 1
  port :oq_count_16_p => [:ff_oq_count_16_d1, :din]
  port :rclk => [:ff_oq_count_16_d1, :clk]
  port [:ff_oq_count_16_d1, :q] => :oq_count_16_d1
  port :se => [:ff_oq_count_16_d1, :se]
  port :ff_oq_count_16_d1_si => [:ff_oq_count_16_d1, :si]

  instance :ff_oqctl_arbctl_full_px2, DffS0, SIZE: 1
  port :oqctl_full_px1 => [:ff_oqctl_arbctl_full_px2, :din]
  port :rclk => [:ff_oqctl_arbctl_full_px2, :clk]
  port [:ff_oqctl_arbctl_full_px2, :q] => :oqctl_arbctl_full_px2
  port :se => [:ff_oqctl_arbctl_full_px2, :se]
  port :ff_oqctl_arbctl_full_px2_si => [:ff_oqctl_arbctl_full_px2, :si]

  instance :ff_oq_count_nonzero_d1, DffS0, SIZE: 1
  port :oq_count_nonzero => [:ff_oq_count_nonzero_d1, :din]
  port :rclk => [:ff_oq_count_nonzero_d1, :clk]
  port [:ff_oq_count_nonzero_d1, :q] => :oq_count_nonzero_d1
  port :se => [:ff_oq_count_nonzero_d1, :se]
  port :ff_oq_count_nonzero_d1_si => [:ff_oq_count_nonzero_d1, :si]

  instance :ff_old_req_vld_d1, DffS0, SIZE: 1
  port :old_req_vld => [:ff_old_req_vld_d1, :din]
  port :rclk => [:ff_old_req_vld_d1, :clk]
  port [:ff_old_req_vld_d1, :q] => :old_req_vld_d1
  port :se => [:ff_old_req_vld_d1, :se]
  port :ff_old_req_vld_d1_si => [:ff_old_req_vld_d1, :si]

  instance :ff_oq0_out, DffeS141, SIZE: 12
  port :ff_oq0_out_din => [:ff_oq0_out, :din]
  port :ff_oq0_out_en => [:ff_oq0_out, :en]
  port :rclk => [:ff_oq0_out, :clk]
  port [:ff_oq0_out, :q] => :ff_oq0_out_q
  port :se => [:ff_oq0_out, :se]
  port :ff_oq0_out_si => [:ff_oq0_out, :si]

  instance :ff_oq1_out, DffeS141, SIZE: 12
  port :ff_oq1_out_din => [:ff_oq1_out, :din]
  port :ff_oq1_out_en => [:ff_oq1_out, :en]
  port :rclk => [:ff_oq1_out, :clk]
  port [:ff_oq1_out, :q] => :ff_oq1_out_q
  port :se => [:ff_oq1_out, :se]
  port :ff_oq1_out_si => [:ff_oq1_out, :si]

  instance :ff_oq2_out, DffeS141, SIZE: 12
  port :ff_oq2_out_din => [:ff_oq2_out, :din]
  port :ff_oq2_out_en => [:ff_oq2_out, :en]
  port :rclk => [:ff_oq2_out, :clk]
  port [:ff_oq2_out, :q] => :ff_oq2_out_q
  port :se => [:ff_oq2_out, :se]
  port :ff_oq2_out_si => [:ff_oq2_out, :si]

  instance :ff_oq3_out, DffeS141, SIZE: 12
  port :ff_oq3_out_din => [:ff_oq3_out, :din]
  port :ff_oq3_out_en => [:ff_oq3_out, :en]
  port :rclk => [:ff_oq3_out, :clk]
  port [:ff_oq3_out, :q] => :ff_oq3_out_q
  port :se => [:ff_oq3_out, :se]
  port :ff_oq3_out_si => [:ff_oq3_out, :si]

  instance :ff_oq4_out, DffeS141, SIZE: 12
  port :ff_oq4_out_din => [:ff_oq4_out, :din]
  port :ff_oq4_out_en => [:ff_oq4_out, :en]
  port :rclk => [:ff_oq4_out, :clk]
  port [:ff_oq4_out, :q] => :ff_oq4_out_q
  port :se => [:ff_oq4_out, :se]
  port :ff_oq4_out_si => [:ff_oq4_out, :si]

  instance :ff_oq5_out, DffeS141, SIZE: 12
  port :ff_oq5_out_din => [:ff_oq5_out, :din]
  port :ff_oq5_out_en => [:ff_oq5_out, :en]
  port :rclk => [:ff_oq5_out, :clk]
  port [:ff_oq5_out, :q] => :ff_oq5_out_q
  port :se => [:ff_oq5_out, :se]
  port :ff_oq5_out_si => [:ff_oq5_out, :si]

  instance :ff_oq6_out, DffeS141, SIZE: 12
  port :ff_oq6_out_din => [:ff_oq6_out, :din]
  port :ff_oq6_out_en => [:ff_oq6_out, :en]
  port :rclk => [:ff_oq6_out, :clk]
  port [:ff_oq6_out, :q] => :ff_oq6_out_q
  port :se => [:ff_oq6_out, :se]
  port :ff_oq6_out_si => [:ff_oq6_out, :si]

  instance :ff_oq7_out, DffeS141, SIZE: 12
  port :ff_oq7_out_din => [:ff_oq7_out, :din]
  port :ff_oq7_out_en => [:ff_oq7_out, :en]
  port :rclk => [:ff_oq7_out, :clk]
  port [:ff_oq7_out, :q] => :ff_oq7_out_q
  port :se => [:ff_oq7_out, :se]
  port :ff_oq7_out_si => [:ff_oq7_out, :si]

  instance :ff_oq8_out, DffeS141, SIZE: 12
  port :ff_oq8_out_din => [:ff_oq8_out, :din]
  port :ff_oq8_out_en => [:ff_oq8_out, :en]
  port :rclk => [:ff_oq8_out, :clk]
  port [:ff_oq8_out, :q] => :ff_oq8_out_q
  port :se => [:ff_oq8_out, :se]
  port :ff_oq8_out_si => [:ff_oq8_out, :si]

  instance :ff_oq9_out, DffeS141, SIZE: 12
  port :ff_oq9_out_din => [:ff_oq9_out, :din]
  port :ff_oq9_out_en => [:ff_oq9_out, :en]
  port :rclk => [:ff_oq9_out, :clk]
  port [:ff_oq9_out, :q] => :ff_oq9_out_q
  port :se => [:ff_oq9_out, :se]
  port :ff_oq9_out_si => [:ff_oq9_out, :si]

  instance :ff_oq10_out, DffeS141, SIZE: 12
  port :ff_oq10_out_din => [:ff_oq10_out, :din]
  port :ff_oq10_out_en => [:ff_oq10_out, :en]
  port :rclk => [:ff_oq10_out, :clk]
  port [:ff_oq10_out, :q] => :ff_oq10_out_q
  port :se => [:ff_oq10_out, :se]
  port :ff_oq10_out_si => [:ff_oq10_out, :si]

  instance :ff_oq11_out, DffeS141, SIZE: 12
  port :ff_oq11_out_din => [:ff_oq11_out, :din]
  port :ff_oq11_out_en => [:ff_oq11_out, :en]
  port :rclk => [:ff_oq11_out, :clk]
  port [:ff_oq11_out, :q] => :ff_oq11_out_q
  port :se => [:ff_oq11_out, :se]
  port :ff_oq11_out_si => [:ff_oq11_out, :si]

  instance :ff_oq12_out, DffeS141, SIZE: 12
  port :ff_oq12_out_din => [:ff_oq12_out, :din]
  port :ff_oq12_out_en => [:ff_oq12_out, :en]
  port :rclk => [:ff_oq12_out, :clk]
  port [:ff_oq12_out, :q] => :ff_oq12_out_q
  port :se => [:ff_oq12_out, :se]
  port :ff_oq12_out_si => [:ff_oq12_out, :si]

  instance :ff_oq13_out, DffeS141, SIZE: 12
  port :ff_oq13_out_din => [:ff_oq13_out, :din]
  port :ff_oq13_out_en => [:ff_oq13_out, :en]
  port :rclk => [:ff_oq13_out, :clk]
  port [:ff_oq13_out, :q] => :ff_oq13_out_q
  port :se => [:ff_oq13_out, :se]
  port :ff_oq13_out_si => [:ff_oq13_out, :si]

  instance :ff_oq14_out, DffeS141, SIZE: 12
  port :ff_oq14_out_din => [:ff_oq14_out, :din]
  port :ff_oq14_out_en => [:ff_oq14_out, :en]
  port :rclk => [:ff_oq14_out, :clk]
  port [:ff_oq14_out, :q] => :ff_oq14_out_q
  port :se => [:ff_oq14_out, :se]
  port :ff_oq14_out_si => [:ff_oq14_out, :si]

  instance :ff_oq15_out, DffeS141, SIZE: 12
  port :ff_oq15_out_din => [:ff_oq15_out, :din]
  port :ff_oq15_out_en => [:ff_oq15_out, :en]
  port :rclk => [:ff_oq15_out, :clk]
  port [:ff_oq15_out, :q] => :ff_oq15_out_q
  port :se => [:ff_oq15_out, :se]
  port :ff_oq15_out_si => [:ff_oq15_out, :si]

  instance :mux_xbar0_cnt, Mux2ds104, SIZE: 2
  port [:mux_xbar0_cnt, :dout] => :mux_xbar0_cnt_dout
  port :xbar0_cnt_plus1 => [:mux_xbar0_cnt, :in0]
  port :xbar0_cnt_minus1 => [:mux_xbar0_cnt, :in1]
  port :mux_xbar0_cnt_sel0 => [:mux_xbar0_cnt, :sel0]
  port :mux_xbar0_cnt_sel1 => [:mux_xbar0_cnt, :sel1]

  instance :ff_xbar0, DffrleS, SIZE: 2
  port :xbar0_cnt_p => [:ff_xbar0, :din]
  port :dbb_rst_l => [:ff_xbar0, :rst_l]
  port :ff_xbar0_en => [:ff_xbar0, :en]
  port :rclk => [:ff_xbar0, :clk]
  port [:ff_xbar0, :q] => :ff_xbar0_q
  port :se => [:ff_xbar0, :se]
  port :ff_xbar0_si => [:ff_xbar0, :si]

  instance :mux_xbar1_cnt, Mux2ds104, SIZE: 2
  port [:mux_xbar1_cnt, :dout] => :mux_xbar1_cnt_dout
  port :xbar1_cnt_plus1 => [:mux_xbar1_cnt, :in0]
  port :xbar1_cnt_minus1 => [:mux_xbar1_cnt, :in1]
  port :mux_xbar1_cnt_sel0 => [:mux_xbar1_cnt, :sel0]
  port :mux_xbar1_cnt_sel1 => [:mux_xbar1_cnt, :sel1]

  instance :ff_xbar1, DffrleS, SIZE: 2
  port :xbar1_cnt_p => [:ff_xbar1, :din]
  port :dbb_rst_l => [:ff_xbar1, :rst_l]
  port :ff_xbar1_en => [:ff_xbar1, :en]
  port :rclk => [:ff_xbar1, :clk]
  port [:ff_xbar1, :q] => :ff_xbar1_q
  port :se => [:ff_xbar1, :se]
  port :ff_xbar1_si => [:ff_xbar1, :si]

  instance :mux_xbar2_cnt, Mux2ds104, SIZE: 2
  port [:mux_xbar2_cnt, :dout] => :mux_xbar2_cnt_dout
  port :xbar2_cnt_plus1 => [:mux_xbar2_cnt, :in0]
  port :xbar2_cnt_minus1 => [:mux_xbar2_cnt, :in1]
  port :mux_xbar2_cnt_sel0 => [:mux_xbar2_cnt, :sel0]
  port :mux_xbar2_cnt_sel1 => [:mux_xbar2_cnt, :sel1]

  instance :ff_xbar2, DffrleS, SIZE: 2
  port :xbar2_cnt_p => [:ff_xbar2, :din]
  port :dbb_rst_l => [:ff_xbar2, :rst_l]
  port :ff_xbar2_en => [:ff_xbar2, :en]
  port :rclk => [:ff_xbar2, :clk]
  port [:ff_xbar2, :q] => :ff_xbar2_q
  port :se => [:ff_xbar2, :se]
  port :ff_xbar2_si => [:ff_xbar2, :si]

  instance :mux_xbar3_cnt, Mux2ds104, SIZE: 2
  port [:mux_xbar3_cnt, :dout] => :mux_xbar3_cnt_dout
  port :xbar3_cnt_plus1 => [:mux_xbar3_cnt, :in0]
  port :xbar3_cnt_minus1 => [:mux_xbar3_cnt, :in1]
  port :mux_xbar3_cnt_sel0 => [:mux_xbar3_cnt, :sel0]
  port :mux_xbar3_cnt_sel1 => [:mux_xbar3_cnt, :sel1]

  instance :ff_xbar3, DffrleS, SIZE: 2
  port :xbar3_cnt_p => [:ff_xbar3, :din]
  port :dbb_rst_l => [:ff_xbar3, :rst_l]
  port :ff_xbar3_en => [:ff_xbar3, :en]
  port :rclk => [:ff_xbar3, :clk]
  port [:ff_xbar3, :q] => :ff_xbar3_q
  port :se => [:ff_xbar3, :se]
  port :ff_xbar3_si => [:ff_xbar3, :si]

  instance :mux_xbar4_cnt, Mux2ds104, SIZE: 2
  port [:mux_xbar4_cnt, :dout] => :mux_xbar4_cnt_dout
  port :xbar4_cnt_plus1 => [:mux_xbar4_cnt, :in0]
  port :xbar4_cnt_minus1 => [:mux_xbar4_cnt, :in1]
  port :mux_xbar4_cnt_sel0 => [:mux_xbar4_cnt, :sel0]
  port :mux_xbar4_cnt_sel1 => [:mux_xbar4_cnt, :sel1]

  instance :ff_xbar4, DffrleS, SIZE: 2
  port :xbar4_cnt_p => [:ff_xbar4, :din]
  port :dbb_rst_l => [:ff_xbar4, :rst_l]
  port :ff_xbar4_en => [:ff_xbar4, :en]
  port :rclk => [:ff_xbar4, :clk]
  port [:ff_xbar4, :q] => :ff_xbar4_q
  port :se => [:ff_xbar4, :se]
  port :ff_xbar4_si => [:ff_xbar4, :si]

  instance :mux_xbar5_cnt, Mux2ds104, SIZE: 2
  port [:mux_xbar5_cnt, :dout] => :mux_xbar5_cnt_dout
  port :xbar5_cnt_plus1 => [:mux_xbar5_cnt, :in0]
  port :xbar5_cnt_minus1 => [:mux_xbar5_cnt, :in1]
  port :mux_xbar5_cnt_sel0 => [:mux_xbar5_cnt, :sel0]
  port :mux_xbar5_cnt_sel1 => [:mux_xbar5_cnt, :sel1]

  instance :ff_xbar5, DffrleS, SIZE: 2
  port :xbar5_cnt_p => [:ff_xbar5, :din]
  port :dbb_rst_l => [:ff_xbar5, :rst_l]
  port :ff_xbar5_en => [:ff_xbar5, :en]
  port :rclk => [:ff_xbar5, :clk]
  port [:ff_xbar5, :q] => :ff_xbar5_q
  port :se => [:ff_xbar5, :se]
  port :ff_xbar5_si => [:ff_xbar5, :si]

  instance :mux_xbar6_cnt, Mux2ds104, SIZE: 2
  port [:mux_xbar6_cnt, :dout] => :mux_xbar6_cnt_dout
  port :xbar6_cnt_plus1 => [:mux_xbar6_cnt, :in0]
  port :xbar6_cnt_minus1 => [:mux_xbar6_cnt, :in1]
  port :mux_xbar6_cnt_sel0 => [:mux_xbar6_cnt, :sel0]
  port :mux_xbar6_cnt_sel1 => [:mux_xbar6_cnt, :sel1]

  instance :ff_xbar6, DffrleS, SIZE: 2
  port :xbar6_cnt_p => [:ff_xbar6, :din]
  port :dbb_rst_l => [:ff_xbar6, :rst_l]
  port :ff_xbar6_en => [:ff_xbar6, :en]
  port :rclk => [:ff_xbar6, :clk]
  port [:ff_xbar6, :q] => :ff_xbar6_q
  port :se => [:ff_xbar6, :se]
  port :ff_xbar6_si => [:ff_xbar6, :si]

  instance :mux_xbar7_cnt, Mux2ds104, SIZE: 2
  port [:mux_xbar7_cnt, :dout] => :mux_xbar7_cnt_dout
  port :xbar7_cnt_plus1 => [:mux_xbar7_cnt, :in0]
  port :xbar7_cnt_minus1 => [:mux_xbar7_cnt, :in1]
  port :mux_xbar7_cnt_sel0 => [:mux_xbar7_cnt, :sel0]
  port :mux_xbar7_cnt_sel1 => [:mux_xbar7_cnt, :sel1]

  instance :ff_xbar7, DffrleS, SIZE: 2
  port :xbar7_cnt_p => [:ff_xbar7, :din]
  port :dbb_rst_l => [:ff_xbar7, :rst_l]
  port :ff_xbar7_en => [:ff_xbar7, :en]
  port :rclk => [:ff_xbar7, :clk]
  port [:ff_xbar7, :q] => :ff_xbar7_q
  port :se => [:ff_xbar7, :se]
  port :ff_xbar7_si => [:ff_xbar7, :si]

  instance :ff_rdma_wr_comp_c5, DffS0, SIZE: 1
  port :tagctl_rdma_wr_comp_c4 => [:ff_rdma_wr_comp_c5, :din]
  port :rclk => [:ff_rdma_wr_comp_c5, :clk]
  port [:ff_rdma_wr_comp_c5, :q] => :rdma_wr_comp_c5
  port :se => [:ff_rdma_wr_comp_c5, :se]
  port :ff_rdma_wr_comp_c5_si => [:ff_rdma_wr_comp_c5, :si]

  instance :ff_rdma_req_state_0, DffrlS, SIZE: 1
  port :ack_idle_state_in_l => [:ff_rdma_req_state_0, :din]
  port :rclk => [:ff_rdma_req_state_0, :clk]
  port :dbb_rst_l => [:ff_rdma_req_state_0, :rst_l]
  port [:ff_rdma_req_state_0, :q] => :ack_idle_state_l
  port :se => [:ff_rdma_req_state_0, :se]
  port :ff_rdma_req_state_0_si => [:ff_rdma_req_state_0, :si]

  instance :ff_rdma_state, DffrlS108, SIZE: 2
  port :ff_rdma_state_din => [:ff_rdma_state, :din]
  port :rclk => [:ff_rdma_state, :clk]
  port :dbb_rst_l => [:ff_rdma_state, :rst_l]
  port [:ff_rdma_state, :q] => :ff_rdma_state_q
  port :se => [:ff_rdma_state, :se]
  port :ff_rdma_state_si => [:ff_rdma_state, :si]

  instance :ff_oqctl_st_complete_c6, DffS0, SIZE: 1
  port :oqctl_st_complete_c6 => [:ff_oqctl_st_complete_c6, :din]
  port :rclk => [:ff_oqctl_st_complete_c6, :clk]
  port [:ff_oqctl_st_complete_c6, :q] => :oqctl_st_complete_c7
  port :se => [:ff_oqctl_st_complete_c6, :se]
  port :ff_oqctl_st_complete_c6_si => [:ff_oqctl_st_complete_c6, :si]

  instance :ff_store_inst_c6, DffS0, SIZE: 1
  port :tagctl_store_inst_c5 => [:ff_store_inst_c6, :din]
  port :rclk => [:ff_store_inst_c6, :clk]
  port [:ff_store_inst_c6, :q] => :store_inst_c6
  port :se => [:ff_store_inst_c6, :se]
  port :ff_store_inst_c6_si => [:ff_store_inst_c6, :si]

  instance :ff_store_inst_c7, DffS0, SIZE: 1
  port :store_inst_c6 => [:ff_store_inst_c7, :din]
  port :rclk => [:ff_store_inst_c7, :clk]
  port [:ff_store_inst_c7, :q] => :store_inst_c7
  port :se => [:ff_store_inst_c7, :se]
  port :ff_store_inst_c7_si => [:ff_store_inst_c7, :si]

  instance :ff_csr_reg_rd_en_c8, DffS0, SIZE: 1
  port :arbctl_csr_rd_en_c7 => [:ff_csr_reg_rd_en_c8, :din]
  port :rclk => [:ff_csr_reg_rd_en_c8, :clk]
  port [:ff_csr_reg_rd_en_c8, :q] => :csr_reg_rd_en_c8
  port :se => [:ff_csr_reg_rd_en_c8, :se]
  port :ff_csr_reg_rd_en_c8_si => [:ff_csr_reg_rd_en_c8, :si]

  instance :ff_sel_inval_c7, DffS0, SIZE: 1
  port :oqctl_sel_inval_c6 => [:ff_sel_inval_c7, :din]
  port :rclk => [:ff_sel_inval_c7, :clk]
  port [:ff_sel_inval_c7, :q] => :oqctl_sel_inval_c7
  port :se => [:ff_sel_inval_c7, :se]
  port :ff_sel_inval_c7_si => [:ff_sel_inval_c7, :si]

  instance :ff_fwd_req_vld_ld_c7, DffS0, SIZE: 1
  port :tagctl_fwd_req_ld_c6 => [:ff_fwd_req_vld_ld_c7, :din]
  port :rclk => [:ff_fwd_req_vld_ld_c7, :clk]
  port [:ff_fwd_req_vld_ld_c7, :q] => :fwd_req_vld_ld_c7
  port :se => [:ff_fwd_req_vld_ld_c7, :se]
  port :ff_fwd_req_vld_ld_c7_si => [:ff_fwd_req_vld_ld_c7, :si]

  instance :ff_diag_data_sel_c7, DffS0, SIZE: 1
  port :arbctl_inst_l2data_vld_c6 => [:ff_diag_data_sel_c7, :din]
  port :rclk => [:ff_diag_data_sel_c7, :clk]
  port [:ff_diag_data_sel_c7, :q] => :diag_data_sel_c7
  port :se => [:ff_diag_data_sel_c7, :se]
  port :ff_diag_data_sel_c7_si => [:ff_diag_data_sel_c7, :si]

  instance :ff_diag_lddata_sel_c8, DffS0, SIZE: 1
  port :diag_lddata_sel_c7 => [:ff_diag_lddata_sel_c8, :din]
  port :rclk => [:ff_diag_lddata_sel_c8, :clk]
  port [:ff_diag_lddata_sel_c8, :q] => :diag_lddata_sel_c8
  port :se => [:ff_diag_lddata_sel_c8, :se]
  port :ff_diag_lddata_sel_c8_si => [:ff_diag_lddata_sel_c8, :si]

  instance :ff_diag_tag_sel_c7, DffS0, SIZE: 1
  port :arbctl_inst_l2tag_vld_c6 => [:ff_diag_tag_sel_c7, :din]
  port :rclk => [:ff_diag_tag_sel_c7, :clk]
  port [:ff_diag_tag_sel_c7, :q] => :diag_tag_sel_c7
  port :se => [:ff_diag_tag_sel_c7, :se]
  port :ff_diag_tag_sel_c7_si => [:ff_diag_tag_sel_c7, :si]

  instance :ff_diag_ldtag_sel_c8, DffS0, SIZE: 1
  port :diag_ldtag_sel_c7 => [:ff_diag_ldtag_sel_c8, :din]
  port :rclk => [:ff_diag_ldtag_sel_c8, :clk]
  port [:ff_diag_ldtag_sel_c8, :q] => :diag_ldtag_sel_c8
  port :se => [:ff_diag_ldtag_sel_c8, :se]
  port :ff_diag_ldtag_sel_c8_si => [:ff_diag_ldtag_sel_c8, :si]

  instance :ff_diag_vuad_sel_c7, DffS0, SIZE: 1
  port :arbctl_inst_l2vuad_vld_c6 => [:ff_diag_vuad_sel_c7, :din]
  port :rclk => [:ff_diag_vuad_sel_c7, :clk]
  port [:ff_diag_vuad_sel_c7, :q] => :diag_vuad_sel_c7
  port :se => [:ff_diag_vuad_sel_c7, :se]
  port :ff_diag_vuad_sel_c7_si => [:ff_diag_vuad_sel_c7, :si]

  instance :ff_diag_ldvuad_sel_c8, DffS0, SIZE: 1
  port :diag_ldvuad_sel_c7 => [:ff_diag_ldvuad_sel_c8, :din]
  port :rclk => [:ff_diag_ldvuad_sel_c8, :clk]
  port [:ff_diag_ldvuad_sel_c8, :q] => :diag_ldvuad_sel_c8
  port :se => [:ff_diag_ldvuad_sel_c8, :se]
  port :ff_diag_ldvuad_sel_c8_si => [:ff_diag_ldvuad_sel_c8, :si]

  instance :ff_diag_def_sel_c8, DffS0, SIZE: 1
  port :diag_def_sel_c7 => [:ff_diag_def_sel_c8, :din]
  port :rclk => [:ff_diag_def_sel_c8, :clk]
  port [:ff_diag_def_sel_c8, :q] => :diag_def_sel_c8
  port :se => [:ff_diag_def_sel_c8, :se]
  port :ff_diag_def_sel_c8_si => [:ff_diag_def_sel_c8, :si]

  instance :ff_dirvec_cpuid_c6, DffS67, SIZE: 3
  port :arbdp_cpuid_c5 => [:ff_dirvec_cpuid_c6, :din]
  port :rclk => [:ff_dirvec_cpuid_c6, :clk]
  port [:ff_dirvec_cpuid_c6, :q] => :ff_dirvec_cpuid_c6_q
  port :se => [:ff_dirvec_cpuid_c6, :se]
  port :ff_dirvec_cpuid_c6_si => [:ff_dirvec_cpuid_c6, :si]

  instance :mux_dirvec_cpuid_c5, Mux2ds91, SIZE: 3
  port [:mux_dirvec_cpuid_c5, :dout] => :mux_dirvec_cpuid_c5_dout
  port :arbdp_cpuid_c5 => [:mux_dirvec_cpuid_c5, :in0]
  port :inst_cpuid_c6 => [:mux_dirvec_cpuid_c5, :in1]
  port :mux_dirvec_cpuid_c5_sel0 => [:mux_dirvec_cpuid_c5, :sel0]
  port :imiss1_out_c6 => [:mux_dirvec_cpuid_c5, :sel1]

  instance :ff_dec_cpuid_c6, DffS120, SIZE: 7
  port :dec_cpuid_c5 => [:ff_dec_cpuid_c6, :din]
  port :rclk => [:ff_dec_cpuid_c6, :clk]
  port [:ff_dec_cpuid_c6, :q] => :ff_dec_cpuid_c6_q
  port :se => [:ff_dec_cpuid_c6, :se]
  port :ff_dec_cpuid_c6_si => [:ff_dec_cpuid_c6, :si]

  instance :ff_lkup_bank_ena_icd_c5, DffS73, SIZE: 4
  port :lkup_bank_ena_icd_c4 => [:ff_lkup_bank_ena_icd_c5, :din]
  port :rclk => [:ff_lkup_bank_ena_icd_c5, :clk]
  port [:ff_lkup_bank_ena_icd_c5, :q] => :ff_lkup_bank_ena_icd_c5_q
  port :se => [:ff_lkup_bank_ena_icd_c5, :se]
  port :ff_lkup_bank_ena_icd_c5_si => [:ff_lkup_bank_ena_icd_c5, :si]

  instance :ff_lkup_bank_ena_dcd_c5, DffS73, SIZE: 4
  port :lkup_bank_ena_dcd_c4 => [:ff_lkup_bank_ena_dcd_c5, :din]
  port :rclk => [:ff_lkup_bank_ena_dcd_c5, :clk]
  port [:ff_lkup_bank_ena_dcd_c5, :q] => :ff_lkup_bank_ena_dcd_c5_q
  port :se => [:ff_lkup_bank_ena_dcd_c5, :se]
  port :ff_lkup_bank_ena_dcd_c5_si => [:ff_lkup_bank_ena_dcd_c5, :si]

  instance :ff_mux_vec_sel_c6, DffS73, SIZE: 4
  port :mux_vec_sel_c5 => [:ff_mux_vec_sel_c6, :din]
  port :rclk => [:ff_mux_vec_sel_c6, :clk]
  port [:ff_mux_vec_sel_c6, :q] => :ff_mux_vec_sel_c6_q
  port :se => [:ff_mux_vec_sel_c6, :se]
  port :ff_mux_vec_sel_c6_si => [:ff_mux_vec_sel_c6, :si]

  behavior do
    int_bcast_c5 <= (tagctl_int_ack_c5 & arbdp_int_bcast_c5)
    sel_dec_vec_c6 <= tagctl_nonmem_comp_c6
    sel_stinv_req_c5 <= (tagctl_st_ack_c5 | tagctl_strst_ack_c5)
    sel_inv_vec_c5 <= (arbctl_evict_c5 | sel_rdma_inval_vec_c5)
    sel_dec_vec_c5 <= ((((tagctl_imiss_hit_c5 | tagctl_ld_hit_c5) | tagctl_uerr_ack_c5) | tagctl_cerr_ack_c5) | tagctl_int_ack_c5)
    inval_vec_c6 <= (dirdp_req_vec_c6 | (dec_cpu_c6 & sel_stinv_req_c6.replicate(8)))
    oqctl_imiss_hit_c8 <= imiss1_out_c8
    imiss2_out_c6 <= imiss1_out_c7
    imiss2_out_c7 <= imiss1_out_c8
    imiss2_req_vec_c6 <= (imiss2_out_c6.replicate(8) & req_out_c7)
    evict_inv_vec <= (sel_inv_vec_c6.replicate(8) & dirdp_req_vec_c6)
    c6_req_vld <= (((reduce_or((evict_inv_vec | imiss2_req_vec_c6)) | sel_dec_vec_c5_d1) | sel_stinv_req_c6) | sel_dec_vec_c6_d1)
    sel_c7_req <= (c7_req_vld & ((sel_c7_req_d1 | old_req_vld_d1) | oq_count_nonzero_d1))
    mux1_sel_c7_req <= sel_c7_req
    mux1_sel_dec_vec_c6 <= (sel_dec_vec_c5_d1 & (~sel_c7_req))
    mux1_sel_dec_vec_c7 <= ((sel_dec_vec_c6_d1 & (~sel_dec_vec_c5_d1)) & (~sel_c7_req))
    mux1_sel_def_c6 <= ((~(sel_dec_vec_c5_d1 | sel_dec_vec_c6_d1)) & (~sel_c7_req))
    rdma_inv_c6 <= (ff_rdma_state_q[0] & reduce_or(dirdp_req_vec_c6))
    mux2_sel_inv_vec_c6 <= (mux1_sel_def_c6 & (sel_stinv_req_c6 | sel_inv_vec_c6))
    mux3_sel_oq_req <= (dbb_rst_l & oq_count_nonzero)
    imiss2_from_oq <= (imiss2_rd_out.replicate(8) & req_to_xbarq_c7)
    bcast_st_req_c6 <= (sel_stinv_req_c6.replicate(8) & (~dec_cpu_c6))
    bcast_inval_req_c6 <= sel_inv_vec_c6.replicate(8)
    bcast_req_c6 <= (int_bcast_c6 | reduce_or(((bcast_st_req_c6 | bcast_inval_req_c6) & dirdp_req_vec_c6)))
    bcast_req_xbarqfull_c6 <= (xbarq_full | (xbarq_cnt1 & que_in_xbarq_c7))
    allow_new_req_bcast <= (reduce_and(((~mux3_req_vec_c6) | (~bcast_req_xbarqfull_c6))) | (~bcast_req_oq_or_pipe))
    allow_old_req_bcast <= (reduce_and(((~req_to_que_in_xbarq_c7) | (~xbarq_full))) | (~bcast_to_xbar_c7))
    req_to_que_in_xbarq_c7 <= (req_to_xbarq_c7 | imiss2_to_xbarq_c7)
    que_in_xbarq_c7 <= (req_to_que_in_xbarq_c7 & allow_req_c7.replicate(8))
    old_req_vld <= (reduce_or(((req_to_que_in_xbarq_c7 & xbarq_full) & (~cpx_sctag_grant_cx))) | (~allow_req_c7))
    sel_old_req <= (dbb_rst_l & old_req_vld)
    sctag_cpx_req_cq <= (req_to_xbarq_c7 & allow_req_c7.replicate(8))
    sctag_cpx_atom_cq <= imiss1_to_xbarq_c7
    oqctl_int_ack_c7 <= int_ack_c7
    oqctl_rmo_st_c7 <= rmo_st_c7
    oqctl_uerr_ack_c7 <= uerr_ack_c7
    oqctl_cerr_ack_c7 <= cerr_ack_c7
    l2_miss_c5 <= ((tagctl_inst_mb_c5 & ((tagctl_st_ack_c5 | tagctl_ld_hit_c5) | tagctl_imiss_hit_c5)) | ((~tagctl_hit_c5) & tagctl_st_ack_c5))
    oqctl_l2_miss_c7 <= l2_miss_c7
    oqctl_pf_ack_c7 <= (pf_inst_c7 & ld_hit_c7)
    imiss_req_sel_c7 <= (imiss1_out_c7 | imiss1_out_c8)
    err_req_sel_c7 <= ((~imiss_req_sel_c7) & (~int_ack_c7))
    int_req_sel_c7 <= (int_ack_c7 & (~imiss_req_sel_c7))
    imiss_err_or_int_sel_c7 <= ((((imiss_req_sel_c7 | int_ack_c7) | uerr_ack_c7) | cerr_ack_c7) & (~sel_evict_vec_c7))
    sel_st_ack_c7 <= (((st_req_c7 | strst_ack_c7) & (~imiss_err_or_int_sel_c7)) & (~sel_evict_vec_c7))
    sel_ld_ret_c7 <= (((~imiss_err_or_int_sel_c7) & (~sel_st_ack_c7)) & (~sel_evict_vec_c7))
    str_ld_hit_c7 <= (strld_inst_c7 & ld_hit_c7)
    atm_inst_ack_c7 <= ((atm_inst_c7 & (ld_hit_c7 | st_ack_c7)) | imiss1_out_c8)
    inc_wr_ptr <= (sel_c7_req & (oq_count_nonzero | old_req_vld))
    oqarray_wr_en <= inc_wr_ptr_d1
    wr_word_line <= (wr_ptr & (~wr_wl_disable).replicate(16))
    oqarray_wr_ptr <= enc_wr_ptr_d1
    wr_ptr_lsby1 <= cat(cat(ff_wr_ptr15to1_d1_q[13..0], wr_ptr_d1_0_0), ff_wr_ptr15to1_d1_q[14])
    wr_ptr0_n <= (~wr_ptr[0])
    inc_rd_ptr <= (oq_count_nonzero & (~old_req_vld))
    oqarray_rd_en <= oq_count_nonzero
    rd_word_line <= rd_ptr
    oqarray_rd_ptr <= enc_rd_ptr
    rd_ptr_lsby1 <= cat(cat(ff_rd_ptr15to1_d1_q[13..0], rd_ptr_d1_0_0), ff_rd_ptr15to1_d1_q[14])
    rd_ptr0_n <= (~rd_ptr[0])
    sel_array_out_l <= ((((enc_wr_ptr_d2 == enc_rd_ptr_d1) & inc_wr_ptr_d2) & oq_count_nonzero_d1) & (~sehold))
    sel_count_inc <= (inc_wr_ptr_d1_2 & (~inc_rd_ptr_d1_2))
    sel_count_dec <= ((~inc_wr_ptr_d1) & inc_rd_ptr_d1)
    sel_count_def <= (~(sel_count_inc | sel_count_dec))
    oq_count_plus_1 <= (oq_count_p + lit(1, width: 5)).resize(5)
    oq_count_minus_1 <= (oq_count_p - lit(1, width: 5))
    oq_count_reset_p <= oq_count_p
    oq_count_nonzero <= reduce_or(oq_count_p)
    oq_count_15_p <= (oq_count_p == lit(15, width: 5))
    oq_count_16_p <= (oq_count_p == lit(16, width: 5))
    wr_wl_disable <= ((oq_count_15_d1 & sel_count_inc) | (oq_count_16_d1 & (~sel_count_dec)))
    oqctl_full_px1 <= (((oq_count_p[2] & oq_count_p[1]) | oq_count_p[3]) | oq_count_p[4])
    oqctl_sel_inval_c6 <= (((sel_inv_vec_c6 | sel_stinv_req_c6) | int_ack_c6) | mux1_sel_dec_vec_c7)
    oqctl_sel_old_req_c7 <= old_req_vld_d1
    oqctl_sel_oq_c7 <= inc_rd_ptr_d1
    oqctl_prev_data_c7 <= ((sel_c7_req_d1 & (~old_req_vld_d1)) & (~oq_count_nonzero_d1))
    oq_out_bit7 <= cat(
      oq15_out[9], oq14_out[9], oq13_out[9], oq12_out[9], oq11_out[9], oq10_out[9], oq9_out[9],
      oq8_out[9], oq7_out[9], oq6_out[9], oq5_out[9], oq4_out[9], oq3_out[9], oq2_out[9], oq1_out[9],
      oq0_out[9]
    )
    oq_out_bit6 <= cat(
      oq15_out[8], oq14_out[8], oq13_out[8], oq12_out[8], oq11_out[8], oq10_out[8], oq9_out[8],
      oq8_out[8], oq7_out[8], oq6_out[8], oq5_out[8], oq4_out[8], oq3_out[8], oq2_out[8], oq1_out[8],
      oq0_out[8]
    )
    oq_out_bit5 <= cat(
      oq15_out[7], oq14_out[7], oq13_out[7], oq12_out[7], oq11_out[7], oq10_out[7], oq9_out[7],
      oq8_out[7], oq7_out[7], oq6_out[7], oq5_out[7], oq4_out[7], oq3_out[7], oq2_out[7], oq1_out[7],
      oq0_out[7]
    )
    oq_out_bit4 <= cat(
      oq15_out[6], oq14_out[6], oq13_out[6], oq12_out[6], oq11_out[6], oq10_out[6], oq9_out[6],
      oq8_out[6], oq7_out[6], oq6_out[6], oq5_out[6], oq4_out[6], oq3_out[6], oq2_out[6], oq1_out[6],
      oq0_out[6]
    )
    oq_out_bit3 <= cat(
      oq15_out[5], oq14_out[5], oq13_out[5], oq12_out[5], oq11_out[5], oq10_out[5], oq9_out[5],
      oq8_out[5], oq7_out[5], oq6_out[5], oq5_out[5], oq4_out[5], oq3_out[5], oq2_out[5], oq1_out[5],
      oq0_out[5]
    )
    oq_out_bit2 <= cat(
      oq15_out[4], oq14_out[4], oq13_out[4], oq12_out[4], oq11_out[4], oq10_out[4], oq9_out[4],
      oq8_out[4], oq7_out[4], oq6_out[4], oq5_out[4], oq4_out[4], oq3_out[4], oq2_out[4], oq1_out[4],
      oq0_out[4]
    )
    oq_out_bit1 <= cat(
      oq15_out[3], oq14_out[3], oq13_out[3], oq12_out[3], oq11_out[3], oq10_out[3], oq9_out[3],
      oq8_out[3], oq7_out[3], oq6_out[3], oq5_out[3], oq4_out[3], oq3_out[3], oq2_out[3], oq1_out[3],
      oq0_out[3]
    )
    oq_out_bit0 <= cat(
      oq15_out[2], oq14_out[2], oq13_out[2], oq12_out[2], oq11_out[2], oq10_out[2], oq9_out[2],
      oq8_out[2], oq7_out[2], oq6_out[2], oq5_out[2], oq4_out[2], oq3_out[2], oq2_out[2], oq1_out[2],
      oq0_out[2]
    )
    imiss2_oq_out <= cat(
      oq15_out[0], oq14_out[0], oq13_out[0], oq12_out[0], oq11_out[0], oq10_out[0], oq9_out[0],
      oq8_out[0], oq7_out[0], oq6_out[0], oq5_out[0], oq4_out[0], oq3_out[0], oq2_out[0], oq1_out[0],
      oq0_out[0]
    )
    imiss1_oq_out <= cat(
      oq15_out[1], oq14_out[1], oq13_out[1], oq12_out[1], oq11_out[1], oq10_out[1], oq9_out[1],
      oq8_out[1], oq7_out[1], oq6_out[1], oq5_out[1], oq4_out[1], oq3_out[1], oq2_out[1], oq1_out[1],
      oq0_out[1]
    )
    bcast_oq_out <= cat(
      oq15_out[10], oq14_out[10], oq13_out[10], oq12_out[10], oq11_out[10], oq10_out[10], oq9_out[10],
      oq8_out[10], oq7_out[10], oq6_out[10], oq5_out[10], oq4_out[10], oq3_out[10], oq2_out[10],
      oq1_out[10], oq0_out[10]
    )
    rdma_oq_out <= cat(
      oq15_out[11], oq14_out[11], oq13_out[11], oq12_out[11], oq11_out[11], oq10_out[11], oq9_out[11],
      oq8_out[11], oq7_out[11], oq6_out[11], oq5_out[11], oq4_out[11], oq3_out[11], oq2_out[11],
      oq1_out[11], oq0_out[11]
    )
    imiss1_rd_out <= reduce_or((imiss1_oq_out & rd_word_line))
    imiss2_rd_out <= reduce_or((imiss2_oq_out & rd_word_line))
    oq_bcast_out <= reduce_or((bcast_oq_out & rd_word_line))
    oq_rdma_out <= reduce_or((rdma_oq_out & rd_word_line))
    xbar0_cnt_plus1 <= (xbar0_cnt + lit(1, width: 2)).resize(2)
    xbar0_cnt_minus1 <= (xbar0_cnt - lit(1, width: 2))
    xbar1_cnt_plus1 <= (xbar1_cnt + lit(1, width: 2)).resize(2)
    xbar1_cnt_minus1 <= (xbar1_cnt - lit(1, width: 2))
    xbar2_cnt_plus1 <= (xbar2_cnt + lit(1, width: 2)).resize(2)
    xbar2_cnt_minus1 <= (xbar2_cnt - lit(1, width: 2))
    xbar3_cnt_plus1 <= (xbar3_cnt + lit(1, width: 2)).resize(2)
    xbar3_cnt_minus1 <= (xbar3_cnt - lit(1, width: 2))
    xbar4_cnt_plus1 <= (xbar4_cnt + lit(1, width: 2)).resize(2)
    xbar4_cnt_minus1 <= (xbar4_cnt - lit(1, width: 2))
    xbar5_cnt_plus1 <= (xbar5_cnt + lit(1, width: 2)).resize(2)
    xbar5_cnt_minus1 <= (xbar5_cnt - lit(1, width: 2))
    xbar6_cnt_plus1 <= (xbar6_cnt + lit(1, width: 2)).resize(2)
    xbar6_cnt_minus1 <= (xbar6_cnt - lit(1, width: 2))
    xbar7_cnt_plus1 <= (xbar7_cnt + lit(1, width: 2)).resize(2)
    xbar7_cnt_minus1 <= (xbar7_cnt - lit(1, width: 2))
    dir_hit_c6 <= reduce_or(dirdp_req_vec_c6)
    rdma_req_sent_c7 <= (reduce_or(sctag_cpx_req_cq) & rdma_to_xbarq_c7)
    ack_idle_state_in_l <= (~rdma_state_in_0_0)
    oqctl_st_complete_c6 <= (rdma_state_in_0_0 & (~rdma_state_0_0))
    diag_lddata_sel_c7 <= ((diag_data_sel_c7 & (~store_inst_c7)) | tagctl_fwd_req_ld_c6)
    diag_ldtag_sel_c7 <= (diag_tag_sel_c7 & (~store_inst_c7))
    diag_ldvuad_sel_c7 <= (diag_vuad_sel_c7 & (~store_inst_c7))
    diag_def_sel_c7 <= (~((diag_lddata_sel_c7 | diag_ldtag_sel_c7) | diag_ldvuad_sel_c7))
    mux_csr_sel_c7 <= csr_reg_rd_en_c8
    sel_inval_c7 <= ((((oqctl_sel_inval_c7 | diag_lddata_sel_c8) | diag_ldtag_sel_c8) | diag_ldvuad_sel_c8) | fwd_req_vld_ld_c7)
    sel_old_data_c7 <= ((oqctl_sel_old_req_c7 | oqctl_sel_oq_c7) | oqctl_prev_data_c7)
    sel_mux3_c6 <= reduce_or(dec_cpuid_c6[3..0])
    reset_flop_si <= lit(0, width: 1)
    ff_int_bcast_c6_si <= lit(0, width: 1)
    dec_cpu_c6 <= ff_dec_cpu_c6_q
    ff_dec_cpu_c6_si <= lit(0, width: 8)
    dec_cpu_c7 <= ff_dec_cpu_c7_q
    ff_dec_cpu_c7_si <= lit(0, width: 8)
    ff_sel_dec_vec_c7_si <= lit(0, width: 1)
    ff_diag_acc_c8_si <= lit(0, width: 1)
    ff_sel_stinv_req_c6_si <= lit(0, width: 1)
    ff_sel_inv_vec_c6_si <= lit(0, width: 1)
    ff_sel_dec_vec_c5_d1_si <= lit(0, width: 1)
    req_out_c6 <= mux_req_out_c6_dout
    mux_req_out_c6_in3 <= lit(0, width: 8)
    mux_req_out_c6_sel0 <= sel_dec_vec_c5_d1
    mux_req_out_c6_sel1 <= sel_req_out_c6_1_1
    mux_req_out_c6_sel2 <= sel_req_out_c6_2_2
    mux_req_out_c6_sel3 <= sel_req_out_c6_3_3
    req_out_c7 <= ff_req_out_c7_q
    ff_req_out_c7_si <= lit(0, width: 8)
    ff_imiss1_out_c6_si <= lit(0, width: 1)
    ff_imiss1_out_c7_si <= lit(0, width: 1)
    ff_imiss1_out_c8_si <= lit(0, width: 1)
    imiss2_req_vec_c7 <= ff_imiss2_req_vec_c7_q
    ff_imiss2_req_vec_c7_si <= lit(0, width: 8)
    ff_c6_req_vld_si <= lit(0, width: 1)
    ff_sel_c7_req_d1_si <= lit(0, width: 1)
    mux1_req_vec_c6 <= mux_mux1_req_vec_c6_dout
    mux_mux1_req_vec_c6_in3 <= lit(0, width: 8)
    mux_mux1_imiss1_c6_sel0 <= (~sel_c7_req)
    imiss2_to_xbar_tmp_c6 <= mux_mux1_imiss2_c6_dout
    mux_mux1_imiss2_c6_sel0 <= (~sel_c7_req)
    ff_rdma_inv_c7_si <= lit(0, width: 1)
    mux_mux1_rdma_c6_sel0 <= (~sel_c7_req)
    mux2_req_vec_c6 <= mux_mux2_req_c6_dout
    mux_mux2_req_c6_sel0 <= (~mux2_sel_inv_vec_c6)
    mux3_req_vec_c6 <= mux_mux3_req_vec_c6_dout
    mux_mux3_req_vec_c6_sel0 <= (~mux3_sel_oq_req)
    mux_imiss1_oq_or_pipe_sel0 <= (~mux3_sel_oq_req)
    mux_rdma_oq_or_pipe_sel0 <= (~mux3_sel_oq_req)
    imiss2_oq_or_pipe <= mux_imiss2_oq_or_pipe_dout
    mux_imiss2_oq_or_pipe_sel0 <= (~mux3_sel_oq_req)
    req_to_xbarq_c6 <= mux_req_to_xbar_c6_dout
    mux_req_to_xbar_c6_sel1 <= (~sel_old_req)
    req_to_xbarq_c7 <= ff_xbar_req_c7_q
    ff_xbar_req_c7_si <= lit(0, width: 8)
    mux_imiss1_to_xbar_c6_sel1 <= (~sel_old_req)
    ff_imiss1_to_xbarq_c7_si <= lit(0, width: 1)
    mux_rdma_to_xbar_c6_sel1 <= (~sel_old_req)
    ff_rdma_to_xbarq_c7_si <= lit(0, width: 1)
    imiss2_to_xbarq_c6 <= mux_imiss2_to_xbar_c6_dout
    mux_imiss2_to_xbar_c6_sel1 <= (~sel_old_req)
    imiss2_to_xbarq_c7 <= ff_imiss2_to_xbarq_c7_q
    ff_imiss2_to_xbarq_c7_si <= lit(0, width: 8)
    ff_bcast_req_c6_si <= lit(0, width: 1)
    mux_bcast_req_pipe_sel1 <= (~sel_c7_req)
    mux_bcast_req_oq_or_pipe_sel0 <= (~oq_count_nonzero)
    mux_bcast_to_xbar_c6_sel1 <= (~sel_old_req)
    ff_bcast_to_xbar_c7_si <= lit(0, width: 1)
    mux_allow_req_c6_sel1 <= (~sel_old_req)
    ff_allow_req_c7_si <= lit(0, width: 1)
    ff_fwd_req_ret_c6_si <= lit(0, width: 1)
    ff_fwd_req_ret_c7_si <= lit(0, width: 1)
    ff_int_ack_c6_si <= lit(0, width: 1)
    ff_int_ack_c7_si <= lit(0, width: 1)
    ff_ld_hit_c6_si <= lit(0, width: 1)
    ff_ld_hit_c7_si <= lit(0, width: 1)
    ff_st_req_c6_si <= lit(0, width: 1)
    ff_st_req_c7_si <= lit(0, width: 1)
    ff_strst_ack_c6_si <= lit(0, width: 1)
    ff_strst_ack_c7_si <= lit(0, width: 1)
    ff_rmo_st_c6_si <= lit(0, width: 1)
    ff_rmo_st_c7_si <= lit(0, width: 1)
    ff_sel_inv_vec_c7_si <= lit(0, width: 1)
    ff_uerr_ack_c6_si <= lit(0, width: 1)
    ff_uerr_ack_c7_si <= lit(0, width: 1)
    ff_st_ack_c6_si <= lit(0, width: 1)
    ff_st_ack_c7_si <= lit(0, width: 1)
    ff_cerr_ack_c6_si <= lit(0, width: 1)
    ff_cerr_ack_c7_si <= lit(0, width: 1)
    ff_strld_inst_c7_si <= lit(0, width: 1)
    ff_atm_inst_c7_si <= lit(0, width: 1)
    ff_l2_miss_c6_si <= lit(0, width: 1)
    ff_l2_miss_c7_si <= lit(0, width: 1)
    ff_pf_inst_c6_si <= lit(0, width: 1)
    ff_pf_inst_c7_si <= lit(0, width: 1)
    load_ret <= mux_load_ret_dout
    mux_load_ret_in0 <= lit(0, width: 4)
    mux_load_ret_in1 <= lit(11, width: 4)
    mux_load_ret_sel0 <= (~fwd_req_ret_c7)
    stack_ret <= mux_stack_ret_dout
    mux_stack_ret_in0 <= lit(4, width: 4)
    mux_stack_ret_in1 <= lit(11, width: 4)
    mux_stack_ret_sel0 <= (~fwd_req_ret_c7)
    imiss_err_or_int_rqtyp_c7 <= mux_imiss_err_or_intreq_c5_dout
    mux_imiss_err_or_intreq_c5_in0 <= lit(1, width: 4)
    mux_imiss_err_or_intreq_c5_in1 <= lit(7, width: 4)
    mux_imiss_err_or_intreq_c5_in2 <= lit(12, width: 4)
    rqtyp_rtn_c7 <= mux_req_type_c7_dout
    mux_req_type_c7_in2 <= lit(3, width: 4)
    ff_inc_wr_ptr_d1_si <= lit(0, width: 1)
    ff_inc_wr_ptr_d1_1_si <= lit(0, width: 1)
    ff_inc_wr_ptr_d1_2_si <= lit(0, width: 1)
    enc_wr_ptr_d1 <= ff_enc_wr_ptr_d1_q
    ff_enc_wr_ptr_d1_si <= lit(0, width: 4)
    wr_ptr <= mux_wr_ptr_dout
    mux_wr_ptr_sel1 <= (~inc_wr_ptr_d1_1)
    ff_wr_ptr15to1_d1_din <= wr_ptr[15..1]
    ff_wr_ptr15to1_d1_si <= lit(0, width: 15)
    ff_wr_ptr0_d1_si <= lit(0, width: 1)
    ff_inc_rd_ptr_d1_si <= lit(0, width: 1)
    ff_inc_rd_ptr_d1_1_si <= lit(0, width: 1)
    ff_inc_rd_ptr_d1_2_si <= lit(0, width: 1)
    rd_ptr <= mux_rd_ptr_dout
    mux_rd_ptr_sel1 <= (~inc_rd_ptr_d1_1)
    ff_rd_ptr15to1_d1_din <= rd_ptr[15..1]
    ff_rd_ptr15to1_d1_si <= lit(0, width: 15)
    ff_rd_ptr0_d1_si <= lit(0, width: 1)
    enc_wr_ptr_d2 <= ff_enc_wr_ptr_d2_q
    ff_enc_wr_ptr_d2_si <= lit(0, width: 4)
    enc_rd_ptr_d1 <= ff_enc_rd_ptr_d1_q
    ff_enc_rd_ptr_d1_si <= lit(0, width: 4)
    ff_inc_wr_ptr_d2_si <= lit(0, width: 1)
    oq_count_d1 <= ff_oq_cnt_d1_q
    ff_oq_cnt_d1_si <= lit(0, width: 5)
    oq_count_plus_1_d1 <= ff_oq_cnt_plus1_d1_q
    ff_oq_cnt_plus1_d1_si <= lit(0, width: 5)
    oq_count_minus_1_d1 <= ff_oq_cnt_minus1_d1_q
    ff_oq_cnt_minus1_d1_si <= lit(0, width: 5)
    oq_count_p <= mux_oq_count_dout
    ff_oq_count_15_d1_si <= lit(0, width: 1)
    ff_oq_count_16_d1_si <= lit(0, width: 1)
    ff_oqctl_arbctl_full_px2_si <= lit(0, width: 1)
    ff_oq_count_nonzero_d1_si <= lit(0, width: 1)
    ff_old_req_vld_d1_si <= lit(0, width: 1)
    ff_oq0_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq0_out_en <= wr_word_line[0]
    oq0_out <= ff_oq0_out_q
    ff_oq0_out_si <= lit(0, width: 12)
    ff_oq1_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq1_out_en <= wr_word_line[1]
    oq1_out <= ff_oq1_out_q
    ff_oq1_out_si <= lit(0, width: 12)
    ff_oq2_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq2_out_en <= wr_word_line[2]
    oq2_out <= ff_oq2_out_q
    ff_oq2_out_si <= lit(0, width: 12)
    ff_oq3_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq3_out_en <= wr_word_line[3]
    oq3_out <= ff_oq3_out_q
    ff_oq3_out_si <= lit(0, width: 12)
    ff_oq4_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq4_out_en <= wr_word_line[4]
    oq4_out <= ff_oq4_out_q
    ff_oq4_out_si <= lit(0, width: 12)
    ff_oq5_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq5_out_en <= wr_word_line[5]
    oq5_out <= ff_oq5_out_q
    ff_oq5_out_si <= lit(0, width: 12)
    ff_oq6_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq6_out_en <= wr_word_line[6]
    oq6_out <= ff_oq6_out_q
    ff_oq6_out_si <= lit(0, width: 12)
    ff_oq7_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq7_out_en <= wr_word_line[7]
    oq7_out <= ff_oq7_out_q
    ff_oq7_out_si <= lit(0, width: 12)
    ff_oq8_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq8_out_en <= wr_word_line[8]
    oq8_out <= ff_oq8_out_q
    ff_oq8_out_si <= lit(0, width: 12)
    ff_oq9_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq9_out_en <= wr_word_line[9]
    oq9_out <= ff_oq9_out_q
    ff_oq9_out_si <= lit(0, width: 12)
    ff_oq10_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq10_out_en <= wr_word_line[10]
    oq10_out <= ff_oq10_out_q
    ff_oq10_out_si <= lit(0, width: 12)
    ff_oq11_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq11_out_en <= wr_word_line[11]
    oq11_out <= ff_oq11_out_q
    ff_oq11_out_si <= lit(0, width: 12)
    ff_oq12_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq12_out_en <= wr_word_line[12]
    oq12_out <= ff_oq12_out_q
    ff_oq12_out_si <= lit(0, width: 12)
    ff_oq13_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq13_out_en <= wr_word_line[13]
    oq13_out <= ff_oq13_out_q
    ff_oq13_out_si <= lit(0, width: 12)
    ff_oq14_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq14_out_en <= wr_word_line[14]
    oq14_out <= ff_oq14_out_q
    ff_oq14_out_si <= lit(0, width: 12)
    ff_oq15_out_din <= cat(rdma_inv_c7, bcast_req_c7, req_out_c7, imiss1_out_c7, imiss2_out_c7)
    ff_oq15_out_en <= wr_word_line[15]
    oq15_out <= ff_oq15_out_q
    ff_oq15_out_si <= lit(0, width: 12)
    xbar0_cnt_p <= mux_xbar0_cnt_dout
    mux_xbar0_cnt_sel0 <= inc_xbar_cnt_0_0
    mux_xbar0_cnt_sel1 <= (~inc_xbar_cnt_0_0)
    ff_xbar0_en <= change_xbar_cnt_0_0
    xbar0_cnt <= ff_xbar0_q
    ff_xbar0_si <= lit(0, width: 2)
    xbar1_cnt_p <= mux_xbar1_cnt_dout
    mux_xbar1_cnt_sel0 <= inc_xbar_cnt_1_1
    mux_xbar1_cnt_sel1 <= (~inc_xbar_cnt_1_1)
    ff_xbar1_en <= change_xbar_cnt_1_1
    xbar1_cnt <= ff_xbar1_q
    ff_xbar1_si <= lit(0, width: 2)
    xbar2_cnt_p <= mux_xbar2_cnt_dout
    mux_xbar2_cnt_sel0 <= inc_xbar_cnt_2_2
    mux_xbar2_cnt_sel1 <= (~inc_xbar_cnt_2_2)
    ff_xbar2_en <= change_xbar_cnt_2_2
    xbar2_cnt <= ff_xbar2_q
    ff_xbar2_si <= lit(0, width: 2)
    xbar3_cnt_p <= mux_xbar3_cnt_dout
    mux_xbar3_cnt_sel0 <= inc_xbar_cnt_3_3
    mux_xbar3_cnt_sel1 <= (~inc_xbar_cnt_3_3)
    ff_xbar3_en <= change_xbar_cnt_3_3
    xbar3_cnt <= ff_xbar3_q
    ff_xbar3_si <= lit(0, width: 2)
    xbar4_cnt_p <= mux_xbar4_cnt_dout
    mux_xbar4_cnt_sel0 <= inc_xbar_cnt_4_4
    mux_xbar4_cnt_sel1 <= (~inc_xbar_cnt_4_4)
    ff_xbar4_en <= change_xbar_cnt_4_4
    xbar4_cnt <= ff_xbar4_q
    ff_xbar4_si <= lit(0, width: 2)
    xbar5_cnt_p <= mux_xbar5_cnt_dout
    mux_xbar5_cnt_sel0 <= inc_xbar_cnt_5_5
    mux_xbar5_cnt_sel1 <= (~inc_xbar_cnt_5_5)
    ff_xbar5_en <= change_xbar_cnt_5_5
    xbar5_cnt <= ff_xbar5_q
    ff_xbar5_si <= lit(0, width: 2)
    xbar6_cnt_p <= mux_xbar6_cnt_dout
    mux_xbar6_cnt_sel0 <= inc_xbar_cnt_6_6
    mux_xbar6_cnt_sel1 <= (~inc_xbar_cnt_6_6)
    ff_xbar6_en <= change_xbar_cnt_6_6
    xbar6_cnt <= ff_xbar6_q
    ff_xbar6_si <= lit(0, width: 2)
    xbar7_cnt_p <= mux_xbar7_cnt_dout
    mux_xbar7_cnt_sel0 <= inc_xbar_cnt_7_7
    mux_xbar7_cnt_sel1 <= (~inc_xbar_cnt_7_7)
    ff_xbar7_en <= change_xbar_cnt_7_7
    xbar7_cnt <= ff_xbar7_q
    ff_xbar7_si <= lit(0, width: 2)
    ff_rdma_wr_comp_c5_si <= lit(0, width: 1)
    ff_rdma_req_state_0_si <= lit(0, width: 1)
    ff_rdma_state_din <= cat(rdma_state_in_2_2, rdma_state_in_1_1)
    ff_rdma_state_si <= lit(0, width: 2)
    ff_oqctl_st_complete_c6_si <= lit(0, width: 1)
    ff_store_inst_c6_si <= lit(0, width: 1)
    ff_store_inst_c7_si <= lit(0, width: 1)
    ff_csr_reg_rd_en_c8_si <= lit(0, width: 1)
    ff_sel_inval_c7_si <= lit(0, width: 1)
    ff_fwd_req_vld_ld_c7_si <= lit(0, width: 1)
    ff_diag_data_sel_c7_si <= lit(0, width: 1)
    ff_diag_lddata_sel_c8_si <= lit(0, width: 1)
    ff_diag_tag_sel_c7_si <= lit(0, width: 1)
    ff_diag_ldtag_sel_c8_si <= lit(0, width: 1)
    ff_diag_vuad_sel_c7_si <= lit(0, width: 1)
    ff_diag_ldvuad_sel_c8_si <= lit(0, width: 1)
    ff_diag_def_sel_c8_si <= lit(0, width: 1)
    inst_cpuid_c6 <= ff_dirvec_cpuid_c6_q
    ff_dirvec_cpuid_c6_si <= lit(0, width: 3)
    cpuid_c5 <= mux_dirvec_cpuid_c5_dout
    mux_dirvec_cpuid_c5_sel0 <= (~imiss1_out_c6)
    dec_cpuid_c6 <= ff_dec_cpuid_c6_q
    ff_dec_cpuid_c6_si <= lit(0, width: 7)
    lkup_bank_ena_icd_c5 <= ff_lkup_bank_ena_icd_c5_q
    ff_lkup_bank_ena_icd_c5_si <= lit(0, width: 4)
    lkup_bank_ena_dcd_c5 <= ff_lkup_bank_ena_dcd_c5_q
    ff_lkup_bank_ena_dcd_c5_si <= lit(0, width: 4)
    mux_vec_sel_c6_unqual <= ff_mux_vec_sel_c6_q
    ff_mux_vec_sel_c6_si <= lit(0, width: 4)
    dec_cpu_c5_0_0 <= ((arbdp_cpuid_c5 == lit(0, width: 3)) | int_bcast_c5)
    dec_cpu_c5_1_1 <= ((arbdp_cpuid_c5 == lit(1, width: 3)) | int_bcast_c5)
    dec_cpu_c5_2_2 <= ((arbdp_cpuid_c5 == lit(2, width: 3)) | int_bcast_c5)
    dec_cpu_c5_3_3 <= ((arbdp_cpuid_c5 == lit(3, width: 3)) | int_bcast_c5)
    dec_cpu_c5_4_4 <= ((arbdp_cpuid_c5 == lit(4, width: 3)) | int_bcast_c5)
    dec_cpu_c5_5_5 <= ((arbdp_cpuid_c5 == lit(5, width: 3)) | int_bcast_c5)
    dec_cpu_c5_6_6 <= ((arbdp_cpuid_c5 == lit(6, width: 3)) | int_bcast_c5)
    dec_cpu_c5_7_7 <= ((arbdp_cpuid_c5 == lit(7, width: 3)) | int_bcast_c5)
    dec_cpu_c5 <= cat(
      dec_cpu_c5_7_7, dec_cpu_c5_6_6, dec_cpu_c5_5_5, dec_cpu_c5_4_4, dec_cpu_c5_3_3, dec_cpu_c5_2_2,
      dec_cpu_c5_1_1, dec_cpu_c5_0_0
    )
    sel_req_out_c6_1_1 <= (sel_dec_vec_c6_d1 & (~sel_dec_vec_c5_d1))
    sel_req_out_c6_2_2 <= (((sel_stinv_req_c6 | sel_inv_vec_c6) & (~sel_dec_vec_c5_d1)) & (~sel_dec_vec_c6_d1))
    sel_req_out_c6_3_3 <= (~(((sel_stinv_req_c6 | sel_inv_vec_c6) | sel_dec_vec_c5_d1) | sel_dec_vec_c6_d1))
    sel_req_out_c6 <= cat(sel_req_out_c6_3_3, sel_req_out_c6_2_2, sel_req_out_c6_1_1, sel_dec_vec_c5_d1)
    oqctl_rqtyp_rtn_c7_0_0 <= rqtyp_rtn_c7[0]
    oqctl_rqtyp_rtn_c7_1_1 <= ((rqtyp_rtn_c7[1] | str_ld_hit_c7) | strst_ack_c7)
    oqctl_rqtyp_rtn_c7_2_2 <= rqtyp_rtn_c7[2]
    oqctl_rqtyp_rtn_c7_3_3 <= rqtyp_rtn_c7[3]
    oqctl_rqtyp_rtn_c7 <= cat(
      oqctl_rqtyp_rtn_c7_3_3, oqctl_rqtyp_rtn_c7_2_2, oqctl_rqtyp_rtn_c7_1_1, oqctl_rqtyp_rtn_c7_0_0
    )
    enc_wr_ptr_0_0 <= (((((((wr_ptr[1] | wr_ptr[3]) | wr_ptr[5]) | wr_ptr[7]) | wr_ptr[9]) | wr_ptr[11]) | wr_ptr[13]) | wr_ptr[15])
    _enc_wr_ptr_1_1_1 = ((((((wr_ptr[2] | wr_ptr[3]) | wr_ptr[6]) | wr_ptr[7]) | wr_ptr[10]) | wr_ptr[11]) | wr_ptr[14])
    enc_wr_ptr_1_1 <= (_enc_wr_ptr_1_1_1 | wr_ptr[15])
    _enc_wr_ptr_2_2_2 = ((((((wr_ptr[4] | wr_ptr[5]) | wr_ptr[6]) | wr_ptr[7]) | wr_ptr[12]) | wr_ptr[13]) | wr_ptr[14])
    enc_wr_ptr_2_2 <= (_enc_wr_ptr_2_2_2 | wr_ptr[15])
    _enc_wr_ptr_3_3_3 = ((((((wr_ptr[8] | wr_ptr[9]) | wr_ptr[10]) | wr_ptr[11]) | wr_ptr[12]) | wr_ptr[13]) | wr_ptr[14])
    enc_wr_ptr_3_3 <= (_enc_wr_ptr_3_3_3 | wr_ptr[15])
    enc_wr_ptr <= cat(enc_wr_ptr_3_3, enc_wr_ptr_2_2, enc_wr_ptr_1_1, enc_wr_ptr_0_0)
    wr_ptr_d1_0_0 <= (~wr_ptr0_n_d1)
    wr_ptr_d1 <= cat(ff_wr_ptr15to1_d1_q, wr_ptr_d1_0_0)
    enc_rd_ptr_0_0 <= (((((((rd_ptr[1] | rd_ptr[3]) | rd_ptr[5]) | rd_ptr[7]) | rd_ptr[9]) | rd_ptr[11]) | rd_ptr[13]) | rd_ptr[15])
    _enc_rd_ptr_1_1_4 = ((((((rd_ptr[2] | rd_ptr[3]) | rd_ptr[6]) | rd_ptr[7]) | rd_ptr[10]) | rd_ptr[11]) | rd_ptr[14])
    enc_rd_ptr_1_1 <= (_enc_rd_ptr_1_1_4 | rd_ptr[15])
    _enc_rd_ptr_2_2_5 = ((((((rd_ptr[4] | rd_ptr[5]) | rd_ptr[6]) | rd_ptr[7]) | rd_ptr[12]) | rd_ptr[13]) | rd_ptr[14])
    enc_rd_ptr_2_2 <= (_enc_rd_ptr_2_2_5 | rd_ptr[15])
    _enc_rd_ptr_3_3_6 = ((((((rd_ptr[8] | rd_ptr[9]) | rd_ptr[10]) | rd_ptr[11]) | rd_ptr[12]) | rd_ptr[13]) | rd_ptr[14])
    enc_rd_ptr_3_3 <= (_enc_rd_ptr_3_3_6 | rd_ptr[15])
    enc_rd_ptr <= cat(enc_rd_ptr_3_3, enc_rd_ptr_2_2, enc_rd_ptr_1_1, enc_rd_ptr_0_0)
    rd_ptr_d1_0_0 <= (~rd_ptr0_n_d1)
    rd_ptr_d1 <= cat(ff_rd_ptr15to1_d1_q, rd_ptr_d1_0_0)
    oq_rd_out_0_0 <= reduce_or((oq_out_bit0 & rd_word_line))
    oq_rd_out_1_1 <= reduce_or((oq_out_bit1 & rd_word_line))
    oq_rd_out_2_2 <= reduce_or((oq_out_bit2 & rd_word_line))
    oq_rd_out_3_3 <= reduce_or((oq_out_bit3 & rd_word_line))
    oq_rd_out_4_4 <= reduce_or((oq_out_bit4 & rd_word_line))
    oq_rd_out_5_5 <= reduce_or((oq_out_bit5 & rd_word_line))
    oq_rd_out_6_6 <= reduce_or((oq_out_bit6 & rd_word_line))
    oq_rd_out_7_7 <= reduce_or((oq_out_bit7 & rd_word_line))
    oq_rd_out <= cat(
      oq_rd_out_7_7, oq_rd_out_6_6, oq_rd_out_5_5, oq_rd_out_4_4, oq_rd_out_3_3, oq_rd_out_2_2,
      oq_rd_out_1_1, oq_rd_out_0_0
    )
    xbarq_full_0_0 <= xbar0_cnt[1]
    xbarq_full_1_1 <= xbar1_cnt[1]
    xbarq_full_2_2 <= xbar2_cnt[1]
    xbarq_full_3_3 <= xbar3_cnt[1]
    xbarq_full_4_4 <= xbar4_cnt[1]
    xbarq_full_5_5 <= xbar5_cnt[1]
    xbarq_full_6_6 <= xbar6_cnt[1]
    xbarq_full_7_7 <= xbar7_cnt[1]
    xbarq_full <= cat(
      xbarq_full_7_7, xbarq_full_6_6, xbarq_full_5_5, xbarq_full_4_4, xbarq_full_3_3, xbarq_full_2_2,
      xbarq_full_1_1, xbarq_full_0_0
    )
    xbarq_cnt1_0_0 <= xbar0_cnt[0]
    xbarq_cnt1_1_1 <= xbar1_cnt[0]
    xbarq_cnt1_2_2 <= xbar2_cnt[0]
    xbarq_cnt1_3_3 <= xbar3_cnt[0]
    xbarq_cnt1_4_4 <= xbar4_cnt[0]
    xbarq_cnt1_5_5 <= xbar5_cnt[0]
    xbarq_cnt1_6_6 <= xbar6_cnt[0]
    xbarq_cnt1_7_7 <= xbar7_cnt[0]
    xbarq_cnt1 <= cat(
      xbarq_cnt1_7_7, xbarq_cnt1_6_6, xbarq_cnt1_5_5, xbarq_cnt1_4_4, xbarq_cnt1_3_3, xbarq_cnt1_2_2,
      xbarq_cnt1_1_1, xbarq_cnt1_0_0
    )
    inc_xbar_cnt_0_0 <= ((que_in_xbarq_c7[0] & (~xbarq_full_0_0)) & (~cpx_sctag_grant_cx[0]))
    inc_xbar_cnt_1_1 <= ((que_in_xbarq_c7[1] & (~xbarq_full_1_1)) & (~cpx_sctag_grant_cx[1]))
    inc_xbar_cnt_2_2 <= ((que_in_xbarq_c7[2] & (~xbarq_full_2_2)) & (~cpx_sctag_grant_cx[2]))
    inc_xbar_cnt_3_3 <= ((que_in_xbarq_c7[3] & (~xbarq_full_3_3)) & (~cpx_sctag_grant_cx[3]))
    inc_xbar_cnt_4_4 <= ((que_in_xbarq_c7[4] & (~xbarq_full_4_4)) & (~cpx_sctag_grant_cx[4]))
    inc_xbar_cnt_5_5 <= ((que_in_xbarq_c7[5] & (~xbarq_full_5_5)) & (~cpx_sctag_grant_cx[5]))
    inc_xbar_cnt_6_6 <= ((que_in_xbarq_c7[6] & (~xbarq_full_6_6)) & (~cpx_sctag_grant_cx[6]))
    inc_xbar_cnt_7_7 <= ((que_in_xbarq_c7[7] & (~xbarq_full_7_7)) & (~cpx_sctag_grant_cx[7]))
    inc_xbar_cnt <= cat(
      inc_xbar_cnt_7_7, inc_xbar_cnt_6_6, inc_xbar_cnt_5_5, inc_xbar_cnt_4_4, inc_xbar_cnt_3_3,
      inc_xbar_cnt_2_2, inc_xbar_cnt_1_1, inc_xbar_cnt_0_0
    )
    dec_xbar_cnt_0_0 <= ((~que_in_xbarq_c7[0]) & cpx_sctag_grant_cx[0])
    dec_xbar_cnt_1_1 <= ((~que_in_xbarq_c7[1]) & cpx_sctag_grant_cx[1])
    dec_xbar_cnt_2_2 <= ((~que_in_xbarq_c7[2]) & cpx_sctag_grant_cx[2])
    dec_xbar_cnt_3_3 <= ((~que_in_xbarq_c7[3]) & cpx_sctag_grant_cx[3])
    dec_xbar_cnt_4_4 <= ((~que_in_xbarq_c7[4]) & cpx_sctag_grant_cx[4])
    dec_xbar_cnt_5_5 <= ((~que_in_xbarq_c7[5]) & cpx_sctag_grant_cx[5])
    dec_xbar_cnt_6_6 <= ((~que_in_xbarq_c7[6]) & cpx_sctag_grant_cx[6])
    dec_xbar_cnt_7_7 <= ((~que_in_xbarq_c7[7]) & cpx_sctag_grant_cx[7])
    dec_xbar_cnt <= cat(
      dec_xbar_cnt_7_7, dec_xbar_cnt_6_6, dec_xbar_cnt_5_5, dec_xbar_cnt_4_4, dec_xbar_cnt_3_3,
      dec_xbar_cnt_2_2, dec_xbar_cnt_1_1, dec_xbar_cnt_0_0
    )
    nochange_xbar_cnt_0_0 <= ((~dec_xbar_cnt_0_0) & (~inc_xbar_cnt_0_0))
    nochange_xbar_cnt_1_1 <= ((~dec_xbar_cnt_1_1) & (~inc_xbar_cnt_1_1))
    nochange_xbar_cnt_2_2 <= ((~dec_xbar_cnt_2_2) & (~inc_xbar_cnt_2_2))
    nochange_xbar_cnt_3_3 <= ((~dec_xbar_cnt_3_3) & (~inc_xbar_cnt_3_3))
    nochange_xbar_cnt_4_4 <= ((~dec_xbar_cnt_4_4) & (~inc_xbar_cnt_4_4))
    nochange_xbar_cnt_5_5 <= ((~dec_xbar_cnt_5_5) & (~inc_xbar_cnt_5_5))
    nochange_xbar_cnt_6_6 <= ((~dec_xbar_cnt_6_6) & (~inc_xbar_cnt_6_6))
    nochange_xbar_cnt_7_7 <= ((~dec_xbar_cnt_7_7) & (~inc_xbar_cnt_7_7))
    nochange_xbar_cnt <= cat(
      nochange_xbar_cnt_7_7, nochange_xbar_cnt_6_6, nochange_xbar_cnt_5_5, nochange_xbar_cnt_4_4,
      nochange_xbar_cnt_3_3, nochange_xbar_cnt_2_2, nochange_xbar_cnt_1_1, nochange_xbar_cnt_0_0
    )
    change_xbar_cnt_0_0 <= (~nochange_xbar_cnt_0_0)
    change_xbar_cnt_1_1 <= (~nochange_xbar_cnt_1_1)
    change_xbar_cnt_2_2 <= (~nochange_xbar_cnt_2_2)
    change_xbar_cnt_3_3 <= (~nochange_xbar_cnt_3_3)
    change_xbar_cnt_4_4 <= (~nochange_xbar_cnt_4_4)
    change_xbar_cnt_5_5 <= (~nochange_xbar_cnt_5_5)
    change_xbar_cnt_6_6 <= (~nochange_xbar_cnt_6_6)
    change_xbar_cnt_7_7 <= (~nochange_xbar_cnt_7_7)
    change_xbar_cnt <= cat(
      change_xbar_cnt_7_7, change_xbar_cnt_6_6, change_xbar_cnt_5_5, change_xbar_cnt_4_4,
      change_xbar_cnt_3_3, change_xbar_cnt_2_2, change_xbar_cnt_1_1, change_xbar_cnt_0_0
    )
    _rdma_state_in_0_0_7 = (((ff_rdma_state_q[0] & (~dir_hit_c6)) | (ff_rdma_state_q[1] & rdma_req_sent_c7)) | rdma_state_0_0)
    rdma_state_in_0_0 <= (_rdma_state_in_0_0_7 & (~rdma_wr_comp_c5))
    rdma_state_in_1_1 <= (rdma_state_0_0 & rdma_wr_comp_c5)
    rdma_state_in_2_2 <= (((ff_rdma_state_q[0] & dir_hit_c6) | ff_rdma_state_q[1]) & (~rdma_req_sent_c7))
    rdma_state_in <= cat(rdma_state_in_2_2, rdma_state_in_1_1, rdma_state_in_0_0)
    rdma_state_0_0 <= (~ack_idle_state_l)
    rdma_state <= cat(ff_rdma_state_q, rdma_state_0_0)
    mux1_sel_data_c7_0_0 <= (diag_lddata_sel_c8 & (~rst_tri_en))
    mux1_sel_data_c7_1_1 <= (diag_ldtag_sel_c8 & (~rst_tri_en))
    mux1_sel_data_c7_2_2 <= (diag_ldvuad_sel_c8 & (~rst_tri_en))
    mux1_sel_data_c7_3_3 <= (diag_def_sel_c8 | rst_tri_en)
    mux1_sel_data_c7 <= cat(mux1_sel_data_c7_3_3, mux1_sel_data_c7_2_2, mux1_sel_data_c7_1_1, mux1_sel_data_c7_0_0)
    out_mux1_sel_c7_2_2 <= (~(oqctl_sel_old_req_c7 | oqctl_sel_oq_c7))
    out_mux1_sel_c7 <= cat(out_mux1_sel_c7_2_2, oqctl_sel_oq_c7, oqctl_sel_old_req_c7)
    out_mux2_sel_c7_1_1 <= (sel_inval_c7 & (~sel_old_data_c7))
    out_mux2_sel_c7_2_2 <= (~(sel_old_data_c7 | sel_inval_c7))
    out_mux2_sel_c7 <= cat(out_mux2_sel_c7_2_2, out_mux2_sel_c7_1_1, sel_old_data_c7)
    dec_cpuid_c5_0_0 <= (cpuid_c5 == lit(0, width: 3))
    dec_cpuid_c5_1_1 <= (cpuid_c5 == lit(1, width: 3))
    dec_cpuid_c5_2_2 <= (cpuid_c5 == lit(2, width: 3))
    dec_cpuid_c5_3_3 <= (cpuid_c5 == lit(3, width: 3))
    dec_cpuid_c5_4_4 <= (cpuid_c5 == lit(4, width: 3))
    dec_cpuid_c5_5_5 <= (cpuid_c5 == lit(5, width: 3))
    dec_cpuid_c5_6_6 <= (cpuid_c5 == lit(6, width: 3))
    dec_cpuid_c5 <= cat(
      dec_cpuid_c5_6_6, dec_cpuid_c5_5_5, dec_cpuid_c5_4_4, dec_cpuid_c5_3_3, dec_cpuid_c5_2_2,
      dec_cpuid_c5_1_1, dec_cpuid_c5_0_0
    )
    sel_mux1_c6_0_0 <= (dec_cpuid_c6[0] & (~rst_tri_en))
    sel_mux1_c6_1_1 <= (dec_cpuid_c6[1] & (~rst_tri_en))
    sel_mux1_c6_2_2 <= (dec_cpuid_c6[2] & (~rst_tri_en))
    sel_mux1_c6_3_3 <= ((~((dec_cpuid_c6[0] | dec_cpuid_c6[1]) | dec_cpuid_c6[2])) | rst_tri_en)
    sel_mux1_c6 <= cat(sel_mux1_c6_3_3, sel_mux1_c6_2_2, sel_mux1_c6_1_1, sel_mux1_c6_0_0)
    sel_mux2_c6_0_0 <= (dec_cpuid_c6[4] & (~rst_tri_en))
    sel_mux2_c6_1_1 <= (dec_cpuid_c6[5] & (~rst_tri_en))
    sel_mux2_c6_2_2 <= (dec_cpuid_c6[6] & (~rst_tri_en))
    sel_mux2_c6_3_3 <= ((~((dec_cpuid_c6[4] | dec_cpuid_c6[5]) | dec_cpuid_c6[6])) | rst_tri_en)
    sel_mux2_c6 <= cat(sel_mux2_c6_3_3, sel_mux2_c6_2_2, sel_mux2_c6_1_1, sel_mux2_c6_0_0)
    mux_vec_sel_c5_0_0 <= ((lkup_bank_ena_icd_c5[0] | lkup_bank_ena_dcd_c5[0]) | lkup_bank_ena_icd_c5[1])
    mux_vec_sel_c5_1_1 <= (lkup_bank_ena_dcd_c5[1] & (~mux_vec_sel_c5_0_0))
    mux_vec_sel_c5_2_2 <= (((lkup_bank_ena_icd_c5[2] | lkup_bank_ena_dcd_c5[2]) | lkup_bank_ena_icd_c5[3]) & (~(mux_vec_sel_c5_0_0 | mux_vec_sel_c5_1_1)))
    mux_vec_sel_c5_3_3 <= (~((mux_vec_sel_c5_0_0 | mux_vec_sel_c5_1_1) | mux_vec_sel_c5_2_2))
    mux_vec_sel_c5 <= cat(mux_vec_sel_c5_3_3, mux_vec_sel_c5_2_2, mux_vec_sel_c5_1_1, mux_vec_sel_c5_0_0)
    mux_vec_sel_c6_0_0 <= (mux_vec_sel_c6_unqual[0] & (~rst_tri_en))
    mux_vec_sel_c6_1_1 <= (mux_vec_sel_c6_unqual[1] & (~rst_tri_en))
    mux_vec_sel_c6_2_2 <= (mux_vec_sel_c6_unqual[2] & (~rst_tri_en))
    mux_vec_sel_c6_3_3 <= (mux_vec_sel_c6_unqual[3] | rst_tri_en)
    mux_vec_sel_c6 <= cat(mux_vec_sel_c6_3_3, mux_vec_sel_c6_2_2, mux_vec_sel_c6_1_1, mux_vec_sel_c6_0_0)
    so <= lit(0, width: 1)
  end
end
