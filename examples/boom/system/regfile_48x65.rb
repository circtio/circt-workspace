# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/regfile_48x65.sv:3 (fixed configuration)
class Regfile48x65 < RHDL::Sim::Component
  include RHDL::DSL::Behavior
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "regfile_48x65"
  end

  input :R0_addr, width: 6
  input :R0_en
  input :R0_clk
  output :R0_data, width: 65
  input :R1_addr, width: 6
  input :R1_en
  input :R1_clk
  output :R1_data, width: 65
  input :R2_addr, width: 6
  input :R2_en
  input :R2_clk
  output :R2_data, width: 65
  input :W0_addr, width: 6
  input :W0_en
  input :W0_clk
  input :W0_data, width: 65
  input :W1_addr, width: 6
  input :W1_en
  input :W1_clk
  input :W1_data, width: 65

  memory :Memory, depth: 48, width: 65
  sync_write :Memory, clock: :W0_clk, enable: :W0_en,
             addr: :W0_addr, data: :W0_data
  sync_write :Memory, clock: :W0_clk, enable: :W1_en,
             addr: :W1_addr, data: :W1_data

  behavior do
    self.R0_data <= mux(self.R0_en, mem_read_expr(:Memory, self.R0_addr, width: 65), lit(0, width: 65))
    self.R1_data <= mux(self.R1_en, mem_read_expr(:Memory, self.R1_addr, width: 65), lit(0, width: 65))
    self.R2_data <= mux(self.R2_en, mem_read_expr(:Memory, self.R2_addr, width: 65), lit(0, width: 65))
  end
end
