# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/DivSqrtRecF64ToRaw_mulAddZ31.sv:46 (fixed configuration)
class DivSqrtRecF64toRawMulAddZ31 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "DivSqrtRecF64ToRaw_mulAddZ31"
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
  output :io_usingMulAdd, width: 4
  output :io_latchMulAddA_0
  output :io_mulAddA_0, width: 54
  output :io_latchMulAddB_0
  output :io_mulAddB_0, width: 54
  output :io_mulAddC_2, width: 105
  input :io_mulAddResult_3, width: 105
  output :io_rawOutValid_div
  output :io_rawOutValid_sqrt
  output :io_roundingModeOut, width: 3
  output :io_invalidExc
  output :io_infiniteExc
  output :io_rawOut_isNaN
  output :io_rawOut_isInf
  output :io_rawOut_isZero
  output :io_rawOut_sign
  output :io_rawOut_sExp, width: 13
  output :io_rawOut_sig, width: 56

  wire :zComplSigT_C1_sqrt, width: 54
  wire :_GEN, width: 53
  wire :_zComplSigT_C1_T_5_53
  wire :zSigma1_B4, width: 46
  wire :io_inReady_sqrt_0
  wire :io_inReady_div_0
  wire :ready_PC
  wire :ready_PB
  wire :cycleNum_A, width: 3
  wire :cycleNum_B, width: 4
  wire :cycleNum_C, width: 3
  wire :cycleNum_E, width: 3
  wire :valid_PA
  wire :sqrtOp_PA
  wire :majorExc_PA
  wire :isNaN_PA
  wire :isInf_PA
  wire :isZero_PA
  wire :sign_PA
  wire :sExp_PA, width: 13
  wire :fractB_PA, width: 52
  wire :fractA_PA, width: 52
  wire :roundingMode_PA, width: 3
  wire :valid_PB
  wire :sqrtOp_PB
  wire :majorExc_PB
  wire :isNaN_PB
  wire :isInf_PB
  wire :isZero_PB
  wire :sign_PB
  wire :sExp_PB, width: 13
  wire :bit0FractA_PB
  wire :fractB_PB, width: 52
  wire :roundingMode_PB, width: 3
  wire :valid_PC
  wire :sqrtOp_PC
  wire :majorExc_PC
  wire :isNaN_PC
  wire :isInf_PC
  wire :isZero_PC
  wire :sign_PC
  wire :sExp_PC, width: 13
  wire :bit0FractA_PC
  wire :fractB_PC, width: 52
  wire :roundingMode_PC, width: 3
  wire :fractR0_A, width: 9
  wire :hiSqrR0_A_sqrt, width: 10
  wire :partNegSigma0_A, width: 21
  wire :nextMulAdd9A_A, width: 9
  wire :nextMulAdd9B_A, width: 9
  wire :ER1_B_sqrt, width: 17
  wire :ESqrR1_B_sqrt, width: 32
  wire :sigX1_B, width: 58
  wire :sqrSigma1_C, width: 33
  wire :sigXN_C, width: 58
  wire :u_C_sqrt, width: 31
  wire :E_E_div
  wire :sigT_E, width: 54
  wire :isNegRemT_E
  wire :isZeroRemT_E
  wire :cyc_S_div
  wire :cyc_S_sqrt
  wire :cyc_S
  wire :rawA_S_isZero
  wire :rawA_S_isNaN
  wire :rawA_S_isInf
  wire :rawB_S_isNaN
  wire :rawB_S_isInf
  wire :specialCaseB_S
  wire :normalCase_S_div
  wire :normalCase_S_sqrt
  wire :entering_PA_normalCase_div
  wire :entering_PA_normalCase_sqrt
  wire :cyc_A6_sqrt
  wire :cyc_A5_sqrt
  wire :cyc_A4_sqrt
  wire :cyc_A4
  wire :cyc_A3
  wire :cyc_A2
  wire :cyc_A1
  wire :cyc_A3_div
  wire :cyc_A1_div
  wire :cyc_A1_sqrt
  wire :cyc_B9_sqrt
  wire :cyc_B8_sqrt
  wire :cyc_B7_sqrt
  wire :cyc_B6
  wire :cyc_B5
  wire :cyc_B4
  wire :cyc_B3
  wire :cyc_B2
  wire :cyc_B1
  wire :cyc_B6_div
  wire :cyc_B2_div
  wire :cyc_B6_sqrt
  wire :cyc_B5_sqrt
  wire :cyc_B4_sqrt
  wire :cyc_B3_sqrt
  wire :cyc_B2_sqrt
  wire :cyc_B1_sqrt
  wire :cyc_C6_sqrt
  wire :cyc_C5
  wire :cyc_C4
  wire :cyc_C3
  wire :cyc_C2
  wire :cyc_C1
  wire :cyc_C1_div
  wire :cyc_C4_sqrt
  wire :cyc_C1_sqrt
  wire :cyc_E3
  wire :normalCase_PA
  wire :valid_normalCase_leaving_PA
  wire :valid_leaving_PA
  wire :leaving_PA
  wire :ready_PA
  wire :normalCase_PB
  wire :valid_leaving_PB
  wire :leaving_PB
  wire :valid_leaving_PC
  wire :leaving_PC
  wire :zFractB_A4_div, width: 14
  wire :zLinPiece_0_A4_div
  wire :zLinPiece_1_A4_div
  wire :zLinPiece_2_A4_div
  wire :zLinPiece_3_A4_div
  wire :zLinPiece_4_A4_div
  wire :zLinPiece_5_A4_div
  wire :zLinPiece_6_A4_div
  wire :zLinPiece_7_A4_div
  wire :_zK1_A4_div_T_4, width: 9
  wire :zFractB_A7_sqrt, width: 9
  wire :zQuadPiece_0_A7_sqrt
  wire :zQuadPiece_1_A7_sqrt
  wire :zQuadPiece_2_A7_sqrt
  wire :zQuadPiece_3_A7_sqrt
  wire :_zK2_A7_sqrt_T_4, width: 9
  wire :_mulAdd9C_A_T_4, width: 20
  wire :_GEN_0, width: 20
  wire :_mulAdd9C_A_T_30, width: 25
  wire :_GEN_1, width: 24
  wire :loMulAdd9Out_A, width: 19
  wire :_mulAdd9Out_A_T_5, width: 7
  wire :r1_A1, width: 16
  wire :ER1_A1_sqrt, width: 17
  wire :_io_latchMulAddB_0_T
  wire :io_latchMulAddA_0_0
  wire :_io_mulAddA_0_T_6, width: 53
  wire :_io_mulAddB_0_T_1, width: 52
  wire :_io_mulAddB_0_T_7, width: 53
  wire :_GEN_2, width: 46
  wire :_io_mulAddC_2_T_1, width: 105
  wire :_io_mulAddC_2_T_8, width: 105
  wire :_zComplSigT_C1_T_5, width: 54
  wire :_GEN_3, width: 55
  wire :sExpQuot_S_div, width: 14
  wire :notSigNaNIn_invalidExc_S_div
  wire :notSigNaNIn_invalidExc_S_sqrt
  wire :majorExc_S
  wire :isNaN_S
  wire :isInf_S
  wire :isZero_S
  wire :sign_S
  wire :normalCase_S
  wire :entering_PA_normalCase
  wire :entering_PA
  wire :entering_PB
  wire :entering_PC
  wire :zFractR0_A6_sqrt, width: 9
  wire :sqrR0_A5_sqrt, width: 19
  wire :_GEN_4, width: 9
  wire :zFractR0_A4_div, width: 9
  wire :_GEN_5

  sequential clock: :clock do
    _cyclenum_a_1 = (cat(lit(0, width: 1), entering_PA_normalCase_div.replicate(2)) | mux(entering_PA_normalCase_sqrt, lit(6, width: 3), lit(0, width: 3)))
    _cyclenum_a_2 = (_cyclenum_a_1 | mux(entering_PA_normalCase, lit(0, width: 3), (cycleNum_A - lit(1, width: 3))))
    cycleNum_A <= mux(reset, lit(0, width: 3), mux(reduce_or(cat(entering_PA_normalCase, cycleNum_A)), _cyclenum_a_2, cycleNum_A))
    _cyclenum_b_3 = mux(cyc_A1, mux(sqrtOp_PA, lit(10, width: 4), lit(6, width: 4)), (cycleNum_B - lit(1, width: 4)))
    cycleNum_B <= mux(reset, lit(0, width: 4), mux(reduce_or(cat(cyc_A1, cycleNum_B)), _cyclenum_b_3, cycleNum_B))
    _cyclenum_c_4 = mux(cyc_B1, mux(sqrtOp_PB, lit(6, width: 3), lit(5, width: 3)), (cycleNum_C - lit(1, width: 3)))
    cycleNum_C <= mux(reset, lit(0, width: 3), mux(reduce_or(cat(cyc_B1, cycleNum_C)), _cyclenum_c_4, cycleNum_C))
    _cyclenum_e_5 = mux(reduce_or(cat(cyc_C1, cycleNum_E)), mux(cyc_C1, lit(4, width: 3), (cycleNum_E - lit(1, width: 3))), cycleNum_E)
    cycleNum_E <= mux(reset, lit(0, width: 3), _cyclenum_e_5)
    valid_PA <= mux(reset, lit(0, width: 1), mux((entering_PA | leaving_PA), entering_PA, valid_PA))
    valid_PB <= mux(reset, lit(0, width: 1), mux((entering_PB | leaving_PB), entering_PB, valid_PB))
    valid_PC <= mux(reset, lit(0, width: 1), mux((entering_PC | leaving_PC), entering_PC, valid_PC))
    sqrtOp_PA <= mux(entering_PA, io_sqrtOp, sqrtOp_PA)
    majorExc_PA <= mux(entering_PA, majorExc_S, majorExc_PA)
    isNaN_PA <= mux(entering_PA, isNaN_S, isNaN_PA)
    isInf_PA <= mux(entering_PA, isInf_S, isInf_PA)
    isZero_PA <= mux(entering_PA, isZero_S, isZero_PA)
    sign_PA <= mux(entering_PA, sign_S, sign_PA)
    _sexp_pa_6 = cat(
      mux(sExpQuot_S_div.sgt(lit(0xdff, width: 14)), lit(6, width: 4), sExpQuot_S_div[12..9]),
      sExpQuot_S_div[8..0]
    )
    sExp_PA <= mux(entering_PA_normalCase, mux(io_sqrtOp, cat(lit(0, width: 1), io_b[63..52]), _sexp_pa_6), sExp_PA)
    fractB_PA <= mux(entering_PA_normalCase, io_b[51..0], fractB_PA)
    roundingMode_PA <= mux(entering_PA_normalCase, io_roundingMode, roundingMode_PA)
    fractA_PA <= mux(entering_PA_normalCase_div, io_a[51..0], fractA_PA)
    sqrtOp_PB <= mux(entering_PB, mux(valid_PA, sqrtOp_PA, io_sqrtOp), sqrtOp_PB)
    majorExc_PB <= mux(entering_PB, mux(valid_PA, majorExc_PA, majorExc_S), majorExc_PB)
    isNaN_PB <= mux(entering_PB, mux(valid_PA, isNaN_PA, isNaN_S), isNaN_PB)
    isInf_PB <= mux(entering_PB, mux(valid_PA, isInf_PA, isInf_S), isInf_PB)
    isZero_PB <= mux(entering_PB, mux(valid_PA, isZero_PA, isZero_S), isZero_PB)
    sign_PB <= mux(entering_PB, mux(valid_PA, sign_PA, sign_S), sign_PB)
    sExp_PB <= mux(((valid_PA & normalCase_PA) & valid_normalCase_leaving_PA), sExp_PA, sExp_PB)
    bit0FractA_PB <= mux(((valid_PA & normalCase_PA) & valid_normalCase_leaving_PA), fractA_PA[0], bit0FractA_PB)
    fractB_PB <= mux(((valid_PA & normalCase_PA) & valid_normalCase_leaving_PA), fractB_PA, fractB_PB)
    roundingMode_PB <= mux(((valid_PA & normalCase_PA) & valid_normalCase_leaving_PA), mux(valid_PA, roundingMode_PA, io_roundingMode), roundingMode_PB)
    sqrtOp_PC <= mux(entering_PC, mux(valid_PB, sqrtOp_PB, io_sqrtOp), sqrtOp_PC)
    majorExc_PC <= mux(entering_PC, mux(valid_PB, majorExc_PB, majorExc_S), majorExc_PC)
    isNaN_PC <= mux(entering_PC, mux(valid_PB, isNaN_PB, isNaN_S), isNaN_PC)
    isInf_PC <= mux(entering_PC, mux(valid_PB, isInf_PB, isInf_S), isInf_PC)
    isZero_PC <= mux(entering_PC, mux(valid_PB, isZero_PB, isZero_S), isZero_PC)
    sign_PC <= mux(entering_PC, mux(valid_PB, sign_PB, sign_S), sign_PC)
    sExp_PC <= mux(((valid_PB & normalCase_PB) & cyc_C3), sExp_PB, sExp_PC)
    bit0FractA_PC <= mux(((valid_PB & normalCase_PB) & cyc_C3), bit0FractA_PB, bit0FractA_PC)
    fractB_PC <= mux(((valid_PB & normalCase_PB) & cyc_C3), fractB_PB, fractB_PC)
    roundingMode_PC <= mux(((valid_PB & normalCase_PB) & cyc_C3), mux(valid_PB, roundingMode_PB, io_roundingMode), roundingMode_PC)
    fractR0_A <= mux((cyc_A6_sqrt | entering_PA_normalCase_div), (zFractR0_A6_sqrt | zFractR0_A4_div), fractR0_A)
    hiSqrR0_A_sqrt <= mux(cyc_A5_sqrt, sqrR0_A5_sqrt[18..9], hiSqrR0_A_sqrt)
    _partnegsigma0_a_7 = mux(cyc_A4_sqrt, cat(_mulAdd9Out_A_T_5[2..0], loMulAdd9Out_A[17..0]), cat(lit(0, width: 5), _mulAdd9Out_A_T_5, loMulAdd9Out_A[17..9]))
    partNegSigma0_A <= mux((cyc_A4_sqrt | cyc_A3), _partnegsigma0_a_7, partNegSigma0_A)
    _nextmuladd9a_a_8 = ((mux(entering_PA_normalCase_sqrt, (~_GEN_4), lit(0, width: 9)) | zFractR0_A6_sqrt) | mux(cyc_A4_sqrt, fractB_PA[43..35], lit(0, width: 9)))
    _nextmuladd9a_a_9 = ((_nextmuladd9a_a_8 | zFractB_A4_div[8..0]) | mux((cyc_A5_sqrt | cyc_A3), cat(lit(1, width: 1), fractB_PA[51..44]), lit(0, width: 9)))
    _nextmuladd9a_a_10 = (_nextmuladd9a_a_9 | mux((cyc_A2 & loMulAdd9Out_A[11]), (~loMulAdd9Out_A[10..2]), lit(0, width: 9)))
    nextMulAdd9A_A <= mux(((_GEN_5 | cyc_A3) | cyc_A2), _nextmuladd9a_a_10, nextMulAdd9A_A)
    _nextmuladd9b_a_11 = ((zFractB_A7_sqrt | zFractR0_A6_sqrt) | mux(cyc_A5_sqrt, sqrR0_A5_sqrt[8..0], lit(0, width: 9)))
    _nextmuladd9b_a_12 = ((_nextmuladd9b_a_11 | zFractR0_A4_div) | mux(cyc_A4_sqrt, hiSqrR0_A_sqrt[8..0], lit(0, width: 9)))
    nextMulAdd9B_A <= mux((_GEN_5 | cyc_A2), (_nextmuladd9b_a_12 | mux(cyc_A2, cat(lit(1, width: 1), fractR0_A[8..1]), lit(0, width: 9))), nextMulAdd9B_A)
    self.ER1_B_sqrt <= mux(cyc_A1_sqrt, self.ER1_A1_sqrt, self.ER1_B_sqrt)
    self.ESqrR1_B_sqrt <= mux(cyc_B8_sqrt, io_mulAddResult_3[103..72], self.ESqrR1_B_sqrt)
    sigX1_B <= mux(cyc_B3, io_mulAddResult_3[104..47], sigX1_B)
    sqrSigma1_C <= mux(cyc_B1, io_mulAddResult_3[79..47], sqrSigma1_C)
    sigXN_C <= mux(((cyc_C6_sqrt | (cyc_C5 & (~sqrtOp_PB))) | (cyc_C3 & sqrtOp_PB)), io_mulAddResult_3[104..47], sigXN_C)
    u_C_sqrt <= mux((cyc_C5 & sqrtOp_PB), io_mulAddResult_3[103..73], u_C_sqrt)
    self.E_E_div <= mux(cyc_C1, (~io_mulAddResult_3[104]), self.E_E_div)
    sigT_E <= mux(cyc_C1, (~cat(_zComplSigT_C1_T_5_53, _GEN)), sigT_E)
    isNegRemT_E <= mux((cycleNum_E == lit(2, width: 3)), mux(sqrtOp_PC, io_mulAddResult_3[55], io_mulAddResult_3[53]), isNegRemT_E)
    _iszeroremt_e_13 = ((io_mulAddResult_3[53..0] == lit(0, width: 54)) & ((~sqrtOp_PC) | (io_mulAddResult_3[55..54] == lit(0, width: 2))))
    isZeroRemT_E <= mux((cycleNum_E == lit(2, width: 3)), _iszeroremt_e_13, isZeroRemT_E)
  end

  behavior do
    cyc_S_div <= ((io_inReady_div_0 & io_inValid) & (~io_sqrtOp))
    cyc_S_sqrt <= ((io_inReady_sqrt_0 & io_inValid) & io_sqrtOp)
    cyc_S <= (cyc_S_div | cyc_S_sqrt)
    rawA_S_isZero <= (io_a[63..61] == lit(0, width: 3))
    rawA_S_isNaN <= (reduce_and(io_a[63..62]) & io_a[61])
    rawA_S_isInf <= (reduce_and(io_a[63..62]) & (~io_a[61]))
    rawB_S_isNaN <= (reduce_and(io_b[63..62]) & io_b[61])
    rawB_S_isInf <= (reduce_and(io_b[63..62]) & (~io_b[61]))
    specialCaseB_S <= ((rawB_S_isNaN | rawB_S_isInf) | (~reduce_or(io_b[63..61])))
    normalCase_S_div <= ((~((rawA_S_isNaN | rawA_S_isInf) | rawA_S_isZero)) & (~specialCaseB_S))
    normalCase_S_sqrt <= ((~specialCaseB_S) & (~io_b[64]))
    entering_PA_normalCase_div <= (cyc_S_div & normalCase_S_div)
    entering_PA_normalCase_sqrt <= (cyc_S_sqrt & normalCase_S_sqrt)
    cyc_A6_sqrt <= (cycleNum_A == lit(6, width: 3))
    cyc_A5_sqrt <= (cycleNum_A == lit(5, width: 3))
    cyc_A4_sqrt <= (cycleNum_A == lit(4, width: 3))
    cyc_A4 <= (cyc_A4_sqrt | entering_PA_normalCase_div)
    cyc_A3 <= (cycleNum_A == lit(3, width: 3))
    cyc_A2 <= (cycleNum_A == lit(2, width: 3))
    cyc_A1 <= (cycleNum_A == lit(1, width: 3))
    cyc_A3_div <= (cyc_A3 & (~sqrtOp_PA))
    cyc_A1_div <= (cyc_A1 & (~sqrtOp_PA))
    cyc_A1_sqrt <= (cyc_A1 & sqrtOp_PA)
    cyc_B9_sqrt <= (cycleNum_B == lit(9, width: 4))
    cyc_B8_sqrt <= (cycleNum_B == lit(8, width: 4))
    cyc_B7_sqrt <= (cycleNum_B == lit(7, width: 4))
    cyc_B6 <= (cycleNum_B == lit(6, width: 4))
    cyc_B5 <= (cycleNum_B == lit(5, width: 4))
    cyc_B4 <= (cycleNum_B == lit(4, width: 4))
    cyc_B3 <= (cycleNum_B == lit(3, width: 4))
    cyc_B2 <= (cycleNum_B == lit(2, width: 4))
    cyc_B1 <= (cycleNum_B == lit(1, width: 4))
    cyc_B6_div <= ((cyc_B6 & valid_PA) & (~sqrtOp_PA))
    cyc_B2_div <= (cyc_B2 & (~sqrtOp_PB))
    cyc_B6_sqrt <= ((cyc_B6 & valid_PB) & sqrtOp_PB)
    cyc_B5_sqrt <= ((cyc_B5 & valid_PB) & sqrtOp_PB)
    cyc_B4_sqrt <= ((cyc_B4 & valid_PB) & sqrtOp_PB)
    cyc_B3_sqrt <= (cyc_B3 & sqrtOp_PB)
    cyc_B2_sqrt <= (cyc_B2 & sqrtOp_PB)
    cyc_B1_sqrt <= (cyc_B1 & sqrtOp_PB)
    cyc_C6_sqrt <= (cycleNum_C == lit(6, width: 3))
    cyc_C5 <= (cycleNum_C == lit(5, width: 3))
    cyc_C4 <= (cycleNum_C == lit(4, width: 3))
    cyc_C3 <= (cycleNum_C == lit(3, width: 3))
    cyc_C2 <= (cycleNum_C == lit(2, width: 3))
    cyc_C1 <= (cycleNum_C == lit(1, width: 3))
    cyc_C1_div <= (cyc_C1 & (~sqrtOp_PC))
    cyc_C4_sqrt <= (cyc_C4 & sqrtOp_PB)
    cyc_C1_sqrt <= (cyc_C1 & sqrtOp_PC)
    cyc_E3 <= (cycleNum_E == lit(3, width: 3))
    normalCase_PA <= (((~isNaN_PA) & (~isInf_PA)) & (~isZero_PA))
    valid_normalCase_leaving_PA <= (((cyc_B4 & valid_PA) & (~sqrtOp_PA)) | cyc_B7_sqrt)
    valid_leaving_PA <= mux(normalCase_PA, valid_normalCase_leaving_PA, ready_PB)
    leaving_PA <= (valid_PA & valid_leaving_PA)
    ready_PA <= ((~valid_PA) | valid_leaving_PA)
    normalCase_PB <= (((~isNaN_PB) & (~isInf_PB)) & (~isZero_PB))
    valid_leaving_PB <= mux(normalCase_PB, cyc_C3, ready_PC)
    leaving_PB <= (valid_PB & valid_leaving_PB)
    ready_PB <= ((~valid_PB) | valid_leaving_PB)
    valid_leaving_PC <= ((~(((~isNaN_PC) & (~isInf_PC)) & (~isZero_PC))) | (cycleNum_E == lit(1, width: 3)))
    leaving_PC <= (valid_PC & valid_leaving_PC)
    ready_PC <= ((~valid_PC) | valid_leaving_PC)
    _io_inready_div_0_14 = ((((ready_PA & (cycleNum_B != lit(7, width: 4))) & (~cyc_B6_sqrt)) & (~cyc_B5_sqrt)) & (~cyc_B4_sqrt))
    _io_inready_div_0_15 = (((_io_inready_div_0_14 & (cycleNum_B != lit(3, width: 4))) & (cycleNum_B != lit(2, width: 4))) & (~cyc_B1_sqrt))
    io_inReady_div_0 <= ((_io_inready_div_0_15 & (cycleNum_C != lit(5, width: 3))) & (cycleNum_C != lit(4, width: 3)))
    io_inReady_sqrt_0 <= (((((ready_PA & (~cyc_B6_sqrt)) & (~cyc_B5_sqrt)) & (~cyc_B4_sqrt)) & (~cyc_B2_div)) & (~cyc_B1_sqrt))
    zFractB_A4_div <= mux(entering_PA_normalCase_div, io_b[48..35], lit(0, width: 14))
    zLinPiece_0_A4_div <= (entering_PA_normalCase_div & (io_b[51..49] == lit(0, width: 3)))
    zLinPiece_1_A4_div <= (entering_PA_normalCase_div & (io_b[51..49] == lit(1, width: 3)))
    zLinPiece_2_A4_div <= (entering_PA_normalCase_div & (io_b[51..49] == lit(2, width: 3)))
    zLinPiece_3_A4_div <= (entering_PA_normalCase_div & (io_b[51..49] == lit(3, width: 3)))
    zLinPiece_4_A4_div <= (entering_PA_normalCase_div & (io_b[51..49] == lit(4, width: 3)))
    zLinPiece_5_A4_div <= (entering_PA_normalCase_div & (io_b[51..49] == lit(5, width: 3)))
    zLinPiece_6_A4_div <= (entering_PA_normalCase_div & (io_b[51..49] == lit(6, width: 3)))
    zLinPiece_7_A4_div <= (entering_PA_normalCase_div & reduce_and(io_b[51..49]))
    __zk1_a4_div_t_4_16 = (mux(zLinPiece_0_A4_div, lit(0x1c7, width: 9), lit(0, width: 9)) | mux(zLinPiece_1_A4_div, lit(0x16c, width: 9), lit(0, width: 9)))
    _zK1_A4_div_T_4 <= (__zk1_a4_div_t_4_16 | mux(zLinPiece_2_A4_div, lit(0x12a, width: 9), lit(0, width: 9)))
    zFractB_A7_sqrt <= mux(entering_PA_normalCase_sqrt, io_b[50..42], lit(0, width: 9))
    zQuadPiece_0_A7_sqrt <= ((entering_PA_normalCase_sqrt & (~io_b[52])) & (~io_b[51]))
    zQuadPiece_1_A7_sqrt <= ((entering_PA_normalCase_sqrt & (~io_b[52])) & io_b[51])
    zQuadPiece_2_A7_sqrt <= ((entering_PA_normalCase_sqrt & io_b[52]) & (~io_b[51]))
    zQuadPiece_3_A7_sqrt <= ((entering_PA_normalCase_sqrt & io_b[52]) & io_b[51])
    __zk2_a7_sqrt_t_4_17 = (mux(zQuadPiece_0_A7_sqrt, lit(200, width: 8), lit(0, width: 8)) | mux(zQuadPiece_1_A7_sqrt, lit(193, width: 8), lit(0, width: 8)))
    _zK2_A7_sqrt_T_4 <= (cat(zQuadPiece_0_A7_sqrt, __zk2_a7_sqrt_t_4_17) | mux(zQuadPiece_2_A7_sqrt, lit(0x143, width: 9), lit(0, width: 9)))
    __muladd9c_a_t_4_18 = (mux(zQuadPiece_0_A7_sqrt, lit(47, width: 10), lit(0, width: 10)) | mux(zQuadPiece_1_A7_sqrt, lit(0x1df, width: 10), lit(0, width: 10)))
    __muladd9c_a_t_4_19 = ((__muladd9c_a_t_4_18 | mux(zQuadPiece_2_A7_sqrt, lit(0x14d, width: 10), lit(0, width: 10))) | mux(zQuadPiece_3_A7_sqrt, lit(0x27e, width: 10), lit(0, width: 10)))
    __muladd9c_a_t_4_20 = (mux(((cyc_A6_sqrt & (~sExp_PA[0])) & (~fractB_PA[51])), lit(26, width: 13), lit(0, width: 13)) | mux(((cyc_A6_sqrt & (~sExp_PA[0])) & fractB_PA[51]), lit(0xbca, width: 13), lit(0, width: 13)))
    __muladd9c_a_t_4_21 = (__muladd9c_a_t_4_20 | mux(((cyc_A6_sqrt & sExp_PA[0]) & (~fractB_PA[51])), lit(0x12d3, width: 13), lit(0, width: 13)))
    __muladd9c_a_t_4_22 = (__muladd9c_a_t_4_21 | mux(((cyc_A6_sqrt & sExp_PA[0]) & fractB_PA[51]), lit(0x1b17, width: 13), lit(0, width: 13)))
    _mulAdd9C_A_T_4 <= (cat(__muladd9c_a_t_4_19, entering_PA_normalCase_sqrt.replicate(10)) | cat(cyc_A6_sqrt, __muladd9c_a_t_4_22, cyc_A6_sqrt.replicate(6)))
    __gen_0_23 = ((_mulAdd9C_A_T_4[19..8] | mux(zLinPiece_0_A4_div, lit(28, width: 12), lit(0, width: 12))) | mux(zLinPiece_1_A4_div, lit(0x3a2, width: 12), lit(0, width: 12)))
    __gen_0_24 = ((__gen_0_23 | mux(zLinPiece_2_A4_div, lit(0x675, width: 12), lit(0, width: 12))) | mux(zLinPiece_3_A4_div, lit(0x8c6, width: 12), lit(0, width: 12)))
    __gen_0_25 = ((__gen_0_24 | mux(zLinPiece_4_A4_div, lit(0xab4, width: 12), lit(0, width: 12))) | mux(zLinPiece_5_A4_div, lit(0xc56, width: 12), lit(0, width: 12)))
    __gen_0_26 = ((__gen_0_25 | mux(zLinPiece_6_A4_div, lit(0xdbd, width: 12), lit(0, width: 12))) | mux(zLinPiece_7_A4_div, lit(0xef4, width: 12), lit(0, width: 12)))
    __gen_0_27 = mux(cyc_A5_sqrt, (cat(lit(0, width: 1), fractR0_A, lit(0, width: 10)) + lit(0x40000, width: 20)).resize(20), lit(0, width: 20))
    _GEN_0 <= (cat(__gen_0_26, (_mulAdd9C_A_T_4[7..0] | entering_PA_normalCase_div.replicate(8))) | __gen_0_27)
    __muladd9c_a_t_30_28 = cat(
      entering_PA_normalCase_div, _GEN_0[19..11],
      (_GEN_0[10..0] | cat((cyc_A4_sqrt & (~hiSqrR0_A_sqrt[9])), lit(0, width: 10)))
    )
    __muladd9c_a_t_30_29 = mux(((cyc_A4_sqrt & hiSqrR0_A_sqrt[9]) | cyc_A3_div), (fractB_PA[46..26] + lit(0x400, width: 21)).resize(21), lit(0, width: 21))
    __muladd9c_a_t_30_30 = ((__muladd9c_a_t_30_28 | __muladd9c_a_t_30_29) | mux(((cyc_A3 & sqrtOp_PA) | cyc_A2), partNegSigma0_A, lit(0, width: 21)))
    _mulAdd9C_A_T_30 <= (cat(lit(0, width: 4), __muladd9c_a_t_30_30) | mux(cyc_A1_sqrt, cat(fractR0_A, lit(0, width: 16)), lit(0, width: 25)))
    _GEN_1 <= (_mulAdd9C_A_T_30[23..0] | mux(cyc_A1_div, cat(fractR0_A, lit(0, width: 15)), lit(0, width: 24)))
    _lomuladd9out_a_31 = cat(
      _zK2_A7_sqrt_T_4[8],
      (_zK2_A7_sqrt_T_4[7..0] | mux(zQuadPiece_3_A7_sqrt, lit(137, width: 8), lit(0, width: 8)))
    )
    _lomuladd9out_a_32 = cat(
      lit(0, width: 9),
      ((zFractB_A4_div[13..5] | _lomuladd9out_a_31) | mux(cyc_S, lit(0, width: 9), nextMulAdd9A_A))
    )
    _lomuladd9out_a_33 = ((_zK1_A4_div_T_4[7..0] | mux(zLinPiece_3_A4_div, lit(248, width: 8), lit(0, width: 8))) | mux(zLinPiece_4_A4_div, lit(210, width: 8), lit(0, width: 8)))
    _lomuladd9out_a_34 = ((_lomuladd9out_a_33 | mux(zLinPiece_5_A4_div, lit(180, width: 8), lit(0, width: 8))) | mux(zLinPiece_6_A4_div, lit(156, width: 8), lit(0, width: 8)))
    _lomuladd9out_a_35 = cat(
      _zK1_A4_div_T_4[8],
      (_lomuladd9out_a_34 | mux(zLinPiece_7_A4_div, lit(137, width: 8), lit(0, width: 8)))
    )
    _lomuladd9out_a_36 = cat(
      lit(0, width: 9),
      ((_lomuladd9out_a_35 | zFractB_A7_sqrt) | mux(cyc_S, lit(0, width: 9), nextMulAdd9B_A))
    )
    loMulAdd9Out_A <= (cat(lit(0, width: 1), (_lomuladd9out_a_32 * _lomuladd9out_a_36).resize(18)) + cat(lit(0, width: 1), _GEN_1[17..0])).resize(19)
    _mulAdd9Out_A_T_5 <= mux(loMulAdd9Out_A[18], (cat(_mulAdd9C_A_T_30[24], _GEN_1[23..18]) + lit(1, width: 7)).resize(7), cat(_mulAdd9C_A_T_30[24], _GEN_1[23..18]))
    _r1_a1_37 = mux(sqrtOp_PA, cat(lit(0, width: 1), _mulAdd9Out_A_T_5, loMulAdd9Out_A[17..10]), cat(_mulAdd9Out_A_T_5, loMulAdd9Out_A[17..9]))
    r1_A1 <= (_r1_a1_37 | lit(0x8000, width: 16))
    self.ER1_A1_sqrt <= mux(sExp_PA[0], cat(r1_A1, lit(0, width: 1)), cat(lit(0, width: 1), r1_A1))
    _io_latchMulAddB_0_T <= (cyc_A1 | cyc_B7_sqrt)
    io_latchMulAddA_0_0 <= ((((((_io_latchMulAddB_0_T | cyc_B6_div) | cyc_B4) | cyc_B3) | cyc_C6_sqrt) | cyc_C4) | cyc_C1)
    __io_muladda_0_t_6_38 = (mux(cyc_A1_sqrt, cat(self.ER1_A1_sqrt, lit(0, width: 36)), lit(0, width: 53)) | mux((cyc_B7_sqrt | cyc_A1_div), cat(lit(1, width: 1), fractB_PA), lit(0, width: 53)))
    _io_mulAddA_0_T_6 <= (__io_muladda_0_t_6_38 | mux(cyc_B6_div, cat(lit(1, width: 1), fractA_PA), lit(0, width: 53)))
    _io_mulAddB_0_T_1 <= mux(cyc_A1, cat(r1_A1, lit(0, width: 36)), lit(0, width: 52))
    __io_muladdb_0_t_7_39 = (_io_mulAddB_0_T_1[50..0] | mux(cyc_B7_sqrt, cat(self.ESqrR1_B_sqrt, lit(0, width: 19)), lit(0, width: 51)))
    _io_mulAddB_0_T_7 <= (cat(lit(0, width: 1), _io_mulAddB_0_T_1[51], __io_muladdb_0_t_7_39) | mux(cyc_B6_sqrt, cat(self.ER1_B_sqrt, lit(0, width: 36)), lit(0, width: 53)))
    _GEN_2 <= (_io_mulAddB_0_T_7[45..0] | zSigma1_B4)
    _io_mulAddC_2_T_1 <= mux(cyc_B1, cat(sigX1_B, lit(0, width: 47)), lit(0, width: 105))
    __io_muladdc_2_t_8_40 = (_io_mulAddC_2_T_1[103..0] | mux(cyc_C6_sqrt, cat(sigX1_B, lit(0, width: 46)), lit(0, width: 104)))
    _io_mulAddC_2_T_8 <= (cat(_io_mulAddC_2_T_1[104], __io_muladdc_2_t_8_40) | mux((cyc_C4_sqrt | cyc_C2), cat(sigXN_C, lit(0, width: 47)), lit(0, width: 105)))
    zSigma1_B4 <= mux(cyc_B4, (~io_mulAddResult_3[90..45]), lit(0, width: 46))
    _zComplSigT_C1_T_5 <= mux(((cyc_C1_div & io_mulAddResult_3[104]) | cyc_C1_sqrt), (~io_mulAddResult_3[104..51]), lit(0, width: 54))
    _zComplSigT_C1_T_5_53 <= _zComplSigT_C1_T_5[53]
    _GEN <= (_zComplSigT_C1_T_5[52..0] | mux((cyc_C1_div & (~io_mulAddResult_3[104])), (~io_mulAddResult_3[102..50]), lit(0, width: 53)))
    zComplSigT_C1_sqrt <= mux(cyc_C1_sqrt, (~io_mulAddResult_3[104..51]), lit(0, width: 54))
    _GEN_3 <= cat(lit(0, width: 1), sigT_E)
    sExpQuot_S_div <= (cat(lit(0, width: 2), io_a[63..52]) + cat(io_b[63].replicate(3), (~io_b[62..52]))).resize(14)
    notSigNaNIn_invalidExc_S_div <= ((rawA_S_isZero & (~reduce_or(io_b[63..61]))) | (rawA_S_isInf & rawB_S_isInf))
    notSigNaNIn_invalidExc_S_sqrt <= (((~rawB_S_isNaN) & reduce_or(io_b[63..61])) & io_b[64])
    _majorexc_s_41 = ((((rawA_S_isNaN & (~io_a[51])) | (rawB_S_isNaN & (~io_b[51]))) | notSigNaNIn_invalidExc_S_div) | (((~rawA_S_isNaN) & (~rawA_S_isInf)) & (~reduce_or(io_b[63..61]))))
    majorExc_S <= mux(io_sqrtOp, ((rawB_S_isNaN & (~io_b[51])) | notSigNaNIn_invalidExc_S_sqrt), _majorexc_s_41)
    isNaN_S <= mux(io_sqrtOp, (rawB_S_isNaN | notSigNaNIn_invalidExc_S_sqrt), ((rawA_S_isNaN | rawB_S_isNaN) | notSigNaNIn_invalidExc_S_div))
    isInf_S <= mux(io_sqrtOp, rawB_S_isInf, (rawA_S_isInf | (~reduce_or(io_b[63..61]))))
    isZero_S <= mux(io_sqrtOp, (~reduce_or(io_b[63..61])), (rawA_S_isZero | rawB_S_isInf))
    sign_S <= (((~io_sqrtOp) & io_a[64]) ^ io_b[64])
    normalCase_S <= mux(io_sqrtOp, normalCase_S_sqrt, normalCase_S_div)
    entering_PA_normalCase <= (entering_PA_normalCase_div | entering_PA_normalCase_sqrt)
    entering_PA <= (entering_PA_normalCase | (cyc_S & (valid_PA | (~ready_PB))))
    entering_PB <= ((((cyc_S & (~normalCase_S)) & (~valid_PA)) & (leaving_PB | ((~valid_PB) & (~ready_PC)))) | leaving_PA)
    entering_PC <= (((((cyc_S & (~normalCase_S)) & (~valid_PA)) & (~valid_PB)) & ready_PC) | leaving_PB)
    zFractR0_A6_sqrt <= mux((cyc_A6_sqrt & _mulAdd9Out_A_T_5[1]), (~cat(_mulAdd9Out_A_T_5[0], loMulAdd9Out_A[17..10])), lit(0, width: 9))
    sqrR0_A5_sqrt <= mux(sExp_PA[0], cat(_mulAdd9Out_A_T_5[0], loMulAdd9Out_A[17..0]), cat(_mulAdd9Out_A_T_5[1..0], loMulAdd9Out_A[17..1]))
    _GEN_4 <= cat(_mulAdd9Out_A_T_5[1..0], loMulAdd9Out_A[17..11])
    zFractR0_A4_div <= mux((entering_PA_normalCase_div & _mulAdd9Out_A_T_5[2]), (~_GEN_4), lit(0, width: 9))
    _GEN_5 <= (((entering_PA_normalCase_sqrt | cyc_A6_sqrt) | cyc_A5_sqrt) | cyc_A4)
    io_inReady_div <= io_inReady_div_0
    io_inReady_sqrt <= io_inReady_sqrt_0
    _io_usingmuladd_42 = (((((cyc_A4 | cyc_A3_div) | cyc_A1_div) | (cycleNum_B == lit(10, width: 4))) | cyc_B9_sqrt) | cyc_B7_sqrt)
    _io_usingmuladd_43 = ((((((_io_usingmuladd_42 | cyc_B6) | cyc_B5_sqrt) | cyc_B3_sqrt) | cyc_B2_div) | cyc_B1_sqrt) | cyc_C4)
    _io_usingmuladd_44 = ((((((cyc_A3 | (cyc_A2 & (~sqrtOp_PA))) | cyc_B9_sqrt) | cyc_B8_sqrt) | cyc_B6) | cyc_B5) | cyc_B4_sqrt)
    _io_usingmuladd_45 = (((((((cyc_A2 | cyc_A1_div) | cyc_B8_sqrt) | cyc_B7_sqrt) | cyc_B5) | cyc_B4) | cyc_B3_sqrt) | cyc_B1_sqrt)
    io_usingMulAdd <= cat(
      _io_usingmuladd_43,
      ((((_io_usingmuladd_44 | cyc_B2_sqrt) | (cyc_B1 & (~sqrtOp_PB))) | cyc_C6_sqrt) | cyc_C3),
      ((_io_usingmuladd_45 | cyc_C5) | cyc_C2), ((io_latchMulAddA_0_0 | cyc_B6) | cyc_B2_sqrt)
    )
    io_latchMulAddA_0 <= io_latchMulAddA_0_0
    _io_muladda_0_46 = (cat(_io_mulAddA_0_T_6[45..34], (_io_mulAddA_0_T_6[33..0] | zSigma1_B4[45..12])) | mux((cyc_B3 | cyc_C6_sqrt), io_mulAddResult_3[104..59], lit(0, width: 46)))
    _io_muladda_0_47 = (_io_muladda_0_46 | mux((cyc_C4 & (~sqrtOp_PB)), cat(sigXN_C[57..25], lit(0, width: 13)), lit(0, width: 46)))
    _io_muladda_0_48 = cat(
      _io_mulAddA_0_T_6[52..46],
      (_io_muladda_0_47 | mux(cyc_C4_sqrt, cat(u_C_sqrt, lit(0, width: 15)), lit(0, width: 46)))
    )
    _io_muladda_0_49 = cat(
      lit(0, width: 1),
      (_io_muladda_0_48 | mux(cyc_C1_div, cat(lit(1, width: 1), fractB_PC), lit(0, width: 53)))
    )
    io_mulAddA_0 <= (_io_muladda_0_49 | zComplSigT_C1_sqrt)
    io_latchMulAddB_0 <= (((((_io_latchMulAddB_0_T | cyc_B6_sqrt) | cyc_B4) | cyc_C6_sqrt) | cyc_C4) | cyc_C1)
    _io_muladdb_0_50 = (cat(_GEN_2[32..30], (_GEN_2[29..0] | mux(cyc_C6_sqrt, sqrSigma1_C[30..1], lit(0, width: 30)))) | mux(cyc_C4, sqrSigma1_C, lit(0, width: 33)))
    io_mulAddB_0 <= cat(
      _zComplSigT_C1_T_5_53, (_io_mulAddB_0_T_7[52..46] | _GEN[52..46]),
      (_GEN_2[45..33] | _GEN[45..33]), (_io_muladdb_0_50 | _GEN[32..0])
    )
    _io_muladdc_2_51 = mux(((cyc_E3 & (~sqrtOp_PC)) & (~self.E_E_div)), cat(bit0FractA_PC, lit(0, width: 53)), lit(0, width: 54))
    _io_muladdc_2_52 = mux(sExp_PC[0], cat(fractB_PC[0], lit(0, width: 1)), cat((fractB_PC[1] ^ fractB_PC[0]), fractB_PC[0]))
    _io_muladdc_2_53 = mux((cyc_E3 & sqrtOp_PC), cat((_io_muladdc_2_52 ^ cat((~sigT_E[0]), lit(0, width: 1))), lit(0, width: 54)), lit(0, width: 56))
    _io_muladdc_2_54 = (cat(_io_mulAddC_2_T_8[55..54], (_io_mulAddC_2_T_8[53..0] | _io_muladdc_2_51)) | _io_muladdc_2_53)
    io_mulAddC_2 <= cat(_io_mulAddC_2_T_8[104..56], _io_muladdc_2_54)
    io_rawOutValid_div <= (leaving_PC & (~sqrtOp_PC))
    io_rawOutValid_sqrt <= (leaving_PC & sqrtOp_PC)
    io_roundingModeOut <= roundingMode_PC
    io_invalidExc <= (majorExc_PC & isNaN_PC)
    io_infiniteExc <= (majorExc_PC & (~isNaN_PC))
    io_rawOut_isNaN <= isNaN_PC
    io_rawOut_isInf <= isInf_PC
    io_rawOut_isZero <= isZero_PC
    io_rawOut_sign <= sign_PC
    _io_rawout_sexp_55 = (mux(((~sqrtOp_PC) & self.E_E_div), sExp_PC, lit(0, width: 13)) | mux((sqrtOp_PC | self.E_E_div), lit(0, width: 13), (sExp_PC + lit(1, width: 13)).resize(13)))
    _io_rawout_sexp_56 = mux(sqrtOp_PC, (cat(sExp_PC[12], sExp_PC[12..1]) + lit(0x400, width: 13)).resize(13), lit(0, width: 13))
    io_rawOut_sExp <= (_io_rawout_sexp_55 | _io_rawout_sexp_56)
    _io_rawout_sig_57 = mux(mux(sqrtOp_PC, ((~isNegRemT_E) & (~isZeroRemT_E)), isNegRemT_E), _GEN_3, (_GEN_3 + lit(1, width: 55)).resize(55))
    io_rawOut_sig <= cat(_io_rawout_sig_57, (~isZeroRemT_E))
  end
end
