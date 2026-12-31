# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/UOPCodeFDivDecoder.sv:2 (fixed configuration)
class UopCodeFDivDecoder < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "UOPCodeFDivDecoder"
  end

  input :io_uopc, width: 7
  output :io_sigs_typeTagIn, width: 2
  output :io_sigs_div
  output :io_sigs_sqrt

  wire :decoder_decoded_invInputs, width: 5
  wire :_decoder_decoded_andMatrixOutputs_T_1, width: 7
  wire :_decoder_decoded_andMatrixOutputs_T_3, width: 4

  behavior do
    decoder_decoded_invInputs <= (~io_uopc[4..0])
    _decoder_decoded_andMatrixOutputs_T_1 <= cat(
      decoder_decoded_invInputs[0], io_uopc[1], io_uopc[2], decoder_decoded_invInputs[3],
      decoder_decoded_invInputs[4], io_uopc[5], io_uopc[6]
    )
    _decoder_decoded_andMatrixOutputs_T_3 <= cat(io_uopc[3], decoder_decoded_invInputs[4], io_uopc[5], io_uopc[6])
    _io_sigs_typetagin_1 = cat(
      reduce_and(_decoder_decoded_andMatrixOutputs_T_1),
      reduce_and(_decoder_decoded_andMatrixOutputs_T_3)
    )
    io_sigs_typeTagIn <= cat(lit(0, width: 1), reduce_or(_io_sigs_typetagin_1))
    _io_sigs_div_2 = cat(
      decoder_decoded_invInputs[1], io_uopc[2], decoder_decoded_invInputs[3],
      decoder_decoded_invInputs[4], io_uopc[5], io_uopc[6]
    )
    io_sigs_div <= reduce_or(cat(reduce_and(_io_sigs_div_2), reduce_and(_decoder_decoded_andMatrixOutputs_T_1)))
    _io_sigs_sqrt_3 = cat(
      io_uopc[0], io_uopc[1], io_uopc[2], decoder_decoded_invInputs[3], decoder_decoded_invInputs[4],
      io_uopc[5], io_uopc[6]
    )
    io_sigs_sqrt <= reduce_or(cat(reduce_and(_io_sigs_sqrt_3), reduce_and(_decoder_decoded_andMatrixOutputs_T_3)))
  end
end
