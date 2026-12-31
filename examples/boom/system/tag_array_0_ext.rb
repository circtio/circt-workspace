# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:45 (fixed configuration)
class TagArray0Ext < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "tag_array_0_ext"
  end

  BITS = 20

  input :RW0_addr, width: 6
  input :RW0_en
  input :RW0_clk
  input :RW0_wmode
  input :RW0_wdata, width: 80
  output :RW0_rdata, width: 80
  input :RW0_wmask, width: 4

  wire :bitmask, width: 80
  wire :mem_write_en
  wire :mem_write_data, width: 80
  wire :bitmask_19_0, width: 20
  wire :bitmask_39_20, width: 20
  wire :bitmask_59_40, width: 20
  wire :bitmask_79_60, width: 20

  memory :mem, depth: 64, width: 80
  sync_write :mem, clock: :RW0_clk, enable: :mem_write_en,
             addr: :RW0_addr, data: :mem_write_data

  sequential clock: :RW0_clk do
    self.RW0_rdata <= mux((self.RW0_en & (~self.RW0_wmode)), mem_read_expr(:mem, self.RW0_addr, width: 80), self.RW0_rdata)
  end

  behavior do
    mem_write_en <= (self.RW0_en & self.RW0_wmode)
    mem_write_data <= ((self.RW0_wdata & bitmask) | (mem_read_expr(:mem, self.RW0_addr, width: 80) & (~bitmask)))
    bitmask_19_0 <= self.RW0_wmask[0].replicate(20)
    bitmask_39_20 <= self.RW0_wmask[1].replicate(20)
    bitmask_59_40 <= self.RW0_wmask[2].replicate(20)
    bitmask_79_60 <= self.RW0_wmask[3].replicate(20)
    bitmask <= cat(bitmask_79_60, bitmask_59_40, bitmask_39_20, bitmask_19_0)
  end
end
