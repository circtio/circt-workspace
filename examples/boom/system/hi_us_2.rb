# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/hi_us_2.sv:2 (fixed configuration)
class HiUs2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "hi_us_2"
  end

  input :R0_addr, width: 8
  input :R0_en
  input :R0_clk
  output :R0_data, width: 4
  input :W0_addr, width: 8
  input :W0_clk
  input :W0_data, width: 4
  input :W0_mask, width: 4

  wire :hi_us_0_ext_W0_en

  instance :hi_us_0_ext, HiUs0Ext
  port :R0_addr => [:hi_us_0_ext, :R0_addr]
  port :R0_en => [:hi_us_0_ext, :R0_en]
  port :R0_clk => [:hi_us_0_ext, :R0_clk]
  port [:hi_us_0_ext, :R0_data] => :R0_data
  port :W0_addr => [:hi_us_0_ext, :W0_addr]
  port :hi_us_0_ext_W0_en => [:hi_us_0_ext, :W0_en]
  port :W0_clk => [:hi_us_0_ext, :W0_clk]
  port :W0_data => [:hi_us_0_ext, :W0_data]
  port :W0_mask => [:hi_us_0_ext, :W0_mask]

  behavior do
    hi_us_0_ext_W0_en <= lit(1, width: 1)
  end
end
