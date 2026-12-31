# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_X_int_relu.v:41 (fixed configuration)
class NvNvdlaSdpHlsXIntReluPipeP1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_X_INT_RELU_pipe_p1"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :relu_dout, width: 32
  input :relu_out_prdy
  input :trt_out_pvld
  output :relu_data_out, width: 32
  output :relu_out_pvld
  output :trt_out_prdy

  wire :p1_pipe_data, width: 32
  wire :p1_pipe_ready
  wire :p1_pipe_ready_bc
  wire :p1_pipe_valid
  wire :p1_skid_catch
  wire :p1_skid_data, width: 32
  wire :p1_skid_pipe_data, width: 32
  wire :p1_skid_pipe_ready
  wire :p1_skid_pipe_valid
  wire :p1_skid_ready
  wire :p1_skid_ready_flop
  wire :p1_skid_valid
  wire :p1_assert_clk

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p1_skid_valid: 0, p1_skid_ready_flop: 1, trt_out_prdy: 1 } do
    p1_skid_valid <= mux(p1_skid_valid, (~p1_skid_pipe_ready), p1_skid_catch)
    p1_skid_ready_flop <= p1_skid_ready
    trt_out_prdy <= p1_skid_ready
  end

  sequential clock: :nvdla_core_clk do
    p1_skid_data <= mux(p1_skid_catch, relu_dout, p1_skid_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p1_pipe_valid: 0 } do
    p1_pipe_valid <= mux(p1_pipe_ready_bc, p1_skid_pipe_valid, lit(1, width: 1))
  end

  sequential clock: :nvdla_core_clk do
    p1_pipe_data <= mux((p1_pipe_ready_bc & p1_skid_pipe_valid), p1_skid_pipe_data, p1_pipe_data)
  end

  behavior do
    p1_skid_catch <= ((trt_out_pvld & p1_skid_ready_flop) & (~p1_skid_pipe_ready))
    p1_skid_ready <= mux(p1_skid_valid, p1_skid_pipe_ready, (~((trt_out_pvld & p1_skid_ready_flop) & (~p1_skid_pipe_ready))))
    p1_skid_pipe_valid <= mux(p1_skid_ready_flop, trt_out_pvld, p1_skid_valid)
    p1_skid_pipe_data <= mux(p1_skid_ready_flop, relu_dout, p1_skid_data)
    p1_pipe_ready_bc <= (p1_pipe_ready | (~p1_pipe_valid))
    p1_skid_pipe_ready <= p1_pipe_ready_bc
    relu_out_pvld <= p1_pipe_valid
    p1_pipe_ready <= relu_out_prdy
    relu_data_out <= p1_pipe_data
    p1_assert_clk <= nvdla_core_clk
  end
end
