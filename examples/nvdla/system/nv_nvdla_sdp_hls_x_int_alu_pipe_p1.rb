# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_X_int_alu.v:119 (fixed configuration)
class NvNvdlaSdpHlsXIntAluPipeP1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_X_INT_ALU_pipe_p1"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :alu_data_sync, width: 32
  input :alu_op_shift, width: 32
  input :alu_shift_prdy
  input :alu_sync_pvld
  output :alu_data_reg, width: 32
  output :alu_shift_pvld
  output :alu_sync_prdy
  output :operand_shift, width: 32

  wire :p1_pipe_data, width: 64
  wire :p1_pipe_ready
  wire :p1_pipe_ready_bc
  wire :p1_pipe_valid
  wire :p1_skid_catch
  wire :p1_skid_data, width: 64
  wire :p1_skid_pipe_data, width: 64
  wire :p1_skid_pipe_ready
  wire :p1_skid_pipe_valid
  wire :p1_skid_ready
  wire :p1_skid_ready_flop
  wire :p1_skid_valid
  wire :p1_assert_clk

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p1_skid_valid: 0, p1_skid_ready_flop: 1, alu_sync_prdy: 1 } do
    p1_skid_valid <= mux(p1_skid_valid, (~p1_skid_pipe_ready), p1_skid_catch)
    p1_skid_ready_flop <= p1_skid_ready
    alu_sync_prdy <= p1_skid_ready
  end

  sequential clock: :nvdla_core_clk do
    p1_skid_data <= mux(p1_skid_catch, cat(alu_op_shift, alu_data_sync), p1_skid_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p1_pipe_valid: 0 } do
    p1_pipe_valid <= mux(p1_pipe_ready_bc, p1_skid_pipe_valid, lit(1, width: 1))
  end

  sequential clock: :nvdla_core_clk do
    p1_pipe_data <= mux((p1_pipe_ready_bc & p1_skid_pipe_valid), p1_skid_pipe_data, p1_pipe_data)
  end

  behavior do
    p1_skid_catch <= ((alu_sync_pvld & p1_skid_ready_flop) & (~p1_skid_pipe_ready))
    p1_skid_ready <= mux(p1_skid_valid, p1_skid_pipe_ready, (~((alu_sync_pvld & p1_skid_ready_flop) & (~p1_skid_pipe_ready))))
    p1_skid_pipe_valid <= mux(p1_skid_ready_flop, alu_sync_pvld, p1_skid_valid)
    p1_skid_pipe_data <= mux(p1_skid_ready_flop, cat(alu_op_shift, alu_data_sync), p1_skid_data)
    p1_pipe_ready_bc <= (p1_pipe_ready | (~p1_pipe_valid))
    p1_skid_pipe_ready <= p1_pipe_ready_bc
    alu_shift_pvld <= p1_pipe_valid
    p1_pipe_ready <= alu_shift_prdy
    alu_data_reg <= p1_pipe_data[31..0]
    operand_shift <= p1_pipe_data[63..32]
    p1_assert_clk <= nvdla_core_clk
  end
end
