# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:44 (fixed configuration)
class TagArrayExt < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "tag_array_ext"
  end

  BITS = 22

  input :RW0_addr, width: 6
  input :RW0_en
  input :RW0_clk
  input :RW0_wmode
  input :RW0_wdata, width: 88
  output :RW0_rdata, width: 88
  input :RW0_wmask, width: 4

  wire :bitmask, width: 88
  wire :mem_write_en
  wire :mem_write_data, width: 88
  wire :bitmask_21_0, width: 22
  wire :bitmask_43_22, width: 22
  wire :bitmask_65_44, width: 22
  wire :bitmask_87_66, width: 22

  memory :mem, depth: 64, width: 88
  sync_write :mem, clock: :RW0_clk, enable: :mem_write_en,
             addr: :RW0_addr, data: :mem_write_data

  sequential clock: :RW0_clk do
    self.RW0_rdata <= mux((self.RW0_en & (~self.RW0_wmode)), mem_read_expr(:mem, self.RW0_addr, width: 88), self.RW0_rdata)
  end

  behavior do
    mem_write_en <= (self.RW0_en & self.RW0_wmode)
    mem_write_data <= ((self.RW0_wdata & bitmask) | (mem_read_expr(:mem, self.RW0_addr, width: 88) & (~bitmask)))
    bitmask_21_0 <= self.RW0_wmask[0].replicate(22)
    bitmask_43_22 <= self.RW0_wmask[1].replicate(22)
    bitmask_65_44 <= self.RW0_wmask[2].replicate(22)
    bitmask_87_66 <= self.RW0_wmask[3].replicate(22)
    bitmask <= cat(bitmask_87_66, bitmask_65_44, bitmask_43_22, bitmask_21_0)
  end
end
