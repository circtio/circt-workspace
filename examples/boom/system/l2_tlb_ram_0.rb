# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/l2_tlb_ram_0.sv:2 (fixed configuration)
class L2TlbRam0 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "l2_tlb_ram_0"
  end

  input :RW0_addr, width: 9
  input :RW0_en
  input :RW0_clk
  input :RW0_wmode
  input :RW0_wdata, width: 45
  output :RW0_rdata, width: 45

  instance :l2_tlb_ram_0_ext, L2TlbRam0Ext
  port :RW0_addr => [:l2_tlb_ram_0_ext, :RW0_addr]
  port :RW0_en => [:l2_tlb_ram_0_ext, :RW0_en]
  port :RW0_clk => [:l2_tlb_ram_0_ext, :RW0_clk]
  port :RW0_wmode => [:l2_tlb_ram_0_ext, :RW0_wmode]
  port :RW0_wdata => [:l2_tlb_ram_0_ext, :RW0_wdata]
  port [:l2_tlb_ram_0_ext, :RW0_rdata] => :RW0_rdata
end
