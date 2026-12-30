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

# ao486/pipeline/read.v:29 (fixed configuration)
class Read < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "read"
  end

  input :clk
  input :rst_n
  input :rd_reset
  input :dr0, width: 32
  input :dr1, width: 32
  input :dr2, width: 32
  input :dr3, width: 32
  input :dr7, width: 32
  input :debug_len0, width: 3
  input :debug_len1, width: 3
  input :debug_len2, width: 3
  input :debug_len3, width: 3
  input :glob_descriptor, width: 64
  input :glob_param_1, width: 32
  input :glob_param_2, width: 32
  input :glob_param_3, width: 32
  input :glob_desc_limit, width: 32
  input :glob_desc_base, width: 32
  input :gdtr_limit, width: 16
  input :gdtr_base, width: 32
  input :idtr_base, width: 32
  input :es_cache_valid
  input :es_cache, width: 64
  input :cs_cache_valid
  input :cs_cache, width: 64
  input :ss_cache_valid
  input :ss_cache, width: 64
  input :ds_cache_valid
  input :ds_cache, width: 64
  input :fs_cache_valid
  input :fs_cache, width: 64
  input :gs_cache_valid
  input :gs_cache, width: 64
  input :tr_cache_valid
  input :tr_cache, width: 64
  input :tr, width: 16
  input :ldtr_cache_valid
  input :ldtr_cache, width: 64
  input :cpl, width: 2
  input :iopl, width: 2
  input :cr0_pg
  input :real_mode
  input :v8086_mode
  input :protected_mode
  input :io_allow_check_needed
  input :eax, width: 32
  input :ebx, width: 32
  input :ecx, width: 32
  input :edx, width: 32
  input :esp, width: 32
  input :ebp, width: 32
  input :esi, width: 32
  input :edi, width: 32
  input :exe_trigger_gp_fault
  input :exe_mutex, width: 11
  input :wr_mutex, width: 11
  input :wr_esp_prev, width: 32
  input :exc_vector, width: 8
  output :rd_io_allow_fault
  output :rd_error_code, width: 16
  output :rd_descriptor_gp_fault
  output :rd_seg_gp_fault
  output :rd_seg_ss_fault
  output :rd_ss_esp_from_tss_fault
  output :rd_dec_is_front
  output :rd_is_front
  output :rd_glob_descriptor_set
  output :rd_glob_descriptor_value, width: 64
  output :rd_glob_descriptor_2_set
  output :rd_glob_descriptor_2_value, width: 64
  output :rd_glob_param_1_set
  output :rd_glob_param_1_value, width: 32
  output :rd_glob_param_2_set
  output :rd_glob_param_2_value, width: 32
  output :rd_glob_param_3_set
  output :rd_glob_param_3_value, width: 32
  output :rd_glob_param_4_set
  output :rd_glob_param_4_value, width: 32
  output :rd_glob_param_5_set
  output :rd_glob_param_5_value, width: 32
  output :io_read_do
  output :io_read_address, width: 16
  output :io_read_length, width: 3
  input :io_read_data, width: 32
  input :io_read_done
  output :read_do
  input :read_done
  input :read_page_fault
  input :read_ac_fault
  output :read_cpl, width: 2
  output :read_address, width: 32
  output :read_length, width: 4
  output :read_lock
  output :read_rmw
  input :read_data, width: 64
  output :rd_busy
  input :micro_ready
  input :micro_decoder, width: 88
  input :micro_eip, width: 32
  input :micro_operand_32bit
  input :micro_address_32bit
  input :micro_prefix_group_1_rep, width: 2
  input :micro_prefix_group_1_lock
  input :micro_prefix_group_2_seg, width: 3
  input :micro_prefix_2byte
  input :micro_consumed, width: 4
  input :micro_modregrm_len, width: 3
  input :micro_is_8bit
  input :micro_cmd, width: 7
  input :micro_cmdex, width: 4
  input :exe_busy
  output :rd_ready
  output :rd_decoder, width: 88
  output :rd_eip, width: 32
  output :rd_operand_32bit
  output :rd_address_32bit
  output :rd_prefix_group_1_rep, width: 2
  output :rd_prefix_group_1_lock
  output :rd_prefix_2byte
  output :rd_consumed, width: 4
  output :rd_is_8bit
  output :rd_cmd, width: 7
  output :rd_cmdex, width: 4
  output :rd_modregrm_imm, width: 32
  output :rd_mutex_next, width: 11
  output :rd_dst_is_reg
  output :rd_dst_is_rm
  output :rd_dst_is_memory
  output :rd_dst_is_eax
  output :rd_dst_is_edx_eax
  output :rd_dst_is_implicit_reg
  output :rd_extra_wire, width: 32
  output :rd_linear, width: 32
  output :rd_debug_read, width: 4
  output :src_wire, width: 32
  output :dst_wire, width: 32
  output :rd_address_effective, width: 32

  wire :r_load
  wire :rd_modregrm_mod, width: 2
  wire :rd_modregrm_reg, width: 3
  wire :rd_modregrm_rm, width: 3
  wire :rd_sib, width: 8
  wire :rd_operand_16bit
  wire :rd_address_16bit
  wire :rd_descriptor_not_in_limits
  wire :rd_descriptor_offset, width: 32
  wire :rd_address_effective_ready_delayed
  wire :write_virtual_check_ready
  wire :memory_read_system
  wire :rd_one_mem_read
  wire :read_for_rd_ready
  wire :read_4, width: 32
  wire :read_8, width: 64
  wire :rd_io_ready
  wire :rd_one_io_read
  wire :src_reg_index, width: 3
  wire :dst_reg_index, width: 3
  wire :rd_memory_last, width: 32
  wire :rd_seg_linear, width: 32
  wire :tr_base, width: 32
  wire :ldtr_base, width: 32
  wire :tr_limit, width: 32
  wire :ldtr_limit, width: 32
  wire :rd_address_effective_ready
  wire :rd_address_effective_do
  wire :rd_mutex_busy_active
  wire :rd_mutex_busy_memory
  wire :rd_mutex_busy_eflags
  wire :rd_mutex_busy_ebp
  wire :rd_mutex_busy_esp
  wire :rd_mutex_busy_edx
  wire :rd_mutex_busy_ecx
  wire :rd_mutex_busy_eax
  wire :rd_mutex_busy_modregrm_reg
  wire :rd_mutex_busy_modregrm_rm
  wire :rd_mutex_busy_implicit_reg
  wire :rd_address_waiting
  wire :rd_system_linear, width: 32
  wire :rd_waiting
  wire :rd_req_memory
  wire :rd_req_eflags
  wire :rd_req_all
  wire :rd_req_reg
  wire :rd_req_rm
  wire :rd_req_implicit_reg
  wire :rd_req_reg_not_8bit
  wire :rd_req_edi
  wire :rd_req_esi
  wire :rd_req_ebp
  wire :rd_req_esp
  wire :rd_req_ebx
  wire :rd_req_edx_eax
  wire :rd_req_edx
  wire :rd_req_ecx
  wire :rd_req_eax
  wire :address_enter_init
  wire :address_enter
  wire :address_enter_last
  wire :address_leave
  wire :address_esi
  wire :address_edi
  wire :address_xlat_transform
  wire :address_bits_transform
  wire :address_stack_pop
  wire :address_stack_pop_speedup
  wire :address_stack_pop_next
  wire :address_stack_pop_esp_prev
  wire :address_stack_pop_for_call
  wire :address_stack_save
  wire :address_stack_add_4_to_saved
  wire :address_stack_for_ret_first
  wire :address_stack_for_ret_second
  wire :address_stack_for_iret_first
  wire :address_stack_for_iret_second
  wire :address_stack_for_iret_third
  wire :address_stack_for_iret_last
  wire :address_stack_for_iret_to_v86
  wire :address_stack_for_call_param_first
  wire :address_ea_buffer
  wire :address_ea_buffer_plus_2
  wire :address_memoffset
  wire :read_virtual
  wire :read_rmw_virtual
  wire :write_virtual_check
  wire :read_system_descriptor
  wire :read_system_word
  wire :read_system_dword
  wire :read_system_qword
  wire :read_rmw_system_dword
  wire :read_length_word
  wire :read_length_dword
  wire :rd_src_is_memory
  wire :rd_src_is_io
  wire :rd_src_is_modregrm_imm
  wire :rd_src_is_modregrm_imm_se
  wire :rd_src_is_imm
  wire :rd_src_is_imm_se
  wire :rd_src_is_1
  wire :rd_src_is_eax
  wire :rd_src_is_ecx
  wire :rd_src_is_cmdex
  wire :rd_src_is_implicit_reg
  wire :rd_src_is_rm
  wire :rd_src_is_reg
  wire :rd_dst_is_0
  wire :rd_dst_is_modregrm_imm_se
  wire :rd_dst_is_modregrm_imm
  wire :rd_dst_is_memory_last
  wire :rd_dst_is_eip
  wire :rd_modregrm_len, width: 3
  wire :rd_prefix_group_2_seg, width: 3
  wire :_unused_ok
  wire :io_read
  wire :rd_seg_gp_fault_init
  wire :rd_seg_ss_fault_init

  instance :read_segment_inst, ReadSegment
  port :es_cache => [:read_segment_inst, :es_cache]
  port :cs_cache => [:read_segment_inst, :cs_cache]
  port :ss_cache => [:read_segment_inst, :ss_cache]
  port :ds_cache => [:read_segment_inst, :ds_cache]
  port :fs_cache => [:read_segment_inst, :fs_cache]
  port :gs_cache => [:read_segment_inst, :gs_cache]
  port :tr_cache => [:read_segment_inst, :tr_cache]
  port :ldtr_cache => [:read_segment_inst, :ldtr_cache]
  port :es_cache_valid => [:read_segment_inst, :es_cache_valid]
  port :cs_cache_valid => [:read_segment_inst, :cs_cache_valid]
  port :ss_cache_valid => [:read_segment_inst, :ss_cache_valid]
  port :ds_cache_valid => [:read_segment_inst, :ds_cache_valid]
  port :fs_cache_valid => [:read_segment_inst, :fs_cache_valid]
  port :gs_cache_valid => [:read_segment_inst, :gs_cache_valid]
  port :address_stack_pop => [:read_segment_inst, :address_stack_pop]
  port :address_stack_pop_next => [:read_segment_inst, :address_stack_pop_next]
  port :address_enter_last => [:read_segment_inst, :address_enter_last]
  port :address_enter => [:read_segment_inst, :address_enter]
  port :address_leave => [:read_segment_inst, :address_leave]
  port :address_edi => [:read_segment_inst, :address_edi]
  port :read_virtual => [:read_segment_inst, :read_virtual]
  port :read_rmw_virtual => [:read_segment_inst, :read_rmw_virtual]
  port :write_virtual_check => [:read_segment_inst, :write_virtual_check]
  port :rd_address_effective => [:read_segment_inst, :rd_address_effective]
  port :rd_address_effective_ready => [:read_segment_inst, :rd_address_effective_ready]
  port :read_length => [:read_segment_inst, :read_length]
  port :rd_prefix_group_2_seg => [:read_segment_inst, :rd_prefix_group_2_seg]
  port [:read_segment_inst, :tr_base] => :tr_base
  port [:read_segment_inst, :ldtr_base] => :ldtr_base
  port [:read_segment_inst, :tr_limit] => :tr_limit
  port [:read_segment_inst, :ldtr_limit] => :ldtr_limit
  port [:read_segment_inst, :rd_seg_gp_fault_init] => :rd_seg_gp_fault_init
  port [:read_segment_inst, :rd_seg_ss_fault_init] => :rd_seg_ss_fault_init
  port [:read_segment_inst, :rd_seg_linear] => :rd_seg_linear

  instance :read_effective_address_inst, ReadEffectiveAddress
  port :clk => [:read_effective_address_inst, :clk]
  port :rst_n => [:read_effective_address_inst, :rst_n]
  port :rd_reset => [:read_effective_address_inst, :rd_reset]
  port :rd_address_effective_do => [:read_effective_address_inst, :rd_address_effective_do]
  port :rd_ready => [:read_effective_address_inst, :rd_ready]
  port :eax => [:read_effective_address_inst, :eax]
  port :ebx => [:read_effective_address_inst, :ebx]
  port :ecx => [:read_effective_address_inst, :ecx]
  port :edx => [:read_effective_address_inst, :edx]
  port :esp => [:read_effective_address_inst, :esp]
  port :ebp => [:read_effective_address_inst, :ebp]
  port :esi => [:read_effective_address_inst, :esi]
  port :edi => [:read_effective_address_inst, :edi]
  port :ss_cache => [:read_effective_address_inst, :ss_cache]
  port :glob_param_3 => [:read_effective_address_inst, :glob_param_3]
  port :wr_esp_prev => [:read_effective_address_inst, :wr_esp_prev]
  port :rd_address_16bit => [:read_effective_address_inst, :rd_address_16bit]
  port :rd_address_32bit => [:read_effective_address_inst, :rd_address_32bit]
  port :rd_operand_16bit => [:read_effective_address_inst, :rd_operand_16bit]
  port :rd_operand_32bit => [:read_effective_address_inst, :rd_operand_32bit]
  port :rd_decoder => [:read_effective_address_inst, :rd_decoder]
  port :rd_modregrm_rm => [:read_effective_address_inst, :rd_modregrm_rm]
  port :rd_modregrm_reg => [:read_effective_address_inst, :rd_modregrm_reg]
  port :rd_modregrm_mod => [:read_effective_address_inst, :rd_modregrm_mod]
  port :rd_sib => [:read_effective_address_inst, :rd_sib]
  port :address_enter_init => [:read_effective_address_inst, :address_enter_init]
  port :address_enter => [:read_effective_address_inst, :address_enter]
  port :address_enter_last => [:read_effective_address_inst, :address_enter_last]
  port :address_leave => [:read_effective_address_inst, :address_leave]
  port :address_esi => [:read_effective_address_inst, :address_esi]
  port :address_edi => [:read_effective_address_inst, :address_edi]
  port :address_xlat_transform => [:read_effective_address_inst, :address_xlat_transform]
  port :address_bits_transform => [:read_effective_address_inst, :address_bits_transform]
  port :address_stack_pop => [:read_effective_address_inst, :address_stack_pop]
  port :address_stack_pop_speedup => [:read_effective_address_inst, :address_stack_pop_speedup]
  port :address_stack_pop_next => [:read_effective_address_inst, :address_stack_pop_next]
  port :address_stack_pop_esp_prev => [:read_effective_address_inst, :address_stack_pop_esp_prev]
  port :address_stack_pop_for_call => [:read_effective_address_inst, :address_stack_pop_for_call]
  port :address_stack_save => [:read_effective_address_inst, :address_stack_save]
  port :address_stack_add_4_to_saved => [:read_effective_address_inst, :address_stack_add_4_to_saved]
  port :address_stack_for_ret_first => [:read_effective_address_inst, :address_stack_for_ret_first]
  port :address_stack_for_ret_second => [:read_effective_address_inst, :address_stack_for_ret_second]
  port :address_stack_for_iret_first => [:read_effective_address_inst, :address_stack_for_iret_first]
  port :address_stack_for_iret_second => [:read_effective_address_inst, :address_stack_for_iret_second]
  port :address_stack_for_iret_third => [:read_effective_address_inst, :address_stack_for_iret_third]
  port :address_stack_for_iret_last => [:read_effective_address_inst, :address_stack_for_iret_last]
  port :address_stack_for_iret_to_v86 => [:read_effective_address_inst, :address_stack_for_iret_to_v86]
  port :address_stack_for_call_param_first => [:read_effective_address_inst, :address_stack_for_call_param_first]
  port :address_ea_buffer => [:read_effective_address_inst, :address_ea_buffer]
  port :address_ea_buffer_plus_2 => [:read_effective_address_inst, :address_ea_buffer_plus_2]
  port :address_memoffset => [:read_effective_address_inst, :address_memoffset]
  port [:read_effective_address_inst, :rd_address_effective_ready] => :rd_address_effective_ready
  port [:read_effective_address_inst, :rd_address_effective] => :rd_address_effective

  instance :read_debug_inst, ReadDebug
  port :clk => [:read_debug_inst, :clk]
  port :rst_n => [:read_debug_inst, :rst_n]
  port :dr0 => [:read_debug_inst, :dr0]
  port :dr1 => [:read_debug_inst, :dr1]
  port :dr2 => [:read_debug_inst, :dr2]
  port :dr3 => [:read_debug_inst, :dr3]
  port :dr7 => [:read_debug_inst, :dr7]
  port :debug_len0 => [:read_debug_inst, :debug_len0]
  port :debug_len1 => [:read_debug_inst, :debug_len1]
  port :debug_len2 => [:read_debug_inst, :debug_len2]
  port :debug_len3 => [:read_debug_inst, :debug_len3]
  port :rd_ready => [:read_debug_inst, :rd_ready]
  port :read_do => [:read_debug_inst, :read_do]
  port :read_address => [:read_debug_inst, :read_address]
  port :read_length => [:read_debug_inst, :read_length]
  port [:read_debug_inst, :rd_debug_read] => :rd_debug_read

  instance :read_commands_inst, ReadCommands
  port :clk => [:read_commands_inst, :clk]
  port :rst_n => [:read_commands_inst, :rst_n]
  port :glob_descriptor => [:read_commands_inst, :glob_descriptor]
  port :glob_param_1 => [:read_commands_inst, :glob_param_1]
  port :glob_param_2 => [:read_commands_inst, :glob_param_2]
  port :glob_param_3 => [:read_commands_inst, :glob_param_3]
  port :glob_desc_base => [:read_commands_inst, :glob_desc_base]
  port :glob_desc_limit => [:read_commands_inst, :glob_desc_limit]
  port :tr => [:read_commands_inst, :tr]
  port :tr_base => [:read_commands_inst, :tr_base]
  port :tr_cache => [:read_commands_inst, :tr_cache]
  port :tr_cache_valid => [:read_commands_inst, :tr_cache_valid]
  port :tr_limit => [:read_commands_inst, :tr_limit]
  port :gdtr_base => [:read_commands_inst, :gdtr_base]
  port :idtr_base => [:read_commands_inst, :idtr_base]
  port :ecx => [:read_commands_inst, :ecx]
  port :edx => [:read_commands_inst, :edx]
  port :iopl => [:read_commands_inst, :iopl]
  port :exc_vector => [:read_commands_inst, :exc_vector]
  port :io_allow_check_needed => [:read_commands_inst, :io_allow_check_needed]
  port :cpl => [:read_commands_inst, :cpl]
  port :cr0_pg => [:read_commands_inst, :cr0_pg]
  port :real_mode => [:read_commands_inst, :real_mode]
  port :v8086_mode => [:read_commands_inst, :v8086_mode]
  port :protected_mode => [:read_commands_inst, :protected_mode]
  port :exe_mutex => [:read_commands_inst, :exe_mutex]
  port :rd_decoder => [:read_commands_inst, :rd_decoder]
  port :rd_cmd => [:read_commands_inst, :rd_cmd]
  port :rd_cmdex => [:read_commands_inst, :rd_cmdex]
  port :rd_modregrm_mod => [:read_commands_inst, :rd_modregrm_mod]
  port :rd_operand_16bit => [:read_commands_inst, :rd_operand_16bit]
  port :rd_operand_32bit => [:read_commands_inst, :rd_operand_32bit]
  port :rd_memory_last => [:read_commands_inst, :rd_memory_last]
  port :rd_prefix_group_1_rep => [:read_commands_inst, :rd_prefix_group_1_rep]
  port :rd_address_16bit => [:read_commands_inst, :rd_address_16bit]
  port :rd_address_32bit => [:read_commands_inst, :rd_address_32bit]
  port :rd_ready => [:read_commands_inst, :rd_ready]
  port :dst_wire => [:read_commands_inst, :dst_wire]
  port :rd_descriptor_not_in_limits => [:read_commands_inst, :rd_descriptor_not_in_limits]
  port :rd_consumed => [:read_commands_inst, :rd_consumed]
  port :rd_mutex_busy_active => [:read_commands_inst, :rd_mutex_busy_active]
  port :rd_mutex_busy_memory => [:read_commands_inst, :rd_mutex_busy_memory]
  port :rd_mutex_busy_eflags => [:read_commands_inst, :rd_mutex_busy_eflags]
  port :rd_mutex_busy_ebp => [:read_commands_inst, :rd_mutex_busy_ebp]
  port :rd_mutex_busy_esp => [:read_commands_inst, :rd_mutex_busy_esp]
  port :rd_mutex_busy_edx => [:read_commands_inst, :rd_mutex_busy_edx]
  port :rd_mutex_busy_ecx => [:read_commands_inst, :rd_mutex_busy_ecx]
  port :rd_mutex_busy_eax => [:read_commands_inst, :rd_mutex_busy_eax]
  port :rd_mutex_busy_modregrm_reg => [:read_commands_inst, :rd_mutex_busy_modregrm_reg]
  port :rd_mutex_busy_modregrm_rm => [:read_commands_inst, :rd_mutex_busy_modregrm_rm]
  port :rd_mutex_busy_implicit_reg => [:read_commands_inst, :rd_mutex_busy_implicit_reg]
  port [:read_commands_inst, :rd_extra_wire] => :rd_extra_wire
  port [:read_commands_inst, :rd_system_linear] => :rd_system_linear
  port [:read_commands_inst, :rd_error_code] => :rd_error_code
  port [:read_commands_inst, :rd_ss_esp_from_tss_fault] => :rd_ss_esp_from_tss_fault
  port [:read_commands_inst, :rd_waiting] => :rd_waiting
  port [:read_commands_inst, :rd_req_memory] => :rd_req_memory
  port [:read_commands_inst, :rd_req_eflags] => :rd_req_eflags
  port [:read_commands_inst, :rd_req_all] => :rd_req_all
  port [:read_commands_inst, :rd_req_reg] => :rd_req_reg
  port [:read_commands_inst, :rd_req_rm] => :rd_req_rm
  port [:read_commands_inst, :rd_req_implicit_reg] => :rd_req_implicit_reg
  port [:read_commands_inst, :rd_req_reg_not_8bit] => :rd_req_reg_not_8bit
  port [:read_commands_inst, :rd_req_edi] => :rd_req_edi
  port [:read_commands_inst, :rd_req_esi] => :rd_req_esi
  port [:read_commands_inst, :rd_req_ebp] => :rd_req_ebp
  port [:read_commands_inst, :rd_req_esp] => :rd_req_esp
  port [:read_commands_inst, :rd_req_ebx] => :rd_req_ebx
  port [:read_commands_inst, :rd_req_edx_eax] => :rd_req_edx_eax
  port [:read_commands_inst, :rd_req_edx] => :rd_req_edx
  port [:read_commands_inst, :rd_req_ecx] => :rd_req_ecx
  port [:read_commands_inst, :rd_req_eax] => :rd_req_eax
  port [:read_commands_inst, :address_enter_init] => :address_enter_init
  port [:read_commands_inst, :address_enter] => :address_enter
  port [:read_commands_inst, :address_enter_last] => :address_enter_last
  port [:read_commands_inst, :address_leave] => :address_leave
  port [:read_commands_inst, :address_esi] => :address_esi
  port [:read_commands_inst, :address_edi] => :address_edi
  port [:read_commands_inst, :address_xlat_transform] => :address_xlat_transform
  port [:read_commands_inst, :address_bits_transform] => :address_bits_transform
  port [:read_commands_inst, :address_stack_pop] => :address_stack_pop
  port [:read_commands_inst, :address_stack_pop_speedup] => :address_stack_pop_speedup
  port [:read_commands_inst, :address_stack_pop_next] => :address_stack_pop_next
  port [:read_commands_inst, :address_stack_pop_esp_prev] => :address_stack_pop_esp_prev
  port [:read_commands_inst, :address_stack_pop_for_call] => :address_stack_pop_for_call
  port [:read_commands_inst, :address_stack_save] => :address_stack_save
  port [:read_commands_inst, :address_stack_add_4_to_saved] => :address_stack_add_4_to_saved
  port [:read_commands_inst, :address_stack_for_ret_first] => :address_stack_for_ret_first
  port [:read_commands_inst, :address_stack_for_ret_second] => :address_stack_for_ret_second
  port [:read_commands_inst, :address_stack_for_iret_first] => :address_stack_for_iret_first
  port [:read_commands_inst, :address_stack_for_iret_second] => :address_stack_for_iret_second
  port [:read_commands_inst, :address_stack_for_iret_third] => :address_stack_for_iret_third
  port [:read_commands_inst, :address_stack_for_iret_last] => :address_stack_for_iret_last
  port [:read_commands_inst, :address_stack_for_iret_to_v86] => :address_stack_for_iret_to_v86
  port [:read_commands_inst, :address_stack_for_call_param_first] => :address_stack_for_call_param_first
  port [:read_commands_inst, :address_ea_buffer] => :address_ea_buffer
  port [:read_commands_inst, :address_ea_buffer_plus_2] => :address_ea_buffer_plus_2
  port [:read_commands_inst, :address_memoffset] => :address_memoffset
  port [:read_commands_inst, :read_virtual] => :read_virtual
  port [:read_commands_inst, :read_rmw_virtual] => :read_rmw_virtual
  port [:read_commands_inst, :write_virtual_check] => :write_virtual_check
  port [:read_commands_inst, :read_system_descriptor] => :read_system_descriptor
  port [:read_commands_inst, :read_system_word] => :read_system_word
  port [:read_commands_inst, :read_system_dword] => :read_system_dword
  port [:read_commands_inst, :read_system_qword] => :read_system_qword
  port [:read_commands_inst, :read_rmw_system_dword] => :read_rmw_system_dword
  port [:read_commands_inst, :read_length_word] => :read_length_word
  port [:read_commands_inst, :read_length_dword] => :read_length_dword
  port :read_for_rd_ready => [:read_commands_inst, :read_for_rd_ready]
  port :write_virtual_check_ready => [:read_commands_inst, :write_virtual_check_ready]
  port :rd_address_effective_ready => [:read_commands_inst, :rd_address_effective_ready]
  port :read_4 => [:read_commands_inst, :read_4]
  port :read_8 => [:read_commands_inst, :read_8]
  port [:read_commands_inst, :rd_src_is_memory] => :rd_src_is_memory
  port [:read_commands_inst, :rd_src_is_io] => :rd_src_is_io
  port [:read_commands_inst, :rd_src_is_modregrm_imm] => :rd_src_is_modregrm_imm
  port [:read_commands_inst, :rd_src_is_modregrm_imm_se] => :rd_src_is_modregrm_imm_se
  port [:read_commands_inst, :rd_src_is_imm] => :rd_src_is_imm
  port [:read_commands_inst, :rd_src_is_imm_se] => :rd_src_is_imm_se
  port [:read_commands_inst, :rd_src_is_1] => :rd_src_is_1
  port [:read_commands_inst, :rd_src_is_eax] => :rd_src_is_eax
  port [:read_commands_inst, :rd_src_is_ecx] => :rd_src_is_ecx
  port [:read_commands_inst, :rd_src_is_cmdex] => :rd_src_is_cmdex
  port [:read_commands_inst, :rd_src_is_implicit_reg] => :rd_src_is_implicit_reg
  port [:read_commands_inst, :rd_src_is_rm] => :rd_src_is_rm
  port [:read_commands_inst, :rd_src_is_reg] => :rd_src_is_reg
  port [:read_commands_inst, :rd_dst_is_0] => :rd_dst_is_0
  port [:read_commands_inst, :rd_dst_is_modregrm_imm_se] => :rd_dst_is_modregrm_imm_se
  port [:read_commands_inst, :rd_dst_is_modregrm_imm] => :rd_dst_is_modregrm_imm
  port [:read_commands_inst, :rd_dst_is_memory] => :rd_dst_is_memory
  port [:read_commands_inst, :rd_dst_is_memory_last] => :rd_dst_is_memory_last
  port [:read_commands_inst, :rd_dst_is_eip] => :rd_dst_is_eip
  port [:read_commands_inst, :rd_dst_is_eax] => :rd_dst_is_eax
  port [:read_commands_inst, :rd_dst_is_edx_eax] => :rd_dst_is_edx_eax
  port [:read_commands_inst, :rd_dst_is_implicit_reg] => :rd_dst_is_implicit_reg
  port [:read_commands_inst, :rd_dst_is_rm] => :rd_dst_is_rm
  port [:read_commands_inst, :rd_dst_is_reg] => :rd_dst_is_reg
  port [:read_commands_inst, :rd_glob_descriptor_set] => :rd_glob_descriptor_set
  port [:read_commands_inst, :rd_glob_descriptor_value] => :rd_glob_descriptor_value
  port [:read_commands_inst, :rd_glob_descriptor_2_set] => :rd_glob_descriptor_2_set
  port [:read_commands_inst, :rd_glob_descriptor_2_value] => :rd_glob_descriptor_2_value
  port [:read_commands_inst, :rd_glob_param_1_set] => :rd_glob_param_1_set
  port [:read_commands_inst, :rd_glob_param_1_value] => :rd_glob_param_1_value
  port [:read_commands_inst, :rd_glob_param_2_set] => :rd_glob_param_2_set
  port [:read_commands_inst, :rd_glob_param_2_value] => :rd_glob_param_2_value
  port [:read_commands_inst, :rd_glob_param_3_set] => :rd_glob_param_3_set
  port [:read_commands_inst, :rd_glob_param_3_value] => :rd_glob_param_3_value
  port [:read_commands_inst, :rd_glob_param_4_set] => :rd_glob_param_4_set
  port [:read_commands_inst, :rd_glob_param_4_value] => :rd_glob_param_4_value
  port [:read_commands_inst, :rd_glob_param_5_set] => :rd_glob_param_5_set
  port [:read_commands_inst, :rd_glob_param_5_value] => :rd_glob_param_5_value
  port [:read_commands_inst, :io_read] => :io_read
  port [:read_commands_inst, :io_read_address] => :io_read_address
  port :rd_io_ready => [:read_commands_inst, :rd_io_ready]
  port [:read_commands_inst, :rd_io_allow_fault] => :rd_io_allow_fault

  instance :read_mutex_inst, ReadMutex
  port :rd_req_memory => [:read_mutex_inst, :rd_req_memory]
  port :rd_req_eflags => [:read_mutex_inst, :rd_req_eflags]
  port :rd_req_all => [:read_mutex_inst, :rd_req_all]
  port :rd_req_reg => [:read_mutex_inst, :rd_req_reg]
  port :rd_req_rm => [:read_mutex_inst, :rd_req_rm]
  port :rd_req_implicit_reg => [:read_mutex_inst, :rd_req_implicit_reg]
  port :rd_req_reg_not_8bit => [:read_mutex_inst, :rd_req_reg_not_8bit]
  port :rd_req_edi => [:read_mutex_inst, :rd_req_edi]
  port :rd_req_esi => [:read_mutex_inst, :rd_req_esi]
  port :rd_req_ebp => [:read_mutex_inst, :rd_req_ebp]
  port :rd_req_esp => [:read_mutex_inst, :rd_req_esp]
  port :rd_req_ebx => [:read_mutex_inst, :rd_req_ebx]
  port :rd_req_edx_eax => [:read_mutex_inst, :rd_req_edx_eax]
  port :rd_req_edx => [:read_mutex_inst, :rd_req_edx]
  port :rd_req_ecx => [:read_mutex_inst, :rd_req_ecx]
  port :rd_req_eax => [:read_mutex_inst, :rd_req_eax]
  port :rd_decoder => [:read_mutex_inst, :rd_decoder]
  port :rd_is_8bit => [:read_mutex_inst, :rd_is_8bit]
  port :rd_modregrm_mod => [:read_mutex_inst, :rd_modregrm_mod]
  port :rd_modregrm_reg => [:read_mutex_inst, :rd_modregrm_reg]
  port :rd_modregrm_rm => [:read_mutex_inst, :rd_modregrm_rm]
  port :rd_address_16bit => [:read_mutex_inst, :rd_address_16bit]
  port :rd_address_32bit => [:read_mutex_inst, :rd_address_32bit]
  port :rd_sib => [:read_mutex_inst, :rd_sib]
  port :exe_mutex => [:read_mutex_inst, :exe_mutex]
  port :wr_mutex => [:read_mutex_inst, :wr_mutex]
  port :address_bits_transform => [:read_mutex_inst, :address_bits_transform]
  port :address_xlat_transform => [:read_mutex_inst, :address_xlat_transform]
  port :address_stack_pop => [:read_mutex_inst, :address_stack_pop]
  port :address_stack_pop_next => [:read_mutex_inst, :address_stack_pop_next]
  port :address_enter => [:read_mutex_inst, :address_enter]
  port :address_enter_last => [:read_mutex_inst, :address_enter_last]
  port :address_leave => [:read_mutex_inst, :address_leave]
  port :address_esi => [:read_mutex_inst, :address_esi]
  port :address_edi => [:read_mutex_inst, :address_edi]
  port [:read_mutex_inst, :rd_mutex_next] => :rd_mutex_next
  port [:read_mutex_inst, :rd_mutex_busy_active] => :rd_mutex_busy_active
  port [:read_mutex_inst, :rd_mutex_busy_memory] => :rd_mutex_busy_memory
  port [:read_mutex_inst, :rd_mutex_busy_eflags] => :rd_mutex_busy_eflags
  port [:read_mutex_inst, :rd_mutex_busy_ebp] => :rd_mutex_busy_ebp
  port [:read_mutex_inst, :rd_mutex_busy_esp] => :rd_mutex_busy_esp
  port [:read_mutex_inst, :rd_mutex_busy_edx] => :rd_mutex_busy_edx
  port [:read_mutex_inst, :rd_mutex_busy_ecx] => :rd_mutex_busy_ecx
  port [:read_mutex_inst, :rd_mutex_busy_eax] => :rd_mutex_busy_eax
  port [:read_mutex_inst, :rd_mutex_busy_modregrm_reg] => :rd_mutex_busy_modregrm_reg
  port [:read_mutex_inst, :rd_mutex_busy_modregrm_rm] => :rd_mutex_busy_modregrm_rm
  port [:read_mutex_inst, :rd_mutex_busy_implicit_reg] => :rd_mutex_busy_implicit_reg
  port [:read_mutex_inst, :rd_address_waiting] => :rd_address_waiting

  sequential clock: :clk do
    rd_decoder <= mux((rst_n == lit(0, width: 1)), lit(0, width: 88), mux(r_load, micro_decoder, rd_decoder))
  end

  sequential clock: :clk do
    rd_eip <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(r_load, micro_eip, rd_eip))
  end

  sequential clock: :clk do
    rd_operand_32bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(r_load, micro_operand_32bit, rd_operand_32bit))
  end

  sequential clock: :clk do
    rd_address_32bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(r_load, micro_address_32bit, rd_address_32bit))
  end

  sequential clock: :clk do
    rd_prefix_group_1_rep <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux(r_load, micro_prefix_group_1_rep, rd_prefix_group_1_rep))
  end

  sequential clock: :clk do
    rd_prefix_group_1_lock <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(r_load, micro_prefix_group_1_lock, rd_prefix_group_1_lock))
  end

  sequential clock: :clk do
    rd_prefix_group_2_seg <= mux((rst_n == lit(0, width: 1)), lit(3, width: 3), mux(r_load, micro_prefix_group_2_seg, rd_prefix_group_2_seg))
  end

  sequential clock: :clk do
    rd_prefix_2byte <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(r_load, micro_prefix_2byte, rd_prefix_2byte))
  end

  sequential clock: :clk do
    rd_consumed <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(r_load, micro_consumed, rd_consumed))
  end

  sequential clock: :clk do
    rd_modregrm_len <= mux((rst_n == lit(0, width: 1)), lit(0, width: 3), mux(r_load, micro_modregrm_len, rd_modregrm_len))
  end

  sequential clock: :clk do
    rd_is_8bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(r_load, micro_is_8bit, rd_is_8bit))
  end

  sequential clock: :clk do
    rd_cmdex <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(r_load, micro_cmdex, rd_cmdex))
  end

  sequential clock: :clk do
    _rd_cmd_1 = mux(rd_reset, lit(0, width: 7), mux(r_load, micro_cmd, mux(rd_ready, lit(0, width: 7), rd_cmd)))
    rd_cmd <= mux((rst_n == lit(0, width: 1)), lit(0, width: 7), _rd_cmd_1)
  end

  sequential clock: :clk do
    rd_memory_last <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux((read_for_rd_ready & rd_ready), read_4, rd_memory_last))
  end

  sequential clock: :clk do
    _rd_one_io_read_2 = mux((rd_ready | rd_reset), lit(0, width: 1), mux(io_read_done, lit(1, width: 1), rd_one_io_read))
    rd_one_io_read <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _rd_one_io_read_2)
  end

  sequential clock: :clk do
    rd_seg_gp_fault <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux((rd_ready | rd_reset), lit(0, width: 1), rd_seg_gp_fault_init))
  end

  sequential clock: :clk do
    rd_seg_ss_fault <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux((rd_ready | rd_reset), lit(0, width: 1), rd_seg_ss_fault_init))
  end

  sequential clock: :clk do
    _rd_one_mem_read_3 = mux((rd_ready | rd_reset), lit(0, width: 1), mux(((read_done & (~read_page_fault)) & (~read_ac_fault)), lit(1, width: 1), rd_one_mem_read))
    rd_one_mem_read <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _rd_one_mem_read_3)
  end

  sequential clock: :clk do
    _rd_address_effective_ready_delayed_4 = mux(((rd_ready | rd_reset) | (~write_virtual_check)), lit(0, width: 1), rd_address_effective_ready)
    rd_address_effective_ready_delayed <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _rd_address_effective_ready_delayed_4)
  end

  behavior do
    rd_ready <= ((((~rd_reset) & (~rd_waiting)) & (rd_cmd != lit(0, width: 7))) & (~exe_busy))
    rd_busy <= (rd_waiting | ((rd_ready == lit(0, width: 1)) & (rd_cmd != lit(0, width: 7))))
    r_load <= micro_ready
    rd_modregrm_mod <= rd_decoder[15..14]
    rd_modregrm_reg <= rd_decoder[13..11]
    rd_modregrm_rm <= rd_decoder[10..8]
    rd_sib <= rd_decoder[23..16]
    rd_operand_16bit <= (~rd_operand_32bit)
    rd_address_16bit <= (~rd_address_32bit)
    _unused_ok <= reduce_and(cat(lit(0, width: 1), rd_src_is_reg, lit(0, width: 1)))
    rd_modregrm_imm <= case_expr(rd_modregrm_len, {
      2 => rd_decoder[47..16],
      3 => rd_decoder[55..24],
      4 => rd_decoder[63..32],
      6 => rd_decoder[79..48]
    }, default: rd_decoder[87..56], width: 32)
    _src_reg_index_5 = mux(rd_src_is_implicit_reg, rd_decoder[2..0], mux(rd_src_is_rm, rd_modregrm_rm, rd_modregrm_reg))
    src_reg_index <= mux(rd_src_is_cmdex, rd_cmdex[2..0], _src_reg_index_5)
    dst_reg_index <= mux(rd_dst_is_implicit_reg, rd_decoder[2..0], mux(rd_dst_is_rm, rd_modregrm_rm, rd_modregrm_reg))
    _src_wire_6 = mux(((src_reg_index == lit(7, width: 3)) & rd_is_8bit), cat(lit(0, width: 24), ebx[15..8]), edi)
    _src_wire_7 = mux(((src_reg_index == lit(6, width: 3)) & rd_is_8bit), cat(lit(0, width: 24), edx[15..8]), mux((src_reg_index == lit(6, width: 3)), esi, _src_wire_6))
    _src_wire_8 = mux(((src_reg_index == lit(5, width: 3)) & rd_is_8bit), cat(lit(0, width: 24), ecx[15..8]), mux((src_reg_index == lit(5, width: 3)), ebp, _src_wire_7))
    _src_wire_9 = mux(((src_reg_index == lit(4, width: 3)) & rd_is_8bit), cat(lit(0, width: 24), eax[15..8]), mux((src_reg_index == lit(4, width: 3)), esp, _src_wire_8))
    _src_wire_10 = case_expr(src_reg_index, {
      0 => eax,
      1 => ecx,
      2 => edx,
      3 => ebx
    }, default: _src_wire_9, width: 32)
    _src_wire_11 = mux(rd_src_is_1, lit(1, width: 32), mux(rd_src_is_eax, eax, mux(rd_src_is_ecx, ecx, _src_wire_10)))
    _src_wire_12 = mux((rd_src_is_imm | (rd_src_is_imm_se & (~rd_is_8bit))), rd_decoder[39..8], mux(rd_src_is_imm_se, cat(rd_decoder[15].replicate(24), rd_decoder[15..8]), _src_wire_11))
    _src_wire_13 = mux(rd_src_is_modregrm_imm_se, cat(rd_modregrm_imm[7].replicate(24), rd_modregrm_imm[7..0]), _src_wire_12)
    src_wire <= mux(rd_src_is_memory, read_4, mux(rd_src_is_io, io_read_data, mux(rd_src_is_modregrm_imm, rd_modregrm_imm, _src_wire_13)))
    _dst_wire_14 = mux(((dst_reg_index == lit(7, width: 3)) & rd_is_8bit), cat(lit(0, width: 24), ebx[15..8]), edi)
    _dst_wire_15 = mux(((dst_reg_index == lit(6, width: 3)) & rd_is_8bit), cat(lit(0, width: 24), edx[15..8]), mux((dst_reg_index == lit(6, width: 3)), esi, _dst_wire_14))
    _dst_wire_16 = mux(((dst_reg_index == lit(5, width: 3)) & rd_is_8bit), cat(lit(0, width: 24), ecx[15..8]), mux((dst_reg_index == lit(5, width: 3)), ebp, _dst_wire_15))
    _dst_wire_17 = mux(((dst_reg_index == lit(4, width: 3)) & rd_is_8bit), cat(lit(0, width: 24), eax[15..8]), mux((dst_reg_index == lit(4, width: 3)), esp, _dst_wire_16))
    _dst_wire_18 = case_expr(dst_reg_index, {
      0 => eax,
      1 => ecx,
      2 => edx,
      3 => ebx
    }, default: _dst_wire_17, width: 32)
    _dst_wire_19 = mux(rd_dst_is_memory_last, rd_memory_last, mux(rd_dst_is_eip, rd_eip, mux((rd_dst_is_eax | rd_dst_is_edx_eax), eax, _dst_wire_18)))
    _dst_wire_20 = mux(rd_dst_is_modregrm_imm_se, cat(rd_modregrm_imm[7].replicate(24), rd_modregrm_imm[7..0]), mux(rd_dst_is_modregrm_imm, rd_modregrm_imm, mux(rd_dst_is_memory, read_4, _dst_wire_19)))
    dst_wire <= mux(rd_dst_is_0, lit(0, width: 32), _dst_wire_20)
    io_read_length <= mux(rd_is_8bit, lit(1, width: 3), mux(rd_operand_16bit, lit(2, width: 3), lit(4, width: 3)))
    io_read_do <= ((((io_read & (~io_read_done)) & (~rd_one_io_read)) & (~rd_reset)) & (~exe_trigger_gp_fault))
    rd_io_ready <= (rd_one_io_read | io_read_done)
    memory_read_system <= ((((read_system_descriptor | read_system_word) | read_system_dword) | read_system_qword) | read_rmw_system_dword)
    read_cpl <= mux(memory_read_system, lit(0, width: 2), cpl)
    read_rmw <= (read_rmw_virtual | read_rmw_system_dword)
    read_lock <= rd_prefix_group_1_lock
    read_address <= mux((read_rmw_virtual | read_virtual), rd_seg_linear, mux(read_system_descriptor, rd_descriptor_offset, rd_system_linear))
    _read_length_21 = mux(read_length_dword, lit(4, width: 4), mux(rd_operand_16bit, lit(2, width: 4), lit(4, width: 4)))
    _read_length_22 = mux(read_system_descriptor, lit(8, width: 4), mux(rd_is_8bit, lit(1, width: 4), mux(read_length_word, lit(2, width: 4), _read_length_21)))
    _read_length_23 = mux(read_system_qword, lit(8, width: 4), mux(read_rmw_system_dword, lit(4, width: 4), _read_length_22))
    read_length <= mux(read_system_word, lit(2, width: 4), mux(read_system_dword, lit(4, width: 4), _read_length_23))
    _read_do_24 = ((~rd_reset) & ((rd_address_effective_ready & (read_rmw_virtual | read_virtual)) | memory_read_system))
    _read_do_25 = ((((_read_do_24 & (~rd_one_mem_read)) & (~read_page_fault)) & (~read_ac_fault)) & (~rd_seg_gp_fault_init))
    _read_do_26 = ((((_read_do_25 & (~rd_seg_gp_fault)) & (~rd_descriptor_gp_fault)) & (~rd_seg_ss_fault_init)) & (~rd_seg_ss_fault))
    read_do <= ((_read_do_26 & (~rd_io_allow_fault)) & (~rd_ss_esp_from_tss_fault))
    read_for_rd_ready <= (rd_one_mem_read | ((read_done & (~read_page_fault)) & (~read_ac_fault)))
    read_4 <= read_data[31..0]
    read_8 <= read_data
    _write_virtual_check_ready_27 = ((((~rd_reset) & rd_address_effective_ready_delayed) & (~rd_seg_gp_fault)) & (~rd_descriptor_gp_fault))
    write_virtual_check_ready <= (((_write_virtual_check_ready_27 & (~rd_seg_ss_fault)) & (~rd_io_allow_fault)) & (~rd_ss_esp_from_tss_fault))
    rd_address_effective_do <= ((~rd_address_waiting) & (rd_cmd != lit(0, width: 7)))
    rd_linear <= mux(read_rmw_system_dword, rd_system_linear, rd_seg_linear)
    rd_dec_is_front <= ((rd_cmd == lit(0, width: 7)) & (~rd_mutex_busy_active))
    rd_is_front <= ((rd_cmd != lit(0, width: 7)) & (~rd_mutex_busy_active))
    rd_descriptor_offset <= mux((glob_param_1[2] == lit(0, width: 1)), (gdtr_base + cat(lit(0, width: 16), glob_param_1[15..3], lit(0, width: 3))).resize(32), (ldtr_base + cat(lit(0, width: 16), glob_param_1[15..3], lit(0, width: 3))).resize(32))
    rd_descriptor_gp_fault <= (read_system_descriptor & rd_descriptor_not_in_limits)
    _rd_descriptor_not_in_limits_28 = ((glob_param_1[2] == lit(0, width: 1)) & (cat(glob_param_1[15..3], lit(7, width: 3)) > gdtr_limit))
    _rd_descriptor_not_in_limits_29 = ((cat(lit(0, width: 16), glob_param_1[15..3], lit(7, width: 3)) > ldtr_limit) | (~ldtr_cache_valid))
    rd_descriptor_not_in_limits <= (_rd_descriptor_not_in_limits_28 | ((glob_param_1[2] == lit(1, width: 1)) & _rd_descriptor_not_in_limits_29))
  end
end
