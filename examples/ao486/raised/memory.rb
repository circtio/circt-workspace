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

# ao486/memory/memory.v:29 (fixed configuration)
class Memory < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "memory"
  end

  input :clk
  input :rst_n
  input :cache_disable
  input :read_do
  output :read_done
  output :read_page_fault
  output :read_ac_fault
  input :read_cpl, width: 2
  input :read_address, width: 32
  input :read_length, width: 4
  input :read_lock
  input :read_rmw
  output :read_data, width: 64
  input :write_do
  output :write_done
  output :write_page_fault
  output :write_ac_fault
  input :write_cpl, width: 2
  input :write_address, width: 32
  input :write_length, width: 3
  input :write_lock
  input :write_rmw
  input :write_data, width: 32
  input :tlbcheck_do
  output :tlbcheck_done
  output :tlbcheck_page_fault
  input :tlbcheck_address, width: 32
  input :tlbcheck_rw
  input :tlbflushsingle_do
  output :tlbflushsingle_done
  input :tlbflushsingle_address, width: 32
  input :tlbflushall_do
  input :invdcode_do
  output :invdcode_done
  input :invddata_do
  output :invddata_done
  input :wbinvddata_do
  output :wbinvddata_done
  input :prefetch_cpl, width: 2
  input :prefetch_eip, width: 32
  input :cs_cache, width: 64
  input :cr0_pg
  input :cr0_wp
  input :cr0_am
  input :cr0_cd
  input :cr0_nw
  input :acflag
  input :cr3, width: 32
  input :prefetchfifo_accept_do
  output :prefetchfifo_accept_data, width: 68
  output :prefetchfifo_accept_empty
  input :pipeline_after_read_empty
  input :pipeline_after_prefetch_empty
  output :tlb_code_pf_cr2, width: 32
  output :tlb_code_pf_error_code, width: 16
  output :tlb_check_pf_cr2, width: 32
  output :tlb_check_pf_error_code, width: 16
  output :tlb_write_pf_cr2, width: 32
  output :tlb_write_pf_error_code, width: 16
  output :tlb_read_pf_cr2, width: 32
  output :tlb_read_pf_error_code, width: 16
  input :pr_reset
  input :rd_reset
  input :exe_reset
  input :wr_reset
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

  wire :req_readcode_do
  wire :req_readcode_done
  wire :req_readcode_address, width: 32
  wire :req_readcode_partial, width: 32
  wire :req_dcacheread_do
  wire :req_dcacheread_done
  wire :req_dcacheread_length, width: 4
  wire :req_dcacheread_cache_disable
  wire :req_dcacheread_address, width: 32
  wire :req_dcacheread_data, width: 64
  wire :resp_dcacheread_do
  wire :resp_dcacheread_done
  wire :resp_dcacheread_length, width: 4
  wire :resp_dcacheread_cache_disable
  wire :resp_dcacheread_address, width: 32
  wire :resp_dcacheread_data, width: 64
  wire :req_dcachewrite_do
  wire :req_dcachewrite_done
  wire :req_dcachewrite_length, width: 3
  wire :req_dcachewrite_cache_disable
  wire :req_dcachewrite_address, width: 32
  wire :req_dcachewrite_write_through
  wire :req_dcachewrite_data, width: 32
  wire :resp_dcachewrite_do
  wire :resp_dcachewrite_done
  wire :resp_dcachewrite_length, width: 3
  wire :resp_dcachewrite_cache_disable
  wire :resp_dcachewrite_address, width: 32
  wire :resp_dcachewrite_write_through
  wire :resp_dcachewrite_data, width: 32
  wire :tlbread_do
  wire :tlbread_done
  wire :tlbread_page_fault
  wire :tlbread_ac_fault
  wire :tlbread_retry
  wire :tlbread_cpl, width: 2
  wire :tlbread_address, width: 32
  wire :tlbread_length, width: 4
  wire :tlbread_length_full, width: 4
  wire :tlbread_lock
  wire :tlbread_rmw
  wire :tlbread_data, width: 64
  wire :tlbwrite_do
  wire :tlbwrite_done
  wire :tlbwrite_page_fault
  wire :tlbwrite_ac_fault
  wire :tlbwrite_cpl, width: 2
  wire :tlbwrite_address, width: 32
  wire :tlbwrite_length, width: 3
  wire :tlbwrite_length_full, width: 3
  wire :tlbwrite_lock
  wire :tlbwrite_rmw
  wire :tlbwrite_data, width: 32
  wire :reset_prefetch
  wire :icacheread_do
  wire :icacheread_address, width: 32
  wire :icacheread_length, width: 5
  wire :prefetchfifo_write_do
  wire :prefetchfifo_write_data, width: 36
  wire :prefetched_do
  wire :prefetched_length, width: 5
  wire :prefetch_address, width: 32
  wire :prefetch_length, width: 5
  wire :prefetch_su
  wire :delivered_eip, width: 32
  wire :prefetchfifo_signal_limit_do
  wire :prefetchfifo_signal_pf_do
  wire :prefetchfifo_used, width: 5
  wire :tlbcoderequest_do
  wire :tlbcoderequest_address, width: 32
  wire :tlbcoderequest_su
  wire :tlbcode_do
  wire :tlbcode_linear, width: 32
  wire :tlbcode_physical, width: 32
  wire :tlbcode_cache_disable
  wire :snoop_addr, width: 26
  wire :snoop_data, width: 32
  wire :snoop_be, width: 4
  wire :snoop_we
  wire :avalon_mem_inst_readburst_data_out, width: 96
  wire :prefetch_inst_prefetched_accept_length, width: 4
  wire :prefetch_fifo_inst_pr_reset
  wire :prefetch_control_inst_pr_reset

  instance :link_dcacheread_inst, LinkDcacheread
  port :clk => [:link_dcacheread_inst, :clk]
  port :rst_n => [:link_dcacheread_inst, :rst_n]
  port :req_dcacheread_do => [:link_dcacheread_inst, :req_dcacheread_do]
  port [:link_dcacheread_inst, :req_dcacheread_done] => :req_dcacheread_done
  port :req_dcacheread_length => [:link_dcacheread_inst, :req_dcacheread_length]
  port :req_dcacheread_cache_disable => [:link_dcacheread_inst, :req_dcacheread_cache_disable]
  port :req_dcacheread_address => [:link_dcacheread_inst, :req_dcacheread_address]
  port [:link_dcacheread_inst, :req_dcacheread_data] => :req_dcacheread_data
  port [:link_dcacheread_inst, :resp_dcacheread_do] => :resp_dcacheread_do
  port :resp_dcacheread_done => [:link_dcacheread_inst, :resp_dcacheread_done]
  port [:link_dcacheread_inst, :resp_dcacheread_length] => :resp_dcacheread_length
  port [:link_dcacheread_inst, :resp_dcacheread_cache_disable] => :resp_dcacheread_cache_disable
  port [:link_dcacheread_inst, :resp_dcacheread_address] => :resp_dcacheread_address
  port :resp_dcacheread_data => [:link_dcacheread_inst, :resp_dcacheread_data]

  instance :link_dcachewrite_inst, LinkDcachewrite
  port :clk => [:link_dcachewrite_inst, :clk]
  port :rst_n => [:link_dcachewrite_inst, :rst_n]
  port :req_dcachewrite_do => [:link_dcachewrite_inst, :req_dcachewrite_do]
  port [:link_dcachewrite_inst, :req_dcachewrite_done] => :req_dcachewrite_done
  port :req_dcachewrite_length => [:link_dcachewrite_inst, :req_dcachewrite_length]
  port :req_dcachewrite_cache_disable => [:link_dcachewrite_inst, :req_dcachewrite_cache_disable]
  port :req_dcachewrite_address => [:link_dcachewrite_inst, :req_dcachewrite_address]
  port :req_dcachewrite_write_through => [:link_dcachewrite_inst, :req_dcachewrite_write_through]
  port :req_dcachewrite_data => [:link_dcachewrite_inst, :req_dcachewrite_data]
  port [:link_dcachewrite_inst, :resp_dcachewrite_do] => :resp_dcachewrite_do
  port :resp_dcachewrite_done => [:link_dcachewrite_inst, :resp_dcachewrite_done]
  port [:link_dcachewrite_inst, :resp_dcachewrite_length] => :resp_dcachewrite_length
  port [:link_dcachewrite_inst, :resp_dcachewrite_cache_disable] => :resp_dcachewrite_cache_disable
  port [:link_dcachewrite_inst, :resp_dcachewrite_address] => :resp_dcachewrite_address
  port [:link_dcachewrite_inst, :resp_dcachewrite_write_through] => :resp_dcachewrite_write_through
  port [:link_dcachewrite_inst, :resp_dcachewrite_data] => :resp_dcachewrite_data

  instance :avalon_mem_inst, AvalonMem
  port :clk => [:avalon_mem_inst, :clk]
  port :rst_n => [:avalon_mem_inst, :rst_n]
  port :resp_dcachewrite_do => [:avalon_mem_inst, :writeburst_do]
  port [:avalon_mem_inst, :writeburst_done] => :resp_dcachewrite_done
  port :resp_dcachewrite_address => [:avalon_mem_inst, :writeburst_address]
  port :resp_dcachewrite_length => [:avalon_mem_inst, :writeburst_length]
  port :resp_dcachewrite_data => [:avalon_mem_inst, :writeburst_data_in]
  port :resp_dcacheread_do => [:avalon_mem_inst, :readburst_do]
  port [:avalon_mem_inst, :readburst_done] => :resp_dcacheread_done
  port :resp_dcacheread_address => [:avalon_mem_inst, :readburst_address]
  port :resp_dcacheread_length => [:avalon_mem_inst, :readburst_length]
  port [:avalon_mem_inst, :readburst_data_out] => :avalon_mem_inst_readburst_data_out
  port :req_readcode_do => [:avalon_mem_inst, :readcode_do]
  port [:avalon_mem_inst, :readcode_done] => :req_readcode_done
  port :req_readcode_address => [:avalon_mem_inst, :readcode_address]
  port [:avalon_mem_inst, :readcode_partial] => :req_readcode_partial
  port [:avalon_mem_inst, :snoop_addr] => :snoop_addr
  port [:avalon_mem_inst, :snoop_data] => :snoop_data
  port [:avalon_mem_inst, :snoop_be] => :snoop_be
  port [:avalon_mem_inst, :snoop_we] => :snoop_we
  port [:avalon_mem_inst, :avm_address] => :avm_address
  port [:avalon_mem_inst, :avm_writedata] => :avm_writedata
  port [:avalon_mem_inst, :avm_byteenable] => :avm_byteenable
  port [:avalon_mem_inst, :avm_burstcount] => :avm_burstcount
  port [:avalon_mem_inst, :avm_write] => :avm_write
  port [:avalon_mem_inst, :avm_read] => :avm_read
  port :avm_waitrequest => [:avalon_mem_inst, :avm_waitrequest]
  port :avm_readdatavalid => [:avalon_mem_inst, :avm_readdatavalid]
  port :avm_readdata => [:avalon_mem_inst, :avm_readdata]
  port :dma_address => [:avalon_mem_inst, :dma_address]
  port :dma_16bit => [:avalon_mem_inst, :dma_16bit]
  port :dma_write => [:avalon_mem_inst, :dma_write]
  port :dma_writedata => [:avalon_mem_inst, :dma_writedata]
  port :dma_read => [:avalon_mem_inst, :dma_read]
  port [:avalon_mem_inst, :dma_readdata] => :dma_readdata
  port [:avalon_mem_inst, :dma_readdatavalid] => :dma_readdatavalid
  port [:avalon_mem_inst, :dma_waitrequest] => :dma_waitrequest

  instance :icache_inst, Icache
  port :clk => [:icache_inst, :clk]
  port :rst_n => [:icache_inst, :rst_n]
  port :cache_disable => [:icache_inst, :cache_disable]
  port :pr_reset => [:icache_inst, :pr_reset]
  port :prefetch_address => [:icache_inst, :prefetch_address]
  port :delivered_eip => [:icache_inst, :delivered_eip]
  port [:icache_inst, :reset_prefetch] => :reset_prefetch
  port :icacheread_do => [:icache_inst, :icacheread_do]
  port :icacheread_address => [:icache_inst, :icacheread_address]
  port :icacheread_length => [:icache_inst, :icacheread_length]
  port [:icache_inst, :readcode_do] => :req_readcode_do
  port :req_readcode_done => [:icache_inst, :readcode_done]
  port [:icache_inst, :readcode_address] => :req_readcode_address
  port :req_readcode_partial => [:icache_inst, :readcode_partial]
  port [:icache_inst, :prefetchfifo_write_do] => :prefetchfifo_write_do
  port [:icache_inst, :prefetchfifo_write_data] => :prefetchfifo_write_data
  port [:icache_inst, :prefetched_do] => :prefetched_do
  port [:icache_inst, :prefetched_length] => :prefetched_length
  port :snoop_addr => [:icache_inst, :snoop_addr]
  port :snoop_data => [:icache_inst, :snoop_data]
  port :snoop_be => [:icache_inst, :snoop_be]
  port :snoop_we => [:icache_inst, :snoop_we]

  instance :memory_read_inst, MemoryRead
  port :clk => [:memory_read_inst, :clk]
  port :rst_n => [:memory_read_inst, :rst_n]
  port :rd_reset => [:memory_read_inst, :rd_reset]
  port :read_do => [:memory_read_inst, :read_do]
  port [:memory_read_inst, :read_done] => :read_done
  port [:memory_read_inst, :read_page_fault] => :read_page_fault
  port [:memory_read_inst, :read_ac_fault] => :read_ac_fault
  port :read_cpl => [:memory_read_inst, :read_cpl]
  port :read_address => [:memory_read_inst, :read_address]
  port :read_length => [:memory_read_inst, :read_length]
  port :read_lock => [:memory_read_inst, :read_lock]
  port :read_rmw => [:memory_read_inst, :read_rmw]
  port [:memory_read_inst, :read_data] => :read_data
  port [:memory_read_inst, :tlbread_do] => :tlbread_do
  port :tlbread_done => [:memory_read_inst, :tlbread_done]
  port :tlbread_page_fault => [:memory_read_inst, :tlbread_page_fault]
  port :tlbread_ac_fault => [:memory_read_inst, :tlbread_ac_fault]
  port :tlbread_retry => [:memory_read_inst, :tlbread_retry]
  port [:memory_read_inst, :tlbread_cpl] => :tlbread_cpl
  port [:memory_read_inst, :tlbread_address] => :tlbread_address
  port [:memory_read_inst, :tlbread_length] => :tlbread_length
  port [:memory_read_inst, :tlbread_length_full] => :tlbread_length_full
  port [:memory_read_inst, :tlbread_lock] => :tlbread_lock
  port [:memory_read_inst, :tlbread_rmw] => :tlbread_rmw
  port :tlbread_data => [:memory_read_inst, :tlbread_data]

  instance :memory_write_inst, MemoryWrite
  port :clk => [:memory_write_inst, :clk]
  port :rst_n => [:memory_write_inst, :rst_n]
  port :wr_reset => [:memory_write_inst, :wr_reset]
  port :write_do => [:memory_write_inst, :write_do]
  port [:memory_write_inst, :write_done] => :write_done
  port [:memory_write_inst, :write_page_fault] => :write_page_fault
  port [:memory_write_inst, :write_ac_fault] => :write_ac_fault
  port :write_cpl => [:memory_write_inst, :write_cpl]
  port :write_address => [:memory_write_inst, :write_address]
  port :write_length => [:memory_write_inst, :write_length]
  port :write_lock => [:memory_write_inst, :write_lock]
  port :write_rmw => [:memory_write_inst, :write_rmw]
  port :write_data => [:memory_write_inst, :write_data]
  port [:memory_write_inst, :tlbwrite_do] => :tlbwrite_do
  port :tlbwrite_done => [:memory_write_inst, :tlbwrite_done]
  port :tlbwrite_page_fault => [:memory_write_inst, :tlbwrite_page_fault]
  port :tlbwrite_ac_fault => [:memory_write_inst, :tlbwrite_ac_fault]
  port [:memory_write_inst, :tlbwrite_cpl] => :tlbwrite_cpl
  port [:memory_write_inst, :tlbwrite_address] => :tlbwrite_address
  port [:memory_write_inst, :tlbwrite_length] => :tlbwrite_length
  port [:memory_write_inst, :tlbwrite_length_full] => :tlbwrite_length_full
  port [:memory_write_inst, :tlbwrite_lock] => :tlbwrite_lock
  port [:memory_write_inst, :tlbwrite_rmw] => :tlbwrite_rmw
  port [:memory_write_inst, :tlbwrite_data] => :tlbwrite_data

  instance :prefetch_inst, Prefetch
  port :clk => [:prefetch_inst, :clk]
  port :rst_n => [:prefetch_inst, :rst_n]
  port :pr_reset => [:prefetch_inst, :pr_reset]
  port :reset_prefetch => [:prefetch_inst, :reset_prefetch]
  port :prefetch_cpl => [:prefetch_inst, :prefetch_cpl]
  port :prefetch_eip => [:prefetch_inst, :prefetch_eip]
  port :cs_cache => [:prefetch_inst, :cs_cache]
  port [:prefetch_inst, :prefetch_address] => :prefetch_address
  port [:prefetch_inst, :prefetch_length] => :prefetch_length
  port [:prefetch_inst, :prefetch_su] => :prefetch_su
  port :prefetched_do => [:prefetch_inst, :prefetched_do]
  port :prefetched_length => [:prefetch_inst, :prefetched_length]
  port :prefetchfifo_accept_do => [:prefetch_inst, :prefetched_accept_do]
  port :prefetch_inst_prefetched_accept_length => [:prefetch_inst, :prefetched_accept_length]
  port [:prefetch_inst, :prefetchfifo_signal_limit_do] => :prefetchfifo_signal_limit_do
  port [:prefetch_inst, :delivered_eip] => :delivered_eip

  instance :prefetch_fifo_inst, PrefetchFifo
  port :clk => [:prefetch_fifo_inst, :clk]
  port :rst_n => [:prefetch_fifo_inst, :rst_n]
  port :prefetch_fifo_inst_pr_reset => [:prefetch_fifo_inst, :pr_reset]
  port :prefetchfifo_signal_limit_do => [:prefetch_fifo_inst, :prefetchfifo_signal_limit_do]
  port :prefetchfifo_signal_pf_do => [:prefetch_fifo_inst, :prefetchfifo_signal_pf_do]
  port :prefetchfifo_write_do => [:prefetch_fifo_inst, :prefetchfifo_write_do]
  port :prefetchfifo_write_data => [:prefetch_fifo_inst, :prefetchfifo_write_data]
  port [:prefetch_fifo_inst, :prefetchfifo_used] => :prefetchfifo_used
  port :prefetchfifo_accept_do => [:prefetch_fifo_inst, :prefetchfifo_accept_do]
  port [:prefetch_fifo_inst, :prefetchfifo_accept_data] => :prefetchfifo_accept_data
  port [:prefetch_fifo_inst, :prefetchfifo_accept_empty] => :prefetchfifo_accept_empty

  instance :prefetch_control_inst, PrefetchControl
  port :clk => [:prefetch_control_inst, :clk]
  port :rst_n => [:prefetch_control_inst, :rst_n]
  port :prefetch_control_inst_pr_reset => [:prefetch_control_inst, :pr_reset]
  port :prefetch_address => [:prefetch_control_inst, :prefetch_address]
  port :prefetch_length => [:prefetch_control_inst, :prefetch_length]
  port :prefetch_su => [:prefetch_control_inst, :prefetch_su]
  port :prefetchfifo_used => [:prefetch_control_inst, :prefetchfifo_used]
  port [:prefetch_control_inst, :tlbcoderequest_do] => :tlbcoderequest_do
  port [:prefetch_control_inst, :tlbcoderequest_address] => :tlbcoderequest_address
  port [:prefetch_control_inst, :tlbcoderequest_su] => :tlbcoderequest_su
  port :tlbcode_do => [:prefetch_control_inst, :tlbcode_do]
  port :tlbcode_linear => [:prefetch_control_inst, :tlbcode_linear]
  port :tlbcode_physical => [:prefetch_control_inst, :tlbcode_physical]
  port :tlbcode_cache_disable => [:prefetch_control_inst, :tlbcode_cache_disable]
  port [:prefetch_control_inst, :icacheread_do] => :icacheread_do
  port [:prefetch_control_inst, :icacheread_address] => :icacheread_address
  port [:prefetch_control_inst, :icacheread_length] => :icacheread_length

  instance :tlb_inst, Tlb
  port :clk => [:tlb_inst, :clk]
  port :rst_n => [:tlb_inst, :rst_n]
  port :pr_reset => [:tlb_inst, :pr_reset]
  port :rd_reset => [:tlb_inst, :rd_reset]
  port :exe_reset => [:tlb_inst, :exe_reset]
  port :wr_reset => [:tlb_inst, :wr_reset]
  port :cr0_pg => [:tlb_inst, :cr0_pg]
  port :cr0_wp => [:tlb_inst, :cr0_wp]
  port :cr0_am => [:tlb_inst, :cr0_am]
  port :cr0_cd => [:tlb_inst, :cr0_cd]
  port :cr0_nw => [:tlb_inst, :cr0_nw]
  port :acflag => [:tlb_inst, :acflag]
  port :cr3 => [:tlb_inst, :cr3]
  port :pipeline_after_read_empty => [:tlb_inst, :pipeline_after_read_empty]
  port :pipeline_after_prefetch_empty => [:tlb_inst, :pipeline_after_prefetch_empty]
  port [:tlb_inst, :tlb_code_pf_cr2] => :tlb_code_pf_cr2
  port [:tlb_inst, :tlb_code_pf_error_code] => :tlb_code_pf_error_code
  port [:tlb_inst, :tlb_check_pf_cr2] => :tlb_check_pf_cr2
  port [:tlb_inst, :tlb_check_pf_error_code] => :tlb_check_pf_error_code
  port [:tlb_inst, :tlb_write_pf_cr2] => :tlb_write_pf_cr2
  port [:tlb_inst, :tlb_write_pf_error_code] => :tlb_write_pf_error_code
  port [:tlb_inst, :tlb_read_pf_cr2] => :tlb_read_pf_cr2
  port [:tlb_inst, :tlb_read_pf_error_code] => :tlb_read_pf_error_code
  port :tlbflushsingle_do => [:tlb_inst, :tlbflushsingle_do]
  port [:tlb_inst, :tlbflushsingle_done] => :tlbflushsingle_done
  port :tlbflushsingle_address => [:tlb_inst, :tlbflushsingle_address]
  port :tlbflushall_do => [:tlb_inst, :tlbflushall_do]
  port :tlbread_do => [:tlb_inst, :tlbread_do]
  port [:tlb_inst, :tlbread_done] => :tlbread_done
  port [:tlb_inst, :tlbread_page_fault] => :tlbread_page_fault
  port [:tlb_inst, :tlbread_ac_fault] => :tlbread_ac_fault
  port [:tlb_inst, :tlbread_retry] => :tlbread_retry
  port :tlbread_cpl => [:tlb_inst, :tlbread_cpl]
  port :tlbread_address => [:tlb_inst, :tlbread_address]
  port :tlbread_length => [:tlb_inst, :tlbread_length]
  port :tlbread_length_full => [:tlb_inst, :tlbread_length_full]
  port :tlbread_lock => [:tlb_inst, :tlbread_lock]
  port :tlbread_rmw => [:tlb_inst, :tlbread_rmw]
  port [:tlb_inst, :tlbread_data] => :tlbread_data
  port :tlbwrite_do => [:tlb_inst, :tlbwrite_do]
  port [:tlb_inst, :tlbwrite_done] => :tlbwrite_done
  port [:tlb_inst, :tlbwrite_page_fault] => :tlbwrite_page_fault
  port [:tlb_inst, :tlbwrite_ac_fault] => :tlbwrite_ac_fault
  port :tlbwrite_cpl => [:tlb_inst, :tlbwrite_cpl]
  port :tlbwrite_address => [:tlb_inst, :tlbwrite_address]
  port :tlbwrite_length => [:tlb_inst, :tlbwrite_length]
  port :tlbwrite_length_full => [:tlb_inst, :tlbwrite_length_full]
  port :tlbwrite_lock => [:tlb_inst, :tlbwrite_lock]
  port :tlbwrite_rmw => [:tlb_inst, :tlbwrite_rmw]
  port :tlbwrite_data => [:tlb_inst, :tlbwrite_data]
  port :tlbcheck_do => [:tlb_inst, :tlbcheck_do]
  port [:tlb_inst, :tlbcheck_done] => :tlbcheck_done
  port [:tlb_inst, :tlbcheck_page_fault] => :tlbcheck_page_fault
  port :tlbcheck_address => [:tlb_inst, :tlbcheck_address]
  port :tlbcheck_rw => [:tlb_inst, :tlbcheck_rw]
  port [:tlb_inst, :dcacheread_do] => :req_dcacheread_do
  port :req_dcacheread_done => [:tlb_inst, :dcacheread_done]
  port [:tlb_inst, :dcacheread_length] => :req_dcacheread_length
  port [:tlb_inst, :dcacheread_cache_disable] => :req_dcacheread_cache_disable
  port [:tlb_inst, :dcacheread_address] => :req_dcacheread_address
  port :req_dcacheread_data => [:tlb_inst, :dcacheread_data]
  port [:tlb_inst, :dcachewrite_do] => :req_dcachewrite_do
  port :req_dcachewrite_done => [:tlb_inst, :dcachewrite_done]
  port [:tlb_inst, :dcachewrite_length] => :req_dcachewrite_length
  port [:tlb_inst, :dcachewrite_cache_disable] => :req_dcachewrite_cache_disable
  port [:tlb_inst, :dcachewrite_address] => :req_dcachewrite_address
  port [:tlb_inst, :dcachewrite_write_through] => :req_dcachewrite_write_through
  port [:tlb_inst, :dcachewrite_data] => :req_dcachewrite_data
  port :tlbcoderequest_do => [:tlb_inst, :tlbcoderequest_do]
  port :tlbcoderequest_address => [:tlb_inst, :tlbcoderequest_address]
  port :tlbcoderequest_su => [:tlb_inst, :tlbcoderequest_su]
  port [:tlb_inst, :tlbcode_do] => :tlbcode_do
  port [:tlb_inst, :tlbcode_linear] => :tlbcode_linear
  port [:tlb_inst, :tlbcode_physical] => :tlbcode_physical
  port [:tlb_inst, :tlbcode_cache_disable] => :tlbcode_cache_disable
  port [:tlb_inst, :prefetchfifo_signal_pf_do] => :prefetchfifo_signal_pf_do

  behavior do
    invddata_done <= lit(1, width: 1)
    wbinvddata_done <= lit(1, width: 1)
    invdcode_done <= lit(1, width: 1)
    resp_dcacheread_data <= avalon_mem_inst_readburst_data_out.resize(64)
    prefetch_inst_prefetched_accept_length <= prefetchfifo_accept_data[67..64]
    prefetch_fifo_inst_pr_reset <= (pr_reset | reset_prefetch)
    prefetch_control_inst_pr_reset <= (pr_reset | reset_prefetch)
  end
end
