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

# ao486/pipeline/write_register.v:29 (fixed configuration)
class WriteRegister < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "write_register"
  end

  input :clk
  input :rst_n
  input :glob_descriptor, width: 64
  input :glob_param_1, width: 32
  input :wr_is_8bit
  input :wr_operand_32bit
  input :wr_decoder, width: 16
  input :wr_modregrm_reg, width: 3
  input :wr_modregrm_rm, width: 3
  input :wr_clear_rflag
  input :wr_seg_sel, width: 16
  input :wr_seg_rpl, width: 2
  input :wr_seg_cache_valid
  input :write_seg_sel
  input :write_seg_rpl
  input :write_seg_cache
  input :write_seg_cache_valid
  input :wr_seg_cache_mask, width: 64
  input :wr_validate_seg_regs
  input :write_system_touch
  input :write_system_busy_tss
  input :dr6_bd_set
  input :exc_set_rflag
  input :exc_debug_start
  input :exc_pf_read
  input :exc_pf_write
  input :exc_pf_code
  input :exc_pf_check
  input :exc_restore_esp
  input :wr_esp_prev, width: 32
  input :tlb_code_pf_cr2, width: 32
  input :tlb_write_pf_cr2, width: 32
  input :tlb_read_pf_cr2, width: 32
  input :tlb_check_pf_cr2, width: 32
  input :wr_debug_code_reg, width: 4
  input :wr_debug_write_reg, width: 4
  input :wr_debug_read_reg, width: 4
  input :wr_debug_step_reg
  input :wr_debug_task_reg
  input :write_eax
  input :write_regrm
  input :wr_dst_is_rm
  input :wr_dst_is_reg
  input :wr_dst_is_implicit_reg
  input :wr_regrm_word
  input :wr_regrm_dword
  input :result, width: 32
  output :cpl, width: 2
  output :protected_mode
  output :v8086_mode
  output :real_mode
  output :io_allow_check_needed
  output :debug_len0, width: 3
  output :debug_len1, width: 3
  output :debug_len2, width: 3
  output :debug_len3, width: 3
  input :eax_to_reg, width: 32
  input :ebx_to_reg, width: 32
  input :ecx_to_reg, width: 32
  input :edx_to_reg, width: 32
  input :esi_to_reg, width: 32
  input :edi_to_reg, width: 32
  input :ebp_to_reg, width: 32
  input :esp_to_reg, width: 32
  input :cr0_pe_to_reg
  input :cr0_mp_to_reg
  input :cr0_em_to_reg
  input :cr0_ts_to_reg
  input :cr0_ne_to_reg
  input :cr0_wp_to_reg
  input :cr0_am_to_reg
  input :cr0_nw_to_reg
  input :cr0_cd_to_reg
  input :cr0_pg_to_reg
  input :cr2_to_reg, width: 32
  input :cr3_to_reg, width: 32
  input :cflag_to_reg
  input :pflag_to_reg
  input :aflag_to_reg
  input :zflag_to_reg
  input :sflag_to_reg
  input :oflag_to_reg
  input :tflag_to_reg
  input :iflag_to_reg
  input :dflag_to_reg
  input :iopl_to_reg, width: 2
  input :ntflag_to_reg
  input :rflag_to_reg
  input :vmflag_to_reg
  input :acflag_to_reg
  input :idflag_to_reg
  input :gdtr_base_to_reg, width: 32
  input :gdtr_limit_to_reg, width: 16
  input :idtr_base_to_reg, width: 32
  input :idtr_limit_to_reg, width: 16
  input :dr0_to_reg, width: 32
  input :dr1_to_reg, width: 32
  input :dr2_to_reg, width: 32
  input :dr3_to_reg, width: 32
  input :dr6_breakpoints_to_reg, width: 4
  input :dr6_b12_to_reg
  input :dr6_bd_to_reg
  input :dr6_bs_to_reg
  input :dr6_bt_to_reg
  input :dr7_to_reg, width: 32
  input :es_to_reg, width: 16
  input :ds_to_reg, width: 16
  input :ss_to_reg, width: 16
  input :fs_to_reg, width: 16
  input :gs_to_reg, width: 16
  input :cs_to_reg, width: 16
  input :ldtr_to_reg, width: 16
  input :tr_to_reg, width: 16
  input :es_cache_to_reg, width: 64
  input :ds_cache_to_reg, width: 64
  input :ss_cache_to_reg, width: 64
  input :fs_cache_to_reg, width: 64
  input :gs_cache_to_reg, width: 64
  input :cs_cache_to_reg, width: 64
  input :ldtr_cache_to_reg, width: 64
  input :tr_cache_to_reg, width: 64
  input :es_cache_valid_to_reg
  input :ds_cache_valid_to_reg
  input :ss_cache_valid_to_reg
  input :fs_cache_valid_to_reg
  input :gs_cache_valid_to_reg
  input :cs_cache_valid_to_reg
  input :ldtr_cache_valid_to_reg
  input :es_rpl_to_reg, width: 2
  input :ds_rpl_to_reg, width: 2
  input :ss_rpl_to_reg, width: 2
  input :fs_rpl_to_reg, width: 2
  input :gs_rpl_to_reg, width: 2
  input :cs_rpl_to_reg, width: 2
  input :ldtr_rpl_to_reg, width: 2
  input :tr_rpl_to_reg, width: 2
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
  output :gdtr_base, width: 32
  output :gdtr_limit, width: 16
  output :idtr_base, width: 32
  output :idtr_limit, width: 16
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
  output :es_rpl, width: 2
  output :ds_rpl, width: 2
  output :ss_rpl, width: 2
  output :fs_rpl, width: 2
  output :gs_rpl, width: 2
  output :cs_rpl, width: 2
  output :ldtr_rpl, width: 2
  output :tr_rpl, width: 2

  wire :w_index, width: 3
  wire :w_write_regrm
  wire :w_operand_32bit
  wire :w_operand_16bit
  wire :eax_value, width: 32
  wire :ebx_value, width: 32
  wire :ecx_value, width: 32
  wire :edx_value, width: 32
  wire :ebp_value, width: 32
  wire :esp_value, width: 32
  wire :esi_value, width: 32
  wire :edi_value, width: 32
  wire :w_seg_cache, width: 64
  wire :wr_seg_index, width: 3
  wire :ds_invalidate
  wire :es_invalidate
  wire :fs_invalidate
  wire :gs_invalidate
  wire :_unused_ok

  sequential clock: :clk do
    eax <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_write_regrm, eax_value, eax_to_reg))
  end

  sequential clock: :clk do
    ebx <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_write_regrm, ebx_value, ebx_to_reg))
  end

  sequential clock: :clk do
    ecx <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_write_regrm, ecx_value, ecx_to_reg))
  end

  sequential clock: :clk do
    edx <= mux((rst_n == lit(0, width: 1)), lit(0x45b, width: 32), mux(w_write_regrm, edx_value, edx_to_reg))
  end

  sequential clock: :clk do
    esi <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_write_regrm, esi_value, esi_to_reg))
  end

  sequential clock: :clk do
    edi <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_write_regrm, edi_value, edi_to_reg))
  end

  sequential clock: :clk do
    ebp <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_write_regrm, ebp_value, ebp_to_reg))
  end

  sequential clock: :clk do
    esp <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(w_write_regrm, esp_value, mux(exc_restore_esp, wr_esp_prev, esp_to_reg)))
  end

  sequential clock: :clk do
    cr0_pe <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), cr0_pe_to_reg)
  end

  sequential clock: :clk do
    cr0_mp <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), cr0_mp_to_reg)
  end

  sequential clock: :clk do
    cr0_em <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), cr0_em_to_reg)
  end

  sequential clock: :clk do
    cr0_ts <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), cr0_ts_to_reg)
  end

  sequential clock: :clk do
    cr0_ne <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), cr0_ne_to_reg)
  end

  sequential clock: :clk do
    cr0_wp <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), cr0_wp_to_reg)
  end

  sequential clock: :clk do
    cr0_am <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), cr0_am_to_reg)
  end

  sequential clock: :clk do
    cr0_nw <= mux((rst_n == lit(0, width: 1)), lit(1, width: 1), cr0_nw_to_reg)
  end

  sequential clock: :clk do
    cr0_cd <= mux((rst_n == lit(0, width: 1)), lit(1, width: 1), cr0_cd_to_reg)
  end

  sequential clock: :clk do
    cr0_pg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), cr0_pg_to_reg)
  end

  sequential clock: :clk do
    cr3 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), cr3_to_reg)
  end

  sequential clock: :clk do
    _cr2_1 = mux(exc_pf_check, tlb_check_pf_cr2, mux(exc_pf_read, tlb_read_pf_cr2, mux(exc_pf_code, tlb_code_pf_cr2, cr2_to_reg)))
    cr2 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(exc_pf_write, tlb_write_pf_cr2, _cr2_1))
  end

  sequential clock: :clk do
    cflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), cflag_to_reg)
  end

  sequential clock: :clk do
    pflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), pflag_to_reg)
  end

  sequential clock: :clk do
    aflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), aflag_to_reg)
  end

  sequential clock: :clk do
    zflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), zflag_to_reg)
  end

  sequential clock: :clk do
    sflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), sflag_to_reg)
  end

  sequential clock: :clk do
    oflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), oflag_to_reg)
  end

  sequential clock: :clk do
    tflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), tflag_to_reg)
  end

  sequential clock: :clk do
    iflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), iflag_to_reg)
  end

  sequential clock: :clk do
    dflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), dflag_to_reg)
  end

  sequential clock: :clk do
    iopl <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), iopl_to_reg)
  end

  sequential clock: :clk do
    ntflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), ntflag_to_reg)
  end

  sequential clock: :clk do
    vmflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), vmflag_to_reg)
  end

  sequential clock: :clk do
    acflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), acflag_to_reg)
  end

  sequential clock: :clk do
    idflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), idflag_to_reg)
  end

  sequential clock: :clk do
    rflag <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(wr_clear_rflag, lit(0, width: 1), mux(exc_set_rflag, lit(1, width: 1), rflag_to_reg)))
  end

  sequential clock: :clk do
    gdtr_base <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), gdtr_base_to_reg)
  end

  sequential clock: :clk do
    gdtr_limit <= mux((rst_n == lit(0, width: 1)), lit(0xffff, width: 16), gdtr_limit_to_reg)
  end

  sequential clock: :clk do
    idtr_base <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), idtr_base_to_reg)
  end

  sequential clock: :clk do
    idtr_limit <= mux((rst_n == lit(0, width: 1)), lit(0xffff, width: 16), idtr_limit_to_reg)
  end

  sequential clock: :clk do
    dr0 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), dr0_to_reg)
  end

  sequential clock: :clk do
    dr1 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), dr1_to_reg)
  end

  sequential clock: :clk do
    dr2 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), dr2_to_reg)
  end

  sequential clock: :clk do
    dr3 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), dr3_to_reg)
  end

  sequential clock: :clk do
    _dr6_breakpoints_2 = mux(exc_debug_start, ((wr_debug_read_reg | wr_debug_write_reg) | wr_debug_code_reg), dr6_breakpoints_to_reg)
    dr6_breakpoints <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), _dr6_breakpoints_2)
  end

  sequential clock: :clk do
    dr6_b12 <= mux((rst_n == lit(0, width: 1)), lit(1, width: 1), mux(exc_debug_start, lit(0, width: 1), dr6_b12_to_reg))
  end

  sequential clock: :clk do
    dr6_bd <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(dr6_bd_set, lit(1, width: 1), dr6_bd_to_reg))
  end

  sequential clock: :clk do
    dr6_bs <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(exc_debug_start, wr_debug_step_reg, dr6_bs_to_reg))
  end

  sequential clock: :clk do
    dr6_bt <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(exc_debug_start, wr_debug_task_reg, dr6_bt_to_reg))
  end

  sequential clock: :clk do
    dr7 <= mux((rst_n == lit(0, width: 1)), lit(0x400, width: 32), mux(exc_debug_start, cat(dr7[31..14], lit(0, width: 1), dr7[12..0]), dr7_to_reg))
  end

  sequential clock: :clk do
    _es_3 = mux(es_invalidate, lit(0, width: 16), mux((write_seg_sel & (wr_seg_index == lit(0, width: 3))), wr_seg_sel, es_to_reg))
    es <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), _es_3)
  end

  sequential clock: :clk do
    _ds_4 = mux(ds_invalidate, lit(0, width: 16), mux((write_seg_sel & (wr_seg_index == lit(3, width: 3))), wr_seg_sel, ds_to_reg))
    ds <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), _ds_4)
  end

  sequential clock: :clk do
    ss <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), mux((write_seg_sel & (wr_seg_index == lit(2, width: 3))), wr_seg_sel, ss_to_reg))
  end

  sequential clock: :clk do
    _fs_5 = mux(fs_invalidate, lit(0, width: 16), mux((write_seg_sel & (wr_seg_index == lit(4, width: 3))), wr_seg_sel, fs_to_reg))
    fs <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), _fs_5)
  end

  sequential clock: :clk do
    _gs_6 = mux(gs_invalidate, lit(0, width: 16), mux((write_seg_sel & (wr_seg_index == lit(5, width: 3))), wr_seg_sel, gs_to_reg))
    gs <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), _gs_6)
  end

  sequential clock: :clk do
    cs <= mux((rst_n == lit(0, width: 1)), lit(0xf000, width: 16), mux((write_seg_sel & (wr_seg_index == lit(1, width: 3))), wr_seg_sel, cs_to_reg))
  end

  sequential clock: :clk do
    ldtr <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), mux((write_seg_sel & (wr_seg_index == lit(6, width: 3))), wr_seg_sel, ldtr_to_reg))
  end

  sequential clock: :clk do
    tr <= mux((rst_n == lit(0, width: 1)), lit(0, width: 16), mux((write_seg_sel & (wr_seg_index == lit(7, width: 3))), wr_seg_sel, tr_to_reg))
  end

  sequential clock: :clk do
    es_rpl <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux((write_seg_rpl & (wr_seg_index == lit(0, width: 3))), wr_seg_rpl, es_rpl_to_reg))
  end

  sequential clock: :clk do
    ds_rpl <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux((write_seg_rpl & (wr_seg_index == lit(3, width: 3))), wr_seg_rpl, ds_rpl_to_reg))
  end

  sequential clock: :clk do
    ss_rpl <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux((write_seg_rpl & (wr_seg_index == lit(2, width: 3))), wr_seg_rpl, ss_rpl_to_reg))
  end

  sequential clock: :clk do
    fs_rpl <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux((write_seg_rpl & (wr_seg_index == lit(4, width: 3))), wr_seg_rpl, fs_rpl_to_reg))
  end

  sequential clock: :clk do
    gs_rpl <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux((write_seg_rpl & (wr_seg_index == lit(5, width: 3))), wr_seg_rpl, gs_rpl_to_reg))
  end

  sequential clock: :clk do
    cs_rpl <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux((write_seg_rpl & (wr_seg_index == lit(1, width: 3))), wr_seg_rpl, cs_rpl_to_reg))
  end

  sequential clock: :clk do
    _ldtr_rpl_7 = mux(((write_seg_rpl & (wr_seg_index == lit(6, width: 3))) & w_seg_cache[47]), wr_seg_rpl, ldtr_rpl_to_reg)
    ldtr_rpl <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), _ldtr_rpl_7)
  end

  sequential clock: :clk do
    tr_rpl <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux((write_seg_rpl & (wr_seg_index == lit(7, width: 3))), wr_seg_rpl, tr_rpl_to_reg))
  end

  sequential clock: :clk do
    _es_cache_8 = mux((write_seg_cache & (wr_seg_index == lit(0, width: 3))), ((es_cache & wr_seg_cache_mask) | w_seg_cache), es_cache_to_reg)
    es_cache <= mux((rst_n == lit(0, width: 1)), lit(0x93000000ffff, width: 64), _es_cache_8)
  end

  sequential clock: :clk do
    _ds_cache_9 = mux((write_seg_cache & (wr_seg_index == lit(3, width: 3))), ((ds_cache & wr_seg_cache_mask) | w_seg_cache), ds_cache_to_reg)
    ds_cache <= mux((rst_n == lit(0, width: 1)), lit(0x93000000ffff, width: 64), _ds_cache_9)
  end

  sequential clock: :clk do
    _ss_cache_10 = mux((write_seg_cache & (wr_seg_index == lit(2, width: 3))), ((ss_cache & wr_seg_cache_mask) | w_seg_cache), ss_cache_to_reg)
    ss_cache <= mux((rst_n == lit(0, width: 1)), lit(0x93000000ffff, width: 64), _ss_cache_10)
  end

  sequential clock: :clk do
    _fs_cache_11 = mux((write_seg_cache & (wr_seg_index == lit(4, width: 3))), ((fs_cache & wr_seg_cache_mask) | w_seg_cache), fs_cache_to_reg)
    fs_cache <= mux((rst_n == lit(0, width: 1)), lit(0x93000000ffff, width: 64), _fs_cache_11)
  end

  sequential clock: :clk do
    _gs_cache_12 = mux((write_seg_cache & (wr_seg_index == lit(5, width: 3))), ((gs_cache & wr_seg_cache_mask) | w_seg_cache), gs_cache_to_reg)
    gs_cache <= mux((rst_n == lit(0, width: 1)), lit(0x93000000ffff, width: 64), _gs_cache_12)
  end

  sequential clock: :clk do
    _cs_cache_13 = mux((write_seg_cache & (wr_seg_index == lit(1, width: 3))), ((cs_cache & wr_seg_cache_mask) | w_seg_cache), cs_cache_to_reg)
    cs_cache <= mux((rst_n == lit(0, width: 1)), lit(0xff0093ff0000ffff, width: 64), _cs_cache_13)
  end

  sequential clock: :clk do
    _ldtr_cache_14 = mux(((write_seg_cache & (wr_seg_index == lit(6, width: 3))) & w_seg_cache[47]), ((ldtr_cache & wr_seg_cache_mask) | w_seg_cache), ldtr_cache_to_reg)
    ldtr_cache <= mux((rst_n == lit(0, width: 1)), lit(0x82000000ffff, width: 64), _ldtr_cache_14)
  end

  sequential clock: :clk do
    _tr_cache_15 = mux((write_seg_cache & (wr_seg_index == lit(7, width: 3))), ((tr_cache & wr_seg_cache_mask) | w_seg_cache), tr_cache_to_reg)
    tr_cache <= mux((rst_n == lit(0, width: 1)), lit(0x8b000000ffff, width: 64), _tr_cache_15)
  end

  sequential clock: :clk do
    _es_cache_valid_16 = mux((write_seg_cache_valid & (wr_seg_index == lit(0, width: 3))), wr_seg_cache_valid, es_cache_valid_to_reg)
    es_cache_valid <= mux((rst_n == lit(0, width: 1)), lit(1, width: 1), mux(es_invalidate, lit(0, width: 1), _es_cache_valid_16))
  end

  sequential clock: :clk do
    _ds_cache_valid_17 = mux((write_seg_cache_valid & (wr_seg_index == lit(3, width: 3))), wr_seg_cache_valid, ds_cache_valid_to_reg)
    ds_cache_valid <= mux((rst_n == lit(0, width: 1)), lit(1, width: 1), mux(ds_invalidate, lit(0, width: 1), _ds_cache_valid_17))
  end

  sequential clock: :clk do
    _ss_cache_valid_18 = mux((write_seg_cache_valid & (wr_seg_index == lit(2, width: 3))), wr_seg_cache_valid, ss_cache_valid_to_reg)
    ss_cache_valid <= mux((rst_n == lit(0, width: 1)), lit(1, width: 1), _ss_cache_valid_18)
  end

  sequential clock: :clk do
    _fs_cache_valid_19 = mux((write_seg_cache_valid & (wr_seg_index == lit(4, width: 3))), wr_seg_cache_valid, fs_cache_valid_to_reg)
    fs_cache_valid <= mux((rst_n == lit(0, width: 1)), lit(1, width: 1), mux(fs_invalidate, lit(0, width: 1), _fs_cache_valid_19))
  end

  sequential clock: :clk do
    _gs_cache_valid_20 = mux((write_seg_cache_valid & (wr_seg_index == lit(5, width: 3))), wr_seg_cache_valid, gs_cache_valid_to_reg)
    gs_cache_valid <= mux((rst_n == lit(0, width: 1)), lit(1, width: 1), mux(gs_invalidate, lit(0, width: 1), _gs_cache_valid_20))
  end

  sequential clock: :clk do
    _cs_cache_valid_21 = mux((write_seg_cache_valid & (wr_seg_index == lit(1, width: 3))), wr_seg_cache_valid, cs_cache_valid_to_reg)
    cs_cache_valid <= mux((rst_n == lit(0, width: 1)), lit(1, width: 1), _cs_cache_valid_21)
  end

  sequential clock: :clk do
    _ldtr_cache_valid_22 = mux((write_seg_cache_valid & (wr_seg_index == lit(6, width: 3))), wr_seg_cache_valid, ldtr_cache_valid_to_reg)
    ldtr_cache_valid <= mux((rst_n == lit(0, width: 1)), lit(1, width: 1), _ldtr_cache_valid_22)
  end

  sequential clock: :clk do
    _tr_cache_valid_23 = mux((write_seg_cache_valid & (wr_seg_index == lit(7, width: 3))), wr_seg_cache_valid, tr_cache_valid)
    tr_cache_valid <= mux((rst_n == lit(0, width: 1)), lit(1, width: 1), _tr_cache_valid_23)
  end

  behavior do
    cpl <= cs_rpl
    protected_mode <= (cr0_pe & (~vmflag))
    v8086_mode <= (cr0_pe & vmflag)
    real_mode <= (~cr0_pe)
    debug_len0 <= case_expr(dr7[19..18], {
      0 => lit(7, width: 3),
      1 => lit(6, width: 3),
      2 => lit(0, width: 3)
    }, default: lit(4, width: 3), width: 3)
    debug_len1 <= case_expr(dr7[23..22], {
      0 => lit(7, width: 3),
      1 => lit(6, width: 3),
      2 => lit(0, width: 3)
    }, default: lit(4, width: 3), width: 3)
    debug_len2 <= case_expr(dr7[27..26], {
      0 => lit(7, width: 3),
      1 => lit(6, width: 3),
      2 => lit(0, width: 3)
    }, default: lit(4, width: 3), width: 3)
    debug_len3 <= case_expr(dr7[31..30], {
      0 => lit(7, width: 3),
      1 => lit(6, width: 3),
      2 => lit(0, width: 3)
    }, default: lit(4, width: 3), width: 3)
    io_allow_check_needed <= (cr0_pe & (vmflag | (cpl > iopl)))
    _w_index_24 = mux(wr_dst_is_reg, wr_modregrm_reg, mux(wr_dst_is_implicit_reg, wr_decoder[2..0], lit(0, width: 3)))
    w_index <= mux(wr_dst_is_rm, wr_modregrm_rm, _w_index_24)
    w_write_regrm <= (write_eax | (write_regrm & ((wr_dst_is_rm | wr_dst_is_reg) | wr_dst_is_implicit_reg)))
    w_operand_32bit <= mux(wr_regrm_word, lit(0, width: 1), mux(wr_regrm_dword, lit(1, width: 1), wr_operand_32bit))
    w_operand_16bit <= (~w_operand_32bit)
    _eax_value_25 = mux((w_operand_16bit & (w_index == lit(0, width: 3))), cat(eax[31..16], result[15..0]), mux((w_operand_32bit & (w_index == lit(0, width: 3))), result, eax_to_reg))
    _eax_value_26 = mux((wr_is_8bit & (w_index == lit(4, width: 3))), cat(eax[31..16], result[7..0], eax[7..0]), _eax_value_25)
    eax_value <= mux((wr_is_8bit & (w_index == lit(0, width: 3))), cat(eax[31..8], result[7..0]), _eax_value_26)
    _ebx_value_27 = mux((w_operand_16bit & (w_index == lit(3, width: 3))), cat(ebx[31..16], result[15..0]), mux((w_operand_32bit & (w_index == lit(3, width: 3))), result, ebx_to_reg))
    _ebx_value_28 = mux((wr_is_8bit & (w_index == lit(7, width: 3))), cat(ebx[31..16], result[7..0], ebx[7..0]), _ebx_value_27)
    ebx_value <= mux((wr_is_8bit & (w_index == lit(3, width: 3))), cat(ebx[31..8], result[7..0]), _ebx_value_28)
    _ecx_value_29 = mux((w_operand_16bit & (w_index == lit(1, width: 3))), cat(ecx[31..16], result[15..0]), mux((w_operand_32bit & (w_index == lit(1, width: 3))), result, ecx_to_reg))
    _ecx_value_30 = mux((wr_is_8bit & (w_index == lit(5, width: 3))), cat(ecx[31..16], result[7..0], ecx[7..0]), _ecx_value_29)
    ecx_value <= mux((wr_is_8bit & (w_index == lit(1, width: 3))), cat(ecx[31..8], result[7..0]), _ecx_value_30)
    _edx_value_31 = mux((w_operand_16bit & (w_index == lit(2, width: 3))), cat(edx[31..16], result[15..0]), mux((w_operand_32bit & (w_index == lit(2, width: 3))), result, edx_to_reg))
    _edx_value_32 = mux((wr_is_8bit & (w_index == lit(6, width: 3))), cat(edx[31..16], result[7..0], edx[7..0]), _edx_value_31)
    edx_value <= mux((wr_is_8bit & (w_index == lit(2, width: 3))), cat(edx[31..8], result[7..0]), _edx_value_32)
    esi_value <= mux((((~wr_is_8bit) & w_operand_16bit) & (w_index == lit(6, width: 3))), cat(esi[31..16], result[15..0]), mux((((~wr_is_8bit) & w_operand_32bit) & (w_index == lit(6, width: 3))), result, esi_to_reg))
    edi_value <= mux((((~wr_is_8bit) & w_operand_16bit) & (w_index == lit(7, width: 3))), cat(edi[31..16], result[15..0]), mux((((~wr_is_8bit) & w_operand_32bit) & (w_index == lit(7, width: 3))), result, edi_to_reg))
    ebp_value <= mux((((~wr_is_8bit) & w_operand_16bit) & (w_index == lit(5, width: 3))), cat(ebp[31..16], result[15..0]), mux((((~wr_is_8bit) & w_operand_32bit) & (w_index == lit(5, width: 3))), result, ebp_to_reg))
    esp_value <= mux((((~wr_is_8bit) & w_operand_16bit) & (w_index == lit(4, width: 3))), cat(esp_to_reg[31..16], result[15..0]), mux((((~wr_is_8bit) & w_operand_32bit) & (w_index == lit(4, width: 3))), result, esp_to_reg))
    wr_seg_index <= glob_param_1[18..16]
    w_seg_cache <= mux(write_system_touch, (glob_descriptor | lit(0x10000000000, width: 64)), mux(write_system_busy_tss, (glob_descriptor | lit(0x20000000000, width: 64)), glob_descriptor))
    _ds_invalidate_33 = ((((ds_cache_valid == lit(0, width: 1)) | (ds_cache[44] == lit(0, width: 1))) | (~ds_cache[43])) | (ds_cache[43] & (~ds_cache[42])))
    ds_invalidate <= ((wr_validate_seg_regs & (ds_cache[46..45] < cpl)) & _ds_invalidate_33)
    _es_invalidate_34 = ((((es_cache_valid == lit(0, width: 1)) | (es_cache[44] == lit(0, width: 1))) | (~es_cache[43])) | (es_cache[43] & (~es_cache[42])))
    es_invalidate <= ((wr_validate_seg_regs & (es_cache[46..45] < cpl)) & _es_invalidate_34)
    _fs_invalidate_35 = ((((fs_cache_valid == lit(0, width: 1)) | (fs_cache[44] == lit(0, width: 1))) | (~fs_cache[43])) | (fs_cache[43] & (~fs_cache[42])))
    fs_invalidate <= ((wr_validate_seg_regs & (fs_cache[46..45] < cpl)) & _fs_invalidate_35)
    _gs_invalidate_36 = ((((gs_cache_valid == lit(0, width: 1)) | (gs_cache[44] == lit(0, width: 1))) | (~gs_cache[43])) | (gs_cache[43] & (~gs_cache[42])))
    gs_invalidate <= ((wr_validate_seg_regs & (gs_cache[46..45] < cpl)) & _gs_invalidate_36)
    __unused_ok_37 = cat(
      lit(0, width: 1), glob_param_1[31..19], glob_param_1[15..0], wr_decoder[15..3],
      lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_37)
  end
end
