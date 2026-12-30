# frozen_string_literal: true

# /*
#  * Copyright (c) 2014, Aleksander Osman
#  * All rights reserved.
#  *
#  * Redistribution and use in source and binary forms, with or without
#  * modification, are permitted provided that the following conditions are met:
#  *
#  * * Redistributions of source code must retain the above copyright notice, this
#  *   list of conditions and the following disclaimer.
#  *
#  * * Redistributions in binary form must reproduce the above copyright notice,
#  *   this list of conditions and the following disclaimer in the documentation
#  *   and/or other materials provided with the distribution.
#  *
#  * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
#  * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
#  * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
#  * DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
#  * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
#  * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
#  * SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
#  * CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
#  * OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
#  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
#  */

# ao486/pipeline/decode_prefix.v:27 (fixed configuration)
class DecodePrefix < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "decode_prefix"
  end

  input :clk
  input :rst_n
  input :cs_cache, width: 64
  input :dec_is_modregrm
  input :decoder, width: 96
  input :instr_prefix
  input :instr_finished
  output :dec_operand_32bit
  output :dec_address_32bit
  output :dec_prefix_group_1_rep, width: 2
  output :dec_prefix_group_1_lock
  output :dec_prefix_group_2_seg, width: 3
  output :dec_prefix_2byte
  output :dec_modregrm_len, width: 3
  output :prefix_count, width: 4
  output :is_prefix
  output :prefix_group_1_lock

  wire :prefix_group_2, width: 3
  wire :prefix_group_3
  wire :prefix_group_4
  wire :modregrm_ss_selected
  wire :CRx_DRx_condition
  wire :dec_address_16bit
  wire :_unused_ok

  sequential clock: :clk do
    _dec_prefix_group_1_rep_1 = mux((instr_prefix & (decoder[7..0] == lit(243, width: 8))), lit(2, width: 2), dec_prefix_group_1_rep)
    _dec_prefix_group_1_rep_2 = mux((instr_prefix & (decoder[7..0] == lit(242, width: 8))), lit(1, width: 2), _dec_prefix_group_1_rep_1)
    dec_prefix_group_1_rep <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux(instr_finished, lit(0, width: 2), _dec_prefix_group_1_rep_2))
  end

  sequential clock: :clk do
    _prefix_group_1_lock_3 = mux((instr_prefix & (decoder[7..0] == lit(240, width: 8))), lit(1, width: 1), prefix_group_1_lock)
    prefix_group_1_lock <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(instr_finished, lit(0, width: 1), _prefix_group_1_lock_3))
  end

  sequential clock: :clk do
    _prefix_group_2_4 = mux((instr_prefix & (decoder[7..0] == lit(100, width: 8))), lit(4, width: 3), mux((instr_prefix & (decoder[7..0] == lit(101, width: 8))), lit(5, width: 3), prefix_group_2))
    _prefix_group_2_5 = mux((instr_prefix & (decoder[7..0] == lit(54, width: 8))), lit(2, width: 3), mux((instr_prefix & (decoder[7..0] == lit(62, width: 8))), lit(3, width: 3), _prefix_group_2_4))
    _prefix_group_2_6 = mux((instr_prefix & (decoder[7..0] == lit(38, width: 8))), lit(0, width: 3), mux((instr_prefix & (decoder[7..0] == lit(46, width: 8))), lit(1, width: 3), _prefix_group_2_5))
    prefix_group_2 <= mux((rst_n == lit(0, width: 1)), lit(7, width: 3), mux(instr_finished, lit(7, width: 3), _prefix_group_2_6))
  end

  sequential clock: :clk do
    _prefix_group_3_7 = mux(instr_finished, lit(0, width: 1), mux((instr_prefix & (decoder[7..0] == lit(102, width: 8))), lit(1, width: 1), prefix_group_3))
    prefix_group_3 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _prefix_group_3_7)
  end

  sequential clock: :clk do
    _prefix_group_4_8 = mux(instr_finished, lit(0, width: 1), mux((instr_prefix & (decoder[7..0] == lit(103, width: 8))), lit(1, width: 1), prefix_group_4))
    prefix_group_4 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _prefix_group_4_8)
  end

  sequential clock: :clk do
    _dec_prefix_2byte_9 = mux(instr_finished, lit(0, width: 1), mux((instr_prefix & (decoder[7..0] == lit(15, width: 8))), lit(1, width: 1), dec_prefix_2byte))
    dec_prefix_2byte <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _dec_prefix_2byte_9)
  end

  sequential clock: :clk do
    _prefix_count_10 = mux(instr_finished, lit(0, width: 4), mux(instr_prefix, (prefix_count + lit(1, width: 4)).resize(4), prefix_count))
    prefix_count <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), _prefix_count_10)
  end

  behavior do
    dec_operand_32bit <= (cs_cache[54] ^ prefix_group_3)
    dec_address_32bit <= (cs_cache[54] ^ prefix_group_4)
    dec_address_16bit <= (~dec_address_32bit)
    _dec_modregrm_len_11 = ((dec_address_16bit & (decoder[15..14] == lit(0, width: 2))) & (decoder[10..8] == lit(6, width: 3)))
    _dec_modregrm_len_12 = ((dec_address_32bit & (decoder[15..14] == lit(0, width: 2))) & (decoder[10..8] == lit(5, width: 3)))
    _dec_modregrm_len_13 = ((dec_address_32bit & (decoder[15..14] == lit(0, width: 2))) & (decoder[10..8] == lit(4, width: 3)))
    _dec_modregrm_len_14 = ((dec_address_32bit & (decoder[15..14] == lit(1, width: 2))) & (decoder[10..8] == lit(4, width: 3)))
    _dec_modregrm_len_15 = ((dec_address_32bit & (decoder[15..14] == lit(2, width: 2))) & (decoder[10..8] == lit(4, width: 3)))
    _dec_modregrm_len_16 = mux((dec_address_32bit & (decoder[15..14] == lit(2, width: 2))), lit(6, width: 3), lit(2, width: 3))
    _dec_modregrm_len_17 = mux((dec_address_32bit & (decoder[15..14] == lit(1, width: 2))), lit(3, width: 3), mux(_dec_modregrm_len_15, lit(7, width: 3), _dec_modregrm_len_16))
    _dec_modregrm_len_18 = mux(_dec_modregrm_len_13, lit(3, width: 3), mux(_dec_modregrm_len_14, lit(4, width: 3), _dec_modregrm_len_17))
    _dec_modregrm_len_19 = mux((_dec_modregrm_len_13 & (decoder[18..16] == lit(5, width: 3))), lit(7, width: 3), _dec_modregrm_len_18)
    _dec_modregrm_len_20 = mux(dec_address_16bit, lit(2, width: 3), mux(_dec_modregrm_len_12, lit(6, width: 3), _dec_modregrm_len_19))
    _dec_modregrm_len_21 = mux((dec_address_16bit & (decoder[15..14] == lit(2, width: 2))), lit(4, width: 3), _dec_modregrm_len_20)
    _dec_modregrm_len_22 = mux((dec_address_16bit & (decoder[15..14] == lit(1, width: 2))), lit(3, width: 3), _dec_modregrm_len_21)
    dec_modregrm_len <= mux(self.CRx_DRx_condition, lit(2, width: 3), mux(_dec_modregrm_len_11, lit(4, width: 3), _dec_modregrm_len_22))
    _is_prefix_23 = (((decoder[7..0] == lit(242, width: 8)) | (decoder[7..0] == lit(243, width: 8))) | (decoder[7..0] == lit(240, width: 8)))
    _is_prefix_24 = (((_is_prefix_23 | (decoder[7..0] == lit(38, width: 8))) | (decoder[7..0] == lit(46, width: 8))) | (decoder[7..0] == lit(54, width: 8)))
    _is_prefix_25 = ((_is_prefix_24 | (decoder[7..0] == lit(62, width: 8))) | (decoder[7..0] == lit(100, width: 8)))
    _is_prefix_26 = ((_is_prefix_25 | (decoder[7..0] == lit(101, width: 8))) | (decoder[7..0] == lit(102, width: 8)))
    is_prefix <= ((_is_prefix_26 | (decoder[7..0] == lit(103, width: 8))) | (decoder[7..0] == lit(15, width: 8)))
    _dec_prefix_group_1_lock_27 = (((~dec_prefix_2byte) & (cat(decoder[7..1], lit(0, width: 1)) == lit(134, width: 8))) & (decoder[15..14] != lit(3, width: 2)))
    dec_prefix_group_1_lock <= (prefix_group_1_lock | _dec_prefix_group_1_lock_27)
    self.CRx_DRx_condition <= (dec_prefix_2byte & (cat(decoder[7..2], lit(0, width: 2)) == lit(32, width: 8)))
    _modregrm_ss_selected_28 = (dec_address_32bit & ((decoder[15..14] == lit(1, width: 2)) | (decoder[15..14] == lit(2, width: 2))))
    _modregrm_ss_selected_29 = ((dec_address_32bit & (decoder[15..14] != lit(3, width: 2))) & (decoder[10..8] == lit(4, width: 3)))
    _modregrm_ss_selected_30 = ((_modregrm_ss_selected_28 & (decoder[10..8] == lit(5, width: 3))) | (_modregrm_ss_selected_29 & (decoder[18..16] == lit(4, width: 3))))
    _modregrm_ss_selected_31 = ((_modregrm_ss_selected_28 & (decoder[10..8] == lit(4, width: 3))) & (decoder[18..16] == lit(5, width: 3)))
    _modregrm_ss_selected_32 = ((dec_address_16bit & (decoder[15..14] == lit(0, width: 2))) & (decoder[10..9] == lit(1, width: 2)))
    _modregrm_ss_selected_33 = (dec_address_16bit & ((decoder[15..14] == lit(1, width: 2)) | (decoder[15..14] == lit(2, width: 2))))
    _modregrm_ss_selected_34 = (_modregrm_ss_selected_33 & ((decoder[10..9] == lit(1, width: 2)) | (decoder[10..8] == lit(6, width: 3))))
    _modregrm_ss_selected_35 = (((_modregrm_ss_selected_30 | _modregrm_ss_selected_31) | _modregrm_ss_selected_32) | _modregrm_ss_selected_34)
    modregrm_ss_selected <= ((dec_is_modregrm & (~self.CRx_DRx_condition)) & _modregrm_ss_selected_35)
    dec_prefix_group_2_seg <= mux(((prefix_group_2 == lit(7, width: 3)) & modregrm_ss_selected), lit(2, width: 3), mux((prefix_group_2 == lit(7, width: 3)), lit(3, width: 3), prefix_group_2))
    __unused_ok_36 = cat(
      lit(0, width: 1), cs_cache[63..55], cs_cache[53..0], decoder[95..19], decoder[13..11],
      lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_36)
  end
end
