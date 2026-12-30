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

# ao486/pipeline/read_effective_address.v:29 (fixed configuration)
class ReadEffectiveAddress < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "read_effective_address"
  end

  input :clk
  input :rst_n
  input :rd_reset
  input :rd_address_effective_do
  input :rd_ready
  input :eax, width: 32
  input :ebx, width: 32
  input :ecx, width: 32
  input :edx, width: 32
  input :esp, width: 32
  input :ebp, width: 32
  input :esi, width: 32
  input :edi, width: 32
  input :ss_cache, width: 64
  input :glob_param_3, width: 32
  input :wr_esp_prev, width: 32
  input :rd_address_16bit
  input :rd_address_32bit
  input :rd_operand_16bit
  input :rd_operand_32bit
  input :rd_decoder, width: 88
  input :rd_modregrm_rm, width: 3
  input :rd_modregrm_reg, width: 3
  input :rd_modregrm_mod, width: 2
  input :rd_sib, width: 8
  input :address_enter_init
  input :address_enter
  input :address_enter_last
  input :address_leave
  input :address_esi
  input :address_edi
  input :address_xlat_transform
  input :address_bits_transform
  input :address_stack_pop
  input :address_stack_pop_speedup
  input :address_stack_pop_next
  input :address_stack_pop_esp_prev
  input :address_stack_pop_for_call
  input :address_stack_save
  input :address_stack_add_4_to_saved
  input :address_stack_for_ret_first
  input :address_stack_for_ret_second
  input :address_stack_for_iret_first
  input :address_stack_for_iret_second
  input :address_stack_for_iret_third
  input :address_stack_for_iret_last
  input :address_stack_for_iret_to_v86
  input :address_stack_for_call_param_first
  input :address_ea_buffer
  input :address_ea_buffer_plus_2
  input :address_memoffset
  output :rd_address_effective_ready
  output :rd_address_effective, width: 32

  wire :address_disp16, width: 16
  wire :base16, width: 16
  wire :disp16, width: 16
  wire :base16_plus_disp16, width: 16
  wire :address_disp32_no_sib, width: 32
  wire :address_disp32_sib, width: 32
  wire :address_disp32, width: 32
  wire :sib_base32, width: 32
  wire :sib_index32, width: 32
  wire :sib_index32_scaled, width: 32
  wire :sib_base32_plus_index32_scaled, width: 32
  wire :base32, width: 32
  wire :disp32, width: 32
  wire :base32_plus_disp32, width: 32
  wire :address_effective_modrm, width: 32
  wire :esi_offset, width: 32
  wire :edi_offset, width: 32
  wire :pop_next, width: 32
  wire :pop_offset_speedup_next, width: 32
  wire :pop_offset, width: 32
  wire :pop_offset_speedup, width: 32
  wire :stack_initial, width: 32
  wire :stack, width: 32
  wire :stack_for_ret_first, width: 32
  wire :stack_for_ret_second_imm_offset, width: 32
  wire :stack_for_ret_second, width: 32
  wire :stack_for_iret_first, width: 32
  wire :stack_for_iret_second, width: 32
  wire :stack_for_iret_third, width: 32
  wire :stack_for_iret_to_v86, width: 32
  wire :stack_for_call_param_first, width: 32
  wire :stack_next, width: 32
  wire :stack_saved, width: 32
  wire :stack_offset, width: 32
  wire :call_gate_param, width: 5
  wire :xlat_offset, width: 32
  wire :ebp_for_leave_offset, width: 32
  wire :address_bits_transform_reg, width: 32
  wire :address_bits_transform_sum, width: 32
  wire :ebp_for_enter_next, width: 32
  wire :ebp_for_enter_offset, width: 32
  wire :ebp_for_enter, width: 32
  wire :esp_for_enter_next, width: 32
  wire :esp_for_enter_offset, width: 32
  wire :ea_buffer_sum, width: 32
  wire :ea_buffer_next, width: 32
  wire :ea_buffer, width: 32
  wire :_unused_ok

  sequential clock: :clk do
    pop_offset_speedup <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(rd_ready, pop_offset_speedup_next, pop_offset_speedup))
  end

  sequential clock: :clk do
    _stack_saved_1 = mux((rd_ready & address_stack_add_4_to_saved), (stack_saved + lit(4, width: 32)).resize(32), mux(rd_ready, stack_next, mux(address_stack_save, stack_offset, stack_saved)))
    stack_saved <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), _stack_saved_1)
  end

  sequential clock: :clk do
    ebp_for_enter <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(address_enter_init, ebp, mux(rd_ready, ebp_for_enter_offset, ebp_for_enter)))
  end

  sequential clock: :clk do
    ea_buffer <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux((rd_ready & rd_address_effective_ready), ea_buffer_next, ea_buffer))
  end

  sequential clock: :clk do
    _rd_address_effective_ready_2 = mux((rd_ready | rd_reset), lit(0, width: 1), mux(rd_address_effective_do, lit(1, width: 1), rd_address_effective_ready))
    rd_address_effective_ready <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _rd_address_effective_ready_2)
  end

  sequential clock: :clk do
    _rd_address_effective_3 = cat(
      (rd_address_32bit.replicate(16) & address_bits_transform_sum[31..16]),
      address_bits_transform_sum[15..0]
    )
    _rd_address_effective_4 = mux(address_xlat_transform, cat((rd_address_32bit.replicate(16) & xlat_offset[31..16]), xlat_offset[15..0]), mux(address_bits_transform, _rd_address_effective_3, address_effective_modrm))
    _rd_address_effective_5 = mux(address_stack_pop, pop_offset, mux(address_stack_pop_next, stack_offset, _rd_address_effective_4))
    _rd_address_effective_6 = mux(address_leave, ebp_for_leave_offset, mux(address_esi, esi_offset, mux(address_edi, edi_offset, _rd_address_effective_5)))
    _rd_address_effective_7 = mux(address_enter, ebp_for_enter_offset, mux(address_enter_last, esp_for_enter_offset, _rd_address_effective_6))
    _rd_address_effective_8 = mux((address_memoffset & rd_address_32bit), rd_decoder[39..8], mux(address_ea_buffer, ea_buffer, _rd_address_effective_7))
    _rd_address_effective_9 = mux((address_memoffset & rd_address_16bit), cat(lit(0, width: 16), rd_decoder[23..8]), _rd_address_effective_8)
    rd_address_effective <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), _rd_address_effective_9)
  end

  behavior do
    address_disp16 <= rd_decoder[31..16]
    base16 <= case_expr(rd_modregrm_rm, {
      0 => (ebx[15..0] + esi[15..0]).resize(16),
      1 => (ebx[15..0] + edi[15..0]).resize(16),
      2 => (ebp[15..0] + esi[15..0]).resize(16),
      3 => (ebp[15..0] + edi[15..0]).resize(16),
      4 => esi[15..0],
      5 => edi[15..0],
      6 => ebp[15..0]
    }, default: ebx[15..0], width: 16)
    disp16 <= case_expr(rd_modregrm_mod, {
      2 => address_disp16,
      1 => cat(address_disp16[7].replicate(8), address_disp16[7..0])
    }, default: lit(0, width: 16), width: 16)
    base16_plus_disp16 <= (base16 + disp16).resize(16)
    address_disp32_no_sib <= rd_decoder[47..16]
    address_disp32_sib <= rd_decoder[55..24]
    address_disp32 <= mux((rd_modregrm_rm == lit(4, width: 3)), address_disp32_sib, address_disp32_no_sib)
    _sib_base32_10 = mux(((rd_sib[2..0] == lit(5, width: 3)) & (rd_modregrm_mod == lit(0, width: 2))), address_disp32_sib, case_expr(rd_sib[2..0], {
      5 => ebp,
      6 => esi
    }, default: edi, width: 32))
    sib_base32 <= case_expr(rd_sib[2..0], {
      0 => eax,
      1 => ecx,
      2 => edx,
      3 => ebx,
      4 => esp
    }, default: _sib_base32_10, width: 32)
    sib_index32 <= case_expr(rd_sib[5..3], {
      0 => eax,
      1 => ecx,
      2 => edx,
      3 => ebx,
      4 => lit(0, width: 32),
      5 => ebp,
      6 => esi
    }, default: edi, width: 32)
    sib_index32_scaled <= case_expr(rd_sib[7..6], {
      0 => sib_index32,
      1 => cat(sib_index32[30..0], lit(0, width: 1)),
      2 => cat(sib_index32[29..0], lit(0, width: 2))
    }, default: cat(sib_index32[28..0], lit(0, width: 3)), width: 32)
    sib_base32_plus_index32_scaled <= (sib_base32 + sib_index32_scaled).resize(32)
    base32 <= case_expr(rd_modregrm_rm, {
      0 => eax,
      1 => ecx,
      2 => edx,
      3 => ebx,
      4 => sib_base32_plus_index32_scaled,
      5 => ebp,
      6 => esi
    }, default: edi, width: 32)
    disp32 <= case_expr(rd_modregrm_mod, {
      2 => address_disp32,
      1 => cat(address_disp32[7].replicate(24), address_disp32[7..0])
    }, default: lit(0, width: 32), width: 32)
    base32_plus_disp32 <= (base32 + disp32).resize(32)
    _address_effective_modrm_11 = ((rd_address_16bit & (rd_modregrm_mod == lit(0, width: 2))) & (rd_modregrm_rm == lit(6, width: 3)))
    _address_effective_modrm_12 = ((rd_address_32bit & (rd_modregrm_mod == lit(0, width: 2))) & (rd_modregrm_rm == lit(5, width: 3)))
    _address_effective_modrm_13 = mux(_address_effective_modrm_12, address_disp32_no_sib, mux(rd_address_16bit, cat(lit(0, width: 16), base16_plus_disp16), base32_plus_disp32))
    address_effective_modrm <= mux(_address_effective_modrm_11, cat(lit(0, width: 16), address_disp16), _address_effective_modrm_13)
    esi_offset <= mux(rd_address_16bit, cat(lit(0, width: 16), esi[15..0]), esi)
    edi_offset <= mux(rd_address_16bit, cat(lit(0, width: 16), edi[15..0]), edi)
    _pop_next_14 = mux(rd_operand_16bit, (esp + lit(2, width: 32)).resize(32), (esp + lit(4, width: 32)).resize(32))
    _pop_next_15 = mux(address_stack_pop_speedup, (pop_offset_speedup + lit(4, width: 32)).resize(32), _pop_next_14)
    pop_next <= mux((address_stack_pop_speedup & rd_operand_16bit), (pop_offset_speedup + lit(2, width: 32)).resize(32), _pop_next_15)
    pop_offset_speedup_next <= mux(ss_cache[54], pop_next, cat(lit(0, width: 16), pop_next[15..0]))
    pop_offset <= mux(address_stack_pop_speedup, pop_offset_speedup, mux(ss_cache[54], esp, cat(lit(0, width: 16), esp[15..0])))
    stack_initial <= mux(address_stack_pop_esp_prev, wr_esp_prev, esp)
    stack <= mux(ss_cache[54], stack_initial, cat(lit(0, width: 16), stack_initial[15..0]))
    stack_for_ret_first <= mux(rd_operand_16bit, (stack + lit(2, width: 32)).resize(32), (stack + lit(4, width: 32)).resize(32))
    stack_for_ret_second_imm_offset <= mux((rd_decoder[0] == lit(0, width: 1)), cat(lit(0, width: 16), rd_decoder[23..8]), lit(0, width: 32))
    stack_for_ret_second <= mux(rd_operand_16bit, ((stack + lit(6, width: 32)).resize(32) + stack_for_ret_second_imm_offset).resize(32), ((stack + lit(12, width: 32)).resize(32) + stack_for_ret_second_imm_offset).resize(32))
    stack_for_iret_first <= mux(rd_operand_16bit, (stack + lit(4, width: 32)).resize(32), (stack + lit(8, width: 32)).resize(32))
    stack_for_iret_second <= mux(rd_operand_16bit, (stack + lit(8, width: 32)).resize(32), (stack + lit(16, width: 32)).resize(32))
    stack_for_iret_third <= mux(rd_operand_16bit, (stack + lit(6, width: 32)).resize(32), (stack + lit(12, width: 32)).resize(32))
    stack_for_iret_to_v86 <= (stack + lit(12, width: 32)).resize(32)
    call_gate_param <= (glob_param_3[24..20] - lit(1, width: 5))
    stack_for_call_param_first <= mux((~glob_param_3[19]), (stack + cat(lit(0, width: 26), call_gate_param, lit(0, width: 1))).resize(32), (stack + cat(lit(0, width: 25), call_gate_param, lit(0, width: 2))).resize(32))
    _stack_next_16 = mux(address_stack_pop_for_call, (stack_saved - lit(4, width: 32)), mux(rd_operand_16bit, (stack_saved - lit(2, width: 32)), (stack_saved - lit(4, width: 32))))
    stack_next <= mux((address_stack_pop_for_call & (~glob_param_3[19])), (stack_saved - lit(2, width: 32)), _stack_next_16)
    _stack_offset_17 = mux(address_stack_for_iret_to_v86, stack_for_iret_to_v86, mux(address_stack_for_call_param_first, stack_for_call_param_first, stack_saved))
    _stack_offset_18 = mux(address_stack_for_iret_third, stack_for_iret_third, mux(address_stack_for_iret_last, stack, _stack_offset_17))
    _stack_offset_19 = mux(address_stack_for_iret_first, stack_for_iret_first, mux(address_stack_for_iret_second, stack_for_iret_second, _stack_offset_18))
    stack_offset <= mux(address_stack_for_ret_first, stack_for_ret_first, mux(address_stack_for_ret_second, stack_for_ret_second, _stack_offset_19))
    xlat_offset <= (ebx + cat(lit(0, width: 24), eax[7..0])).resize(32)
    ebp_for_leave_offset <= mux(ss_cache[54], ebp, cat(lit(0, width: 16), ebp[15..0]))
    address_bits_transform_reg <= case_expr(rd_modregrm_reg, {
      0 => eax,
      1 => ecx,
      2 => edx,
      3 => ebx,
      4 => esp,
      5 => ebp,
      6 => esi
    }, default: edi, width: 32)
    _address_bits_transform_sum_20 = cat(
      address_bits_transform_reg[31].replicate(3), address_bits_transform_reg[31..5],
      lit(0, width: 2)
    )
    _address_bits_transform_sum_21 = cat(
      address_bits_transform_reg[15].replicate(19), address_bits_transform_reg[15..4],
      lit(0, width: 1)
    )
    address_bits_transform_sum <= mux(rd_operand_32bit, (address_effective_modrm + _address_bits_transform_sum_20).resize(32), (address_effective_modrm + _address_bits_transform_sum_21).resize(32))
    ebp_for_enter_next <= mux(rd_operand_16bit, (ebp_for_enter - lit(2, width: 32)), (ebp_for_enter - lit(4, width: 32)))
    ebp_for_enter_offset <= mux(ss_cache[54], ebp_for_enter_next, cat(lit(0, width: 16), ebp_for_enter_next[15..0]))
    esp_for_enter_next <= (esp - cat(lit(0, width: 16), rd_decoder[23..8]))
    esp_for_enter_offset <= mux(ss_cache[54], esp_for_enter_next, cat(lit(0, width: 16), esp_for_enter_next[15..0]))
    ea_buffer_sum <= mux((rd_operand_16bit | address_ea_buffer_plus_2), (rd_address_effective + lit(2, width: 32)).resize(32), (rd_address_effective + lit(4, width: 32)).resize(32))
    ea_buffer_next <= mux(rd_address_16bit, cat(lit(0, width: 16), ea_buffer_sum[15..0]), ea_buffer_sum)
    __unused_ok_22 = cat(
      lit(0, width: 1), ss_cache[63..55], ss_cache[53..0], glob_param_3[31..25], glob_param_3[18..0],
      rd_decoder[87..56], rd_decoder[7..1], address_bits_transform_reg[3..0], lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_22)
  end
end
