# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/btb_1.sv:2 (fixed configuration)
class Btb1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "btb_1"
  end

  input :R0_addr, width: 7
  input :R0_en
  input :R0_clk
  output :R0_data, width: 56
  input :W0_addr, width: 7
  input :W0_en
  input :W0_clk
  input :W0_data, width: 56
  input :W0_mask, width: 4

  instance :btb_0_ext, Btb0Ext
  port :R0_addr => [:btb_0_ext, :R0_addr]
  port :R0_en => [:btb_0_ext, :R0_en]
  port :R0_clk => [:btb_0_ext, :R0_clk]
  port [:btb_0_ext, :R0_data] => :R0_data
  port :W0_addr => [:btb_0_ext, :W0_addr]
  port :W0_en => [:btb_0_ext, :W0_en]
  port :W0_clk => [:btb_0_ext, :W0_clk]
  port :W0_data => [:btb_0_ext, :W0_data]
  port :W0_mask => [:btb_0_ext, :W0_mask]
end
