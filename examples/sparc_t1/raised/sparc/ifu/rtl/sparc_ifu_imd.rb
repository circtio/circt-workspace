# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_imd.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_imd.v:30 (fixed configuration)
class SparcIfuImd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_imd"
  end

  output :ifu_exu_imm_data_d, width: 32
  output :dtu_inst_d, width: 32
  output :ifu_exu_rd_d, width: 5
  output :ifu_lsu_rd_e, width: 5
  output :ifu_lsu_imm_asi_d, width: 8
  output :ifu_tlu_imm_asi_d, width: 9
  output :ifu_lsu_imm_asi_vld_d
  output :ifu_tlu_sraddr_d, width: 7
  output :ifu_tlu_sraddr_d_v2, width: 7
  output :imd_dcl_brcond_d, width: 4
  output :imd_dcl_mvcond_d, width: 8
  output :imd_dcl_abit_d
  output :so
  output :ifu_ffu_frs1_d, width: 5
  output :ifu_ffu_frs2_d, width: 5
  output :ifu_ffu_frd_d, width: 5
  output :ifu_ffu_fpopcode_d, width: 9
  output :ifu_ffu_fcc_num_d, width: 2
  input :rclk
  input :se
  input :si
  input :fdp_dtu_inst_s, width: 32
  input :fcl_imd_oddwin_d
  input :dcl_imd_immdata_sel_simm13_d_l
  input :dcl_imd_immdata_sel_movcc_d_l
  input :dcl_imd_immdata_sel_sethi_d_l
  input :dcl_imd_immdata_sel_movr_d_l
  input :dcl_imd_broff_sel_call_d_l
  input :dcl_imd_broff_sel_br_d_l
  input :dcl_imd_broff_sel_bcc_d_l
  input :dcl_imd_broff_sel_bpcc_d_l
  input :dcl_imd_immbr_sel_br_d
  input :dcl_imd_call_inst_d

  wire :sraddr5, width: 5
  wire :imm_data_d, width: 32
  wire :simm13, width: 32
  wire :simm11, width: 32
  wire :simm10, width: 32
  wire :imm22, width: 32
  wire :dbr16, width: 32
  wire :dbcc22_nopred, width: 32
  wire :dbcc19_pred, width: 32
  wire :dcall, width: 32
  wire :broffset_d, width: 32
  wire :clk
  wire :ifu_lsu_imm_asi_vld_f
  wire :inst_d_reg_si, width: 32
  wire :ifu_lsu_imm_asi_inst_din
  wire :ifu_lsu_imm_asi_inst_si
  wire :broffset_mux_dout, width: 32
  wire :immbr_mux_dout, width: 32
  wire :rde_ff_q, width: 5
  wire :rde_ff_si, width: 5
  wire :sraddr_mux_dout, width: 5
  wire :sraddr_mux_in0, width: 5
  wire :sraddr_mux_in1, width: 5
  wire :sraddr_mux_sel
  wire :ifu_exu_rd_d_3_0, width: 4
  wire :ifu_exu_rd_d_4_4

  instance :inst_d_reg, DffS3, SIZE: 32
  port :fdp_dtu_inst_s => [:inst_d_reg, :din]
  port :clk => [:inst_d_reg, :clk]
  port [:inst_d_reg, :q] => :dtu_inst_d
  port :se => [:inst_d_reg, :se]
  port :inst_d_reg_si => [:inst_d_reg, :si]

  instance :ifu_lsu_imm_asi_inst, DffS0, SIZE: 1
  port :ifu_lsu_imm_asi_inst_din => [:ifu_lsu_imm_asi_inst, :din]
  port :clk => [:ifu_lsu_imm_asi_inst, :clk]
  port [:ifu_lsu_imm_asi_inst, :q] => :ifu_lsu_imm_asi_vld_f
  port :se => [:ifu_lsu_imm_asi_inst, :se]
  port :ifu_lsu_imm_asi_inst_si => [:ifu_lsu_imm_asi_inst, :si]

  instance :immdata_mux, DpMux4ds, SIZE: 32
  port [:immdata_mux, :dout] => :imm_data_d
  port :simm13 => [:immdata_mux, :in0]
  port :simm11 => [:immdata_mux, :in1]
  port :simm10 => [:immdata_mux, :in2]
  port :imm22 => [:immdata_mux, :in3]
  port :dcl_imd_immdata_sel_simm13_d_l => [:immdata_mux, :sel0_l]
  port :dcl_imd_immdata_sel_movcc_d_l => [:immdata_mux, :sel1_l]
  port :dcl_imd_immdata_sel_movr_d_l => [:immdata_mux, :sel2_l]
  port :dcl_imd_immdata_sel_sethi_d_l => [:immdata_mux, :sel3_l]

  instance :broffset_mux, DpMux4ds, SIZE: 32
  port [:broffset_mux, :dout] => :broffset_mux_dout
  port :dcall => [:broffset_mux, :in0]
  port :dbr16 => [:broffset_mux, :in1]
  port :dbcc22_nopred => [:broffset_mux, :in2]
  port :dbcc19_pred => [:broffset_mux, :in3]
  port :dcl_imd_broff_sel_call_d_l => [:broffset_mux, :sel0_l]
  port :dcl_imd_broff_sel_br_d_l => [:broffset_mux, :sel1_l]
  port :dcl_imd_broff_sel_bcc_d_l => [:broffset_mux, :sel2_l]
  port :dcl_imd_broff_sel_bpcc_d_l => [:broffset_mux, :sel3_l]

  instance :immbr_mux, DpMux2es, SIZE: 32
  port [:immbr_mux, :dout] => :immbr_mux_dout
  port :imm_data_d => [:immbr_mux, :in0]
  port :broffset_d => [:immbr_mux, :in1]
  port :dcl_imd_immbr_sel_br_d => [:immbr_mux, :sel]

  instance :rde_ff, DffS101, SIZE: 5
  port :ifu_exu_rd_d => [:rde_ff, :din]
  port :clk => [:rde_ff, :clk]
  port [:rde_ff, :q] => :rde_ff_q
  port :se => [:rde_ff, :se]
  port :rde_ff_si => [:rde_ff, :si]

  instance :sraddr_mux, DpMux2es250, SIZE: 5
  port [:sraddr_mux, :dout] => :sraddr_mux_dout
  port :sraddr_mux_in0 => [:sraddr_mux, :in0]
  port :sraddr_mux_in1 => [:sraddr_mux, :in1]
  port :sraddr_mux_sel => [:sraddr_mux, :sel]

  behavior do
    clk <= rclk
    imd_dcl_abit_d <= dtu_inst_d[29]
    simm13 <= cat(dtu_inst_d[12].replicate(19), dtu_inst_d[12..0])
    simm11 <= cat(dtu_inst_d[10].replicate(21), dtu_inst_d[10..0])
    simm10 <= cat(dtu_inst_d[9].replicate(22), dtu_inst_d[9..0])
    imm22 <= cat(dtu_inst_d[21..0], lit(0, width: 10))
    dbr16 <= cat(dtu_inst_d[21].replicate(14), dtu_inst_d[21..20], dtu_inst_d[13..0], lit(0, width: 2))
    dbcc22_nopred <= cat(dtu_inst_d[21].replicate(8), dtu_inst_d[21..0], lit(0, width: 2))
    dbcc19_pred <= cat(dtu_inst_d[18].replicate(11), dtu_inst_d[18..0], lit(0, width: 2))
    dcall <= cat(dtu_inst_d[29..0], lit(0, width: 2))
    imd_dcl_brcond_d <= dtu_inst_d[28..25]
    imd_dcl_mvcond_d <= dtu_inst_d[17..10]
    ifu_tlu_sraddr_d <= cat(dtu_inst_d[19], (dtu_inst_d[20] & (~dtu_inst_d[19])), sraddr5)
    ifu_tlu_sraddr_d_v2 <= ifu_tlu_sraddr_d
    ifu_lsu_imm_asi_d <= dtu_inst_d[12..5]
    ifu_tlu_imm_asi_d <= dtu_inst_d[13..5]
    ifu_lsu_imm_asi_vld_d <= (~ifu_lsu_imm_asi_vld_f)
    ifu_ffu_frd_d <= dtu_inst_d[29..25]
    ifu_ffu_fcc_num_d <= dtu_inst_d[26..25]
    ifu_ffu_frs1_d <= dtu_inst_d[18..14]
    ifu_ffu_fpopcode_d <= dtu_inst_d[13..5]
    ifu_ffu_frs2_d <= dtu_inst_d[4..0]
    inst_d_reg_si <= lit(0, width: 32)
    ifu_lsu_imm_asi_inst_din <= fdp_dtu_inst_s[13]
    ifu_lsu_imm_asi_inst_si <= lit(0, width: 1)
    broffset_d <= broffset_mux_dout
    ifu_exu_imm_data_d <= immbr_mux_dout
    ifu_lsu_rd_e <= rde_ff_q
    rde_ff_si <= lit(0, width: 5)
    sraddr5 <= sraddr_mux_dout
    sraddr_mux_in0 <= dtu_inst_d[18..14]
    sraddr_mux_in1 <= dtu_inst_d[29..25]
    sraddr_mux_sel <= dtu_inst_d[23]
    ifu_exu_rd_d_3_0 <= (dtu_inst_d[28..25] | dcl_imd_call_inst_d.replicate(4))
    ifu_exu_rd_d_4_4 <= ((dtu_inst_d[29] & (~dcl_imd_call_inst_d)) ^ ((dtu_inst_d[28] | dcl_imd_call_inst_d) & fcl_imd_oddwin_d))
    ifu_exu_rd_d <= cat(ifu_exu_rd_d_4_4, ifu_exu_rd_d_3_0)
    so <= lit(0, width: 1)
  end
end
