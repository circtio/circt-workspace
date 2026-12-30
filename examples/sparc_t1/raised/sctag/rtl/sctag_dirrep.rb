# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_dirrep.v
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

# design/sys/iop/sctag/rtl/sctag_dirrep.v:21 (fixed configuration)
class SctagDirrep < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_dirrep"
  end

  output :dirrep_dir_wr_par_c4
  output :dir_vld_c4_l
  output :dc_rd_en_c4
  output :dc_wr_en_c4
  output :inval_mask_dcd_c4, width: 8
  output :dc_rdwr_row_en_c4, width: 4
  output :dc_rdwr_panel_dec_c4, width: 4
  output :dc_lkup_row_dec_c4, width: 4
  output :dc_lkup_panel_dec_c4, width: 4
  output :wr_dc_dir_entry_c4, width: 6
  output :dc_dir_clear_c4
  output :ic_rd_en_c4
  output :ic_wr_en_c4
  output :inval_mask_icd_c4, width: 8
  output :ic_rdwr_row_en_c4, width: 4
  output :ic_rdwr_panel_dec_c4, width: 4
  output :ic_lkup_row_dec_c4, width: 4
  output :ic_lkup_panel_dec_c4, width: 4
  output :wr_ic_dir_entry_c4, width: 6
  output :ic_dir_clear_c4
  output :lkup_addr8_c4
  output :dir_error_c8
  output :so
  output :tagdp_lkup_addr11_c5
  input :ic_parity_out, width: 4
  input :dc_parity_out, width: 4
  input :arbdp_dir_wr_par_c3
  input :arbctl_dir_vld_c3_l
  input :arbctl_ic_rd_en_c3
  input :arbctl_dc_rd_en_c3
  input :arbctl_ic_wr_en_c3
  input :arbctl_dc_wr_en_c3
  input :arbctl_dir_panel_dcd_c3, width: 5
  input :arbctl_dir_panel_icd_c3, width: 5
  input :arbctl_lkup_bank_ena_dcd_c3, width: 4
  input :arbctl_lkup_bank_ena_icd_c3, width: 4
  input :arbctl_inval_mask_dcd_c3, width: 8
  input :arbctl_inval_mask_icd_c3, width: 8
  input :arbctl_wr_dc_dir_entry_c3, width: 5
  input :arbctl_wr_ic_dir_entry_c3, width: 5
  input :lkup_row_addr_dcd_c3, width: 3
  input :lkup_row_addr_icd_c3, width: 3
  input :oneshot_dir_clear_c3
  input :tagdp_lkup_addr11_c4
  input :sehold
  input :rclk
  input :si
  input :se

  wire :dir_error_c7
  wire :dir_panel_dcd_c4, width: 5
  wire :dir_panel_icd_c4, width: 5
  wire :lkup_row_addr_dcd_c4, width: 3
  wire :lkup_row_addr_icd_c4, width: 3
  wire :ff_tagdp_lkup_addr11_c5_en
  wire :ff_tagdp_lkup_addr11_c5_si
  wire :ff_dir_error_c8_si
  wire :ff_wr_par_c4_si
  wire :ff_dir_vld_dcd_c4_l_si
  wire :ff_dc_rd_en_c4_si
  wire :ff_ic_rd_en_c4_si
  wire :ff_dc_wr_en_c4_si
  wire :ff_ic_wr_en_c4_si
  wire :ff_inval_mask_dcd_c4_q, width: 8
  wire :ff_inval_mask_dcd_c4_si, width: 8
  wire :ff_inval_mask_icd_c4_q, width: 8
  wire :ff_inval_mask_icd_c4_si, width: 8
  wire :ff_dir_panel_dcd_c4_din, width: 4
  wire :ff_dir_panel_dcd_c4_q, width: 4
  wire :ff_dir_panel_dcd_c4_si, width: 4
  wire :ff_dir_panel_icd_c4_din, width: 4
  wire :ff_dir_panel_icd_c4_q, width: 4
  wire :ff_dir_panel_icd_c4_si, width: 4
  wire :ff_lkup_row_addr_dcd_c4_q, width: 3
  wire :ff_lkup_row_addr_dcd_c4_si, width: 3
  wire :ff_lkup_bank_ena_dcd_c4_q, width: 4
  wire :ff_lkup_bank_ena_dcd_c4_si, width: 4
  wire :ff_lkup_row_addr_icd_c4_q, width: 3
  wire :ff_lkup_row_addr_icd_c4_si, width: 3
  wire :ff_lkup_bank_ena_icd_c4_q, width: 4
  wire :ff_lkup_bank_ena_icd_c4_si, width: 4
  wire :ff_wr_dc_dir_entry_c4_din, width: 6
  wire :ff_wr_dc_dir_entry_c4_q, width: 6
  wire :ff_wr_dc_dir_entry_c4_si, width: 6
  wire :ff_wr_ic_dir_entry_c4_din, width: 6
  wire :ff_wr_ic_dir_entry_c4_q, width: 6
  wire :ff_wr_ic_dir_entry_c4_si, width: 6
  wire :ff_ic_dir_clear_c4_si
  wire :ff_dc_dir_clear_c4_si
  wire :dc_rdwr_panel_dec_c4_0_0
  wire :dc_rdwr_panel_dec_c4_1_1
  wire :dc_rdwr_panel_dec_c4_2_2
  wire :dc_rdwr_panel_dec_c4_3_3
  wire :dc_rdwr_row_en_c4_0_0
  wire :dc_rdwr_row_en_c4_1_1
  wire :dc_rdwr_row_en_c4_2_2
  wire :dc_rdwr_row_en_c4_3_3
  wire :ic_rdwr_panel_dec_c4_0_0
  wire :ic_rdwr_panel_dec_c4_1_1
  wire :ic_rdwr_panel_dec_c4_2_2
  wire :ic_rdwr_panel_dec_c4_3_3
  wire :ic_rdwr_row_en_c4_0_0
  wire :ic_rdwr_row_en_c4_1_1
  wire :ic_rdwr_row_en_c4_2_2
  wire :ic_rdwr_row_en_c4_3_3
  wire :dc_lkup_panel_dec_c4_0_0
  wire :dc_lkup_panel_dec_c4_1_1
  wire :dc_lkup_panel_dec_c4_2_2
  wire :dc_lkup_panel_dec_c4_3_3
  wire :ic_lkup_panel_dec_c4_0_0
  wire :ic_lkup_panel_dec_c4_1_1
  wire :ic_lkup_panel_dec_c4_2_2
  wire :ic_lkup_panel_dec_c4_3_3
  wire :dir_panel_dcd_c4_1_0, width: 2
  wire :dir_panel_dcd_c4_4_3, width: 2
  wire :dir_panel_icd_c4_1_0, width: 2
  wire :dir_panel_icd_c4_4_3, width: 2

  instance :ff_tagdp_lkup_addr11_c5, DffeS113, SIZE: 1
  port :tagdp_lkup_addr11_c4 => [:ff_tagdp_lkup_addr11_c5, :din]
  port :ff_tagdp_lkup_addr11_c5_en => [:ff_tagdp_lkup_addr11_c5, :en]
  port :rclk => [:ff_tagdp_lkup_addr11_c5, :clk]
  port [:ff_tagdp_lkup_addr11_c5, :q] => :tagdp_lkup_addr11_c5
  port :se => [:ff_tagdp_lkup_addr11_c5, :se]
  port :ff_tagdp_lkup_addr11_c5_si => [:ff_tagdp_lkup_addr11_c5, :si]

  instance :ff_dir_error_c8, DffS0, SIZE: 1
  port :dir_error_c7 => [:ff_dir_error_c8, :din]
  port :rclk => [:ff_dir_error_c8, :clk]
  port [:ff_dir_error_c8, :q] => :dir_error_c8
  port :se => [:ff_dir_error_c8, :se]
  port :ff_dir_error_c8_si => [:ff_dir_error_c8, :si]

  instance :ff_wr_par_c4, DffS0, SIZE: 1
  port :arbdp_dir_wr_par_c3 => [:ff_wr_par_c4, :din]
  port :rclk => [:ff_wr_par_c4, :clk]
  port [:ff_wr_par_c4, :q] => :dirrep_dir_wr_par_c4
  port :se => [:ff_wr_par_c4, :se]
  port :ff_wr_par_c4_si => [:ff_wr_par_c4, :si]

  instance :ff_dir_vld_dcd_c4_l, DffS0, SIZE: 1
  port :arbctl_dir_vld_c3_l => [:ff_dir_vld_dcd_c4_l, :din]
  port :rclk => [:ff_dir_vld_dcd_c4_l, :clk]
  port [:ff_dir_vld_dcd_c4_l, :q] => :dir_vld_c4_l
  port :se => [:ff_dir_vld_dcd_c4_l, :se]
  port :ff_dir_vld_dcd_c4_l_si => [:ff_dir_vld_dcd_c4_l, :si]

  instance :ff_dc_rd_en_c4, DffS0, SIZE: 1
  port :arbctl_dc_rd_en_c3 => [:ff_dc_rd_en_c4, :din]
  port :rclk => [:ff_dc_rd_en_c4, :clk]
  port [:ff_dc_rd_en_c4, :q] => :dc_rd_en_c4
  port :se => [:ff_dc_rd_en_c4, :se]
  port :ff_dc_rd_en_c4_si => [:ff_dc_rd_en_c4, :si]

  instance :ff_ic_rd_en_c4, DffS0, SIZE: 1
  port :arbctl_ic_rd_en_c3 => [:ff_ic_rd_en_c4, :din]
  port :rclk => [:ff_ic_rd_en_c4, :clk]
  port [:ff_ic_rd_en_c4, :q] => :ic_rd_en_c4
  port :se => [:ff_ic_rd_en_c4, :se]
  port :ff_ic_rd_en_c4_si => [:ff_ic_rd_en_c4, :si]

  instance :ff_dc_wr_en_c4, DffS0, SIZE: 1
  port :arbctl_dc_wr_en_c3 => [:ff_dc_wr_en_c4, :din]
  port :rclk => [:ff_dc_wr_en_c4, :clk]
  port [:ff_dc_wr_en_c4, :q] => :dc_wr_en_c4
  port :se => [:ff_dc_wr_en_c4, :se]
  port :ff_dc_wr_en_c4_si => [:ff_dc_wr_en_c4, :si]

  instance :ff_ic_wr_en_c4, DffS0, SIZE: 1
  port :arbctl_ic_wr_en_c3 => [:ff_ic_wr_en_c4, :din]
  port :rclk => [:ff_ic_wr_en_c4, :clk]
  port [:ff_ic_wr_en_c4, :q] => :ic_wr_en_c4
  port :se => [:ff_ic_wr_en_c4, :se]
  port :ff_ic_wr_en_c4_si => [:ff_ic_wr_en_c4, :si]

  instance :ff_inval_mask_dcd_c4, DffS99, SIZE: 8
  port :arbctl_inval_mask_dcd_c3 => [:ff_inval_mask_dcd_c4, :din]
  port :rclk => [:ff_inval_mask_dcd_c4, :clk]
  port [:ff_inval_mask_dcd_c4, :q] => :ff_inval_mask_dcd_c4_q
  port :se => [:ff_inval_mask_dcd_c4, :se]
  port :ff_inval_mask_dcd_c4_si => [:ff_inval_mask_dcd_c4, :si]

  instance :ff_inval_mask_icd_c4, DffS99, SIZE: 8
  port :arbctl_inval_mask_icd_c3 => [:ff_inval_mask_icd_c4, :din]
  port :rclk => [:ff_inval_mask_icd_c4, :clk]
  port [:ff_inval_mask_icd_c4, :q] => :ff_inval_mask_icd_c4_q
  port :se => [:ff_inval_mask_icd_c4, :se]
  port :ff_inval_mask_icd_c4_si => [:ff_inval_mask_icd_c4, :si]

  instance :ff_dir_panel_dcd_c4, DffS73, SIZE: 4
  port :ff_dir_panel_dcd_c4_din => [:ff_dir_panel_dcd_c4, :din]
  port :rclk => [:ff_dir_panel_dcd_c4, :clk]
  port [:ff_dir_panel_dcd_c4, :q] => :ff_dir_panel_dcd_c4_q
  port :se => [:ff_dir_panel_dcd_c4, :se]
  port :ff_dir_panel_dcd_c4_si => [:ff_dir_panel_dcd_c4, :si]

  instance :ff_dir_panel_icd_c4, DffS73, SIZE: 4
  port :ff_dir_panel_icd_c4_din => [:ff_dir_panel_icd_c4, :din]
  port :rclk => [:ff_dir_panel_icd_c4, :clk]
  port [:ff_dir_panel_icd_c4, :q] => :ff_dir_panel_icd_c4_q
  port :se => [:ff_dir_panel_icd_c4, :se]
  port :ff_dir_panel_icd_c4_si => [:ff_dir_panel_icd_c4, :si]

  instance :ff_lkup_row_addr_dcd_c4, DffS67, SIZE: 3
  port :lkup_row_addr_dcd_c3 => [:ff_lkup_row_addr_dcd_c4, :din]
  port :rclk => [:ff_lkup_row_addr_dcd_c4, :clk]
  port [:ff_lkup_row_addr_dcd_c4, :q] => :ff_lkup_row_addr_dcd_c4_q
  port :se => [:ff_lkup_row_addr_dcd_c4, :se]
  port :ff_lkup_row_addr_dcd_c4_si => [:ff_lkup_row_addr_dcd_c4, :si]

  instance :ff_lkup_bank_ena_dcd_c4, DffS73, SIZE: 4
  port :arbctl_lkup_bank_ena_dcd_c3 => [:ff_lkup_bank_ena_dcd_c4, :din]
  port :rclk => [:ff_lkup_bank_ena_dcd_c4, :clk]
  port [:ff_lkup_bank_ena_dcd_c4, :q] => :ff_lkup_bank_ena_dcd_c4_q
  port :se => [:ff_lkup_bank_ena_dcd_c4, :se]
  port :ff_lkup_bank_ena_dcd_c4_si => [:ff_lkup_bank_ena_dcd_c4, :si]

  instance :ff_lkup_row_addr_icd_c4, DffS67, SIZE: 3
  port :lkup_row_addr_icd_c3 => [:ff_lkup_row_addr_icd_c4, :din]
  port :rclk => [:ff_lkup_row_addr_icd_c4, :clk]
  port [:ff_lkup_row_addr_icd_c4, :q] => :ff_lkup_row_addr_icd_c4_q
  port :se => [:ff_lkup_row_addr_icd_c4, :se]
  port :ff_lkup_row_addr_icd_c4_si => [:ff_lkup_row_addr_icd_c4, :si]

  instance :ff_lkup_bank_ena_icd_c4, DffS73, SIZE: 4
  port :arbctl_lkup_bank_ena_icd_c3 => [:ff_lkup_bank_ena_icd_c4, :din]
  port :rclk => [:ff_lkup_bank_ena_icd_c4, :clk]
  port [:ff_lkup_bank_ena_icd_c4, :q] => :ff_lkup_bank_ena_icd_c4_q
  port :se => [:ff_lkup_bank_ena_icd_c4, :se]
  port :ff_lkup_bank_ena_icd_c4_si => [:ff_lkup_bank_ena_icd_c4, :si]

  instance :ff_wr_dc_dir_entry_c4, DffS98, SIZE: 6
  port :ff_wr_dc_dir_entry_c4_din => [:ff_wr_dc_dir_entry_c4, :din]
  port :rclk => [:ff_wr_dc_dir_entry_c4, :clk]
  port [:ff_wr_dc_dir_entry_c4, :q] => :ff_wr_dc_dir_entry_c4_q
  port :se => [:ff_wr_dc_dir_entry_c4, :se]
  port :ff_wr_dc_dir_entry_c4_si => [:ff_wr_dc_dir_entry_c4, :si]

  instance :ff_wr_ic_dir_entry_c4, DffS98, SIZE: 6
  port :ff_wr_ic_dir_entry_c4_din => [:ff_wr_ic_dir_entry_c4, :din]
  port :rclk => [:ff_wr_ic_dir_entry_c4, :clk]
  port [:ff_wr_ic_dir_entry_c4, :q] => :ff_wr_ic_dir_entry_c4_q
  port :se => [:ff_wr_ic_dir_entry_c4, :se]
  port :ff_wr_ic_dir_entry_c4_si => [:ff_wr_ic_dir_entry_c4, :si]

  instance :ff_ic_dir_clear_c4, DffS0, SIZE: 1
  port :oneshot_dir_clear_c3 => [:ff_ic_dir_clear_c4, :din]
  port :rclk => [:ff_ic_dir_clear_c4, :clk]
  port [:ff_ic_dir_clear_c4, :q] => :ic_dir_clear_c4
  port :se => [:ff_ic_dir_clear_c4, :se]
  port :ff_ic_dir_clear_c4_si => [:ff_ic_dir_clear_c4, :si]

  instance :ff_dc_dir_clear_c4, DffS0, SIZE: 1
  port :oneshot_dir_clear_c3 => [:ff_dc_dir_clear_c4, :din]
  port :rclk => [:ff_dc_dir_clear_c4, :clk]
  port [:ff_dc_dir_clear_c4, :q] => :dc_dir_clear_c4
  port :se => [:ff_dc_dir_clear_c4, :se]
  port :ff_dc_dir_clear_c4_si => [:ff_dc_dir_clear_c4, :si]

  behavior do
    dir_error_c7 <= (reduce_or(ic_parity_out) | reduce_or(dc_parity_out))
    lkup_addr8_c4 <= lkup_row_addr_icd_c4[0]
    ff_tagdp_lkup_addr11_c5_en <= (~sehold)
    ff_tagdp_lkup_addr11_c5_si <= lit(0, width: 1)
    ff_dir_error_c8_si <= lit(0, width: 1)
    ff_wr_par_c4_si <= lit(0, width: 1)
    ff_dir_vld_dcd_c4_l_si <= lit(0, width: 1)
    ff_dc_rd_en_c4_si <= lit(0, width: 1)
    ff_ic_rd_en_c4_si <= lit(0, width: 1)
    ff_dc_wr_en_c4_si <= lit(0, width: 1)
    ff_ic_wr_en_c4_si <= lit(0, width: 1)
    inval_mask_dcd_c4 <= ff_inval_mask_dcd_c4_q
    ff_inval_mask_dcd_c4_si <= lit(0, width: 8)
    inval_mask_icd_c4 <= ff_inval_mask_icd_c4_q
    ff_inval_mask_icd_c4_si <= lit(0, width: 8)
    ff_dir_panel_dcd_c4_din <= cat(arbctl_dir_panel_dcd_c3[4..3], arbctl_dir_panel_dcd_c3[1..0])
    ff_dir_panel_dcd_c4_si <= lit(0, width: 4)
    ff_dir_panel_icd_c4_din <= cat(arbctl_dir_panel_icd_c3[4..3], arbctl_dir_panel_icd_c3[1..0])
    ff_dir_panel_icd_c4_si <= lit(0, width: 4)
    lkup_row_addr_dcd_c4 <= ff_lkup_row_addr_dcd_c4_q
    ff_lkup_row_addr_dcd_c4_si <= lit(0, width: 3)
    dc_lkup_row_dec_c4 <= ff_lkup_bank_ena_dcd_c4_q
    ff_lkup_bank_ena_dcd_c4_si <= lit(0, width: 4)
    lkup_row_addr_icd_c4 <= ff_lkup_row_addr_icd_c4_q
    ff_lkup_row_addr_icd_c4_si <= lit(0, width: 3)
    ic_lkup_row_dec_c4 <= ff_lkup_bank_ena_icd_c4_q
    ff_lkup_bank_ena_icd_c4_si <= lit(0, width: 4)
    ff_wr_dc_dir_entry_c4_din <= cat(arbctl_wr_dc_dir_entry_c3, arbctl_dir_panel_dcd_c3[2])
    wr_dc_dir_entry_c4 <= ff_wr_dc_dir_entry_c4_q
    ff_wr_dc_dir_entry_c4_si <= lit(0, width: 6)
    ff_wr_ic_dir_entry_c4_din <= cat(arbctl_wr_ic_dir_entry_c3, arbctl_dir_panel_icd_c3[2])
    wr_ic_dir_entry_c4 <= ff_wr_ic_dir_entry_c4_q
    ff_wr_ic_dir_entry_c4_si <= lit(0, width: 6)
    ff_ic_dir_clear_c4_si <= lit(0, width: 1)
    ff_dc_dir_clear_c4_si <= lit(0, width: 1)
    dc_rdwr_panel_dec_c4_0_0 <= ((~ff_dir_panel_dcd_c4_q[3]) & (~ff_dir_panel_dcd_c4_q[2]))
    dc_rdwr_panel_dec_c4_1_1 <= ((~ff_dir_panel_dcd_c4_q[3]) & ff_dir_panel_dcd_c4_q[2])
    dc_rdwr_panel_dec_c4_2_2 <= (ff_dir_panel_dcd_c4_q[3] & (~ff_dir_panel_dcd_c4_q[2]))
    dc_rdwr_panel_dec_c4_3_3 <= (ff_dir_panel_dcd_c4_q[3] & ff_dir_panel_dcd_c4_q[2])
    dc_rdwr_panel_dec_c4 <= cat(
      dc_rdwr_panel_dec_c4_3_3, dc_rdwr_panel_dec_c4_2_2, dc_rdwr_panel_dec_c4_1_1,
      dc_rdwr_panel_dec_c4_0_0
    )
    dc_rdwr_row_en_c4_0_0 <= (dir_panel_dcd_c4_1_0 == lit(0, width: 2))
    dc_rdwr_row_en_c4_1_1 <= (dir_panel_dcd_c4_1_0 == lit(1, width: 2))
    dc_rdwr_row_en_c4_2_2 <= (dir_panel_dcd_c4_1_0 == lit(2, width: 2))
    dc_rdwr_row_en_c4_3_3 <= (dir_panel_dcd_c4_1_0 == lit(3, width: 2))
    dc_rdwr_row_en_c4 <= cat(dc_rdwr_row_en_c4_3_3, dc_rdwr_row_en_c4_2_2, dc_rdwr_row_en_c4_1_1, dc_rdwr_row_en_c4_0_0)
    ic_rdwr_panel_dec_c4_0_0 <= (dir_panel_icd_c4_4_3 == lit(0, width: 2))
    ic_rdwr_panel_dec_c4_1_1 <= (dir_panel_icd_c4_4_3 == lit(1, width: 2))
    ic_rdwr_panel_dec_c4_2_2 <= (dir_panel_icd_c4_4_3 == lit(2, width: 2))
    ic_rdwr_panel_dec_c4_3_3 <= (dir_panel_icd_c4_4_3 == lit(3, width: 2))
    ic_rdwr_panel_dec_c4 <= cat(
      ic_rdwr_panel_dec_c4_3_3, ic_rdwr_panel_dec_c4_2_2, ic_rdwr_panel_dec_c4_1_1,
      ic_rdwr_panel_dec_c4_0_0
    )
    ic_rdwr_row_en_c4_0_0 <= (dir_panel_icd_c4_1_0 == lit(0, width: 2))
    ic_rdwr_row_en_c4_1_1 <= (dir_panel_icd_c4_1_0 == lit(1, width: 2))
    ic_rdwr_row_en_c4_2_2 <= (dir_panel_icd_c4_1_0 == lit(2, width: 2))
    ic_rdwr_row_en_c4_3_3 <= (dir_panel_icd_c4_1_0 == lit(3, width: 2))
    ic_rdwr_row_en_c4 <= cat(ic_rdwr_row_en_c4_3_3, ic_rdwr_row_en_c4_2_2, ic_rdwr_row_en_c4_1_1, ic_rdwr_row_en_c4_0_0)
    dc_lkup_panel_dec_c4_0_0 <= (lkup_row_addr_dcd_c4[2..1] == lit(0, width: 2))
    dc_lkup_panel_dec_c4_1_1 <= (lkup_row_addr_dcd_c4[2..1] == lit(1, width: 2))
    dc_lkup_panel_dec_c4_2_2 <= (lkup_row_addr_dcd_c4[2..1] == lit(2, width: 2))
    dc_lkup_panel_dec_c4_3_3 <= (lkup_row_addr_dcd_c4[2..1] == lit(3, width: 2))
    dc_lkup_panel_dec_c4 <= cat(
      dc_lkup_panel_dec_c4_3_3, dc_lkup_panel_dec_c4_2_2, dc_lkup_panel_dec_c4_1_1,
      dc_lkup_panel_dec_c4_0_0
    )
    ic_lkup_panel_dec_c4_0_0 <= (lkup_row_addr_icd_c4[2..1] == lit(0, width: 2))
    ic_lkup_panel_dec_c4_1_1 <= (lkup_row_addr_icd_c4[2..1] == lit(1, width: 2))
    ic_lkup_panel_dec_c4_2_2 <= (lkup_row_addr_icd_c4[2..1] == lit(2, width: 2))
    ic_lkup_panel_dec_c4_3_3 <= (lkup_row_addr_icd_c4[2..1] == lit(3, width: 2))
    ic_lkup_panel_dec_c4 <= cat(
      ic_lkup_panel_dec_c4_3_3, ic_lkup_panel_dec_c4_2_2, ic_lkup_panel_dec_c4_1_1,
      ic_lkup_panel_dec_c4_0_0
    )
    dir_panel_dcd_c4_1_0 <= ff_dir_panel_dcd_c4_q[1..0]
    dir_panel_dcd_c4_4_3 <= ff_dir_panel_dcd_c4_q[3..2]
    dir_panel_dcd_c4 <= cat(dir_panel_dcd_c4_4_3, lit(0, width: 1), dir_panel_dcd_c4_1_0)
    dir_panel_icd_c4_1_0 <= ff_dir_panel_icd_c4_q[1..0]
    dir_panel_icd_c4_4_3 <= ff_dir_panel_icd_c4_q[3..2]
    dir_panel_icd_c4 <= cat(dir_panel_icd_c4_4_3, lit(0, width: 1), dir_panel_icd_c4_1_0)
    so <= lit(0, width: 1)
  end
end
