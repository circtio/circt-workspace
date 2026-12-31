# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:33 (fixed configuration)
class Table1Ext < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "table_1_ext"
  end

  BITS = 13

  input :R0_addr, width: 7
  input :R0_en
  input :R0_clk
  output :R0_data, width: 52
  input :W0_addr, width: 7
  input :W0_en
  input :W0_clk
  input :W0_data, width: 52
  input :W0_mask, width: 4

  wire :bitmask, width: 52
  wire :mem_write_data, width: 52
  wire :bitmask_12_0, width: 13
  wire :bitmask_25_13, width: 13
  wire :bitmask_38_26, width: 13
  wire :bitmask_51_39, width: 13

  memory :mem, depth: 128, width: 52
  sync_write :mem, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :mem_write_data

  sequential clock: :R0_clk do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:mem, self.R0_addr, width: 52), self.R0_data)
  end

  behavior do
    mem_write_data <= ((self.W0_data & bitmask) | (mem_read_expr(:mem, self.W0_addr, width: 52) & (~bitmask)))
    bitmask_12_0 <= self.W0_mask[0].replicate(13)
    bitmask_25_13 <= self.W0_mask[1].replicate(13)
    bitmask_38_26 <= self.W0_mask[2].replicate(13)
    bitmask_51_39 <= self.W0_mask[3].replicate(13)
    bitmask <= cat(bitmask_51_39, bitmask_38_26, bitmask_25_13, bitmask_12_0)
  end
end
