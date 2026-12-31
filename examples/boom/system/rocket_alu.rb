# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RocketALU.sv:2 (fixed configuration)
class RocketAlu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RocketALU"
  end

  input :io_dw
  input :io_fn, width: 5
  input :io_in2, width: 64
  input :io_in1, width: 64
  output :io_out, width: 64

  wire :in2_inv, width: 64
  wire :_io_adder_out_T_3, width: 64
  wire :shin_hi, width: 32
  wire :_shout_T
  wire :_shout_T_1
  wire :_bext_mask_T
  wire :_GEN, width: 32
  wire :_GEN_0, width: 32
  wire :_GEN_1, width: 32
  wire :_GEN_2, width: 46
  wire :_GEN_3, width: 32
  wire :_GEN_4, width: 2
  wire :_GEN_5, width: 8
  wire :_GEN_6, width: 55
  wire :shin, width: 64
  wire :_shout_r_T_5, width: 65
  wire :_GEN_7, width: 38
  wire :_GEN_8, width: 8
  wire :_GEN_9, width: 2
  wire :_GEN_10, width: 8
  wire :_GEN_11, width: 2
  wire :_GEN_12, width: 8
  wire :_GEN_13, width: 51
  wire :_logic_T_8
  wire :_logic_T_11
  wire :out, width: 64

  behavior do
    in2_inv <= (io_fn[3].replicate(64) ^ io_in2)
    _io_adder_out_T_3 <= ((io_in1 + in2_inv).resize(64) + cat(lit(0, width: 63), io_fn[3])).resize(64)
    shin_hi <= mux(io_dw, io_in1[63..32], (io_fn[3] & io_in1[31]).replicate(32))
    _shout_T <= (io_fn == lit(5, width: 5))
    _shout_T_1 <= (io_fn == lit(11, width: 5))
    _bext_mask_T <= (io_fn == lit(19, width: 5))
    _GEN <= (cat(io_in1[31..16], lit(0, width: 16)) | (shin_hi & lit(0xffff, width: 32)))
    _GEN_0 <= (cat((cat(io_in1[15..0], _GEN[31..24]) & lit(0xff00ff, width: 24)), lit(0, width: 8)) | (_GEN & lit(0xff00ff, width: 32)))
    _GEN_1 <= (cat((cat(io_in1[7..0], _GEN_0[31..12]) & lit(0xf0f0f0f, width: 28)), lit(0, width: 4)) | (_GEN_0 & lit(0xf0f0f0f, width: 32)))
    _GEN_2 <= (cat(io_in1[3..0], _GEN_1, _GEN_0[7..4], _GEN[11..8], _GEN[15..14]) & lit(0x333333333333, width: 46))
    _GEN_3 <= (_GEN_2[45..14] | (_GEN_1 & lit(0x33333333, width: 32)))
    _GEN_4 <= (_GEN_2[11..10] | _GEN_0[5..4])
    _GEN_5 <= (cat(_GEN_2[5..0], lit(0, width: 2)) | (cat(_GEN[15..12], shin_hi[19..16]) & lit(51, width: 8)))
    __gen_6_1 = cat(
      io_in1[1..0], _GEN_3, _GEN_1[3..2], _GEN_4, _GEN_0[7..6], _GEN[9..8], _GEN_5, shin_hi[19..18],
      shin_hi[21..20], shin_hi[23]
    )
    _GEN_6 <= (__gen_6_1 & lit(0x55555555555555, width: 55))
    _shin_2 = (cat(_GEN_6[2..0], lit(0, width: 1)) | (cat(shin_hi[23..22], shin_hi[25..24]) & lit(5, width: 4)))
    _shin_3 = cat(
      io_in1[0], (_GEN_6[54..23] | (_GEN_3 & lit(0x55555555, width: 32))), _GEN_3[1],
      (_GEN_6[21] | _GEN_1[2]), (cat(_GEN_1[3], lit(0, width: 1)) | (_GEN_4 & lit(1, width: 2))),
      (_GEN_6[18..15] | (cat(_GEN_0[7..6], _GEN[9..8]) & lit(5, width: 4))),
      (_GEN_6[14..7] | (_GEN_5 & lit(85, width: 8))), _GEN_5[1], (_GEN_6[5] | shin_hi[18]),
      shin_hi[19], shin_hi[20], _shin_2, shin_hi[25], shin_hi[26], shin_hi[27], shin_hi[28],
      shin_hi[29], shin_hi[30], shin_hi[31]
    )
    shin <= mux((((_shout_T | _shout_T_1) | (io_fn == lit(18, width: 5))) | _bext_mask_T), cat(shin_hi, io_in1[31..0]), _shin_3)
    _shout_r_T_5 <= cat((io_fn[3] & shin[63]), shin).shrs(cat(lit(0, width: 59), (io_in2[5] & io_dw), io_in2[4..0]))
    __gen_7_4 = cat(
      _shout_r_T_5[11..8], _shout_r_T_5[15..12], _shout_r_T_5[19..16], _shout_r_T_5[23..20],
      _shout_r_T_5[27..24], _shout_r_T_5[31..28], _shout_r_T_5[35..32], _shout_r_T_5[39..36],
      _shout_r_T_5[43..40], _shout_r_T_5[47..46]
    )
    _GEN_7 <= (__gen_7_4 & lit(0x3333333333, width: 38))
    _GEN_8 <= (_GEN_7[37..30] | (cat(_shout_r_T_5[15..12], _shout_r_T_5[19..16]) & lit(51, width: 8)))
    _GEN_9 <= (_GEN_7[27..26] | _shout_r_T_5[21..20])
    _GEN_10 <= (_GEN_7[21..14] | (cat(_shout_r_T_5[31..28], _shout_r_T_5[35..32]) & lit(51, width: 8)))
    _GEN_11 <= (_GEN_7[11..10] | _shout_r_T_5[37..36])
    _GEN_12 <= (cat(_GEN_7[5..0], lit(0, width: 2)) | (cat(_shout_r_T_5[47..44], _shout_r_T_5[51..48]) & lit(51, width: 8)))
    __gen_13_5 = cat(
      _shout_r_T_5[5..4], _shout_r_T_5[7..6], _shout_r_T_5[9..8], _GEN_8, _shout_r_T_5[19..18],
      _GEN_9, _shout_r_T_5[23..22], _shout_r_T_5[25..24], _GEN_10, _shout_r_T_5[35..34], _GEN_11,
      _shout_r_T_5[39..38], _shout_r_T_5[41..40], _GEN_12, _shout_r_T_5[51..50], _shout_r_T_5[53..52],
      _shout_r_T_5[55]
    )
    _GEN_13 <= (__gen_13_5 & lit(0x5555555555555, width: 51))
    _logic_T_8 <= (io_fn == lit(6, width: 5))
    _logic_T_11 <= (io_fn == lit(25, width: 5))
    _out_6 = (((io_fn > lit(11, width: 5)) & (~io_fn[4])) & mux((io_in1[63] == io_in2[63]), _io_adder_out_T_3[63], mux(io_fn[1], io_in2[63], io_in1[63])))
    _out_7 = mux(((((io_fn == lit(4, width: 5)) | _logic_T_8) | _logic_T_11) | (io_fn == lit(26, width: 5))), (io_in1 ^ in2_inv), lit(0, width: 64))
    _out_8 = mux((((_logic_T_8 | (io_fn == lit(7, width: 5))) | _logic_T_11) | (io_fn == lit(24, width: 5))), (io_in1 & in2_inv), lit(0, width: 64))
    _out_9 = (((cat(lit(0, width: 63), _out_6) | _out_7) | _out_8) | mux(((_shout_T | _shout_T_1) | _bext_mask_T), _shout_r_T_5[63..0], lit(0, width: 64)))
    _out_10 = (cat(_GEN_13[2..0], lit(0, width: 1)) | (cat(_shout_r_T_5[55..54], _shout_r_T_5[57..56]) & lit(5, width: 4)))
    _out_11 = cat(
      _shout_r_T_5[0], _shout_r_T_5[1], _shout_r_T_5[2], _shout_r_T_5[3], _shout_r_T_5[4],
      (_GEN_13[50..47] | (cat(_shout_r_T_5[7..6], _shout_r_T_5[9..8]) & lit(5, width: 4))),
      (_GEN_13[46..39] | (_GEN_8 & lit(85, width: 8))), _GEN_8[1], (_GEN_13[37] | _shout_r_T_5[18]),
      (cat(_shout_r_T_5[19], lit(0, width: 1)) | (_GEN_9 & lit(1, width: 2))),
      (_GEN_13[34..31] | (cat(_shout_r_T_5[23..22], _shout_r_T_5[25..24]) & lit(5, width: 4))),
      (_GEN_13[30..23] | (_GEN_10 & lit(85, width: 8))), _GEN_10[1], (_GEN_13[21] | _shout_r_T_5[34]),
      (cat(_shout_r_T_5[35], lit(0, width: 1)) | (_GEN_11 & lit(1, width: 2))),
      (_GEN_13[18..15] | (cat(_shout_r_T_5[39..38], _shout_r_T_5[41..40]) & lit(5, width: 4))),
      (_GEN_13[14..7] | (_GEN_12 & lit(85, width: 8))), _GEN_12[1], (_GEN_13[5] | _shout_r_T_5[50]),
      _shout_r_T_5[51], _shout_r_T_5[52], _out_10, _shout_r_T_5[57], _shout_r_T_5[58],
      _shout_r_T_5[59], _shout_r_T_5[60], _shout_r_T_5[61], _shout_r_T_5[62], _shout_r_T_5[63]
    )
    out <= mux(((io_fn == lit(10, width: 5)) | (io_fn == lit(0, width: 5))), _io_adder_out_T_3, (_out_9 | mux((io_fn == lit(1, width: 5)), _out_11, lit(0, width: 64))))
    io_out <= mux(io_dw, out, cat(out[31].replicate(32), out[31..0]))
  end
end
