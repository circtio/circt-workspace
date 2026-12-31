# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_RDMA_eg.v:4 (fixed configuration)
class NvNvdlaCdpRdmaEg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_RDMA_eg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cdp_rdma2dp_ready
  input :cq_rd_pd, width: 7
  input :cq_rd_pvld
  input :mcif2cdp_rd_rsp_pd, width: 65
  input :mcif2cdp_rd_rsp_valid
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_channel, width: 5
  input :reg2dp_input_data, width: 2
  input :reg2dp_src_ram_type
  output :cdp2mcif_rd_cdt_lat_fifo_pop
  output :cdp_rdma2dp_pd, width: 33
  output :cdp_rdma2dp_valid
  output :cq_rd_prdy
  output :dp2reg_done
  output :eg2ig_done
  output :mcif2cdp_rd_rsp_ready

  wire :beat_align
  wire :beat_cnt, width: 4
  wire :dp2reg_done_flag
  wire :dp_data, width: 8
  wire :dp_rdy
  wire :dp_vld
  wire :eg2ig_done_flag
  wire :invalid_flag
  wire :is_last_c
  wire :is_last_h
  wire :is_last_w
  wire :tran_cnt, width: 6
  wire :width_cnt, width: 4
  wire :ele_in_channel, width: 5
  wire :dma_rd_cdt_lat_fifo_pop
  wire :dma_rd_rsp_rdy
  wire :dma_rd_rsp_type
  wire :dma_rd_rsp_vld
  wire :dp2reg_done_f
  wire :dp_b_sync
  wire :dp_invalid, width: 8
  wire :dp_last_c
  wire :dp_last_h
  wire :dp_last_w
  wire :dp_pd, width: 33
  wire :dp_pos_c, width: 5
  wire :dp_pos_w, width: 4
  wire :dp_width, width: 4
  wire :eg2ig_done_f
  wire :fifo_rd_pvld, width: 8
  wire :fifo_sel, width: 6
  wire :ig2eg_align
  wire :ig2eg_last_c
  wire :ig2eg_last_h
  wire :ig2eg_last_w
  wire :ig2eg_width, width: 3
  wire :is_b_sync
  wire :is_cube_end
  wire :is_last_beat
  wire :is_last_tran
  wire :dma_rd_rsp_pd, width: 65
  wire :lat_rd_pd, width: 65
  wire :lat_rd_data, width: 64
  wire :lat_rd_mask
  wire :lat_rd_prdy
  wire :lat_rd_pvld
  wire :rest_channel, width: 6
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
  wire :tran_cnt_idle
  wire :tran_num, width: 4
  wire :tran_rdy
  wire :tran_vld
  wire :fifo_rd_pvld_active
  wire :tran_accept
  wire :mon_dp_pos_c
  wire :cdp_rdma2dp_pd_i, width: 35
  wire :dp_rdy_f
  wire :skid_flop_dp_rdy_f
  wire :skid_flop_dp_vld
  wire :skid_flop_cdp_rdma2dp_pd_i, width: 35
  wire :pipe_skid_dp_vld
  wire :pipe_skid_cdp_rdma2dp_pd_i, width: 35
  wire :skid_dp_vld
  wire :skid_cdp_rdma2dp_pd_i, width: 35
  wire :skid_dp_rdy_f
  wire :pipe_skid_dp_rdy_f
  wire :cdp_rdma2dp_valid_f
  wire :cdp_rdma2dp_pd_o, width: 35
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

  instance :NV_NVDLA_CDP_RDMA_rdrsp, NvNvdlaDmaifRdrsp
  port :nvdla_core_clk => [:NV_NVDLA_CDP_RDMA_rdrsp, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_CDP_RDMA_rdrsp, :nvdla_core_rstn]
  port :mcif2cdp_rd_rsp_pd => [:NV_NVDLA_CDP_RDMA_rdrsp, :mcif_rd_rsp_pd]
  port :mcif2cdp_rd_rsp_valid => [:NV_NVDLA_CDP_RDMA_rdrsp, :mcif_rd_rsp_valid]
  port [:NV_NVDLA_CDP_RDMA_rdrsp, :mcif_rd_rsp_ready] => :mcif2cdp_rd_rsp_ready
  port [:NV_NVDLA_CDP_RDMA_rdrsp, :dmaif_rd_rsp_pd] => :dma_rd_rsp_pd
  port [:NV_NVDLA_CDP_RDMA_rdrsp, :dmaif_rd_rsp_pvld] => :dma_rd_rsp_vld
  port :dma_rd_rsp_rdy => [:NV_NVDLA_CDP_RDMA_rdrsp, :dmaif_rd_rsp_prdy]

  instance :u_lat_fifo, NvNvdlaCdpRdmaLatFifo65x8
  port :nvdla_core_clk => [:u_lat_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_lat_fifo, :nvdla_core_rstn]
  port [:u_lat_fifo, :lat_wr_prdy] => :dma_rd_rsp_rdy
  port :dma_rd_rsp_vld => [:u_lat_fifo, :lat_wr_pvld]
  port :dma_rd_rsp_pd => [:u_lat_fifo, :lat_wr_pd]
  port :lat_rd_prdy => [:u_lat_fifo, :lat_rd_prdy]
  port [:u_lat_fifo, :lat_rd_pvld] => :lat_rd_pvld
  port [:u_lat_fifo, :lat_rd_pd] => :lat_rd_pd
  port :pwrbus_ram_pd => [:u_lat_fifo, :pwrbus_ram_pd]

  instance :u_ro0_fifo, NvNvdlaCdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro0_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro0_fifo, :nvdla_core_rstn]
  port [:u_ro0_fifo, :ro_wr_prdy] => :u_ro0_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro0_fifo, :ro_wr_pvld]
  port :ro0_wr_pd => [:u_ro0_fifo, :ro_wr_pd]
  port :ro0_rd_prdy => [:u_ro0_fifo, :ro_rd_prdy]
  port [:u_ro0_fifo, :ro_rd_pvld] => :ro0_rd_pvld
  port [:u_ro0_fifo, :ro_rd_pd] => :ro0_rd_pd
  port :pwrbus_ram_pd => [:u_ro0_fifo, :pwrbus_ram_pd]

  instance :u_ro1_fifo, NvNvdlaCdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro1_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro1_fifo, :nvdla_core_rstn]
  port [:u_ro1_fifo, :ro_wr_prdy] => :u_ro1_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro1_fifo, :ro_wr_pvld]
  port :ro1_wr_pd => [:u_ro1_fifo, :ro_wr_pd]
  port :ro1_rd_prdy => [:u_ro1_fifo, :ro_rd_prdy]
  port [:u_ro1_fifo, :ro_rd_pvld] => :ro1_rd_pvld
  port [:u_ro1_fifo, :ro_rd_pd] => :ro1_rd_pd
  port :pwrbus_ram_pd => [:u_ro1_fifo, :pwrbus_ram_pd]

  instance :u_ro2_fifo, NvNvdlaCdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro2_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro2_fifo, :nvdla_core_rstn]
  port [:u_ro2_fifo, :ro_wr_prdy] => :u_ro2_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro2_fifo, :ro_wr_pvld]
  port :ro2_wr_pd => [:u_ro2_fifo, :ro_wr_pd]
  port :ro2_rd_prdy => [:u_ro2_fifo, :ro_rd_prdy]
  port [:u_ro2_fifo, :ro_rd_pvld] => :ro2_rd_pvld
  port [:u_ro2_fifo, :ro_rd_pd] => :ro2_rd_pd
  port :pwrbus_ram_pd => [:u_ro2_fifo, :pwrbus_ram_pd]

  instance :u_ro3_fifo, NvNvdlaCdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro3_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro3_fifo, :nvdla_core_rstn]
  port [:u_ro3_fifo, :ro_wr_prdy] => :u_ro3_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro3_fifo, :ro_wr_pvld]
  port :ro3_wr_pd => [:u_ro3_fifo, :ro_wr_pd]
  port :ro3_rd_prdy => [:u_ro3_fifo, :ro_rd_prdy]
  port [:u_ro3_fifo, :ro_rd_pvld] => :ro3_rd_pvld
  port [:u_ro3_fifo, :ro_rd_pd] => :ro3_rd_pd
  port :pwrbus_ram_pd => [:u_ro3_fifo, :pwrbus_ram_pd]

  instance :u_ro4_fifo, NvNvdlaCdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro4_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro4_fifo, :nvdla_core_rstn]
  port [:u_ro4_fifo, :ro_wr_prdy] => :u_ro4_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro4_fifo, :ro_wr_pvld]
  port :ro4_wr_pd => [:u_ro4_fifo, :ro_wr_pd]
  port :ro4_rd_prdy => [:u_ro4_fifo, :ro_rd_prdy]
  port [:u_ro4_fifo, :ro_rd_pvld] => :ro4_rd_pvld
  port [:u_ro4_fifo, :ro_rd_pd] => :ro4_rd_pd
  port :pwrbus_ram_pd => [:u_ro4_fifo, :pwrbus_ram_pd]

  instance :u_ro5_fifo, NvNvdlaCdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro5_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro5_fifo, :nvdla_core_rstn]
  port [:u_ro5_fifo, :ro_wr_prdy] => :u_ro5_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro5_fifo, :ro_wr_pvld]
  port :ro5_wr_pd => [:u_ro5_fifo, :ro_wr_pd]
  port :ro5_rd_prdy => [:u_ro5_fifo, :ro_rd_prdy]
  port [:u_ro5_fifo, :ro_rd_pvld] => :ro5_rd_pvld
  port [:u_ro5_fifo, :ro_rd_pd] => :ro5_rd_pd
  port :pwrbus_ram_pd => [:u_ro5_fifo, :pwrbus_ram_pd]

  instance :u_ro6_fifo, NvNvdlaCdpRdmaRoFifo32x8
  port :nvdla_core_clk => [:u_ro6_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ro6_fifo, :nvdla_core_rstn]
  port [:u_ro6_fifo, :ro_wr_prdy] => :u_ro6_fifo_ro_wr_prdy
  port :ro0_wr_pvld => [:u_ro6_fifo, :ro_wr_pvld]
  port :ro6_wr_pd => [:u_ro6_fifo, :ro_wr_pd]
  port :ro6_rd_prdy => [:u_ro6_fifo, :ro_rd_prdy]
  port [:u_ro6_fifo, :ro_rd_pvld] => :ro6_rd_pvld
  port [:u_ro6_fifo, :ro_rd_pd] => :ro6_rd_pd
  port :pwrbus_ram_pd => [:u_ro6_fifo, :pwrbus_ram_pd]

  instance :u_ro7_fifo, NvNvdlaCdpRdmaRoFifo32x8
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
             reset_values: { cdp2mcif_rd_cdt_lat_fifo_pop: 0 } do
    cdp2mcif_rd_cdt_lat_fifo_pop <= (dma_rd_cdt_lat_fifo_pop & (dma_rd_rsp_type == lit(1, width: 1)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { tran_cnt: 0, beat_cnt: 0 } do
    _tran_cnt_1 = mux((dp_rdy & fifo_rd_pvld_active), mux(is_last_beat, (tran_cnt.resize(32) - lit(1, width: 32)).resize(6), tran_cnt), tran_cnt)
    tran_cnt <= mux((is_cube_end & tran_rdy), lit(0, width: 6), mux(tran_rdy, mux(tran_vld, lit(8, width: 6), lit(0, width: 6)), _tran_cnt_1))
    _beat_cnt_2 = mux((beat_cnt.resize(32) == lit(1, width: 32)), width_cnt.resize(32), (beat_cnt.resize(32) - lit(1, width: 32)))
    _beat_cnt_3 = mux(tran_rdy, mux(tran_vld, tran_num, lit(0, width: 4)), mux((dp_rdy & fifo_rd_pvld_active), _beat_cnt_2.resize(4), beat_cnt))
    beat_cnt <= mux((is_cube_end & tran_rdy), lit(0, width: 4), _beat_cnt_3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { beat_align: 0 } do
    _beat_align_4 = mux((dp_rdy & fifo_rd_pvld_active), mux(is_last_beat, lit(0, width: 1), (beat_align + lit(1, width: 1)).resize(1)), beat_align)
    beat_align <= mux(tran_rdy, lit(0, width: 1), _beat_align_4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { width_cnt: 0 } do
    width_cnt <= case_expr(tran_accept, {
      1 => tran_num,
      0 => width_cnt
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_last_w: 0, is_last_h: 0, is_last_c: 0 } do
    is_last_w <= mux((is_cube_end & tran_rdy), lit(0, width: 1), mux(tran_accept, ig2eg_last_w, is_last_w))
    is_last_h <= mux((is_cube_end & tran_rdy), lit(0, width: 1), mux(tran_accept, ig2eg_last_h, is_last_h))
    is_last_c <= mux((is_cube_end & tran_rdy), lit(0, width: 1), mux(tran_accept, ig2eg_last_c, is_last_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp_rdy_f: 1, skid_flop_dp_rdy_f: 1 } do
    dp_rdy_f <= skid_dp_rdy_f
    skid_flop_dp_rdy_f <= skid_dp_rdy_f
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_dp_vld: 0 } do
    skid_flop_dp_vld <= mux(skid_flop_dp_rdy_f, dp_vld, skid_flop_dp_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_cdp_rdma2dp_pd_i <= mux((skid_flop_dp_rdy_f & dp_vld), cdp_rdma2dp_pd_i, skid_flop_cdp_rdma2dp_pd_i)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_dp_vld: 0 } do
    pipe_skid_dp_vld <= mux(skid_dp_rdy_f, skid_dp_vld, pipe_skid_dp_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_cdp_rdma2dp_pd_i <= mux((skid_dp_rdy_f & skid_dp_vld), skid_cdp_rdma2dp_pd_i, pipe_skid_cdp_rdma2dp_pd_i)
  end

  behavior do
    dma_rd_rsp_type <= reg2dp_src_ram_type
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
    fifo_sel <= mux(tran_cnt_idle, lit(0, width: 6), (lit(8, width: 6) - tran_cnt))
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
    ro0_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(0, width: 32))) & (~tran_cnt_idle))
    ro1_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(1, width: 32))) & (~tran_cnt_idle))
    ro2_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(2, width: 32))) & (~tran_cnt_idle))
    ro3_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(3, width: 32))) & (~tran_cnt_idle))
    ro4_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(4, width: 32))) & (~tran_cnt_idle))
    ro5_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(5, width: 32))) & (~tran_cnt_idle))
    ro6_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(6, width: 32))) & (~tran_cnt_idle))
    ro7_rd_prdy <= ((dp_rdy & (fifo_sel.resize(32) == lit(7, width: 32))) & (~tran_cnt_idle))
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
    ele_in_channel <= cat(lit(0, width: 1).replicate(2), reg2dp_channel[2..0])
    rest_channel <= (lit(8, width: 6) - ele_in_channel[2..0].resize(6))
    invalid_flag <= case_expr(fifo_sel, {
      0 => mux(is_last_c, (tran_cnt < rest_channel), lit(0, width: 1)),
      1 => mux(is_last_c, (tran_cnt < rest_channel), lit(0, width: 1)),
      2 => mux(is_last_c, (tran_cnt < rest_channel), lit(0, width: 1)),
      3 => mux(is_last_c, (tran_cnt < rest_channel), lit(0, width: 1)),
      4 => mux(is_last_c, (tran_cnt < rest_channel), lit(0, width: 1)),
      5 => mux(is_last_c, (tran_cnt < rest_channel), lit(0, width: 1)),
      6 => mux(is_last_c, (tran_cnt < rest_channel), lit(0, width: 1)),
      7 => mux(is_last_c, (tran_cnt < rest_channel), lit(0, width: 1))
    }, default: lit(0, width: 1), width: 1)
    cq_rd_prdy <= tran_rdy
    tran_vld <= cq_rd_pvld
    ig2eg_width <= cq_rd_pd[2..0]
    ig2eg_align <= cq_rd_pd[3]
    ig2eg_last_w <= cq_rd_pd[4]
    ig2eg_last_h <= cq_rd_pd[5]
    ig2eg_last_c <= cq_rd_pd[6]
    tran_num <= (ig2eg_width.resize(32) + lit(1, width: 32)).resize(32).resize(4)
    tran_cnt_idle <= (tran_cnt.resize(32) == lit(0, width: 32))
    is_last_tran <= (tran_cnt.resize(32) == lit(1, width: 32))
    is_last_beat <= (beat_cnt.resize(32) == lit(1, width: 32))
    fifo_rd_pvld_active <= reduce_or(fifo_rd_pvld)
    tran_rdy <= ((tran_cnt_idle & fifo_rd_pvld_active) | ((is_last_tran & is_last_beat) & dp_rdy))
    tran_accept <= (tran_vld & tran_rdy)
    is_b_sync <= is_last_beat
    dp_pos_w <= (width_cnt - beat_cnt)
    dp_width <= width_cnt
    dp_pos_c <= (lit(8, width: 6) - tran_cnt)[4..0]
    mon_dp_pos_c <= (lit(8, width: 6) - tran_cnt)[5]
    dp_b_sync <= is_b_sync
    dp_last_w <= is_last_w
    dp_last_h <= is_last_h
    dp_last_c <= is_last_c
    is_cube_end <= ((is_last_w & is_last_h) & is_last_c)
    dp2reg_done_f <= (is_cube_end & tran_rdy)
    eg2ig_done_f <= (is_cube_end & tran_rdy)
    dp_invalid <= cat(lit(0, width: 1).replicate(7), invalid_flag)
    cdp_rdma2dp_pd_i <= cat(dp_pd, dp2reg_done_f, eg2ig_done_f)
    skid_dp_vld <= mux(skid_flop_dp_rdy_f, dp_vld, skid_flop_dp_vld)
    skid_cdp_rdma2dp_pd_i <= mux(skid_flop_dp_rdy_f, cdp_rdma2dp_pd_i, skid_flop_cdp_rdma2dp_pd_i)
    skid_dp_rdy_f <= (pipe_skid_dp_rdy_f | (~pipe_skid_dp_vld))
    pipe_skid_dp_rdy_f <= cdp_rdma2dp_ready
    cdp_rdma2dp_valid_f <= pipe_skid_dp_vld
    cdp_rdma2dp_pd_o <= pipe_skid_cdp_rdma2dp_pd_i
    dp_rdy <= dp_rdy_f
    eg2ig_done_flag <= cdp_rdma2dp_pd_o[0]
    dp2reg_done_flag <= cdp_rdma2dp_pd_o[1]
    cdp_rdma2dp_pd <= cdp_rdma2dp_pd_o[34..2]
    cdp_rdma2dp_valid <= cdp_rdma2dp_valid_f
    dp2reg_done <= ((cdp_rdma2dp_valid_f & cdp_rdma2dp_ready) & dp2reg_done_flag)
    eg2ig_done <= ((cdp_rdma2dp_valid_f & cdp_rdma2dp_ready) & eg2ig_done_flag)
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
      dp_invalid, dp_last_c, dp_last_h, dp_last_w, dp_b_sync, dp_pos_c, dp_width, dp_pos_w, dp_data
    )
    ro0_wr_rdys <= cat(
      u_ro7_fifo_ro_wr_prdy, u_ro6_fifo_ro_wr_prdy, u_ro5_fifo_ro_wr_prdy, u_ro4_fifo_ro_wr_prdy,
      u_ro3_fifo_ro_wr_prdy, u_ro2_fifo_ro_wr_prdy, u_ro1_fifo_ro_wr_prdy, u_ro0_fifo_ro_wr_prdy
    )
  end
end
