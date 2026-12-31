# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/OptimizationBarrier_UInt.sv:2 (fixed configuration)
class OptimizationBarrierUInt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "OptimizationBarrier_UInt"
  end

  input :io_x, width: 3
  output :io_y, width: 3

  behavior do
    io_y <= io_x
  end
end
