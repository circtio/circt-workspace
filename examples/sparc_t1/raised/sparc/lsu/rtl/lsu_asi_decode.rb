# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_asi_decode.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_asi_decode.v:35 (fixed configuration)
class LsuAsiDecode < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_asi_decode"
  end

  output :asi_internal_d
  output :nucleus_asi_d
  output :primary_asi_d
  output :secondary_asi_d
  output :lendian_asi_d
  output :nofault_asi_d
  output :quad_asi_d
  output :binit_quad_asi_d
  output :dcache_byp_asi_d
  output :tlb_lng_ltncy_asi_d
  output :tlb_byp_asi_d
  output :as_if_user_asi_d
  output :atomic_asi_d
  output :blk_asi_d
  output :dc_diagnstc_asi_d
  output :dtagv_diagnstc_asi_d
  output :wr_only_asi_d
  output :rd_only_asi_d
  output :unimp_asi_d
  output :ifu_nontlb_asi_d
  output :recognized_asi_d
  output :ifill_tlb_asi_d
  output :dfill_tlb_asi_d
  output :rd_only_ltlb_asi_d
  output :wr_only_ltlb_asi_d
  output :phy_use_ec_asi_d
  output :phy_byp_ec_asi_d
  output :mmu_rd_only_asi_d
  output :intrpt_disp_asi_d
  output :dmmu_asi58_d
  output :immu_asi50_d
  input :asi_d, width: 8

  wire :quad_ldd_real
  wire :quad_ldd_real_little
  wire :asi_if_user_prim_all_d
  wire :asi_if_user_sec_all_d
  wire :asi_if_user_prim_d
  wire :asi_if_user_sec_d
  wire :nucleus_asi_exact_d
  wire :prim_asi_exact_d
  wire :phy_use_ec_asi
  wire :phy_byp_ec_asi
  wire :sec_asi_exact_d
  wire :idemap
  wire :ddemap
  wire :ddata_in
  wire :ddaccess
  wire :dtag_read
  wire :idata_in
  wire :idaccess
  wire :invld_all
  wire :itag_read
  wire :blk_asif_usr_plittle
  wire :blk_asif_usr_slittle
  wire :blk_plittle
  wire :blk_slittle
  wire :blk_asif_usr_p
  wire :blk_asif_usr_s
  wire :blk_cmt_p
  wire :blk_cmt_s
  wire :blk_p
  wire :blk_s
  wire :binit_nucleus_d
  wire :binit_nucleus_little_d
  wire :real_mem_little
  wire :real_io_little
  wire :unimp_CD_prm
  wire :unimp_CD_sec
  wire :dtsb_8k_ptr
  wire :dtsb_64k_ptr
  wire :dtsb_dir_ptr
  wire :itsb_8k_ptr
  wire :itsb_64k_ptr
  wire :unimp_C
  wire :unimp_D

  behavior do
    dtsb_8k_ptr <= (asi_d == lit(89, width: 8))
    dtsb_64k_ptr <= (asi_d == lit(90, width: 8))
    dtsb_dir_ptr <= (asi_d == lit(91, width: 8))
    itsb_8k_ptr <= (asi_d == lit(81, width: 8))
    itsb_64k_ptr <= (asi_d == lit(82, width: 8))
    mmu_rd_only_asi_d <= ((((dtsb_8k_ptr | dtsb_64k_ptr) | dtsb_dir_ptr) | itsb_8k_ptr) | itsb_64k_ptr)
    intrpt_disp_asi_d <= (asi_d == lit(115, width: 8))
    dmmu_asi58_d <= (asi_d == lit(88, width: 8))
    immu_asi50_d <= (asi_d == lit(80, width: 8))
    _asi_internal_d_1 = ((((asi_d == lit(64, width: 8)) | (asi_d == lit(69, width: 8))) | (asi_d == lit(80, width: 8))) | itsb_8k_ptr)
    _asi_internal_d_2 = ((((_asi_internal_d_1 | itsb_64k_ptr) | dmmu_asi58_d) | (asi_d == lit(33, width: 8))) | (asi_d == lit(32, width: 8)))
    _asi_internal_d_3 = (((_asi_internal_d_2 | (asi_d == lit(37, width: 8))) | (asi_d == lit(79, width: 8))) | dtsb_8k_ptr)
    _asi_internal_d_4 = ((((_asi_internal_d_3 | dtsb_64k_ptr) | dtsb_dir_ptr) | (asi_d == lit(114, width: 8))) | intrpt_disp_asi_d)
    _asi_internal_d_5 = (((_asi_internal_d_4 | (asi_d == lit(116, width: 8))) | (asi_d == lit(68, width: 8))) | (asi_d == lit(49, width: 8)))
    _asi_internal_d_6 = (((_asi_internal_d_5 | (asi_d == lit(50, width: 8))) | (asi_d == lit(57, width: 8))) | (asi_d == lit(58, width: 8)))
    _asi_internal_d_7 = (((_asi_internal_d_6 | (asi_d == lit(51, width: 8))) | (asi_d == lit(59, width: 8))) | (asi_d == lit(53, width: 8)))
    _asi_internal_d_8 = (((_asi_internal_d_7 | (asi_d == lit(54, width: 8))) | (asi_d == lit(61, width: 8))) | (asi_d == lit(62, width: 8)))
    _asi_internal_d_9 = (((_asi_internal_d_8 | (asi_d == lit(55, width: 8))) | (asi_d == lit(63, width: 8))) | dc_diagnstc_asi_d)
    asi_internal_d <= (((_asi_internal_d_9 | dtagv_diagnstc_asi_d) | tlb_lng_ltncy_asi_d) | ifu_nontlb_asi_d)
    _ifu_nontlb_asi_d_10 = ((((asi_d == lit(66, width: 8)) | (asi_d == lit(67, width: 8))) | (asi_d == lit(75, width: 8))) | (asi_d == lit(76, width: 8)))
    ifu_nontlb_asi_d <= (((_ifu_nontlb_asi_d_10 | (asi_d == lit(77, width: 8))) | (asi_d == lit(102, width: 8))) | (asi_d == lit(103, width: 8)))
    dc_diagnstc_asi_d <= (asi_d == lit(70, width: 8))
    dtagv_diagnstc_asi_d <= (asi_d == lit(71, width: 8))
    idemap <= (asi_d == lit(87, width: 8))
    ddemap <= (asi_d == lit(95, width: 8))
    ddata_in <= (asi_d == lit(92, width: 8))
    ddaccess <= (asi_d == lit(93, width: 8))
    dtag_read <= (asi_d == lit(94, width: 8))
    idata_in <= (asi_d == lit(84, width: 8))
    idaccess <= (asi_d == lit(85, width: 8))
    invld_all <= (asi_d == lit(96, width: 8))
    itag_read <= (asi_d == lit(86, width: 8))
    _tlb_lng_ltncy_asi_d_11 = (((((((idemap | ddemap) | ddata_in) | ddaccess) | dtag_read) | idata_in) | idaccess) | invld_all)
    tlb_lng_ltncy_asi_d <= (_tlb_lng_ltncy_asi_d_11 | itag_read)
    wr_only_ltlb_asi_d <= ((((ddata_in | idata_in) | idemap) | ddemap) | invld_all)
    rd_only_ltlb_asi_d <= (dtag_read | itag_read)
    ifill_tlb_asi_d <= (idata_in | idaccess)
    dfill_tlb_asi_d <= (ddata_in | ddaccess)
    nucleus_asi_exact_d <= ((asi_d == lit(4, width: 8)) | (asi_d == lit(12, width: 8)))
    nucleus_asi_d <= ((nucleus_asi_exact_d | (asi_d == lit(36, width: 8))) | (asi_d == lit(44, width: 8)))
    asi_if_user_prim_d <= ((asi_d == lit(16, width: 8)) | (asi_d == lit(24, width: 8)))
    asi_if_user_prim_all_d <= ((asi_if_user_prim_d | (asi_d == lit(34, width: 8))) | (asi_d == lit(42, width: 8)))
    prim_asi_exact_d <= ((asi_d == lit(128, width: 8)) | (asi_d == lit(136, width: 8)))
    _primary_asi_d_12 = (((asi_if_user_prim_all_d | prim_asi_exact_d) | (asi_d == lit(130, width: 8))) | (asi_d == lit(138, width: 8)))
    _primary_asi_d_13 = (((_primary_asi_d_12 | (asi_d == lit(226, width: 8))) | (asi_d == lit(234, width: 8))) | blk_asif_usr_p)
    primary_asi_d <= (((((_primary_asi_d_13 | blk_asif_usr_plittle) | blk_plittle) | blk_p) | blk_cmt_p) | unimp_CD_prm)
    asi_if_user_sec_d <= ((asi_d == lit(17, width: 8)) | (asi_d == lit(25, width: 8)))
    asi_if_user_sec_all_d <= ((asi_if_user_sec_d | (asi_d == lit(35, width: 8))) | (asi_d == lit(43, width: 8)))
    _as_if_user_asi_d_14 = ((((asi_if_user_prim_all_d | asi_if_user_sec_all_d) | blk_asif_usr_p) | blk_asif_usr_plittle) | blk_asif_usr_s)
    as_if_user_asi_d <= (_as_if_user_asi_d_14 | blk_asif_usr_slittle)
    sec_asi_exact_d <= ((asi_d == lit(129, width: 8)) | (asi_d == lit(137, width: 8)))
    _secondary_asi_d_15 = (((asi_if_user_sec_all_d | sec_asi_exact_d) | (asi_d == lit(131, width: 8))) | (asi_d == lit(139, width: 8)))
    _secondary_asi_d_16 = (((_secondary_asi_d_15 | (asi_d == lit(227, width: 8))) | (asi_d == lit(235, width: 8))) | blk_asif_usr_s)
    secondary_asi_d <= (((((_secondary_asi_d_16 | blk_asif_usr_slittle) | blk_slittle) | blk_s) | blk_cmt_s) | unimp_CD_sec)
    _lendian_asi_d_17 = ((((asi_d == lit(12, width: 8)) | (asi_d == lit(44, width: 8))) | (asi_d == lit(24, width: 8))) | (asi_d == lit(138, width: 8)))
    _lendian_asi_d_18 = (((_lendian_asi_d_17 | (asi_d == lit(139, width: 8))) | (asi_d == lit(42, width: 8))) | (asi_d == lit(234, width: 8)))
    _lendian_asi_d_19 = (((_lendian_asi_d_18 | (asi_d == lit(25, width: 8))) | (asi_d == lit(137, width: 8))) | (asi_d == lit(136, width: 8)))
    _lendian_asi_d_20 = (((_lendian_asi_d_19 | (asi_d == lit(43, width: 8))) | (asi_d == lit(235, width: 8))) | real_mem_little)
    _lendian_asi_d_21 = ((((_lendian_asi_d_20 | real_io_little) | blk_asif_usr_plittle) | blk_asif_usr_slittle) | blk_plittle)
    lendian_asi_d <= (((_lendian_asi_d_21 | blk_slittle) | quad_ldd_real_little) | binit_nucleus_little_d)
    _nofault_asi_d_22 = (((asi_d == lit(130, width: 8)) | (asi_d == lit(138, width: 8))) | (asi_d == lit(131, width: 8)))
    nofault_asi_d <= (_nofault_asi_d_22 | (asi_d == lit(139, width: 8)))
    binit_nucleus_d <= (asi_d == lit(39, width: 8))
    binit_nucleus_little_d <= (asi_d == lit(47, width: 8))
    _binit_quad_asi_d_23 = (((binit_nucleus_d | binit_nucleus_little_d) | (asi_d == lit(34, width: 8))) | (asi_d == lit(42, width: 8)))
    _binit_quad_asi_d_24 = (((_binit_quad_asi_d_23 | (asi_d == lit(35, width: 8))) | (asi_d == lit(43, width: 8))) | (asi_d == lit(226, width: 8)))
    binit_quad_asi_d <= (((_binit_quad_asi_d_24 | (asi_d == lit(234, width: 8))) | (asi_d == lit(227, width: 8))) | (asi_d == lit(235, width: 8)))
    quad_ldd_real <= (asi_d == lit(38, width: 8))
    quad_ldd_real_little <= (asi_d == lit(46, width: 8))
    quad_asi_d <= ((((binit_quad_asi_d | quad_ldd_real) | quad_ldd_real_little) | (asi_d == lit(36, width: 8))) | (asi_d == lit(44, width: 8)))
    real_io_little <= (asi_d == lit(29, width: 8))
    real_mem_little <= (asi_d == lit(28, width: 8))
    phy_byp_ec_asi <= ((asi_d == lit(21, width: 8)) | real_io_little)
    phy_use_ec_asi <= ((asi_d == lit(20, width: 8)) | real_mem_little)
    phy_use_ec_asi_d <= phy_use_ec_asi
    phy_byp_ec_asi_d <= phy_byp_ec_asi
    tlb_byp_asi_d <= (((phy_byp_ec_asi | phy_use_ec_asi) | quad_ldd_real) | quad_ldd_real_little)
    _atomic_asi_d_25 = ((((nucleus_asi_exact_d | prim_asi_exact_d) | sec_asi_exact_d) | asi_if_user_prim_d) | asi_if_user_sec_d)
    atomic_asi_d <= (_atomic_asi_d_25 | phy_use_ec_asi)
    dcache_byp_asi_d <= tlb_byp_asi_d
    rd_only_asi_d <= ((_nofault_asi_d_22 | (asi_d == lit(139, width: 8))) | (asi_d == lit(116, width: 8)))
    wr_only_asi_d <= (asi_d == lit(115, width: 8))
    blk_asif_usr_p <= (asi_d == lit(22, width: 8))
    blk_asif_usr_plittle <= (asi_d == lit(30, width: 8))
    blk_asif_usr_s <= (asi_d == lit(23, width: 8))
    blk_asif_usr_slittle <= (asi_d == lit(31, width: 8))
    blk_plittle <= (asi_d == lit(248, width: 8))
    blk_slittle <= (asi_d == lit(249, width: 8))
    blk_cmt_p <= (asi_d == lit(224, width: 8))
    blk_cmt_s <= (asi_d == lit(225, width: 8))
    blk_p <= (asi_d == lit(240, width: 8))
    blk_s <= (asi_d == lit(241, width: 8))
    _blk_asi_d_26 = ((((((blk_asif_usr_p | blk_asif_usr_s) | blk_plittle) | blk_slittle) | blk_p) | blk_s) | blk_asif_usr_plittle)
    blk_asi_d <= (((_blk_asi_d_26 | blk_asif_usr_slittle) | blk_plittle) | blk_slittle)
    _unimp_c_27 = (((asi_d[3..0] == lit(6, width: 4)) | (asi_d[3..0] == lit(7, width: 4))) | (asi_d[3..0] == lit(14, width: 4)))
    unimp_C <= ((asi_d[7..4] == lit(12, width: 4)) & (~(_unimp_c_27 | (asi_d[3..0] == lit(15, width: 4)))))
    _unimp_d_28 = (((asi_d[3..0] == lit(4, width: 4)) | (asi_d[3..0] == lit(5, width: 4))) | (asi_d[3..0] == lit(6, width: 4)))
    _unimp_d_29 = (((_unimp_d_28 | (asi_d[3..0] == lit(7, width: 4))) | (asi_d[3..0] == lit(12, width: 4))) | (asi_d[3..0] == lit(13, width: 4)))
    unimp_D <= ((asi_d[7..4] == lit(13, width: 4)) & (~((_unimp_d_29 | (asi_d[3..0] == lit(14, width: 4))) | (asi_d[3..0] == lit(15, width: 4)))))
    _unimp_cd_prm_30 = (((asi_d == lit(192, width: 8)) | (asi_d == lit(194, width: 8))) | (asi_d == lit(196, width: 8)))
    _unimp_cd_prm_31 = (((_unimp_cd_prm_30 | (asi_d == lit(200, width: 8))) | (asi_d == lit(202, width: 8))) | (asi_d == lit(204, width: 8)))
    _unimp_cd_prm_32 = (((_unimp_cd_prm_31 | (asi_d == lit(208, width: 8))) | (asi_d == lit(210, width: 8))) | (asi_d == lit(216, width: 8)))
    unimp_CD_prm <= (_unimp_cd_prm_32 | (asi_d == lit(218, width: 8)))
    _unimp_cd_sec_33 = (((asi_d == lit(193, width: 8)) | (asi_d == lit(195, width: 8))) | (asi_d == lit(197, width: 8)))
    _unimp_cd_sec_34 = (((_unimp_cd_sec_33 | (asi_d == lit(201, width: 8))) | (asi_d == lit(203, width: 8))) | (asi_d == lit(205, width: 8)))
    _unimp_cd_sec_35 = (((_unimp_cd_sec_34 | (asi_d == lit(209, width: 8))) | (asi_d == lit(211, width: 8))) | (asi_d == lit(217, width: 8)))
    unimp_CD_sec <= (_unimp_cd_sec_35 | (asi_d == lit(219, width: 8)))
    unimp_asi_d <= (((unimp_C | unimp_D) | blk_cmt_p) | blk_cmt_s)
    _recognized_asi_d_36 = (((((asi_internal_d | nucleus_asi_d) | primary_asi_d) | secondary_asi_d) | lendian_asi_d) | nofault_asi_d)
    recognized_asi_d <= ((((_recognized_asi_d_36 | quad_asi_d) | tlb_byp_asi_d) | unimp_asi_d) | blk_asi_d)
  end
end
