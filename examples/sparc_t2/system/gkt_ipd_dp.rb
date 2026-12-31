# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: gkt_ipd_dp.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/gkt/rtl/gkt_ipd_dp.v:35 (fixed configuration)
class GktIpdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "gkt_ipd_dp"
  end

  input :tcu_scan_en
  input :tcu_se_scancollar_out
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :core_isolate
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :slow_cmp_sync_en
  input :const_cpuid, width: 3
  input :ncu_spc_pm
  input :ncu_spc_ba01
  input :ncu_spc_ba23
  input :ncu_spc_ba45
  input :ncu_spc_ba67
  output :ncu_pm_ff
  output :ncu_ba01_ff
  output :ncu_ba23_ff
  output :ncu_ba45_ff
  output :ncu_ba67_ff
  output :spc_pcx_data_pa, width: 130
  output :spc_pcx_req_pq, width: 9
  output :spc_pcx_atm_pq, width: 9
  output :l15_spc_data1, width: 128
  output :cpx_spc_data_cx_rep0, width: 146
  output :l15_spc_cpkt, width: 18
  output :l15_mmu_valid
  output :l15_spu_valid
  output :ipd_optype, width: 9
  output :pcx_spc_grant_px_buf, width: 9
  input :cpx_spc_data_cx, width: 146
  input :pcx_spc_grant_px, width: 9
  input :ifu_l15_addr, width: 40
  input :mmu_l15_addr, width: 36
  input :lsu_l15_addr, width: 40
  input :spu_l15_addr, width: 36
  input :ifu_l15_valid
  input :mmu_l15_valid
  input :spu_l15_valid
  input :ifu_l15_cpkt, width: 8
  input :mmu_l15_cpkt, width: 5
  input :lsu_l15_cpkt, width: 26
  input :spu_l15_cpkt, width: 13
  input :lsu_l15_data, width: 64
  input :spu_l15_data, width: 64
  input :ipc_v0_ifu_new
  input :ipc_v0_ifu_shft
  input :ipc_v0_ifu_hold
  input :ipc_v1_ifu_new
  input :ipc_v1_ifu_hold
  input :ipc_v0_mmu_new
  input :ipc_v0_mmu_shft
  input :ipc_v0_mmu_hold
  input :ipc_v1_mmu_new
  input :ipc_v1_mmu_hold
  input :ipc_v0_lsu_new
  input :ipc_v0_lsu_shft
  input :ipc_v0_lsu_hold
  input :ipc_v1_lsu_new
  input :ipc_v1_lsu_hold
  input :ipc_v0_spu_new
  input :ipc_v0_spu_shft
  input :ipc_v0_spu_hold
  input :ipc_v1_spu_new
  input :ipc_v1_spu_hold
  input :ipc_sel_ndrop_ifu_l1
  input :ipc_sel_ndrop_mmu_l1
  input :ipc_sel_ndrop_lsu_l1
  input :ipc_sel_ndrop_spu_l1
  input :ipc_sel_drop_ifu_l1
  input :ipc_sel_drop_mmu_l1
  input :ipc_sel_drop_lsu_l1
  input :ipc_sel_drop_spu_l1
  input :ipc_pq_clken
  input :ipc_dropreg_wen, width: 4
  input :ipc_op_req_li, width: 9
  input :ipc_atm_req_li, width: 9
  input :ncu_spc_l2_idx_hash_en

  wire :stop
  wire :cpuid_reg_scanin
  wire :cpuid_reg_scanout
  wire :cpuid, width: 3
  wire :ncu_spc_l2_idx_hash_en_buf
  wire :ncu_spc_pm_buf
  wire :ncu_spc_ba01_buf
  wire :ncu_spc_ba23_buf
  wire :ncu_spc_ba45_buf
  wire :ncu_spc_ba67_buf
  wire :i_ncu_reg_scanin
  wire :i_ncu_reg_scanout
  wire :slow_cmp_sync_en_ff
  wire :idx_hash_en_ff
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :mmu_l15_addr1, width: 40
  wire :lsu_l15_cpkt1, width: 26
  wire :spu_l15_cpkt1, width: 26
  wire :spu_l15_addr1, width: 40
  wire :mmu_l15_cpkt1, width: 26
  wire :ifu_l15_cpkt1, width: 26
  wire :i_cpx_data1lo_reg_scanin
  wire :i_cpx_data1lo_reg_scanout
  wire :l15_spc_data, width: 146
  wire :i_cpx_data1hi_reg_scanin
  wire :i_cpx_data1hi_reg_scanout
  wire :i_cpx_cpkt_reg_scanin
  wire :i_cpx_cpkt_reg_scanout
  wire :cpx_cpkt, width: 19
  wire :i_req_li_reg_scanin
  wire :i_req_li_reg_scanout
  wire :op_req, width: 9
  wire :atm_req, width: 9
  wire :core_isolate_
  wire :pcx_req_pq_, width: 9
  wire :pcx_atm_pq_, width: 9
  wire :i_ifu_addr_v1_muxreg_scanin
  wire :i_ifu_addr_v1_muxreg_scanout
  wire :v1_ifu_cpkt, width: 26
  wire :v1_ifu_addr, width: 40
  wire :i_ifu_addr_v0_muxreg_scanin
  wire :i_ifu_addr_v0_muxreg_scanout
  wire :v0_ifu_cpkt, width: 26
  wire :v0_ifu_addr, width: 40
  wire :i_mmu_addr_v1_muxreg_scanin
  wire :i_mmu_addr_v1_muxreg_scanout
  wire :v1_mmu_cpkt, width: 26
  wire :v1_mmu_addr, width: 40
  wire :i_mmu_addr_v0_muxreg_scanin
  wire :i_mmu_addr_v0_muxreg_scanout
  wire :v0_mmu_cpkt, width: 26
  wire :v0_mmu_addr, width: 40
  wire :i_lsu_addr_v1_muxreg_scanin
  wire :i_lsu_addr_v1_muxreg_scanout
  wire :v1_lsu_cpkt, width: 26
  wire :v1_lsu_addr, width: 40
  wire :i_lsu_addr_v0_muxreg_scanin
  wire :i_lsu_addr_v0_muxreg_scanout
  wire :v0_lsu_cpkt, width: 26
  wire :v0_lsu_addr, width: 40
  wire :i_lsu_data_v1_muxreg_scanin
  wire :i_lsu_data_v1_muxreg_scanout
  wire :v1_lsu_data, width: 64
  wire :i_lsu_data_v0_muxreg_scanin
  wire :i_lsu_data_v0_muxreg_scanout
  wire :v0_lsu_data, width: 64
  wire :i_spu_addr_v1_muxreg_scanin
  wire :i_spu_addr_v1_muxreg_scanout
  wire :v1_spu_cpkt, width: 26
  wire :v1_spu_addr, width: 40
  wire :i_spu_addr_v0_muxreg_scanin
  wire :i_spu_addr_v0_muxreg_scanout
  wire :v0_spu_cpkt, width: 26
  wire :v0_spu_addr, width: 40
  wire :i_spu_data_v1_muxreg_scanin
  wire :i_spu_data_v1_muxreg_scanout
  wire :v1_spu_data, width: 64
  wire :i_spu_data_v0_muxreg_scanin
  wire :i_spu_data_v0_muxreg_scanout
  wire :v0_spu_data, width: 64
  wire :i_ifu_addr_drop_reg_scanin
  wire :i_ifu_addr_drop_reg_scanout
  wire :ipd_cpkt_l1, width: 26
  wire :ipd_addr_l1, width: 40
  wire :drop_ifu_cpkt, width: 26
  wire :drop_ifu_addr, width: 40
  wire :i_mmu_addr_drop_reg_scanin
  wire :i_mmu_addr_drop_reg_scanout
  wire :drop_mmu_cpkt, width: 26
  wire :drop_mmu_addr, width: 40
  wire :i_lsu_addr_drop_reg_scanin
  wire :i_lsu_addr_drop_reg_scanout
  wire :drop_lsu_cpkt, width: 26
  wire :drop_lsu_addr, width: 40
  wire :i_spu_addr_drop_reg_scanin
  wire :i_spu_addr_drop_reg_scanout
  wire :drop_spu_cpkt, width: 26
  wire :drop_spu_addr, width: 40
  wire :i_lsu_data_drop_reg_scanin
  wire :i_lsu_data_drop_reg_scanout
  wire :ipd_data_l1, width: 64
  wire :drop_lsu_data, width: 64
  wire :i_spu_data_drop_reg_scanin
  wire :i_spu_data_drop_reg_scanout
  wire :drop_spu_data, width: 64
  wire :ipd_addr_l1_prebuf, width: 40
  wire :i_hash_en_ff2_scanin
  wire :i_hash_en_ff2_scanout
  wire :idx_hash_en_ff2
  wire :idx_hash_en_
  wire :enable_hash
  wire :ipd_addr_hashed_l1, width: 7
  wire :ipd_addr_out_l1, width: 7
  wire :i_pcx_addr_pa_reg_scanin
  wire :i_pcx_addr_pa_reg_scanout
  wire :pcx_cpkt_pa, width: 26
  wire :pcx_addr_pa, width: 40
  wire :i_pcx_data_pa_reg_scanin
  wire :i_pcx_data_pa_reg_scanout
  wire :pcx_data_pa, width: 64
  wire :cpuid_reg_en
  wire :cpuid_reg_dout, width: 3
  wire :isolate_grant_buf_dout, width: 9
  wire :isolate_ncu_buf_din, width: 6
  wire :isolate_ncu_buf_dout, width: 6
  wire :i_ncu_reg_din, width: 6
  wire :i_ncu_reg_dout, width: 6
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :gkt_lsu_datalo_rep0_din, width: 64
  wire :gkt_lsu_datalo_rep0_dout, width: 64
  wire :i_cpx_data1lo_reg_din, width: 64
  wire :i_cpx_data1lo_reg_en
  wire :i_cpx_data1lo_reg_dout, width: 64
  wire :i_buf_data1lo_spc_din, width: 64
  wire :i_buf_data1lo_spc_dout, width: 64
  wire :gkt_lsu_datahi_rep0_din, width: 64
  wire :gkt_lsu_datahi_rep0_dout, width: 64
  wire :i_cpx_data1hi_reg_din, width: 64
  wire :i_cpx_data1hi_reg_en
  wire :i_cpx_data1hi_reg_dout, width: 64
  wire :i_buf_data1hi_spc_din, width: 64
  wire :i_buf_data1hi_spc_dout, width: 64
  wire :gkt_lsu_cpkt_rep0_din, width: 18
  wire :gkt_lsu_cpkt_rep0_dout, width: 18
  wire :i_cpx_cpkt_reg_din, width: 18
  wire :i_cpx_cpkt_reg_en
  wire :i_cpx_cpkt_reg_dout, width: 18
  wire :i_buf_cpkt_spc_din, width: 20
  wire :i_buf_cpkt_spc_dout, width: 20
  wire :i_req_li_reg_din, width: 19
  wire :i_req_li_reg_en
  wire :i_req_li_reg_dout, width: 19
  wire :i_pcx_req_nand_w9_din1, width: 9
  wire :i_pcx_req_nand_w9_dout, width: 9
  wire :i_pcx_req_inv_w9_dout, width: 9
  wire :i_atm_nand_din1, width: 9
  wire :i_atm_nand_dout, width: 9
  wire :i_pcx_atm_inv_w9_dout, width: 9
  wire :i_ifu_addr_v1_muxreg_din0, width: 66
  wire :i_ifu_addr_v1_muxreg_din1, width: 66
  wire :i_ifu_addr_v1_muxreg_en
  wire :i_ifu_addr_v1_muxreg_dout, width: 66
  wire :i_ifu_addr_v0_muxreg_din0, width: 66
  wire :i_ifu_addr_v0_muxreg_din1, width: 66
  wire :i_ifu_addr_v0_muxreg_din2, width: 66
  wire :i_ifu_addr_v0_muxreg_en
  wire :i_ifu_addr_v0_muxreg_dout, width: 66
  wire :i_mmu_addr_v1_muxreg_din0, width: 66
  wire :i_mmu_addr_v1_muxreg_din1, width: 66
  wire :i_mmu_addr_v1_muxreg_en
  wire :i_mmu_addr_v1_muxreg_dout, width: 66
  wire :i_mmu_addr_v0_muxreg_din0, width: 66
  wire :i_mmu_addr_v0_muxreg_din1, width: 66
  wire :i_mmu_addr_v0_muxreg_din2, width: 66
  wire :i_mmu_addr_v0_muxreg_en
  wire :i_mmu_addr_v0_muxreg_dout, width: 66
  wire :i_lsu_addr_v1_muxreg_din0, width: 66
  wire :i_lsu_addr_v1_muxreg_din1, width: 66
  wire :i_lsu_addr_v1_muxreg_en
  wire :i_lsu_addr_v1_muxreg_dout, width: 66
  wire :i_lsu_addr_v0_muxreg_din0, width: 66
  wire :i_lsu_addr_v0_muxreg_din1, width: 66
  wire :i_lsu_addr_v0_muxreg_din2, width: 66
  wire :i_lsu_addr_v0_muxreg_en
  wire :i_lsu_addr_v0_muxreg_dout, width: 66
  wire :i_lsu_data_v1_muxreg_en
  wire :i_lsu_data_v1_muxreg_dout, width: 64
  wire :i_lsu_data_v0_muxreg_en
  wire :i_lsu_data_v0_muxreg_dout, width: 64
  wire :i_spu_addr_v1_muxreg_din0, width: 66
  wire :i_spu_addr_v1_muxreg_din1, width: 66
  wire :i_spu_addr_v1_muxreg_en
  wire :i_spu_addr_v1_muxreg_dout, width: 66
  wire :i_spu_addr_v0_muxreg_din0, width: 66
  wire :i_spu_addr_v0_muxreg_din1, width: 66
  wire :i_spu_addr_v0_muxreg_din2, width: 66
  wire :i_spu_addr_v0_muxreg_en
  wire :i_spu_addr_v0_muxreg_dout, width: 66
  wire :i_spu_data_v1_muxreg_en
  wire :i_spu_data_v1_muxreg_dout, width: 64
  wire :i_spu_data_v0_muxreg_en
  wire :i_spu_data_v0_muxreg_dout, width: 64
  wire :i_ifu_addr_drop_reg_din, width: 66
  wire :i_ifu_addr_drop_reg_en
  wire :i_ifu_addr_drop_reg_dout, width: 66
  wire :i_mmu_addr_drop_reg_din, width: 66
  wire :i_mmu_addr_drop_reg_en
  wire :i_mmu_addr_drop_reg_dout, width: 66
  wire :i_lsu_addr_drop_reg_din, width: 66
  wire :i_lsu_addr_drop_reg_en
  wire :i_lsu_addr_drop_reg_dout, width: 66
  wire :i_spu_addr_drop_reg_din, width: 66
  wire :i_spu_addr_drop_reg_en
  wire :i_spu_addr_drop_reg_dout, width: 66
  wire :i_lsu_data_drop_reg_en
  wire :i_lsu_data_drop_reg_dout, width: 64
  wire :i_spu_data_drop_reg_en
  wire :i_spu_data_drop_reg_dout, width: 64
  wire :i_l1_addr_mux_din0, width: 66
  wire :i_l1_addr_mux_din1, width: 66
  wire :i_l1_addr_mux_din2, width: 66
  wire :i_l1_addr_mux_din3, width: 66
  wire :i_l1_addr_mux_din4, width: 66
  wire :i_l1_addr_mux_din5, width: 66
  wire :i_l1_addr_mux_din6, width: 66
  wire :i_l1_addr_mux_din7, width: 66
  wire :i_l1_addr_mux_dout, width: 66
  wire :i_l1_addr_buf_dout, width: 40
  wire :i_hash_en_ff2_en
  wire :i_enable_hash_nor_din0
  wire :i_l1_hash_xor_din0, width: 7
  wire :i_l1_hash_xor_din1, width: 7
  wire :i_l1_hash_xor_dout, width: 7
  wire :i_l1_hash_mux_din1, width: 7
  wire :i_l1_hash_mux_dout, width: 7
  wire :i_l1_data_mux_dout, width: 64
  wire :i_pcx_addr_pa_reg_din, width: 66
  wire :i_pcx_addr_pa_reg_dout, width: 66
  wire :i_pcx_addr_buf_din, width: 66
  wire :i_pcx_addr_buf_dout, width: 66
  wire :i_optype_buf_din, width: 9
  wire :i_optype_buf_dout, width: 9
  wire :i_pcx_data_pa_reg_dout, width: 64
  wire :i_pcx_data_buf_dout, width: 64

  instance :cpuid_reg, GktIpdDpMsffMacroStack66cWidth3
  port :const_cpuid => [:cpuid_reg, :din]
  port :l2clk => [:cpuid_reg, :clk]
  port :cpuid_reg_en => [:cpuid_reg, :en]
  port :se => [:cpuid_reg, :se]
  port :cpuid_reg_scanin => [:cpuid_reg, :scan_in]
  port :siclk => [:cpuid_reg, :siclk]
  port :soclk => [:cpuid_reg, :soclk]
  port :pce_ov => [:cpuid_reg, :pce_ov]
  port :stop => [:cpuid_reg, :stop]
  port [:cpuid_reg, :dout] => :cpuid_reg_dout
  port [:cpuid_reg, :scan_out] => :cpuid_reg_scanout

  instance :isolate_grant_buf, GktIpdDpBuffMacroDbuff16xRep1StackNoneWidth9
  port :pcx_spc_grant_px => [:isolate_grant_buf, :din]
  port [:isolate_grant_buf, :dout] => :isolate_grant_buf_dout

  instance :isolate_ncu_buf, GktIpdDpBuffMacroDbuff16xRep1StackNoneWidth6
  port :isolate_ncu_buf_din => [:isolate_ncu_buf, :din]
  port [:isolate_ncu_buf, :dout] => :isolate_ncu_buf_dout

  instance :i_ncu_reg, GktIpdDpMsffMacroStack64cWidth6
  port :i_ncu_reg_din => [:i_ncu_reg, :din]
  port :l2clk => [:i_ncu_reg, :clk]
  port :slow_cmp_sync_en_ff => [:i_ncu_reg, :en]
  port :tcu_se_scancollar_out => [:i_ncu_reg, :se]
  port :i_ncu_reg_scanin => [:i_ncu_reg, :scan_in]
  port :siclk => [:i_ncu_reg, :siclk]
  port :soclk => [:i_ncu_reg, :soclk]
  port :pce_ov => [:i_ncu_reg, :pce_ov]
  port :stop => [:i_ncu_reg, :stop]
  port [:i_ncu_reg, :dout] => :i_ncu_reg_dout
  port [:i_ncu_reg, :scan_out] => :i_ncu_reg_scanout

  instance :test_rep0, GktIpdDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :gkt_lsu_datalo_rep0, GktIpdDpBuffMacroDbuff48xRep1Stack64cWidth64
  port :gkt_lsu_datalo_rep0_din => [:gkt_lsu_datalo_rep0, :din]
  port [:gkt_lsu_datalo_rep0, :dout] => :gkt_lsu_datalo_rep0_dout

  instance :i_cpx_data1lo_reg, GktIpdDpMsffMacroStack64cWidth64
  port :i_cpx_data1lo_reg_din => [:i_cpx_data1lo_reg, :din]
  port :l2clk => [:i_cpx_data1lo_reg, :clk]
  port :i_cpx_data1lo_reg_en => [:i_cpx_data1lo_reg, :en]
  port :tcu_se_scancollar_out => [:i_cpx_data1lo_reg, :se]
  port :i_cpx_data1lo_reg_scanin => [:i_cpx_data1lo_reg, :scan_in]
  port :siclk => [:i_cpx_data1lo_reg, :siclk]
  port :soclk => [:i_cpx_data1lo_reg, :soclk]
  port :pce_ov => [:i_cpx_data1lo_reg, :pce_ov]
  port :stop => [:i_cpx_data1lo_reg, :stop]
  port [:i_cpx_data1lo_reg, :dout] => :i_cpx_data1lo_reg_dout
  port [:i_cpx_data1lo_reg, :scan_out] => :i_cpx_data1lo_reg_scanout

  instance :i_buf_data1lo_spc, GktIpdDpBuffMacroDbuff48xRep1Stack64cWidth64
  port :i_buf_data1lo_spc_din => [:i_buf_data1lo_spc, :din]
  port [:i_buf_data1lo_spc, :dout] => :i_buf_data1lo_spc_dout

  instance :gkt_lsu_datahi_rep0, GktIpdDpBuffMacroDbuff48xRep1Stack64cWidth64
  port :gkt_lsu_datahi_rep0_din => [:gkt_lsu_datahi_rep0, :din]
  port [:gkt_lsu_datahi_rep0, :dout] => :gkt_lsu_datahi_rep0_dout

  instance :i_cpx_data1hi_reg, GktIpdDpMsffMacroStack64cWidth64
  port :i_cpx_data1hi_reg_din => [:i_cpx_data1hi_reg, :din]
  port :l2clk => [:i_cpx_data1hi_reg, :clk]
  port :i_cpx_data1hi_reg_en => [:i_cpx_data1hi_reg, :en]
  port :tcu_se_scancollar_out => [:i_cpx_data1hi_reg, :se]
  port :i_cpx_data1hi_reg_scanin => [:i_cpx_data1hi_reg, :scan_in]
  port :siclk => [:i_cpx_data1hi_reg, :siclk]
  port :soclk => [:i_cpx_data1hi_reg, :soclk]
  port :pce_ov => [:i_cpx_data1hi_reg, :pce_ov]
  port :stop => [:i_cpx_data1hi_reg, :stop]
  port [:i_cpx_data1hi_reg, :dout] => :i_cpx_data1hi_reg_dout
  port [:i_cpx_data1hi_reg, :scan_out] => :i_cpx_data1hi_reg_scanout

  instance :i_buf_data1hi_spc, GktIpdDpBuffMacroDbuff48xRep1Stack64cWidth64
  port :i_buf_data1hi_spc_din => [:i_buf_data1hi_spc, :din]
  port [:i_buf_data1hi_spc, :dout] => :i_buf_data1hi_spc_dout

  instance :gkt_lsu_cpkt_rep0, GktIpdDpBuffMacroDbuff48xRep1StackNoneWidth18
  port :gkt_lsu_cpkt_rep0_din => [:gkt_lsu_cpkt_rep0, :din]
  port [:gkt_lsu_cpkt_rep0, :dout] => :gkt_lsu_cpkt_rep0_dout

  instance :i_cpx_cpkt_reg, GktIpdDpMsffMacroStack64cWidth18
  port :i_cpx_cpkt_reg_din => [:i_cpx_cpkt_reg, :din]
  port :l2clk => [:i_cpx_cpkt_reg, :clk]
  port :i_cpx_cpkt_reg_en => [:i_cpx_cpkt_reg, :en]
  port :tcu_se_scancollar_out => [:i_cpx_cpkt_reg, :se]
  port :i_cpx_cpkt_reg_scanin => [:i_cpx_cpkt_reg, :scan_in]
  port :siclk => [:i_cpx_cpkt_reg, :siclk]
  port :soclk => [:i_cpx_cpkt_reg, :soclk]
  port :pce_ov => [:i_cpx_cpkt_reg, :pce_ov]
  port :stop => [:i_cpx_cpkt_reg, :stop]
  port [:i_cpx_cpkt_reg, :dout] => :i_cpx_cpkt_reg_dout
  port [:i_cpx_cpkt_reg, :scan_out] => :i_cpx_cpkt_reg_scanout

  instance :i_buf_cpkt_spc, GktIpdDpBuffMacroDbuff32xRep1StackNoneWidth20
  port :i_buf_cpkt_spc_din => [:i_buf_cpkt_spc, :din]
  port [:i_buf_cpkt_spc, :dout] => :i_buf_cpkt_spc_dout

  instance :i_req_li_reg, GktIpdDpMsffMacroDmsff8xStack64cWidth19
  port :i_req_li_reg_din => [:i_req_li_reg, :din]
  port :l2clk => [:i_req_li_reg, :clk]
  port :i_req_li_reg_en => [:i_req_li_reg, :en]
  port :se => [:i_req_li_reg, :se]
  port :i_req_li_reg_scanin => [:i_req_li_reg, :scan_in]
  port :siclk => [:i_req_li_reg, :siclk]
  port :soclk => [:i_req_li_reg, :soclk]
  port :pce_ov => [:i_req_li_reg, :pce_ov]
  port :stop => [:i_req_li_reg, :stop]
  port [:i_req_li_reg, :dout] => :i_req_li_reg_dout
  port [:i_req_li_reg, :scan_out] => :i_req_li_reg_scanout

  instance :i_clk_stop_inv, GktIpdDpInvMacroDinv8xStack64cWidth1
  port :core_isolate => [:i_clk_stop_inv, :din]
  port [:i_clk_stop_inv, :dout] => :core_isolate_

  instance :i_pcx_req_nand_w9, GktIpdDpNandMacroDnand16xPorts2Stack64cWidth9
  port :op_req => [:i_pcx_req_nand_w9, :din0]
  port :i_pcx_req_nand_w9_din1 => [:i_pcx_req_nand_w9, :din1]
  port [:i_pcx_req_nand_w9, :dout] => :i_pcx_req_nand_w9_dout

  instance :i_pcx_req_inv_w9, GktIpdDpInvMacroDinv48xStack64cWidth9
  port :pcx_req_pq_ => [:i_pcx_req_inv_w9, :din]
  port [:i_pcx_req_inv_w9, :dout] => :i_pcx_req_inv_w9_dout

  instance :i_atm_nand, GktIpdDpNandMacroDnand16xPorts2Stack64cWidth9
  port :atm_req => [:i_atm_nand, :din0]
  port :i_atm_nand_din1 => [:i_atm_nand, :din1]
  port [:i_atm_nand, :dout] => :i_atm_nand_dout

  instance :i_pcx_atm_inv_w9, GktIpdDpInvMacroDinv48xStack64cWidth9
  port :pcx_atm_pq_ => [:i_pcx_atm_inv_w9, :din]
  port [:i_pcx_atm_inv_w9, :dout] => :i_pcx_atm_inv_w9_dout

  instance :i_ifu_addr_v1_muxreg, GktIpdDpMsffMacroMuxAonpePorts2Stack66cWidth66
  port :i_ifu_addr_v1_muxreg_din0 => [:i_ifu_addr_v1_muxreg, :din0]
  port :ipc_v1_ifu_new => [:i_ifu_addr_v1_muxreg, :sel0]
  port :i_ifu_addr_v1_muxreg_din1 => [:i_ifu_addr_v1_muxreg, :din1]
  port :ipc_v1_ifu_hold => [:i_ifu_addr_v1_muxreg, :sel1]
  port :l2clk => [:i_ifu_addr_v1_muxreg, :clk]
  port :i_ifu_addr_v1_muxreg_en => [:i_ifu_addr_v1_muxreg, :en]
  port :se => [:i_ifu_addr_v1_muxreg, :se]
  port :i_ifu_addr_v1_muxreg_scanin => [:i_ifu_addr_v1_muxreg, :scan_in]
  port :siclk => [:i_ifu_addr_v1_muxreg, :siclk]
  port :soclk => [:i_ifu_addr_v1_muxreg, :soclk]
  port :pce_ov => [:i_ifu_addr_v1_muxreg, :pce_ov]
  port :stop => [:i_ifu_addr_v1_muxreg, :stop]
  port [:i_ifu_addr_v1_muxreg, :dout] => :i_ifu_addr_v1_muxreg_dout
  port [:i_ifu_addr_v1_muxreg, :scan_out] => :i_ifu_addr_v1_muxreg_scanout

  instance :i_ifu_addr_v0_muxreg, GktIpdDpMsffMacroMuxAonpePorts3Stack66cWidth66
  port :i_ifu_addr_v0_muxreg_din0 => [:i_ifu_addr_v0_muxreg, :din0]
  port :ipc_v0_ifu_new => [:i_ifu_addr_v0_muxreg, :sel0]
  port :i_ifu_addr_v0_muxreg_din1 => [:i_ifu_addr_v0_muxreg, :din1]
  port :ipc_v0_ifu_shft => [:i_ifu_addr_v0_muxreg, :sel1]
  port :i_ifu_addr_v0_muxreg_din2 => [:i_ifu_addr_v0_muxreg, :din2]
  port :ipc_v0_ifu_hold => [:i_ifu_addr_v0_muxreg, :sel2]
  port :l2clk => [:i_ifu_addr_v0_muxreg, :clk]
  port :i_ifu_addr_v0_muxreg_en => [:i_ifu_addr_v0_muxreg, :en]
  port :se => [:i_ifu_addr_v0_muxreg, :se]
  port :i_ifu_addr_v0_muxreg_scanin => [:i_ifu_addr_v0_muxreg, :scan_in]
  port :siclk => [:i_ifu_addr_v0_muxreg, :siclk]
  port :soclk => [:i_ifu_addr_v0_muxreg, :soclk]
  port :pce_ov => [:i_ifu_addr_v0_muxreg, :pce_ov]
  port :stop => [:i_ifu_addr_v0_muxreg, :stop]
  port [:i_ifu_addr_v0_muxreg, :dout] => :i_ifu_addr_v0_muxreg_dout
  port [:i_ifu_addr_v0_muxreg, :scan_out] => :i_ifu_addr_v0_muxreg_scanout

  instance :i_mmu_addr_v1_muxreg, GktIpdDpMsffMacroMuxAonpePorts2Stack66cWidth66
  port :i_mmu_addr_v1_muxreg_din0 => [:i_mmu_addr_v1_muxreg, :din0]
  port :ipc_v1_mmu_new => [:i_mmu_addr_v1_muxreg, :sel0]
  port :i_mmu_addr_v1_muxreg_din1 => [:i_mmu_addr_v1_muxreg, :din1]
  port :ipc_v1_mmu_hold => [:i_mmu_addr_v1_muxreg, :sel1]
  port :l2clk => [:i_mmu_addr_v1_muxreg, :clk]
  port :i_mmu_addr_v1_muxreg_en => [:i_mmu_addr_v1_muxreg, :en]
  port :se => [:i_mmu_addr_v1_muxreg, :se]
  port :i_mmu_addr_v1_muxreg_scanin => [:i_mmu_addr_v1_muxreg, :scan_in]
  port :siclk => [:i_mmu_addr_v1_muxreg, :siclk]
  port :soclk => [:i_mmu_addr_v1_muxreg, :soclk]
  port :pce_ov => [:i_mmu_addr_v1_muxreg, :pce_ov]
  port :stop => [:i_mmu_addr_v1_muxreg, :stop]
  port [:i_mmu_addr_v1_muxreg, :dout] => :i_mmu_addr_v1_muxreg_dout
  port [:i_mmu_addr_v1_muxreg, :scan_out] => :i_mmu_addr_v1_muxreg_scanout

  instance :i_mmu_addr_v0_muxreg, GktIpdDpMsffMacroMuxAonpePorts3Stack66cWidth66
  port :i_mmu_addr_v0_muxreg_din0 => [:i_mmu_addr_v0_muxreg, :din0]
  port :ipc_v0_mmu_new => [:i_mmu_addr_v0_muxreg, :sel0]
  port :i_mmu_addr_v0_muxreg_din1 => [:i_mmu_addr_v0_muxreg, :din1]
  port :ipc_v0_mmu_shft => [:i_mmu_addr_v0_muxreg, :sel1]
  port :i_mmu_addr_v0_muxreg_din2 => [:i_mmu_addr_v0_muxreg, :din2]
  port :ipc_v0_mmu_hold => [:i_mmu_addr_v0_muxreg, :sel2]
  port :l2clk => [:i_mmu_addr_v0_muxreg, :clk]
  port :i_mmu_addr_v0_muxreg_en => [:i_mmu_addr_v0_muxreg, :en]
  port :se => [:i_mmu_addr_v0_muxreg, :se]
  port :i_mmu_addr_v0_muxreg_scanin => [:i_mmu_addr_v0_muxreg, :scan_in]
  port :siclk => [:i_mmu_addr_v0_muxreg, :siclk]
  port :soclk => [:i_mmu_addr_v0_muxreg, :soclk]
  port :pce_ov => [:i_mmu_addr_v0_muxreg, :pce_ov]
  port :stop => [:i_mmu_addr_v0_muxreg, :stop]
  port [:i_mmu_addr_v0_muxreg, :dout] => :i_mmu_addr_v0_muxreg_dout
  port [:i_mmu_addr_v0_muxreg, :scan_out] => :i_mmu_addr_v0_muxreg_scanout

  instance :i_lsu_addr_v1_muxreg, GktIpdDpMsffMacroMuxAonpePorts2Stack66cWidth66
  port :i_lsu_addr_v1_muxreg_din0 => [:i_lsu_addr_v1_muxreg, :din0]
  port :ipc_v1_lsu_new => [:i_lsu_addr_v1_muxreg, :sel0]
  port :i_lsu_addr_v1_muxreg_din1 => [:i_lsu_addr_v1_muxreg, :din1]
  port :ipc_v1_lsu_hold => [:i_lsu_addr_v1_muxreg, :sel1]
  port :l2clk => [:i_lsu_addr_v1_muxreg, :clk]
  port :i_lsu_addr_v1_muxreg_en => [:i_lsu_addr_v1_muxreg, :en]
  port :se => [:i_lsu_addr_v1_muxreg, :se]
  port :i_lsu_addr_v1_muxreg_scanin => [:i_lsu_addr_v1_muxreg, :scan_in]
  port :siclk => [:i_lsu_addr_v1_muxreg, :siclk]
  port :soclk => [:i_lsu_addr_v1_muxreg, :soclk]
  port :pce_ov => [:i_lsu_addr_v1_muxreg, :pce_ov]
  port :stop => [:i_lsu_addr_v1_muxreg, :stop]
  port [:i_lsu_addr_v1_muxreg, :dout] => :i_lsu_addr_v1_muxreg_dout
  port [:i_lsu_addr_v1_muxreg, :scan_out] => :i_lsu_addr_v1_muxreg_scanout

  instance :i_lsu_addr_v0_muxreg, GktIpdDpMsffMacroMuxAonpePorts3Stack66cWidth66
  port :i_lsu_addr_v0_muxreg_din0 => [:i_lsu_addr_v0_muxreg, :din0]
  port :ipc_v0_lsu_new => [:i_lsu_addr_v0_muxreg, :sel0]
  port :i_lsu_addr_v0_muxreg_din1 => [:i_lsu_addr_v0_muxreg, :din1]
  port :ipc_v0_lsu_shft => [:i_lsu_addr_v0_muxreg, :sel1]
  port :i_lsu_addr_v0_muxreg_din2 => [:i_lsu_addr_v0_muxreg, :din2]
  port :ipc_v0_lsu_hold => [:i_lsu_addr_v0_muxreg, :sel2]
  port :l2clk => [:i_lsu_addr_v0_muxreg, :clk]
  port :i_lsu_addr_v0_muxreg_en => [:i_lsu_addr_v0_muxreg, :en]
  port :se => [:i_lsu_addr_v0_muxreg, :se]
  port :i_lsu_addr_v0_muxreg_scanin => [:i_lsu_addr_v0_muxreg, :scan_in]
  port :siclk => [:i_lsu_addr_v0_muxreg, :siclk]
  port :soclk => [:i_lsu_addr_v0_muxreg, :soclk]
  port :pce_ov => [:i_lsu_addr_v0_muxreg, :pce_ov]
  port :stop => [:i_lsu_addr_v0_muxreg, :stop]
  port [:i_lsu_addr_v0_muxreg, :dout] => :i_lsu_addr_v0_muxreg_dout
  port [:i_lsu_addr_v0_muxreg, :scan_out] => :i_lsu_addr_v0_muxreg_scanout

  instance :i_lsu_data_v1_muxreg, GktIpdDpMsffMacroMuxAonpePorts2Stack64cWidth64
  port :lsu_l15_data => [:i_lsu_data_v1_muxreg, :din0]
  port :ipc_v1_lsu_new => [:i_lsu_data_v1_muxreg, :sel0]
  port :v1_lsu_data => [:i_lsu_data_v1_muxreg, :din1]
  port :ipc_v1_lsu_hold => [:i_lsu_data_v1_muxreg, :sel1]
  port :l2clk => [:i_lsu_data_v1_muxreg, :clk]
  port :i_lsu_data_v1_muxreg_en => [:i_lsu_data_v1_muxreg, :en]
  port :se => [:i_lsu_data_v1_muxreg, :se]
  port :i_lsu_data_v1_muxreg_scanin => [:i_lsu_data_v1_muxreg, :scan_in]
  port :siclk => [:i_lsu_data_v1_muxreg, :siclk]
  port :soclk => [:i_lsu_data_v1_muxreg, :soclk]
  port :pce_ov => [:i_lsu_data_v1_muxreg, :pce_ov]
  port :stop => [:i_lsu_data_v1_muxreg, :stop]
  port [:i_lsu_data_v1_muxreg, :dout] => :i_lsu_data_v1_muxreg_dout
  port [:i_lsu_data_v1_muxreg, :scan_out] => :i_lsu_data_v1_muxreg_scanout

  instance :i_lsu_data_v0_muxreg, GktIpdDpMsffMacroMuxAonpePorts3Stack64cWidth64
  port :lsu_l15_data => [:i_lsu_data_v0_muxreg, :din0]
  port :ipc_v0_lsu_new => [:i_lsu_data_v0_muxreg, :sel0]
  port :v1_lsu_data => [:i_lsu_data_v0_muxreg, :din1]
  port :ipc_v0_lsu_shft => [:i_lsu_data_v0_muxreg, :sel1]
  port :v0_lsu_data => [:i_lsu_data_v0_muxreg, :din2]
  port :ipc_v0_lsu_hold => [:i_lsu_data_v0_muxreg, :sel2]
  port :l2clk => [:i_lsu_data_v0_muxreg, :clk]
  port :i_lsu_data_v0_muxreg_en => [:i_lsu_data_v0_muxreg, :en]
  port :se => [:i_lsu_data_v0_muxreg, :se]
  port :i_lsu_data_v0_muxreg_scanin => [:i_lsu_data_v0_muxreg, :scan_in]
  port :siclk => [:i_lsu_data_v0_muxreg, :siclk]
  port :soclk => [:i_lsu_data_v0_muxreg, :soclk]
  port :pce_ov => [:i_lsu_data_v0_muxreg, :pce_ov]
  port :stop => [:i_lsu_data_v0_muxreg, :stop]
  port [:i_lsu_data_v0_muxreg, :dout] => :i_lsu_data_v0_muxreg_dout
  port [:i_lsu_data_v0_muxreg, :scan_out] => :i_lsu_data_v0_muxreg_scanout

  instance :i_spu_addr_v1_muxreg, GktIpdDpMsffMacroMuxAonpePorts2Stack66cWidth66
  port :i_spu_addr_v1_muxreg_din0 => [:i_spu_addr_v1_muxreg, :din0]
  port :ipc_v1_spu_new => [:i_spu_addr_v1_muxreg, :sel0]
  port :i_spu_addr_v1_muxreg_din1 => [:i_spu_addr_v1_muxreg, :din1]
  port :ipc_v1_spu_hold => [:i_spu_addr_v1_muxreg, :sel1]
  port :l2clk => [:i_spu_addr_v1_muxreg, :clk]
  port :i_spu_addr_v1_muxreg_en => [:i_spu_addr_v1_muxreg, :en]
  port :se => [:i_spu_addr_v1_muxreg, :se]
  port :i_spu_addr_v1_muxreg_scanin => [:i_spu_addr_v1_muxreg, :scan_in]
  port :siclk => [:i_spu_addr_v1_muxreg, :siclk]
  port :soclk => [:i_spu_addr_v1_muxreg, :soclk]
  port :pce_ov => [:i_spu_addr_v1_muxreg, :pce_ov]
  port :stop => [:i_spu_addr_v1_muxreg, :stop]
  port [:i_spu_addr_v1_muxreg, :dout] => :i_spu_addr_v1_muxreg_dout
  port [:i_spu_addr_v1_muxreg, :scan_out] => :i_spu_addr_v1_muxreg_scanout

  instance :i_spu_addr_v0_muxreg, GktIpdDpMsffMacroMuxAonpePorts3Stack66cWidth66
  port :i_spu_addr_v0_muxreg_din0 => [:i_spu_addr_v0_muxreg, :din0]
  port :ipc_v0_spu_new => [:i_spu_addr_v0_muxreg, :sel0]
  port :i_spu_addr_v0_muxreg_din1 => [:i_spu_addr_v0_muxreg, :din1]
  port :ipc_v0_spu_shft => [:i_spu_addr_v0_muxreg, :sel1]
  port :i_spu_addr_v0_muxreg_din2 => [:i_spu_addr_v0_muxreg, :din2]
  port :ipc_v0_spu_hold => [:i_spu_addr_v0_muxreg, :sel2]
  port :l2clk => [:i_spu_addr_v0_muxreg, :clk]
  port :i_spu_addr_v0_muxreg_en => [:i_spu_addr_v0_muxreg, :en]
  port :se => [:i_spu_addr_v0_muxreg, :se]
  port :i_spu_addr_v0_muxreg_scanin => [:i_spu_addr_v0_muxreg, :scan_in]
  port :siclk => [:i_spu_addr_v0_muxreg, :siclk]
  port :soclk => [:i_spu_addr_v0_muxreg, :soclk]
  port :pce_ov => [:i_spu_addr_v0_muxreg, :pce_ov]
  port :stop => [:i_spu_addr_v0_muxreg, :stop]
  port [:i_spu_addr_v0_muxreg, :dout] => :i_spu_addr_v0_muxreg_dout
  port [:i_spu_addr_v0_muxreg, :scan_out] => :i_spu_addr_v0_muxreg_scanout

  instance :i_spu_data_v1_muxreg, GktIpdDpMsffMacroMuxAonpePorts2Stack64cWidth64
  port :spu_l15_data => [:i_spu_data_v1_muxreg, :din0]
  port :ipc_v1_spu_new => [:i_spu_data_v1_muxreg, :sel0]
  port :v1_spu_data => [:i_spu_data_v1_muxreg, :din1]
  port :ipc_v1_spu_hold => [:i_spu_data_v1_muxreg, :sel1]
  port :l2clk => [:i_spu_data_v1_muxreg, :clk]
  port :i_spu_data_v1_muxreg_en => [:i_spu_data_v1_muxreg, :en]
  port :se => [:i_spu_data_v1_muxreg, :se]
  port :i_spu_data_v1_muxreg_scanin => [:i_spu_data_v1_muxreg, :scan_in]
  port :siclk => [:i_spu_data_v1_muxreg, :siclk]
  port :soclk => [:i_spu_data_v1_muxreg, :soclk]
  port :pce_ov => [:i_spu_data_v1_muxreg, :pce_ov]
  port :stop => [:i_spu_data_v1_muxreg, :stop]
  port [:i_spu_data_v1_muxreg, :dout] => :i_spu_data_v1_muxreg_dout
  port [:i_spu_data_v1_muxreg, :scan_out] => :i_spu_data_v1_muxreg_scanout

  instance :i_spu_data_v0_muxreg, GktIpdDpMsffMacroMuxAonpePorts3Stack64cWidth64
  port :spu_l15_data => [:i_spu_data_v0_muxreg, :din0]
  port :ipc_v0_spu_new => [:i_spu_data_v0_muxreg, :sel0]
  port :v1_spu_data => [:i_spu_data_v0_muxreg, :din1]
  port :ipc_v0_spu_shft => [:i_spu_data_v0_muxreg, :sel1]
  port :v0_spu_data => [:i_spu_data_v0_muxreg, :din2]
  port :ipc_v0_spu_hold => [:i_spu_data_v0_muxreg, :sel2]
  port :l2clk => [:i_spu_data_v0_muxreg, :clk]
  port :i_spu_data_v0_muxreg_en => [:i_spu_data_v0_muxreg, :en]
  port :se => [:i_spu_data_v0_muxreg, :se]
  port :i_spu_data_v0_muxreg_scanin => [:i_spu_data_v0_muxreg, :scan_in]
  port :siclk => [:i_spu_data_v0_muxreg, :siclk]
  port :soclk => [:i_spu_data_v0_muxreg, :soclk]
  port :pce_ov => [:i_spu_data_v0_muxreg, :pce_ov]
  port :stop => [:i_spu_data_v0_muxreg, :stop]
  port [:i_spu_data_v0_muxreg, :dout] => :i_spu_data_v0_muxreg_dout
  port [:i_spu_data_v0_muxreg, :scan_out] => :i_spu_data_v0_muxreg_scanout

  instance :i_ifu_addr_drop_reg, GktIpdDpMsffMacroStack66cWidth66
  port :i_ifu_addr_drop_reg_din => [:i_ifu_addr_drop_reg, :din]
  port :l2clk => [:i_ifu_addr_drop_reg, :clk]
  port :i_ifu_addr_drop_reg_en => [:i_ifu_addr_drop_reg, :en]
  port :se => [:i_ifu_addr_drop_reg, :se]
  port :i_ifu_addr_drop_reg_scanin => [:i_ifu_addr_drop_reg, :scan_in]
  port :siclk => [:i_ifu_addr_drop_reg, :siclk]
  port :soclk => [:i_ifu_addr_drop_reg, :soclk]
  port :pce_ov => [:i_ifu_addr_drop_reg, :pce_ov]
  port :stop => [:i_ifu_addr_drop_reg, :stop]
  port [:i_ifu_addr_drop_reg, :dout] => :i_ifu_addr_drop_reg_dout
  port [:i_ifu_addr_drop_reg, :scan_out] => :i_ifu_addr_drop_reg_scanout

  instance :i_mmu_addr_drop_reg, GktIpdDpMsffMacroStack66cWidth66
  port :i_mmu_addr_drop_reg_din => [:i_mmu_addr_drop_reg, :din]
  port :l2clk => [:i_mmu_addr_drop_reg, :clk]
  port :i_mmu_addr_drop_reg_en => [:i_mmu_addr_drop_reg, :en]
  port :se => [:i_mmu_addr_drop_reg, :se]
  port :i_mmu_addr_drop_reg_scanin => [:i_mmu_addr_drop_reg, :scan_in]
  port :siclk => [:i_mmu_addr_drop_reg, :siclk]
  port :soclk => [:i_mmu_addr_drop_reg, :soclk]
  port :pce_ov => [:i_mmu_addr_drop_reg, :pce_ov]
  port :stop => [:i_mmu_addr_drop_reg, :stop]
  port [:i_mmu_addr_drop_reg, :dout] => :i_mmu_addr_drop_reg_dout
  port [:i_mmu_addr_drop_reg, :scan_out] => :i_mmu_addr_drop_reg_scanout

  instance :i_lsu_addr_drop_reg, GktIpdDpMsffMacroStack66cWidth66
  port :i_lsu_addr_drop_reg_din => [:i_lsu_addr_drop_reg, :din]
  port :l2clk => [:i_lsu_addr_drop_reg, :clk]
  port :i_lsu_addr_drop_reg_en => [:i_lsu_addr_drop_reg, :en]
  port :se => [:i_lsu_addr_drop_reg, :se]
  port :i_lsu_addr_drop_reg_scanin => [:i_lsu_addr_drop_reg, :scan_in]
  port :siclk => [:i_lsu_addr_drop_reg, :siclk]
  port :soclk => [:i_lsu_addr_drop_reg, :soclk]
  port :pce_ov => [:i_lsu_addr_drop_reg, :pce_ov]
  port :stop => [:i_lsu_addr_drop_reg, :stop]
  port [:i_lsu_addr_drop_reg, :dout] => :i_lsu_addr_drop_reg_dout
  port [:i_lsu_addr_drop_reg, :scan_out] => :i_lsu_addr_drop_reg_scanout

  instance :i_spu_addr_drop_reg, GktIpdDpMsffMacroStack66cWidth66
  port :i_spu_addr_drop_reg_din => [:i_spu_addr_drop_reg, :din]
  port :l2clk => [:i_spu_addr_drop_reg, :clk]
  port :i_spu_addr_drop_reg_en => [:i_spu_addr_drop_reg, :en]
  port :se => [:i_spu_addr_drop_reg, :se]
  port :i_spu_addr_drop_reg_scanin => [:i_spu_addr_drop_reg, :scan_in]
  port :siclk => [:i_spu_addr_drop_reg, :siclk]
  port :soclk => [:i_spu_addr_drop_reg, :soclk]
  port :pce_ov => [:i_spu_addr_drop_reg, :pce_ov]
  port :stop => [:i_spu_addr_drop_reg, :stop]
  port [:i_spu_addr_drop_reg, :dout] => :i_spu_addr_drop_reg_dout
  port [:i_spu_addr_drop_reg, :scan_out] => :i_spu_addr_drop_reg_scanout

  instance :i_lsu_data_drop_reg, GktIpdDpMsffMacroStack64cWidth64
  port :ipd_data_l1 => [:i_lsu_data_drop_reg, :din]
  port :l2clk => [:i_lsu_data_drop_reg, :clk]
  port :i_lsu_data_drop_reg_en => [:i_lsu_data_drop_reg, :en]
  port :se => [:i_lsu_data_drop_reg, :se]
  port :i_lsu_data_drop_reg_scanin => [:i_lsu_data_drop_reg, :scan_in]
  port :siclk => [:i_lsu_data_drop_reg, :siclk]
  port :soclk => [:i_lsu_data_drop_reg, :soclk]
  port :pce_ov => [:i_lsu_data_drop_reg, :pce_ov]
  port :stop => [:i_lsu_data_drop_reg, :stop]
  port [:i_lsu_data_drop_reg, :dout] => :i_lsu_data_drop_reg_dout
  port [:i_lsu_data_drop_reg, :scan_out] => :i_lsu_data_drop_reg_scanout

  instance :i_spu_data_drop_reg, GktIpdDpMsffMacroStack64cWidth64
  port :ipd_data_l1 => [:i_spu_data_drop_reg, :din]
  port :l2clk => [:i_spu_data_drop_reg, :clk]
  port :i_spu_data_drop_reg_en => [:i_spu_data_drop_reg, :en]
  port :se => [:i_spu_data_drop_reg, :se]
  port :i_spu_data_drop_reg_scanin => [:i_spu_data_drop_reg, :scan_in]
  port :siclk => [:i_spu_data_drop_reg, :siclk]
  port :soclk => [:i_spu_data_drop_reg, :soclk]
  port :pce_ov => [:i_spu_data_drop_reg, :pce_ov]
  port :stop => [:i_spu_data_drop_reg, :stop]
  port [:i_spu_data_drop_reg, :dout] => :i_spu_data_drop_reg_dout
  port [:i_spu_data_drop_reg, :scan_out] => :i_spu_data_drop_reg_scanout

  instance :i_l1_addr_mux, GktIpdDpMuxMacroMuxAonpePorts8Stack66cWidth66
  port :i_l1_addr_mux_din0 => [:i_l1_addr_mux, :din0]
  port :ipc_sel_ndrop_ifu_l1 => [:i_l1_addr_mux, :sel0]
  port :i_l1_addr_mux_din1 => [:i_l1_addr_mux, :din1]
  port :ipc_sel_ndrop_mmu_l1 => [:i_l1_addr_mux, :sel1]
  port :i_l1_addr_mux_din2 => [:i_l1_addr_mux, :din2]
  port :ipc_sel_ndrop_lsu_l1 => [:i_l1_addr_mux, :sel2]
  port :i_l1_addr_mux_din3 => [:i_l1_addr_mux, :din3]
  port :ipc_sel_ndrop_spu_l1 => [:i_l1_addr_mux, :sel3]
  port :i_l1_addr_mux_din4 => [:i_l1_addr_mux, :din4]
  port :ipc_sel_drop_ifu_l1 => [:i_l1_addr_mux, :sel4]
  port :i_l1_addr_mux_din5 => [:i_l1_addr_mux, :din5]
  port :ipc_sel_drop_mmu_l1 => [:i_l1_addr_mux, :sel5]
  port :i_l1_addr_mux_din6 => [:i_l1_addr_mux, :din6]
  port :ipc_sel_drop_lsu_l1 => [:i_l1_addr_mux, :sel6]
  port :i_l1_addr_mux_din7 => [:i_l1_addr_mux, :din7]
  port :ipc_sel_drop_spu_l1 => [:i_l1_addr_mux, :sel7]
  port [:i_l1_addr_mux, :dout] => :i_l1_addr_mux_dout

  instance :i_l1_addr_buf, GktIpdDpBuffMacroStack66cWidth40
  port :ipd_addr_l1_prebuf => [:i_l1_addr_buf, :din]
  port [:i_l1_addr_buf, :dout] => :i_l1_addr_buf_dout

  instance :i_hash_en_ff2, GktIpdDpMsffMacroStack64cWidth1
  port :idx_hash_en_ff => [:i_hash_en_ff2, :din]
  port :l2clk => [:i_hash_en_ff2, :clk]
  port :i_hash_en_ff2_en => [:i_hash_en_ff2, :en]
  port :se => [:i_hash_en_ff2, :se]
  port :i_hash_en_ff2_scanin => [:i_hash_en_ff2, :scan_in]
  port :siclk => [:i_hash_en_ff2, :siclk]
  port :soclk => [:i_hash_en_ff2, :soclk]
  port :pce_ov => [:i_hash_en_ff2, :pce_ov]
  port :stop => [:i_hash_en_ff2, :stop]
  port [:i_hash_en_ff2, :dout] => :idx_hash_en_ff2
  port [:i_hash_en_ff2, :scan_out] => :i_hash_en_ff2_scanout

  instance :i_hash_en_inv, GktIpdDpInvMacroStack64cWidth1
  port :idx_hash_en_ff2 => [:i_hash_en_inv, :din]
  port [:i_hash_en_inv, :dout] => :idx_hash_en_

  instance :i_enable_hash_nor, GktIpdDpNorMacroStack66cWidth1
  port :i_enable_hash_nor_din0 => [:i_enable_hash_nor, :din0]
  port :idx_hash_en_ => [:i_enable_hash_nor, :din1]
  port [:i_enable_hash_nor, :dout] => :enable_hash

  instance :i_l1_hash_xor, GktIpdDpXorMacroPorts2Stack66cWidth7
  port :i_l1_hash_xor_din0 => [:i_l1_hash_xor, :din0]
  port :i_l1_hash_xor_din1 => [:i_l1_hash_xor, :din1]
  port [:i_l1_hash_xor, :dout] => :i_l1_hash_xor_dout

  instance :i_l1_hash_mux, GktIpdDpMuxMacroMuxAopePorts2Stack66cWidth7
  port :ipd_addr_hashed_l1 => [:i_l1_hash_mux, :din0]
  port :i_l1_hash_mux_din1 => [:i_l1_hash_mux, :din1]
  port :enable_hash => [:i_l1_hash_mux, :sel0]
  port [:i_l1_hash_mux, :dout] => :i_l1_hash_mux_dout

  instance :i_l1_data_mux, GktIpdDpMuxMacroMuxAonpePorts4Stack64cWidth64
  port :v0_lsu_data => [:i_l1_data_mux, :din0]
  port :ipc_sel_ndrop_lsu_l1 => [:i_l1_data_mux, :sel0]
  port :v0_spu_data => [:i_l1_data_mux, :din1]
  port :ipc_sel_ndrop_spu_l1 => [:i_l1_data_mux, :sel1]
  port :drop_lsu_data => [:i_l1_data_mux, :din2]
  port :ipc_sel_drop_lsu_l1 => [:i_l1_data_mux, :sel2]
  port :drop_spu_data => [:i_l1_data_mux, :din3]
  port :ipc_sel_drop_spu_l1 => [:i_l1_data_mux, :sel3]
  port [:i_l1_data_mux, :dout] => :i_l1_data_mux_dout

  instance :i_pcx_addr_pa_reg, GktIpdDpMsffMacroDmsff8xStack66cWidth66
  port :i_pcx_addr_pa_reg_din => [:i_pcx_addr_pa_reg, :din]
  port :l2clk => [:i_pcx_addr_pa_reg, :clk]
  port :ipc_pq_clken => [:i_pcx_addr_pa_reg, :en]
  port :se => [:i_pcx_addr_pa_reg, :se]
  port :i_pcx_addr_pa_reg_scanin => [:i_pcx_addr_pa_reg, :scan_in]
  port :siclk => [:i_pcx_addr_pa_reg, :siclk]
  port :soclk => [:i_pcx_addr_pa_reg, :soclk]
  port :pce_ov => [:i_pcx_addr_pa_reg, :pce_ov]
  port :stop => [:i_pcx_addr_pa_reg, :stop]
  port [:i_pcx_addr_pa_reg, :dout] => :i_pcx_addr_pa_reg_dout
  port [:i_pcx_addr_pa_reg, :scan_out] => :i_pcx_addr_pa_reg_scanout

  instance :i_pcx_addr_buf, GktIpdDpBuffMacroDbuff32xRep1Stack66cWidth66
  port :i_pcx_addr_buf_din => [:i_pcx_addr_buf, :din]
  port [:i_pcx_addr_buf, :dout] => :i_pcx_addr_buf_dout

  instance :i_optype_buf, GktIpdDpBuffMacroStackNoneWidth9
  port :i_optype_buf_din => [:i_optype_buf, :din]
  port [:i_optype_buf, :dout] => :i_optype_buf_dout

  instance :i_pcx_data_pa_reg, GktIpdDpMsffMacroDmsff8xStack64cWidth64
  port :ipd_data_l1 => [:i_pcx_data_pa_reg, :din]
  port :l2clk => [:i_pcx_data_pa_reg, :clk]
  port :ipc_pq_clken => [:i_pcx_data_pa_reg, :en]
  port :se => [:i_pcx_data_pa_reg, :se]
  port :i_pcx_data_pa_reg_scanin => [:i_pcx_data_pa_reg, :scan_in]
  port :siclk => [:i_pcx_data_pa_reg, :siclk]
  port :soclk => [:i_pcx_data_pa_reg, :soclk]
  port :pce_ov => [:i_pcx_data_pa_reg, :pce_ov]
  port :stop => [:i_pcx_data_pa_reg, :stop]
  port [:i_pcx_data_pa_reg, :dout] => :i_pcx_data_pa_reg_dout
  port [:i_pcx_data_pa_reg, :scan_out] => :i_pcx_data_pa_reg_scanout

  instance :i_pcx_data_buf, GktIpdDpBuffMacroDbuff32xRep1Stack64cWidth64
  port :pcx_data_pa => [:i_pcx_data_buf, :din]
  port [:i_pcx_data_buf, :dout] => :i_pcx_data_buf_dout

  behavior do
    stop <= lit(0, width: 1)
    mmu_l15_addr1 <= cat(mmu_l15_addr, lit(0, width: 4))
    lsu_l15_cpkt1 <= lsu_l15_cpkt
    spu_l15_cpkt1 <= cat(
      spu_l15_valid, lit(2, width: 4), spu_l15_cpkt[4], lit(1, width: 1), cpuid, spu_l15_cpkt[2..0],
      lit(0, width: 2), spu_l15_cpkt[3], lit(0, width: 2), spu_l15_cpkt[12..5]
    )
    spu_l15_addr1 <= cat(lit(0, width: 1), spu_l15_addr, lit(0, width: 3))
    mmu_l15_cpkt1 <= cat(
      mmu_l15_valid, lit(8, width: 5), lit(1, width: 1), cpuid, mmu_l15_cpkt[2..0], lit(0, width: 3),
      mmu_l15_cpkt[4..3], lit(0, width: 8)
    )
    ifu_l15_cpkt1 <= cat(
      ifu_l15_valid, lit(16, width: 5), ifu_l15_cpkt[7], cpuid, ifu_l15_cpkt[2..0], ifu_l15_cpkt[6],
      lit(0, width: 1), ifu_l15_cpkt[5..3], lit(0, width: 8)
    )
    cpx_cpkt <= cat(i_cpx_cpkt_reg_dout[17..12], lit(0, width: 1), i_cpx_cpkt_reg_dout[11..0])
    cpuid_reg_scanin <= scan_in
    i_ncu_reg_scanin <= cpuid_reg_scanout
    i_cpx_data1lo_reg_scanin <= i_ncu_reg_scanout
    i_cpx_data1hi_reg_scanin <= i_cpx_data1lo_reg_scanout
    i_cpx_cpkt_reg_scanin <= i_cpx_data1hi_reg_scanout
    i_req_li_reg_scanin <= i_cpx_cpkt_reg_scanout
    i_ifu_addr_v1_muxreg_scanin <= i_req_li_reg_scanout
    i_ifu_addr_v0_muxreg_scanin <= i_ifu_addr_v1_muxreg_scanout
    i_mmu_addr_v1_muxreg_scanin <= i_ifu_addr_v0_muxreg_scanout
    i_mmu_addr_v0_muxreg_scanin <= i_mmu_addr_v1_muxreg_scanout
    i_lsu_addr_v1_muxreg_scanin <= i_mmu_addr_v0_muxreg_scanout
    i_lsu_addr_v0_muxreg_scanin <= i_lsu_addr_v1_muxreg_scanout
    i_lsu_data_v1_muxreg_scanin <= i_lsu_addr_v0_muxreg_scanout
    i_lsu_data_v0_muxreg_scanin <= i_lsu_data_v1_muxreg_scanout
    i_spu_addr_v1_muxreg_scanin <= i_lsu_data_v0_muxreg_scanout
    i_spu_addr_v0_muxreg_scanin <= i_spu_addr_v1_muxreg_scanout
    i_spu_data_v1_muxreg_scanin <= i_spu_addr_v0_muxreg_scanout
    i_spu_data_v0_muxreg_scanin <= i_spu_data_v1_muxreg_scanout
    i_ifu_addr_drop_reg_scanin <= i_spu_data_v0_muxreg_scanout
    i_mmu_addr_drop_reg_scanin <= i_ifu_addr_drop_reg_scanout
    i_lsu_addr_drop_reg_scanin <= i_mmu_addr_drop_reg_scanout
    i_spu_addr_drop_reg_scanin <= i_lsu_addr_drop_reg_scanout
    i_lsu_data_drop_reg_scanin <= i_spu_addr_drop_reg_scanout
    i_spu_data_drop_reg_scanin <= i_lsu_data_drop_reg_scanout
    i_hash_en_ff2_scanin <= i_spu_data_drop_reg_scanout
    i_pcx_addr_pa_reg_scanin <= i_hash_en_ff2_scanout
    i_pcx_data_pa_reg_scanin <= i_pcx_addr_pa_reg_scanout
    scan_out <= i_pcx_data_pa_reg_scanout
    cpuid_reg_en <= lit(1, width: 1)
    cpuid <= cpuid_reg_dout
    pcx_spc_grant_px_buf <= isolate_grant_buf_dout
    isolate_ncu_buf_din <= cat(ncu_spc_l2_idx_hash_en, ncu_spc_pm, ncu_spc_ba01, ncu_spc_ba23, ncu_spc_ba45, ncu_spc_ba67)
    ncu_spc_ba67_buf <= isolate_ncu_buf_dout[0]
    ncu_spc_ba45_buf <= isolate_ncu_buf_dout[1]
    ncu_spc_ba23_buf <= isolate_ncu_buf_dout[2]
    ncu_spc_ba01_buf <= isolate_ncu_buf_dout[3]
    ncu_spc_pm_buf <= isolate_ncu_buf_dout[4]
    ncu_spc_l2_idx_hash_en_buf <= isolate_ncu_buf_dout[5]
    i_ncu_reg_din <= cat(
      ncu_spc_l2_idx_hash_en_buf, ncu_spc_pm_buf, ncu_spc_ba01_buf, ncu_spc_ba23_buf,
      ncu_spc_ba45_buf, ncu_spc_ba67_buf
    )
    ncu_ba67_ff <= i_ncu_reg_dout[0]
    ncu_ba45_ff <= i_ncu_reg_dout[1]
    ncu_ba23_ff <= i_ncu_reg_dout[2]
    ncu_ba01_ff <= i_ncu_reg_dout[3]
    ncu_pm_ff <= i_ncu_reg_dout[4]
    idx_hash_en_ff <= i_ncu_reg_dout[5]
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    gkt_lsu_datalo_rep0_din <= cpx_spc_data_cx[63..0]
    i_cpx_data1lo_reg_din <= gkt_lsu_datalo_rep0_dout
    i_cpx_data1lo_reg_en <= lit(1, width: 1)
    i_buf_data1lo_spc_din <= i_cpx_data1lo_reg_dout
    gkt_lsu_datahi_rep0_din <= cpx_spc_data_cx[127..64]
    i_cpx_data1hi_reg_din <= gkt_lsu_datahi_rep0_dout
    i_cpx_data1hi_reg_en <= lit(1, width: 1)
    i_buf_data1hi_spc_din <= i_cpx_data1hi_reg_dout
    gkt_lsu_cpkt_rep0_din <= cpx_spc_data_cx[145..128]
    i_cpx_cpkt_reg_din <= gkt_lsu_cpkt_rep0_dout
    i_cpx_cpkt_reg_en <= lit(1, width: 1)
    i_buf_cpkt_spc_din <= cat(cpx_cpkt[18], cpx_cpkt)
    l15_spc_cpkt <= i_buf_cpkt_spc_dout[17..0]
    l15_mmu_valid <= i_buf_cpkt_spc_dout[18]
    l15_spu_valid <= i_buf_cpkt_spc_dout[19]
    i_req_li_reg_din <= cat(slow_cmp_sync_en, ipc_op_req_li, ipc_atm_req_li)
    i_req_li_reg_en <= lit(1, width: 1)
    atm_req <= i_req_li_reg_dout[8..0]
    op_req <= i_req_li_reg_dout[17..9]
    slow_cmp_sync_en_ff <= i_req_li_reg_dout[18]
    i_pcx_req_nand_w9_din1 <= core_isolate_.replicate(9)
    pcx_req_pq_ <= i_pcx_req_nand_w9_dout
    spc_pcx_req_pq <= i_pcx_req_inv_w9_dout
    i_atm_nand_din1 <= core_isolate_.replicate(9)
    pcx_atm_pq_ <= i_atm_nand_dout
    spc_pcx_atm_pq <= i_pcx_atm_inv_w9_dout
    i_ifu_addr_v1_muxreg_din0 <= cat(ifu_l15_cpkt1, ifu_l15_addr)
    i_ifu_addr_v1_muxreg_din1 <= cat(v1_ifu_cpkt, v1_ifu_addr)
    i_ifu_addr_v1_muxreg_en <= lit(1, width: 1)
    v1_ifu_addr <= i_ifu_addr_v1_muxreg_dout[39..0]
    v1_ifu_cpkt <= i_ifu_addr_v1_muxreg_dout[65..40]
    i_ifu_addr_v0_muxreg_din0 <= cat(ifu_l15_cpkt1, ifu_l15_addr)
    i_ifu_addr_v0_muxreg_din1 <= cat(v1_ifu_cpkt, v1_ifu_addr)
    i_ifu_addr_v0_muxreg_din2 <= cat(v0_ifu_cpkt, v0_ifu_addr)
    i_ifu_addr_v0_muxreg_en <= lit(1, width: 1)
    v0_ifu_addr <= i_ifu_addr_v0_muxreg_dout[39..0]
    v0_ifu_cpkt <= i_ifu_addr_v0_muxreg_dout[65..40]
    i_mmu_addr_v1_muxreg_din0 <= cat(mmu_l15_cpkt1, mmu_l15_addr1)
    i_mmu_addr_v1_muxreg_din1 <= cat(v1_mmu_cpkt, v1_mmu_addr)
    i_mmu_addr_v1_muxreg_en <= lit(1, width: 1)
    v1_mmu_addr <= i_mmu_addr_v1_muxreg_dout[39..0]
    v1_mmu_cpkt <= i_mmu_addr_v1_muxreg_dout[65..40]
    i_mmu_addr_v0_muxreg_din0 <= cat(mmu_l15_cpkt1, mmu_l15_addr1)
    i_mmu_addr_v0_muxreg_din1 <= cat(v1_mmu_cpkt, v1_mmu_addr)
    i_mmu_addr_v0_muxreg_din2 <= cat(v0_mmu_cpkt, v0_mmu_addr)
    i_mmu_addr_v0_muxreg_en <= lit(1, width: 1)
    v0_mmu_addr <= i_mmu_addr_v0_muxreg_dout[39..0]
    v0_mmu_cpkt <= i_mmu_addr_v0_muxreg_dout[65..40]
    i_lsu_addr_v1_muxreg_din0 <= cat(lsu_l15_cpkt1, lsu_l15_addr)
    i_lsu_addr_v1_muxreg_din1 <= cat(v1_lsu_cpkt, v1_lsu_addr)
    i_lsu_addr_v1_muxreg_en <= lit(1, width: 1)
    v1_lsu_addr <= i_lsu_addr_v1_muxreg_dout[39..0]
    v1_lsu_cpkt <= i_lsu_addr_v1_muxreg_dout[65..40]
    i_lsu_addr_v0_muxreg_din0 <= cat(lsu_l15_cpkt1, lsu_l15_addr)
    i_lsu_addr_v0_muxreg_din1 <= cat(v1_lsu_cpkt, v1_lsu_addr)
    i_lsu_addr_v0_muxreg_din2 <= cat(v0_lsu_cpkt, v0_lsu_addr)
    i_lsu_addr_v0_muxreg_en <= lit(1, width: 1)
    v0_lsu_addr <= i_lsu_addr_v0_muxreg_dout[39..0]
    v0_lsu_cpkt <= i_lsu_addr_v0_muxreg_dout[65..40]
    i_lsu_data_v1_muxreg_en <= lit(1, width: 1)
    v1_lsu_data <= i_lsu_data_v1_muxreg_dout
    i_lsu_data_v0_muxreg_en <= lit(1, width: 1)
    v0_lsu_data <= i_lsu_data_v0_muxreg_dout
    i_spu_addr_v1_muxreg_din0 <= cat(spu_l15_cpkt1, spu_l15_addr1)
    i_spu_addr_v1_muxreg_din1 <= cat(v1_spu_cpkt, v1_spu_addr)
    i_spu_addr_v1_muxreg_en <= lit(1, width: 1)
    v1_spu_addr <= i_spu_addr_v1_muxreg_dout[39..0]
    v1_spu_cpkt <= i_spu_addr_v1_muxreg_dout[65..40]
    i_spu_addr_v0_muxreg_din0 <= cat(spu_l15_cpkt1, spu_l15_addr1)
    i_spu_addr_v0_muxreg_din1 <= cat(v1_spu_cpkt, v1_spu_addr)
    i_spu_addr_v0_muxreg_din2 <= cat(v0_spu_cpkt, v0_spu_addr)
    i_spu_addr_v0_muxreg_en <= lit(1, width: 1)
    v0_spu_addr <= i_spu_addr_v0_muxreg_dout[39..0]
    v0_spu_cpkt <= i_spu_addr_v0_muxreg_dout[65..40]
    i_spu_data_v1_muxreg_en <= lit(1, width: 1)
    v1_spu_data <= i_spu_data_v1_muxreg_dout
    i_spu_data_v0_muxreg_en <= lit(1, width: 1)
    v0_spu_data <= i_spu_data_v0_muxreg_dout
    i_ifu_addr_drop_reg_din <= cat(ipd_cpkt_l1, ipd_addr_l1)
    i_ifu_addr_drop_reg_en <= ipc_dropreg_wen[0]
    drop_ifu_addr <= i_ifu_addr_drop_reg_dout[39..0]
    drop_ifu_cpkt <= i_ifu_addr_drop_reg_dout[65..40]
    i_mmu_addr_drop_reg_din <= cat(ipd_cpkt_l1, ipd_addr_l1)
    i_mmu_addr_drop_reg_en <= ipc_dropreg_wen[1]
    drop_mmu_addr <= i_mmu_addr_drop_reg_dout[39..0]
    drop_mmu_cpkt <= i_mmu_addr_drop_reg_dout[65..40]
    i_lsu_addr_drop_reg_din <= cat(ipd_cpkt_l1, ipd_addr_l1)
    i_lsu_addr_drop_reg_en <= ipc_dropreg_wen[2]
    drop_lsu_addr <= i_lsu_addr_drop_reg_dout[39..0]
    drop_lsu_cpkt <= i_lsu_addr_drop_reg_dout[65..40]
    i_spu_addr_drop_reg_din <= cat(ipd_cpkt_l1, ipd_addr_l1)
    i_spu_addr_drop_reg_en <= ipc_dropreg_wen[3]
    drop_spu_addr <= i_spu_addr_drop_reg_dout[39..0]
    drop_spu_cpkt <= i_spu_addr_drop_reg_dout[65..40]
    i_lsu_data_drop_reg_en <= ipc_dropreg_wen[2]
    drop_lsu_data <= i_lsu_data_drop_reg_dout
    i_spu_data_drop_reg_en <= ipc_dropreg_wen[3]
    drop_spu_data <= i_spu_data_drop_reg_dout
    i_l1_addr_mux_din0 <= cat(v0_ifu_cpkt, v0_ifu_addr)
    i_l1_addr_mux_din1 <= cat(v0_mmu_cpkt, v0_mmu_addr)
    i_l1_addr_mux_din2 <= cat(v0_lsu_cpkt, v0_lsu_addr)
    i_l1_addr_mux_din3 <= cat(v0_spu_cpkt, v0_spu_addr)
    i_l1_addr_mux_din4 <= cat(drop_ifu_cpkt, drop_ifu_addr)
    i_l1_addr_mux_din5 <= cat(drop_mmu_cpkt, drop_mmu_addr)
    i_l1_addr_mux_din6 <= cat(drop_lsu_cpkt, drop_lsu_addr)
    i_l1_addr_mux_din7 <= cat(drop_spu_cpkt, drop_spu_addr)
    ipd_addr_l1_prebuf <= i_l1_addr_mux_dout[39..0]
    ipd_cpkt_l1 <= i_l1_addr_mux_dout[65..40]
    ipd_addr_l1 <= i_l1_addr_buf_dout
    i_hash_en_ff2_en <= lit(1, width: 1)
    i_enable_hash_nor_din0 <= ipd_addr_l1[39]
    i_l1_hash_xor_din0 <= cat(ipd_addr_l1[32..28], ipd_addr_l1[19..18])
    i_l1_hash_xor_din1 <= cat(ipd_addr_l1[17..13], ipd_addr_l1[12..11])
    ipd_addr_hashed_l1 <= i_l1_hash_xor_dout
    i_l1_hash_mux_din1 <= ipd_addr_l1[17..11]
    ipd_addr_out_l1 <= i_l1_hash_mux_dout
    ipd_data_l1 <= i_l1_data_mux_dout
    i_pcx_addr_pa_reg_din <= cat(ipd_cpkt_l1, ipd_addr_l1[39..18], ipd_addr_out_l1, ipd_addr_l1[10..0])
    pcx_addr_pa <= i_pcx_addr_pa_reg_dout[39..0]
    pcx_cpkt_pa <= i_pcx_addr_pa_reg_dout[65..40]
    i_pcx_addr_buf_din <= cat(pcx_cpkt_pa, pcx_addr_pa)
    i_optype_buf_din <= cat(pcx_cpkt_pa[10], pcx_cpkt_pa[24..20], pcx_cpkt_pa[15..13])
    ipd_optype <= i_optype_buf_dout
    pcx_data_pa <= i_pcx_data_pa_reg_dout
    cpx_spc_data_cx_rep0 <= cat(gkt_lsu_cpkt_rep0_dout, gkt_lsu_datahi_rep0_dout, gkt_lsu_datalo_rep0_dout)
    l15_spc_data <= cat(i_cpx_cpkt_reg_dout, i_cpx_data1hi_reg_dout, i_cpx_data1lo_reg_dout)
    l15_spc_data1 <= cat(i_buf_data1hi_spc_dout, i_buf_data1lo_spc_dout)
    spc_pcx_data_pa <= cat(i_pcx_addr_buf_dout, i_pcx_data_buf_dout)
  end
end
