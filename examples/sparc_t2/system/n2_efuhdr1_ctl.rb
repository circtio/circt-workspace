# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_efuhdr1_ctl.v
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

# libs/rtl/n2_efuhdr1_ctl.v:35 (fixed configuration)
class N2Efuhdr1Ctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_efuhdr1_ctl"
  end

  input :efu_hdr_write_data
  input :efu_hdr_xfer_en
  input :efu_hdr_clr
  output :hdr_efu_read_data
  output :hdr_efu_xfer_en
  output :hdr_sram_rvalue, width: 11
  output :hdr_sram_rid, width: 11
  output :hdr_sram_wr_en
  output :hdr_sram_red_clr
  input :sram_hdr_read_data, width: 11
  input :l2clk
  input :io_cmp_sync_en
  input :cmp_io_sync_en
  input :tcu_pce_ov
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_scan_en
  input :tcu_clk_stop
  input :scan_in
  output :scan_out

  wire :stop
  wire :se
  wire :l1clk_cmp
  wire :ff_cmp_io_sync_en_scanin
  wire :ff_cmp_io_sync_en_scanout
  wire :cmp_io_sync_en_r1
  wire :ff_io_cmp_sync_en_scanin
  wire :ff_io_cmp_sync_en_scanout
  wire :io_cmp_sync_en_r1
  wire :ff_input_all_enable_scanin
  wire :ff_input_all_enable_scanout
  wire :efu_hdr_xfer_en_r1
  wire :efu_hdr_write_data_r1
  wire :efu_hdr_clr_r1
  wire :efu_hdr_xfer_en_r2
  wire :efu_instr, width: 22
  wire :instr, width: 22
  wire :sram_read_data, width: 22
  wire :received_instr, width: 22
  wire :rdcount, width: 5
  wire :sync_read, width: 22
  wire :dispatch_read_data
  wire :load_shift_reg
  wire :ff_receiver_instr_slice_scanin
  wire :ff_receiver_instr_slice_scanout
  wire :data_en_io_cmp
  wire :count, width: 5
  wire :wr_en
  wire :sync_instr, width: 22
  wire :read_en_io_cmp
  wire :ff_sync_sram_data_scanin
  wire :ff_sync_sram_data_scanout
  wire :ff_sync_read_data_scanin
  wire :ff_sync_read_data_scanout
  wire :ff_sync_sram_clr_scanin
  wire :ff_sync_sram_clr_scanout
  wire :sync_clr
  wire :ff_sync_sram_wr_scanin
  wire :ff_sync_sram_wr_scanout
  wire :sync_wr
  wire :load_en
  wire :ld_rd_en
  wire :reset_count
  wire :rdreset_count
  wire :count_in, width: 5
  wire :rdcount_in, width: 5
  wire :ff_counter_slice_scanin
  wire :ff_counter_slice_scanout
  wire :ff_rd_counter_scanin
  wire :ff_rd_counter_scanout
  wire :spares_cmp_scanin
  wire :spares_cmp_scanout
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :clkgen_l1clk_l1en
  wire :ff_input_all_enable_din, width: 4
  wire :ff_input_all_enable_dout, width: 4
  wire :ff_receiver_instr_slice_din, width: 22
  wire :ff_receiver_instr_slice_dout, width: 22
  wire :ff_sync_sram_data_din, width: 22
  wire :ff_sync_sram_data_dout, width: 22
  wire :ff_sync_read_data_din, width: 22
  wire :ff_sync_read_data_dout, width: 22
  wire :ff_counter_slice_dout, width: 5
  wire :ff_rd_counter_dout, width: 5

  instance :clkgen_l1clk, L1clkhdrCtlMacro
  port :l2clk => [:clkgen_l1clk, :l2clk]
  port :clkgen_l1clk_l1en => [:clkgen_l1clk, :l1en]
  port :pce_ov => [:clkgen_l1clk, :pce_ov]
  port :stop => [:clkgen_l1clk, :stop]
  port :se => [:clkgen_l1clk, :se]
  port [:clkgen_l1clk, :l1clk] => :l1clk_cmp

  instance :ff_cmp_io_sync_en, MsffCtlMacroWidth1
  port :cmp_io_sync_en => [:ff_cmp_io_sync_en, :din]
  port :l1clk_cmp => [:ff_cmp_io_sync_en, :l1clk]
  port :ff_cmp_io_sync_en_scanin => [:ff_cmp_io_sync_en, :scan_in]
  port :siclk => [:ff_cmp_io_sync_en, :siclk]
  port :soclk => [:ff_cmp_io_sync_en, :soclk]
  port [:ff_cmp_io_sync_en, :dout] => :cmp_io_sync_en_r1
  port [:ff_cmp_io_sync_en, :scan_out] => :ff_cmp_io_sync_en_scanout

  instance :ff_io_cmp_sync_en, MsffCtlMacroWidth1
  port :io_cmp_sync_en => [:ff_io_cmp_sync_en, :din]
  port :l1clk_cmp => [:ff_io_cmp_sync_en, :l1clk]
  port :ff_io_cmp_sync_en_scanin => [:ff_io_cmp_sync_en, :scan_in]
  port :siclk => [:ff_io_cmp_sync_en, :siclk]
  port :soclk => [:ff_io_cmp_sync_en, :soclk]
  port [:ff_io_cmp_sync_en, :dout] => :io_cmp_sync_en_r1
  port [:ff_io_cmp_sync_en, :scan_out] => :ff_io_cmp_sync_en_scanout

  instance :ff_input_all_enable, MsffCtlMacroEn1Width4
  port :ff_input_all_enable_din => [:ff_input_all_enable, :din]
  port :io_cmp_sync_en_r1 => [:ff_input_all_enable, :en]
  port :l1clk_cmp => [:ff_input_all_enable, :l1clk]
  port :ff_input_all_enable_scanin => [:ff_input_all_enable, :scan_in]
  port :siclk => [:ff_input_all_enable, :siclk]
  port :soclk => [:ff_input_all_enable, :soclk]
  port [:ff_input_all_enable, :dout] => :ff_input_all_enable_dout
  port [:ff_input_all_enable, :scan_out] => :ff_input_all_enable_scanout

  instance :ff_receiver_instr_slice, MsffCtlMacroEn1Width22
  port :ff_receiver_instr_slice_din => [:ff_receiver_instr_slice, :din]
  port :io_cmp_sync_en_r1 => [:ff_receiver_instr_slice, :en]
  port :l1clk_cmp => [:ff_receiver_instr_slice, :l1clk]
  port :ff_receiver_instr_slice_scanin => [:ff_receiver_instr_slice, :scan_in]
  port :siclk => [:ff_receiver_instr_slice, :siclk]
  port :soclk => [:ff_receiver_instr_slice, :soclk]
  port [:ff_receiver_instr_slice, :dout] => :ff_receiver_instr_slice_dout
  port [:ff_receiver_instr_slice, :scan_out] => :ff_receiver_instr_slice_scanout

  instance :ff_sync_sram_data, MsffCtlMacroEn1Width22
  port :ff_sync_sram_data_din => [:ff_sync_sram_data, :din]
  port :io_cmp_sync_en_r1 => [:ff_sync_sram_data, :en]
  port :l1clk_cmp => [:ff_sync_sram_data, :l1clk]
  port :ff_sync_sram_data_scanin => [:ff_sync_sram_data, :scan_in]
  port :siclk => [:ff_sync_sram_data, :siclk]
  port :soclk => [:ff_sync_sram_data, :soclk]
  port [:ff_sync_sram_data, :dout] => :ff_sync_sram_data_dout
  port [:ff_sync_sram_data, :scan_out] => :ff_sync_sram_data_scanout

  instance :ff_sync_read_data, MsffCtlMacroEn1Width22
  port :ff_sync_read_data_din => [:ff_sync_read_data, :din]
  port :cmp_io_sync_en_r1 => [:ff_sync_read_data, :en]
  port :l1clk_cmp => [:ff_sync_read_data, :l1clk]
  port :ff_sync_read_data_scanin => [:ff_sync_read_data, :scan_in]
  port :siclk => [:ff_sync_read_data, :siclk]
  port :soclk => [:ff_sync_read_data, :soclk]
  port [:ff_sync_read_data, :dout] => :ff_sync_read_data_dout
  port [:ff_sync_read_data, :scan_out] => :ff_sync_read_data_scanout

  instance :ff_sync_sram_clr, MsffCtlMacroEn1Width1
  port :efu_hdr_clr_r1 => [:ff_sync_sram_clr, :din]
  port :io_cmp_sync_en_r1 => [:ff_sync_sram_clr, :en]
  port :l1clk_cmp => [:ff_sync_sram_clr, :l1clk]
  port :ff_sync_sram_clr_scanin => [:ff_sync_sram_clr, :scan_in]
  port :siclk => [:ff_sync_sram_clr, :siclk]
  port :soclk => [:ff_sync_sram_clr, :soclk]
  port [:ff_sync_sram_clr, :dout] => :sync_clr
  port [:ff_sync_sram_clr, :scan_out] => :ff_sync_sram_clr_scanout

  instance :ff_sync_sram_wr, MsffCtlMacroEn1Width1
  port :wr_en => [:ff_sync_sram_wr, :din]
  port :io_cmp_sync_en_r1 => [:ff_sync_sram_wr, :en]
  port :l1clk_cmp => [:ff_sync_sram_wr, :l1clk]
  port :ff_sync_sram_wr_scanin => [:ff_sync_sram_wr, :scan_in]
  port :siclk => [:ff_sync_sram_wr, :siclk]
  port :soclk => [:ff_sync_sram_wr, :soclk]
  port [:ff_sync_sram_wr, :dout] => :sync_wr
  port [:ff_sync_sram_wr, :scan_out] => :ff_sync_sram_wr_scanout

  instance :ff_counter_slice, MsffCtlMacroEn1Width5
  port :count_in => [:ff_counter_slice, :din]
  port :io_cmp_sync_en_r1 => [:ff_counter_slice, :en]
  port :l1clk_cmp => [:ff_counter_slice, :l1clk]
  port :ff_counter_slice_scanin => [:ff_counter_slice, :scan_in]
  port :siclk => [:ff_counter_slice, :siclk]
  port :soclk => [:ff_counter_slice, :soclk]
  port [:ff_counter_slice, :dout] => :ff_counter_slice_dout
  port [:ff_counter_slice, :scan_out] => :ff_counter_slice_scanout

  instance :ff_rd_counter, MsffCtlMacroEn1Width5
  port :rdcount_in => [:ff_rd_counter, :din]
  port :io_cmp_sync_en_r1 => [:ff_rd_counter, :en]
  port :l1clk_cmp => [:ff_rd_counter, :l1clk]
  port :ff_rd_counter_scanin => [:ff_rd_counter, :scan_in]
  port :siclk => [:ff_rd_counter, :siclk]
  port :soclk => [:ff_rd_counter, :soclk]
  port [:ff_rd_counter, :dout] => :ff_rd_counter_dout
  port [:ff_rd_counter, :scan_out] => :ff_rd_counter_scanout

  instance :spares_cmp, SpareCtlMacroNum4
  port :l1clk_cmp => [:spares_cmp, :l1clk]
  port :spares_cmp_scanin => [:spares_cmp, :scan_in]
  port :siclk => [:spares_cmp, :siclk]
  port :soclk => [:spares_cmp, :soclk]
  port [:spares_cmp, :scan_out] => :spares_cmp_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= tcu_clk_stop
    siclk <= tcu_aclk
    soclk <= tcu_bclk
    se <= tcu_scan_en
    efu_instr <= cat(instr[20..0], efu_hdr_write_data_r1)
    sram_read_data <= cat(instr[21..11], sram_hdr_read_data)
    _received_instr_1 = mux((rdcount == lit(23, width: 5)), sync_read, mux(dispatch_read_data, cat(instr[20..0], lit(0, width: 1)), lit(0, width: 22)))
    received_instr <= mux(efu_hdr_xfer_en_r1, efu_instr, _received_instr_1)
    load_shift_reg <= ((efu_hdr_xfer_en_r1 | dispatch_read_data) | (rdcount == lit(23, width: 5)))
    data_en_io_cmp <= ((count == lit(8, width: 5)) & io_cmp_sync_en_r1)
    wr_en <= ((count == lit(7, width: 5)) & (~sync_instr[21]))
    read_en_io_cmp <= ((count == lit(1, width: 5)) & cmp_io_sync_en_r1)
    load_en <= ((~efu_hdr_xfer_en_r2) & efu_hdr_xfer_en_r1)
    ld_rd_en <= (count == lit(1, width: 5))
    reset_count <= (count == lit(0, width: 5))
    rdreset_count <= (rdcount == lit(0, width: 5))
    count_in <= mux(load_en, lit(29, width: 5), mux(reset_count, lit(0, width: 5), (count - lit(1, width: 5))))
    rdcount_in <= mux(ld_rd_en, lit(23, width: 5), mux(rdreset_count, lit(0, width: 5), (rdcount - lit(1, width: 5))))
    hdr_sram_rvalue <= sync_instr[10..0]
    hdr_sram_rid <= sync_instr[21..11]
    hdr_sram_red_clr <= sync_clr
    hdr_sram_wr_en <= sync_wr
    dispatch_read_data <= ((rdcount < lit(23, width: 5)) & (rdcount != lit(0, width: 5)))
    hdr_efu_read_data <= instr[21]
    hdr_efu_xfer_en <= dispatch_read_data
    ff_cmp_io_sync_en_scanin <= scan_in
    ff_io_cmp_sync_en_scanin <= ff_cmp_io_sync_en_scanout
    ff_input_all_enable_scanin <= ff_io_cmp_sync_en_scanout
    ff_receiver_instr_slice_scanin <= ff_input_all_enable_scanout
    ff_counter_slice_scanin <= ff_receiver_instr_slice_scanout
    ff_sync_sram_data_scanin <= ff_counter_slice_scanout
    ff_sync_read_data_scanin <= ff_sync_sram_data_scanout
    ff_sync_sram_clr_scanin <= ff_sync_read_data_scanout
    ff_sync_sram_wr_scanin <= ff_sync_sram_clr_scanout
    ff_rd_counter_scanin <= ff_sync_sram_wr_scanout
    spares_cmp_scanin <= ff_rd_counter_scanout
    scan_out <= spares_cmp_scanout
    clkgen_l1clk_l1en <= lit(1, width: 1)
    ff_input_all_enable_din <= cat(efu_hdr_xfer_en, efu_hdr_write_data, efu_hdr_clr, efu_hdr_xfer_en_r1)
    efu_hdr_xfer_en_r2 <= ff_input_all_enable_dout[0]
    efu_hdr_clr_r1 <= ff_input_all_enable_dout[1]
    efu_hdr_write_data_r1 <= ff_input_all_enable_dout[2]
    efu_hdr_xfer_en_r1 <= ff_input_all_enable_dout[3]
    ff_receiver_instr_slice_din <= mux(load_shift_reg, received_instr, instr)
    instr <= ff_receiver_instr_slice_dout
    ff_sync_sram_data_din <= mux((count == lit(8, width: 5)), instr, sync_instr)
    sync_instr <= ff_sync_sram_data_dout
    ff_sync_read_data_din <= mux((count == lit(1, width: 5)), sram_read_data, sync_read)
    sync_read <= ff_sync_read_data_dout
    count <= ff_counter_slice_dout
    rdcount <= ff_rd_counter_dout
  end
end
