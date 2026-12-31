# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_cmux.v:2 (fixed configuration)
class NvNvdlaSdpCmux < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_cmux"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cacc2sdp_pd, width: 34
  input :cacc2sdp_valid
  input :op_en_load
  input :reg2dp_flying_mode
  input :reg2dp_nan_to_zero
  input :reg2dp_proc_precision, width: 2
  input :sdp_cmux2dp_ready
  input :sdp_mrdma2cmux_pd, width: 34
  input :sdp_mrdma2cmux_valid
  output :cacc2sdp_ready
  output :sdp_cmux2dp_pd, width: 32
  output :sdp_cmux2dp_valid
  output :sdp_mrdma2cmux_ready

  wire :cfg_flying_mode_on
  wire :cfg_proc_precision
  wire :cmux_in_en
  wire :cacc_rdy
  wire :cacc_vld
  wire :cacc_pd, width: 34
  wire :cmux_pd, width: 34
  wire :cmux_pd_batch_end
  wire :cmux_pd_layer_end
  wire :cmux_pd_flush_batch_end_NC
  wire :cmux_pd_flush_data, width: 32
  wire :cmux2dp_prdy
  wire :cmux2dp_pvld
  wire :cmux2dp_pd, width: 32
  wire :pipe_p1_cacc_pd, width: 34
  wire :pipe_p2_sdp_cmux2dp_pd, width: 32

  instance :pipe_p1, NvNvdlaSdpCmuxPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :cacc2sdp_pd => [:pipe_p1, :cacc2sdp_pd]
  port :cacc2sdp_valid => [:pipe_p1, :cacc2sdp_valid]
  port [:pipe_p1, :cacc2sdp_ready] => :cacc2sdp_ready
  port :cacc_rdy => [:pipe_p1, :cacc_rdy]
  port [:pipe_p1, :cacc_pd] => :pipe_p1_cacc_pd
  port [:pipe_p1, :cacc_vld] => :cacc_vld

  instance :pipe_p2, NvNvdlaSdpCmuxPipeP2
  port :nvdla_core_clk => [:pipe_p2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p2, :nvdla_core_rstn]
  port :cmux2dp_pd => [:pipe_p2, :cmux2dp_pd]
  port :cmux2dp_pvld => [:pipe_p2, :cmux2dp_pvld]
  port [:pipe_p2, :cmux2dp_prdy] => :cmux2dp_prdy
  port :sdp_cmux2dp_ready => [:pipe_p2, :sdp_cmux2dp_ready]
  port [:pipe_p2, :sdp_cmux2dp_pd] => :pipe_p2_sdp_cmux2dp_pd
  port [:pipe_p2, :sdp_cmux2dp_valid] => :sdp_cmux2dp_valid

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_flying_mode_on: 0 } do
    cfg_flying_mode_on <= (reg2dp_flying_mode == lit(1, width: 1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_proc_precision: 0 } do
    cfg_proc_precision <= (reg2dp_proc_precision == lit(2, width: 2))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmux_in_en: 0 } do
    cmux_in_en <= mux(op_en_load, lit(1, width: 1), mux(((cmux_pd_layer_end & cmux2dp_pvld) & cmux2dp_prdy), lit(0, width: 1), cmux_in_en))
  end

  behavior do
    cmux2dp_pvld <= (cmux_in_en & mux(cfg_flying_mode_on, cacc_vld, sdp_mrdma2cmux_valid))
    cacc_rdy <= ((cmux_in_en & cfg_flying_mode_on) & cmux2dp_prdy)
    sdp_mrdma2cmux_ready <= ((cmux_in_en & (~cfg_flying_mode_on)) & cmux2dp_prdy)
    cmux_pd <= mux(cfg_flying_mode_on, cacc_pd, sdp_mrdma2cmux_pd)
    cmux_pd_batch_end <= cmux_pd[32]
    cmux_pd_layer_end <= cmux_pd[33]
    cmux_pd_flush_batch_end_NC <= cmux_pd_batch_end
    cmux2dp_pd <= cmux_pd[31..0]
    cacc_pd <= pipe_p1_cacc_pd
    sdp_cmux2dp_pd <= pipe_p2_sdp_cmux2dp_pd
  end
end
