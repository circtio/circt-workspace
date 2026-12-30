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

# ao486/memory/tlb.v:31 (fixed configuration)
class Tlb < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "tlb"
  end

  STATE_LOAD_PTE_END = 5
  STATE_IDLE = 0
  STATE_WRITE_DOUBLE = 13
  WRITE_DOUBLE_CHECK = 1
  STATE_WRITE_WAIT = 12
  STATE_READ_WAIT = 16
  STATE_READ_CHECK = 14
  STATE_WRITE_CHECK = 10
  WRITE_DOUBLE_NONE = 0
  STATE_CHECK_CHECK = 9
  STATE_CODE_CHECK = 1
  STATE_LOAD_PDE = 2
  TYPE_CODE = 0
  TYPE_CHECK = 1
  TYPE_WRITE = 2
  TYPE_READ = 3
  STATE_LOAD_PTE_START = 3
  STATE_RETRY = 17
  STATE_LOAD_PTE = 4
  STATE_READ_WAIT_START = 15
  STATE_SAVE_PDE = 6
  STATE_SAVE_PTE_START = 7
  STATE_WRITE_WAIT_START = 11
  STATE_SAVE_PTE = 8
  WRITE_DOUBLE_RESTART = 2

  input :clk
  input :rst_n
  input :pr_reset
  input :rd_reset
  input :exe_reset
  input :wr_reset
  input :cr0_pg
  input :cr0_wp
  input :cr0_am
  input :cr0_cd
  input :cr0_nw
  input :acflag
  input :cr3, width: 32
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
  input :tlbflushsingle_do
  output :tlbflushsingle_done
  input :tlbflushsingle_address, width: 32
  input :tlbflushall_do
  input :tlbread_do
  output :tlbread_done
  output :tlbread_page_fault
  output :tlbread_ac_fault
  output :tlbread_retry
  input :tlbread_cpl, width: 2
  input :tlbread_address, width: 32
  input :tlbread_length, width: 4
  input :tlbread_length_full, width: 4
  input :tlbread_lock
  input :tlbread_rmw
  output :tlbread_data, width: 64
  input :tlbwrite_do
  output :tlbwrite_done
  output :tlbwrite_page_fault
  output :tlbwrite_ac_fault
  input :tlbwrite_cpl, width: 2
  input :tlbwrite_address, width: 32
  input :tlbwrite_length, width: 3
  input :tlbwrite_length_full, width: 3
  input :tlbwrite_lock
  input :tlbwrite_rmw
  input :tlbwrite_data, width: 32
  input :tlbcheck_do
  output :tlbcheck_done
  output :tlbcheck_page_fault
  input :tlbcheck_address, width: 32
  input :tlbcheck_rw
  output :dcacheread_do
  input :dcacheread_done
  output :dcacheread_length, width: 4
  output :dcacheread_cache_disable
  output :dcacheread_address, width: 32
  input :dcacheread_data, width: 64
  output :dcachewrite_do
  input :dcachewrite_done
  output :dcachewrite_length, width: 3
  output :dcachewrite_cache_disable
  output :dcachewrite_address, width: 32
  output :dcachewrite_write_through
  output :dcachewrite_data, width: 32
  input :tlbcoderequest_do
  input :tlbcoderequest_address, width: 32
  input :tlbcoderequest_su
  output :tlbcode_do
  output :tlbcode_linear, width: 32
  output :tlbcode_physical, width: 32
  output :tlbcode_cache_disable
  output :prefetchfifo_signal_pf_do

  wire :state, width: 5
  wire :linear, width: 32
  wire :su
  wire :rw
  wire :wp
  wire :current_type, width: 2
  wire :pde, width: 32
  wire :pte, width: 32
  wire :code_pf
  wire :check_pf
  wire :write_pf
  wire :write_ac
  wire :read_pf
  wire :read_ac
  wire :pr_reset_waiting
  wire :tlbflushall_do_waiting
  wire :write_double_state, width: 2
  wire :write_double_linear, width: 32
  wire :memtype_physical, width: 32
  wire :memtype_cache_disable
  wire :memtype_write_transparent
  wire :rw_entry
  wire :su_entry
  wire :fault
  wire :rw_entry_before_pte
  wire :su_entry_before_pte
  wire :fault_before_pte
  wire :cr3_base, width: 32
  wire :cr3_pwt
  wire :cr3_pcd
  wire :translate_combined_rw
  wire :translate_combined_su
  wire :translate_do
  wire :translate_valid
  wire :translate_physical, width: 32
  wire :translate_pwt
  wire :translate_pcd
  wire :tlbregs_write_do
  wire :tlbregs_write_linear, width: 32
  wire :tlbregs_write_physical, width: 32
  wire :tlbregs_write_pwt
  wire :tlbregs_write_pcd
  wire :tlbregs_write_combined_rw
  wire :tlbregs_write_combined_su
  wire :code_pf_to_reg
  wire :check_pf_to_reg
  wire :read_pf_to_reg
  wire :read_ac_to_reg
  wire :write_pf_to_reg
  wire :write_ac_to_reg
  wire :tlbregs_tlbflushsingle_do
  wire :tlbregs_tlbflushall_do
  wire :_unused_ok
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
  wire :cond_12
  wire :cond_13
  wire :cond_14
  wire :cond_15
  wire :cond_16
  wire :cond_17
  wire :cond_18
  wire :cond_19
  wire :cond_20
  wire :cond_21
  wire :cond_22
  wire :cond_23
  wire :cond_24
  wire :cond_25
  wire :cond_26
  wire :cond_27
  wire :cond_28
  wire :cond_29
  wire :cond_30
  wire :cond_31
  wire :cond_32
  wire :cond_33
  wire :cond_34
  wire :cond_35
  wire :cond_36
  wire :cond_37
  wire :cond_38
  wire :cond_39
  wire :cond_40
  wire :cond_41
  wire :cond_42
  wire :cond_43
  wire :current_type_to_reg, width: 2
  wire :pde_to_reg, width: 32
  wire :state_to_reg, width: 5
  wire :tlb_read_pf_cr2_to_reg, width: 32
  wire :tlb_code_pf_cr2_to_reg, width: 32
  wire :su_to_reg
  wire :tlb_check_pf_error_code_to_reg, width: 16
  wire :tlb_write_pf_error_code_to_reg, width: 16
  wire :write_double_linear_to_reg, width: 32
  wire :linear_to_reg, width: 32
  wire :tlb_code_pf_error_code_to_reg, width: 16
  wire :wp_to_reg
  wire :tlbcheck_done_to_reg
  wire :tlb_write_pf_cr2_to_reg, width: 32
  wire :pte_to_reg, width: 32
  wire :tlb_check_pf_cr2_to_reg, width: 32
  wire :tlb_read_pf_error_code_to_reg, width: 16
  wire :write_double_state_to_reg, width: 2
  wire :rw_to_reg

  instance :tlb_memtype_inst, TlbMemtype
  port :memtype_physical => [:tlb_memtype_inst, :physical]
  port [:tlb_memtype_inst, :cache_disable] => :memtype_cache_disable
  port [:tlb_memtype_inst, :write_transparent] => :memtype_write_transparent

  instance :tlb_regs_inst, TlbRegs
  port :clk => [:tlb_regs_inst, :clk]
  port :rst_n => [:tlb_regs_inst, :rst_n]
  port :tlbregs_tlbflushsingle_do => [:tlb_regs_inst, :tlbflushsingle_do]
  port :tlbflushsingle_address => [:tlb_regs_inst, :tlbflushsingle_address]
  port :tlbregs_tlbflushall_do => [:tlb_regs_inst, :tlbflushall_do]
  port :rw => [:tlb_regs_inst, :rw]
  port :tlbregs_write_do => [:tlb_regs_inst, :tlbregs_write_do]
  port :tlbregs_write_linear => [:tlb_regs_inst, :tlbregs_write_linear]
  port :tlbregs_write_physical => [:tlb_regs_inst, :tlbregs_write_physical]
  port :tlbregs_write_pwt => [:tlb_regs_inst, :tlbregs_write_pwt]
  port :tlbregs_write_pcd => [:tlb_regs_inst, :tlbregs_write_pcd]
  port :tlbregs_write_combined_rw => [:tlb_regs_inst, :tlbregs_write_combined_rw]
  port :tlbregs_write_combined_su => [:tlb_regs_inst, :tlbregs_write_combined_su]
  port :translate_do => [:tlb_regs_inst, :translate_do]
  port :linear => [:tlb_regs_inst, :translate_linear]
  port [:tlb_regs_inst, :translate_valid] => :translate_valid
  port [:tlb_regs_inst, :translate_physical] => :translate_physical
  port [:tlb_regs_inst, :translate_pwt] => :translate_pwt
  port [:tlb_regs_inst, :translate_pcd] => :translate_pcd
  port [:tlb_regs_inst, :translate_combined_rw] => :translate_combined_rw
  port [:tlb_regs_inst, :translate_combined_su] => :translate_combined_su

  sequential clock: :clk do
    code_pf <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(pr_reset, lit(0, width: 1), code_pf_to_reg))
  end

  sequential clock: :clk do
    check_pf <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(exe_reset, lit(0, width: 1), check_pf_to_reg))
  end

  sequential clock: :clk do
    read_pf <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(rd_reset, lit(0, width: 1), read_pf_to_reg))
  end

  sequential clock: :clk do
    read_ac <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(rd_reset, lit(0, width: 1), read_ac_to_reg))
  end

  sequential clock: :clk do
    write_pf <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(wr_reset, lit(0, width: 1), write_pf_to_reg))
  end

  sequential clock: :clk do
    write_ac <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(wr_reset, lit(0, width: 1), write_ac_to_reg))
  end

  sequential clock: :clk do
    _pr_reset_waiting_1 = mux((pr_reset & (state != lit(STATE_IDLE, width: 5))), lit(1, width: 1), mux((state == lit(STATE_IDLE, width: 5)), lit(0, width: 1), pr_reset_waiting))
    pr_reset_waiting <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _pr_reset_waiting_1)
  end

  sequential clock: :clk do
    _tlbflushall_do_waiting_2 = mux((tlbflushall_do & (state != lit(STATE_IDLE, width: 5))), lit(1, width: 1), mux(tlbregs_tlbflushall_do, lit(0, width: 1), tlbflushall_do_waiting))
    tlbflushall_do_waiting <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _tlbflushall_do_waiting_2)
  end

  sequential clock: :clk do
    current_type <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), current_type_to_reg)
  end

  sequential clock: :clk do
    pde <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), pde_to_reg)
  end

  sequential clock: :clk do
    state <= mux((rst_n == lit(0, width: 1)), lit(0, width: 5), state_to_reg)
  end

  sequential clock: :clk do
    tlb_read_pf_cr2 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), tlb_read_pf_cr2_to_reg)
  end

  sequential clock: :clk do
    tlb_code_pf_cr2 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), tlb_code_pf_cr2_to_reg)
  end

  sequential clock: :clk do
    su <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), su_to_reg)
  end

  sequential clock: :clk do
    tlb_check_pf_error_code <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), tlb_check_pf_error_code_to_reg)
  end

  sequential clock: :clk do
    tlb_write_pf_error_code <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), tlb_write_pf_error_code_to_reg)
  end

  sequential clock: :clk do
    write_double_linear <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), write_double_linear_to_reg)
  end

  sequential clock: :clk do
    linear <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), linear_to_reg)
  end

  sequential clock: :clk do
    tlb_code_pf_error_code <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), tlb_code_pf_error_code_to_reg)
  end

  sequential clock: :clk do
    wp <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), wp_to_reg)
  end

  sequential clock: :clk do
    tlbcheck_done <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), tlbcheck_done_to_reg)
  end

  sequential clock: :clk do
    tlb_write_pf_cr2 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), tlb_write_pf_cr2_to_reg)
  end

  sequential clock: :clk do
    pte <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), pte_to_reg)
  end

  sequential clock: :clk do
    tlb_check_pf_cr2 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), tlb_check_pf_cr2_to_reg)
  end

  sequential clock: :clk do
    tlb_read_pf_error_code <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), tlb_read_pf_error_code_to_reg)
  end

  sequential clock: :clk do
    write_double_state <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), write_double_state_to_reg)
  end

  sequential clock: :clk do
    rw <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), rw_to_reg)
  end

  behavior do
    cr3_base <= cat(cr3[31..12], lit(0, width: 12))
    cr3_pwt <= cr3[3]
    cr3_pcd <= cr3[4]
    tlbread_data <= dcacheread_data
    tlbread_page_fault <= read_pf
    tlbread_ac_fault <= read_ac
    tlbwrite_page_fault <= write_pf
    tlbwrite_ac_fault <= write_ac
    tlbcheck_page_fault <= check_pf
    rw_entry <= mux((state == lit(STATE_LOAD_PTE_END, width: 5)), (pde[1] & pte[1]), translate_combined_rw)
    su_entry <= mux((state == lit(STATE_LOAD_PTE_END, width: 5)), (pde[2] & pte[2]), translate_combined_su)
    fault <= (((su & (~su_entry)) | (((su & su_entry) & (~rw_entry)) & rw)) | (((wp & (~su)) & (~rw_entry)) & rw))
    rw_entry_before_pte <= (pde[1] & dcacheread_data[1])
    su_entry_before_pte <= (pde[2] & dcacheread_data[2])
    fault_before_pte <= (((su & (~su_entry_before_pte)) | (((su & su_entry_before_pte) & (~rw_entry_before_pte)) & rw)) | (((wp & (~su)) & (~rw_entry_before_pte)) & rw))
    tlbcode_linear <= linear
    __unused_ok_3 = cat(
      lit(0, width: 1), cr3[11..5], cr3[2..0], tlbread_lock, tlbwrite_lock, tlbwrite_rmw,
      cr3_base[11..0], lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_3)
    cond_0 <= (state == lit(STATE_IDLE, width: 5))
    cond_1 <= tlbflushsingle_do
    cond_2 <= (tlbflushall_do | tlbflushall_do_waiting)
    _cond_3_4 = ((((((~wr_reset) & tlbwrite_do) & (~write_ac)) & cr0_am) & acflag) & (tlbwrite_cpl == lit(3, width: 2)))
    _cond_3_5 = (((tlbwrite_length_full == lit(2, width: 3)) & (tlbwrite_address[0] != lit(0, width: 1))) | ((tlbwrite_length_full == lit(4, width: 3)) & (tlbwrite_address[1..0] != lit(0, width: 2))))
    cond_3 <= (_cond_3_4 & _cond_3_5)
    cond_4 <= ((((~wr_reset) & tlbwrite_do) & (~write_pf)) & (~write_ac))
    cond_5 <= ((((~exe_reset) & tlbcheck_do) & (~tlbcheck_done)) & (~check_pf))
    _cond_6_6 = ((((((~rd_reset) & tlbread_do) & (~read_ac)) & cr0_am) & acflag) & (tlbread_cpl == lit(3, width: 2)))
    _cond_6_7 = (((tlbread_length_full == lit(2, width: 4)) & (tlbread_address[0] != lit(0, width: 1))) | ((tlbread_length_full == lit(4, width: 4)) & (tlbread_address[1..0] != lit(0, width: 2))))
    cond_6 <= (_cond_6_6 & _cond_6_7)
    cond_7 <= ((((~rd_reset) & tlbread_do) & (~read_pf)) & (~read_ac))
    cond_8 <= ((((~pr_reset) & tlbcoderequest_do) & (~code_pf)) & (~tlbcode_do))
    cond_9 <= (state == lit(STATE_WRITE_DOUBLE, width: 5))
    cond_10 <= (write_double_state == lit(WRITE_DOUBLE_CHECK, width: 2))
    cond_11 <= (state == lit(STATE_WRITE_WAIT, width: 5))
    cond_12 <= dcachewrite_done
    cond_13 <= (state == lit(STATE_READ_WAIT, width: 5))
    cond_14 <= dcacheread_done
    cond_15 <= (state == lit(STATE_READ_CHECK, width: 5))
    cond_16 <= cr0_pg
    cond_17 <= ((~cr0_pg) | translate_valid)
    cond_18 <= (cr0_pg & fault)
    cond_19 <= (state == lit(STATE_WRITE_CHECK, width: 5))
    cond_20 <= (translate_valid & (write_double_state != lit(WRITE_DOUBLE_NONE, width: 2)))
    cond_21 <= (state == lit(STATE_CHECK_CHECK, width: 5))
    cond_22 <= (state == lit(STATE_CODE_CHECK, width: 5))
    cond_23 <= (pr_reset | pr_reset_waiting)
    cond_24 <= (state == lit(STATE_LOAD_PDE, width: 5))
    cond_25 <= (dcacheread_data[0] == lit(0, width: 1))
    cond_26 <= (((current_type == lit(TYPE_CODE, width: 2)) & (~pr_reset)) & (~pr_reset_waiting))
    cond_27 <= (current_type == lit(TYPE_CHECK, width: 2))
    cond_28 <= (current_type == lit(TYPE_WRITE, width: 2))
    cond_29 <= (current_type == lit(TYPE_READ, width: 2))
    cond_30 <= (state == lit(STATE_LOAD_PTE_START, width: 5))
    cond_31 <= (state == lit(STATE_RETRY, width: 5))
    cond_32 <= (state == lit(STATE_LOAD_PTE, width: 5))
    cond_33 <= ((dcacheread_data[0] == lit(0, width: 1)) | fault_before_pte)
    _cond_34_8 = ((current_type == lit(TYPE_CODE, width: 2)) & ((~pipeline_after_prefetch_empty) | pr_reset_waiting))
    _cond_34_9 = (((pde[5] == lit(0, width: 1)) | (dcacheread_data[5] == lit(0, width: 1))) | ((dcacheread_data[6] == lit(0, width: 1)) & rw))
    cond_34 <= ((((current_type == lit(TYPE_READ, width: 2)) & (~pipeline_after_read_empty)) | _cond_34_8) & _cond_34_9)
    cond_35 <= (state == lit(STATE_LOAD_PTE_END, width: 5))
    cond_36 <= (pde[5] == lit(0, width: 1))
    cond_37 <= ((pte[5] == lit(0, width: 1)) | ((pte[6] == lit(0, width: 1)) & rw))
    cond_38 <= ((current_type == lit(TYPE_WRITE, width: 2)) & (write_double_state != lit(WRITE_DOUBLE_NONE, width: 2)))
    cond_39 <= (state == lit(STATE_READ_WAIT_START, width: 5))
    cond_40 <= (state == lit(STATE_SAVE_PDE, width: 5))
    cond_41 <= (state == lit(STATE_SAVE_PTE_START, width: 5))
    cond_42 <= (state == lit(STATE_WRITE_WAIT_START, width: 5))
    cond_43 <= (state == lit(STATE_SAVE_PTE, width: 5))
    _current_type_to_reg_10 = mux((cond_21 & (~cond_17)), lit(TYPE_CHECK, width: 2), mux(((cond_22 & (~cond_23)) & (~cond_17)), lit(TYPE_CODE, width: 2), current_type))
    current_type_to_reg <= mux((cond_15 & (~cond_17)), lit(TYPE_READ, width: 2), mux((cond_19 & (~cond_17)), lit(TYPE_WRITE, width: 2), _current_type_to_reg_10))
    _read_pf_to_reg_11 = mux(((((((cond_32 & cond_14) & cond_33) & (~cond_26)) & (~cond_27)) & (~cond_28)) & cond_29), lit(1, width: 1), read_pf)
    _read_pf_to_reg_12 = mux(((((((cond_24 & cond_14) & cond_25) & (~cond_26)) & (~cond_27)) & (~cond_28)) & cond_29), lit(1, width: 1), _read_pf_to_reg_11)
    read_pf_to_reg <= mux(cond_0, lit(0, width: 1), mux(((cond_15 & cond_17) & cond_18), lit(1, width: 1), _read_pf_to_reg_12))
    pde_to_reg <= mux((cond_24 & cond_14), dcacheread_data[31..0], pde)
    _write_pf_to_reg_13 = mux((((((cond_32 & cond_14) & cond_33) & (~cond_26)) & (~cond_27)) & cond_28), lit(1, width: 1), write_pf)
    _write_pf_to_reg_14 = mux((((((cond_24 & cond_14) & cond_25) & (~cond_26)) & (~cond_27)) & cond_28), lit(1, width: 1), _write_pf_to_reg_13)
    write_pf_to_reg <= mux(cond_0, lit(0, width: 1), mux(((cond_19 & cond_17) & cond_18), lit(1, width: 1), _write_pf_to_reg_14))
    _state_to_reg_15 = (((((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & (~cond_4)) & (~cond_5)) & (~cond_6)) & cond_7)
    _state_to_reg_16 = (((((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & (~cond_4)) & (~cond_5)) & (~cond_6)) & (~cond_7))
    _state_to_reg_17 = mux((((cond_43 & cond_12) & (~cond_28)) & cond_29), lit(STATE_READ_WAIT, width: 5), mux((((cond_43 & cond_12) & (~cond_28)) & (~cond_29)), lit(STATE_IDLE, width: 5), state))
    _state_to_reg_18 = mux((cond_42 & (~cond_38)), lit(STATE_WRITE_WAIT, width: 5), mux(((cond_43 & cond_12) & cond_28), lit(STATE_WRITE_WAIT_START, width: 5), _state_to_reg_17))
    _state_to_reg_19 = mux(cond_41, lit(STATE_SAVE_PTE, width: 5), mux((cond_42 & cond_38), lit(STATE_WRITE_DOUBLE, width: 5), _state_to_reg_18))
    _state_to_reg_20 = mux(((((cond_40 & cond_12) & (~cond_37)) & (~cond_28)) & (~cond_29)), lit(STATE_IDLE, width: 5), _state_to_reg_19)
    _state_to_reg_21 = mux(((((cond_40 & cond_12) & (~cond_37)) & (~cond_28)) & cond_29), lit(STATE_READ_WAIT, width: 5), _state_to_reg_20)
    _state_to_reg_22 = mux((((cond_40 & cond_12) & (~cond_37)) & cond_28), lit(STATE_WRITE_WAIT_START, width: 5), _state_to_reg_21)
    _state_to_reg_23 = mux(cond_39, lit(STATE_READ_WAIT, width: 5), mux(((cond_40 & cond_12) & cond_37), lit(STATE_SAVE_PTE_START, width: 5), _state_to_reg_22))
    _state_to_reg_24 = mux((((((cond_35 & (~cond_36)) & (~cond_37)) & (~cond_38)) & (~cond_28)) & (~cond_29)), lit(STATE_IDLE, width: 5), _state_to_reg_23)
    _state_to_reg_25 = mux((((((cond_35 & (~cond_36)) & (~cond_37)) & (~cond_38)) & (~cond_28)) & cond_29), lit(STATE_READ_WAIT_START, width: 5), _state_to_reg_24)
    _state_to_reg_26 = mux(((((cond_35 & (~cond_36)) & (~cond_37)) & (~cond_38)) & cond_28), lit(STATE_WRITE_WAIT, width: 5), _state_to_reg_25)
    _state_to_reg_27 = mux((((cond_35 & (~cond_36)) & (~cond_37)) & cond_38), lit(STATE_WRITE_DOUBLE, width: 5), _state_to_reg_26)
    _state_to_reg_28 = mux((cond_35 & cond_36), lit(STATE_SAVE_PDE, width: 5), mux(((cond_35 & (~cond_36)) & cond_37), lit(STATE_SAVE_PTE, width: 5), _state_to_reg_27))
    _state_to_reg_29 = mux((((cond_32 & cond_14) & (~cond_33)) & (~cond_34)), lit(STATE_LOAD_PTE_END, width: 5), _state_to_reg_28)
    _state_to_reg_30 = mux((((cond_32 & cond_14) & (~cond_33)) & cond_34), lit(STATE_RETRY, width: 5), _state_to_reg_29)
    _state_to_reg_31 = mux(cond_31, lit(STATE_IDLE, width: 5), mux(((cond_32 & cond_14) & cond_33), lit(STATE_IDLE, width: 5), _state_to_reg_30))
    _state_to_reg_32 = mux(((cond_24 & cond_14) & (~cond_25)), lit(STATE_LOAD_PTE_START, width: 5), mux(cond_30, lit(STATE_LOAD_PTE, width: 5), _state_to_reg_31))
    _state_to_reg_33 = mux(((cond_22 & (~cond_23)) & (~cond_17)), lit(STATE_LOAD_PDE, width: 5), mux(((cond_24 & cond_14) & cond_25), lit(STATE_IDLE, width: 5), _state_to_reg_32))
    _state_to_reg_34 = mux((cond_22 & cond_23), lit(STATE_IDLE, width: 5), mux(((cond_22 & (~cond_23)) & cond_17), lit(STATE_IDLE, width: 5), _state_to_reg_33))
    _state_to_reg_35 = mux((cond_21 & cond_17), lit(STATE_IDLE, width: 5), mux((cond_21 & (~cond_17)), lit(STATE_LOAD_PDE, width: 5), _state_to_reg_34))
    _state_to_reg_36 = mux((((cond_19 & cond_17) & (~cond_18)) & (~cond_20)), lit(STATE_WRITE_WAIT, width: 5), mux((cond_19 & (~cond_17)), lit(STATE_LOAD_PDE, width: 5), _state_to_reg_35))
    _state_to_reg_37 = mux((((cond_19 & cond_17) & (~cond_18)) & cond_20), lit(STATE_WRITE_DOUBLE, width: 5), _state_to_reg_36)
    _state_to_reg_38 = mux((cond_15 & (~cond_17)), lit(STATE_LOAD_PDE, width: 5), mux(((cond_19 & cond_17) & cond_18), lit(STATE_IDLE, width: 5), _state_to_reg_37))
    _state_to_reg_39 = mux(((cond_15 & cond_17) & cond_18), lit(STATE_IDLE, width: 5), mux(((cond_15 & cond_17) & (~cond_18)), lit(STATE_READ_WAIT, width: 5), _state_to_reg_38))
    _state_to_reg_40 = mux((cond_11 & cond_12), lit(STATE_IDLE, width: 5), mux((cond_13 & cond_14), lit(STATE_IDLE, width: 5), _state_to_reg_39))
    _state_to_reg_41 = mux((cond_9 & cond_10), lit(STATE_WRITE_CHECK, width: 5), mux((cond_9 & (~cond_10)), lit(STATE_WRITE_CHECK, width: 5), _state_to_reg_40))
    _state_to_reg_42 = mux(_state_to_reg_15, lit(STATE_READ_CHECK, width: 5), mux((_state_to_reg_16 & cond_8), lit(STATE_CODE_CHECK, width: 5), _state_to_reg_41))
    _state_to_reg_43 = mux((((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & (~cond_4)) & cond_5), lit(STATE_CHECK_CHECK, width: 5), _state_to_reg_42)
    state_to_reg <= mux(((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & cond_4), lit(STATE_WRITE_CHECK, width: 5), _state_to_reg_43)
    _tlb_read_pf_cr2_to_reg_44 = mux(((((((cond_32 & cond_14) & cond_33) & (~cond_26)) & (~cond_27)) & (~cond_28)) & cond_29), linear, tlb_read_pf_cr2)
    _tlb_read_pf_cr2_to_reg_45 = mux(((((((cond_24 & cond_14) & cond_25) & (~cond_26)) & (~cond_27)) & (~cond_28)) & cond_29), linear, _tlb_read_pf_cr2_to_reg_44)
    tlb_read_pf_cr2_to_reg <= mux(((cond_15 & cond_17) & cond_18), linear, _tlb_read_pf_cr2_to_reg_45)
    _tlb_code_pf_cr2_to_reg_46 = mux((((cond_24 & cond_14) & cond_25) & cond_26), linear, mux((((cond_32 & cond_14) & cond_33) & cond_26), linear, tlb_code_pf_cr2))
    tlb_code_pf_cr2_to_reg <= mux((((cond_22 & (~cond_23)) & cond_17) & cond_18), linear, _tlb_code_pf_cr2_to_reg_46)
    _check_pf_to_reg_47 = mux(((((cond_24 & cond_14) & cond_25) & (~cond_26)) & cond_27), lit(1, width: 1), mux(((((cond_32 & cond_14) & cond_33) & (~cond_26)) & cond_27), lit(1, width: 1), check_pf))
    check_pf_to_reg <= mux(((cond_21 & cond_17) & cond_18), lit(1, width: 1), _check_pf_to_reg_47)
    _su_to_reg_48 = mux(_state_to_reg_15, (tlbread_cpl == lit(3, width: 2)), mux((_state_to_reg_16 & cond_8), tlbcoderequest_su, su))
    _su_to_reg_49 = mux((((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & (~cond_4)) & cond_5), lit(0, width: 1), _su_to_reg_48)
    su_to_reg <= mux(((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & cond_4), (tlbwrite_cpl == lit(3, width: 2)), _su_to_reg_49)
    _tlb_check_pf_error_code_to_reg_50 = mux(((((cond_32 & cond_14) & cond_33) & (~cond_26)) & cond_27), cat(lit(0, width: 13), su, rw, dcacheread_data[0]), tlb_check_pf_error_code)
    _tlb_check_pf_error_code_to_reg_51 = mux(((((cond_24 & cond_14) & cond_25) & (~cond_26)) & cond_27), cat(lit(0, width: 13), su, rw, lit(0, width: 1)), _tlb_check_pf_error_code_to_reg_50)
    tlb_check_pf_error_code_to_reg <= mux(((cond_21 & cond_17) & cond_18), cat(lit(0, width: 13), su, rw, lit(1, width: 1)), _tlb_check_pf_error_code_to_reg_51)
    _tlb_write_pf_error_code_to_reg_52 = mux((((((cond_32 & cond_14) & cond_33) & (~cond_26)) & (~cond_27)) & cond_28), cat(lit(0, width: 13), su, rw, dcacheread_data[0]), tlb_write_pf_error_code)
    _tlb_write_pf_error_code_to_reg_53 = mux((((((cond_24 & cond_14) & cond_25) & (~cond_26)) & (~cond_27)) & cond_28), cat(lit(0, width: 13), su, rw, lit(0, width: 1)), _tlb_write_pf_error_code_to_reg_52)
    tlb_write_pf_error_code_to_reg <= mux(((cond_19 & cond_17) & cond_18), cat(lit(0, width: 13), su, rw, lit(1, width: 1)), _tlb_write_pf_error_code_to_reg_53)
    write_double_linear_to_reg <= mux((cond_9 & cond_10), linear, write_double_linear)
    tlbcode_cache_disable <= lit(0, width: 1)
    _linear_to_reg_54 = mux((cond_9 & cond_10), (cat(linear[31..12], lit(0, width: 12)) + lit(0x1000, width: 32)).resize(32), mux((cond_9 & (~cond_10)), write_double_linear, linear))
    _linear_to_reg_55 = mux(_state_to_reg_15, tlbread_address, mux((_state_to_reg_16 & cond_8), tlbcoderequest_address, _linear_to_reg_54))
    _linear_to_reg_56 = mux((((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & (~cond_4)) & cond_5), tlbcheck_address, _linear_to_reg_55)
    linear_to_reg <= mux(((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & cond_4), tlbwrite_address, _linear_to_reg_56)
    _tlb_code_pf_error_code_to_reg_57 = mux((((cond_32 & cond_14) & cond_33) & cond_26), cat(lit(0, width: 13), su, rw, dcacheread_data[0]), tlb_code_pf_error_code)
    _tlb_code_pf_error_code_to_reg_58 = mux((((cond_24 & cond_14) & cond_25) & cond_26), cat(lit(0, width: 13), su, rw, lit(0, width: 1)), _tlb_code_pf_error_code_to_reg_57)
    tlb_code_pf_error_code_to_reg <= mux((((cond_22 & (~cond_23)) & cond_17) & cond_18), cat(lit(0, width: 13), su, rw, lit(1, width: 1)), _tlb_code_pf_error_code_to_reg_58)
    tlbcode_do <= (((cond_22 & (~cond_23)) & cond_17) & (~cond_18))
    _wp_to_reg_59 = mux((((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & (~cond_4)) & cond_5), cr0_wp, mux(_state_to_reg_15, cr0_wp, mux((_state_to_reg_16 & cond_8), cr0_wp, wp)))
    wp_to_reg <= mux(((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & cond_4), cr0_wp, _wp_to_reg_59)
    tlbcheck_done_to_reg <= mux(cond_0, lit(0, width: 1), mux(((cond_21 & cond_17) & (~cond_18)), lit(1, width: 1), tlbcheck_done))
    _tlb_write_pf_cr2_to_reg_60 = mux((((((cond_32 & cond_14) & cond_33) & (~cond_26)) & (~cond_27)) & cond_28), linear, tlb_write_pf_cr2)
    _tlb_write_pf_cr2_to_reg_61 = mux((((((cond_24 & cond_14) & cond_25) & (~cond_26)) & (~cond_27)) & cond_28), linear, _tlb_write_pf_cr2_to_reg_60)
    tlb_write_pf_cr2_to_reg <= mux(((cond_19 & cond_17) & cond_18), linear, _tlb_write_pf_cr2_to_reg_61)
    read_ac_to_reg <= mux(((((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & (~cond_4)) & (~cond_5)) & cond_6), lit(1, width: 1), read_ac)
    pte_to_reg <= mux((cond_32 & cond_14), dcacheread_data[31..0], pte)
    _tlb_check_pf_cr2_to_reg_62 = mux(((((cond_24 & cond_14) & cond_25) & (~cond_26)) & cond_27), linear, mux(((((cond_32 & cond_14) & cond_33) & (~cond_26)) & cond_27), linear, tlb_check_pf_cr2))
    tlb_check_pf_cr2_to_reg <= mux(((cond_21 & cond_17) & cond_18), linear, _tlb_check_pf_cr2_to_reg_62)
    _tlb_read_pf_error_code_to_reg_63 = mux(((((((cond_32 & cond_14) & cond_33) & (~cond_26)) & (~cond_27)) & (~cond_28)) & cond_29), cat(lit(0, width: 13), su, rw, dcacheread_data[0]), tlb_read_pf_error_code)
    _tlb_read_pf_error_code_to_reg_64 = mux(((((((cond_24 & cond_14) & cond_25) & (~cond_26)) & (~cond_27)) & (~cond_28)) & cond_29), cat(lit(0, width: 13), su, rw, lit(0, width: 1)), _tlb_read_pf_error_code_to_reg_63)
    tlb_read_pf_error_code_to_reg <= mux(((cond_15 & cond_17) & cond_18), cat(lit(0, width: 13), su, rw, lit(1, width: 1)), _tlb_read_pf_error_code_to_reg_64)
    _write_double_state_to_reg_65 = (cat(lit(0, width: 1), tlbwrite_address[11..0]) + cat(lit(0, width: 10), tlbwrite_length_full)).resize(13)
    _write_double_state_to_reg_66 = ((cr0_pg & (tlbwrite_length != tlbwrite_length_full)) & _write_double_state_to_reg_65.uge(lit(0x1000, width: 13)))
    _write_double_state_to_reg_67 = mux(_write_double_state_to_reg_66, lit(WRITE_DOUBLE_CHECK, width: 2), lit(WRITE_DOUBLE_NONE, width: 2))
    _write_double_state_to_reg_68 = mux((cond_9 & cond_10), lit(WRITE_DOUBLE_RESTART, width: 2), mux((cond_9 & (~cond_10)), lit(WRITE_DOUBLE_NONE, width: 2), write_double_state))
    _write_double_state_to_reg_69 = mux((_state_to_reg_16 & cond_8), lit(WRITE_DOUBLE_NONE, width: 2), _write_double_state_to_reg_68)
    _write_double_state_to_reg_70 = mux((((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & (~cond_4)) & cond_5), lit(WRITE_DOUBLE_NONE, width: 2), mux(_state_to_reg_15, lit(WRITE_DOUBLE_NONE, width: 2), _write_double_state_to_reg_69))
    write_double_state_to_reg <= mux(((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & cond_4), _write_double_state_to_reg_67, _write_double_state_to_reg_70)
    write_ac_to_reg <= mux((((cond_0 & (~cond_1)) & (~cond_2)) & cond_3), lit(1, width: 1), write_ac)
    tlbcode_physical <= memtype_physical
    _rw_to_reg_71 = mux((((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & (~cond_4)) & cond_5), tlbcheck_rw, mux(_state_to_reg_15, tlbread_rmw, mux((_state_to_reg_16 & cond_8), lit(0, width: 1), rw)))
    rw_to_reg <= mux(((((cond_0 & (~cond_1)) & (~cond_2)) & (~cond_3)) & cond_4), lit(1, width: 1), _rw_to_reg_71)
    _code_pf_to_reg_72 = mux((((cond_24 & cond_14) & cond_25) & cond_26), lit(1, width: 1), mux((((cond_32 & cond_14) & cond_33) & cond_26), lit(1, width: 1), code_pf))
    code_pf_to_reg <= mux((((cond_22 & (~cond_23)) & cond_17) & cond_18), lit(1, width: 1), _code_pf_to_reg_72)
    _dcachewrite_do_73 = mux(((((cond_35 & (~cond_36)) & (~cond_37)) & (~cond_38)) & cond_28), lit(1, width: 1), mux(cond_41, lit(1, width: 1), (cond_42 & (~cond_38))))
    _dcachewrite_do_74 = mux((cond_35 & cond_36), lit(1, width: 1), mux(((cond_35 & (~cond_36)) & cond_37), lit(1, width: 1), _dcachewrite_do_73))
    dcachewrite_do <= mux((((cond_19 & cond_17) & (~cond_18)) & (~cond_20)), lit(1, width: 1), _dcachewrite_do_74)
    _dcacheread_length_75 = mux(((((cond_40 & cond_12) & (~cond_37)) & (~cond_28)) & cond_29), tlbread_length, mux((((cond_43 & cond_12) & (~cond_28)) & cond_29), tlbread_length, lit(0, width: 4)))
    _dcacheread_length_76 = mux(((cond_22 & (~cond_23)) & (~cond_17)), lit(4, width: 4), mux(cond_30, lit(4, width: 4), mux(cond_39, tlbread_length, _dcacheread_length_75)))
    _dcacheread_length_77 = mux((cond_19 & (~cond_17)), lit(4, width: 4), mux((cond_21 & (~cond_17)), lit(4, width: 4), _dcacheread_length_76))
    dcacheread_length <= mux(((cond_15 & cond_17) & (~cond_18)), tlbread_length, mux((cond_15 & (~cond_17)), lit(4, width: 4), _dcacheread_length_77))
    tlbregs_tlbflushall_do <= ((cond_0 & (~cond_1)) & cond_2)
    _dcachewrite_length_78 = mux(((((cond_35 & (~cond_36)) & (~cond_37)) & (~cond_38)) & cond_28), tlbwrite_length, mux(cond_41, lit(4, width: 3), mux((cond_42 & (~cond_38)), tlbwrite_length, lit(0, width: 3))))
    _dcachewrite_length_79 = mux((cond_35 & cond_36), lit(4, width: 3), mux(((cond_35 & (~cond_36)) & cond_37), lit(4, width: 3), _dcachewrite_length_78))
    dcachewrite_length <= mux((((cond_19 & cond_17) & (~cond_18)) & (~cond_20)), tlbwrite_length, _dcachewrite_length_79)
    tlbregs_write_combined_rw <= mux(cond_35, rw_entry, lit(0, width: 1))
    tlbregs_write_pcd <= mux(cond_35, pte[4], lit(0, width: 1))
    tlbwrite_done <= (cond_11 & cond_12)
    tlbread_retry <= mux(cond_31, (current_type == lit(TYPE_READ, width: 2)), lit(0, width: 1))
    dcachewrite_address <= memtype_physical
    tlbregs_write_pwt <= mux(cond_35, pte[3], lit(0, width: 1))
    tlbregs_write_linear <= linear
    tlbread_done <= (cond_13 & cond_14)
    _dcachewrite_data_80 = ((pte | lit(32, width: 32)) | mux(((pte[6] == lit(0, width: 1)) & rw), lit(64, width: 32), lit(0, width: 32)))
    _dcachewrite_data_81 = mux(((((cond_35 & (~cond_36)) & (~cond_37)) & (~cond_38)) & cond_28), tlbwrite_data, mux(cond_41, _dcachewrite_data_80, tlbwrite_data))
    _dcachewrite_data_82 = mux((cond_35 & cond_36), (pde | lit(32, width: 32)), mux(((cond_35 & (~cond_36)) & cond_37), _dcachewrite_data_80, _dcachewrite_data_81))
    dcachewrite_data <= mux((((cond_19 & cond_17) & (~cond_18)) & (~cond_20)), tlbwrite_data, _dcachewrite_data_82)
    tlbregs_tlbflushsingle_do <= (cond_0 & cond_1)
    _translate_do_83 = mux((cond_19 & cond_16), lit(1, width: 1), mux((cond_21 & cond_16), lit(1, width: 1), (cond_22 & cond_16)))
    translate_do <= mux((cond_15 & cond_16), lit(1, width: 1), _translate_do_83)
    tlbregs_write_physical <= cat(pte[31..12], linear[11..0])
    tlbregs_write_do <= cond_35
    tlbflushsingle_done <= (cond_0 & cond_1)
    _dcachewrite_write_through_84 = mux(cond_41, ((cr0_nw | pde[3]) | memtype_write_transparent), mux((cond_42 & (~cond_38)), ((cr0_nw | pte[3]) | memtype_write_transparent), lit(0, width: 1)))
    _dcachewrite_write_through_85 = mux(((((cond_35 & (~cond_36)) & (~cond_37)) & (~cond_38)) & cond_28), ((cr0_nw | pte[3]) | memtype_write_transparent), _dcachewrite_write_through_84)
    _dcachewrite_write_through_86 = mux(((cond_35 & (~cond_36)) & cond_37), ((cr0_nw | pde[3]) | memtype_write_transparent), _dcachewrite_write_through_85)
    _dcachewrite_write_through_87 = mux((cond_35 & cond_36), ((cr0_nw | cr3_pwt) | memtype_write_transparent), _dcachewrite_write_through_86)
    dcachewrite_write_through <= mux((((cond_19 & cond_17) & (~cond_18)) & (~cond_20)), ((cr0_nw | translate_pwt) | memtype_write_transparent), _dcachewrite_write_through_87)
    dcacheread_address <= memtype_physical
    _dcachewrite_cache_disable_88 = mux(cond_41, ((cr0_cd | pde[4]) | memtype_cache_disable), mux((cond_42 & (~cond_38)), ((cr0_cd | pte[4]) | memtype_cache_disable), lit(0, width: 1)))
    _dcachewrite_cache_disable_89 = mux(((((cond_35 & (~cond_36)) & (~cond_37)) & (~cond_38)) & cond_28), ((cr0_cd | pte[4]) | memtype_cache_disable), _dcachewrite_cache_disable_88)
    _dcachewrite_cache_disable_90 = mux(((cond_35 & (~cond_36)) & cond_37), ((cr0_cd | pde[4]) | memtype_cache_disable), _dcachewrite_cache_disable_89)
    _dcachewrite_cache_disable_91 = mux((cond_35 & cond_36), ((cr0_cd | cr3_pcd) | memtype_cache_disable), _dcachewrite_cache_disable_90)
    dcachewrite_cache_disable <= mux((((cond_19 & cond_17) & (~cond_18)) & (~cond_20)), ((cr0_cd | translate_pcd) | memtype_cache_disable), _dcachewrite_cache_disable_91)
    tlbregs_write_combined_su <= mux(cond_35, su_entry, lit(0, width: 1))
    _dcacheread_do_92 = mux(((((cond_40 & cond_12) & (~cond_37)) & (~cond_28)) & cond_29), lit(1, width: 1), (((cond_43 & cond_12) & (~cond_28)) & cond_29))
    _dcacheread_do_93 = mux(((cond_22 & (~cond_23)) & (~cond_17)), lit(1, width: 1), mux(cond_30, lit(1, width: 1), mux(cond_39, lit(1, width: 1), _dcacheread_do_92)))
    _dcacheread_do_94 = mux((cond_19 & (~cond_17)), lit(1, width: 1), mux((cond_21 & (~cond_17)), lit(1, width: 1), _dcacheread_do_93))
    dcacheread_do <= mux(((cond_15 & cond_17) & (~cond_18)), lit(1, width: 1), mux((cond_15 & (~cond_17)), lit(1, width: 1), _dcacheread_do_94))
    _memtype_physical_95 = mux(cond_41, cat(pde[31..12], linear[21..12], lit(0, width: 2)), cat(pte[31..12], linear[11..0]))
    _memtype_physical_96 = mux(((((cond_40 & cond_12) & (~cond_37)) & (~cond_28)) & cond_29), cat(pte[31..12], linear[11..0]), _memtype_physical_95)
    _memtype_physical_97 = mux(((((cond_35 & (~cond_36)) & (~cond_37)) & (~cond_38)) & cond_28), cat(pte[31..12], linear[11..0]), mux(cond_39, cat(pte[31..12], linear[11..0]), _memtype_physical_96))
    _memtype_physical_98 = mux(((cond_35 & (~cond_36)) & cond_37), cat(pde[31..12], linear[21..12], lit(0, width: 2)), _memtype_physical_97)
    _memtype_physical_99 = mux((cond_35 & cond_36), cat(cr3_base[31..12], linear[31..22], lit(0, width: 2)), _memtype_physical_98)
    _memtype_physical_100 = mux(((cond_22 & (~cond_23)) & (~cond_17)), cat(cr3_base[31..12], linear[31..22], lit(0, width: 2)), mux(cond_30, cat(pde[31..12], linear[21..12], lit(0, width: 2)), _memtype_physical_99))
    _memtype_physical_101 = mux((((cond_22 & (~cond_23)) & cond_17) & (~cond_18)), translate_physical, _memtype_physical_100)
    _memtype_physical_102 = mux((cond_21 & (~cond_17)), cat(cr3_base[31..12], linear[31..22], lit(0, width: 2)), _memtype_physical_101)
    _memtype_physical_103 = mux((cond_19 & (~cond_17)), cat(cr3_base[31..12], linear[31..22], lit(0, width: 2)), _memtype_physical_102)
    _memtype_physical_104 = mux((((cond_19 & cond_17) & (~cond_18)) & (~cond_20)), translate_physical, _memtype_physical_103)
    _memtype_physical_105 = mux((cond_15 & (~cond_17)), cat(cr3_base[31..12], linear[31..22], lit(0, width: 2)), _memtype_physical_104)
    memtype_physical <= mux(((cond_15 & cond_17) & (~cond_18)), translate_physical, _memtype_physical_105)
    _prefetchfifo_signal_pf_do_106 = mux((((cond_24 & cond_14) & cond_25) & cond_26), lit(1, width: 1), (((cond_32 & cond_14) & cond_33) & cond_26))
    prefetchfifo_signal_pf_do <= mux((((cond_22 & (~cond_23)) & cond_17) & cond_18), lit(1, width: 1), _prefetchfifo_signal_pf_do_106)
    _dcacheread_cache_disable_107 = mux((((cond_43 & cond_12) & (~cond_28)) & cond_29), ((cr0_cd | pte[4]) | memtype_cache_disable), lit(0, width: 1))
    _dcacheread_cache_disable_108 = mux(((((cond_40 & cond_12) & (~cond_37)) & (~cond_28)) & cond_29), ((cr0_cd | pte[4]) | memtype_cache_disable), _dcacheread_cache_disable_107)
    _dcacheread_cache_disable_109 = mux(cond_30, ((cr0_cd | pde[4]) | memtype_cache_disable), mux(cond_39, ((cr0_cd | pte[4]) | memtype_cache_disable), _dcacheread_cache_disable_108))
    _dcacheread_cache_disable_110 = mux(((cond_22 & (~cond_23)) & (~cond_17)), ((cr0_cd | cr3_pcd) | memtype_cache_disable), _dcacheread_cache_disable_109)
    _dcacheread_cache_disable_111 = mux((cond_21 & (~cond_17)), ((cr0_cd | cr3_pcd) | memtype_cache_disable), _dcacheread_cache_disable_110)
    _dcacheread_cache_disable_112 = mux((cond_19 & (~cond_17)), ((cr0_cd | cr3_pcd) | memtype_cache_disable), _dcacheread_cache_disable_111)
    _dcacheread_cache_disable_113 = mux((cond_15 & (~cond_17)), ((cr0_cd | cr3_pcd) | memtype_cache_disable), _dcacheread_cache_disable_112)
    dcacheread_cache_disable <= mux(((cond_15 & cond_17) & (~cond_18)), ((cr0_cd | translate_pcd) | memtype_cache_disable), _dcacheread_cache_disable_113)
  end
end
