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

# ao486/ao486.v:29 (fixed configuration)
class Ao486 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ao486"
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
  output :trace_arch_eip, width: 32
  output :trace_wr_eip, width: 32
  output :trace_wr_consumed, width: 4
  output :trace_cs_cache, width: 64
  output :trace_prefetch_eip, width: 32
  output :trace_prefetchfifo_accept_empty
  output :trace_prefetchfifo_accept_do
  output :trace_rd_eip, width: 32
  output :trace_exe_eip, width: 32
  output :trace_exc_eip, width: 32
  output :trace_exc_vector, width: 8
  input :clk
  input :rst_n
  input :a20_enable
  input :cache_disable
  input :interrupt_do
  input :interrupt_vector, width: 8
  output :interrupt_done
  output :avm_address, width: 30
  output :avm_writedata, width: 32
  output :avm_byteenable, width: 4
  output :avm_burstcount, width: 4
  output :avm_write
  output :avm_read
  input :avm_waitrequest
  input :avm_readdatavalid
  input :avm_readdata, width: 32
  input :dma_address, width: 24
  input :dma_16bit
  input :dma_write
  input :dma_writedata, width: 16
  input :dma_read
  output :dma_readdata, width: 16
  output :dma_readdatavalid
  output :dma_waitrequest
  output :io_read_do
  output :io_read_address, width: 16
  output :io_read_length, width: 3
  input :io_read_data, width: 32
  input :io_read_done
  output :io_write_do
  output :io_write_address, width: 16
  output :io_write_length, width: 3
  output :io_write_data, width: 32
  input :io_write_done

  wire :dec_gp_fault
  wire :dec_ud_fault
  wire :dec_pf_fault
  wire :rd_seg_gp_fault
  wire :rd_descriptor_gp_fault
  wire :rd_seg_ss_fault
  wire :rd_io_allow_fault
  wire :rd_ss_esp_from_tss_fault
  wire :exe_div_exception
  wire :exe_trigger_gp_fault
  wire :exe_trigger_ts_fault
  wire :exe_trigger_ss_fault
  wire :exe_trigger_np_fault
  wire :exe_trigger_nm_fault
  wire :exe_trigger_db_fault
  wire :exe_trigger_pf_fault
  wire :exe_bound_fault
  wire :exe_load_seg_gp_fault
  wire :exe_load_seg_ss_fault
  wire :exe_load_seg_np_fault
  wire :wr_debug_init
  wire :wr_new_push_ss_fault
  wire :wr_string_es_fault
  wire :wr_push_ss_fault
  wire :read_ac_fault
  wire :read_page_fault
  wire :write_ac_fault
  wire :write_page_fault
  wire :tlb_code_pf_error_code, width: 16
  wire :tlb_check_pf_error_code, width: 16
  wire :tlb_write_pf_error_code, width: 16
  wire :tlb_read_pf_error_code, width: 16
  wire :wr_int
  wire :wr_int_soft_int
  wire :wr_int_soft_int_ib
  wire :wr_int_vector, width: 8
  wire :wr_exception_external_set
  wire :wr_exception_finished
  wire :eip, width: 32
  wire :dec_eip, width: 32
  wire :rd_eip, width: 32
  wire :exe_eip, width: 32
  wire :wr_eip, width: 32
  wire :rd_consumed, width: 4
  wire :exe_consumed, width: 4
  wire :wr_consumed, width: 4
  wire :rd_dec_is_front
  wire :rd_is_front
  wire :exe_is_front
  wire :wr_is_front
  wire :wr_interrupt_possible
  wire :wr_string_in_progress_final
  wire :wr_is_esp_speculative
  wire :real_mode
  wire :rd_error_code, width: 16
  wire :exe_error_code, width: 16
  wire :wr_error_code, width: 16
  wire :exc_dec_reset
  wire :exc_micro_reset
  wire :exc_rd_reset
  wire :exc_exe_reset
  wire :exc_wr_reset
  wire :exc_restore_esp
  wire :exc_set_rflag
  wire :exc_debug_start
  wire :exc_init
  wire :exc_load
  wire :exc_eip, width: 32
  wire :exc_vector, width: 8
  wire :exc_error_code, width: 16
  wire :exc_push_error
  wire :exc_soft_int
  wire :exc_soft_int_ib
  wire :exc_pf_read
  wire :exc_pf_write
  wire :exc_pf_code
  wire :exc_pf_check
  wire :avm_address_pre, width: 30
  wire :read_do
  wire :read_done
  wire :read_cpl, width: 2
  wire :read_address, width: 32
  wire :read_length, width: 4
  wire :read_lock
  wire :read_rmw
  wire :read_data, width: 64
  wire :write_do
  wire :write_done
  wire :write_cpl, width: 2
  wire :write_address, width: 32
  wire :write_length, width: 3
  wire :write_lock
  wire :write_rmw
  wire :write_data, width: 32
  wire :tlbcheck_do
  wire :tlbcheck_done
  wire :tlbcheck_page_fault
  wire :tlbcheck_address, width: 32
  wire :tlbcheck_rw
  wire :tlbflushsingle_do
  wire :tlbflushsingle_done
  wire :tlbflushsingle_address, width: 32
  wire :tlbflushall_do
  wire :invdcode_do
  wire :invdcode_done
  wire :invddata_do
  wire :invddata_done
  wire :wbinvddata_do
  wire :wbinvddata_done
  wire :prefetch_cpl, width: 2
  wire :prefetch_eip, width: 32
  wire :cs_cache, width: 64
  wire :cr0_pg
  wire :cr0_wp
  wire :cr0_am
  wire :cr0_cd
  wire :cr0_nw
  wire :acflag
  wire :cr3, width: 32
  wire :prefetchfifo_accept_do
  wire :prefetchfifo_accept_data, width: 68
  wire :prefetchfifo_accept_empty
  wire :pipeline_after_read_empty
  wire :pipeline_after_prefetch_empty
  wire :tlb_code_pf_cr2, width: 32
  wire :tlb_check_pf_cr2, width: 32
  wire :tlb_write_pf_cr2, width: 32
  wire :tlb_read_pf_cr2, width: 32
  wire :pr_reset
  wire :rd_reset
  wire :exe_reset
  wire :wr_reset
  wire :glob_param_1_set
  wire :glob_param_1_value, width: 32
  wire :glob_param_2_set
  wire :glob_param_2_value, width: 32
  wire :glob_param_3_set
  wire :glob_param_3_value, width: 32
  wire :glob_param_4_set
  wire :glob_param_4_value, width: 32
  wire :glob_param_5_set
  wire :glob_param_5_value, width: 32
  wire :glob_descriptor_set
  wire :glob_descriptor_value, width: 64
  wire :glob_descriptor_2_set
  wire :glob_descriptor_2_value, width: 64
  wire :glob_param_1, width: 32
  wire :glob_param_2, width: 32
  wire :glob_param_3, width: 32
  wire :glob_param_4, width: 32
  wire :glob_param_5, width: 32
  wire :glob_descriptor, width: 64
  wire :glob_descriptor_2, width: 64
  wire :glob_desc_base, width: 32
  wire :glob_desc_limit, width: 32
  wire :glob_desc_2_limit, width: 32

  instance :exception_inst, Exception
  port :clk => [:exception_inst, :clk]
  port :rst_n => [:exception_inst, :rst_n]
  port :dec_gp_fault => [:exception_inst, :dec_gp_fault]
  port :dec_ud_fault => [:exception_inst, :dec_ud_fault]
  port :dec_pf_fault => [:exception_inst, :dec_pf_fault]
  port :rd_seg_gp_fault => [:exception_inst, :rd_seg_gp_fault]
  port :rd_descriptor_gp_fault => [:exception_inst, :rd_descriptor_gp_fault]
  port :rd_seg_ss_fault => [:exception_inst, :rd_seg_ss_fault]
  port :rd_io_allow_fault => [:exception_inst, :rd_io_allow_fault]
  port :rd_ss_esp_from_tss_fault => [:exception_inst, :rd_ss_esp_from_tss_fault]
  port :exe_div_exception => [:exception_inst, :exe_div_exception]
  port :exe_trigger_gp_fault => [:exception_inst, :exe_trigger_gp_fault]
  port :exe_trigger_ts_fault => [:exception_inst, :exe_trigger_ts_fault]
  port :exe_trigger_ss_fault => [:exception_inst, :exe_trigger_ss_fault]
  port :exe_trigger_np_fault => [:exception_inst, :exe_trigger_np_fault]
  port :exe_trigger_nm_fault => [:exception_inst, :exe_trigger_nm_fault]
  port :exe_trigger_db_fault => [:exception_inst, :exe_trigger_db_fault]
  port :exe_trigger_pf_fault => [:exception_inst, :exe_trigger_pf_fault]
  port :exe_bound_fault => [:exception_inst, :exe_bound_fault]
  port :exe_load_seg_gp_fault => [:exception_inst, :exe_load_seg_gp_fault]
  port :exe_load_seg_ss_fault => [:exception_inst, :exe_load_seg_ss_fault]
  port :exe_load_seg_np_fault => [:exception_inst, :exe_load_seg_np_fault]
  port :wr_debug_init => [:exception_inst, :wr_debug_init]
  port :wr_new_push_ss_fault => [:exception_inst, :wr_new_push_ss_fault]
  port :wr_string_es_fault => [:exception_inst, :wr_string_es_fault]
  port :wr_push_ss_fault => [:exception_inst, :wr_push_ss_fault]
  port :read_ac_fault => [:exception_inst, :read_ac_fault]
  port :read_page_fault => [:exception_inst, :read_page_fault]
  port :write_ac_fault => [:exception_inst, :write_ac_fault]
  port :write_page_fault => [:exception_inst, :write_page_fault]
  port :tlb_code_pf_error_code => [:exception_inst, :tlb_code_pf_error_code]
  port :tlb_check_pf_error_code => [:exception_inst, :tlb_check_pf_error_code]
  port :tlb_write_pf_error_code => [:exception_inst, :tlb_write_pf_error_code]
  port :tlb_read_pf_error_code => [:exception_inst, :tlb_read_pf_error_code]
  port :wr_int => [:exception_inst, :wr_int]
  port :wr_int_soft_int => [:exception_inst, :wr_int_soft_int]
  port :wr_int_soft_int_ib => [:exception_inst, :wr_int_soft_int_ib]
  port :wr_int_vector => [:exception_inst, :wr_int_vector]
  port :wr_exception_external_set => [:exception_inst, :wr_exception_external_set]
  port :wr_exception_finished => [:exception_inst, :wr_exception_finished]
  port :eip => [:exception_inst, :eip]
  port :dec_eip => [:exception_inst, :dec_eip]
  port :rd_eip => [:exception_inst, :rd_eip]
  port :exe_eip => [:exception_inst, :exe_eip]
  port :wr_eip => [:exception_inst, :wr_eip]
  port :rd_consumed => [:exception_inst, :rd_consumed]
  port :exe_consumed => [:exception_inst, :exe_consumed]
  port :wr_consumed => [:exception_inst, :wr_consumed]
  port :rd_dec_is_front => [:exception_inst, :rd_dec_is_front]
  port :rd_is_front => [:exception_inst, :rd_is_front]
  port :exe_is_front => [:exception_inst, :exe_is_front]
  port :wr_is_front => [:exception_inst, :wr_is_front]
  port :interrupt_vector => [:exception_inst, :interrupt_vector]
  port [:exception_inst, :interrupt_done] => :interrupt_done
  port :wr_interrupt_possible => [:exception_inst, :wr_interrupt_possible]
  port :wr_string_in_progress_final => [:exception_inst, :wr_string_in_progress_final]
  port :wr_is_esp_speculative => [:exception_inst, :wr_is_esp_speculative]
  port :real_mode => [:exception_inst, :real_mode]
  port :rd_error_code => [:exception_inst, :rd_error_code]
  port :exe_error_code => [:exception_inst, :exe_error_code]
  port :wr_error_code => [:exception_inst, :wr_error_code]
  port [:exception_inst, :exc_dec_reset] => :exc_dec_reset
  port [:exception_inst, :exc_micro_reset] => :exc_micro_reset
  port [:exception_inst, :exc_rd_reset] => :exc_rd_reset
  port [:exception_inst, :exc_exe_reset] => :exc_exe_reset
  port [:exception_inst, :exc_wr_reset] => :exc_wr_reset
  port [:exception_inst, :exc_restore_esp] => :exc_restore_esp
  port [:exception_inst, :exc_set_rflag] => :exc_set_rflag
  port [:exception_inst, :exc_debug_start] => :exc_debug_start
  port [:exception_inst, :exc_init] => :exc_init
  port [:exception_inst, :exc_load] => :exc_load
  port [:exception_inst, :exc_eip] => :exc_eip
  port [:exception_inst, :exc_vector] => :exc_vector
  port [:exception_inst, :exc_error_code] => :exc_error_code
  port [:exception_inst, :exc_push_error] => :exc_push_error
  port [:exception_inst, :exc_soft_int] => :exc_soft_int
  port [:exception_inst, :exc_soft_int_ib] => :exc_soft_int_ib
  port [:exception_inst, :exc_pf_read] => :exc_pf_read
  port [:exception_inst, :exc_pf_write] => :exc_pf_write
  port [:exception_inst, :exc_pf_code] => :exc_pf_code
  port [:exception_inst, :exc_pf_check] => :exc_pf_check

  instance :global_regs_inst, GlobalRegs
  port :clk => [:global_regs_inst, :clk]
  port :rst_n => [:global_regs_inst, :rst_n]
  port :glob_param_1_set => [:global_regs_inst, :glob_param_1_set]
  port :glob_param_1_value => [:global_regs_inst, :glob_param_1_value]
  port :glob_param_2_set => [:global_regs_inst, :glob_param_2_set]
  port :glob_param_2_value => [:global_regs_inst, :glob_param_2_value]
  port :glob_param_3_set => [:global_regs_inst, :glob_param_3_set]
  port :glob_param_3_value => [:global_regs_inst, :glob_param_3_value]
  port :glob_param_4_set => [:global_regs_inst, :glob_param_4_set]
  port :glob_param_4_value => [:global_regs_inst, :glob_param_4_value]
  port :glob_param_5_set => [:global_regs_inst, :glob_param_5_set]
  port :glob_param_5_value => [:global_regs_inst, :glob_param_5_value]
  port :glob_descriptor_set => [:global_regs_inst, :glob_descriptor_set]
  port :glob_descriptor_value => [:global_regs_inst, :glob_descriptor_value]
  port :glob_descriptor_2_set => [:global_regs_inst, :glob_descriptor_2_set]
  port :glob_descriptor_2_value => [:global_regs_inst, :glob_descriptor_2_value]
  port [:global_regs_inst, :glob_param_1] => :glob_param_1
  port [:global_regs_inst, :glob_param_2] => :glob_param_2
  port [:global_regs_inst, :glob_param_3] => :glob_param_3
  port [:global_regs_inst, :glob_param_4] => :glob_param_4
  port [:global_regs_inst, :glob_param_5] => :glob_param_5
  port [:global_regs_inst, :glob_descriptor] => :glob_descriptor
  port [:global_regs_inst, :glob_descriptor_2] => :glob_descriptor_2
  port [:global_regs_inst, :glob_desc_base] => :glob_desc_base
  port [:global_regs_inst, :glob_desc_limit] => :glob_desc_limit
  port [:global_regs_inst, :glob_desc_2_limit] => :glob_desc_2_limit

  instance :memory_inst, Memory
  port :clk => [:memory_inst, :clk]
  port :rst_n => [:memory_inst, :rst_n]
  port :cache_disable => [:memory_inst, :cache_disable]
  port :read_do => [:memory_inst, :read_do]
  port [:memory_inst, :read_done] => :read_done
  port [:memory_inst, :read_page_fault] => :read_page_fault
  port [:memory_inst, :read_ac_fault] => :read_ac_fault
  port :read_cpl => [:memory_inst, :read_cpl]
  port :read_address => [:memory_inst, :read_address]
  port :read_length => [:memory_inst, :read_length]
  port :read_lock => [:memory_inst, :read_lock]
  port :read_rmw => [:memory_inst, :read_rmw]
  port [:memory_inst, :read_data] => :read_data
  port :write_do => [:memory_inst, :write_do]
  port [:memory_inst, :write_done] => :write_done
  port [:memory_inst, :write_page_fault] => :write_page_fault
  port [:memory_inst, :write_ac_fault] => :write_ac_fault
  port :write_cpl => [:memory_inst, :write_cpl]
  port :write_address => [:memory_inst, :write_address]
  port :write_length => [:memory_inst, :write_length]
  port :write_lock => [:memory_inst, :write_lock]
  port :write_rmw => [:memory_inst, :write_rmw]
  port :write_data => [:memory_inst, :write_data]
  port :tlbcheck_do => [:memory_inst, :tlbcheck_do]
  port [:memory_inst, :tlbcheck_done] => :tlbcheck_done
  port [:memory_inst, :tlbcheck_page_fault] => :tlbcheck_page_fault
  port :tlbcheck_address => [:memory_inst, :tlbcheck_address]
  port :tlbcheck_rw => [:memory_inst, :tlbcheck_rw]
  port :tlbflushsingle_do => [:memory_inst, :tlbflushsingle_do]
  port [:memory_inst, :tlbflushsingle_done] => :tlbflushsingle_done
  port :tlbflushsingle_address => [:memory_inst, :tlbflushsingle_address]
  port :tlbflushall_do => [:memory_inst, :tlbflushall_do]
  port :invdcode_do => [:memory_inst, :invdcode_do]
  port [:memory_inst, :invdcode_done] => :invdcode_done
  port :invddata_do => [:memory_inst, :invddata_do]
  port [:memory_inst, :invddata_done] => :invddata_done
  port :wbinvddata_do => [:memory_inst, :wbinvddata_do]
  port [:memory_inst, :wbinvddata_done] => :wbinvddata_done
  port :prefetch_cpl => [:memory_inst, :prefetch_cpl]
  port :prefetch_eip => [:memory_inst, :prefetch_eip]
  port :cs_cache => [:memory_inst, :cs_cache]
  port :cr0_pg => [:memory_inst, :cr0_pg]
  port :cr0_wp => [:memory_inst, :cr0_wp]
  port :cr0_am => [:memory_inst, :cr0_am]
  port :cr0_cd => [:memory_inst, :cr0_cd]
  port :cr0_nw => [:memory_inst, :cr0_nw]
  port :acflag => [:memory_inst, :acflag]
  port :cr3 => [:memory_inst, :cr3]
  port :prefetchfifo_accept_do => [:memory_inst, :prefetchfifo_accept_do]
  port [:memory_inst, :prefetchfifo_accept_data] => :prefetchfifo_accept_data
  port [:memory_inst, :prefetchfifo_accept_empty] => :prefetchfifo_accept_empty
  port :pipeline_after_read_empty => [:memory_inst, :pipeline_after_read_empty]
  port :pipeline_after_prefetch_empty => [:memory_inst, :pipeline_after_prefetch_empty]
  port [:memory_inst, :tlb_code_pf_cr2] => :tlb_code_pf_cr2
  port [:memory_inst, :tlb_code_pf_error_code] => :tlb_code_pf_error_code
  port [:memory_inst, :tlb_check_pf_cr2] => :tlb_check_pf_cr2
  port [:memory_inst, :tlb_check_pf_error_code] => :tlb_check_pf_error_code
  port [:memory_inst, :tlb_write_pf_cr2] => :tlb_write_pf_cr2
  port [:memory_inst, :tlb_write_pf_error_code] => :tlb_write_pf_error_code
  port [:memory_inst, :tlb_read_pf_cr2] => :tlb_read_pf_cr2
  port [:memory_inst, :tlb_read_pf_error_code] => :tlb_read_pf_error_code
  port :pr_reset => [:memory_inst, :pr_reset]
  port :rd_reset => [:memory_inst, :rd_reset]
  port :exe_reset => [:memory_inst, :exe_reset]
  port :wr_reset => [:memory_inst, :wr_reset]
  port [:memory_inst, :avm_address] => :avm_address_pre
  port [:memory_inst, :avm_writedata] => :avm_writedata
  port [:memory_inst, :avm_byteenable] => :avm_byteenable
  port [:memory_inst, :avm_burstcount] => :avm_burstcount
  port [:memory_inst, :avm_write] => :avm_write
  port [:memory_inst, :avm_read] => :avm_read
  port :avm_waitrequest => [:memory_inst, :avm_waitrequest]
  port :avm_readdatavalid => [:memory_inst, :avm_readdatavalid]
  port :avm_readdata => [:memory_inst, :avm_readdata]
  port :dma_address => [:memory_inst, :dma_address]
  port :dma_16bit => [:memory_inst, :dma_16bit]
  port :dma_write => [:memory_inst, :dma_write]
  port :dma_writedata => [:memory_inst, :dma_writedata]
  port :dma_read => [:memory_inst, :dma_read]
  port [:memory_inst, :dma_readdata] => :dma_readdata
  port [:memory_inst, :dma_readdatavalid] => :dma_readdatavalid
  port [:memory_inst, :dma_waitrequest] => :dma_waitrequest

  instance :pipeline_inst, Pipeline
  port [:pipeline_inst, :trace_retired] => :trace_retired
  port [:pipeline_inst, :trace_wr_finished] => :trace_wr_finished
  port [:pipeline_inst, :trace_wr_ready] => :trace_wr_ready
  port [:pipeline_inst, :trace_wr_hlt_in_progress] => :trace_wr_hlt_in_progress
  port [:pipeline_inst, :trace_cs_cache_valid] => :trace_cs_cache_valid
  port [:pipeline_inst, :trace_fetch_valid] => :trace_fetch_valid
  port [:pipeline_inst, :trace_fetch_bytes] => :trace_fetch_bytes
  port [:pipeline_inst, :trace_dec_acceptable] => :trace_dec_acceptable
  port [:pipeline_inst, :trace_fetch_accept_length] => :trace_fetch_accept_length
  port [:pipeline_inst, :trace_arch_new_export] => :trace_arch_new_export
  port [:pipeline_inst, :trace_arch_eax] => :trace_arch_eax
  port [:pipeline_inst, :trace_arch_ebx] => :trace_arch_ebx
  port [:pipeline_inst, :trace_arch_ecx] => :trace_arch_ecx
  port [:pipeline_inst, :trace_arch_edx] => :trace_arch_edx
  port [:pipeline_inst, :trace_arch_esi] => :trace_arch_esi
  port [:pipeline_inst, :trace_arch_edi] => :trace_arch_edi
  port [:pipeline_inst, :trace_arch_esp] => :trace_arch_esp
  port [:pipeline_inst, :trace_arch_ebp] => :trace_arch_ebp
  port :clk => [:pipeline_inst, :clk]
  port :rst_n => [:pipeline_inst, :rst_n]
  port [:pipeline_inst, :pr_reset] => :pr_reset
  port [:pipeline_inst, :rd_reset] => :rd_reset
  port [:pipeline_inst, :exe_reset] => :exe_reset
  port [:pipeline_inst, :wr_reset] => :wr_reset
  port [:pipeline_inst, :real_mode] => :real_mode
  port :exc_restore_esp => [:pipeline_inst, :exc_restore_esp]
  port :exc_set_rflag => [:pipeline_inst, :exc_set_rflag]
  port :exc_debug_start => [:pipeline_inst, :exc_debug_start]
  port :exc_init => [:pipeline_inst, :exc_init]
  port :exc_load => [:pipeline_inst, :exc_load]
  port :exc_eip => [:pipeline_inst, :exc_eip]
  port :exc_vector => [:pipeline_inst, :exc_vector]
  port :exc_error_code => [:pipeline_inst, :exc_error_code]
  port :exc_push_error => [:pipeline_inst, :exc_push_error]
  port :exc_soft_int => [:pipeline_inst, :exc_soft_int]
  port :exc_soft_int_ib => [:pipeline_inst, :exc_soft_int_ib]
  port :exc_pf_read => [:pipeline_inst, :exc_pf_read]
  port :exc_pf_write => [:pipeline_inst, :exc_pf_write]
  port :exc_pf_code => [:pipeline_inst, :exc_pf_code]
  port :exc_pf_check => [:pipeline_inst, :exc_pf_check]
  port [:pipeline_inst, :eip] => :eip
  port [:pipeline_inst, :dec_eip] => :dec_eip
  port [:pipeline_inst, :rd_eip] => :rd_eip
  port [:pipeline_inst, :exe_eip] => :exe_eip
  port [:pipeline_inst, :wr_eip] => :wr_eip
  port [:pipeline_inst, :rd_consumed] => :rd_consumed
  port [:pipeline_inst, :exe_consumed] => :exe_consumed
  port [:pipeline_inst, :wr_consumed] => :wr_consumed
  port :exc_dec_reset => [:pipeline_inst, :exc_dec_reset]
  port :exc_micro_reset => [:pipeline_inst, :exc_micro_reset]
  port :exc_rd_reset => [:pipeline_inst, :exc_rd_reset]
  port :exc_exe_reset => [:pipeline_inst, :exc_exe_reset]
  port :exc_wr_reset => [:pipeline_inst, :exc_wr_reset]
  port :glob_param_1 => [:pipeline_inst, :glob_param_1]
  port :glob_param_2 => [:pipeline_inst, :glob_param_2]
  port :glob_param_3 => [:pipeline_inst, :glob_param_3]
  port :glob_param_4 => [:pipeline_inst, :glob_param_4]
  port :glob_param_5 => [:pipeline_inst, :glob_param_5]
  port :glob_descriptor => [:pipeline_inst, :glob_descriptor]
  port :glob_descriptor_2 => [:pipeline_inst, :glob_descriptor_2]
  port :glob_desc_base => [:pipeline_inst, :glob_desc_base]
  port :glob_desc_limit => [:pipeline_inst, :glob_desc_limit]
  port :glob_desc_2_limit => [:pipeline_inst, :glob_desc_2_limit]
  port [:pipeline_inst, :rd_dec_is_front] => :rd_dec_is_front
  port [:pipeline_inst, :rd_is_front] => :rd_is_front
  port [:pipeline_inst, :exe_is_front] => :exe_is_front
  port [:pipeline_inst, :wr_is_front] => :wr_is_front
  port [:pipeline_inst, :pipeline_after_read_empty] => :pipeline_after_read_empty
  port [:pipeline_inst, :pipeline_after_prefetch_empty] => :pipeline_after_prefetch_empty
  port [:pipeline_inst, :dec_gp_fault] => :dec_gp_fault
  port [:pipeline_inst, :dec_ud_fault] => :dec_ud_fault
  port [:pipeline_inst, :dec_pf_fault] => :dec_pf_fault
  port [:pipeline_inst, :rd_io_allow_fault] => :rd_io_allow_fault
  port [:pipeline_inst, :rd_descriptor_gp_fault] => :rd_descriptor_gp_fault
  port [:pipeline_inst, :rd_seg_gp_fault] => :rd_seg_gp_fault
  port [:pipeline_inst, :rd_seg_ss_fault] => :rd_seg_ss_fault
  port [:pipeline_inst, :rd_ss_esp_from_tss_fault] => :rd_ss_esp_from_tss_fault
  port [:pipeline_inst, :exe_bound_fault] => :exe_bound_fault
  port [:pipeline_inst, :exe_trigger_gp_fault] => :exe_trigger_gp_fault
  port [:pipeline_inst, :exe_trigger_ts_fault] => :exe_trigger_ts_fault
  port [:pipeline_inst, :exe_trigger_ss_fault] => :exe_trigger_ss_fault
  port [:pipeline_inst, :exe_trigger_np_fault] => :exe_trigger_np_fault
  port [:pipeline_inst, :exe_trigger_pf_fault] => :exe_trigger_pf_fault
  port [:pipeline_inst, :exe_trigger_db_fault] => :exe_trigger_db_fault
  port [:pipeline_inst, :exe_trigger_nm_fault] => :exe_trigger_nm_fault
  port [:pipeline_inst, :exe_load_seg_gp_fault] => :exe_load_seg_gp_fault
  port [:pipeline_inst, :exe_load_seg_ss_fault] => :exe_load_seg_ss_fault
  port [:pipeline_inst, :exe_load_seg_np_fault] => :exe_load_seg_np_fault
  port [:pipeline_inst, :exe_div_exception] => :exe_div_exception
  port [:pipeline_inst, :wr_debug_init] => :wr_debug_init
  port [:pipeline_inst, :wr_new_push_ss_fault] => :wr_new_push_ss_fault
  port [:pipeline_inst, :wr_string_es_fault] => :wr_string_es_fault
  port [:pipeline_inst, :wr_push_ss_fault] => :wr_push_ss_fault
  port [:pipeline_inst, :rd_error_code] => :rd_error_code
  port [:pipeline_inst, :exe_error_code] => :exe_error_code
  port [:pipeline_inst, :wr_error_code] => :wr_error_code
  port [:pipeline_inst, :glob_descriptor_set] => :glob_descriptor_set
  port [:pipeline_inst, :glob_descriptor_value] => :glob_descriptor_value
  port [:pipeline_inst, :glob_descriptor_2_set] => :glob_descriptor_2_set
  port [:pipeline_inst, :glob_descriptor_2_value] => :glob_descriptor_2_value
  port [:pipeline_inst, :glob_param_1_set] => :glob_param_1_set
  port [:pipeline_inst, :glob_param_1_value] => :glob_param_1_value
  port [:pipeline_inst, :glob_param_2_set] => :glob_param_2_set
  port [:pipeline_inst, :glob_param_2_value] => :glob_param_2_value
  port [:pipeline_inst, :glob_param_3_set] => :glob_param_3_set
  port [:pipeline_inst, :glob_param_3_value] => :glob_param_3_value
  port [:pipeline_inst, :glob_param_4_set] => :glob_param_4_set
  port [:pipeline_inst, :glob_param_4_value] => :glob_param_4_value
  port [:pipeline_inst, :glob_param_5_set] => :glob_param_5_set
  port [:pipeline_inst, :glob_param_5_value] => :glob_param_5_value
  port [:pipeline_inst, :prefetch_cpl] => :prefetch_cpl
  port [:pipeline_inst, :prefetch_eip] => :prefetch_eip
  port [:pipeline_inst, :cs_cache] => :cs_cache
  port [:pipeline_inst, :cr0_pg] => :cr0_pg
  port [:pipeline_inst, :cr0_wp] => :cr0_wp
  port [:pipeline_inst, :cr0_am] => :cr0_am
  port [:pipeline_inst, :cr0_cd] => :cr0_cd
  port [:pipeline_inst, :cr0_nw] => :cr0_nw
  port [:pipeline_inst, :acflag] => :acflag
  port [:pipeline_inst, :cr3] => :cr3
  port [:pipeline_inst, :prefetchfifo_accept_do] => :prefetchfifo_accept_do
  port :prefetchfifo_accept_data => [:pipeline_inst, :prefetchfifo_accept_data]
  port :prefetchfifo_accept_empty => [:pipeline_inst, :prefetchfifo_accept_empty]
  port [:pipeline_inst, :io_read_do] => :io_read_do
  port [:pipeline_inst, :io_read_address] => :io_read_address
  port [:pipeline_inst, :io_read_length] => :io_read_length
  port :io_read_data => [:pipeline_inst, :io_read_data]
  port :io_read_done => [:pipeline_inst, :io_read_done]
  port [:pipeline_inst, :read_do] => :read_do
  port :read_done => [:pipeline_inst, :read_done]
  port :read_page_fault => [:pipeline_inst, :read_page_fault]
  port :read_ac_fault => [:pipeline_inst, :read_ac_fault]
  port [:pipeline_inst, :read_cpl] => :read_cpl
  port [:pipeline_inst, :read_address] => :read_address
  port [:pipeline_inst, :read_length] => :read_length
  port [:pipeline_inst, :read_lock] => :read_lock
  port [:pipeline_inst, :read_rmw] => :read_rmw
  port :read_data => [:pipeline_inst, :read_data]
  port [:pipeline_inst, :tlbcheck_do] => :tlbcheck_do
  port :tlbcheck_done => [:pipeline_inst, :tlbcheck_done]
  port :tlbcheck_page_fault => [:pipeline_inst, :tlbcheck_page_fault]
  port [:pipeline_inst, :tlbcheck_address] => :tlbcheck_address
  port [:pipeline_inst, :tlbcheck_rw] => :tlbcheck_rw
  port [:pipeline_inst, :tlbflushsingle_do] => :tlbflushsingle_do
  port :tlbflushsingle_done => [:pipeline_inst, :tlbflushsingle_done]
  port [:pipeline_inst, :tlbflushsingle_address] => :tlbflushsingle_address
  port [:pipeline_inst, :tlbflushall_do] => :tlbflushall_do
  port [:pipeline_inst, :invdcode_do] => :invdcode_do
  port :invdcode_done => [:pipeline_inst, :invdcode_done]
  port [:pipeline_inst, :invddata_do] => :invddata_do
  port :invddata_done => [:pipeline_inst, :invddata_done]
  port [:pipeline_inst, :wbinvddata_do] => :wbinvddata_do
  port :wbinvddata_done => [:pipeline_inst, :wbinvddata_done]
  port :interrupt_do => [:pipeline_inst, :interrupt_do]
  port [:pipeline_inst, :wr_interrupt_possible] => :wr_interrupt_possible
  port [:pipeline_inst, :wr_string_in_progress_final] => :wr_string_in_progress_final
  port [:pipeline_inst, :wr_is_esp_speculative] => :wr_is_esp_speculative
  port [:pipeline_inst, :wr_int] => :wr_int
  port [:pipeline_inst, :wr_int_soft_int] => :wr_int_soft_int
  port [:pipeline_inst, :wr_int_soft_int_ib] => :wr_int_soft_int_ib
  port [:pipeline_inst, :wr_int_vector] => :wr_int_vector
  port [:pipeline_inst, :wr_exception_external_set] => :wr_exception_external_set
  port [:pipeline_inst, :wr_exception_finished] => :wr_exception_finished
  port :tlb_code_pf_cr2 => [:pipeline_inst, :tlb_code_pf_cr2]
  port :tlb_write_pf_cr2 => [:pipeline_inst, :tlb_write_pf_cr2]
  port :tlb_read_pf_cr2 => [:pipeline_inst, :tlb_read_pf_cr2]
  port :tlb_check_pf_cr2 => [:pipeline_inst, :tlb_check_pf_cr2]
  port [:pipeline_inst, :write_do] => :write_do
  port :write_done => [:pipeline_inst, :write_done]
  port :write_page_fault => [:pipeline_inst, :write_page_fault]
  port :write_ac_fault => [:pipeline_inst, :write_ac_fault]
  port [:pipeline_inst, :write_cpl] => :write_cpl
  port [:pipeline_inst, :write_address] => :write_address
  port [:pipeline_inst, :write_length] => :write_length
  port [:pipeline_inst, :write_lock] => :write_lock
  port [:pipeline_inst, :write_rmw] => :write_rmw
  port [:pipeline_inst, :write_data] => :write_data
  port [:pipeline_inst, :io_write_do] => :io_write_do
  port [:pipeline_inst, :io_write_address] => :io_write_address
  port [:pipeline_inst, :io_write_length] => :io_write_length
  port [:pipeline_inst, :io_write_data] => :io_write_data
  port :io_write_done => [:pipeline_inst, :io_write_done]

  behavior do
    avm_address <= cat(avm_address_pre[29..19], (avm_address_pre[18] & a20_enable), avm_address_pre[17..0])
    trace_arch_eip <= eip
    trace_wr_eip <= wr_eip
    trace_wr_consumed <= wr_consumed
    trace_cs_cache <= cs_cache
    trace_prefetch_eip <= prefetch_eip
    trace_prefetchfifo_accept_empty <= prefetchfifo_accept_empty
    trace_prefetchfifo_accept_do <= prefetchfifo_accept_do
    trace_rd_eip <= rd_eip
    trace_exe_eip <= exe_eip
    trace_exc_eip <= exc_eip
    trace_exc_vector <= exc_vector
  end
end
