# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RVCExpander.sv:2 (fixed configuration)
class RvcExpander < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RVCExpander"
  end

  input :io_in, width: 32
  output :io_out_bits, width: 32
  output :io_rvc

  wire :_io_out_s_funct_T_2, width: 3
  wire :_io_out_s_funct_T_4, width: 3
  wire :_GEN, width: 24
  wire :_GEN_0, width: 4
  wire :io_out_s_load_opc, width: 7
  wire :_io_out_T_2, width: 5
  wire :_io_out_T_42_bits, width: 32

  behavior do
    _io_out_s_funct_T_2 <= cat(io_in[12], io_in[6..5])
    _io_out_s_funct_T_4 <= cat((_io_out_s_funct_T_2 == lit(1, width: 3)), lit(0, width: 2))
    _GEN <= cat(
      lit(3, width: 3), lit(2, width: 3), lit(0, width: 3), lit(0, width: 3), lit(7, width: 3),
      lit(6, width: 3), _io_out_s_funct_T_4, _io_out_s_funct_T_4
    )
    _GEN_0 <= io_in[12].replicate(4)
    io_out_s_load_opc <= mux(reduce_or(io_in[11..7]), lit(3, width: 7), lit(31, width: 7))
    _io_out_T_2 <= cat(io_in[1..0], io_in[15..13])
    __io_out_t_42_bits_1 = mux(reduce_or(io_in[11..7]), cat(io_in[6..2], io_in[11..7], lit(231, width: 15)), cat(io_in[6..3], lit(1, width: 1), io_in[11..7], lit(115, width: 15)))
    __io_out_t_42_bits_2 = mux(reduce_or(io_in[6..2]), cat(io_in[6..2], io_in[11..7], lit(0, width: 3), io_in[11..7], lit(51, width: 7)), __io_out_t_42_bits_1)
    __io_out_t_42_bits_3 = mux(reduce_or(io_in[6..2]), cat(lit(0, width: 8), io_in[11..7], lit(51, width: 7)), cat(io_in[11..7], mux(reduce_or(io_in[11..7]), lit(103, width: 15), lit(31, width: 15))))
    __io_out_t_42_bits_4 = cat(
      lit(0, width: 7), mux(io_in[12], __io_out_t_42_bits_2, cat(io_in[6..2], __io_out_t_42_bits_3))
    )
    __io_out_t_42_bits_5 = cat(
      lit(0, width: 3), io_in[4..2], io_in[12], io_in[6..5], lit(19, width: 11), io_in[11..7],
      io_out_s_load_opc
    )
    __io_out_t_42_bits_6 = cat(
      lit(0, width: 4), io_in[3..2], io_in[12], io_in[6..4], lit(18, width: 10), io_in[11..7],
      io_out_s_load_opc
    )
    __io_out_t_42_bits_7 = cat(
      lit(0, width: 3), io_in[4..2], io_in[12], io_in[6..5], lit(19, width: 11), io_in[11..7],
      lit(7, width: 7)
    )
    __io_out_t_42_bits_8 = cat(
      lit(0, width: 6), io_in[12], io_in[6..2], io_in[11..7], lit(1, width: 3), io_in[11..7],
      lit(19, width: 7)
    )
    __io_out_t_42_bits_9 = cat(
      _GEN_0, io_in[6..5], io_in[2], lit(1, width: 7), io_in[9..7], lit(1, width: 3), io_in[11..10],
      io_in[4..3], io_in[12], lit(99, width: 7)
    )
    __io_out_t_42_bits_10 = cat(
      _GEN_0, io_in[6..5], io_in[2], lit(1, width: 7), io_in[9..7], lit(0, width: 3), io_in[11..10],
      io_in[4..3], io_in[12], lit(99, width: 7)
    )
    __io_out_t_42_bits_11 = cat(
      io_in[12], io_in[8], io_in[10..9], io_in[6], io_in[7], io_in[2], io_in[11], io_in[5..3],
      io_in[12].replicate(9), lit(111, width: 12)
    )
    __io_out_t_42_bits_12 = cat(
      lit(0, width: 1), (io_in[6..5] == lit(0, width: 2)), lit(1, width: 7), io_in[4..2],
      lit(1, width: 2), io_in[9..7],
      (_GEN >> (_io_out_s_funct_T_2.resize(6) * lit(3, width: 6)).resize(6))[2..0], lit(1, width: 2),
      io_in[9..7], lit(3, width: 3), io_in[12], lit(3, width: 3)
    )
    __io_out_t_42_bits_13 = cat(
      lit(0, width: 1), (io_in[11..10] == lit(1, width: 2)), lit(0, width: 4), io_in[12], io_in[6..2],
      lit(1, width: 2), io_in[9..7], lit(21, width: 5)
    )
    __io_out_t_42_bits_14 = mux((io_in[11..10] == lit(2, width: 2)), cat(io_in[12].replicate(7), io_in[6..2], lit(1, width: 2), io_in[9..7], lit(29, width: 5)), __io_out_t_42_bits_13)
    __io_out_t_42_bits_15 = mux(reduce_and(io_in[11..10]), __io_out_t_42_bits_12, cat(__io_out_t_42_bits_14, io_in[9..7], lit(19, width: 7)))
    __io_out_t_42_bits_16 = cat(
      io_in[4..3], io_in[5], io_in[2], io_in[6], lit(0, width: 4), io_in[11..7], lit(0, width: 3),
      io_in[11..7],
      mux(reduce_or(cat(io_in[12].replicate(7), io_in[6..2])), lit(19, width: 7), lit(31, width: 7))
    )
    __io_out_t_42_bits_17 = cat(
      io_in[12].replicate(12), io_in[6..2], io_in[11..7], lit(3, width: 3),
      (cat(io_in[12].replicate(7), io_in[6..2]) == lit(0, width: 12)), lit(7, width: 3)
    )
    __io_out_t_42_bits_18 = mux(((io_in[11..7] == lit(0, width: 5)) | (io_in[11..7] == lit(2, width: 5))), __io_out_t_42_bits_16, __io_out_t_42_bits_17)
    __io_out_t_42_bits_19 = cat(
      io_in[12].replicate(7), io_in[6..2], io_in[11..7], lit(0, width: 3), io_in[11..7],
      lit(3, width: 4), (io_in[11..7] == lit(0, width: 5)), lit(3, width: 2)
    )
    __io_out_t_42_bits_20 = cat(
      io_in[12].replicate(7), io_in[6..2], io_in[11..7], lit(0, width: 3), io_in[11..7],
      lit(19, width: 7)
    )
    __io_out_t_42_bits_21 = cat(
      lit(0, width: 4), io_in[6..5], io_in[12], lit(1, width: 2), io_in[4..2], lit(1, width: 2),
      io_in[9..7], lit(3, width: 3), io_in[11..10], lit(35, width: 10)
    )
    __io_out_t_42_bits_22 = cat(
      lit(0, width: 5), io_in[5], io_in[12], lit(1, width: 2), io_in[4..2], lit(1, width: 2),
      io_in[9..7], lit(2, width: 3), io_in[11..10], io_in[6], lit(35, width: 9)
    )
    __io_out_t_42_bits_23 = cat(
      lit(0, width: 4), io_in[6..5], io_in[12], lit(1, width: 2), io_in[4..2], lit(1, width: 2),
      io_in[9..7], lit(3, width: 3), io_in[11..10], lit(39, width: 10)
    )
    __io_out_t_42_bits_24 = cat(
      lit(0, width: 5), io_in[5], io_in[12], lit(1, width: 2), io_in[4..2], lit(1, width: 2),
      io_in[9..7], lit(2, width: 3), io_in[11..10], io_in[6], lit(63, width: 9)
    )
    __io_out_t_42_bits_25 = cat(
      lit(0, width: 4), io_in[6..5], io_in[12..10], lit(1, width: 5), io_in[9..7], lit(13, width: 5),
      io_in[4..2], lit(3, width: 7)
    )
    __io_out_t_42_bits_26 = cat(
      lit(0, width: 5), io_in[5], io_in[12..10], io_in[6], lit(1, width: 4), io_in[9..7],
      lit(9, width: 5), io_in[4..2], lit(3, width: 7)
    )
    __io_out_t_42_bits_27 = cat(
      lit(0, width: 4), io_in[6..5], io_in[12..10], lit(1, width: 5), io_in[9..7], lit(13, width: 5),
      io_in[4..2], lit(7, width: 7)
    )
    __io_out_t_42_bits_28 = cat(
      lit(0, width: 2), io_in[10..7], io_in[12..11], io_in[5], io_in[6], lit(65, width: 12),
      io_in[4..2], mux(reduce_or(io_in[12..5]), lit(19, width: 7), lit(31, width: 7))
    )
    _io_out_T_42_bits <= case_expr(_io_out_T_2, {
      20 => __io_out_t_42_bits_4,
      19 => __io_out_t_42_bits_5,
      18 => __io_out_t_42_bits_6,
      17 => __io_out_t_42_bits_7,
      16 => __io_out_t_42_bits_8,
      15 => __io_out_t_42_bits_9,
      14 => __io_out_t_42_bits_10,
      13 => __io_out_t_42_bits_11,
      12 => __io_out_t_42_bits_15,
      11 => cat(io_in[12].replicate(3), __io_out_t_42_bits_18),
      10 => cat(io_in[12].replicate(7), io_in[6..2], lit(0, width: 8), io_in[11..7], lit(19, width: 7)),
      9 => __io_out_t_42_bits_19,
      8 => __io_out_t_42_bits_20,
      7 => __io_out_t_42_bits_21,
      6 => __io_out_t_42_bits_22,
      5 => __io_out_t_42_bits_23,
      4 => __io_out_t_42_bits_24,
      3 => __io_out_t_42_bits_25,
      2 => __io_out_t_42_bits_26,
      1 => __io_out_t_42_bits_27
    }, default: __io_out_t_42_bits_28, width: 32)
    _io_out_bits_29 = ((reduce_and(_io_out_T_2) | (_io_out_T_2 == lit(30, width: 5))) | (_io_out_T_2 == lit(29, width: 5)))
    _io_out_bits_30 = (((_io_out_bits_29 | (_io_out_T_2 == lit(28, width: 5))) | (_io_out_T_2 == lit(27, width: 5))) | (_io_out_T_2 == lit(26, width: 5)))
    _io_out_bits_31 = cat(
      lit(0, width: 3), io_in[9..7], io_in[12], io_in[6..2], lit(19, width: 8), io_in[11..10],
      lit(35, width: 10)
    )
    _io_out_bits_32 = cat(
      lit(0, width: 4), io_in[8..7], io_in[12], io_in[6..2], lit(18, width: 8), io_in[11..9],
      lit(35, width: 9)
    )
    _io_out_bits_33 = cat(
      lit(0, width: 3), io_in[9..7], io_in[12], io_in[6..2], lit(19, width: 8), io_in[11..10],
      lit(39, width: 10)
    )
    _io_out_bits_34 = case_expr(_io_out_T_2, {
      23 => _io_out_bits_31,
      22 => _io_out_bits_32,
      21 => _io_out_bits_33
    }, default: _io_out_T_42_bits, width: 32)
    io_out_bits <= mux(((_io_out_bits_30 | (_io_out_T_2 == lit(25, width: 5))) | (_io_out_T_2 == lit(24, width: 5))), io_in, _io_out_bits_34)
    io_rvc <= (io_in[1..0] != lit(3, width: 2))
  end
end
