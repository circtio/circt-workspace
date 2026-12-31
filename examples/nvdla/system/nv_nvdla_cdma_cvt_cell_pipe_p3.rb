# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_CVT_cell.v:328 (fixed configuration)
class NvNvdlaCdmaCvtCellPipeP3 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_CVT_CELL_pipe_p3"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :chn_dout, width: 16
  input :chn_out_prdy
  input :tru_out_pvld
  output :chn_data_out, width: 16
  output :chn_out_pvld
  output :tru_out_prdy

  wire :p3_pipe_data, width: 16
  wire :p3_pipe_ready
  wire :p3_pipe_ready_bc
  wire :p3_pipe_valid
  wire :p3_skid_catch
  wire :p3_skid_data, width: 16
  wire :p3_skid_pipe_data, width: 16
  wire :p3_skid_pipe_ready
  wire :p3_skid_pipe_valid
  wire :p3_skid_ready
  wire :p3_skid_ready_flop
  wire :p3_skid_valid
  wire :p3_assert_clk

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p3_skid_valid: 0, p3_skid_ready_flop: 1, tru_out_prdy: 1 } do
    p3_skid_valid <= mux(p3_skid_valid, (~p3_skid_pipe_ready), p3_skid_catch)
    p3_skid_ready_flop <= p3_skid_ready
    tru_out_prdy <= p3_skid_ready
  end

  sequential clock: :nvdla_core_clk do
    p3_skid_data <= mux(p3_skid_catch, chn_dout, p3_skid_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p3_pipe_valid: 0 } do
    p3_pipe_valid <= mux(p3_pipe_ready_bc, p3_skid_pipe_valid, lit(1, width: 1))
  end

  sequential clock: :nvdla_core_clk do
    p3_pipe_data <= mux((p3_pipe_ready_bc & p3_skid_pipe_valid), p3_skid_pipe_data, p3_pipe_data)
  end

  behavior do
    p3_skid_catch <= ((tru_out_pvld & p3_skid_ready_flop) & (~p3_skid_pipe_ready))
    p3_skid_ready <= mux(p3_skid_valid, p3_skid_pipe_ready, (~((tru_out_pvld & p3_skid_ready_flop) & (~p3_skid_pipe_ready))))
    p3_skid_pipe_valid <= mux(p3_skid_ready_flop, tru_out_pvld, p3_skid_valid)
    p3_skid_pipe_data <= mux(p3_skid_ready_flop, chn_dout, p3_skid_data)
    p3_pipe_ready_bc <= (p3_pipe_ready | (~p3_pipe_valid))
    p3_skid_pipe_ready <= p3_pipe_ready_bc
    chn_out_pvld <= p3_pipe_valid
    p3_pipe_ready <= chn_out_prdy
    chn_data_out <= p3_pipe_data
    p3_assert_clk <= nvdla_core_clk
  end
end
