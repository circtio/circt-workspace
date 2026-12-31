# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_RDMA_eg.v:4 (fixed configuration)
class NvNvdlaPdpRdmaEg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_RDMA_eg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cq2eg_pd, width: 18
  input :cq2eg_pvld
  input :mcif2pdp_rd_rsp_pd, width: 65
  input :mcif2pdp_rd_rsp_valid
  input :pdp_rdma2dp_ready
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_src_ram_type
  output :cq2eg_prdy
  output :dp2reg_done
  output :eg2ig_done
  output :mcif2pdp_rd_rsp_ready
  output :pdp2mcif_rd_cdt_lat_fifo_pop
  output :pdp_rdma2dp_pd, width: 22
  output :pdp_rdma2dp_valid
  output :rdma2wdma_done

  wire :beat_cnt, width: 14
  wire :dma_rd_rsp_rdy
  wire :dp2reg_done_flag
  wire :dp_data, width: 8
  wire :dp_rdy
  wire :dp_vld
  wire :eg2ig_done_flag
  wire :fifo_sel_cnt, width: 6
  wire :is_cube_end
  wire :is_line_end
  wire :is_split_end
  wire :is_surf_end
  wire :pdp2cvif_rd_cdt_lat_fifo_pop
  wire :rdma2wdma_done_flag
  wire :tran_cnt, width: 6
  wire :width_cnt, width: 14
  wire :cv_dma_rd_rsp_pd, width: 65
  wire :cv_int_rd_rsp_pd, width: 65
  wire :cvif2pdp_rd_rsp_pd_d0, width: 65
  wire :cvif2pdp_rd_rsp_pd_d1, width: 65
  wire :dma_rd_rsp_pd, width: 65
  wire :lat_rd_pd, width: 65
  wire :mc_dma_rd_rsp_pd, width: 65
  wire :mc_int_rd_rsp_pd, width: 65
  wire :mcif2pdp_rd_rsp_pd_d0, width: 65
  wire :mcif2pdp_rd_rsp_pd_d1, width: 65
  wire :cv_dma_rd_rsp_vld
  wire :cv_int_rd_rsp_ready
  wire :cv_int_rd_rsp_valid
  wire :cvif2pdp_rd_rsp_ready_d0
  wire :cvif2pdp_rd_rsp_ready_d1
  wire :cvif2pdp_rd_rsp_valid_d0
  wire :cvif2pdp_rd_rsp_valid_d1
  wire :dma_rd_cdt_lat_fifo_pop
  wire :dma_rd_rsp_ram_type
  wire :dma_rd_rsp_vld
  wire :dp2reg_done_f
  wire :dp_b_sync
  wire :dp_cube_end
  wire :dp_line_end
  wire :dp_pd, width: 22
  wire :dp_pos_c, width: 5
  wire :dp_pos_w, width: 4
  wire :dp_split_end
  wire :dp_surf_end
  wire :eccg_dma_rd_rsp_rdy
  wire :eg2ig_done_f
  wire :fifo_rd_pvld, width: 8
  wire :fifo_sel, width: 6
  wire :ig2eg_align
  wire :ig2eg_cube_end
  wire :ig2eg_line_end
  wire :ig2eg_size, width: 13
  wire :ig2eg_split_end
  wire :ig2eg_surf_end
  wire :is_b_sync
  wire :is_last_beat
  wire :is_last_tran
  wire :lat_rd_data, width: 64
  wire :lat_rd_mask
  wire :lat_rd_prdy
  wire :lat_rd_pvld
  wire :mc_dma_rd_rsp_vld
  wire :mc_int_rd_rsp_ready
  wire :mc_int_rd_rsp_valid
  wire :mcif2pdp_rd_rsp_ready_d0
  wire :mcif2pdp_rd_rsp_ready_d1
  wire :mcif2pdp_rd_rsp_valid_d0
  wire :mcif2pdp_rd_rsp_valid_d1
  wire :mon_dp_pos_w, width: 11
  wire :rdma2wdma_done_f
  wire :ro0_rd_pd, width: 8
  wire :ro0_rd_prdy
  wire :ro0_rd_pvld
  wire :ro0_wr_pd, width: 8
  wire :ro1_rd_pd, width: 8
  wire :ro1_rd_prdy
  wire :ro1_rd_pvld
  wire :ro1_wr_pd, width: 8
  wire :ro2_rd_pd, width: 8
  wire :ro2_rd_prdy
  wire :ro2_rd_pvld
  wire :ro2_wr_pd, width: 8
  wire :ro3_rd_pd, width: 8
  wire :ro3_rd_prdy
  wire :ro3_rd_pvld
  wire :ro3_wr_pd, width: 8
  wire :ro4_rd_pd, width: 8
  wire :ro4_rd_prdy
  wire :ro4_rd_pvld
  wire :ro4_wr_pd, width: 8
  wire :ro5_rd_pd, width: 8
  wire :ro5_rd_prdy
  wire :ro5_rd_pvld
  wire :ro5_wr_pd, width: 8
  wire :ro6_rd_pd, width: 8
  wire :ro6_rd_prdy
  wire :ro6_rd_pvld
  wire :ro6_wr_pd, width: 8
  wire :ro7_rd_pd, width: 8
  wire :ro7_rd_prdy
  wire :ro7_rd_pvld
  wire :ro7_wr_pd, width: 8
  wire :ro0_wr_pvld
  wire :ro0_wr_rdy
  wire :ro0_wr_rdys, width: 8
  wire :tran_accept
  wire :tran_cnt_idle
  wire :tran_num, width: 14
  wire :tran_rdy
  wire :tran_vld
  wire :dma_rd_rsp_rdy_f
  wire :skid_flop_dma_rd_rsp_rdy_f
  wire :skid_flop_dma_rd_rsp_vld
  wire :skid_flop_dma_rd_rsp_pd, width: 65
  wire :pipe_skid_dma_rd_rsp_vld
  wire :pipe_skid_dma_rd_rsp_pd, width: 65
  wire :skid_dma_rd_rsp_vld
  wire :skid_dma_rd_rsp_pd, width: 65
  wire :skid_dma_rd_rsp_rdy_f
  wire :pipe_skid_dma_rd_rsp_rdy_f
  wire :eccg_dma_rd_rsp_vld
  wire :eccg_dma_rd_rsp_pd, width: 65
  wire :fifo_rd_pvld_active
  wire :eg_out_pipe0_di, width: 25
  wire :dp_rdy_ff
  wire :skid_flop_dp_rdy_ff
  wire :skid_flop_dp_vld
  wire :skid_flop_eg_out_pipe0_di, width: 25
  wire :pipe_skid_dp_vld
  wire :pipe_skid_eg_out_pipe0_di, width: 25
  wire :skid_dp_vld
  wire :skid_eg_out_pipe0_di, width: 25
  wire :skid_dp_rdy_ff
  wire :pipe_skid_dp_rdy_ff
  wire :pdp_rdma2dp_valid_f
  wire :eg_out_pipe0_do, width: 25
  wire :u_ro0_fifo_ro_wr_prdy
  wire :u_ro1_fifo_ro_wr_prdy
  wire :u_ro2_fifo_ro_wr_prdy
  wire :u_ro3_fifo_ro_wr_prdy
  wire :u_ro4_fifo_ro_wr_prdy
  wire :u_ro5_fifo_ro_wr_prdy
  wire :u_ro6_fifo_ro_wr_prdy
  wire :u_ro7_fifo_ro_wr_prdy
  wire :fifo_rd_pvld_0_0
  wire :fifo_rd_pvld_1_1
  wire :fifo_rd_pvld_2_2
  wire :fifo_rd_pvld_3_3
  wire :fifo_rd_pvld_4_4
  wire :fifo_rd_pvld_5_5
  wire :fifo_rd_pvld_6_6
  wire :fifo_rd_pvld_7_7

  instance :NV_NVDLA_PDP_RDMA_rdrsp, NvNvdlaDmaifRdrsp
  port :nvdla_core_clk => [:NV_NVDLA_PDP_RDMA_rdrsp, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_PDP_RDMA_rdrsp, :nvdla_core_rstn]
  port :mcif2pdp_rd_rsp_pd => [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_pd]
  port :mcif2pdp_rd_rsp_valid => [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_valid]
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_ready] => :mcif2pdp_rd_rsp_ready
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_pd] => :dma_rd_rsp_pd
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_pvld] => :dma_rd_rsp_vld
  port :dma_rd_rsp_rdy => [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_prdy]

  instance :u_lat_fifo, NvNvdlaPdpRdmaLatFifo65x8
  port :nvdla_core_clk => [:u_lat_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_lat_fifo, :nvdla_core_rstn]
  port [:u_lat_fifo, :lat_wr_prdy] => :eccg_dma_rd_rsp_rdy
  port :eccg_dma_rd_rsp_vld => [:u_lat_fifo, :lat_wr_pvld]
  port :eccg_dma_rd_rsp_pd => [:u_lat_fifo, :lat_wr_pd]
  port :lat_rd_prdy => [:u_lat_fifo, :lat_rd_prdy]
  port [:u_lat_fifo, :lat_rd_pvld] => :lat_rd_pvld
  port [:u_lat_fifo, :lat_rd_pd] => :lat_rd_pd
  port :pwrbus_ram_pd => [:u_lat_fifo, :pwrbus_ram_pd]

  instance :u_ro0_fifo, NvNvdlaPdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro0_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro0_fifo, :nvdla_core_rstn]
  port [:u_ro0_fifo, :ro_wr_prdy] => :u_ro0_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro0_fifo, :ro_wr_pvld]
  port :ro0_wr_pd => [:u_ro0_fifo, :ro_wr_pd]
  port :ro0_rd_prdy => [:u_ro0_fifo, :ro_rd_prdy]
  port [:u_ro0_fifo, :ro_rd_pvld] => :ro0_rd_pvld
  port [:u_ro0_fifo, :ro_rd_pd] => :ro0_rd_pd
  port :pwrbus_ram_pd => [:u_ro0_fifo, :pwrbus_ram_pd]

  instance :u_ro1_fifo, NvNvdlaPdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro1_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro1_fifo, :nvdla_core_rstn]
  port [:u_ro1_fifo, :ro_wr_prdy] => :u_ro1_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro1_fifo, :ro_wr_pvld]
  port :ro1_wr_pd => [:u_ro1_fifo, :ro_wr_pd]
  port :ro1_rd_prdy => [:u_ro1_fifo, :ro_rd_prdy]
  port [:u_ro1_fifo, :ro_rd_pvld] => :ro1_rd_pvld
  port [:u_ro1_fifo, :ro_rd_pd] => :ro1_rd_pd
  port :pwrbus_ram_pd => [:u_ro1_fifo, :pwrbus_ram_pd]

  instance :u_ro2_fifo, NvNvdlaPdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro2_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro2_fifo, :nvdla_core_rstn]
  port [:u_ro2_fifo, :ro_wr_prdy] => :u_ro2_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro2_fifo, :ro_wr_pvld]
  port :ro2_wr_pd => [:u_ro2_fifo, :ro_wr_pd]
  port :ro2_rd_prdy => [:u_ro2_fifo, :ro_rd_prdy]
  port [:u_ro2_fifo, :ro_rd_pvld] => :ro2_rd_pvld
  port [:u_ro2_fifo, :ro_rd_pd] => :ro2_rd_pd
  port :pwrbus_ram_pd => [:u_ro2_fifo, :pwrbus_ram_pd]

  instance :u_ro3_fifo, NvNvdlaPdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro3_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro3_fifo, :nvdla_core_rstn]
  port [:u_ro3_fifo, :ro_wr_prdy] => :u_ro3_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro3_fifo, :ro_wr_pvld]
  port :ro3_wr_pd => [:u_ro3_fifo, :ro_wr_pd]
  port :ro3_rd_prdy => [:u_ro3_fifo, :ro_rd_prdy]
  port [:u_ro3_fifo, :ro_rd_pvld] => :ro3_rd_pvld
  port [:u_ro3_fifo, :ro_rd_pd] => :ro3_rd_pd
  port :pwrbus_ram_pd => [:u_ro3_fifo, :pwrbus_ram_pd]

  instance :u_ro4_fifo, NvNvdlaPdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro4_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro4_fifo, :nvdla_core_rstn]
  port [:u_ro4_fifo, :ro_wr_prdy] => :u_ro4_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro4_fifo, :ro_wr_pvld]
  port :ro4_wr_pd => [:u_ro4_fifo, :ro_wr_pd]
  port :ro4_rd_prdy => [:u_ro4_fifo, :ro_rd_prdy]
  port [:u_ro4_fifo, :ro_rd_pvld] => :ro4_rd_pvld
  port [:u_ro4_fifo, :ro_rd_pd] => :ro4_rd_pd
  port :pwrbus_ram_pd => [:u_ro4_fifo, :pwrbus_ram_pd]

  instance :u_ro5_fifo, NvNvdlaPdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro5_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro5_fifo, :nvdla_core_rstn]
  port [:u_ro5_fifo, :ro_wr_prdy] => :u_ro5_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro5_fifo, :ro_wr_pvld]
  port :ro5_wr_pd => [:u_ro5_fifo, :ro_wr_pd]
  port :ro5_rd_prdy => [:u_ro5_fifo, :ro_rd_prdy]
  port [:u_ro5_fifo, :ro_rd_pvld] => :ro5_rd_pvld
  port [:u_ro5_fifo, :ro_rd_pd] => :ro5_rd_pd
  port :pwrbus_ram_pd => [:u_ro5_fifo, :pwrbus_ram_pd]

  instance :u_ro6_fifo, NvNvdlaPdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro6_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro6_fifo, :nvdla_core_rstn]
  port [:u_ro6_fifo, :ro_wr_prdy] => :u_ro6_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro6_fifo, :ro_wr_pvld]
  port :ro6_wr_pd => [:u_ro6_fifo, :ro_wr_pd]
  port :ro6_rd_prdy => [:u_ro6_fifo, :ro_rd_prdy]
  port [:u_ro6_fifo, :ro_rd_pvld] => :ro6_rd_pvld
  port [:u_ro6_fifo, :ro_rd_pd] => :ro6_rd_pd
  port :pwrbus_ram_pd => [:u_ro6_fifo, :pwrbus_ram_pd]

  instance :u_ro7_fifo, NvNvdlaPdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro7_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro7_fifo, :nvdla_core_rstn]
  port [:u_ro7_fifo, :ro_wr_prdy] => :u_ro7_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro7_fifo, :ro_wr_pvld]
  port :ro7_wr_pd => [:u_ro7_fifo, :ro_wr_pd]
  port :ro7_rd_prdy => [:u_ro7_fifo, :ro_rd_prdy]
  port [:u_ro7_fifo, :ro_rd_pvld] => :ro7_rd_pvld
  port [:u_ro7_fifo, :ro_rd_pd] => :ro7_rd_pd
  port :pwrbus_ram_pd => [:u_ro7_fifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp2mcif_rd_cdt_lat_fifo_pop: 0 } do
    pdp2mcif_rd_cdt_lat_fifo_pop <= (dma_rd_cdt_lat_fifo_pop & (dma_rd_rsp_ram_type == lit(1, width: 1)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp2cvif_rd_cdt_lat_fifo_pop: 0 } do
    pdp2cvif_rd_cdt_lat_fifo_pop <= (dma_rd_cdt_lat_fifo_pop & (dma_rd_rsp_ram_type == lit(0, width: 1)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dma_rd_rsp_rdy_f: 1, skid_flop_dma_rd_rsp_rdy_f: 1 } do
    dma_rd_rsp_rdy_f <= skid_dma_rd_rsp_rdy_f
    skid_flop_dma_rd_rsp_rdy_f <= skid_dma_rd_rsp_rdy_f
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_dma_rd_rsp_vld: 0 } do
    skid_flop_dma_rd_rsp_vld <= mux(skid_flop_dma_rd_rsp_rdy_f, dma_rd_rsp_vld, skid_flop_dma_rd_rsp_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_dma_rd_rsp_pd <= mux((skid_flop_dma_rd_rsp_rdy_f & dma_rd_rsp_vld), dma_rd_rsp_pd, skid_flop_dma_rd_rsp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_dma_rd_rsp_vld: 0 } do
    pipe_skid_dma_rd_rsp_vld <= mux(skid_dma_rd_rsp_rdy_f, skid_dma_rd_rsp_vld, pipe_skid_dma_rd_rsp_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_dma_rd_rsp_pd <= mux((skid_dma_rd_rsp_rdy_f & skid_dma_rd_rsp_vld), skid_dma_rd_rsp_pd, pipe_skid_dma_rd_rsp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { fifo_sel_cnt: 0 } do
    _fifo_sel_cnt_1 = mux((fifo_sel_cnt.resize(32) == lit(7, width: 32)), lit(0, width: 32), (fifo_sel_cnt.resize(32) + lit(1, width: 32)).resize(32))
    _fifo_sel_cnt_2 = mux(tran_rdy, lit(0, width: 6), mux((dp_rdy & fifo_rd_pvld_active), _fifo_sel_cnt_1.resize(6), fifo_sel_cnt))
    fifo_sel_cnt <= mux((is_cube_end & is_b_sync), lit(0, width: 6), _fifo_sel_cnt_2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { tran_cnt: 0, beat_cnt: 0 } do
    _tran_cnt_3 = mux(is_last_beat, (tran_cnt.resize(32) - lit(1, width: 32)).resize(6), mux((is_cube_end & is_b_sync), lit(0, width: 6), tran_cnt))
    _tran_cnt_4 = mux((dp_rdy & fifo_rd_pvld_active), _tran_cnt_3, mux((is_cube_end & is_b_sync), lit(0, width: 6), tran_cnt))
    tran_cnt <= mux(tran_rdy, mux(tran_vld, lit(8, width: 6), lit(0, width: 6)), _tran_cnt_4)
    _beat_cnt_5 = mux((beat_cnt.resize(32) == lit(1, width: 32)), width_cnt.resize(32), (beat_cnt.resize(32) - lit(1, width: 32)))
    _beat_cnt_6 = mux((dp_rdy & fifo_rd_pvld_active), _beat_cnt_5.resize(14), mux((is_cube_end & is_b_sync), lit(0, width: 14), beat_cnt))
    beat_cnt <= mux(tran_rdy, mux(tran_vld, tran_num, lit(0, width: 14)), _beat_cnt_6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { width_cnt: 0 } do
    width_cnt <= case_expr(tran_accept, {
      1 => tran_num,
      0 => width_cnt
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_line_end: 0 } do
    is_line_end <= case_expr(tran_accept, {
      1 => ig2eg_line_end,
      0 => is_line_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_surf_end: 0 } do
    is_surf_end <= case_expr(tran_accept, {
      1 => ig2eg_surf_end,
      0 => is_surf_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_split_end: 0 } do
    is_split_end <= case_expr(tran_accept, {
      1 => ig2eg_split_end,
      0 => is_split_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_cube_end: 0 } do
    is_cube_end <= case_expr(tran_accept, {
      1 => ig2eg_cube_end,
      0 => is_cube_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp_rdy_ff: 1, skid_flop_dp_rdy_ff: 1 } do
    dp_rdy_ff <= skid_dp_rdy_ff
    skid_flop_dp_rdy_ff <= skid_dp_rdy_ff
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_dp_vld: 0 } do
    skid_flop_dp_vld <= mux(skid_flop_dp_rdy_ff, dp_vld, skid_flop_dp_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_eg_out_pipe0_di <= mux((skid_flop_dp_rdy_ff & dp_vld), eg_out_pipe0_di, skid_flop_eg_out_pipe0_di)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_dp_vld: 0 } do
    pipe_skid_dp_vld <= mux(skid_dp_rdy_ff, skid_dp_vld, pipe_skid_dp_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_eg_out_pipe0_di <= mux((skid_dp_rdy_ff & skid_dp_vld), skid_eg_out_pipe0_di, pipe_skid_eg_out_pipe0_di)
  end

  behavior do
    dma_rd_rsp_ram_type <= reg2dp_src_ram_type
    skid_dma_rd_rsp_vld <= mux(skid_flop_dma_rd_rsp_rdy_f, dma_rd_rsp_vld, skid_flop_dma_rd_rsp_vld)
    skid_dma_rd_rsp_pd <= mux(skid_flop_dma_rd_rsp_rdy_f, dma_rd_rsp_pd, skid_flop_dma_rd_rsp_pd)
    skid_dma_rd_rsp_rdy_f <= (pipe_skid_dma_rd_rsp_rdy_f | (~pipe_skid_dma_rd_rsp_vld))
    pipe_skid_dma_rd_rsp_rdy_f <= eccg_dma_rd_rsp_rdy
    eccg_dma_rd_rsp_vld <= pipe_skid_dma_rd_rsp_vld
    eccg_dma_rd_rsp_pd <= pipe_skid_dma_rd_rsp_pd
    dma_rd_rsp_rdy <= dma_rd_rsp_rdy_f
    lat_rd_data <= lat_rd_pd[63..0]
    lat_rd_mask <= lat_rd_pd[64]
    dma_rd_cdt_lat_fifo_pop <= (lat_rd_pvld & lat_rd_prdy)
    lat_rd_prdy <= (lat_rd_pvld & ((~lat_rd_mask) | (lat_rd_mask & ro0_wr_rdy)))
    ro0_wr_pvld <= (lat_rd_pvld & (lat_rd_mask & ro0_wr_rdy))
    ro0_wr_rdy <= reduce_and(ro0_wr_rdys)
    ro0_wr_pd <= lat_rd_data[7..0]
    ro1_wr_pd <= lat_rd_data[15..8]
    ro2_wr_pd <= lat_rd_data[23..16]
    ro3_wr_pd <= lat_rd_data[31..24]
    ro4_wr_pd <= lat_rd_data[39..32]
    ro5_wr_pd <= lat_rd_data[47..40]
    ro6_wr_pd <= lat_rd_data[55..48]
    ro7_wr_pd <= lat_rd_data[63..56]
    fifo_sel <= fifo_sel_cnt
    dp_vld <= case_expr(fifo_sel, {
      0 => (ro0_rd_pvld & (~tran_cnt_idle)),
      1 => (ro1_rd_pvld & (~tran_cnt_idle)),
      2 => (ro2_rd_pvld & (~tran_cnt_idle)),
      3 => (ro3_rd_pvld & (~tran_cnt_idle)),
      4 => (ro4_rd_pvld & (~tran_cnt_idle)),
      5 => (ro5_rd_pvld & (~tran_cnt_idle)),
      6 => (ro6_rd_pvld & (~tran_cnt_idle)),
      7 => (ro7_rd_pvld & (~tran_cnt_idle))
    }, default: lit(0, width: 1), width: 1)
    dp_data <= case_expr(fifo_sel, {
      0 => ro0_rd_pd,
      1 => ro1_rd_pd,
      2 => ro2_rd_pd,
      3 => ro3_rd_pd,
      4 => ro4_rd_pd,
      5 => ro5_rd_pd,
      6 => ro6_rd_pd,
      7 => ro7_rd_pd
    }, default: lit(0, width: 8), width: 8)
    ro0_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(0, width: 32))) & (~tran_cnt_idle))
    ro1_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(1, width: 32))) & (~tran_cnt_idle))
    ro2_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(2, width: 32))) & (~tran_cnt_idle))
    ro3_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(3, width: 32))) & (~tran_cnt_idle))
    ro4_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(4, width: 32))) & (~tran_cnt_idle))
    ro5_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(5, width: 32))) & (~tran_cnt_idle))
    ro6_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(6, width: 32))) & (~tran_cnt_idle))
    ro7_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(7, width: 32))) & (~tran_cnt_idle))
    cq2eg_prdy <= tran_rdy
    tran_vld <= cq2eg_pvld
    ig2eg_size <= cq2eg_pd[12..0]
    ig2eg_align <= cq2eg_pd[13]
    ig2eg_line_end <= cq2eg_pd[14]
    ig2eg_surf_end <= cq2eg_pd[15]
    ig2eg_split_end <= cq2eg_pd[16]
    ig2eg_cube_end <= cq2eg_pd[17]
    tran_num <= mux(cq2eg_pvld, (ig2eg_size.resize(32) + lit(1, width: 32)).resize(32), lit(0, width: 32)).resize(14)
    tran_cnt_idle <= (tran_cnt.resize(32) == lit(0, width: 32))
    is_last_tran <= (tran_cnt.resize(32) == lit(1, width: 32))
    is_last_beat <= (beat_cnt.resize(32) == lit(1, width: 32))
    fifo_rd_pvld_active <= reduce_or(fifo_rd_pvld)
    tran_rdy <= ((tran_cnt_idle & fifo_rd_pvld_active) | ((is_last_tran & is_last_beat) & dp_rdy))
    tran_accept <= (tran_vld & tran_rdy)
    is_b_sync <= ((is_last_beat & is_last_tran) & dp_rdy)
    dp_pos_w <= (width_cnt.resize(15) - beat_cnt.resize(15))[3..0]
    mon_dp_pos_w <= (width_cnt.resize(15) - beat_cnt.resize(15))[14..4]
    dp_pos_c <= cat(lit(0, width: 1).replicate(2), fifo_sel[2..0])
    dp_b_sync <= is_b_sync
    dp_line_end <= is_line_end
    dp_surf_end <= is_surf_end
    dp_split_end <= is_split_end
    dp_cube_end <= is_cube_end
    dp2reg_done_f <= (is_cube_end & is_b_sync)
    eg2ig_done_f <= (is_cube_end & is_b_sync)
    rdma2wdma_done_f <= (is_cube_end & is_b_sync)
    eg_out_pipe0_di <= cat(dp_pd, rdma2wdma_done_f, eg2ig_done_f, dp2reg_done_f)
    skid_dp_vld <= mux(skid_flop_dp_rdy_ff, dp_vld, skid_flop_dp_vld)
    skid_eg_out_pipe0_di <= mux(skid_flop_dp_rdy_ff, eg_out_pipe0_di, skid_flop_eg_out_pipe0_di)
    skid_dp_rdy_ff <= (pipe_skid_dp_rdy_ff | (~pipe_skid_dp_vld))
    pipe_skid_dp_rdy_ff <= pdp_rdma2dp_ready
    pdp_rdma2dp_valid_f <= pipe_skid_dp_vld
    eg_out_pipe0_do <= pipe_skid_eg_out_pipe0_di
    dp_rdy <= dp_rdy_ff
    dp2reg_done_flag <= eg_out_pipe0_do[0]
    eg2ig_done_flag <= eg_out_pipe0_do[1]
    rdma2wdma_done_flag <= eg_out_pipe0_do[2]
    pdp_rdma2dp_pd <= eg_out_pipe0_do[24..3]
    pdp_rdma2dp_valid <= pdp_rdma2dp_valid_f
    rdma2wdma_done <= ((pdp_rdma2dp_valid_f & pdp_rdma2dp_ready) & rdma2wdma_done_flag)
    eg2ig_done <= ((pdp_rdma2dp_valid_f & pdp_rdma2dp_ready) & eg2ig_done_flag)
    dp2reg_done <= ((pdp_rdma2dp_valid_f & pdp_rdma2dp_ready) & dp2reg_done_flag)
    fifo_rd_pvld_0_0 <= ((fifo_sel.resize(32) == lit(0, width: 32)) & ro0_rd_pvld)
    fifo_rd_pvld_1_1 <= ((fifo_sel.resize(32) == lit(1, width: 32)) & ro1_rd_pvld)
    fifo_rd_pvld_2_2 <= ((fifo_sel.resize(32) == lit(2, width: 32)) & ro2_rd_pvld)
    fifo_rd_pvld_3_3 <= ((fifo_sel.resize(32) == lit(3, width: 32)) & ro3_rd_pvld)
    fifo_rd_pvld_4_4 <= ((fifo_sel.resize(32) == lit(4, width: 32)) & ro4_rd_pvld)
    fifo_rd_pvld_5_5 <= ((fifo_sel.resize(32) == lit(5, width: 32)) & ro5_rd_pvld)
    fifo_rd_pvld_6_6 <= ((fifo_sel.resize(32) == lit(6, width: 32)) & ro6_rd_pvld)
    fifo_rd_pvld_7_7 <= ((fifo_sel.resize(32) == lit(7, width: 32)) & ro7_rd_pvld)
    fifo_rd_pvld <= cat(
      fifo_rd_pvld_7_7, fifo_rd_pvld_6_6, fifo_rd_pvld_5_5, fifo_rd_pvld_4_4, fifo_rd_pvld_3_3,
      fifo_rd_pvld_2_2, fifo_rd_pvld_1_1, fifo_rd_pvld_0_0
    )
    dp_pd <= cat(
      dp_cube_end, dp_split_end, dp_surf_end, dp_line_end, dp_b_sync, dp_pos_c, dp_pos_w, dp_data
    )
    ro0_wr_rdys <= cat(
      u_ro7_fifo_ro_wr_prdy, u_ro6_fifo_ro_wr_prdy, u_ro5_fifo_ro_wr_prdy, u_ro4_fifo_ro_wr_prdy,
      u_ro3_fifo_ro_wr_prdy, u_ro2_fifo_ro_wr_prdy, u_ro1_fifo_ro_wr_prdy, u_ro0_fifo_ro_wr_prdy
    )
  end
end
