# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/rob_debug_inst_mem_0.sv:2 (fixed configuration)
class RobDebugInstMem0 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rob_debug_inst_mem_0"
  end

  input :R0_addr, width: 5
  input :R0_en
  input :R0_clk
  input :W0_addr, width: 5
  input :W0_en
  input :W0_clk
  input :W0_data, width: 32

  instance :rob_debug_inst_mem_0_ext, RobDebugInstMem0Ext
  port :R0_addr => [:rob_debug_inst_mem_0_ext, :R0_addr]
  port :R0_en => [:rob_debug_inst_mem_0_ext, :R0_en]
  port :R0_clk => [:rob_debug_inst_mem_0_ext, :R0_clk]
  port :W0_addr => [:rob_debug_inst_mem_0_ext, :W0_addr]
  port :W0_en => [:rob_debug_inst_mem_0_ext, :W0_en]
  port :W0_clk => [:rob_debug_inst_mem_0_ext, :W0_clk]
  port :W0_data => [:rob_debug_inst_mem_0_ext, :W0_data]
end
