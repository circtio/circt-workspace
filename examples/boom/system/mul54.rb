# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Mul54.sv:46 (fixed configuration)
class Mul54 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "Mul54"
  end

  input :clock
  input :io_val_s0
  input :io_latch_a_s0
  input :io_a_s0, width: 54
  input :io_latch_b_s0
  input :io_b_s0, width: 54
  input :io_c_s2, width: 105
  output :io_result_s3, width: 105

  wire :val_s1
  wire :val_s2
  wire :reg_a_s1, width: 54
  wire :reg_b_s1, width: 54
  wire :reg_a_s2, width: 54
  wire :reg_b_s2, width: 54
  wire :reg_result_s3, width: 105

  sequential clock: :clock do
    val_s1 <= io_val_s0
    val_s2 <= val_s1
    reg_a_s1 <= mux((io_val_s0 & io_latch_a_s0), io_a_s0, reg_a_s1)
    reg_b_s1 <= mux((io_val_s0 & io_latch_b_s0), io_b_s0, reg_b_s1)
    reg_a_s2 <= mux(val_s1, reg_a_s1, reg_a_s2)
    reg_b_s2 <= mux(val_s1, reg_b_s1, reg_b_s2)
    _reg_result_s3_1 = ((cat(lit(0, width: 51), reg_a_s2) * cat(lit(0, width: 51), reg_b_s2)).resize(105) + io_c_s2).resize(105)
    reg_result_s3 <= mux(val_s2, _reg_result_s3_1, reg_result_s3)
  end

  behavior do
    io_result_s3 <= reg_result_s3
  end
end
