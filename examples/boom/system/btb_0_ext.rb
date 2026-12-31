# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:37 (fixed configuration)
class Btb0Ext < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "btb_0_ext"
  end

  BITS = 14

  input :R0_addr, width: 7
  input :R0_en
  input :R0_clk
  output :R0_data, width: 56
  input :W0_addr, width: 7
  input :W0_en
  input :W0_clk
  input :W0_data, width: 56
  input :W0_mask, width: 4

  wire :bitmask, width: 56
  wire :mem_write_data, width: 56
  wire :bitmask_13_0, width: 14
  wire :bitmask_27_14, width: 14
  wire :bitmask_41_28, width: 14
  wire :bitmask_55_42, width: 14

  memory :mem, depth: 128, width: 56
  sync_write :mem, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :mem_write_data

  sequential clock: :R0_clk do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:mem, self.R0_addr, width: 56), self.R0_data)
  end

  behavior do
    mem_write_data <= ((self.W0_data & bitmask) | (mem_read_expr(:mem, self.W0_addr, width: 56) & (~bitmask)))
    bitmask_13_0 <= self.W0_mask[0].replicate(14)
    bitmask_27_14 <= self.W0_mask[1].replicate(14)
    bitmask_41_28 <= self.W0_mask[2].replicate(14)
    bitmask_55_42 <= self.W0_mask[3].replicate(14)
    bitmask <= cat(bitmask_55_42, bitmask_41_28, bitmask_27_14, bitmask_13_0)
  end
end
