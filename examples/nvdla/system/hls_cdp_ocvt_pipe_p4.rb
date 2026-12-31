# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/HLS_cdp_ocvt.v:416 (fixed configuration)
class HlsCdpOcvtPipeP4 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "HLS_cdp_OCVT_pipe_p4"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :chn_out_prdy
  input :mul_out_pvld
  input :tru_dout, width: 8
  output :chn_data_out, width: 8
  output :chn_out_pvld
  output :mul_out_prdy

  wire :p4_pipe_data, width: 8
  wire :p4_pipe_ready
  wire :p4_pipe_ready_bc
  wire :p4_pipe_valid
  wire :p4_skid_catch
  wire :p4_skid_data, width: 8
  wire :p4_skid_pipe_data, width: 8
  wire :p4_skid_pipe_ready
  wire :p4_skid_pipe_valid
  wire :p4_skid_ready
  wire :p4_skid_ready_flop
  wire :p4_skid_valid
  wire :p4_assert_clk

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p4_skid_valid: 0, p4_skid_ready_flop: 1, mul_out_prdy: 1 } do
    p4_skid_valid <= mux(p4_skid_valid, (~p4_skid_pipe_ready), p4_skid_catch)
    p4_skid_ready_flop <= p4_skid_ready
    mul_out_prdy <= p4_skid_ready
  end

  sequential clock: :nvdla_core_clk do
    p4_skid_data <= mux(p4_skid_catch, tru_dout, p4_skid_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { p4_pipe_valid: 0 } do
    p4_pipe_valid <= mux(p4_pipe_ready_bc, p4_skid_pipe_valid, lit(1, width: 1))
  end

  sequential clock: :nvdla_core_clk do
    p4_pipe_data <= mux((p4_pipe_ready_bc & p4_skid_pipe_valid), p4_skid_pipe_data, p4_pipe_data)
  end

  behavior do
    p4_skid_catch <= ((mul_out_pvld & p4_skid_ready_flop) & (~p4_skid_pipe_ready))
    p4_skid_ready <= mux(p4_skid_valid, p4_skid_pipe_ready, (~((mul_out_pvld & p4_skid_ready_flop) & (~p4_skid_pipe_ready))))
    p4_skid_pipe_valid <= mux(p4_skid_ready_flop, mul_out_pvld, p4_skid_valid)
    p4_skid_pipe_data <= mux(p4_skid_ready_flop, tru_dout, p4_skid_data)
    p4_pipe_ready_bc <= (p4_pipe_ready | (~p4_pipe_valid))
    p4_skid_pipe_ready <= p4_pipe_ready_bc
    chn_out_pvld <= p4_pipe_valid
    p4_pipe_ready <= chn_out_prdy
    chn_data_out <= p4_pipe_data
    p4_assert_clk <= nvdla_core_clk
  end
end
