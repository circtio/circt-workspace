# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_pid_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_pid_dp.v:35 (fixed configuration)
class LsuPidDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_pid_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :const_cpuid, width: 3
  input :lmd_bypass_data_m, width: 64
  input :lmc_ld_tid, width: 3
  input :lmc_ld_sz, width: 5
  input :lmd_pcx_rqtyp, width: 3
  input :lmd_pcx_nc
  input :lmd_pcx_pref
  input :lmd_pcx_rway, width: 2
  input :lmd_pcx_addr, width: 40
  input :lmd_asi_rngf
  input :lmd_asi_type, width: 2
  input :lmd_asi_asi, width: 8
  input :lmc_ld_vld_p4
  input :lmc_ld_inv_p4
  input :sbc_st_sel_tid_p4, width: 3
  input :sbc_st_pcx_nc
  input :sbc_st_asi_fs
  input :sbc_pcx_bmask, width: 8
  input :sbc_pcx_addr, width: 3
  input :sbc_pcx_rmo_st
  input :sbc_pcx_blk_st
  input :sbc_pid_kill_store_p4_
  input :sbc_force_inv
  input :sbc_st_type_p4, width: 3
  input :stb_cam_data, width: 45
  input :stb_ram_data, width: 64
  input :pic_ld_pcx_sel_p4
  input :pic_st_pcx_sel_p4
  input :pic_st_asi_p4
  input :pic_ld_asi_p4
  input :pic_asi_sel_p4
  input :pic_asi_req
  output :spc_pcx_data_pa, width: 130
  output :pid_asi_pkt, width: 128

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :lmd_cas_pkt2_data, width: 64
  wire :load_pcx_pkt, width: 130
  wire :store_pcx_pkt, width: 130
  wire :pcx_data_pa, width: 130
  wire :store_asi_pkt, width: 127
  wire :load_asi_pkt, width: 127
  wire :asi_pkt_hold, width: 127
  wire :dff_asi_pkt_hi_scanin
  wire :dff_asi_pkt_hi_scanout
  wire :dff_asi_pkt_lo_scanin
  wire :dff_asi_pkt_lo_scanout
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :mx_pcx_data_hi_din0, width: 65
  wire :mx_pcx_data_hi_din1, width: 65
  wire :mx_pcx_data_hi_dout, width: 65
  wire :mx_pcx_data_lo_din0, width: 65
  wire :mx_pcx_data_lo_din1, width: 65
  wire :mx_pcx_data_lo_dout, width: 65
  wire :buf_pcx_data_hi_din, width: 65
  wire :buf_pcx_data_hi_dout, width: 65
  wire :buf_pcx_data_lo_din, width: 65
  wire :buf_pcx_data_lo_dout, width: 65
  wire :mx_asi_pkt_hi_din0, width: 62
  wire :mx_asi_pkt_hi_din1, width: 62
  wire :mx_asi_pkt_hi_din2, width: 62
  wire :mx_asi_pkt_hi_dout, width: 62
  wire :mx_asi_pkt_lo_din0, width: 65
  wire :mx_asi_pkt_lo_din1, width: 65
  wire :mx_asi_pkt_lo_din2, width: 65
  wire :mx_asi_pkt_lo_dout, width: 65
  wire :dff_asi_pkt_hi_din, width: 62
  wire :dff_asi_pkt_hi_dout, width: 62
  wire :dff_asi_pkt_lo_din, width: 65
  wire :dff_asi_pkt_lo_dout, width: 65

  instance :test_rep0, LsuPidDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :mx_pcx_data_hi, LsuPidDpMuxMacroDmux2xMuxAonpePorts2Stack66cWidth65
  port :mx_pcx_data_hi_din0 => [:mx_pcx_data_hi, :din0]
  port :pic_ld_pcx_sel_p4 => [:mx_pcx_data_hi, :sel0]
  port :mx_pcx_data_hi_din1 => [:mx_pcx_data_hi, :din1]
  port :pic_st_pcx_sel_p4 => [:mx_pcx_data_hi, :sel1]
  port [:mx_pcx_data_hi, :dout] => :mx_pcx_data_hi_dout

  instance :mx_pcx_data_lo, LsuPidDpMuxMacroDmux2xMuxAonpePorts2Stack66cWidth65
  port :mx_pcx_data_lo_din0 => [:mx_pcx_data_lo, :din0]
  port :pic_ld_pcx_sel_p4 => [:mx_pcx_data_lo, :sel0]
  port :mx_pcx_data_lo_din1 => [:mx_pcx_data_lo, :din1]
  port :pic_st_pcx_sel_p4 => [:mx_pcx_data_lo, :sel1]
  port [:mx_pcx_data_lo, :dout] => :mx_pcx_data_lo_dout

  instance :buf_pcx_data_hi, LsuPidDpBuffMacroStack66cWidth65
  port :buf_pcx_data_hi_din => [:buf_pcx_data_hi, :din]
  port [:buf_pcx_data_hi, :dout] => :buf_pcx_data_hi_dout

  instance :buf_pcx_data_lo, LsuPidDpBuffMacroStack66cWidth65
  port :buf_pcx_data_lo_din => [:buf_pcx_data_lo, :din]
  port [:buf_pcx_data_lo, :dout] => :buf_pcx_data_lo_dout

  instance :mx_asi_pkt_hi, LsuPidDpMuxMacroMuxAopePorts3Stack66cWidth62
  port :mx_asi_pkt_hi_din0 => [:mx_asi_pkt_hi, :din0]
  port :mx_asi_pkt_hi_din1 => [:mx_asi_pkt_hi, :din1]
  port :mx_asi_pkt_hi_din2 => [:mx_asi_pkt_hi, :din2]
  port :pic_st_asi_p4 => [:mx_asi_pkt_hi, :sel0]
  port :pic_ld_asi_p4 => [:mx_asi_pkt_hi, :sel1]
  port [:mx_asi_pkt_hi, :dout] => :mx_asi_pkt_hi_dout

  instance :mx_asi_pkt_lo, LsuPidDpMuxMacroMuxAopePorts3Stack66cWidth65
  port :mx_asi_pkt_lo_din0 => [:mx_asi_pkt_lo, :din0]
  port :mx_asi_pkt_lo_din1 => [:mx_asi_pkt_lo, :din1]
  port :mx_asi_pkt_lo_din2 => [:mx_asi_pkt_lo, :din2]
  port :pic_st_asi_p4 => [:mx_asi_pkt_lo, :sel0]
  port :pic_ld_asi_p4 => [:mx_asi_pkt_lo, :sel1]
  port [:mx_asi_pkt_lo, :dout] => :mx_asi_pkt_lo_dout

  instance :dff_asi_pkt_hi, LsuPidDpMsffMacroStack66cWidth62
  port :dff_asi_pkt_hi_din => [:dff_asi_pkt_hi, :din]
  port :l2clk => [:dff_asi_pkt_hi, :clk]
  port :pic_asi_sel_p4 => [:dff_asi_pkt_hi, :en]
  port :se => [:dff_asi_pkt_hi, :se]
  port :dff_asi_pkt_hi_scanin => [:dff_asi_pkt_hi, :scan_in]
  port :siclk => [:dff_asi_pkt_hi, :siclk]
  port :soclk => [:dff_asi_pkt_hi, :soclk]
  port :pce_ov => [:dff_asi_pkt_hi, :pce_ov]
  port :stop => [:dff_asi_pkt_hi, :stop]
  port [:dff_asi_pkt_hi, :dout] => :dff_asi_pkt_hi_dout
  port [:dff_asi_pkt_hi, :scan_out] => :dff_asi_pkt_hi_scanout

  instance :dff_asi_pkt_lo, LsuPidDpMsffMacroStack66cWidth65
  port :dff_asi_pkt_lo_din => [:dff_asi_pkt_lo, :din]
  port :l2clk => [:dff_asi_pkt_lo, :clk]
  port :pic_asi_sel_p4 => [:dff_asi_pkt_lo, :en]
  port :se => [:dff_asi_pkt_lo, :se]
  port :dff_asi_pkt_lo_scanin => [:dff_asi_pkt_lo, :scan_in]
  port :siclk => [:dff_asi_pkt_lo, :siclk]
  port :soclk => [:dff_asi_pkt_lo, :soclk]
  port :pce_ov => [:dff_asi_pkt_lo, :pce_ov]
  port :stop => [:dff_asi_pkt_lo, :stop]
  port [:dff_asi_pkt_lo, :dout] => :dff_asi_pkt_lo_dout
  port [:dff_asi_pkt_lo, :scan_out] => :dff_asi_pkt_lo_scanout

  behavior do
    stop <= lit(0, width: 1)
    lmd_cas_pkt2_data <= lmd_bypass_data_m
    load_pcx_pkt <= cat(
      lmc_ld_vld_p4, lit(0, width: 2), lmd_pcx_rqtyp, lmd_pcx_nc, const_cpuid, lmc_ld_tid,
      lmc_ld_inv_p4, lmd_pcx_pref, lit(0, width: 1), lmd_pcx_rway, lmc_ld_sz[4].replicate(4),
      lmc_ld_sz[3..0], lmd_pcx_addr, lmd_cas_pkt2_data
    )
    store_pcx_pkt <= cat(
      sbc_pid_kill_store_p4_, lit(0, width: 2), sbc_st_type_p4, sbc_st_pcx_nc, const_cpuid,
      sbc_st_sel_tid_p4, sbc_force_inv, sbc_pcx_blk_st, sbc_pcx_rmo_st, lit(0, width: 2),
      sbc_pcx_bmask, stb_cam_data[44..8], sbc_pcx_addr, stb_ram_data
    )
    store_asi_pkt <= cat(
      sbc_st_asi_fs, sbc_st_type_p4[1..0], lit(0, width: 1), sbc_st_sel_tid_p4, stb_cam_data[7..0],
      lit(0, width: 8), stb_cam_data[44..8], lit(0, width: 3), stb_ram_data
    )
    load_asi_pkt <= cat(
      lmd_asi_rngf, lmd_asi_type, lit(1, width: 1), lmc_ld_tid, lmd_asi_asi, lit(0, width: 8),
      lmd_pcx_addr, lit(0, width: 64)
    )
    dff_asi_pkt_hi_scanin <= scan_in
    dff_asi_pkt_lo_scanin <= dff_asi_pkt_hi_scanout
    scan_out <= dff_asi_pkt_lo_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    mx_pcx_data_hi_din0 <= load_pcx_pkt[129..65]
    mx_pcx_data_hi_din1 <= store_pcx_pkt[129..65]
    mx_pcx_data_lo_din0 <= load_pcx_pkt[64..0]
    mx_pcx_data_lo_din1 <= store_pcx_pkt[64..0]
    buf_pcx_data_hi_din <= mx_pcx_data_hi_dout
    buf_pcx_data_lo_din <= mx_pcx_data_lo_dout
    mx_asi_pkt_hi_din0 <= store_asi_pkt[126..65]
    mx_asi_pkt_hi_din1 <= load_asi_pkt[126..65]
    mx_asi_pkt_hi_din2 <= dff_asi_pkt_hi_dout
    mx_asi_pkt_lo_din0 <= store_asi_pkt[64..0]
    mx_asi_pkt_lo_din1 <= load_asi_pkt[64..0]
    mx_asi_pkt_lo_din2 <= dff_asi_pkt_lo_dout
    dff_asi_pkt_hi_din <= mx_asi_pkt_hi_dout
    dff_asi_pkt_lo_din <= mx_asi_pkt_lo_dout
    pid_asi_pkt <= cat(pic_asi_req, mx_asi_pkt_hi_dout, mx_asi_pkt_lo_dout)
    pcx_data_pa <= cat(mx_pcx_data_hi_dout, mx_pcx_data_lo_dout)
    spc_pcx_data_pa <= cat(buf_pcx_data_hi_dout, buf_pcx_data_lo_dout)
    asi_pkt_hold <= cat(dff_asi_pkt_hi_dout, dff_asi_pkt_lo_dout)
  end
end
