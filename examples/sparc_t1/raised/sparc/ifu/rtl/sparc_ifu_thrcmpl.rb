# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_thrcmpl.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_thrcmpl.v:30 (fixed configuration)
class SparcIfuThrcmpl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_thrcmpl"
  end

  output :completion, width: 4
  output :wm_imiss, width: 4
  output :wm_other, width: 4
  input :clk
  input :se
  input :si
  input :reset
  input :fcl_ifq_icmiss_s1
  input :erb_dtu_ifeterr_d1
  input :sw_cond_s
  input :en_spec_g
  input :atr_s
  input :dtu_fcl_thr_active, width: 4
  input :ifq_dtu_thrrdy, width: 4
  input :ifq_dtu_pred_rdy, width: 4
  input :exu_lop_done, width: 4
  input :branch_done_d, width: 4
  input :fixedop_done, width: 4
  input :ldmiss, width: 4
  input :spec_ld_d, width: 4
  input :trap, width: 4
  input :retr_thr_wakeup, width: 4
  input :flush_wake_w2, width: 4
  input :ldhit_thr, width: 4
  input :spec_ld_g, width: 4
  input :clear_wmo_e
  input :wm_stbwait, width: 4
  input :stb_retry, width: 4
  input :rst_thread, width: 4
  input :trap_thrrdy, width: 4
  input :thr_s2, width: 4
  input :thr_e, width: 4
  input :thr_s1, width: 4
  input :fp_thrrdy, width: 4
  input :lsu_ifu_ldst_cmplt, width: 4
  input :sta_done_e
  input :killed_inst_done_e

  wire :wmi_nxt, width: 4
  wire :wmo_nxt, width: 4
  wire :clr_wmo_thr_e, width: 4
  wire :ldst_thrrdy, width: 4
  wire :ld_thrrdy, width: 4
  wire :sta_thrrdy, width: 4
  wire :killed_thrrdy, width: 4
  wire :pred_ifq_rdy, width: 4
  wire :imiss_thrrdy, width: 4
  wire :other_thrrdy, width: 4
  wire :wmi_ff_si, width: 4
  wire :wmo_ff_si, width: 4

  instance :wmi_ff, DffrS247, SIZE: 4
  port :wmi_nxt => [:wmi_ff, :din]
  port :clk => [:wmi_ff, :clk]
  port :reset => [:wmi_ff, :rst]
  port [:wmi_ff, :q] => :wm_imiss
  port :se => [:wmi_ff, :se]
  port :wmi_ff_si => [:wmi_ff, :si]

  instance :wmo_ff, DffrS247, SIZE: 4
  port :wmo_nxt => [:wmo_ff, :din]
  port :clk => [:wmo_ff, :clk]
  port :reset => [:wmo_ff, :rst]
  port [:wmo_ff, :q] => :wm_other
  port :se => [:wmo_ff, :se]
  port :wmo_ff_si => [:wmo_ff, :si]

  behavior do
    wmi_nxt <= (((fcl_ifq_icmiss_s1.replicate(4) & thr_s1) | (erb_dtu_ifeterr_d1.replicate(4) & thr_e)) | (wm_imiss & (~imiss_thrrdy)))
    clr_wmo_thr_e <= (clear_wmo_e.replicate(4) & thr_e)
    _wmo_nxt_1 = (((((sw_cond_s.replicate(4) & thr_s2) & (~clr_wmo_thr_e)) | trap) | ldmiss) & dtu_fcl_thr_active)
    wmo_nxt <= ((_wmo_nxt_1 | rst_thread) | ((wm_other & dtu_fcl_thr_active) & (~((other_thrrdy | spec_ld_d) | clr_wmo_thr_e))))
    ldst_thrrdy <= (lsu_ifu_ldst_cmplt & (~spec_ld_g))
    ld_thrrdy <= (ldhit_thr & (~en_spec_g).replicate(4))
    sta_thrrdy <= (thr_e & sta_done_e.replicate(4))
    killed_thrrdy <= (thr_e & killed_inst_done_e.replicate(4))
    _other_thrrdy_2 = ((((((ldst_thrrdy | branch_done_d) | ld_thrrdy) | exu_lop_done) | fixedop_done) | killed_thrrdy) | retr_thr_wakeup)
    other_thrrdy <= ((((_other_thrrdy_2 | flush_wake_w2) | fp_thrrdy) | sta_thrrdy) | trap_thrrdy)
    pred_ifq_rdy <= ((ifq_dtu_pred_rdy & (~atr_s).replicate(4)) & dtu_fcl_thr_active)
    imiss_thrrdy <= (pred_ifq_rdy | ifq_dtu_thrrdy)
    completion <= ((((imiss_thrrdy | (~wm_imiss)) & (other_thrrdy | (~wm_other))) & (stb_retry | (~wm_stbwait))) & ((wm_imiss | wm_other) | wm_stbwait))
    wmi_ff_si <= lit(0, width: 4)
    wmo_ff_si <= lit(0, width: 4)
  end
end
