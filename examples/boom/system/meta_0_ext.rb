# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:38 (fixed configuration)
class Meta0Ext < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "meta_0_ext"
  end

  BITS = 31

  input :R0_addr, width: 7
  input :R0_en
  input :R0_clk
  output :R0_data, width: 124
  input :W0_addr, width: 7
  input :W0_en
  input :W0_clk
  input :W0_data, width: 124
  input :W0_mask, width: 4

  wire :bitmask, width: 124
  wire :mem_write_data, width: 124
  wire :bitmask_30_0, width: 31
  wire :bitmask_61_31, width: 31
  wire :bitmask_92_62, width: 31
  wire :bitmask_123_93, width: 31

  memory :mem, depth: 128, width: 124
  sync_write :mem, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :mem_write_data

  sequential clock: :R0_clk do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:mem, self.R0_addr, width: 124), self.R0_data)
  end

  behavior do
    mem_write_data <= ((self.W0_data & bitmask) | (mem_read_expr(:mem, self.W0_addr, width: 124) & (~bitmask)))
    bitmask_30_0 <= self.W0_mask[0].replicate(31)
    bitmask_61_31 <= self.W0_mask[1].replicate(31)
    bitmask_92_62 <= self.W0_mask[2].replicate(31)
    bitmask_123_93 <= self.W0_mask[3].replicate(31)
    bitmask <= cat(bitmask_123_93, bitmask_92_62, bitmask_61_31, bitmask_30_0)
  end
end
