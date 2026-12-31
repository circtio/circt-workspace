# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_CVT_cell.v:229 (fixed configuration)
class NvNvdlaCdmaCvtCellPipeP2 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_CVT_CELL_pipe_p2"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :mul_dout, width: 34
  input :mul_out_prdy
  input :sub_out_pvld
  output :mul_data_out, width: 34
  output :mul_out_pvld
  output :sub_out_prdy

  wire :p2_pipe_data, width: 34
  wire :p2_pipe_ready
  wire :p2_pipe_ready_bc
  wire :p2_pipe_valid
  wire :p2_skid_catch
  wire :p2_skid_data, width: 34
  wire :p2_skid_pipe_data, width: 34
  wire :p2_skid_pipe_ready
  wire :p2_skid_pipe_valid
  wire :p2_skid_ready
  wire :p2_skid_ready_flop
  wire :p2_skid_valid
  wire :p2_assert_clk

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p2_skid_valid: 0, p2_skid_ready_flop: 1, sub_out_prdy: 1 } do
    p2_skid_valid <= mux(p2_skid_valid, (~p2_skid_pipe_ready), p2_skid_catch)
    p2_skid_ready_flop <= p2_skid_ready
    sub_out_prdy <= p2_skid_ready
  end

  sequential clock: :nvdla_core_clk do
    p2_skid_data <= mux(p2_skid_catch, mul_dout, p2_skid_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p2_pipe_valid: 0 } do
    p2_pipe_valid <= mux(p2_pipe_ready_bc, p2_skid_pipe_valid, lit(1, width: 1))
  end

  sequential clock: :nvdla_core_clk do
    p2_pipe_data <= mux((p2_pipe_ready_bc & p2_skid_pipe_valid), p2_skid_pipe_data, p2_pipe_data)
  end

  behavior do
    p2_skid_catch <= ((sub_out_pvld & p2_skid_ready_flop) & (~p2_skid_pipe_ready))
    p2_skid_ready <= mux(p2_skid_valid, p2_skid_pipe_ready, (~((sub_out_pvld & p2_skid_ready_flop) & (~p2_skid_pipe_ready))))
    p2_skid_pipe_valid <= mux(p2_skid_ready_flop, sub_out_pvld, p2_skid_valid)
    p2_skid_pipe_data <= mux(p2_skid_ready_flop, mul_dout, p2_skid_data)
    p2_pipe_ready_bc <= (p2_pipe_ready | (~p2_pipe_valid))
    p2_skid_pipe_ready <= p2_pipe_ready_bc
    mul_out_pvld <= p2_pipe_valid
    p2_pipe_ready <= mul_out_prdy
    mul_data_out <= p2_pipe_data
    p2_assert_clk <= nvdla_core_clk
  end
end
