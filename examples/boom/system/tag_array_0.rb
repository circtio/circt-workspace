# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/tag_array_0.sv:2 (fixed configuration)
class TagArray0 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tag_array_0"
  end

  input :RW0_addr, width: 6
  input :RW0_en
  input :RW0_clk
  input :RW0_wmode
  input :RW0_wdata, width: 80
  output :RW0_rdata, width: 80
  input :RW0_wmask, width: 4

  instance :tag_array_0_ext, TagArray0Ext
  port :RW0_addr => [:tag_array_0_ext, :RW0_addr]
  port :RW0_en => [:tag_array_0_ext, :RW0_en]
  port :RW0_clk => [:tag_array_0_ext, :RW0_clk]
  port :RW0_wmode => [:tag_array_0_ext, :RW0_wmode]
  port :RW0_wdata => [:tag_array_0_ext, :RW0_wdata]
  port [:tag_array_0_ext, :RW0_rdata] => :RW0_rdata
  port :RW0_wmask => [:tag_array_0_ext, :RW0_wmask]
end
