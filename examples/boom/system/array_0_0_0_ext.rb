# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:42 (fixed configuration)
class Array000Ext < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "array_0_0_0_ext"
  end

  input :R0_addr, width: 9
  input :R0_en
  input :R0_clk
  output :R0_data, width: 64
  input :W0_addr, width: 9
  input :W0_en
  input :W0_clk
  input :W0_data, width: 64

  wire :bitmask, width: 64
  wire :mem_write_data, width: 64

  memory :mem, depth: 512, width: 64
  sync_write :mem, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :mem_write_data

  sequential clock: :R0_clk do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:mem, self.R0_addr, width: 64), self.R0_data)
  end

  behavior do
    bitmask <= lit(0xffffffffffffffff, width: 64)
    mem_write_data <= ((self.W0_data & bitmask) | (mem_read_expr(:mem, self.W0_addr, width: 64) & (~bitmask)))
  end
end
