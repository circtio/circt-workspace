# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FPUFMAPipe_l4_f64.sv:46 (fixed configuration)
class FpufmaPipeL4F64 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "FPUFMAPipe_l4_f64"
  end

  input :clock
  input :reset
  input :io_in_valid
  input :io_in_bits_ren3
  input :io_in_bits_swap23
  input :io_in_bits_rm, width: 3
  input :io_in_bits_fmaCmd, width: 2
  input :io_in_bits_in1, width: 65
  input :io_in_bits_in2, width: 65
  input :io_in_bits_in3, width: 65
  output :io_out_valid
  output :io_out_bits_data, width: 65
  output :io_out_bits_exc, width: 5

  wire :_fma_io_out, width: 65
  wire :_fma_io_exceptionFlags, width: 5
  wire :_fma_io_validout
  wire :valid
  wire :in_rm, width: 3
  wire :in_fmaCmd, width: 2
  wire :in_in1, width: 65
  wire :in_in2, width: 65
  wire :in_in3, width: 65
  wire :io_out_pipe_v
  wire :io_out_pipe_b_data, width: 65
  wire :io_out_pipe_b_exc, width: 5

  instance :fma, MulAddRecFnPipeL2E11S53
  port :clock => [:fma, :clock]
  port :reset => [:fma, :reset]
  port :valid => [:fma, :io_validin]
  port :in_fmaCmd => [:fma, :io_op]
  port :in_in1 => [:fma, :io_a]
  port :in_in2 => [:fma, :io_b]
  port :in_in3 => [:fma, :io_c]
  port :in_rm => [:fma, :io_roundingMode]
  port [:fma, :io_out] => :_fma_io_out
  port [:fma, :io_exceptionFlags] => :_fma_io_exceptionFlags
  port [:fma, :io_validout] => :_fma_io_validout

  sequential clock: :clock do
    valid <= io_in_valid
    in_rm <= mux(io_in_valid, io_in_bits_rm, in_rm)
    in_fmaCmd <= mux(io_in_valid, io_in_bits_fmaCmd, in_fmaCmd)
    in_in1 <= mux(io_in_valid, io_in_bits_in1, in_in1)
    in_in2 <= mux(io_in_valid, mux(io_in_bits_swap23, lit(0x8000000000000000, width: 65), io_in_bits_in2), in_in2)
    _in_in3_1 = mux((io_in_bits_ren3 | io_in_bits_swap23), io_in_bits_in3, ((io_in_bits_in1 ^ io_in_bits_in2) & lit(0x10000000000000000, width: 65)))
    in_in3 <= mux(io_in_valid, _in_in3_1, in_in3)
    _io_out_pipe_b_data_2 = (((_fma_io_out[63..61] != lit(7, width: 3)).replicate(65) | lit(0x1efefffffffffffff, width: 65)) & _fma_io_out)
    io_out_pipe_b_data <= mux(_fma_io_validout, _io_out_pipe_b_data_2, io_out_pipe_b_data)
    io_out_pipe_b_exc <= mux(_fma_io_validout, _fma_io_exceptionFlags, io_out_pipe_b_exc)
    io_out_pipe_v <= mux(reset, lit(0, width: 1), _fma_io_validout)
  end

  behavior do
    io_out_valid <= io_out_pipe_v
    io_out_bits_data <= io_out_pipe_b_data
    io_out_bits_exc <= io_out_pipe_b_exc
  end
end
