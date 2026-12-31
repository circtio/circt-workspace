# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:36 (fixed configuration)
class DataExt < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "data_ext"
  end

  BITS = 2

  input :R0_addr, width: 11
  input :R0_en
  input :R0_clk
  output :R0_data, width: 8
  input :W0_addr, width: 11
  input :W0_en
  input :W0_clk
  input :W0_data, width: 8
  input :W0_mask, width: 4

  wire :bitmask, width: 8
  wire :mem_write_data, width: 8
  wire :bitmask_1_0, width: 2
  wire :bitmask_3_2, width: 2
  wire :bitmask_5_4, width: 2
  wire :bitmask_7_6, width: 2

  memory :mem, depth: 2048, width: 8
  sync_write :mem, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :mem_write_data

  sequential clock: :R0_clk do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:mem, self.R0_addr, width: 8), self.R0_data)
  end

  behavior do
    mem_write_data <= ((self.W0_data & bitmask) | (mem_read_expr(:mem, self.W0_addr, width: 8) & (~bitmask)))
    bitmask_1_0 <= self.W0_mask[0].replicate(2)
    bitmask_3_2 <= self.W0_mask[1].replicate(2)
    bitmask_5_4 <= self.W0_mask[2].replicate(2)
    bitmask_7_6 <= self.W0_mask[3].replicate(2)
    bitmask <= cat(bitmask_7_6, bitmask_5_4, bitmask_3_2, bitmask_1_0)
  end
end
