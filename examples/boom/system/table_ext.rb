# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:31 (fixed configuration)
class TableExt < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "table_ext"
  end

  BITS = 11

  input :R0_addr, width: 7
  input :R0_en
  input :R0_clk
  output :R0_data, width: 44
  input :W0_addr, width: 7
  input :W0_en
  input :W0_clk
  input :W0_data, width: 44
  input :W0_mask, width: 4

  wire :bitmask, width: 44
  wire :mem_write_data, width: 44
  wire :bitmask_10_0, width: 11
  wire :bitmask_21_11, width: 11
  wire :bitmask_32_22, width: 11
  wire :bitmask_43_33, width: 11

  memory :mem, depth: 128, width: 44
  sync_write :mem, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :mem_write_data

  sequential clock: :R0_clk do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:mem, self.R0_addr, width: 44), self.R0_data)
  end

  behavior do
    mem_write_data <= ((self.W0_data & bitmask) | (mem_read_expr(:mem, self.W0_addr, width: 44) & (~bitmask)))
    bitmask_10_0 <= self.W0_mask[0].replicate(11)
    bitmask_21_11 <= self.W0_mask[1].replicate(11)
    bitmask_32_22 <= self.W0_mask[2].replicate(11)
    bitmask_43_33 <= self.W0_mask[3].replicate(11)
    bitmask <= cat(bitmask_43_33, bitmask_32_22, bitmask_21_11, bitmask_10_0)
  end
end
