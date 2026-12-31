# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_eg.v:2 (fixed configuration)
class NvNvdlaMcifWriteEg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_eg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cq_rd0_pvld
  input :cq_rd0_pd, width: 3
  output :cq_rd0_prdy
  input :cq_rd1_pvld
  input :cq_rd1_pd, width: 3
  output :cq_rd1_prdy
  input :cq_rd2_pvld
  input :cq_rd2_pd, width: 3
  output :cq_rd2_prdy
  input :cq_rd3_pvld
  input :cq_rd3_pd, width: 3
  output :cq_rd3_prdy
  input :cq_rd4_pvld
  input :cq_rd4_pd, width: 3
  output :cq_rd4_prdy
  output :mcif2sdp_wr_rsp_complete
  output :mcif2pdp_wr_rsp_complete
  output :mcif2cdp_wr_rsp_complete
  output :eg2ig_axi_len, width: 2
  output :eg2ig_axi_vld
  input :noc2mcif_axi_b_bid, width: 8
  input :noc2mcif_axi_b_bvalid
  output :noc2mcif_axi_b_bready

  wire :iflop_axi_axid, width: 3
  wire :iflop_axi_vld
  wire :iflop_axi_rdy
  wire :iflop_axi_rdy0
  wire :iflop_axi_vld0
  wire :cq_rd0_len, width: 2
  wire :iflop_axi_rdy1
  wire :iflop_axi_vld1
  wire :cq_rd1_len, width: 2
  wire :iflop_axi_rdy2
  wire :iflop_axi_vld2
  wire :cq_rd2_len, width: 2
  wire :iflop_axi_rdy3
  wire :iflop_axi_vld3
  wire :cq_rd3_len, width: 2
  wire :iflop_axi_rdy4
  wire :iflop_axi_vld4
  wire :cq_rd4_len, width: 2
  wire :sdp_cq_rd_pvld
  wire :sdp_cq_rd_ack
  wire :sdp_axi_vld
  wire :pdp_cq_rd_pvld
  wire :pdp_cq_rd_ack
  wire :pdp_axi_vld
  wire :cdp_cq_rd_pvld
  wire :cdp_cq_rd_ack
  wire :cdp_axi_vld
  wire :u_pipe_noc2mcif_axi_b_bid, width: 3

  instance :u_pipe, NvNvdlaMcifWriteEgPipe
  port :nvdla_core_clk => [:u_pipe, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_pipe, :nvdla_core_rstn]
  port [:u_pipe, :iflop_axi_axid] => :iflop_axi_axid
  port [:u_pipe, :iflop_axi_vld] => :iflop_axi_vld
  port :iflop_axi_rdy => [:u_pipe, :iflop_axi_rdy]
  port :u_pipe_noc2mcif_axi_b_bid => [:u_pipe, :noc2mcif_axi_b_bid]
  port :noc2mcif_axi_b_bvalid => [:u_pipe, :noc2mcif_axi_b_bvalid]
  port [:u_pipe, :noc2mcif_axi_b_bready] => :noc2mcif_axi_b_bready

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mcif2sdp_wr_rsp_complete: 0 } do
    mcif2sdp_wr_rsp_complete <= ((sdp_axi_vld & sdp_cq_rd_ack) & sdp_cq_rd_pvld)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mcif2pdp_wr_rsp_complete: 0 } do
    mcif2pdp_wr_rsp_complete <= ((pdp_axi_vld & pdp_cq_rd_ack) & pdp_cq_rd_pvld)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mcif2cdp_wr_rsp_complete: 0 } do
    mcif2cdp_wr_rsp_complete <= ((cdp_axi_vld & cdp_cq_rd_ack) & cdp_cq_rd_pvld)
  end

  behavior do
    iflop_axi_rdy0 <= (cq_rd0_pvld & (iflop_axi_axid.resize(32) == lit(0, width: 32)))
    iflop_axi_vld0 <= (iflop_axi_vld & (iflop_axi_axid.resize(32) == lit(0, width: 32)))
    cq_rd0_len <= cq_rd0_pd[2..1]
    cq_rd0_prdy <= iflop_axi_vld0
    iflop_axi_rdy1 <= (cq_rd1_pvld & (iflop_axi_axid.resize(32) == lit(1, width: 32)))
    iflop_axi_vld1 <= (iflop_axi_vld & (iflop_axi_axid.resize(32) == lit(1, width: 32)))
    cq_rd1_len <= cq_rd1_pd[2..1]
    cq_rd1_prdy <= iflop_axi_vld1
    iflop_axi_rdy2 <= (cq_rd2_pvld & (iflop_axi_axid.resize(32) == lit(2, width: 32)))
    iflop_axi_vld2 <= (iflop_axi_vld & (iflop_axi_axid.resize(32) == lit(2, width: 32)))
    cq_rd2_len <= cq_rd2_pd[2..1]
    cq_rd2_prdy <= iflop_axi_vld2
    iflop_axi_rdy3 <= (cq_rd3_pvld & (iflop_axi_axid.resize(32) == lit(3, width: 32)))
    iflop_axi_vld3 <= (iflop_axi_vld & (iflop_axi_axid.resize(32) == lit(3, width: 32)))
    cq_rd3_len <= cq_rd3_pd[2..1]
    cq_rd3_prdy <= iflop_axi_vld3
    iflop_axi_rdy4 <= (cq_rd4_pvld & (iflop_axi_axid.resize(32) == lit(4, width: 32)))
    iflop_axi_vld4 <= (iflop_axi_vld & (iflop_axi_axid.resize(32) == lit(4, width: 32)))
    cq_rd4_len <= cq_rd4_pd[2..1]
    cq_rd4_prdy <= iflop_axi_vld4
    iflop_axi_rdy <= ((((iflop_axi_rdy0 | iflop_axi_rdy1) | iflop_axi_rdy2) | iflop_axi_rdy3) | iflop_axi_rdy4)
    eg2ig_axi_vld <= (iflop_axi_vld & iflop_axi_rdy)
    _eg2ig_axi_len_1 = mux((lit(1, width: 1) == iflop_axi_vld3), cq_rd3_len, mux((lit(1, width: 1) == iflop_axi_vld4), cq_rd4_len, lit(0, width: 2)))
    _eg2ig_axi_len_2 = mux((lit(1, width: 1) == iflop_axi_vld1), cq_rd1_len, mux((lit(1, width: 1) == iflop_axi_vld2), cq_rd2_len, _eg2ig_axi_len_1))
    eg2ig_axi_len <= mux((lit(1, width: 1) == iflop_axi_vld0), cq_rd0_len, _eg2ig_axi_len_2)
    sdp_cq_rd_pvld <= cq_rd1_pvld
    sdp_cq_rd_ack <= cq_rd1_pd[0]
    sdp_axi_vld <= (iflop_axi_vld & (iflop_axi_axid.resize(4) == lit(1, width: 4)))
    pdp_cq_rd_pvld <= cq_rd2_pvld
    pdp_cq_rd_ack <= cq_rd2_pd[0]
    pdp_axi_vld <= (iflop_axi_vld & (iflop_axi_axid.resize(4) == lit(2, width: 4)))
    cdp_cq_rd_pvld <= cq_rd3_pvld
    cdp_cq_rd_ack <= cq_rd3_pd[0]
    cdp_axi_vld <= (iflop_axi_vld & (iflop_axi_axid.resize(4) == lit(3, width: 4)))
    u_pipe_noc2mcif_axi_b_bid <= noc2mcif_axi_b_bid[2..0]
  end
end
