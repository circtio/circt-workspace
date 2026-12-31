# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: dmo_dp.v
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

# design/sys/iop/spc/rtl/dmo_dp.v:35 (fixed configuration)
class DmoDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dmo_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :ic_dmo_rd_data, width: 33
  input :lsu_dc_data, width: 36
  input :dmo_din, width: 36
  input :dmo_coresel
  input :dmo_icmuxctl
  input :tcu_se_scancollar_out
  output :dmo_dout, width: 36
  output :scan_out
  output :dmo_coresel_buff

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :dmo_icmuxctl_buff
  wire :dmo_din_buff, width: 36
  wire :dmo_flop_scanin
  wire :dmo_flop_scanout
  wire :dmo_flop_dout, width: 36
  wire :dmo_din_buf_din, width: 38
  wire :dmo_din_buf_dout, width: 38
  wire :dmo_flop_din1, width: 36
  wire :dmo_flop_en
  wire :dmo_flop_dout_2, width: 36
  wire :dmo_dout_buf_dout, width: 36

  instance :dmo_din_buf, DmoDpbuffMacroRep1Width38
  port :dmo_din_buf_din => [:dmo_din_buf, :din]
  port [:dmo_din_buf, :dout] => :dmo_din_buf_dout

  instance :dmo_flop, DmoDpmsffMacroMuxAopePorts3Stack64cWidth36
  port :dmo_din_buff => [:dmo_flop, :din0]
  port :dmo_flop_din1 => [:dmo_flop, :din1]
  port :lsu_dc_data => [:dmo_flop, :din2]
  port :dmo_coresel_buff => [:dmo_flop, :sel0]
  port :dmo_icmuxctl_buff => [:dmo_flop, :sel1]
  port :l2clk => [:dmo_flop, :clk]
  port :dmo_flop_en => [:dmo_flop, :en]
  port :tcu_se_scancollar_out => [:dmo_flop, :se]
  port :dmo_flop_scanin => [:dmo_flop, :scan_in]
  port :siclk => [:dmo_flop, :siclk]
  port :soclk => [:dmo_flop, :soclk]
  port :pce_ov => [:dmo_flop, :pce_ov]
  port :stop => [:dmo_flop, :stop]
  port [:dmo_flop, :dout] => :dmo_flop_dout_2
  port [:dmo_flop, :scan_out] => :dmo_flop_scanout

  instance :dmo_dout_buf, DmoDpbuffMacroDbuff48xRep1StackNoneWidth36
  port :dmo_flop_dout => [:dmo_dout_buf, :din]
  port [:dmo_dout_buf, :dout] => :dmo_dout_buf_dout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    dmo_flop_scanin <= scan_in
    scan_out <= dmo_flop_scanout
    dmo_din_buf_din <= cat(dmo_coresel, dmo_icmuxctl, dmo_din)
    dmo_din_buff <= dmo_din_buf_dout[35..0]
    dmo_icmuxctl_buff <= dmo_din_buf_dout[36]
    dmo_coresel_buff <= dmo_din_buf_dout[37]
    dmo_flop_din1 <= cat(lit(0, width: 3), ic_dmo_rd_data)
    dmo_flop_en <= lit(1, width: 1)
    dmo_flop_dout <= dmo_flop_dout_2
    dmo_dout <= dmo_dout_buf_dout
  end
end
