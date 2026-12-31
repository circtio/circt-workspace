# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_DMAIF_wr.v:2 (fixed configuration)
class NvNvdlaDmaifWr < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_DMAIF_wr"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :reg2dp_dst_ram_type
  output :mcif_wr_req_pd, width: 66
  output :mcif_wr_req_valid
  input :mcif_wr_req_ready
  input :mcif_wr_rsp_complete
  input :dmaif_wr_req_pd, width: 66
  input :dmaif_wr_req_pvld
  output :dmaif_wr_req_prdy
  output :dmaif_wr_rsp_complete

  wire :dma_wr_req_type
  wire :mc_dma_wr_req_vld
  wire :mc_dma_wr_req_rdy
  wire :mc_wr_req_rdyi
  wire :wr_req_rdyi
  wire :mc_dma_wr_req_rdy_f
  wire :skid_flop_mc_dma_wr_req_rdy_f
  wire :skid_flop_mc_dma_wr_req_vld
  wire :skid_flop_dmaif_wr_req_pd, width: 66
  wire :pipe_skid_mc_dma_wr_req_vld
  wire :pipe_skid_dmaif_wr_req_pd, width: 66
  wire :skid_mc_dma_wr_req_vld
  wire :skid_dmaif_wr_req_pd, width: 66
  wire :skid_mc_dma_wr_req_rdy_f
  wire :pipe_skid_mc_dma_wr_req_rdy_f
  wire :ack_top_rdy
  wire :releasing
  wire :ack_top_vld
  wire :ack_top_id
  wire :ack_bot_rdy
  wire :ack_bot_vld
  wire :ack_bot_id
  wire :ack_raw_rdy
  wire :ack_raw_id
  wire :ack_raw_vld
  wire :require_ack
  wire :mc_int_wr_rsp_complete
  wire :mc_dma_wr_rsp_complete
  wire :mc_pending
  wire :mc_releasing

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mc_dma_wr_req_rdy_f: 1, skid_flop_mc_dma_wr_req_rdy_f: 1 } do
    mc_dma_wr_req_rdy_f <= skid_mc_dma_wr_req_rdy_f
    skid_flop_mc_dma_wr_req_rdy_f <= skid_mc_dma_wr_req_rdy_f
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_mc_dma_wr_req_vld: 0 } do
    skid_flop_mc_dma_wr_req_vld <= mux(skid_flop_mc_dma_wr_req_rdy_f, mc_dma_wr_req_vld, skid_flop_mc_dma_wr_req_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_dmaif_wr_req_pd <= mux((skid_flop_mc_dma_wr_req_rdy_f & mc_dma_wr_req_vld), dmaif_wr_req_pd, skid_flop_dmaif_wr_req_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_mc_dma_wr_req_vld: 0 } do
    pipe_skid_mc_dma_wr_req_vld <= mux(skid_mc_dma_wr_req_rdy_f, skid_mc_dma_wr_req_vld, pipe_skid_mc_dma_wr_req_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_dmaif_wr_req_pd <= mux((skid_mc_dma_wr_req_rdy_f & skid_mc_dma_wr_req_vld), skid_dmaif_wr_req_pd, pipe_skid_dmaif_wr_req_pd)
  end

  sequential clock: :nvdla_core_clk do
    ack_bot_id <= mux((ack_raw_vld & ack_raw_rdy), ack_raw_id, ack_bot_id)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ack_bot_vld: 0 } do
    ack_bot_vld <= mux(ack_raw_rdy, ack_raw_vld, ack_bot_vld)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ack_top_id: 0 } do
    ack_top_id <= mux((ack_bot_vld & ack_bot_rdy), ack_bot_id, ack_top_id)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ack_top_vld: 0 } do
    ack_top_vld <= mux(ack_bot_rdy, ack_bot_vld, ack_top_vld)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mc_dma_wr_rsp_complete: 0 } do
    mc_dma_wr_rsp_complete <= mc_int_wr_rsp_complete
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dmaif_wr_rsp_complete: 0 } do
    dmaif_wr_rsp_complete <= releasing
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mc_pending: 0 } do
    mc_pending <= case_expr(ack_top_id.resize(32), {
      0 => mux(mc_dma_wr_rsp_complete, lit(1, width: 1), mc_pending),
      1 => mux(mc_pending, lit(0, width: 1), mc_pending)
    }, default: mc_pending, width: 1)
  end

  behavior do
    dma_wr_req_type <= reg2dp_dst_ram_type
    wr_req_rdyi <= mc_wr_req_rdyi
    mc_dma_wr_req_vld <= (dmaif_wr_req_pvld & (dma_wr_req_type == lit(1, width: 1)))
    mc_wr_req_rdyi <= (mc_dma_wr_req_rdy & (dma_wr_req_type == lit(1, width: 1)))
    dmaif_wr_req_prdy <= wr_req_rdyi
    skid_mc_dma_wr_req_vld <= mux(skid_flop_mc_dma_wr_req_rdy_f, mc_dma_wr_req_vld, skid_flop_mc_dma_wr_req_vld)
    skid_dmaif_wr_req_pd <= mux(skid_flop_mc_dma_wr_req_rdy_f, dmaif_wr_req_pd, skid_flop_dmaif_wr_req_pd)
    skid_mc_dma_wr_req_rdy_f <= (pipe_skid_mc_dma_wr_req_rdy_f | (~pipe_skid_mc_dma_wr_req_vld))
    pipe_skid_mc_dma_wr_req_rdy_f <= mcif_wr_req_ready
    mcif_wr_req_valid <= pipe_skid_mc_dma_wr_req_vld
    mcif_wr_req_pd <= pipe_skid_dmaif_wr_req_pd
    mc_dma_wr_req_rdy <= mc_dma_wr_req_rdy_f
    mc_int_wr_rsp_complete <= mcif_wr_rsp_complete
    require_ack <= ((dmaif_wr_req_pd[65].resize(32) == lit(0, width: 32)) & (dmaif_wr_req_pd[45].resize(32) == lit(1, width: 32)))
    ack_raw_vld <= ((dmaif_wr_req_pvld & wr_req_rdyi) & require_ack)
    ack_raw_id <= dma_wr_req_type
    ack_raw_rdy <= (ack_bot_rdy | (~ack_bot_vld))
    ack_bot_rdy <= (ack_top_rdy | (~ack_top_vld))
    ack_top_rdy <= releasing
    mc_releasing <= ((ack_top_id == lit(1, width: 1)) & (mc_dma_wr_rsp_complete | mc_pending))
    releasing <= mc_releasing
  end
end
