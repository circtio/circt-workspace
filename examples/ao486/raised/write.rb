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

# ao486/pipeline/write.v:29 (fixed configuration)
class Write < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "write"
  end

  output :trace_wr_finished
  output :trace_wr_ready
  output :trace_wr_hlt_in_progress
  input :clk
  input :rst_n
  input :exe_reset
  input :wr_reset
  input :glob_descriptor, width: 64
  input :glob_descriptor_2, width: 64
  input :glob_desc_base, width: 32
  input :glob_desc_limit, width: 32
  input :glob_param_1, width: 32
  input :glob_param_2, width: 32
  input :glob_param_3, width: 32
  input :glob_param_4, width: 32
  input :glob_param_5, width: 32
  input :eip, width: 32
  output :gdtr_base, width: 32
  output :gdtr_limit, width: 16
  output :idtr_base, width: 32
  output :idtr_limit, width: 16
  input :exe_buffer, width: 32
  input :exe_buffer_shifted, width: 464
  input :dr6_bd_set
  input :interrupt_do
  input :exc_init
  input :exc_set_rflag
  input :exc_debug_start
  input :exc_pf_read
  input :exc_pf_write
  input :exc_pf_code
  input :exc_pf_check
  input :exc_restore_esp
  input :exc_push_error
  input :exc_eip, width: 32
  output :real_mode
  output :v8086_mode
  output :protected_mode
  output :cpl, width: 2
  output :io_allow_check_needed
  output :debug_len0, width: 3
  output :debug_len1, width: 3
  output :debug_len2, width: 3
  output :debug_len3, width: 3
  output :wr_is_front
  output :wr_interrupt_possible
  output :wr_string_in_progress_final
  output :wr_is_esp_speculative
  output :wr_mutex, width: 11
  output :wr_stack_offset, width: 32
  output :wr_esp_prev, width: 32
  output :wr_task_rpl, width: 2
  output :wr_consumed, width: 4
  output :wr_int
  output :wr_int_soft_int
  output :wr_int_soft_int_ib
  output :wr_int_vector, width: 8
  output :wr_exception_external_set
  output :wr_exception_finished
  output :wr_error_code, width: 16
  output :wr_debug_init
  output :wr_new_push_ss_fault
  output :wr_string_es_fault
  output :wr_push_ss_fault
  output :wr_eip, width: 32
  output :wr_req_reset_pr
  output :wr_req_reset_dec
  output :wr_req_reset_micro
  output :wr_req_reset_rd
  output :wr_req_reset_exe
  input :tlb_code_pf_cr2, width: 32
  input :tlb_write_pf_cr2, width: 32
  input :tlb_read_pf_cr2, width: 32
  input :tlb_check_pf_cr2, width: 32
  output :write_do
  input :write_done
  input :write_page_fault
  input :write_ac_fault
  output :write_cpl, width: 2
  output :write_address, width: 32
  output :write_length, width: 3
  output :write_lock
  output :write_rmw
  output :write_data, width: 32
  output :tlbflushall_do
  output :io_write_do
  output :io_write_address, width: 16
  output :io_write_length, width: 3
  output :io_write_data, width: 32
  input :io_write_done
  output :wr_glob_param_1_set
  output :wr_glob_param_1_value, width: 32
  output :wr_glob_param_3_set
  output :wr_glob_param_3_value, width: 32
  output :wr_glob_param_4_set
  output :wr_glob_param_4_value, width: 32
  output :eax, width: 32
  output :ebx, width: 32
  output :ecx, width: 32
  output :edx, width: 32
  output :esi, width: 32
  output :edi, width: 32
  output :ebp, width: 32
  output :esp, width: 32
  output :cr0_pe
  output :cr0_mp
  output :cr0_em
  output :cr0_ts
  output :cr0_ne
  output :cr0_wp
  output :cr0_am
  output :cr0_nw
  output :cr0_cd
  output :cr0_pg
  output :cr2, width: 32
  output :cr3, width: 32
  output :cflag
  output :pflag
  output :aflag
  output :zflag
  output :sflag
  output :oflag
  output :tflag
  output :iflag
  output :dflag
  output :iopl, width: 2
  output :ntflag
  output :rflag
  output :vmflag
  output :acflag
  output :idflag
  output :dr0, width: 32
  output :dr1, width: 32
  output :dr2, width: 32
  output :dr3, width: 32
  output :dr6_breakpoints, width: 4
  output :dr6_b12
  output :dr6_bd
  output :dr6_bs
  output :dr6_bt
  output :dr7, width: 32
  output :es, width: 16
  output :ds, width: 16
  output :ss, width: 16
  output :fs, width: 16
  output :gs, width: 16
  output :cs, width: 16
  output :ldtr, width: 16
  output :tr, width: 16
  output :es_cache, width: 64
  output :ds_cache, width: 64
  output :ss_cache, width: 64
  output :fs_cache, width: 64
  output :gs_cache, width: 64
  output :cs_cache, width: 64
  output :ldtr_cache, width: 64
  output :tr_cache, width: 64
  output :es_cache_valid
  output :ds_cache_valid
  output :ss_cache_valid
  output :fs_cache_valid
  output :gs_cache_valid
  output :cs_cache_valid
  output :ldtr_cache_valid
  output :tr_cache_valid
  output :wr_busy
  input :exe_ready
  input :exe_decoder, width: 40
  input :exe_eip_final, width: 32
  input :exe_operand_32bit
  input :exe_address_32bit
  input :exe_prefix_group_1_rep, width: 2
  input :exe_prefix_group_1_lock
  input :exe_consumed_final, width: 4
  input :exe_is_8bit_final
  input :exe_cmd, width: 7
  input :exe_cmdex, width: 4
  input :exe_mutex, width: 11
  input :exe_dst_is_reg
  input :exe_dst_is_rm
  input :exe_dst_is_memory
  input :exe_dst_is_eax
  input :exe_dst_is_edx_eax
  input :exe_dst_is_implicit_reg
  input :exe_linear, width: 32
  input :exe_debug_read, width: 4
  input :exe_result, width: 32
  input :exe_result2, width: 32
  input :exe_result_push, width: 32
  input :exe_result_signals, width: 5
  input :exe_arith_index, width: 4
  input :exe_arith_sub_carry
  input :exe_arith_add_carry
  input :exe_arith_adc_carry
  input :exe_arith_sbb_carry
  input :src_final, width: 32
  input :dst_final, width: 32
  input :exe_mult_overflow
  input :exe_stack_offset, width: 32

  wire :tr_base, width: 32
  wire :cs_base, width: 32
  wire :cs_limit, width: 32
  wire :es_base, width: 32
  wire :es_limit, width: 32
  wire :ss_base, width: 32
  wire :ss_limit, width: 32
  wire :ldtr_base, width: 32
  wire :wr_decoder, width: 16
  wire :wr_operand_32bit
  wire :wr_address_32bit
  wire :wr_prefix_group_1_rep, width: 2
  wire :wr_prefix_group_1_lock
  wire :wr_is_8bit
  wire :wr_cmd, width: 7
  wire :wr_cmdex, width: 4
  wire :wr_dst_is_reg
  wire :wr_dst_is_rm
  wire :wr_dst_is_memory
  wire :wr_dst_is_eax
  wire :wr_dst_is_edx_eax
  wire :wr_dst_is_implicit_reg
  wire :wr_linear, width: 32
  wire :result, width: 32
  wire :result2, width: 32
  wire :result_signals, width: 5
  wire :result_push, width: 32
  wire :wr_arith_index, width: 4
  wire :wr_src, width: 32
  wire :wr_dst, width: 32
  wire :wr_arith_add_carry
  wire :wr_arith_adc_carry
  wire :wr_arith_sub_carry
  wire :wr_arith_sbb_carry
  wire :wr_mult_overflow
  wire :wr_finished
  wire :wr_not_finished
  wire :wr_hlt_in_progress
  wire :wr_inhibit_interrupts_and_debug
  wire :wr_inhibit_interrupts
  wire :iflag_to_reg
  wire :wr_debug_prepare
  wire :wr_interrupt_possible_prepare
  wire :wr_clear_rflag
  wire :wr_string_in_progress
  wire :wr_string_in_progress_last
  wire :wr_first_cycle
  wire :write_stack_virtual
  wire :write_new_stack_virtual
  wire :wr_push_length_word
  wire :wr_push_length_dword
  wire :wr_push_ss_fault_check
  wire :wr_new_push_ss_fault_check
  wire :wr_make_esp_speculative
  wire :wr_make_esp_commit
  wire :wr_validate_seg_regs
  wire :wr_seg_sel, width: 16
  wire :wr_seg_cache_valid
  wire :wr_seg_rpl, width: 2
  wire :wr_seg_cache_mask, width: 64
  wire :write_seg_cache
  wire :write_seg_sel
  wire :write_seg_cache_valid
  wire :write_seg_rpl
  wire :wr_debug_trap_clear
  wire :wr_debug_task_trigger
  wire :write_rmw_virtual
  wire :write_virtual
  wire :write_rmw_system_dword
  wire :write_system_word
  wire :write_system_dword
  wire :write_system_busy_tss
  wire :write_system_touch
  wire :write_length_word
  wire :write_length_dword
  wire :wr_system_dword, width: 32
  wire :wr_system_linear, width: 32
  wire :write_regrm
  wire :write_eax
  wire :wr_regrm_word
  wire :wr_regrm_dword
  wire :wr_string_gp_fault_check
  wire :write_string_es_virtual
  wire :write_io
  wire :es_rpl, width: 2
  wire :ds_rpl, width: 2
  wire :ss_rpl, width: 2
  wire :fs_rpl, width: 2
  wire :gs_rpl, width: 2
  wire :cs_rpl, width: 2
  wire :ldtr_rpl, width: 2
  wire :tr_rpl, width: 2
  wire :eax_to_reg, width: 32
  wire :ebx_to_reg, width: 32
  wire :ecx_to_reg, width: 32
  wire :edx_to_reg, width: 32
  wire :esi_to_reg, width: 32
  wire :edi_to_reg, width: 32
  wire :ebp_to_reg, width: 32
  wire :esp_to_reg, width: 32
  wire :cr0_pe_to_reg
  wire :cr0_mp_to_reg
  wire :cr0_em_to_reg
  wire :cr0_ts_to_reg
  wire :cr0_ne_to_reg
  wire :cr0_wp_to_reg
  wire :cr0_am_to_reg
  wire :cr0_nw_to_reg
  wire :cr0_cd_to_reg
  wire :cr0_pg_to_reg
  wire :cr2_to_reg, width: 32
  wire :cr3_to_reg, width: 32
  wire :cflag_to_reg
  wire :pflag_to_reg
  wire :aflag_to_reg
  wire :zflag_to_reg
  wire :sflag_to_reg
  wire :oflag_to_reg
  wire :tflag_to_reg
  wire :dflag_to_reg
  wire :iopl_to_reg, width: 2
  wire :ntflag_to_reg
  wire :rflag_to_reg
  wire :vmflag_to_reg
  wire :acflag_to_reg
  wire :idflag_to_reg
  wire :gdtr_base_to_reg, width: 32
  wire :gdtr_limit_to_reg, width: 16
  wire :idtr_base_to_reg, width: 32
  wire :idtr_limit_to_reg, width: 16
  wire :dr0_to_reg, width: 32
  wire :dr1_to_reg, width: 32
  wire :dr2_to_reg, width: 32
  wire :dr3_to_reg, width: 32
  wire :dr6_breakpoints_to_reg, width: 4
  wire :dr6_b12_to_reg
  wire :dr6_bd_to_reg
  wire :dr6_bs_to_reg
  wire :dr6_bt_to_reg
  wire :dr7_to_reg, width: 32
  wire :es_to_reg, width: 16
  wire :ds_to_reg, width: 16
  wire :ss_to_reg, width: 16
  wire :fs_to_reg, width: 16
  wire :gs_to_reg, width: 16
  wire :cs_to_reg, width: 16
  wire :ldtr_to_reg, width: 16
  wire :tr_to_reg, width: 16
  wire :es_cache_to_reg, width: 64
  wire :ds_cache_to_reg, width: 64
  wire :ss_cache_to_reg, width: 64
  wire :fs_cache_to_reg, width: 64
  wire :gs_cache_to_reg, width: 64
  wire :cs_cache_to_reg, width: 64
  wire :ldtr_cache_to_reg, width: 64
  wire :tr_cache_to_reg, width: 64
  wire :es_cache_valid_to_reg
  wire :ds_cache_valid_to_reg
  wire :ss_cache_valid_to_reg
  wire :fs_cache_valid_to_reg
  wire :gs_cache_valid_to_reg
  wire :cs_cache_valid_to_reg
  wire :ldtr_cache_valid_to_reg
  wire :es_rpl_to_reg, width: 2
  wire :ds_rpl_to_reg, width: 2
  wire :ss_rpl_to_reg, width: 2
  wire :fs_rpl_to_reg, width: 2
  wire :gs_rpl_to_reg, width: 2
  wire :cs_rpl_to_reg, width: 2
  wire :ldtr_rpl_to_reg, width: 2
  wire :tr_rpl_to_reg, width: 2
  wire :wr_stack_esp, width: 32
  wire :wr_push_linear, width: 32
  wire :wr_new_stack_esp, width: 32
  wire :wr_new_push_linear, width: 32
  wire :wr_push_length, width: 3
  wire :wr_esi_final, width: 32
  wire :wr_edi_final, width: 32
  wire :wr_ecx_final, width: 32
  wire :wr_string_ignore
  wire :wr_zflag_result
  wire :wr_string_zf_finish
  wire :wr_string_finish
  wire :wr_ready
  wire :w_load
  wire :wr_waiting
  wire :wr_one_cycle_wait
  wire :wr_operand_16bit
  wire :wr_address_16bit
  wire :wr_modregrm_mod, width: 2
  wire :wr_modregrm_reg, width: 3
  wire :wr_modregrm_rm, width: 3
  wire :wr_descriptor_touch_offset, width: 32
  wire :wr_descriptor_busy_tss_offset, width: 32
  wire :memory_write_system
  wire :write_for_wr_ready
  wire :wr_string_es_linear, width: 32
  wire :write_io_for_wr_ready
  wire :_unused_ok
  wire :wr_debug_code_reg, width: 4
  wire :wr_debug_write_reg, width: 4
  wire :wr_debug_read_reg, width: 4
  wire :wr_debug_step_reg
  wire :wr_debug_task_reg

  instance :write_commands_inst, WriteCommands
  port :clk => [:write_commands_inst, :clk]
  port :rst_n => [:write_commands_inst, :rst_n]
  port :real_mode => [:write_commands_inst, :real_mode]
  port :v8086_mode => [:write_commands_inst, :v8086_mode]
  port :protected_mode => [:write_commands_inst, :protected_mode]
  port :cpl => [:write_commands_inst, :cpl]
  port :tr_base => [:write_commands_inst, :tr_base]
  port :eip => [:write_commands_inst, :eip]
  port :io_allow_check_needed => [:write_commands_inst, :io_allow_check_needed]
  port :exc_push_error => [:write_commands_inst, :exc_push_error]
  port :exc_eip => [:write_commands_inst, :exc_eip]
  port :glob_descriptor => [:write_commands_inst, :glob_descriptor]
  port :glob_desc_base => [:write_commands_inst, :glob_desc_base]
  port :glob_param_1 => [:write_commands_inst, :glob_param_1]
  port :glob_param_2 => [:write_commands_inst, :glob_param_2]
  port :glob_param_3 => [:write_commands_inst, :glob_param_3]
  port :glob_param_4 => [:write_commands_inst, :glob_param_4]
  port :glob_param_5 => [:write_commands_inst, :glob_param_5]
  port :wr_ready => [:write_commands_inst, :wr_ready]
  port :wr_decoder => [:write_commands_inst, :wr_decoder]
  port :wr_cmd => [:write_commands_inst, :wr_cmd]
  port :wr_cmdex => [:write_commands_inst, :wr_cmdex]
  port :wr_is_8bit => [:write_commands_inst, :wr_is_8bit]
  port :wr_address_16bit => [:write_commands_inst, :wr_address_16bit]
  port :wr_operand_16bit => [:write_commands_inst, :wr_operand_16bit]
  port :wr_operand_32bit => [:write_commands_inst, :wr_operand_32bit]
  port :wr_mult_overflow => [:write_commands_inst, :wr_mult_overflow]
  port :wr_arith_index => [:write_commands_inst, :wr_arith_index]
  port :wr_modregrm_mod => [:write_commands_inst, :wr_modregrm_mod]
  port :wr_modregrm_reg => [:write_commands_inst, :wr_modregrm_reg]
  port :wr_modregrm_rm => [:write_commands_inst, :wr_modregrm_rm]
  port :wr_dst_is_memory => [:write_commands_inst, :wr_dst_is_memory]
  port :wr_dst_is_reg => [:write_commands_inst, :wr_dst_is_reg]
  port :wr_dst_is_rm => [:write_commands_inst, :wr_dst_is_rm]
  port :wr_dst_is_implicit_reg => [:write_commands_inst, :wr_dst_is_implicit_reg]
  port :wr_dst_is_edx_eax => [:write_commands_inst, :wr_dst_is_edx_eax]
  port :wr_dst_is_eax => [:write_commands_inst, :wr_dst_is_eax]
  port :wr_arith_add_carry => [:write_commands_inst, :wr_arith_add_carry]
  port :wr_arith_adc_carry => [:write_commands_inst, :wr_arith_adc_carry]
  port :wr_arith_sbb_carry => [:write_commands_inst, :wr_arith_sbb_carry]
  port :wr_arith_sub_carry => [:write_commands_inst, :wr_arith_sub_carry]
  port :result => [:write_commands_inst, :result]
  port :result2 => [:write_commands_inst, :result2]
  port :wr_src => [:write_commands_inst, :wr_src]
  port :wr_dst => [:write_commands_inst, :wr_dst]
  port :result_signals => [:write_commands_inst, :result_signals]
  port :result_push => [:write_commands_inst, :result_push]
  port :exe_buffer => [:write_commands_inst, :exe_buffer]
  port :exe_buffer_shifted => [:write_commands_inst, :exe_buffer_shifted]
  port [:write_commands_inst, :wr_glob_param_1_set] => :wr_glob_param_1_set
  port [:write_commands_inst, :wr_glob_param_1_value] => :wr_glob_param_1_value
  port [:write_commands_inst, :wr_glob_param_3_set] => :wr_glob_param_3_set
  port [:write_commands_inst, :wr_glob_param_3_value] => :wr_glob_param_3_value
  port [:write_commands_inst, :wr_glob_param_4_set] => :wr_glob_param_4_set
  port [:write_commands_inst, :wr_glob_param_4_value] => :wr_glob_param_4_value
  port [:write_commands_inst, :wr_debug_trap_clear] => :wr_debug_trap_clear
  port [:write_commands_inst, :wr_debug_task_trigger] => :wr_debug_task_trigger
  port [:write_commands_inst, :wr_int] => :wr_int
  port [:write_commands_inst, :wr_int_soft_int] => :wr_int_soft_int
  port [:write_commands_inst, :wr_int_soft_int_ib] => :wr_int_soft_int_ib
  port [:write_commands_inst, :wr_int_vector] => :wr_int_vector
  port [:write_commands_inst, :wr_exception_external_set] => :wr_exception_external_set
  port [:write_commands_inst, :wr_exception_finished] => :wr_exception_finished
  port [:write_commands_inst, :wr_inhibit_interrupts] => :wr_inhibit_interrupts
  port [:write_commands_inst, :wr_inhibit_interrupts_and_debug] => :wr_inhibit_interrupts_and_debug
  port :write_for_wr_ready => [:write_commands_inst, :write_for_wr_ready]
  port [:write_commands_inst, :write_rmw_virtual] => :write_rmw_virtual
  port [:write_commands_inst, :write_virtual] => :write_virtual
  port [:write_commands_inst, :write_rmw_system_dword] => :write_rmw_system_dword
  port [:write_commands_inst, :write_system_word] => :write_system_word
  port [:write_commands_inst, :write_system_dword] => :write_system_dword
  port [:write_commands_inst, :write_system_busy_tss] => :write_system_busy_tss
  port [:write_commands_inst, :write_system_touch] => :write_system_touch
  port [:write_commands_inst, :write_length_word] => :write_length_word
  port [:write_commands_inst, :write_length_dword] => :write_length_dword
  port [:write_commands_inst, :wr_system_dword] => :wr_system_dword
  port [:write_commands_inst, :wr_system_linear] => :wr_system_linear
  port [:write_commands_inst, :write_regrm] => :write_regrm
  port [:write_commands_inst, :write_eax] => :write_eax
  port [:write_commands_inst, :wr_regrm_word] => :wr_regrm_word
  port [:write_commands_inst, :wr_regrm_dword] => :wr_regrm_dword
  port [:write_commands_inst, :wr_not_finished] => :wr_not_finished
  port [:write_commands_inst, :wr_hlt_in_progress] => :wr_hlt_in_progress
  port [:write_commands_inst, :wr_string_in_progress] => :wr_string_in_progress
  port [:write_commands_inst, :wr_waiting] => :wr_waiting
  port [:write_commands_inst, :wr_req_reset_pr] => :wr_req_reset_pr
  port [:write_commands_inst, :wr_req_reset_dec] => :wr_req_reset_dec
  port [:write_commands_inst, :wr_req_reset_micro] => :wr_req_reset_micro
  port [:write_commands_inst, :wr_req_reset_rd] => :wr_req_reset_rd
  port [:write_commands_inst, :wr_req_reset_exe] => :wr_req_reset_exe
  port [:write_commands_inst, :wr_zflag_result] => :wr_zflag_result
  port [:write_commands_inst, :wr_task_rpl] => :wr_task_rpl
  port [:write_commands_inst, :wr_one_cycle_wait] => :wr_one_cycle_wait
  port [:write_commands_inst, :write_stack_virtual] => :write_stack_virtual
  port [:write_commands_inst, :write_new_stack_virtual] => :write_new_stack_virtual
  port [:write_commands_inst, :wr_push_length_word] => :wr_push_length_word
  port [:write_commands_inst, :wr_push_length_dword] => :wr_push_length_dword
  port :wr_stack_esp => [:write_commands_inst, :wr_stack_esp]
  port :wr_new_stack_esp => [:write_commands_inst, :wr_new_stack_esp]
  port [:write_commands_inst, :wr_push_ss_fault_check] => :wr_push_ss_fault_check
  port :wr_push_ss_fault => [:write_commands_inst, :wr_push_ss_fault]
  port [:write_commands_inst, :wr_new_push_ss_fault_check] => :wr_new_push_ss_fault_check
  port :wr_new_push_ss_fault => [:write_commands_inst, :wr_new_push_ss_fault]
  port [:write_commands_inst, :wr_error_code] => :wr_error_code
  port [:write_commands_inst, :wr_make_esp_speculative] => :wr_make_esp_speculative
  port [:write_commands_inst, :wr_make_esp_commit] => :wr_make_esp_commit
  port :wr_string_ignore => [:write_commands_inst, :wr_string_ignore]
  port :wr_prefix_group_1_rep => [:write_commands_inst, :wr_prefix_group_1_rep]
  port :wr_string_zf_finish => [:write_commands_inst, :wr_string_zf_finish]
  port :wr_string_es_fault => [:write_commands_inst, :wr_string_es_fault]
  port :wr_string_finish => [:write_commands_inst, :wr_string_finish]
  port :wr_esi_final => [:write_commands_inst, :wr_esi_final]
  port :wr_edi_final => [:write_commands_inst, :wr_edi_final]
  port :wr_ecx_final => [:write_commands_inst, :wr_ecx_final]
  port [:write_commands_inst, :wr_string_gp_fault_check] => :wr_string_gp_fault_check
  port [:write_commands_inst, :write_string_es_virtual] => :write_string_es_virtual
  port [:write_commands_inst, :write_io] => :write_io
  port :write_io_for_wr_ready => [:write_commands_inst, :write_io_for_wr_ready]
  port [:write_commands_inst, :wr_seg_sel] => :wr_seg_sel
  port [:write_commands_inst, :wr_seg_cache_valid] => :wr_seg_cache_valid
  port [:write_commands_inst, :wr_seg_rpl] => :wr_seg_rpl
  port [:write_commands_inst, :wr_seg_cache_mask] => :wr_seg_cache_mask
  port [:write_commands_inst, :write_seg_cache] => :write_seg_cache
  port [:write_commands_inst, :write_seg_sel] => :write_seg_sel
  port [:write_commands_inst, :write_seg_cache_valid] => :write_seg_cache_valid
  port [:write_commands_inst, :write_seg_rpl] => :write_seg_rpl
  port [:write_commands_inst, :wr_validate_seg_regs] => :wr_validate_seg_regs
  port [:write_commands_inst, :tlbflushall_do] => :tlbflushall_do
  port [:write_commands_inst, :eax_to_reg] => :eax_to_reg
  port [:write_commands_inst, :ebx_to_reg] => :ebx_to_reg
  port [:write_commands_inst, :ecx_to_reg] => :ecx_to_reg
  port [:write_commands_inst, :edx_to_reg] => :edx_to_reg
  port [:write_commands_inst, :esi_to_reg] => :esi_to_reg
  port [:write_commands_inst, :edi_to_reg] => :edi_to_reg
  port [:write_commands_inst, :ebp_to_reg] => :ebp_to_reg
  port [:write_commands_inst, :esp_to_reg] => :esp_to_reg
  port [:write_commands_inst, :cr0_pe_to_reg] => :cr0_pe_to_reg
  port [:write_commands_inst, :cr0_mp_to_reg] => :cr0_mp_to_reg
  port [:write_commands_inst, :cr0_em_to_reg] => :cr0_em_to_reg
  port [:write_commands_inst, :cr0_ts_to_reg] => :cr0_ts_to_reg
  port [:write_commands_inst, :cr0_ne_to_reg] => :cr0_ne_to_reg
  port [:write_commands_inst, :cr0_wp_to_reg] => :cr0_wp_to_reg
  port [:write_commands_inst, :cr0_am_to_reg] => :cr0_am_to_reg
  port [:write_commands_inst, :cr0_nw_to_reg] => :cr0_nw_to_reg
  port [:write_commands_inst, :cr0_cd_to_reg] => :cr0_cd_to_reg
  port [:write_commands_inst, :cr0_pg_to_reg] => :cr0_pg_to_reg
  port [:write_commands_inst, :cr2_to_reg] => :cr2_to_reg
  port [:write_commands_inst, :cr3_to_reg] => :cr3_to_reg
  port [:write_commands_inst, :cflag_to_reg] => :cflag_to_reg
  port [:write_commands_inst, :pflag_to_reg] => :pflag_to_reg
  port [:write_commands_inst, :aflag_to_reg] => :aflag_to_reg
  port [:write_commands_inst, :zflag_to_reg] => :zflag_to_reg
  port [:write_commands_inst, :sflag_to_reg] => :sflag_to_reg
  port [:write_commands_inst, :oflag_to_reg] => :oflag_to_reg
  port [:write_commands_inst, :tflag_to_reg] => :tflag_to_reg
  port [:write_commands_inst, :iflag_to_reg] => :iflag_to_reg
  port [:write_commands_inst, :dflag_to_reg] => :dflag_to_reg
  port [:write_commands_inst, :iopl_to_reg] => :iopl_to_reg
  port [:write_commands_inst, :ntflag_to_reg] => :ntflag_to_reg
  port [:write_commands_inst, :rflag_to_reg] => :rflag_to_reg
  port [:write_commands_inst, :vmflag_to_reg] => :vmflag_to_reg
  port [:write_commands_inst, :acflag_to_reg] => :acflag_to_reg
  port [:write_commands_inst, :idflag_to_reg] => :idflag_to_reg
  port [:write_commands_inst, :gdtr_base_to_reg] => :gdtr_base_to_reg
  port [:write_commands_inst, :gdtr_limit_to_reg] => :gdtr_limit_to_reg
  port [:write_commands_inst, :idtr_base_to_reg] => :idtr_base_to_reg
  port [:write_commands_inst, :idtr_limit_to_reg] => :idtr_limit_to_reg
  port [:write_commands_inst, :dr0_to_reg] => :dr0_to_reg
  port [:write_commands_inst, :dr1_to_reg] => :dr1_to_reg
  port [:write_commands_inst, :dr2_to_reg] => :dr2_to_reg
  port [:write_commands_inst, :dr3_to_reg] => :dr3_to_reg
  port [:write_commands_inst, :dr6_breakpoints_to_reg] => :dr6_breakpoints_to_reg
  port [:write_commands_inst, :dr6_b12_to_reg] => :dr6_b12_to_reg
  port [:write_commands_inst, :dr6_bd_to_reg] => :dr6_bd_to_reg
  port [:write_commands_inst, :dr6_bs_to_reg] => :dr6_bs_to_reg
  port [:write_commands_inst, :dr6_bt_to_reg] => :dr6_bt_to_reg
  port [:write_commands_inst, :dr7_to_reg] => :dr7_to_reg
  port [:write_commands_inst, :es_to_reg] => :es_to_reg
  port [:write_commands_inst, :ds_to_reg] => :ds_to_reg
  port [:write_commands_inst, :ss_to_reg] => :ss_to_reg
  port [:write_commands_inst, :fs_to_reg] => :fs_to_reg
  port [:write_commands_inst, :gs_to_reg] => :gs_to_reg
  port [:write_commands_inst, :cs_to_reg] => :cs_to_reg
  port [:write_commands_inst, :ldtr_to_reg] => :ldtr_to_reg
  port [:write_commands_inst, :tr_to_reg] => :tr_to_reg
  port [:write_commands_inst, :es_cache_to_reg] => :es_cache_to_reg
  port [:write_commands_inst, :ds_cache_to_reg] => :ds_cache_to_reg
  port [:write_commands_inst, :ss_cache_to_reg] => :ss_cache_to_reg
  port [:write_commands_inst, :fs_cache_to_reg] => :fs_cache_to_reg
  port [:write_commands_inst, :gs_cache_to_reg] => :gs_cache_to_reg
  port [:write_commands_inst, :cs_cache_to_reg] => :cs_cache_to_reg
  port [:write_commands_inst, :ldtr_cache_to_reg] => :ldtr_cache_to_reg
  port [:write_commands_inst, :tr_cache_to_reg] => :tr_cache_to_reg
  port [:write_commands_inst, :es_cache_valid_to_reg] => :es_cache_valid_to_reg
  port [:write_commands_inst, :ds_cache_valid_to_reg] => :ds_cache_valid_to_reg
  port [:write_commands_inst, :ss_cache_valid_to_reg] => :ss_cache_valid_to_reg
  port [:write_commands_inst, :fs_cache_valid_to_reg] => :fs_cache_valid_to_reg
  port [:write_commands_inst, :gs_cache_valid_to_reg] => :gs_cache_valid_to_reg
  port [:write_commands_inst, :cs_cache_valid_to_reg] => :cs_cache_valid_to_reg
  port [:write_commands_inst, :ldtr_cache_valid_to_reg] => :ldtr_cache_valid_to_reg
  port [:write_commands_inst, :es_rpl_to_reg] => :es_rpl_to_reg
  port [:write_commands_inst, :ds_rpl_to_reg] => :ds_rpl_to_reg
  port [:write_commands_inst, :ss_rpl_to_reg] => :ss_rpl_to_reg
  port [:write_commands_inst, :fs_rpl_to_reg] => :fs_rpl_to_reg
  port [:write_commands_inst, :gs_rpl_to_reg] => :gs_rpl_to_reg
  port [:write_commands_inst, :cs_rpl_to_reg] => :cs_rpl_to_reg
  port [:write_commands_inst, :ldtr_rpl_to_reg] => :ldtr_rpl_to_reg
  port [:write_commands_inst, :tr_rpl_to_reg] => :tr_rpl_to_reg
  port :eax => [:write_commands_inst, :eax]
  port :ebx => [:write_commands_inst, :ebx]
  port :ecx => [:write_commands_inst, :ecx]
  port :edx => [:write_commands_inst, :edx]
  port :esi => [:write_commands_inst, :esi]
  port :edi => [:write_commands_inst, :edi]
  port :ebp => [:write_commands_inst, :ebp]
  port :esp => [:write_commands_inst, :esp]
  port :cr0_pe => [:write_commands_inst, :cr0_pe]
  port :cr0_mp => [:write_commands_inst, :cr0_mp]
  port :cr0_em => [:write_commands_inst, :cr0_em]
  port :cr0_ts => [:write_commands_inst, :cr0_ts]
  port :cr0_ne => [:write_commands_inst, :cr0_ne]
  port :cr0_wp => [:write_commands_inst, :cr0_wp]
  port :cr0_am => [:write_commands_inst, :cr0_am]
  port :cr0_nw => [:write_commands_inst, :cr0_nw]
  port :cr0_cd => [:write_commands_inst, :cr0_cd]
  port :cr0_pg => [:write_commands_inst, :cr0_pg]
  port :cr2 => [:write_commands_inst, :cr2]
  port :cr3 => [:write_commands_inst, :cr3]
  port :cflag => [:write_commands_inst, :cflag]
  port :pflag => [:write_commands_inst, :pflag]
  port :aflag => [:write_commands_inst, :aflag]
  port :zflag => [:write_commands_inst, :zflag]
  port :sflag => [:write_commands_inst, :sflag]
  port :oflag => [:write_commands_inst, :oflag]
  port :tflag => [:write_commands_inst, :tflag]
  port :iflag => [:write_commands_inst, :iflag]
  port :dflag => [:write_commands_inst, :dflag]
  port :iopl => [:write_commands_inst, :iopl]
  port :ntflag => [:write_commands_inst, :ntflag]
  port :rflag => [:write_commands_inst, :rflag]
  port :vmflag => [:write_commands_inst, :vmflag]
  port :acflag => [:write_commands_inst, :acflag]
  port :idflag => [:write_commands_inst, :idflag]
  port :gdtr_base => [:write_commands_inst, :gdtr_base]
  port :gdtr_limit => [:write_commands_inst, :gdtr_limit]
  port :idtr_base => [:write_commands_inst, :idtr_base]
  port :idtr_limit => [:write_commands_inst, :idtr_limit]
  port :dr0 => [:write_commands_inst, :dr0]
  port :dr1 => [:write_commands_inst, :dr1]
  port :dr2 => [:write_commands_inst, :dr2]
  port :dr3 => [:write_commands_inst, :dr3]
  port :dr6_breakpoints => [:write_commands_inst, :dr6_breakpoints]
  port :dr6_b12 => [:write_commands_inst, :dr6_b12]
  port :dr6_bd => [:write_commands_inst, :dr6_bd]
  port :dr6_bs => [:write_commands_inst, :dr6_bs]
  port :dr6_bt => [:write_commands_inst, :dr6_bt]
  port :dr7 => [:write_commands_inst, :dr7]
  port :es => [:write_commands_inst, :es]
  port :ds => [:write_commands_inst, :ds]
  port :ss => [:write_commands_inst, :ss]
  port :fs => [:write_commands_inst, :fs]
  port :gs => [:write_commands_inst, :gs]
  port :cs => [:write_commands_inst, :cs]
  port :ldtr => [:write_commands_inst, :ldtr]
  port :tr => [:write_commands_inst, :tr]
  port :es_cache => [:write_commands_inst, :es_cache]
  port :ds_cache => [:write_commands_inst, :ds_cache]
  port :ss_cache => [:write_commands_inst, :ss_cache]
  port :fs_cache => [:write_commands_inst, :fs_cache]
  port :gs_cache => [:write_commands_inst, :gs_cache]
  port :cs_cache => [:write_commands_inst, :cs_cache]
  port :ldtr_cache => [:write_commands_inst, :ldtr_cache]
  port :tr_cache => [:write_commands_inst, :tr_cache]
  port :es_cache_valid => [:write_commands_inst, :es_cache_valid]
  port :ds_cache_valid => [:write_commands_inst, :ds_cache_valid]
  port :ss_cache_valid => [:write_commands_inst, :ss_cache_valid]
  port :fs_cache_valid => [:write_commands_inst, :fs_cache_valid]
  port :gs_cache_valid => [:write_commands_inst, :gs_cache_valid]
  port :cs_cache_valid => [:write_commands_inst, :cs_cache_valid]
  port :ldtr_cache_valid => [:write_commands_inst, :ldtr_cache_valid]
  port :es_rpl => [:write_commands_inst, :es_rpl]
  port :ds_rpl => [:write_commands_inst, :ds_rpl]
  port :ss_rpl => [:write_commands_inst, :ss_rpl]
  port :fs_rpl => [:write_commands_inst, :fs_rpl]
  port :gs_rpl => [:write_commands_inst, :gs_rpl]
  port :cs_rpl => [:write_commands_inst, :cs_rpl]
  port :ldtr_rpl => [:write_commands_inst, :ldtr_rpl]
  port :tr_rpl => [:write_commands_inst, :tr_rpl]

  instance :write_debug_inst, WriteDebug
  port :clk => [:write_debug_inst, :clk]
  port :rst_n => [:write_debug_inst, :rst_n]
  port :dr0 => [:write_debug_inst, :dr0]
  port :dr1 => [:write_debug_inst, :dr1]
  port :dr2 => [:write_debug_inst, :dr2]
  port :dr3 => [:write_debug_inst, :dr3]
  port :dr7 => [:write_debug_inst, :dr7]
  port :debug_len0 => [:write_debug_inst, :debug_len0]
  port :debug_len1 => [:write_debug_inst, :debug_len1]
  port :debug_len2 => [:write_debug_inst, :debug_len2]
  port :debug_len3 => [:write_debug_inst, :debug_len3]
  port :rflag_to_reg => [:write_debug_inst, :rflag_to_reg]
  port :tflag_to_reg => [:write_debug_inst, :tflag_to_reg]
  port :wr_eip => [:write_debug_inst, :wr_eip]
  port :cs_base => [:write_debug_inst, :cs_base]
  port :cs_limit => [:write_debug_inst, :cs_limit]
  port :write_address => [:write_debug_inst, :write_address]
  port :write_length => [:write_debug_inst, :write_length]
  port :write_for_wr_ready => [:write_debug_inst, :write_for_wr_ready]
  port :w_load => [:write_debug_inst, :w_load]
  port :wr_finished => [:write_debug_inst, :wr_finished]
  port :wr_inhibit_interrupts_and_debug => [:write_debug_inst, :wr_inhibit_interrupts_and_debug]
  port :wr_debug_task_trigger => [:write_debug_inst, :wr_debug_task_trigger]
  port :wr_debug_trap_clear => [:write_debug_inst, :wr_debug_trap_clear]
  port :wr_string_in_progress => [:write_debug_inst, :wr_string_in_progress]
  port :exe_debug_read => [:write_debug_inst, :exe_debug_read]
  port [:write_debug_inst, :wr_debug_prepare] => :wr_debug_prepare
  port [:write_debug_inst, :wr_debug_code_reg] => :wr_debug_code_reg
  port [:write_debug_inst, :wr_debug_write_reg] => :wr_debug_write_reg
  port [:write_debug_inst, :wr_debug_read_reg] => :wr_debug_read_reg
  port [:write_debug_inst, :wr_debug_step_reg] => :wr_debug_step_reg
  port [:write_debug_inst, :wr_debug_task_reg] => :wr_debug_task_reg

  instance :write_register_inst, WriteRegister
  port :clk => [:write_register_inst, :clk]
  port :rst_n => [:write_register_inst, :rst_n]
  port :glob_descriptor => [:write_register_inst, :glob_descriptor]
  port :glob_param_1 => [:write_register_inst, :glob_param_1]
  port :wr_is_8bit => [:write_register_inst, :wr_is_8bit]
  port :wr_operand_32bit => [:write_register_inst, :wr_operand_32bit]
  port :wr_decoder => [:write_register_inst, :wr_decoder]
  port :wr_modregrm_reg => [:write_register_inst, :wr_modregrm_reg]
  port :wr_modregrm_rm => [:write_register_inst, :wr_modregrm_rm]
  port :wr_clear_rflag => [:write_register_inst, :wr_clear_rflag]
  port :wr_seg_sel => [:write_register_inst, :wr_seg_sel]
  port :wr_seg_rpl => [:write_register_inst, :wr_seg_rpl]
  port :wr_seg_cache_valid => [:write_register_inst, :wr_seg_cache_valid]
  port :write_seg_sel => [:write_register_inst, :write_seg_sel]
  port :write_seg_rpl => [:write_register_inst, :write_seg_rpl]
  port :write_seg_cache => [:write_register_inst, :write_seg_cache]
  port :write_seg_cache_valid => [:write_register_inst, :write_seg_cache_valid]
  port :wr_seg_cache_mask => [:write_register_inst, :wr_seg_cache_mask]
  port :wr_validate_seg_regs => [:write_register_inst, :wr_validate_seg_regs]
  port :write_system_touch => [:write_register_inst, :write_system_touch]
  port :write_system_busy_tss => [:write_register_inst, :write_system_busy_tss]
  port :dr6_bd_set => [:write_register_inst, :dr6_bd_set]
  port :exc_set_rflag => [:write_register_inst, :exc_set_rflag]
  port :exc_debug_start => [:write_register_inst, :exc_debug_start]
  port :exc_pf_read => [:write_register_inst, :exc_pf_read]
  port :exc_pf_write => [:write_register_inst, :exc_pf_write]
  port :exc_pf_code => [:write_register_inst, :exc_pf_code]
  port :exc_pf_check => [:write_register_inst, :exc_pf_check]
  port :exc_restore_esp => [:write_register_inst, :exc_restore_esp]
  port :wr_esp_prev => [:write_register_inst, :wr_esp_prev]
  port :tlb_code_pf_cr2 => [:write_register_inst, :tlb_code_pf_cr2]
  port :tlb_write_pf_cr2 => [:write_register_inst, :tlb_write_pf_cr2]
  port :tlb_read_pf_cr2 => [:write_register_inst, :tlb_read_pf_cr2]
  port :tlb_check_pf_cr2 => [:write_register_inst, :tlb_check_pf_cr2]
  port :wr_debug_code_reg => [:write_register_inst, :wr_debug_code_reg]
  port :wr_debug_write_reg => [:write_register_inst, :wr_debug_write_reg]
  port :wr_debug_read_reg => [:write_register_inst, :wr_debug_read_reg]
  port :wr_debug_step_reg => [:write_register_inst, :wr_debug_step_reg]
  port :wr_debug_task_reg => [:write_register_inst, :wr_debug_task_reg]
  port :write_eax => [:write_register_inst, :write_eax]
  port :write_regrm => [:write_register_inst, :write_regrm]
  port :wr_dst_is_rm => [:write_register_inst, :wr_dst_is_rm]
  port :wr_dst_is_reg => [:write_register_inst, :wr_dst_is_reg]
  port :wr_dst_is_implicit_reg => [:write_register_inst, :wr_dst_is_implicit_reg]
  port :wr_regrm_word => [:write_register_inst, :wr_regrm_word]
  port :wr_regrm_dword => [:write_register_inst, :wr_regrm_dword]
  port :result => [:write_register_inst, :result]
  port [:write_register_inst, :cpl] => :cpl
  port [:write_register_inst, :protected_mode] => :protected_mode
  port [:write_register_inst, :v8086_mode] => :v8086_mode
  port [:write_register_inst, :real_mode] => :real_mode
  port [:write_register_inst, :io_allow_check_needed] => :io_allow_check_needed
  port [:write_register_inst, :debug_len0] => :debug_len0
  port [:write_register_inst, :debug_len1] => :debug_len1
  port [:write_register_inst, :debug_len2] => :debug_len2
  port [:write_register_inst, :debug_len3] => :debug_len3
  port :eax_to_reg => [:write_register_inst, :eax_to_reg]
  port :ebx_to_reg => [:write_register_inst, :ebx_to_reg]
  port :ecx_to_reg => [:write_register_inst, :ecx_to_reg]
  port :edx_to_reg => [:write_register_inst, :edx_to_reg]
  port :esi_to_reg => [:write_register_inst, :esi_to_reg]
  port :edi_to_reg => [:write_register_inst, :edi_to_reg]
  port :ebp_to_reg => [:write_register_inst, :ebp_to_reg]
  port :esp_to_reg => [:write_register_inst, :esp_to_reg]
  port :cr0_pe_to_reg => [:write_register_inst, :cr0_pe_to_reg]
  port :cr0_mp_to_reg => [:write_register_inst, :cr0_mp_to_reg]
  port :cr0_em_to_reg => [:write_register_inst, :cr0_em_to_reg]
  port :cr0_ts_to_reg => [:write_register_inst, :cr0_ts_to_reg]
  port :cr0_ne_to_reg => [:write_register_inst, :cr0_ne_to_reg]
  port :cr0_wp_to_reg => [:write_register_inst, :cr0_wp_to_reg]
  port :cr0_am_to_reg => [:write_register_inst, :cr0_am_to_reg]
  port :cr0_nw_to_reg => [:write_register_inst, :cr0_nw_to_reg]
  port :cr0_cd_to_reg => [:write_register_inst, :cr0_cd_to_reg]
  port :cr0_pg_to_reg => [:write_register_inst, :cr0_pg_to_reg]
  port :cr2_to_reg => [:write_register_inst, :cr2_to_reg]
  port :cr3_to_reg => [:write_register_inst, :cr3_to_reg]
  port :cflag_to_reg => [:write_register_inst, :cflag_to_reg]
  port :pflag_to_reg => [:write_register_inst, :pflag_to_reg]
  port :aflag_to_reg => [:write_register_inst, :aflag_to_reg]
  port :zflag_to_reg => [:write_register_inst, :zflag_to_reg]
  port :sflag_to_reg => [:write_register_inst, :sflag_to_reg]
  port :oflag_to_reg => [:write_register_inst, :oflag_to_reg]
  port :tflag_to_reg => [:write_register_inst, :tflag_to_reg]
  port :iflag_to_reg => [:write_register_inst, :iflag_to_reg]
  port :dflag_to_reg => [:write_register_inst, :dflag_to_reg]
  port :iopl_to_reg => [:write_register_inst, :iopl_to_reg]
  port :ntflag_to_reg => [:write_register_inst, :ntflag_to_reg]
  port :rflag_to_reg => [:write_register_inst, :rflag_to_reg]
  port :vmflag_to_reg => [:write_register_inst, :vmflag_to_reg]
  port :acflag_to_reg => [:write_register_inst, :acflag_to_reg]
  port :idflag_to_reg => [:write_register_inst, :idflag_to_reg]
  port :gdtr_base_to_reg => [:write_register_inst, :gdtr_base_to_reg]
  port :gdtr_limit_to_reg => [:write_register_inst, :gdtr_limit_to_reg]
  port :idtr_base_to_reg => [:write_register_inst, :idtr_base_to_reg]
  port :idtr_limit_to_reg => [:write_register_inst, :idtr_limit_to_reg]
  port :dr0_to_reg => [:write_register_inst, :dr0_to_reg]
  port :dr1_to_reg => [:write_register_inst, :dr1_to_reg]
  port :dr2_to_reg => [:write_register_inst, :dr2_to_reg]
  port :dr3_to_reg => [:write_register_inst, :dr3_to_reg]
  port :dr6_breakpoints_to_reg => [:write_register_inst, :dr6_breakpoints_to_reg]
  port :dr6_b12_to_reg => [:write_register_inst, :dr6_b12_to_reg]
  port :dr6_bd_to_reg => [:write_register_inst, :dr6_bd_to_reg]
  port :dr6_bs_to_reg => [:write_register_inst, :dr6_bs_to_reg]
  port :dr6_bt_to_reg => [:write_register_inst, :dr6_bt_to_reg]
  port :dr7_to_reg => [:write_register_inst, :dr7_to_reg]
  port :es_to_reg => [:write_register_inst, :es_to_reg]
  port :ds_to_reg => [:write_register_inst, :ds_to_reg]
  port :ss_to_reg => [:write_register_inst, :ss_to_reg]
  port :fs_to_reg => [:write_register_inst, :fs_to_reg]
  port :gs_to_reg => [:write_register_inst, :gs_to_reg]
  port :cs_to_reg => [:write_register_inst, :cs_to_reg]
  port :ldtr_to_reg => [:write_register_inst, :ldtr_to_reg]
  port :tr_to_reg => [:write_register_inst, :tr_to_reg]
  port :es_cache_to_reg => [:write_register_inst, :es_cache_to_reg]
  port :ds_cache_to_reg => [:write_register_inst, :ds_cache_to_reg]
  port :ss_cache_to_reg => [:write_register_inst, :ss_cache_to_reg]
  port :fs_cache_to_reg => [:write_register_inst, :fs_cache_to_reg]
  port :gs_cache_to_reg => [:write_register_inst, :gs_cache_to_reg]
  port :cs_cache_to_reg => [:write_register_inst, :cs_cache_to_reg]
  port :ldtr_cache_to_reg => [:write_register_inst, :ldtr_cache_to_reg]
  port :tr_cache_to_reg => [:write_register_inst, :tr_cache_to_reg]
  port :es_cache_valid_to_reg => [:write_register_inst, :es_cache_valid_to_reg]
  port :ds_cache_valid_to_reg => [:write_register_inst, :ds_cache_valid_to_reg]
  port :ss_cache_valid_to_reg => [:write_register_inst, :ss_cache_valid_to_reg]
  port :fs_cache_valid_to_reg => [:write_register_inst, :fs_cache_valid_to_reg]
  port :gs_cache_valid_to_reg => [:write_register_inst, :gs_cache_valid_to_reg]
  port :cs_cache_valid_to_reg => [:write_register_inst, :cs_cache_valid_to_reg]
  port :ldtr_cache_valid_to_reg => [:write_register_inst, :ldtr_cache_valid_to_reg]
  port :es_rpl_to_reg => [:write_register_inst, :es_rpl_to_reg]
  port :ds_rpl_to_reg => [:write_register_inst, :ds_rpl_to_reg]
  port :ss_rpl_to_reg => [:write_register_inst, :ss_rpl_to_reg]
  port :fs_rpl_to_reg => [:write_register_inst, :fs_rpl_to_reg]
  port :gs_rpl_to_reg => [:write_register_inst, :gs_rpl_to_reg]
  port :cs_rpl_to_reg => [:write_register_inst, :cs_rpl_to_reg]
  port :ldtr_rpl_to_reg => [:write_register_inst, :ldtr_rpl_to_reg]
  port :tr_rpl_to_reg => [:write_register_inst, :tr_rpl_to_reg]
  port [:write_register_inst, :eax] => :eax
  port [:write_register_inst, :ebx] => :ebx
  port [:write_register_inst, :ecx] => :ecx
  port [:write_register_inst, :edx] => :edx
  port [:write_register_inst, :esi] => :esi
  port [:write_register_inst, :edi] => :edi
  port [:write_register_inst, :ebp] => :ebp
  port [:write_register_inst, :esp] => :esp
  port [:write_register_inst, :cr0_pe] => :cr0_pe
  port [:write_register_inst, :cr0_mp] => :cr0_mp
  port [:write_register_inst, :cr0_em] => :cr0_em
  port [:write_register_inst, :cr0_ts] => :cr0_ts
  port [:write_register_inst, :cr0_ne] => :cr0_ne
  port [:write_register_inst, :cr0_wp] => :cr0_wp
  port [:write_register_inst, :cr0_am] => :cr0_am
  port [:write_register_inst, :cr0_nw] => :cr0_nw
  port [:write_register_inst, :cr0_cd] => :cr0_cd
  port [:write_register_inst, :cr0_pg] => :cr0_pg
  port [:write_register_inst, :cr2] => :cr2
  port [:write_register_inst, :cr3] => :cr3
  port [:write_register_inst, :cflag] => :cflag
  port [:write_register_inst, :pflag] => :pflag
  port [:write_register_inst, :aflag] => :aflag
  port [:write_register_inst, :zflag] => :zflag
  port [:write_register_inst, :sflag] => :sflag
  port [:write_register_inst, :oflag] => :oflag
  port [:write_register_inst, :tflag] => :tflag
  port [:write_register_inst, :iflag] => :iflag
  port [:write_register_inst, :dflag] => :dflag
  port [:write_register_inst, :iopl] => :iopl
  port [:write_register_inst, :ntflag] => :ntflag
  port [:write_register_inst, :rflag] => :rflag
  port [:write_register_inst, :vmflag] => :vmflag
  port [:write_register_inst, :acflag] => :acflag
  port [:write_register_inst, :idflag] => :idflag
  port [:write_register_inst, :gdtr_base] => :gdtr_base
  port [:write_register_inst, :gdtr_limit] => :gdtr_limit
  port [:write_register_inst, :idtr_base] => :idtr_base
  port [:write_register_inst, :idtr_limit] => :idtr_limit
  port [:write_register_inst, :dr0] => :dr0
  port [:write_register_inst, :dr1] => :dr1
  port [:write_register_inst, :dr2] => :dr2
  port [:write_register_inst, :dr3] => :dr3
  port [:write_register_inst, :dr6_breakpoints] => :dr6_breakpoints
  port [:write_register_inst, :dr6_b12] => :dr6_b12
  port [:write_register_inst, :dr6_bd] => :dr6_bd
  port [:write_register_inst, :dr6_bs] => :dr6_bs
  port [:write_register_inst, :dr6_bt] => :dr6_bt
  port [:write_register_inst, :dr7] => :dr7
  port [:write_register_inst, :es] => :es
  port [:write_register_inst, :ds] => :ds
  port [:write_register_inst, :ss] => :ss
  port [:write_register_inst, :fs] => :fs
  port [:write_register_inst, :gs] => :gs
  port [:write_register_inst, :cs] => :cs
  port [:write_register_inst, :ldtr] => :ldtr
  port [:write_register_inst, :tr] => :tr
  port [:write_register_inst, :es_cache] => :es_cache
  port [:write_register_inst, :ds_cache] => :ds_cache
  port [:write_register_inst, :ss_cache] => :ss_cache
  port [:write_register_inst, :fs_cache] => :fs_cache
  port [:write_register_inst, :gs_cache] => :gs_cache
  port [:write_register_inst, :cs_cache] => :cs_cache
  port [:write_register_inst, :ldtr_cache] => :ldtr_cache
  port [:write_register_inst, :tr_cache] => :tr_cache
  port [:write_register_inst, :es_cache_valid] => :es_cache_valid
  port [:write_register_inst, :ds_cache_valid] => :ds_cache_valid
  port [:write_register_inst, :ss_cache_valid] => :ss_cache_valid
  port [:write_register_inst, :fs_cache_valid] => :fs_cache_valid
  port [:write_register_inst, :gs_cache_valid] => :gs_cache_valid
  port [:write_register_inst, :cs_cache_valid] => :cs_cache_valid
  port [:write_register_inst, :ldtr_cache_valid] => :ldtr_cache_valid
  port [:write_register_inst, :tr_cache_valid] => :tr_cache_valid
  port [:write_register_inst, :es_rpl] => :es_rpl
  port [:write_register_inst, :ds_rpl] => :ds_rpl
  port [:write_register_inst, :ss_rpl] => :ss_rpl
  port [:write_register_inst, :fs_rpl] => :fs_rpl
  port [:write_register_inst, :gs_rpl] => :gs_rpl
  port [:write_register_inst, :cs_rpl] => :cs_rpl
  port [:write_register_inst, :ldtr_rpl] => :ldtr_rpl
  port [:write_register_inst, :tr_rpl] => :tr_rpl

  instance :write_stack_inst, WriteStack
  port :glob_descriptor => [:write_stack_inst, :glob_descriptor]
  port :esp => [:write_stack_inst, :esp]
  port :ss_cache => [:write_stack_inst, :ss_cache]
  port :ss_base => [:write_stack_inst, :ss_base]
  port :ss_limit => [:write_stack_inst, :ss_limit]
  port :glob_desc_base => [:write_stack_inst, :glob_desc_base]
  port :glob_desc_limit => [:write_stack_inst, :glob_desc_limit]
  port :wr_operand_16bit => [:write_stack_inst, :wr_operand_16bit]
  port :wr_stack_offset => [:write_stack_inst, :wr_stack_offset]
  port :wr_new_push_ss_fault_check => [:write_stack_inst, :wr_new_push_ss_fault_check]
  port :wr_push_length_word => [:write_stack_inst, :wr_push_length_word]
  port :wr_push_length_dword => [:write_stack_inst, :wr_push_length_dword]
  port :wr_push_ss_fault_check => [:write_stack_inst, :wr_push_ss_fault_check]
  port [:write_stack_inst, :wr_stack_esp] => :wr_stack_esp
  port [:write_stack_inst, :wr_push_linear] => :wr_push_linear
  port [:write_stack_inst, :wr_new_stack_esp] => :wr_new_stack_esp
  port [:write_stack_inst, :wr_new_push_linear] => :wr_new_push_linear
  port [:write_stack_inst, :wr_push_length] => :wr_push_length
  port [:write_stack_inst, :wr_push_ss_fault] => :wr_push_ss_fault
  port [:write_stack_inst, :wr_new_push_ss_fault] => :wr_new_push_ss_fault

  instance :write_string_inst, WriteString
  port :wr_is_8bit => [:write_string_inst, :wr_is_8bit]
  port :wr_operand_16bit => [:write_string_inst, :wr_operand_16bit]
  port :wr_address_16bit => [:write_string_inst, :wr_address_16bit]
  port :wr_address_32bit => [:write_string_inst, :wr_address_32bit]
  port :wr_prefix_group_1_rep => [:write_string_inst, :wr_prefix_group_1_rep]
  port :wr_string_gp_fault_check => [:write_string_inst, :wr_string_gp_fault_check]
  port :dflag => [:write_string_inst, :dflag]
  port :wr_zflag_result => [:write_string_inst, :wr_zflag_result]
  port :ecx => [:write_string_inst, :ecx]
  port :esi => [:write_string_inst, :esi]
  port :edi => [:write_string_inst, :edi]
  port :es_cache => [:write_string_inst, :es_cache]
  port :es_cache_valid => [:write_string_inst, :es_cache_valid]
  port :es_base => [:write_string_inst, :es_base]
  port :es_limit => [:write_string_inst, :es_limit]
  port [:write_string_inst, :wr_esi_final] => :wr_esi_final
  port [:write_string_inst, :wr_edi_final] => :wr_edi_final
  port [:write_string_inst, :wr_ecx_final] => :wr_ecx_final
  port [:write_string_inst, :wr_string_ignore] => :wr_string_ignore
  port [:write_string_inst, :wr_string_finish] => :wr_string_finish
  port [:write_string_inst, :wr_string_zf_finish] => :wr_string_zf_finish
  port [:write_string_inst, :wr_string_es_linear] => :wr_string_es_linear
  port [:write_string_inst, :wr_string_es_fault] => :wr_string_es_fault

  sequential clock: :clk do
    wr_interrupt_possible <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(wr_reset, lit(0, width: 1), wr_interrupt_possible_prepare))
  end

  sequential clock: :clk do
    wr_debug_init <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), wr_debug_prepare)
  end

  sequential clock: :clk do
    wr_string_in_progress_last <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), wr_string_in_progress)
  end

  sequential clock: :clk do
    wr_first_cycle <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(wr_reset, lit(0, width: 1), w_load))
  end

  sequential clock: :clk do
    wr_decoder <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), mux(w_load, exe_decoder[15..0], wr_decoder))
  end

  sequential clock: :clk do
    wr_eip <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_load, exe_eip_final, wr_eip))
  end

  sequential clock: :clk do
    wr_operand_32bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_operand_32bit, wr_operand_32bit))
  end

  sequential clock: :clk do
    wr_address_32bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_address_32bit, wr_address_32bit))
  end

  sequential clock: :clk do
    wr_prefix_group_1_rep <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux(w_load, exe_prefix_group_1_rep, wr_prefix_group_1_rep))
  end

  sequential clock: :clk do
    wr_prefix_group_1_lock <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_prefix_group_1_lock, wr_prefix_group_1_lock))
  end

  sequential clock: :clk do
    wr_consumed <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(w_load, exe_consumed_final, wr_consumed))
  end

  sequential clock: :clk do
    wr_is_8bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_is_8bit_final, wr_is_8bit))
  end

  sequential clock: :clk do
    wr_cmdex <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(w_load, exe_cmdex, wr_cmdex))
  end

  sequential clock: :clk do
    wr_dst_is_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_dst_is_reg, wr_dst_is_reg))
  end

  sequential clock: :clk do
    wr_dst_is_rm <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_dst_is_rm, wr_dst_is_rm))
  end

  sequential clock: :clk do
    wr_dst_is_memory <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_dst_is_memory, wr_dst_is_memory))
  end

  sequential clock: :clk do
    wr_dst_is_eax <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_dst_is_eax, wr_dst_is_eax))
  end

  sequential clock: :clk do
    wr_dst_is_edx_eax <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_dst_is_edx_eax, wr_dst_is_edx_eax))
  end

  sequential clock: :clk do
    wr_dst_is_implicit_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_dst_is_implicit_reg, wr_dst_is_implicit_reg))
  end

  sequential clock: :clk do
    wr_linear <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_load, exe_linear, wr_linear))
  end

  sequential clock: :clk do
    result <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_load, exe_result, result))
  end

  sequential clock: :clk do
    result2 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_load, exe_result2, result2))
  end

  sequential clock: :clk do
    result_push <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_load, exe_result_push, result_push))
  end

  sequential clock: :clk do
    result_signals <= mux((rst_n == lit(0, width: 1)), lit(0, width: 5), mux(w_load, exe_result_signals, result_signals))
  end

  sequential clock: :clk do
    wr_arith_index <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(w_load, exe_arith_index, wr_arith_index))
  end

  sequential clock: :clk do
    wr_src <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_load, src_final, wr_src))
  end

  sequential clock: :clk do
    wr_dst <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_load, dst_final, wr_dst))
  end

  sequential clock: :clk do
    wr_arith_sub_carry <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_arith_sub_carry, wr_arith_sub_carry))
  end

  sequential clock: :clk do
    wr_arith_add_carry <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_arith_add_carry, wr_arith_add_carry))
  end

  sequential clock: :clk do
    wr_arith_adc_carry <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_arith_adc_carry, wr_arith_adc_carry))
  end

  sequential clock: :clk do
    wr_arith_sbb_carry <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_arith_sbb_carry, wr_arith_sbb_carry))
  end

  sequential clock: :clk do
    wr_mult_overflow <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(w_load, exe_mult_overflow, wr_mult_overflow))
  end

  sequential clock: :clk do
    wr_stack_offset <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_load, exe_stack_offset, wr_stack_offset))
  end

  sequential clock: :clk do
    wr_cmd <= mux((rst_n == lit(0, width: 1)), lit(0, width: 7), mux(wr_reset, lit(0, width: 7), mux(w_load, exe_cmd, mux(wr_ready, lit(0, width: 7), wr_cmd))))
  end

  sequential clock: :clk do
    _wr_mutex_1 = mux(w_load, exe_mutex, mux((wr_ready & (~wr_interrupt_possible_prepare)), lit(0, width: 11), wr_mutex))
    wr_mutex <= mux((rst_n == lit(0, width: 1)), lit(0, width: 11), mux(wr_reset, lit(0, width: 11), _wr_mutex_1))
  end

  sequential clock: :clk do
    wr_esp_prev <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux((wr_make_esp_speculative & (~wr_is_esp_speculative)), esp, wr_esp_prev))
  end

  sequential clock: :clk do
    _wr_is_esp_speculative_2 = mux(wr_make_esp_commit, lit(0, width: 1), mux(wr_make_esp_speculative, lit(1, width: 1), wr_is_esp_speculative))
    wr_is_esp_speculative <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux((wr_reset | exe_reset), lit(0, width: 1), _wr_is_esp_speculative_2))
  end

  behavior do
    tr_base <= cat(tr_cache[63..56], tr_cache[39..16])
    cs_base <= cat(cs_cache[63..56], cs_cache[39..16])
    cs_limit <= mux(cs_cache[55], cat(cs_cache[51..48], cs_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), cs_cache[51..48], cs_cache[15..0]))
    es_base <= cat(es_cache[63..56], es_cache[39..16])
    es_limit <= mux(es_cache[55], cat(es_cache[51..48], es_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), es_cache[51..48], es_cache[15..0]))
    ss_base <= cat(ss_cache[63..56], ss_cache[39..16])
    ss_limit <= mux(ss_cache[55], cat(ss_cache[51..48], ss_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), ss_cache[51..48], ss_cache[15..0]))
    ldtr_base <= cat(ldtr_cache[63..56], ldtr_cache[39..16])
    wr_ready <= ((~wr_waiting) & (wr_cmd != lit(0, width: 7)))
    wr_busy <= ((((wr_waiting | exc_init) | wr_debug_prepare) | wr_interrupt_possible_prepare) | (wr_one_cycle_wait & wr_first_cycle))
    w_load <= exe_ready
    wr_is_front <= (wr_cmd != lit(0, width: 7))
    _wr_finished_3 = (((~wr_not_finished) | ((wr_hlt_in_progress & iflag_to_reg) & interrupt_do)) | wr_string_in_progress)
    wr_finished <= (wr_ready & _wr_finished_3)
    _wr_interrupt_possible_prepare_4 = ((interrupt_do & wr_ready) & (((~wr_not_finished) | wr_hlt_in_progress) | wr_string_in_progress))
    _wr_interrupt_possible_prepare_5 = (((_wr_interrupt_possible_prepare_4 & (~wr_debug_prepare)) & (~wr_inhibit_interrupts_and_debug)) & (~wr_inhibit_interrupts))
    wr_interrupt_possible_prepare <= (_wr_interrupt_possible_prepare_5 & iflag_to_reg)
    wr_clear_rflag <= ((((wr_finished & wr_eip.ule(cs_limit)) & (~exc_init)) & (~wr_debug_prepare)) & (~wr_interrupt_possible_prepare))
    wr_string_in_progress_final <= (wr_string_in_progress | ((wr_debug_init | wr_interrupt_possible) & wr_string_in_progress_last))
    wr_operand_16bit <= (~wr_operand_32bit)
    wr_address_16bit <= (~wr_address_32bit)
    wr_modregrm_mod <= wr_decoder[15..14]
    wr_modregrm_reg <= wr_decoder[13..11]
    wr_modregrm_rm <= wr_decoder[10..8]
    _wr_descriptor_touch_offset_6 = ((gdtr_base + cat(lit(0, width: 16), glob_param_1[15..3], lit(0, width: 3))).resize(32) + lit(5, width: 32)).resize(32)
    _wr_descriptor_touch_offset_7 = ((ldtr_base + cat(lit(0, width: 16), glob_param_1[15..3], lit(0, width: 3))).resize(32) + lit(5, width: 32)).resize(32)
    wr_descriptor_touch_offset <= mux((glob_param_1[2] == lit(0, width: 1)), _wr_descriptor_touch_offset_6, _wr_descriptor_touch_offset_7)
    wr_descriptor_busy_tss_offset <= ((gdtr_base + cat(lit(0, width: 16), glob_param_1[15..3], lit(0, width: 3))).resize(32) + lit(4, width: 32)).resize(32)
    memory_write_system <= ((((write_system_touch | write_system_busy_tss) | write_system_dword) | write_system_word) | write_rmw_system_dword)
    write_cpl <= mux(write_new_stack_virtual, glob_descriptor_2[46..45], mux(memory_write_system, lit(0, width: 2), cpl))
    write_lock <= wr_prefix_group_1_lock
    write_rmw <= (write_rmw_virtual | write_rmw_system_dword)
    _write_address_8 = mux(write_system_busy_tss, wr_descriptor_busy_tss_offset, mux((write_system_dword | write_system_word), wr_system_linear, wr_linear))
    _write_address_9 = mux(write_new_stack_virtual, wr_new_push_linear, mux(write_system_touch, wr_descriptor_touch_offset, _write_address_8))
    write_address <= mux(write_string_es_virtual, wr_string_es_linear, mux(write_stack_virtual, wr_push_linear, _write_address_9))
    _write_data_10 = mux(((write_rmw_system_dword | write_system_dword) | write_system_word), wr_system_dword, result)
    _write_data_11 = mux(write_system_touch, cat(lit(0, width: 24), glob_descriptor[47..41], lit(1, width: 1)), mux(write_system_busy_tss, (glob_descriptor[63..32] | lit(0x200, width: 32)), _write_data_10))
    write_data <= mux(((write_stack_virtual | write_string_es_virtual) | write_new_stack_virtual), result_push, _write_data_11)
    _write_length_12 = mux(write_length_dword, lit(4, width: 3), mux(wr_is_8bit, lit(1, width: 3), mux(wr_operand_16bit, lit(2, width: 3), lit(4, width: 3))))
    _write_length_13 = mux(write_system_dword, lit(4, width: 3), mux(write_system_word, lit(2, width: 3), _write_length_12))
    _write_length_14 = mux(write_length_word, lit(2, width: 3), mux(write_rmw_system_dword, lit(4, width: 3), _write_length_13))
    _write_length_15 = mux(write_system_touch, lit(1, width: 3), mux(write_system_busy_tss, lit(4, width: 3), _write_length_14))
    write_length <= mux((write_stack_virtual | write_new_stack_virtual), wr_push_length, _write_length_15)
    _write_do_16 = ((((write_rmw_virtual | write_virtual) | write_stack_virtual) | write_new_stack_virtual) | write_string_es_virtual)
    write_do <= ((((~wr_reset) & (~write_page_fault)) & (~write_ac_fault)) & (_write_do_16 | memory_write_system))
    write_for_wr_ready <= ((write_done & (~write_page_fault)) & (~write_ac_fault))
    io_write_do <= (write_io & (~io_write_done))
    io_write_address <= glob_param_1[15..0]
    io_write_length <= mux(wr_is_8bit, lit(1, width: 3), mux(wr_operand_16bit, lit(2, width: 3), lit(4, width: 3)))
    io_write_data <= result_push
    write_io_for_wr_ready <= io_write_done
    __unused_ok_17 = cat(
      lit(0, width: 1), glob_descriptor_2[63..47], glob_descriptor_2[44..0], exe_decoder[39..16],
      lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_17)
    trace_wr_finished <= wr_finished
    trace_wr_ready <= wr_ready
    trace_wr_hlt_in_progress <= wr_hlt_in_progress
  end
end
