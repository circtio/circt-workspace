# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# dev/verilog/unisims/RAM64X1D.v:3 (fixed configuration)
class Ram64x1d < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "RAM64X1D"
  end

  input :WCLK
  input :WE
  input :A0
  input :A1
  input :A2
  input :A3
  input :A4
  input :A5
  input :D
  output :SPO
  input :DPRA0
  input :DPRA1
  input :DPRA2
  input :DPRA3
  input :DPRA4
  input :DPRA5
  output :DPO

  wire :mem, width: 64
  wire :A, width: 6
  wire :DPRA, width: 6

  sequential clock: :WCLK,
             initial_values: { mem: 0 } do
    mem <= mux((self.WE == lit(1, width: 1)), ((mem & (~(lit(1, width: 64) << self.A))) | (self.D.resize(64) << self.A)), mem)
  end

  behavior do
    self.A <= cat(self.A5, self.A4, self.A3, self.A2, self.A1, self.A0)
    self.DPO <= (mem >> cat(self.DPRA5, self.DPRA4, self.DPRA3, self.DPRA2, self.DPRA1, self.DPRA0))[0]
    self.SPO <= (mem >> self.A)[0]
  end
end
