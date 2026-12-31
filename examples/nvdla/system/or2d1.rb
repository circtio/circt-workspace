# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/OR2D1.v:2 (fixed configuration)
class Or2d1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "OR2D1"
  end

  input :A1
  input :A2
  output :Z

  behavior do
    self.Z <= (self.A1 | self.A2)
  end
end
