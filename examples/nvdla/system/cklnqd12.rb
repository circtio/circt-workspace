# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/CKLNQD12.v:2 (fixed configuration)
class Cklnqd12 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "CKLNQD12"
  end

  input :TE
  input :E
  input :CP
  output :Q

  wire :qd
  wire :CP_n

  sequential clock: :CP_n do
    qd <= (self.TE | self.E)
  end

  behavior do
    self.CP_n <= (~self.CP)
    self.Q <= (self.CP & qd)
  end
end
