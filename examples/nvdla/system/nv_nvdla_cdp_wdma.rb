# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_wdma.v:2 (fixed configuration)
class NvNvdlaCdpWdma < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_wdma"
  end

  input :nvdla_core_clk
  input :nvdla_core_clk_orig
  input :nvdla_core_rstn
  input :cdp2mcif_wr_req_ready
  input :cdp_dp2wdma_pd, width: 25
  input :cdp_dp2wdma_valid
  input :mcif2cdp_wr_rsp_complete
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_dma_en
  input :reg2dp_dst_base_addr_high, width: 32
  input :reg2dp_dst_base_addr_low, width: 32
  input :reg2dp_dst_line_stride, width: 32
  input :reg2dp_dst_ram_type
  input :reg2dp_dst_surface_stride, width: 32
  input :reg2dp_interrupt_ptr
  input :reg2dp_op_en
  output :cdp2glb_done_intr_pd, width: 2
  output :cdp2mcif_wr_req_pd, width: 66
  output :cdp2mcif_wr_req_valid
  output :cdp_dp2wdma_ready
  output :dp2reg_d0_perf_write_stall, width: 32
  output :dp2reg_d1_perf_write_stall, width: 32
  output :dp2reg_done

  wire :ack_bot_id
  wire :ack_bot_vld
  wire :ack_top_id
  wire :ack_top_vld
  wire :base_addr_c, width: 64
  wire :base_addr_w, width: 64
  wire :beat_cnt, width: 3
  wire :cdp2glb_done_intr_pd_lane_0
  wire :cdp2glb_done_intr_pd_lane_1
  wire :cdp_wr_stall_count, width: 32
  wire :cmd_en
  wire :cmd_fifo_rd_pos_w_reg, width: 3
  wire :cv_dma_wr_rsp_complete
  wire :cv_pending
  wire :dat_en
  wire :dma_req_addr, width: 64
  wire :dma_wr_rsp_complete
  wire :is_beat_num_odd
  wire :dma_wr_dat_mask
  wire :layer_flag
  wire :mc_dma_wr_rsp_complete
  wire :mc_pending
  wire :mon_base_addr_c_c
  wire :mon_base_addr_w_c
  wire :mon_dma_req_addr_c
  wire :mon_nan_in_count
  wire :op_prcess
  wire :reg_cube_last
  wire :req_chn_size, width: 5
  wire :stl_adv
  wire :stl_cnt_cur, width: 32
  wire :stl_cnt_dec, width: 34
  wire :stl_cnt_ext, width: 34
  wire :stl_cnt_inc, width: 34
  wire :stl_cnt_mod, width: 34
  wire :stl_cnt_new, width: 34
  wire :stl_cnt_nxt, width: 34
  wire :ack_bot_rdy
  wire :ack_raw_id
  wire :ack_raw_rdy
  wire :ack_raw_vld
  wire :ack_top_rdy
  wire :cdp_wr_stall_count_dec
  wire :cmd_accept
  wire :cmd_fifo_rd_b_sync
  wire :cmd_fifo_rd_b_sync_NC
  wire :cmd_fifo_rd_last_c
  wire :cmd_fifo_rd_last_h
  wire :cmd_fifo_rd_last_w
  wire :cmd_fifo_rd_pd, width: 17
  wire :cmd_fifo_rd_pos_c, width: 5
  wire :cmd_fifo_rd_pos_w, width: 4
  wire :cmd_fifo_rd_prdy
  wire :cmd_fifo_rd_pvld
  wire :cmd_fifo_rd_width, width: 4
  wire :cmd_fifo_wr_pd, width: 17
  wire :cmd_fifo_wr_prdy
  wire :cmd_fifo_wr_pvld
  wire :cmd_rdy
  wire :cmd_vld
  wire :cnt_cen
  wire :cnt_clr
  wire :cnt_inc
  wire :dat_accept
  wire :dat_data, width: 64
  wire :dat_fifo_wr_rdy
  wire :dat_rdy
  wire :dat_vld
  wire :dma_wr_cmd_addr, width: 64
  wire :dma_wr_cmd_pd, width: 46
  wire :dma_wr_cmd_require_ack
  wire :dma_wr_cmd_size, width: 13
  wire :dma_wr_cmd_vld
  wire :dma_wr_dat_data, width: 64
  wire :dma_wr_dat_pd, width: 65
  wire :dma_wr_req_pd, width: 66
  wire :dma_wr_dat_vld
  wire :dma_wr_req_rdy
  wire :dma_wr_req_type
  wire :dma_wr_req_vld
  wire :dp2wdma_b_sync
  wire :dp2wdma_cmd_pd, width: 17
  wire :dp2wdma_data, width: 8
  wire :dp2wdma_last_c
  wire :dp2wdma_last_h
  wire :dp2wdma_last_w
  wire :dp2wdma_pos_c, width: 5
  wire :dp2wdma_pos_w, width: 4
  wire :dp2wdma_pos_w_bit0
  wire :dp2wdma_rdy
  wire :dp2wdma_width, width: 4
  wire :intr_fifo_rd_pd
  wire :intr_fifo_rd_prdy
  wire :intr_fifo_rd_pvld
  wire :intr_fifo_wr_pd
  wire :intr_fifo_wr_pvld
  wire :is_cube_last
  wire :is_last_beat
  wire :is_last_c
  wire :is_last_h
  wire :is_last_w
  wire :op_done
  wire :op_load
  wire :reg2dp_base_addr, width: 64
  wire :reg2dp_line_stride, width: 32
  wire :reg2dp_surf_stride, width: 32
  wire :releasing
  wire :require_ack
  wire :width_size, width: 4
  wire :width_size_use, width: 4
  wire :wr_req_rdyi
  wire :skid_flop_cdp_dp2wdma_ready
  wire :skid_flop_cdp_dp2wdma_valid
  wire :skid_flop_cdp_dp2wdma_pd, width: 25
  wire :pipe_skid_cdp_dp2wdma_valid
  wire :pipe_skid_cdp_dp2wdma_pd, width: 25
  wire :skid_cdp_dp2wdma_valid
  wire :skid_cdp_dp2wdma_pd, width: 25
  wire :skid_cdp_dp2wdma_ready
  wire :pipe_skid_cdp_dp2wdma_ready
  wire :dp2wdma_vld
  wire :dp2wdma_pd, width: 25
  wire :dat0_rdy
  wire :dat0_fifo0_wr_pvld
  wire :dat0_fifo0_wr_prdy
  wire :dat0_fifo0_wr_pd, width: 8
  wire :dat0_fifo0_rd_pd, width: 8
  wire :dat0_fifo0_rd_prdy
  wire :dat0_fifo0_rd_pvld
  wire :dat0_fifo1_wr_pvld
  wire :dat0_fifo1_wr_prdy
  wire :dat0_fifo1_wr_pd, width: 8
  wire :dat0_fifo1_rd_pd, width: 8
  wire :dat0_fifo1_rd_prdy
  wire :dat0_fifo1_rd_pvld
  wire :dat0_fifo2_wr_pvld
  wire :dat0_fifo2_wr_prdy
  wire :dat0_fifo2_wr_pd, width: 8
  wire :dat0_fifo2_rd_pd, width: 8
  wire :dat0_fifo2_rd_prdy
  wire :dat0_fifo2_rd_pvld
  wire :dat0_fifo3_wr_pvld
  wire :dat0_fifo3_wr_prdy
  wire :dat0_fifo3_wr_pd, width: 8
  wire :dat0_fifo3_rd_pd, width: 8
  wire :dat0_fifo3_rd_prdy
  wire :dat0_fifo3_rd_pvld
  wire :dat0_fifo4_wr_pvld
  wire :dat0_fifo4_wr_prdy
  wire :dat0_fifo4_wr_pd, width: 8
  wire :dat0_fifo4_rd_pd, width: 8
  wire :dat0_fifo4_rd_prdy
  wire :dat0_fifo4_rd_pvld
  wire :dat0_fifo5_wr_pvld
  wire :dat0_fifo5_wr_prdy
  wire :dat0_fifo5_wr_pd, width: 8
  wire :dat0_fifo5_rd_pd, width: 8
  wire :dat0_fifo5_rd_prdy
  wire :dat0_fifo5_rd_pvld
  wire :dat0_fifo6_wr_pvld
  wire :dat0_fifo6_wr_prdy
  wire :dat0_fifo6_wr_pd, width: 8
  wire :dat0_fifo6_rd_pd, width: 8
  wire :dat0_fifo6_rd_prdy
  wire :dat0_fifo6_rd_pvld
  wire :dat0_fifo7_wr_pvld
  wire :dat0_fifo7_wr_prdy
  wire :dat0_fifo7_wr_pd, width: 8
  wire :dat0_fifo7_rd_pd, width: 8
  wire :dat0_fifo7_rd_prdy
  wire :dat0_fifo7_rd_pvld
  wire :dat0_fifo_rd_pvld
  wire :dat0_data, width: 64
  wire :dat0_vld
  wire :mon_cmd_fifo_rd_pos_w_reg
  wire :u_cmd_fifo_cmd_fifo_rd_pd, width: 17
  wire :dma_wr_cmd_pd_31_0, width: 32

  instance :u_dat0_fifo0, NvNvdlaCdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo0, :nvdla_core_rstn]
  port [:u_dat0_fifo0, :dat_fifo_wr_prdy] => :dat0_fifo0_wr_prdy
  port :dat0_fifo0_wr_pvld => [:u_dat0_fifo0, :dat_fifo_wr_pvld]
  port :dat0_fifo0_wr_pd => [:u_dat0_fifo0, :dat_fifo_wr_pd]
  port :dat0_fifo0_rd_prdy => [:u_dat0_fifo0, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo0, :dat_fifo_rd_pvld] => :dat0_fifo0_rd_pvld
  port [:u_dat0_fifo0, :dat_fifo_rd_pd] => :dat0_fifo0_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo0, :pwrbus_ram_pd]

  instance :u_dat0_fifo1, NvNvdlaCdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo1, :nvdla_core_rstn]
  port [:u_dat0_fifo1, :dat_fifo_wr_prdy] => :dat0_fifo1_wr_prdy
  port :dat0_fifo1_wr_pvld => [:u_dat0_fifo1, :dat_fifo_wr_pvld]
  port :dat0_fifo1_wr_pd => [:u_dat0_fifo1, :dat_fifo_wr_pd]
  port :dat0_fifo1_rd_prdy => [:u_dat0_fifo1, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo1, :dat_fifo_rd_pvld] => :dat0_fifo1_rd_pvld
  port [:u_dat0_fifo1, :dat_fifo_rd_pd] => :dat0_fifo1_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo1, :pwrbus_ram_pd]

  instance :u_dat0_fifo2, NvNvdlaCdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo2, :nvdla_core_rstn]
  port [:u_dat0_fifo2, :dat_fifo_wr_prdy] => :dat0_fifo2_wr_prdy
  port :dat0_fifo2_wr_pvld => [:u_dat0_fifo2, :dat_fifo_wr_pvld]
  port :dat0_fifo2_wr_pd => [:u_dat0_fifo2, :dat_fifo_wr_pd]
  port :dat0_fifo2_rd_prdy => [:u_dat0_fifo2, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo2, :dat_fifo_rd_pvld] => :dat0_fifo2_rd_pvld
  port [:u_dat0_fifo2, :dat_fifo_rd_pd] => :dat0_fifo2_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo2, :pwrbus_ram_pd]

  instance :u_dat0_fifo3, NvNvdlaCdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo3, :nvdla_core_rstn]
  port [:u_dat0_fifo3, :dat_fifo_wr_prdy] => :dat0_fifo3_wr_prdy
  port :dat0_fifo3_wr_pvld => [:u_dat0_fifo3, :dat_fifo_wr_pvld]
  port :dat0_fifo3_wr_pd => [:u_dat0_fifo3, :dat_fifo_wr_pd]
  port :dat0_fifo3_rd_prdy => [:u_dat0_fifo3, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo3, :dat_fifo_rd_pvld] => :dat0_fifo3_rd_pvld
  port [:u_dat0_fifo3, :dat_fifo_rd_pd] => :dat0_fifo3_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo3, :pwrbus_ram_pd]

  instance :u_dat0_fifo4, NvNvdlaCdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo4, :nvdla_core_rstn]
  port [:u_dat0_fifo4, :dat_fifo_wr_prdy] => :dat0_fifo4_wr_prdy
  port :dat0_fifo4_wr_pvld => [:u_dat0_fifo4, :dat_fifo_wr_pvld]
  port :dat0_fifo4_wr_pd => [:u_dat0_fifo4, :dat_fifo_wr_pd]
  port :dat0_fifo4_rd_prdy => [:u_dat0_fifo4, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo4, :dat_fifo_rd_pvld] => :dat0_fifo4_rd_pvld
  port [:u_dat0_fifo4, :dat_fifo_rd_pd] => :dat0_fifo4_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo4, :pwrbus_ram_pd]

  instance :u_dat0_fifo5, NvNvdlaCdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo5, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo5, :nvdla_core_rstn]
  port [:u_dat0_fifo5, :dat_fifo_wr_prdy] => :dat0_fifo5_wr_prdy
  port :dat0_fifo5_wr_pvld => [:u_dat0_fifo5, :dat_fifo_wr_pvld]
  port :dat0_fifo5_wr_pd => [:u_dat0_fifo5, :dat_fifo_wr_pd]
  port :dat0_fifo5_rd_prdy => [:u_dat0_fifo5, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo5, :dat_fifo_rd_pvld] => :dat0_fifo5_rd_pvld
  port [:u_dat0_fifo5, :dat_fifo_rd_pd] => :dat0_fifo5_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo5, :pwrbus_ram_pd]

  instance :u_dat0_fifo6, NvNvdlaCdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo6, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo6, :nvdla_core_rstn]
  port [:u_dat0_fifo6, :dat_fifo_wr_prdy] => :dat0_fifo6_wr_prdy
  port :dat0_fifo6_wr_pvld => [:u_dat0_fifo6, :dat_fifo_wr_pvld]
  port :dat0_fifo6_wr_pd => [:u_dat0_fifo6, :dat_fifo_wr_pd]
  port :dat0_fifo6_rd_prdy => [:u_dat0_fifo6, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo6, :dat_fifo_rd_pvld] => :dat0_fifo6_rd_pvld
  port [:u_dat0_fifo6, :dat_fifo_rd_pd] => :dat0_fifo6_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo6, :pwrbus_ram_pd]

  instance :u_dat0_fifo7, NvNvdlaCdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo7, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo7, :nvdla_core_rstn]
  port [:u_dat0_fifo7, :dat_fifo_wr_prdy] => :dat0_fifo7_wr_prdy
  port :dat0_fifo7_wr_pvld => [:u_dat0_fifo7, :dat_fifo_wr_pvld]
  port :dat0_fifo7_wr_pd => [:u_dat0_fifo7, :dat_fifo_wr_pd]
  port :dat0_fifo7_rd_prdy => [:u_dat0_fifo7, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo7, :dat_fifo_rd_pvld] => :dat0_fifo7_rd_pvld
  port [:u_dat0_fifo7, :dat_fifo_rd_pd] => :dat0_fifo7_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo7, :pwrbus_ram_pd]

  instance :u_cmd_fifo, NvNvdlaCdpWdmaCmdFifo
  port :nvdla_core_clk => [:u_cmd_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cmd_fifo, :nvdla_core_rstn]
  port [:u_cmd_fifo, :cmd_fifo_wr_prdy] => :cmd_fifo_wr_prdy
  port :cmd_fifo_wr_pvld => [:u_cmd_fifo, :cmd_fifo_wr_pvld]
  port :cmd_fifo_wr_pd => [:u_cmd_fifo, :cmd_fifo_wr_pd]
  port :cmd_fifo_rd_prdy => [:u_cmd_fifo, :cmd_fifo_rd_prdy]
  port [:u_cmd_fifo, :cmd_fifo_rd_pvld] => :cmd_fifo_rd_pvld
  port [:u_cmd_fifo, :cmd_fifo_rd_pd] => :u_cmd_fifo_cmd_fifo_rd_pd
  port :pwrbus_ram_pd => [:u_cmd_fifo, :pwrbus_ram_pd]

  instance :NV_NVDLA_CDP_WDMA_wr, NvNvdlaDmaifWr
  port :nvdla_core_clk_orig => [:NV_NVDLA_CDP_WDMA_wr, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_CDP_WDMA_wr, :nvdla_core_rstn]
  port :reg2dp_dst_ram_type => [:NV_NVDLA_CDP_WDMA_wr, :reg2dp_dst_ram_type]
  port [:NV_NVDLA_CDP_WDMA_wr, :mcif_wr_req_pd] => :cdp2mcif_wr_req_pd
  port [:NV_NVDLA_CDP_WDMA_wr, :mcif_wr_req_valid] => :cdp2mcif_wr_req_valid
  port :cdp2mcif_wr_req_ready => [:NV_NVDLA_CDP_WDMA_wr, :mcif_wr_req_ready]
  port :mcif2cdp_wr_rsp_complete => [:NV_NVDLA_CDP_WDMA_wr, :mcif_wr_rsp_complete]
  port :dma_wr_req_pd => [:NV_NVDLA_CDP_WDMA_wr, :dmaif_wr_req_pd]
  port :dma_wr_req_vld => [:NV_NVDLA_CDP_WDMA_wr, :dmaif_wr_req_pvld]
  port [:NV_NVDLA_CDP_WDMA_wr, :dmaif_wr_req_prdy] => :dma_wr_req_rdy
  port [:NV_NVDLA_CDP_WDMA_wr, :dmaif_wr_rsp_complete] => :dma_wr_rsp_complete

  instance :u_intr_fifo, NvNvdlaCdpWdmaIntrFifo
  port :nvdla_core_clk_orig => [:u_intr_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_intr_fifo, :nvdla_core_rstn]
  port :intr_fifo_wr_pvld => [:u_intr_fifo, :intr_fifo_wr_pvld]
  port :intr_fifo_wr_pd => [:u_intr_fifo, :intr_fifo_wr_pd]
  port :intr_fifo_rd_prdy => [:u_intr_fifo, :intr_fifo_rd_prdy]
  port [:u_intr_fifo, :intr_fifo_rd_pvld] => :intr_fifo_rd_pvld
  port [:u_intr_fifo, :intr_fifo_rd_pd] => :intr_fifo_rd_pd
  port :pwrbus_ram_pd => [:u_intr_fifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { op_prcess: 0 } do
    op_prcess <= mux(op_load, lit(1, width: 1), mux(op_done, lit(0, width: 1), op_prcess))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdp_dp2wdma_ready: 1, skid_flop_cdp_dp2wdma_ready: 1 } do
    cdp_dp2wdma_ready <= skid_cdp_dp2wdma_ready
    skid_flop_cdp_dp2wdma_ready <= skid_cdp_dp2wdma_ready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_cdp_dp2wdma_valid: 0 } do
    skid_flop_cdp_dp2wdma_valid <= mux(skid_flop_cdp_dp2wdma_ready, cdp_dp2wdma_valid, skid_flop_cdp_dp2wdma_valid)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_cdp_dp2wdma_pd <= mux((skid_flop_cdp_dp2wdma_ready & cdp_dp2wdma_valid), cdp_dp2wdma_pd, skid_flop_cdp_dp2wdma_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_cdp_dp2wdma_valid: 0 } do
    pipe_skid_cdp_dp2wdma_valid <= mux(skid_cdp_dp2wdma_ready, skid_cdp_dp2wdma_valid, pipe_skid_cdp_dp2wdma_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_cdp_dp2wdma_pd <= mux((skid_cdp_dp2wdma_ready & skid_cdp_dp2wdma_valid), skid_cdp_dp2wdma_pd, pipe_skid_cdp_dp2wdma_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_beat_num_odd: 0 } do
    is_beat_num_odd <= mux((cmd_accept == lit(1, width: 1)), lit(0, width: 1), is_beat_num_odd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_en: 1, dat_en: 0 } do
    cmd_en <= mux((is_last_beat & dat_accept), lit(1, width: 1), mux(cmd_accept, lit(0, width: 1), cmd_en))
    dat_en <= mux((is_last_beat & dat_accept), lit(0, width: 1), mux(cmd_accept, lit(1, width: 1), dat_en))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg_cube_last: 0 } do
    reg_cube_last <= mux((cmd_accept == lit(1, width: 1)), is_cube_last, reg_cube_last)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_chn_size: 0 } do
    req_chn_size <= mux((cmd_accept == lit(1, width: 1)), cmd_fifo_rd_pos_c, req_chn_size)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { beat_cnt: 0 } do
    beat_cnt <= mux(cmd_accept, lit(0, width: 3), mux(dat_accept, (beat_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(3), beat_cnt))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_fifo_rd_pos_w_reg: 0 } do
    cmd_fifo_rd_pos_w_reg <= mux(((cmd_fifo_rd_pvld & cmd_fifo_rd_prdy) == lit(1, width: 1)), cmd_fifo_rd_pos_w[2..0], cmd_fifo_rd_pos_w_reg)
    _mon_cmd_fifo_rd_pos_w_reg_1 = mux(((cmd_fifo_rd_pvld & cmd_fifo_rd_prdy) == lit(1, width: 1)), cmd_fifo_rd_pos_w[3], mon_cmd_fifo_rd_pos_w_reg)
    mon_cmd_fifo_rd_pos_w_reg <= mux((~nvdla_core_rstn), mon_cmd_fifo_rd_pos_w_reg, _mon_cmd_fifo_rd_pos_w_reg_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_w: 0, mon_base_addr_w_c: 0 } do
    _base_addr_w_2 = mux((is_last_c & is_last_w), (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[63..0], base_addr_w)
    base_addr_w <= mux(op_load, reg2dp_base_addr, mux(cmd_accept, _base_addr_w_2, base_addr_w))
    _mon_base_addr_w_c_3 = mux((is_last_c & is_last_w), (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[64], mon_base_addr_w_c)
    mon_base_addr_w_c <= mux(op_load, mon_base_addr_w_c, mux(cmd_accept, _mon_base_addr_w_c_3, mon_base_addr_w_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_c: 0, mon_base_addr_c_c: 0 } do
    _base_addr_c_4 = mux(is_last_w, (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[63..0], (base_addr_c.resize(65) + cat(width_size_use, lit(0, width: 3)).resize(65)).resize(65)[63..0])
    base_addr_c <= mux(op_load, reg2dp_base_addr, mux(cmd_accept, mux(is_last_c, _base_addr_c_4, base_addr_c), base_addr_c))
    _mon_base_addr_c_c_5 = mux(is_last_w, (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[64], (base_addr_c.resize(65) + cat(width_size_use, lit(0, width: 3)).resize(65)).resize(65)[64])
    mon_base_addr_c_c <= mux(op_load, mon_base_addr_c_c, mux(cmd_accept, mux(is_last_c, _mon_base_addr_c_c_5, mon_base_addr_c_c), mon_base_addr_c_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dma_req_addr: 0, mon_dma_req_addr_c: 0 } do
    _dma_req_addr_6 = mux(is_last_w, (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[63..0], (base_addr_c.resize(65) + cat(width_size_use, lit(0, width: 3)).resize(65)).resize(65)[63..0])
    _dma_req_addr_7 = mux(is_last_c, _dma_req_addr_6, (dma_req_addr.resize(65) + reg2dp_surf_stride.resize(65)).resize(65)[63..0])
    dma_req_addr <= mux(op_load, reg2dp_base_addr, mux(cmd_accept, _dma_req_addr_7, dma_req_addr))
    _mon_dma_req_addr_c_8 = mux(is_last_w, (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[64], (base_addr_c.resize(65) + cat(width_size_use, lit(0, width: 3)).resize(65)).resize(65)[64])
    _mon_dma_req_addr_c_9 = mux(is_last_c, _mon_dma_req_addr_c_8, (dma_req_addr.resize(65) + reg2dp_surf_stride.resize(65)).resize(65)[64])
    mon_dma_req_addr_c <= mux(op_load, mon_dma_req_addr_c, mux(cmd_accept, _mon_dma_req_addr_c_9, mon_dma_req_addr_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stl_cnt_cur: 0 } do
    stl_cnt_cur <= mux(cnt_cen, stl_cnt_nxt[31..0], stl_cnt_cur)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { layer_flag: 0 } do
    layer_flag <= mux((cnt_clr == lit(1, width: 1)), (~layer_flag), layer_flag)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_perf_write_stall: 0 } do
    dp2reg_d0_perf_write_stall <= mux(((cnt_clr & (~layer_flag)) == lit(1, width: 1)), cdp_wr_stall_count, dp2reg_d0_perf_write_stall)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_perf_write_stall: 0 } do
    dp2reg_d1_perf_write_stall <= mux(((cnt_clr & layer_flag) == lit(1, width: 1)), cdp_wr_stall_count, dp2reg_d1_perf_write_stall)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdp2glb_done_intr_pd_lane_0: 0 } do
    cdp2glb_done_intr_pd_lane_0 <= ((intr_fifo_rd_pvld & intr_fifo_rd_prdy) & (intr_fifo_rd_pd.resize(32) == lit(0, width: 32)))
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdp2glb_done_intr_pd_lane_1: 0 } do
    cdp2glb_done_intr_pd_lane_1 <= ((intr_fifo_rd_pvld & intr_fifo_rd_prdy) & (intr_fifo_rd_pd.resize(32) == lit(1, width: 32)))
  end

  behavior do
    op_load <= (reg2dp_op_en & (~op_prcess))
    op_done <= ((reg_cube_last & is_last_beat) & dat_accept)
    dp2reg_done <= op_done
    skid_cdp_dp2wdma_valid <= mux(skid_flop_cdp_dp2wdma_ready, cdp_dp2wdma_valid, skid_flop_cdp_dp2wdma_valid)
    skid_cdp_dp2wdma_pd <= mux(skid_flop_cdp_dp2wdma_ready, cdp_dp2wdma_pd, skid_flop_cdp_dp2wdma_pd)
    skid_cdp_dp2wdma_ready <= (pipe_skid_cdp_dp2wdma_ready | (~pipe_skid_cdp_dp2wdma_valid))
    pipe_skid_cdp_dp2wdma_ready <= dp2wdma_rdy
    dp2wdma_vld <= pipe_skid_cdp_dp2wdma_valid
    dp2wdma_pd <= pipe_skid_cdp_dp2wdma_pd
    dp2wdma_data <= dp2wdma_pd[7..0]
    dp2wdma_pos_w <= dp2wdma_pd[11..8]
    dp2wdma_width <= dp2wdma_pd[15..12]
    dp2wdma_pos_c <= dp2wdma_pd[20..16]
    dp2wdma_b_sync <= dp2wdma_pd[21]
    dp2wdma_last_w <= dp2wdma_pd[22]
    dp2wdma_last_h <= dp2wdma_pd[23]
    dp2wdma_last_c <= dp2wdma_pd[24]
    dp2wdma_rdy <= (dp2wdma_vld & mux(dp2wdma_b_sync, (dat_fifo_wr_rdy & cmd_fifo_wr_prdy), dat_fifo_wr_rdy))
    dp2wdma_pos_w_bit0 <= lit(0, width: 1)
    _dat0_fifo0_wr_pvld_10 = ((((~dp2wdma_b_sync) | (dp2wdma_b_sync & cmd_fifo_wr_prdy)) & dp2wdma_vld) & (dp2wdma_pos_c.resize(32) == lit(0, width: 32)))
    dat0_fifo0_wr_pvld <= (_dat0_fifo0_wr_pvld_10 & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    dat0_fifo0_wr_pd <= dp2wdma_data
    dat0_fifo0_rd_prdy <= (dat0_rdy & lit(0, width: 32).ule(req_chn_size.resize(32)))
    _dat0_fifo1_wr_pvld_11 = ((((~dp2wdma_b_sync) | (dp2wdma_b_sync & cmd_fifo_wr_prdy)) & dp2wdma_vld) & (dp2wdma_pos_c.resize(32) == lit(1, width: 32)))
    dat0_fifo1_wr_pvld <= (_dat0_fifo1_wr_pvld_11 & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    dat0_fifo1_wr_pd <= dp2wdma_data
    dat0_fifo1_rd_prdy <= (dat0_rdy & lit(1, width: 32).ule(req_chn_size.resize(32)))
    _dat0_fifo2_wr_pvld_12 = ((((~dp2wdma_b_sync) | (dp2wdma_b_sync & cmd_fifo_wr_prdy)) & dp2wdma_vld) & (dp2wdma_pos_c.resize(32) == lit(2, width: 32)))
    dat0_fifo2_wr_pvld <= (_dat0_fifo2_wr_pvld_12 & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    dat0_fifo2_wr_pd <= dp2wdma_data
    dat0_fifo2_rd_prdy <= (dat0_rdy & lit(2, width: 32).ule(req_chn_size.resize(32)))
    _dat0_fifo3_wr_pvld_13 = ((((~dp2wdma_b_sync) | (dp2wdma_b_sync & cmd_fifo_wr_prdy)) & dp2wdma_vld) & (dp2wdma_pos_c.resize(32) == lit(3, width: 32)))
    dat0_fifo3_wr_pvld <= (_dat0_fifo3_wr_pvld_13 & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    dat0_fifo3_wr_pd <= dp2wdma_data
    dat0_fifo3_rd_prdy <= (dat0_rdy & lit(3, width: 32).ule(req_chn_size.resize(32)))
    _dat0_fifo4_wr_pvld_14 = ((((~dp2wdma_b_sync) | (dp2wdma_b_sync & cmd_fifo_wr_prdy)) & dp2wdma_vld) & (dp2wdma_pos_c.resize(32) == lit(4, width: 32)))
    dat0_fifo4_wr_pvld <= (_dat0_fifo4_wr_pvld_14 & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    dat0_fifo4_wr_pd <= dp2wdma_data
    dat0_fifo4_rd_prdy <= (dat0_rdy & lit(4, width: 32).ule(req_chn_size.resize(32)))
    _dat0_fifo5_wr_pvld_15 = ((((~dp2wdma_b_sync) | (dp2wdma_b_sync & cmd_fifo_wr_prdy)) & dp2wdma_vld) & (dp2wdma_pos_c.resize(32) == lit(5, width: 32)))
    dat0_fifo5_wr_pvld <= (_dat0_fifo5_wr_pvld_15 & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    dat0_fifo5_wr_pd <= dp2wdma_data
    dat0_fifo5_rd_prdy <= (dat0_rdy & lit(5, width: 32).ule(req_chn_size.resize(32)))
    _dat0_fifo6_wr_pvld_16 = ((((~dp2wdma_b_sync) | (dp2wdma_b_sync & cmd_fifo_wr_prdy)) & dp2wdma_vld) & (dp2wdma_pos_c.resize(32) == lit(6, width: 32)))
    dat0_fifo6_wr_pvld <= (_dat0_fifo6_wr_pvld_16 & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    dat0_fifo6_wr_pd <= dp2wdma_data
    dat0_fifo6_rd_prdy <= (dat0_rdy & lit(6, width: 32).ule(req_chn_size.resize(32)))
    _dat0_fifo7_wr_pvld_17 = ((((~dp2wdma_b_sync) | (dp2wdma_b_sync & cmd_fifo_wr_prdy)) & dp2wdma_vld) & (dp2wdma_pos_c.resize(32) == lit(7, width: 32)))
    dat0_fifo7_wr_pvld <= (_dat0_fifo7_wr_pvld_17 & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    dat0_fifo7_wr_pd <= dp2wdma_data
    dat0_fifo7_rd_prdy <= (dat0_rdy & lit(7, width: 32).ule(req_chn_size.resize(32)))
    _dat_fifo_wr_rdy_18 = ((dat0_fifo0_wr_prdy & (dp2wdma_pos_c.resize(32) == lit(0, width: 32))) & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    _dat_fifo_wr_rdy_19 = ((dat0_fifo1_wr_prdy & (dp2wdma_pos_c.resize(32) == lit(1, width: 32))) & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    _dat_fifo_wr_rdy_20 = ((dat0_fifo2_wr_prdy & (dp2wdma_pos_c.resize(32) == lit(2, width: 32))) & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    _dat_fifo_wr_rdy_21 = ((dat0_fifo3_wr_prdy & (dp2wdma_pos_c.resize(32) == lit(3, width: 32))) & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    _dat_fifo_wr_rdy_22 = ((dat0_fifo4_wr_prdy & (dp2wdma_pos_c.resize(32) == lit(4, width: 32))) & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    _dat_fifo_wr_rdy_23 = ((((_dat_fifo_wr_rdy_18 | _dat_fifo_wr_rdy_19) | _dat_fifo_wr_rdy_20) | _dat_fifo_wr_rdy_21) | _dat_fifo_wr_rdy_22)
    _dat_fifo_wr_rdy_24 = ((dat0_fifo5_wr_prdy & (dp2wdma_pos_c.resize(32) == lit(5, width: 32))) & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    _dat_fifo_wr_rdy_25 = ((dat0_fifo6_wr_prdy & (dp2wdma_pos_c.resize(32) == lit(6, width: 32))) & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    _dat_fifo_wr_rdy_26 = ((dat0_fifo7_wr_prdy & (dp2wdma_pos_c.resize(32) == lit(7, width: 32))) & (dp2wdma_pos_w_bit0.resize(32) == lit(0, width: 32)))
    dat_fifo_wr_rdy <= (((_dat_fifo_wr_rdy_23 | _dat_fifo_wr_rdy_24) | _dat_fifo_wr_rdy_25) | _dat_fifo_wr_rdy_26)
    _dat0_fifo_rd_pvld_27 = ((((dat0_fifo0_rd_pvld & dat0_fifo1_rd_pvld) & dat0_fifo2_rd_pvld) & dat0_fifo3_rd_pvld) & dat0_fifo4_rd_pvld)
    dat0_fifo_rd_pvld <= (((_dat0_fifo_rd_pvld_27 & dat0_fifo5_rd_pvld) & dat0_fifo6_rd_pvld) & dat0_fifo7_rd_pvld)
    dat0_data <= cat(
      dat0_fifo7_rd_pd, dat0_fifo6_rd_pd, dat0_fifo5_rd_pd, dat0_fifo4_rd_pd, dat0_fifo3_rd_pd,
      dat0_fifo2_rd_pd, dat0_fifo1_rd_pd, dat0_fifo0_rd_pd
    )
    dat_data <= dat0_data
    cmd_fifo_wr_pvld <= ((dp2wdma_vld & (dp2wdma_b_sync & (dp2wdma_pos_c.resize(32) == lit(7, width: 32)))) & dat_fifo_wr_rdy)
    cmd_fifo_wr_pd <= dp2wdma_cmd_pd
    cmd_fifo_rd_prdy <= (cmd_en & cmd_rdy)
    cmd_fifo_rd_pos_w <= cmd_fifo_rd_pd[3..0]
    cmd_fifo_rd_width <= cmd_fifo_rd_pd[7..4]
    cmd_fifo_rd_pos_c <= cmd_fifo_rd_pd[12..8]
    cmd_fifo_rd_b_sync <= cmd_fifo_rd_pd[13]
    cmd_fifo_rd_last_w <= cmd_fifo_rd_pd[14]
    cmd_fifo_rd_last_h <= cmd_fifo_rd_pd[15]
    cmd_fifo_rd_last_c <= cmd_fifo_rd_pd[16]
    cmd_fifo_rd_b_sync_NC <= cmd_fifo_rd_b_sync
    is_last_w <= cmd_fifo_rd_last_w
    is_last_h <= cmd_fifo_rd_last_h
    is_last_c <= cmd_fifo_rd_last_c
    is_cube_last <= ((is_last_w & is_last_h) & is_last_c)
    cmd_vld <= (cmd_en & cmd_fifo_rd_pvld)
    cmd_rdy <= dma_wr_req_rdy
    cmd_accept <= (cmd_vld & cmd_rdy)
    dat0_vld <= ((dat_en & dat0_fifo_rd_pvld) & (~(is_last_beat & (is_beat_num_odd.resize(32) < lit(0, width: 32)))))
    dat0_rdy <= ((dat_en & dat_rdy) & (~(is_last_beat & (is_beat_num_odd.resize(32) < lit(0, width: 32)))))
    dat_vld <= (dat_en & dat0_vld)
    dat_rdy <= (dat_en & dma_wr_req_rdy)
    dat_accept <= (dat_vld & dat_rdy)
    width_size <= cmd_fifo_rd_pos_w
    is_last_beat <= (beat_cnt == cmd_fifo_rd_pos_w_reg)
    reg2dp_base_addr <= cat(reg2dp_dst_base_addr_high, reg2dp_dst_base_addr_low)
    reg2dp_line_stride <= reg2dp_dst_line_stride
    reg2dp_surf_stride <= reg2dp_dst_surface_stride
    width_size_use <= (width_size.resize(32) + lit(1, width: 32)).resize(32).resize(4)
    dma_wr_cmd_vld <= cmd_vld
    dma_wr_cmd_addr <= dma_req_addr
    dma_wr_cmd_size <= cat(lit(0, width: 1).replicate(9), cmd_fifo_rd_pos_w)
    dma_wr_cmd_require_ack <= is_cube_last
    dma_wr_dat_vld <= dat_vld
    dma_wr_dat_data <= dat_data
    dma_wr_dat_mask <= lit(1, width: 1)
    dma_wr_req_vld <= (dma_wr_cmd_vld | dma_wr_dat_vld)
    _dma_wr_req_pd_28 = mux(cmd_en, cat(lit(0, width: 1).replicate(20), dma_wr_cmd_pd), cat(lit(0, width: 1), dma_wr_dat_pd))
    dma_wr_req_pd <= cat((~cmd_en), _dma_wr_req_pd_28[64..0])
    cnt_inc <= lit(1, width: 1)
    cnt_clr <= op_done
    cnt_cen <= ((reg2dp_dma_en == lit(1, width: 1)) & (dma_wr_req_vld & (~dma_wr_req_rdy)))
    cdp_wr_stall_count_dec <= lit(0, width: 1)
    stl_adv <= (cnt_inc ^ cdp_wr_stall_count_dec)
    stl_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)
    stl_cnt_inc <= (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    stl_cnt_dec <= (stl_cnt_cur.resize(34) - lit(1, width: 34))
    _stl_cnt_mod_29 = mux(((~cnt_inc) & cdp_wr_stall_count_dec), (stl_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_mod <= mux((cnt_inc & (~cdp_wr_stall_count_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_29)
    _stl_cnt_new_30 = mux((cnt_inc & (~cdp_wr_stall_count_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_29)
    stl_cnt_new <= mux(stl_adv, _stl_cnt_new_30, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_nxt <= mux(cnt_clr, lit(0, width: 34), mux(stl_adv, _stl_cnt_new_30, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)))
    cdp_wr_stall_count <= stl_cnt_cur
    intr_fifo_wr_pd <= reg2dp_interrupt_ptr
    intr_fifo_wr_pvld <= op_done
    intr_fifo_rd_prdy <= dma_wr_rsp_complete
    cmd_fifo_rd_pd <= u_cmd_fifo_cmd_fifo_rd_pd
    cdp2glb_done_intr_pd <= cat(cdp2glb_done_intr_pd_lane_1, cdp2glb_done_intr_pd_lane_0)
    dp2wdma_cmd_pd <= cat(
      dp2wdma_last_c, dp2wdma_last_h, dp2wdma_last_w, dp2wdma_b_sync, dp2wdma_pos_c, dp2wdma_width,
      dp2wdma_pos_w
    )
    dma_wr_cmd_pd_31_0 <= dma_wr_cmd_addr[31..0]
    dma_wr_cmd_pd <= cat(dma_wr_cmd_require_ack, dma_wr_cmd_size, dma_wr_cmd_pd_31_0)
    dma_wr_dat_pd <= cat(dma_wr_dat_mask, dma_wr_dat_data)
  end
end
