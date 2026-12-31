# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/sdq_17x64.sv:3 (fixed configuration)
class Sdq17x64 < RHDL::Sim::Component
  include RHDL::DSL::Behavior
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "sdq_17x64"
  end

  input :R0_addr, width: 5
  input :R0_en
  input :R0_clk
  output :R0_data, width: 64
  input :W0_addr, width: 5
  input :W0_en
  input :W0_clk
  input :W0_data, width: 64

  memory :Memory, depth: 17, width: 64
  sync_write :Memory, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :W0_data

  behavior do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:Memory, self.R0_addr, width: 64), lit(0, width: 64))
  end
end
