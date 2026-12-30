# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_dcm.v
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

# design/sys/iop/srams/rtl/bw_r_dcm.v:299 (fixed configuration)
class DcmPanel < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "dcm_panel"
  end

  output :lkup_hit, width: 32
  output :rd_data, width: 32
  output :so
  input :rd_en
  input :wr_en
  input :cam_en
  input :wr_data, width: 33
  input :rw_addr, width: 6
  input :inv_mask, width: 8
  input :rst_l
  input :rclk
  input :rst_warm
  input :si
  input :se
  input :rst_tri_en
  input :sehold

  wire :valid, width: 64
  wire :parity, width: 64
  wire :temp_addr0, width: 30
  wire :temp_addr1, width: 30
  wire :cam_hit, width: 64
  wire :reset_valid, width: 64
  wire :valid_bit, width: 64
  wire :rd_en_d
  wire :wr_en_d
  wire :cam_en_d
  wire :inval_mask_d, width: 8
  wire :rw_addr_d, width: 6
  wire :rst_tri_en_d1
  wire :inval_mask, width: 8
  wire :i, width: 32
  wire :j, width: 32
  wire :cam_out
  wire :clear_valid
  wire :rclk_n
  wire :addr_array_write_en
  wire :addr_array_write_data, width: 30

  memory :addr_array, depth: 64, width: 30
  sync_write :addr_array, clock: :rclk_n, enable: :addr_array_write_en,
             addr: :rw_addr_d, data: :addr_array_write_data

  sequential clock: :rclk do
    rd_en_d <= mux(sehold, rd_en_d, rd_en)
    wr_en_d <= mux(sehold, wr_en_d, wr_en)
    rw_addr_d <= mux(sehold, rw_addr_d, rw_addr)
    cam_en_d <= mux(sehold, cam_en_d, cam_en)
    inval_mask_d <= mux(sehold, inval_mask_d, inv_mask)
    rst_tri_en_d1 <= rst_tri_en
  end

  sequential clock: :rclk do
    valid_bit <= mux(clear_valid, lit(0, width: 64), mux(cam_out, (valid_bit & (~reset_valid)), valid))
  end

  sequential clock: :rclk_n, reset: :clear_valid, reset_active_low: false,
             reset_values: { valid: 0 } do
    valid <= mux((wr_en_d & (~rst_tri_en)), ((valid & (~(lit(1, width: 64) << rw_addr_d))) | (wr_data[0].resize(64) << rw_addr_d)), mux(cam_out, (valid_bit & (~reset_valid)), valid))
  end

  sequential clock: :rclk_n do
    _rd_data_1 = cat(
      mem_read_expr(:addr_array, rw_addr_d, width: 30), (parity >> rw_addr_d)[0],
      (valid_bit >> rw_addr_d)[0]
    )
    rd_data <= mux((wr_en_d & (~rst_tri_en)), cat(wr_data[32..3], wr_data[1..0]), mux((rd_en_d & (~rst_tri_en)), _rd_data_1, rd_data))
    parity <= mux((wr_en_d & (~rst_tri_en)), ((parity & (~(lit(1, width: 64) << rw_addr_d))) | (wr_data[1].resize(64) << rw_addr_d)), parity)
  end

  behavior do
    clear_valid <= ((~rst_l) | (rst_warm & (~(rst_tri_en | rst_tri_en_d1))))
    cam_out <= (cam_en_d & (~(rst_tri_en | rst_tri_en_d1)))
    _cam_hit_2 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(63, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_3 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(0, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_4 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(1, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_5 = cat(
      cat(lit(0, width: 63), ((_cam_hit_3 & (~wr_data[2])) & valid_bit[0]))[63..2],
      ((_cam_hit_4 & wr_data[2]) & valid_bit[1]),
      cat(lit(0, width: 63), ((_cam_hit_3 & (~wr_data[2])) & valid_bit[0]))[0]
    )
    _cam_hit_6 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(2, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_7 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(3, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_8 = cat(
      cat(_cam_hit_5[63..3], ((_cam_hit_6 & (~wr_data[2])) & valid_bit[2]), _cam_hit_5[1..0])[63..4],
      ((_cam_hit_7 & wr_data[2]) & valid_bit[3]),
      cat(_cam_hit_5[63..3], ((_cam_hit_6 & (~wr_data[2])) & valid_bit[2]), _cam_hit_5[1..0])[2..0]
    )
    _cam_hit_9 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(4, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_10 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(5, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_11 = cat(
      cat(_cam_hit_8[63..5], ((_cam_hit_9 & (~wr_data[2])) & valid_bit[4]), _cam_hit_8[3..0])[63..6],
      ((_cam_hit_10 & wr_data[2]) & valid_bit[5]),
      cat(_cam_hit_8[63..5], ((_cam_hit_9 & (~wr_data[2])) & valid_bit[4]), _cam_hit_8[3..0])[4..0]
    )
    _cam_hit_12 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(6, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_13 = cat(_cam_hit_11[63..7], ((_cam_hit_12 & (~wr_data[2])) & valid_bit[6]), _cam_hit_11[5..0])[63..8]
    _cam_hit_14 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(7, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_15 = cat(_cam_hit_11[63..7], ((_cam_hit_12 & (~wr_data[2])) & valid_bit[6]), _cam_hit_11[5..0])[6..0]
    _cam_hit_16 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(8, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_17 = cat(
      cat(_cam_hit_13, ((_cam_hit_14 & wr_data[2]) & valid_bit[7]), _cam_hit_15)[63..9],
      ((_cam_hit_16 & (~wr_data[2])) & valid_bit[8]),
      cat(_cam_hit_13, ((_cam_hit_14 & wr_data[2]) & valid_bit[7]), _cam_hit_15)[7..0]
    )
    _cam_hit_18 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(9, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_19 = cat(_cam_hit_17[63..10], ((_cam_hit_18 & wr_data[2]) & valid_bit[9]), _cam_hit_17[8..0])[63..11]
    _cam_hit_20 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(10, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_21 = cat(
      _cam_hit_19, ((_cam_hit_20 & (~wr_data[2])) & valid_bit[10]),
      cat(_cam_hit_17[63..10], ((_cam_hit_18 & wr_data[2]) & valid_bit[9]), _cam_hit_17[8..0])[9..0]
    )
    _cam_hit_22 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(11, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_23 = cat(_cam_hit_21[63..12], ((_cam_hit_22 & wr_data[2]) & valid_bit[11]), _cam_hit_21[10..0])[63..13]
    _cam_hit_24 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(12, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_25 = cat(_cam_hit_21[63..12], ((_cam_hit_22 & wr_data[2]) & valid_bit[11]), _cam_hit_21[10..0])[11..0]
    _cam_hit_26 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(13, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_27 = cat(
      cat(_cam_hit_23, ((_cam_hit_24 & (~wr_data[2])) & valid_bit[12]), _cam_hit_25)[63..14],
      ((_cam_hit_26 & wr_data[2]) & valid_bit[13]),
      cat(_cam_hit_23, ((_cam_hit_24 & (~wr_data[2])) & valid_bit[12]), _cam_hit_25)[12..0]
    )
    _cam_hit_28 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(14, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_29 = cat(_cam_hit_27[63..15], ((_cam_hit_28 & (~wr_data[2])) & valid_bit[14]), _cam_hit_27[13..0])[63..16]
    _cam_hit_30 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(15, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_31 = cat(_cam_hit_27[63..15], ((_cam_hit_28 & (~wr_data[2])) & valid_bit[14]), _cam_hit_27[13..0])[14..0]
    _cam_hit_32 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(16, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_33 = cat(
      cat(_cam_hit_29, ((_cam_hit_30 & wr_data[2]) & valid_bit[15]), _cam_hit_31)[63..17],
      ((_cam_hit_32 & (~wr_data[2])) & valid_bit[16]),
      cat(_cam_hit_29, ((_cam_hit_30 & wr_data[2]) & valid_bit[15]), _cam_hit_31)[15..0]
    )
    _cam_hit_34 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(17, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_35 = cat(_cam_hit_33[63..18], ((_cam_hit_34 & wr_data[2]) & valid_bit[17]), _cam_hit_33[16..0])[63..19]
    _cam_hit_36 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(18, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_37 = cat(_cam_hit_33[63..18], ((_cam_hit_34 & wr_data[2]) & valid_bit[17]), _cam_hit_33[16..0])[17..0]
    _cam_hit_38 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(19, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_39 = cat(
      cat(_cam_hit_35, ((_cam_hit_36 & (~wr_data[2])) & valid_bit[18]), _cam_hit_37)[63..20],
      ((_cam_hit_38 & wr_data[2]) & valid_bit[19]),
      cat(_cam_hit_35, ((_cam_hit_36 & (~wr_data[2])) & valid_bit[18]), _cam_hit_37)[18..0]
    )
    _cam_hit_40 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(20, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_41 = cat(_cam_hit_39[63..21], ((_cam_hit_40 & (~wr_data[2])) & valid_bit[20]), _cam_hit_39[19..0])[63..22]
    _cam_hit_42 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(21, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_43 = cat(_cam_hit_39[63..21], ((_cam_hit_40 & (~wr_data[2])) & valid_bit[20]), _cam_hit_39[19..0])[20..0]
    _cam_hit_44 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(22, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_45 = cat(
      cat(_cam_hit_41, ((_cam_hit_42 & wr_data[2]) & valid_bit[21]), _cam_hit_43)[63..23],
      ((_cam_hit_44 & (~wr_data[2])) & valid_bit[22]),
      cat(_cam_hit_41, ((_cam_hit_42 & wr_data[2]) & valid_bit[21]), _cam_hit_43)[21..0]
    )
    _cam_hit_46 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(23, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_47 = cat(_cam_hit_45[63..24], ((_cam_hit_46 & wr_data[2]) & valid_bit[23]), _cam_hit_45[22..0])[63..25]
    _cam_hit_48 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(24, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_49 = cat(_cam_hit_45[63..24], ((_cam_hit_46 & wr_data[2]) & valid_bit[23]), _cam_hit_45[22..0])[23..0]
    _cam_hit_50 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(25, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_51 = cat(
      cat(_cam_hit_47, ((_cam_hit_48 & (~wr_data[2])) & valid_bit[24]), _cam_hit_49)[63..26],
      ((_cam_hit_50 & wr_data[2]) & valid_bit[25]),
      cat(_cam_hit_47, ((_cam_hit_48 & (~wr_data[2])) & valid_bit[24]), _cam_hit_49)[24..0]
    )
    _cam_hit_52 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(26, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_53 = cat(_cam_hit_51[63..27], ((_cam_hit_52 & (~wr_data[2])) & valid_bit[26]), _cam_hit_51[25..0])[63..28]
    _cam_hit_54 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(27, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_55 = cat(_cam_hit_51[63..27], ((_cam_hit_52 & (~wr_data[2])) & valid_bit[26]), _cam_hit_51[25..0])[26..0]
    _cam_hit_56 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(28, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_57 = cat(
      cat(_cam_hit_53, ((_cam_hit_54 & wr_data[2]) & valid_bit[27]), _cam_hit_55)[63..29],
      ((_cam_hit_56 & (~wr_data[2])) & valid_bit[28]),
      cat(_cam_hit_53, ((_cam_hit_54 & wr_data[2]) & valid_bit[27]), _cam_hit_55)[27..0]
    )
    _cam_hit_58 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(29, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_59 = cat(_cam_hit_57[63..30], ((_cam_hit_58 & wr_data[2]) & valid_bit[29]), _cam_hit_57[28..0])[63..31]
    _cam_hit_60 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(30, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_61 = cat(_cam_hit_57[63..30], ((_cam_hit_58 & wr_data[2]) & valid_bit[29]), _cam_hit_57[28..0])[29..0]
    _cam_hit_62 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(31, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_63 = cat(
      cat(_cam_hit_59, ((_cam_hit_60 & (~wr_data[2])) & valid_bit[30]), _cam_hit_61)[63..32],
      ((_cam_hit_62 & wr_data[2]) & valid_bit[31]),
      cat(_cam_hit_59, ((_cam_hit_60 & (~wr_data[2])) & valid_bit[30]), _cam_hit_61)[30..0]
    )
    _cam_hit_64 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(32, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_65 = cat(_cam_hit_63[63..33], ((_cam_hit_64 & (~wr_data[2])) & valid_bit[32]), _cam_hit_63[31..0])[63..34]
    _cam_hit_66 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(33, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_67 = cat(_cam_hit_63[63..33], ((_cam_hit_64 & (~wr_data[2])) & valid_bit[32]), _cam_hit_63[31..0])[32..0]
    _cam_hit_68 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(34, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_69 = cat(
      cat(_cam_hit_65, ((_cam_hit_66 & wr_data[2]) & valid_bit[33]), _cam_hit_67)[63..35],
      ((_cam_hit_68 & (~wr_data[2])) & valid_bit[34]),
      cat(_cam_hit_65, ((_cam_hit_66 & wr_data[2]) & valid_bit[33]), _cam_hit_67)[33..0]
    )
    _cam_hit_70 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(35, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_71 = cat(_cam_hit_69[63..36], ((_cam_hit_70 & wr_data[2]) & valid_bit[35]), _cam_hit_69[34..0])[63..37]
    _cam_hit_72 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(36, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_73 = cat(_cam_hit_69[63..36], ((_cam_hit_70 & wr_data[2]) & valid_bit[35]), _cam_hit_69[34..0])[35..0]
    _cam_hit_74 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(37, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_75 = cat(
      cat(_cam_hit_71, ((_cam_hit_72 & (~wr_data[2])) & valid_bit[36]), _cam_hit_73)[63..38],
      ((_cam_hit_74 & wr_data[2]) & valid_bit[37]),
      cat(_cam_hit_71, ((_cam_hit_72 & (~wr_data[2])) & valid_bit[36]), _cam_hit_73)[36..0]
    )
    _cam_hit_76 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(38, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_77 = cat(_cam_hit_75[63..39], ((_cam_hit_76 & (~wr_data[2])) & valid_bit[38]), _cam_hit_75[37..0])[63..40]
    _cam_hit_78 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(39, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_79 = cat(_cam_hit_75[63..39], ((_cam_hit_76 & (~wr_data[2])) & valid_bit[38]), _cam_hit_75[37..0])[38..0]
    _cam_hit_80 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(40, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_81 = cat(
      cat(_cam_hit_77, ((_cam_hit_78 & wr_data[2]) & valid_bit[39]), _cam_hit_79)[63..41],
      ((_cam_hit_80 & (~wr_data[2])) & valid_bit[40]),
      cat(_cam_hit_77, ((_cam_hit_78 & wr_data[2]) & valid_bit[39]), _cam_hit_79)[39..0]
    )
    _cam_hit_82 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(41, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_83 = cat(_cam_hit_81[63..42], ((_cam_hit_82 & wr_data[2]) & valid_bit[41]), _cam_hit_81[40..0])[63..43]
    _cam_hit_84 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(42, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_85 = cat(_cam_hit_81[63..42], ((_cam_hit_82 & wr_data[2]) & valid_bit[41]), _cam_hit_81[40..0])[41..0]
    _cam_hit_86 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(43, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_87 = cat(
      cat(_cam_hit_83, ((_cam_hit_84 & (~wr_data[2])) & valid_bit[42]), _cam_hit_85)[63..44],
      ((_cam_hit_86 & wr_data[2]) & valid_bit[43]),
      cat(_cam_hit_83, ((_cam_hit_84 & (~wr_data[2])) & valid_bit[42]), _cam_hit_85)[42..0]
    )
    _cam_hit_88 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(44, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_89 = cat(_cam_hit_87[63..45], ((_cam_hit_88 & (~wr_data[2])) & valid_bit[44]), _cam_hit_87[43..0])[63..46]
    _cam_hit_90 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(45, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_91 = cat(_cam_hit_87[63..45], ((_cam_hit_88 & (~wr_data[2])) & valid_bit[44]), _cam_hit_87[43..0])[44..0]
    _cam_hit_92 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(46, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_93 = cat(
      cat(_cam_hit_89, ((_cam_hit_90 & wr_data[2]) & valid_bit[45]), _cam_hit_91)[63..47],
      ((_cam_hit_92 & (~wr_data[2])) & valid_bit[46]),
      cat(_cam_hit_89, ((_cam_hit_90 & wr_data[2]) & valid_bit[45]), _cam_hit_91)[45..0]
    )
    _cam_hit_94 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(47, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_95 = cat(_cam_hit_93[63..48], ((_cam_hit_94 & wr_data[2]) & valid_bit[47]), _cam_hit_93[46..0])[63..49]
    _cam_hit_96 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(48, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_97 = cat(_cam_hit_93[63..48], ((_cam_hit_94 & wr_data[2]) & valid_bit[47]), _cam_hit_93[46..0])[47..0]
    _cam_hit_98 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(49, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_99 = cat(
      cat(_cam_hit_95, ((_cam_hit_96 & (~wr_data[2])) & valid_bit[48]), _cam_hit_97)[63..50],
      ((_cam_hit_98 & wr_data[2]) & valid_bit[49]),
      cat(_cam_hit_95, ((_cam_hit_96 & (~wr_data[2])) & valid_bit[48]), _cam_hit_97)[48..0]
    )
    _cam_hit_100 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(50, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_101 = cat(_cam_hit_99[63..51], ((_cam_hit_100 & (~wr_data[2])) & valid_bit[50]), _cam_hit_99[49..0])[63..52]
    _cam_hit_102 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(51, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_103 = cat(_cam_hit_99[63..51], ((_cam_hit_100 & (~wr_data[2])) & valid_bit[50]), _cam_hit_99[49..0])[50..0]
    _cam_hit_104 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(52, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_105 = cat(
      cat(_cam_hit_101, ((_cam_hit_102 & wr_data[2]) & valid_bit[51]), _cam_hit_103)[63..53],
      ((_cam_hit_104 & (~wr_data[2])) & valid_bit[52]),
      cat(_cam_hit_101, ((_cam_hit_102 & wr_data[2]) & valid_bit[51]), _cam_hit_103)[51..0]
    )
    _cam_hit_106 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(53, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_107 = cat(_cam_hit_105[63..54], ((_cam_hit_106 & wr_data[2]) & valid_bit[53]), _cam_hit_105[52..0])[63..55]
    _cam_hit_108 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(54, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_109 = cat(_cam_hit_105[63..54], ((_cam_hit_106 & wr_data[2]) & valid_bit[53]), _cam_hit_105[52..0])[53..0]
    _cam_hit_110 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(55, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_111 = cat(
      cat(_cam_hit_107, ((_cam_hit_108 & (~wr_data[2])) & valid_bit[54]), _cam_hit_109)[63..56],
      ((_cam_hit_110 & wr_data[2]) & valid_bit[55]),
      cat(_cam_hit_107, ((_cam_hit_108 & (~wr_data[2])) & valid_bit[54]), _cam_hit_109)[54..0]
    )
    _cam_hit_112 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(56, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_113 = cat(
      _cam_hit_111[63..57], ((_cam_hit_112 & (~wr_data[2])) & valid_bit[56]), _cam_hit_111[55..0]
    )
    _cam_hit_114 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(57, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_115 = cat(_cam_hit_113[63..58], ((_cam_hit_114 & wr_data[2]) & valid_bit[57]), _cam_hit_113[56..0])[63..59]
    _cam_hit_116 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(58, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_117 = cat(_cam_hit_113[63..58], ((_cam_hit_114 & wr_data[2]) & valid_bit[57]), _cam_hit_113[56..0])[57..0]
    _cam_hit_118 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(59, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_119 = cat(
      cat(_cam_hit_115, ((_cam_hit_116 & (~wr_data[2])) & valid_bit[58]), _cam_hit_117)[63..60],
      ((_cam_hit_118 & wr_data[2]) & valid_bit[59]),
      cat(_cam_hit_115, ((_cam_hit_116 & (~wr_data[2])) & valid_bit[58]), _cam_hit_117)[58..0]
    )
    _cam_hit_120 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(60, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_121 = cat(
      _cam_hit_119[63..61], ((_cam_hit_120 & (~wr_data[2])) & valid_bit[60]), _cam_hit_119[59..0]
    )
    _cam_hit_122 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(61, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_123 = cat(_cam_hit_121[63..62], ((_cam_hit_122 & wr_data[2]) & valid_bit[61]), _cam_hit_121[60..0])[63]
    _cam_hit_124 = ((wr_data[32..3] == mem_read_expr(:addr_array, lit(62, width: 32), width: 30)) & (cam_en_d & (~(rst_tri_en | rst_tri_en_d1))))
    _cam_hit_125 = cat(_cam_hit_121[63..62], ((_cam_hit_122 & wr_data[2]) & valid_bit[61]), _cam_hit_121[60..0])[61..0]
    cam_hit <= cat(
      ((_cam_hit_2 & wr_data[2]) & valid_bit[63]),
      cat(_cam_hit_123, ((_cam_hit_124 & (~wr_data[2])) & valid_bit[62]), _cam_hit_125)[62..0]
    )
    _reset_valid_126 = cat(
      ((_cam_hit_2 & wr_data[2]) & valid_bit[63]),
      cat(_cam_hit_123, ((_cam_hit_124 & (~wr_data[2])) & valid_bit[62]), _cam_hit_125)[62..0]
    )
    _reset_valid_127 = cat(
      lit(0, width: 63),
      (cat(lit(0, width: 63), ((_cam_hit_3 & (~wr_data[2])) & valid_bit[0]))[0] & inval_mask_d[0])
    )
    _reset_valid_128 = (cat(_cam_hit_5[63..3], ((_cam_hit_6 & (~wr_data[2])) & valid_bit[2]), _cam_hit_5[1..0])[2] & inval_mask_d[0])
    _reset_valid_129 = cat(
      cat(_reset_valid_127[63..2], (_cam_hit_5[1] & inval_mask_d[0]), _reset_valid_127[0])[63..3],
      _reset_valid_128,
      cat(_reset_valid_127[63..2], (_cam_hit_5[1] & inval_mask_d[0]), _reset_valid_127[0])[1..0]
    )
    _reset_valid_130 = (cat(_cam_hit_8[63..5], ((_cam_hit_9 & (~wr_data[2])) & valid_bit[4]), _cam_hit_8[3..0])[4] & inval_mask_d[0])
    _reset_valid_131 = cat(
      cat(_reset_valid_129[63..4], (_cam_hit_8[3] & inval_mask_d[0]), _reset_valid_129[2..0])[63..5],
      _reset_valid_130,
      cat(_reset_valid_129[63..4], (_cam_hit_8[3] & inval_mask_d[0]), _reset_valid_129[2..0])[3..0]
    )
    _reset_valid_132 = (cat(_cam_hit_11[63..7], ((_cam_hit_12 & (~wr_data[2])) & valid_bit[6]), _cam_hit_11[5..0])[6] & inval_mask_d[0])
    _reset_valid_133 = cat(
      cat(_reset_valid_131[63..6], (_cam_hit_11[5] & inval_mask_d[0]), _reset_valid_131[4..0])[63..7],
      _reset_valid_132,
      cat(_reset_valid_131[63..6], (_cam_hit_11[5] & inval_mask_d[0]), _reset_valid_131[4..0])[5..0]
    )
    _reset_valid_134 = (cat(_cam_hit_13, ((_cam_hit_14 & wr_data[2]) & valid_bit[7]), _cam_hit_15)[7] & inval_mask_d[0])
    _reset_valid_135 = cat(
      cat(_reset_valid_133[63..8], _reset_valid_134, _reset_valid_133[6..0])[63..9],
      (_cam_hit_17[8] & inval_mask_d[1]),
      cat(_reset_valid_133[63..8], _reset_valid_134, _reset_valid_133[6..0])[7..0]
    )
    _reset_valid_136 = (cat(_cam_hit_17[63..10], ((_cam_hit_18 & wr_data[2]) & valid_bit[9]), _cam_hit_17[8..0])[9] & inval_mask_d[1])
    _reset_valid_137 = cat(
      cat(_reset_valid_135[63..10], _reset_valid_136, _reset_valid_135[8..0])[63..11],
      (_cam_hit_21[10] & inval_mask_d[1]),
      cat(_reset_valid_135[63..10], _reset_valid_136, _reset_valid_135[8..0])[9..0]
    )
    _reset_valid_138 = (cat(_cam_hit_21[63..12], ((_cam_hit_22 & wr_data[2]) & valid_bit[11]), _cam_hit_21[10..0])[11] & inval_mask_d[1])
    _reset_valid_139 = (cat(_cam_hit_23, ((_cam_hit_24 & (~wr_data[2])) & valid_bit[12]), _cam_hit_25)[12] & inval_mask_d[1])
    _reset_valid_140 = cat(
      cat(_reset_valid_137[63..12], _reset_valid_138, _reset_valid_137[10..0])[63..13],
      _reset_valid_139,
      cat(_reset_valid_137[63..12], _reset_valid_138, _reset_valid_137[10..0])[11..0]
    )
    _reset_valid_141 = cat(_reset_valid_140[63..14], (_cam_hit_27[13] & inval_mask_d[1]), _reset_valid_140[12..0])[63..15]
    _reset_valid_142 = cat(_cam_hit_27[63..15], ((_cam_hit_28 & (~wr_data[2])) & valid_bit[14]), _cam_hit_27[13..0])[14]
    _reset_valid_143 = cat(_reset_valid_140[63..14], (_cam_hit_27[13] & inval_mask_d[1]), _reset_valid_140[12..0])[13..0]
    _reset_valid_144 = (cat(_cam_hit_29, ((_cam_hit_30 & wr_data[2]) & valid_bit[15]), _cam_hit_31)[15] & inval_mask_d[1])
    _reset_valid_145 = cat(
      cat(_reset_valid_141, (_reset_valid_142 & inval_mask_d[1]), _reset_valid_143)[63..16],
      _reset_valid_144,
      cat(_reset_valid_141, (_reset_valid_142 & inval_mask_d[1]), _reset_valid_143)[14..0]
    )
    _reset_valid_146 = cat(_reset_valid_145[63..17], (_cam_hit_33[16] & inval_mask_d[2]), _reset_valid_145[15..0])[63..18]
    _reset_valid_147 = (cat(_cam_hit_33[63..18], ((_cam_hit_34 & wr_data[2]) & valid_bit[17]), _cam_hit_33[16..0])[17] & inval_mask_d[2])
    _reset_valid_148 = cat(_reset_valid_145[63..17], (_cam_hit_33[16] & inval_mask_d[2]), _reset_valid_145[15..0])[16..0]
    _reset_valid_149 = (cat(_cam_hit_35, ((_cam_hit_36 & (~wr_data[2])) & valid_bit[18]), _cam_hit_37)[18] & inval_mask_d[2])
    _reset_valid_150 = cat(
      cat(_reset_valid_146, _reset_valid_147, _reset_valid_148)[63..19], _reset_valid_149,
      cat(_reset_valid_146, _reset_valid_147, _reset_valid_148)[17..0]
    )
    _reset_valid_151 = cat(_reset_valid_150[63..20], (_cam_hit_39[19] & inval_mask_d[2]), _reset_valid_150[18..0])[63..21]
    _reset_valid_152 = cat(_cam_hit_39[63..21], ((_cam_hit_40 & (~wr_data[2])) & valid_bit[20]), _cam_hit_39[19..0])[20]
    _reset_valid_153 = cat(_reset_valid_150[63..20], (_cam_hit_39[19] & inval_mask_d[2]), _reset_valid_150[18..0])[19..0]
    _reset_valid_154 = (cat(_cam_hit_41, ((_cam_hit_42 & wr_data[2]) & valid_bit[21]), _cam_hit_43)[21] & inval_mask_d[2])
    _reset_valid_155 = cat(
      cat(_reset_valid_151, (_reset_valid_152 & inval_mask_d[2]), _reset_valid_153)[63..22],
      _reset_valid_154,
      cat(_reset_valid_151, (_reset_valid_152 & inval_mask_d[2]), _reset_valid_153)[20..0]
    )
    _reset_valid_156 = cat(_reset_valid_155[63..23], (_cam_hit_45[22] & inval_mask_d[2]), _reset_valid_155[21..0])[63..24]
    _reset_valid_157 = (cat(_cam_hit_45[63..24], ((_cam_hit_46 & wr_data[2]) & valid_bit[23]), _cam_hit_45[22..0])[23] & inval_mask_d[2])
    _reset_valid_158 = cat(_reset_valid_155[63..23], (_cam_hit_45[22] & inval_mask_d[2]), _reset_valid_155[21..0])[22..0]
    _reset_valid_159 = (cat(_cam_hit_47, ((_cam_hit_48 & (~wr_data[2])) & valid_bit[24]), _cam_hit_49)[24] & inval_mask_d[3])
    _reset_valid_160 = cat(
      cat(_reset_valid_156, _reset_valid_157, _reset_valid_158)[63..25], _reset_valid_159,
      cat(_reset_valid_156, _reset_valid_157, _reset_valid_158)[23..0]
    )
    _reset_valid_161 = cat(_reset_valid_160[63..26], (_cam_hit_51[25] & inval_mask_d[3]), _reset_valid_160[24..0])[63..27]
    _reset_valid_162 = cat(_cam_hit_51[63..27], ((_cam_hit_52 & (~wr_data[2])) & valid_bit[26]), _cam_hit_51[25..0])[26]
    _reset_valid_163 = cat(_reset_valid_160[63..26], (_cam_hit_51[25] & inval_mask_d[3]), _reset_valid_160[24..0])[25..0]
    _reset_valid_164 = (cat(_cam_hit_53, ((_cam_hit_54 & wr_data[2]) & valid_bit[27]), _cam_hit_55)[27] & inval_mask_d[3])
    _reset_valid_165 = cat(
      cat(_reset_valid_161, (_reset_valid_162 & inval_mask_d[3]), _reset_valid_163)[63..28],
      _reset_valid_164,
      cat(_reset_valid_161, (_reset_valid_162 & inval_mask_d[3]), _reset_valid_163)[26..0]
    )
    _reset_valid_166 = cat(_reset_valid_165[63..29], (_cam_hit_57[28] & inval_mask_d[3]), _reset_valid_165[27..0])[63..30]
    _reset_valid_167 = (cat(_cam_hit_57[63..30], ((_cam_hit_58 & wr_data[2]) & valid_bit[29]), _cam_hit_57[28..0])[29] & inval_mask_d[3])
    _reset_valid_168 = cat(_reset_valid_165[63..29], (_cam_hit_57[28] & inval_mask_d[3]), _reset_valid_165[27..0])[28..0]
    _reset_valid_169 = (cat(_cam_hit_59, ((_cam_hit_60 & (~wr_data[2])) & valid_bit[30]), _cam_hit_61)[30] & inval_mask_d[3])
    _reset_valid_170 = cat(
      cat(_reset_valid_166, _reset_valid_167, _reset_valid_168)[63..31], _reset_valid_169,
      cat(_reset_valid_166, _reset_valid_167, _reset_valid_168)[29..0]
    )
    _reset_valid_171 = cat(_reset_valid_170[63..32], (_cam_hit_63[31] & inval_mask_d[3]), _reset_valid_170[30..0])[63..33]
    _reset_valid_172 = cat(_cam_hit_63[63..33], ((_cam_hit_64 & (~wr_data[2])) & valid_bit[32]), _cam_hit_63[31..0])[32]
    _reset_valid_173 = cat(_reset_valid_170[63..32], (_cam_hit_63[31] & inval_mask_d[3]), _reset_valid_170[30..0])[31..0]
    _reset_valid_174 = (cat(_cam_hit_65, ((_cam_hit_66 & wr_data[2]) & valid_bit[33]), _cam_hit_67)[33] & inval_mask_d[4])
    _reset_valid_175 = cat(
      cat(_reset_valid_171, (_reset_valid_172 & inval_mask_d[4]), _reset_valid_173)[63..34],
      _reset_valid_174,
      cat(_reset_valid_171, (_reset_valid_172 & inval_mask_d[4]), _reset_valid_173)[32..0]
    )
    _reset_valid_176 = cat(_reset_valid_175[63..35], (_cam_hit_69[34] & inval_mask_d[4]), _reset_valid_175[33..0])[63..36]
    _reset_valid_177 = (cat(_cam_hit_69[63..36], ((_cam_hit_70 & wr_data[2]) & valid_bit[35]), _cam_hit_69[34..0])[35] & inval_mask_d[4])
    _reset_valid_178 = cat(_reset_valid_175[63..35], (_cam_hit_69[34] & inval_mask_d[4]), _reset_valid_175[33..0])[34..0]
    _reset_valid_179 = (cat(_cam_hit_71, ((_cam_hit_72 & (~wr_data[2])) & valid_bit[36]), _cam_hit_73)[36] & inval_mask_d[4])
    _reset_valid_180 = cat(
      cat(_reset_valid_176, _reset_valid_177, _reset_valid_178)[63..37], _reset_valid_179,
      cat(_reset_valid_176, _reset_valid_177, _reset_valid_178)[35..0]
    )
    _reset_valid_181 = cat(_reset_valid_180[63..38], (_cam_hit_75[37] & inval_mask_d[4]), _reset_valid_180[36..0])[63..39]
    _reset_valid_182 = cat(_cam_hit_75[63..39], ((_cam_hit_76 & (~wr_data[2])) & valid_bit[38]), _cam_hit_75[37..0])[38]
    _reset_valid_183 = cat(_reset_valid_180[63..38], (_cam_hit_75[37] & inval_mask_d[4]), _reset_valid_180[36..0])[37..0]
    _reset_valid_184 = (cat(_cam_hit_77, ((_cam_hit_78 & wr_data[2]) & valid_bit[39]), _cam_hit_79)[39] & inval_mask_d[4])
    _reset_valid_185 = cat(
      cat(_reset_valid_181, (_reset_valid_182 & inval_mask_d[4]), _reset_valid_183)[63..40],
      _reset_valid_184,
      cat(_reset_valid_181, (_reset_valid_182 & inval_mask_d[4]), _reset_valid_183)[38..0]
    )
    _reset_valid_186 = cat(_reset_valid_185[63..41], (_cam_hit_81[40] & inval_mask_d[5]), _reset_valid_185[39..0])[63..42]
    _reset_valid_187 = (cat(_cam_hit_81[63..42], ((_cam_hit_82 & wr_data[2]) & valid_bit[41]), _cam_hit_81[40..0])[41] & inval_mask_d[5])
    _reset_valid_188 = cat(_reset_valid_185[63..41], (_cam_hit_81[40] & inval_mask_d[5]), _reset_valid_185[39..0])[40..0]
    _reset_valid_189 = (cat(_cam_hit_83, ((_cam_hit_84 & (~wr_data[2])) & valid_bit[42]), _cam_hit_85)[42] & inval_mask_d[5])
    _reset_valid_190 = cat(
      cat(_reset_valid_186, _reset_valid_187, _reset_valid_188)[63..43], _reset_valid_189,
      cat(_reset_valid_186, _reset_valid_187, _reset_valid_188)[41..0]
    )
    _reset_valid_191 = cat(_reset_valid_190[63..44], (_cam_hit_87[43] & inval_mask_d[5]), _reset_valid_190[42..0])[63..45]
    _reset_valid_192 = cat(_cam_hit_87[63..45], ((_cam_hit_88 & (~wr_data[2])) & valid_bit[44]), _cam_hit_87[43..0])[44]
    _reset_valid_193 = cat(_reset_valid_190[63..44], (_cam_hit_87[43] & inval_mask_d[5]), _reset_valid_190[42..0])[43..0]
    _reset_valid_194 = (cat(_cam_hit_89, ((_cam_hit_90 & wr_data[2]) & valid_bit[45]), _cam_hit_91)[45] & inval_mask_d[5])
    _reset_valid_195 = cat(
      cat(_reset_valid_191, (_reset_valid_192 & inval_mask_d[5]), _reset_valid_193)[63..46],
      _reset_valid_194,
      cat(_reset_valid_191, (_reset_valid_192 & inval_mask_d[5]), _reset_valid_193)[44..0]
    )
    _reset_valid_196 = cat(_reset_valid_195[63..47], (_cam_hit_93[46] & inval_mask_d[5]), _reset_valid_195[45..0])[63..48]
    _reset_valid_197 = (cat(_cam_hit_93[63..48], ((_cam_hit_94 & wr_data[2]) & valid_bit[47]), _cam_hit_93[46..0])[47] & inval_mask_d[5])
    _reset_valid_198 = cat(_reset_valid_195[63..47], (_cam_hit_93[46] & inval_mask_d[5]), _reset_valid_195[45..0])[46..0]
    _reset_valid_199 = (cat(_cam_hit_95, ((_cam_hit_96 & (~wr_data[2])) & valid_bit[48]), _cam_hit_97)[48] & inval_mask_d[6])
    _reset_valid_200 = cat(
      cat(_reset_valid_196, _reset_valid_197, _reset_valid_198)[63..49], _reset_valid_199,
      cat(_reset_valid_196, _reset_valid_197, _reset_valid_198)[47..0]
    )
    _reset_valid_201 = cat(_reset_valid_200[63..50], (_cam_hit_99[49] & inval_mask_d[6]), _reset_valid_200[48..0])[63..51]
    _reset_valid_202 = cat(_cam_hit_99[63..51], ((_cam_hit_100 & (~wr_data[2])) & valid_bit[50]), _cam_hit_99[49..0])[50]
    _reset_valid_203 = cat(_reset_valid_200[63..50], (_cam_hit_99[49] & inval_mask_d[6]), _reset_valid_200[48..0])[49..0]
    _reset_valid_204 = (cat(_cam_hit_101, ((_cam_hit_102 & wr_data[2]) & valid_bit[51]), _cam_hit_103)[51] & inval_mask_d[6])
    _reset_valid_205 = cat(
      cat(_reset_valid_201, (_reset_valid_202 & inval_mask_d[6]), _reset_valid_203)[63..52],
      _reset_valid_204,
      cat(_reset_valid_201, (_reset_valid_202 & inval_mask_d[6]), _reset_valid_203)[50..0]
    )
    _reset_valid_206 = cat(_reset_valid_205[63..53], (_cam_hit_105[52] & inval_mask_d[6]), _reset_valid_205[51..0])[63..54]
    _reset_valid_207 = cat(_cam_hit_105[63..54], ((_cam_hit_106 & wr_data[2]) & valid_bit[53]), _cam_hit_105[52..0])[53]
    _reset_valid_208 = cat(_reset_valid_205[63..53], (_cam_hit_105[52] & inval_mask_d[6]), _reset_valid_205[51..0])[52..0]
    _reset_valid_209 = (cat(_cam_hit_107, ((_cam_hit_108 & (~wr_data[2])) & valid_bit[54]), _cam_hit_109)[54] & inval_mask_d[6])
    _reset_valid_210 = cat(
      cat(_reset_valid_206, (_reset_valid_207 & inval_mask_d[6]), _reset_valid_208)[63..55],
      _reset_valid_209,
      cat(_reset_valid_206, (_reset_valid_207 & inval_mask_d[6]), _reset_valid_208)[53..0]
    )
    _reset_valid_211 = cat(_reset_valid_210[63..56], (_cam_hit_111[55] & inval_mask_d[6]), _reset_valid_210[54..0])[63..57]
    _reset_valid_212 = cat(_reset_valid_210[63..56], (_cam_hit_111[55] & inval_mask_d[6]), _reset_valid_210[54..0])[55..0]
    _reset_valid_213 = cat(_cam_hit_113[63..58], ((_cam_hit_114 & wr_data[2]) & valid_bit[57]), _cam_hit_113[56..0])[57]
    _reset_valid_214 = cat(
      cat(_reset_valid_211, (_cam_hit_113[56] & inval_mask_d[7]), _reset_valid_212)[63..58],
      (_reset_valid_213 & inval_mask_d[7]),
      cat(_reset_valid_211, (_cam_hit_113[56] & inval_mask_d[7]), _reset_valid_212)[56..0]
    )
    _reset_valid_215 = (cat(_cam_hit_115, ((_cam_hit_116 & (~wr_data[2])) & valid_bit[58]), _cam_hit_117)[58] & inval_mask_d[7])
    _reset_valid_216 = cat(
      cat(_reset_valid_214[63..59], _reset_valid_215, _reset_valid_214[57..0])[63..60],
      (_cam_hit_119[59] & inval_mask_d[7]),
      cat(_reset_valid_214[63..59], _reset_valid_215, _reset_valid_214[57..0])[58..0]
    )
    _reset_valid_217 = cat(_reset_valid_216[63..61], (_cam_hit_121[60] & inval_mask_d[7]), _reset_valid_216[59..0])[63..62]
    _reset_valid_218 = cat(_cam_hit_121[63..62], ((_cam_hit_122 & wr_data[2]) & valid_bit[61]), _cam_hit_121[60..0])[61]
    _reset_valid_219 = cat(_reset_valid_216[63..61], (_cam_hit_121[60] & inval_mask_d[7]), _reset_valid_216[59..0])[60..0]
    _reset_valid_220 = (cat(_cam_hit_123, ((_cam_hit_124 & (~wr_data[2])) & valid_bit[62]), _cam_hit_125)[62] & inval_mask_d[7])
    _reset_valid_221 = cat(
      cat(_reset_valid_217, (_reset_valid_218 & inval_mask_d[7]), _reset_valid_219)[63],
      _reset_valid_220,
      cat(_reset_valid_217, (_reset_valid_218 & inval_mask_d[7]), _reset_valid_219)[61..0]
    )
    reset_valid <= cat((_reset_valid_126[63] & inval_mask_d[7]), _reset_valid_221[62..0])
    _lkup_hit_222 = cat(
      cat(lit(0, width: 31), (_cam_hit_5[0] | _cam_hit_5[1]))[31..2], (_cam_hit_8[2] | _cam_hit_8[3]),
      cat(lit(0, width: 31), (_cam_hit_5[0] | _cam_hit_5[1]))[0]
    )
    _lkup_hit_223 = (cat(_cam_hit_13, ((_cam_hit_14 & wr_data[2]) & valid_bit[7]), _cam_hit_15)[6] | cat(_cam_hit_13, ((_cam_hit_14 & wr_data[2]) & valid_bit[7]), _cam_hit_15)[7])
    _lkup_hit_224 = cat(
      cat(_lkup_hit_222[31..3], (_cam_hit_11[4] | _cam_hit_11[5]), _lkup_hit_222[1..0])[31..4],
      _lkup_hit_223,
      cat(_lkup_hit_222[31..3], (_cam_hit_11[4] | _cam_hit_11[5]), _lkup_hit_222[1..0])[2..0]
    )
    _lkup_hit_225 = (cat(_cam_hit_17[63..10], ((_cam_hit_18 & wr_data[2]) & valid_bit[9]), _cam_hit_17[8..0])[8] | cat(_cam_hit_17[63..10], ((_cam_hit_18 & wr_data[2]) & valid_bit[9]), _cam_hit_17[8..0])[9])
    _lkup_hit_226 = (cat(_cam_hit_21[63..12], ((_cam_hit_22 & wr_data[2]) & valid_bit[11]), _cam_hit_21[10..0])[10] | cat(_cam_hit_21[63..12], ((_cam_hit_22 & wr_data[2]) & valid_bit[11]), _cam_hit_21[10..0])[11])
    _lkup_hit_227 = cat(
      cat(_lkup_hit_224[31..5], _lkup_hit_225, _lkup_hit_224[3..0])[31..6], _lkup_hit_226,
      cat(_lkup_hit_224[31..5], _lkup_hit_225, _lkup_hit_224[3..0])[4..0]
    )
    _lkup_hit_228 = (cat(_cam_hit_29, ((_cam_hit_30 & wr_data[2]) & valid_bit[15]), _cam_hit_31)[14] | cat(_cam_hit_29, ((_cam_hit_30 & wr_data[2]) & valid_bit[15]), _cam_hit_31)[15])
    _lkup_hit_229 = cat(
      cat(_lkup_hit_227[31..7], (_cam_hit_27[12] | _cam_hit_27[13]), _lkup_hit_227[5..0])[31..8],
      _lkup_hit_228,
      cat(_lkup_hit_227[31..7], (_cam_hit_27[12] | _cam_hit_27[13]), _lkup_hit_227[5..0])[6..0]
    )
    _lkup_hit_230 = (cat(_cam_hit_33[63..18], ((_cam_hit_34 & wr_data[2]) & valid_bit[17]), _cam_hit_33[16..0])[16] | cat(_cam_hit_33[63..18], ((_cam_hit_34 & wr_data[2]) & valid_bit[17]), _cam_hit_33[16..0])[17])
    _lkup_hit_231 = cat(
      cat(_lkup_hit_229[31..9], _lkup_hit_230, _lkup_hit_229[7..0])[31..10],
      (_cam_hit_39[18] | _cam_hit_39[19]),
      cat(_lkup_hit_229[31..9], _lkup_hit_230, _lkup_hit_229[7..0])[8..0]
    )
    _lkup_hit_232 = (cat(_cam_hit_41, ((_cam_hit_42 & wr_data[2]) & valid_bit[21]), _cam_hit_43)[20] | cat(_cam_hit_41, ((_cam_hit_42 & wr_data[2]) & valid_bit[21]), _cam_hit_43)[21])
    _lkup_hit_233 = (cat(_cam_hit_45[63..24], ((_cam_hit_46 & wr_data[2]) & valid_bit[23]), _cam_hit_45[22..0])[22] | cat(_cam_hit_45[63..24], ((_cam_hit_46 & wr_data[2]) & valid_bit[23]), _cam_hit_45[22..0])[23])
    _lkup_hit_234 = cat(
      cat(_lkup_hit_231[31..11], _lkup_hit_232, _lkup_hit_231[9..0])[31..12], _lkup_hit_233,
      cat(_lkup_hit_231[31..11], _lkup_hit_232, _lkup_hit_231[9..0])[10..0]
    )
    _lkup_hit_235 = (cat(_cam_hit_53, ((_cam_hit_54 & wr_data[2]) & valid_bit[27]), _cam_hit_55)[26] | cat(_cam_hit_53, ((_cam_hit_54 & wr_data[2]) & valid_bit[27]), _cam_hit_55)[27])
    _lkup_hit_236 = cat(
      cat(_lkup_hit_234[31..13], (_cam_hit_51[24] | _cam_hit_51[25]), _lkup_hit_234[11..0])[31..14],
      _lkup_hit_235,
      cat(_lkup_hit_234[31..13], (_cam_hit_51[24] | _cam_hit_51[25]), _lkup_hit_234[11..0])[12..0]
    )
    _lkup_hit_237 = (cat(_cam_hit_57[63..30], ((_cam_hit_58 & wr_data[2]) & valid_bit[29]), _cam_hit_57[28..0])[28] | cat(_cam_hit_57[63..30], ((_cam_hit_58 & wr_data[2]) & valid_bit[29]), _cam_hit_57[28..0])[29])
    _lkup_hit_238 = cat(
      cat(_lkup_hit_236[31..15], _lkup_hit_237, _lkup_hit_236[13..0])[31..16],
      (_cam_hit_63[30] | _cam_hit_63[31]),
      cat(_lkup_hit_236[31..15], _lkup_hit_237, _lkup_hit_236[13..0])[14..0]
    )
    _lkup_hit_239 = (cat(_cam_hit_65, ((_cam_hit_66 & wr_data[2]) & valid_bit[33]), _cam_hit_67)[32] | cat(_cam_hit_65, ((_cam_hit_66 & wr_data[2]) & valid_bit[33]), _cam_hit_67)[33])
    _lkup_hit_240 = (cat(_cam_hit_69[63..36], ((_cam_hit_70 & wr_data[2]) & valid_bit[35]), _cam_hit_69[34..0])[34] | cat(_cam_hit_69[63..36], ((_cam_hit_70 & wr_data[2]) & valid_bit[35]), _cam_hit_69[34..0])[35])
    _lkup_hit_241 = cat(
      cat(_lkup_hit_238[31..17], _lkup_hit_239, _lkup_hit_238[15..0])[31..18], _lkup_hit_240,
      cat(_lkup_hit_238[31..17], _lkup_hit_239, _lkup_hit_238[15..0])[16..0]
    )
    _lkup_hit_242 = (cat(_cam_hit_77, ((_cam_hit_78 & wr_data[2]) & valid_bit[39]), _cam_hit_79)[38] | cat(_cam_hit_77, ((_cam_hit_78 & wr_data[2]) & valid_bit[39]), _cam_hit_79)[39])
    _lkup_hit_243 = cat(
      cat(_lkup_hit_241[31..19], (_cam_hit_75[36] | _cam_hit_75[37]), _lkup_hit_241[17..0])[31..20],
      _lkup_hit_242,
      cat(_lkup_hit_241[31..19], (_cam_hit_75[36] | _cam_hit_75[37]), _lkup_hit_241[17..0])[18..0]
    )
    _lkup_hit_244 = (cat(_cam_hit_81[63..42], ((_cam_hit_82 & wr_data[2]) & valid_bit[41]), _cam_hit_81[40..0])[40] | cat(_cam_hit_81[63..42], ((_cam_hit_82 & wr_data[2]) & valid_bit[41]), _cam_hit_81[40..0])[41])
    _lkup_hit_245 = cat(
      cat(_lkup_hit_243[31..21], _lkup_hit_244, _lkup_hit_243[19..0])[31..22],
      (_cam_hit_87[42] | _cam_hit_87[43]),
      cat(_lkup_hit_243[31..21], _lkup_hit_244, _lkup_hit_243[19..0])[20..0]
    )
    _lkup_hit_246 = (cat(_cam_hit_89, ((_cam_hit_90 & wr_data[2]) & valid_bit[45]), _cam_hit_91)[44] | cat(_cam_hit_89, ((_cam_hit_90 & wr_data[2]) & valid_bit[45]), _cam_hit_91)[45])
    _lkup_hit_247 = (cat(_cam_hit_93[63..48], ((_cam_hit_94 & wr_data[2]) & valid_bit[47]), _cam_hit_93[46..0])[46] | cat(_cam_hit_93[63..48], ((_cam_hit_94 & wr_data[2]) & valid_bit[47]), _cam_hit_93[46..0])[47])
    _lkup_hit_248 = cat(
      cat(_lkup_hit_245[31..23], _lkup_hit_246, _lkup_hit_245[21..0])[31..24], _lkup_hit_247,
      cat(_lkup_hit_245[31..23], _lkup_hit_246, _lkup_hit_245[21..0])[22..0]
    )
    _lkup_hit_249 = (cat(_cam_hit_101, ((_cam_hit_102 & wr_data[2]) & valid_bit[51]), _cam_hit_103)[50] | cat(_cam_hit_101, ((_cam_hit_102 & wr_data[2]) & valid_bit[51]), _cam_hit_103)[51])
    _lkup_hit_250 = cat(
      cat(_lkup_hit_248[31..25], (_cam_hit_99[48] | _cam_hit_99[49]), _lkup_hit_248[23..0])[31..26],
      _lkup_hit_249,
      cat(_lkup_hit_248[31..25], (_cam_hit_99[48] | _cam_hit_99[49]), _lkup_hit_248[23..0])[24..0]
    )
    _lkup_hit_251 = cat(_cam_hit_105[63..54], ((_cam_hit_106 & wr_data[2]) & valid_bit[53]), _cam_hit_105[52..0])[52]
    _lkup_hit_252 = cat(
      cat(_lkup_hit_250[31..27], (_lkup_hit_251 | _reset_valid_207), _lkup_hit_250[25..0])[31..28],
      (_cam_hit_111[54] | _cam_hit_111[55]),
      cat(_lkup_hit_250[31..27], (_lkup_hit_251 | _reset_valid_207), _lkup_hit_250[25..0])[26..0]
    )
    _lkup_hit_253 = cat(_cam_hit_113[63..58], ((_cam_hit_114 & wr_data[2]) & valid_bit[57]), _cam_hit_113[56..0])[56]
    _lkup_hit_254 = cat(
      cat(_lkup_hit_252[31..29], (_lkup_hit_253 | _reset_valid_213), _lkup_hit_252[27..0])[31..30],
      (_cam_hit_119[58] | _cam_hit_119[59]),
      cat(_lkup_hit_252[31..29], (_lkup_hit_253 | _reset_valid_213), _lkup_hit_252[27..0])[28..0]
    )
    _lkup_hit_255 = cat(_cam_hit_121[63..62], ((_cam_hit_122 & wr_data[2]) & valid_bit[61]), _cam_hit_121[60..0])[60]
    lkup_hit <= cat(
      (_reset_valid_126[62] | _reset_valid_126[63]),
      cat(_lkup_hit_254[31], (_lkup_hit_255 | _reset_valid_218), _lkup_hit_254[29..0])[30..0]
    )
    rclk_n <= (~rclk)
    addr_array_write_en <= (wr_en_d & (~rst_tri_en))
    addr_array_write_data <= wr_data[32..3]
    so <= lit(0, width: 1)
  end
end
