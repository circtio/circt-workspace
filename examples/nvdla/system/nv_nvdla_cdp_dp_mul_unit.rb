# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_MUL_unit.v:2 (fixed configuration)
class NvNvdlaCdpDpMulUnit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_MUL_unit"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :mul_ina_pd, width: 9
  input :mul_inb_pd, width: 16
  input :mul_unit_rdy
  input :mul_vld
  output :mul_rdy
  output :mul_unit_pd, width: 25
  output :mul_unit_vld

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mul_unit_pd: 0 } do
    mul_unit_pd <= mux((mul_vld & mul_rdy), (mul_inb_pd.resize(25, signed: true) * mul_ina_pd.resize(25, signed: true)).resize(25), mul_unit_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mul_unit_vld: 0 } do
    mul_unit_vld <= mux(mul_vld, lit(1, width: 1), mux(mul_unit_rdy, lit(0, width: 1), mul_unit_vld))
  end

  behavior do
    mul_rdy <= ((~mul_unit_vld) | mul_unit_rdy)
  end
end
