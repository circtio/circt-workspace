# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# memories.sv:47 (fixed configuration)
class L2TlbRam0Ext < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "l2_tlb_ram_0_ext"
  end

  input :RW0_addr, width: 9
  input :RW0_en
  input :RW0_clk
  input :RW0_wmode
  input :RW0_wdata, width: 45
  output :RW0_rdata, width: 45

  wire :bitmask, width: 45
  wire :mem_write_en
  wire :mem_write_data, width: 45

  memory :mem, depth: 512, width: 45
  sync_write :mem, clock: :RW0_clk, enable: :mem_write_en,
             addr: :RW0_addr, data: :mem_write_data

  sequential clock: :RW0_clk do
    self.RW0_rdata <= mux((self.RW0_en & (~self.RW0_wmode)), mem_read_expr(:mem, self.RW0_addr, width: 45), self.RW0_rdata)
  end

  behavior do
    bitmask <= lit(0x1fffffffffff, width: 45)
    mem_write_en <= (self.RW0_en & self.RW0_wmode)
    mem_write_data <= ((self.RW0_wdata & bitmask) | (mem_read_expr(:mem, self.RW0_addr, width: 45) & (~bitmask)))
  end
end
