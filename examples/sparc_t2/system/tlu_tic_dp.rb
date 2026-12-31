# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_tic_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_tic_dp.v:35 (fixed configuration)
class TluTicDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_tic_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_dectest
  input :tcu_muxtest
  input :cmp_tick_enable
  input :asi_rd_tick
  input :asi_wr_tick
  input :asi_tca_addr, width: 5
  input :asi_tca_addr_valid
  input :asi_tca_wr
  input :asi_wr_data, width: 63
  input :asi_mbist_run
  input :asi_mbist_cmpsel, width: 2
  input :tca_cmpr_data_in, width: 64
  input :cel_ecc, width: 8
  input :exu_address0_e, width: 48
  input :exu_address1_e, width: 48
  output :scan_out
  output :tic_cmpr_addr, width: 5
  output :tic_cmpr_wr_en
  output :tic_cmpr_rd_en
  output :tic_asi_data, width: 64
  output :tic_cmpr_data, width: 64
  output :tic_addr, width: 5
  output :tic_not_valid
  output :tic_match
  output :tic_mbist_data, width: 32
  output :tic_exu_address0_m, width: 46
  output :tic_exu_address1_m, width: 46
  output :tic_exu_address0_b, width: 2
  output :tic_exu_address1_b, width: 2

  wire :clk
  wire :stop
  wire :test
  wire :pce_ov
  wire :se
  wire :siclk
  wire :soclk
  wire :wr_data, width: 63
  wire :tick_enable
  wire :tick_en
  wire :tick_lat_scanin
  wire :tick_lat_scanout
  wire :tick_in, width: 63
  wire :tick, width: 63
  wire :unused, width: 2
  wire :cmpr_addr_in, width: 5
  wire :cmpr_wr_en_in
  wire :cmpr_rd_en_in
  wire :cmpr_addr_lat_scanin
  wire :cmpr_addr_lat_scanout
  wire :cmpr_addr, width: 5
  wire :cmpr_wr_en
  wire :cmpr_data_lat_scanin
  wire :cmpr_data_lat_scanout
  wire :cmpr_data, width: 64
  wire :asi_data, width: 64
  wire :cmpsel_lat_scanin
  wire :cmpsel_lat_scanout
  wire :cmpsel, width: 2
  wire :tcu_muxtest_rep0
  wire :mbist_data, width: 32
  wire :address0_m_lat_scanin
  wire :address0_m_lat_scanout
  wire :address0_m, width: 2
  wire :address1_m_lat_scanin
  wire :address1_m_lat_scanout
  wire :address1_m, width: 2
  wire :clk_control_buf_din, width: 4
  wire :clk_control_buf_dout, width: 4
  wire :tick_lat_dout, width: 63
  wire :tick_inc_din, width: 64
  wire :tick_inc_cin
  wire :tick_inc_dout, width: 64
  wire :tick_inc_cout
  wire :cmpr_addr_mux_din0, width: 6
  wire :cmpr_addr_mux_din1, width: 6
  wire :cmpr_addr_mux_dout, width: 6
  wire :cmpr_addr_lat_din, width: 13
  wire :cmpr_addr_lat_en
  wire :cmpr_addr_lat_dout, width: 13
  wire :cmpr_data_lat_en
  wire :cmpr_data_lat_dout, width: 64
  wire :tick_cmp_din0, width: 64
  wire :tick_cmp_din1, width: 64
  wire :asi_lat_din0, width: 64
  wire :asi_lat_dout, width: 64
  wire :cmpsel_lat_dout, width: 2
  wire :mbist_mux_din0, width: 32
  wire :mbist_mux_din1, width: 32
  wire :mbist_mux_din2, width: 32
  wire :mbist_mux_sel0
  wire :mbist_mux_sel1
  wire :mbist_mux_dout, width: 32
  wire :address0_m_lat_din, width: 50
  wire :address0_m_lat_en
  wire :address0_m_lat_dout, width: 50
  wire :address1_m_lat_din, width: 50
  wire :address1_m_lat_en
  wire :address1_m_lat_dout, width: 50
  wire :unused_0_0

  instance :clk_control_buf, TluTicDpBuffMacroWidth4
  port :clk_control_buf_din => [:clk_control_buf, :din]
  port [:clk_control_buf, :dout] => :clk_control_buf_dout

  instance :tick_en_or, TluTicDpOrMacroPorts2Width1
  port :asi_wr_tick => [:tick_en_or, :din0]
  port :tick_enable => [:tick_en_or, :din1]
  port [:tick_en_or, :dout] => :tick_en

  instance :tick_lat, TluTicDpMsffMacroMuxAopePorts2Width63
  port :wr_data => [:tick_lat, :din0]
  port :tick_in => [:tick_lat, :din1]
  port :asi_wr_tick => [:tick_lat, :sel0]
  port :clk => [:tick_lat, :clk]
  port :tick_en => [:tick_lat, :en]
  port :se => [:tick_lat, :se]
  port :tick_lat_scanin => [:tick_lat, :scan_in]
  port :siclk => [:tick_lat, :siclk]
  port :soclk => [:tick_lat, :soclk]
  port :pce_ov => [:tick_lat, :pce_ov]
  port :stop => [:tick_lat, :stop]
  port [:tick_lat, :dout] => :tick_lat_dout
  port [:tick_lat, :scan_out] => :tick_lat_scanout

  instance :tick_inc, TluTicDpIncrementMacroWidth64
  port :tick_inc_din => [:tick_inc, :din]
  port :tick_inc_cin => [:tick_inc, :cin]
  port [:tick_inc, :dout] => :tick_inc_dout
  port [:tick_inc, :cout] => :tick_inc_cout

  instance :cmpr_addr_mux, TluTicDpMuxMacroMuxPgpePorts2Width6
  port :cmpr_addr_mux_din0 => [:cmpr_addr_mux, :din0]
  port :cmpr_addr_mux_din1 => [:cmpr_addr_mux, :din1]
  port :asi_tca_addr_valid => [:cmpr_addr_mux, :sel0]
  port [:cmpr_addr_mux, :dout] => :cmpr_addr_mux_dout

  instance :cmpr_rd_en_in_inv, TluTicDpInvMacroWidth1
  port :cmpr_wr_en_in => [:cmpr_rd_en_in_inv, :din]
  port [:cmpr_rd_en_in_inv, :dout] => :cmpr_rd_en_in

  instance :cmpr_addr_lat, TluTicDpMsffMacroWidth13
  port :cmpr_addr_lat_din => [:cmpr_addr_lat, :din]
  port :clk => [:cmpr_addr_lat, :clk]
  port :cmpr_addr_lat_en => [:cmpr_addr_lat, :en]
  port :se => [:cmpr_addr_lat, :se]
  port :cmpr_addr_lat_scanin => [:cmpr_addr_lat, :scan_in]
  port :siclk => [:cmpr_addr_lat, :siclk]
  port :soclk => [:cmpr_addr_lat, :soclk]
  port :pce_ov => [:cmpr_addr_lat, :pce_ov]
  port :stop => [:cmpr_addr_lat, :stop]
  port [:cmpr_addr_lat, :dout] => :cmpr_addr_lat_dout
  port [:cmpr_addr_lat, :scan_out] => :cmpr_addr_lat_scanout

  instance :cmpr_data_lat, TluTicDpMsffMacroMinbuff1Width64
  port :tca_cmpr_data_in => [:cmpr_data_lat, :din]
  port :clk => [:cmpr_data_lat, :clk]
  port :cmpr_data_lat_en => [:cmpr_data_lat, :en]
  port :se => [:cmpr_data_lat, :se]
  port :cmpr_data_lat_scanin => [:cmpr_data_lat, :scan_in]
  port :siclk => [:cmpr_data_lat, :siclk]
  port :soclk => [:cmpr_data_lat, :soclk]
  port :pce_ov => [:cmpr_data_lat, :pce_ov]
  port :stop => [:cmpr_data_lat, :stop]
  port [:cmpr_data_lat, :dout] => :cmpr_data_lat_dout
  port [:cmpr_data_lat, :scan_out] => :cmpr_data_lat_scanout

  instance :tick_cmp, TluTicDpCmpMacroWidth64
  port :tick_cmp_din0 => [:tick_cmp, :din0]
  port :tick_cmp_din1 => [:tick_cmp, :din1]
  port [:tick_cmp, :dout] => :tic_match

  instance :asi_lat, TluTicDpMuxMacroDmux8xMuxAopePorts2Width64
  port :asi_lat_din0 => [:asi_lat, :din0]
  port :cmpr_data => [:asi_lat, :din1]
  port :asi_rd_tick => [:asi_lat, :sel0]
  port [:asi_lat, :dout] => :asi_lat_dout

  instance :cmpsel_lat, TluTicDpMsffMacroWidth2
  port :asi_mbist_cmpsel => [:cmpsel_lat, :din]
  port :clk => [:cmpsel_lat, :clk]
  port :asi_mbist_run => [:cmpsel_lat, :en]
  port :se => [:cmpsel_lat, :se]
  port :cmpsel_lat_scanin => [:cmpsel_lat, :scan_in]
  port :siclk => [:cmpsel_lat, :siclk]
  port :soclk => [:cmpsel_lat, :soclk]
  port :pce_ov => [:cmpsel_lat, :pce_ov]
  port :stop => [:cmpsel_lat, :stop]
  port [:cmpsel_lat, :dout] => :cmpsel_lat_dout
  port [:cmpsel_lat, :scan_out] => :cmpsel_lat_scanout

  instance :tst_mux_rep0, TluTicDpBuffMacroDbuff32xWidth1
  port :tcu_muxtest => [:tst_mux_rep0, :din]
  port [:tst_mux_rep0, :dout] => :tcu_muxtest_rep0

  instance :mbist_mux, TluTicDpMuxMacroMuxPgpePorts3Width32
  port :mbist_mux_din0 => [:mbist_mux, :din0]
  port :mbist_mux_din1 => [:mbist_mux, :din1]
  port :mbist_mux_din2 => [:mbist_mux, :din2]
  port :mbist_mux_sel0 => [:mbist_mux, :sel0]
  port :mbist_mux_sel1 => [:mbist_mux, :sel1]
  port :tcu_muxtest_rep0 => [:mbist_mux, :muxtst]
  port :test => [:mbist_mux, :test]
  port [:mbist_mux, :dout] => :mbist_mux_dout

  instance :address0_m_lat, TluTicDpMsffMacroWidth50
  port :address0_m_lat_din => [:address0_m_lat, :din]
  port :clk => [:address0_m_lat, :clk]
  port :address0_m_lat_en => [:address0_m_lat, :en]
  port :se => [:address0_m_lat, :se]
  port :address0_m_lat_scanin => [:address0_m_lat, :scan_in]
  port :siclk => [:address0_m_lat, :siclk]
  port :soclk => [:address0_m_lat, :soclk]
  port :pce_ov => [:address0_m_lat, :pce_ov]
  port :stop => [:address0_m_lat, :stop]
  port [:address0_m_lat, :dout] => :address0_m_lat_dout
  port [:address0_m_lat, :scan_out] => :address0_m_lat_scanout

  instance :address1_m_lat, TluTicDpMsffMacroWidth50
  port :address1_m_lat_din => [:address1_m_lat, :din]
  port :clk => [:address1_m_lat, :clk]
  port :address1_m_lat_en => [:address1_m_lat, :en]
  port :se => [:address1_m_lat, :se]
  port :address1_m_lat_scanin => [:address1_m_lat, :scan_in]
  port :siclk => [:address1_m_lat, :siclk]
  port :soclk => [:address1_m_lat, :soclk]
  port :pce_ov => [:address1_m_lat, :pce_ov]
  port :stop => [:address1_m_lat, :stop]
  port [:address1_m_lat, :dout] => :address1_m_lat_dout
  port [:address1_m_lat, :scan_out] => :address1_m_lat_scanout

  behavior do
    clk <= l2clk
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    wr_data <= asi_wr_data
    tic_cmpr_addr <= cmpr_addr_in
    tic_cmpr_wr_en <= cmpr_wr_en_in
    tic_cmpr_rd_en <= cmpr_rd_en_in
    tic_cmpr_data <= cmpr_data
    tic_asi_data <= asi_data
    tic_mbist_data <= mbist_data
    tick_lat_scanin <= scan_in
    cmpr_addr_lat_scanin <= tick_lat_scanout
    cmpr_data_lat_scanin <= cmpr_addr_lat_scanout
    cmpsel_lat_scanin <= cmpr_data_lat_scanout
    address0_m_lat_scanin <= cmpsel_lat_scanout
    address1_m_lat_scanin <= address0_m_lat_scanout
    scan_out <= address1_m_lat_scanout
    clk_control_buf_din <= cat(tcu_pce_ov, tcu_scan_en, spc_aclk, spc_bclk)
    soclk <= clk_control_buf_dout[0]
    siclk <= clk_control_buf_dout[1]
    se <= clk_control_buf_dout[2]
    pce_ov <= clk_control_buf_dout[3]
    tick <= tick_lat_dout
    tick_inc_din <= cat(lit(0, width: 1), tick)
    tick_inc_cin <= lit(1, width: 1)
    tick_in <= tick_inc_dout[62..0]
    cmpr_addr_mux_din0 <= cat(asi_tca_addr, asi_tca_wr)
    cmpr_addr_mux_din1 <= cat(tick[6..2], lit(0, width: 1))
    cmpr_wr_en_in <= cmpr_addr_mux_dout[0]
    cmpr_addr_in <= cmpr_addr_mux_dout[5..1]
    cmpr_addr_lat_din <= cat(cmp_tick_enable, cmpr_addr_in, cmpr_wr_en_in, cmpr_addr, cmpr_wr_en)
    cmpr_addr_lat_en <= lit(1, width: 1)
    tic_not_valid <= cmpr_addr_lat_dout[0]
    tic_addr <= cmpr_addr_lat_dout[5..1]
    cmpr_wr_en <= cmpr_addr_lat_dout[6]
    cmpr_addr <= cmpr_addr_lat_dout[11..7]
    tick_enable <= cmpr_addr_lat_dout[12]
    cmpr_data_lat_en <= lit(1, width: 1)
    cmpr_data <= cmpr_data_lat_dout
    tick_cmp_din0 <= cat(cmpr_data[63..7], lit(0, width: 1).replicate(7))
    tick_cmp_din1 <= cat(lit(1, width: 1), tick[62..7], lit(0, width: 1).replicate(7))
    asi_lat_din0 <= cat(lit(0, width: 1), tick)
    asi_data <= asi_lat_dout
    cmpsel <= cmpsel_lat_dout
    mbist_mux_din0 <= cmpr_data[31..0]
    mbist_mux_din1 <= cmpr_data[63..32]
    mbist_mux_din2 <= cel_ecc.replicate(4)
    mbist_mux_sel0 <= cmpsel[0]
    mbist_mux_sel1 <= cmpsel[1]
    mbist_data <= mbist_mux_dout
    address0_m_lat_din <= cat(exu_address0_e, address0_m)
    address0_m_lat_en <= lit(1, width: 1)
    tic_exu_address0_b <= address0_m_lat_dout[1..0]
    address0_m <= address0_m_lat_dout[3..2]
    tic_exu_address0_m <= address0_m_lat_dout[49..4]
    address1_m_lat_din <= cat(exu_address1_e, address1_m)
    address1_m_lat_en <= lit(1, width: 1)
    tic_exu_address1_b <= address1_m_lat_dout[1..0]
    address1_m <= address1_m_lat_dout[3..2]
    tic_exu_address1_m <= address1_m_lat_dout[49..4]
    unused_0_0 <= tick_inc_dout[63]
    unused <= cat(tick_inc_cout, unused_0_0)
  end
end
