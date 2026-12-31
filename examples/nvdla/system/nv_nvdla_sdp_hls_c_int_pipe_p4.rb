# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_C_int.v:432 (fixed configuration)
class NvNvdlaSdpHlsCIntPipeP4 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_C_INT_pipe_p4"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cvt_dout, width: 16
  input :cvt_out_prdy
  input :cvt_sat
  input :final_out_pvld
  output :cvt_data_out, width: 16
  output :cvt_out_pvld
  output :cvt_sat_out
  output :final_out_prdy

  wire :p4_pipe_data, width: 17
  wire :p4_pipe_ready
  wire :p4_pipe_ready_bc
  wire :p4_pipe_valid
  wire :p4_skid_catch
  wire :p4_skid_data, width: 17
  wire :p4_skid_pipe_data, width: 17
  wire :p4_skid_pipe_ready
  wire :p4_skid_pipe_valid
  wire :p4_skid_ready
  wire :p4_skid_ready_flop
  wire :p4_skid_valid
  wire :p4_assert_clk

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p4_skid_valid: 0, p4_skid_ready_flop: 1, final_out_prdy: 1 } do
    p4_skid_valid <= mux(p4_skid_valid, (~p4_skid_pipe_ready), p4_skid_catch)
    p4_skid_ready_flop <= p4_skid_ready
    final_out_prdy <= p4_skid_ready
  end

  sequential clock: :nvdla_core_clk do
    p4_skid_data <= mux(p4_skid_catch, cat(cvt_sat, cvt_dout), p4_skid_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p4_pipe_valid: 0 } do
    p4_pipe_valid <= mux(p4_pipe_ready_bc, p4_skid_pipe_valid, lit(1, width: 1))
  end

  sequential clock: :nvdla_core_clk do
    p4_pipe_data <= mux((p4_pipe_ready_bc & p4_skid_pipe_valid), p4_skid_pipe_data, p4_pipe_data)
  end

  behavior do
    p4_skid_catch <= ((final_out_pvld & p4_skid_ready_flop) & (~p4_skid_pipe_ready))
    p4_skid_ready <= mux(p4_skid_valid, p4_skid_pipe_ready, (~((final_out_pvld & p4_skid_ready_flop) & (~p4_skid_pipe_ready))))
    p4_skid_pipe_valid <= mux(p4_skid_ready_flop, final_out_pvld, p4_skid_valid)
    p4_skid_pipe_data <= mux(p4_skid_ready_flop, cat(cvt_sat, cvt_dout), p4_skid_data)
    p4_pipe_ready_bc <= (p4_pipe_ready | (~p4_pipe_valid))
    p4_skid_pipe_ready <= p4_pipe_ready_bc
    cvt_out_pvld <= p4_pipe_valid
    p4_pipe_ready <= cvt_out_prdy
    cvt_data_out <= p4_pipe_data[15..0]
    cvt_sat_out <= p4_pipe_data[16]
    p4_assert_clk <= nvdla_core_clk
  end
end
