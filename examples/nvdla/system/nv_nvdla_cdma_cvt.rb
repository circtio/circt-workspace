# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_cvt.v:2 (fixed configuration)
class NvNvdlaCdmaCvt < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_cvt"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dc2cvt_dat_wr_en
  input :dc2cvt_dat_wr_addr, width: 17
  input :dc2cvt_dat_wr_data, width: 64
  input :dc2cvt_dat_wr_info_pd, width: 12
  input :img2cvt_dat_wr_en
  input :img2cvt_dat_wr_addr, width: 17
  input :img2cvt_dat_wr_data, width: 64
  input :img2cvt_mn_wr_data, width: 128
  input :img2cvt_dat_wr_pad_mask, width: 8
  input :img2cvt_dat_wr_info_pd, width: 12
  output :cdma2buf_dat_wr_en
  output :cdma2buf_dat_wr_addr, width: 17
  output :cdma2buf_dat_wr_data, width: 64
  input :nvdla_hls_clk
  output :slcg_hls_en
  input :nvdla_core_ng_clk
  input :reg2dp_op_en
  input :reg2dp_in_precision, width: 2
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_cvt_en
  input :reg2dp_cvt_truncate, width: 6
  input :reg2dp_cvt_offset, width: 16
  input :reg2dp_cvt_scale, width: 16
  input :reg2dp_nan_to_zero
  input :reg2dp_pad_value, width: 16
  input :dp2reg_done
  output :dp2reg_nan_data_num, width: 32
  output :dp2reg_inf_data_num, width: 32
  output :dp2reg_dat_flush_done

  wire :cfg_cvt_en, width: 6
  wire :cfg_in_int8
  wire :cfg_in_precision, width: 2
  wire :cfg_proc_precision, width: 2
  wire :cfg_scale, width: 16
  wire :cfg_truncate, width: 6
  wire :cfg_offset, width: 16
  wire :cfg_out_int8
  wire :cfg_pad_value, width: 16
  wire :cvt_out_addr_d1, width: 17
  wire :cvt_out_addr_reg, width: 17
  wire :cvt_out_data_p0_reg, width: 64
  wire :cvt_out_data_p0, width: 64
  wire :cvt_out_nz_mask_d1, width: 4
  wire :cvt_out_pad_vld_d1
  wire :cvt_out_vld_d1
  wire :cvt_out_vld_reg
  wire :cvt_wr_data_d1, width: 64
  wire :cvt_wr_en_d1
  wire :cvt_wr_mean_d1
  wire :cvt_wr_mean_data_d1, width: 128
  wire :dat_cbuf_flush_idx, width: 18
  wire :is_data_expand
  wire :is_data_normal
  wire :is_input_fp16
  wire :is_input_int8
  wire :op_en
  wire :op_en_d0
  wire :cvt_wr_uint_d1
  wire :oprand_0_0_d0, width: 17
  wire :oprand_1_0_d0, width: 16
  wire :oprand_0_0_ori, width: 17
  wire :oprand_1_0_ori, width: 16
  wire :cellout_0, width: 16
  wire :oprand_0_1_d0, width: 17
  wire :oprand_1_1_d0, width: 16
  wire :oprand_0_1_ori, width: 17
  wire :oprand_1_1_ori, width: 16
  wire :cellout_1, width: 16
  wire :oprand_0_2_d0, width: 17
  wire :oprand_1_2_d0, width: 16
  wire :oprand_0_2_ori, width: 17
  wire :oprand_1_2_ori, width: 16
  wire :cellout_2, width: 16
  wire :oprand_0_3_d0, width: 17
  wire :oprand_1_3_d0, width: 16
  wire :oprand_0_3_ori, width: 17
  wire :oprand_1_3_ori, width: 16
  wire :cellout_3, width: 16
  wire :oprand_0_4_d0, width: 17
  wire :oprand_1_4_d0, width: 16
  wire :oprand_0_4_ori, width: 17
  wire :oprand_1_4_ori, width: 16
  wire :cellout_4, width: 16
  wire :oprand_0_5_d0, width: 17
  wire :oprand_1_5_d0, width: 16
  wire :oprand_0_5_ori, width: 17
  wire :oprand_1_5_ori, width: 16
  wire :cellout_5, width: 16
  wire :oprand_0_6_d0, width: 17
  wire :oprand_1_6_d0, width: 16
  wire :oprand_0_6_ori, width: 17
  wire :oprand_1_6_ori, width: 16
  wire :cellout_6, width: 16
  wire :oprand_0_7_d0, width: 17
  wire :oprand_1_7_d0, width: 16
  wire :oprand_0_7_ori, width: 17
  wire :oprand_1_7_ori, width: 16
  wire :cellout_7, width: 16
  wire :oprand_0_8b_sign, width: 8
  wire :mon_cell_op0_ready, width: 8
  wire :mon_cell_op1_ready, width: 8
  wire :cvt_cell_en, width: 8
  wire :cell_en_d0, width: 8
  wire :cvt_cell_en_d1, width: 8
  wire :slcg_hls_en_d1
  wire :slcg_hls_en_d2
  wire :slcg_hls_en_d3
  wire :cfg_pad_value_w, width: 16
  wire :cfg_reg_en
  wire :cvt_data_cell, width: 64
  wire :cvt_out_addr, width: 17
  wire :cvt_out_addr_bp, width: 17
  wire :cvt_out_addr_reg_w, width: 17
  wire :cvt_out_data_masked, width: 64
  wire :cvt_out_data_mix, width: 64
  wire :cvt_out_nz_mask_bp, width: 4
  wire :cvt_out_pad_vld_bp
  wire :cvt_out_vld
  wire :cvt_out_vld_bp
  wire :cvt_out_vld_reg_w
  wire :cvt_wr_addr, width: 17
  wire :cvt_wr_data, width: 64
  wire :cvt_wr_en
  wire :cvt_out_reg_en
  wire :cvt_out_reg_en_d1
  wire :cvt_out_reg_en_bp
  wire :cvt_wr_pad_mask, width: 8
  wire :cvt_out_pad_mask_d1, width: 8
  wire :cvt_out_pad_mask_bp, width: 8
  wire :cvt_wr_info_pd, width: 12
  wire :cvt_wr_mask, width: 4
  wire :cvt_wr_mean
  wire :cvt_wr_mean_data, width: 128
  wire :cvt_wr_sub_h, width: 3
  wire :cvt_wr_uint
  wire :dat_cbuf_flush_idx_w, width: 18
  wire :dat_cbuf_flush_vld_w
  wire :dat_half_mask, width: 32
  wire :dat_nan_mask, width: 64
  wire :is_data_expand_w
  wire :is_data_normal_w
  wire :is_input_fp16_w
  wire :is_input_int8_w
  wire :is_output_int8_w
  wire :mon_dat_cbuf_flush_idx_w
  wire :nan_carry
  wire :nan_reg_en
  wire :op_en_w
  wire :slcg_hls_en_w
  wire :cvt_out_vld_d2
  wire :cvt_out_pad_vld_d2
  wire :cvt_out_reg_en_d2
  wire :cvt_out_addr_d2, width: 17
  wire :cvt_out_nz_mask_d2, width: 4
  wire :cvt_out_pad_mask_d2, width: 8
  wire :cvt_out_vld_d3
  wire :cvt_out_pad_vld_d3
  wire :cvt_out_reg_en_d3
  wire :cvt_out_addr_d3, width: 17
  wire :cvt_out_nz_mask_d3, width: 4
  wire :cvt_out_pad_mask_d3, width: 8
  wire :cvt_out_vld_d4
  wire :cvt_out_pad_vld_d4
  wire :cvt_out_reg_en_d4
  wire :cvt_out_addr_d4, width: 17
  wire :cvt_out_nz_mask_d4, width: 4
  wire :cvt_out_pad_mask_d4, width: 8
  wire :cvt_out_vld_d5
  wire :cvt_out_pad_vld_d5
  wire :cvt_out_reg_en_d5
  wire :cvt_out_addr_d5, width: 17
  wire :cvt_out_nz_mask_d5, width: 4
  wire :cvt_out_pad_mask_d5, width: 8
  wire :u_cell_0_chn_alu_in_rsc_vz
  wire :u_cell_0_chn_data_in_rsc_vz
  wire :u_cell_0_chn_data_out_rsc_vz
  wire :u_cell_0_chn_alu_in_rsc_lz
  wire :u_cell_0_chn_data_in_rsc_lz
  wire :u_cell_0_chn_data_out_rsc_z, width: 16
  wire :u_cell_1_chn_alu_in_rsc_vz
  wire :u_cell_1_chn_data_in_rsc_vz
  wire :u_cell_1_chn_data_out_rsc_vz
  wire :u_cell_1_chn_alu_in_rsc_lz
  wire :u_cell_1_chn_data_in_rsc_lz
  wire :u_cell_1_chn_data_out_rsc_z, width: 16
  wire :u_cell_2_chn_alu_in_rsc_vz
  wire :u_cell_2_chn_data_in_rsc_vz
  wire :u_cell_2_chn_data_out_rsc_vz
  wire :u_cell_2_chn_alu_in_rsc_lz
  wire :u_cell_2_chn_data_in_rsc_lz
  wire :u_cell_2_chn_data_out_rsc_z, width: 16
  wire :u_cell_3_chn_alu_in_rsc_vz
  wire :u_cell_3_chn_data_in_rsc_vz
  wire :u_cell_3_chn_data_out_rsc_vz
  wire :u_cell_3_chn_alu_in_rsc_lz
  wire :u_cell_3_chn_data_in_rsc_lz
  wire :u_cell_3_chn_data_out_rsc_z, width: 16
  wire :u_cell_4_chn_alu_in_rsc_vz
  wire :u_cell_4_chn_data_in_rsc_vz
  wire :u_cell_4_chn_data_out_rsc_vz
  wire :u_cell_4_chn_alu_in_rsc_lz
  wire :u_cell_4_chn_data_in_rsc_lz
  wire :u_cell_4_chn_data_out_rsc_z, width: 16
  wire :u_cell_5_chn_alu_in_rsc_vz
  wire :u_cell_5_chn_data_in_rsc_vz
  wire :u_cell_5_chn_data_out_rsc_vz
  wire :u_cell_5_chn_alu_in_rsc_lz
  wire :u_cell_5_chn_data_in_rsc_lz
  wire :u_cell_5_chn_data_out_rsc_z, width: 16
  wire :u_cell_6_chn_alu_in_rsc_vz
  wire :u_cell_6_chn_data_in_rsc_vz
  wire :u_cell_6_chn_data_out_rsc_vz
  wire :u_cell_6_chn_alu_in_rsc_lz
  wire :u_cell_6_chn_data_in_rsc_lz
  wire :u_cell_6_chn_data_out_rsc_z, width: 16
  wire :u_cell_7_chn_alu_in_rsc_vz
  wire :u_cell_7_chn_data_in_rsc_vz
  wire :u_cell_7_chn_data_out_rsc_vz
  wire :u_cell_7_chn_alu_in_rsc_lz
  wire :u_cell_7_chn_data_in_rsc_lz
  wire :u_cell_7_chn_data_out_rsc_z, width: 16
  wire :oprand_0_8b_sign_0_0
  wire :oprand_0_8b_sign_1_1
  wire :oprand_0_8b_sign_2_2
  wire :oprand_0_8b_sign_3_3
  wire :oprand_0_8b_sign_4_4
  wire :oprand_0_8b_sign_5_5
  wire :oprand_0_8b_sign_6_6
  wire :oprand_0_8b_sign_7_7
  wire :cvt_out_data_masked_7_0, width: 8
  wire :cvt_out_data_masked_15_8, width: 8
  wire :cvt_out_data_masked_23_16, width: 8
  wire :cvt_out_data_masked_31_24, width: 8
  wire :cvt_out_data_masked_39_32, width: 8
  wire :cvt_out_data_masked_47_40, width: 8
  wire :cvt_out_data_masked_55_48, width: 8
  wire :cvt_out_data_masked_63_56, width: 8

  instance :u_cell_0, NvNvdlaCdmaCvtCell
  port :cfg_scale => [:u_cell_0, :cfg_mul_in_rsc_z]
  port :cfg_in_precision => [:u_cell_0, :cfg_in_precision]
  port :cfg_proc_precision => [:u_cell_0, :cfg_out_precision]
  port :cfg_truncate => [:u_cell_0, :cfg_truncate]
  port :u_cell_0_chn_alu_in_rsc_vz => [:u_cell_0, :chn_alu_in_rsc_vz]
  port :oprand_1_0_d0 => [:u_cell_0, :chn_alu_in_rsc_z]
  port :u_cell_0_chn_data_in_rsc_vz => [:u_cell_0, :chn_data_in_rsc_vz]
  port :oprand_0_0_d0 => [:u_cell_0, :chn_data_in_rsc_z]
  port :u_cell_0_chn_data_out_rsc_vz => [:u_cell_0, :chn_data_out_rsc_vz]
  port :nvdla_hls_clk => [:u_cell_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_0, :nvdla_core_rstn]
  port [:u_cell_0, :chn_alu_in_rsc_lz] => :u_cell_0_chn_alu_in_rsc_lz
  port [:u_cell_0, :chn_data_in_rsc_lz] => :u_cell_0_chn_data_in_rsc_lz
  port [:u_cell_0, :chn_data_out_rsc_z] => :u_cell_0_chn_data_out_rsc_z

  instance :u_cell_1, NvNvdlaCdmaCvtCell
  port :cfg_scale => [:u_cell_1, :cfg_mul_in_rsc_z]
  port :cfg_in_precision => [:u_cell_1, :cfg_in_precision]
  port :cfg_proc_precision => [:u_cell_1, :cfg_out_precision]
  port :cfg_truncate => [:u_cell_1, :cfg_truncate]
  port :u_cell_1_chn_alu_in_rsc_vz => [:u_cell_1, :chn_alu_in_rsc_vz]
  port :oprand_1_1_d0 => [:u_cell_1, :chn_alu_in_rsc_z]
  port :u_cell_1_chn_data_in_rsc_vz => [:u_cell_1, :chn_data_in_rsc_vz]
  port :oprand_0_1_d0 => [:u_cell_1, :chn_data_in_rsc_z]
  port :u_cell_1_chn_data_out_rsc_vz => [:u_cell_1, :chn_data_out_rsc_vz]
  port :nvdla_hls_clk => [:u_cell_1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_1, :nvdla_core_rstn]
  port [:u_cell_1, :chn_alu_in_rsc_lz] => :u_cell_1_chn_alu_in_rsc_lz
  port [:u_cell_1, :chn_data_in_rsc_lz] => :u_cell_1_chn_data_in_rsc_lz
  port [:u_cell_1, :chn_data_out_rsc_z] => :u_cell_1_chn_data_out_rsc_z

  instance :u_cell_2, NvNvdlaCdmaCvtCell
  port :cfg_scale => [:u_cell_2, :cfg_mul_in_rsc_z]
  port :cfg_in_precision => [:u_cell_2, :cfg_in_precision]
  port :cfg_proc_precision => [:u_cell_2, :cfg_out_precision]
  port :cfg_truncate => [:u_cell_2, :cfg_truncate]
  port :u_cell_2_chn_alu_in_rsc_vz => [:u_cell_2, :chn_alu_in_rsc_vz]
  port :oprand_1_2_d0 => [:u_cell_2, :chn_alu_in_rsc_z]
  port :u_cell_2_chn_data_in_rsc_vz => [:u_cell_2, :chn_data_in_rsc_vz]
  port :oprand_0_2_d0 => [:u_cell_2, :chn_data_in_rsc_z]
  port :u_cell_2_chn_data_out_rsc_vz => [:u_cell_2, :chn_data_out_rsc_vz]
  port :nvdla_hls_clk => [:u_cell_2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_2, :nvdla_core_rstn]
  port [:u_cell_2, :chn_alu_in_rsc_lz] => :u_cell_2_chn_alu_in_rsc_lz
  port [:u_cell_2, :chn_data_in_rsc_lz] => :u_cell_2_chn_data_in_rsc_lz
  port [:u_cell_2, :chn_data_out_rsc_z] => :u_cell_2_chn_data_out_rsc_z

  instance :u_cell_3, NvNvdlaCdmaCvtCell
  port :cfg_scale => [:u_cell_3, :cfg_mul_in_rsc_z]
  port :cfg_in_precision => [:u_cell_3, :cfg_in_precision]
  port :cfg_proc_precision => [:u_cell_3, :cfg_out_precision]
  port :cfg_truncate => [:u_cell_3, :cfg_truncate]
  port :u_cell_3_chn_alu_in_rsc_vz => [:u_cell_3, :chn_alu_in_rsc_vz]
  port :oprand_1_3_d0 => [:u_cell_3, :chn_alu_in_rsc_z]
  port :u_cell_3_chn_data_in_rsc_vz => [:u_cell_3, :chn_data_in_rsc_vz]
  port :oprand_0_3_d0 => [:u_cell_3, :chn_data_in_rsc_z]
  port :u_cell_3_chn_data_out_rsc_vz => [:u_cell_3, :chn_data_out_rsc_vz]
  port :nvdla_hls_clk => [:u_cell_3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_3, :nvdla_core_rstn]
  port [:u_cell_3, :chn_alu_in_rsc_lz] => :u_cell_3_chn_alu_in_rsc_lz
  port [:u_cell_3, :chn_data_in_rsc_lz] => :u_cell_3_chn_data_in_rsc_lz
  port [:u_cell_3, :chn_data_out_rsc_z] => :u_cell_3_chn_data_out_rsc_z

  instance :u_cell_4, NvNvdlaCdmaCvtCell
  port :cfg_scale => [:u_cell_4, :cfg_mul_in_rsc_z]
  port :cfg_in_precision => [:u_cell_4, :cfg_in_precision]
  port :cfg_proc_precision => [:u_cell_4, :cfg_out_precision]
  port :cfg_truncate => [:u_cell_4, :cfg_truncate]
  port :u_cell_4_chn_alu_in_rsc_vz => [:u_cell_4, :chn_alu_in_rsc_vz]
  port :oprand_1_4_d0 => [:u_cell_4, :chn_alu_in_rsc_z]
  port :u_cell_4_chn_data_in_rsc_vz => [:u_cell_4, :chn_data_in_rsc_vz]
  port :oprand_0_4_d0 => [:u_cell_4, :chn_data_in_rsc_z]
  port :u_cell_4_chn_data_out_rsc_vz => [:u_cell_4, :chn_data_out_rsc_vz]
  port :nvdla_hls_clk => [:u_cell_4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_4, :nvdla_core_rstn]
  port [:u_cell_4, :chn_alu_in_rsc_lz] => :u_cell_4_chn_alu_in_rsc_lz
  port [:u_cell_4, :chn_data_in_rsc_lz] => :u_cell_4_chn_data_in_rsc_lz
  port [:u_cell_4, :chn_data_out_rsc_z] => :u_cell_4_chn_data_out_rsc_z

  instance :u_cell_5, NvNvdlaCdmaCvtCell
  port :cfg_scale => [:u_cell_5, :cfg_mul_in_rsc_z]
  port :cfg_in_precision => [:u_cell_5, :cfg_in_precision]
  port :cfg_proc_precision => [:u_cell_5, :cfg_out_precision]
  port :cfg_truncate => [:u_cell_5, :cfg_truncate]
  port :u_cell_5_chn_alu_in_rsc_vz => [:u_cell_5, :chn_alu_in_rsc_vz]
  port :oprand_1_5_d0 => [:u_cell_5, :chn_alu_in_rsc_z]
  port :u_cell_5_chn_data_in_rsc_vz => [:u_cell_5, :chn_data_in_rsc_vz]
  port :oprand_0_5_d0 => [:u_cell_5, :chn_data_in_rsc_z]
  port :u_cell_5_chn_data_out_rsc_vz => [:u_cell_5, :chn_data_out_rsc_vz]
  port :nvdla_hls_clk => [:u_cell_5, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_5, :nvdla_core_rstn]
  port [:u_cell_5, :chn_alu_in_rsc_lz] => :u_cell_5_chn_alu_in_rsc_lz
  port [:u_cell_5, :chn_data_in_rsc_lz] => :u_cell_5_chn_data_in_rsc_lz
  port [:u_cell_5, :chn_data_out_rsc_z] => :u_cell_5_chn_data_out_rsc_z

  instance :u_cell_6, NvNvdlaCdmaCvtCell
  port :cfg_scale => [:u_cell_6, :cfg_mul_in_rsc_z]
  port :cfg_in_precision => [:u_cell_6, :cfg_in_precision]
  port :cfg_proc_precision => [:u_cell_6, :cfg_out_precision]
  port :cfg_truncate => [:u_cell_6, :cfg_truncate]
  port :u_cell_6_chn_alu_in_rsc_vz => [:u_cell_6, :chn_alu_in_rsc_vz]
  port :oprand_1_6_d0 => [:u_cell_6, :chn_alu_in_rsc_z]
  port :u_cell_6_chn_data_in_rsc_vz => [:u_cell_6, :chn_data_in_rsc_vz]
  port :oprand_0_6_d0 => [:u_cell_6, :chn_data_in_rsc_z]
  port :u_cell_6_chn_data_out_rsc_vz => [:u_cell_6, :chn_data_out_rsc_vz]
  port :nvdla_hls_clk => [:u_cell_6, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_6, :nvdla_core_rstn]
  port [:u_cell_6, :chn_alu_in_rsc_lz] => :u_cell_6_chn_alu_in_rsc_lz
  port [:u_cell_6, :chn_data_in_rsc_lz] => :u_cell_6_chn_data_in_rsc_lz
  port [:u_cell_6, :chn_data_out_rsc_z] => :u_cell_6_chn_data_out_rsc_z

  instance :u_cell_7, NvNvdlaCdmaCvtCell
  port :cfg_scale => [:u_cell_7, :cfg_mul_in_rsc_z]
  port :cfg_in_precision => [:u_cell_7, :cfg_in_precision]
  port :cfg_proc_precision => [:u_cell_7, :cfg_out_precision]
  port :cfg_truncate => [:u_cell_7, :cfg_truncate]
  port :u_cell_7_chn_alu_in_rsc_vz => [:u_cell_7, :chn_alu_in_rsc_vz]
  port :oprand_1_7_d0 => [:u_cell_7, :chn_alu_in_rsc_z]
  port :u_cell_7_chn_data_in_rsc_vz => [:u_cell_7, :chn_data_in_rsc_vz]
  port :oprand_0_7_d0 => [:u_cell_7, :chn_data_in_rsc_z]
  port :u_cell_7_chn_data_out_rsc_vz => [:u_cell_7, :chn_data_out_rsc_vz]
  port :nvdla_hls_clk => [:u_cell_7, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_7, :nvdla_core_rstn]
  port [:u_cell_7, :chn_alu_in_rsc_lz] => :u_cell_7_chn_alu_in_rsc_lz
  port [:u_cell_7, :chn_data_in_rsc_lz] => :u_cell_7_chn_data_in_rsc_lz
  port [:u_cell_7, :chn_data_out_rsc_z] => :u_cell_7_chn_data_out_rsc_z

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { op_en: 0 } do
    op_en <= op_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_in_precision: 0 } do
    cfg_in_precision <= case_expr(cfg_reg_en, {
      1 => reg2dp_in_precision,
      0 => cfg_in_precision
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_proc_precision: 0 } do
    cfg_proc_precision <= case_expr(cfg_reg_en, {
      1 => reg2dp_proc_precision,
      0 => cfg_proc_precision
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_scale: 0 } do
    cfg_scale <= case_expr(cfg_reg_en, {
      1 => reg2dp_cvt_scale,
      0 => cfg_scale
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_truncate: 0 } do
    cfg_truncate <= case_expr(cfg_reg_en, {
      1 => reg2dp_cvt_truncate,
      0 => cfg_truncate
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_offset: 0 } do
    cfg_offset <= case_expr(cfg_reg_en, {
      1 => reg2dp_cvt_offset,
      0 => cfg_offset
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_cvt_en: 0 } do
    cfg_cvt_en <= case_expr(cfg_reg_en, {
      1 => reg2dp_cvt_en.replicate(6),
      0 => cfg_cvt_en
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_in_int8: 0 } do
    cfg_in_int8 <= case_expr(cfg_reg_en, {
      1 => is_input_int8_w,
      0 => cfg_in_int8
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_out_int8: 0 } do
    cfg_out_int8 <= case_expr(cfg_reg_en, {
      1 => is_output_int8_w,
      0 => cfg_out_int8
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_pad_value: 0 } do
    cfg_pad_value <= case_expr(cfg_reg_en, {
      1 => cfg_pad_value_w,
      0 => cfg_pad_value
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_input_int8: 0 } do
    is_input_int8 <= case_expr(cfg_reg_en, {
      1 => is_input_int8_w,
      0 => is_input_int8
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_input_fp16: 0 } do
    is_input_fp16 <= case_expr(cfg_reg_en, {
      1 => is_input_fp16_w,
      0 => is_input_fp16
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_data_expand: 0 } do
    is_data_expand <= case_expr(cfg_reg_en, {
      1 => is_data_expand_w,
      0 => is_data_expand
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_data_normal: 0 } do
    is_data_normal <= case_expr(cfg_reg_en, {
      1 => is_data_normal_w,
      0 => is_data_normal
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_hls_en_d1: 0 } do
    slcg_hls_en_d1 <= slcg_hls_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_hls_en_d2: 0 } do
    slcg_hls_en_d2 <= slcg_hls_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_hls_en_d3: 0 } do
    slcg_hls_en_d3 <= slcg_hls_en_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_wr_en_d1: 0 } do
    cvt_wr_en_d1 <= cvt_wr_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_wr_mean_d1: 0 } do
    cvt_wr_mean_d1 <= case_expr(cvt_wr_en, {
      1 => cvt_wr_mean,
      0 => cvt_wr_mean_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_wr_uint_d1: 0 } do
    cvt_wr_uint_d1 <= case_expr(cvt_wr_en, {
      1 => cvt_wr_uint,
      0 => cvt_wr_uint_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk do
    cvt_wr_mean_data_d1 <= case_expr((cvt_wr_en & cvt_wr_mean), {
      1 => cvt_wr_mean_data,
      0 => cvt_wr_mean_data_d1
    }, default: lit(0, width: 128), width: 128)
  end

  sequential clock: :nvdla_core_clk do
    cvt_wr_data_d1 <= case_expr(cvt_wr_en, {
      1 => cvt_wr_data,
      0 => cvt_wr_data_d1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_cell_en_d1: 0 } do
    cvt_cell_en_d1 <= case_expr((cvt_wr_en | cvt_wr_en_d1), {
      1 => cvt_cell_en,
      0 => cvt_cell_en_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_vld_d1: 0 } do
    cvt_out_vld_d1 <= cvt_out_vld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_pad_vld_d1: 0 } do
    cvt_out_pad_vld_d1 <= img2cvt_dat_wr_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_addr_d1: 0 } do
    cvt_out_addr_d1 <= case_expr(cvt_wr_en, {
      1 => cvt_out_addr,
      0 => cvt_out_addr_d1
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_nz_mask_d1: 0 } do
    cvt_out_nz_mask_d1 <= case_expr(cvt_wr_en, {
      1 => cvt_wr_mask,
      0 => cvt_out_nz_mask_d1
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_pad_mask_d1: 0 } do
    cvt_out_pad_mask_d1 <= case_expr(img2cvt_dat_wr_en, {
      1 => cvt_wr_pad_mask,
      0 => cvt_out_pad_mask_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_reg_en_d1: 0 } do
    cvt_out_reg_en_d1 <= cvt_out_reg_en
  end

  sequential clock: :nvdla_core_clk do
    oprand_0_0_d0 <= case_expr(cvt_cell_en_d1[0], {
      1 => oprand_0_0_ori,
      0 => oprand_0_0_d0
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk do
    oprand_1_0_d0 <= case_expr(cvt_cell_en_d1[0], {
      1 => oprand_1_0_ori,
      0 => oprand_1_0_d0
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk do
    oprand_0_1_d0 <= case_expr(cvt_cell_en_d1[1], {
      1 => oprand_0_1_ori,
      0 => oprand_0_1_d0
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk do
    oprand_1_1_d0 <= case_expr(cvt_cell_en_d1[1], {
      1 => oprand_1_1_ori,
      0 => oprand_1_1_d0
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk do
    oprand_0_2_d0 <= case_expr(cvt_cell_en_d1[2], {
      1 => oprand_0_2_ori,
      0 => oprand_0_2_d0
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk do
    oprand_1_2_d0 <= case_expr(cvt_cell_en_d1[2], {
      1 => oprand_1_2_ori,
      0 => oprand_1_2_d0
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk do
    oprand_0_3_d0 <= case_expr(cvt_cell_en_d1[3], {
      1 => oprand_0_3_ori,
      0 => oprand_0_3_d0
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk do
    oprand_1_3_d0 <= case_expr(cvt_cell_en_d1[3], {
      1 => oprand_1_3_ori,
      0 => oprand_1_3_d0
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk do
    oprand_0_4_d0 <= case_expr(cvt_cell_en_d1[4], {
      1 => oprand_0_4_ori,
      0 => oprand_0_4_d0
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk do
    oprand_1_4_d0 <= case_expr(cvt_cell_en_d1[4], {
      1 => oprand_1_4_ori,
      0 => oprand_1_4_d0
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk do
    oprand_0_5_d0 <= case_expr(cvt_cell_en_d1[5], {
      1 => oprand_0_5_ori,
      0 => oprand_0_5_d0
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk do
    oprand_1_5_d0 <= case_expr(cvt_cell_en_d1[5], {
      1 => oprand_1_5_ori,
      0 => oprand_1_5_d0
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk do
    oprand_0_6_d0 <= case_expr(cvt_cell_en_d1[6], {
      1 => oprand_0_6_ori,
      0 => oprand_0_6_d0
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk do
    oprand_1_6_d0 <= case_expr(cvt_cell_en_d1[6], {
      1 => oprand_1_6_ori,
      0 => oprand_1_6_d0
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk do
    oprand_0_7_d0 <= case_expr(cvt_cell_en_d1[7], {
      1 => oprand_0_7_ori,
      0 => oprand_0_7_d0
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk do
    oprand_1_7_d0 <= case_expr(cvt_cell_en_d1[7], {
      1 => oprand_1_7_ori,
      0 => oprand_1_7_d0
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { op_en_d0: 0 } do
    op_en_d0 <= cvt_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cell_en_d0: 0 } do
    cell_en_d0 <= case_expr((cvt_wr_en_d1 | op_en_d0), {
      1 => cvt_cell_en_d1,
      0 => cell_en_d0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_vld_d2: 0 } do
    cvt_out_vld_d2 <= cvt_out_vld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_pad_vld_d2: 0 } do
    cvt_out_pad_vld_d2 <= cvt_out_pad_vld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_reg_en_d2: 0 } do
    cvt_out_reg_en_d2 <= case_expr((cvt_out_vld_d1 | cvt_out_vld_d2), {
      1 => cvt_out_reg_en_d1,
      0 => cvt_out_reg_en_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_addr_d2: 0 } do
    cvt_out_addr_d2 <= case_expr(cvt_out_vld_d1, {
      1 => cvt_out_addr_d1,
      0 => cvt_out_addr_d2
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_nz_mask_d2: 0 } do
    cvt_out_nz_mask_d2 <= case_expr(cvt_out_vld_d1, {
      1 => cvt_out_nz_mask_d1,
      0 => cvt_out_nz_mask_d2
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_pad_mask_d2: 0 } do
    cvt_out_pad_mask_d2 <= case_expr(cvt_out_pad_vld_d1, {
      1 => cvt_out_pad_mask_d1,
      0 => cvt_out_pad_mask_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_vld_d3: 0 } do
    cvt_out_vld_d3 <= cvt_out_vld_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_pad_vld_d3: 0 } do
    cvt_out_pad_vld_d3 <= cvt_out_pad_vld_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_reg_en_d3: 0 } do
    cvt_out_reg_en_d3 <= case_expr((cvt_out_vld_d2 | cvt_out_vld_d2), {
      1 => cvt_out_reg_en_d2,
      0 => cvt_out_reg_en_d3
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_addr_d3: 0 } do
    cvt_out_addr_d3 <= case_expr(cvt_out_vld_d2, {
      1 => cvt_out_addr_d2,
      0 => cvt_out_addr_d3
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_nz_mask_d3: 0 } do
    cvt_out_nz_mask_d3 <= case_expr(cvt_out_vld_d2, {
      1 => cvt_out_nz_mask_d2,
      0 => cvt_out_nz_mask_d3
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_pad_mask_d3: 0 } do
    cvt_out_pad_mask_d3 <= case_expr(cvt_out_pad_vld_d2, {
      1 => cvt_out_pad_mask_d2,
      0 => cvt_out_pad_mask_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_vld_d4: 0 } do
    cvt_out_vld_d4 <= cvt_out_vld_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_pad_vld_d4: 0 } do
    cvt_out_pad_vld_d4 <= cvt_out_pad_vld_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_reg_en_d4: 0 } do
    cvt_out_reg_en_d4 <= case_expr((cvt_out_vld_d3 | cvt_out_vld_d2), {
      1 => cvt_out_reg_en_d3,
      0 => cvt_out_reg_en_d4
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_addr_d4: 0 } do
    cvt_out_addr_d4 <= case_expr(cvt_out_vld_d3, {
      1 => cvt_out_addr_d3,
      0 => cvt_out_addr_d4
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_nz_mask_d4: 0 } do
    cvt_out_nz_mask_d4 <= case_expr(cvt_out_vld_d3, {
      1 => cvt_out_nz_mask_d3,
      0 => cvt_out_nz_mask_d4
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_pad_mask_d4: 0 } do
    cvt_out_pad_mask_d4 <= case_expr(cvt_out_pad_vld_d3, {
      1 => cvt_out_pad_mask_d3,
      0 => cvt_out_pad_mask_d4
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_vld_d5: 0 } do
    cvt_out_vld_d5 <= cvt_out_vld_d4
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_pad_vld_d5: 0 } do
    cvt_out_pad_vld_d5 <= cvt_out_pad_vld_d4
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_reg_en_d5: 0 } do
    cvt_out_reg_en_d5 <= case_expr((cvt_out_vld_d4 | cvt_out_vld_d2), {
      1 => cvt_out_reg_en_d4,
      0 => cvt_out_reg_en_d5
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_addr_d5: 0 } do
    cvt_out_addr_d5 <= case_expr(cvt_out_vld_d4, {
      1 => cvt_out_addr_d4,
      0 => cvt_out_addr_d5
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_nz_mask_d5: 0 } do
    cvt_out_nz_mask_d5 <= case_expr(cvt_out_vld_d4, {
      1 => cvt_out_nz_mask_d4,
      0 => cvt_out_nz_mask_d5
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_pad_mask_d5: 0 } do
    cvt_out_pad_mask_d5 <= case_expr(cvt_out_pad_vld_d4, {
      1 => cvt_out_pad_mask_d4,
      0 => cvt_out_pad_mask_d5
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_data_p0_reg: 0 } do
    cvt_out_data_p0_reg <= cvt_out_data_p0
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_vld_reg: 0 } do
    cvt_out_vld_reg <= cvt_out_vld_reg_w
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_out_addr_reg: 0 } do
    cvt_out_addr_reg <= case_expr(cvt_out_vld_reg_w, {
      1 => cvt_out_addr_reg_w,
      0 => cvt_out_addr_reg
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_cbuf_flush_idx: 0 } do
    dat_cbuf_flush_idx <= case_expr(dat_cbuf_flush_vld_w, {
      1 => dat_cbuf_flush_idx_w,
      0 => dat_cbuf_flush_idx
    }, default: lit(0, width: 18), width: 18)
  end

  behavior do
    op_en_w <= ((~dp2reg_done) & reg2dp_op_en)
    cfg_reg_en <= (op_en_w & (~op_en))
    is_input_int8_w <= lit(1, width: 1)
    is_input_fp16_w <= lit(0, width: 1)
    is_output_int8_w <= lit(1, width: 1)
    is_data_expand_w <= (is_input_int8_w & (~is_output_int8_w))
    is_data_normal_w <= (~(is_input_int8_w ^ is_output_int8_w))
    cfg_pad_value_w <= reg2dp_pad_value
    slcg_hls_en_w <= (reg2dp_op_en & reg2dp_cvt_en)
    slcg_hls_en <= slcg_hls_en_d3
    cvt_wr_info_pd <= ((dc2cvt_dat_wr_en.replicate(12) & dc2cvt_dat_wr_info_pd) | (img2cvt_dat_wr_en.replicate(12) & img2cvt_dat_wr_info_pd))
    cvt_wr_mask <= cvt_wr_info_pd[3..0]
    cvt_wr_mean <= cvt_wr_info_pd[7]
    cvt_wr_uint <= cvt_wr_info_pd[8]
    cvt_wr_sub_h <= cvt_wr_info_pd[11..9]
    cvt_wr_en <= (dc2cvt_dat_wr_en | img2cvt_dat_wr_en)
    cvt_wr_pad_mask <= mux(img2cvt_dat_wr_en, img2cvt_dat_wr_pad_mask, lit(0, width: 8))
    cvt_wr_addr <= ((dc2cvt_dat_wr_en.replicate(17) & dc2cvt_dat_wr_addr) | (img2cvt_dat_wr_en.replicate(17) & img2cvt_dat_wr_addr))
    cvt_wr_data <= ((dc2cvt_dat_wr_en.replicate(64) & dc2cvt_dat_wr_data) | (img2cvt_dat_wr_en.replicate(64) & img2cvt_dat_wr_data))
    cvt_wr_mean_data <= img2cvt_mn_wr_data
    cvt_out_reg_en <= lit(0, width: 1)
    cvt_out_addr <= cvt_wr_addr
    cvt_out_vld <= cvt_wr_en
    cvt_cell_en <= mux((cvt_wr_en & cfg_cvt_en[0]), cvt_wr_mask[0].replicate(8), lit(0, width: 8))
    oprand_0_0_ori <= cat(oprand_0_8b_sign_0_0.replicate(9), cvt_wr_data_d1[7..0])
    oprand_1_0_ori <= mux(cvt_wr_mean_d1, cvt_wr_mean_data_d1[15..0], cfg_offset)
    oprand_0_1_ori <= cat(oprand_0_8b_sign_1_1.replicate(9), cvt_wr_data_d1[15..8])
    oprand_1_1_ori <= mux(cvt_wr_mean_d1, cvt_wr_mean_data_d1[31..16], cfg_offset)
    oprand_0_2_ori <= cat(oprand_0_8b_sign_2_2.replicate(9), cvt_wr_data_d1[23..16])
    oprand_1_2_ori <= mux(cvt_wr_mean_d1, cvt_wr_mean_data_d1[47..32], cfg_offset)
    oprand_0_3_ori <= cat(oprand_0_8b_sign_3_3.replicate(9), cvt_wr_data_d1[31..24])
    oprand_1_3_ori <= mux(cvt_wr_mean_d1, cvt_wr_mean_data_d1[63..48], cfg_offset)
    oprand_0_4_ori <= cat(oprand_0_8b_sign_4_4.replicate(9), cvt_wr_data_d1[39..32])
    oprand_1_4_ori <= mux(cvt_wr_mean_d1, cvt_wr_mean_data_d1[79..64], cfg_offset)
    oprand_0_5_ori <= cat(oprand_0_8b_sign_5_5.replicate(9), cvt_wr_data_d1[47..40])
    oprand_1_5_ori <= mux(cvt_wr_mean_d1, cvt_wr_mean_data_d1[95..80], cfg_offset)
    oprand_0_6_ori <= cat(oprand_0_8b_sign_6_6.replicate(9), cvt_wr_data_d1[55..48])
    oprand_1_6_ori <= mux(cvt_wr_mean_d1, cvt_wr_mean_data_d1[111..96], cfg_offset)
    oprand_0_7_ori <= cat(oprand_0_8b_sign_7_7.replicate(9), cvt_wr_data_d1[63..56])
    oprand_1_7_ori <= mux(cvt_wr_mean_d1, cvt_wr_mean_data_d1[127..112], cfg_offset)
    cvt_data_cell <= cat(
      cellout_7[7..0], cellout_6[7..0], cellout_5[7..0], cellout_4[7..0], cellout_3[7..0],
      cellout_2[7..0], cellout_1[7..0], cellout_0[7..0]
    )
    cvt_out_vld_bp <= mux(cfg_cvt_en[1], cvt_out_vld_d5, cvt_out_vld_d1)
    cvt_out_addr_bp <= mux(cfg_cvt_en[1], cvt_out_addr_d5, cvt_out_addr_d1)
    cvt_out_nz_mask_bp <= mux(cfg_cvt_en[2], cvt_out_nz_mask_d5, cvt_out_nz_mask_d1)
    cvt_out_pad_vld_bp <= mux(cfg_cvt_en[3], cvt_out_pad_vld_d5, cvt_out_pad_vld_d1)
    cvt_out_pad_mask_bp <= mux((~cvt_out_pad_vld_bp), lit(0, width: 8), mux(cfg_cvt_en[3], cvt_out_pad_mask_d5, cvt_out_pad_mask_d1))
    cvt_out_reg_en_bp <= mux(cfg_cvt_en[4], cvt_out_reg_en_d5, cvt_out_reg_en_d1)
    cvt_out_data_mix <= mux(cfg_cvt_en[5], cvt_data_cell, cvt_wr_data_d1)
    cvt_out_data_p0 <= mux(cvt_out_nz_mask_bp[0], cvt_out_data_masked, lit(0, width: 64))
    cvt_out_vld_reg_w <= (cvt_out_vld_bp | dat_cbuf_flush_vld_w)
    cvt_out_addr_reg_w <= mux(dat_cbuf_flush_vld_w, dat_cbuf_flush_idx[16..0], cvt_out_addr_bp)
    dat_cbuf_flush_idx_w <= (dat_cbuf_flush_idx.resize(19) + lit(1, width: 19)).resize(19)[17..0]
    mon_dat_cbuf_flush_idx_w <= (dat_cbuf_flush_idx.resize(19) + lit(1, width: 19)).resize(19)[18]
    dat_cbuf_flush_vld_w <= (~dat_cbuf_flush_idx[13])
    dp2reg_dat_flush_done <= dat_cbuf_flush_idx[13]
    cdma2buf_dat_wr_en <= cvt_out_vld_reg
    cdma2buf_dat_wr_addr <= cvt_out_addr_reg
    cdma2buf_dat_wr_data <= cvt_out_data_p0_reg
    dat_nan_mask <= lit(0xffffffffffffffff, width: 64)
    dp2reg_nan_data_num <= lit(0, width: 32)
    dp2reg_inf_data_num <= lit(0, width: 32)
    u_cell_0_chn_alu_in_rsc_vz <= cell_en_d0[0]
    u_cell_0_chn_data_in_rsc_vz <= cell_en_d0[0]
    u_cell_0_chn_data_out_rsc_vz <= lit(1, width: 1)
    cellout_0 <= u_cell_0_chn_data_out_rsc_z
    u_cell_1_chn_alu_in_rsc_vz <= cell_en_d0[1]
    u_cell_1_chn_data_in_rsc_vz <= cell_en_d0[1]
    u_cell_1_chn_data_out_rsc_vz <= lit(1, width: 1)
    cellout_1 <= u_cell_1_chn_data_out_rsc_z
    u_cell_2_chn_alu_in_rsc_vz <= cell_en_d0[2]
    u_cell_2_chn_data_in_rsc_vz <= cell_en_d0[2]
    u_cell_2_chn_data_out_rsc_vz <= lit(1, width: 1)
    cellout_2 <= u_cell_2_chn_data_out_rsc_z
    u_cell_3_chn_alu_in_rsc_vz <= cell_en_d0[3]
    u_cell_3_chn_data_in_rsc_vz <= cell_en_d0[3]
    u_cell_3_chn_data_out_rsc_vz <= lit(1, width: 1)
    cellout_3 <= u_cell_3_chn_data_out_rsc_z
    u_cell_4_chn_alu_in_rsc_vz <= cell_en_d0[4]
    u_cell_4_chn_data_in_rsc_vz <= cell_en_d0[4]
    u_cell_4_chn_data_out_rsc_vz <= lit(1, width: 1)
    cellout_4 <= u_cell_4_chn_data_out_rsc_z
    u_cell_5_chn_alu_in_rsc_vz <= cell_en_d0[5]
    u_cell_5_chn_data_in_rsc_vz <= cell_en_d0[5]
    u_cell_5_chn_data_out_rsc_vz <= lit(1, width: 1)
    cellout_5 <= u_cell_5_chn_data_out_rsc_z
    u_cell_6_chn_alu_in_rsc_vz <= cell_en_d0[6]
    u_cell_6_chn_data_in_rsc_vz <= cell_en_d0[6]
    u_cell_6_chn_data_out_rsc_vz <= lit(1, width: 1)
    cellout_6 <= u_cell_6_chn_data_out_rsc_z
    u_cell_7_chn_alu_in_rsc_vz <= cell_en_d0[7]
    u_cell_7_chn_data_in_rsc_vz <= cell_en_d0[7]
    u_cell_7_chn_data_out_rsc_vz <= lit(1, width: 1)
    cellout_7 <= u_cell_7_chn_data_out_rsc_z
    oprand_0_8b_sign_0_0 <= (cvt_wr_data_d1[7] & (~cvt_wr_uint_d1))
    oprand_0_8b_sign_1_1 <= (cvt_wr_data_d1[15] & (~cvt_wr_uint_d1))
    oprand_0_8b_sign_2_2 <= (cvt_wr_data_d1[23] & (~cvt_wr_uint_d1))
    oprand_0_8b_sign_3_3 <= (cvt_wr_data_d1[31] & (~cvt_wr_uint_d1))
    oprand_0_8b_sign_4_4 <= (cvt_wr_data_d1[39] & (~cvt_wr_uint_d1))
    oprand_0_8b_sign_5_5 <= (cvt_wr_data_d1[47] & (~cvt_wr_uint_d1))
    oprand_0_8b_sign_6_6 <= (cvt_wr_data_d1[55] & (~cvt_wr_uint_d1))
    oprand_0_8b_sign_7_7 <= (cvt_wr_data_d1[63] & (~cvt_wr_uint_d1))
    oprand_0_8b_sign <= cat(
      oprand_0_8b_sign_7_7, oprand_0_8b_sign_6_6, oprand_0_8b_sign_5_5, oprand_0_8b_sign_4_4,
      oprand_0_8b_sign_3_3, oprand_0_8b_sign_2_2, oprand_0_8b_sign_1_1, oprand_0_8b_sign_0_0
    )
    cvt_out_data_masked_7_0 <= mux(cvt_out_pad_mask_bp[0], cfg_pad_value[7..0], cvt_out_data_mix[7..0])
    cvt_out_data_masked_15_8 <= mux(cvt_out_pad_mask_bp[1], cfg_pad_value[7..0], cvt_out_data_mix[15..8])
    cvt_out_data_masked_23_16 <= mux(cvt_out_pad_mask_bp[2], cfg_pad_value[7..0], cvt_out_data_mix[23..16])
    cvt_out_data_masked_31_24 <= mux(cvt_out_pad_mask_bp[3], cfg_pad_value[7..0], cvt_out_data_mix[31..24])
    cvt_out_data_masked_39_32 <= mux(cvt_out_pad_mask_bp[4], cfg_pad_value[7..0], cvt_out_data_mix[39..32])
    cvt_out_data_masked_47_40 <= mux(cvt_out_pad_mask_bp[5], cfg_pad_value[7..0], cvt_out_data_mix[47..40])
    cvt_out_data_masked_55_48 <= mux(cvt_out_pad_mask_bp[6], cfg_pad_value[7..0], cvt_out_data_mix[55..48])
    cvt_out_data_masked_63_56 <= mux(cvt_out_pad_mask_bp[7], cfg_pad_value[7..0], cvt_out_data_mix[63..56])
    cvt_out_data_masked <= cat(
      cvt_out_data_masked_63_56, cvt_out_data_masked_55_48, cvt_out_data_masked_47_40,
      cvt_out_data_masked_39_32, cvt_out_data_masked_31_24, cvt_out_data_masked_23_16,
      cvt_out_data_masked_15_8, cvt_out_data_masked_7_0
    )
    mon_cell_op1_ready <= cat(
      u_cell_7_chn_alu_in_rsc_lz, u_cell_6_chn_alu_in_rsc_lz, u_cell_5_chn_alu_in_rsc_lz,
      u_cell_4_chn_alu_in_rsc_lz, u_cell_3_chn_alu_in_rsc_lz, u_cell_2_chn_alu_in_rsc_lz,
      u_cell_1_chn_alu_in_rsc_lz, u_cell_0_chn_alu_in_rsc_lz
    )
    mon_cell_op0_ready <= cat(
      u_cell_7_chn_data_in_rsc_lz, u_cell_6_chn_data_in_rsc_lz, u_cell_5_chn_data_in_rsc_lz,
      u_cell_4_chn_data_in_rsc_lz, u_cell_3_chn_data_in_rsc_lz, u_cell_2_chn_data_in_rsc_lz,
      u_cell_1_chn_data_in_rsc_lz, u_cell_0_chn_data_in_rsc_lz
    )
  end
end
