# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/table_1.sv:2 (fixed configuration)
class Table1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "table_1"
  end

  input :R0_addr, width: 8
  input :R0_en
  input :R0_clk
  output :R0_data, width: 48
  input :W0_addr, width: 8
  input :W0_clk
  input :W0_data, width: 48
  input :W0_mask, width: 4

  wire :table_0_ext_W0_en

  instance :table_0_ext, Table0Ext
  port :R0_addr => [:table_0_ext, :R0_addr]
  port :R0_en => [:table_0_ext, :R0_en]
  port :R0_clk => [:table_0_ext, :R0_clk]
  port [:table_0_ext, :R0_data] => :R0_data
  port :W0_addr => [:table_0_ext, :W0_addr]
  port :table_0_ext_W0_en => [:table_0_ext, :W0_en]
  port :W0_clk => [:table_0_ext, :W0_clk]
  port :W0_data => [:table_0_ext, :W0_data]
  port :W0_mask => [:table_0_ext, :W0_mask]

  behavior do
    table_0_ext_W0_en <= lit(1, width: 1)
  end
end
