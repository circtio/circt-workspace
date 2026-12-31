# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:32 (fixed configuration)
class Table0Ext < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "table_0_ext"
  end

  BITS = 12

  input :R0_addr, width: 8
  input :R0_en
  input :R0_clk
  output :R0_data, width: 48
  input :W0_addr, width: 8
  input :W0_en
  input :W0_clk
  input :W0_data, width: 48
  input :W0_mask, width: 4

  wire :bitmask, width: 48
  wire :mem_write_data, width: 48
  wire :bitmask_11_0, width: 12
  wire :bitmask_23_12, width: 12
  wire :bitmask_35_24, width: 12
  wire :bitmask_47_36, width: 12

  memory :mem, depth: 256, width: 48
  sync_write :mem, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :mem_write_data

  sequential clock: :R0_clk do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:mem, self.R0_addr, width: 48), self.R0_data)
  end

  behavior do
    mem_write_data <= ((self.W0_data & bitmask) | (mem_read_expr(:mem, self.W0_addr, width: 48) & (~bitmask)))
    bitmask_11_0 <= self.W0_mask[0].replicate(12)
    bitmask_23_12 <= self.W0_mask[1].replicate(12)
    bitmask_35_24 <= self.W0_mask[2].replicate(12)
    bitmask_47_36 <= self.W0_mask[3].replicate(12)
    bitmask <= cat(bitmask_47_36, bitmask_35_24, bitmask_23_12, bitmask_11_0)
  end
end
