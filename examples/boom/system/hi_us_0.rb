# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/hi_us_0.sv:2 (fixed configuration)
class HiUs0 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "hi_us_0"
  end

  input :R0_addr, width: 7
  input :R0_en
  input :R0_clk
  output :R0_data, width: 4
  input :W0_addr, width: 7
  input :W0_clk
  input :W0_data, width: 4
  input :W0_mask, width: 4

  wire :hi_us_ext_W0_en

  instance :hi_us_ext, HiUsExt
  port :R0_addr => [:hi_us_ext, :R0_addr]
  port :R0_en => [:hi_us_ext, :R0_en]
  port :R0_clk => [:hi_us_ext, :R0_clk]
  port [:hi_us_ext, :R0_data] => :R0_data
  port :W0_addr => [:hi_us_ext, :W0_addr]
  port :hi_us_ext_W0_en => [:hi_us_ext, :W0_en]
  port :W0_clk => [:hi_us_ext, :W0_clk]
  port :W0_data => [:hi_us_ext, :W0_data]
  port :W0_mask => [:hi_us_ext, :W0_mask]

  behavior do
    hi_us_ext_W0_en <= lit(1, width: 1)
  end
end
