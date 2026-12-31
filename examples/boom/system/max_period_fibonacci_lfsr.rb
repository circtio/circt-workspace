# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/MaxPeriodFibonacciLFSR.sv:46 (fixed configuration)
class MaxPeriodFibonacciLfsr < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "MaxPeriodFibonacciLFSR"
  end

  input :clock
  input :reset
  input :io_increment
  output :io_out_0
  output :io_out_1
  output :io_out_2
  output :io_out_3
  output :io_out_4
  output :io_out_5
  output :io_out_6
  output :io_out_7
  output :io_out_8
  output :io_out_9
  output :io_out_10
  output :io_out_11
  output :io_out_12
  output :io_out_13
  output :io_out_14
  output :io_out_15

  wire :state_0
  wire :state_1
  wire :state_2
  wire :state_3
  wire :state_4
  wire :state_5
  wire :state_6
  wire :state_7
  wire :state_8
  wire :state_9
  wire :state_10
  wire :state_11
  wire :state_12
  wire :state_13
  wire :state_14
  wire :state_15

  sequential clock: :clock do
    state_0 <= mux(reset, lit(1, width: 1), mux(io_increment, (((state_10 ^ state_12) ^ state_13) ^ state_15), state_0))
    state_1 <= mux(reset, lit(0, width: 1), mux(io_increment, state_0, state_1))
    state_2 <= mux(reset, lit(0, width: 1), mux(io_increment, state_1, state_2))
    state_3 <= mux(reset, lit(0, width: 1), mux(io_increment, state_2, state_3))
    state_4 <= mux(reset, lit(0, width: 1), mux(io_increment, state_3, state_4))
    state_5 <= mux(reset, lit(0, width: 1), mux(io_increment, state_4, state_5))
    state_6 <= mux(reset, lit(0, width: 1), mux(io_increment, state_5, state_6))
    state_7 <= mux(reset, lit(0, width: 1), mux(io_increment, state_6, state_7))
    state_8 <= mux(reset, lit(0, width: 1), mux(io_increment, state_7, state_8))
    state_9 <= mux(reset, lit(0, width: 1), mux(io_increment, state_8, state_9))
    state_10 <= mux(reset, lit(0, width: 1), mux(io_increment, state_9, state_10))
    state_11 <= mux(reset, lit(0, width: 1), mux(io_increment, state_10, state_11))
    state_12 <= mux(reset, lit(0, width: 1), mux(io_increment, state_11, state_12))
    state_13 <= mux(reset, lit(0, width: 1), mux(io_increment, state_12, state_13))
    state_14 <= mux(reset, lit(0, width: 1), mux(io_increment, state_13, state_14))
    state_15 <= mux(reset, lit(0, width: 1), mux(io_increment, state_14, state_15))
  end

  behavior do
    io_out_0 <= state_0
    io_out_1 <= state_1
    io_out_2 <= state_2
    io_out_3 <= state_3
    io_out_4 <= state_4
    io_out_5 <= state_5
    io_out_6 <= state_6
    io_out_7 <= state_7
    io_out_8 <= state_8
    io_out_9 <= state_9
    io_out_10 <= state_10
    io_out_11 <= state_11
    io_out_12 <= state_12
    io_out_13 <= state_13
    io_out_14 <= state_14
    io_out_15 <= state_15
  end
end
