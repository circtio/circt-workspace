# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:41 (fixed configuration)
class Meta00Ext < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "meta_0_0_ext"
  end

  input :R0_addr, width: 4
  input :R0_en
  input :R0_clk
  output :R0_data, width: 120
  input :W0_addr, width: 4
  input :W0_en
  input :W0_clk
  input :W0_data, width: 120

  wire :bitmask, width: 120
  wire :mem_write_data, width: 120

  memory :mem, depth: 16, width: 120
  sync_write :mem, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :mem_write_data

  sequential clock: :R0_clk do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:mem, self.R0_addr, width: 120), self.R0_data)
  end

  behavior do
    bitmask <= lit(0xffffffffffffffffffffffffffffff, width: 120)
    mem_write_data <= ((self.W0_data & bitmask) | (mem_read_expr(:mem, self.W0_addr, width: 120) & (~bitmask)))
  end
end
