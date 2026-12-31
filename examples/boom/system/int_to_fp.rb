# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/IntToFP.sv:46 (fixed configuration)
class IntToFp < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "IntToFP"
  end

  input :clock
  input :reset
  input :io_in_valid
  input :io_in_bits_typeTagIn, width: 2
  input :io_in_bits_wflags
  input :io_in_bits_rm, width: 3
  input :io_in_bits_typ, width: 2
  input :io_in_bits_in1, width: 64
  output :io_out_valid
  output :io_out_bits_data, width: 65
  output :io_out_bits_exc, width: 5

  wire :_i2fResults_i2f_1_io_out, width: 65
  wire :_i2fResults_i2f_1_io_exceptionFlags, width: 5
  wire :_i2fResults_i2f_io_out, width: 33
  wire :_i2fResults_i2f_io_exceptionFlags, width: 5
  wire :in_pipe_v
  wire :in_pipe_b_typeTagIn, width: 2
  wire :in_pipe_b_wflags
  wire :in_pipe_b_rm, width: 3
  wire :in_pipe_b_typ, width: 2
  wire :in_pipe_b_in1, width: 64
  wire :intValue_res, width: 64
  wire :io_out_pipe_v
  wire :io_out_pipe_b_data, width: 65
  wire :io_out_pipe_b_exc, width: 5
  wire :_mux_data_T_2, width: 64
  wire :mux_data_rawIn_isZeroExpIn
  wire :mux_data_rawIn_normDist, width: 6
  wire :_mux_data_rawIn_adjustedExp_T_4, width: 12
  wire :_mux_data_rawIn_subnormFract_T, width: 115
  wire :_mux_data_rawIn_out_sig_T_2, width: 52
  wire :_mux_data_T_4, width: 3
  wire :_GEN
  wire :mux_data_rawIn_isZeroExpIn_1
  wire :mux_data_rawIn_normDist_1, width: 5
  wire :_mux_data_rawIn_adjustedExp_T_9, width: 9
  wire :_mux_data_T_13, width: 3
  wire :i2fResults_1_1, width: 65
  wire :_mux_data_rawIn_subnormFract_T_2, width: 54
  wire :i2fResults_i2f_io_signedIn
  wire :i2fResults_i2f_1_io_signedIn

  instance :i2fResults_i2f, InToRecFnI64E8S24
  port :i2fResults_i2f_io_signedIn => [:i2fResults_i2f, :io_signedIn]
  port :intValue_res => [:i2fResults_i2f, :io_in]
  port :in_pipe_b_rm => [:i2fResults_i2f, :io_roundingMode]
  port [:i2fResults_i2f, :io_out] => :_i2fResults_i2f_io_out
  port [:i2fResults_i2f, :io_exceptionFlags] => :_i2fResults_i2f_io_exceptionFlags

  instance :i2fResults_i2f_1, InToRecFnI64E11S53
  port :i2fResults_i2f_1_io_signedIn => [:i2fResults_i2f_1, :io_signedIn]
  port :intValue_res => [:i2fResults_i2f_1, :io_in]
  port :in_pipe_b_rm => [:i2fResults_i2f_1, :io_roundingMode]
  port [:i2fResults_i2f_1, :io_out] => :_i2fResults_i2f_1_io_out
  port [:i2fResults_i2f_1, :io_exceptionFlags] => :_i2fResults_i2f_1_io_exceptionFlags

  sequential clock: :clock do
    in_pipe_v <= mux(reset, lit(0, width: 1), io_in_valid)
    io_out_pipe_v <= mux(reset, lit(0, width: 1), in_pipe_v)
    in_pipe_b_typeTagIn <= mux(io_in_valid, io_in_bits_typeTagIn, in_pipe_b_typeTagIn)
    in_pipe_b_wflags <= mux(io_in_valid, io_in_bits_wflags, in_pipe_b_wflags)
    in_pipe_b_rm <= mux(io_in_valid, io_in_bits_rm, in_pipe_b_rm)
    in_pipe_b_typ <= mux(io_in_valid, io_in_bits_typ, in_pipe_b_typ)
    in_pipe_b_in1 <= mux(io_in_valid, io_in_bits_in1, in_pipe_b_in1)
    _io_out_pipe_b_data_1 = mux(in_pipe_b_typeTagIn[0], i2fResults_1_1, cat(i2fResults_1_1[64..33], _i2fResults_i2f_io_out))
    _io_out_pipe_b_data_2 = (_mux_data_T_13[0] | (reduce_and(_mux_data_rawIn_adjustedExp_T_9[8..7]) & reduce_or(_mux_data_T_2[22..0])))
    _io_out_pipe_b_data_3 = mux(mux_data_rawIn_isZeroExpIn_1, cat(_mux_data_rawIn_subnormFract_T_2[21..0], lit(0, width: 1)), _mux_data_T_2[22..0])
    _io_out_pipe_b_data_4 = cat(
      reduce_and(_mux_data_rawIn_out_sig_T_2[51..32]), _mux_data_rawIn_adjustedExp_T_4[7..1],
      _mux_data_T_13[2], _mux_data_rawIn_out_sig_T_2[51..32], _mux_data_T_2[31], _mux_data_T_13[1],
      _io_out_pipe_b_data_2, _mux_data_rawIn_adjustedExp_T_9[5..0], _io_out_pipe_b_data_3
    )
    _io_out_pipe_b_data_5 = mux(reduce_and(cat(_mux_data_T_4[2..1], _GEN)), _io_out_pipe_b_data_4, cat(_mux_data_rawIn_adjustedExp_T_4[8..0], _mux_data_rawIn_out_sig_T_2))
    _io_out_pipe_b_data_6 = mux(in_pipe_b_wflags, _io_out_pipe_b_data_1, cat(_mux_data_T_2[63], _mux_data_T_4[2..1], _GEN, _io_out_pipe_b_data_5))
    io_out_pipe_b_data <= mux(in_pipe_v, _io_out_pipe_b_data_6, io_out_pipe_b_data)
    _io_out_pipe_b_exc_7 = mux(in_pipe_b_typeTagIn[0], _i2fResults_i2f_1_io_exceptionFlags, _i2fResults_i2f_io_exceptionFlags)
    io_out_pipe_b_exc <= mux(in_pipe_v, mux(in_pipe_b_wflags, _io_out_pipe_b_exc_7, lit(0, width: 5)), io_out_pipe_b_exc)
  end

  behavior do
    intValue_res <= mux(in_pipe_b_typ[1], in_pipe_b_in1, cat(((~in_pipe_b_typ[0]) & in_pipe_b_in1[31]).replicate(32), in_pipe_b_in1[31..0]))
    _mux_data_T_2 <= (mux(in_pipe_b_typeTagIn[0], lit(0, width: 64), lit(0xffffffff00000000, width: 64)) | in_pipe_b_in1)
    mux_data_rawIn_isZeroExpIn <= (_mux_data_T_2[62..52] == lit(0, width: 11))
    _mux_data_rawin_normdist_8 = mux(_mux_data_T_2[3], lit(48, width: 6), mux(_mux_data_T_2[2], lit(49, width: 6), cat(lit(25, width: 5), (~_mux_data_T_2[1]))))
    _mux_data_rawin_normdist_9 = mux(_mux_data_T_2[5], lit(46, width: 6), mux(_mux_data_T_2[4], lit(47, width: 6), _mux_data_rawin_normdist_8))
    _mux_data_rawin_normdist_10 = mux(_mux_data_T_2[7], lit(44, width: 6), mux(_mux_data_T_2[6], lit(45, width: 6), _mux_data_rawin_normdist_9))
    _mux_data_rawin_normdist_11 = mux(_mux_data_T_2[9], lit(42, width: 6), mux(_mux_data_T_2[8], lit(43, width: 6), _mux_data_rawin_normdist_10))
    _mux_data_rawin_normdist_12 = mux(_mux_data_T_2[11], lit(40, width: 6), mux(_mux_data_T_2[10], lit(41, width: 6), _mux_data_rawin_normdist_11))
    _mux_data_rawin_normdist_13 = mux(_mux_data_T_2[13], lit(38, width: 6), mux(_mux_data_T_2[12], lit(39, width: 6), _mux_data_rawin_normdist_12))
    _mux_data_rawin_normdist_14 = mux(_mux_data_T_2[15], lit(36, width: 6), mux(_mux_data_T_2[14], lit(37, width: 6), _mux_data_rawin_normdist_13))
    _mux_data_rawin_normdist_15 = mux(_mux_data_T_2[17], lit(34, width: 6), mux(_mux_data_T_2[16], lit(35, width: 6), _mux_data_rawin_normdist_14))
    _mux_data_rawin_normdist_16 = mux(_mux_data_T_2[19], lit(32, width: 6), mux(_mux_data_T_2[18], lit(33, width: 6), _mux_data_rawin_normdist_15))
    _mux_data_rawin_normdist_17 = mux(_mux_data_T_2[21], lit(30, width: 6), mux(_mux_data_T_2[20], lit(31, width: 6), _mux_data_rawin_normdist_16))
    _mux_data_rawin_normdist_18 = mux(_mux_data_T_2[23], lit(28, width: 6), mux(_mux_data_T_2[22], lit(29, width: 6), _mux_data_rawin_normdist_17))
    _mux_data_rawin_normdist_19 = mux(_mux_data_T_2[25], lit(26, width: 6), mux(_mux_data_T_2[24], lit(27, width: 6), _mux_data_rawin_normdist_18))
    _mux_data_rawin_normdist_20 = mux(_mux_data_T_2[27], lit(24, width: 6), mux(_mux_data_T_2[26], lit(25, width: 6), _mux_data_rawin_normdist_19))
    _mux_data_rawin_normdist_21 = mux(_mux_data_T_2[29], lit(22, width: 6), mux(_mux_data_T_2[28], lit(23, width: 6), _mux_data_rawin_normdist_20))
    _mux_data_rawin_normdist_22 = mux(_mux_data_T_2[31], lit(20, width: 6), mux(_mux_data_T_2[30], lit(21, width: 6), _mux_data_rawin_normdist_21))
    _mux_data_rawin_normdist_23 = mux(_mux_data_T_2[33], lit(18, width: 6), mux(_mux_data_T_2[32], lit(19, width: 6), _mux_data_rawin_normdist_22))
    _mux_data_rawin_normdist_24 = mux(_mux_data_T_2[35], lit(16, width: 6), mux(_mux_data_T_2[34], lit(17, width: 6), _mux_data_rawin_normdist_23))
    _mux_data_rawin_normdist_25 = mux(_mux_data_T_2[37], lit(14, width: 6), mux(_mux_data_T_2[36], lit(15, width: 6), _mux_data_rawin_normdist_24))
    _mux_data_rawin_normdist_26 = mux(_mux_data_T_2[39], lit(12, width: 6), mux(_mux_data_T_2[38], lit(13, width: 6), _mux_data_rawin_normdist_25))
    _mux_data_rawin_normdist_27 = mux(_mux_data_T_2[41], lit(10, width: 6), mux(_mux_data_T_2[40], lit(11, width: 6), _mux_data_rawin_normdist_26))
    _mux_data_rawin_normdist_28 = mux(_mux_data_T_2[43], lit(8, width: 6), mux(_mux_data_T_2[42], lit(9, width: 6), _mux_data_rawin_normdist_27))
    _mux_data_rawin_normdist_29 = mux(_mux_data_T_2[45], lit(6, width: 6), mux(_mux_data_T_2[44], lit(7, width: 6), _mux_data_rawin_normdist_28))
    _mux_data_rawin_normdist_30 = mux(_mux_data_T_2[47], lit(4, width: 6), mux(_mux_data_T_2[46], lit(5, width: 6), _mux_data_rawin_normdist_29))
    _mux_data_rawin_normdist_31 = mux(_mux_data_T_2[49], lit(2, width: 6), mux(_mux_data_T_2[48], lit(3, width: 6), _mux_data_rawin_normdist_30))
    mux_data_rawIn_normDist <= mux(_mux_data_T_2[51], lit(0, width: 6), mux(_mux_data_T_2[50], lit(1, width: 6), _mux_data_rawin_normdist_31))
    __mux_data_rawin_adjustedexp_t_4_32 = mux(mux_data_rawIn_isZeroExpIn, cat(lit(63, width: 6), (~mux_data_rawIn_normDist)), cat(lit(0, width: 1), _mux_data_T_2[62..52]))
    _mux_data_rawIn_adjustedExp_T_4 <= (__mux_data_rawin_adjustedexp_t_4_32 + cat(lit(0x100, width: 10), mux(mux_data_rawIn_isZeroExpIn, lit(2, width: 2), lit(1, width: 2)))).resize(12)
    _mux_data_rawIn_subnormFract_T <= (cat(lit(0, width: 63), _mux_data_T_2[51..0]) << mux_data_rawIn_normDist)
    _mux_data_rawIn_out_sig_T_2 <= mux(mux_data_rawIn_isZeroExpIn, cat(_mux_data_rawIn_subnormFract_T[50..0], lit(0, width: 1)), _mux_data_T_2[51..0])
    _mux_data_T_4 <= mux((mux_data_rawIn_isZeroExpIn & (~reduce_or(_mux_data_T_2[51..0]))), lit(0, width: 3), _mux_data_rawIn_adjustedExp_T_4[11..9])
    _GEN <= (_mux_data_T_4[0] | (reduce_and(_mux_data_rawIn_adjustedExp_T_4[11..10]) & reduce_or(_mux_data_T_2[51..0])))
    mux_data_rawIn_isZeroExpIn_1 <= (_mux_data_T_2[30..23] == lit(0, width: 8))
    _mux_data_rawin_normdist_1_33 = mux(_mux_data_T_2[2], lit(20, width: 5), mux(_mux_data_T_2[1], lit(21, width: 5), lit(22, width: 5)))
    _mux_data_rawin_normdist_1_34 = mux(_mux_data_T_2[4], lit(18, width: 5), mux(_mux_data_T_2[3], lit(19, width: 5), _mux_data_rawin_normdist_1_33))
    _mux_data_rawin_normdist_1_35 = mux(_mux_data_T_2[6], lit(16, width: 5), mux(_mux_data_T_2[5], lit(17, width: 5), _mux_data_rawin_normdist_1_34))
    _mux_data_rawin_normdist_1_36 = mux(_mux_data_T_2[8], lit(14, width: 5), mux(_mux_data_T_2[7], lit(15, width: 5), _mux_data_rawin_normdist_1_35))
    _mux_data_rawin_normdist_1_37 = mux(_mux_data_T_2[10], lit(12, width: 5), mux(_mux_data_T_2[9], lit(13, width: 5), _mux_data_rawin_normdist_1_36))
    _mux_data_rawin_normdist_1_38 = mux(_mux_data_T_2[12], lit(10, width: 5), mux(_mux_data_T_2[11], lit(11, width: 5), _mux_data_rawin_normdist_1_37))
    _mux_data_rawin_normdist_1_39 = mux(_mux_data_T_2[14], lit(8, width: 5), mux(_mux_data_T_2[13], lit(9, width: 5), _mux_data_rawin_normdist_1_38))
    _mux_data_rawin_normdist_1_40 = mux(_mux_data_T_2[16], lit(6, width: 5), mux(_mux_data_T_2[15], lit(7, width: 5), _mux_data_rawin_normdist_1_39))
    _mux_data_rawin_normdist_1_41 = mux(_mux_data_T_2[18], lit(4, width: 5), mux(_mux_data_T_2[17], lit(5, width: 5), _mux_data_rawin_normdist_1_40))
    _mux_data_rawin_normdist_1_42 = mux(_mux_data_T_2[20], lit(2, width: 5), mux(_mux_data_T_2[19], lit(3, width: 5), _mux_data_rawin_normdist_1_41))
    mux_data_rawIn_normDist_1 <= mux(_mux_data_T_2[22], lit(0, width: 5), mux(_mux_data_T_2[21], lit(1, width: 5), _mux_data_rawin_normdist_1_42))
    __mux_data_rawin_adjustedexp_t_9_43 = mux(mux_data_rawIn_isZeroExpIn_1, cat(lit(15, width: 4), (~mux_data_rawIn_normDist_1)), cat(lit(0, width: 1), _mux_data_T_2[30..23]))
    _mux_data_rawIn_adjustedExp_T_9 <= (__mux_data_rawin_adjustedexp_t_9_43 + cat(lit(32, width: 7), mux(mux_data_rawIn_isZeroExpIn_1, lit(2, width: 2), lit(1, width: 2)))).resize(9)
    _mux_data_T_13 <= mux((mux_data_rawIn_isZeroExpIn_1 & (~reduce_or(_mux_data_T_2[22..0]))), lit(0, width: 3), _mux_data_rawIn_adjustedExp_T_9[8..6])
    _i2fresults_1_1_44 = ((_i2fResults_i2f_1_io_out[63..61] != lit(7, width: 3)).replicate(65) | lit(0x1efefffffffffffff, width: 65))
    i2fResults_1_1 <= (_i2fresults_1_1_44 & _i2fResults_i2f_1_io_out)
    _mux_data_rawIn_subnormFract_T_2 <= (cat(lit(0, width: 31), _mux_data_T_2[22..0]) << mux_data_rawIn_normDist_1)
    io_out_valid <= io_out_pipe_v
    io_out_bits_data <= io_out_pipe_b_data
    io_out_bits_exc <= io_out_pipe_b_exc
    i2fResults_i2f_io_signedIn <= (~in_pipe_b_typ[0])
    i2fResults_i2f_1_io_signedIn <= (~in_pipe_b_typ[0])
  end
end
