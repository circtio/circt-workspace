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

# ao486/exception.v:31 (fixed configuration)
class Exception < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "exception"
  end

  input :clk
  input :rst_n
  input :dec_gp_fault
  input :dec_ud_fault
  input :dec_pf_fault
  input :rd_seg_gp_fault
  input :rd_descriptor_gp_fault
  input :rd_seg_ss_fault
  input :rd_io_allow_fault
  input :rd_ss_esp_from_tss_fault
  input :exe_div_exception
  input :exe_trigger_gp_fault
  input :exe_trigger_ts_fault
  input :exe_trigger_ss_fault
  input :exe_trigger_np_fault
  input :exe_trigger_nm_fault
  input :exe_trigger_db_fault
  input :exe_trigger_pf_fault
  input :exe_bound_fault
  input :exe_load_seg_gp_fault
  input :exe_load_seg_ss_fault
  input :exe_load_seg_np_fault
  input :wr_debug_init
  input :wr_new_push_ss_fault
  input :wr_string_es_fault
  input :wr_push_ss_fault
  input :read_ac_fault
  input :read_page_fault
  input :write_ac_fault
  input :write_page_fault
  input :tlb_code_pf_error_code, width: 16
  input :tlb_check_pf_error_code, width: 16
  input :tlb_write_pf_error_code, width: 16
  input :tlb_read_pf_error_code, width: 16
  input :wr_int
  input :wr_int_soft_int
  input :wr_int_soft_int_ib
  input :wr_int_vector, width: 8
  input :wr_exception_external_set
  input :wr_exception_finished
  input :eip, width: 32
  input :dec_eip, width: 32
  input :rd_eip, width: 32
  input :exe_eip, width: 32
  input :wr_eip, width: 32
  input :rd_consumed, width: 4
  input :exe_consumed, width: 4
  input :wr_consumed, width: 4
  input :rd_dec_is_front
  input :rd_is_front
  input :exe_is_front
  input :wr_is_front
  input :interrupt_vector, width: 8
  output :interrupt_done
  input :wr_interrupt_possible
  input :wr_string_in_progress_final
  input :wr_is_esp_speculative
  input :real_mode
  input :rd_error_code, width: 16
  input :exe_error_code, width: 16
  input :wr_error_code, width: 16
  output :exc_dec_reset
  output :exc_micro_reset
  output :exc_rd_reset
  output :exc_exe_reset
  output :exc_wr_reset
  output :exc_restore_esp
  output :exc_set_rflag
  output :exc_debug_start
  output :exc_init
  output :exc_load
  output :exc_eip, width: 32
  output :exc_vector, width: 8
  output :exc_error_code, width: 16
  output :exc_push_error
  output :exc_soft_int
  output :exc_soft_int_ib
  output :exc_pf_read
  output :exc_pf_write
  output :exc_pf_code
  output :exc_pf_check

  wire :exception_init
  wire :exception_start
  wire :active_dec
  wire :active_rd
  wire :active_exe
  wire :active_wr
  wire :exception_eip_from_wr, width: 32
  wire :external
  wire :count, width: 2
  wire :last_type, width: 2
  wire :trap_eip, width: 32
  wire :shutdown
  wire :interrupt_load
  wire :interrupt_string_in_progress
  wire :exc_vector_full, width: 9
  wire :vector, width: 8
  wire :error_code, width: 16
  wire :push_error
  wire :class_trap
  wire :class_abort
  wire :exception_type, width: 2
  wire :shutdown_start
  wire :exc_vector_full_to_reg, width: 9
  wire :exc_error_code_to_reg, width: 16
  wire :exc_push_error_to_reg
  wire :exc_soft_int_ib_to_reg
  wire :exc_soft_int_to_reg
  wire :external_to_reg
  wire :count_to_reg, width: 2
  wire :last_type_to_reg, width: 2
  wire :exc_eip_to_reg, width: 32
  wire :shutdown_to_reg
  wire :cond_0
  wire :cond_1
  wire :cond_2
  wire :cond_3
  wire :cond_4
  wire :cond_5
  wire :cond_6
  wire :cond_7
  wire :cond_8
  wire :cond_9
  wire :cond_10
  wire :cond_11

  sequential clock: :clk do
    _exc_vector_full_1 = mux((active_dec & dec_ud_fault), lit(0x106, width: 9), mux((active_dec & dec_pf_fault), lit(0x10e, width: 9), exc_vector_full_to_reg))
    _exc_vector_full_2 = mux((active_rd & read_page_fault), lit(0x10e, width: 9), mux((active_dec & dec_gp_fault), lit(0x10d, width: 9), _exc_vector_full_1))
    _exc_vector_full_3 = mux((active_rd & rd_ss_esp_from_tss_fault), lit(0x10a, width: 9), mux((active_rd & read_ac_fault), lit(0x111, width: 9), _exc_vector_full_2))
    _exc_vector_full_4 = mux((active_rd & rd_seg_ss_fault), lit(0x10c, width: 9), mux((active_rd & rd_io_allow_fault), lit(0x10d, width: 9), _exc_vector_full_3))
    _exc_vector_full_5 = mux((active_rd & rd_seg_gp_fault), lit(0x10d, width: 9), mux((active_rd & rd_descriptor_gp_fault), lit(0x10d, width: 9), _exc_vector_full_4))
    _exc_vector_full_6 = mux((active_exe & exe_load_seg_ss_fault), lit(0x10c, width: 9), mux((active_exe & exe_load_seg_np_fault), lit(0x10b, width: 9), _exc_vector_full_5))
    _exc_vector_full_7 = mux((active_exe & exe_bound_fault), lit(0x105, width: 9), mux((active_exe & exe_load_seg_gp_fault), lit(0x10d, width: 9), _exc_vector_full_6))
    _exc_vector_full_8 = mux((active_exe & exe_trigger_db_fault), lit(0x101, width: 9), mux((active_exe & exe_trigger_pf_fault), lit(0x10e, width: 9), _exc_vector_full_7))
    _exc_vector_full_9 = mux((active_exe & exe_trigger_np_fault), lit(0x10b, width: 9), mux((active_exe & exe_trigger_nm_fault), lit(0x107, width: 9), _exc_vector_full_8))
    _exc_vector_full_10 = mux((active_exe & exe_trigger_ts_fault), lit(0x10a, width: 9), mux((active_exe & exe_trigger_ss_fault), lit(0x10c, width: 9), _exc_vector_full_9))
    _exc_vector_full_11 = mux((active_exe & exe_div_exception), lit(0x100, width: 9), mux((active_exe & exe_trigger_gp_fault), lit(0x10d, width: 9), _exc_vector_full_10))
    _exc_vector_full_12 = mux((active_wr & write_page_fault), lit(0x10e, width: 9), mux((active_wr & wr_int), cat(lit(0, width: 1), wr_int_vector), _exc_vector_full_11))
    _exc_vector_full_13 = mux((active_wr & wr_push_ss_fault), lit(0x10c, width: 9), mux((active_wr & write_ac_fault), lit(0x111, width: 9), _exc_vector_full_12))
    _exc_vector_full_14 = mux((active_wr & wr_new_push_ss_fault), lit(0x10c, width: 9), mux((active_wr & wr_string_es_fault), lit(0x10d, width: 9), _exc_vector_full_13))
    exc_vector_full <= mux((rst_n == lit(0, width: 1)), lit(0, width: 9), _exc_vector_full_14)
  end

  sequential clock: :clk do
    _exc_error_code_15 = mux((active_dec & dec_pf_fault), tlb_code_pf_error_code, mux(active_dec, lit(0, width: 16), exc_error_code_to_reg))
    _exc_error_code_16 = mux((active_rd & read_page_fault), tlb_read_pf_error_code, mux(active_rd, rd_error_code, _exc_error_code_15))
    _exc_error_code_17 = mux(active_exe, exe_error_code, mux((active_rd & read_ac_fault), lit(0, width: 16), _exc_error_code_16))
    _exc_error_code_18 = mux(active_wr, wr_error_code, mux((active_exe & exe_trigger_pf_fault), tlb_check_pf_error_code, _exc_error_code_17))
    _exc_error_code_19 = mux((active_wr & write_ac_fault), lit(0, width: 16), mux((active_wr & write_page_fault), tlb_write_pf_error_code, _exc_error_code_18))
    exc_error_code <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), _exc_error_code_19)
  end

  sequential clock: :clk do
    exc_push_error <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux((active_wr & wr_int), lit(0, width: 1), exc_push_error_to_reg))
  end

  sequential clock: :clk do
    exc_soft_int <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux((active_wr & wr_int), wr_int_soft_int, exc_soft_int_to_reg))
  end

  sequential clock: :clk do
    exc_soft_int_ib <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux((active_wr & wr_int), wr_int_soft_int_ib, exc_soft_int_ib_to_reg))
  end

  sequential clock: :clk do
    exc_load <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), (exception_start | interrupt_done))
  end

  sequential clock: :clk do
    _external_20 = mux(wr_exception_external_set, lit(1, width: 1), mux(wr_exception_finished, lit(0, width: 1), external_to_reg))
    external <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _external_20)
  end

  sequential clock: :clk do
    count <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux(wr_exception_finished, lit(0, width: 2), count_to_reg))
  end

  sequential clock: :clk do
    last_type <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), last_type_to_reg)
  end

  sequential clock: :clk do
    _exc_eip_21 = mux(active_rd, (rd_eip - cat(lit(0, width: 28), rd_consumed)), mux(active_dec, eip, exc_eip_to_reg))
    _exc_eip_22 = mux(active_wr, exception_eip_from_wr, mux(active_exe, (exe_eip - cat(lit(0, width: 28), exe_consumed)), _exc_eip_21))
    exc_eip <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), _exc_eip_22)
  end

  sequential clock: :clk do
    _trap_eip_23 = mux(active_wr, wr_eip, mux(active_exe, exe_eip, mux(active_rd, rd_eip, mux(active_dec, dec_eip, trap_eip))))
    trap_eip <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), _trap_eip_23)
  end

  sequential clock: :clk do
    shutdown <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), shutdown_to_reg)
  end

  sequential clock: :clk do
    interrupt_done <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), wr_interrupt_possible)
  end

  sequential clock: :clk do
    interrupt_load <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), interrupt_done)
  end

  sequential clock: :clk do
    _interrupt_string_in_progress_24 = mux((wr_interrupt_possible & wr_string_in_progress_final), lit(1, width: 1), mux(wr_interrupt_possible, lit(0, width: 1), interrupt_string_in_progress))
    interrupt_string_in_progress <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _interrupt_string_in_progress_24)
  end

  behavior do
    exc_vector <= exc_vector_full[7..0]
    exception_init <= exc_vector_full[8]
    exc_init <= (((exception_init | wr_interrupt_possible) | interrupt_done) | wr_debug_init)
    active_dec <= ((((dec_gp_fault | dec_ud_fault) | dec_pf_fault) & rd_dec_is_front) & (~exc_init))
    _active_rd_25 = ((((rd_seg_gp_fault | rd_descriptor_gp_fault) | rd_seg_ss_fault) | rd_io_allow_fault) | rd_ss_esp_from_tss_fault)
    active_rd <= ((((_active_rd_25 | read_ac_fault) | read_page_fault) & rd_is_front) & (~exc_init))
    _active_exe_26 = ((((exe_div_exception | exe_trigger_gp_fault) | exe_trigger_ts_fault) | exe_trigger_ss_fault) | exe_trigger_np_fault)
    _active_exe_27 = ((((_active_exe_26 | exe_trigger_nm_fault) | exe_trigger_db_fault) | exe_trigger_pf_fault) | exe_bound_fault)
    _active_exe_28 = ((((_active_exe_27 | exe_load_seg_gp_fault) | exe_load_seg_ss_fault) | exe_load_seg_np_fault) & exe_is_front)
    active_exe <= (_active_exe_28 & (~exc_init))
    _active_wr_29 = ((((wr_new_push_ss_fault | wr_string_es_fault) | wr_push_ss_fault) | write_ac_fault) | write_page_fault)
    active_wr <= (((_active_wr_29 | wr_int) & wr_is_front) & (~exc_init))
    exc_pf_read <= (active_rd & read_page_fault)
    exc_pf_write <= (active_wr & write_page_fault)
    exc_pf_code <= (active_dec & dec_pf_fault)
    exc_pf_check <= (active_exe & exe_trigger_pf_fault)
    exception_eip_from_wr <= (wr_eip - cat(lit(0, width: 28), wr_consumed))
    vector <= mux(wr_debug_init, lit(1, width: 8), exc_vector_full[7..0])
    _error_code_30 = mux(((vector != lit(14, width: 8)) & (vector != lit(8, width: 8))), cat(exc_error_code[15..1], external), exc_error_code)
    error_code <= mux(real_mode, lit(0, width: 16), _error_code_30)
    _push_error_31 = (((vector == lit(8, width: 8)) | (vector == lit(10, width: 8))) | (vector == lit(11, width: 8)))
    _push_error_32 = (((_push_error_31 | (vector == lit(12, width: 8))) | (vector == lit(13, width: 8))) | (vector == lit(14, width: 8)))
    push_error <= ((~real_mode) & (_push_error_32 | (vector == lit(17, width: 8))))
    class_trap <= ((vector == lit(3, width: 8)) | (vector == lit(4, width: 8)))
    class_abort <= (vector == lit(18, width: 8))
    _exception_type_33 = ((vector == lit(0, width: 8)) | (vector.uge(lit(10, width: 8)) & vector.ule(lit(13, width: 8))))
    _exception_type_34 = case_expr(vector, {
      8 => lit(3, width: 2),
      14 => lit(2, width: 2)
    }, default: lit(0, width: 2), width: 2)
    exception_type <= mux(_exception_type_33, lit(1, width: 2), _exception_type_34)
    shutdown_start <= ((count > lit(2, width: 2)) | ((count > lit(0, width: 2)) & (last_type == lit(3, width: 2))))
    exc_debug_start <= ((exc_load & (vector == lit(1, width: 8))) & (interrupt_load == lit(0, width: 1)))
    cond_0 <= (exception_init | wr_debug_init)
    cond_1 <= ((~class_trap) & (~class_abort))
    cond_2 <= wr_is_esp_speculative
    cond_3 <= (vector != lit(1, width: 8))
    cond_4 <= (vector == lit(1, width: 8))
    cond_5 <= (wr_debug_init & (~wr_string_in_progress_final))
    cond_6 <= (wr_debug_init & wr_string_in_progress_final)
    _cond_7_35 = (((shutdown_start == lit(0, width: 1)) & (count > lit(0, width: 2))) & (exception_type != lit(3, width: 2)))
    _cond_7_36 = (((last_type == lit(1, width: 2)) & (exception_type == lit(1, width: 2))) | ((last_type == lit(2, width: 2)) & (exception_type == lit(1, width: 2))))
    cond_7 <= (_cond_7_35 & (_cond_7_36 | ((last_type == lit(2, width: 2)) & (exception_type == lit(2, width: 2)))))
    cond_8 <= (shutdown_start == lit(0, width: 1))
    cond_9 <= shutdown_start
    cond_10 <= shutdown
    cond_11 <= interrupt_done
    exc_soft_int_to_reg <= mux(((cond_0 & (~cond_7)) & cond_8), lit(0, width: 1), mux(cond_11, lit(0, width: 1), exc_soft_int))
    exc_push_error_to_reg <= mux(((cond_0 & (~cond_7)) & cond_8), push_error, mux(cond_11, lit(0, width: 1), exc_push_error))
    count_to_reg <= mux(((cond_0 & (~cond_7)) & cond_8), (count + lit(1, width: 2)).resize(2), count)
    _exc_eip_to_reg_37 = mux(((cond_0 & cond_4) & cond_6), exception_eip_from_wr, mux(cond_11, mux(interrupt_string_in_progress, exception_eip_from_wr, wr_eip), exc_eip))
    exc_eip_to_reg <= mux((cond_0 & (~cond_1)), trap_eip, mux(((cond_0 & cond_4) & cond_5), wr_eip, _exc_eip_to_reg_37))
    external_to_reg <= mux(cond_0, lit(1, width: 1), mux(cond_11, lit(1, width: 1), external))
    last_type_to_reg <= mux(((cond_0 & (~cond_7)) & cond_8), exception_type, last_type)
    _exc_vector_full_to_reg_38 = mux((cond_0 & cond_9), cat(lit(0, width: 1), vector), mux(cond_11, cat(lit(0, width: 1), interrupt_vector), exc_vector_full))
    exc_vector_full_to_reg <= mux((cond_0 & cond_7), lit(0x108, width: 9), mux(((cond_0 & (~cond_7)) & cond_8), cat(lit(0, width: 1), vector), _exc_vector_full_to_reg_38))
    _exc_error_code_to_reg_39 = mux(((cond_0 & (~cond_7)) & cond_8), error_code, mux(cond_11, lit(0, width: 16), exc_error_code))
    exc_error_code_to_reg <= mux((cond_0 & cond_7), lit(0, width: 16), _exc_error_code_to_reg_39)
    exc_soft_int_ib_to_reg <= mux(((cond_0 & (~cond_7)) & cond_8), lit(0, width: 1), mux(cond_11, lit(0, width: 1), exc_soft_int_ib))
    shutdown_to_reg <= mux((cond_0 & cond_9), lit(1, width: 1), shutdown)
    exc_set_rflag <= ((cond_0 & cond_1) & cond_3)
    exc_dec_reset <= mux(cond_0, lit(1, width: 1), mux(cond_10, lit(1, width: 1), cond_11))
    exc_restore_esp <= ((cond_0 & cond_1) & cond_2)
    exc_micro_reset <= mux(cond_0, lit(1, width: 1), mux(cond_10, lit(1, width: 1), cond_11))
    exc_wr_reset <= mux(cond_0, lit(1, width: 1), mux(cond_10, lit(1, width: 1), cond_11))
    exc_rd_reset <= mux(cond_0, lit(1, width: 1), mux(cond_10, lit(1, width: 1), cond_11))
    exc_exe_reset <= mux(cond_0, lit(1, width: 1), mux(cond_10, lit(1, width: 1), cond_11))
    exception_start <= ((cond_0 & (~cond_7)) & cond_8)
  end
end
