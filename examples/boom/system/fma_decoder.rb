# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FMADecoder.sv:2 (fixed configuration)
class FmaDecoder < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "FMADecoder"
  end

  input :io_uopc, width: 7
  output :io_cmd, width: 2

  wire :decoder_decoded_invInputs, width: 6

  behavior do
    decoder_decoded_invInputs <= (~io_uopc[5..0])
    _io_cmd_1 = cat(
      io_uopc[0], io_uopc[1], io_uopc[2], io_uopc[3], io_uopc[4], decoder_decoded_invInputs[5],
      io_uopc[6]
    )
    _io_cmd_2 = cat(
      decoder_decoded_invInputs[0], decoder_decoded_invInputs[1], decoder_decoded_invInputs[3],
      decoder_decoded_invInputs[4], io_uopc[5], io_uopc[6]
    )
    _io_cmd_3 = cat(
      io_uopc[0], io_uopc[1], decoder_decoded_invInputs[2], decoder_decoded_invInputs[3],
      decoder_decoded_invInputs[4], io_uopc[5], io_uopc[6]
    )
    _io_cmd_4 = cat(
      decoder_decoded_invInputs[0], decoder_decoded_invInputs[1], decoder_decoded_invInputs[2],
      io_uopc[3], io_uopc[4], decoder_decoded_invInputs[5], io_uopc[6]
    )
    _io_cmd_5 = reduce_and(cat(io_uopc[0], io_uopc[1], io_uopc[3], io_uopc[4], decoder_decoded_invInputs[5], io_uopc[6]))
    _io_cmd_6 = reduce_and(cat(io_uopc[1], io_uopc[2], io_uopc[3], io_uopc[4], decoder_decoded_invInputs[5], io_uopc[6]))
    _io_cmd_7 = cat(
      io_uopc[1], decoder_decoded_invInputs[2], decoder_decoded_invInputs[3],
      decoder_decoded_invInputs[4], io_uopc[5], io_uopc[6]
    )
    io_cmd <= cat(
      reduce_or(cat(reduce_and(_io_cmd_1), reduce_and(_io_cmd_2), reduce_and(_io_cmd_3))),
      reduce_or(cat(reduce_and(_io_cmd_4), _io_cmd_5, _io_cmd_6, reduce_and(_io_cmd_7)))
    )
  end
end
