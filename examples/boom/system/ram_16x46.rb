# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/ram_16x46.sv:3 (fixed configuration)
class Ram16x46 < RHDL::Sim::Component
  include RHDL::DSL::Behavior
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "ram_16x46"
  end

  input :R0_addr, width: 4
  input :R0_en
  input :R0_clk
  output :R0_data, width: 46
  input :W0_addr, width: 4
  input :W0_en
  input :W0_clk
  input :W0_data, width: 46

  memory :Memory, depth: 16, width: 46
  sync_write :Memory, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :W0_data

  behavior do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:Memory, self.R0_addr, width: 46), lit(0, width: 46))
  end
end
