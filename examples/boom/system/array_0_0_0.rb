# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/array_0_0_0.sv:2 (fixed configuration)
class Array000 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "array_0_0_0"
  end

  input :R0_addr, width: 9
  input :R0_en
  input :R0_clk
  output :R0_data, width: 64
  input :W0_addr, width: 9
  input :W0_en
  input :W0_clk
  input :W0_data, width: 64

  instance :array_0_0_0_ext, Array000Ext
  port :R0_addr => [:array_0_0_0_ext, :R0_addr]
  port :R0_en => [:array_0_0_0_ext, :R0_en]
  port :R0_clk => [:array_0_0_0_ext, :R0_clk]
  port [:array_0_0_0_ext, :R0_data] => :R0_data
  port :W0_addr => [:array_0_0_0_ext, :W0_addr]
  port :W0_en => [:array_0_0_0_ext, :W0_en]
  port :W0_clk => [:array_0_0_0_ext, :W0_clk]
  port :W0_data => [:array_0_0_0_ext, :W0_data]
end
