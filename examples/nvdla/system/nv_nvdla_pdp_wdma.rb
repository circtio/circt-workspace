# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_wdma.v:2 (fixed configuration)
class NvNvdlaPdpWdma < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_wdma"
  end

  input :nvdla_core_clk
  input :nvdla_core_clk_orig
  input :nvdla_core_rstn
  input :mcif2pdp_wr_rsp_complete
  input :pdp2mcif_wr_req_ready
  input :pdp_dp2wdma_pd, width: 8
  input :pdp_dp2wdma_valid
  input :pwrbus_ram_pd, width: 32
  input :rdma2wdma_done
  input :reg2dp_cube_out_channel, width: 13
  input :reg2dp_cube_out_height, width: 13
  input :reg2dp_cube_out_width, width: 13
  input :reg2dp_dma_en
  input :reg2dp_dst_base_addr_high, width: 32
  input :reg2dp_dst_base_addr_low, width: 32
  input :reg2dp_dst_line_stride, width: 32
  input :reg2dp_dst_ram_type
  input :reg2dp_dst_surface_stride, width: 32
  input :reg2dp_flying_mode
  input :reg2dp_interrupt_ptr
  input :reg2dp_op_en
  input :reg2dp_partial_width_out_first, width: 10
  input :reg2dp_partial_width_out_last, width: 10
  input :reg2dp_partial_width_out_mid, width: 10
  input :reg2dp_split_num, width: 8
  output :dp2reg_d0_perf_write_stall, width: 32
  output :dp2reg_d1_perf_write_stall, width: 32
  output :dp2reg_done
  output :pdp2glb_done_intr_pd, width: 2
  output :pdp2mcif_wr_req_pd, width: 66
  output :pdp2mcif_wr_req_valid
  output :pdp_dp2wdma_ready

  wire :ack_bot_id
  wire :ack_bot_vld
  wire :ack_top_id
  wire :ack_top_vld
  wire :cmd_en
  wire :cmd_fifo_rd_size_use, width: 13
  wire :count_w, width: 13
  wire :cv_dma_wr_rsp_complete
  wire :cv_pending
  wire :dat0_fifo_rd_pvld
  wire :dat1_fifo_rd_pvld
  wire :dat_en
  wire :dma_wr_req_pd, width: 66
  wire :dma_wr_rsp_complete
  wire :intp_waiting_rdma
  wire :layer_flag
  wire :mc_dma_wr_rsp_complete
  wire :mc_pending
  wire :mcif2pdp_wr_rsp_complete_d1
  wire :op_prcess
  wire :pdp2glb_done_intr_pd_lane_0
  wire :pdp2glb_done_intr_pd_lane_1
  wire :pdp_wr_stall_count, width: 32
  wire :reading_done_flag
  wire :reg_cube_last
  wire :reg_lenb, width: 5
  wire :reg_size, width: 13
  wire :stl_adv
  wire :stl_cnt_cur, width: 32
  wire :stl_cnt_dec, width: 34
  wire :stl_cnt_ext, width: 34
  wire :stl_cnt_inc, width: 34
  wire :stl_cnt_mod, width: 34
  wire :stl_cnt_new, width: 34
  wire :stl_cnt_nxt, width: 34
  wire :waiting_rdma
  wire :wdma_done
  wire :wdma_done_d1
  wire :ack_bot_rdy
  wire :ack_raw_id
  wire :ack_raw_rdy
  wire :ack_raw_vld
  wire :ack_top_rdy
  wire :cmd_fifo_rd_addr, width: 64
  wire :cmd_fifo_rd_cube_end
  wire :cmd_fifo_rd_pd, width: 80
  wire :cmd_fifo_rd_prdy
  wire :cmd_fifo_rd_pvld
  wire :cmd_fifo_rd_size, width: 13
  wire :cnt_cen
  wire :cnt_clr
  wire :cnt_inc
  wire :dat0_data, width: 64
  wire :dat0_fifo0_rd_pd, width: 8
  wire :dat0_fifo0_rd_prdy
  wire :dat0_fifo0_rd_pvld
  wire :dat0_fifo1_rd_pd, width: 8
  wire :dat0_fifo1_rd_prdy
  wire :dat0_fifo1_rd_pvld
  wire :dat0_fifo2_rd_pd, width: 8
  wire :dat0_fifo2_rd_prdy
  wire :dat0_fifo2_rd_pvld
  wire :dat0_fifo3_rd_pd, width: 8
  wire :dat0_fifo3_rd_prdy
  wire :dat0_fifo3_rd_pvld
  wire :dat0_fifo4_rd_pd, width: 8
  wire :dat0_fifo4_rd_prdy
  wire :dat0_fifo4_rd_pvld
  wire :dat0_fifo5_rd_pd, width: 8
  wire :dat0_fifo5_rd_prdy
  wire :dat0_fifo5_rd_pvld
  wire :dat0_fifo6_rd_pd, width: 8
  wire :dat0_fifo6_rd_prdy
  wire :dat0_fifo6_rd_pvld
  wire :dat0_fifo7_rd_pd, width: 8
  wire :dat0_fifo7_rd_prdy
  wire :dat0_fifo7_rd_pvld
  wire :dat_accept
  wire :dat_data, width: 64
  wire :dat_fifo_rd_last_pvld
  wire :dat_rdy
  wire :dma_wr_cmd_accept
  wire :dma_wr_cmd_addr, width: 64
  wire :dma_wr_cmd_pd, width: 46
  wire :dma_wr_cmd_require_ack
  wire :dma_wr_cmd_size, width: 23
  wire :dma_wr_cmd_vld
  wire :dma_wr_dat_data, width: 64
  wire :dma_wr_dat_mask, width: 2
  wire :dma_wr_dat_pd, width: 65
  wire :dma_wr_dat_vld
  wire :dma_wr_req_rdy
  wire :dma_wr_req_type
  wire :dma_wr_req_vld
  wire :dp2wdma_rdy
  wire :intr_fifo_rd_pd
  wire :intr_fifo_rd_prdy
  wire :intr_fifo_rd_pvld
  wire :intr_fifo_wr_pd
  wire :intr_fifo_wr_pvld
  wire :is_last_beat
  wire :is_size_odd
  wire :off_fly_en
  wire :on_fly_en
  wire :op_done
  wire :op_load
  wire :pdp_wr_stall_count_dec
  wire :releasing
  wire :require_ack
  wire :wr_req_rdyi
  wire :pdp_dp2wdma_ready_ff
  wire :skid_flop_pdp_dp2wdma_ready_ff
  wire :skid_flop_pdp_dp2wdma_valid
  wire :skid_flop_pdp_dp2wdma_pd, width: 8
  wire :pipe_skid_pdp_dp2wdma_valid
  wire :pipe_skid_pdp_dp2wdma_pd, width: 8
  wire :skid_pdp_dp2wdma_valid
  wire :skid_pdp_dp2wdma_pd, width: 8
  wire :skid_pdp_dp2wdma_ready_ff
  wire :pipe_skid_pdp_dp2wdma_ready_ff
  wire :dp2wdma_vld
  wire :dp2wdma_pd, width: 8
  wire :atomm_invld
  wire :u_cmd_cmd_fifo_rd_pd, width: 80
  wire :dma_wr_cmd_pd_31_0, width: 32
  wire :dma_wr_cmd_pd_44_32, width: 13
  wire :dma_wr_dat_pd_64_64

  instance :u_dat, NvNvdlaPdpWdmaDat
  port :nvdla_core_clk => [:u_dat, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat, :nvdla_core_rstn]
  port :dp2wdma_pd => [:u_dat, :dp2wdma_pd]
  port :dp2wdma_vld => [:u_dat, :dp2wdma_vld]
  port :op_load => [:u_dat, :op_load]
  port :pwrbus_ram_pd => [:u_dat, :pwrbus_ram_pd]
  port :reg2dp_cube_out_channel => [:u_dat, :reg2dp_cube_out_channel]
  port :reg2dp_cube_out_height => [:u_dat, :reg2dp_cube_out_height]
  port :reg2dp_cube_out_width => [:u_dat, :reg2dp_cube_out_width]
  port :reg2dp_partial_width_out_first => [:u_dat, :reg2dp_partial_width_out_first]
  port :reg2dp_partial_width_out_last => [:u_dat, :reg2dp_partial_width_out_last]
  port :reg2dp_partial_width_out_mid => [:u_dat, :reg2dp_partial_width_out_mid]
  port :reg2dp_split_num => [:u_dat, :reg2dp_split_num]
  port :wdma_done => [:u_dat, :wdma_done]
  port [:u_dat, :dat0_fifo0_rd_pd] => :dat0_fifo0_rd_pd
  port :dat0_fifo0_rd_prdy => [:u_dat, :dat0_fifo0_rd_prdy]
  port [:u_dat, :dat0_fifo0_rd_pvld] => :dat0_fifo0_rd_pvld
  port [:u_dat, :dat0_fifo1_rd_pd] => :dat0_fifo1_rd_pd
  port :dat0_fifo1_rd_prdy => [:u_dat, :dat0_fifo1_rd_prdy]
  port [:u_dat, :dat0_fifo1_rd_pvld] => :dat0_fifo1_rd_pvld
  port [:u_dat, :dat0_fifo2_rd_pd] => :dat0_fifo2_rd_pd
  port :dat0_fifo2_rd_prdy => [:u_dat, :dat0_fifo2_rd_prdy]
  port [:u_dat, :dat0_fifo2_rd_pvld] => :dat0_fifo2_rd_pvld
  port [:u_dat, :dat0_fifo3_rd_pd] => :dat0_fifo3_rd_pd
  port :dat0_fifo3_rd_prdy => [:u_dat, :dat0_fifo3_rd_prdy]
  port [:u_dat, :dat0_fifo3_rd_pvld] => :dat0_fifo3_rd_pvld
  port [:u_dat, :dat0_fifo4_rd_pd] => :dat0_fifo4_rd_pd
  port :dat0_fifo4_rd_prdy => [:u_dat, :dat0_fifo4_rd_prdy]
  port [:u_dat, :dat0_fifo4_rd_pvld] => :dat0_fifo4_rd_pvld
  port [:u_dat, :dat0_fifo5_rd_pd] => :dat0_fifo5_rd_pd
  port :dat0_fifo5_rd_prdy => [:u_dat, :dat0_fifo5_rd_prdy]
  port [:u_dat, :dat0_fifo5_rd_pvld] => :dat0_fifo5_rd_pvld
  port [:u_dat, :dat0_fifo6_rd_pd] => :dat0_fifo6_rd_pd
  port :dat0_fifo6_rd_prdy => [:u_dat, :dat0_fifo6_rd_prdy]
  port [:u_dat, :dat0_fifo6_rd_pvld] => :dat0_fifo6_rd_pvld
  port [:u_dat, :dat0_fifo7_rd_pd] => :dat0_fifo7_rd_pd
  port :dat0_fifo7_rd_prdy => [:u_dat, :dat0_fifo7_rd_prdy]
  port [:u_dat, :dat0_fifo7_rd_pvld] => :dat0_fifo7_rd_pvld
  port [:u_dat, :dp2wdma_rdy] => :dp2wdma_rdy

  instance :u_cmd, NvNvdlaPdpWdmaCmd
  port :nvdla_core_clk => [:u_cmd, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cmd, :nvdla_core_rstn]
  port :cmd_fifo_rd_prdy => [:u_cmd, :cmd_fifo_rd_prdy]
  port :op_load => [:u_cmd, :op_load]
  port :pwrbus_ram_pd => [:u_cmd, :pwrbus_ram_pd]
  port :reg2dp_cube_out_channel => [:u_cmd, :reg2dp_cube_out_channel]
  port :reg2dp_cube_out_height => [:u_cmd, :reg2dp_cube_out_height]
  port :reg2dp_cube_out_width => [:u_cmd, :reg2dp_cube_out_width]
  port :reg2dp_dst_base_addr_high => [:u_cmd, :reg2dp_dst_base_addr_high]
  port :reg2dp_dst_base_addr_low => [:u_cmd, :reg2dp_dst_base_addr_low]
  port :reg2dp_dst_line_stride => [:u_cmd, :reg2dp_dst_line_stride]
  port :reg2dp_dst_surface_stride => [:u_cmd, :reg2dp_dst_surface_stride]
  port :reg2dp_partial_width_out_first => [:u_cmd, :reg2dp_partial_width_out_first]
  port :reg2dp_partial_width_out_last => [:u_cmd, :reg2dp_partial_width_out_last]
  port :reg2dp_partial_width_out_mid => [:u_cmd, :reg2dp_partial_width_out_mid]
  port :reg2dp_split_num => [:u_cmd, :reg2dp_split_num]
  port [:u_cmd, :cmd_fifo_rd_pd] => :u_cmd_cmd_fifo_rd_pd
  port [:u_cmd, :cmd_fifo_rd_pvld] => :cmd_fifo_rd_pvld

  instance :NV_NVDLA_PDP_WDMA_wr, NvNvdlaDmaifWr
  port :nvdla_core_clk_orig => [:NV_NVDLA_PDP_WDMA_wr, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_PDP_WDMA_wr, :nvdla_core_rstn]
  port :reg2dp_dst_ram_type => [:NV_NVDLA_PDP_WDMA_wr, :reg2dp_dst_ram_type]
  port [:NV_NVDLA_PDP_WDMA_wr, :mcif_wr_req_pd] => :pdp2mcif_wr_req_pd
  port [:NV_NVDLA_PDP_WDMA_wr, :mcif_wr_req_valid] => :pdp2mcif_wr_req_valid
  port :pdp2mcif_wr_req_ready => [:NV_NVDLA_PDP_WDMA_wr, :mcif_wr_req_ready]
  port :mcif2pdp_wr_rsp_complete => [:NV_NVDLA_PDP_WDMA_wr, :mcif_wr_rsp_complete]
  port :dma_wr_req_pd => [:NV_NVDLA_PDP_WDMA_wr, :dmaif_wr_req_pd]
  port :dma_wr_req_vld => [:NV_NVDLA_PDP_WDMA_wr, :dmaif_wr_req_pvld]
  port [:NV_NVDLA_PDP_WDMA_wr, :dmaif_wr_req_prdy] => :dma_wr_req_rdy
  port [:NV_NVDLA_PDP_WDMA_wr, :dmaif_wr_rsp_complete] => :dma_wr_rsp_complete

  instance :u_intr_fifo, NvNvdlaPdpWdmaIntrFifo
  port :nvdla_core_clk_orig => [:u_intr_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_intr_fifo, :nvdla_core_rstn]
  port :intr_fifo_wr_pvld => [:u_intr_fifo, :intr_fifo_wr_pvld]
  port :intr_fifo_wr_pd => [:u_intr_fifo, :intr_fifo_wr_pd]
  port :intr_fifo_rd_prdy => [:u_intr_fifo, :intr_fifo_rd_prdy]
  port [:u_intr_fifo, :intr_fifo_rd_pvld] => :intr_fifo_rd_pvld
  port [:u_intr_fifo, :intr_fifo_rd_pd] => :intr_fifo_rd_pd
  port :pwrbus_ram_pd => [:u_intr_fifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reading_done_flag: 0 } do
    _reading_done_flag_1 = mux((op_load & on_fly_en), lit(1, width: 1), mux((op_load & off_fly_en), lit(0, width: 1), reading_done_flag))
    reading_done_flag <= mux(op_done, lit(0, width: 1), mux((rdma2wdma_done & off_fly_en), lit(1, width: 1), _reading_done_flag_1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { waiting_rdma: 0 } do
    waiting_rdma <= mux((op_done & (~reading_done_flag)), lit(1, width: 1), mux(reading_done_flag, lit(0, width: 1), waiting_rdma))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wdma_done: 0 } do
    wdma_done <= mux((op_done & reading_done_flag), lit(1, width: 1), (waiting_rdma & reading_done_flag))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { op_prcess: 0 } do
    op_prcess <= mux(op_load, lit(1, width: 1), mux(wdma_done, lit(0, width: 1), op_prcess))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_dp2wdma_ready_ff: 1, skid_flop_pdp_dp2wdma_ready_ff: 1 } do
    pdp_dp2wdma_ready_ff <= skid_pdp_dp2wdma_ready_ff
    skid_flop_pdp_dp2wdma_ready_ff <= skid_pdp_dp2wdma_ready_ff
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_pdp_dp2wdma_valid: 0 } do
    skid_flop_pdp_dp2wdma_valid <= mux(skid_flop_pdp_dp2wdma_ready_ff, pdp_dp2wdma_valid, skid_flop_pdp_dp2wdma_valid)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_pdp_dp2wdma_pd <= mux((skid_flop_pdp_dp2wdma_ready_ff & pdp_dp2wdma_valid), pdp_dp2wdma_pd, skid_flop_pdp_dp2wdma_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_pdp_dp2wdma_valid: 0 } do
    pipe_skid_pdp_dp2wdma_valid <= mux(skid_pdp_dp2wdma_ready_ff, skid_pdp_dp2wdma_valid, pipe_skid_pdp_dp2wdma_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_pdp_dp2wdma_pd <= mux((skid_pdp_dp2wdma_ready_ff & skid_pdp_dp2wdma_valid), skid_pdp_dp2wdma_pd, pipe_skid_pdp_dp2wdma_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg_lenb: 0 } do
    reg_lenb <= mux((dma_wr_cmd_accept == lit(1, width: 1)), lit(7, width: 5), reg_lenb)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg_size: 0 } do
    reg_size <= mux((dma_wr_cmd_accept == lit(1, width: 1)), cmd_fifo_rd_size, reg_size)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg_cube_last: 0 } do
    reg_cube_last <= mux((dma_wr_cmd_accept == lit(1, width: 1)), cmd_fifo_rd_cube_end, reg_cube_last)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_w: 0 } do
    count_w <= mux(dma_wr_cmd_accept, lit(0, width: 13), mux(dat_accept, (count_w.resize(32) + lit(1, width: 32)).resize(32).resize(13), count_w))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_en: 1, dat_en: 0 } do
    cmd_en <= mux((is_last_beat & dat_accept), lit(1, width: 1), mux(dma_wr_cmd_accept, lit(0, width: 1), cmd_en))
    dat_en <= mux((is_last_beat & dat_accept), lit(0, width: 1), mux(dma_wr_cmd_accept, lit(1, width: 1), dat_en))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_fifo_rd_size_use: 0 } do
    cmd_fifo_rd_size_use <= case_expr((cmd_fifo_rd_pvld & cmd_fifo_rd_prdy), {
      1 => cmd_fifo_rd_size,
      0 => cmd_fifo_rd_size_use
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stl_cnt_cur: 0 } do
    stl_cnt_cur <= mux(cnt_cen, stl_cnt_nxt[31..0], stl_cnt_cur)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { layer_flag: 0 } do
    layer_flag <= case_expr(cnt_clr, {
      1 => (~layer_flag),
      0 => layer_flag
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_perf_write_stall: 0 } do
    dp2reg_d0_perf_write_stall <= case_expr((cnt_clr & (~layer_flag)), {
      1 => pdp_wr_stall_count,
      0 => dp2reg_d0_perf_write_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_perf_write_stall: 0 } do
    dp2reg_d1_perf_write_stall <= case_expr((cnt_clr & layer_flag), {
      1 => pdp_wr_stall_count,
      0 => dp2reg_d1_perf_write_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wdma_done_d1: 0 } do
    wdma_done_d1 <= wdma_done
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { intp_waiting_rdma: 0 } do
    intp_waiting_rdma <= mux((dma_wr_rsp_complete & waiting_rdma), lit(1, width: 1), mux(wdma_done_d1, lit(0, width: 1), intp_waiting_rdma))
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp2glb_done_intr_pd_lane_0: 0 } do
    pdp2glb_done_intr_pd_lane_0 <= ((intr_fifo_rd_pvld & intr_fifo_rd_prdy) & (intr_fifo_rd_pd.resize(32) == lit(0, width: 32)))
  end

  sequential clock: :nvdla_core_clk_orig, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp2glb_done_intr_pd_lane_1: 0 } do
    pdp2glb_done_intr_pd_lane_1 <= ((intr_fifo_rd_pvld & intr_fifo_rd_prdy) & (intr_fifo_rd_pd.resize(32) == lit(1, width: 32)))
  end

  behavior do
    on_fly_en <= (reg2dp_flying_mode == lit(0, width: 1))
    off_fly_en <= (reg2dp_flying_mode == lit(1, width: 1))
    op_load <= (reg2dp_op_en & (~op_prcess))
    op_done <= ((reg_cube_last & is_last_beat) & dat_accept)
    dp2reg_done <= wdma_done
    skid_pdp_dp2wdma_valid <= mux(skid_flop_pdp_dp2wdma_ready_ff, pdp_dp2wdma_valid, skid_flop_pdp_dp2wdma_valid)
    skid_pdp_dp2wdma_pd <= mux(skid_flop_pdp_dp2wdma_ready_ff, pdp_dp2wdma_pd, skid_flop_pdp_dp2wdma_pd)
    skid_pdp_dp2wdma_ready_ff <= (pipe_skid_pdp_dp2wdma_ready_ff | (~pipe_skid_pdp_dp2wdma_valid))
    pipe_skid_pdp_dp2wdma_ready_ff <= dp2wdma_rdy
    dp2wdma_vld <= pipe_skid_pdp_dp2wdma_valid
    dp2wdma_pd <= pipe_skid_pdp_dp2wdma_pd
    pdp_dp2wdma_ready <= pdp_dp2wdma_ready_ff
    dat0_fifo_rd_pvld <= case_expr(reg_lenb, {
      0 => dat0_fifo0_rd_pvld,
      1 => dat0_fifo1_rd_pvld,
      2 => dat0_fifo2_rd_pvld,
      3 => dat0_fifo3_rd_pvld,
      4 => dat0_fifo4_rd_pvld,
      5 => dat0_fifo5_rd_pvld,
      6 => dat0_fifo6_rd_pvld,
      7 => dat0_fifo7_rd_pvld
    }, default: lit(0, width: 1), width: 1)
    dat0_fifo0_rd_prdy <= mux((atomm_invld & is_last_beat), lit(0, width: 1), (dat_rdy & dat_fifo_rd_last_pvld))
    dat0_fifo1_rd_prdy <= mux((atomm_invld & is_last_beat), lit(0, width: 1), (dat_rdy & dat_fifo_rd_last_pvld))
    dat0_fifo2_rd_prdy <= mux((atomm_invld & is_last_beat), lit(0, width: 1), (dat_rdy & dat_fifo_rd_last_pvld))
    dat0_fifo3_rd_prdy <= mux((atomm_invld & is_last_beat), lit(0, width: 1), (dat_rdy & dat_fifo_rd_last_pvld))
    dat0_fifo4_rd_prdy <= mux((atomm_invld & is_last_beat), lit(0, width: 1), (dat_rdy & dat_fifo_rd_last_pvld))
    dat0_fifo5_rd_prdy <= mux((atomm_invld & is_last_beat), lit(0, width: 1), (dat_rdy & dat_fifo_rd_last_pvld))
    dat0_fifo6_rd_prdy <= mux((atomm_invld & is_last_beat), lit(0, width: 1), (dat_rdy & dat_fifo_rd_last_pvld))
    dat0_fifo7_rd_prdy <= mux((atomm_invld & is_last_beat), lit(0, width: 1), (dat_rdy & dat_fifo_rd_last_pvld))
    atomm_invld <= lit(0, width: 1)
    dat_fifo_rd_last_pvld <= dat0_fifo_rd_pvld
    dat0_data <= cat(
      dat0_fifo7_rd_pd, dat0_fifo6_rd_pd, dat0_fifo5_rd_pd, dat0_fifo4_rd_pd, dat0_fifo3_rd_pd,
      dat0_fifo2_rd_pd, dat0_fifo1_rd_pd, dat0_fifo0_rd_pd
    )
    dat_data <= dat0_data
    cmd_fifo_rd_prdy <= (cmd_en & dma_wr_req_rdy)
    cmd_fifo_rd_addr <= cmd_fifo_rd_pd[63..0]
    cmd_fifo_rd_size <= cmd_fifo_rd_pd[76..64]
    cmd_fifo_rd_cube_end <= cmd_fifo_rd_pd[79]
    dma_wr_cmd_vld <= (cmd_en & cmd_fifo_rd_pvld)
    dma_wr_cmd_accept <= (dma_wr_cmd_vld & dma_wr_req_rdy)
    dma_wr_dat_vld <= (dat_en & dat_fifo_rd_last_pvld)
    dat_rdy <= (dat_en & dma_wr_req_rdy)
    dat_accept <= (dma_wr_dat_vld & dma_wr_req_rdy)
    is_last_beat <= (count_w == reg_size)
    dma_wr_cmd_addr <= cmd_fifo_rd_addr
    dma_wr_cmd_size <= cat(lit(0, width: 10), cmd_fifo_rd_size)
    dma_wr_cmd_require_ack <= cmd_fifo_rd_cube_end
    dma_wr_dat_data <= dat_data
    dma_wr_dat_mask <= lit(1, width: 2)
    dma_wr_req_vld <= (dma_wr_cmd_vld | dma_wr_dat_vld)
    dma_wr_req_pd <= cat(
      (~cmd_en),
      mux(cmd_en, cat(lit(0, width: 20), dma_wr_cmd_pd), cat(lit(0, width: 1), dma_wr_dat_pd))[64..0]
    )
    cnt_inc <= lit(1, width: 1)
    cnt_clr <= op_done
    cnt_cen <= ((reg2dp_dma_en == lit(1, width: 1)) & (dma_wr_req_vld & (~dma_wr_req_rdy)))
    pdp_wr_stall_count_dec <= lit(0, width: 1)
    stl_adv <= (cnt_inc ^ pdp_wr_stall_count_dec)
    stl_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)
    stl_cnt_inc <= (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    stl_cnt_dec <= (stl_cnt_cur.resize(34) - lit(1, width: 34))
    _stl_cnt_mod_2 = mux(((~cnt_inc) & pdp_wr_stall_count_dec), (stl_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_mod <= mux((cnt_inc & (~pdp_wr_stall_count_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_2)
    _stl_cnt_new_3 = mux((cnt_inc & (~pdp_wr_stall_count_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_2)
    stl_cnt_new <= mux(stl_adv, _stl_cnt_new_3, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_nxt <= mux(cnt_clr, lit(0, width: 34), mux(stl_adv, _stl_cnt_new_3, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)))
    pdp_wr_stall_count <= stl_cnt_cur
    intr_fifo_wr_pd <= reg2dp_interrupt_ptr
    intr_fifo_wr_pvld <= wdma_done
    intr_fifo_rd_prdy <= ((dma_wr_rsp_complete & (~waiting_rdma)) | (intp_waiting_rdma & wdma_done_d1))
    cmd_fifo_rd_pd <= u_cmd_cmd_fifo_rd_pd
    pdp2glb_done_intr_pd <= cat(pdp2glb_done_intr_pd_lane_1, pdp2glb_done_intr_pd_lane_0)
    dma_wr_cmd_pd_31_0 <= dma_wr_cmd_addr[31..0]
    dma_wr_cmd_pd_44_32 <= cmd_fifo_rd_size
    dma_wr_cmd_pd <= cat(dma_wr_cmd_require_ack, dma_wr_cmd_pd_44_32, dma_wr_cmd_pd_31_0)
    dma_wr_dat_pd_64_64 <= dma_wr_dat_mask[0]
    dma_wr_dat_pd <= cat(dma_wr_dat_pd_64_64, dma_wr_dat_data)
  end
end
