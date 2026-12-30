# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_gl_rstce_rtl.v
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

# design/sys/iop/analog/bw_clk/rtl/bw_clk_gl_rstce_rtl.v:22 (fixed configuration)
class BwClkGlRstceRtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_gl_rstce_rtl"
  end

  input :sd, width: 14
  input :cmp_agdbginit_l
  output :jbus_rx_sync_c0
  output :grst_l_c0
  output :grst_l_c1
  output :grst_l_c2
  output :grst_l_c3
  output :grst_l_c4
  output :grst_l_c5
  output :grst_l_c6
  output :grst_l_c7
  output :so, width: 14
  output :gclk_ccx_cken
  output :gclk_scdata0_cken
  output :gclk_scbuf3_cken
  output :gclk_scbuf2_cken
  output :gclk_scbuf1_cken
  output :gclk_scbuf0_cken
  output :gclk_jbi_cken
  output :gclk_spc7_cken
  output :gclk_spc6_cken
  output :gclk_spc5_cken
  output :gclk_spc4_cken
  output :gclk_spc3_cken
  output :gclk_spc2_cken
  output :gclk_spc1_cken
  output :gclk_spc0_cken
  output :gclk_sctag3_cken
  output :gclk_sctag2_cken
  output :gclk_sctag1_cken
  output :gclk_sctag0_cken
  output :gclk_scdata3_cken
  output :gclk_scdata2_cken
  output :gclk_scdata1_cken
  output :gclk_iob_cken
  output :gclk_fpu_cken
  output :gclk_dram13_cken
  output :gclk_dram02_cken
  input :gclk_a0
  input :gclk_a1
  input :gclk_b0
  input :gclk_b1
  input :gclk_b2
  input :gclk_b3
  input :gclk_c0
  input :gclk_c1
  input :gclk_c2
  input :gclk_c3
  input :gclk_c4
  input :gclk_c5
  input :gclk_c6
  input :gclk_c7
  output :jbus_rx_sync_c7
  output :dram_rx_sync_c7
  output :jbus_tx_sync_c7
  output :dram_tx_sync_c6
  output :jbus_tx_sync_c5
  output :jbus_rx_sync_c6
  output :gdbginit_l_c6
  output :gdbginit_l_c7
  output :dram_rx_sync_c6
  output :dram_tx_sync_c5
  output :jbus_tx_sync_c6
  output :jbus_rx_sync_c5
  output :gdbginit_l_c5
  output :dram_tx_sync_c7
  output :dram_rx_sync_c5
  output :jbus_rx_sync_c4
  output :dram_rx_sync_c4
  output :dram_tx_sync_c4
  output :gdbginit_l_c4
  output :gdbginit_l_c3
  output :dram_tx_sync_c2
  output :jbus_tx_sync_c2
  output :dram_rx_sync_c2
  output :jbus_tx_sync_c4
  output :dram_tx_sync_c3
  output :dram_rx_sync_c3
  output :jbus_tx_sync_c3
  output :jbus_rx_sync_c3
  output :gdbginit_l_c2
  output :gdbginit_l_c1
  output :dram_rx_sync_c1
  output :jbus_rx_sync_c2
  output :jbus_rx_sync_c1
  output :jbus_tx_sync_c1
  output :jbus_tx_sync_c0
  output :dram_tx_sync_c1
  output :dram_rx_sync_c0
  output :gdbginit_l_c0
  output :dram_tx_sync_c0
  input :ctu_jbi_cken
  input :ctu_scbuf3_cken
  input :ctu_scbuf2_cken
  input :ctu_scbuf1_cken
  input :ctu_scbuf0_cken
  input :ctu_scdata0_cken
  input :ctu_spc7_cken
  input :ctu_spc6_cken
  input :ctu_spc5_cken
  input :ctu_spc4_cken
  input :ctu_spc3_cken
  input :ctu_spc2_cken
  input :ctu_spc1_cken
  input :ctu_spc0_cken
  input :ctu_sctag3_cken
  input :ctu_sctag2_cken
  input :ctu_sctag1_cken
  input :ctu_sctag0_cken
  input :ctu_scdata3_cken
  input :ctu_scdata2_cken
  input :ctu_scdata1_cken
  input :ctu_iob_cken
  input :ctu_fpu_cken
  input :ctu_dram13_cken
  input :ctu_dram02_cken
  input :cmp_agrst_l
  input :cmp_grst_l
  input :ctu_dram_rx_sync
  input :se
  input :ctu_ccx_cken
  input :ctu_jbus_tx_sync
  input :cmp_gdbginit_l
  input :ctu_jbus_rx_sync
  input :ctu_dram_tx_sync

  wire :ce, width: 26
  wire :ce_a, width: 26
  wire :ce_b, width: 26
  wire :ce_c, width: 26
  wire :spare_a0, width: 6
  wire :spare_a1, width: 6
  wire :spare_b0, width: 6
  wire :spare_b1, width: 6
  wire :spare_b2, width: 6
  wire :spare_b3, width: 6
  wire :spare_c0, width: 6
  wire :spare_c1, width: 6
  wire :spare_c2, width: 6
  wire :spare_c3, width: 6
  wire :spare_c4, width: 6
  wire :spare_c5, width: 6
  wire :spare_c6, width: 6
  wire :spare_c7, width: 6
  wire :unused_a0, width: 26
  wire :unused_a1, width: 26
  wire :unused_b0, width: 26
  wire :unused_b1, width: 26
  wire :unused_b2, width: 26
  wire :unused_b3, width: 26
  wire :unused_c0, width: 26
  wire :unused_c1, width: 26
  wire :unused_c2, width: 26
  wire :unused_c3, width: 26
  wire :unused_c4, width: 26
  wire :unused_c5, width: 26
  wire :unused_c6, width: 26
  wire :unused_c7, width: 26
  wire :dram_rx_sync_a0
  wire :dram_rx_sync_a1
  wire :dram_rx_sync_b0
  wire :dram_rx_sync_b1
  wire :dram_rx_sync_b2
  wire :dram_rx_sync_b3
  wire :dram_tx_sync_a0
  wire :dram_tx_sync_a1
  wire :dram_tx_sync_b0
  wire :dram_tx_sync_b1
  wire :dram_tx_sync_b2
  wire :dram_tx_sync_b3
  wire :gdbginit_l_a0
  wire :gdbginit_l_a1
  wire :gdbginit_l_b0
  wire :gdbginit_l_b1
  wire :gdbginit_l_b2
  wire :gdbginit_l_b3
  wire :grst_l_a0
  wire :grst_l_a1
  wire :grst_l_b0
  wire :grst_l_b1
  wire :grst_l_b2
  wire :grst_l_b3
  wire :jbus_rx_sync_a0
  wire :jbus_rx_sync_a1
  wire :jbus_rx_sync_b0
  wire :jbus_rx_sync_b1
  wire :jbus_rx_sync_b2
  wire :jbus_rx_sync_b3
  wire :jbus_tx_sync_a0
  wire :jbus_tx_sync_a1
  wire :jbus_tx_sync_b0
  wire :jbus_tx_sync_b1
  wire :jbus_tx_sync_b2
  wire :jbus_tx_sync_b3
  wire :xa0_sparc_out, width: 6
  wire :xa0_so
  wire :xa0_cken_out, width: 26
  wire :xa0_spare_in, width: 6
  wire :xa0_sd
  wire :xa0_cken_in, width: 26
  wire :xa1_sparc_out, width: 6
  wire :xa1_so
  wire :xa1_cken_out, width: 26
  wire :xa1_spare_in, width: 6
  wire :xa1_sd
  wire :xa1_cken_in, width: 26
  wire :xb0_sparc_out, width: 6
  wire :xb0_so
  wire :xb0_cken_out, width: 26
  wire :xb0_spare_in, width: 6
  wire :xb0_sd
  wire :xb0_cken_in, width: 26
  wire :xb1_sparc_out, width: 6
  wire :xb1_so
  wire :xb1_cken_out, width: 26
  wire :xb1_spare_in, width: 6
  wire :xb1_sd
  wire :xb1_cken_in, width: 26
  wire :xb2_sparc_out, width: 6
  wire :xb2_so
  wire :xb2_cken_out, width: 26
  wire :xb2_spare_in, width: 6
  wire :xb2_sd
  wire :xb2_cken_in, width: 26
  wire :xb3_sparc_out, width: 6
  wire :xb3_so
  wire :xb3_cken_out, width: 26
  wire :xb3_spare_in, width: 6
  wire :xb3_sd
  wire :xb3_cken_in, width: 26
  wire :xc0_sparc_out, width: 6
  wire :xc0_so
  wire :xc0_cken_out, width: 26
  wire :xc0_spare_in, width: 6
  wire :xc0_sd
  wire :xc0_cken_in, width: 26
  wire :xc1_sparc_out, width: 6
  wire :xc1_so
  wire :xc1_cken_out, width: 26
  wire :xc1_spare_in, width: 6
  wire :xc1_sd
  wire :xc1_cken_in, width: 26
  wire :xc2_sparc_out, width: 6
  wire :xc2_so
  wire :xc2_cken_out, width: 26
  wire :xc2_spare_in, width: 6
  wire :xc2_sd
  wire :xc2_cken_in, width: 26
  wire :xc3_sparc_out, width: 6
  wire :xc3_so
  wire :xc3_cken_out, width: 26
  wire :xc3_spare_in, width: 6
  wire :xc3_sd
  wire :xc3_cken_in, width: 26
  wire :xc4_sparc_out, width: 6
  wire :xc4_so
  wire :xc4_cken_out, width: 26
  wire :xc4_spare_in, width: 6
  wire :xc4_sd
  wire :xc4_cken_in, width: 26
  wire :xc5_sparc_out, width: 6
  wire :xc5_so
  wire :xc5_cken_out, width: 26
  wire :xc5_spare_in, width: 6
  wire :xc5_sd
  wire :xc5_cken_in, width: 26
  wire :xc6_sparc_out, width: 6
  wire :xc6_so
  wire :xc6_cken_out, width: 26
  wire :xc6_spare_in, width: 6
  wire :xc6_sd
  wire :xc6_cken_in, width: 26
  wire :xc7_sparc_out, width: 6
  wire :xc7_so
  wire :xc7_cken_out, width: 26
  wire :xc7_spare_in, width: 6
  wire :xc7_sd
  wire :xc7_cken_in, width: 26
  wire :ce_a_9_0, width: 10
  wire :ce_a_25_10, width: 16
  wire :unused_a0_25_10, width: 16
  wire :unused_a1_9_0, width: 10
  wire :ce_b_4_0, width: 5
  wire :ce_b_9_5, width: 5
  wire :ce_b_17_10, width: 8
  wire :ce_b_25_18, width: 8
  wire :unused_b0_25_5, width: 21
  wire :unused_b1_4_0, width: 5
  wire :unused_b1_25_10, width: 16
  wire :unused_b2_9_0, width: 10
  wire :unused_b2_25_18, width: 8
  wire :unused_b3_17_0, width: 18
  wire :ce_c_1_0, width: 2
  wire :ce_c_4_2, width: 3
  wire :ce_c_9_5, width: 5
  wire :ce_c_12_10, width: 3
  wire :ce_c_15_13, width: 3
  wire :ce_c_17_16, width: 2
  wire :ce_c_21_18, width: 4
  wire :ce_c_25_22, width: 4
  wire :unused_c0_25_2, width: 24
  wire :unused_c1_1_0, width: 2
  wire :unused_c1_25_5, width: 21
  wire :unused_c2_4_0, width: 5
  wire :unused_c2_25_10, width: 16
  wire :unused_c3_9_0, width: 10
  wire :unused_c3_25_13, width: 13
  wire :unused_c4_15_0, width: 16
  wire :unused_c4_25_18, width: 8
  wire :unused_c5_12_0, width: 13
  wire :unused_c5_25_16, width: 10
  wire :unused_c6_17_0, width: 18
  wire :unused_c6_25_22, width: 4
  wire :unused_c7_21_0, width: 22

  instance :xa0, FlopRptrsXa0
  port [:xa0, :sparc_out] => :xa0_sparc_out
  port [:xa0, :so] => :xa0_so
  port [:xa0, :jbussync2_out] => :jbus_tx_sync_a0
  port [:xa0, :jbussync1_out] => :jbus_rx_sync_a0
  port [:xa0, :grst_out] => :grst_l_a0
  port [:xa0, :gdbginit_out] => :gdbginit_l_a0
  port [:xa0, :ddrsync2_out] => :dram_tx_sync_a0
  port [:xa0, :ddrsync1_out] => :dram_rx_sync_a0
  port [:xa0, :cken_out] => :xa0_cken_out
  port :xa0_spare_in => [:xa0, :spare_in]
  port :se => [:xa0, :se]
  port :xa0_sd => [:xa0, :sd]
  port :ctu_jbus_tx_sync => [:xa0, :jbussync2_in]
  port :ctu_jbus_rx_sync => [:xa0, :jbussync1_in]
  port :cmp_grst_l => [:xa0, :grst_in]
  port :cmp_gdbginit_l => [:xa0, :gdbginit_in]
  port :gclk_a0 => [:xa0, :gclk]
  port :ctu_dram_tx_sync => [:xa0, :ddrsync2_in]
  port :ctu_dram_rx_sync => [:xa0, :ddrsync1_in]
  port :xa0_cken_in => [:xa0, :cken_in]
  port :cmp_agrst_l => [:xa0, :agrst_l]
  port :cmp_agdbginit_l => [:xa0, :adbginit_l]

  instance :xa1, FlopRptrsXa1
  port [:xa1, :sparc_out] => :xa1_sparc_out
  port [:xa1, :so] => :xa1_so
  port [:xa1, :jbussync2_out] => :jbus_tx_sync_a1
  port [:xa1, :jbussync1_out] => :jbus_rx_sync_a1
  port [:xa1, :grst_out] => :grst_l_a1
  port [:xa1, :gdbginit_out] => :gdbginit_l_a1
  port [:xa1, :ddrsync2_out] => :dram_tx_sync_a1
  port [:xa1, :ddrsync1_out] => :dram_rx_sync_a1
  port [:xa1, :cken_out] => :xa1_cken_out
  port :xa1_spare_in => [:xa1, :spare_in]
  port :se => [:xa1, :se]
  port :xa1_sd => [:xa1, :sd]
  port :ctu_jbus_tx_sync => [:xa1, :jbussync2_in]
  port :ctu_jbus_rx_sync => [:xa1, :jbussync1_in]
  port :cmp_grst_l => [:xa1, :grst_in]
  port :cmp_gdbginit_l => [:xa1, :gdbginit_in]
  port :gclk_a1 => [:xa1, :gclk]
  port :ctu_dram_tx_sync => [:xa1, :ddrsync2_in]
  port :ctu_dram_rx_sync => [:xa1, :ddrsync1_in]
  port :xa1_cken_in => [:xa1, :cken_in]
  port :cmp_agrst_l => [:xa1, :agrst_l]
  port :cmp_agdbginit_l => [:xa1, :adbginit_l]

  instance :xb0, FlopRptrsXb0
  port [:xb0, :sparc_out] => :xb0_sparc_out
  port [:xb0, :so] => :xb0_so
  port [:xb0, :jbussync2_out] => :jbus_tx_sync_b0
  port [:xb0, :jbussync1_out] => :jbus_rx_sync_b0
  port [:xb0, :grst_out] => :grst_l_b0
  port [:xb0, :gdbginit_out] => :gdbginit_l_b0
  port [:xb0, :ddrsync2_out] => :dram_tx_sync_b0
  port [:xb0, :ddrsync1_out] => :dram_rx_sync_b0
  port [:xb0, :cken_out] => :xb0_cken_out
  port :xb0_spare_in => [:xb0, :spare_in]
  port :se => [:xb0, :se]
  port :xb0_sd => [:xb0, :sd]
  port :jbus_tx_sync_a0 => [:xb0, :jbussync2_in]
  port :jbus_rx_sync_a0 => [:xb0, :jbussync1_in]
  port :grst_l_a0 => [:xb0, :grst_in]
  port :gdbginit_l_a0 => [:xb0, :gdbginit_in]
  port :gclk_b0 => [:xb0, :gclk]
  port :dram_tx_sync_a0 => [:xb0, :ddrsync2_in]
  port :dram_rx_sync_a0 => [:xb0, :ddrsync1_in]
  port :xb0_cken_in => [:xb0, :cken_in]
  port :cmp_agrst_l => [:xb0, :agrst_l]
  port :cmp_agdbginit_l => [:xb0, :adbginit_l]

  instance :xb1, FlopRptrsXb1
  port [:xb1, :sparc_out] => :xb1_sparc_out
  port [:xb1, :so] => :xb1_so
  port [:xb1, :jbussync2_out] => :jbus_tx_sync_b1
  port [:xb1, :jbussync1_out] => :jbus_rx_sync_b1
  port [:xb1, :grst_out] => :grst_l_b1
  port [:xb1, :gdbginit_out] => :gdbginit_l_b1
  port [:xb1, :ddrsync2_out] => :dram_tx_sync_b1
  port [:xb1, :ddrsync1_out] => :dram_rx_sync_b1
  port [:xb1, :cken_out] => :xb1_cken_out
  port :xb1_spare_in => [:xb1, :spare_in]
  port :se => [:xb1, :se]
  port :xb1_sd => [:xb1, :sd]
  port :jbus_tx_sync_a0 => [:xb1, :jbussync2_in]
  port :jbus_rx_sync_a0 => [:xb1, :jbussync1_in]
  port :grst_l_a0 => [:xb1, :grst_in]
  port :gdbginit_l_a0 => [:xb1, :gdbginit_in]
  port :gclk_b1 => [:xb1, :gclk]
  port :dram_tx_sync_a0 => [:xb1, :ddrsync2_in]
  port :dram_rx_sync_a0 => [:xb1, :ddrsync1_in]
  port :xb1_cken_in => [:xb1, :cken_in]
  port :cmp_agrst_l => [:xb1, :agrst_l]
  port :cmp_agdbginit_l => [:xb1, :adbginit_l]

  instance :xb2, FlopRptrsXb2
  port [:xb2, :sparc_out] => :xb2_sparc_out
  port [:xb2, :so] => :xb2_so
  port [:xb2, :jbussync2_out] => :jbus_tx_sync_b2
  port [:xb2, :jbussync1_out] => :jbus_rx_sync_b2
  port [:xb2, :grst_out] => :grst_l_b2
  port [:xb2, :gdbginit_out] => :gdbginit_l_b2
  port [:xb2, :ddrsync2_out] => :dram_tx_sync_b2
  port [:xb2, :ddrsync1_out] => :dram_rx_sync_b2
  port [:xb2, :cken_out] => :xb2_cken_out
  port :xb2_spare_in => [:xb2, :spare_in]
  port :se => [:xb2, :se]
  port :xb2_sd => [:xb2, :sd]
  port :jbus_tx_sync_a1 => [:xb2, :jbussync2_in]
  port :jbus_rx_sync_a1 => [:xb2, :jbussync1_in]
  port :grst_l_a1 => [:xb2, :grst_in]
  port :gdbginit_l_a1 => [:xb2, :gdbginit_in]
  port :gclk_b2 => [:xb2, :gclk]
  port :dram_tx_sync_a1 => [:xb2, :ddrsync2_in]
  port :dram_rx_sync_a1 => [:xb2, :ddrsync1_in]
  port :xb2_cken_in => [:xb2, :cken_in]
  port :cmp_agrst_l => [:xb2, :agrst_l]
  port :cmp_agdbginit_l => [:xb2, :adbginit_l]

  instance :xb3, FlopRptrsXb3
  port [:xb3, :sparc_out] => :xb3_sparc_out
  port [:xb3, :so] => :xb3_so
  port [:xb3, :jbussync2_out] => :jbus_tx_sync_b3
  port [:xb3, :jbussync1_out] => :jbus_rx_sync_b3
  port [:xb3, :grst_out] => :grst_l_b3
  port [:xb3, :gdbginit_out] => :gdbginit_l_b3
  port [:xb3, :ddrsync2_out] => :dram_tx_sync_b3
  port [:xb3, :ddrsync1_out] => :dram_rx_sync_b3
  port [:xb3, :cken_out] => :xb3_cken_out
  port :xb3_spare_in => [:xb3, :spare_in]
  port :se => [:xb3, :se]
  port :xb3_sd => [:xb3, :sd]
  port :jbus_tx_sync_a1 => [:xb3, :jbussync2_in]
  port :jbus_rx_sync_a1 => [:xb3, :jbussync1_in]
  port :grst_l_a1 => [:xb3, :grst_in]
  port :gdbginit_l_a1 => [:xb3, :gdbginit_in]
  port :gclk_b3 => [:xb3, :gclk]
  port :dram_tx_sync_a1 => [:xb3, :ddrsync2_in]
  port :dram_rx_sync_a1 => [:xb3, :ddrsync1_in]
  port :xb3_cken_in => [:xb3, :cken_in]
  port :cmp_agrst_l => [:xb3, :agrst_l]
  port :cmp_agdbginit_l => [:xb3, :adbginit_l]

  instance :xc0, FlopRptrsXc0
  port [:xc0, :sparc_out] => :xc0_sparc_out
  port [:xc0, :so] => :xc0_so
  port [:xc0, :jbussync2_out] => :jbus_tx_sync_c0
  port [:xc0, :jbussync1_out] => :jbus_rx_sync_c0
  port [:xc0, :grst_out] => :grst_l_c0
  port [:xc0, :gdbginit_out] => :gdbginit_l_c0
  port [:xc0, :ddrsync2_out] => :dram_tx_sync_c0
  port [:xc0, :ddrsync1_out] => :dram_rx_sync_c0
  port [:xc0, :cken_out] => :xc0_cken_out
  port :xc0_spare_in => [:xc0, :spare_in]
  port :se => [:xc0, :se]
  port :xc0_sd => [:xc0, :sd]
  port :jbus_tx_sync_b0 => [:xc0, :jbussync2_in]
  port :jbus_rx_sync_b0 => [:xc0, :jbussync1_in]
  port :grst_l_b0 => [:xc0, :grst_in]
  port :gdbginit_l_b0 => [:xc0, :gdbginit_in]
  port :gclk_c0 => [:xc0, :gclk]
  port :dram_tx_sync_b0 => [:xc0, :ddrsync2_in]
  port :dram_rx_sync_b0 => [:xc0, :ddrsync1_in]
  port :xc0_cken_in => [:xc0, :cken_in]
  port :cmp_agrst_l => [:xc0, :agrst_l]
  port :cmp_agdbginit_l => [:xc0, :adbginit_l]

  instance :xc1, FlopRptrsXc1
  port [:xc1, :sparc_out] => :xc1_sparc_out
  port [:xc1, :so] => :xc1_so
  port [:xc1, :jbussync2_out] => :jbus_tx_sync_c1
  port [:xc1, :jbussync1_out] => :jbus_rx_sync_c1
  port [:xc1, :grst_out] => :grst_l_c1
  port [:xc1, :gdbginit_out] => :gdbginit_l_c1
  port [:xc1, :ddrsync2_out] => :dram_tx_sync_c1
  port [:xc1, :ddrsync1_out] => :dram_rx_sync_c1
  port [:xc1, :cken_out] => :xc1_cken_out
  port :xc1_spare_in => [:xc1, :spare_in]
  port :se => [:xc1, :se]
  port :xc1_sd => [:xc1, :sd]
  port :jbus_tx_sync_b0 => [:xc1, :jbussync2_in]
  port :jbus_rx_sync_b0 => [:xc1, :jbussync1_in]
  port :grst_l_b0 => [:xc1, :grst_in]
  port :gdbginit_l_b0 => [:xc1, :gdbginit_in]
  port :gclk_c1 => [:xc1, :gclk]
  port :dram_tx_sync_b0 => [:xc1, :ddrsync2_in]
  port :dram_rx_sync_b0 => [:xc1, :ddrsync1_in]
  port :xc1_cken_in => [:xc1, :cken_in]
  port :cmp_agrst_l => [:xc1, :agrst_l]
  port :cmp_agdbginit_l => [:xc1, :adbginit_l]

  instance :xc2, FlopRptrsXc2
  port [:xc2, :sparc_out] => :xc2_sparc_out
  port [:xc2, :so] => :xc2_so
  port [:xc2, :jbussync2_out] => :jbus_tx_sync_c2
  port [:xc2, :jbussync1_out] => :jbus_rx_sync_c2
  port [:xc2, :grst_out] => :grst_l_c2
  port [:xc2, :gdbginit_out] => :gdbginit_l_c2
  port [:xc2, :ddrsync2_out] => :dram_tx_sync_c2
  port [:xc2, :ddrsync1_out] => :dram_rx_sync_c2
  port [:xc2, :cken_out] => :xc2_cken_out
  port :xc2_spare_in => [:xc2, :spare_in]
  port :se => [:xc2, :se]
  port :xc2_sd => [:xc2, :sd]
  port :jbus_tx_sync_b1 => [:xc2, :jbussync2_in]
  port :jbus_rx_sync_b1 => [:xc2, :jbussync1_in]
  port :grst_l_b1 => [:xc2, :grst_in]
  port :gdbginit_l_b1 => [:xc2, :gdbginit_in]
  port :gclk_c2 => [:xc2, :gclk]
  port :dram_tx_sync_b1 => [:xc2, :ddrsync2_in]
  port :dram_rx_sync_b1 => [:xc2, :ddrsync1_in]
  port :xc2_cken_in => [:xc2, :cken_in]
  port :cmp_agrst_l => [:xc2, :agrst_l]
  port :cmp_agdbginit_l => [:xc2, :adbginit_l]

  instance :xc3, FlopRptrsXc3
  port [:xc3, :sparc_out] => :xc3_sparc_out
  port [:xc3, :so] => :xc3_so
  port [:xc3, :jbussync2_out] => :jbus_tx_sync_c3
  port [:xc3, :jbussync1_out] => :jbus_rx_sync_c3
  port [:xc3, :grst_out] => :grst_l_c3
  port [:xc3, :gdbginit_out] => :gdbginit_l_c3
  port [:xc3, :ddrsync2_out] => :dram_tx_sync_c3
  port [:xc3, :ddrsync1_out] => :dram_rx_sync_c3
  port [:xc3, :cken_out] => :xc3_cken_out
  port :xc3_spare_in => [:xc3, :spare_in]
  port :se => [:xc3, :se]
  port :xc3_sd => [:xc3, :sd]
  port :jbus_tx_sync_b2 => [:xc3, :jbussync2_in]
  port :jbus_rx_sync_b2 => [:xc3, :jbussync1_in]
  port :grst_l_b2 => [:xc3, :grst_in]
  port :gdbginit_l_b2 => [:xc3, :gdbginit_in]
  port :gclk_c3 => [:xc3, :gclk]
  port :dram_tx_sync_b2 => [:xc3, :ddrsync2_in]
  port :dram_rx_sync_b2 => [:xc3, :ddrsync1_in]
  port :xc3_cken_in => [:xc3, :cken_in]
  port :cmp_agrst_l => [:xc3, :agrst_l]
  port :cmp_agdbginit_l => [:xc3, :adbginit_l]

  instance :xc4, FlopRptrsXc4
  port [:xc4, :sparc_out] => :xc4_sparc_out
  port [:xc4, :so] => :xc4_so
  port [:xc4, :jbussync2_out] => :jbus_tx_sync_c4
  port [:xc4, :jbussync1_out] => :jbus_rx_sync_c4
  port [:xc4, :grst_out] => :grst_l_c4
  port [:xc4, :gdbginit_out] => :gdbginit_l_c4
  port [:xc4, :ddrsync2_out] => :dram_tx_sync_c4
  port [:xc4, :ddrsync1_out] => :dram_rx_sync_c4
  port [:xc4, :cken_out] => :xc4_cken_out
  port :xc4_spare_in => [:xc4, :spare_in]
  port :se => [:xc4, :se]
  port :xc4_sd => [:xc4, :sd]
  port :jbus_tx_sync_b2 => [:xc4, :jbussync2_in]
  port :jbus_rx_sync_b2 => [:xc4, :jbussync1_in]
  port :grst_l_b2 => [:xc4, :grst_in]
  port :gdbginit_l_b2 => [:xc4, :gdbginit_in]
  port :gclk_c4 => [:xc4, :gclk]
  port :dram_tx_sync_b2 => [:xc4, :ddrsync2_in]
  port :dram_rx_sync_b2 => [:xc4, :ddrsync1_in]
  port :xc4_cken_in => [:xc4, :cken_in]
  port :cmp_agrst_l => [:xc4, :agrst_l]
  port :cmp_agdbginit_l => [:xc4, :adbginit_l]

  instance :xc5, FlopRptrsXc5
  port [:xc5, :sparc_out] => :xc5_sparc_out
  port [:xc5, :so] => :xc5_so
  port [:xc5, :jbussync2_out] => :jbus_tx_sync_c5
  port [:xc5, :jbussync1_out] => :jbus_rx_sync_c5
  port [:xc5, :grst_out] => :grst_l_c5
  port [:xc5, :gdbginit_out] => :gdbginit_l_c5
  port [:xc5, :ddrsync2_out] => :dram_tx_sync_c5
  port [:xc5, :ddrsync1_out] => :dram_rx_sync_c5
  port [:xc5, :cken_out] => :xc5_cken_out
  port :xc5_spare_in => [:xc5, :spare_in]
  port :se => [:xc5, :se]
  port :xc5_sd => [:xc5, :sd]
  port :jbus_tx_sync_b2 => [:xc5, :jbussync2_in]
  port :jbus_rx_sync_b2 => [:xc5, :jbussync1_in]
  port :grst_l_b2 => [:xc5, :grst_in]
  port :gdbginit_l_b2 => [:xc5, :gdbginit_in]
  port :gclk_c5 => [:xc5, :gclk]
  port :dram_tx_sync_b2 => [:xc5, :ddrsync2_in]
  port :dram_rx_sync_b2 => [:xc5, :ddrsync1_in]
  port :xc5_cken_in => [:xc5, :cken_in]
  port :cmp_agrst_l => [:xc5, :agrst_l]
  port :cmp_agdbginit_l => [:xc5, :adbginit_l]

  instance :xc6, FlopRptrsXc6
  port [:xc6, :sparc_out] => :xc6_sparc_out
  port [:xc6, :so] => :xc6_so
  port [:xc6, :jbussync2_out] => :jbus_tx_sync_c6
  port [:xc6, :jbussync1_out] => :jbus_rx_sync_c6
  port [:xc6, :grst_out] => :grst_l_c6
  port [:xc6, :gdbginit_out] => :gdbginit_l_c6
  port [:xc6, :ddrsync2_out] => :dram_tx_sync_c6
  port [:xc6, :ddrsync1_out] => :dram_rx_sync_c6
  port [:xc6, :cken_out] => :xc6_cken_out
  port :xc6_spare_in => [:xc6, :spare_in]
  port :se => [:xc6, :se]
  port :xc6_sd => [:xc6, :sd]
  port :jbus_tx_sync_b3 => [:xc6, :jbussync2_in]
  port :jbus_rx_sync_b3 => [:xc6, :jbussync1_in]
  port :grst_l_b3 => [:xc6, :grst_in]
  port :gdbginit_l_b3 => [:xc6, :gdbginit_in]
  port :gclk_c6 => [:xc6, :gclk]
  port :dram_tx_sync_b3 => [:xc6, :ddrsync2_in]
  port :dram_rx_sync_b3 => [:xc6, :ddrsync1_in]
  port :xc6_cken_in => [:xc6, :cken_in]
  port :cmp_agrst_l => [:xc6, :agrst_l]
  port :cmp_agdbginit_l => [:xc6, :adbginit_l]

  instance :xc7, FlopRptrsXc7
  port [:xc7, :sparc_out] => :xc7_sparc_out
  port [:xc7, :so] => :xc7_so
  port [:xc7, :jbussync2_out] => :jbus_tx_sync_c7
  port [:xc7, :jbussync1_out] => :jbus_rx_sync_c7
  port [:xc7, :grst_out] => :grst_l_c7
  port [:xc7, :gdbginit_out] => :gdbginit_l_c7
  port [:xc7, :ddrsync2_out] => :dram_tx_sync_c7
  port [:xc7, :ddrsync1_out] => :dram_rx_sync_c7
  port [:xc7, :cken_out] => :xc7_cken_out
  port :xc7_spare_in => [:xc7, :spare_in]
  port :se => [:xc7, :se]
  port :xc7_sd => [:xc7, :sd]
  port :jbus_tx_sync_b3 => [:xc7, :jbussync2_in]
  port :jbus_rx_sync_b3 => [:xc7, :jbussync1_in]
  port :grst_l_b3 => [:xc7, :grst_in]
  port :gdbginit_l_b3 => [:xc7, :gdbginit_in]
  port :gclk_c7 => [:xc7, :gclk]
  port :dram_tx_sync_b3 => [:xc7, :ddrsync2_in]
  port :dram_rx_sync_b3 => [:xc7, :ddrsync1_in]
  port :xc7_cken_in => [:xc7, :cken_in]
  port :cmp_agrst_l => [:xc7, :agrst_l]
  port :cmp_agdbginit_l => [:xc7, :adbginit_l]

  behavior do
    gclk_ccx_cken <= xc3_cken_out[10]
    gclk_dram02_cken <= xc1_cken_out[2]
    gclk_dram13_cken <= xc6_cken_out[18]
    gclk_fpu_cken <= xc6_cken_out[19]
    gclk_iob_cken <= xc2_cken_out[5]
    gclk_jbi_cken <= xc5_cken_out[13]
    gclk_scbuf0_cken <= xc3_cken_out[11]
    gclk_scbuf2_cken <= xc6_cken_out[20]
    gclk_scbuf1_cken <= xc3_cken_out[12]
    gclk_scbuf3_cken <= xc6_cken_out[21]
    gclk_scdata0_cken <= xc1_cken_out[3]
    gclk_scdata2_cken <= xc2_cken_out[6]
    gclk_scdata1_cken <= xc5_cken_out[14]
    gclk_scdata3_cken <= xc7_cken_out[23]
    gclk_sctag0_cken <= xc1_cken_out[4]
    gclk_sctag2_cken <= xc2_cken_out[7]
    gclk_sctag1_cken <= xc5_cken_out[15]
    gclk_sctag3_cken <= xc7_cken_out[22]
    gclk_spc0_cken <= xc0_cken_out[0]
    gclk_spc2_cken <= xc0_cken_out[1]
    gclk_spc4_cken <= xc2_cken_out[8]
    gclk_spc6_cken <= xc2_cken_out[9]
    gclk_spc1_cken <= xc4_cken_out[16]
    gclk_spc3_cken <= xc4_cken_out[17]
    gclk_spc5_cken <= xc7_cken_out[24]
    gclk_spc7_cken <= xc7_cken_out[25]
    spare_a0 <= xa0_sparc_out
    xa0_spare_in <= lit(0, width: 6)
    xa0_sd <= sd[0]
    _xa0_cken_in_1 = cat(
      ctu_spc6_cken, ctu_spc4_cken, ctu_sctag2_cken, ctu_scdata2_cken, ctu_iob_cken, ctu_sctag0_cken,
      ctu_scdata0_cken, ctu_dram02_cken, ctu_spc2_cken, ctu_spc0_cken
    )
    xa0_cken_in <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), _xa0_cken_in_1
    )
    spare_a1 <= xa1_sparc_out
    xa1_spare_in <= lit(0, width: 6)
    xa1_sd <= sd[1]
    _xa1_cken_in_2 = cat(
      ctu_spc7_cken, ctu_spc5_cken, ctu_scdata3_cken, ctu_sctag3_cken, ctu_scbuf3_cken,
      ctu_scbuf2_cken, ctu_fpu_cken, ctu_dram13_cken, ctu_spc3_cken, ctu_spc1_cken, ctu_sctag1_cken,
      ctu_scdata1_cken, ctu_jbi_cken, ctu_scbuf1_cken, ctu_scbuf0_cken, ctu_ccx_cken
    )
    xa1_cken_in <= cat(
      _xa1_cken_in_2, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1)
    )
    spare_b0 <= xb0_sparc_out
    xb0_spare_in <= lit(0, width: 6)
    xb0_sd <= sd[2]
    xb0_cken_in <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), xa0_cken_out[4..0]
    )
    spare_b1 <= xb1_sparc_out
    xb1_spare_in <= lit(0, width: 6)
    xb1_sd <= sd[3]
    xb1_cken_in <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), xa0_cken_out[9..5], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1)
    )
    spare_b2 <= xb2_sparc_out
    xb2_spare_in <= lit(0, width: 6)
    xb2_sd <= sd[4]
    xb2_cken_in <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), xa1_cken_out[17..10], lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1)
    )
    spare_b3 <= xb3_sparc_out
    xb3_spare_in <= lit(0, width: 6)
    xb3_sd <= sd[5]
    xb3_cken_in <= cat(
      xa1_cken_out[25..18], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1)
    )
    spare_c0 <= xc0_sparc_out
    xc0_spare_in <= lit(0, width: 6)
    xc0_sd <= sd[6]
    xc0_cken_in <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), xb0_cken_out[1..0]
    )
    spare_c1 <= xc1_sparc_out
    xc1_spare_in <= lit(0, width: 6)
    xc1_sd <= sd[7]
    xc1_cken_in <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), xb0_cken_out[4..2], lit(0, width: 1), lit(0, width: 1)
    )
    spare_c2 <= xc2_sparc_out
    xc2_spare_in <= lit(0, width: 6)
    xc2_sd <= sd[8]
    xc2_cken_in <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), ce_b_9_5, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1)
    )
    spare_c3 <= xc3_sparc_out
    xc3_spare_in <= lit(0, width: 6)
    xc3_sd <= sd[9]
    xc3_cken_in <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), xb2_cken_out[12..10], lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1)
    )
    spare_c4 <= xc4_sparc_out
    xc4_spare_in <= lit(0, width: 6)
    xc4_sd <= sd[11]
    xc4_cken_in <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), xb2_cken_out[17..16], lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1)
    )
    spare_c5 <= xc5_sparc_out
    xc5_spare_in <= lit(0, width: 6)
    xc5_sd <= sd[10]
    xc5_cken_in <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      xb2_cken_out[15..13], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1)
    )
    spare_c6 <= xc6_sparc_out
    xc6_spare_in <= lit(0, width: 6)
    xc6_sd <= sd[13]
    xc6_cken_in <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), xb3_cken_out[21..18],
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1)
    )
    spare_c7 <= xc7_sparc_out
    xc7_spare_in <= lit(0, width: 6)
    xc7_sd <= sd[12]
    xc7_cken_in <= cat(
      xb3_cken_out[25..22], lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1)
    )
    ce <= cat(
      ctu_spc7_cken, ctu_spc5_cken, ctu_scdata3_cken, ctu_sctag3_cken, ctu_scbuf3_cken,
      ctu_scbuf2_cken, ctu_fpu_cken, ctu_dram13_cken, ctu_spc3_cken, ctu_spc1_cken, ctu_sctag1_cken,
      ctu_scdata1_cken, ctu_jbi_cken, ctu_scbuf1_cken, ctu_scbuf0_cken, ctu_ccx_cken, ctu_spc6_cken,
      ctu_spc4_cken, ctu_sctag2_cken, ctu_scdata2_cken, ctu_iob_cken, ctu_sctag0_cken,
      ctu_scdata0_cken, ctu_dram02_cken, ctu_spc2_cken, ctu_spc0_cken
    )
    so <= cat(
      xc6_so, xc7_so, xc4_so, xc5_so, xc3_so, xc2_so, xc1_so, xc0_so, xb3_so, xb2_so, xb1_so, xb0_so,
      xa1_so, xa0_so
    )
    ce_a_9_0 <= xa0_cken_out[9..0]
    ce_a_25_10 <= xa1_cken_out[25..10]
    ce_a <= cat(ce_a_25_10, ce_a_9_0)
    unused_a0_25_10 <= xa0_cken_out[25..10]
    unused_a0 <= cat(unused_a0_25_10, lit(0, width: 10))
    unused_a1_9_0 <= xa1_cken_out[9..0]
    unused_a1 <= cat(lit(0, width: 16), unused_a1_9_0)
    ce_b_4_0 <= xb0_cken_out[4..0]
    ce_b_9_5 <= xb1_cken_out[9..5]
    ce_b_17_10 <= xb2_cken_out[17..10]
    ce_b_25_18 <= xb3_cken_out[25..18]
    ce_b <= cat(ce_b_25_18, ce_b_17_10, ce_b_9_5, ce_b_4_0)
    unused_b0_25_5 <= xb0_cken_out[25..5]
    unused_b0 <= cat(unused_b0_25_5, lit(0, width: 5))
    unused_b1_4_0 <= xb1_cken_out[4..0]
    unused_b1_25_10 <= xb1_cken_out[25..10]
    unused_b1 <= cat(unused_b1_25_10, lit(0, width: 5), unused_b1_4_0)
    unused_b2_9_0 <= xb2_cken_out[9..0]
    unused_b2_25_18 <= xb2_cken_out[25..18]
    unused_b2 <= cat(unused_b2_25_18, lit(0, width: 8), unused_b2_9_0)
    unused_b3_17_0 <= xb3_cken_out[17..0]
    unused_b3 <= cat(lit(0, width: 8), unused_b3_17_0)
    ce_c_1_0 <= xc0_cken_out[1..0]
    ce_c_4_2 <= xc1_cken_out[4..2]
    ce_c_9_5 <= xc2_cken_out[9..5]
    ce_c_12_10 <= xc3_cken_out[12..10]
    ce_c_15_13 <= xc5_cken_out[15..13]
    ce_c_17_16 <= xc4_cken_out[17..16]
    ce_c_21_18 <= xc6_cken_out[21..18]
    ce_c_25_22 <= xc7_cken_out[25..22]
    ce_c <= cat(ce_c_25_22, ce_c_21_18, ce_c_17_16, ce_c_15_13, ce_c_12_10, ce_c_9_5, ce_c_4_2, ce_c_1_0)
    unused_c0_25_2 <= xc0_cken_out[25..2]
    unused_c0 <= cat(unused_c0_25_2, lit(0, width: 2))
    unused_c1_1_0 <= xc1_cken_out[1..0]
    unused_c1_25_5 <= xc1_cken_out[25..5]
    unused_c1 <= cat(unused_c1_25_5, lit(0, width: 3), unused_c1_1_0)
    unused_c2_4_0 <= xc2_cken_out[4..0]
    unused_c2_25_10 <= xc2_cken_out[25..10]
    unused_c2 <= cat(unused_c2_25_10, lit(0, width: 5), unused_c2_4_0)
    unused_c3_9_0 <= xc3_cken_out[9..0]
    unused_c3_25_13 <= xc3_cken_out[25..13]
    unused_c3 <= cat(unused_c3_25_13, lit(0, width: 3), unused_c3_9_0)
    unused_c4_15_0 <= xc4_cken_out[15..0]
    unused_c4_25_18 <= xc4_cken_out[25..18]
    unused_c4 <= cat(unused_c4_25_18, lit(0, width: 2), unused_c4_15_0)
    unused_c5_12_0 <= xc5_cken_out[12..0]
    unused_c5_25_16 <= xc5_cken_out[25..16]
    unused_c5 <= cat(unused_c5_25_16, lit(0, width: 3), unused_c5_12_0)
    unused_c6_17_0 <= xc6_cken_out[17..0]
    unused_c6_25_22 <= xc6_cken_out[25..22]
    unused_c6 <= cat(unused_c6_25_22, lit(0, width: 4), unused_c6_17_0)
    unused_c7_21_0 <= xc7_cken_out[21..0]
    unused_c7 <= cat(lit(0, width: 4), unused_c7_21_0)
  end
end
