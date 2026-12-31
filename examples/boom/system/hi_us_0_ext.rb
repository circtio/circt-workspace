# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:35 (fixed configuration)
class HiUs0Ext < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "hi_us_0_ext"
  end

  BITS = 1

  input :R0_addr, width: 8
  input :R0_en
  input :R0_clk
  output :R0_data, width: 4
  input :W0_addr, width: 8
  input :W0_en
  input :W0_clk
  input :W0_data, width: 4
  input :W0_mask, width: 4

  wire :bitmask, width: 4
  wire :mem_write_data, width: 4
  wire :bitmask_0_0
  wire :bitmask_1_1
  wire :bitmask_2_2
  wire :bitmask_3_3

  memory :mem, depth: 256, width: 4
  sync_write :mem, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :mem_write_data

  sequential clock: :R0_clk do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:mem, self.R0_addr, width: 4), self.R0_data)
  end

  behavior do
    mem_write_data <= ((self.W0_data & bitmask) | (mem_read_expr(:mem, self.W0_addr, width: 4) & (~bitmask)))
    bitmask_0_0 <= self.W0_mask[0].replicate(1)
    bitmask_1_1 <= self.W0_mask[1].replicate(1)
    bitmask_2_2 <= self.W0_mask[2].replicate(1)
    bitmask_3_3 <= self.W0_mask[3].replicate(1)
    bitmask <= cat(bitmask_3_3, bitmask_2_2, bitmask_1_1, bitmask_0_0)
  end
end
