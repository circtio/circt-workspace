# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_oqdp.v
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

# design/sys/iop/sctag/rtl/sctag_oqdp.v:48 (fixed configuration)
class SctagOqdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_oqdp"
  end

  output :so
  output :oq_array_data_in, width: 145
  output :sctag_cpx_data_ca, width: 145
  output :oqdp_tid_c8, width: 5
  input :arbdp_inst_l1way_c7, width: 2
  input :arbdp_inst_size_c7, width: 2
  input :arbdp_inst_tid_c7, width: 2
  input :arbdp_inst_nc_c7
  input :arbdp_inst_cpuid_c7, width: 3
  input :oqctl_rqtyp_rtn_c7, width: 4
  input :dirdp_way_info_c7, width: 3
  input :strst_ack_c7
  input :arbdp_oqdp_int_ret_c7, width: 18
  input :rst_tri_en
  input :fwd_req_ret_c7
  input :oqctl_int_ack_c7
  input :arbdp_oqdp_l1_index_c7, width: 6
  input :oqctl_imiss_hit_c8
  input :retdp_data_c8, width: 128
  input :retdp_err_c8, width: 3
  input :dirdp_inval_pckt_c7, width: 112
  input :retdp_diag_data_c7, width: 39
  input :tagdp_diag_data_c7, width: 28
  input :vuad_dp_diag_data_c7, width: 34
  input :oq_array_data_out, width: 145
  input :oqctl_pf_ack_c7
  input :oqctl_rmo_st_c7
  input :atm_inst_ack_c7
  input :str_ld_hit_c7
  input :oqctl_diag_acc_c8
  input :oqctl_cerr_ack_c7
  input :oqctl_uerr_ack_c7
  input :mux1_sel_data_c7, width: 4
  input :sel_array_out_l
  input :mux_csr_sel_c7
  input :sel_inval_c7
  input :out_mux1_sel_c7, width: 3
  input :out_mux2_sel_c7, width: 3
  input :arbdp_line_addr_c7, width: 2
  input :dc_inval_vld_c7
  input :ic_inval_vld_c7
  input :csr_rd_data_c8, width: 64
  input :oqctl_l2_miss_c7
  input :rclk
  input :si
  input :se

  wire :ext_inval_data_c8, width: 134
  wire :ext_retdp_data_c8, width: 134
  wire :staged_data_out_c9, width: 145
  wire :staged_cpx_packet_c9, width: 145
  wire :inst_tid_c8, width: 2
  wire :inst_nc_c8
  wire :tid_c7, width: 2
  wire :nc_bit_c7
  wire :tid_c8, width: 2
  wire :nc_bit_c8
  wire :oqctl_rqtyp_rtn_c8, width: 4
  wire :inval_buf_c7, width: 3
  wire :inval_buf_c8, width: 3
  wire :eff_oqarray_dout, width: 145
  wire :eff_oqarray_dout_d1, width: 145
  wire :tmp_inval_data_c7, width: 39
  wire :int_or_diag_sel_c7
  wire :ext_inval_data_c7, width: 128
  wire :mod_sz_field_st_c7, width: 3
  wire :l1_way_c8, width: 2
  wire :sel_c8
  wire :inst_cpuid_c8, width: 3
  wire :cpuid_c7, width: 3
  wire :cpuid_c8, width: 3
  wire :inst_inval_index_c8, width: 6
  wire :inval_index_c7, width: 6
  wire :dir_or_csr_data, width: 64
  wire :async_error_c7, width: 3
  wire :mod_sz_field_ld_c7, width: 3
  wire :ret_buf_c8, width: 3
  wire :inval_way_c7, width: 3
  wire :ret_way_c7, width: 3
  wire :inval_way_c8, width: 3
  wire :ret_way_c8, width: 3
  wire :inst_l1way_c7, width: 2
  wire :tmp_cpx_data_ca, width: 145
  wire :error_field_c7, width: 3
  wire :error_field_c8, width: 3
  wire :rtn_err_field_c8, width: 3
  wire :oqdp_cpx_data_c8, width: 145
  wire :hi_inval_c7, width: 4
  wire :hi_inval_c8, width: 4
  wire :cpx_hi_inval_c7, width: 4
  wire :rmo_st_c8
  wire :cpx_rmo_c7
  wire :csr_or_diag_sel_c7_111to64
  wire :csr_or_diag_sel_c7_127to112
  wire :mux1_sel_c8, width: 3
  wire :out_mux1_sel_c8, width: 3
  wire :mux2_sel_c8, width: 3
  wire :out_mux2_sel_c8, width: 3
  wire :sel_inval_c8
  wire :ff_arbdp_tid_c8_q, width: 2
  wire :ff_arbdp_tid_c8_si, width: 2
  wire :mux_tid_c7_dout, width: 2
  wire :mux_tid_c7_sel0
  wire :ff_tid_c8_q, width: 2
  wire :ff_tid_c8_si, width: 2
  wire :ff_arbdp_nc_c8_si
  wire :mux_nc_c7_sel0
  wire :ff_nc_c8_si
  wire :ff_rqtyp_rtn_c8_q, width: 4
  wire :ff_rqtyp_rtn_c8_si, width: 4
  wire :ff_l1_way_c8_q, width: 2
  wire :ff_l1_way_c8_si, width: 2
  wire :mux_l1_way_c7_dout, width: 2
  wire :mux_l1_way_c7_sel0
  wire :mux_buf_c7_dout, width: 3
  wire :mux_buf_c7_in1, width: 3
  wire :mux_buf_c7_sel0
  wire :ff_inval_buf_c8_q, width: 3
  wire :ff_inval_buf_c8_si, width: 3
  wire :ff_ret_buf_c8_q, width: 3
  wire :ff_ret_buf_c8_si, width: 3
  wire :ff_inst_cpuid_c8_q, width: 3
  wire :ff_inst_cpuid_c8_si, width: 3
  wire :mux_cpuid_c7_dout, width: 3
  wire :mux_cpuid_c7_sel0
  wire :int_diag_sel120to118_dout, width: 3
  wire :int_diag_sel120to118_in1, width: 3
  wire :int_diag_sel120to118_sel0
  wire :ff_inval_data120to118_c8_din, width: 3
  wire :ff_inval_data120to118_c8_q, width: 3
  wire :ff_inval_data120to118_c8_si, width: 3
  wire :mux_inval_way_c7_dout, width: 3
  wire :mux_inval_way_c7_in0, width: 3
  wire :mux_inval_way_c7_sel0
  wire :ff_inval_way_c8_q, width: 3
  wire :ff_inval_way_c8_si, width: 3
  wire :mux_ret_way_c7_dout, width: 3
  wire :mux_ret_way_c7_sel0
  wire :ff_ret_way_c8_q, width: 3
  wire :ff_ret_way_c8_si, width: 3
  wire :ff_inst_inval_index_c8_q, width: 6
  wire :ff_inst_inval_index_c8_si, width: 6
  wire :mux_inval_idx_c7_dout, width: 6
  wire :mux_inval_idx_c7_sel0
  wire :int_diag_sel117to112_dout, width: 6
  wire :int_diag_sel117to112_in1, width: 6
  wire :int_diag_sel117to112_sel0
  wire :ff_inval_data117to112_c8_din, width: 6
  wire :ff_inval_data117to112_c8_q, width: 6
  wire :ff_inval_data117to112_c8_si, width: 6
  wire :ff_hi_inval_c8_q, width: 4
  wire :ff_hi_inval_c8_si, width: 4
  wire :mux_cpx_hi_inval_c7_dout, width: 4
  wire :mux_cpx_hi_inval_c7_sel0
  wire :int_diag_sel124to121_dout, width: 4
  wire :int_diag_sel124to121_in1, width: 4
  wire :int_diag_sel124to121_sel0
  wire :ff_inval_data124to121_c8_din, width: 4
  wire :ff_inval_data124to121_c8_q, width: 4
  wire :ff_inval_data124to121_c8_si, width: 4
  wire :ff_rmo_c8_si
  wire :mux_cpx_rmo_c7_sel0
  wire :int_diag_sel125_dout
  wire :int_diag_sel125_in1
  wire :int_diag_sel125_sel0
  wire :ff_inval_data125_c8_din
  wire :ff_inval_data125_c8_q
  wire :ff_inval_data125_c8_si
  wire :ff_error_field_c8_q, width: 3
  wire :ff_error_field_c8_si, width: 3
  wire :mux_tmp_inv_data_c7_dout, width: 39
  wire :mux_tmp_inv_data_c7_in1, width: 39
  wire :mux_tmp_inv_data_c7_in2, width: 39
  wire :mux_tmp_inv_data_c7_in3, width: 39
  wire :mux_tmp_inv_data_c7_sel0
  wire :mux_tmp_inv_data_c7_sel1
  wire :mux_tmp_inv_data_c7_sel2
  wire :mux_tmp_inv_data_c7_sel3
  wire :mux_csr_sel_dout, width: 64
  wire :mux_csr_sel_in0, width: 64
  wire :mux_csr_sel_sel0
  wire :int_diag_sel63to0_dout, width: 64
  wire :int_diag_sel63to0_in1, width: 64
  wire :int_diag_sel63to0_sel0
  wire :ff_inval_data63to0_c8_din, width: 64
  wire :ff_inval_data63to0_c8_q, width: 64
  wire :ff_inval_data63to0_c8_si, width: 64
  wire :int_diag_sel111to64_dout, width: 48
  wire :int_diag_sel111to64_in0, width: 48
  wire :int_diag_sel111to64_in1, width: 48
  wire :int_diag_sel111to64_sel0
  wire :ff_inval_data111to64_c8_din, width: 48
  wire :ff_inval_data111to64_c8_q, width: 48
  wire :ff_inval_data111to64_c8_si, width: 48
  wire :int_diag_sel127to126_dout, width: 2
  wire :int_diag_sel127to126_in0, width: 2
  wire :int_diag_sel127to126_in1, width: 2
  wire :int_diag_sel127to126_sel0
  wire :ff_inval_data127to126_c8_din, width: 2
  wire :ff_inval_data127to126_c8_q, width: 2
  wire :ff_inval_data127to126_c8_si, width: 2
  wire :ff_sel_inval_c8_si
  wire :mux_oq_in_data_c8_dout, width: 134
  wire :mux_oq_in_data_c8_sel1
  wire :ff_data_rtn_d1_q, width: 145
  wire :ff_data_rtn_d1_si, width: 145
  wire :mux_oqarray_dout_dout, width: 145
  wire :mux_oqarray_dout_sel0
  wire :ff_eff_oqarray_dout_d1_q, width: 145
  wire :ff_eff_oqarray_dout_d1_si, width: 145
  wire :ff_staged_cpx_packet_c9_q, width: 145
  wire :ff_staged_cpx_packet_c9_si, width: 145
  wire :ff_out_mux1_sel_c8_q, width: 3
  wire :ff_out_mux1_sel_c8_si, width: 3
  wire :ff_tmp_cpx_data_ca_dout, width: 145
  wire :ff_tmp_cpx_data_ca_sel0
  wire :ff_tmp_cpx_data_ca_sel1
  wire :ff_tmp_cpx_data_ca_sel2
  wire :ff_out_mux2_sel_c8_q, width: 3
  wire :ff_out_mux2_sel_c8_si, width: 3
  wire :ff_cpx_data_ca_dout, width: 145
  wire :ff_cpx_data_ca_in1, width: 145
  wire :ff_cpx_data_ca_in2, width: 145
  wire :ff_cpx_data_ca_sel0
  wire :ff_cpx_data_ca_sel1
  wire :ff_cpx_data_ca_sel2
  wire :mod_sz_field_st_c7_2_2
  wire :mod_sz_field_ld_c7_1_1
  wire :mod_sz_field_ld_c7_2_2
  wire :error_field_c7_0_0
  wire :error_field_c7_1_1
  wire :error_field_c7_2_2
  wire :mux1_sel_c8_0_0
  wire :mux1_sel_c8_1_1
  wire :mux1_sel_c8_2_2
  wire :mux2_sel_c8_0_0
  wire :mux2_sel_c8_1_1
  wire :mux2_sel_c8_2_2

  instance :ff_arbdp_tid_c8, DffS76, SIZE: 2
  port :arbdp_inst_tid_c7 => [:ff_arbdp_tid_c8, :din]
  port :rclk => [:ff_arbdp_tid_c8, :clk]
  port [:ff_arbdp_tid_c8, :q] => :ff_arbdp_tid_c8_q
  port :se => [:ff_arbdp_tid_c8, :se]
  port :ff_arbdp_tid_c8_si => [:ff_arbdp_tid_c8, :si]

  instance :mux_tid_c7, Mux2ds104, SIZE: 2
  port [:mux_tid_c7, :dout] => :mux_tid_c7_dout
  port :arbdp_inst_tid_c7 => [:mux_tid_c7, :in0]
  port :inst_tid_c8 => [:mux_tid_c7, :in1]
  port :mux_tid_c7_sel0 => [:mux_tid_c7, :sel0]
  port :sel_c8 => [:mux_tid_c7, :sel1]

  instance :ff_tid_c8, DffS76, SIZE: 2
  port :tid_c7 => [:ff_tid_c8, :din]
  port :rclk => [:ff_tid_c8, :clk]
  port [:ff_tid_c8, :q] => :ff_tid_c8_q
  port :se => [:ff_tid_c8, :se]
  port :ff_tid_c8_si => [:ff_tid_c8, :si]

  instance :ff_arbdp_nc_c8, DffS0, SIZE: 1
  port :arbdp_inst_nc_c7 => [:ff_arbdp_nc_c8, :din]
  port :rclk => [:ff_arbdp_nc_c8, :clk]
  port [:ff_arbdp_nc_c8, :q] => :inst_nc_c8
  port :se => [:ff_arbdp_nc_c8, :se]
  port :ff_arbdp_nc_c8_si => [:ff_arbdp_nc_c8, :si]

  instance :mux_nc_c7, Mux2ds77, SIZE: 1
  port [:mux_nc_c7, :dout] => :nc_bit_c7
  port :arbdp_inst_nc_c7 => [:mux_nc_c7, :in0]
  port :inst_nc_c8 => [:mux_nc_c7, :in1]
  port :mux_nc_c7_sel0 => [:mux_nc_c7, :sel0]
  port :sel_c8 => [:mux_nc_c7, :sel1]

  instance :ff_nc_c8, DffS0, SIZE: 1
  port :nc_bit_c7 => [:ff_nc_c8, :din]
  port :rclk => [:ff_nc_c8, :clk]
  port [:ff_nc_c8, :q] => :nc_bit_c8
  port :se => [:ff_nc_c8, :se]
  port :ff_nc_c8_si => [:ff_nc_c8, :si]

  instance :ff_rqtyp_rtn_c8, DffS73, SIZE: 4
  port :oqctl_rqtyp_rtn_c7 => [:ff_rqtyp_rtn_c8, :din]
  port :rclk => [:ff_rqtyp_rtn_c8, :clk]
  port [:ff_rqtyp_rtn_c8, :q] => :ff_rqtyp_rtn_c8_q
  port :se => [:ff_rqtyp_rtn_c8, :se]
  port :ff_rqtyp_rtn_c8_si => [:ff_rqtyp_rtn_c8, :si]

  instance :ff_l1_way_c8, DffS76, SIZE: 2
  port :arbdp_inst_l1way_c7 => [:ff_l1_way_c8, :din]
  port :rclk => [:ff_l1_way_c8, :clk]
  port [:ff_l1_way_c8, :q] => :ff_l1_way_c8_q
  port :se => [:ff_l1_way_c8, :se]
  port :ff_l1_way_c8_si => [:ff_l1_way_c8, :si]

  instance :mux_l1_way_c7, Mux2ds104, SIZE: 2
  port [:mux_l1_way_c7, :dout] => :mux_l1_way_c7_dout
  port :arbdp_inst_l1way_c7 => [:mux_l1_way_c7, :in0]
  port :l1_way_c8 => [:mux_l1_way_c7, :in1]
  port :mux_l1_way_c7_sel0 => [:mux_l1_way_c7, :sel0]
  port :sel_c8 => [:mux_l1_way_c7, :sel1]

  instance :mux_buf_c7, Mux2ds91, SIZE: 3
  port [:mux_buf_c7, :dout] => :mux_buf_c7_dout
  port :mod_sz_field_st_c7 => [:mux_buf_c7, :in0]
  port :mux_buf_c7_in1 => [:mux_buf_c7, :in1]
  port :mux_buf_c7_sel0 => [:mux_buf_c7, :sel0]
  port :strst_ack_c7 => [:mux_buf_c7, :sel1]

  instance :ff_inval_buf_c8, DffS67, SIZE: 3
  port :inval_buf_c7 => [:ff_inval_buf_c8, :din]
  port :rclk => [:ff_inval_buf_c8, :clk]
  port [:ff_inval_buf_c8, :q] => :ff_inval_buf_c8_q
  port :se => [:ff_inval_buf_c8, :se]
  port :ff_inval_buf_c8_si => [:ff_inval_buf_c8, :si]

  instance :ff_ret_buf_c8, DffS67, SIZE: 3
  port :mod_sz_field_ld_c7 => [:ff_ret_buf_c8, :din]
  port :rclk => [:ff_ret_buf_c8, :clk]
  port [:ff_ret_buf_c8, :q] => :ff_ret_buf_c8_q
  port :se => [:ff_ret_buf_c8, :se]
  port :ff_ret_buf_c8_si => [:ff_ret_buf_c8, :si]

  instance :ff_inst_cpuid_c8, DffS67, SIZE: 3
  port :arbdp_inst_cpuid_c7 => [:ff_inst_cpuid_c8, :din]
  port :rclk => [:ff_inst_cpuid_c8, :clk]
  port [:ff_inst_cpuid_c8, :q] => :ff_inst_cpuid_c8_q
  port :se => [:ff_inst_cpuid_c8, :se]
  port :ff_inst_cpuid_c8_si => [:ff_inst_cpuid_c8, :si]

  instance :mux_cpuid_c7, Mux2ds91, SIZE: 3
  port [:mux_cpuid_c7, :dout] => :mux_cpuid_c7_dout
  port :arbdp_inst_cpuid_c7 => [:mux_cpuid_c7, :in0]
  port :inst_cpuid_c8 => [:mux_cpuid_c7, :in1]
  port :mux_cpuid_c7_sel0 => [:mux_cpuid_c7, :sel0]
  port :sel_c8 => [:mux_cpuid_c7, :sel1]

  instance :int_diag_sel120to118, Mux2ds91, SIZE: 3
  port [:int_diag_sel120to118, :dout] => :int_diag_sel120to118_dout
  port :cpuid_c7 => [:int_diag_sel120to118, :in0]
  port :int_diag_sel120to118_in1 => [:int_diag_sel120to118, :in1]
  port :int_diag_sel120to118_sel0 => [:int_diag_sel120to118, :sel0]
  port :csr_or_diag_sel_c7_127to112 => [:int_diag_sel120to118, :sel1]

  instance :ff_inval_data120to118_c8, DffS67, SIZE: 3
  port :ff_inval_data120to118_c8_din => [:ff_inval_data120to118_c8, :din]
  port :rclk => [:ff_inval_data120to118_c8, :clk]
  port [:ff_inval_data120to118_c8, :q] => :ff_inval_data120to118_c8_q
  port :se => [:ff_inval_data120to118_c8, :se]
  port :ff_inval_data120to118_c8_si => [:ff_inval_data120to118_c8, :si]

  instance :mux_inval_way_c7, Mux2ds91, SIZE: 3
  port [:mux_inval_way_c7, :dout] => :mux_inval_way_c7_dout
  port :mux_inval_way_c7_in0 => [:mux_inval_way_c7, :in0]
  port :cpuid_c7 => [:mux_inval_way_c7, :in1]
  port :mux_inval_way_c7_sel0 => [:mux_inval_way_c7, :sel0]
  port :fwd_req_ret_c7 => [:mux_inval_way_c7, :sel1]

  instance :ff_inval_way_c8, DffS67, SIZE: 3
  port :inval_way_c7 => [:ff_inval_way_c8, :din]
  port :rclk => [:ff_inval_way_c8, :clk]
  port [:ff_inval_way_c8, :q] => :ff_inval_way_c8_q
  port :se => [:ff_inval_way_c8, :se]
  port :ff_inval_way_c8_si => [:ff_inval_way_c8, :si]

  instance :mux_ret_way_c7, Mux2ds91, SIZE: 3
  port [:mux_ret_way_c7, :dout] => :mux_ret_way_c7_dout
  port :dirdp_way_info_c7 => [:mux_ret_way_c7, :in0]
  port :cpuid_c7 => [:mux_ret_way_c7, :in1]
  port :mux_ret_way_c7_sel0 => [:mux_ret_way_c7, :sel0]
  port :fwd_req_ret_c7 => [:mux_ret_way_c7, :sel1]

  instance :ff_ret_way_c8, DffS67, SIZE: 3
  port :ret_way_c7 => [:ff_ret_way_c8, :din]
  port :rclk => [:ff_ret_way_c8, :clk]
  port [:ff_ret_way_c8, :q] => :ff_ret_way_c8_q
  port :se => [:ff_ret_way_c8, :se]
  port :ff_ret_way_c8_si => [:ff_ret_way_c8, :si]

  instance :ff_inst_inval_index_c8, DffS98, SIZE: 6
  port :arbdp_oqdp_l1_index_c7 => [:ff_inst_inval_index_c8, :din]
  port :rclk => [:ff_inst_inval_index_c8, :clk]
  port [:ff_inst_inval_index_c8, :q] => :ff_inst_inval_index_c8_q
  port :se => [:ff_inst_inval_index_c8, :se]
  port :ff_inst_inval_index_c8_si => [:ff_inst_inval_index_c8, :si]

  instance :mux_inval_idx_c7, Mux2ds142, SIZE: 6
  port [:mux_inval_idx_c7, :dout] => :mux_inval_idx_c7_dout
  port :arbdp_oqdp_l1_index_c7 => [:mux_inval_idx_c7, :in0]
  port :inst_inval_index_c8 => [:mux_inval_idx_c7, :in1]
  port :mux_inval_idx_c7_sel0 => [:mux_inval_idx_c7, :sel0]
  port :sel_c8 => [:mux_inval_idx_c7, :sel1]

  instance :int_diag_sel117to112, Mux2ds142, SIZE: 6
  port [:int_diag_sel117to112, :dout] => :int_diag_sel117to112_dout
  port :inval_index_c7 => [:int_diag_sel117to112, :in0]
  port :int_diag_sel117to112_in1 => [:int_diag_sel117to112, :in1]
  port :int_diag_sel117to112_sel0 => [:int_diag_sel117to112, :sel0]
  port :csr_or_diag_sel_c7_127to112 => [:int_diag_sel117to112, :sel1]

  instance :ff_inval_data117to112_c8, DffS98, SIZE: 6
  port :ff_inval_data117to112_c8_din => [:ff_inval_data117to112_c8, :din]
  port :rclk => [:ff_inval_data117to112_c8, :clk]
  port [:ff_inval_data117to112_c8, :q] => :ff_inval_data117to112_c8_q
  port :se => [:ff_inval_data117to112_c8, :se]
  port :ff_inval_data117to112_c8_si => [:ff_inval_data117to112_c8, :si]

  instance :ff_hi_inval_c8, DffS73, SIZE: 4
  port :hi_inval_c7 => [:ff_hi_inval_c8, :din]
  port :rclk => [:ff_hi_inval_c8, :clk]
  port [:ff_hi_inval_c8, :q] => :ff_hi_inval_c8_q
  port :se => [:ff_hi_inval_c8, :se]
  port :ff_hi_inval_c8_si => [:ff_hi_inval_c8, :si]

  instance :mux_cpx_hi_inval_c7, Mux2ds94, SIZE: 4
  port [:mux_cpx_hi_inval_c7, :dout] => :mux_cpx_hi_inval_c7_dout
  port :hi_inval_c7 => [:mux_cpx_hi_inval_c7, :in0]
  port :hi_inval_c8 => [:mux_cpx_hi_inval_c7, :in1]
  port :mux_cpx_hi_inval_c7_sel0 => [:mux_cpx_hi_inval_c7, :sel0]
  port :sel_c8 => [:mux_cpx_hi_inval_c7, :sel1]

  instance :int_diag_sel124to121, Mux2ds94, SIZE: 4
  port [:int_diag_sel124to121, :dout] => :int_diag_sel124to121_dout
  port :cpx_hi_inval_c7 => [:int_diag_sel124to121, :in0]
  port :int_diag_sel124to121_in1 => [:int_diag_sel124to121, :in1]
  port :int_diag_sel124to121_sel0 => [:int_diag_sel124to121, :sel0]
  port :csr_or_diag_sel_c7_127to112 => [:int_diag_sel124to121, :sel1]

  instance :ff_inval_data124to121_c8, DffS73, SIZE: 4
  port :ff_inval_data124to121_c8_din => [:ff_inval_data124to121_c8, :din]
  port :rclk => [:ff_inval_data124to121_c8, :clk]
  port [:ff_inval_data124to121_c8, :q] => :ff_inval_data124to121_c8_q
  port :se => [:ff_inval_data124to121_c8, :se]
  port :ff_inval_data124to121_c8_si => [:ff_inval_data124to121_c8, :si]

  instance :ff_rmo_c8, DffS0, SIZE: 1
  port :oqctl_rmo_st_c7 => [:ff_rmo_c8, :din]
  port :rclk => [:ff_rmo_c8, :clk]
  port [:ff_rmo_c8, :q] => :rmo_st_c8
  port :se => [:ff_rmo_c8, :se]
  port :ff_rmo_c8_si => [:ff_rmo_c8, :si]

  instance :mux_cpx_rmo_c7, Mux2ds77, SIZE: 1
  port [:mux_cpx_rmo_c7, :dout] => :cpx_rmo_c7
  port :oqctl_rmo_st_c7 => [:mux_cpx_rmo_c7, :in0]
  port :rmo_st_c8 => [:mux_cpx_rmo_c7, :in1]
  port :mux_cpx_rmo_c7_sel0 => [:mux_cpx_rmo_c7, :sel0]
  port :sel_c8 => [:mux_cpx_rmo_c7, :sel1]

  instance :int_diag_sel125, Mux2ds77, SIZE: 1
  port [:int_diag_sel125, :dout] => :int_diag_sel125_dout
  port :cpx_rmo_c7 => [:int_diag_sel125, :in0]
  port :int_diag_sel125_in1 => [:int_diag_sel125, :in1]
  port :int_diag_sel125_sel0 => [:int_diag_sel125, :sel0]
  port :csr_or_diag_sel_c7_127to112 => [:int_diag_sel125, :sel1]

  instance :ff_inval_data125_c8, DffS0, SIZE: 1
  port :ff_inval_data125_c8_din => [:ff_inval_data125_c8, :din]
  port :rclk => [:ff_inval_data125_c8, :clk]
  port [:ff_inval_data125_c8, :q] => :ff_inval_data125_c8_q
  port :se => [:ff_inval_data125_c8, :se]
  port :ff_inval_data125_c8_si => [:ff_inval_data125_c8, :si]

  instance :ff_error_field_c8, DffS67, SIZE: 3
  port :error_field_c7 => [:ff_error_field_c8, :din]
  port :rclk => [:ff_error_field_c8, :clk]
  port [:ff_error_field_c8, :q] => :ff_error_field_c8_q
  port :se => [:ff_error_field_c8, :se]
  port :ff_error_field_c8_si => [:ff_error_field_c8, :si]

  instance :mux_tmp_inv_data_c7, Mux4ds74, SIZE: 39
  port [:mux_tmp_inv_data_c7, :dout] => :mux_tmp_inv_data_c7_dout
  port :retdp_diag_data_c7 => [:mux_tmp_inv_data_c7, :in0]
  port :mux_tmp_inv_data_c7_in1 => [:mux_tmp_inv_data_c7, :in1]
  port :mux_tmp_inv_data_c7_in2 => [:mux_tmp_inv_data_c7, :in2]
  port :mux_tmp_inv_data_c7_in3 => [:mux_tmp_inv_data_c7, :in3]
  port :mux_tmp_inv_data_c7_sel0 => [:mux_tmp_inv_data_c7, :sel0]
  port :mux_tmp_inv_data_c7_sel1 => [:mux_tmp_inv_data_c7, :sel1]
  port :mux_tmp_inv_data_c7_sel2 => [:mux_tmp_inv_data_c7, :sel2]
  port :mux_tmp_inv_data_c7_sel3 => [:mux_tmp_inv_data_c7, :sel3]

  instance :mux_csr_sel, Mux2ds118, SIZE: 64
  port [:mux_csr_sel, :dout] => :mux_csr_sel_dout
  port :mux_csr_sel_in0 => [:mux_csr_sel, :in0]
  port :csr_rd_data_c8 => [:mux_csr_sel, :in1]
  port :mux_csr_sel_sel0 => [:mux_csr_sel, :sel0]
  port :mux_csr_sel_c7 => [:mux_csr_sel, :sel1]

  instance :int_diag_sel63to0, Mux2ds118, SIZE: 64
  port [:int_diag_sel63to0, :dout] => :int_diag_sel63to0_dout
  port :dir_or_csr_data => [:int_diag_sel63to0, :in0]
  port :int_diag_sel63to0_in1 => [:int_diag_sel63to0, :in1]
  port :int_diag_sel63to0_sel0 => [:int_diag_sel63to0, :sel0]
  port :int_or_diag_sel_c7 => [:int_diag_sel63to0, :sel1]

  instance :ff_inval_data63to0_c8, DffS79, SIZE: 64
  port :ff_inval_data63to0_c8_din => [:ff_inval_data63to0_c8, :din]
  port :rclk => [:ff_inval_data63to0_c8, :clk]
  port [:ff_inval_data63to0_c8, :q] => :ff_inval_data63to0_c8_q
  port :se => [:ff_inval_data63to0_c8, :se]
  port :ff_inval_data63to0_c8_si => [:ff_inval_data63to0_c8, :si]

  instance :int_diag_sel111to64, Mux2ds143, SIZE: 48
  port [:int_diag_sel111to64, :dout] => :int_diag_sel111to64_dout
  port :int_diag_sel111to64_in0 => [:int_diag_sel111to64, :in0]
  port :int_diag_sel111to64_in1 => [:int_diag_sel111to64, :in1]
  port :int_diag_sel111to64_sel0 => [:int_diag_sel111to64, :sel0]
  port :csr_or_diag_sel_c7_111to64 => [:int_diag_sel111to64, :sel1]

  instance :ff_inval_data111to64_c8, DffS144, SIZE: 48
  port :ff_inval_data111to64_c8_din => [:ff_inval_data111to64_c8, :din]
  port :rclk => [:ff_inval_data111to64_c8, :clk]
  port [:ff_inval_data111to64_c8, :q] => :ff_inval_data111to64_c8_q
  port :se => [:ff_inval_data111to64_c8, :se]
  port :ff_inval_data111to64_c8_si => [:ff_inval_data111to64_c8, :si]

  instance :int_diag_sel127to126, Mux2ds104, SIZE: 2
  port [:int_diag_sel127to126, :dout] => :int_diag_sel127to126_dout
  port :int_diag_sel127to126_in0 => [:int_diag_sel127to126, :in0]
  port :int_diag_sel127to126_in1 => [:int_diag_sel127to126, :in1]
  port :int_diag_sel127to126_sel0 => [:int_diag_sel127to126, :sel0]
  port :csr_or_diag_sel_c7_127to112 => [:int_diag_sel127to126, :sel1]

  instance :ff_inval_data127to126_c8, DffS76, SIZE: 2
  port :ff_inval_data127to126_c8_din => [:ff_inval_data127to126_c8, :din]
  port :rclk => [:ff_inval_data127to126_c8, :clk]
  port [:ff_inval_data127to126_c8, :q] => :ff_inval_data127to126_c8_q
  port :se => [:ff_inval_data127to126_c8, :se]
  port :ff_inval_data127to126_c8_si => [:ff_inval_data127to126_c8, :si]

  instance :ff_sel_inval_c8, DffS0, SIZE: 1
  port :sel_inval_c7 => [:ff_sel_inval_c8, :din]
  port :rclk => [:ff_sel_inval_c8, :clk]
  port [:ff_sel_inval_c8, :q] => :sel_inval_c8
  port :se => [:ff_sel_inval_c8, :se]
  port :ff_sel_inval_c8_si => [:ff_sel_inval_c8, :si]

  instance :mux_oq_in_data_c8, Mux2ds145, SIZE: 134
  port [:mux_oq_in_data_c8, :dout] => :mux_oq_in_data_c8_dout
  port :ext_inval_data_c8 => [:mux_oq_in_data_c8, :in0]
  port :ext_retdp_data_c8 => [:mux_oq_in_data_c8, :in1]
  port :sel_inval_c8 => [:mux_oq_in_data_c8, :sel0]
  port :mux_oq_in_data_c8_sel1 => [:mux_oq_in_data_c8, :sel1]

  instance :ff_data_rtn_d1, DffS146, SIZE: 145
  port :oq_array_data_in => [:ff_data_rtn_d1, :din]
  port :rclk => [:ff_data_rtn_d1, :clk]
  port [:ff_data_rtn_d1, :q] => :ff_data_rtn_d1_q
  port :se => [:ff_data_rtn_d1, :se]
  port :ff_data_rtn_d1_si => [:ff_data_rtn_d1, :si]

  instance :mux_oqarray_dout, Mux2ds147, SIZE: 145
  port [:mux_oqarray_dout, :dout] => :mux_oqarray_dout_dout
  port :oq_array_data_out => [:mux_oqarray_dout, :in0]
  port :staged_data_out_c9 => [:mux_oqarray_dout, :in1]
  port :mux_oqarray_dout_sel0 => [:mux_oqarray_dout, :sel0]
  port :sel_array_out_l => [:mux_oqarray_dout, :sel1]

  instance :ff_eff_oqarray_dout_d1, DffS146, SIZE: 145
  port :eff_oqarray_dout => [:ff_eff_oqarray_dout_d1, :din]
  port :rclk => [:ff_eff_oqarray_dout_d1, :clk]
  port [:ff_eff_oqarray_dout_d1, :q] => :ff_eff_oqarray_dout_d1_q
  port :se => [:ff_eff_oqarray_dout_d1, :se]
  port :ff_eff_oqarray_dout_d1_si => [:ff_eff_oqarray_dout_d1, :si]

  instance :ff_staged_cpx_packet_c9, DffS146, SIZE: 145
  port :oqdp_cpx_data_c8 => [:ff_staged_cpx_packet_c9, :din]
  port :rclk => [:ff_staged_cpx_packet_c9, :clk]
  port [:ff_staged_cpx_packet_c9, :q] => :ff_staged_cpx_packet_c9_q
  port :se => [:ff_staged_cpx_packet_c9, :se]
  port :ff_staged_cpx_packet_c9_si => [:ff_staged_cpx_packet_c9, :si]

  instance :ff_out_mux1_sel_c8, DffS67, SIZE: 3
  port :out_mux1_sel_c7 => [:ff_out_mux1_sel_c8, :din]
  port :rclk => [:ff_out_mux1_sel_c8, :clk]
  port [:ff_out_mux1_sel_c8, :q] => :ff_out_mux1_sel_c8_q
  port :se => [:ff_out_mux1_sel_c8, :se]
  port :ff_out_mux1_sel_c8_si => [:ff_out_mux1_sel_c8, :si]

  instance :ff_tmp_cpx_data_ca, Mux3ds148, SIZE: 145
  port [:ff_tmp_cpx_data_ca, :dout] => :ff_tmp_cpx_data_ca_dout
  port :staged_data_out_c9 => [:ff_tmp_cpx_data_ca, :in0]
  port :eff_oqarray_dout_d1 => [:ff_tmp_cpx_data_ca, :in1]
  port :staged_cpx_packet_c9 => [:ff_tmp_cpx_data_ca, :in2]
  port :ff_tmp_cpx_data_ca_sel0 => [:ff_tmp_cpx_data_ca, :sel0]
  port :ff_tmp_cpx_data_ca_sel1 => [:ff_tmp_cpx_data_ca, :sel1]
  port :ff_tmp_cpx_data_ca_sel2 => [:ff_tmp_cpx_data_ca, :sel2]

  instance :ff_out_mux2_sel_c8, DffS67, SIZE: 3
  port :out_mux2_sel_c7 => [:ff_out_mux2_sel_c8, :din]
  port :rclk => [:ff_out_mux2_sel_c8, :clk]
  port [:ff_out_mux2_sel_c8, :q] => :ff_out_mux2_sel_c8_q
  port :se => [:ff_out_mux2_sel_c8, :se]
  port :ff_out_mux2_sel_c8_si => [:ff_out_mux2_sel_c8, :si]

  instance :ff_cpx_data_ca, Mux3ds148, SIZE: 145
  port [:ff_cpx_data_ca, :dout] => :ff_cpx_data_ca_dout
  port :tmp_cpx_data_ca => [:ff_cpx_data_ca, :in0]
  port :ff_cpx_data_ca_in1 => [:ff_cpx_data_ca, :in1]
  port :ff_cpx_data_ca_in2 => [:ff_cpx_data_ca, :in2]
  port :ff_cpx_data_ca_sel0 => [:ff_cpx_data_ca, :sel0]
  port :ff_cpx_data_ca_sel1 => [:ff_cpx_data_ca, :sel1]
  port :ff_cpx_data_ca_sel2 => [:ff_cpx_data_ca, :sel2]

  behavior do
    sel_c8 <= (oqctl_imiss_hit_c8 | oqctl_diag_acc_c8)
    cpuid_c8 <= ff_inval_data120to118_c8_q
    oqdp_tid_c8 <= cat(cpuid_c8, tid_c8)
    hi_inval_c7 <= cat(ic_inval_vld_c7, dc_inval_vld_c7, arbdp_line_addr_c7)
    async_error_c7 <= cat(oqctl_l2_miss_c7, oqctl_uerr_ack_c7, oqctl_cerr_ack_c7)
    rtn_err_field_c8 <= (error_field_c8 | retdp_err_c8)
    int_or_diag_sel_c7 <= (((mux1_sel_data_c7[0] | mux1_sel_data_c7[1]) | mux1_sel_data_c7[2]) | oqctl_int_ack_c7)
    csr_or_diag_sel_c7_111to64 <= (int_or_diag_sel_c7 | mux_csr_sel_c7)
    csr_or_diag_sel_c7_127to112 <= ((~int_or_diag_sel_c7) & mux_csr_sel_c7)
    sctag_cpx_data_ca <= oqdp_cpx_data_c8
    inst_tid_c8 <= ff_arbdp_tid_c8_q
    ff_arbdp_tid_c8_si <= lit(0, width: 2)
    tid_c7 <= mux_tid_c7_dout
    mux_tid_c7_sel0 <= (~sel_c8)
    tid_c8 <= ff_tid_c8_q
    ff_tid_c8_si <= lit(0, width: 2)
    ff_arbdp_nc_c8_si <= lit(0, width: 1)
    mux_nc_c7_sel0 <= (~sel_c8)
    ff_nc_c8_si <= lit(0, width: 1)
    oqctl_rqtyp_rtn_c8 <= ff_rqtyp_rtn_c8_q
    ff_rqtyp_rtn_c8_si <= lit(0, width: 4)
    l1_way_c8 <= ff_l1_way_c8_q
    ff_l1_way_c8_si <= lit(0, width: 2)
    inst_l1way_c7 <= mux_l1_way_c7_dout
    mux_l1_way_c7_sel0 <= (~sel_c8)
    inval_buf_c7 <= mux_buf_c7_dout
    mux_buf_c7_in1 <= cat(inst_l1way_c7, lit(0, width: 1))
    mux_buf_c7_sel0 <= (~strst_ack_c7)
    inval_buf_c8 <= ff_inval_buf_c8_q
    ff_inval_buf_c8_si <= lit(0, width: 3)
    ret_buf_c8 <= ff_ret_buf_c8_q
    ff_ret_buf_c8_si <= lit(0, width: 3)
    inst_cpuid_c8 <= ff_inst_cpuid_c8_q
    ff_inst_cpuid_c8_si <= lit(0, width: 3)
    cpuid_c7 <= mux_cpuid_c7_dout
    mux_cpuid_c7_sel0 <= (~sel_c8)
    int_diag_sel120to118_in1 <= int_diag_sel63to0_dout[56..54]
    int_diag_sel120to118_sel0 <= (~csr_or_diag_sel_c7_127to112)
    ff_inval_data120to118_c8_din <= int_diag_sel120to118_dout
    ff_inval_data120to118_c8_si <= lit(0, width: 3)
    inval_way_c7 <= mux_inval_way_c7_dout
    mux_inval_way_c7_in0 <= cat(lit(0, width: 2), inst_l1way_c7[1])
    mux_inval_way_c7_sel0 <= (~fwd_req_ret_c7)
    inval_way_c8 <= ff_inval_way_c8_q
    ff_inval_way_c8_si <= lit(0, width: 3)
    ret_way_c7 <= mux_ret_way_c7_dout
    mux_ret_way_c7_sel0 <= (~fwd_req_ret_c7)
    ret_way_c8 <= ff_ret_way_c8_q
    ff_ret_way_c8_si <= lit(0, width: 3)
    inst_inval_index_c8 <= ff_inst_inval_index_c8_q
    ff_inst_inval_index_c8_si <= lit(0, width: 6)
    inval_index_c7 <= mux_inval_idx_c7_dout
    mux_inval_idx_c7_sel0 <= (~sel_c8)
    int_diag_sel117to112_in1 <= int_diag_sel63to0_dout[53..48]
    int_diag_sel117to112_sel0 <= (~csr_or_diag_sel_c7_127to112)
    ff_inval_data117to112_c8_din <= int_diag_sel117to112_dout
    ff_inval_data117to112_c8_si <= lit(0, width: 6)
    hi_inval_c8 <= ff_hi_inval_c8_q
    ff_hi_inval_c8_si <= lit(0, width: 4)
    cpx_hi_inval_c7 <= mux_cpx_hi_inval_c7_dout
    mux_cpx_hi_inval_c7_sel0 <= (~sel_c8)
    int_diag_sel124to121_in1 <= int_diag_sel63to0_dout[60..57]
    int_diag_sel124to121_sel0 <= (~csr_or_diag_sel_c7_127to112)
    ff_inval_data124to121_c8_din <= int_diag_sel124to121_dout
    ff_inval_data124to121_c8_si <= lit(0, width: 4)
    ff_rmo_c8_si <= lit(0, width: 1)
    mux_cpx_rmo_c7_sel0 <= (~sel_c8)
    int_diag_sel125_in1 <= int_diag_sel63to0_dout[61]
    int_diag_sel125_sel0 <= (~csr_or_diag_sel_c7_127to112)
    ff_inval_data125_c8_din <= int_diag_sel125_dout
    ff_inval_data125_c8_si <= lit(0, width: 1)
    error_field_c8 <= ff_error_field_c8_q
    ff_error_field_c8_si <= lit(0, width: 3)
    tmp_inval_data_c7 <= mux_tmp_inv_data_c7_dout
    mux_tmp_inv_data_c7_in1 <= cat(lit(0, width: 11), tagdp_diag_data_c7)
    mux_tmp_inv_data_c7_in2 <= cat(lit(0, width: 5), vuad_dp_diag_data_c7)
    mux_tmp_inv_data_c7_in3 <= cat(lit(0, width: 21), arbdp_oqdp_int_ret_c7)
    mux_tmp_inv_data_c7_sel0 <= mux1_sel_data_c7[0]
    mux_tmp_inv_data_c7_sel1 <= mux1_sel_data_c7[1]
    mux_tmp_inv_data_c7_sel2 <= mux1_sel_data_c7[2]
    mux_tmp_inv_data_c7_sel3 <= mux1_sel_data_c7[3]
    dir_or_csr_data <= mux_csr_sel_dout
    mux_csr_sel_in0 <= dirdp_inval_pckt_c7[63..0]
    mux_csr_sel_sel0 <= (~mux_csr_sel_c7)
    int_diag_sel63to0_in1 <= cat(lit(0, width: 25), tmp_inval_data_c7)
    int_diag_sel63to0_sel0 <= (~int_or_diag_sel_c7)
    ff_inval_data63to0_c8_din <= int_diag_sel63to0_dout
    ff_inval_data63to0_c8_si <= lit(0, width: 64)
    int_diag_sel111to64_in0 <= dirdp_inval_pckt_c7[111..64]
    int_diag_sel111to64_in1 <= int_diag_sel63to0_dout[47..0]
    int_diag_sel111to64_sel0 <= (~csr_or_diag_sel_c7_111to64)
    ff_inval_data111to64_c8_din <= int_diag_sel111to64_dout
    ff_inval_data111to64_c8_si <= lit(0, width: 48)
    int_diag_sel127to126_in0 <= lit(0, width: 2)
    int_diag_sel127to126_in1 <= int_diag_sel63to0_dout[63..62]
    int_diag_sel127to126_sel0 <= (~csr_or_diag_sel_c7_127to112)
    ff_inval_data127to126_c8_din <= int_diag_sel127to126_dout
    ff_inval_data127to126_c8_si <= lit(0, width: 2)
    ff_sel_inval_c8_si <= lit(0, width: 1)
    mux_oq_in_data_c8_sel1 <= (~sel_inval_c8)
    staged_data_out_c9 <= ff_data_rtn_d1_q
    ff_data_rtn_d1_si <= lit(0, width: 145)
    eff_oqarray_dout <= mux_oqarray_dout_dout
    mux_oqarray_dout_sel0 <= (~sel_array_out_l)
    eff_oqarray_dout_d1 <= ff_eff_oqarray_dout_d1_q
    ff_eff_oqarray_dout_d1_si <= lit(0, width: 145)
    staged_cpx_packet_c9 <= ff_staged_cpx_packet_c9_q
    ff_staged_cpx_packet_c9_si <= lit(0, width: 145)
    out_mux1_sel_c8 <= ff_out_mux1_sel_c8_q
    ff_out_mux1_sel_c8_si <= lit(0, width: 3)
    tmp_cpx_data_ca <= ff_tmp_cpx_data_ca_dout
    ff_tmp_cpx_data_ca_sel0 <= mux1_sel_c8_2_2
    ff_tmp_cpx_data_ca_sel1 <= mux1_sel_c8_1_1
    ff_tmp_cpx_data_ca_sel2 <= mux1_sel_c8_0_0
    out_mux2_sel_c8 <= ff_out_mux2_sel_c8_q
    ff_out_mux2_sel_c8_si <= lit(0, width: 3)
    oqdp_cpx_data_c8 <= ff_cpx_data_ca_dout
    ff_cpx_data_ca_in1 <= cat(
      cat(lit(1, width: 1), oqctl_rqtyp_rtn_c8, rtn_err_field_c8, nc_bit_c8, tid_c8),
      ext_inval_data_c8
    )
    ff_cpx_data_ca_in2 <= cat(
      cat(lit(1, width: 1), oqctl_rqtyp_rtn_c8, rtn_err_field_c8, nc_bit_c8, tid_c8),
      ext_retdp_data_c8
    )
    ff_cpx_data_ca_sel0 <= mux2_sel_c8_0_0
    ff_cpx_data_ca_sel1 <= mux2_sel_c8_1_1
    ff_cpx_data_ca_sel2 <= mux2_sel_c8_2_2
    mod_sz_field_st_c7_2_2 <= inst_l1way_c7[0]
    mod_sz_field_st_c7 <= cat(mod_sz_field_st_c7_2_2, atm_inst_ack_c7, lit(0, width: 1))
    mod_sz_field_ld_c7_1_1 <= ((arbdp_inst_size_c7[0] & str_ld_hit_c7) | atm_inst_ack_c7)
    mod_sz_field_ld_c7_2_2 <= (arbdp_inst_size_c7[1] & str_ld_hit_c7)
    mod_sz_field_ld_c7 <= cat(mod_sz_field_ld_c7_2_2, mod_sz_field_ld_c7_1_1, oqctl_pf_ack_c7)
    error_field_c7_0_0 <= async_error_c7[0]
    error_field_c7_1_1 <= (async_error_c7[1] | (retdp_err_c8[1] & oqctl_imiss_hit_c8))
    error_field_c7_2_2 <= async_error_c7[2]
    error_field_c7 <= cat(error_field_c7_2_2, error_field_c7_1_1, error_field_c7_0_0)
    ext_retdp_data_c8 <= cat(ret_way_c8, ret_buf_c8, retdp_data_c8)
    ext_inval_data_c8 <= cat(
      inval_way_c8, inval_buf_c8, ff_inval_data127to126_c8_q, ff_inval_data125_c8_q,
      ff_inval_data124to121_c8_q, ff_inval_data120to118_c8_q, ff_inval_data117to112_c8_q,
      ff_inval_data111to64_c8_q, ff_inval_data63to0_c8_q
    )
    oq_array_data_in <= cat(
      lit(1, width: 1), oqctl_rqtyp_rtn_c8, rtn_err_field_c8, nc_bit_c8, tid_c8,
      mux_oq_in_data_c8_dout
    )
    mux1_sel_c8_0_0 <= (out_mux1_sel_c8[0] & (~rst_tri_en))
    mux1_sel_c8_1_1 <= (out_mux1_sel_c8[1] & (~rst_tri_en))
    mux1_sel_c8_2_2 <= (out_mux1_sel_c8[2] | rst_tri_en)
    mux1_sel_c8 <= cat(mux1_sel_c8_2_2, mux1_sel_c8_1_1, mux1_sel_c8_0_0)
    mux2_sel_c8_0_0 <= (out_mux2_sel_c8[0] & (~rst_tri_en))
    mux2_sel_c8_1_1 <= (out_mux2_sel_c8[1] & (~rst_tri_en))
    mux2_sel_c8_2_2 <= (out_mux2_sel_c8[2] | rst_tri_en)
    mux2_sel_c8 <= cat(mux2_sel_c8_2_2, mux2_sel_c8_1_1, mux2_sel_c8_0_0)
    ext_inval_data_c7 <= cat(
      int_diag_sel127to126_dout, int_diag_sel125_dout, int_diag_sel124to121_dout,
      int_diag_sel120to118_dout, int_diag_sel117to112_dout, int_diag_sel111to64_dout,
      int_diag_sel63to0_dout
    )
    so <= lit(0, width: 1)
  end
end
