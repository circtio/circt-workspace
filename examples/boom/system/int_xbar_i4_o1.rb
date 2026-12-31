# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/IntXbar_i4_o1.sv:2 (fixed configuration)
class IntXbarI4O1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "IntXbar_i4_o1"
  end

  input :auto_anon_in_3_0
  input :auto_anon_in_2_0
  input :auto_anon_in_1_0
  input :auto_anon_in_1_1
  input :auto_anon_in_0_0
  output :auto_anon_out_0
  output :auto_anon_out_1
  output :auto_anon_out_2
  output :auto_anon_out_3
  output :auto_anon_out_4

  behavior do
    auto_anon_out_0 <= auto_anon_in_0_0
    auto_anon_out_1 <= auto_anon_in_1_0
    auto_anon_out_2 <= auto_anon_in_1_1
    auto_anon_out_3 <= auto_anon_in_2_0
    auto_anon_out_4 <= auto_anon_in_3_0
  end
end
