# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_img.v:2 (fixed configuration)
class NvNvdlaCdmaImg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_CDMA_img"
  end

  input :img_dat2mcif_rd_req_ready
  input :mcif2img_dat_rd_rsp_pd, width: 65
  input :mcif2img_dat_rd_rsp_valid
  output :img_dat2mcif_rd_req_pd, width: 47
  output :img_dat2mcif_rd_req_valid
  output :mcif2img_dat_rd_rsp_ready
  input :nvdla_core_clk
  input :nvdla_core_ng_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_conv_mode
  input :reg2dp_data_bank, width: 5
  input :reg2dp_data_reuse
  input :reg2dp_datain_addr_high_0, width: 32
  input :reg2dp_datain_addr_high_1, width: 32
  input :reg2dp_datain_addr_low_0, width: 32
  input :reg2dp_datain_addr_low_1, width: 32
  input :reg2dp_datain_channel, width: 13
  input :reg2dp_datain_format
  input :reg2dp_datain_height, width: 13
  input :reg2dp_datain_ram_type
  input :reg2dp_datain_width, width: 13
  input :reg2dp_dma_en
  input :reg2dp_entries, width: 14
  input :reg2dp_in_precision, width: 2
  input :reg2dp_line_stride, width: 32
  input :reg2dp_mean_ax, width: 16
  input :reg2dp_mean_bv, width: 16
  input :reg2dp_mean_format
  input :reg2dp_mean_gu, width: 16
  input :reg2dp_mean_ry, width: 16
  input :reg2dp_op_en
  input :reg2dp_pad_left, width: 5
  input :reg2dp_pad_right, width: 6
  input :reg2dp_pixel_format, width: 6
  input :reg2dp_pixel_mapping
  input :reg2dp_pixel_sign_override
  input :reg2dp_pixel_x_offset, width: 5
  input :reg2dp_pixel_y_offset, width: 3
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_rsv_height, width: 3
  input :reg2dp_rsv_per_line, width: 10
  input :reg2dp_rsv_per_uv_line, width: 10
  input :reg2dp_rsv_y_index, width: 5
  input :reg2dp_skip_data_rls
  input :reg2dp_uv_line_stride, width: 32
  input :sc2cdma_dat_pending_req
  input :status2dma_free_entries, width: 15
  input :status2dma_fsm_switch
  input :status2dma_valid_slices, width: 14
  input :status2dma_wr_idx, width: 15
  output :dp2reg_img_rd_latency, width: 32
  output :dp2reg_img_rd_stall, width: 32
  output :img2cvt_dat_wr_addr, width: 17
  output :img2cvt_dat_wr_data, width: 64
  output :img2cvt_mn_wr_data, width: 128
  output :img2cvt_dat_wr_pad_mask, width: 8
  output :img2cvt_dat_wr_en
  output :img2cvt_dat_wr_info_pd, width: 12
  output :img2sbuf_p0_wr_en
  output :img2sbuf_p0_wr_addr, width: 8
  output :img2sbuf_p0_wr_data, width: 64
  output :img2sbuf_p0_rd_en
  output :img2sbuf_p0_rd_addr, width: 8
  input :img2sbuf_p0_rd_data, width: 64
  output :img2status_dat_entries, width: 15
  output :img2status_dat_slices, width: 14
  output :img2status_dat_updt
  output :img2status_state, width: 2
  output :slcg_img_gate_dc
  output :slcg_img_gate_wg

  wire :is_running
  wire :layer_st
  wire :pack_is_done
  wire :pixel_bank, width: 6
  wire :pixel_data_expand
  wire :pixel_data_shrink
  wire :pixel_early_end
  wire :pixel_order, width: 11
  wire :pixel_packed_10b
  wire :pixel_planar
  wire :pixel_planar0_bundle_limit, width: 4
  wire :pixel_planar0_bundle_limit_1st, width: 4
  wire :pixel_planar0_byte_sft, width: 3
  wire :pixel_planar1_byte_sft, width: 3
  wire :pixel_planar0_lp_burst, width: 4
  wire :pixel_planar0_lp_vld
  wire :pixel_planar0_rp_burst, width: 4
  wire :pixel_planar0_rp_vld
  wire :pixel_planar0_sft, width: 3
  wire :pixel_planar0_width_burst, width: 14
  wire :pixel_planar1_bundle_limit, width: 5
  wire :pixel_planar1_bundle_limit_1st, width: 5
  wire :pixel_planar1_lp_burst, width: 3
  wire :pixel_planar1_lp_vld
  wire :pixel_planar1_rp_burst, width: 3
  wire :pixel_planar1_rp_vld
  wire :pixel_planar1_sft, width: 3
  wire :pixel_planar1_width_burst, width: 14
  wire :pixel_precision, width: 2
  wire :pixel_uint
  wire :sg2pack_data_entries, width: 15
  wire :sg2pack_entry_end, width: 15
  wire :sg2pack_entry_mid, width: 15
  wire :sg2pack_entry_st, width: 15
  wire :sg2pack_height_total, width: 13
  wire :sg2pack_img_pd, width: 11
  wire :sg2pack_img_prdy
  wire :sg2pack_img_pvld
  wire :sg2pack_mn_enable
  wire :sg2pack_sub_h_end, width: 4
  wire :sg2pack_sub_h_mid, width: 4
  wire :sg2pack_sub_h_st, width: 4
  wire :sg_is_done
  wire :u_ctrl_img2status_state, width: 2
  wire :u_sg_dp2reg_img_rd_latency, width: 32
  wire :u_sg_dp2reg_img_rd_stall, width: 32
  wire :u_sg_sg2pack_height_total, width: 13
  wire :u_sg_sg2pack_img_pd, width: 11
  wire :u_sg_sg2pack_sub_h_end, width: 4
  wire :u_sg_sg2pack_sub_h_mid, width: 4
  wire :u_sg_sg2pack_sub_h_st, width: 4
  wire :u_pack_img2cvt_dat_wr_info_pd, width: 12

  instance :u_ctrl, NvNvdlaCdmaImgCtrl
  port :nvdla_core_clk => [:u_ctrl, :nvdla_core_clk]
  port :nvdla_core_ng_clk => [:u_ctrl, :nvdla_core_ng_clk]
  port :nvdla_core_rstn => [:u_ctrl, :nvdla_core_rstn]
  port :pack_is_done => [:u_ctrl, :pack_is_done]
  port :reg2dp_conv_mode => [:u_ctrl, :reg2dp_conv_mode]
  port :reg2dp_data_bank => [:u_ctrl, :reg2dp_data_bank]
  port :reg2dp_data_reuse => [:u_ctrl, :reg2dp_data_reuse]
  port :reg2dp_datain_format => [:u_ctrl, :reg2dp_datain_format]
  port :reg2dp_datain_width => [:u_ctrl, :reg2dp_datain_width]
  port :reg2dp_in_precision => [:u_ctrl, :reg2dp_in_precision]
  port :reg2dp_op_en => [:u_ctrl, :reg2dp_op_en]
  port :reg2dp_pad_left => [:u_ctrl, :reg2dp_pad_left]
  port :reg2dp_pad_right => [:u_ctrl, :reg2dp_pad_right]
  port :reg2dp_pixel_format => [:u_ctrl, :reg2dp_pixel_format]
  port :reg2dp_pixel_mapping => [:u_ctrl, :reg2dp_pixel_mapping]
  port :reg2dp_pixel_sign_override => [:u_ctrl, :reg2dp_pixel_sign_override]
  port :reg2dp_pixel_x_offset => [:u_ctrl, :reg2dp_pixel_x_offset]
  port :reg2dp_proc_precision => [:u_ctrl, :reg2dp_proc_precision]
  port :reg2dp_skip_data_rls => [:u_ctrl, :reg2dp_skip_data_rls]
  port :sc2cdma_dat_pending_req => [:u_ctrl, :sc2cdma_dat_pending_req]
  port :sg_is_done => [:u_ctrl, :sg_is_done]
  port :status2dma_fsm_switch => [:u_ctrl, :status2dma_fsm_switch]
  port [:u_ctrl, :img2status_state] => :u_ctrl_img2status_state
  port [:u_ctrl, :is_running] => :is_running
  port [:u_ctrl, :layer_st] => :layer_st
  port [:u_ctrl, :pixel_bank] => :pixel_bank
  port [:u_ctrl, :pixel_data_expand] => :pixel_data_expand
  port [:u_ctrl, :pixel_data_shrink] => :pixel_data_shrink
  port [:u_ctrl, :pixel_early_end] => :pixel_early_end
  port [:u_ctrl, :pixel_order] => :pixel_order
  port [:u_ctrl, :pixel_packed_10b] => :pixel_packed_10b
  port [:u_ctrl, :pixel_planar] => :pixel_planar
  port [:u_ctrl, :pixel_planar0_bundle_limit] => :pixel_planar0_bundle_limit
  port [:u_ctrl, :pixel_planar0_bundle_limit_1st] => :pixel_planar0_bundle_limit_1st
  port [:u_ctrl, :pixel_planar0_byte_sft] => :pixel_planar0_byte_sft
  port [:u_ctrl, :pixel_planar0_lp_burst] => :pixel_planar0_lp_burst
  port [:u_ctrl, :pixel_planar0_lp_vld] => :pixel_planar0_lp_vld
  port [:u_ctrl, :pixel_planar0_rp_burst] => :pixel_planar0_rp_burst
  port [:u_ctrl, :pixel_planar0_rp_vld] => :pixel_planar0_rp_vld
  port [:u_ctrl, :pixel_planar0_sft] => :pixel_planar0_sft
  port [:u_ctrl, :pixel_planar0_width_burst] => :pixel_planar0_width_burst
  port [:u_ctrl, :pixel_planar1_bundle_limit] => :pixel_planar1_bundle_limit
  port [:u_ctrl, :pixel_planar1_bundle_limit_1st] => :pixel_planar1_bundle_limit_1st
  port [:u_ctrl, :pixel_planar1_byte_sft] => :pixel_planar1_byte_sft
  port [:u_ctrl, :pixel_planar1_lp_burst] => :pixel_planar1_lp_burst
  port [:u_ctrl, :pixel_planar1_lp_vld] => :pixel_planar1_lp_vld
  port [:u_ctrl, :pixel_planar1_rp_burst] => :pixel_planar1_rp_burst
  port [:u_ctrl, :pixel_planar1_rp_vld] => :pixel_planar1_rp_vld
  port [:u_ctrl, :pixel_planar1_sft] => :pixel_planar1_sft
  port [:u_ctrl, :pixel_planar1_width_burst] => :pixel_planar1_width_burst
  port [:u_ctrl, :pixel_precision] => :pixel_precision
  port [:u_ctrl, :pixel_uint] => :pixel_uint
  port [:u_ctrl, :slcg_img_gate_dc] => :slcg_img_gate_dc
  port [:u_ctrl, :slcg_img_gate_wg] => :slcg_img_gate_wg

  instance :u_sg, NvNvdlaCdmaImgSg
  port :nvdla_core_clk => [:u_sg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_sg, :nvdla_core_rstn]
  port :img2status_dat_entries => [:u_sg, :img2status_dat_entries]
  port :img2status_dat_updt => [:u_sg, :img2status_dat_updt]
  port :img_dat2mcif_rd_req_ready => [:u_sg, :img_dat2mcif_rd_req_ready]
  port :is_running => [:u_sg, :is_running]
  port :layer_st => [:u_sg, :layer_st]
  port :mcif2img_dat_rd_rsp_pd => [:u_sg, :mcif2img_dat_rd_rsp_pd]
  port :mcif2img_dat_rd_rsp_valid => [:u_sg, :mcif2img_dat_rd_rsp_valid]
  port :pixel_order => [:u_sg, :pixel_order]
  port :pixel_planar => [:u_sg, :pixel_planar]
  port :pixel_planar0_bundle_limit => [:u_sg, :pixel_planar0_bundle_limit]
  port :pixel_planar0_bundle_limit_1st => [:u_sg, :pixel_planar0_bundle_limit_1st]
  port :pixel_planar0_byte_sft => [:u_sg, :pixel_planar0_byte_sft]
  port :pixel_planar0_lp_burst => [:u_sg, :pixel_planar0_lp_burst]
  port :pixel_planar0_lp_vld => [:u_sg, :pixel_planar0_lp_vld]
  port :pixel_planar0_rp_burst => [:u_sg, :pixel_planar0_rp_burst]
  port :pixel_planar0_rp_vld => [:u_sg, :pixel_planar0_rp_vld]
  port :pixel_planar0_width_burst => [:u_sg, :pixel_planar0_width_burst]
  port :pixel_planar1_bundle_limit => [:u_sg, :pixel_planar1_bundle_limit]
  port :pixel_planar1_bundle_limit_1st => [:u_sg, :pixel_planar1_bundle_limit_1st]
  port :pixel_planar1_byte_sft => [:u_sg, :pixel_planar1_byte_sft]
  port :pixel_planar1_lp_burst => [:u_sg, :pixel_planar1_lp_burst]
  port :pixel_planar1_lp_vld => [:u_sg, :pixel_planar1_lp_vld]
  port :pixel_planar1_rp_burst => [:u_sg, :pixel_planar1_rp_burst]
  port :pixel_planar1_rp_vld => [:u_sg, :pixel_planar1_rp_vld]
  port :pixel_planar1_width_burst => [:u_sg, :pixel_planar1_width_burst]
  port :pwrbus_ram_pd => [:u_sg, :pwrbus_ram_pd]
  port :reg2dp_datain_addr_high_0 => [:u_sg, :reg2dp_datain_addr_high_0]
  port :reg2dp_datain_addr_high_1 => [:u_sg, :reg2dp_datain_addr_high_1]
  port :reg2dp_datain_addr_low_0 => [:u_sg, :reg2dp_datain_addr_low_0]
  port :reg2dp_datain_addr_low_1 => [:u_sg, :reg2dp_datain_addr_low_1]
  port :reg2dp_datain_height => [:u_sg, :reg2dp_datain_height]
  port :reg2dp_datain_ram_type => [:u_sg, :reg2dp_datain_ram_type]
  port :reg2dp_dma_en => [:u_sg, :reg2dp_dma_en]
  port :reg2dp_entries => [:u_sg, :reg2dp_entries]
  port :reg2dp_line_stride => [:u_sg, :reg2dp_line_stride]
  port :reg2dp_mean_format => [:u_sg, :reg2dp_mean_format]
  port :reg2dp_op_en => [:u_sg, :reg2dp_op_en]
  port :reg2dp_pixel_y_offset => [:u_sg, :reg2dp_pixel_y_offset]
  port :reg2dp_uv_line_stride => [:u_sg, :reg2dp_uv_line_stride]
  port :sg2pack_img_prdy => [:u_sg, :sg2pack_img_prdy]
  port :status2dma_free_entries => [:u_sg, :status2dma_free_entries]
  port :status2dma_fsm_switch => [:u_sg, :status2dma_fsm_switch]
  port [:u_sg, :dp2reg_img_rd_latency] => :u_sg_dp2reg_img_rd_latency
  port [:u_sg, :dp2reg_img_rd_stall] => :u_sg_dp2reg_img_rd_stall
  port [:u_sg, :img2sbuf_p0_wr_addr] => :img2sbuf_p0_wr_addr
  port [:u_sg, :img2sbuf_p0_wr_data] => :img2sbuf_p0_wr_data
  port [:u_sg, :img2sbuf_p0_wr_en] => :img2sbuf_p0_wr_en
  port [:u_sg, :img_dat2mcif_rd_req_pd] => :img_dat2mcif_rd_req_pd
  port [:u_sg, :img_dat2mcif_rd_req_valid] => :img_dat2mcif_rd_req_valid
  port [:u_sg, :mcif2img_dat_rd_rsp_ready] => :mcif2img_dat_rd_rsp_ready
  port [:u_sg, :sg2pack_data_entries] => :sg2pack_data_entries
  port [:u_sg, :sg2pack_entry_end] => :sg2pack_entry_end
  port [:u_sg, :sg2pack_entry_mid] => :sg2pack_entry_mid
  port [:u_sg, :sg2pack_entry_st] => :sg2pack_entry_st
  port [:u_sg, :sg2pack_height_total] => :u_sg_sg2pack_height_total
  port [:u_sg, :sg2pack_img_pd] => :u_sg_sg2pack_img_pd
  port [:u_sg, :sg2pack_img_pvld] => :sg2pack_img_pvld
  port [:u_sg, :sg2pack_mn_enable] => :sg2pack_mn_enable
  port [:u_sg, :sg2pack_sub_h_end] => :u_sg_sg2pack_sub_h_end
  port [:u_sg, :sg2pack_sub_h_mid] => :u_sg_sg2pack_sub_h_mid
  port [:u_sg, :sg2pack_sub_h_st] => :u_sg_sg2pack_sub_h_st
  port [:u_sg, :sg_is_done] => :sg_is_done

  instance :u_pack, NvNvdlaCdmaImgPack
  port :nvdla_core_clk => [:u_pack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_pack, :nvdla_core_rstn]
  port :img2sbuf_p0_rd_data => [:u_pack, :img2sbuf_p0_rd_data]
  port [:u_pack, :img2sbuf_p0_rd_addr] => :img2sbuf_p0_rd_addr
  port [:u_pack, :img2sbuf_p0_rd_en] => :img2sbuf_p0_rd_en
  port :is_running => [:u_pack, :is_running]
  port :layer_st => [:u_pack, :layer_st]
  port :pixel_bank => [:u_pack, :pixel_bank]
  port :pixel_data_expand => [:u_pack, :pixel_data_expand]
  port :pixel_data_shrink => [:u_pack, :pixel_data_shrink]
  port :pixel_early_end => [:u_pack, :pixel_early_end]
  port :pixel_packed_10b => [:u_pack, :pixel_packed_10b]
  port :pixel_planar => [:u_pack, :pixel_planar]
  port :pixel_planar0_sft => [:u_pack, :pixel_planar0_sft]
  port :pixel_planar1_sft => [:u_pack, :pixel_planar1_sft]
  port :pixel_precision => [:u_pack, :pixel_precision]
  port :pixel_uint => [:u_pack, :pixel_uint]
  port :reg2dp_datain_channel => [:u_pack, :reg2dp_datain_channel]
  port :reg2dp_datain_width => [:u_pack, :reg2dp_datain_width]
  port :reg2dp_mean_ax => [:u_pack, :reg2dp_mean_ax]
  port :reg2dp_mean_bv => [:u_pack, :reg2dp_mean_bv]
  port :reg2dp_mean_gu => [:u_pack, :reg2dp_mean_gu]
  port :reg2dp_mean_ry => [:u_pack, :reg2dp_mean_ry]
  port :reg2dp_pad_left => [:u_pack, :reg2dp_pad_left]
  port :reg2dp_pad_right => [:u_pack, :reg2dp_pad_right]
  port :sg2pack_data_entries => [:u_pack, :sg2pack_data_entries]
  port :sg2pack_entry_end => [:u_pack, :sg2pack_entry_end]
  port :sg2pack_entry_mid => [:u_pack, :sg2pack_entry_mid]
  port :sg2pack_entry_st => [:u_pack, :sg2pack_entry_st]
  port :sg2pack_height_total => [:u_pack, :sg2pack_height_total]
  port :sg2pack_img_pd => [:u_pack, :sg2pack_img_pd]
  port :sg2pack_img_pvld => [:u_pack, :sg2pack_img_pvld]
  port :sg2pack_mn_enable => [:u_pack, :sg2pack_mn_enable]
  port :sg2pack_sub_h_end => [:u_pack, :sg2pack_sub_h_end]
  port :sg2pack_sub_h_mid => [:u_pack, :sg2pack_sub_h_mid]
  port :sg2pack_sub_h_st => [:u_pack, :sg2pack_sub_h_st]
  port :status2dma_wr_idx => [:u_pack, :status2dma_wr_idx]
  port [:u_pack, :img2cvt_dat_wr_addr] => :img2cvt_dat_wr_addr
  port [:u_pack, :img2cvt_dat_wr_data] => :img2cvt_dat_wr_data
  port [:u_pack, :img2cvt_mn_wr_data] => :img2cvt_mn_wr_data
  port [:u_pack, :img2cvt_dat_wr_pad_mask] => :img2cvt_dat_wr_pad_mask
  port [:u_pack, :img2cvt_dat_wr_en] => :img2cvt_dat_wr_en
  port [:u_pack, :img2cvt_dat_wr_info_pd] => :u_pack_img2cvt_dat_wr_info_pd
  port [:u_pack, :img2status_dat_entries] => :img2status_dat_entries
  port [:u_pack, :img2status_dat_slices] => :img2status_dat_slices
  port [:u_pack, :img2status_dat_updt] => :img2status_dat_updt
  port [:u_pack, :pack_is_done] => :pack_is_done
  port [:u_pack, :sg2pack_img_prdy] => :sg2pack_img_prdy

  behavior do
    img2status_state <= u_ctrl_img2status_state
    dp2reg_img_rd_latency <= u_sg_dp2reg_img_rd_latency
    dp2reg_img_rd_stall <= u_sg_dp2reg_img_rd_stall
    sg2pack_height_total <= u_sg_sg2pack_height_total
    sg2pack_img_pd <= u_sg_sg2pack_img_pd
    sg2pack_sub_h_end <= u_sg_sg2pack_sub_h_end
    sg2pack_sub_h_mid <= u_sg_sg2pack_sub_h_mid
    sg2pack_sub_h_st <= u_sg_sg2pack_sub_h_st
    img2cvt_dat_wr_info_pd <= u_pack_img2cvt_dat_wr_info_pd
  end
end
