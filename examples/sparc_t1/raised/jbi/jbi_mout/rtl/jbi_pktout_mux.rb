# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_pktout_mux.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_pktout_mux.v:32 (fixed configuration)
class JbiPktoutMux < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_pktout_mux"
  end

  output :jbi_io_j_adtype, width: 8
  output :jbi_io_j_ad, width: 128
  output :jbi_io_j_adp, width: 4
  input :sel_queue, width: 3
  input :sel_j_adbus, width: 4
  input :sct0rdq_install_state
  input :sct0rdq_unmapped_error
  input :sct0rdq_jid, width: 6
  input :sct0rdq_data, width: 128
  input :sct0rdq_ue_err
  input :sct1rdq_install_state
  input :sct1rdq_unmapped_error
  input :sct1rdq_jid, width: 6
  input :sct1rdq_data, width: 128
  input :sct1rdq_ue_err
  input :sct2rdq_install_state
  input :sct2rdq_unmapped_error
  input :sct2rdq_jid, width: 6
  input :sct2rdq_data, width: 128
  input :sct2rdq_ue_err
  input :sct3rdq_install_state
  input :sct3rdq_unmapped_error
  input :sct3rdq_jid, width: 6
  input :sct3rdq_data, width: 128
  input :sct3rdq_ue_err
  input :ncio_pio_ue
  input :ncio_pio_be, width: 16
  input :ncio_pio_ad, width: 64
  input :ncio_mondo_agnt_id, width: 5
  input :ncio_mondo_cpu_id, width: 5
  input :dbg_data, width: 128
  input :unused_jid, width: 6
  input :inj_err_j_ad, width: 4
  input :csr_jbi_debug_info_enb
  input :thread_id, width: 5
  input :sct0rdq_trans_count, width: 4
  input :sct1rdq_trans_count, width: 4
  input :sct2rdq_trans_count, width: 4
  input :sct3rdq_trans_count, width: 4
  input :ncio_prqq_level, width: 5
  input :ncio_makq_level, width: 5
  input :clk

  wire :sct0rdq_ue_err_p1
  wire :sct1rdq_ue_err_p1
  wire :sct2rdq_ue_err_p1
  wire :sct3rdq_ue_err_p1
  wire :j_ad, width: 128
  wire :debug_info, width: 48
  wire :idle_adtype, width: 8
  wire :idle_ad, width: 128
  wire :sct0rdq_target_aid, width: 4
  wire :sct0rdq_trans_id, width: 2
  wire :sct0rdq_rd16_adtype, width: 8
  wire :sct0rdq_rd16_ad, width: 128
  wire :sct0rdq_state, width: 3
  wire :sct0rdq_uece_err, width: 2
  wire :sct0rdq_uece_err_p1, width: 2
  wire :sct0rdq_rd64_0_adtype, width: 8
  wire :sct0rdq_rd64_0_ad, width: 128
  wire :sct0rdq_rd64_1_adtype, width: 8
  wire :sct0rdq_rd64_1_ad, width: 128
  wire :sct0rdq_rd64_2_adtype, width: 8
  wire :sct0rdq_rd64_2_ad, width: 128
  wire :sct0rdq_rd64_3_adtype, width: 8
  wire :sct0rdq_rd64_3_ad, width: 128
  wire :sct0rdq_rder_adtype, width: 8
  wire :sct0rdq_rder_error, width: 3
  wire :sct0rdq_rder_ad, width: 128
  wire :sct1rdq_target_aid, width: 4
  wire :sct1rdq_trans_id, width: 2
  wire :sct1rdq_rd16_adtype, width: 8
  wire :sct1rdq_rd16_ad, width: 128
  wire :sct1rdq_state, width: 3
  wire :sct1rdq_uece_err, width: 2
  wire :sct1rdq_uece_err_p1, width: 2
  wire :sct1rdq_rd64_0_adtype, width: 8
  wire :sct1rdq_rd64_0_ad, width: 128
  wire :sct1rdq_rd64_1_adtype, width: 8
  wire :sct1rdq_rd64_1_ad, width: 128
  wire :sct1rdq_rd64_2_adtype, width: 8
  wire :sct1rdq_rd64_2_ad, width: 128
  wire :sct1rdq_rd64_3_adtype, width: 8
  wire :sct1rdq_rd64_3_ad, width: 128
  wire :sct1rdq_rder_adtype, width: 8
  wire :sct1rdq_rder_error, width: 3
  wire :sct1rdq_rder_ad, width: 128
  wire :sct2rdq_target_aid, width: 4
  wire :sct2rdq_trans_id, width: 2
  wire :sct2rdq_rd16_adtype, width: 8
  wire :sct2rdq_rd16_ad, width: 128
  wire :sct2rdq_state, width: 3
  wire :sct2rdq_uece_err, width: 2
  wire :sct2rdq_uece_err_p1, width: 2
  wire :sct2rdq_rd64_0_adtype, width: 8
  wire :sct2rdq_rd64_0_ad, width: 128
  wire :sct2rdq_rd64_1_adtype, width: 8
  wire :sct2rdq_rd64_1_ad, width: 128
  wire :sct2rdq_rd64_2_adtype, width: 8
  wire :sct2rdq_rd64_2_ad, width: 128
  wire :sct2rdq_rd64_3_adtype, width: 8
  wire :sct2rdq_rd64_3_ad, width: 128
  wire :sct2rdq_rder_adtype, width: 8
  wire :sct2rdq_rder_error, width: 3
  wire :sct2rdq_rder_ad, width: 128
  wire :sct3rdq_target_aid, width: 4
  wire :sct3rdq_trans_id, width: 2
  wire :sct3rdq_rd16_adtype, width: 8
  wire :sct3rdq_rd16_ad, width: 128
  wire :sct3rdq_state, width: 3
  wire :sct3rdq_uece_err, width: 2
  wire :sct3rdq_uece_err_p1, width: 2
  wire :sct3rdq_rd64_0_adtype, width: 8
  wire :sct3rdq_rd64_0_ad, width: 128
  wire :sct3rdq_rd64_1_adtype, width: 8
  wire :sct3rdq_rd64_1_ad, width: 128
  wire :sct3rdq_rd64_2_adtype, width: 8
  wire :sct3rdq_rd64_2_ad, width: 128
  wire :sct3rdq_rd64_3_adtype, width: 8
  wire :sct3rdq_rd64_3_ad, width: 128
  wire :sct3rdq_rder_adtype, width: 8
  wire :sct3rdq_rder_error, width: 3
  wire :sct3rdq_rder_ad, width: 128
  wire :piorqq_ncrd_adtype, width: 8
  wire :piorqq_ncrd_ad, width: 128
  wire :piorqq_ncwr_0_adtype, width: 8
  wire :piorqq_ncwr_0_ad, width: 128
  wire :piorqq_ncwr_1_adtype, width: 8
  wire :piorqq_ncwr_1_ad, width: 128
  wire :pioackq_target_aid, width: 5
  wire :pioackq_source_aid, width: 5
  wire :pioackq_intack_adtype, width: 8
  wire :pioackq_intack_ad, width: 128
  wire :pioackq_intnack_adtype, width: 8
  wire :pioackq_intnack_ad, width: 128
  wire :dbgq_target_aid, width: 4
  wire :dbgq_trans_id, width: 2
  wire :dbgq_rd16_adtype, width: 8
  wire :dbgq_rd16_ad, width: 128
  wire :jbi_io_j_adp_0_0
  wire :jbi_io_j_adp_1_1
  wire :jbi_io_j_adp_2_2
  wire :jbi_io_j_adp_3_3

  instance :sct0rdq_ue_err_p1_reg, DffNs, SIZE: 1
  port :sct0rdq_ue_err => [:sct0rdq_ue_err_p1_reg, :din]
  port :clk => [:sct0rdq_ue_err_p1_reg, :clk]
  port [:sct0rdq_ue_err_p1_reg, :q] => :sct0rdq_ue_err_p1

  instance :sct1rdq_ue_err_p1_reg, DffNs, SIZE: 1
  port :sct1rdq_ue_err => [:sct1rdq_ue_err_p1_reg, :din]
  port :clk => [:sct1rdq_ue_err_p1_reg, :clk]
  port [:sct1rdq_ue_err_p1_reg, :q] => :sct1rdq_ue_err_p1

  instance :sct2rdq_ue_err_p1_reg, DffNs, SIZE: 1
  port :sct2rdq_ue_err => [:sct2rdq_ue_err_p1_reg, :din]
  port :clk => [:sct2rdq_ue_err_p1_reg, :clk]
  port [:sct2rdq_ue_err_p1_reg, :q] => :sct2rdq_ue_err_p1

  instance :sct3rdq_ue_err_p1_reg, DffNs, SIZE: 1
  port :sct3rdq_ue_err => [:sct3rdq_ue_err_p1_reg, :din]
  port :clk => [:sct3rdq_ue_err_p1_reg, :clk]
  port [:sct3rdq_ue_err_p1_reg, :q] => :sct3rdq_ue_err_p1

  behavior do
    debug_info <= cat(
      lit(0, width: 11), thread_id, sct0rdq_trans_count, sct1rdq_trans_count, sct2rdq_trans_count,
      sct3rdq_trans_count, lit(0, width: 3), ncio_prqq_level, lit(0, width: 3), ncio_makq_level
    )
    idle_adtype <= lit(255, width: 8)
    idle_ad <= mux(csr_jbi_debug_info_enb, cat(lit(0xffff, width: 16), debug_info, lit(0xffffffffffffffff, width: 64)), lit(0xffffffffffffffffffffffffffffffff, width: 128))
    sct0rdq_target_aid <= sct0rdq_jid[5..2]
    sct0rdq_trans_id <= sct0rdq_jid[1..0]
    sct0rdq_rd16_adtype <= cat(lit(2, width: 2), sct0rdq_target_aid, sct0rdq_trans_id)
    sct0rdq_rd16_ad <= sct0rdq_data
    sct0rdq_state <= mux((sct0rdq_install_state == lit(0, width: 1)), lit(0, width: 3), lit(1, width: 3))
    sct0rdq_uece_err <= cat(sct0rdq_ue_err, lit(0, width: 1))
    sct0rdq_uece_err_p1 <= cat(sct0rdq_ue_err_p1, lit(0, width: 1))
    sct0rdq_rd64_0_adtype <= cat(lit(1, width: 2), sct0rdq_target_aid, sct0rdq_trans_id)
    sct0rdq_rd64_0_ad <= sct0rdq_data
    sct0rdq_rd64_1_adtype <= cat(lit(0, width: 1), sct0rdq_uece_err_p1, sct0rdq_uece_err, sct0rdq_state)
    sct0rdq_rd64_1_ad <= sct0rdq_data
    sct0rdq_rd64_2_adtype <= cat(lit(0, width: 3), sct0rdq_uece_err, lit(0, width: 3))
    sct0rdq_rd64_2_ad <= sct0rdq_data
    sct0rdq_rd64_3_adtype <= cat(lit(0, width: 3), sct0rdq_uece_err, lit(0, width: 3))
    sct0rdq_rd64_3_ad <= sct0rdq_data
    sct0rdq_rder_adtype <= cat(lit(0, width: 2), sct0rdq_target_aid, sct0rdq_trans_id)
    sct0rdq_rder_error <= mux(sct0rdq_unmapped_error, lit(2, width: 3), lit(1, width: 3))
    sct0rdq_rder_ad <= cat(sct0rdq_data[127..3], sct0rdq_rder_error)
    sct1rdq_target_aid <= sct1rdq_jid[5..2]
    sct1rdq_trans_id <= sct1rdq_jid[1..0]
    sct1rdq_rd16_adtype <= cat(lit(2, width: 2), sct1rdq_target_aid, sct1rdq_trans_id)
    sct1rdq_rd16_ad <= sct1rdq_data
    sct1rdq_state <= mux((sct1rdq_install_state == lit(0, width: 1)), lit(0, width: 3), lit(1, width: 3))
    sct1rdq_uece_err <= cat(sct1rdq_ue_err, lit(0, width: 1))
    sct1rdq_uece_err_p1 <= cat(sct1rdq_ue_err_p1, lit(0, width: 1))
    sct1rdq_rd64_0_adtype <= cat(lit(1, width: 2), sct1rdq_target_aid, sct1rdq_trans_id)
    sct1rdq_rd64_0_ad <= sct1rdq_data
    sct1rdq_rd64_1_adtype <= cat(lit(0, width: 1), sct1rdq_uece_err_p1, sct1rdq_uece_err, sct1rdq_state)
    sct1rdq_rd64_1_ad <= sct1rdq_data
    sct1rdq_rd64_2_adtype <= cat(lit(0, width: 3), sct1rdq_uece_err, lit(0, width: 3))
    sct1rdq_rd64_2_ad <= sct1rdq_data
    sct1rdq_rd64_3_adtype <= cat(lit(0, width: 3), sct1rdq_uece_err, lit(0, width: 3))
    sct1rdq_rd64_3_ad <= sct1rdq_data
    sct1rdq_rder_adtype <= cat(lit(0, width: 2), sct1rdq_target_aid, sct1rdq_trans_id)
    sct1rdq_rder_error <= mux(sct1rdq_unmapped_error, lit(2, width: 3), lit(1, width: 3))
    sct1rdq_rder_ad <= cat(sct1rdq_data[127..3], sct1rdq_rder_error)
    sct2rdq_target_aid <= sct2rdq_jid[5..2]
    sct2rdq_trans_id <= sct2rdq_jid[1..0]
    sct2rdq_rd16_adtype <= cat(lit(2, width: 2), sct2rdq_target_aid, sct2rdq_trans_id)
    sct2rdq_rd16_ad <= sct2rdq_data
    sct2rdq_state <= mux((sct2rdq_install_state == lit(0, width: 1)), lit(0, width: 3), lit(1, width: 3))
    sct2rdq_uece_err <= cat(sct2rdq_ue_err, lit(0, width: 1))
    sct2rdq_uece_err_p1 <= cat(sct2rdq_ue_err_p1, lit(0, width: 1))
    sct2rdq_rd64_0_adtype <= cat(lit(1, width: 2), sct2rdq_target_aid, sct2rdq_trans_id)
    sct2rdq_rd64_0_ad <= sct2rdq_data
    sct2rdq_rd64_1_adtype <= cat(lit(0, width: 1), sct2rdq_uece_err_p1, sct2rdq_uece_err, sct2rdq_state)
    sct2rdq_rd64_1_ad <= sct2rdq_data
    sct2rdq_rd64_2_adtype <= cat(lit(0, width: 3), sct2rdq_uece_err, lit(0, width: 3))
    sct2rdq_rd64_2_ad <= sct2rdq_data
    sct2rdq_rd64_3_adtype <= cat(lit(0, width: 3), sct2rdq_uece_err, lit(0, width: 3))
    sct2rdq_rd64_3_ad <= sct2rdq_data
    sct2rdq_rder_adtype <= cat(lit(0, width: 2), sct2rdq_target_aid, sct2rdq_trans_id)
    sct2rdq_rder_error <= mux(sct2rdq_unmapped_error, lit(2, width: 3), lit(1, width: 3))
    sct2rdq_rder_ad <= cat(sct2rdq_data[127..3], sct2rdq_rder_error)
    sct3rdq_target_aid <= sct3rdq_jid[5..2]
    sct3rdq_trans_id <= sct3rdq_jid[1..0]
    sct3rdq_rd16_adtype <= cat(lit(2, width: 2), sct3rdq_target_aid, sct3rdq_trans_id)
    sct3rdq_rd16_ad <= sct3rdq_data
    sct3rdq_state <= mux((sct3rdq_install_state == lit(0, width: 1)), lit(0, width: 3), lit(1, width: 3))
    sct3rdq_uece_err <= cat(sct3rdq_ue_err, lit(0, width: 1))
    sct3rdq_uece_err_p1 <= cat(sct3rdq_ue_err_p1, lit(0, width: 1))
    sct3rdq_rd64_0_adtype <= cat(lit(1, width: 2), sct3rdq_target_aid, sct3rdq_trans_id)
    sct3rdq_rd64_0_ad <= sct3rdq_data
    sct3rdq_rd64_1_adtype <= cat(lit(0, width: 1), sct3rdq_uece_err_p1, sct3rdq_uece_err, sct3rdq_state)
    sct3rdq_rd64_1_ad <= sct3rdq_data
    sct3rdq_rd64_2_adtype <= cat(lit(0, width: 3), sct3rdq_uece_err, lit(0, width: 3))
    sct3rdq_rd64_2_ad <= sct3rdq_data
    sct3rdq_rd64_3_adtype <= cat(lit(0, width: 3), sct3rdq_uece_err, lit(0, width: 3))
    sct3rdq_rd64_3_ad <= sct3rdq_data
    sct3rdq_rder_adtype <= cat(lit(0, width: 2), sct3rdq_target_aid, sct3rdq_trans_id)
    sct3rdq_rder_error <= mux(sct3rdq_unmapped_error, lit(2, width: 3), lit(1, width: 3))
    sct3rdq_rder_ad <= cat(sct3rdq_data[127..3], sct3rdq_rder_error)
    piorqq_ncrd_adtype <= cat(lit(3, width: 2), unused_jid[5..2], unused_jid[1..0])
    _piorqq_ncrd_ad_1 = cat(
      ncio_pio_be, lit(16, width: 5), ncio_pio_ad[42..0], ncio_pio_be, lit(16, width: 5),
      ncio_pio_ad[42..0]
    )
    piorqq_ncrd_ad <= mux(csr_jbi_debug_info_enb, cat(ncio_pio_be, debug_info, ncio_pio_be, lit(16, width: 5), ncio_pio_ad[42..0]), _piorqq_ncrd_ad_1)
    piorqq_ncwr_0_adtype <= lit(192, width: 8)
    _piorqq_ncwr_0_ad_2 = cat(
      ncio_pio_be, lit(18, width: 5), ncio_pio_ad[42..0], ncio_pio_be, lit(18, width: 5),
      ncio_pio_ad[42..0]
    )
    piorqq_ncwr_0_ad <= mux(csr_jbi_debug_info_enb, cat(ncio_pio_be, debug_info, ncio_pio_be, lit(18, width: 5), ncio_pio_ad[42..0]), _piorqq_ncwr_0_ad_2)
    piorqq_ncwr_1_adtype <= cat(lit(0, width: 3), ncio_pio_ue, lit(0, width: 1), lit(0, width: 3))
    piorqq_ncwr_1_ad <= cat(ncio_pio_ad, ncio_pio_ad)
    pioackq_target_aid <= ncio_mondo_agnt_id
    pioackq_source_aid <= ncio_mondo_cpu_id
    pioackq_intack_adtype <= lit(192, width: 8)
    _pioackq_intack_ad_3 = cat(
      lit(0, width: 16), debug_info, lit(0, width: 16), lit(21, width: 5), lit(0, width: 2),
      pioackq_target_aid, pioackq_source_aid, lit(0, width: 31)
    )
    _pioackq_intack_ad_4 = cat(
      lit(0, width: 16), lit(21, width: 5), lit(0, width: 2), pioackq_target_aid, pioackq_source_aid,
      lit(0, width: 31), lit(0, width: 16), lit(21, width: 5), lit(0, width: 2), pioackq_target_aid,
      pioackq_source_aid, lit(0, width: 31)
    )
    pioackq_intack_ad <= mux(csr_jbi_debug_info_enb, _pioackq_intack_ad_3, _pioackq_intack_ad_4)
    pioackq_intnack_adtype <= lit(192, width: 8)
    _pioackq_intnack_ad_5 = cat(
      lit(0, width: 16), debug_info, lit(0, width: 16), lit(22, width: 5), lit(0, width: 2),
      pioackq_target_aid, pioackq_source_aid, lit(0, width: 31)
    )
    _pioackq_intnack_ad_6 = cat(
      lit(0, width: 16), lit(22, width: 5), lit(0, width: 2), pioackq_target_aid, pioackq_source_aid,
      lit(0, width: 31), lit(0, width: 16), lit(22, width: 5), lit(0, width: 2), pioackq_target_aid,
      pioackq_source_aid, lit(0, width: 31)
    )
    pioackq_intnack_ad <= mux(csr_jbi_debug_info_enb, _pioackq_intnack_ad_5, _pioackq_intnack_ad_6)
    dbgq_target_aid <= lit(4, width: 4)
    dbgq_trans_id <= lit(0, width: 2)
    dbgq_rd16_adtype <= cat(lit(2, width: 2), dbgq_target_aid, dbgq_trans_id)
    dbgq_rd16_ad <= dbg_data
    _j_ad_7 = case_expr(cat(sel_queue, sel_j_adbus), {
      102 => cat(sct0rdq_rd16_adtype, sct0rdq_rd16_ad)[127..0],
      103 => cat(sct0rdq_rd64_0_adtype, sct0rdq_rd64_0_ad)[127..0],
      104 => cat(sct0rdq_rd64_1_adtype, sct0rdq_rd64_1_ad)[127..0],
      105 => cat(sct0rdq_rd64_2_adtype, sct0rdq_rd64_2_ad)[127..0],
      106 => cat(sct0rdq_rd64_3_adtype, sct0rdq_rd64_3_ad)[127..0],
      107 => cat(sct0rdq_rder_adtype, sct0rdq_rder_ad)[127..0],
      86 => cat(sct1rdq_rd16_adtype, sct1rdq_rd16_ad)[127..0],
      87 => cat(sct1rdq_rd64_0_adtype, sct1rdq_rd64_0_ad)[127..0],
      88 => cat(sct1rdq_rd64_1_adtype, sct1rdq_rd64_1_ad)[127..0],
      89 => cat(sct1rdq_rd64_2_adtype, sct1rdq_rd64_2_ad)[127..0],
      90 => cat(sct1rdq_rd64_3_adtype, sct1rdq_rd64_3_ad)[127..0],
      91 => cat(sct1rdq_rder_adtype, sct1rdq_rder_ad)[127..0],
      70 => cat(sct2rdq_rd16_adtype, sct2rdq_rd16_ad)[127..0],
      71 => cat(sct2rdq_rd64_0_adtype, sct2rdq_rd64_0_ad)[127..0],
      72 => cat(sct2rdq_rd64_1_adtype, sct2rdq_rd64_1_ad)[127..0],
      73 => cat(sct2rdq_rd64_2_adtype, sct2rdq_rd64_2_ad)[127..0],
      74 => cat(sct2rdq_rd64_3_adtype, sct2rdq_rd64_3_ad)[127..0],
      75 => cat(sct2rdq_rder_adtype, sct2rdq_rder_ad)[127..0],
      54 => cat(sct3rdq_rd16_adtype, sct3rdq_rd16_ad)[127..0],
      55 => cat(sct3rdq_rd64_0_adtype, sct3rdq_rd64_0_ad)[127..0],
      56 => cat(sct3rdq_rd64_1_adtype, sct3rdq_rd64_1_ad)[127..0],
      57 => cat(sct3rdq_rd64_2_adtype, sct3rdq_rd64_2_ad)[127..0],
      58 => cat(sct3rdq_rd64_3_adtype, sct3rdq_rd64_3_ad)[127..0],
      59 => cat(sct3rdq_rder_adtype, sct3rdq_rder_ad)[127..0],
      35 => cat(piorqq_ncrd_adtype, piorqq_ncrd_ad)[127..0],
      36 => cat(piorqq_ncwr_0_adtype, piorqq_ncwr_0_ad)[127..0],
      37 => cat(piorqq_ncwr_1_adtype, piorqq_ncwr_1_ad)[127..0],
      17 => cat(pioackq_intack_adtype, pioackq_intack_ad)[127..0],
      18 => cat(pioackq_intnack_adtype, pioackq_intnack_ad)[127..0],
      118 => cat(dbgq_rd16_adtype, dbgq_rd16_ad)[127..0]
    }, default: lit(0, width: 128), width: 128)
    j_ad <= mux(((cat(sel_queue, sel_j_adbus) & lit(15, width: 7)) == lit(0, width: 7)), cat(idle_adtype, idle_ad)[127..0], _j_ad_7)
    _jbi_io_j_adtype_8 = case_expr(cat(sel_queue, sel_j_adbus), {
      102 => cat(sct0rdq_rd16_adtype, sct0rdq_rd16_ad)[135..128],
      103 => cat(sct0rdq_rd64_0_adtype, sct0rdq_rd64_0_ad)[135..128],
      104 => cat(sct0rdq_rd64_1_adtype, sct0rdq_rd64_1_ad)[135..128],
      105 => cat(sct0rdq_rd64_2_adtype, sct0rdq_rd64_2_ad)[135..128],
      106 => cat(sct0rdq_rd64_3_adtype, sct0rdq_rd64_3_ad)[135..128],
      107 => cat(sct0rdq_rder_adtype, sct0rdq_rder_ad)[135..128],
      86 => cat(sct1rdq_rd16_adtype, sct1rdq_rd16_ad)[135..128],
      87 => cat(sct1rdq_rd64_0_adtype, sct1rdq_rd64_0_ad)[135..128],
      88 => cat(sct1rdq_rd64_1_adtype, sct1rdq_rd64_1_ad)[135..128],
      89 => cat(sct1rdq_rd64_2_adtype, sct1rdq_rd64_2_ad)[135..128],
      90 => cat(sct1rdq_rd64_3_adtype, sct1rdq_rd64_3_ad)[135..128],
      91 => cat(sct1rdq_rder_adtype, sct1rdq_rder_ad)[135..128],
      70 => cat(sct2rdq_rd16_adtype, sct2rdq_rd16_ad)[135..128],
      71 => cat(sct2rdq_rd64_0_adtype, sct2rdq_rd64_0_ad)[135..128],
      72 => cat(sct2rdq_rd64_1_adtype, sct2rdq_rd64_1_ad)[135..128],
      73 => cat(sct2rdq_rd64_2_adtype, sct2rdq_rd64_2_ad)[135..128],
      74 => cat(sct2rdq_rd64_3_adtype, sct2rdq_rd64_3_ad)[135..128],
      75 => cat(sct2rdq_rder_adtype, sct2rdq_rder_ad)[135..128],
      54 => cat(sct3rdq_rd16_adtype, sct3rdq_rd16_ad)[135..128],
      55 => cat(sct3rdq_rd64_0_adtype, sct3rdq_rd64_0_ad)[135..128],
      56 => cat(sct3rdq_rd64_1_adtype, sct3rdq_rd64_1_ad)[135..128],
      57 => cat(sct3rdq_rd64_2_adtype, sct3rdq_rd64_2_ad)[135..128],
      58 => cat(sct3rdq_rd64_3_adtype, sct3rdq_rd64_3_ad)[135..128],
      59 => cat(sct3rdq_rder_adtype, sct3rdq_rder_ad)[135..128],
      35 => cat(piorqq_ncrd_adtype, piorqq_ncrd_ad)[135..128],
      36 => cat(piorqq_ncwr_0_adtype, piorqq_ncwr_0_ad)[135..128],
      37 => cat(piorqq_ncwr_1_adtype, piorqq_ncwr_1_ad)[135..128],
      17 => cat(pioackq_intack_adtype, pioackq_intack_ad)[135..128],
      18 => cat(pioackq_intnack_adtype, pioackq_intnack_ad)[135..128],
      118 => cat(dbgq_rd16_adtype, dbgq_rd16_ad)[135..128]
    }, default: lit(0, width: 8), width: 8)
    jbi_io_j_adtype <= mux(((cat(sel_queue, sel_j_adbus) & lit(15, width: 7)) == lit(0, width: 7)), cat(idle_adtype, idle_ad)[135..128], _jbi_io_j_adtype_8)
    jbi_io_j_ad <= cat(
      j_ad[127..97], (j_ad[96] ^ inj_err_j_ad[3]), j_ad[95..65], (j_ad[64] ^ inj_err_j_ad[2]),
      j_ad[63..33], (j_ad[32] ^ inj_err_j_ad[1]), j_ad[31..1], (j_ad[0] ^ inj_err_j_ad[0])
    )
    jbi_io_j_adp_0_0 <= (~reduce_xor(j_ad[31..0]))
    jbi_io_j_adp_1_1 <= (~reduce_xor(j_ad[63..32]))
    jbi_io_j_adp_2_2 <= (~reduce_xor(j_ad[95..64]))
    jbi_io_j_adp_3_3 <= (~(reduce_xor(j_ad[127..96]) ^ reduce_xor(jbi_io_j_adtype)))
    jbi_io_j_adp <= cat(jbi_io_j_adp_3_3, jbi_io_j_adp_2_2, jbi_io_j_adp_1_1, jbi_io_j_adp_0_0)
  end
end
