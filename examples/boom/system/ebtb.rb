# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/ebtb.sv:2 (fixed configuration)
class Ebtb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ebtb"
  end

  input :R0_addr, width: 7
  input :R0_en
  input :R0_clk
  output :R0_data, width: 40
  input :W0_addr, width: 7
  input :W0_en
  input :W0_clk
  input :W0_data, width: 40

  instance :ebtb_ext, EbtbExt
  port :R0_addr => [:ebtb_ext, :R0_addr]
  port :R0_en => [:ebtb_ext, :R0_en]
  port :R0_clk => [:ebtb_ext, :R0_clk]
  port [:ebtb_ext, :R0_data] => :R0_data
  port :W0_addr => [:ebtb_ext, :W0_addr]
  port :W0_en => [:ebtb_ext, :W0_en]
  port :W0_clk => [:ebtb_ext, :W0_clk]
  port :W0_data => [:ebtb_ext, :W0_data]
end
