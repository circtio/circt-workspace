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

# ao486/pipeline/pipeline.v:29 (fixed configuration)
class Pipeline < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "pipeline"
  end

  output :trace_retired
  output :trace_wr_finished
  output :trace_wr_ready
  output :trace_wr_hlt_in_progress
  output :trace_cs_cache_valid
  output :trace_fetch_valid, width: 4
  output :trace_fetch_bytes, width: 64
  output :trace_dec_acceptable, width: 4
  output :trace_fetch_accept_length, width: 4
  output :trace_arch_new_export
  output :trace_arch_eax, width: 32
  output :trace_arch_ebx, width: 32
  output :trace_arch_ecx, width: 32
  output :trace_arch_edx, width: 32
  output :trace_arch_esi, width: 32
  output :trace_arch_edi, width: 32
  output :trace_arch_esp, width: 32
  output :trace_arch_ebp, width: 32
  input :clk
  input :rst_n
  output :pr_reset
  output :rd_reset
  output :exe_reset
  output :wr_reset
  output :real_mode
  input :exc_restore_esp
  input :exc_set_rflag
  input :exc_debug_start
  input :exc_init
  input :exc_load
  input :exc_eip, width: 32
  input :exc_vector, width: 8
  input :exc_error_code, width: 16
  input :exc_push_error
  input :exc_soft_int
  input :exc_soft_int_ib
  input :exc_pf_read
  input :exc_pf_write
  input :exc_pf_code
  input :exc_pf_check
  output :eip, width: 32
  output :dec_eip, width: 32
  output :rd_eip, width: 32
  output :exe_eip, width: 32
  output :wr_eip, width: 32
  output :rd_consumed, width: 4
  output :exe_consumed, width: 4
  output :wr_consumed, width: 4
  input :exc_dec_reset
  input :exc_micro_reset
  input :exc_rd_reset
  input :exc_exe_reset
  input :exc_wr_reset
  input :glob_param_1, width: 32
  input :glob_param_2, width: 32
  input :glob_param_3, width: 32
  input :glob_param_4, width: 32
  input :glob_param_5, width: 32
  input :glob_descriptor, width: 64
  input :glob_descriptor_2, width: 64
  input :glob_desc_base, width: 32
  input :glob_desc_limit, width: 32
  input :glob_desc_2_limit, width: 32
  output :rd_dec_is_front
  output :rd_is_front
  output :exe_is_front
  output :wr_is_front
  output :pipeline_after_read_empty
  output :pipeline_after_prefetch_empty
  output :dec_gp_fault
  output :dec_ud_fault
  output :dec_pf_fault
  output :rd_io_allow_fault
  output :rd_descriptor_gp_fault
  output :rd_seg_gp_fault
  output :rd_seg_ss_fault
  output :rd_ss_esp_from_tss_fault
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
  output :wr_debug_init
  output :wr_new_push_ss_fault
  output :wr_string_es_fault
  output :wr_push_ss_fault
  output :rd_error_code, width: 16
  output :exe_error_code, width: 16
  output :wr_error_code, width: 16
  output :glob_descriptor_set
  output :glob_descriptor_value, width: 64
  output :glob_descriptor_2_set
  output :glob_descriptor_2_value, width: 64
  output :glob_param_1_set
  output :glob_param_1_value, width: 32
  output :glob_param_2_set
  output :glob_param_2_value, width: 32
  output :glob_param_3_set
  output :glob_param_3_value, width: 32
  output :glob_param_4_set
  output :glob_param_4_value, width: 32
  output :glob_param_5_set
  output :glob_param_5_value, width: 32
  output :prefetch_cpl, width: 2
  output :prefetch_eip, width: 32
  output :cs_cache, width: 64
  output :cr0_pg
  output :cr0_wp
  output :cr0_am
  output :cr0_cd
  output :cr0_nw
  output :acflag
  output :cr3, width: 32
  output :prefetchfifo_accept_do
  input :prefetchfifo_accept_data, width: 68
  input :prefetchfifo_accept_empty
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
  output :tlbcheck_do
  input :tlbcheck_done
  input :tlbcheck_page_fault
  output :tlbcheck_address, width: 32
  output :tlbcheck_rw
  output :tlbflushsingle_do
  input :tlbflushsingle_done
  output :tlbflushsingle_address, width: 32
  output :tlbflushall_do
  output :invdcode_do
  input :invdcode_done
  output :invddata_do
  input :invddata_done
  output :wbinvddata_do
  input :wbinvddata_done
  input :interrupt_do
  output :wr_interrupt_possible
  output :wr_string_in_progress_final
  output :wr_is_esp_speculative
  output :wr_int
  output :wr_int_soft_int
  output :wr_int_soft_int_ib
  output :wr_int_vector, width: 8
  output :wr_exception_external_set
  output :wr_exception_finished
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
  output :io_write_do
  output :io_write_address, width: 16
  output :io_write_length, width: 3
  output :io_write_data, width: 32
  input :io_write_done

  wire :cpl, width: 2
  wire :pipeline_dec_idle
  wire :pipeline_dec_idle_counter, width: 2
  wire :rd_glob_descriptor_set
  wire :rd_glob_descriptor_value, width: 64
  wire :rd_glob_descriptor_2_set
  wire :rd_glob_descriptor_2_value, width: 64
  wire :rd_glob_param_1_set
  wire :rd_glob_param_1_value, width: 32
  wire :rd_glob_param_2_set
  wire :rd_glob_param_2_value, width: 32
  wire :rd_glob_param_3_set
  wire :rd_glob_param_3_value, width: 32
  wire :rd_glob_param_4_set
  wire :rd_glob_param_4_value, width: 32
  wire :rd_glob_param_5_set
  wire :rd_glob_param_5_value, width: 32
  wire :exe_glob_descriptor_set
  wire :exe_glob_descriptor_value, width: 64
  wire :exe_glob_descriptor_2_set
  wire :exe_glob_descriptor_2_value, width: 64
  wire :exe_glob_param_1_set
  wire :exe_glob_param_1_value, width: 32
  wire :exe_glob_param_2_set
  wire :exe_glob_param_2_value, width: 32
  wire :exe_glob_param_3_set
  wire :exe_glob_param_3_value, width: 32
  wire :wr_glob_param_1_set
  wire :wr_glob_param_1_value, width: 32
  wire :wr_glob_param_3_set
  wire :wr_glob_param_3_value, width: 32
  wire :wr_glob_param_4_set
  wire :wr_glob_param_4_value, width: 32
  wire :wr_req_reset_pr
  wire :wr_req_reset_dec
  wire :wr_req_reset_micro
  wire :wr_req_reset_rd
  wire :wr_req_reset_exe
  wire :dec_reset
  wire :micro_reset
  wire :gdtr_base, width: 32
  wire :gdtr_limit, width: 16
  wire :idtr_base, width: 32
  wire :idtr_limit, width: 16
  wire :es_cache_valid
  wire :es_cache, width: 64
  wire :cs_cache_valid
  wire :ss_cache_valid
  wire :ss_cache, width: 64
  wire :ds_cache_valid
  wire :ds_cache, width: 64
  wire :fs_cache_valid
  wire :fs_cache, width: 64
  wire :gs_cache_valid
  wire :gs_cache, width: 64
  wire :tr_cache_valid
  wire :tr_cache, width: 64
  wire :ldtr_cache_valid
  wire :ldtr_cache, width: 64
  wire :idflag
  wire :vmflag
  wire :rflag
  wire :ntflag
  wire :iopl, width: 2
  wire :oflag
  wire :dflag
  wire :iflag
  wire :tflag
  wire :sflag
  wire :zflag
  wire :aflag
  wire :pflag
  wire :cflag
  wire :cr0_ne
  wire :cr0_ts
  wire :cr0_em
  wire :cr0_mp
  wire :cr0_pe
  wire :cr2, width: 32
  wire :eax, width: 32
  wire :ebx, width: 32
  wire :ecx, width: 32
  wire :edx, width: 32
  wire :esp, width: 32
  wire :ebp, width: 32
  wire :esi, width: 32
  wire :edi, width: 32
  wire :es, width: 16
  wire :cs, width: 16
  wire :ss, width: 16
  wire :ds, width: 16
  wire :fs, width: 16
  wire :gs, width: 16
  wire :ldtr, width: 16
  wire :tr, width: 16
  wire :dr0, width: 32
  wire :dr1, width: 32
  wire :dr2, width: 32
  wire :dr3, width: 32
  wire :dr6_bt
  wire :dr6_bs
  wire :dr6_bd
  wire :dr6_b12
  wire :dr6_breakpoints, width: 4
  wire :dr7, width: 32
  wire :fetch_valid, width: 4
  wire :fetch, width: 64
  wire :fetch_limit
  wire :fetch_page_fault
  wire :dec_acceptable, width: 4
  wire :v8086_mode
  wire :protected_mode
  wire :micro_busy
  wire :dec_ready
  wire :decoder, width: 96
  wire :dec_operand_32bit
  wire :dec_address_32bit
  wire :dec_prefix_group_1_rep, width: 2
  wire :dec_prefix_group_1_lock
  wire :dec_prefix_group_2_seg, width: 3
  wire :dec_prefix_2byte
  wire :dec_consumed, width: 4
  wire :dec_modregrm_len, width: 3
  wire :dec_is_8bit
  wire :dec_cmd, width: 7
  wire :dec_cmdex, width: 4
  wire :dec_is_complex
  wire :micro_cmd, width: 7
  wire :rd_cmd, width: 7
  wire :task_eip, width: 32
  wire :io_allow_check_needed
  wire :rd_busy
  wire :micro_ready
  wire :micro_decoder, width: 88
  wire :micro_eip, width: 32
  wire :micro_operand_32bit
  wire :micro_address_32bit
  wire :micro_prefix_group_1_rep, width: 2
  wire :micro_prefix_group_1_lock
  wire :micro_prefix_group_2_seg, width: 3
  wire :micro_prefix_2byte
  wire :micro_consumed, width: 4
  wire :micro_modregrm_len, width: 3
  wire :micro_is_8bit
  wire :micro_cmdex, width: 4
  wire :debug_len0, width: 3
  wire :debug_len1, width: 3
  wire :debug_len2, width: 3
  wire :debug_len3, width: 3
  wire :exe_mutex, width: 11
  wire :wr_mutex, width: 11
  wire :wr_esp_prev, width: 32
  wire :exe_busy
  wire :rd_ready
  wire :rd_decoder, width: 88
  wire :rd_operand_32bit
  wire :rd_address_32bit
  wire :rd_prefix_group_1_rep, width: 2
  wire :rd_prefix_group_1_lock
  wire :rd_prefix_2byte
  wire :rd_is_8bit
  wire :rd_cmdex, width: 4
  wire :rd_modregrm_imm, width: 32
  wire :rd_mutex_next, width: 11
  wire :rd_dst_is_reg
  wire :rd_dst_is_rm
  wire :rd_dst_is_memory
  wire :rd_dst_is_eax
  wire :rd_dst_is_edx_eax
  wire :rd_dst_is_implicit_reg
  wire :rd_extra_wire, width: 32
  wire :rd_linear, width: 32
  wire :rd_debug_read, width: 4
  wire :src_wire, width: 32
  wire :dst_wire, width: 32
  wire :rd_address_effective, width: 32
  wire :wr_stack_offset, width: 32
  wire :wr_task_rpl, width: 2
  wire :dr6_bd_set
  wire :exe_buffer, width: 32
  wire :exe_buffer_shifted, width: 464
  wire :wr_busy
  wire :exe_ready
  wire :exe_decoder, width: 40
  wire :exe_eip_final, width: 32
  wire :exe_operand_32bit
  wire :exe_address_32bit
  wire :exe_prefix_group_1_rep, width: 2
  wire :exe_prefix_group_1_lock
  wire :exe_consumed_final, width: 4
  wire :exe_is_8bit_final
  wire :exe_cmd, width: 7
  wire :exe_cmdex, width: 4
  wire :exe_dst_is_reg
  wire :exe_dst_is_rm
  wire :exe_dst_is_memory
  wire :exe_dst_is_eax
  wire :exe_dst_is_edx_eax
  wire :exe_dst_is_implicit_reg
  wire :exe_linear, width: 32
  wire :exe_debug_read, width: 4
  wire :exe_result, width: 32
  wire :exe_result2, width: 32
  wire :exe_result_push, width: 32
  wire :exe_result_signals, width: 5
  wire :exe_arith_index, width: 4
  wire :exe_arith_sub_carry
  wire :exe_arith_add_carry
  wire :exe_arith_adc_carry
  wire :exe_arith_sbb_carry
  wire :src_final, width: 32
  wire :dst_final, width: 32
  wire :exe_mult_overflow
  wire :exe_stack_offset, width: 32

  instance :fetch_inst, Fetch
  port :clk => [:fetch_inst, :clk]
  port :rst_n => [:fetch_inst, :rst_n]
  port :pr_reset => [:fetch_inst, :pr_reset]
  port :wr_eip => [:fetch_inst, :wr_eip]
  port [:fetch_inst, :prefetch_eip] => :prefetch_eip
  port [:fetch_inst, :prefetchfifo_accept_do] => :prefetchfifo_accept_do
  port :prefetchfifo_accept_data => [:fetch_inst, :prefetchfifo_accept_data]
  port :prefetchfifo_accept_empty => [:fetch_inst, :prefetchfifo_accept_empty]
  port [:fetch_inst, :fetch_valid] => :fetch_valid
  port [:fetch_inst, :fetch] => :fetch
  port [:fetch_inst, :fetch_limit] => :fetch_limit
  port [:fetch_inst, :fetch_page_fault] => :fetch_page_fault
  port :dec_acceptable => [:fetch_inst, :dec_acceptable]

  instance :decode_inst, Decode
  port :clk => [:decode_inst, :clk]
  port :rst_n => [:decode_inst, :rst_n]
  port :dec_reset => [:decode_inst, :dec_reset]
  port :cs_cache => [:decode_inst, :cs_cache]
  port :protected_mode => [:decode_inst, :protected_mode]
  port :pr_reset => [:decode_inst, :pr_reset]
  port :prefetch_eip => [:decode_inst, :prefetch_eip]
  port [:decode_inst, :eip] => :eip
  port :fetch_valid => [:decode_inst, :fetch_valid]
  port :fetch => [:decode_inst, :fetch]
  port :fetch_limit => [:decode_inst, :fetch_limit]
  port :fetch_page_fault => [:decode_inst, :fetch_page_fault]
  port [:decode_inst, :dec_acceptable] => :dec_acceptable
  port [:decode_inst, :dec_gp_fault] => :dec_gp_fault
  port [:decode_inst, :dec_ud_fault] => :dec_ud_fault
  port [:decode_inst, :dec_pf_fault] => :dec_pf_fault
  port :micro_busy => [:decode_inst, :micro_busy]
  port [:decode_inst, :dec_ready] => :dec_ready
  port [:decode_inst, :decoder] => :decoder
  port [:decode_inst, :dec_eip] => :dec_eip
  port [:decode_inst, :dec_operand_32bit] => :dec_operand_32bit
  port [:decode_inst, :dec_address_32bit] => :dec_address_32bit
  port [:decode_inst, :dec_prefix_group_1_rep] => :dec_prefix_group_1_rep
  port [:decode_inst, :dec_prefix_group_1_lock] => :dec_prefix_group_1_lock
  port [:decode_inst, :dec_prefix_group_2_seg] => :dec_prefix_group_2_seg
  port [:decode_inst, :dec_prefix_2byte] => :dec_prefix_2byte
  port [:decode_inst, :dec_consumed] => :dec_consumed
  port [:decode_inst, :dec_modregrm_len] => :dec_modregrm_len
  port [:decode_inst, :dec_is_8bit] => :dec_is_8bit
  port [:decode_inst, :dec_cmd] => :dec_cmd
  port [:decode_inst, :dec_cmdex] => :dec_cmdex
  port [:decode_inst, :dec_is_complex] => :dec_is_complex

  instance :microcode_inst, Microcode
  port :clk => [:microcode_inst, :clk]
  port :rst_n => [:microcode_inst, :rst_n]
  port :micro_reset => [:microcode_inst, :micro_reset]
  port :exc_init => [:microcode_inst, :exc_init]
  port :exc_load => [:microcode_inst, :exc_load]
  port :exc_eip => [:microcode_inst, :exc_eip]
  port :task_eip => [:microcode_inst, :task_eip]
  port :real_mode => [:microcode_inst, :real_mode]
  port :v8086_mode => [:microcode_inst, :v8086_mode]
  port :protected_mode => [:microcode_inst, :protected_mode]
  port :io_allow_check_needed => [:microcode_inst, :io_allow_check_needed]
  port :exc_push_error => [:microcode_inst, :exc_push_error]
  port :cr0_pg => [:microcode_inst, :cr0_pg]
  port :oflag => [:microcode_inst, :oflag]
  port :ntflag => [:microcode_inst, :ntflag]
  port :cpl => [:microcode_inst, :cpl]
  port :glob_param_1 => [:microcode_inst, :glob_param_1]
  port :glob_param_3 => [:microcode_inst, :glob_param_3]
  port :glob_descriptor => [:microcode_inst, :glob_descriptor]
  port [:microcode_inst, :micro_busy] => :micro_busy
  port :dec_ready => [:microcode_inst, :dec_ready]
  port :decoder => [:microcode_inst, :decoder]
  port :dec_eip => [:microcode_inst, :dec_eip]
  port :dec_operand_32bit => [:microcode_inst, :dec_operand_32bit]
  port :dec_address_32bit => [:microcode_inst, :dec_address_32bit]
  port :dec_prefix_group_1_rep => [:microcode_inst, :dec_prefix_group_1_rep]
  port :dec_prefix_group_1_lock => [:microcode_inst, :dec_prefix_group_1_lock]
  port :dec_prefix_group_2_seg => [:microcode_inst, :dec_prefix_group_2_seg]
  port :dec_prefix_2byte => [:microcode_inst, :dec_prefix_2byte]
  port :dec_consumed => [:microcode_inst, :dec_consumed]
  port :dec_modregrm_len => [:microcode_inst, :dec_modregrm_len]
  port :dec_is_8bit => [:microcode_inst, :dec_is_8bit]
  port :dec_cmd => [:microcode_inst, :dec_cmd]
  port :dec_cmdex => [:microcode_inst, :dec_cmdex]
  port :dec_is_complex => [:microcode_inst, :dec_is_complex]
  port :rd_busy => [:microcode_inst, :rd_busy]
  port [:microcode_inst, :micro_ready] => :micro_ready
  port [:microcode_inst, :micro_decoder] => :micro_decoder
  port [:microcode_inst, :micro_eip] => :micro_eip
  port [:microcode_inst, :micro_operand_32bit] => :micro_operand_32bit
  port [:microcode_inst, :micro_address_32bit] => :micro_address_32bit
  port [:microcode_inst, :micro_prefix_group_1_rep] => :micro_prefix_group_1_rep
  port [:microcode_inst, :micro_prefix_group_1_lock] => :micro_prefix_group_1_lock
  port [:microcode_inst, :micro_prefix_group_2_seg] => :micro_prefix_group_2_seg
  port [:microcode_inst, :micro_prefix_2byte] => :micro_prefix_2byte
  port [:microcode_inst, :micro_consumed] => :micro_consumed
  port [:microcode_inst, :micro_modregrm_len] => :micro_modregrm_len
  port [:microcode_inst, :micro_is_8bit] => :micro_is_8bit
  port [:microcode_inst, :micro_cmd] => :micro_cmd
  port [:microcode_inst, :micro_cmdex] => :micro_cmdex

  instance :read_inst, Read
  port :clk => [:read_inst, :clk]
  port :rst_n => [:read_inst, :rst_n]
  port :rd_reset => [:read_inst, :rd_reset]
  port :dr0 => [:read_inst, :dr0]
  port :dr1 => [:read_inst, :dr1]
  port :dr2 => [:read_inst, :dr2]
  port :dr3 => [:read_inst, :dr3]
  port :dr7 => [:read_inst, :dr7]
  port :debug_len0 => [:read_inst, :debug_len0]
  port :debug_len1 => [:read_inst, :debug_len1]
  port :debug_len2 => [:read_inst, :debug_len2]
  port :debug_len3 => [:read_inst, :debug_len3]
  port :glob_descriptor => [:read_inst, :glob_descriptor]
  port :glob_param_1 => [:read_inst, :glob_param_1]
  port :glob_param_2 => [:read_inst, :glob_param_2]
  port :glob_param_3 => [:read_inst, :glob_param_3]
  port :glob_desc_limit => [:read_inst, :glob_desc_limit]
  port :glob_desc_base => [:read_inst, :glob_desc_base]
  port :gdtr_limit => [:read_inst, :gdtr_limit]
  port :gdtr_base => [:read_inst, :gdtr_base]
  port :idtr_base => [:read_inst, :idtr_base]
  port :es_cache_valid => [:read_inst, :es_cache_valid]
  port :es_cache => [:read_inst, :es_cache]
  port :cs_cache_valid => [:read_inst, :cs_cache_valid]
  port :cs_cache => [:read_inst, :cs_cache]
  port :ss_cache_valid => [:read_inst, :ss_cache_valid]
  port :ss_cache => [:read_inst, :ss_cache]
  port :ds_cache_valid => [:read_inst, :ds_cache_valid]
  port :ds_cache => [:read_inst, :ds_cache]
  port :fs_cache_valid => [:read_inst, :fs_cache_valid]
  port :fs_cache => [:read_inst, :fs_cache]
  port :gs_cache_valid => [:read_inst, :gs_cache_valid]
  port :gs_cache => [:read_inst, :gs_cache]
  port :tr_cache_valid => [:read_inst, :tr_cache_valid]
  port :tr_cache => [:read_inst, :tr_cache]
  port :tr => [:read_inst, :tr]
  port :ldtr_cache_valid => [:read_inst, :ldtr_cache_valid]
  port :ldtr_cache => [:read_inst, :ldtr_cache]
  port :cpl => [:read_inst, :cpl]
  port :iopl => [:read_inst, :iopl]
  port :cr0_pg => [:read_inst, :cr0_pg]
  port :real_mode => [:read_inst, :real_mode]
  port :v8086_mode => [:read_inst, :v8086_mode]
  port :protected_mode => [:read_inst, :protected_mode]
  port :io_allow_check_needed => [:read_inst, :io_allow_check_needed]
  port :eax => [:read_inst, :eax]
  port :ebx => [:read_inst, :ebx]
  port :ecx => [:read_inst, :ecx]
  port :edx => [:read_inst, :edx]
  port :esp => [:read_inst, :esp]
  port :ebp => [:read_inst, :ebp]
  port :esi => [:read_inst, :esi]
  port :edi => [:read_inst, :edi]
  port :exe_trigger_gp_fault => [:read_inst, :exe_trigger_gp_fault]
  port :exe_mutex => [:read_inst, :exe_mutex]
  port :wr_mutex => [:read_inst, :wr_mutex]
  port :wr_esp_prev => [:read_inst, :wr_esp_prev]
  port :exc_vector => [:read_inst, :exc_vector]
  port [:read_inst, :rd_io_allow_fault] => :rd_io_allow_fault
  port [:read_inst, :rd_error_code] => :rd_error_code
  port [:read_inst, :rd_descriptor_gp_fault] => :rd_descriptor_gp_fault
  port [:read_inst, :rd_seg_gp_fault] => :rd_seg_gp_fault
  port [:read_inst, :rd_seg_ss_fault] => :rd_seg_ss_fault
  port [:read_inst, :rd_ss_esp_from_tss_fault] => :rd_ss_esp_from_tss_fault
  port [:read_inst, :rd_dec_is_front] => :rd_dec_is_front
  port [:read_inst, :rd_is_front] => :rd_is_front
  port [:read_inst, :rd_glob_descriptor_set] => :rd_glob_descriptor_set
  port [:read_inst, :rd_glob_descriptor_value] => :rd_glob_descriptor_value
  port [:read_inst, :rd_glob_descriptor_2_set] => :rd_glob_descriptor_2_set
  port [:read_inst, :rd_glob_descriptor_2_value] => :rd_glob_descriptor_2_value
  port [:read_inst, :rd_glob_param_1_set] => :rd_glob_param_1_set
  port [:read_inst, :rd_glob_param_1_value] => :rd_glob_param_1_value
  port [:read_inst, :rd_glob_param_2_set] => :rd_glob_param_2_set
  port [:read_inst, :rd_glob_param_2_value] => :rd_glob_param_2_value
  port [:read_inst, :rd_glob_param_3_set] => :rd_glob_param_3_set
  port [:read_inst, :rd_glob_param_3_value] => :rd_glob_param_3_value
  port [:read_inst, :rd_glob_param_4_set] => :rd_glob_param_4_set
  port [:read_inst, :rd_glob_param_4_value] => :rd_glob_param_4_value
  port [:read_inst, :rd_glob_param_5_set] => :rd_glob_param_5_set
  port [:read_inst, :rd_glob_param_5_value] => :rd_glob_param_5_value
  port [:read_inst, :io_read_do] => :io_read_do
  port [:read_inst, :io_read_address] => :io_read_address
  port [:read_inst, :io_read_length] => :io_read_length
  port :io_read_data => [:read_inst, :io_read_data]
  port :io_read_done => [:read_inst, :io_read_done]
  port [:read_inst, :read_do] => :read_do
  port :read_done => [:read_inst, :read_done]
  port :read_page_fault => [:read_inst, :read_page_fault]
  port :read_ac_fault => [:read_inst, :read_ac_fault]
  port [:read_inst, :read_cpl] => :read_cpl
  port [:read_inst, :read_address] => :read_address
  port [:read_inst, :read_length] => :read_length
  port [:read_inst, :read_lock] => :read_lock
  port [:read_inst, :read_rmw] => :read_rmw
  port :read_data => [:read_inst, :read_data]
  port [:read_inst, :rd_busy] => :rd_busy
  port :micro_ready => [:read_inst, :micro_ready]
  port :micro_decoder => [:read_inst, :micro_decoder]
  port :micro_eip => [:read_inst, :micro_eip]
  port :micro_operand_32bit => [:read_inst, :micro_operand_32bit]
  port :micro_address_32bit => [:read_inst, :micro_address_32bit]
  port :micro_prefix_group_1_rep => [:read_inst, :micro_prefix_group_1_rep]
  port :micro_prefix_group_1_lock => [:read_inst, :micro_prefix_group_1_lock]
  port :micro_prefix_group_2_seg => [:read_inst, :micro_prefix_group_2_seg]
  port :micro_prefix_2byte => [:read_inst, :micro_prefix_2byte]
  port :micro_consumed => [:read_inst, :micro_consumed]
  port :micro_modregrm_len => [:read_inst, :micro_modregrm_len]
  port :micro_is_8bit => [:read_inst, :micro_is_8bit]
  port :micro_cmd => [:read_inst, :micro_cmd]
  port :micro_cmdex => [:read_inst, :micro_cmdex]
  port :exe_busy => [:read_inst, :exe_busy]
  port [:read_inst, :rd_ready] => :rd_ready
  port [:read_inst, :rd_decoder] => :rd_decoder
  port [:read_inst, :rd_eip] => :rd_eip
  port [:read_inst, :rd_operand_32bit] => :rd_operand_32bit
  port [:read_inst, :rd_address_32bit] => :rd_address_32bit
  port [:read_inst, :rd_prefix_group_1_rep] => :rd_prefix_group_1_rep
  port [:read_inst, :rd_prefix_group_1_lock] => :rd_prefix_group_1_lock
  port [:read_inst, :rd_prefix_2byte] => :rd_prefix_2byte
  port [:read_inst, :rd_consumed] => :rd_consumed
  port [:read_inst, :rd_is_8bit] => :rd_is_8bit
  port [:read_inst, :rd_cmd] => :rd_cmd
  port [:read_inst, :rd_cmdex] => :rd_cmdex
  port [:read_inst, :rd_modregrm_imm] => :rd_modregrm_imm
  port [:read_inst, :rd_mutex_next] => :rd_mutex_next
  port [:read_inst, :rd_dst_is_reg] => :rd_dst_is_reg
  port [:read_inst, :rd_dst_is_rm] => :rd_dst_is_rm
  port [:read_inst, :rd_dst_is_memory] => :rd_dst_is_memory
  port [:read_inst, :rd_dst_is_eax] => :rd_dst_is_eax
  port [:read_inst, :rd_dst_is_edx_eax] => :rd_dst_is_edx_eax
  port [:read_inst, :rd_dst_is_implicit_reg] => :rd_dst_is_implicit_reg
  port [:read_inst, :rd_extra_wire] => :rd_extra_wire
  port [:read_inst, :rd_linear] => :rd_linear
  port [:read_inst, :rd_debug_read] => :rd_debug_read
  port [:read_inst, :src_wire] => :src_wire
  port [:read_inst, :dst_wire] => :dst_wire
  port [:read_inst, :rd_address_effective] => :rd_address_effective

  instance :execute_inst, Execute
  port :clk => [:execute_inst, :clk]
  port :rst_n => [:execute_inst, :rst_n]
  port :exe_reset => [:execute_inst, :exe_reset]
  port :eax => [:execute_inst, :eax]
  port :ecx => [:execute_inst, :ecx]
  port :edx => [:execute_inst, :edx]
  port :ebp => [:execute_inst, :ebp]
  port :esp => [:execute_inst, :esp]
  port :cs_cache => [:execute_inst, :cs_cache]
  port :tr_cache => [:execute_inst, :tr_cache]
  port :ss_cache => [:execute_inst, :ss_cache]
  port :es => [:execute_inst, :es]
  port :cs => [:execute_inst, :cs]
  port :ss => [:execute_inst, :ss]
  port :ds => [:execute_inst, :ds]
  port :fs => [:execute_inst, :fs]
  port :gs => [:execute_inst, :gs]
  port :ldtr => [:execute_inst, :ldtr]
  port :tr => [:execute_inst, :tr]
  port :cr2 => [:execute_inst, :cr2]
  port :cr3 => [:execute_inst, :cr3]
  port :dr0 => [:execute_inst, :dr0]
  port :dr1 => [:execute_inst, :dr1]
  port :dr2 => [:execute_inst, :dr2]
  port :dr3 => [:execute_inst, :dr3]
  port :dr6_bt => [:execute_inst, :dr6_bt]
  port :dr6_bs => [:execute_inst, :dr6_bs]
  port :dr6_bd => [:execute_inst, :dr6_bd]
  port :dr6_b12 => [:execute_inst, :dr6_b12]
  port :dr6_breakpoints => [:execute_inst, :dr6_breakpoints]
  port :dr7 => [:execute_inst, :dr7]
  port :cpl => [:execute_inst, :cpl]
  port :real_mode => [:execute_inst, :real_mode]
  port :v8086_mode => [:execute_inst, :v8086_mode]
  port :protected_mode => [:execute_inst, :protected_mode]
  port :idflag => [:execute_inst, :idflag]
  port :acflag => [:execute_inst, :acflag]
  port :vmflag => [:execute_inst, :vmflag]
  port :rflag => [:execute_inst, :rflag]
  port :ntflag => [:execute_inst, :ntflag]
  port :iopl => [:execute_inst, :iopl]
  port :oflag => [:execute_inst, :oflag]
  port :dflag => [:execute_inst, :dflag]
  port :iflag => [:execute_inst, :iflag]
  port :tflag => [:execute_inst, :tflag]
  port :sflag => [:execute_inst, :sflag]
  port :zflag => [:execute_inst, :zflag]
  port :aflag => [:execute_inst, :aflag]
  port :pflag => [:execute_inst, :pflag]
  port :cflag => [:execute_inst, :cflag]
  port :cr0_pg => [:execute_inst, :cr0_pg]
  port :cr0_cd => [:execute_inst, :cr0_cd]
  port :cr0_nw => [:execute_inst, :cr0_nw]
  port :cr0_am => [:execute_inst, :cr0_am]
  port :cr0_wp => [:execute_inst, :cr0_wp]
  port :cr0_ne => [:execute_inst, :cr0_ne]
  port :cr0_ts => [:execute_inst, :cr0_ts]
  port :cr0_em => [:execute_inst, :cr0_em]
  port :cr0_mp => [:execute_inst, :cr0_mp]
  port :cr0_pe => [:execute_inst, :cr0_pe]
  port :idtr_limit => [:execute_inst, :idtr_limit]
  port :idtr_base => [:execute_inst, :idtr_base]
  port :gdtr_limit => [:execute_inst, :gdtr_limit]
  port :gdtr_base => [:execute_inst, :gdtr_base]
  port :exc_push_error => [:execute_inst, :exc_push_error]
  port :exc_error_code => [:execute_inst, :exc_error_code]
  port :exc_soft_int_ib => [:execute_inst, :exc_soft_int_ib]
  port :exc_soft_int => [:execute_inst, :exc_soft_int]
  port :exc_vector => [:execute_inst, :exc_vector]
  port [:execute_inst, :tlbcheck_do] => :tlbcheck_do
  port :tlbcheck_done => [:execute_inst, :tlbcheck_done]
  port :tlbcheck_page_fault => [:execute_inst, :tlbcheck_page_fault]
  port [:execute_inst, :tlbcheck_address] => :tlbcheck_address
  port [:execute_inst, :tlbcheck_rw] => :tlbcheck_rw
  port [:execute_inst, :tlbflushsingle_do] => :tlbflushsingle_do
  port :tlbflushsingle_done => [:execute_inst, :tlbflushsingle_done]
  port [:execute_inst, :tlbflushsingle_address] => :tlbflushsingle_address
  port [:execute_inst, :invdcode_do] => :invdcode_do
  port :invdcode_done => [:execute_inst, :invdcode_done]
  port [:execute_inst, :invddata_do] => :invddata_do
  port :invddata_done => [:execute_inst, :invddata_done]
  port [:execute_inst, :wbinvddata_do] => :wbinvddata_do
  port :wbinvddata_done => [:execute_inst, :wbinvddata_done]
  port :wr_esp_prev => [:execute_inst, :wr_esp_prev]
  port :wr_stack_offset => [:execute_inst, :wr_stack_offset]
  port :wr_mutex => [:execute_inst, :wr_mutex]
  port [:execute_inst, :exe_is_front] => :exe_is_front
  port :glob_descriptor => [:execute_inst, :glob_descriptor]
  port :glob_descriptor_2 => [:execute_inst, :glob_descriptor_2]
  port :glob_param_1 => [:execute_inst, :glob_param_1]
  port :glob_param_2 => [:execute_inst, :glob_param_2]
  port :glob_param_3 => [:execute_inst, :glob_param_3]
  port :glob_param_4 => [:execute_inst, :glob_param_4]
  port :glob_param_5 => [:execute_inst, :glob_param_5]
  port :wr_task_rpl => [:execute_inst, :wr_task_rpl]
  port :glob_desc_base => [:execute_inst, :glob_desc_base]
  port :glob_desc_limit => [:execute_inst, :glob_desc_limit]
  port :glob_desc_2_limit => [:execute_inst, :glob_desc_2_limit]
  port [:execute_inst, :exe_glob_descriptor_set] => :exe_glob_descriptor_set
  port [:execute_inst, :exe_glob_descriptor_value] => :exe_glob_descriptor_value
  port [:execute_inst, :exe_glob_descriptor_2_set] => :exe_glob_descriptor_2_set
  port [:execute_inst, :exe_glob_descriptor_2_value] => :exe_glob_descriptor_2_value
  port [:execute_inst, :exe_glob_param_1_set] => :exe_glob_param_1_set
  port [:execute_inst, :exe_glob_param_1_value] => :exe_glob_param_1_value
  port [:execute_inst, :exe_glob_param_2_set] => :exe_glob_param_2_set
  port [:execute_inst, :exe_glob_param_2_value] => :exe_glob_param_2_value
  port [:execute_inst, :exe_glob_param_3_set] => :exe_glob_param_3_set
  port [:execute_inst, :exe_glob_param_3_value] => :exe_glob_param_3_value
  port [:execute_inst, :dr6_bd_set] => :dr6_bd_set
  port [:execute_inst, :task_eip] => :task_eip
  port [:execute_inst, :exe_buffer] => :exe_buffer
  port [:execute_inst, :exe_buffer_shifted] => :exe_buffer_shifted
  port [:execute_inst, :exe_bound_fault] => :exe_bound_fault
  port [:execute_inst, :exe_trigger_gp_fault] => :exe_trigger_gp_fault
  port [:execute_inst, :exe_trigger_ts_fault] => :exe_trigger_ts_fault
  port [:execute_inst, :exe_trigger_ss_fault] => :exe_trigger_ss_fault
  port [:execute_inst, :exe_trigger_np_fault] => :exe_trigger_np_fault
  port [:execute_inst, :exe_trigger_pf_fault] => :exe_trigger_pf_fault
  port [:execute_inst, :exe_trigger_db_fault] => :exe_trigger_db_fault
  port [:execute_inst, :exe_trigger_nm_fault] => :exe_trigger_nm_fault
  port [:execute_inst, :exe_load_seg_gp_fault] => :exe_load_seg_gp_fault
  port [:execute_inst, :exe_load_seg_ss_fault] => :exe_load_seg_ss_fault
  port [:execute_inst, :exe_load_seg_np_fault] => :exe_load_seg_np_fault
  port [:execute_inst, :exe_div_exception] => :exe_div_exception
  port [:execute_inst, :exe_error_code] => :exe_error_code
  port [:execute_inst, :exe_eip] => :exe_eip
  port [:execute_inst, :exe_consumed] => :exe_consumed
  port [:execute_inst, :exe_busy] => :exe_busy
  port :rd_ready => [:execute_inst, :rd_ready]
  port :rd_decoder => [:execute_inst, :rd_decoder]
  port :rd_eip => [:execute_inst, :rd_eip]
  port :rd_operand_32bit => [:execute_inst, :rd_operand_32bit]
  port :rd_address_32bit => [:execute_inst, :rd_address_32bit]
  port :rd_prefix_group_1_rep => [:execute_inst, :rd_prefix_group_1_rep]
  port :rd_prefix_group_1_lock => [:execute_inst, :rd_prefix_group_1_lock]
  port :rd_prefix_2byte => [:execute_inst, :rd_prefix_2byte]
  port :rd_consumed => [:execute_inst, :rd_consumed]
  port :rd_is_8bit => [:execute_inst, :rd_is_8bit]
  port :rd_cmd => [:execute_inst, :rd_cmd]
  port :rd_cmdex => [:execute_inst, :rd_cmdex]
  port :rd_modregrm_imm => [:execute_inst, :rd_modregrm_imm]
  port :rd_mutex_next => [:execute_inst, :rd_mutex_next]
  port :rd_dst_is_reg => [:execute_inst, :rd_dst_is_reg]
  port :rd_dst_is_rm => [:execute_inst, :rd_dst_is_rm]
  port :rd_dst_is_memory => [:execute_inst, :rd_dst_is_memory]
  port :rd_dst_is_eax => [:execute_inst, :rd_dst_is_eax]
  port :rd_dst_is_edx_eax => [:execute_inst, :rd_dst_is_edx_eax]
  port :rd_dst_is_implicit_reg => [:execute_inst, :rd_dst_is_implicit_reg]
  port :rd_extra_wire => [:execute_inst, :rd_extra_wire]
  port :rd_linear => [:execute_inst, :rd_linear]
  port :rd_debug_read => [:execute_inst, :rd_debug_read]
  port :src_wire => [:execute_inst, :src_wire]
  port :dst_wire => [:execute_inst, :dst_wire]
  port :rd_address_effective => [:execute_inst, :rd_address_effective]
  port :wr_busy => [:execute_inst, :wr_busy]
  port [:execute_inst, :exe_ready] => :exe_ready
  port [:execute_inst, :exe_decoder] => :exe_decoder
  port [:execute_inst, :exe_eip_final] => :exe_eip_final
  port [:execute_inst, :exe_operand_32bit] => :exe_operand_32bit
  port [:execute_inst, :exe_address_32bit] => :exe_address_32bit
  port [:execute_inst, :exe_prefix_group_1_rep] => :exe_prefix_group_1_rep
  port [:execute_inst, :exe_prefix_group_1_lock] => :exe_prefix_group_1_lock
  port [:execute_inst, :exe_consumed_final] => :exe_consumed_final
  port [:execute_inst, :exe_is_8bit_final] => :exe_is_8bit_final
  port [:execute_inst, :exe_cmd] => :exe_cmd
  port [:execute_inst, :exe_cmdex] => :exe_cmdex
  port [:execute_inst, :exe_mutex] => :exe_mutex
  port [:execute_inst, :exe_dst_is_reg] => :exe_dst_is_reg
  port [:execute_inst, :exe_dst_is_rm] => :exe_dst_is_rm
  port [:execute_inst, :exe_dst_is_memory] => :exe_dst_is_memory
  port [:execute_inst, :exe_dst_is_eax] => :exe_dst_is_eax
  port [:execute_inst, :exe_dst_is_edx_eax] => :exe_dst_is_edx_eax
  port [:execute_inst, :exe_dst_is_implicit_reg] => :exe_dst_is_implicit_reg
  port [:execute_inst, :exe_linear] => :exe_linear
  port [:execute_inst, :exe_debug_read] => :exe_debug_read
  port [:execute_inst, :exe_result] => :exe_result
  port [:execute_inst, :exe_result2] => :exe_result2
  port [:execute_inst, :exe_result_push] => :exe_result_push
  port [:execute_inst, :exe_result_signals] => :exe_result_signals
  port [:execute_inst, :exe_arith_index] => :exe_arith_index
  port [:execute_inst, :exe_arith_sub_carry] => :exe_arith_sub_carry
  port [:execute_inst, :exe_arith_add_carry] => :exe_arith_add_carry
  port [:execute_inst, :exe_arith_adc_carry] => :exe_arith_adc_carry
  port [:execute_inst, :exe_arith_sbb_carry] => :exe_arith_sbb_carry
  port [:execute_inst, :src_final] => :src_final
  port [:execute_inst, :dst_final] => :dst_final
  port [:execute_inst, :exe_mult_overflow] => :exe_mult_overflow
  port [:execute_inst, :exe_stack_offset] => :exe_stack_offset

  instance :write_inst, Write
  port [:write_inst, :trace_wr_finished] => :trace_wr_finished
  port [:write_inst, :trace_wr_ready] => :trace_wr_ready
  port [:write_inst, :trace_wr_hlt_in_progress] => :trace_wr_hlt_in_progress
  port :clk => [:write_inst, :clk]
  port :rst_n => [:write_inst, :rst_n]
  port :exe_reset => [:write_inst, :exe_reset]
  port :wr_reset => [:write_inst, :wr_reset]
  port :glob_descriptor => [:write_inst, :glob_descriptor]
  port :glob_descriptor_2 => [:write_inst, :glob_descriptor_2]
  port :glob_desc_base => [:write_inst, :glob_desc_base]
  port :glob_desc_limit => [:write_inst, :glob_desc_limit]
  port :glob_param_1 => [:write_inst, :glob_param_1]
  port :glob_param_2 => [:write_inst, :glob_param_2]
  port :glob_param_3 => [:write_inst, :glob_param_3]
  port :glob_param_4 => [:write_inst, :glob_param_4]
  port :glob_param_5 => [:write_inst, :glob_param_5]
  port :eip => [:write_inst, :eip]
  port [:write_inst, :gdtr_base] => :gdtr_base
  port [:write_inst, :gdtr_limit] => :gdtr_limit
  port [:write_inst, :idtr_base] => :idtr_base
  port [:write_inst, :idtr_limit] => :idtr_limit
  port :exe_buffer => [:write_inst, :exe_buffer]
  port :exe_buffer_shifted => [:write_inst, :exe_buffer_shifted]
  port :dr6_bd_set => [:write_inst, :dr6_bd_set]
  port :interrupt_do => [:write_inst, :interrupt_do]
  port :exc_init => [:write_inst, :exc_init]
  port :exc_set_rflag => [:write_inst, :exc_set_rflag]
  port :exc_debug_start => [:write_inst, :exc_debug_start]
  port :exc_pf_read => [:write_inst, :exc_pf_read]
  port :exc_pf_write => [:write_inst, :exc_pf_write]
  port :exc_pf_code => [:write_inst, :exc_pf_code]
  port :exc_pf_check => [:write_inst, :exc_pf_check]
  port :exc_restore_esp => [:write_inst, :exc_restore_esp]
  port :exc_push_error => [:write_inst, :exc_push_error]
  port :exc_eip => [:write_inst, :exc_eip]
  port [:write_inst, :real_mode] => :real_mode
  port [:write_inst, :v8086_mode] => :v8086_mode
  port [:write_inst, :protected_mode] => :protected_mode
  port [:write_inst, :cpl] => :cpl
  port [:write_inst, :io_allow_check_needed] => :io_allow_check_needed
  port [:write_inst, :debug_len0] => :debug_len0
  port [:write_inst, :debug_len1] => :debug_len1
  port [:write_inst, :debug_len2] => :debug_len2
  port [:write_inst, :debug_len3] => :debug_len3
  port [:write_inst, :wr_is_front] => :wr_is_front
  port [:write_inst, :wr_interrupt_possible] => :wr_interrupt_possible
  port [:write_inst, :wr_string_in_progress_final] => :wr_string_in_progress_final
  port [:write_inst, :wr_is_esp_speculative] => :wr_is_esp_speculative
  port [:write_inst, :wr_mutex] => :wr_mutex
  port [:write_inst, :wr_stack_offset] => :wr_stack_offset
  port [:write_inst, :wr_esp_prev] => :wr_esp_prev
  port [:write_inst, :wr_task_rpl] => :wr_task_rpl
  port [:write_inst, :wr_consumed] => :wr_consumed
  port [:write_inst, :wr_int] => :wr_int
  port [:write_inst, :wr_int_soft_int] => :wr_int_soft_int
  port [:write_inst, :wr_int_soft_int_ib] => :wr_int_soft_int_ib
  port [:write_inst, :wr_int_vector] => :wr_int_vector
  port [:write_inst, :wr_exception_external_set] => :wr_exception_external_set
  port [:write_inst, :wr_exception_finished] => :wr_exception_finished
  port [:write_inst, :wr_error_code] => :wr_error_code
  port [:write_inst, :wr_debug_init] => :wr_debug_init
  port [:write_inst, :wr_new_push_ss_fault] => :wr_new_push_ss_fault
  port [:write_inst, :wr_string_es_fault] => :wr_string_es_fault
  port [:write_inst, :wr_push_ss_fault] => :wr_push_ss_fault
  port [:write_inst, :wr_eip] => :wr_eip
  port [:write_inst, :wr_req_reset_pr] => :wr_req_reset_pr
  port [:write_inst, :wr_req_reset_dec] => :wr_req_reset_dec
  port [:write_inst, :wr_req_reset_micro] => :wr_req_reset_micro
  port [:write_inst, :wr_req_reset_rd] => :wr_req_reset_rd
  port [:write_inst, :wr_req_reset_exe] => :wr_req_reset_exe
  port :tlb_code_pf_cr2 => [:write_inst, :tlb_code_pf_cr2]
  port :tlb_write_pf_cr2 => [:write_inst, :tlb_write_pf_cr2]
  port :tlb_read_pf_cr2 => [:write_inst, :tlb_read_pf_cr2]
  port :tlb_check_pf_cr2 => [:write_inst, :tlb_check_pf_cr2]
  port [:write_inst, :write_do] => :write_do
  port :write_done => [:write_inst, :write_done]
  port :write_page_fault => [:write_inst, :write_page_fault]
  port :write_ac_fault => [:write_inst, :write_ac_fault]
  port [:write_inst, :write_cpl] => :write_cpl
  port [:write_inst, :write_address] => :write_address
  port [:write_inst, :write_length] => :write_length
  port [:write_inst, :write_lock] => :write_lock
  port [:write_inst, :write_rmw] => :write_rmw
  port [:write_inst, :write_data] => :write_data
  port [:write_inst, :tlbflushall_do] => :tlbflushall_do
  port [:write_inst, :io_write_do] => :io_write_do
  port [:write_inst, :io_write_address] => :io_write_address
  port [:write_inst, :io_write_length] => :io_write_length
  port [:write_inst, :io_write_data] => :io_write_data
  port :io_write_done => [:write_inst, :io_write_done]
  port [:write_inst, :wr_glob_param_1_set] => :wr_glob_param_1_set
  port [:write_inst, :wr_glob_param_1_value] => :wr_glob_param_1_value
  port [:write_inst, :wr_glob_param_3_set] => :wr_glob_param_3_set
  port [:write_inst, :wr_glob_param_3_value] => :wr_glob_param_3_value
  port [:write_inst, :wr_glob_param_4_set] => :wr_glob_param_4_set
  port [:write_inst, :wr_glob_param_4_value] => :wr_glob_param_4_value
  port [:write_inst, :eax] => :eax
  port [:write_inst, :ebx] => :ebx
  port [:write_inst, :ecx] => :ecx
  port [:write_inst, :edx] => :edx
  port [:write_inst, :esi] => :esi
  port [:write_inst, :edi] => :edi
  port [:write_inst, :ebp] => :ebp
  port [:write_inst, :esp] => :esp
  port [:write_inst, :cr0_pe] => :cr0_pe
  port [:write_inst, :cr0_mp] => :cr0_mp
  port [:write_inst, :cr0_em] => :cr0_em
  port [:write_inst, :cr0_ts] => :cr0_ts
  port [:write_inst, :cr0_ne] => :cr0_ne
  port [:write_inst, :cr0_wp] => :cr0_wp
  port [:write_inst, :cr0_am] => :cr0_am
  port [:write_inst, :cr0_nw] => :cr0_nw
  port [:write_inst, :cr0_cd] => :cr0_cd
  port [:write_inst, :cr0_pg] => :cr0_pg
  port [:write_inst, :cr2] => :cr2
  port [:write_inst, :cr3] => :cr3
  port [:write_inst, :cflag] => :cflag
  port [:write_inst, :pflag] => :pflag
  port [:write_inst, :aflag] => :aflag
  port [:write_inst, :zflag] => :zflag
  port [:write_inst, :sflag] => :sflag
  port [:write_inst, :oflag] => :oflag
  port [:write_inst, :tflag] => :tflag
  port [:write_inst, :iflag] => :iflag
  port [:write_inst, :dflag] => :dflag
  port [:write_inst, :iopl] => :iopl
  port [:write_inst, :ntflag] => :ntflag
  port [:write_inst, :rflag] => :rflag
  port [:write_inst, :vmflag] => :vmflag
  port [:write_inst, :acflag] => :acflag
  port [:write_inst, :idflag] => :idflag
  port [:write_inst, :dr0] => :dr0
  port [:write_inst, :dr1] => :dr1
  port [:write_inst, :dr2] => :dr2
  port [:write_inst, :dr3] => :dr3
  port [:write_inst, :dr6_breakpoints] => :dr6_breakpoints
  port [:write_inst, :dr6_b12] => :dr6_b12
  port [:write_inst, :dr6_bd] => :dr6_bd
  port [:write_inst, :dr6_bs] => :dr6_bs
  port [:write_inst, :dr6_bt] => :dr6_bt
  port [:write_inst, :dr7] => :dr7
  port [:write_inst, :es] => :es
  port [:write_inst, :ds] => :ds
  port [:write_inst, :ss] => :ss
  port [:write_inst, :fs] => :fs
  port [:write_inst, :gs] => :gs
  port [:write_inst, :cs] => :cs
  port [:write_inst, :ldtr] => :ldtr
  port [:write_inst, :tr] => :tr
  port [:write_inst, :es_cache] => :es_cache
  port [:write_inst, :ds_cache] => :ds_cache
  port [:write_inst, :ss_cache] => :ss_cache
  port [:write_inst, :fs_cache] => :fs_cache
  port [:write_inst, :gs_cache] => :gs_cache
  port [:write_inst, :cs_cache] => :cs_cache
  port [:write_inst, :ldtr_cache] => :ldtr_cache
  port [:write_inst, :tr_cache] => :tr_cache
  port [:write_inst, :es_cache_valid] => :es_cache_valid
  port [:write_inst, :ds_cache_valid] => :ds_cache_valid
  port [:write_inst, :ss_cache_valid] => :ss_cache_valid
  port [:write_inst, :fs_cache_valid] => :fs_cache_valid
  port [:write_inst, :gs_cache_valid] => :gs_cache_valid
  port [:write_inst, :cs_cache_valid] => :cs_cache_valid
  port [:write_inst, :ldtr_cache_valid] => :ldtr_cache_valid
  port [:write_inst, :tr_cache_valid] => :tr_cache_valid
  port [:write_inst, :wr_busy] => :wr_busy
  port :exe_ready => [:write_inst, :exe_ready]
  port :exe_decoder => [:write_inst, :exe_decoder]
  port :exe_eip_final => [:write_inst, :exe_eip_final]
  port :exe_operand_32bit => [:write_inst, :exe_operand_32bit]
  port :exe_address_32bit => [:write_inst, :exe_address_32bit]
  port :exe_prefix_group_1_rep => [:write_inst, :exe_prefix_group_1_rep]
  port :exe_prefix_group_1_lock => [:write_inst, :exe_prefix_group_1_lock]
  port :exe_consumed_final => [:write_inst, :exe_consumed_final]
  port :exe_is_8bit_final => [:write_inst, :exe_is_8bit_final]
  port :exe_cmd => [:write_inst, :exe_cmd]
  port :exe_cmdex => [:write_inst, :exe_cmdex]
  port :exe_mutex => [:write_inst, :exe_mutex]
  port :exe_dst_is_reg => [:write_inst, :exe_dst_is_reg]
  port :exe_dst_is_rm => [:write_inst, :exe_dst_is_rm]
  port :exe_dst_is_memory => [:write_inst, :exe_dst_is_memory]
  port :exe_dst_is_eax => [:write_inst, :exe_dst_is_eax]
  port :exe_dst_is_edx_eax => [:write_inst, :exe_dst_is_edx_eax]
  port :exe_dst_is_implicit_reg => [:write_inst, :exe_dst_is_implicit_reg]
  port :exe_linear => [:write_inst, :exe_linear]
  port :exe_debug_read => [:write_inst, :exe_debug_read]
  port :exe_result => [:write_inst, :exe_result]
  port :exe_result2 => [:write_inst, :exe_result2]
  port :exe_result_push => [:write_inst, :exe_result_push]
  port :exe_result_signals => [:write_inst, :exe_result_signals]
  port :exe_arith_index => [:write_inst, :exe_arith_index]
  port :exe_arith_sub_carry => [:write_inst, :exe_arith_sub_carry]
  port :exe_arith_add_carry => [:write_inst, :exe_arith_add_carry]
  port :exe_arith_adc_carry => [:write_inst, :exe_arith_adc_carry]
  port :exe_arith_sbb_carry => [:write_inst, :exe_arith_sbb_carry]
  port :src_final => [:write_inst, :src_final]
  port :dst_final => [:write_inst, :dst_final]
  port :exe_mult_overflow => [:write_inst, :exe_mult_overflow]
  port :exe_stack_offset => [:write_inst, :exe_stack_offset]

  sequential clock: :clk do
    _pipeline_dec_idle_counter_1 = mux((pipeline_dec_idle & (pipeline_dec_idle_counter < lit(3, width: 2))), (pipeline_dec_idle_counter + lit(1, width: 2)).resize(2), mux((~pipeline_dec_idle), lit(0, width: 2), pipeline_dec_idle_counter))
    pipeline_dec_idle_counter <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), _pipeline_dec_idle_counter_1)
  end

  behavior do
    prefetch_cpl <= cpl
    pipeline_dec_idle <= (rd_dec_is_front & prefetchfifo_accept_empty)
    pipeline_after_read_empty <= rd_is_front
    pipeline_after_prefetch_empty <= (pipeline_dec_idle & (pipeline_dec_idle_counter == lit(3, width: 2)))
    glob_descriptor_set <= (rd_glob_descriptor_set | exe_glob_descriptor_set)
    glob_descriptor_value <= mux(rd_glob_descriptor_set, rd_glob_descriptor_value, exe_glob_descriptor_value)
    glob_descriptor_2_set <= (rd_glob_descriptor_2_set | exe_glob_descriptor_2_set)
    glob_descriptor_2_value <= mux(rd_glob_descriptor_2_set, rd_glob_descriptor_2_value, exe_glob_descriptor_2_value)
    glob_param_1_set <= ((rd_glob_param_1_set | exe_glob_param_1_set) | wr_glob_param_1_set)
    glob_param_1_value <= mux(rd_glob_param_1_set, rd_glob_param_1_value, mux(exe_glob_param_1_set, exe_glob_param_1_value, wr_glob_param_1_value))
    glob_param_2_set <= (rd_glob_param_2_set | exe_glob_param_2_set)
    glob_param_2_value <= mux(rd_glob_param_2_set, rd_glob_param_2_value, exe_glob_param_2_value)
    glob_param_3_set <= ((rd_glob_param_3_set | exe_glob_param_3_set) | wr_glob_param_3_set)
    glob_param_3_value <= mux(rd_glob_param_3_set, rd_glob_param_3_value, mux(exe_glob_param_3_set, exe_glob_param_3_value, wr_glob_param_3_value))
    glob_param_4_set <= (rd_glob_param_4_set | wr_glob_param_4_set)
    glob_param_4_value <= mux(rd_glob_param_4_set, rd_glob_param_4_value, wr_glob_param_4_value)
    glob_param_5_set <= rd_glob_param_5_set
    glob_param_5_value <= rd_glob_param_5_value
    pr_reset <= wr_req_reset_pr
    dec_reset <= (exc_dec_reset | wr_req_reset_dec)
    micro_reset <= (exc_micro_reset | wr_req_reset_micro)
    rd_reset <= (exc_rd_reset | wr_req_reset_rd)
    exe_reset <= (exc_exe_reset | wr_req_reset_exe)
    wr_reset <= exc_wr_reset
    trace_retired <= (trace_wr_finished | (trace_wr_ready & trace_wr_hlt_in_progress))
    trace_cs_cache_valid <= cs_cache_valid
    trace_fetch_valid <= fetch_valid
    trace_fetch_bytes <= fetch
    trace_dec_acceptable <= dec_acceptable
    trace_fetch_accept_length <= mux((fetch_valid < dec_acceptable), fetch_valid, dec_acceptable)
    trace_arch_new_export <= exe_ready
    trace_arch_eax <= eax
    trace_arch_ebx <= ebx
    trace_arch_ecx <= ecx
    trace_arch_edx <= edx
    trace_arch_esi <= esi
    trace_arch_edi <= edi
    trace_arch_esp <= esp
    trace_arch_ebp <= ebp
  end
end
