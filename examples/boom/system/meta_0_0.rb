# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/meta_0_0.sv:2 (fixed configuration)
class Meta00 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "meta_0_0"
  end

  input :R0_addr, width: 4
  input :R0_clk
  output :R0_data, width: 120
  input :W0_addr, width: 4
  input :W0_en
  input :W0_clk
  input :W0_data, width: 120

  wire :meta_0_0_ext_R0_en

  instance :meta_0_0_ext, Meta00Ext
  port :R0_addr => [:meta_0_0_ext, :R0_addr]
  port :meta_0_0_ext_R0_en => [:meta_0_0_ext, :R0_en]
  port :R0_clk => [:meta_0_0_ext, :R0_clk]
  port [:meta_0_0_ext, :R0_data] => :R0_data
  port :W0_addr => [:meta_0_0_ext, :W0_addr]
  port :W0_en => [:meta_0_0_ext, :W0_en]
  port :W0_clk => [:meta_0_0_ext, :W0_clk]
  port :W0_data => [:meta_0_0_ext, :W0_data]

  behavior do
    meta_0_0_ext_R0_en <= lit(1, width: 1)
  end
end
