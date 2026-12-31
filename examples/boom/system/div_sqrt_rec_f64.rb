# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/DivSqrtRecF64.sv:2 (fixed configuration)
class DivSqrtRecF64 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "DivSqrtRecF64"
  end

  input :clock
  input :reset
  output :io_inReady_div
  output :io_inReady_sqrt
  input :io_inValid
  input :io_sqrtOp
  input :io_a, width: 65
  input :io_b, width: 65
  input :io_roundingMode, width: 3
  output :io_outValid_div
  output :io_outValid_sqrt
  output :io_out, width: 65
  output :io_exceptionFlags, width: 5

  wire :_mul_io_result_s3, width: 105
  wire :_ds_io_usingMulAdd, width: 4
  wire :_ds_io_latchMulAddA_0
  wire :_ds_io_mulAddA_0, width: 54
  wire :_ds_io_latchMulAddB_0
  wire :_ds_io_mulAddB_0, width: 54
  wire :_ds_io_mulAddC_2, width: 105
  wire :mul_io_val_s0

  instance :ds, DivSqrtRecF64MulAddZ31
  port :clock => [:ds, :clock]
  port :reset => [:ds, :reset]
  port [:ds, :io_inReady_div] => :io_inReady_div
  port [:ds, :io_inReady_sqrt] => :io_inReady_sqrt
  port :io_inValid => [:ds, :io_inValid]
  port :io_sqrtOp => [:ds, :io_sqrtOp]
  port :io_a => [:ds, :io_a]
  port :io_b => [:ds, :io_b]
  port :io_roundingMode => [:ds, :io_roundingMode]
  port [:ds, :io_usingMulAdd] => :_ds_io_usingMulAdd
  port [:ds, :io_latchMulAddA_0] => :_ds_io_latchMulAddA_0
  port [:ds, :io_mulAddA_0] => :_ds_io_mulAddA_0
  port [:ds, :io_latchMulAddB_0] => :_ds_io_latchMulAddB_0
  port [:ds, :io_mulAddB_0] => :_ds_io_mulAddB_0
  port [:ds, :io_mulAddC_2] => :_ds_io_mulAddC_2
  port :_mul_io_result_s3 => [:ds, :io_mulAddResult_3]
  port [:ds, :io_outValid_div] => :io_outValid_div
  port [:ds, :io_outValid_sqrt] => :io_outValid_sqrt
  port [:ds, :io_out] => :io_out
  port [:ds, :io_exceptionFlags] => :io_exceptionFlags

  instance :mul, Mul54
  port :clock => [:mul, :clock]
  port :mul_io_val_s0 => [:mul, :io_val_s0]
  port :_ds_io_latchMulAddA_0 => [:mul, :io_latch_a_s0]
  port :_ds_io_mulAddA_0 => [:mul, :io_a_s0]
  port :_ds_io_latchMulAddB_0 => [:mul, :io_latch_b_s0]
  port :_ds_io_mulAddB_0 => [:mul, :io_b_s0]
  port :_ds_io_mulAddC_2 => [:mul, :io_c_s2]
  port [:mul, :io_result_s3] => :_mul_io_result_s3

  behavior do
    mul_io_val_s0 <= _ds_io_usingMulAdd[0]
  end
end
