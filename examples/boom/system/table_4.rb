# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/table_4.sv:2 (fixed configuration)
class Table4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "table_4"
  end

  input :R0_addr, width: 7
  input :R0_en
  input :R0_clk
  output :R0_data, width: 52
  input :W0_addr, width: 7
  input :W0_clk
  input :W0_data, width: 52
  input :W0_mask, width: 4

  wire :table_1_ext_W0_en

  instance :table_1_ext, Table1Ext
  port :R0_addr => [:table_1_ext, :R0_addr]
  port :R0_en => [:table_1_ext, :R0_en]
  port :R0_clk => [:table_1_ext, :R0_clk]
  port [:table_1_ext, :R0_data] => :R0_data
  port :W0_addr => [:table_1_ext, :W0_addr]
  port :table_1_ext_W0_en => [:table_1_ext, :W0_en]
  port :W0_clk => [:table_1_ext, :W0_clk]
  port :W0_data => [:table_1_ext, :W0_data]
  port :W0_mask => [:table_1_ext, :W0_mask]

  behavior do
    table_1_ext_W0_en <= lit(1, width: 1)
  end
end
