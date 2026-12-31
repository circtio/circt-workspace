# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_red_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_red_ctl.v:35 (fixed configuration)
class LsuRedCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_red_ctl"
  end

  input :efu_spc_fuse_data
  input :efu_spc_fuse_dxfer_en
  input :efu_spc_fuse_dclr
  input :io_cmp_sync_en
  input :cmp_io_sync_en
  output :spc_efu_fuse_ddata
  output :spc_efu_fuse_dxfer_en
  output :hdr_sram_rvalue, width: 7
  output :hdr_sram_rid, width: 2
  output :hdr_sram_wr_en
  output :hdr_sram_red_clr
  input :sram_hdr_read_data, width: 7
  input :l2clk
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :scan_in
  output :scan_out

  wire :sram_header_instance_scanin
  wire :sram_header_instance_scanout
  wire :rval_unused, width: 4
  wire :rid_unused, width: 9
  wire :sram_header_instance_hdr_sram_rvalue, width: 11
  wire :sram_header_instance_hdr_sram_rid, width: 11
  wire :sram_header_instance_sram_hdr_read_data, width: 11
  wire :sram_header_instance_tcu_clk_stop

  instance :sram_header_instance, N2Efuhdr1Ctl
  port :efu_spc_fuse_data => [:sram_header_instance, :efu_hdr_write_data]
  port :efu_spc_fuse_dxfer_en => [:sram_header_instance, :efu_hdr_xfer_en]
  port :efu_spc_fuse_dclr => [:sram_header_instance, :efu_hdr_clr]
  port [:sram_header_instance, :hdr_efu_read_data] => :spc_efu_fuse_ddata
  port [:sram_header_instance, :hdr_efu_xfer_en] => :spc_efu_fuse_dxfer_en
  port [:sram_header_instance, :hdr_sram_rvalue] => :sram_header_instance_hdr_sram_rvalue
  port [:sram_header_instance, :hdr_sram_rid] => :sram_header_instance_hdr_sram_rid
  port [:sram_header_instance, :hdr_sram_wr_en] => :hdr_sram_wr_en
  port [:sram_header_instance, :hdr_sram_red_clr] => :hdr_sram_red_clr
  port :sram_header_instance_sram_hdr_read_data => [:sram_header_instance, :sram_hdr_read_data]
  port :l2clk => [:sram_header_instance, :l2clk]
  port :io_cmp_sync_en => [:sram_header_instance, :io_cmp_sync_en]
  port :cmp_io_sync_en => [:sram_header_instance, :cmp_io_sync_en]
  port :tcu_pce_ov => [:sram_header_instance, :tcu_pce_ov]
  port :spc_aclk => [:sram_header_instance, :tcu_aclk]
  port :spc_bclk => [:sram_header_instance, :tcu_bclk]
  port :tcu_scan_en => [:sram_header_instance, :tcu_scan_en]
  port :sram_header_instance_tcu_clk_stop => [:sram_header_instance, :tcu_clk_stop]
  port :sram_header_instance_scanin => [:sram_header_instance, :scan_in]
  port [:sram_header_instance, :scan_out] => :sram_header_instance_scanout

  instance :spares, LsuRedCtlSpareCtlMacroFlops0Num1

  behavior do
    sram_header_instance_scanin <= scan_in
    scan_out <= sram_header_instance_scanout
    hdr_sram_rvalue <= sram_header_instance_hdr_sram_rvalue[6..0]
    rval_unused <= sram_header_instance_hdr_sram_rvalue[10..7]
    hdr_sram_rid <= sram_header_instance_hdr_sram_rid[1..0]
    rid_unused <= sram_header_instance_hdr_sram_rid[10..2]
    sram_header_instance_sram_hdr_read_data <= cat(lit(0, width: 4), sram_hdr_read_data)
    sram_header_instance_tcu_clk_stop <= lit(0, width: 1)
  end
end
