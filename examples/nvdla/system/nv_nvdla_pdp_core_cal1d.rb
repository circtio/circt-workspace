# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_CORE_cal1d.v:2 (fixed configuration)
class NvNvdlaPdpCoreCal1d < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_CORE_cal1d"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :datin_src_cfg
  input :dp2reg_done
  input :padding_h_cfg, width: 3
  input :pdp_rdma2dp_pd, width: 22
  input :pdp_rdma2dp_valid
  input :pooling1d_prdy
  input :pooling_channel_cfg, width: 13
  input :pooling_fwidth_cfg, width: 10
  input :pooling_lwidth_cfg, width: 10
  input :pooling_mwidth_cfg, width: 10
  input :pooling_out_fwidth_cfg, width: 10
  input :pooling_out_lwidth_cfg, width: 10
  input :pooling_out_mwidth_cfg, width: 10
  input :pooling_size_h_cfg, width: 3
  input :pooling_splitw_num_cfg, width: 8
  input :pooling_stride_h_cfg, width: 4
  input :pooling_type_cfg, width: 2
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_cube_in_height, width: 13
  input :reg2dp_cube_in_width, width: 13
  input :reg2dp_cube_out_width, width: 13
  input :reg2dp_kernel_stride_width, width: 4
  input :reg2dp_kernel_width, width: 3
  input :reg2dp_op_en
  input :reg2dp_pad_left, width: 3
  input :reg2dp_pad_right, width: 3
  input :reg2dp_pad_right_cfg, width: 3
  input :reg2dp_pad_value_1x_cfg, width: 19
  input :reg2dp_pad_value_2x_cfg, width: 19
  input :reg2dp_pad_value_3x_cfg, width: 19
  input :reg2dp_pad_value_4x_cfg, width: 19
  input :reg2dp_pad_value_5x_cfg, width: 19
  input :reg2dp_pad_value_6x_cfg, width: 19
  input :reg2dp_pad_value_7x_cfg, width: 19
  input :sdp2pdp_pd, width: 22
  input :sdp2pdp_valid
  output :pdp_op_start
  output :pdp_rdma2dp_ready
  output :pooling1d_pd, width: 14
  output :pooling1d_pvld
  output :sdp2pdp_ready

  wire :average_pooling_en
  wire :big_stride
  wire :bsync
  wire :bubble_en_end
  wire :bubble_num_dec, width: 3
  wire :cube_out_channel, width: 13
  wire :cube_width_in, width: 4
  wire :cur_datin_disable_sync
  wire :datain_ext, width: 11
  wire :datin_buf, width: 22
  wire :first_out_num_dec2, width: 3
  wire :first_splitw
  wire :first_splitw_en
  wire :init_cnt
  wire :init_unit1d_set, width: 8
  wire :k_add_ks, width: 11
  wire :kernel_padl, width: 5
  wire :ks_width, width: 5
  wire :last_c
  wire :last_c_sync
  wire :last_line_in
  wire :last_out_done
  wire :last_out_en_sync
  wire :last_pooling_flag
  wire :last_splitw
  wire :last_splitw_en
  wire :line_last_stripe_done
  wire :line_ldata_valid
  wire :line_regs_1, width: 3
  wire :line_regs_2, width: 3
  wire :line_regs_3, width: 3
  wire :line_regs_4, width: 3
  wire :load_din
  wire :loading_en
  wire :mon_first_out_num_dec2, width: 3
  wire :mon_overlap
  wire :mon_overlap_ff, width: 2
  wire :mon_pad_table_index
  wire :mon_rest_width
  wire :mon_strip_xcnt_offset, width: 6
  wire :non_split_small_active
  wire :non_split_w_pl, width: 4
  wire :non_split_w_pl_pr, width: 5
  wire :non_splitw
  wire :off_flying_en
  wire :on_flying_en
  wire :overlap, width: 4
  wire :overlap_ff, width: 3
  wire :pad_l, width: 3
  wire :pad_r, width: 3
  wire :pad_table_index, width: 3
  wire :padding_here
  wire :padding_here_int8
  wire :padding_stride1_num, width: 3
  wire :padding_stride2_num, width: 3
  wire :padding_stride3_num, width: 3
  wire :padding_stride4_num, width: 3
  wire :partial_w_last, width: 11
  wire :pdp_cube_end
  wire :pdp_cube_sync
  wire :pdp_datin_pd, width: 26
  wire :pdp_datin_pd_f0, width: 26
  wire :pdp_datin_pd_f_0, width: 22
  wire :pdp_datin_pd_f_mux0, width: 22
  wire :pdp_datin_prdy
  wire :pdp_datin_prdy_0
  wire :pdp_datin_prdy_1
  wire :pdp_datin_prdy_f
  wire :pdp_datin_prdy_mux0
  wire :pdp_datin_pvld
  wire :pdp_datin_pvld_f
  wire :pdp_datin_pvld_mux0
  wire :pdp_din_0, width: 11
  wire :pdp_din_lc
  wire :pdp_din_lc_sync
  wire :pdp_full_pvld
  wire :pdp_info_in_pd, width: 12
  wire :pdp_info_in_prdy
  wire :pdp_info_in_pvld
  wire :pdp_info_out_pd, width: 12
  wire :pdp_info_out_prdy
  wire :pdp_info_out_pvld
  wire :pooling1d_data_pad_rdy
  wire :pooling1d_out_v
  wire :pooling1d_out_v_disable
  wire :pooling1d_out_v_lastout
  wire :pooling1d_out_v_norm
  wire :pooling_1d_rdy
  wire :pooling_din_last, width: 8
  wire :pooling_din_last_sync, width: 8
  wire :pooling_size, width: 4
  wire :pooling_size_h, width: 4
  wire :pooling_stride_h, width: 5
  wire :posc_last
  wire :pout_width_cur, width: 13
  wire :rest_width, width: 13
  wire :rest_width_use, width: 14
  wire :split_small_active
  wire :split_w_olap, width: 6
  wire :split_w_olap_pr, width: 7
  wire :splitw_enable
  wire :splitw_end
  wire :splitw_end_sync
  wire :splitw_start
  wire :stride, width: 5
  wire :stride_1x, width: 5
  wire :stride_2x, width: 6
  wire :stride_3x, width: 7
  wire :stride_4x, width: 7
  wire :stride_5x, width: 8
  wire :stride_6x, width: 8
  wire :stride_7x, width: 8
  wire :stride_end
  wire :strip_recieve_done
  wire :strip_width_end
  wire :strip_xcnt_offset, width: 3
  wire :surface_num, width: 10
  wire :surface_cnt_rd, width: 10
  wire :sync_switch_in_vld_d0
  wire :sync_switch_in_vld_d1
  wire :sync_switch_out_pd, width: 12
  wire :sync_switch_out_rdy
  wire :sync_switch_out_vld
  wire :unit1d_actv_data_8bit_0, width: 11
  wire :unit1d_actv_data_8bit_0_ff, width: 11
  wire :mon_unit1d_actv_data_8bit_0, width: 2
  wire :mon_unit1d_actv_data_8bit_0_ff, width: 2
  wire :unit1d_actv_out, width: 15
  wire :unit1d_actv_out_prdy
  wire :unit1d_actv_out_pvld
  wire :unit1d_clr, width: 8
  wire :unit1d_out_0, width: 15
  wire :unit1d_out_1, width: 15
  wire :unit1d_out_2, width: 15
  wire :unit1d_out_3, width: 15
  wire :unit1d_out_4, width: 15
  wire :unit1d_out_5, width: 15
  wire :unit1d_out_6, width: 15
  wire :unit1d_out_7, width: 15
  wire :unit1d_out_prdy, width: 8
  wire :unit1d_out_prdy_use
  wire :unit1d_out_pvld, width: 8
  wire :unit1d_out_pvld_use
  wire :unit1d_prdy, width: 8
  wire :unit1d_pvld, width: 8
  wire :unit1d_set, width: 8
  wire :unit1d_set_trig, width: 8
  wire :wr_line_dat_done
  wire :wr_subcube_dat_done
  wire :wr_surface_dat_done
  wire :wr_total_cube_done
  wire :bubble_cnt, width: 3
  wire :bubble_num, width: 3
  wire :channel_cnt, width: 5
  wire :cur_datin_disable
  wire :first_out_num, width: 5
  wire :flush_num, width: 3
  wire :flush_num_cal, width: 3
  wire :last_out_cnt, width: 3
  wire :last_out_en
  wire :mon_first_out_num, width: 7
  wire :need_bubble
  wire :pad_r_remain, width: 8
  wire :pad_table_out, width: 19
  wire :padding_left, width: 3
  wire :padding_stride_num, width: 3
  wire :pdp_op_pending
  wire :pdpw_active_en
  wire :pooling1d_data_pad, width: 14
  wire :pooling1d_data_pad_vld
  wire :pooling_din_1st_0
  wire :pooling_din_1st_1
  wire :pooling_din_1st_2
  wire :pooling_din_1st_3
  wire :pooling_din_1st_4
  wire :pooling_din_1st_5
  wire :pooling_din_1st_6
  wire :pooling_din_1st_7
  wire :pooling_out_cnt, width: 3
  wire :pooling_pwidth, width: 13
  wire :regs_num, width: 3
  wire :samllW_flush_num, width: 3
  wire :splitw_cnt, width: 8
  wire :strip_cnt_total, width: 13
  wire :strip_xcnt_psize, width: 3
  wire :strip_xcnt_stride, width: 4
  wire :strip_xcnt_stride_f, width: 4
  wire :subcube_end_flag
  wire :unit1d_actv_out_f, width: 15
  wire :unit1d_cnt_pooling, width: 3
  wire :unit1d_cnt_stride, width: 3
  wire :unit1d_en, width: 8
  wire :unit1d_en_lane_0
  wire :unit1d_en_lane_1
  wire :unit1d_en_lane_2
  wire :unit1d_en_lane_3
  wire :unit1d_en_lane_4
  wire :unit1d_en_lane_5
  wire :unit1d_en_lane_6
  wire :unit1d_en_lane_7
  wire :wr_line_dat_cnt, width: 13
  wire :wr_splitc_cnt, width: 8
  wire :wr_surface_dat_cnt, width: 13
  wire :pdp_datin_prdy_f0
  wire :skid_flop_pdp_datin_prdy_f0
  wire :skid_flop_pdp_datin_pvld_f
  wire :skid_flop_pdp_datin_pd_f0, width: 26
  wire :pipe_skid_pdp_datin_pvld_f
  wire :pipe_skid_pdp_datin_pd_f0, width: 26
  wire :skid_pdp_datin_pvld_f
  wire :skid_pdp_datin_pd_f0, width: 26
  wire :skid_pdp_datin_prdy_f0
  wire :pipe_skid_pdp_datin_prdy_f0
  wire :pdp_datin_pvld0
  wire :pdp_datin_pd0, width: 26
  wire :u_NV_NVDLA_PDP_cal1d_info_fifo_pdp_info_out_pd, width: 12
  wire :unit1d_0_last_out_en
  wire :unit1d_0_pdma2pdp_pd, width: 20
  wire :unit1d_0_pdma2pdp_pvld
  wire :unit1d_0_pooling_din_last
  wire :unit1d_0_pooling_out_prdy
  wire :unit1d_0_pooling_unit_en
  wire :unit1d_0_pdma2pdp_prdy
  wire :unit1d_0_pooling_out_pvld
  wire :unit1d_1_last_out_en
  wire :unit1d_1_pdma2pdp_pd, width: 20
  wire :unit1d_1_pdma2pdp_pvld
  wire :unit1d_1_pooling_din_last
  wire :unit1d_1_pooling_out_prdy
  wire :unit1d_1_pooling_unit_en
  wire :unit1d_1_pdma2pdp_prdy
  wire :unit1d_1_pooling_out_pvld
  wire :unit1d_2_last_out_en
  wire :unit1d_2_pdma2pdp_pd, width: 20
  wire :unit1d_2_pdma2pdp_pvld
  wire :unit1d_2_pooling_din_last
  wire :unit1d_2_pooling_out_prdy
  wire :unit1d_2_pooling_unit_en
  wire :unit1d_2_pdma2pdp_prdy
  wire :unit1d_2_pooling_out_pvld
  wire :unit1d_3_last_out_en
  wire :unit1d_3_pdma2pdp_pd, width: 20
  wire :unit1d_3_pdma2pdp_pvld
  wire :unit1d_3_pooling_din_last
  wire :unit1d_3_pooling_out_prdy
  wire :unit1d_3_pooling_unit_en
  wire :unit1d_3_pdma2pdp_prdy
  wire :unit1d_3_pooling_out_pvld
  wire :unit1d_4_last_out_en
  wire :unit1d_4_pdma2pdp_pd, width: 20
  wire :unit1d_4_pdma2pdp_pvld
  wire :unit1d_4_pooling_din_last
  wire :unit1d_4_pooling_out_prdy
  wire :unit1d_4_pooling_unit_en
  wire :unit1d_4_pdma2pdp_prdy
  wire :unit1d_4_pooling_out_pvld
  wire :unit1d_5_last_out_en
  wire :unit1d_5_pdma2pdp_pd, width: 20
  wire :unit1d_5_pdma2pdp_pvld
  wire :unit1d_5_pooling_din_last
  wire :unit1d_5_pooling_out_prdy
  wire :unit1d_5_pooling_unit_en
  wire :unit1d_5_pdma2pdp_prdy
  wire :unit1d_5_pooling_out_pvld
  wire :unit1d_6_last_out_en
  wire :unit1d_6_pdma2pdp_pd, width: 20
  wire :unit1d_6_pdma2pdp_pvld
  wire :unit1d_6_pooling_din_last
  wire :unit1d_6_pooling_out_prdy
  wire :unit1d_6_pooling_unit_en
  wire :unit1d_6_pdma2pdp_prdy
  wire :unit1d_6_pooling_out_pvld
  wire :unit1d_7_last_out_en
  wire :unit1d_7_pdma2pdp_pd, width: 20
  wire :unit1d_7_pdma2pdp_pvld
  wire :unit1d_7_pooling_din_last
  wire :unit1d_7_pooling_out_prdy
  wire :unit1d_7_pooling_unit_en
  wire :unit1d_7_pdma2pdp_prdy
  wire :unit1d_7_pooling_out_pvld
  wire :init_unit1d_set_0_0
  wire :init_unit1d_set_1_1
  wire :init_unit1d_set_2_2
  wire :init_unit1d_set_3_3
  wire :init_unit1d_set_4_4
  wire :init_unit1d_set_5_5
  wire :init_unit1d_set_6_6
  wire :init_unit1d_set_7_7
  wire :unit1d_set_trig_0_0
  wire :unit1d_set_trig_1_1
  wire :unit1d_set_trig_2_2
  wire :unit1d_set_trig_3_3
  wire :unit1d_set_trig_4_4
  wire :unit1d_set_trig_5_5
  wire :unit1d_set_trig_6_6
  wire :unit1d_set_trig_7_7
  wire :unit1d_set_0_0
  wire :unit1d_set_1_1
  wire :unit1d_set_2_2
  wire :unit1d_set_3_3
  wire :unit1d_set_4_4
  wire :unit1d_set_5_5
  wire :unit1d_set_6_6
  wire :unit1d_set_7_7
  wire :unit1d_clr_0_0
  wire :unit1d_clr_1_1
  wire :unit1d_clr_2_2
  wire :unit1d_clr_3_3
  wire :unit1d_clr_4_4
  wire :unit1d_clr_5_5
  wire :unit1d_clr_6_6
  wire :unit1d_clr_7_7
  wire :unit1d_pvld_0_0
  wire :unit1d_pvld_1_1
  wire :unit1d_pvld_2_2
  wire :unit1d_pvld_3_3
  wire :unit1d_pvld_4_4
  wire :unit1d_pvld_5_5
  wire :unit1d_pvld_6_6
  wire :unit1d_pvld_7_7
  wire :pooling_din_last_0_0
  wire :pooling_din_last_1_1
  wire :pooling_din_last_2_2
  wire :pooling_din_last_3_3
  wire :pooling_din_last_4_4
  wire :pooling_din_last_5_5
  wire :pooling_din_last_6_6
  wire :pooling_din_last_7_7
  wire :unit1d_out_prdy_0_0
  wire :unit1d_out_prdy_1_1
  wire :unit1d_out_prdy_2_2
  wire :unit1d_out_prdy_3_3
  wire :unit1d_out_prdy_4_4
  wire :unit1d_out_prdy_5_5
  wire :unit1d_out_prdy_6_6
  wire :unit1d_out_prdy_7_7

  instance :u_NV_NVDLA_PDP_cal1d_info_fifo, NvNvdlaPdpCal1dInfoFifo
  port :nvdla_core_clk => [:u_NV_NVDLA_PDP_cal1d_info_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_PDP_cal1d_info_fifo, :nvdla_core_rstn]
  port [:u_NV_NVDLA_PDP_cal1d_info_fifo, :pdp_info_in_prdy] => :pdp_info_in_prdy
  port :pdp_info_in_pvld => [:u_NV_NVDLA_PDP_cal1d_info_fifo, :pdp_info_in_pvld]
  port :pdp_info_in_pd => [:u_NV_NVDLA_PDP_cal1d_info_fifo, :pdp_info_in_pd]
  port :pdp_info_out_prdy => [:u_NV_NVDLA_PDP_cal1d_info_fifo, :pdp_info_out_prdy]
  port [:u_NV_NVDLA_PDP_cal1d_info_fifo, :pdp_info_out_pvld] => :pdp_info_out_pvld
  port [:u_NV_NVDLA_PDP_cal1d_info_fifo, :pdp_info_out_pd] => :u_NV_NVDLA_PDP_cal1d_info_fifo_pdp_info_out_pd
  port :pwrbus_ram_pd => [:u_NV_NVDLA_PDP_cal1d_info_fifo, :pwrbus_ram_pd]

  instance :unit1d_0, NvNvdlaPdpCoreUnit1d
  port :nvdla_core_clk => [:unit1d_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:unit1d_0, :nvdla_core_rstn]
  port :average_pooling_en => [:unit1d_0, :average_pooling_en]
  port :cur_datin_disable => [:unit1d_0, :cur_datin_disable]
  port :unit1d_0_last_out_en => [:unit1d_0, :last_out_en]
  port :unit1d_0_pdma2pdp_pd => [:unit1d_0, :pdma2pdp_pd]
  port :unit1d_0_pdma2pdp_pvld => [:unit1d_0, :pdma2pdp_pvld]
  port :pdp_din_lc => [:unit1d_0, :pdp_din_lc_f]
  port :pooling_din_1st_0 => [:unit1d_0, :pooling_din_1st]
  port :unit1d_0_pooling_din_last => [:unit1d_0, :pooling_din_last]
  port :unit1d_0_pooling_out_prdy => [:unit1d_0, :pooling_out_prdy]
  port :pooling_type_cfg => [:unit1d_0, :pooling_type_cfg]
  port :unit1d_0_pooling_unit_en => [:unit1d_0, :pooling_unit_en]
  port [:unit1d_0, :pdma2pdp_prdy] => :unit1d_0_pdma2pdp_prdy
  port [:unit1d_0, :pooling_out] => :unit1d_out_0
  port [:unit1d_0, :pooling_out_pvld] => :unit1d_0_pooling_out_pvld

  instance :unit1d_1, NvNvdlaPdpCoreUnit1d
  port :nvdla_core_clk => [:unit1d_1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:unit1d_1, :nvdla_core_rstn]
  port :average_pooling_en => [:unit1d_1, :average_pooling_en]
  port :cur_datin_disable => [:unit1d_1, :cur_datin_disable]
  port :unit1d_1_last_out_en => [:unit1d_1, :last_out_en]
  port :unit1d_1_pdma2pdp_pd => [:unit1d_1, :pdma2pdp_pd]
  port :unit1d_1_pdma2pdp_pvld => [:unit1d_1, :pdma2pdp_pvld]
  port :pdp_din_lc => [:unit1d_1, :pdp_din_lc_f]
  port :pooling_din_1st_1 => [:unit1d_1, :pooling_din_1st]
  port :unit1d_1_pooling_din_last => [:unit1d_1, :pooling_din_last]
  port :unit1d_1_pooling_out_prdy => [:unit1d_1, :pooling_out_prdy]
  port :pooling_type_cfg => [:unit1d_1, :pooling_type_cfg]
  port :unit1d_1_pooling_unit_en => [:unit1d_1, :pooling_unit_en]
  port [:unit1d_1, :pdma2pdp_prdy] => :unit1d_1_pdma2pdp_prdy
  port [:unit1d_1, :pooling_out] => :unit1d_out_1
  port [:unit1d_1, :pooling_out_pvld] => :unit1d_1_pooling_out_pvld

  instance :unit1d_2, NvNvdlaPdpCoreUnit1d
  port :nvdla_core_clk => [:unit1d_2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:unit1d_2, :nvdla_core_rstn]
  port :average_pooling_en => [:unit1d_2, :average_pooling_en]
  port :cur_datin_disable => [:unit1d_2, :cur_datin_disable]
  port :unit1d_2_last_out_en => [:unit1d_2, :last_out_en]
  port :unit1d_2_pdma2pdp_pd => [:unit1d_2, :pdma2pdp_pd]
  port :unit1d_2_pdma2pdp_pvld => [:unit1d_2, :pdma2pdp_pvld]
  port :pdp_din_lc => [:unit1d_2, :pdp_din_lc_f]
  port :pooling_din_1st_2 => [:unit1d_2, :pooling_din_1st]
  port :unit1d_2_pooling_din_last => [:unit1d_2, :pooling_din_last]
  port :unit1d_2_pooling_out_prdy => [:unit1d_2, :pooling_out_prdy]
  port :pooling_type_cfg => [:unit1d_2, :pooling_type_cfg]
  port :unit1d_2_pooling_unit_en => [:unit1d_2, :pooling_unit_en]
  port [:unit1d_2, :pdma2pdp_prdy] => :unit1d_2_pdma2pdp_prdy
  port [:unit1d_2, :pooling_out] => :unit1d_out_2
  port [:unit1d_2, :pooling_out_pvld] => :unit1d_2_pooling_out_pvld

  instance :unit1d_3, NvNvdlaPdpCoreUnit1d
  port :nvdla_core_clk => [:unit1d_3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:unit1d_3, :nvdla_core_rstn]
  port :average_pooling_en => [:unit1d_3, :average_pooling_en]
  port :cur_datin_disable => [:unit1d_3, :cur_datin_disable]
  port :unit1d_3_last_out_en => [:unit1d_3, :last_out_en]
  port :unit1d_3_pdma2pdp_pd => [:unit1d_3, :pdma2pdp_pd]
  port :unit1d_3_pdma2pdp_pvld => [:unit1d_3, :pdma2pdp_pvld]
  port :pdp_din_lc => [:unit1d_3, :pdp_din_lc_f]
  port :pooling_din_1st_3 => [:unit1d_3, :pooling_din_1st]
  port :unit1d_3_pooling_din_last => [:unit1d_3, :pooling_din_last]
  port :unit1d_3_pooling_out_prdy => [:unit1d_3, :pooling_out_prdy]
  port :pooling_type_cfg => [:unit1d_3, :pooling_type_cfg]
  port :unit1d_3_pooling_unit_en => [:unit1d_3, :pooling_unit_en]
  port [:unit1d_3, :pdma2pdp_prdy] => :unit1d_3_pdma2pdp_prdy
  port [:unit1d_3, :pooling_out] => :unit1d_out_3
  port [:unit1d_3, :pooling_out_pvld] => :unit1d_3_pooling_out_pvld

  instance :unit1d_4, NvNvdlaPdpCoreUnit1d
  port :nvdla_core_clk => [:unit1d_4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:unit1d_4, :nvdla_core_rstn]
  port :average_pooling_en => [:unit1d_4, :average_pooling_en]
  port :cur_datin_disable => [:unit1d_4, :cur_datin_disable]
  port :unit1d_4_last_out_en => [:unit1d_4, :last_out_en]
  port :unit1d_4_pdma2pdp_pd => [:unit1d_4, :pdma2pdp_pd]
  port :unit1d_4_pdma2pdp_pvld => [:unit1d_4, :pdma2pdp_pvld]
  port :pdp_din_lc => [:unit1d_4, :pdp_din_lc_f]
  port :pooling_din_1st_4 => [:unit1d_4, :pooling_din_1st]
  port :unit1d_4_pooling_din_last => [:unit1d_4, :pooling_din_last]
  port :unit1d_4_pooling_out_prdy => [:unit1d_4, :pooling_out_prdy]
  port :pooling_type_cfg => [:unit1d_4, :pooling_type_cfg]
  port :unit1d_4_pooling_unit_en => [:unit1d_4, :pooling_unit_en]
  port [:unit1d_4, :pdma2pdp_prdy] => :unit1d_4_pdma2pdp_prdy
  port [:unit1d_4, :pooling_out] => :unit1d_out_4
  port [:unit1d_4, :pooling_out_pvld] => :unit1d_4_pooling_out_pvld

  instance :unit1d_5, NvNvdlaPdpCoreUnit1d
  port :nvdla_core_clk => [:unit1d_5, :nvdla_core_clk]
  port :nvdla_core_rstn => [:unit1d_5, :nvdla_core_rstn]
  port :average_pooling_en => [:unit1d_5, :average_pooling_en]
  port :cur_datin_disable => [:unit1d_5, :cur_datin_disable]
  port :unit1d_5_last_out_en => [:unit1d_5, :last_out_en]
  port :unit1d_5_pdma2pdp_pd => [:unit1d_5, :pdma2pdp_pd]
  port :unit1d_5_pdma2pdp_pvld => [:unit1d_5, :pdma2pdp_pvld]
  port :pdp_din_lc => [:unit1d_5, :pdp_din_lc_f]
  port :pooling_din_1st_5 => [:unit1d_5, :pooling_din_1st]
  port :unit1d_5_pooling_din_last => [:unit1d_5, :pooling_din_last]
  port :unit1d_5_pooling_out_prdy => [:unit1d_5, :pooling_out_prdy]
  port :pooling_type_cfg => [:unit1d_5, :pooling_type_cfg]
  port :unit1d_5_pooling_unit_en => [:unit1d_5, :pooling_unit_en]
  port [:unit1d_5, :pdma2pdp_prdy] => :unit1d_5_pdma2pdp_prdy
  port [:unit1d_5, :pooling_out] => :unit1d_out_5
  port [:unit1d_5, :pooling_out_pvld] => :unit1d_5_pooling_out_pvld

  instance :unit1d_6, NvNvdlaPdpCoreUnit1d
  port :nvdla_core_clk => [:unit1d_6, :nvdla_core_clk]
  port :nvdla_core_rstn => [:unit1d_6, :nvdla_core_rstn]
  port :average_pooling_en => [:unit1d_6, :average_pooling_en]
  port :cur_datin_disable => [:unit1d_6, :cur_datin_disable]
  port :unit1d_6_last_out_en => [:unit1d_6, :last_out_en]
  port :unit1d_6_pdma2pdp_pd => [:unit1d_6, :pdma2pdp_pd]
  port :unit1d_6_pdma2pdp_pvld => [:unit1d_6, :pdma2pdp_pvld]
  port :pdp_din_lc => [:unit1d_6, :pdp_din_lc_f]
  port :pooling_din_1st_6 => [:unit1d_6, :pooling_din_1st]
  port :unit1d_6_pooling_din_last => [:unit1d_6, :pooling_din_last]
  port :unit1d_6_pooling_out_prdy => [:unit1d_6, :pooling_out_prdy]
  port :pooling_type_cfg => [:unit1d_6, :pooling_type_cfg]
  port :unit1d_6_pooling_unit_en => [:unit1d_6, :pooling_unit_en]
  port [:unit1d_6, :pdma2pdp_prdy] => :unit1d_6_pdma2pdp_prdy
  port [:unit1d_6, :pooling_out] => :unit1d_out_6
  port [:unit1d_6, :pooling_out_pvld] => :unit1d_6_pooling_out_pvld

  instance :unit1d_7, NvNvdlaPdpCoreUnit1d
  port :nvdla_core_clk => [:unit1d_7, :nvdla_core_clk]
  port :nvdla_core_rstn => [:unit1d_7, :nvdla_core_rstn]
  port :average_pooling_en => [:unit1d_7, :average_pooling_en]
  port :cur_datin_disable => [:unit1d_7, :cur_datin_disable]
  port :unit1d_7_last_out_en => [:unit1d_7, :last_out_en]
  port :unit1d_7_pdma2pdp_pd => [:unit1d_7, :pdma2pdp_pd]
  port :unit1d_7_pdma2pdp_pvld => [:unit1d_7, :pdma2pdp_pvld]
  port :pdp_din_lc => [:unit1d_7, :pdp_din_lc_f]
  port :pooling_din_1st_7 => [:unit1d_7, :pooling_din_1st]
  port :unit1d_7_pooling_din_last => [:unit1d_7, :pooling_din_last]
  port :unit1d_7_pooling_out_prdy => [:unit1d_7, :pooling_out_prdy]
  port :pooling_type_cfg => [:unit1d_7, :pooling_type_cfg]
  port :unit1d_7_pooling_unit_en => [:unit1d_7, :pooling_unit_en]
  port [:unit1d_7, :pdma2pdp_prdy] => :unit1d_7_pdma2pdp_prdy
  port [:unit1d_7, :pooling_out] => :unit1d_out_7
  port [:unit1d_7, :pooling_out_pvld] => :unit1d_7_pooling_out_pvld

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_op_pending: 0 } do
    pdp_op_pending <= mux(pdp_op_start, lit(1, width: 1), mux(dp2reg_done, lit(0, width: 1), pdp_op_pending))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_datin_prdy_f0: 1, skid_flop_pdp_datin_prdy_f0: 1 } do
    pdp_datin_prdy_f0 <= skid_pdp_datin_prdy_f0
    skid_flop_pdp_datin_prdy_f0 <= skid_pdp_datin_prdy_f0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_pdp_datin_pvld_f: 0 } do
    skid_flop_pdp_datin_pvld_f <= mux(skid_flop_pdp_datin_prdy_f0, pdp_datin_pvld_f, skid_flop_pdp_datin_pvld_f)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_pdp_datin_pd_f0 <= mux((skid_flop_pdp_datin_prdy_f0 & pdp_datin_pvld_f), pdp_datin_pd_f0, skid_flop_pdp_datin_pd_f0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_pdp_datin_pvld_f: 0 } do
    pipe_skid_pdp_datin_pvld_f <= mux(skid_pdp_datin_prdy_f0, skid_pdp_datin_pvld_f, pipe_skid_pdp_datin_pvld_f)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_pdp_datin_pd_f0 <= mux((skid_pdp_datin_prdy_f0 & skid_pdp_datin_pvld_f), skid_pdp_datin_pd_f0, pipe_skid_pdp_datin_pd_f0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { splitw_cnt: 0 } do
    _splitw_cnt_1 = mux(((splitw_end_sync & bsync) & load_din), (splitw_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(8), splitw_cnt)
    splitw_cnt <= mux((((splitw_end & bsync) & splitw_end_sync) & load_din), lit(0, width: 8), _splitw_cnt_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdpw_active_en: 0 } do
    pdpw_active_en <= mux(pdp_op_start, lit(1, width: 1), mux(pdp_cube_end, lit(0, width: 1), pdpw_active_en))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { regs_num: 0 } do
    _regs_num_2 = case_expr(pooling_stride_h_cfg, {
      0 => line_regs_1,
      1 => line_regs_2,
      2 => line_regs_3
    }, default: line_regs_4, width: 3)
    regs_num <= mux(pdp_op_start, _regs_num_2, regs_num)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { strip_xcnt_stride: 0 } do
    strip_xcnt_stride <= case_expr(((init_cnt | stride_end) | strip_recieve_done), {
      1 => strip_xcnt_stride_f,
      0 => strip_xcnt_stride
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { strip_xcnt_psize: 0 } do
    _strip_xcnt_psize_3 = mux(strip_recieve_done, (strip_xcnt_psize.resize(32) + lit(1, width: 32)).resize(32).resize(3), strip_xcnt_psize)
    _strip_xcnt_psize_4 = mux(strip_xcnt_stride_f.ule(cat(lit(0, width: 1), pooling_size_h_cfg)), strip_xcnt_stride_f[2..0], lit(0, width: 3))
    _strip_xcnt_psize_5 = mux(cat(lit(0, width: 1), pooling_size_h_cfg).uge(pooling_stride_h_cfg), mux(pooling_1d_rdy, overlap_ff, _strip_xcnt_psize_3), _strip_xcnt_psize_4)
    strip_xcnt_psize <= mux(init_cnt, padding_left, _strip_xcnt_psize_5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { need_bubble: 0, bubble_num: 0 } do
    _need_bubble_6 = mux(non_splitw, mux(pdp_op_start, cat(lit(0, width: 2), flush_num).uge(first_out_num), need_bubble), mux(splitw_end, cat(lit(0, width: 2), flush_num).uge(first_out_num), need_bubble))
    need_bubble <= mux(pdp_cube_end, reduce_or(flush_num), _need_bubble_6)
    _bubble_num_7 = mux(cat(lit(0, width: 2), flush_num).uge(first_out_num), ((flush_num - first_out_num[2..0]) + lit(1, width: 3)).resize(3), lit(0, width: 3))
    _bubble_num_8 = mux(non_splitw, mux(pdp_op_start, _bubble_num_7, bubble_num), mux(splitw_end, _bubble_num_7, bubble_num))
    bubble_num <= mux(pdp_cube_end, mux(reduce_or(flush_num), flush_num, lit(0, width: 3)), _bubble_num_8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_datin_disable: 0 } do
    _cur_datin_disable_9 = mux((line_last_stripe_done & need_bubble), lit(1, width: 1), mux(bubble_en_end, lit(0, width: 1), cur_datin_disable))
    _cur_datin_disable_10 = mux(((last_splitw_en & line_last_stripe_done) & need_bubble), lit(1, width: 1), mux(bubble_en_end, lit(0, width: 1), cur_datin_disable))
    cur_datin_disable <= mux((pdp_cube_end & reduce_or(flush_num)), lit(1, width: 1), mux(non_splitw, _cur_datin_disable_9, _cur_datin_disable_10))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { channel_cnt: 0 } do
    _channel_cnt_11 = mux(last_c, lit(0, width: 5), mux(pdp_datin_prdy_1, (channel_cnt + lit(1, width: 5)).resize(5), channel_cnt))
    channel_cnt <= mux(cur_datin_disable, _channel_cnt_11, lit(0, width: 5))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bubble_cnt: 0 } do
    _bubble_cnt_12 = mux(bubble_en_end, lit(0, width: 3), mux(last_c, (bubble_cnt + lit(1, width: 3)).resize(3), bubble_cnt))
    bubble_cnt <= mux(cur_datin_disable, _bubble_cnt_12, lit(0, width: 3))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { subcube_end_flag: 0 } do
    subcube_end_flag <= mux((splitw_end_sync & bsync), lit(1, width: 1), mux(load_din, lit(0, width: 1), subcube_end_flag))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_out_en: 0 } do
    _last_out_en_13 = mux((non_splitw & line_last_stripe_done), lit(1, width: 1), mux((((~non_splitw) & last_splitw_en) & line_last_stripe_done), lit(1, width: 1), last_out_en))
    _last_out_en_14 = mux(need_bubble, mux(bubble_en_end, lit(1, width: 1), last_out_en), mux(reduce_or(flush_num), _last_out_en_13, last_out_en))
    _last_out_en_15 = mux(((first_out_num != lit(1, width: 5)) & (~subcube_end_flag)), _last_out_en_14, lit(0, width: 1))
    last_out_en <= mux(last_out_done, lit(0, width: 1), mux(pdp_cube_end, lit(0, width: 1), _last_out_en_15))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_out_cnt: 0 } do
    _last_out_cnt_16 = mux(strip_recieve_done, mux(last_out_done, lit(0, width: 3), (last_out_cnt + lit(1, width: 3)).resize(3)), last_out_cnt)
    last_out_cnt <= mux(last_out_en, _last_out_cnt_16, lit(0, width: 3))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { strip_cnt_total: 0 } do
    _strip_cnt_total_17 = mux(strip_recieve_done, (strip_cnt_total.resize(32) + lit(1, width: 32)).resize(32).resize(13), strip_cnt_total)
    strip_cnt_total <= mux(init_cnt, lit(0, width: 13), _strip_cnt_total_17)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit1d_cnt_stride: 0 } do
    _unit1d_cnt_stride_18 = mux((unit1d_cnt_stride == regs_num), lit(0, width: 3), (unit1d_cnt_stride.resize(32) + lit(1, width: 32)).resize(32).resize(3))
    unit1d_cnt_stride <= mux(init_cnt, padding_stride_num, mux(stride_end, _unit1d_cnt_stride_18, unit1d_cnt_stride))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit1d_cnt_pooling: 0 } do
    _unit1d_cnt_pooling_19 = mux((unit1d_cnt_pooling == regs_num), lit(0, width: 3), (unit1d_cnt_pooling.resize(32) + lit(1, width: 32)).resize(32).resize(3))
    unit1d_cnt_pooling <= mux(init_cnt, lit(0, width: 3), mux((pooling_1d_rdy | line_ldata_valid), _unit1d_cnt_pooling_19, unit1d_cnt_pooling))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit1d_en_lane_0: 0 } do
    unit1d_en_lane_0 <= mux(pdp_cube_end, lit(0, width: 1), mux(unit1d_set_0_0, lit(1, width: 1), mux(unit1d_clr_0_0, lit(0, width: 1), unit1d_en_lane_0)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit1d_en_lane_1: 0 } do
    unit1d_en_lane_1 <= mux(pdp_cube_end, lit(0, width: 1), mux(unit1d_set_1_1, lit(1, width: 1), mux(unit1d_clr_1_1, lit(0, width: 1), unit1d_en_lane_1)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit1d_en_lane_2: 0 } do
    unit1d_en_lane_2 <= mux(pdp_cube_end, lit(0, width: 1), mux(unit1d_set_2_2, lit(1, width: 1), mux(unit1d_clr_2_2, lit(0, width: 1), unit1d_en_lane_2)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit1d_en_lane_3: 0 } do
    unit1d_en_lane_3 <= mux(pdp_cube_end, lit(0, width: 1), mux(unit1d_set_3_3, lit(1, width: 1), mux(unit1d_clr_3_3, lit(0, width: 1), unit1d_en_lane_3)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit1d_en_lane_4: 0 } do
    unit1d_en_lane_4 <= mux(pdp_cube_end, lit(0, width: 1), mux(unit1d_set_4_4, lit(1, width: 1), mux(unit1d_clr_4_4, lit(0, width: 1), unit1d_en_lane_4)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit1d_en_lane_5: 0 } do
    unit1d_en_lane_5 <= mux(pdp_cube_end, lit(0, width: 1), mux(unit1d_set_5_5, lit(1, width: 1), mux(unit1d_clr_5_5, lit(0, width: 1), unit1d_en_lane_5)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit1d_en_lane_6: 0 } do
    unit1d_en_lane_6 <= mux(pdp_cube_end, lit(0, width: 1), mux(unit1d_set_6_6, lit(1, width: 1), mux(unit1d_clr_6_6, lit(0, width: 1), unit1d_en_lane_6)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit1d_en_lane_7: 0 } do
    unit1d_en_lane_7 <= mux(pdp_cube_end, lit(0, width: 1), mux(unit1d_set_7_7, lit(1, width: 1), mux(unit1d_clr_7_7, lit(0, width: 1), unit1d_en_lane_7)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_din_1st_0: 0 } do
    pooling_din_1st_0 <= mux(unit1d_set_0_0, lit(1, width: 1), mux(strip_recieve_done, lit(0, width: 1), pooling_din_1st_0))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_din_1st_1: 0 } do
    pooling_din_1st_1 <= mux(unit1d_set_1_1, lit(1, width: 1), mux(strip_recieve_done, lit(0, width: 1), pooling_din_1st_1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_din_1st_2: 0 } do
    pooling_din_1st_2 <= mux(unit1d_set_2_2, lit(1, width: 1), mux(strip_recieve_done, lit(0, width: 1), pooling_din_1st_2))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_din_1st_3: 0 } do
    pooling_din_1st_3 <= mux(unit1d_set_3_3, lit(1, width: 1), mux(strip_recieve_done, lit(0, width: 1), pooling_din_1st_3))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_din_1st_4: 0 } do
    pooling_din_1st_4 <= mux(unit1d_set_4_4, lit(1, width: 1), mux(strip_recieve_done, lit(0, width: 1), pooling_din_1st_4))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_din_1st_5: 0 } do
    pooling_din_1st_5 <= mux(unit1d_set_5_5, lit(1, width: 1), mux(strip_recieve_done, lit(0, width: 1), pooling_din_1st_5))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_din_1st_6: 0 } do
    pooling_din_1st_6 <= mux(unit1d_set_6_6, lit(1, width: 1), mux(strip_recieve_done, lit(0, width: 1), pooling_din_1st_6))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_din_1st_7: 0 } do
    pooling_din_1st_7 <= mux(unit1d_set_7_7, lit(1, width: 1), mux(strip_recieve_done, lit(0, width: 1), pooling_din_1st_7))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_line_dat_cnt: 0 } do
    _wr_line_dat_cnt_20 = mux(pooling1d_out_v, (wr_line_dat_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(13), wr_line_dat_cnt)
    wr_line_dat_cnt <= mux(wr_line_dat_done, lit(0, width: 13), _wr_line_dat_cnt_20)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_surface_dat_cnt: 0 } do
    wr_surface_dat_cnt <= mux(wr_surface_dat_done, lit(0, width: 13), mux(wr_line_dat_done, (wr_surface_dat_cnt + lit(1, width: 13)).resize(13), wr_surface_dat_cnt))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { surface_cnt_rd: 0 } do
    _surface_cnt_rd_21 = mux(wr_surface_dat_done, (surface_cnt_rd.resize(32) + lit(1, width: 32)).resize(32).resize(10), surface_cnt_rd)
    surface_cnt_rd <= mux(wr_subcube_dat_done, lit(0, width: 10), _surface_cnt_rd_21)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_splitc_cnt: 0 } do
    _wr_splitc_cnt_22 = mux(wr_subcube_dat_done, (wr_splitc_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(8), wr_splitc_cnt)
    wr_splitc_cnt <= mux(wr_total_cube_done, lit(0, width: 8), _wr_splitc_cnt_22)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_out_cnt: 0 } do
    _pooling_out_cnt_23 = mux(((pooling_out_cnt == regs_num) | wr_line_dat_done), lit(0, width: 3), (pooling_out_cnt + lit(1, width: 3)).resize(3))
    pooling_out_cnt <= mux(pdp_op_start, lit(0, width: 3), mux(pooling1d_out_v, _pooling_out_cnt_23, pooling_out_cnt))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling1d_data_pad: 0 } do
    pooling1d_data_pad <= mux(loading_en, cat(unit1d_actv_data_8bit_0[10].replicate(3), unit1d_actv_data_8bit_0), pooling1d_data_pad)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling1d_data_pad_vld: 0 } do
    pooling1d_data_pad_vld <= mux(unit1d_actv_out_pvld, lit(1, width: 1), mux(pooling1d_data_pad_rdy, lit(0, width: 1), pooling1d_data_pad_vld))
  end

  behavior do
    pdp_op_start <= ((~pdp_op_pending) & reg2dp_op_en)
    off_flying_en <= (datin_src_cfg == lit(1, width: 1))
    on_flying_en <= (datin_src_cfg == lit(0, width: 1))
    pdp_datin_pd_f_mux0 <= mux(off_flying_en, pdp_rdma2dp_pd, sdp2pdp_pd)
    pdp_datin_pvld_mux0 <= mux(off_flying_en, pdp_rdma2dp_valid, sdp2pdp_valid)
    pdp_rdma2dp_ready <= (pdp_datin_prdy_mux0 & off_flying_en)
    sdp2pdp_ready <= (pdp_datin_prdy_mux0 & on_flying_en)
    pdp_datin_prdy_mux0 <= pdp_datin_prdy_f
    pdp_datin_pd_f_0 <= pdp_datin_pd_f_mux0
    pdp_datin_pvld_f <= pdp_datin_pvld_mux0
    posc_last <= (pdp_datin_pd_f_0[16..12].resize(32) == lit(7, width: 32))
    pdp_din_0 <= cat(pdp_datin_pd_f_0[7].replicate(3), pdp_datin_pd_f_0[7..0])
    datain_ext <= pdp_din_0
    pdp_datin_pd_f0 <= cat(posc_last, pdp_datin_pd_f_0[21..8], datain_ext)
    skid_pdp_datin_pvld_f <= mux(skid_flop_pdp_datin_prdy_f0, pdp_datin_pvld_f, skid_flop_pdp_datin_pvld_f)
    skid_pdp_datin_pd_f0 <= mux(skid_flop_pdp_datin_prdy_f0, pdp_datin_pd_f0, skid_flop_pdp_datin_pd_f0)
    skid_pdp_datin_prdy_f0 <= (pipe_skid_pdp_datin_prdy_f0 | (~pipe_skid_pdp_datin_pvld_f))
    pipe_skid_pdp_datin_prdy_f0 <= pdp_datin_prdy
    pdp_datin_pvld0 <= pipe_skid_pdp_datin_pvld_f
    pdp_datin_pd0 <= pipe_skid_pdp_datin_pd_f0
    pdp_datin_prdy_f <= pdp_datin_prdy_f0
    pdp_datin_pvld <= pdp_datin_pvld0
    pdp_datin_pd <= pdp_datin_pd0
    pdp_datin_prdy <= ((pdp_datin_prdy_0 & pdp_datin_prdy_1) & pdpw_active_en)
    pdp_datin_prdy_0 <= (~cur_datin_disable)
    bsync <= pdp_datin_pd[20]
    splitw_end_sync <= mux(load_din, pdp_datin_pd[23], lit(0, width: 1))
    pdp_cube_sync <= pdp_datin_pd[24]
    pdp_cube_end <= ((pdp_cube_sync & bsync) & load_din)
    splitw_end <= (splitw_cnt == pooling_splitw_num_cfg)
    splitw_start <= (splitw_cnt == lit(0, width: 8))
    non_splitw <= (pooling_splitw_num_cfg == lit(0, width: 8))
    first_splitw_en <= ((~non_splitw) & splitw_start)
    last_splitw_en <= ((~non_splitw) & splitw_end)
    _overlap_24 = mux((cat(lit(0, width: 1), reg2dp_kernel_width) < reg2dp_kernel_stride_width), (reg2dp_kernel_stride_width.resize(5) - cat(lit(0, width: 1), reg2dp_kernel_width).resize(5)), (cat(lit(0, width: 1), reg2dp_kernel_width).resize(5) - reg2dp_kernel_stride_width.resize(5)))
    overlap <= _overlap_24[3..0]
    mon_overlap <= _overlap_24[4]
    _pooling_pwidth_25 = (cat(lit(0, width: 3), pooling_lwidth_cfg) + cat(lit(0, width: 8), overlap).resize(13)).resize(13)
    _pooling_pwidth_26 = mux((reg2dp_kernel_stride_width > cat(lit(0, width: 1), reg2dp_kernel_width)), (cat(lit(0, width: 3), pooling_lwidth_cfg) - cat(lit(0, width: 8), overlap).resize(13)), _pooling_pwidth_25)
    _pooling_pwidth_27 = (cat(lit(0, width: 3), pooling_mwidth_cfg) + cat(lit(0, width: 8), overlap).resize(13)).resize(13)
    _pooling_pwidth_28 = mux((reg2dp_kernel_stride_width > cat(lit(0, width: 1), reg2dp_kernel_width)), (cat(lit(0, width: 3), pooling_mwidth_cfg) - cat(lit(0, width: 8), overlap).resize(13)), _pooling_pwidth_27)
    _pooling_pwidth_29 = mux(splitw_end, _pooling_pwidth_26, mux(splitw_start, cat(lit(0, width: 3), pooling_fwidth_cfg), _pooling_pwidth_28))
    pooling_pwidth <= mux(non_splitw, reg2dp_cube_in_width, _pooling_pwidth_29)
    padding_left <= mux(non_splitw, padding_h_cfg, mux((first_splitw_en & (~splitw_end_sync)), padding_h_cfg, lit(0, width: 3)))
    padding_stride1_num <= padding_left
    padding_stride2_num <= cat(lit(0, width: 1), padding_left[2..1])
    padding_stride3_num <= mux(padding_left.uge(lit(6, width: 3)), lit(2, width: 3), mux(padding_left.uge(lit(3, width: 3)), lit(1, width: 3), lit(0, width: 3)))
    pooling_stride_h <= (pooling_stride_h_cfg.resize(5) + lit(1, width: 5)).resize(5)
    padding_stride4_num <= mux((cat(lit(0, width: 1), padding_left) > pooling_stride_h_cfg), lit(1, width: 3), lit(0, width: 3))
    padding_stride_num <= case_expr(pooling_stride_h_cfg, {
      0 => padding_stride1_num,
      1 => padding_stride2_num,
      2 => padding_stride3_num
    }, default: padding_stride4_num, width: 3)
    _strip_xcnt_offset_30 = (cat(lit(0, width: 5), padding_left).resize(9) - (padding_stride_num.resize(9) * pooling_stride_h.resize(9)).resize(9))
    strip_xcnt_offset <= _strip_xcnt_offset_30[2..0]
    mon_strip_xcnt_offset <= _strip_xcnt_offset_30[8..3]
    line_regs_1 <= pooling_size_h_cfg
    line_regs_2 <= cat(lit(0, width: 1), pooling_size_h_cfg[2..1])
    line_regs_3 <= mux((pooling_size_h_cfg > lit(5, width: 3)), lit(2, width: 3), mux((pooling_size_h_cfg > lit(2, width: 3)), lit(1, width: 3), lit(0, width: 3)))
    line_regs_4 <= mux((cat(lit(0, width: 1), pooling_size_h_cfg) > pooling_stride_h_cfg), lit(1, width: 3), lit(0, width: 3))
    load_din <= (pdp_datin_prdy & pdp_datin_pvld)
    pooling_size_h <= (pooling_size_h_cfg.resize(4) + lit(1, width: 4)).resize(4)
    strip_recieve_done <= (load_din & pdp_din_lc)
    pdp_din_lc <= pdp_datin_pd[25]
    stride_end <= (strip_recieve_done & (strip_xcnt_stride == pooling_stride_h_cfg))
    init_cnt <= (line_last_stripe_done | pdp_op_start)
    _strip_xcnt_stride_f_31 = mux(strip_recieve_done, (strip_xcnt_stride.resize(32) + lit(1, width: 32)).resize(32).resize(4), strip_xcnt_stride)
    strip_xcnt_stride_f <= mux(init_cnt, cat(lit(0, width: 1), strip_xcnt_offset), mux(stride_end, lit(0, width: 4), _strip_xcnt_stride_f_31))
    overlap_ff <= (cat(lit(0, width: 1), pooling_size_h_cfg).resize(5) - pooling_stride_h_cfg.resize(5))[2..0]
    mon_overlap_ff <= (cat(lit(0, width: 1), pooling_size_h_cfg).resize(5) - pooling_stride_h_cfg.resize(5))[4..3]
    pooling_size <= pooling_size_h
    stride <= pooling_stride_h
    pad_l <= padding_left
    pad_r <= reg2dp_pad_right_cfg
    _flush_num_cal_32 = mux((cat(lit(0, width: 5), pad_r) < stride_6x), lit(5, width: 3), mux((cat(lit(0, width: 5), pad_r) < stride_7x), lit(6, width: 3), lit(7, width: 3)))
    _flush_num_cal_33 = mux((cat(lit(0, width: 4), pad_r) < stride_4x), lit(3, width: 3), mux((cat(lit(0, width: 5), pad_r) < stride_5x), lit(4, width: 3), _flush_num_cal_32))
    _flush_num_cal_34 = mux((cat(lit(0, width: 3), pad_r) < stride_2x), lit(1, width: 3), mux((cat(lit(0, width: 4), pad_r) < stride_3x), lit(2, width: 3), _flush_num_cal_33))
    flush_num_cal <= mux((cat(lit(0, width: 2), pad_r) < stride_1x), lit(0, width: 3), _flush_num_cal_34)
    _non_split_small_active_35 = ((reg2dp_cube_in_width[2..0].resize(4) + reg2dp_pad_left.resize(4)).resize(4) < cat(lit(0, width: 1), reg2dp_kernel_width))
    non_split_small_active <= ((non_splitw & (~reduce_or(reg2dp_cube_in_width[12..3]))) & _non_split_small_active_35)
    _split_small_active_36 = ((pooling_lwidth_cfg.resize(11) - cat(lit(0, width: 6), overlap).resize(11)) < cat(lit(0, width: 8), reg2dp_kernel_width))
    _split_small_active_37 = ((pooling_lwidth_cfg.resize(11) + cat(lit(0, width: 6), overlap).resize(11)).resize(11) < cat(lit(0, width: 8), reg2dp_kernel_width))
    split_small_active <= ((~non_splitw) & ((big_stride & _split_small_active_36) | ((~big_stride) & _split_small_active_37)))
    non_split_w_pl <= (reg2dp_cube_in_width[2..0].resize(4) + reg2dp_pad_left.resize(4)).resize(4)
    non_split_w_pl_pr <= (non_split_w_pl.resize(5) + cat(lit(0, width: 1), reg2dp_pad_right).resize(5)).resize(5)
    big_stride <= reg2dp_kernel_stride_width.uge(cat(lit(0, width: 1), reg2dp_kernel_width))
    split_w_olap <= mux(big_stride, (pooling_lwidth_cfg[4..0].resize(6) - cat(lit(0, width: 1), overlap).resize(6)), (pooling_lwidth_cfg[4..0].resize(6) + cat(lit(0, width: 1), overlap).resize(6)).resize(6))
    split_w_olap_pr <= (split_w_olap.resize(7) + cat(lit(0, width: 3), reg2dp_pad_right).resize(7)).resize(7)
    _pad_r_remain_38 = (cat(lit(0, width: 3), non_split_w_pl_pr) - cat(lit(0, width: 1), reg2dp_kernel_width).resize(8))
    _pad_r_remain_39 = mux(split_small_active, (split_w_olap_pr.resize(8) - cat(lit(0, width: 4), reg2dp_kernel_width).resize(8)), lit(0, width: 8))
    pad_r_remain <= mux(non_split_small_active, _pad_r_remain_38, _pad_r_remain_39)
    _samllw_flush_num_40 = mux((pad_r_remain == cat(lit(0, width: 2), stride_2x)), lit(2, width: 3), mux((pad_r_remain == cat(lit(0, width: 3), stride_1x)), lit(1, width: 3), lit(0, width: 3)))
    _samllw_flush_num_41 = mux((pad_r_remain == cat(lit(0, width: 1), stride_4x)), lit(4, width: 3), mux((pad_r_remain == cat(lit(0, width: 1), stride_3x)), lit(3, width: 3), _samllw_flush_num_40))
    samllW_flush_num <= mux((pad_r_remain == stride_6x), lit(6, width: 3), mux((pad_r_remain == stride_5x), lit(5, width: 3), _samllw_flush_num_41))
    flush_num <= mux((flush_num_cal == lit(0, width: 3)), lit(0, width: 3), mux((non_split_small_active | split_small_active), samllW_flush_num, flush_num_cal))
    stride_1x <= stride
    stride_2x <= cat(stride, lit(0, width: 1))
    stride_3x <= (stride_2x.resize(7) + cat(lit(0, width: 1), stride).resize(7)).resize(7)
    stride_4x <= cat(stride, lit(0, width: 2))
    stride_5x <= (stride_4x.resize(8) + cat(lit(0, width: 2), stride).resize(8)).resize(8)
    stride_6x <= (stride_3x.resize(8) + stride_3x.resize(8)).resize(8)
    stride_7x <= (stride_4x.resize(8) + stride_3x.resize(8)).resize(8)
    kernel_padl <= (pooling_size.resize(5) - cat(lit(0, width: 1), pad_l).resize(5))
    partial_w_last <= (pooling_lwidth_cfg.resize(11) + lit(1, width: 11)).resize(11)
    cube_width_in <= (reg2dp_cube_in_width[2..0].resize(4) + lit(1, width: 4)).resize(4)
    ks_width <= (reg2dp_kernel_stride_width.resize(5) + lit(1, width: 5)).resize(5)
    k_add_ks <= (cat(lit(0, width: 7), pooling_size) + cat(lit(0, width: 6), ks_width)).resize(11)
    _first_out_num_42 = mux(non_split_small_active, cat(lit(0, width: 8), cube_width_in)[4..0], cat(lit(0, width: 7), kernel_padl)[4..0])
    _first_out_num_43 = mux(big_stride, cat(lit(0, width: 1), partial_w_last)[4..0], (partial_w_last.resize(12) + cat(lit(0, width: 7), overlap).resize(12)).resize(12)[4..0])
    _first_out_num_44 = mux(big_stride, cat(lit(0, width: 1), k_add_ks)[4..0], cat(lit(0, width: 8), pooling_size)[4..0])
    _first_out_num_45 = mux(first_splitw_en, cat(lit(0, width: 7), kernel_padl)[4..0], mux((last_splitw_en & split_small_active), _first_out_num_43, _first_out_num_44))
    first_out_num <= mux(non_splitw, _first_out_num_42, _first_out_num_45)
    _mon_first_out_num_46 = mux(non_split_small_active, cat(lit(0, width: 8), cube_width_in)[11..5], cat(lit(0, width: 7), kernel_padl)[11..5])
    _mon_first_out_num_47 = mux(big_stride, cat(lit(0, width: 1), partial_w_last)[11..5], (partial_w_last.resize(12) + cat(lit(0, width: 7), overlap).resize(12)).resize(12)[11..5])
    _mon_first_out_num_48 = mux(big_stride, cat(lit(0, width: 1), k_add_ks)[11..5], cat(lit(0, width: 8), pooling_size)[11..5])
    _mon_first_out_num_49 = mux(first_splitw_en, cat(lit(0, width: 7), kernel_padl)[11..5], mux((last_splitw_en & split_small_active), _mon_first_out_num_47, _mon_first_out_num_48))
    mon_first_out_num <= mux(non_splitw, _mon_first_out_num_46, _mon_first_out_num_49)
    last_c <= ((channel_cnt == lit(7, width: 5)) & pdp_datin_prdy_1)
    bubble_num_dec <= (bubble_num - lit(1, width: 3))
    bubble_en_end <= ((bubble_cnt == bubble_num_dec) & last_c)
    _first_out_num_dec2_50 = mux(need_bubble, (first_out_num.resize(6) - lit(2, width: 6)), (cat(lit(0, width: 2), flush_num).resize(6) - lit(1, width: 6)))
    first_out_num_dec2 <= _first_out_num_dec2_50[2..0]
    mon_first_out_num_dec2 <= _first_out_num_dec2_50[5..3]
    last_out_done <= (((last_out_cnt == first_out_num_dec2) & strip_recieve_done) & last_out_en)
    pooling_1d_rdy <= ((strip_xcnt_psize == pooling_size_h_cfg) & strip_recieve_done)
    strip_width_end <= (strip_cnt_total == pooling_pwidth)
    line_last_stripe_done <= (strip_width_end & strip_recieve_done)
    rest_width <= (pooling_pwidth.resize(14) - strip_cnt_total.resize(14))[12..0]
    mon_rest_width <= (pooling_pwidth.resize(14) - strip_cnt_total.resize(14))[13]
    rest_width_use <= mux((non_splitw | splitw_end), (rest_width.resize(14) + cat(lit(0, width: 10), reg2dp_pad_right_cfg).resize(14)).resize(14), cat(lit(0, width: 1), rest_width))
    last_pooling_flag <= rest_width_use.ule(cat(lit(0, width: 11), pooling_size_h_cfg))
    line_ldata_valid <= line_last_stripe_done
    datin_buf <= pdp_datin_pd[21..0]
    pdp_datin_prdy_1 <= (reduce_and(unit1d_prdy) & pdp_info_in_prdy)
    pdp_full_pvld <= (pdp_datin_pvld | cur_datin_disable)
    pdp_info_in_pvld <= (pdp_full_pvld & reduce_and(unit1d_prdy))
    pdp_info_in_pd <= cat(pdp_din_lc, last_c, last_out_en, cur_datin_disable, pooling_din_last)
    pdp_info_out_prdy <= (unit1d_out_prdy_use & reduce_and(unit1d_out_pvld))
    pooling_din_last_sync <= pdp_info_out_pd[7..0]
    cur_datin_disable_sync <= pdp_info_out_pd[8]
    last_out_en_sync <= pdp_info_out_pd[9]
    last_c_sync <= pdp_info_out_pd[10]
    pdp_din_lc_sync <= pdp_info_out_pd[11]
    unit1d_out_pvld_use <= (reduce_and(unit1d_out_pvld) & pdp_info_out_pvld)
    _pooling1d_out_v_norm_51 = (((reduce_or(pooling_din_last_sync) & pdp_din_lc_sync) & (~cur_datin_disable_sync)) & unit1d_out_pvld_use)
    pooling1d_out_v_norm <= (_pooling1d_out_v_norm_51 & unit1d_out_prdy_use)
    pooling1d_out_v_disable <= (((cur_datin_disable_sync & last_c_sync) & unit1d_out_pvld_use) & unit1d_out_prdy_use)
    pooling1d_out_v_lastout <= (((last_out_en_sync & pdp_din_lc_sync) & unit1d_out_pvld_use) & unit1d_out_prdy_use)
    pooling1d_out_v <= ((pooling1d_out_v_norm | pooling1d_out_v_disable) | pooling1d_out_v_lastout)
    wr_line_dat_done <= ((wr_line_dat_cnt == pout_width_cur) & pooling1d_out_v)
    last_line_in <= (wr_surface_dat_cnt == reg2dp_cube_in_height)
    wr_surface_dat_done <= (wr_line_dat_done & last_line_in)
    cube_out_channel <= pooling_channel_cfg
    surface_num <= cube_out_channel[12..3]
    wr_subcube_dat_done <= ((surface_num == surface_cnt_rd) & wr_surface_dat_done)
    wr_total_cube_done <= ((wr_splitc_cnt == pooling_splitw_num_cfg) & wr_subcube_dat_done)
    splitw_enable <= (pooling_splitw_num_cfg != lit(0, width: 8))
    last_splitw <= ((wr_splitc_cnt == pooling_splitw_num_cfg) & splitw_enable)
    first_splitw <= ((wr_splitc_cnt == lit(0, width: 8)) & splitw_enable)
    _pout_width_cur_52 = mux(first_splitw, cat(lit(0, width: 3), pooling_out_fwidth_cfg), cat(lit(0, width: 3), pooling_out_mwidth_cfg))
    pout_width_cur <= mux((~splitw_enable), reg2dp_cube_out_width, mux(last_splitw, cat(lit(0, width: 3), pooling_out_lwidth_cfg), _pout_width_cur_52))
    unit1d_actv_out_f <= case_expr(pooling_out_cnt, {
      0 => unit1d_out_0,
      1 => unit1d_out_1,
      2 => unit1d_out_2,
      3 => unit1d_out_3,
      4 => unit1d_out_4,
      5 => unit1d_out_5,
      6 => unit1d_out_6,
      7 => unit1d_out_7
    }, default: lit(0, width: 15), width: 15)
    unit1d_out_prdy_use <= unit1d_actv_out_prdy
    unit1d_actv_out_pvld <= (unit1d_out_pvld_use & ((reduce_or(pooling_din_last_sync) | cur_datin_disable_sync) | last_out_en_sync))
    unit1d_actv_out <= unit1d_actv_out_f
    pad_table_out <= case_expr(pad_table_index, {
      1 => reg2dp_pad_value_1x_cfg,
      2 => reg2dp_pad_value_2x_cfg,
      3 => reg2dp_pad_value_3x_cfg,
      4 => reg2dp_pad_value_4x_cfg,
      5 => reg2dp_pad_value_5x_cfg,
      6 => reg2dp_pad_value_6x_cfg,
      7 => reg2dp_pad_value_7x_cfg
    }, default: lit(0, width: 19), width: 19)
    loading_en <= (unit1d_actv_out_pvld & unit1d_actv_out_prdy)
    _unit1d_actv_data_8bit_0_ff_53 = (cat(unit1d_actv_out[10].replicate(1), unit1d_actv_out[10..0]).resize(13, signed: true) + cat(pad_table_out[10], pad_table_out[10..0]).resize(13, signed: true)).resize(13)
    unit1d_actv_data_8bit_0_ff <= _unit1d_actv_data_8bit_0_ff_53[10..0]
    mon_unit1d_actv_data_8bit_0_ff <= _unit1d_actv_data_8bit_0_ff_53[12..11]
    _unit1d_actv_data_8bit_0_54 = mux(padding_here_int8, cat(mon_unit1d_actv_data_8bit_0_ff, unit1d_actv_data_8bit_0_ff), cat(lit(0, width: 2), unit1d_actv_out[10..0]))
    unit1d_actv_data_8bit_0 <= _unit1d_actv_data_8bit_0_54[10..0]
    mon_unit1d_actv_data_8bit_0 <= _unit1d_actv_data_8bit_0_54[12..11]
    padding_here <= ((pooling_type_cfg == lit(0, width: 2)) & (unit1d_actv_out[13..11] != pooling_size_h_cfg))
    padding_here_int8 <= padding_here
    pad_table_index <= (pooling_size_h_cfg.resize(4) - unit1d_actv_out[13..11].resize(4))[2..0]
    mon_pad_table_index <= (pooling_size_h_cfg.resize(4) - unit1d_actv_out[13..11].resize(4))[3]
    unit1d_actv_out_prdy <= ((~pooling1d_data_pad_vld) | pooling1d_data_pad_rdy)
    average_pooling_en <= (pooling_type_cfg == lit(0, width: 2))
    pooling1d_pd <= pooling1d_data_pad
    pooling1d_pvld <= pooling1d_data_pad_vld
    pooling1d_data_pad_rdy <= pooling1d_prdy
    pdp_info_out_pd <= u_NV_NVDLA_PDP_cal1d_info_fifo_pdp_info_out_pd
    unit1d_0_last_out_en <= (last_out_en_sync | cur_datin_disable_sync)
    unit1d_0_pdma2pdp_pd <= datin_buf[19..0]
    unit1d_0_pdma2pdp_pvld <= unit1d_pvld_0_0
    unit1d_0_pooling_din_last <= pooling_din_last_0_0
    unit1d_0_pooling_out_prdy <= unit1d_out_prdy_0_0
    unit1d_0_pooling_unit_en <= unit1d_en_lane_0
    unit1d_1_last_out_en <= (last_out_en_sync | cur_datin_disable_sync)
    unit1d_1_pdma2pdp_pd <= datin_buf[19..0]
    unit1d_1_pdma2pdp_pvld <= unit1d_pvld_1_1
    unit1d_1_pooling_din_last <= pooling_din_last_1_1
    unit1d_1_pooling_out_prdy <= unit1d_out_prdy_1_1
    unit1d_1_pooling_unit_en <= unit1d_en_lane_1
    unit1d_2_last_out_en <= (last_out_en_sync | cur_datin_disable_sync)
    unit1d_2_pdma2pdp_pd <= datin_buf[19..0]
    unit1d_2_pdma2pdp_pvld <= unit1d_pvld_2_2
    unit1d_2_pooling_din_last <= pooling_din_last_2_2
    unit1d_2_pooling_out_prdy <= unit1d_out_prdy_2_2
    unit1d_2_pooling_unit_en <= unit1d_en_lane_2
    unit1d_3_last_out_en <= (last_out_en_sync | cur_datin_disable_sync)
    unit1d_3_pdma2pdp_pd <= datin_buf[19..0]
    unit1d_3_pdma2pdp_pvld <= unit1d_pvld_3_3
    unit1d_3_pooling_din_last <= pooling_din_last_3_3
    unit1d_3_pooling_out_prdy <= unit1d_out_prdy_3_3
    unit1d_3_pooling_unit_en <= unit1d_en_lane_3
    unit1d_4_last_out_en <= (last_out_en_sync | cur_datin_disable_sync)
    unit1d_4_pdma2pdp_pd <= datin_buf[19..0]
    unit1d_4_pdma2pdp_pvld <= unit1d_pvld_4_4
    unit1d_4_pooling_din_last <= pooling_din_last_4_4
    unit1d_4_pooling_out_prdy <= unit1d_out_prdy_4_4
    unit1d_4_pooling_unit_en <= unit1d_en_lane_4
    unit1d_5_last_out_en <= (last_out_en_sync | cur_datin_disable_sync)
    unit1d_5_pdma2pdp_pd <= datin_buf[19..0]
    unit1d_5_pdma2pdp_pvld <= unit1d_pvld_5_5
    unit1d_5_pooling_din_last <= pooling_din_last_5_5
    unit1d_5_pooling_out_prdy <= unit1d_out_prdy_5_5
    unit1d_5_pooling_unit_en <= unit1d_en_lane_5
    unit1d_6_last_out_en <= (last_out_en_sync | cur_datin_disable_sync)
    unit1d_6_pdma2pdp_pd <= datin_buf[19..0]
    unit1d_6_pdma2pdp_pvld <= unit1d_pvld_6_6
    unit1d_6_pooling_din_last <= pooling_din_last_6_6
    unit1d_6_pooling_out_prdy <= unit1d_out_prdy_6_6
    unit1d_6_pooling_unit_en <= unit1d_en_lane_6
    unit1d_7_last_out_en <= (last_out_en_sync | cur_datin_disable_sync)
    unit1d_7_pdma2pdp_pd <= datin_buf[19..0]
    unit1d_7_pdma2pdp_pvld <= unit1d_pvld_7_7
    unit1d_7_pooling_din_last <= pooling_din_last_7_7
    unit1d_7_pooling_out_prdy <= unit1d_out_prdy_7_7
    unit1d_7_pooling_unit_en <= unit1d_en_lane_7
    unit1d_en <= cat(
      unit1d_en_lane_7, unit1d_en_lane_6, unit1d_en_lane_5, unit1d_en_lane_4, unit1d_en_lane_3,
      unit1d_en_lane_2, unit1d_en_lane_1, unit1d_en_lane_0
    )
    init_unit1d_set_0_0 <= ((init_cnt & padding_stride_num.resize(32).uge(lit(0, width: 32))) & pout_width_cur.uge(lit(0, width: 13)))
    init_unit1d_set_1_1 <= ((init_cnt & padding_stride_num.resize(32).uge(lit(1, width: 32))) & pout_width_cur.uge(lit(1, width: 13)))
    init_unit1d_set_2_2 <= ((init_cnt & padding_stride_num.resize(32).uge(lit(2, width: 32))) & pout_width_cur.uge(lit(2, width: 13)))
    init_unit1d_set_3_3 <= ((init_cnt & padding_stride_num.resize(32).uge(lit(3, width: 32))) & pout_width_cur.uge(lit(3, width: 13)))
    init_unit1d_set_4_4 <= ((init_cnt & padding_stride_num.resize(32).uge(lit(4, width: 32))) & pout_width_cur.uge(lit(4, width: 13)))
    init_unit1d_set_5_5 <= ((init_cnt & padding_stride_num.resize(32).uge(lit(5, width: 32))) & pout_width_cur.uge(lit(5, width: 13)))
    init_unit1d_set_6_6 <= ((init_cnt & padding_stride_num.resize(32).uge(lit(6, width: 32))) & pout_width_cur.uge(lit(6, width: 13)))
    init_unit1d_set_7_7 <= ((init_cnt & padding_stride_num.resize(32).uge(lit(7, width: 32))) & pout_width_cur.uge(lit(7, width: 13)))
    init_unit1d_set <= cat(
      init_unit1d_set_7_7, init_unit1d_set_6_6, init_unit1d_set_5_5, init_unit1d_set_4_4,
      init_unit1d_set_3_3, init_unit1d_set_2_2, init_unit1d_set_1_1, init_unit1d_set_0_0
    )
    unit1d_set_trig_0_0 <= ((stride_end & (unit1d_cnt_stride == regs_num)) & (~last_pooling_flag))
    unit1d_set_trig_1_1 <= (((stride_end & (unit1d_cnt_stride == lit(0, width: 3))) & (unit1d_cnt_stride != regs_num)) & (~last_pooling_flag))
    unit1d_set_trig_2_2 <= (((stride_end & (unit1d_cnt_stride == lit(1, width: 3))) & (unit1d_cnt_stride != regs_num)) & (~last_pooling_flag))
    unit1d_set_trig_3_3 <= (((stride_end & (unit1d_cnt_stride == lit(2, width: 3))) & (unit1d_cnt_stride != regs_num)) & (~last_pooling_flag))
    unit1d_set_trig_4_4 <= (((stride_end & (unit1d_cnt_stride == lit(3, width: 3))) & (unit1d_cnt_stride != regs_num)) & (~last_pooling_flag))
    unit1d_set_trig_5_5 <= (((stride_end & (unit1d_cnt_stride == lit(4, width: 3))) & (unit1d_cnt_stride != regs_num)) & (~last_pooling_flag))
    unit1d_set_trig_6_6 <= (((stride_end & (unit1d_cnt_stride == lit(5, width: 3))) & (unit1d_cnt_stride != regs_num)) & (~last_pooling_flag))
    unit1d_set_trig_7_7 <= (((stride_end & (unit1d_cnt_stride == lit(6, width: 3))) & (unit1d_cnt_stride != regs_num)) & (~last_pooling_flag))
    unit1d_set_trig <= cat(
      unit1d_set_trig_7_7, unit1d_set_trig_6_6, unit1d_set_trig_5_5, unit1d_set_trig_4_4,
      unit1d_set_trig_3_3, unit1d_set_trig_2_2, unit1d_set_trig_1_1, unit1d_set_trig_0_0
    )
    unit1d_set_0_0 <= (unit1d_set_trig_0_0 | init_unit1d_set_0_0)
    unit1d_set_1_1 <= (unit1d_set_trig_1_1 | init_unit1d_set_1_1)
    unit1d_set_2_2 <= (unit1d_set_trig_2_2 | init_unit1d_set_2_2)
    unit1d_set_3_3 <= (unit1d_set_trig_3_3 | init_unit1d_set_3_3)
    unit1d_set_4_4 <= (unit1d_set_trig_4_4 | init_unit1d_set_4_4)
    unit1d_set_5_5 <= (unit1d_set_trig_5_5 | init_unit1d_set_5_5)
    unit1d_set_6_6 <= (unit1d_set_trig_6_6 | init_unit1d_set_6_6)
    unit1d_set_7_7 <= (unit1d_set_trig_7_7 | init_unit1d_set_7_7)
    unit1d_set <= cat(
      unit1d_set_7_7, unit1d_set_6_6, unit1d_set_5_5, unit1d_set_4_4, unit1d_set_3_3, unit1d_set_2_2,
      unit1d_set_1_1, unit1d_set_0_0
    )
    unit1d_clr_0_0 <= ((pooling_1d_rdy & (unit1d_cnt_pooling == lit(0, width: 3))) | line_ldata_valid)
    unit1d_clr_1_1 <= ((pooling_1d_rdy & (unit1d_cnt_pooling == lit(1, width: 3))) | line_ldata_valid)
    unit1d_clr_2_2 <= ((pooling_1d_rdy & (unit1d_cnt_pooling == lit(2, width: 3))) | line_ldata_valid)
    unit1d_clr_3_3 <= ((pooling_1d_rdy & (unit1d_cnt_pooling == lit(3, width: 3))) | line_ldata_valid)
    unit1d_clr_4_4 <= ((pooling_1d_rdy & (unit1d_cnt_pooling == lit(4, width: 3))) | line_ldata_valid)
    unit1d_clr_5_5 <= ((pooling_1d_rdy & (unit1d_cnt_pooling == lit(5, width: 3))) | line_ldata_valid)
    unit1d_clr_6_6 <= ((pooling_1d_rdy & (unit1d_cnt_pooling == lit(6, width: 3))) | line_ldata_valid)
    unit1d_clr_7_7 <= ((pooling_1d_rdy & (unit1d_cnt_pooling == lit(7, width: 3))) | line_ldata_valid)
    unit1d_clr <= cat(
      unit1d_clr_7_7, unit1d_clr_6_6, unit1d_clr_5_5, unit1d_clr_4_4, unit1d_clr_3_3, unit1d_clr_2_2,
      unit1d_clr_1_1, unit1d_clr_0_0
    )
    _unit1d_pvld_0_0_55 = cat(
      unit1d_7_pdma2pdp_prdy, unit1d_6_pdma2pdp_prdy, unit1d_5_pdma2pdp_prdy, unit1d_4_pdma2pdp_prdy,
      unit1d_3_pdma2pdp_prdy, unit1d_2_pdma2pdp_prdy, unit1d_1_pdma2pdp_prdy
    )
    unit1d_pvld_0_0 <= ((pdp_full_pvld & pdp_info_in_prdy) & reduce_and(_unit1d_pvld_0_0_55))
    _unit1d_pvld_1_1_56 = cat(
      unit1d_7_pdma2pdp_prdy, unit1d_6_pdma2pdp_prdy, unit1d_5_pdma2pdp_prdy, unit1d_4_pdma2pdp_prdy,
      unit1d_3_pdma2pdp_prdy, unit1d_2_pdma2pdp_prdy
    )
    unit1d_pvld_1_1 <= ((pdp_full_pvld & pdp_info_in_prdy) & reduce_and(cat(_unit1d_pvld_1_1_56, unit1d_0_pdma2pdp_prdy)))
    _unit1d_pvld_2_2_57 = cat(
      unit1d_7_pdma2pdp_prdy, unit1d_6_pdma2pdp_prdy, unit1d_5_pdma2pdp_prdy, unit1d_4_pdma2pdp_prdy,
      unit1d_3_pdma2pdp_prdy
    )
    unit1d_pvld_2_2 <= ((pdp_full_pvld & pdp_info_in_prdy) & reduce_and(cat(_unit1d_pvld_2_2_57, cat(unit1d_1_pdma2pdp_prdy, unit1d_0_pdma2pdp_prdy))))
    _unit1d_pvld_3_3_58 = cat(
      unit1d_7_pdma2pdp_prdy, unit1d_6_pdma2pdp_prdy, unit1d_5_pdma2pdp_prdy, unit1d_4_pdma2pdp_prdy
    )
    _unit1d_pvld_3_3_59 = cat(
      _unit1d_pvld_3_3_58,
      cat(unit1d_2_pdma2pdp_prdy, unit1d_1_pdma2pdp_prdy, unit1d_0_pdma2pdp_prdy)
    )
    unit1d_pvld_3_3 <= ((pdp_full_pvld & pdp_info_in_prdy) & reduce_and(_unit1d_pvld_3_3_59))
    _unit1d_pvld_4_4_60 = cat(
      unit1d_3_pdma2pdp_prdy, unit1d_2_pdma2pdp_prdy, unit1d_1_pdma2pdp_prdy, unit1d_0_pdma2pdp_prdy
    )
    _unit1d_pvld_4_4_61 = cat(
      cat(unit1d_7_pdma2pdp_prdy, unit1d_6_pdma2pdp_prdy, unit1d_5_pdma2pdp_prdy),
      _unit1d_pvld_4_4_60
    )
    unit1d_pvld_4_4 <= ((pdp_full_pvld & pdp_info_in_prdy) & reduce_and(_unit1d_pvld_4_4_61))
    _unit1d_pvld_5_5_62 = cat(
      unit1d_4_pdma2pdp_prdy, unit1d_3_pdma2pdp_prdy, unit1d_2_pdma2pdp_prdy, unit1d_1_pdma2pdp_prdy,
      unit1d_0_pdma2pdp_prdy
    )
    unit1d_pvld_5_5 <= ((pdp_full_pvld & pdp_info_in_prdy) & reduce_and(cat(cat(unit1d_7_pdma2pdp_prdy, unit1d_6_pdma2pdp_prdy), _unit1d_pvld_5_5_62)))
    _unit1d_pvld_6_6_63 = cat(
      unit1d_5_pdma2pdp_prdy, unit1d_4_pdma2pdp_prdy, unit1d_3_pdma2pdp_prdy, unit1d_2_pdma2pdp_prdy,
      unit1d_1_pdma2pdp_prdy, unit1d_0_pdma2pdp_prdy
    )
    unit1d_pvld_6_6 <= ((pdp_full_pvld & pdp_info_in_prdy) & reduce_and(cat(unit1d_7_pdma2pdp_prdy, _unit1d_pvld_6_6_63)))
    _unit1d_pvld_7_7_64 = cat(
      unit1d_6_pdma2pdp_prdy, unit1d_5_pdma2pdp_prdy, unit1d_4_pdma2pdp_prdy, unit1d_3_pdma2pdp_prdy,
      unit1d_2_pdma2pdp_prdy, unit1d_1_pdma2pdp_prdy, unit1d_0_pdma2pdp_prdy
    )
    unit1d_pvld_7_7 <= ((pdp_full_pvld & pdp_info_in_prdy) & reduce_and(_unit1d_pvld_7_7_64))
    unit1d_pvld <= cat(
      unit1d_pvld_7_7, unit1d_pvld_6_6, unit1d_pvld_5_5, unit1d_pvld_4_4, unit1d_pvld_3_3,
      unit1d_pvld_2_2, unit1d_pvld_1_1, unit1d_pvld_0_0
    )
    _pooling_din_last_0_0_65 = (((strip_xcnt_psize == pooling_size_h_cfg) & (unit1d_cnt_pooling == lit(0, width: 3))) | strip_width_end)
    pooling_din_last_0_0 <= (unit1d_en_lane_0 & _pooling_din_last_0_0_65)
    _pooling_din_last_1_1_66 = (((strip_xcnt_psize == pooling_size_h_cfg) & (unit1d_cnt_pooling == lit(1, width: 3))) | strip_width_end)
    pooling_din_last_1_1 <= (unit1d_en_lane_1 & _pooling_din_last_1_1_66)
    _pooling_din_last_2_2_67 = (((strip_xcnt_psize == pooling_size_h_cfg) & (unit1d_cnt_pooling == lit(2, width: 3))) | strip_width_end)
    pooling_din_last_2_2 <= (unit1d_en_lane_2 & _pooling_din_last_2_2_67)
    _pooling_din_last_3_3_68 = (((strip_xcnt_psize == pooling_size_h_cfg) & (unit1d_cnt_pooling == lit(3, width: 3))) | strip_width_end)
    pooling_din_last_3_3 <= (unit1d_en_lane_3 & _pooling_din_last_3_3_68)
    _pooling_din_last_4_4_69 = (((strip_xcnt_psize == pooling_size_h_cfg) & (unit1d_cnt_pooling == lit(4, width: 3))) | strip_width_end)
    pooling_din_last_4_4 <= (unit1d_en_lane_4 & _pooling_din_last_4_4_69)
    _pooling_din_last_5_5_70 = (((strip_xcnt_psize == pooling_size_h_cfg) & (unit1d_cnt_pooling == lit(5, width: 3))) | strip_width_end)
    pooling_din_last_5_5 <= (unit1d_en_lane_5 & _pooling_din_last_5_5_70)
    _pooling_din_last_6_6_71 = (((strip_xcnt_psize == pooling_size_h_cfg) & (unit1d_cnt_pooling == lit(6, width: 3))) | strip_width_end)
    pooling_din_last_6_6 <= (unit1d_en_lane_6 & _pooling_din_last_6_6_71)
    _pooling_din_last_7_7_72 = (((strip_xcnt_psize == pooling_size_h_cfg) & (unit1d_cnt_pooling == lit(7, width: 3))) | strip_width_end)
    pooling_din_last_7_7 <= (unit1d_en_lane_7 & _pooling_din_last_7_7_72)
    pooling_din_last <= cat(
      pooling_din_last_7_7, pooling_din_last_6_6, pooling_din_last_5_5, pooling_din_last_4_4,
      pooling_din_last_3_3, pooling_din_last_2_2, pooling_din_last_1_1, pooling_din_last_0_0
    )
    _unit1d_out_prdy_0_0_73 = cat(
      unit1d_7_pooling_out_pvld, unit1d_6_pooling_out_pvld, unit1d_5_pooling_out_pvld,
      unit1d_4_pooling_out_pvld, unit1d_3_pooling_out_pvld, unit1d_2_pooling_out_pvld,
      unit1d_1_pooling_out_pvld
    )
    unit1d_out_prdy_0_0 <= ((unit1d_out_prdy_use & pdp_info_out_pvld) & reduce_and(_unit1d_out_prdy_0_0_73))
    _unit1d_out_prdy_1_1_74 = cat(
      unit1d_7_pooling_out_pvld, unit1d_6_pooling_out_pvld, unit1d_5_pooling_out_pvld,
      unit1d_4_pooling_out_pvld, unit1d_3_pooling_out_pvld, unit1d_2_pooling_out_pvld
    )
    unit1d_out_prdy_1_1 <= ((unit1d_out_prdy_use & pdp_info_out_pvld) & reduce_and(cat(_unit1d_out_prdy_1_1_74, unit1d_0_pooling_out_pvld)))
    _unit1d_out_prdy_2_2_75 = cat(
      unit1d_7_pooling_out_pvld, unit1d_6_pooling_out_pvld, unit1d_5_pooling_out_pvld,
      unit1d_4_pooling_out_pvld, unit1d_3_pooling_out_pvld
    )
    _unit1d_out_prdy_2_2_76 = reduce_and(cat(_unit1d_out_prdy_2_2_75, cat(unit1d_1_pooling_out_pvld, unit1d_0_pooling_out_pvld)))
    unit1d_out_prdy_2_2 <= ((unit1d_out_prdy_use & pdp_info_out_pvld) & _unit1d_out_prdy_2_2_76)
    _unit1d_out_prdy_3_3_77 = cat(
      unit1d_7_pooling_out_pvld, unit1d_6_pooling_out_pvld, unit1d_5_pooling_out_pvld,
      unit1d_4_pooling_out_pvld
    )
    _unit1d_out_prdy_3_3_78 = cat(
      _unit1d_out_prdy_3_3_77,
      cat(unit1d_2_pooling_out_pvld, unit1d_1_pooling_out_pvld, unit1d_0_pooling_out_pvld)
    )
    unit1d_out_prdy_3_3 <= ((unit1d_out_prdy_use & pdp_info_out_pvld) & reduce_and(_unit1d_out_prdy_3_3_78))
    _unit1d_out_prdy_4_4_79 = cat(
      unit1d_3_pooling_out_pvld, unit1d_2_pooling_out_pvld, unit1d_1_pooling_out_pvld,
      unit1d_0_pooling_out_pvld
    )
    _unit1d_out_prdy_4_4_80 = cat(
      cat(unit1d_7_pooling_out_pvld, unit1d_6_pooling_out_pvld, unit1d_5_pooling_out_pvld),
      _unit1d_out_prdy_4_4_79
    )
    unit1d_out_prdy_4_4 <= ((unit1d_out_prdy_use & pdp_info_out_pvld) & reduce_and(_unit1d_out_prdy_4_4_80))
    _unit1d_out_prdy_5_5_81 = cat(
      unit1d_4_pooling_out_pvld, unit1d_3_pooling_out_pvld, unit1d_2_pooling_out_pvld,
      unit1d_1_pooling_out_pvld, unit1d_0_pooling_out_pvld
    )
    _unit1d_out_prdy_5_5_82 = reduce_and(cat(cat(unit1d_7_pooling_out_pvld, unit1d_6_pooling_out_pvld), _unit1d_out_prdy_5_5_81))
    unit1d_out_prdy_5_5 <= ((unit1d_out_prdy_use & pdp_info_out_pvld) & _unit1d_out_prdy_5_5_82)
    _unit1d_out_prdy_6_6_83 = cat(
      unit1d_5_pooling_out_pvld, unit1d_4_pooling_out_pvld, unit1d_3_pooling_out_pvld,
      unit1d_2_pooling_out_pvld, unit1d_1_pooling_out_pvld, unit1d_0_pooling_out_pvld
    )
    unit1d_out_prdy_6_6 <= ((unit1d_out_prdy_use & pdp_info_out_pvld) & reduce_and(cat(unit1d_7_pooling_out_pvld, _unit1d_out_prdy_6_6_83)))
    _unit1d_out_prdy_7_7_84 = cat(
      unit1d_6_pooling_out_pvld, unit1d_5_pooling_out_pvld, unit1d_4_pooling_out_pvld,
      unit1d_3_pooling_out_pvld, unit1d_2_pooling_out_pvld, unit1d_1_pooling_out_pvld,
      unit1d_0_pooling_out_pvld
    )
    unit1d_out_prdy_7_7 <= ((unit1d_out_prdy_use & pdp_info_out_pvld) & reduce_and(_unit1d_out_prdy_7_7_84))
    unit1d_out_prdy <= cat(
      unit1d_out_prdy_7_7, unit1d_out_prdy_6_6, unit1d_out_prdy_5_5, unit1d_out_prdy_4_4,
      unit1d_out_prdy_3_3, unit1d_out_prdy_2_2, unit1d_out_prdy_1_1, unit1d_out_prdy_0_0
    )
    unit1d_prdy <= cat(
      unit1d_7_pdma2pdp_prdy, unit1d_6_pdma2pdp_prdy, unit1d_5_pdma2pdp_prdy, unit1d_4_pdma2pdp_prdy,
      unit1d_3_pdma2pdp_prdy, unit1d_2_pdma2pdp_prdy, unit1d_1_pdma2pdp_prdy, unit1d_0_pdma2pdp_prdy
    )
    unit1d_out_pvld <= cat(
      unit1d_7_pooling_out_pvld, unit1d_6_pooling_out_pvld, unit1d_5_pooling_out_pvld,
      unit1d_4_pooling_out_pvld, unit1d_3_pooling_out_pvld, unit1d_2_pooling_out_pvld,
      unit1d_1_pooling_out_pvld, unit1d_0_pooling_out_pvld
    )
  end
end
