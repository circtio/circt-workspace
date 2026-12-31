# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_itd_dp.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_itd_dp.v:35 (fixed configuration)
class IfuFtuItdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_itd_dp"
  end

  input :tcu_scan_en
  input :tcu_muxtest
  input :tcu_dectest
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :default_pid, width: 3
  input :default_r
  input :default_context_0, width: 13
  input :default_context_1, width: 13
  input :write_context_0, width: 14
  input :write_context_1, width: 14
  input :itc_sel_trap_pc_0
  input :itc_sel_trap_pc_1
  input :itc_sel_demap_tag_d
  input :itc_sel_demap_tag_c0
  input :itc_sel_demap_tag_c1
  input :itc_sel_write_tag
  input :itc_sel_default
  input :itc_sel_write_tag_indexed
  input :itc_tag_error_inj
  input :itc_data_error_inj
  input :ifu_agd_pc_bf, width: 35
  input :tlu_trap_pc_0, width: 48
  input :tlu_trap_pc_1, width: 48
  input :mmu_index, width: 7
  input :ftp_thr0_pid_data, width: 3
  input :ftp_thr1_pid_data, width: 3
  input :ftp_thr2_pid_data, width: 3
  input :ftp_thr3_pid_data, width: 3
  input :ftp_thr4_pid_data, width: 3
  input :ftp_thr5_pid_data, width: 3
  input :ftp_thr6_pid_data, width: 3
  input :ftp_thr7_pid_data, width: 3
  input :asi_addr_bf, width: 6
  input :mbi_addr, width: 6
  input :mbi_wdata, width: 8
  input :mbi_run
  input :mbi_cambist_run
  input :mbi_cambist_shift
  input :mbi_init_to_zero
  input :itc_sel_mbist
  input :itc_write_next
  output :scan_out
  output :itd_tag, width: 69
  output :itd_data, width: 38
  output :itd_index_valid_in
  output :itd_rw_index, width: 6
  output :itd_prty_256m
  output :itd_prty_4m
  output :itd_prty_64k
  output :itd_prty_8k
  output :itd_prty_ctxt0
  output :itd_prty_ctxt1

  wire :stop
  wire :en
  wire :test
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :tlu_tte, width: 55
  wire :tte0_lat_scanin
  wire :tte0_lat_scanout
  wire :init_or_shift
  wire :tte0, width: 55
  wire :init_or_shift_bf
  wire :tte1_lat_scanin
  wire :tte1_lat_scanout
  wire :tte1, width: 55
  wire :not_init_and_run
  wire :not_init_nor_run
  wire :tte2, width: 55
  wire :not_init_and_run_bf
  wire :not_init_nor_run_bf
  wire :partition_id1_to_buf, width: 3
  wire :partition_id1, width: 3
  wire :tag_to_demap_d, width: 69
  wire :tag_to_demap_c0, width: 69
  wire :write_context_0_ff, width: 13
  wire :tag_to_demap_c1, width: 69
  wire :write_context_1_ff, width: 13
  wire :prty_tte0_ctxt_
  wire :sel_write_tag_c0
  wire :sel_write_tag_c1
  wire :context_to_write_in, width: 14
  wire :tag_to_write, width: 69
  wire :context_to_write, width: 14
  wire :partition_id2, width: 3
  wire :context_to_write_prty
  wire :mask_va_27_22_
  wire :mask_va_21_16_
  wire :mask_va_15_13_
  wire :mask_context_
  wire :masked_va, width: 15
  wire :masked_ctxt_parity
  wire :access_tag_f, width: 69
  wire :wrdata_sel
  wire :tag_for_parity, width: 39
  wire :mux_masked_ctxt_parity
  wire :tag_parity_unmasked
  wire :tag_parity_masked
  wire :tag_parity
  wire :mbist_wdata_bf, width: 8
  wire :mbist_run
  wire :tag_parity_out
  wire :prty_256m
  wire :prty_8k_lower
  wire :prty_va_27_22
  wire :prty_4m
  wire :prty_va_27_16
  wire :prty_64k
  wire :prty_8k
  wire :prty_ctxt0
  wire :prty_ctxt1
  wire :access_tag_in, width: 69
  wire :access_tag_reg_scanin
  wire :access_tag_reg_scanout
  wire :access_tag_reg0_scanin
  wire :access_tag_reg0_scanout
  wire :write_context_0_reg_scanin
  wire :write_context_0_reg_scanout
  wire :write_context_1_reg_scanin
  wire :write_context_1_reg_scanout
  wire :context_to_write_reg_scanin
  wire :context_to_write_reg_scanout
  wire :tte2_lat_scanin
  wire :tte2_lat_scanout
  wire :tte2_out, width: 53
  wire :atm_unused, width: 4
  wire :tte2_unused, width: 7
  wire :tte1_unused
  wire :mbist_wdata, width: 69
  wire :mbist_wdata_dup, width: 8
  wire :data_mbist_wdata, width: 38
  wire :mbist_camdata, width: 69
  wire :mbist_camdata_shift, width: 69
  wire :bist_wdata, width: 69
  wire :itd_tag_to_buf, width: 69
  wire :mbist_index, width: 6
  wire :itd_rw_index_to_buf, width: 6
  wire :mbist_in_reg_scanin
  wire :mbist_in_reg_scanout
  wire :mbist_index_to_buf, width: 6
  wire :mbist_wdata_to_buf, width: 8
  wire :mbist_run_to_buf
  wire :cambist_run_bf
  wire :mbist_in_dup_reg_scanin
  wire :mbist_in_dup_reg_scanout
  wire :tcu_muxtest_rep0
  wire :data_to_write, width: 38
  wire :itd_data_to_buf, width: 37
  wire :data_parity
  wire :data_parity_0
  wire :data_parity_1
  wire :init_or_shift_nor
  wire :itd_demap_control1, width: 2
  wire :demap_control1_0_
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :tte_mux_din0, width: 55
  wire :tte_mux_din1, width: 55
  wire :tte_mux_dout, width: 55
  wire :tte0_lat_din, width: 56
  wire :tte0_lat_dout, width: 56
  wire :tte1_lat_din, width: 59
  wire :tte1_lat_dout, width: 59
  wire :mx_pid1_sel, width: 3
  wire :mx_pid1_dout, width: 3
  wire :mx_pid1_buf_dout, width: 3
  wire :context_to_write_mux_din2, width: 14
  wire :context_to_write_mux_dout, width: 14
  wire :pg_mask_va_din, width: 3
  wire :pg_mask_va_dout, width: 3
  wire :pg_mask_ctxt_din
  wire :mask_tag_din0, width: 16
  wire :mask_tag_din1, width: 16
  wire :mask_tag_dout, width: 16
  wire :parity_mux_din0, width: 40
  wire :parity_mux_din1, width: 40
  wire :parity_mux_dout, width: 40
  wire :tag_pgen0_din, width: 32
  wire :tag_pgen1_din, width: 16
  wire :tag_pmux_din0
  wire :pgen_va_27_22_din, width: 8
  wire :pgen_va_27_16_din, width: 16
  wire :pgen_ctxt0_din, width: 16
  wire :pgen_ctxt1_din, width: 16
  wire :prty_buf_din, width: 6
  wire :prty_buf_dout, width: 6
  wire :pgen_tte0_ctxt_din, width: 16
  wire :access_tag_reg_din, width: 56
  wire :access_tag_reg_en
  wire :access_tag_reg_dout, width: 56
  wire :access_tag_reg0_din, width: 13
  wire :access_tag_reg0_en
  wire :access_tag_reg0_dout, width: 13
  wire :write_context_0_reg_din, width: 13
  wire :write_context_0_reg_en
  wire :write_context_0_reg_dout, width: 13
  wire :write_context_1_reg_din, width: 14
  wire :write_context_1_reg_en
  wire :write_context_1_reg_dout, width: 14
  wire :context_to_write_reg_en
  wire :context_to_write_reg_dout, width: 14
  wire :tte2_lat_din0, width: 53
  wire :tte2_lat_din1, width: 53
  wire :tte2_lat_din2, width: 53
  wire :tte2_lat_en
  wire :tte2_lat_dout, width: 53
  wire :test_data_mux0_din0, width: 56
  wire :test_data_mux0_din1, width: 56
  wire :test_data_mux0_din2, width: 56
  wire :test_data_mux0_dout, width: 56
  wire :test_data_mux1_din0, width: 13
  wire :test_data_mux1_din1, width: 13
  wire :test_data_mux1_din2, width: 13
  wire :test_data_mux1_dout, width: 13
  wire :mx_tag0_d_din0, width: 56
  wire :mx_tag0_d_din1, width: 56
  wire :mx_tag0_d_din2, width: 56
  wire :mx_tag0_d_din3, width: 56
  wire :mx_tag0_d_din4, width: 56
  wire :mx_tag0_d_din5, width: 56
  wire :mx_tag0_d_din6, width: 56
  wire :mx_tag0_d_dout, width: 56
  wire :mx_tag1_d_din0, width: 19
  wire :mx_tag1_d_din1, width: 19
  wire :mx_tag1_d_din2, width: 19
  wire :mx_tag1_d_din3, width: 19
  wire :mx_tag1_d_din4, width: 19
  wire :mx_tag1_d_din5, width: 19
  wire :mx_tag1_d_din6, width: 19
  wire :mx_tag1_d_dout, width: 19
  wire :mbist_in_reg_din, width: 16
  wire :mbist_in_reg_en
  wire :mbist_in_reg_dout, width: 16
  wire :mbist_in_dup_reg_en
  wire :mbist_in_dup_reg_dout, width: 8
  wire :mbist_in_buf_din, width: 15
  wire :mbist_in_buf_dout, width: 15
  wire :mx_itd_data_din0, width: 37
  wire :mx_itd_data_din1, width: 37
  wire :mx_itd_data_din2, width: 37
  wire :mx_itd_data_dout, width: 37
  wire :dprty0_din, width: 32
  wire :dprty1_din, width: 8
  wire :write_tag_c0_and_din1
  wire :write_tag_c1_and_din2
  wire :sel_write_inv_din
  wire :itd_tag_55_0, width: 56
  wire :itd_tag_68_56, width: 13
  wire :tte2_5_0, width: 6
  wire :tte2_27_7, width: 21
  wire :tte2_34_28, width: 7
  wire :tte2_37_36, width: 2
  wire :tte2_44_38, width: 7
  wire :tte2_54_46, width: 9
  wire :masked_va_2_0, width: 3
  wire :masked_va_8_3, width: 6
  wire :masked_va_14_9, width: 6
  wire :itd_tag_to_buf_68_56, width: 13

  instance :test_rep0, IfuFtuItdDpBuffMacroDbuff32xStackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :tte_mux, IfuFtuItdDpMuxMacroMuxAonpePorts2Stack60cWidth55
  port :tte_mux_din0 => [:tte_mux, :din0]
  port :itc_sel_trap_pc_0 => [:tte_mux, :sel0]
  port :tte_mux_din1 => [:tte_mux, :din1]
  port :itc_sel_trap_pc_1 => [:tte_mux, :sel1]
  port [:tte_mux, :dout] => :tte_mux_dout

  instance :tte0_lat, IfuFtuItdDpMsffMacroStack60cWidth56
  port :tte0_lat_din => [:tte0_lat, :din]
  port :l2clk => [:tte0_lat, :clk]
  port :en => [:tte0_lat, :en]
  port :se => [:tte0_lat, :se]
  port :tte0_lat_scanin => [:tte0_lat, :scan_in]
  port :siclk => [:tte0_lat, :siclk]
  port :soclk => [:tte0_lat, :soclk]
  port :pce_ov => [:tte0_lat, :pce_ov]
  port :stop => [:tte0_lat, :stop]
  port [:tte0_lat, :dout] => :tte0_lat_dout
  port [:tte0_lat, :scan_out] => :tte0_lat_scanout

  instance :tte1_lat, IfuFtuItdDpMsffMacroStack60cWidth59
  port :tte1_lat_din => [:tte1_lat, :din]
  port :l2clk => [:tte1_lat, :clk]
  port :en => [:tte1_lat, :en]
  port :se => [:tte1_lat, :se]
  port :tte1_lat_scanin => [:tte1_lat, :scan_in]
  port :siclk => [:tte1_lat, :siclk]
  port :soclk => [:tte1_lat, :soclk]
  port :pce_ov => [:tte1_lat, :pce_ov]
  port :stop => [:tte1_lat, :stop]
  port [:tte1_lat, :dout] => :tte1_lat_dout
  port [:tte1_lat, :scan_out] => :tte1_lat_scanout

  instance :mx_pid1, IfuFtuItdDpMuxMacroMuxAodecPorts8Stack4rWidth3
  port :ftp_thr0_pid_data => [:mx_pid1, :din0]
  port :ftp_thr1_pid_data => [:mx_pid1, :din1]
  port :ftp_thr2_pid_data => [:mx_pid1, :din2]
  port :ftp_thr3_pid_data => [:mx_pid1, :din3]
  port :ftp_thr4_pid_data => [:mx_pid1, :din4]
  port :ftp_thr5_pid_data => [:mx_pid1, :din5]
  port :ftp_thr6_pid_data => [:mx_pid1, :din6]
  port :ftp_thr7_pid_data => [:mx_pid1, :din7]
  port :mx_pid1_sel => [:mx_pid1, :sel]
  port [:mx_pid1, :dout] => :mx_pid1_dout

  instance :mx_pid1_buf, IfuFtuItdDpBuffMacroStack4cWidth3
  port :partition_id1_to_buf => [:mx_pid1_buf, :din]
  port [:mx_pid1_buf, :dout] => :mx_pid1_buf_dout

  instance :context_to_write_mux, IfuFtuItdDpMuxMacroMuxAopePorts3Stack14rWidth14
  port :write_context_0 => [:context_to_write_mux, :din0]
  port :write_context_1 => [:context_to_write_mux, :din1]
  port :context_to_write_mux_din2 => [:context_to_write_mux, :din2]
  port :sel_write_tag_c0 => [:context_to_write_mux, :sel0]
  port :sel_write_tag_c1 => [:context_to_write_mux, :sel1]
  port [:context_to_write_mux, :dout] => :context_to_write_mux_dout

  instance :pg_mask_va, IfuFtuItdDpInvMacroWidth3
  port :pg_mask_va_din => [:pg_mask_va, :din]
  port [:pg_mask_va, :dout] => :pg_mask_va_dout

  instance :pg_mask_ctxt, IfuFtuItdDpInvMacroWidth1
  port :pg_mask_ctxt_din => [:pg_mask_ctxt, :din]
  port [:pg_mask_ctxt, :dout] => :mask_context_

  instance :mask_tag, IfuFtuItdDpAndMacroPorts2Stack16lWidth16
  port :mask_tag_din0 => [:mask_tag, :din0]
  port :mask_tag_din1 => [:mask_tag, :din1]
  port [:mask_tag, :dout] => :mask_tag_dout

  instance :parity_mux, IfuFtuItdDpMuxMacroLeft2MuxPgpePorts2Stack60cWidth40
  port :parity_mux_din0 => [:parity_mux, :din0]
  port :parity_mux_din1 => [:parity_mux, :din1]
  port :wrdata_sel => [:parity_mux, :sel0]
  port [:parity_mux, :dout] => :parity_mux_dout

  instance :tag_pgen0, IfuFtuItdDpPrtyMacroWidth32
  port :tag_pgen0_din => [:tag_pgen0, :din]
  port [:tag_pgen0, :dout] => :tag_parity_unmasked

  instance :tag_pgen1, IfuFtuItdDpPrtyMacroWidth16
  port :tag_pgen1_din => [:tag_pgen1, :din]
  port [:tag_pgen1, :dout] => :tag_parity_masked

  instance :pgen_tag, IfuFtuItdDpXorMacroPorts2Width1
  port :tag_parity_unmasked => [:pgen_tag, :din0]
  port :tag_parity_masked => [:pgen_tag, :din1]
  port [:pgen_tag, :dout] => :tag_parity

  instance :tag_pmux, IfuFtuItdDpMuxMacroMuxPgpePorts2Stack2rWidth1
  port :tag_pmux_din0 => [:tag_pmux, :din0]
  port :tag_parity => [:tag_pmux, :din1]
  port :mbist_run => [:tag_pmux, :sel0]
  port [:tag_pmux, :dout] => :tag_parity_out

  instance :pgen_va_27_22, IfuFtuItdDpPrtyMacroWidth8
  port :pgen_va_27_22_din => [:pgen_va_27_22, :din]
  port [:pgen_va_27_22, :dout] => :prty_va_27_22

  instance :pgen_4m, IfuFtuItdDpXorMacroPorts2Width1
  port :prty_256m => [:pgen_4m, :din0]
  port :prty_va_27_22 => [:pgen_4m, :din1]
  port [:pgen_4m, :dout] => :prty_4m

  instance :pgen_va_27_16, IfuFtuItdDpPrtyMacroWidth16
  port :pgen_va_27_16_din => [:pgen_va_27_16, :din]
  port [:pgen_va_27_16, :dout] => :prty_va_27_16

  instance :pgen_64k, IfuFtuItdDpXorMacroPorts2Width1
  port :prty_256m => [:pgen_64k, :din0]
  port :prty_va_27_16 => [:pgen_64k, :din1]
  port [:pgen_64k, :dout] => :prty_64k

  instance :pgen_8k, IfuFtuItdDpXorMacroPorts2Width1
  port :prty_256m => [:pgen_8k, :din0]
  port :prty_8k_lower => [:pgen_8k, :din1]
  port [:pgen_8k, :dout] => :prty_8k

  instance :pgen_ctxt0, IfuFtuItdDpPrtyMacroWidth16
  port :pgen_ctxt0_din => [:pgen_ctxt0, :din]
  port [:pgen_ctxt0, :dout] => :prty_ctxt0

  instance :pgen_ctxt1, IfuFtuItdDpPrtyMacroWidth16
  port :pgen_ctxt1_din => [:pgen_ctxt1, :din]
  port [:pgen_ctxt1, :dout] => :prty_ctxt1

  instance :prty_buf, IfuFtuItdDpBuffMacroWidth6
  port :prty_buf_din => [:prty_buf, :din]
  port [:prty_buf, :dout] => :prty_buf_dout

  instance :pgen_tte0_ctxt, IfuFtuItdDpPrtyMacroWidth16
  port :pgen_tte0_ctxt_din => [:pgen_tte0_ctxt, :din]
  port [:pgen_tte0_ctxt, :dout] => :prty_tte0_ctxt_

  instance :access_tag_reg, IfuFtuItdDpMsffMacroStack60cWidth56
  port :access_tag_reg_din => [:access_tag_reg, :din]
  port :l2clk => [:access_tag_reg, :clk]
  port :access_tag_reg_en => [:access_tag_reg, :en]
  port :se => [:access_tag_reg, :se]
  port :access_tag_reg_scanin => [:access_tag_reg, :scan_in]
  port :siclk => [:access_tag_reg, :siclk]
  port :soclk => [:access_tag_reg, :soclk]
  port :pce_ov => [:access_tag_reg, :pce_ov]
  port :stop => [:access_tag_reg, :stop]
  port [:access_tag_reg, :dout] => :access_tag_reg_dout
  port [:access_tag_reg, :scan_out] => :access_tag_reg_scanout

  instance :access_tag_reg0, IfuFtuItdDpMsffMacroStack14cWidth13
  port :access_tag_reg0_din => [:access_tag_reg0, :din]
  port :l2clk => [:access_tag_reg0, :clk]
  port :access_tag_reg0_en => [:access_tag_reg0, :en]
  port :se => [:access_tag_reg0, :se]
  port :access_tag_reg0_scanin => [:access_tag_reg0, :scan_in]
  port :siclk => [:access_tag_reg0, :siclk]
  port :soclk => [:access_tag_reg0, :soclk]
  port :pce_ov => [:access_tag_reg0, :pce_ov]
  port :stop => [:access_tag_reg0, :stop]
  port [:access_tag_reg0, :dout] => :access_tag_reg0_dout
  port [:access_tag_reg0, :scan_out] => :access_tag_reg0_scanout

  instance :write_context_0_reg, IfuFtuItdDpMsffMacroStack14cWidth13
  port :write_context_0_reg_din => [:write_context_0_reg, :din]
  port :l2clk => [:write_context_0_reg, :clk]
  port :write_context_0_reg_en => [:write_context_0_reg, :en]
  port :se => [:write_context_0_reg, :se]
  port :write_context_0_reg_scanin => [:write_context_0_reg, :scan_in]
  port :siclk => [:write_context_0_reg, :siclk]
  port :soclk => [:write_context_0_reg, :soclk]
  port :pce_ov => [:write_context_0_reg, :pce_ov]
  port :stop => [:write_context_0_reg, :stop]
  port [:write_context_0_reg, :dout] => :write_context_0_reg_dout
  port [:write_context_0_reg, :scan_out] => :write_context_0_reg_scanout

  instance :write_context_1_reg, IfuFtuItdDpMsffMacroStack14cWidth14
  port :write_context_1_reg_din => [:write_context_1_reg, :din]
  port :l2clk => [:write_context_1_reg, :clk]
  port :write_context_1_reg_en => [:write_context_1_reg, :en]
  port :se => [:write_context_1_reg, :se]
  port :write_context_1_reg_scanin => [:write_context_1_reg, :scan_in]
  port :siclk => [:write_context_1_reg, :siclk]
  port :soclk => [:write_context_1_reg, :soclk]
  port :pce_ov => [:write_context_1_reg, :pce_ov]
  port :stop => [:write_context_1_reg, :stop]
  port [:write_context_1_reg, :dout] => :write_context_1_reg_dout
  port [:write_context_1_reg, :scan_out] => :write_context_1_reg_scanout

  instance :context_to_write_reg, IfuFtuItdDpMsffMacroStack14cWidth14
  port :context_to_write_in => [:context_to_write_reg, :din]
  port :l2clk => [:context_to_write_reg, :clk]
  port :context_to_write_reg_en => [:context_to_write_reg, :en]
  port :se => [:context_to_write_reg, :se]
  port :context_to_write_reg_scanin => [:context_to_write_reg, :scan_in]
  port :siclk => [:context_to_write_reg, :siclk]
  port :soclk => [:context_to_write_reg, :soclk]
  port :pce_ov => [:context_to_write_reg, :pce_ov]
  port :stop => [:context_to_write_reg, :stop]
  port [:context_to_write_reg, :dout] => :context_to_write_reg_dout
  port [:context_to_write_reg, :scan_out] => :context_to_write_reg_scanout

  instance :tte2_lat, IfuFtuItdDpMsffMacroMuxAopePorts3Stack60cWidth53
  port :tte2_lat_din0 => [:tte2_lat, :din0]
  port :tte2_lat_din1 => [:tte2_lat, :din1]
  port :tte2_lat_din2 => [:tte2_lat, :din2]
  port :mbi_init_to_zero => [:tte2_lat, :sel0]
  port :mbi_cambist_shift => [:tte2_lat, :sel1]
  port :l2clk => [:tte2_lat, :clk]
  port :tte2_lat_en => [:tte2_lat, :en]
  port :se => [:tte2_lat, :se]
  port :tte2_lat_scanin => [:tte2_lat, :scan_in]
  port :siclk => [:tte2_lat, :siclk]
  port :soclk => [:tte2_lat, :soclk]
  port :pce_ov => [:tte2_lat, :pce_ov]
  port :stop => [:tte2_lat, :stop]
  port [:tte2_lat, :dout] => :tte2_lat_dout
  port [:tte2_lat, :scan_out] => :tte2_lat_scanout

  instance :test_data_mux0, IfuFtuItdDpMuxMacroDmux6xMuxAonpePorts3Stack58cWidth56
  port :test_data_mux0_din0 => [:test_data_mux0, :din0]
  port :init_or_shift_bf => [:test_data_mux0, :sel0]
  port :test_data_mux0_din1 => [:test_data_mux0, :din1]
  port :not_init_and_run_bf => [:test_data_mux0, :sel1]
  port :test_data_mux0_din2 => [:test_data_mux0, :din2]
  port :not_init_nor_run_bf => [:test_data_mux0, :sel2]
  port [:test_data_mux0, :dout] => :test_data_mux0_dout

  instance :test_data_mux1, IfuFtuItdDpMuxMacroDmux6xMuxAonpePorts3Stack14rWidth13
  port :test_data_mux1_din0 => [:test_data_mux1, :din0]
  port :init_or_shift_bf => [:test_data_mux1, :sel0]
  port :test_data_mux1_din1 => [:test_data_mux1, :din1]
  port :not_init_and_run_bf => [:test_data_mux1, :sel1]
  port :test_data_mux1_din2 => [:test_data_mux1, :din2]
  port :not_init_nor_run_bf => [:test_data_mux1, :sel2]
  port [:test_data_mux1, :dout] => :test_data_mux1_dout

  instance :mx_tag0_d, IfuFtuItdDpMuxMacroDmux8xMuxAonpePorts7Stack58cWidth56
  port :mx_tag0_d_din0 => [:mx_tag0_d, :din0]
  port :itc_sel_demap_tag_d => [:mx_tag0_d, :sel0]
  port :mx_tag0_d_din1 => [:mx_tag0_d, :din1]
  port :itc_sel_demap_tag_c0 => [:mx_tag0_d, :sel1]
  port :mx_tag0_d_din2 => [:mx_tag0_d, :din2]
  port :itc_sel_demap_tag_c1 => [:mx_tag0_d, :sel2]
  port :mx_tag0_d_din3 => [:mx_tag0_d, :din3]
  port :itc_sel_write_tag => [:mx_tag0_d, :sel3]
  port :mx_tag0_d_din4 => [:mx_tag0_d, :din4]
  port :itc_sel_write_tag_indexed => [:mx_tag0_d, :sel4]
  port :mx_tag0_d_din5 => [:mx_tag0_d, :din5]
  port :itc_sel_mbist => [:mx_tag0_d, :sel5]
  port :mx_tag0_d_din6 => [:mx_tag0_d, :din6]
  port :itc_sel_default => [:mx_tag0_d, :sel6]
  port [:mx_tag0_d, :dout] => :mx_tag0_d_dout

  instance :mx_tag1_d, IfuFtuItdDpMuxMacroDmux6xMuxAonpePorts7Stack20rWidth19
  port :mx_tag1_d_din0 => [:mx_tag1_d, :din0]
  port :itc_sel_demap_tag_d => [:mx_tag1_d, :sel0]
  port :mx_tag1_d_din1 => [:mx_tag1_d, :din1]
  port :itc_sel_demap_tag_c0 => [:mx_tag1_d, :sel1]
  port :mx_tag1_d_din2 => [:mx_tag1_d, :din2]
  port :itc_sel_demap_tag_c1 => [:mx_tag1_d, :sel2]
  port :mx_tag1_d_din3 => [:mx_tag1_d, :din3]
  port :itc_sel_write_tag => [:mx_tag1_d, :sel3]
  port :mx_tag1_d_din4 => [:mx_tag1_d, :din4]
  port :itc_sel_write_tag_indexed => [:mx_tag1_d, :sel4]
  port :mx_tag1_d_din5 => [:mx_tag1_d, :din5]
  port :itc_sel_mbist => [:mx_tag1_d, :sel5]
  port :mx_tag1_d_din6 => [:mx_tag1_d, :din6]
  port :itc_sel_default => [:mx_tag1_d, :sel6]
  port [:mx_tag1_d, :dout] => :mx_tag1_d_dout

  instance :mbist_in_reg, IfuFtuItdDpMsffMacroStack16rWidth16
  port :mbist_in_reg_din => [:mbist_in_reg, :din]
  port :l2clk => [:mbist_in_reg, :clk]
  port :mbist_in_reg_en => [:mbist_in_reg, :en]
  port :se => [:mbist_in_reg, :se]
  port :mbist_in_reg_scanin => [:mbist_in_reg, :scan_in]
  port :siclk => [:mbist_in_reg, :siclk]
  port :soclk => [:mbist_in_reg, :soclk]
  port :pce_ov => [:mbist_in_reg, :pce_ov]
  port :stop => [:mbist_in_reg, :stop]
  port [:mbist_in_reg, :dout] => :mbist_in_reg_dout
  port [:mbist_in_reg, :scan_out] => :mbist_in_reg_scanout

  instance :mbist_in_dup_reg, IfuFtuItdDpMsffMacroStack8cWidth8
  port :mbi_wdata => [:mbist_in_dup_reg, :din]
  port :l2clk => [:mbist_in_dup_reg, :clk]
  port :mbist_in_dup_reg_en => [:mbist_in_dup_reg, :en]
  port :se => [:mbist_in_dup_reg, :se]
  port :mbist_in_dup_reg_scanin => [:mbist_in_dup_reg, :scan_in]
  port :siclk => [:mbist_in_dup_reg, :siclk]
  port :soclk => [:mbist_in_dup_reg, :soclk]
  port :pce_ov => [:mbist_in_dup_reg, :pce_ov]
  port :stop => [:mbist_in_dup_reg, :stop]
  port [:mbist_in_dup_reg, :dout] => :mbist_in_dup_reg_dout
  port [:mbist_in_dup_reg, :scan_out] => :mbist_in_dup_reg_scanout

  instance :mbist_in_buf, IfuFtuItdDpBuffMacroStack16rWidth15
  port :mbist_in_buf_din => [:mbist_in_buf, :din]
  port [:mbist_in_buf, :dout] => :mbist_in_buf_dout

  instance :tst_mux_rep0, IfuFtuItdDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:tst_mux_rep0, :din]
  port [:tst_mux_rep0, :dout] => :tcu_muxtest_rep0

  instance :mx_itd_data, IfuFtuItdDpMuxMacroMuxPgpePorts3Stack38cWidth37
  port :mx_itd_data_din0 => [:mx_itd_data, :din0]
  port :mx_itd_data_din1 => [:mx_itd_data, :din1]
  port :mx_itd_data_din2 => [:mx_itd_data, :din2]
  port :cambist_run_bf => [:mx_itd_data, :sel0]
  port :mbist_run => [:mx_itd_data, :sel1]
  port :tcu_muxtest_rep0 => [:mx_itd_data, :muxtst]
  port :test => [:mx_itd_data, :test]
  port [:mx_itd_data, :dout] => :mx_itd_data_dout

  instance :dprty0, IfuFtuItdDpPrtyMacroWidth32
  port :dprty0_din => [:dprty0, :din]
  port [:dprty0, :dout] => :data_parity_0

  instance :dprty1, IfuFtuItdDpPrtyMacroWidth8
  port :dprty1_din => [:dprty1, :din]
  port [:dprty1, :dout] => :data_parity_1

  instance :pgen_data_xor, IfuFtuItdDpXorMacroPorts2Width1
  port :data_parity_0 => [:pgen_data_xor, :din0]
  port :data_parity_1 => [:pgen_data_xor, :din1]
  port [:pgen_data_xor, :dout] => :data_parity

  instance :shift_or_init, IfuFtuItdDpNorMacroPorts2Width1
  port :mbi_init_to_zero => [:shift_or_init, :din0]
  port :mbi_cambist_shift => [:shift_or_init, :din1]
  port [:shift_or_init, :dout] => :init_or_shift_nor

  instance :shift_or_init_inv, IfuFtuItdDpInvMacroWidth1
  port :init_or_shift_nor => [:shift_or_init_inv, :din]
  port [:shift_or_init_inv, :dout] => :init_or_shift

  instance :not_init_nor_run_nor, IfuFtuItdDpNorMacroPorts2Width1
  port :init_or_shift => [:not_init_nor_run_nor, :din0]
  port :mbi_cambist_run => [:not_init_nor_run_nor, :din1]
  port [:not_init_nor_run_nor, :dout] => :not_init_nor_run

  instance :not_init_and_run_and, IfuFtuItdDpAndMacroPorts2Width1
  port :init_or_shift_nor => [:not_init_and_run_and, :din0]
  port :mbi_cambist_run => [:not_init_and_run_and, :din1]
  port [:not_init_and_run_and, :dout] => :not_init_and_run

  instance :write_tag_c0_and, IfuFtuItdDpAndMacroPorts2Stack2lWidth1
  port :itc_write_next => [:write_tag_c0_and, :din0]
  port :write_tag_c0_and_din1 => [:write_tag_c0_and, :din1]
  port [:write_tag_c0_and, :dout] => :sel_write_tag_c0

  instance :write_tag_c1_and, IfuFtuItdDpAndMacroPorts3Stack4lWidth1
  port :itc_write_next => [:write_tag_c1_and, :din0]
  port :demap_control1_0_ => [:write_tag_c1_and, :din1]
  port :write_tag_c1_and_din2 => [:write_tag_c1_and, :din2]
  port [:write_tag_c1_and, :dout] => :sel_write_tag_c1

  instance :sel_write_inv, IfuFtuItdDpInvMacroWidth1
  port :sel_write_inv_din => [:sel_write_inv, :din]
  port [:sel_write_inv, :dout] => :demap_control1_0_

  behavior do
    stop <= lit(0, width: 1)
    en <= lit(1, width: 1)
    test <= tcu_dectest
    tag_to_demap_d <= cat(
      tte0[12..0], partition_id1, tte1[34], tte0[47..28], tte0[27..22], tte0[21], tte0[20],
      tte0[18..13], tte1[42], tte1[41..39], tte1[38], tte0[12..0]
    )
    tag_to_demap_c0 <= cat(
      write_context_0_ff, partition_id1, tte1[34], tte0[47..28], tte0[27..22], tte0[21], tte0[20],
      tte0[18..13], tte1[42], tte1[41..39], tte1[38], write_context_0_ff
    )
    tag_to_demap_c1 <= cat(
      write_context_1_ff, partition_id1, tte1[34], tte0[47..28], tte0[27..22], tte0[21], tte0[20],
      tte0[18..13], tte1[42], tte1[41..39], tte1[38], write_context_1_ff
    )
    tag_to_write <= cat(
      context_to_write[12..0], partition_id2, tte2_lat_dout[33], tte1[47..28], tte1[27..22], tte1[21],
      tte1[20], tte1[18..13], tte2_lat_dout[38], tte2_lat_dout[37..35], tte2_lat_dout[34],
      context_to_write[12..0]
    )
    context_to_write_prty <= context_to_write[13]
    prty_256m <= tag_parity_unmasked
    prty_8k_lower <= tag_parity_masked
    access_tag_in <= cat(
      cat(itd_tag_68_56, mx_tag0_d_dout[55..52]), ifu_agd_pc_bf[34..9], mx_tag0_d_dout[25..24],
      ifu_agd_pc_bf[8..3], mx_tag0_d_dout[17], ifu_agd_pc_bf[2..0], mx_tag0_d_dout[13..0]
    )
    tte2_out <= cat(tte2_54_46, partition_id2, tte2_44_38, tte2_34_28, tte2_27_7, tte2_5_0)
    itd_index_valid_in <= tte1[54]
    atm_unused <= cat(access_tag_reg_dout[25..24], access_tag_reg_dout[17], access_tag_reg_dout[13])
    tte2_unused <= cat(tte2_lat_dout[45..44], tte2_lat_dout[40..39], tte2_37_36, tte1[35])
    tte1_unused <= tte1[6]
    mbist_wdata <= cat(
      mbist_wdata_dup[1..0], mbist_wdata_dup, mbist_wdata_dup[7..5], mbist_wdata_dup[4..2],
      lit(0, width: 1), mbist_wdata_dup[0], mbist_wdata_dup.replicate(3), mbist_wdata_dup[7],
      lit(0, width: 1), mbist_wdata_dup[6..0], lit(0, width: 1), mbist_wdata_dup[7..5],
      lit(0, width: 1), mbist_wdata_dup[4..0], mbist_wdata_dup
    )
    data_mbist_wdata <= cat(
      mbist_wdata_bf[5..0], mbist_wdata_bf[7..2], mbist_wdata_bf[1], mbist_wdata_bf[0],
      mbist_wdata_bf[7..2], mbist_wdata_bf[1], mbist_wdata_bf[0], mbist_wdata_bf[7..6],
      mbist_wdata_bf[5], mbist_wdata_bf[4..0], mbist_wdata_bf
    )
    mbist_camdata <= cat(
      mbist_wdata_dup[2].replicate(13), mbist_wdata_dup[1].replicate(3), mbist_wdata_dup[5],
      mbist_wdata_dup[0].replicate(26), lit(0, width: 1), mbist_wdata_dup[4],
      mbist_wdata_dup[0].replicate(6), lit(0, width: 1), mbist_wdata_dup[0].replicate(3),
      lit(0, width: 1), mbist_wdata_dup[3].replicate(13)
    )
    mbist_camdata_shift <= cat(
      cat(tte2_27_7[6..0], tte2_5_0), tte2_54_46[7..5], tte2_54_46[4],
      cat(tte2_54_46[3..0], partition_id2, tte2_44_38, tte2_34_28, tte2_27_7[20..16]),
      lit(0, width: 1), lit(1, width: 1), tte2_27_7[15..10], lit(0, width: 1), tte2_27_7[9..7],
      lit(0, width: 1), cat(tte2_27_7[6..0], tte2_5_0)
    )
    itd_rw_index <= itd_rw_index_to_buf
    itd_data <= cat(tag_parity_out, itd_data_to_buf)
    data_to_write <= cat(
      tag_parity_out, data_parity, cat(tte2_lat_dout[32..27], tte2_lat_dout[26..21]),
      tte2_lat_dout[20..15], tte1[21], tte2_lat_dout[14..9], tte2_lat_dout[38], tte2_lat_dout[8..6],
      tte2_lat_dout[34], tte2_5_0
    )
    itd_demap_control1 <= tte1[44..43]
    tte0_lat_scanin <= scan_in
    tte1_lat_scanin <= tte0_lat_scanout
    access_tag_reg_scanin <= tte1_lat_scanout
    access_tag_reg0_scanin <= access_tag_reg_scanout
    write_context_0_reg_scanin <= access_tag_reg0_scanout
    write_context_1_reg_scanin <= write_context_0_reg_scanout
    context_to_write_reg_scanin <= write_context_1_reg_scanout
    tte2_lat_scanin <= context_to_write_reg_scanout
    mbist_in_reg_scanin <= tte2_lat_scanout
    mbist_in_dup_reg_scanin <= mbist_in_reg_scanout
    scan_out <= mbist_in_dup_reg_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    tte_mux_din0 <= cat(mmu_index, tlu_trap_pc_0)
    tte_mux_din1 <= cat(mmu_index, tlu_trap_pc_1)
    tlu_tte <= tte_mux_dout
    tte0_lat_din <= cat(tlu_tte, init_or_shift)
    init_or_shift_bf <= tte0_lat_dout[0]
    tte0 <= tte0_lat_dout[55..1]
    tte1_lat_din <= cat(tte0, tte1[37..36], not_init_and_run, not_init_nor_run)
    not_init_nor_run_bf <= tte1_lat_dout[0]
    not_init_and_run_bf <= tte1_lat_dout[1]
    tte1 <= tte1_lat_dout[58..4]
    mx_pid1_sel <= tte1[37..35]
    partition_id1_to_buf <= mx_pid1_dout
    partition_id1 <= mx_pid1_buf_dout
    context_to_write_mux_din2 <= cat(prty_tte0_ctxt_, tte0[12..0])
    context_to_write_in <= context_to_write_mux_dout
    pg_mask_va_din <= cat(tte1[21], tte2_lat_dout[38], tte2_lat_dout[34])
    mask_va_15_13_ <= pg_mask_va_dout[0]
    mask_va_21_16_ <= pg_mask_va_dout[1]
    mask_va_27_22_ <= pg_mask_va_dout[2]
    pg_mask_ctxt_din <= tte2_lat_dout[33]
    mask_tag_din0 <= cat(tte1[27..22], tte1[18..13], tte2_lat_dout[37..35], context_to_write_prty)
    mask_tag_din1 <= cat(
      mask_va_27_22_.replicate(6), mask_va_21_16_.replicate(6), mask_va_15_13_.replicate(3),
      mask_context_
    )
    masked_ctxt_parity <= mask_tag_dout[0]
    parity_mux_din0 <= cat(
      partition_id2, tte2_lat_dout[33], tte1[47..28], masked_va_14_9, masked_va_8_3, masked_va_2_0,
      masked_ctxt_parity
    )
    parity_mux_din1 <= cat(
      access_tag_reg_dout[55..53], access_tag_reg_dout[52], access_tag_reg_dout[51..26],
      access_tag_reg_dout[23..18], access_tag_reg_dout[16..14], lit(0, width: 1)
    )
    mux_masked_ctxt_parity <= parity_mux_dout[0]
    tag_for_parity <= parity_mux_dout[39..1]
    tag_pgen0_din <= cat(itc_tag_error_inj, lit(0, width: 1), tag_for_parity[38..15], lit(0, width: 6))
    tag_pgen1_din <= cat(tag_for_parity[14..0], mux_masked_ctxt_parity)
    tag_pmux_din0 <= mbist_wdata_bf[5]
    pgen_va_27_22_din <= cat(access_tag_reg_dout[31..26], lit(0, width: 2))
    pgen_va_27_16_din <= cat(access_tag_reg_dout[31..26], lit(0, width: 4), access_tag_reg_dout[23..18])
    pgen_ctxt0_din <= cat(access_tag_reg_dout[12..0], lit(0, width: 3))
    pgen_ctxt1_din <= cat(lit(0, width: 3), access_tag_reg0_dout)
    prty_buf_din <= cat(prty_256m, prty_4m, prty_64k, prty_8k, prty_ctxt0, prty_ctxt1)
    itd_prty_ctxt1 <= prty_buf_dout[0]
    itd_prty_ctxt0 <= prty_buf_dout[1]
    itd_prty_8k <= prty_buf_dout[2]
    itd_prty_64k <= prty_buf_dout[3]
    itd_prty_4m <= prty_buf_dout[4]
    itd_prty_256m <= prty_buf_dout[5]
    pgen_tte0_ctxt_din <= cat(lit(0, width: 1), tte0[12..0], lit(0, width: 2))
    access_tag_reg_din <= cat(
      mx_tag0_d_dout[55..52], ifu_agd_pc_bf[34..9], mx_tag0_d_dout[25..24], ifu_agd_pc_bf[8..3],
      mx_tag0_d_dout[17], ifu_agd_pc_bf[2..0], mx_tag0_d_dout[13..0]
    )
    access_tag_reg_en <= lit(1, width: 1)
    access_tag_reg0_din <= itd_tag_68_56
    access_tag_reg0_en <= lit(1, width: 1)
    write_context_0_reg_din <= write_context_0[12..0]
    write_context_0_reg_en <= lit(1, width: 1)
    write_context_0_ff <= write_context_0_reg_dout
    write_context_1_reg_din <= cat(itc_write_next, write_context_1[12..0])
    write_context_1_reg_en <= lit(1, width: 1)
    write_context_1_ff <= write_context_1_reg_dout[12..0]
    wrdata_sel <= write_context_1_reg_dout[13]
    context_to_write_reg_en <= lit(1, width: 1)
    context_to_write <= context_to_write_reg_dout
    tte2_lat_din0 <= lit(1, width: 53)
    tte2_lat_din1 <= cat(
      cat(tte2_54_46[7..0], partition_id2, tte2_44_38, tte2_34_28, tte2_27_7, tte2_5_0),
      lit(0, width: 1)
    )
    tte2_lat_din2 <= cat(tte1[54..46], partition_id1, tte1[44..38], tte1[34..28], tte1[27..7], tte1[5..0])
    tte2_lat_en <= lit(1, width: 1)
    partition_id2 <= tte2_lat_dout[43..41]
    test_data_mux0_din0 <= cat(
      tte2_54_46[7..5], tte2_54_46[4],
      cat(tte2_54_46[3..0], partition_id2, tte2_44_38, tte2_34_28, tte2_27_7[20..16]),
      lit(0, width: 1), lit(1, width: 1), tte2_27_7[15..10], lit(0, width: 1), tte2_27_7[9..7],
      lit(0, width: 1), cat(tte2_27_7[6..0], tte2_5_0)
    )
    test_data_mux0_din1 <= cat(
      mbist_wdata_dup[1].replicate(3), mbist_wdata_dup[5], mbist_wdata_dup[0].replicate(26),
      lit(0, width: 1), mbist_wdata_dup[4], mbist_wdata_dup[0].replicate(6), lit(0, width: 1),
      mbist_wdata_dup[0].replicate(3), lit(0, width: 1), mbist_wdata_dup[3].replicate(13)
    )
    test_data_mux0_din2 <= cat(
      mbist_wdata_dup[4..2], lit(0, width: 1), mbist_wdata_dup[0], mbist_wdata_dup.replicate(3),
      mbist_wdata_dup[7], lit(0, width: 1), mbist_wdata_dup[6..0], lit(0, width: 1),
      mbist_wdata_dup[7..5], lit(0, width: 1), mbist_wdata_dup[4..0], mbist_wdata_dup
    )
    test_data_mux1_din0 <= cat(tte2_27_7[6..0], tte2_5_0)
    test_data_mux1_din1 <= mbist_wdata_dup[2].replicate(13)
    test_data_mux1_din2 <= cat(mbist_wdata_dup[1..0], mbist_wdata_dup, mbist_wdata_dup[7..5])
    mx_tag0_d_din0 <= tag_to_demap_d[55..0]
    mx_tag0_d_din1 <= cat(
      partition_id1, tte1[34], tte0[47..28], tte0[27..22], tte0[21], tte0[20], tte0[18..13], tte1[42],
      tte1[41..39], tte1[38], write_context_0_ff
    )
    mx_tag0_d_din2 <= cat(
      partition_id1, tte1[34], tte0[47..28], tte0[27..22], tte0[21], tte0[20], tte0[18..13], tte1[42],
      tte1[41..39], tte1[38], write_context_1_ff
    )
    mx_tag0_d_din3 <= cat(
      partition_id2, tte2_lat_dout[33], tte1[47..28], tte1[27..22], tte1[21], tte1[20], tte1[18..13],
      tte2_lat_dout[38], tte2_lat_dout[37..35], tte2_lat_dout[34], context_to_write[12..0]
    )
    mx_tag0_d_din4 <= cat(
      partition_id2, tte2_lat_dout[33], tte1[47..28], tte1[27..22], tte1[21], tte1[20], tte1[18..13],
      tte2_lat_dout[38], tte2_lat_dout[37..35], tte2_lat_dout[34], context_to_write[12..0]
    )
    mx_tag0_d_din5 <= test_data_mux0_dout
    mx_tag0_d_din6 <= cat(default_pid, default_r, lit(0, width: 1).replicate(39), default_context_0)
    mx_tag1_d_din0 <= cat(lit(0, width: 6), tag_to_demap_d[68..56])
    mx_tag1_d_din1 <= cat(lit(0, width: 6), write_context_0_ff)
    mx_tag1_d_din2 <= cat(lit(0, width: 6), write_context_1_ff)
    mx_tag1_d_din3 <= cat(lit(0, width: 6), context_to_write[12..0])
    mx_tag1_d_din4 <= cat(tte2_lat_dout[51..46], context_to_write[12..0])
    mx_tag1_d_din5 <= cat(mbist_index, test_data_mux1_dout)
    mx_tag1_d_din6 <= cat(asi_addr_bf, default_context_1)
    itd_rw_index_to_buf <= mx_tag1_d_dout[18..13]
    mbist_in_reg_din <= cat(mbi_addr, mbi_wdata, mbi_run, mbi_cambist_run)
    mbist_in_reg_en <= lit(1, width: 1)
    cambist_run_bf <= mbist_in_reg_dout[0]
    mbist_run_to_buf <= mbist_in_reg_dout[1]
    mbist_wdata_to_buf <= mbist_in_reg_dout[9..2]
    mbist_index_to_buf <= mbist_in_reg_dout[15..10]
    mbist_in_dup_reg_en <= lit(1, width: 1)
    mbist_wdata_dup <= mbist_in_dup_reg_dout
    mbist_in_buf_din <= cat(mbist_index_to_buf, mbist_wdata_to_buf, mbist_run_to_buf)
    mbist_run <= mbist_in_buf_dout[0]
    mbist_wdata_bf <= mbist_in_buf_dout[8..1]
    mbist_index <= mbist_in_buf_dout[14..9]
    mx_itd_data_din0 <= cat(lit(0, width: 31), mbist_index)
    mx_itd_data_din1 <= data_mbist_wdata[36..0]
    mx_itd_data_din2 <= cat(
      data_parity, cat(tte2_lat_dout[32..27], tte2_lat_dout[26..21]), tte2_lat_dout[20..15], tte1[21],
      tte2_lat_dout[14..9], tte2_lat_dout[38], tte2_lat_dout[8..6], tte2_lat_dout[34], tte2_5_0
    )
    itd_data_to_buf <= mx_itd_data_dout
    dprty0_din <= cat(
      cat(tte2_lat_dout[28..27], tte2_lat_dout[26..21]), tte2_lat_dout[20..15], tte1[21],
      tte2_lat_dout[14..9], tte2_lat_dout[38], tte2_lat_dout[8..6], tte2_lat_dout[34], tte2_5_0
    )
    dprty1_din <= cat(lit(0, width: 2), tte2_lat_dout[32..29], itc_data_error_inj, lit(0, width: 1))
    write_tag_c0_and_din1 <= itd_demap_control1[0]
    write_tag_c1_and_din2 <= itd_demap_control1[1]
    sel_write_inv_din <= itd_demap_control1[0]
    itd_tag_55_0 <= mx_tag0_d_dout
    itd_tag_68_56 <= itd_tag_to_buf_68_56
    itd_tag <= cat(itd_tag_68_56, itd_tag_55_0)
    tte2_5_0 <= tte2_lat_dout[5..0]
    tte2_27_7 <= tte2_lat_dout[26..6]
    tte2_34_28 <= tte2_lat_dout[33..27]
    tte2_37_36 <= tte1_lat_dout[3..2]
    tte2_44_38 <= tte2_lat_dout[40..34]
    tte2_54_46 <= tte2_lat_dout[52..44]
    tte2 <= cat(
      tte2_54_46, lit(0, width: 1), tte2_44_38, tte2_37_36, lit(0, width: 1), tte2_34_28, tte2_27_7,
      lit(0, width: 1), tte2_5_0
    )
    masked_va_2_0 <= mask_tag_dout[3..1]
    masked_va_8_3 <= mask_tag_dout[9..4]
    masked_va_14_9 <= mask_tag_dout[15..10]
    masked_va <= cat(masked_va_14_9, masked_va_8_3, masked_va_2_0)
    access_tag_f <= cat(access_tag_reg0_dout, access_tag_reg_dout)
    bist_wdata <= cat(test_data_mux1_dout, test_data_mux0_dout)
    itd_tag_to_buf_68_56 <= mx_tag1_d_dout[12..0]
    itd_tag_to_buf <= cat(itd_tag_to_buf_68_56, mx_tag0_d_dout)
  end
end
