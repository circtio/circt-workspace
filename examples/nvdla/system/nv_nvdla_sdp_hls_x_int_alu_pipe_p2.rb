# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_X_int_alu.v:224 (fixed configuration)
class NvNvdlaSdpHlsXIntAluPipeP2 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_X_INT_ALU_pipe_p2"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :alu_dout, width: 33
  input :alu_final_prdy
  input :alu_shift_pvld
  output :alu_data_final, width: 33
  output :alu_final_pvld
  output :alu_shift_prdy

  wire :p2_pipe_data, width: 33
  wire :p2_pipe_ready
  wire :p2_pipe_ready_bc
  wire :p2_pipe_valid
  wire :p2_skid_catch
  wire :p2_skid_data, width: 33
  wire :p2_skid_pipe_data, width: 33
  wire :p2_skid_pipe_ready
  wire :p2_skid_pipe_valid
  wire :p2_skid_ready
  wire :p2_skid_ready_flop
  wire :p2_skid_valid
  wire :p2_assert_clk

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p2_skid_valid: 0, p2_skid_ready_flop: 1, alu_shift_prdy: 1 } do
    p2_skid_valid <= mux(p2_skid_valid, (~p2_skid_pipe_ready), p2_skid_catch)
    p2_skid_ready_flop <= p2_skid_ready
    alu_shift_prdy <= p2_skid_ready
  end

  sequential clock: :nvdla_core_clk do
    p2_skid_data <= mux(p2_skid_catch, alu_dout, p2_skid_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p2_pipe_valid: 0 } do
    p2_pipe_valid <= mux(p2_pipe_ready_bc, p2_skid_pipe_valid, lit(1, width: 1))
  end

  sequential clock: :nvdla_core_clk do
    p2_pipe_data <= mux((p2_pipe_ready_bc & p2_skid_pipe_valid), p2_skid_pipe_data, p2_pipe_data)
  end

  behavior do
    p2_skid_catch <= ((alu_shift_pvld & p2_skid_ready_flop) & (~p2_skid_pipe_ready))
    p2_skid_ready <= mux(p2_skid_valid, p2_skid_pipe_ready, (~((alu_shift_pvld & p2_skid_ready_flop) & (~p2_skid_pipe_ready))))
    p2_skid_pipe_valid <= mux(p2_skid_ready_flop, alu_shift_pvld, p2_skid_valid)
    p2_skid_pipe_data <= mux(p2_skid_ready_flop, alu_dout, p2_skid_data)
    p2_pipe_ready_bc <= (p2_pipe_ready | (~p2_pipe_valid))
    p2_skid_pipe_ready <= p2_pipe_ready_bc
    alu_final_pvld <= p2_pipe_valid
    p2_pipe_ready <= alu_final_prdy
    alu_data_final <= p2_pipe_data
    p2_assert_clk <= nvdla_core_clk
  end
end
