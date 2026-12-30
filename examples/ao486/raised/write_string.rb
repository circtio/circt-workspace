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

# ao486/pipeline/write_string.v:29 (fixed configuration)
class WriteString < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "write_string"
  end

  input :wr_is_8bit
  input :wr_operand_16bit
  input :wr_address_16bit
  input :wr_address_32bit
  input :wr_prefix_group_1_rep, width: 2
  input :wr_string_gp_fault_check
  input :dflag
  input :wr_zflag_result
  input :ecx, width: 32
  input :esi, width: 32
  input :edi, width: 32
  input :es_cache, width: 64
  input :es_cache_valid
  input :es_base, width: 32
  input :es_limit, width: 32
  output :wr_esi_final, width: 32
  output :wr_edi_final, width: 32
  output :wr_ecx_final, width: 32
  output :wr_string_ignore
  output :wr_string_finish
  output :wr_string_zf_finish
  output :wr_string_es_linear, width: 32
  output :wr_string_es_fault

  wire :w_string_size, width: 32
  wire :w_esi, width: 32
  wire :w_edi, width: 32
  wire :w_ecx, width: 32
  wire :w_edi_offset, width: 32
  wire :wr_string_es_length, width: 3
  wire :wr_string_es_length_minus_1, width: 3
  wire :w_string_es_upper_limit, width: 32
  wire :w_string_es_not_fit
  wire :w_string_es_limit_overflow
  wire :w_string_es_no_write
  wire :_unused_ok

  behavior do
    w_string_size <= mux(wr_is_8bit, lit(1, width: 32), mux(wr_operand_16bit, lit(2, width: 32), lit(4, width: 32)))
    w_esi <= mux(dflag, (esi - w_string_size), (esi + w_string_size).resize(32))
    w_edi <= mux(dflag, (edi - w_string_size), (edi + w_string_size).resize(32))
    w_ecx <= (ecx - lit(1, width: 32))
    wr_esi_final <= mux(wr_address_16bit, cat(esi[31..16], w_esi[15..0]), w_esi)
    wr_edi_final <= mux(wr_address_16bit, cat(edi[31..16], w_edi[15..0]), w_edi)
    wr_ecx_final <= mux(wr_address_16bit, cat(ecx[31..16], w_ecx[15..0]), w_ecx)
    _wr_string_ignore_1 = ((wr_address_16bit & (ecx[15..0] == lit(0, width: 16))) | (wr_address_32bit & (ecx == lit(0, width: 32))))
    wr_string_ignore <= ((wr_prefix_group_1_rep != lit(0, width: 2)) & _wr_string_ignore_1)
    _wr_string_finish_2 = ((wr_address_16bit & (ecx[15..0] == lit(1, width: 16))) | (wr_address_32bit & (ecx == lit(1, width: 32))))
    wr_string_finish <= ((wr_prefix_group_1_rep != lit(0, width: 2)) & _wr_string_finish_2)
    wr_string_zf_finish <= ((wr_string_finish | ((wr_prefix_group_1_rep == lit(1, width: 2)) & wr_zflag_result)) | ((wr_prefix_group_1_rep == lit(2, width: 2)) & (~wr_zflag_result)))
    w_edi_offset <= mux(wr_address_16bit, cat(lit(0, width: 16), edi[15..0]), edi)
    wr_string_es_linear <= (es_base + w_edi_offset).resize(32)
    wr_string_es_length <= mux(wr_is_8bit, lit(1, width: 3), mux(wr_operand_16bit, lit(2, width: 3), lit(4, width: 3)))
    wr_string_es_length_minus_1 <= (wr_string_es_length - lit(1, width: 3))
    w_string_es_upper_limit <= mux(es_cache[54], lit(0xffffffff, width: 32), lit(0xffff, width: 32))
    _w_string_es_not_fit_3 = ((w_string_es_upper_limit - w_edi_offset) < cat(lit(0, width: 29), wr_string_es_length_minus_1))
    w_string_es_not_fit <= mux((es_cache[43] | (~es_cache[42])), ((es_limit - w_edi_offset) < cat(lit(0, width: 29), wr_string_es_length_minus_1)), _w_string_es_not_fit_3)
    _w_string_es_limit_overflow_4 = (((~es_cache[43]) & es_cache[42]) & (w_edi_offset.ule(es_limit) | (w_edi_offset > w_string_es_upper_limit)))
    w_string_es_limit_overflow <= (((es_cache[43] | (~es_cache[42])) & (w_edi_offset > es_limit)) | _w_string_es_limit_overflow_4)
    w_string_es_no_write <= (es_cache[43] | (~es_cache[41]))
    _wr_string_es_fault_5 = (((w_string_es_not_fit | w_string_es_limit_overflow) | (~es_cache_valid)) | w_string_es_no_write)
    wr_string_es_fault <= (((~wr_string_ignore) & wr_string_gp_fault_check) & _wr_string_es_fault_5)
    _unused_ok <= reduce_and(cat(lit(0, width: 1), es_cache[63..55], es_cache[53..44], es_cache[40..0], lit(0, width: 1)))
  end
end
