# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/MulDiv.sv:46 (fixed configuration)
class MulDiv < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "MulDiv"
  end

  input :clock
  input :reset
  output :io_req_ready
  input :io_req_valid
  input :io_req_bits_fn, width: 5
  input :io_req_bits_dw
  input :io_req_bits_in1, width: 64
  input :io_req_bits_in2, width: 64
  input :io_kill
  input :io_resp_ready
  output :io_resp_valid
  output :io_resp_bits_data, width: 64

  wire :state, width: 3
  wire :req_dw
  wire :count, width: 7
  wire :neg_out
  wire :isHi
  wire :resHi
  wire :divisor, width: 65
  wire :remainder, width: 130
  wire :result, width: 64
  wire :loOut, width: 32
  wire :io_resp_valid_0
  wire :io_req_ready_0
  wire :_eOutPos_T, width: 6
  wire :_prod_T_4, width: 66
  wire :decoded_invInputs, width: 3
  wire :_decoded_andMatrixOutputs_T, width: 2
  wire :_decoded_orMatrixOutputs_T_4, width: 2
  wire :lhs_sign
  wire :rhs_sign
  wire :_subtractor_T_1, width: 65
  wire :_GEN
  wire :_GEN_0
  wire :_GEN_1
  wire :_GEN_2
  wire :_GEN_3
  wire :_GEN_4
  wire :_eOut_T_9
  wire :divby0
  wire :_GEN_5
  wire :eOut_1

  sequential clock: :clock do
    _state_1 = mux(decoded_invInputs[2], lit(2, width: 3), cat(lit(0, width: 1), (~(lhs_sign | rhs_sign)), lit(1, width: 1)))
    _state_2 = mux(_GEN_2, lit(6, width: 3), mux(_GEN_0, lit(7, width: 3), mux(_GEN, lit(3, width: 3), state)))
    _state_3 = mux(((io_resp_ready & io_resp_valid_0) | io_kill), lit(0, width: 3), mux((_GEN_3 & _GEN_4), cat(lit(1, width: 1), (~neg_out), lit(1, width: 1)), _state_2))
    state <= mux(reset, lit(0, width: 3), mux(_GEN_5, _state_1, _state_3))
    req_dw <= mux(_GEN_5, io_req_bits_dw, req_dw)
    _count_4 = mux(_GEN_3, mux(eOut_1, cat(lit(0, width: 1), (~_eOutPos_T)), (count + lit(1, width: 7)).resize(7)), mux(_GEN_1, (count + lit(1, width: 7)).resize(7), count))
    count <= mux(_GEN_5, cat(lit(0, width: 1), (decoded_invInputs[2] & (~io_req_bits_dw)), lit(0, width: 5)), _count_4)
    isHi <= mux(_GEN_5, reduce_or(_decoded_orMatrixOutputs_T_4), isHi)
    _divisor_5 = cat(
      rhs_sign, mux(io_req_bits_dw, io_req_bits_in2[63..32], rhs_sign.replicate(32)),
      io_req_bits_in2[31..0]
    )
    divisor <= mux(_GEN_5, _divisor_5, mux((_GEN & divisor[63]), _subtractor_T_1, divisor))
    _remainder_6 = cat(
      lit(0, width: 66), mux(io_req_bits_dw, io_req_bits_in1[63..32], lhs_sign.replicate(32)),
      io_req_bits_in1[31..0]
    )
    _remainder_7 = cat(
      lit(0, width: 1), mux(_subtractor_T_1[64], remainder[127..64], _subtractor_T_1[63..0]),
      remainder[63..0], (~_subtractor_T_1[64])
    )
    _remainder_8 = mux(eOut_1, cat(lit(0, width: 3), (cat(lit(0, width: 63), remainder[63..0]) << (~_eOutPos_T))), _remainder_7)
    _remainder_9 = mux((_GEN_0 | (_GEN & remainder[63])), cat(lit(0, width: 66), (lit(0, width: 64) - result)), remainder)
    _remainder_10 = mux(_GEN_1, cat(_prod_T_4[65..1], ((count == lit(62, width: 7)) & neg_out), _prod_T_4[0], remainder[63..1]), _remainder_9)
    remainder <= mux(_GEN_5, _remainder_6, mux(_GEN_3, _remainder_8, _remainder_10))
    neg_out <= mux(_GEN_5, mux(reduce_or(_decoded_orMatrixOutputs_T_4), lhs_sign, (lhs_sign != rhs_sign)), ((~((_GEN_3 & divby0) & (~isHi))) & neg_out))
    resHi <= ((~_GEN_5) & mux(((_GEN_3 & _GEN_4) | _GEN_2), isHi, ((~_GEN_0) & resHi)))
  end

  behavior do
    result <= mux(resHi, remainder[128..65], remainder[63..0])
    loOut <= mux((req_dw | state[0]), result[31..0], result[63..32])
    io_resp_valid_0 <= ((state == lit(6, width: 3)) | reduce_and(state))
    io_req_ready_0 <= (state == lit(0, width: 3))
    __eoutpos_t_11 = mux(remainder[63], lit(3, width: 2), mux(remainder[62], lit(2, width: 2), cat(lit(0, width: 1), remainder[61])))
    __eoutpos_t_12 = mux(remainder[59], lit(3, width: 2), mux(remainder[58], lit(2, width: 2), cat(lit(0, width: 1), remainder[57])))
    __eoutpos_t_13 = cat(
      reduce_or(remainder[63..60]), mux(reduce_or(remainder[63..60]), __eoutpos_t_11, __eoutpos_t_12)
    )
    __eoutpos_t_14 = mux(remainder[55], lit(3, width: 2), mux(remainder[54], lit(2, width: 2), cat(lit(0, width: 1), remainder[53])))
    __eoutpos_t_15 = mux(remainder[51], lit(3, width: 2), mux(remainder[50], lit(2, width: 2), cat(lit(0, width: 1), remainder[49])))
    __eoutpos_t_16 = cat(
      reduce_or(remainder[55..52]), mux(reduce_or(remainder[55..52]), __eoutpos_t_14, __eoutpos_t_15)
    )
    __eoutpos_t_17 = cat(
      reduce_or(remainder[63..56]), mux(reduce_or(remainder[63..56]), __eoutpos_t_13, __eoutpos_t_16)
    )
    __eoutpos_t_18 = mux(remainder[47], lit(3, width: 2), mux(remainder[46], lit(2, width: 2), cat(lit(0, width: 1), remainder[45])))
    __eoutpos_t_19 = mux(remainder[43], lit(3, width: 2), mux(remainder[42], lit(2, width: 2), cat(lit(0, width: 1), remainder[41])))
    __eoutpos_t_20 = cat(
      reduce_or(remainder[47..44]), mux(reduce_or(remainder[47..44]), __eoutpos_t_18, __eoutpos_t_19)
    )
    __eoutpos_t_21 = mux(remainder[39], lit(3, width: 2), mux(remainder[38], lit(2, width: 2), cat(lit(0, width: 1), remainder[37])))
    __eoutpos_t_22 = mux(remainder[35], lit(3, width: 2), mux(remainder[34], lit(2, width: 2), cat(lit(0, width: 1), remainder[33])))
    __eoutpos_t_23 = cat(
      reduce_or(remainder[39..36]), mux(reduce_or(remainder[39..36]), __eoutpos_t_21, __eoutpos_t_22)
    )
    __eoutpos_t_24 = cat(
      reduce_or(remainder[47..40]), mux(reduce_or(remainder[47..40]), __eoutpos_t_20, __eoutpos_t_23)
    )
    __eoutpos_t_25 = cat(
      reduce_or(remainder[63..48]), mux(reduce_or(remainder[63..48]), __eoutpos_t_17, __eoutpos_t_24)
    )
    __eoutpos_t_26 = mux(remainder[31], lit(3, width: 2), mux(remainder[30], lit(2, width: 2), cat(lit(0, width: 1), remainder[29])))
    __eoutpos_t_27 = mux(remainder[27], lit(3, width: 2), mux(remainder[26], lit(2, width: 2), cat(lit(0, width: 1), remainder[25])))
    __eoutpos_t_28 = cat(
      reduce_or(remainder[31..28]), mux(reduce_or(remainder[31..28]), __eoutpos_t_26, __eoutpos_t_27)
    )
    __eoutpos_t_29 = mux(remainder[23], lit(3, width: 2), mux(remainder[22], lit(2, width: 2), cat(lit(0, width: 1), remainder[21])))
    __eoutpos_t_30 = mux(remainder[19], lit(3, width: 2), mux(remainder[18], lit(2, width: 2), cat(lit(0, width: 1), remainder[17])))
    __eoutpos_t_31 = cat(
      reduce_or(remainder[23..20]), mux(reduce_or(remainder[23..20]), __eoutpos_t_29, __eoutpos_t_30)
    )
    __eoutpos_t_32 = cat(
      reduce_or(remainder[31..24]), mux(reduce_or(remainder[31..24]), __eoutpos_t_28, __eoutpos_t_31)
    )
    __eoutpos_t_33 = mux(remainder[15], lit(3, width: 2), mux(remainder[14], lit(2, width: 2), cat(lit(0, width: 1), remainder[13])))
    __eoutpos_t_34 = mux(remainder[11], lit(3, width: 2), mux(remainder[10], lit(2, width: 2), cat(lit(0, width: 1), remainder[9])))
    __eoutpos_t_35 = cat(
      reduce_or(remainder[15..12]), mux(reduce_or(remainder[15..12]), __eoutpos_t_33, __eoutpos_t_34)
    )
    __eoutpos_t_36 = mux(remainder[7], lit(3, width: 2), mux(remainder[6], lit(2, width: 2), cat(lit(0, width: 1), remainder[5])))
    __eoutpos_t_37 = mux(remainder[3], lit(3, width: 2), mux(remainder[2], lit(2, width: 2), cat(lit(0, width: 1), remainder[1])))
    __eoutpos_t_38 = cat(
      reduce_or(remainder[7..4]), mux(reduce_or(remainder[7..4]), __eoutpos_t_36, __eoutpos_t_37)
    )
    __eoutpos_t_39 = cat(
      reduce_or(remainder[15..8]), mux(reduce_or(remainder[15..8]), __eoutpos_t_35, __eoutpos_t_38)
    )
    __eoutpos_t_40 = cat(
      reduce_or(remainder[31..16]), mux(reduce_or(remainder[31..16]), __eoutpos_t_32, __eoutpos_t_39)
    )
    __eoutpos_t_41 = cat(
      reduce_or(remainder[63..32]), mux(reduce_or(remainder[63..32]), __eoutpos_t_25, __eoutpos_t_40)
    )
    __eoutpos_t_42 = mux(divisor[63], lit(3, width: 2), mux(divisor[62], lit(2, width: 2), cat(lit(0, width: 1), divisor[61])))
    __eoutpos_t_43 = mux(divisor[59], lit(3, width: 2), mux(divisor[58], lit(2, width: 2), cat(lit(0, width: 1), divisor[57])))
    __eoutpos_t_44 = cat(
      reduce_or(divisor[63..60]), mux(reduce_or(divisor[63..60]), __eoutpos_t_42, __eoutpos_t_43)
    )
    __eoutpos_t_45 = mux(divisor[55], lit(3, width: 2), mux(divisor[54], lit(2, width: 2), cat(lit(0, width: 1), divisor[53])))
    __eoutpos_t_46 = mux(divisor[51], lit(3, width: 2), mux(divisor[50], lit(2, width: 2), cat(lit(0, width: 1), divisor[49])))
    __eoutpos_t_47 = cat(
      reduce_or(divisor[55..52]), mux(reduce_or(divisor[55..52]), __eoutpos_t_45, __eoutpos_t_46)
    )
    __eoutpos_t_48 = cat(
      reduce_or(divisor[63..56]), mux(reduce_or(divisor[63..56]), __eoutpos_t_44, __eoutpos_t_47)
    )
    __eoutpos_t_49 = mux(divisor[47], lit(3, width: 2), mux(divisor[46], lit(2, width: 2), cat(lit(0, width: 1), divisor[45])))
    __eoutpos_t_50 = mux(divisor[43], lit(3, width: 2), mux(divisor[42], lit(2, width: 2), cat(lit(0, width: 1), divisor[41])))
    __eoutpos_t_51 = cat(
      reduce_or(divisor[47..44]), mux(reduce_or(divisor[47..44]), __eoutpos_t_49, __eoutpos_t_50)
    )
    __eoutpos_t_52 = mux(divisor[39], lit(3, width: 2), mux(divisor[38], lit(2, width: 2), cat(lit(0, width: 1), divisor[37])))
    __eoutpos_t_53 = mux(divisor[35], lit(3, width: 2), mux(divisor[34], lit(2, width: 2), cat(lit(0, width: 1), divisor[33])))
    __eoutpos_t_54 = cat(
      reduce_or(divisor[39..36]), mux(reduce_or(divisor[39..36]), __eoutpos_t_52, __eoutpos_t_53)
    )
    __eoutpos_t_55 = cat(
      reduce_or(divisor[47..40]), mux(reduce_or(divisor[47..40]), __eoutpos_t_51, __eoutpos_t_54)
    )
    __eoutpos_t_56 = cat(
      reduce_or(divisor[63..48]), mux(reduce_or(divisor[63..48]), __eoutpos_t_48, __eoutpos_t_55)
    )
    __eoutpos_t_57 = mux(divisor[31], lit(3, width: 2), mux(divisor[30], lit(2, width: 2), cat(lit(0, width: 1), divisor[29])))
    __eoutpos_t_58 = mux(divisor[27], lit(3, width: 2), mux(divisor[26], lit(2, width: 2), cat(lit(0, width: 1), divisor[25])))
    __eoutpos_t_59 = cat(
      reduce_or(divisor[31..28]), mux(reduce_or(divisor[31..28]), __eoutpos_t_57, __eoutpos_t_58)
    )
    __eoutpos_t_60 = mux(divisor[23], lit(3, width: 2), mux(divisor[22], lit(2, width: 2), cat(lit(0, width: 1), divisor[21])))
    __eoutpos_t_61 = mux(divisor[19], lit(3, width: 2), mux(divisor[18], lit(2, width: 2), cat(lit(0, width: 1), divisor[17])))
    __eoutpos_t_62 = cat(
      reduce_or(divisor[23..20]), mux(reduce_or(divisor[23..20]), __eoutpos_t_60, __eoutpos_t_61)
    )
    __eoutpos_t_63 = cat(
      reduce_or(divisor[31..24]), mux(reduce_or(divisor[31..24]), __eoutpos_t_59, __eoutpos_t_62)
    )
    __eoutpos_t_64 = mux(divisor[15], lit(3, width: 2), mux(divisor[14], lit(2, width: 2), cat(lit(0, width: 1), divisor[13])))
    __eoutpos_t_65 = mux(divisor[11], lit(3, width: 2), mux(divisor[10], lit(2, width: 2), cat(lit(0, width: 1), divisor[9])))
    __eoutpos_t_66 = cat(
      reduce_or(divisor[15..12]), mux(reduce_or(divisor[15..12]), __eoutpos_t_64, __eoutpos_t_65)
    )
    __eoutpos_t_67 = mux(divisor[7], lit(3, width: 2), mux(divisor[6], lit(2, width: 2), cat(lit(0, width: 1), divisor[5])))
    __eoutpos_t_68 = mux(divisor[3], lit(3, width: 2), mux(divisor[2], lit(2, width: 2), cat(lit(0, width: 1), divisor[1])))
    __eoutpos_t_69 = mux(reduce_or(divisor[15..8]), __eoutpos_t_66, cat(reduce_or(divisor[7..4]), mux(reduce_or(divisor[7..4]), __eoutpos_t_67, __eoutpos_t_68)))
    __eoutpos_t_70 = cat(
      reduce_or(divisor[31..16]),
      mux(reduce_or(divisor[31..16]), __eoutpos_t_63, cat(reduce_or(divisor[15..8]), __eoutpos_t_69))
    )
    __eoutpos_t_71 = cat(
      reduce_or(divisor[63..32]), mux(reduce_or(divisor[63..32]), __eoutpos_t_56, __eoutpos_t_70)
    )
    _eOutPos_T <= (__eoutpos_t_41 - __eoutpos_t_71)
    _prod_T_4 <= ((cat(remainder[64].replicate(65), remainder[0]) * cat(divisor[64], divisor)).resize(66) + cat(remainder[129], remainder[129..65])).resize(66)
    decoded_invInputs <= (~io_req_bits_fn[2..0])
    _decoded_andMatrixOutputs_T <= cat(decoded_invInputs[1], decoded_invInputs[2])
    _decoded_orMatrixOutputs_T_4 <= cat(reduce_and(cat(io_req_bits_fn[0], decoded_invInputs[2])), io_req_bits_fn[1])
    lhs_sign <= (reduce_or(cat(decoded_invInputs[0], reduce_and(_decoded_andMatrixOutputs_T))) & mux(io_req_bits_dw, io_req_bits_in1[63], io_req_bits_in1[31]))
    _rhs_sign_72 = cat(
      reduce_and(_decoded_andMatrixOutputs_T),
      reduce_and(cat(decoded_invInputs[0], io_req_bits_fn[2]))
    )
    rhs_sign <= (reduce_or(_rhs_sign_72) & mux(io_req_bits_dw, io_req_bits_in2[63], io_req_bits_in2[31]))
    _subtractor_T_1 <= (remainder[128..64] - divisor)
    _GEN <= (state == lit(1, width: 3))
    _GEN_0 <= (state == lit(5, width: 3))
    _GEN_1 <= (state == lit(2, width: 3))
    _GEN_2 <= (_GEN_1 & (count == lit(63, width: 7)))
    _GEN_3 <= (state == lit(3, width: 3))
    _GEN_4 <= (count == lit(64, width: 7))
    _eOut_T_9 <= (count == lit(0, width: 7))
    divby0 <= (_eOut_T_9 & (~_subtractor_T_1[64]))
    _GEN_5 <= (io_req_ready_0 & io_req_valid)
    eOut_1 <= ((_eOut_T_9 & (~divby0)) & (_eOutPos_T != lit(63, width: 6)))
    io_req_ready <= io_req_ready_0
    io_resp_valid <= io_resp_valid_0
    io_resp_bits_data <= cat(mux(req_dw, result[63..32], loOut[31].replicate(32)), loOut)
  end
end
