# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter1_Bool.sv:2 (fixed configuration)
class Arbiter1Bool < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter1_Bool"
  end

  output :io_in_0_ready
  input :io_out_ready

  behavior do
    io_in_0_ready <= io_out_ready
  end
end
