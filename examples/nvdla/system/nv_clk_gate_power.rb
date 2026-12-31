# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/NV_CLK_gate_power.v:2 (fixed configuration)
class NvClkGatePower < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_CLK_gate_power"
  end

  input :clk
  input :reset_
  input :clk_en
  output :clk_gated

  wire :p_clkgate_TE

  instance :p_clkgate, Cklnqd12
  port :p_clkgate_TE => [:p_clkgate, :TE]
  port :clk_en => [:p_clkgate, :E]
  port :clk => [:p_clkgate, :CP]
  port [:p_clkgate, :Q] => :clk_gated

  behavior do
    p_clkgate_TE <= lit(0, width: 1)
  end
end
