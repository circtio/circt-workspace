# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/p_SSYNC2DO_C_PP.v:2 (fixed configuration)
class PSsync2doCPp < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "p_SSYNC2DO_C_PP"
  end

  input :clk
  input :d
  input :clr_
  output :q

  wire :d0

  sequential clock: :clk, reset: :clr_, reset_active_low: true,
             reset_values: { d0: 0, q: 0 } do
    d0 <= cat(d0, d)[0]
    q <= cat(d0, d)[1]
  end
end
