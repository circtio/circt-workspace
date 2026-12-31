# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/data.sv:2 (fixed configuration)
class Data < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "data"
  end

  input :R0_addr, width: 11
  input :R0_en
  input :R0_clk
  output :R0_data, width: 8
  input :W0_addr, width: 11
  input :W0_en
  input :W0_clk
  input :W0_data, width: 8
  input :W0_mask, width: 4

  instance :data_ext, DataExt
  port :R0_addr => [:data_ext, :R0_addr]
  port :R0_en => [:data_ext, :R0_en]
  port :R0_clk => [:data_ext, :R0_clk]
  port [:data_ext, :R0_data] => :R0_data
  port :W0_addr => [:data_ext, :W0_addr]
  port :W0_en => [:data_ext, :W0_en]
  port :W0_clk => [:data_ext, :W0_clk]
  port :W0_data => [:data_ext, :W0_data]
  port :W0_mask => [:data_ext, :W0_mask]
end
