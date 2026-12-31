# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/dataArrayWay_1.sv:2 (fixed configuration)
class DataArrayWay1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dataArrayWay_1"
  end

  input :RW0_addr, width: 9
  input :RW0_en
  input :RW0_clk
  input :RW0_wmode
  input :RW0_wdata, width: 64
  output :RW0_rdata, width: 64

  instance :dataArrayWay_0_ext, DataArrayWay0Ext
  port :RW0_addr => [:dataArrayWay_0_ext, :RW0_addr]
  port :RW0_en => [:dataArrayWay_0_ext, :RW0_en]
  port :RW0_clk => [:dataArrayWay_0_ext, :RW0_clk]
  port :RW0_wmode => [:dataArrayWay_0_ext, :RW0_wmode]
  port :RW0_wdata => [:dataArrayWay_0_ext, :RW0_wdata]
  port [:dataArrayWay_0_ext, :RW0_rdata] => :RW0_rdata
end
