# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_ase_dp.v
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

# design/sys/iop/spc/mmu/rtl/mmu_ase_dp.v:35 (fixed configuration)
class MmuAseDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_ase_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_dectest
  input :tcu_muxtest
  input :lsu_va_b, width: 48
  input :lsu_context_b, width: 13
  input :asi_rd_tsb_cfg_0_2
  input :asi_rd_tsb_cfg_1_3
  input :asi_rd_real_range
  input :asi_rd_physical_offset
  input :asi_sel_mra_0_in
  input :asi_mra_wr_en_next
  input :asi_mra_wr_data, width: 64
  input :asd0_rd_data, width: 82
  input :asd1_rd_data, width: 82
  input :asd0_itte_tag_data_, width: 48
  input :asd1_itte_tag_data_, width: 48
  input :asi_mbist_run
  input :asi_ecc_cmpsel_in
  input :asi_ase_cmpsel_in, width: 2
  input :asi_mbist_wdata, width: 8
  input :asi_ase_compare_data, width: 8
  input :mel0_parity, width: 2
  input :mel1_parity, width: 2
  output :scan_out
  output :ase_mra_wr_data, width: 82
  output :ase_mra_wr_data_minbuf, width: 82
  output :ase_mra_rd_data, width: 64
  output :ase_lsu_va_w, width: 35
  output :ase_lsu_context_w, width: 13
  output :ase_mbd_mbist_data, width: 32
  output :mmu_itte_tag_data, width: 48

  wire :en
  wire :clk
  wire :stop
  wire :test
  wire :pce_ov
  wire :se
  wire :siclk
  wire :soclk
  wire :lsu_context_w_lat_scanin
  wire :lsu_context_w_lat_scanout
  wire :compare_data, width: 8
  wire :mbist_cmpsel, width: 2
  wire :ecc_cmpsel
  wire :sel_mra_0
  wire :lsu_va_w_lat_scanin
  wire :lsu_va_w_lat_scanout
  wire :lsu_va_w, width: 35
  wire :mra_rd_data, width: 82
  wire :wr_data_unused, width: 7
  wire :wr_1_mux_scanin
  wire :wr_1_mux_scanout
  wire :wr_0_mux_scanin
  wire :wr_0_mux_scanout
  wire :mra_parity, width: 2
  wire :tcu_muxtest_rep0
  wire :clk_control_buf_din, width: 4
  wire :clk_control_buf_dout, width: 4
  wire :lsu_context_w_lat_din, width: 25
  wire :lsu_context_w_lat_dout, width: 25
  wire :lsu_va_w_lat_din, width: 35
  wire :lsu_va_w_lat_dout, width: 35
  wire :mra_rd_data_1_mux_din0, width: 24
  wire :mra_rd_data_1_mux_din1, width: 24
  wire :mra_rd_data_1_mux_dout, width: 24
  wire :mra_rd_data_0_mux_din0, width: 58
  wire :mra_rd_data_0_mux_din1, width: 58
  wire :mra_rd_data_0_mux_dout, width: 58
  wire :mra_rd_mux_din0, width: 64
  wire :mra_rd_mux_din1, width: 64
  wire :mra_rd_mux_din2, width: 64
  wire :mra_rd_mux_din3, width: 64
  wire :mra_rd_mux_dout, width: 64
  wire :wr_1_mux_din0, width: 24
  wire :wr_1_mux_din1, width: 24
  wire :wr_1_mux_din2, width: 24
  wire :wr_1_mux_din3, width: 24
  wire :wr_1_mux_dout, width: 24
  wire :wr_1_minbuf_din, width: 24
  wire :wr_1_minbuf_dout, width: 24
  wire :wr_0_mux_din0, width: 58
  wire :wr_0_mux_din1, width: 58
  wire :wr_0_mux_din2, width: 58
  wire :wr_0_mux_din3, width: 58
  wire :wr_0_mux_din4, width: 58
  wire :wr_0_mux_dout, width: 58
  wire :wr_0_minbuf_din, width: 58
  wire :wr_0_minbuf_dout, width: 58
  wire :itte_tag_data_nand_dout, width: 48
  wire :mbist_ecc_mux_dout, width: 2
  wire :mbist_mux_din0, width: 32
  wire :mbist_mux_din1, width: 32
  wire :mbist_mux_din2, width: 32
  wire :mbist_mux_din3, width: 32
  wire :mbist_mux_din4, width: 32
  wire :mbist_mux_din5, width: 32
  wire :mbist_mux_din6, width: 32
  wire :mbist_mux_din7, width: 32
  wire :mbist_mux_sel, width: 3
  wire :mbist_mux_dout, width: 32

  instance :clk_control_buf, MmuAseDpBuffMacroWidth4
  port :clk_control_buf_din => [:clk_control_buf, :din]
  port [:clk_control_buf, :dout] => :clk_control_buf_dout

  instance :lsu_context_w_lat, MmuAseDpMsffMacroStack58cWidth25
  port :lsu_context_w_lat_din => [:lsu_context_w_lat, :din]
  port :clk => [:lsu_context_w_lat, :clk]
  port :en => [:lsu_context_w_lat, :en]
  port :se => [:lsu_context_w_lat, :se]
  port :lsu_context_w_lat_scanin => [:lsu_context_w_lat, :scan_in]
  port :siclk => [:lsu_context_w_lat, :siclk]
  port :soclk => [:lsu_context_w_lat, :soclk]
  port :pce_ov => [:lsu_context_w_lat, :pce_ov]
  port :stop => [:lsu_context_w_lat, :stop]
  port [:lsu_context_w_lat, :dout] => :lsu_context_w_lat_dout
  port [:lsu_context_w_lat, :scan_out] => :lsu_context_w_lat_scanout

  instance :lsu_va_w_lat, MmuAseDpMsffMacroLeft13Stack58cWidth35
  port :lsu_va_w_lat_din => [:lsu_va_w_lat, :din]
  port :clk => [:lsu_va_w_lat, :clk]
  port :en => [:lsu_va_w_lat, :en]
  port :se => [:lsu_va_w_lat, :se]
  port :lsu_va_w_lat_scanin => [:lsu_va_w_lat, :scan_in]
  port :siclk => [:lsu_va_w_lat, :siclk]
  port :soclk => [:lsu_va_w_lat, :soclk]
  port :pce_ov => [:lsu_va_w_lat, :pce_ov]
  port :stop => [:lsu_va_w_lat, :stop]
  port [:lsu_va_w_lat, :dout] => :lsu_va_w_lat_dout
  port [:lsu_va_w_lat, :scan_out] => :lsu_va_w_lat_scanout

  instance :mra_rd_data_1_mux, MmuAseDpMuxMacroMuxAopePorts2Stack58cWidth24
  port :mra_rd_data_1_mux_din0 => [:mra_rd_data_1_mux, :din0]
  port :mra_rd_data_1_mux_din1 => [:mra_rd_data_1_mux, :din1]
  port :sel_mra_0 => [:mra_rd_data_1_mux, :sel0]
  port [:mra_rd_data_1_mux, :dout] => :mra_rd_data_1_mux_dout

  instance :mra_rd_data_0_mux, MmuAseDpMuxMacroMuxAopePorts2Stack58cWidth58
  port :mra_rd_data_0_mux_din0 => [:mra_rd_data_0_mux, :din0]
  port :mra_rd_data_0_mux_din1 => [:mra_rd_data_0_mux, :din1]
  port :sel_mra_0 => [:mra_rd_data_0_mux, :sel0]
  port [:mra_rd_data_0_mux, :dout] => :mra_rd_data_0_mux_dout

  instance :mra_rd_mux, MmuAseDpMuxMacroMuxAonpePorts4Width64
  port :mra_rd_mux_din0 => [:mra_rd_mux, :din0]
  port :asi_rd_tsb_cfg_0_2 => [:mra_rd_mux, :sel0]
  port :mra_rd_mux_din1 => [:mra_rd_mux, :din1]
  port :asi_rd_tsb_cfg_1_3 => [:mra_rd_mux, :sel1]
  port :mra_rd_mux_din2 => [:mra_rd_mux, :din2]
  port :asi_rd_real_range => [:mra_rd_mux, :sel2]
  port :mra_rd_mux_din3 => [:mra_rd_mux, :din3]
  port :asi_rd_physical_offset => [:mra_rd_mux, :sel3]
  port [:mra_rd_mux, :dout] => :mra_rd_mux_dout

  instance :wr_1_mux, MmuAseDpMsffMacroMuxAopePorts4Stack58cWidth24
  port :wr_1_mux_din0 => [:wr_1_mux, :din0]
  port :wr_1_mux_din1 => [:wr_1_mux, :din1]
  port :wr_1_mux_din2 => [:wr_1_mux, :din2]
  port :wr_1_mux_din3 => [:wr_1_mux, :din3]
  port :asi_mbist_run => [:wr_1_mux, :sel0]
  port :asi_rd_tsb_cfg_0_2 => [:wr_1_mux, :sel1]
  port :asi_rd_real_range => [:wr_1_mux, :sel2]
  port :clk => [:wr_1_mux, :clk]
  port :asi_mra_wr_en_next => [:wr_1_mux, :en]
  port :se => [:wr_1_mux, :se]
  port :wr_1_mux_scanin => [:wr_1_mux, :scan_in]
  port :siclk => [:wr_1_mux, :siclk]
  port :soclk => [:wr_1_mux, :soclk]
  port :pce_ov => [:wr_1_mux, :pce_ov]
  port :stop => [:wr_1_mux, :stop]
  port [:wr_1_mux, :dout] => :wr_1_mux_dout
  port [:wr_1_mux, :scan_out] => :wr_1_mux_scanout

  instance :wr_1_minbuf, MmuAseDpBuffMacroMinbuff1Stack58cWidth24
  port :wr_1_minbuf_din => [:wr_1_minbuf, :din]
  port [:wr_1_minbuf, :dout] => :wr_1_minbuf_dout

  instance :wr_0_mux, MmuAseDpMsffMacroMuxAopePorts5Stack58cWidth58
  port :wr_0_mux_din0 => [:wr_0_mux, :din0]
  port :wr_0_mux_din1 => [:wr_0_mux, :din1]
  port :wr_0_mux_din2 => [:wr_0_mux, :din2]
  port :wr_0_mux_din3 => [:wr_0_mux, :din3]
  port :wr_0_mux_din4 => [:wr_0_mux, :din4]
  port :asi_mbist_run => [:wr_0_mux, :sel0]
  port :asi_rd_tsb_cfg_0_2 => [:wr_0_mux, :sel1]
  port :asi_rd_tsb_cfg_1_3 => [:wr_0_mux, :sel2]
  port :asi_rd_real_range => [:wr_0_mux, :sel3]
  port :clk => [:wr_0_mux, :clk]
  port :asi_mra_wr_en_next => [:wr_0_mux, :en]
  port :se => [:wr_0_mux, :se]
  port :wr_0_mux_scanin => [:wr_0_mux, :scan_in]
  port :siclk => [:wr_0_mux, :siclk]
  port :soclk => [:wr_0_mux, :soclk]
  port :pce_ov => [:wr_0_mux, :pce_ov]
  port :stop => [:wr_0_mux, :stop]
  port [:wr_0_mux, :dout] => :wr_0_mux_dout
  port [:wr_0_mux, :scan_out] => :wr_0_mux_scanout

  instance :wr_0_minbuf, MmuAseDpBuffMacroMinbuff1Stack58cWidth58
  port :wr_0_minbuf_din => [:wr_0_minbuf, :din]
  port [:wr_0_minbuf, :dout] => :wr_0_minbuf_dout

  instance :itte_tag_data_nand, MmuAseDpNandMacroPorts2Stack58cWidth48
  port :asd0_itte_tag_data_ => [:itte_tag_data_nand, :din0]
  port :asd1_itte_tag_data_ => [:itte_tag_data_nand, :din1]
  port [:itte_tag_data_nand, :dout] => :itte_tag_data_nand_dout

  instance :mbist_ecc_mux, MmuAseDpMuxMacroMuxAopePorts2Stack58cWidth2
  port :mel0_parity => [:mbist_ecc_mux, :din0]
  port :mel1_parity => [:mbist_ecc_mux, :din1]
  port :ecc_cmpsel => [:mbist_ecc_mux, :sel0]
  port [:mbist_ecc_mux, :dout] => :mbist_ecc_mux_dout

  instance :tst_mux_rep0, MmuAseDpBuffMacroDbuff32xWidth1
  port :tcu_muxtest => [:tst_mux_rep0, :din]
  port [:tst_mux_rep0, :dout] => :tcu_muxtest_rep0

  instance :mbist_mux, MmuAseDpMuxMacroMuxPgdecPorts8Stack58cWidth32
  port :mbist_mux_din0 => [:mbist_mux, :din0]
  port :mbist_mux_din1 => [:mbist_mux, :din1]
  port :mbist_mux_din2 => [:mbist_mux, :din2]
  port :mbist_mux_din3 => [:mbist_mux, :din3]
  port :mbist_mux_din4 => [:mbist_mux, :din4]
  port :mbist_mux_din5 => [:mbist_mux, :din5]
  port :mbist_mux_din6 => [:mbist_mux, :din6]
  port :mbist_mux_din7 => [:mbist_mux, :din7]
  port :mbist_mux_sel => [:mbist_mux, :sel]
  port :tcu_muxtest_rep0 => [:mbist_mux, :muxtst]
  port :test => [:mbist_mux, :test]
  port [:mbist_mux, :dout] => :mbist_mux_dout

  behavior do
    en <= lit(1, width: 1)
    clk <= l2clk
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    ase_lsu_va_w <= lsu_va_w
    wr_data_unused <= asi_mra_wr_data[60..54]
    lsu_context_w_lat_scanin <= scan_in
    lsu_va_w_lat_scanin <= lsu_context_w_lat_scanout
    wr_1_mux_scanin <= lsu_va_w_lat_scanout
    wr_0_mux_scanin <= wr_1_mux_scanout
    scan_out <= wr_0_mux_scanout
    clk_control_buf_din <= cat(tcu_pce_ov, tcu_scan_en, spc_aclk, spc_bclk)
    soclk <= clk_control_buf_dout[0]
    siclk <= clk_control_buf_dout[1]
    se <= clk_control_buf_dout[2]
    pce_ov <= clk_control_buf_dout[3]
    lsu_context_w_lat_din <= cat(
      asi_ase_compare_data, asi_ase_cmpsel_in, asi_ecc_cmpsel_in, asi_sel_mra_0_in, lsu_context_b
    )
    ase_lsu_context_w <= lsu_context_w_lat_dout[12..0]
    sel_mra_0 <= lsu_context_w_lat_dout[13]
    ecc_cmpsel <= lsu_context_w_lat_dout[14]
    mbist_cmpsel <= lsu_context_w_lat_dout[16..15]
    compare_data <= lsu_context_w_lat_dout[24..17]
    lsu_va_w_lat_din <= lsu_va_b[47..13]
    lsu_va_w <= lsu_va_w_lat_dout
    mra_rd_data_1_mux_din0 <= asd0_rd_data[81..58]
    mra_rd_data_1_mux_din1 <= asd1_rd_data[81..58]
    mra_rd_data_0_mux_din0 <= asd0_rd_data[57..0]
    mra_rd_data_0_mux_din1 <= asd1_rd_data[57..0]
    mra_rd_mux_din0 <= cat(
      mra_rd_data_1_mux_dout[19..17], lit(0, width: 1).replicate(21),
      cat(mra_rd_data_1_mux_dout[16..0], mra_rd_data_0_mux_dout[57..48]),
      lit(0, width: 1).replicate(4), mra_rd_data_0_mux_dout[47..39]
    )
    mra_rd_mux_din1 <= cat(
      mra_rd_data_0_mux_dout[38..36], lit(0, width: 1).replicate(21), mra_rd_data_0_mux_dout[35..9],
      lit(0, width: 1).replicate(4), mra_rd_data_0_mux_dout[8..0]
    )
    mra_rd_mux_din2 <= cat(
      mra_rd_data_1_mux_dout[23], lit(0, width: 1).replicate(9),
      cat(mra_rd_data_1_mux_dout[22..0], mra_rd_data_0_mux_dout[57..27])
    )
    mra_rd_mux_din3 <= cat(
      lit(0, width: 1).replicate(24), mra_rd_data_0_mux_dout[26..0], lit(0, width: 1).replicate(13)
    )
    ase_mra_rd_data <= mra_rd_mux_dout
    wr_1_mux_din0 <= cat(asi_mbist_wdata[1..0], asi_mbist_wdata, asi_mbist_wdata, asi_mbist_wdata[7..2])
    wr_1_mux_din1 <= cat(
      lit(0, width: 1).replicate(4), asi_mra_wr_data[63..61], asi_mra_wr_data[39..29],
      asi_mra_wr_data[28..23]
    )
    wr_1_mux_din2 <= cat(asi_mra_wr_data[63], asi_mra_wr_data[53..31])
    wr_1_mux_din3 <= mra_rd_data_1_mux_dout
    wr_1_minbuf_din <= wr_1_mux_dout
    wr_0_mux_din0 <= cat(asi_mbist_wdata[1..0], asi_mbist_wdata.replicate(7))
    wr_0_mux_din1 <= cat(asi_mra_wr_data[22..13], asi_mra_wr_data[8..0], mra_rd_data_0_mux_dout[38..0])
    wr_0_mux_din2 <= cat(
      mra_rd_data_0_mux_dout[57..39], asi_mra_wr_data[63..61], asi_mra_wr_data[39..13],
      asi_mra_wr_data[8..0]
    )
    wr_0_mux_din3 <= cat(asi_mra_wr_data[30..0], mra_rd_data_0_mux_dout[26..0])
    wr_0_mux_din4 <= cat(mra_rd_data_0_mux_dout[57..27], asi_mra_wr_data[39..13])
    wr_0_minbuf_din <= wr_0_mux_dout
    mmu_itte_tag_data <= itte_tag_data_nand_dout
    mra_parity <= mbist_ecc_mux_dout
    mbist_mux_din0 <= asd1_rd_data[31..0]
    mbist_mux_din1 <= asd1_rd_data[63..32]
    mbist_mux_din2 <= cat(compare_data, compare_data[7..2], asd1_rd_data[81..64])
    mbist_mux_din3 <= cat(compare_data.replicate(3), compare_data[7..4], mra_parity, compare_data[1..0])
    mbist_mux_din4 <= asd0_rd_data[31..0]
    mbist_mux_din5 <= asd0_rd_data[63..32]
    mbist_mux_din6 <= cat(compare_data, compare_data[7..2], asd0_rd_data[81..64])
    mbist_mux_din7 <= cat(compare_data.replicate(3), compare_data[7..4], mra_parity, compare_data[1..0])
    mbist_mux_sel <= cat(sel_mra_0, mbist_cmpsel)
    ase_mbd_mbist_data <= mbist_mux_dout
    mra_rd_data <= cat(mra_rd_data_1_mux_dout, mra_rd_data_0_mux_dout)
    ase_mra_wr_data <= cat(wr_1_mux_dout, wr_0_mux_dout)
    ase_mra_wr_data_minbuf <= cat(wr_1_minbuf_dout, wr_0_minbuf_dout)
  end
end
