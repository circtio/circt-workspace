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

# ao486/pipeline/read_mutex.v:29 (fixed configuration)
class ReadMutex < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "read_mutex"
  end

  input :rd_req_memory
  input :rd_req_eflags
  input :rd_req_all
  input :rd_req_reg
  input :rd_req_rm
  input :rd_req_implicit_reg
  input :rd_req_reg_not_8bit
  input :rd_req_edi
  input :rd_req_esi
  input :rd_req_ebp
  input :rd_req_esp
  input :rd_req_ebx
  input :rd_req_edx_eax
  input :rd_req_edx
  input :rd_req_ecx
  input :rd_req_eax
  input :rd_decoder, width: 88
  input :rd_is_8bit
  input :rd_modregrm_mod, width: 2
  input :rd_modregrm_reg, width: 3
  input :rd_modregrm_rm, width: 3
  input :rd_address_16bit
  input :rd_address_32bit
  input :rd_sib, width: 8
  input :exe_mutex, width: 11
  input :wr_mutex, width: 11
  input :address_bits_transform
  input :address_xlat_transform
  input :address_stack_pop
  input :address_stack_pop_next
  input :address_enter
  input :address_enter_last
  input :address_leave
  input :address_esi
  input :address_edi
  output :rd_mutex_next, width: 11
  output :rd_mutex_busy_active
  output :rd_mutex_busy_memory
  output :rd_mutex_busy_eflags
  output :rd_mutex_busy_ebp
  output :rd_mutex_busy_esp
  output :rd_mutex_busy_edx
  output :rd_mutex_busy_ecx
  output :rd_mutex_busy_eax
  output :rd_mutex_busy_modregrm_reg
  output :rd_mutex_busy_modregrm_rm
  output :rd_mutex_busy_implicit_reg
  output :rd_address_waiting

  wire :rd_mutex_current, width: 11
  wire :address_waiting_16bit
  wire :address_waiting_32bit_sib
  wire :address_waiting_32bit
  wire :address_waiting_bits_transform
  wire :_unused_ok

  behavior do
    _rd_mutex_next_1 = ((rd_req_reg & ((rd_modregrm_reg == lit(7, width: 3)) & (~rd_is_8bit))) | (rd_req_rm & ((rd_modregrm_rm == lit(7, width: 3)) & (~rd_is_8bit))))
    _rd_mutex_next_2 = (_rd_mutex_next_1 | ((rd_req_implicit_reg & (rd_decoder[2..0] == lit(7, width: 3))) & (~rd_is_8bit)))
    _rd_mutex_next_3 = (((_rd_mutex_next_2 | rd_req_all) | rd_req_edi) | (rd_req_reg_not_8bit & (rd_modregrm_reg == lit(7, width: 3))))
    _rd_mutex_next_4 = ((rd_req_reg & ((rd_modregrm_reg == lit(6, width: 3)) & (~rd_is_8bit))) | (rd_req_rm & ((rd_modregrm_rm == lit(6, width: 3)) & (~rd_is_8bit))))
    _rd_mutex_next_5 = (_rd_mutex_next_4 | ((rd_req_implicit_reg & (rd_decoder[2..0] == lit(6, width: 3))) & (~rd_is_8bit)))
    _rd_mutex_next_6 = (((_rd_mutex_next_5 | rd_req_all) | rd_req_esi) | (rd_req_reg_not_8bit & (rd_modregrm_reg == lit(6, width: 3))))
    _rd_mutex_next_7 = ((rd_req_reg & ((rd_modregrm_reg == lit(5, width: 3)) & (~rd_is_8bit))) | (rd_req_rm & ((rd_modregrm_rm == lit(5, width: 3)) & (~rd_is_8bit))))
    _rd_mutex_next_8 = (_rd_mutex_next_7 | ((rd_req_implicit_reg & (rd_decoder[2..0] == lit(5, width: 3))) & (~rd_is_8bit)))
    _rd_mutex_next_9 = (((_rd_mutex_next_8 | rd_req_all) | rd_req_ebp) | (rd_req_reg_not_8bit & (rd_modregrm_reg == lit(5, width: 3))))
    _rd_mutex_next_10 = ((rd_req_reg & ((rd_modregrm_reg == lit(4, width: 3)) & (~rd_is_8bit))) | (rd_req_rm & ((rd_modregrm_rm == lit(4, width: 3)) & (~rd_is_8bit))))
    _rd_mutex_next_11 = (_rd_mutex_next_10 | ((rd_req_implicit_reg & (rd_decoder[2..0] == lit(4, width: 3))) & (~rd_is_8bit)))
    _rd_mutex_next_12 = (((_rd_mutex_next_11 | rd_req_esp) | rd_req_all) | (rd_req_reg_not_8bit & (rd_modregrm_reg == lit(4, width: 3))))
    _rd_mutex_next_13 = (rd_req_reg & ((rd_modregrm_reg == lit(3, width: 3)) | ((rd_modregrm_reg == lit(7, width: 3)) & rd_is_8bit)))
    _rd_mutex_next_14 = (rd_req_rm & ((rd_modregrm_rm == lit(3, width: 3)) | ((rd_modregrm_rm == lit(7, width: 3)) & rd_is_8bit)))
    _rd_mutex_next_15 = ((rd_decoder[2..0] == lit(3, width: 3)) | ((rd_decoder[2..0] == lit(7, width: 3)) & rd_is_8bit))
    _rd_mutex_next_16 = (((_rd_mutex_next_13 | _rd_mutex_next_14) | (rd_req_implicit_reg & _rd_mutex_next_15)) | rd_req_ebx)
    _rd_mutex_next_17 = ((_rd_mutex_next_16 | rd_req_all) | (rd_req_reg_not_8bit & (rd_modregrm_reg == lit(3, width: 3))))
    _rd_mutex_next_18 = (rd_req_reg & ((rd_modregrm_reg == lit(2, width: 3)) | ((rd_modregrm_reg == lit(6, width: 3)) & rd_is_8bit)))
    _rd_mutex_next_19 = (rd_req_rm & ((rd_modregrm_rm == lit(2, width: 3)) | ((rd_modregrm_rm == lit(6, width: 3)) & rd_is_8bit)))
    _rd_mutex_next_20 = ((rd_decoder[2..0] == lit(2, width: 3)) | ((rd_decoder[2..0] == lit(6, width: 3)) & rd_is_8bit))
    _rd_mutex_next_21 = ((((_rd_mutex_next_18 | _rd_mutex_next_19) | rd_req_edx) | rd_req_edx_eax) | (rd_req_implicit_reg & _rd_mutex_next_20))
    _rd_mutex_next_22 = ((_rd_mutex_next_21 | rd_req_all) | (rd_req_reg_not_8bit & (rd_modregrm_reg == lit(2, width: 3))))
    _rd_mutex_next_23 = (rd_req_reg & ((rd_modregrm_reg == lit(1, width: 3)) | ((rd_modregrm_reg == lit(5, width: 3)) & rd_is_8bit)))
    _rd_mutex_next_24 = (rd_req_rm & ((rd_modregrm_rm == lit(1, width: 3)) | ((rd_modregrm_rm == lit(5, width: 3)) & rd_is_8bit)))
    _rd_mutex_next_25 = ((rd_decoder[2..0] == lit(1, width: 3)) | ((rd_decoder[2..0] == lit(5, width: 3)) & rd_is_8bit))
    _rd_mutex_next_26 = (((_rd_mutex_next_23 | _rd_mutex_next_24) | (rd_req_implicit_reg & _rd_mutex_next_25)) | rd_req_ecx)
    _rd_mutex_next_27 = ((_rd_mutex_next_26 | rd_req_all) | (rd_req_reg_not_8bit & (rd_modregrm_reg == lit(1, width: 3))))
    _rd_mutex_next_28 = (rd_req_reg & ((rd_modregrm_reg == lit(0, width: 3)) | ((rd_modregrm_reg == lit(4, width: 3)) & rd_is_8bit)))
    _rd_mutex_next_29 = (rd_req_rm & ((rd_modregrm_rm == lit(0, width: 3)) | ((rd_modregrm_rm == lit(4, width: 3)) & rd_is_8bit)))
    _rd_mutex_next_30 = ((rd_decoder[2..0] == lit(0, width: 3)) | ((rd_decoder[2..0] == lit(4, width: 3)) & rd_is_8bit))
    _rd_mutex_next_31 = ((((_rd_mutex_next_28 | _rd_mutex_next_29) | rd_req_eax) | rd_req_edx_eax) | (rd_req_implicit_reg & _rd_mutex_next_30))
    _rd_mutex_next_32 = ((_rd_mutex_next_31 | rd_req_all) | (rd_req_reg_not_8bit & (rd_modregrm_reg == lit(0, width: 3))))
    rd_mutex_next <= cat(
      lit(1, width: 1), rd_req_memory, rd_req_eflags, _rd_mutex_next_3, _rd_mutex_next_6,
      _rd_mutex_next_9, _rd_mutex_next_12, _rd_mutex_next_17, _rd_mutex_next_22, _rd_mutex_next_27,
      _rd_mutex_next_32
    )
    rd_mutex_current <= (exe_mutex | wr_mutex)
    rd_mutex_busy_active <= rd_mutex_current[10]
    rd_mutex_busy_memory <= rd_mutex_current[9]
    rd_mutex_busy_eflags <= rd_mutex_current[8]
    rd_mutex_busy_ebp <= rd_mutex_current[5]
    rd_mutex_busy_esp <= rd_mutex_current[4]
    rd_mutex_busy_edx <= rd_mutex_current[2]
    rd_mutex_busy_ecx <= rd_mutex_current[1]
    rd_mutex_busy_eax <= rd_mutex_current[0]
    _rd_mutex_busy_modregrm_reg_33 = (((rd_modregrm_reg == lit(0, width: 3)) & rd_mutex_current[0]) | ((rd_modregrm_reg == lit(1, width: 3)) & rd_mutex_current[1]))
    _rd_mutex_busy_modregrm_reg_34 = (_rd_mutex_busy_modregrm_reg_33 | ((rd_modregrm_reg == lit(2, width: 3)) & rd_mutex_current[2]))
    _rd_mutex_busy_modregrm_reg_35 = (_rd_mutex_busy_modregrm_reg_34 | ((rd_modregrm_reg == lit(3, width: 3)) & rd_mutex_current[3]))
    _rd_mutex_busy_modregrm_reg_36 = (_rd_mutex_busy_modregrm_reg_35 | (((rd_modregrm_reg == lit(4, width: 3)) & rd_mutex_current[4]) & (~rd_is_8bit)))
    _rd_mutex_busy_modregrm_reg_37 = (_rd_mutex_busy_modregrm_reg_36 | (((rd_modregrm_reg == lit(5, width: 3)) & rd_mutex_current[5]) & (~rd_is_8bit)))
    _rd_mutex_busy_modregrm_reg_38 = (_rd_mutex_busy_modregrm_reg_37 | (((rd_modregrm_reg == lit(6, width: 3)) & rd_mutex_current[6]) & (~rd_is_8bit)))
    _rd_mutex_busy_modregrm_reg_39 = (_rd_mutex_busy_modregrm_reg_38 | (((rd_modregrm_reg == lit(7, width: 3)) & rd_mutex_current[7]) & (~rd_is_8bit)))
    _rd_mutex_busy_modregrm_reg_40 = (_rd_mutex_busy_modregrm_reg_39 | (((rd_modregrm_reg == lit(4, width: 3)) & rd_mutex_current[0]) & rd_is_8bit))
    _rd_mutex_busy_modregrm_reg_41 = (_rd_mutex_busy_modregrm_reg_40 | (((rd_modregrm_reg == lit(5, width: 3)) & rd_mutex_current[1]) & rd_is_8bit))
    _rd_mutex_busy_modregrm_reg_42 = (_rd_mutex_busy_modregrm_reg_41 | (((rd_modregrm_reg == lit(6, width: 3)) & rd_mutex_current[2]) & rd_is_8bit))
    rd_mutex_busy_modregrm_reg <= (_rd_mutex_busy_modregrm_reg_42 | (((rd_modregrm_reg == lit(7, width: 3)) & rd_mutex_current[3]) & rd_is_8bit))
    _rd_mutex_busy_modregrm_rm_43 = (((rd_modregrm_rm == lit(0, width: 3)) & rd_mutex_current[0]) | ((rd_modregrm_rm == lit(1, width: 3)) & rd_mutex_current[1]))
    _rd_mutex_busy_modregrm_rm_44 = ((_rd_mutex_busy_modregrm_rm_43 | ((rd_modregrm_rm == lit(2, width: 3)) & rd_mutex_current[2])) | ((rd_modregrm_rm == lit(3, width: 3)) & rd_mutex_current[3]))
    _rd_mutex_busy_modregrm_rm_45 = (_rd_mutex_busy_modregrm_rm_44 | (((rd_modregrm_rm == lit(4, width: 3)) & rd_mutex_current[4]) & (~rd_is_8bit)))
    _rd_mutex_busy_modregrm_rm_46 = (_rd_mutex_busy_modregrm_rm_45 | (((rd_modregrm_rm == lit(5, width: 3)) & rd_mutex_current[5]) & (~rd_is_8bit)))
    _rd_mutex_busy_modregrm_rm_47 = (_rd_mutex_busy_modregrm_rm_46 | (((rd_modregrm_rm == lit(6, width: 3)) & rd_mutex_current[6]) & (~rd_is_8bit)))
    _rd_mutex_busy_modregrm_rm_48 = (_rd_mutex_busy_modregrm_rm_47 | (((rd_modregrm_rm == lit(7, width: 3)) & rd_mutex_current[7]) & (~rd_is_8bit)))
    _rd_mutex_busy_modregrm_rm_49 = (_rd_mutex_busy_modregrm_rm_48 | (((rd_modregrm_rm == lit(4, width: 3)) & rd_mutex_current[0]) & rd_is_8bit))
    _rd_mutex_busy_modregrm_rm_50 = (_rd_mutex_busy_modregrm_rm_49 | (((rd_modregrm_rm == lit(5, width: 3)) & rd_mutex_current[1]) & rd_is_8bit))
    _rd_mutex_busy_modregrm_rm_51 = (_rd_mutex_busy_modregrm_rm_50 | (((rd_modregrm_rm == lit(6, width: 3)) & rd_mutex_current[2]) & rd_is_8bit))
    rd_mutex_busy_modregrm_rm <= (_rd_mutex_busy_modregrm_rm_51 | (((rd_modregrm_rm == lit(7, width: 3)) & rd_mutex_current[3]) & rd_is_8bit))
    _rd_mutex_busy_implicit_reg_52 = (((rd_decoder[2..0] == lit(0, width: 3)) & rd_mutex_current[0]) | ((rd_decoder[2..0] == lit(1, width: 3)) & rd_mutex_current[1]))
    _rd_mutex_busy_implicit_reg_53 = (_rd_mutex_busy_implicit_reg_52 | ((rd_decoder[2..0] == lit(2, width: 3)) & rd_mutex_current[2]))
    _rd_mutex_busy_implicit_reg_54 = (_rd_mutex_busy_implicit_reg_53 | ((rd_decoder[2..0] == lit(3, width: 3)) & rd_mutex_current[3]))
    _rd_mutex_busy_implicit_reg_55 = (_rd_mutex_busy_implicit_reg_54 | ((rd_decoder[2..0] == lit(4, width: 3)) & rd_mutex_current[4]))
    _rd_mutex_busy_implicit_reg_56 = (_rd_mutex_busy_implicit_reg_55 | ((rd_decoder[2..0] == lit(5, width: 3)) & rd_mutex_current[5]))
    _rd_mutex_busy_implicit_reg_57 = (_rd_mutex_busy_implicit_reg_56 | ((rd_decoder[2..0] == lit(6, width: 3)) & rd_mutex_current[6]))
    rd_mutex_busy_implicit_reg <= (_rd_mutex_busy_implicit_reg_57 | ((rd_decoder[2..0] == lit(7, width: 3)) & rd_mutex_current[7]))
    _address_waiting_16bit_58 = (((rd_modregrm_rm == lit(0, width: 3)) & (rd_mutex_current[3] | rd_mutex_current[6])) | ((rd_modregrm_rm == lit(1, width: 3)) & (rd_mutex_current[3] | rd_mutex_current[7])))
    _address_waiting_16bit_59 = (_address_waiting_16bit_58 | ((rd_modregrm_rm == lit(2, width: 3)) & (rd_mutex_current[5] | rd_mutex_current[6])))
    _address_waiting_16bit_60 = (_address_waiting_16bit_59 | ((rd_modregrm_rm == lit(3, width: 3)) & (rd_mutex_current[5] | rd_mutex_current[7])))
    _address_waiting_16bit_61 = ((_address_waiting_16bit_60 | ((rd_modregrm_rm == lit(4, width: 3)) & rd_mutex_current[6])) | ((rd_modregrm_rm == lit(5, width: 3)) & rd_mutex_current[7]))
    address_waiting_16bit <= ((_address_waiting_16bit_61 | ((rd_modregrm_rm == lit(6, width: 3)) & rd_mutex_current[5])) | ((rd_modregrm_rm == lit(7, width: 3)) & rd_mutex_current[3]))
    _address_waiting_32bit_sib_62 = (((rd_sib[5..3] == lit(0, width: 3)) | (rd_sib[2..0] == lit(0, width: 3))) & rd_mutex_current[0])
    _address_waiting_32bit_sib_63 = (((rd_sib[5..3] == lit(1, width: 3)) | (rd_sib[2..0] == lit(1, width: 3))) & rd_mutex_current[1])
    _address_waiting_32bit_sib_64 = (((rd_sib[5..3] == lit(2, width: 3)) | (rd_sib[2..0] == lit(2, width: 3))) & rd_mutex_current[2])
    _address_waiting_32bit_sib_65 = ((_address_waiting_32bit_sib_62 | _address_waiting_32bit_sib_63) | _address_waiting_32bit_sib_64)
    _address_waiting_32bit_sib_66 = (((rd_sib[5..3] == lit(3, width: 3)) | (rd_sib[2..0] == lit(3, width: 3))) & rd_mutex_current[3])
    _address_waiting_32bit_sib_67 = ((_address_waiting_32bit_sib_65 | _address_waiting_32bit_sib_66) | ((rd_sib[2..0] == lit(4, width: 3)) & rd_mutex_current[4]))
    _address_waiting_32bit_sib_68 = ((rd_sib[5..3] == lit(5, width: 3)) | ((rd_sib[2..0] == lit(5, width: 3)) & (rd_modregrm_mod != lit(0, width: 2))))
    _address_waiting_32bit_sib_69 = (((rd_sib[5..3] == lit(6, width: 3)) | (rd_sib[2..0] == lit(6, width: 3))) & rd_mutex_current[6])
    _address_waiting_32bit_sib_70 = ((_address_waiting_32bit_sib_67 | (_address_waiting_32bit_sib_68 & rd_mutex_current[5])) | _address_waiting_32bit_sib_69)
    _address_waiting_32bit_sib_71 = (((rd_sib[5..3] == lit(7, width: 3)) | (rd_sib[2..0] == lit(7, width: 3))) & rd_mutex_current[7])
    address_waiting_32bit_sib <= (_address_waiting_32bit_sib_70 | _address_waiting_32bit_sib_71)
    _address_waiting_32bit_72 = (_rd_mutex_busy_modregrm_rm_44 | ((rd_modregrm_rm == lit(4, width: 3)) & address_waiting_32bit_sib))
    _address_waiting_32bit_73 = ((_address_waiting_32bit_72 | ((rd_modregrm_rm == lit(5, width: 3)) & rd_mutex_current[5])) | ((rd_modregrm_rm == lit(6, width: 3)) & rd_mutex_current[6]))
    address_waiting_32bit <= (_address_waiting_32bit_73 | ((rd_modregrm_rm == lit(7, width: 3)) & rd_mutex_current[7]))
    _address_waiting_bits_transform_74 = (_rd_mutex_busy_modregrm_reg_35 | ((rd_modregrm_reg == lit(4, width: 3)) & rd_mutex_current[4]))
    _address_waiting_bits_transform_75 = (_address_waiting_bits_transform_74 | ((rd_modregrm_reg == lit(5, width: 3)) & rd_mutex_current[5]))
    _address_waiting_bits_transform_76 = (_address_waiting_bits_transform_75 | ((rd_modregrm_reg == lit(6, width: 3)) & rd_mutex_current[6]))
    address_waiting_bits_transform <= (_address_waiting_bits_transform_76 | ((rd_modregrm_reg == lit(7, width: 3)) & rd_mutex_current[7]))
    _rd_address_waiting_77 = ((address_bits_transform & address_waiting_bits_transform) | (address_xlat_transform & (rd_mutex_current[0] | rd_mutex_current[3])))
    _rd_address_waiting_78 = ((_rd_address_waiting_77 | (address_stack_pop & rd_mutex_current[4])) | (address_stack_pop_next & rd_mutex_current[4]))
    _rd_address_waiting_79 = ((_rd_address_waiting_78 | (address_enter_last & rd_mutex_current[4])) | (address_enter & rd_mutex_current[5]))
    _rd_address_waiting_80 = ((_rd_address_waiting_79 | (address_leave & rd_mutex_current[5])) | (address_esi & rd_mutex_current[6]))
    _rd_address_waiting_81 = (rd_address_16bit & (~((rd_modregrm_mod == lit(0, width: 2)) & (rd_modregrm_rm == lit(6, width: 3)))))
    _rd_address_waiting_82 = ((_rd_address_waiting_80 | (address_edi & rd_mutex_current[7])) | (_rd_address_waiting_81 & address_waiting_16bit))
    _rd_address_waiting_83 = (rd_address_32bit & (~((rd_modregrm_mod == lit(0, width: 2)) & (rd_modregrm_rm == lit(5, width: 3)))))
    rd_address_waiting <= (_rd_address_waiting_82 | (_rd_address_waiting_83 & address_waiting_32bit))
    _unused_ok <= reduce_and(cat(lit(0, width: 1), rd_decoder[87..3], rd_sib[7..6], lit(0, width: 1)))
  end
end
