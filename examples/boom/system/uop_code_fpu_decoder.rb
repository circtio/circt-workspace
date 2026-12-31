# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/UOPCodeFPUDecoder.sv:2 (fixed configuration)
class UopCodeFpuDecoder < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "UOPCodeFPUDecoder"
  end

  input :io_uopc, width: 7
  output :io_sigs_ren2
  output :io_sigs_ren3
  output :io_sigs_swap23
  output :io_sigs_typeTagIn, width: 2
  output :io_sigs_typeTagOut, width: 2
  output :io_sigs_fromint
  output :io_sigs_toint
  output :io_sigs_fastpipe
  output :io_sigs_fma
  output :io_sigs_wflags

  wire :decoder_decoded_invInputs, width: 6
  wire :_decoder_decoded_andMatrixOutputs_T_3, width: 5
  wire :_decoder_decoded_andMatrixOutputs_T_14, width: 4
  wire :_decoder_decoded_andMatrixOutputs_T_22, width: 5
  wire :_decoder_decoded_andMatrixOutputs_T_25, width: 4
  wire :_decoder_decoded_andMatrixOutputs_T_27, width: 6
  wire :_decoder_decoded_andMatrixOutputs_T_28, width: 7
  wire :_decoder_decoded_andMatrixOutputs_T_31, width: 6
  wire :_decoder_decoded_andMatrixOutputs_T_32, width: 5
  wire :_decoder_decoded_andMatrixOutputs_T_33, width: 6
  wire :_decoder_decoded_andMatrixOutputs_T_34, width: 6

  behavior do
    decoder_decoded_invInputs <= (~io_uopc[5..0])
    _decoder_decoded_andMatrixOutputs_T_3 <= cat(
      io_uopc[0], io_uopc[2], decoder_decoded_invInputs[4], decoder_decoded_invInputs[5], io_uopc[6]
    )
    _decoder_decoded_andMatrixOutputs_T_14 <= cat(decoder_decoded_invInputs[1], io_uopc[4], decoder_decoded_invInputs[5], io_uopc[6])
    _decoder_decoded_andMatrixOutputs_T_22 <= cat(io_uopc[0], io_uopc[2], io_uopc[4], decoder_decoded_invInputs[5], io_uopc[6])
    _decoder_decoded_andMatrixOutputs_T_25 <= cat(io_uopc[3], io_uopc[4], decoder_decoded_invInputs[5], io_uopc[6])
    _decoder_decoded_andMatrixOutputs_T_27 <= cat(
      io_uopc[1], decoder_decoded_invInputs[2], io_uopc[3], io_uopc[4], decoder_decoded_invInputs[5],
      io_uopc[6]
    )
    _decoder_decoded_andMatrixOutputs_T_28 <= cat(
      decoder_decoded_invInputs[0], decoder_decoded_invInputs[1], io_uopc[2], io_uopc[3], io_uopc[4],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    _decoder_decoded_andMatrixOutputs_T_31 <= cat(
      decoder_decoded_invInputs[0], decoder_decoded_invInputs[1], decoder_decoded_invInputs[3],
      decoder_decoded_invInputs[4], io_uopc[5], io_uopc[6]
    )
    _decoder_decoded_andMatrixOutputs_T_32 <= cat(
      decoder_decoded_invInputs[2], decoder_decoded_invInputs[3], decoder_decoded_invInputs[4],
      io_uopc[5], io_uopc[6]
    )
    _decoder_decoded_andMatrixOutputs_T_33 <= cat(
      io_uopc[0], decoder_decoded_invInputs[2], decoder_decoded_invInputs[3],
      decoder_decoded_invInputs[4], io_uopc[5], io_uopc[6]
    )
    _decoder_decoded_andMatrixOutputs_T_34 <= cat(
      io_uopc[1], decoder_decoded_invInputs[2], decoder_decoded_invInputs[3],
      decoder_decoded_invInputs[4], io_uopc[5], io_uopc[6]
    )
    _io_sigs_ren2_1 = cat(
      decoder_decoded_invInputs[1], decoder_decoded_invInputs[2], io_uopc[3],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_ren2_2 = cat(
      reduce_and(_io_sigs_ren2_1), reduce_and(_decoder_decoded_andMatrixOutputs_T_14),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_22),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_25),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_31),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_32)
    )
    io_sigs_ren2 <= reduce_or(_io_sigs_ren2_2)
    _io_sigs_ren3_3 = reduce_and(cat(io_uopc[0], io_uopc[2], io_uopc[3], io_uopc[4], decoder_decoded_invInputs[5], io_uopc[6]))
    _io_sigs_ren3_4 = reduce_and(cat(io_uopc[1], io_uopc[2], io_uopc[3], io_uopc[4], decoder_decoded_invInputs[5], io_uopc[6]))
    _io_sigs_ren3_5 = cat(
      _io_sigs_ren3_3, _io_sigs_ren3_4, reduce_and(_decoder_decoded_andMatrixOutputs_T_31),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_32)
    )
    io_sigs_ren3 <= reduce_or(_io_sigs_ren3_5)
    _io_sigs_swap23_6 = cat(
      io_uopc[0], io_uopc[1], io_uopc[2], decoder_decoded_invInputs[3], io_uopc[4],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_swap23_7 = cat(
      decoder_decoded_invInputs[0], decoder_decoded_invInputs[2], io_uopc[3], io_uopc[4],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_swap23_8 = cat(
      reduce_and(_io_sigs_swap23_6), reduce_and(_io_sigs_swap23_7),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_27)
    )
    io_sigs_swap23 <= reduce_or(_io_sigs_swap23_8)
    _io_sigs_typetagin_9 = cat(
      io_uopc[1], io_uopc[2], decoder_decoded_invInputs[3], decoder_decoded_invInputs[4],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_typetagin_10 = cat(
      io_uopc[0], decoder_decoded_invInputs[1], io_uopc[3], decoder_decoded_invInputs[4],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_typetagin_11 = cat(
      decoder_decoded_invInputs[0], io_uopc[1], decoder_decoded_invInputs[2], io_uopc[3],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_typetagin_12 = cat(
      io_uopc[0], decoder_decoded_invInputs[1], decoder_decoded_invInputs[3], io_uopc[4],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_typetagin_13 = cat(
      io_uopc[0], io_uopc[1], decoder_decoded_invInputs[2], io_uopc[4], decoder_decoded_invInputs[5],
      io_uopc[6]
    )
    _io_sigs_typetagin_14 = cat(
      decoder_decoded_invInputs[0], decoder_decoded_invInputs[1], io_uopc[2],
      decoder_decoded_invInputs[3], decoder_decoded_invInputs[4], io_uopc[5], io_uopc[6]
    )
    _io_sigs_typetagin_15 = cat(
      reduce_and(_decoder_decoded_andMatrixOutputs_T_3), reduce_and(_io_sigs_typetagin_9),
      reduce_and(_io_sigs_typetagin_10), reduce_and(_io_sigs_typetagin_11),
      reduce_and(_io_sigs_typetagin_12), reduce_and(_io_sigs_typetagin_13),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_28),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_33),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_34), reduce_and(_io_sigs_typetagin_14)
    )
    io_sigs_typeTagIn <= cat(lit(0, width: 1), reduce_or(_io_sigs_typetagin_15))
    _io_sigs_typetagout_16 = cat(
      decoder_decoded_invInputs[0], decoder_decoded_invInputs[1], io_uopc[2],
      decoder_decoded_invInputs[3], decoder_decoded_invInputs[4], io_uopc[6]
    )
    _io_sigs_typetagout_17 = cat(
      io_uopc[0], decoder_decoded_invInputs[1], io_uopc[2], decoder_decoded_invInputs[3],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_typetagout_18 = cat(
      io_uopc[0], io_uopc[3], decoder_decoded_invInputs[4], decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_typetagout_19 = cat(
      io_uopc[0], decoder_decoded_invInputs[2], decoder_decoded_invInputs[3], io_uopc[4],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_typetagout_20 = cat(
      reduce_and(_io_sigs_typetagout_16), reduce_and(_io_sigs_typetagout_17),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_3), reduce_and(_io_sigs_typetagout_18),
      reduce_and(_io_sigs_typetagout_19), reduce_and(_decoder_decoded_andMatrixOutputs_T_27),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_28),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_33),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_34)
    )
    io_sigs_typeTagOut <= cat(lit(0, width: 1), reduce_or(_io_sigs_typetagout_20))
    _io_sigs_fromint_21 = cat(
      decoder_decoded_invInputs[1], io_uopc[2], decoder_decoded_invInputs[4],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    io_sigs_fromint <= reduce_and(_io_sigs_fromint_21)
    _io_sigs_toint_22 = cat(
      io_uopc[1], io_uopc[2], decoder_decoded_invInputs[4], decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_toint_23 = cat(
      decoder_decoded_invInputs[2], decoder_decoded_invInputs[3], io_uopc[4],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    io_sigs_toint <= reduce_or(cat(reduce_and(_io_sigs_toint_22), reduce_and(_io_sigs_toint_23)))
    _io_sigs_fastpipe_24 = cat(
      decoder_decoded_invInputs[2], io_uopc[3], decoder_decoded_invInputs[4],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_sigs_fastpipe_25 = cat(
      decoder_decoded_invInputs[1], io_uopc[2], decoder_decoded_invInputs[3], io_uopc[4],
      decoder_decoded_invInputs[5], io_uopc[6]
    )
    io_sigs_fastpipe <= reduce_or(cat(reduce_and(_io_sigs_fastpipe_24), reduce_and(_io_sigs_fastpipe_25)))
    _io_sigs_fma_26 = reduce_and(cat(io_uopc[0], io_uopc[1], io_uopc[2], io_uopc[4], decoder_decoded_invInputs[5], io_uopc[6]))
    _io_sigs_fma_27 = cat(
      _io_sigs_fma_26, reduce_and(_decoder_decoded_andMatrixOutputs_T_25),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_31),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_32)
    )
    io_sigs_fma <= reduce_or(_io_sigs_fma_27)
    _io_sigs_wflags_28 = cat(
      reduce_and(cat(io_uopc[1], io_uopc[3], decoder_decoded_invInputs[5], io_uopc[6])),
      reduce_and(cat(io_uopc[2], io_uopc[3], decoder_decoded_invInputs[5], io_uopc[6])),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_14),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_22),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_31),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_32)
    )
    io_sigs_wflags <= reduce_or(_io_sigs_wflags_28)
  end
end
