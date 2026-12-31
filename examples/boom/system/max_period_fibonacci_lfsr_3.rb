# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/MaxPeriodFibonacciLFSR_3.sv:46 (fixed configuration)
class MaxPeriodFibonacciLfsr3 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "MaxPeriodFibonacciLFSR_3"
  end

  input :clock
  input :reset
  output :io_out_0
  output :io_out_1
  output :io_out_2
  output :io_out_3
  output :io_out_4
  output :io_out_5

  wire :state_0
  wire :state_1
  wire :state_2
  wire :state_3
  wire :state_4
  wire :state_5

  sequential clock: :clock do
    state_0 <= mux(reset, lit(1, width: 1), (state_4 ^ state_5))
    state_1 <= mux(reset, lit(0, width: 1), state_0)
    state_2 <= mux(reset, lit(0, width: 1), state_1)
    state_3 <= mux(reset, lit(0, width: 1), state_2)
    state_4 <= mux(reset, lit(0, width: 1), state_3)
    state_5 <= mux(reset, lit(0, width: 1), state_4)
  end

  behavior do
    io_out_0 <= state_0
    io_out_1 <= state_1
    io_out_2 <= state_2
    io_out_3 <= state_3
    io_out_4 <= state_4
    io_out_5 <= state_5
  end
end
