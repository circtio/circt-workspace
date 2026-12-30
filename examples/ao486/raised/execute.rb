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

# ao486/pipeline/execute.v:29 (fixed configuration)
class Execute < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "execute"
  end

  input :clk
  input :rst_n
  input :exe_reset
  input :eax, width: 32
  input :ecx, width: 32
  input :edx, width: 32
  input :ebp, width: 32
  input :esp, width: 32
  input :cs_cache, width: 64
  input :tr_cache, width: 64
  input :ss_cache, width: 64
  input :es, width: 16
  input :cs, width: 16
  input :ss, width: 16
  input :ds, width: 16
  input :fs, width: 16
  input :gs, width: 16
  input :ldtr, width: 16
  input :tr, width: 16
  input :cr2, width: 32
  input :cr3, width: 32
  input :dr0, width: 32
  input :dr1, width: 32
  input :dr2, width: 32
  input :dr3, width: 32
  input :dr6_bt
  input :dr6_bs
  input :dr6_bd
  input :dr6_b12
  input :dr6_breakpoints, width: 4
  input :dr7, width: 32
  input :cpl, width: 2
  input :real_mode
  input :v8086_mode
  input :protected_mode
  input :idflag
  input :acflag
  input :vmflag
  input :rflag
  input :ntflag
  input :iopl, width: 2
  input :oflag
  input :dflag
  input :iflag
  input :tflag
  input :sflag
  input :zflag
  input :aflag
  input :pflag
  input :cflag
  input :cr0_pg
  input :cr0_cd
  input :cr0_nw
  input :cr0_am
  input :cr0_wp
  input :cr0_ne
  input :cr0_ts
  input :cr0_em
  input :cr0_mp
  input :cr0_pe
  input :idtr_limit, width: 16
  input :idtr_base, width: 32
  input :gdtr_limit, width: 16
  input :gdtr_base, width: 32
  input :exc_push_error
  input :exc_error_code, width: 16
  input :exc_soft_int_ib
  input :exc_soft_int
  input :exc_vector, width: 8
  output :tlbcheck_do
  input :tlbcheck_done
  input :tlbcheck_page_fault
  output :tlbcheck_address, width: 32
  output :tlbcheck_rw
  output :tlbflushsingle_do
  input :tlbflushsingle_done
  output :tlbflushsingle_address, width: 32
  output :invdcode_do
  input :invdcode_done
  output :invddata_do
  input :invddata_done
  output :wbinvddata_do
  input :wbinvddata_done
  input :wr_esp_prev, width: 32
  input :wr_stack_offset, width: 32
  input :wr_mutex, width: 11
  output :exe_is_front
  input :glob_descriptor, width: 64
  input :glob_descriptor_2, width: 64
  input :glob_param_1, width: 32
  input :glob_param_2, width: 32
  input :glob_param_3, width: 32
  input :glob_param_4, width: 32
  input :glob_param_5, width: 32
  input :wr_task_rpl, width: 2
  input :glob_desc_base, width: 32
  input :glob_desc_limit, width: 32
  input :glob_desc_2_limit, width: 32
  output :exe_glob_descriptor_set
  output :exe_glob_descriptor_value, width: 64
  output :exe_glob_descriptor_2_set
  output :exe_glob_descriptor_2_value, width: 64
  output :exe_glob_param_1_set
  output :exe_glob_param_1_value, width: 32
  output :exe_glob_param_2_set
  output :exe_glob_param_2_value, width: 32
  output :exe_glob_param_3_set
  output :exe_glob_param_3_value, width: 32
  output :dr6_bd_set
  output :task_eip, width: 32
  output :exe_buffer, width: 32
  output :exe_buffer_shifted, width: 464
  output :exe_bound_fault
  output :exe_trigger_gp_fault
  output :exe_trigger_ts_fault
  output :exe_trigger_ss_fault
  output :exe_trigger_np_fault
  output :exe_trigger_pf_fault
  output :exe_trigger_db_fault
  output :exe_trigger_nm_fault
  output :exe_load_seg_gp_fault
  output :exe_load_seg_ss_fault
  output :exe_load_seg_np_fault
  output :exe_div_exception
  output :exe_error_code, width: 16
  output :exe_eip, width: 32
  output :exe_consumed, width: 4
  output :exe_busy
  input :rd_ready
  input :rd_decoder, width: 88
  input :rd_eip, width: 32
  input :rd_operand_32bit
  input :rd_address_32bit
  input :rd_prefix_group_1_rep, width: 2
  input :rd_prefix_group_1_lock
  input :rd_prefix_2byte
  input :rd_consumed, width: 4
  input :rd_is_8bit
  input :rd_cmd, width: 7
  input :rd_cmdex, width: 4
  input :rd_modregrm_imm, width: 32
  input :rd_mutex_next, width: 11
  input :rd_dst_is_reg
  input :rd_dst_is_rm
  input :rd_dst_is_memory
  input :rd_dst_is_eax
  input :rd_dst_is_edx_eax
  input :rd_dst_is_implicit_reg
  input :rd_extra_wire, width: 32
  input :rd_linear, width: 32
  input :rd_debug_read, width: 4
  input :src_wire, width: 32
  input :dst_wire, width: 32
  input :rd_address_effective, width: 32
  input :wr_busy
  output :exe_ready
  output :exe_decoder, width: 40
  output :exe_eip_final, width: 32
  output :exe_operand_32bit
  output :exe_address_32bit
  output :exe_prefix_group_1_rep, width: 2
  output :exe_prefix_group_1_lock
  output :exe_consumed_final, width: 4
  output :exe_is_8bit_final
  output :exe_cmd, width: 7
  output :exe_cmdex, width: 4
  output :exe_mutex, width: 11
  output :exe_dst_is_reg
  output :exe_dst_is_rm
  output :exe_dst_is_memory
  output :exe_dst_is_eax
  output :exe_dst_is_edx_eax
  output :exe_dst_is_implicit_reg
  output :exe_linear, width: 32
  output :exe_debug_read, width: 4
  output :exe_result, width: 32
  output :exe_result2, width: 32
  output :exe_result_push, width: 32
  output :exe_result_signals, width: 5
  output :exe_arith_index, width: 4
  output :exe_arith_sub_carry
  output :exe_arith_add_carry
  output :exe_arith_adc_carry
  output :exe_arith_sbb_carry
  output :src_final, width: 32
  output :dst_final, width: 32
  output :exe_mult_overflow
  output :exe_stack_offset, width: 32

  wire :tr_base, width: 32
  wire :tr_limit, width: 32
  wire :cs_limit, width: 32
  wire :e_load
  wire :exe_operand_16bit
  wire :exe_address_16bit
  wire :exe_mutex_current, width: 11
  wire :exe_modregrm_reg, width: 3
  wire :exe_waiting
  wire :exe_is_8bit_clear
  wire :exe_cmpxchg_switch
  wire :exe_task_switch_finished
  wire :exe_eip_from_glob_param_2
  wire :exe_eip_from_glob_param_2_16bit
  wire :rd_eip_next_sum, width: 32
  wire :exe_eip_next_sum, width: 32
  wire :exe_is_8bit
  wire :exe_modregrm_imm, width: 8
  wire :exe_extra, width: 32
  wire :src, width: 32
  wire :dst, width: 32
  wire :exe_address_effective, width: 32
  wire :exe_prefix_2byte
  wire :exe_branch
  wire :exe_branch_eip, width: 32
  wire :offset_ret_far_se
  wire :offset_new_stack
  wire :offset_new_stack_minus
  wire :offset_new_stack_continue
  wire :offset_leave
  wire :offset_pop
  wire :offset_enter_last
  wire :offset_ret
  wire :offset_iret_glob_param_4
  wire :offset_iret
  wire :offset_ret_imm
  wire :offset_esp
  wire :offset_call
  wire :offset_call_keep
  wire :offset_call_int_same_first
  wire :offset_call_int_same_next
  wire :offset_int_real
  wire :offset_int_real_next
  wire :offset_task
  wire :exe_enter_offset, width: 32
  wire :e_shift_no_write
  wire :e_shift_oszapc_update
  wire :e_shift_cf_of_update
  wire :e_shift_oflag
  wire :e_shift_cflag
  wire :e_shift_result, width: 32
  wire :mult_result, width: 66
  wire :mult_busy
  wire :div_busy
  wire :div_result_quotient, width: 32
  wire :div_result_remainder, width: 32
  wire :_unused_ok

  instance :execute_offset_inst, ExecuteOffset
  port :exe_operand_16bit => [:execute_offset_inst, :exe_operand_16bit]
  port :exe_decoder => [:execute_offset_inst, :exe_decoder]
  port :ebp => [:execute_offset_inst, :ebp]
  port :esp => [:execute_offset_inst, :esp]
  port :ss_cache => [:execute_offset_inst, :ss_cache]
  port :glob_descriptor => [:execute_offset_inst, :glob_descriptor]
  port :glob_param_1 => [:execute_offset_inst, :glob_param_1]
  port :glob_param_3 => [:execute_offset_inst, :glob_param_3]
  port :glob_param_4 => [:execute_offset_inst, :glob_param_4]
  port :exe_address_effective => [:execute_offset_inst, :exe_address_effective]
  port :wr_stack_offset => [:execute_offset_inst, :wr_stack_offset]
  port :offset_ret_far_se => [:execute_offset_inst, :offset_ret_far_se]
  port :offset_new_stack => [:execute_offset_inst, :offset_new_stack]
  port :offset_new_stack_minus => [:execute_offset_inst, :offset_new_stack_minus]
  port :offset_new_stack_continue => [:execute_offset_inst, :offset_new_stack_continue]
  port :offset_leave => [:execute_offset_inst, :offset_leave]
  port :offset_pop => [:execute_offset_inst, :offset_pop]
  port :offset_enter_last => [:execute_offset_inst, :offset_enter_last]
  port :offset_ret => [:execute_offset_inst, :offset_ret]
  port :offset_iret_glob_param_4 => [:execute_offset_inst, :offset_iret_glob_param_4]
  port :offset_iret => [:execute_offset_inst, :offset_iret]
  port :offset_ret_imm => [:execute_offset_inst, :offset_ret_imm]
  port :offset_esp => [:execute_offset_inst, :offset_esp]
  port :offset_call => [:execute_offset_inst, :offset_call]
  port :offset_call_keep => [:execute_offset_inst, :offset_call_keep]
  port :offset_call_int_same_first => [:execute_offset_inst, :offset_call_int_same_first]
  port :offset_call_int_same_next => [:execute_offset_inst, :offset_call_int_same_next]
  port :offset_int_real => [:execute_offset_inst, :offset_int_real]
  port :offset_int_real_next => [:execute_offset_inst, :offset_int_real_next]
  port :offset_task => [:execute_offset_inst, :offset_task]
  port [:execute_offset_inst, :exe_stack_offset] => :exe_stack_offset
  port [:execute_offset_inst, :exe_enter_offset] => :exe_enter_offset

  instance :execute_shift_inst, ExecuteShift
  port :exe_is_8bit => [:execute_shift_inst, :exe_is_8bit]
  port :exe_operand_16bit => [:execute_shift_inst, :exe_operand_16bit]
  port :exe_operand_32bit => [:execute_shift_inst, :exe_operand_32bit]
  port :exe_prefix_2byte => [:execute_shift_inst, :exe_prefix_2byte]
  port :exe_cmd => [:execute_shift_inst, :exe_cmd]
  port :exe_cmdex => [:execute_shift_inst, :exe_cmdex]
  port :exe_decoder => [:execute_shift_inst, :exe_decoder]
  port :exe_modregrm_imm => [:execute_shift_inst, :exe_modregrm_imm]
  port :cflag => [:execute_shift_inst, :cflag]
  port :ecx => [:execute_shift_inst, :ecx]
  port :dst => [:execute_shift_inst, :dst]
  port :src => [:execute_shift_inst, :src]
  port [:execute_shift_inst, :e_shift_no_write] => :e_shift_no_write
  port [:execute_shift_inst, :e_shift_oszapc_update] => :e_shift_oszapc_update
  port [:execute_shift_inst, :e_shift_cf_of_update] => :e_shift_cf_of_update
  port [:execute_shift_inst, :e_shift_oflag] => :e_shift_oflag
  port [:execute_shift_inst, :e_shift_cflag] => :e_shift_cflag
  port [:execute_shift_inst, :e_shift_result] => :e_shift_result

  instance :execute_multiply_inst, ExecuteMultiply
  port :clk => [:execute_multiply_inst, :clk]
  port :rst_n => [:execute_multiply_inst, :rst_n]
  port :exe_reset => [:execute_multiply_inst, :exe_reset]
  port :exe_cmd => [:execute_multiply_inst, :exe_cmd]
  port :exe_is_8bit => [:execute_multiply_inst, :exe_is_8bit]
  port :exe_operand_16bit => [:execute_multiply_inst, :exe_operand_16bit]
  port :exe_operand_32bit => [:execute_multiply_inst, :exe_operand_32bit]
  port :src => [:execute_multiply_inst, :src]
  port :dst => [:execute_multiply_inst, :dst]
  port [:execute_multiply_inst, :mult_result] => :mult_result
  port [:execute_multiply_inst, :mult_busy] => :mult_busy
  port [:execute_multiply_inst, :exe_mult_overflow] => :exe_mult_overflow

  instance :execute_divide_inst, ExecuteDivide
  port :clk => [:execute_divide_inst, :clk]
  port :rst_n => [:execute_divide_inst, :rst_n]
  port :exe_reset => [:execute_divide_inst, :exe_reset]
  port :exe_ready => [:execute_divide_inst, :exe_ready]
  port :exe_is_8bit => [:execute_divide_inst, :exe_is_8bit]
  port :exe_operand_16bit => [:execute_divide_inst, :exe_operand_16bit]
  port :exe_operand_32bit => [:execute_divide_inst, :exe_operand_32bit]
  port :exe_cmd => [:execute_divide_inst, :exe_cmd]
  port :eax => [:execute_divide_inst, :eax]
  port :edx => [:execute_divide_inst, :edx]
  port :src => [:execute_divide_inst, :src]
  port [:execute_divide_inst, :div_busy] => :div_busy
  port [:execute_divide_inst, :exe_div_exception] => :exe_div_exception
  port [:execute_divide_inst, :div_result_quotient] => :div_result_quotient
  port [:execute_divide_inst, :div_result_remainder] => :div_result_remainder

  instance :execute_commands_inst, ExecuteCommands
  port :clk => [:execute_commands_inst, :clk]
  port :rst_n => [:execute_commands_inst, :rst_n]
  port :exe_reset => [:execute_commands_inst, :exe_reset]
  port :eax => [:execute_commands_inst, :eax]
  port :ecx => [:execute_commands_inst, :ecx]
  port :edx => [:execute_commands_inst, :edx]
  port :ebp => [:execute_commands_inst, :ebp]
  port :esp => [:execute_commands_inst, :esp]
  port :tr_base => [:execute_commands_inst, :tr_base]
  port :es => [:execute_commands_inst, :es]
  port :cs => [:execute_commands_inst, :cs]
  port :ss => [:execute_commands_inst, :ss]
  port :ds => [:execute_commands_inst, :ds]
  port :fs => [:execute_commands_inst, :fs]
  port :gs => [:execute_commands_inst, :gs]
  port :ldtr => [:execute_commands_inst, :ldtr]
  port :tr => [:execute_commands_inst, :tr]
  port :cr2 => [:execute_commands_inst, :cr2]
  port :cr3 => [:execute_commands_inst, :cr3]
  port :dr0 => [:execute_commands_inst, :dr0]
  port :dr1 => [:execute_commands_inst, :dr1]
  port :dr2 => [:execute_commands_inst, :dr2]
  port :dr3 => [:execute_commands_inst, :dr3]
  port :dr6_bt => [:execute_commands_inst, :dr6_bt]
  port :dr6_bs => [:execute_commands_inst, :dr6_bs]
  port :dr6_bd => [:execute_commands_inst, :dr6_bd]
  port :dr6_b12 => [:execute_commands_inst, :dr6_b12]
  port :dr6_breakpoints => [:execute_commands_inst, :dr6_breakpoints]
  port :dr7 => [:execute_commands_inst, :dr7]
  port :cpl => [:execute_commands_inst, :cpl]
  port :real_mode => [:execute_commands_inst, :real_mode]
  port :v8086_mode => [:execute_commands_inst, :v8086_mode]
  port :protected_mode => [:execute_commands_inst, :protected_mode]
  port :idflag => [:execute_commands_inst, :idflag]
  port :acflag => [:execute_commands_inst, :acflag]
  port :vmflag => [:execute_commands_inst, :vmflag]
  port :rflag => [:execute_commands_inst, :rflag]
  port :ntflag => [:execute_commands_inst, :ntflag]
  port :iopl => [:execute_commands_inst, :iopl]
  port :oflag => [:execute_commands_inst, :oflag]
  port :dflag => [:execute_commands_inst, :dflag]
  port :iflag => [:execute_commands_inst, :iflag]
  port :tflag => [:execute_commands_inst, :tflag]
  port :sflag => [:execute_commands_inst, :sflag]
  port :zflag => [:execute_commands_inst, :zflag]
  port :aflag => [:execute_commands_inst, :aflag]
  port :pflag => [:execute_commands_inst, :pflag]
  port :cflag => [:execute_commands_inst, :cflag]
  port :cr0_pg => [:execute_commands_inst, :cr0_pg]
  port :cr0_cd => [:execute_commands_inst, :cr0_cd]
  port :cr0_nw => [:execute_commands_inst, :cr0_nw]
  port :cr0_am => [:execute_commands_inst, :cr0_am]
  port :cr0_wp => [:execute_commands_inst, :cr0_wp]
  port :cr0_ne => [:execute_commands_inst, :cr0_ne]
  port :cr0_ts => [:execute_commands_inst, :cr0_ts]
  port :cr0_em => [:execute_commands_inst, :cr0_em]
  port :cr0_mp => [:execute_commands_inst, :cr0_mp]
  port :cr0_pe => [:execute_commands_inst, :cr0_pe]
  port :cs_limit => [:execute_commands_inst, :cs_limit]
  port :tr_limit => [:execute_commands_inst, :tr_limit]
  port :tr_cache => [:execute_commands_inst, :tr_cache]
  port :ss_cache => [:execute_commands_inst, :ss_cache]
  port :idtr_limit => [:execute_commands_inst, :idtr_limit]
  port :idtr_base => [:execute_commands_inst, :idtr_base]
  port :gdtr_limit => [:execute_commands_inst, :gdtr_limit]
  port :gdtr_base => [:execute_commands_inst, :gdtr_base]
  port :exc_push_error => [:execute_commands_inst, :exc_push_error]
  port :exc_error_code => [:execute_commands_inst, :exc_error_code]
  port :exc_soft_int_ib => [:execute_commands_inst, :exc_soft_int_ib]
  port :exc_soft_int => [:execute_commands_inst, :exc_soft_int]
  port :exc_vector => [:execute_commands_inst, :exc_vector]
  port :exe_mutex_current => [:execute_commands_inst, :exe_mutex_current]
  port :exe_eip => [:execute_commands_inst, :exe_eip]
  port :exe_eip_next_sum => [:execute_commands_inst, :e_eip_next_sum]
  port :exe_extra => [:execute_commands_inst, :exe_extra]
  port :exe_linear => [:execute_commands_inst, :exe_linear]
  port :exe_cmd => [:execute_commands_inst, :exe_cmd]
  port :exe_cmdex => [:execute_commands_inst, :exe_cmdex]
  port :exe_decoder => [:execute_commands_inst, :exe_decoder]
  port :exe_modregrm_reg => [:execute_commands_inst, :exe_modregrm_reg]
  port :exe_address_effective => [:execute_commands_inst, :exe_address_effective]
  port :exe_is_8bit => [:execute_commands_inst, :exe_is_8bit]
  port :exe_operand_16bit => [:execute_commands_inst, :exe_operand_16bit]
  port :exe_operand_32bit => [:execute_commands_inst, :exe_operand_32bit]
  port :exe_address_16bit => [:execute_commands_inst, :exe_address_16bit]
  port :exe_consumed => [:execute_commands_inst, :exe_consumed]
  port :src => [:execute_commands_inst, :src]
  port :dst => [:execute_commands_inst, :dst]
  port :exe_enter_offset => [:execute_commands_inst, :exe_enter_offset]
  port :exe_ready => [:execute_commands_inst, :exe_ready]
  port :mult_busy => [:execute_commands_inst, :mult_busy]
  port :mult_result => [:execute_commands_inst, :mult_result]
  port :div_busy => [:execute_commands_inst, :div_busy]
  port :exe_div_exception => [:execute_commands_inst, :exe_div_exception]
  port :div_result_quotient => [:execute_commands_inst, :div_result_quotient]
  port :div_result_remainder => [:execute_commands_inst, :div_result_remainder]
  port :e_shift_no_write => [:execute_commands_inst, :e_shift_no_write]
  port :e_shift_oszapc_update => [:execute_commands_inst, :e_shift_oszapc_update]
  port :e_shift_cf_of_update => [:execute_commands_inst, :e_shift_cf_of_update]
  port :e_shift_oflag => [:execute_commands_inst, :e_shift_oflag]
  port :e_shift_cflag => [:execute_commands_inst, :e_shift_cflag]
  port :e_shift_result => [:execute_commands_inst, :e_shift_result]
  port [:execute_commands_inst, :tlbcheck_do] => :tlbcheck_do
  port :tlbcheck_done => [:execute_commands_inst, :tlbcheck_done]
  port :tlbcheck_page_fault => [:execute_commands_inst, :tlbcheck_page_fault]
  port [:execute_commands_inst, :tlbcheck_address] => :tlbcheck_address
  port [:execute_commands_inst, :tlbcheck_rw] => :tlbcheck_rw
  port [:execute_commands_inst, :tlbflushsingle_do] => :tlbflushsingle_do
  port :tlbflushsingle_done => [:execute_commands_inst, :tlbflushsingle_done]
  port [:execute_commands_inst, :tlbflushsingle_address] => :tlbflushsingle_address
  port [:execute_commands_inst, :invdcode_do] => :invdcode_do
  port :invdcode_done => [:execute_commands_inst, :invdcode_done]
  port [:execute_commands_inst, :invddata_do] => :invddata_do
  port :invddata_done => [:execute_commands_inst, :invddata_done]
  port [:execute_commands_inst, :wbinvddata_do] => :wbinvddata_do
  port :wbinvddata_done => [:execute_commands_inst, :wbinvddata_done]
  port :wr_task_rpl => [:execute_commands_inst, :wr_task_rpl]
  port :wr_esp_prev => [:execute_commands_inst, :wr_esp_prev]
  port :glob_descriptor => [:execute_commands_inst, :glob_descriptor]
  port :glob_descriptor_2 => [:execute_commands_inst, :glob_descriptor_2]
  port :glob_param_1 => [:execute_commands_inst, :glob_param_1]
  port :glob_param_2 => [:execute_commands_inst, :glob_param_2]
  port :glob_param_3 => [:execute_commands_inst, :glob_param_3]
  port :glob_param_5 => [:execute_commands_inst, :glob_param_5]
  port :glob_desc_base => [:execute_commands_inst, :glob_desc_base]
  port :glob_desc_limit => [:execute_commands_inst, :glob_desc_limit]
  port :glob_desc_2_limit => [:execute_commands_inst, :glob_desc_2_limit]
  port [:execute_commands_inst, :exe_glob_descriptor_set] => :exe_glob_descriptor_set
  port [:execute_commands_inst, :exe_glob_descriptor_value] => :exe_glob_descriptor_value
  port [:execute_commands_inst, :exe_glob_descriptor_2_set] => :exe_glob_descriptor_2_set
  port [:execute_commands_inst, :exe_glob_descriptor_2_value] => :exe_glob_descriptor_2_value
  port [:execute_commands_inst, :exe_glob_param_1_set] => :exe_glob_param_1_set
  port [:execute_commands_inst, :exe_glob_param_1_value] => :exe_glob_param_1_value
  port [:execute_commands_inst, :exe_glob_param_2_set] => :exe_glob_param_2_set
  port [:execute_commands_inst, :exe_glob_param_2_value] => :exe_glob_param_2_value
  port [:execute_commands_inst, :exe_glob_param_3_set] => :exe_glob_param_3_set
  port [:execute_commands_inst, :exe_glob_param_3_value] => :exe_glob_param_3_value
  port [:execute_commands_inst, :dr6_bd_set] => :dr6_bd_set
  port [:execute_commands_inst, :offset_ret_far_se] => :offset_ret_far_se
  port [:execute_commands_inst, :offset_new_stack] => :offset_new_stack
  port [:execute_commands_inst, :offset_new_stack_minus] => :offset_new_stack_minus
  port [:execute_commands_inst, :offset_new_stack_continue] => :offset_new_stack_continue
  port [:execute_commands_inst, :offset_leave] => :offset_leave
  port [:execute_commands_inst, :offset_pop] => :offset_pop
  port [:execute_commands_inst, :offset_enter_last] => :offset_enter_last
  port [:execute_commands_inst, :offset_ret] => :offset_ret
  port [:execute_commands_inst, :offset_iret_glob_param_4] => :offset_iret_glob_param_4
  port [:execute_commands_inst, :offset_iret] => :offset_iret
  port [:execute_commands_inst, :offset_ret_imm] => :offset_ret_imm
  port [:execute_commands_inst, :offset_esp] => :offset_esp
  port [:execute_commands_inst, :offset_call] => :offset_call
  port [:execute_commands_inst, :offset_call_keep] => :offset_call_keep
  port [:execute_commands_inst, :offset_call_int_same_first] => :offset_call_int_same_first
  port [:execute_commands_inst, :offset_call_int_same_next] => :offset_call_int_same_next
  port [:execute_commands_inst, :offset_int_real] => :offset_int_real
  port [:execute_commands_inst, :offset_int_real_next] => :offset_int_real_next
  port [:execute_commands_inst, :offset_task] => :offset_task
  port [:execute_commands_inst, :task_eip] => :task_eip
  port [:execute_commands_inst, :exe_waiting] => :exe_waiting
  port [:execute_commands_inst, :exe_bound_fault] => :exe_bound_fault
  port [:execute_commands_inst, :exe_trigger_gp_fault] => :exe_trigger_gp_fault
  port [:execute_commands_inst, :exe_trigger_ts_fault] => :exe_trigger_ts_fault
  port [:execute_commands_inst, :exe_trigger_ss_fault] => :exe_trigger_ss_fault
  port [:execute_commands_inst, :exe_trigger_np_fault] => :exe_trigger_np_fault
  port [:execute_commands_inst, :exe_trigger_pf_fault] => :exe_trigger_pf_fault
  port [:execute_commands_inst, :exe_trigger_db_fault] => :exe_trigger_db_fault
  port [:execute_commands_inst, :exe_trigger_nm_fault] => :exe_trigger_nm_fault
  port [:execute_commands_inst, :exe_load_seg_gp_fault] => :exe_load_seg_gp_fault
  port [:execute_commands_inst, :exe_load_seg_ss_fault] => :exe_load_seg_ss_fault
  port [:execute_commands_inst, :exe_load_seg_np_fault] => :exe_load_seg_np_fault
  port [:execute_commands_inst, :exe_error_code] => :exe_error_code
  port [:execute_commands_inst, :exe_result] => :exe_result
  port [:execute_commands_inst, :exe_result2] => :exe_result2
  port [:execute_commands_inst, :exe_result_push] => :exe_result_push
  port [:execute_commands_inst, :exe_result_signals] => :exe_result_signals
  port [:execute_commands_inst, :exe_arith_index] => :exe_arith_index
  port [:execute_commands_inst, :exe_arith_sub_carry] => :exe_arith_sub_carry
  port [:execute_commands_inst, :exe_arith_add_carry] => :exe_arith_add_carry
  port [:execute_commands_inst, :exe_arith_adc_carry] => :exe_arith_adc_carry
  port [:execute_commands_inst, :exe_arith_sbb_carry] => :exe_arith_sbb_carry
  port [:execute_commands_inst, :exe_buffer] => :exe_buffer
  port [:execute_commands_inst, :exe_buffer_shifted] => :exe_buffer_shifted
  port [:execute_commands_inst, :exe_is_8bit_clear] => :exe_is_8bit_clear
  port [:execute_commands_inst, :exe_cmpxchg_switch] => :exe_cmpxchg_switch
  port [:execute_commands_inst, :exe_task_switch_finished] => :exe_task_switch_finished
  port [:execute_commands_inst, :exe_eip_from_glob_param_2] => :exe_eip_from_glob_param_2
  port [:execute_commands_inst, :exe_eip_from_glob_param_2_16bit] => :exe_eip_from_glob_param_2_16bit
  port [:execute_commands_inst, :exe_branch] => :exe_branch
  port [:execute_commands_inst, :exe_branch_eip] => :exe_branch_eip

  sequential clock: :clk do
    exe_decoder <= mux((rst_n == lit(0, width: 1)), lit(0, width: 40), mux(e_load, rd_decoder[39..0], exe_decoder))
  end

  sequential clock: :clk do
    exe_eip <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(e_load, rd_eip, exe_eip))
  end

  sequential clock: :clk do
    exe_operand_32bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(e_load, rd_operand_32bit, exe_operand_32bit))
  end

  sequential clock: :clk do
    exe_address_32bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(e_load, rd_address_32bit, exe_address_32bit))
  end

  sequential clock: :clk do
    exe_prefix_group_1_rep <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux(e_load, rd_prefix_group_1_rep, exe_prefix_group_1_rep))
  end

  sequential clock: :clk do
    exe_prefix_group_1_lock <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(e_load, rd_prefix_group_1_lock, exe_prefix_group_1_lock))
  end

  sequential clock: :clk do
    exe_prefix_2byte <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(e_load, rd_prefix_2byte, exe_prefix_2byte))
  end

  sequential clock: :clk do
    exe_consumed <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(e_load, rd_consumed, exe_consumed))
  end

  sequential clock: :clk do
    exe_is_8bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(e_load, rd_is_8bit, exe_is_8bit))
  end

  sequential clock: :clk do
    exe_cmdex <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(e_load, rd_cmdex, exe_cmdex))
  end

  sequential clock: :clk do
    exe_modregrm_imm <= mux((rst_n == lit(0, width: 1)), lit(0, width: 8), mux(e_load, rd_modregrm_imm[7..0], exe_modregrm_imm))
  end

  sequential clock: :clk do
    exe_dst_is_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(e_load, rd_dst_is_reg, exe_dst_is_reg))
  end

  sequential clock: :clk do
    exe_dst_is_rm <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(e_load, rd_dst_is_rm, exe_dst_is_rm))
  end

  sequential clock: :clk do
    exe_dst_is_memory <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(e_load, rd_dst_is_memory, exe_dst_is_memory))
  end

  sequential clock: :clk do
    exe_dst_is_eax <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(e_load, rd_dst_is_eax, exe_dst_is_eax))
  end

  sequential clock: :clk do
    exe_dst_is_edx_eax <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(e_load, rd_dst_is_edx_eax, exe_dst_is_edx_eax))
  end

  sequential clock: :clk do
    exe_dst_is_implicit_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(e_load, rd_dst_is_implicit_reg, exe_dst_is_implicit_reg))
  end

  sequential clock: :clk do
    exe_extra <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(e_load, rd_extra_wire, exe_extra))
  end

  sequential clock: :clk do
    exe_linear <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(e_load, rd_linear, exe_linear))
  end

  sequential clock: :clk do
    exe_debug_read <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(e_load, rd_debug_read, exe_debug_read))
  end

  sequential clock: :clk do
    src <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(e_load, src_wire, src))
  end

  sequential clock: :clk do
    dst <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(e_load, dst_wire, dst))
  end

  sequential clock: :clk do
    exe_address_effective <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(e_load, rd_address_effective, exe_address_effective))
  end

  sequential clock: :clk do
    exe_eip_next_sum <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(e_load, rd_eip_next_sum, exe_eip_next_sum))
  end

  sequential clock: :clk do
    _exe_mutex_1 = mux(exe_reset, lit(0, width: 11), mux(e_load, rd_mutex_next, mux(exe_ready, lit(0, width: 11), exe_mutex)))
    exe_mutex <= mux((rst_n == lit(0, width: 1)), lit(0, width: 11), _exe_mutex_1)
  end

  sequential clock: :clk do
    _exe_cmd_2 = mux(exe_reset, lit(0, width: 7), mux(e_load, rd_cmd, mux(exe_ready, lit(0, width: 7), exe_cmd)))
    exe_cmd <= mux((rst_n == lit(0, width: 1)), lit(0, width: 7), _exe_cmd_2)
  end

  behavior do
    tr_base <= cat(tr_cache[63..56], tr_cache[39..16])
    tr_limit <= mux(tr_cache[55], cat(tr_cache[51..48], tr_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), tr_cache[51..48], tr_cache[15..0]))
    cs_limit <= mux(cs_cache[55], cat(cs_cache[51..48], cs_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), cs_cache[51..48], cs_cache[15..0]))
    exe_ready <= ((((~exe_reset) & (~exe_waiting)) & (exe_cmd != lit(0, width: 7))) & (~wr_busy))
    exe_busy <= (exe_waiting | ((exe_ready == lit(0, width: 1)) & (exe_cmd != lit(0, width: 7))))
    e_load <= rd_ready
    _rd_eip_next_sum_3 = mux((~rd_operand_32bit), (rd_eip + cat(rd_decoder[23].replicate(16), rd_decoder[23..8])).resize(32), (rd_eip + rd_decoder[39..8]).resize(32))
    rd_eip_next_sum <= mux(rd_is_8bit, (rd_eip + cat(rd_decoder[15].replicate(24), rd_decoder[15..8])).resize(32), _rd_eip_next_sum_3)
    exe_operand_16bit <= (~exe_operand_32bit)
    exe_address_16bit <= (~exe_address_32bit)
    exe_mutex_current <= wr_mutex
    exe_modregrm_reg <= exe_decoder[13..11]
    exe_is_8bit_final <= mux(exe_is_8bit_clear, lit(0, width: 1), exe_is_8bit)
    exe_is_front <= ((exe_cmd != lit(0, width: 7)) & (~exe_mutex_current[10]))
    dst_final <= mux(exe_cmpxchg_switch, eax, dst)
    src_final <= mux(exe_cmpxchg_switch, dst, src)
    exe_consumed_final <= mux(exe_task_switch_finished, glob_param_3[21..18], exe_consumed)
    _exe_eip_final_4 = mux(exe_eip_from_glob_param_2_16bit, cat(lit(0, width: 16), glob_param_2[15..0]), mux(exe_branch, exe_branch_eip, exe_eip))
    exe_eip_final <= mux((exe_eip_from_glob_param_2 & (~exe_task_switch_finished)), glob_param_2, _exe_eip_final_4)
    __unused_ok_5 = cat(
      lit(0, width: 1), cs_cache[63..56], cs_cache[54..52], cs_cache[47..16], rd_decoder[87..24],
      rd_modregrm_imm[31..8], lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_5)
  end
end
