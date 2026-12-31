# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FPToFP.sv:46 (fixed configuration)
class FpToFp < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "FPToFP"
  end

  input :clock
  input :reset
  input :io_in_valid
  input :io_in_bits_ren2
  input :io_in_bits_typeTagOut, width: 2
  input :io_in_bits_wflags
  input :io_in_bits_rm, width: 3
  input :io_in_bits_in1, width: 65
  input :io_in_bits_in2, width: 65
  output :io_out_valid
  output :io_out_bits_data, width: 65
  output :io_out_bits_exc, width: 5
  input :io_lt

  wire :_narrower_io_out, width: 33
  wire :_narrower_io_exceptionFlags, width: 5
  wire :in_pipe_v
  wire :in_pipe_b_ren2
  wire :in_pipe_b_typeTagOut, width: 2
  wire :in_pipe_b_wflags
  wire :in_pipe_b_rm, width: 3
  wire :in_pipe_b_in1, width: 65
  wire :in_pipe_b_in2, width: 65
  wire :_GEN
  wire :fsgnjMux_data, width: 65
  wire :io_out_pipe_v
  wire :io_out_pipe_b_data, width: 65
  wire :io_out_pipe_b_exc, width: 5
  wire :io_out_pipe_pipe_v
  wire :io_out_pipe_pipe_b_data, width: 65
  wire :io_out_pipe_pipe_b_exc, width: 5
  wire :io_out_pipe_pipe_pipe_v
  wire :io_out_pipe_pipe_pipe_b_data, width: 65
  wire :io_out_pipe_pipe_pipe_b_exc, width: 5
  wire :_GEN_0
  wire :_mux_data_expOut_commonCase_T, width: 9
  wire :narrower_io_detectTininess

  instance :narrower, RecFnToRecFn
  port :in_pipe_b_in1 => [:narrower, :io_in]
  port :in_pipe_b_rm => [:narrower, :io_roundingMode]
  port :narrower_io_detectTininess => [:narrower, :io_detectTininess]
  port [:narrower, :io_out] => :_narrower_io_out
  port [:narrower, :io_exceptionFlags] => :_narrower_io_exceptionFlags

  sequential clock: :clock do
    in_pipe_v <= mux(reset, lit(0, width: 1), io_in_valid)
    io_out_pipe_v <= mux(reset, lit(0, width: 1), in_pipe_v)
    io_out_pipe_pipe_v <= mux(reset, lit(0, width: 1), io_out_pipe_v)
    io_out_pipe_pipe_pipe_v <= mux(reset, lit(0, width: 1), io_out_pipe_pipe_v)
    in_pipe_b_ren2 <= mux(io_in_valid, io_in_bits_ren2, in_pipe_b_ren2)
    in_pipe_b_typeTagOut <= mux(io_in_valid, io_in_bits_typeTagOut, in_pipe_b_typeTagOut)
    in_pipe_b_wflags <= mux(io_in_valid, io_in_bits_wflags, in_pipe_b_wflags)
    in_pipe_b_rm <= mux(io_in_valid, io_in_bits_rm, in_pipe_b_rm)
    in_pipe_b_in1 <= mux(io_in_valid, io_in_bits_in1, in_pipe_b_in1)
    in_pipe_b_in2 <= mux(io_in_valid, io_in_bits_in2, in_pipe_b_in2)
    _io_out_pipe_b_data_1 = mux(((fsgnjMux_data[63..61] == lit(0, width: 3)) | (fsgnjMux_data[63..61] > lit(5, width: 3))), cat(fsgnjMux_data[63..61], _mux_data_expOut_commonCase_T[5..0]), _mux_data_expOut_commonCase_T)
    _io_out_pipe_b_data_2 = mux(_GEN, cat(fsgnjMux_data[64..33], _narrower_io_out), cat(fsgnjMux_data[64..33], fsgnjMux_data[64], _io_out_pipe_b_data_1, fsgnjMux_data[51..29]))
    io_out_pipe_b_data <= mux(in_pipe_v, mux(_GEN_0, _io_out_pipe_b_data_2, fsgnjMux_data), io_out_pipe_b_data)
    _io_out_pipe_b_exc_3 = ((reduce_and(in_pipe_b_in1[63..61]) & (~in_pipe_b_in1[51])) | (reduce_and(in_pipe_b_in2[63..61]) & (~in_pipe_b_in2[51])))
    _io_out_pipe_b_exc_4 = mux(_GEN, cat((reduce_and(in_pipe_b_in1[63..61]) & (~in_pipe_b_in1[51])), lit(0, width: 4)), mux(in_pipe_b_wflags, cat(_io_out_pipe_b_exc_3, lit(0, width: 4)), lit(0, width: 5)))
    io_out_pipe_b_exc <= mux(in_pipe_v, mux((_GEN & _GEN_0), _narrower_io_exceptionFlags, _io_out_pipe_b_exc_4), io_out_pipe_b_exc)
    io_out_pipe_pipe_b_data <= mux(io_out_pipe_v, io_out_pipe_b_data, io_out_pipe_pipe_b_data)
    io_out_pipe_pipe_b_exc <= mux(io_out_pipe_v, io_out_pipe_b_exc, io_out_pipe_pipe_b_exc)
    io_out_pipe_pipe_pipe_b_data <= mux(io_out_pipe_pipe_v, io_out_pipe_pipe_b_data, io_out_pipe_pipe_pipe_b_data)
    io_out_pipe_pipe_pipe_b_exc <= mux(io_out_pipe_pipe_v, io_out_pipe_pipe_b_exc, io_out_pipe_pipe_pipe_b_exc)
  end

  behavior do
    _GEN <= (in_pipe_b_wflags & (~in_pipe_b_ren2))
    _fsgnjmux_data_5 = (reduce_and(in_pipe_b_in2[63..61]) | ((in_pipe_b_rm[0] != io_lt) & (~reduce_and(in_pipe_b_in1[63..61]))))
    _fsgnjmux_data_6 = mux((reduce_and(in_pipe_b_in1[63..61]) & reduce_and(in_pipe_b_in2[63..61])), lit(0xe008000000000000, width: 65), mux(_fsgnjmux_data_5, in_pipe_b_in1, in_pipe_b_in2))
    _fsgnjmux_data_7 = mux(in_pipe_b_rm[1], (in_pipe_b_in1[64] ^ in_pipe_b_in2[64]), (in_pipe_b_rm[0] ^ in_pipe_b_in2[64]))
    fsgnjMux_data <= mux(_GEN, mux(reduce_and(in_pipe_b_in1[63..61]), lit(0xe008000000000000, width: 65), in_pipe_b_in1), mux(in_pipe_b_wflags, _fsgnjmux_data_6, cat(_fsgnjmux_data_7, in_pipe_b_in1[63..0])))
    _GEN_0 <= (in_pipe_b_typeTagOut == lit(0, width: 2))
    _mux_data_expOut_commonCase_T <= (fsgnjMux_data[60..52] - lit(0x100, width: 9))
    io_out_valid <= io_out_pipe_pipe_pipe_v
    io_out_bits_data <= io_out_pipe_pipe_pipe_b_data
    io_out_bits_exc <= io_out_pipe_pipe_pipe_b_exc
    narrower_io_detectTininess <= lit(1, width: 1)
  end
end
