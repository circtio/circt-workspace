# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_C_int.v:327 (fixed configuration)
class NvNvdlaSdpHlsCIntPipeP3 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_C_INT_pipe_p3"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :mul_out_pvld
  input :sat_dout
  input :tru_dout, width: 17
  input :tru_out_prdy
  output :mul_out_prdy
  output :sat_out
  output :tru_out, width: 17
  output :tru_out_pvld

  wire :p3_pipe_data, width: 18
  wire :p3_pipe_ready
  wire :p3_pipe_ready_bc
  wire :p3_pipe_valid
  wire :p3_skid_catch
  wire :p3_skid_data, width: 18
  wire :p3_skid_pipe_data, width: 18
  wire :p3_skid_pipe_ready
  wire :p3_skid_pipe_valid
  wire :p3_skid_ready
  wire :p3_skid_ready_flop
  wire :p3_skid_valid
  wire :p3_assert_clk

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p3_skid_valid: 0, p3_skid_ready_flop: 1, mul_out_prdy: 1 } do
    p3_skid_valid <= mux(p3_skid_valid, (~p3_skid_pipe_ready), p3_skid_catch)
    p3_skid_ready_flop <= p3_skid_ready
    mul_out_prdy <= p3_skid_ready
  end

  sequential clock: :nvdla_core_clk do
    p3_skid_data <= mux(p3_skid_catch, cat(sat_dout, tru_dout), p3_skid_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p3_pipe_valid: 0 } do
    p3_pipe_valid <= mux(p3_pipe_ready_bc, p3_skid_pipe_valid, lit(1, width: 1))
  end

  sequential clock: :nvdla_core_clk do
    p3_pipe_data <= mux((p3_pipe_ready_bc & p3_skid_pipe_valid), p3_skid_pipe_data, p3_pipe_data)
  end

  behavior do
    p3_skid_catch <= ((mul_out_pvld & p3_skid_ready_flop) & (~p3_skid_pipe_ready))
    p3_skid_ready <= mux(p3_skid_valid, p3_skid_pipe_ready, (~((mul_out_pvld & p3_skid_ready_flop) & (~p3_skid_pipe_ready))))
    p3_skid_pipe_valid <= mux(p3_skid_ready_flop, mul_out_pvld, p3_skid_valid)
    p3_skid_pipe_data <= mux(p3_skid_ready_flop, cat(sat_dout, tru_dout), p3_skid_data)
    p3_pipe_ready_bc <= (p3_pipe_ready | (~p3_pipe_valid))
    p3_skid_pipe_ready <= p3_pipe_ready_bc
    tru_out_pvld <= p3_pipe_valid
    p3_pipe_ready <= tru_out_prdy
    tru_out <= p3_pipe_data[16..0]
    sat_out <= p3_pipe_data[17]
    p3_assert_clk <= nvdla_core_clk
  end
end
