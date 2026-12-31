# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_cer_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_cer_dp.v:35 (fixed configuration)
class TluCerDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_cer_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :asi_rd_cerer
  input :asi_rd_ceter
  input :asi_wr_cerer
  input :asi_ceter_tid, width: 3
  input :asi_wr_ceter
  input :asi_wr_data, width: 64
  input :cth_asi_data, width: 64
  output :scan_out
  output :cer_asi_data, width: 64
  output :tlu_cerer_ittp
  output :tlu_cerer_itdp
  output :tlu_cerer_ittm
  output :tlu_cerer_hwtwmu
  output :tlu_cerer_hwtwl2
  output :tlu_cerer_icl2c
  output :tlu_cerer_icl2u
  output :tlu_cerer_icl2nd
  output :tlu_cerer_irf
  output :tlu_cerer_frf
  output :tlu_cerer_dttp
  output :tlu_cerer_dttm
  output :tlu_cerer_dtdp
  output :tlu_cerer_dcl2c
  output :tlu_cerer_dcl2u
  output :tlu_cerer_dcl2nd
  output :tlu_cerer_sbdlc
  output :tlu_cerer_sbdlu
  output :tlu_cerer_mrau
  output :tlu_cerer_tsac
  output :tlu_cerer_tsau
  output :tlu_cerer_scac
  output :tlu_cerer_scau
  output :tlu_cerer_tccp
  output :tlu_cerer_tcup
  output :tlu_cerer_sbapp
  output :tlu_cerer_l2c_socc
  output :tlu_cerer_l2u_socu
  output :tlu_cerer_l2nd
  output :tlu_cerer_icvp
  output :tlu_cerer_ictp
  output :tlu_cerer_ictm
  output :tlu_cerer_icdp
  output :tlu_cerer_dcvp
  output :tlu_cerer_dctp
  output :tlu_cerer_dctm
  output :tlu_cerer_dcdp
  output :tlu_cerer_sbdpc
  output :tlu_cerer_sbdpu
  output :tlu_cerer_mamu
  output :tlu_cerer_tccd
  output :tlu_cerer_tcud
  output :tlu_cerer_mal2c
  output :tlu_cerer_mal2u
  output :tlu_cerer_mal2nd
  output :tlu_cerer_cwql2c
  output :tlu_cerer_cwql2u
  output :tlu_cerer_cwql2nd
  output :tlu_ceter_pscce, width: 8
  output :tlu_ceter_de, width: 8
  output :tlu_ceter_dhcce, width: 8

  wire :clk
  wire :stop
  wire :pce_ov
  wire :se
  wire :siclk
  wire :soclk
  wire :wr_data_unused, width: 36
  wire :cerer_lat_scanin
  wire :cerer_lat_scanout
  wire :cerer, width: 64
  wire :ceter, width: 24
  wire :ceter_in, width: 24
  wire :ceter_lat_scanin
  wire :ceter_lat_scanout
  wire :ceter_data, width: 3
  wire :read_data, width: 64
  wire :asi_data, width: 64
  wire :clk_control_buf_din, width: 4
  wire :clk_control_buf_dout, width: 4
  wire :cerer_lat_din, width: 48
  wire :cerer_lat_dout, width: 48
  wire :ceter_mux_din0, width: 24
  wire :ceter_mux_din1, width: 24
  wire :ceter_mux_din2, width: 24
  wire :ceter_mux_din3, width: 24
  wire :ceter_mux_din4, width: 24
  wire :ceter_mux_din5, width: 24
  wire :ceter_mux_din6, width: 24
  wire :ceter_mux_din7, width: 24
  wire :ceter_mux_dout, width: 24
  wire :ceter_lat_dout, width: 24
  wire :ceter_data_mux_din0, width: 3
  wire :ceter_data_mux_din1, width: 3
  wire :ceter_data_mux_din2, width: 3
  wire :ceter_data_mux_din3, width: 3
  wire :ceter_data_mux_din4, width: 3
  wire :ceter_data_mux_din5, width: 3
  wire :ceter_data_mux_din6, width: 3
  wire :ceter_data_mux_din7, width: 3
  wire :ceter_data_mux_dout, width: 3
  wire :read_data_mux_din0, width: 49
  wire :read_data_mux_din1, width: 49
  wire :read_data_mux_dout, width: 49
  wire :asi_data_or_dout, width: 64
  wire :wr_data_unused_0_0
  wire :wr_data_unused_4_2, width: 3
  wire :wr_data_unused_13_12, width: 2
  wire :wr_data_unused_23_19, width: 5
  wire :wr_data_unused_27_27
  wire :wr_data_unused_29_29
  wire :wr_data_unused_35_34, width: 2
  wire :cerer_21_0, width: 22
  wire :cerer_23_23
  wire :cerer_33_27, width: 7
  wire :cerer_40_36, width: 5
  wire :cerer_48_46, width: 3
  wire :cerer_50_50
  wire :cerer_55_52, width: 4
  wire :cerer_59_58, width: 2
  wire :cerer_63_61, width: 3
  wire :read_data_21_0, width: 22
  wire :read_data_23_23
  wire :read_data_33_27, width: 7
  wire :read_data_40_36, width: 5
  wire :read_data_48_46, width: 3
  wire :read_data_50_50
  wire :read_data_55_52, width: 4
  wire :read_data_59_58, width: 2
  wire :read_data_63_60, width: 4

  instance :clk_control_buf, TluCerDpBuffMacroWidth4
  port :clk_control_buf_din => [:clk_control_buf, :din]
  port [:clk_control_buf, :dout] => :clk_control_buf_dout

  instance :cerer_lat, TluCerDpMsffMacroMinbuff1Width48
  port :cerer_lat_din => [:cerer_lat, :din]
  port :clk => [:cerer_lat, :clk]
  port :asi_wr_cerer => [:cerer_lat, :en]
  port :se => [:cerer_lat, :se]
  port :cerer_lat_scanin => [:cerer_lat, :scan_in]
  port :siclk => [:cerer_lat, :siclk]
  port :soclk => [:cerer_lat, :soclk]
  port :pce_ov => [:cerer_lat, :pce_ov]
  port :stop => [:cerer_lat, :stop]
  port [:cerer_lat, :dout] => :cerer_lat_dout
  port [:cerer_lat, :scan_out] => :cerer_lat_scanout

  instance :ceter_mux, TluCerDpMuxMacroMuxAodecPorts8Width24
  port :ceter_mux_din0 => [:ceter_mux, :din0]
  port :ceter_mux_din1 => [:ceter_mux, :din1]
  port :ceter_mux_din2 => [:ceter_mux, :din2]
  port :ceter_mux_din3 => [:ceter_mux, :din3]
  port :ceter_mux_din4 => [:ceter_mux, :din4]
  port :ceter_mux_din5 => [:ceter_mux, :din5]
  port :ceter_mux_din6 => [:ceter_mux, :din6]
  port :ceter_mux_din7 => [:ceter_mux, :din7]
  port :asi_ceter_tid => [:ceter_mux, :sel]
  port [:ceter_mux, :dout] => :ceter_mux_dout

  instance :ceter_lat, TluCerDpMsffMacroWidth24
  port :ceter_in => [:ceter_lat, :din]
  port :clk => [:ceter_lat, :clk]
  port :asi_wr_ceter => [:ceter_lat, :en]
  port :se => [:ceter_lat, :se]
  port :ceter_lat_scanin => [:ceter_lat, :scan_in]
  port :siclk => [:ceter_lat, :siclk]
  port :soclk => [:ceter_lat, :soclk]
  port :pce_ov => [:ceter_lat, :pce_ov]
  port :stop => [:ceter_lat, :stop]
  port [:ceter_lat, :dout] => :ceter_lat_dout
  port [:ceter_lat, :scan_out] => :ceter_lat_scanout

  instance :ceter_data_mux, TluCerDpMuxMacroMuxAodecPorts8Width3
  port :ceter_data_mux_din0 => [:ceter_data_mux, :din0]
  port :ceter_data_mux_din1 => [:ceter_data_mux, :din1]
  port :ceter_data_mux_din2 => [:ceter_data_mux, :din2]
  port :ceter_data_mux_din3 => [:ceter_data_mux, :din3]
  port :ceter_data_mux_din4 => [:ceter_data_mux, :din4]
  port :ceter_data_mux_din5 => [:ceter_data_mux, :din5]
  port :ceter_data_mux_din6 => [:ceter_data_mux, :din6]
  port :ceter_data_mux_din7 => [:ceter_data_mux, :din7]
  port :asi_ceter_tid => [:ceter_data_mux, :sel]
  port [:ceter_data_mux, :dout] => :ceter_data_mux_dout

  instance :read_data_mux, TluCerDpMuxMacroDmux8xMuxAonpePorts2Width49
  port :read_data_mux_din0 => [:read_data_mux, :din0]
  port :asi_rd_cerer => [:read_data_mux, :sel0]
  port :read_data_mux_din1 => [:read_data_mux, :din1]
  port :asi_rd_ceter => [:read_data_mux, :sel1]
  port [:read_data_mux, :dout] => :read_data_mux_dout

  instance :asi_data_or, TluCerDpOrMacroPorts2Width64
  port :cth_asi_data => [:asi_data_or, :din0]
  port :asi_data => [:asi_data_or, :din1]
  port [:asi_data_or, :dout] => :asi_data_or_dout

  behavior do
    clk <= l2clk
    stop <= lit(0, width: 1)
    tlu_cerer_ittp <= cerer_lat_dout[47]
    tlu_cerer_itdp <= cerer_lat_dout[46]
    tlu_cerer_ittm <= cerer_lat_dout[45]
    tlu_cerer_hwtwmu <= cerer_lat_dout[44]
    tlu_cerer_hwtwl2 <= cerer_lat_dout[43]
    tlu_cerer_icl2c <= cerer_lat_dout[42]
    tlu_cerer_icl2u <= cerer_lat_dout[41]
    tlu_cerer_icl2nd <= cerer_lat_dout[40]
    tlu_cerer_irf <= cerer_lat_dout[39]
    tlu_cerer_frf <= cerer_50_50
    tlu_cerer_dttp <= cerer_lat_dout[37]
    tlu_cerer_dttm <= cerer_lat_dout[36]
    tlu_cerer_dtdp <= cerer_lat_dout[35]
    tlu_cerer_dcl2c <= cerer_lat_dout[34]
    tlu_cerer_dcl2u <= cerer_lat_dout[33]
    tlu_cerer_dcl2nd <= cerer_lat_dout[32]
    tlu_cerer_sbdlc <= cerer_lat_dout[31]
    tlu_cerer_sbdlu <= cerer_lat_dout[30]
    tlu_cerer_mrau <= cerer_lat_dout[29]
    tlu_cerer_tsac <= cerer_lat_dout[28]
    tlu_cerer_tsau <= cerer_lat_dout[27]
    tlu_cerer_scac <= cerer_lat_dout[26]
    tlu_cerer_scau <= cerer_lat_dout[25]
    tlu_cerer_tccp <= cerer_lat_dout[24]
    tlu_cerer_tcup <= cerer_lat_dout[23]
    tlu_cerer_sbapp <= cerer_23_23
    tlu_cerer_l2c_socc <= cerer_lat_dout[21]
    tlu_cerer_l2u_socu <= cerer_lat_dout[20]
    tlu_cerer_l2nd <= cerer_lat_dout[19]
    tlu_cerer_icvp <= cerer_lat_dout[18]
    tlu_cerer_ictp <= cerer_lat_dout[17]
    tlu_cerer_ictm <= cerer_lat_dout[16]
    tlu_cerer_icdp <= cerer_lat_dout[15]
    tlu_cerer_dcvp <= cerer_lat_dout[14]
    tlu_cerer_dctp <= cerer_lat_dout[13]
    tlu_cerer_dctm <= cerer_lat_dout[12]
    tlu_cerer_dcdp <= cerer_lat_dout[11]
    tlu_cerer_sbdpc <= cerer_lat_dout[10]
    tlu_cerer_sbdpu <= cerer_lat_dout[9]
    tlu_cerer_mamu <= cerer_lat_dout[8]
    tlu_cerer_tccd <= cerer_lat_dout[7]
    tlu_cerer_tcud <= cerer_lat_dout[6]
    tlu_cerer_mal2c <= cerer_lat_dout[5]
    tlu_cerer_mal2u <= cerer_lat_dout[4]
    tlu_cerer_mal2nd <= cerer_lat_dout[3]
    tlu_cerer_cwql2c <= cerer_lat_dout[2]
    tlu_cerer_cwql2u <= cerer_lat_dout[1]
    tlu_cerer_cwql2nd <= cerer_lat_dout[0]
    tlu_ceter_pscce <= cat(ceter[23], ceter[20], ceter[17], ceter[14], ceter[11], ceter[8], ceter[5], ceter[2])
    tlu_ceter_de <= cat(ceter[22], ceter[19], ceter[16], ceter[13], ceter[10], ceter[7], ceter[4], ceter[1])
    tlu_ceter_dhcce <= cat(ceter[21], ceter[18], ceter[15], ceter[12], ceter[9], ceter[6], ceter[3], ceter[0])
    asi_data <= cat(
      read_data_63_60, read_data_59_58, lit(0, width: 1).replicate(2), read_data_55_52,
      lit(0, width: 1).replicate(1), read_data_50_50, lit(0, width: 1).replicate(1), read_data_48_46,
      lit(0, width: 1).replicate(5), read_data_40_36, lit(0, width: 1).replicate(2), read_data_33_27,
      lit(0, width: 1).replicate(3), read_data_23_23, lit(0, width: 1).replicate(1), read_data_21_0
    )
    cerer_lat_scanin <= scan_in
    ceter_lat_scanin <= cerer_lat_scanout
    scan_out <= ceter_lat_scanout
    clk_control_buf_din <= cat(tcu_pce_ov, tcu_scan_en, spc_aclk, spc_bclk)
    soclk <= clk_control_buf_dout[0]
    siclk <= clk_control_buf_dout[1]
    se <= clk_control_buf_dout[2]
    pce_ov <= clk_control_buf_dout[3]
    cerer_lat_din <= cat(
      asi_wr_data[63..61], asi_wr_data[59..58], asi_wr_data[55..52], asi_wr_data[50],
      asi_wr_data[48..46], asi_wr_data[40..36], asi_wr_data[33..27], asi_wr_data[23],
      asi_wr_data[21..0]
    )
    ceter_mux_din0 <= cat(ceter[23..3], asi_wr_data[62..60])
    ceter_mux_din1 <= cat(ceter[23..6], asi_wr_data[62..60], ceter[2..0])
    ceter_mux_din2 <= cat(ceter[23..9], asi_wr_data[62..60], ceter[5..0])
    ceter_mux_din3 <= cat(ceter[23..12], asi_wr_data[62..60], ceter[8..0])
    ceter_mux_din4 <= cat(ceter[23..15], asi_wr_data[62..60], ceter[11..0])
    ceter_mux_din5 <= cat(ceter[23..18], asi_wr_data[62..60], ceter[14..0])
    ceter_mux_din6 <= cat(ceter[23..21], asi_wr_data[62..60], ceter[17..0])
    ceter_mux_din7 <= cat(asi_wr_data[62..60], ceter[20..0])
    ceter_in <= ceter_mux_dout
    ceter <= ceter_lat_dout
    ceter_data_mux_din0 <= ceter[2..0]
    ceter_data_mux_din1 <= ceter[5..3]
    ceter_data_mux_din2 <= ceter[8..6]
    ceter_data_mux_din3 <= ceter[11..9]
    ceter_data_mux_din4 <= ceter[14..12]
    ceter_data_mux_din5 <= ceter[17..15]
    ceter_data_mux_din6 <= ceter[20..18]
    ceter_data_mux_din7 <= ceter[23..21]
    ceter_data <= ceter_data_mux_dout
    read_data_mux_din0 <= cat(
      cerer_63_61, lit(0, width: 1), cerer_59_58, cerer_55_52, cerer_50_50, cerer_48_46, cerer_40_36,
      cerer_33_27, cerer_23_23, cerer_21_0
    )
    read_data_mux_din1 <= cat(lit(0, width: 1), ceter_data, lit(0, width: 1).replicate(45))
    cer_asi_data <= asi_data_or_dout
    wr_data_unused_0_0 <= asi_wr_data[22]
    wr_data_unused_4_2 <= asi_wr_data[26..24]
    wr_data_unused_13_12 <= asi_wr_data[35..34]
    wr_data_unused_23_19 <= asi_wr_data[45..41]
    wr_data_unused_27_27 <= asi_wr_data[49]
    wr_data_unused_29_29 <= asi_wr_data[51]
    wr_data_unused_35_34 <= asi_wr_data[57..56]
    wr_data_unused <= cat(
      wr_data_unused_35_34, lit(0, width: 4), wr_data_unused_29_29, lit(0, width: 1),
      wr_data_unused_27_27, lit(0, width: 3), wr_data_unused_23_19, lit(0, width: 5),
      wr_data_unused_13_12, lit(0, width: 7), wr_data_unused_4_2, lit(0, width: 1),
      wr_data_unused_0_0
    )
    cerer_21_0 <= cerer_lat_dout[21..0]
    cerer_23_23 <= cerer_lat_dout[22]
    cerer_33_27 <= cerer_lat_dout[29..23]
    cerer_40_36 <= cerer_lat_dout[34..30]
    cerer_48_46 <= cerer_lat_dout[37..35]
    cerer_50_50 <= cerer_lat_dout[38]
    cerer_55_52 <= cerer_lat_dout[42..39]
    cerer_59_58 <= cerer_lat_dout[44..43]
    cerer_63_61 <= cerer_lat_dout[47..45]
    cerer <= cat(
      cerer_63_61, lit(0, width: 1), cerer_59_58, lit(0, width: 2), cerer_55_52, lit(0, width: 1),
      cerer_50_50, lit(0, width: 1), cerer_48_46, lit(0, width: 5), cerer_40_36, lit(0, width: 2),
      cerer_33_27, lit(0, width: 3), cerer_23_23, lit(0, width: 1), cerer_21_0
    )
    read_data_21_0 <= read_data_mux_dout[21..0]
    read_data_23_23 <= read_data_mux_dout[22]
    read_data_33_27 <= read_data_mux_dout[29..23]
    read_data_40_36 <= read_data_mux_dout[34..30]
    read_data_48_46 <= read_data_mux_dout[37..35]
    read_data_50_50 <= read_data_mux_dout[38]
    read_data_55_52 <= read_data_mux_dout[42..39]
    read_data_59_58 <= read_data_mux_dout[44..43]
    read_data_63_60 <= read_data_mux_dout[48..45]
    read_data <= cat(
      read_data_63_60, read_data_59_58, lit(0, width: 2), read_data_55_52, lit(0, width: 1),
      read_data_50_50, lit(0, width: 1), read_data_48_46, lit(0, width: 5), read_data_40_36,
      lit(0, width: 2), read_data_33_27, lit(0, width: 3), read_data_23_23, lit(0, width: 1),
      read_data_21_0
    )
  end
end
