# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/MUX2HDD2.v:2 (fixed configuration)
class Mux2hdd2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "MUX2HDD2"
  end

  input :I0
  input :I1
  input :S
  output :Z

  behavior do
    self.Z <= mux(self.S, self.I1, self.I0)
  end
end
