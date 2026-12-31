# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/ram_2x281.sv:3 (fixed configuration)
class Ram2x281 < RHDL::Sim::Component
  include RHDL::DSL::Behavior
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "ram_2x281"
  end

  input :R0_addr
  input :R0_en
  input :R0_clk
  output :R0_data, width: 281
  input :W0_addr
  input :W0_en
  input :W0_clk
  input :W0_data, width: 281

  memory :Memory, depth: 2, width: 281
  sync_write :Memory, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :W0_data

  behavior do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:Memory, self.R0_addr, width: 281), lit(0, width: 281))
  end
end
