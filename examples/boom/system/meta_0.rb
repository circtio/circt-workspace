# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/meta_0.sv:2 (fixed configuration)
class Meta0 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "meta_0"
  end

  input :R0_addr, width: 7
  input :R0_en
  input :R0_clk
  output :R0_data, width: 124
  input :W0_addr, width: 7
  input :W0_en
  input :W0_clk
  input :W0_data, width: 124
  input :W0_mask, width: 4

  instance :meta_0_ext, Meta0Ext
  port :R0_addr => [:meta_0_ext, :R0_addr]
  port :R0_en => [:meta_0_ext, :R0_en]
  port :R0_clk => [:meta_0_ext, :R0_clk]
  port [:meta_0_ext, :R0_data] => :R0_data
  port :W0_addr => [:meta_0_ext, :W0_addr]
  port :W0_en => [:meta_0_ext, :W0_en]
  port :W0_clk => [:meta_0_ext, :W0_clk]
  port :W0_data => [:meta_0_ext, :W0_data]
  port :W0_mask => [:meta_0_ext, :W0_mask]
end
