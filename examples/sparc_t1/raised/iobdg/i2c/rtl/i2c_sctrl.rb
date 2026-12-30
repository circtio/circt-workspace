# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: i2c_sctrl.v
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

# design/sys/iop/iobdg/i2c/rtl/i2c_sctrl.v:41 (fixed configuration)
class I2cSctrl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "i2c_sctrl"
  end

  output :jbi_mondo_rd
  output :jbi_int_rd
  output :clk_int_rd
  output :dram0_int_rd
  output :dram1_int_rd
  output :iob_man_int_rd
  output :spi_int_rd
  output :jbi_ack_rd
  output :clk_ack_rd
  output :dram0_ack_rd
  output :dram1_ack_rd
  output :iob_man_ack_rd
  output :iob_int_ack_rd
  output :spi_ack_rd
  output :bounce_ack_rd
  output :rd_nack_rd
  output :int_sel, width: 9
  output :ack_sel, width: 9
  output :mondo_srvcd_d1
  output :int_srvcd_d1
  output :ack_srvcd_d1
  output :io_buf_tail_s, width: 5
  output :io_mondo_data_wr_s
  output :io_buf_avail
  output :int_srvcd
  output :io_buf_wr
  output :io_buf_tail_ptr, width: 4
  output :iob_tap_packet_vld
  output :iob_jbi_mondo_ack
  output :iob_jbi_mondo_nack
  input :rst_l
  input :clk
  input :jbi_mondo_vld
  input :jbi_mondo_target, width: 5
  input :spi_int_vld
  input :iob_man_int_vld
  input :dram1_int_vld
  input :dram0_int_vld
  input :clk_int_vld
  input :jbi_int_vld
  input :rd_nack_vld
  input :bounce_ack_vld
  input :spi_ack_vld
  input :iob_int_ack_vld
  input :iob_man_ack_vld
  input :dram1_ack_vld
  input :dram0_ack_vld
  input :clk_ack_vld
  input :jbi_ack_vld
  input :ack_packet_d1, width: 192
  input :io_buf_head_f, width: 5
  input :mondo_busy_vec_f, width: 32
  input :srvc_wr_ack
  input :cpu_intman_acc
  input :cpu_intctrl_acc
  input :creg_intctrl_mask
  input :tap_iob_busy

  wire :avail_mondo_vec
  wire :avail_int_vec, width: 9
  wire :avail_ack_vec, width: 9
  wire :snap_now
  wire :mondo_vld
  wire :snapd_mondo_vec
  wire :snapd_mondo_vec_next
  wire :mondo_srvcd
  wire :int_vld
  wire :srvcd_int_vec, width: 9
  wire :snapd_int_vec, width: 9
  wire :snapd_int_vec_next, width: 9
  wire :int_selected, width: 9
  wire :ack_vld
  wire :srvcd_ack_vec, width: 9
  wire :snapd_ack_vec, width: 9
  wire :snapd_ack_vec_next, width: 9
  wire :ack_srvcd
  wire :ack_selected, width: 9
  wire :ack_to_cpx_d1
  wire :ack_to_tap_d1
  wire :mondo_busy_vec, width: 32
  wire :mondo_busy
  wire :mondo_busy_d1
  wire :iob_jbi_mondo_ack_a1
  wire :iob_jbi_mondo_nack_a1
  wire :io_buf_tail, width: 5
  wire :io_buf_tail_plus, width: 5
  wire :io_buf_head, width: 5
  wire :io_buf_hit_hwm
  wire :i, width: 32
  wire :j, width: 32
  wire :io_mondo_data_wr_s_ff_din

  instance :snapd_mondo_vec_ff, DffrlNs20, SIZE: 1
  port :snapd_mondo_vec_next => [:snapd_mondo_vec_ff, :din]
  port :clk => [:snapd_mondo_vec_ff, :clk]
  port :rst_l => [:snapd_mondo_vec_ff, :rst_l]
  port [:snapd_mondo_vec_ff, :q] => :snapd_mondo_vec

  instance :mondo_srvcd_d1_ff, DffrlNs20, SIZE: 1
  port :mondo_srvcd => [:mondo_srvcd_d1_ff, :din]
  port :clk => [:mondo_srvcd_d1_ff, :clk]
  port :rst_l => [:mondo_srvcd_d1_ff, :rst_l]
  port [:mondo_srvcd_d1_ff, :q] => :mondo_srvcd_d1

  instance :snapd_int_vec_ff, DffrlNs223, SIZE: 9
  port :snapd_int_vec_next => [:snapd_int_vec_ff, :din]
  port :clk => [:snapd_int_vec_ff, :clk]
  port :rst_l => [:snapd_int_vec_ff, :rst_l]
  port [:snapd_int_vec_ff, :q] => :snapd_int_vec

  instance :int_srvcd_d1_ff, DffrlNs20, SIZE: 1
  port :int_srvcd => [:int_srvcd_d1_ff, :din]
  port :clk => [:int_srvcd_d1_ff, :clk]
  port :rst_l => [:int_srvcd_d1_ff, :rst_l]
  port [:int_srvcd_d1_ff, :q] => :int_srvcd_d1

  instance :snapd_ack_vec_ff, DffrlNs223, SIZE: 9
  port :snapd_ack_vec_next => [:snapd_ack_vec_ff, :din]
  port :clk => [:snapd_ack_vec_ff, :clk]
  port :rst_l => [:snapd_ack_vec_ff, :rst_l]
  port [:snapd_ack_vec_ff, :q] => :snapd_ack_vec

  instance :ack_srvcd_d1_ff, DffrlNs20, SIZE: 1
  port :ack_srvcd => [:ack_srvcd_d1_ff, :din]
  port :clk => [:ack_srvcd_d1_ff, :clk]
  port :rst_l => [:ack_srvcd_d1_ff, :rst_l]
  port [:ack_srvcd_d1_ff, :q] => :ack_srvcd_d1

  instance :io_mondo_data_wr_s_ff, DffrlNs20, SIZE: 1
  port :io_mondo_data_wr_s_ff_din => [:io_mondo_data_wr_s_ff, :din]
  port :clk => [:io_mondo_data_wr_s_ff, :clk]
  port :rst_l => [:io_mondo_data_wr_s_ff, :rst_l]
  port [:io_mondo_data_wr_s_ff, :q] => :io_mondo_data_wr_s

  instance :mondo_busy_vec_ff, DffrlNs224, SIZE: 32
  port :mondo_busy_vec_f => [:mondo_busy_vec_ff, :din]
  port :clk => [:mondo_busy_vec_ff, :clk]
  port :rst_l => [:mondo_busy_vec_ff, :rst_l]
  port [:mondo_busy_vec_ff, :q] => :mondo_busy_vec

  instance :mondo_busy_d1_ff, DffrlNs20, SIZE: 1
  port :mondo_busy => [:mondo_busy_d1_ff, :din]
  port :clk => [:mondo_busy_d1_ff, :clk]
  port :rst_l => [:mondo_busy_d1_ff, :rst_l]
  port [:mondo_busy_d1_ff, :q] => :mondo_busy_d1

  instance :iob_jbi_mondo_ack_ff, DffrlNs20, SIZE: 1
  port :iob_jbi_mondo_ack_a1 => [:iob_jbi_mondo_ack_ff, :din]
  port :clk => [:iob_jbi_mondo_ack_ff, :clk]
  port :rst_l => [:iob_jbi_mondo_ack_ff, :rst_l]
  port [:iob_jbi_mondo_ack_ff, :q] => :iob_jbi_mondo_ack

  instance :iob_jbi_mondo_nack_ff, DffrlNs20, SIZE: 1
  port :iob_jbi_mondo_nack_a1 => [:iob_jbi_mondo_nack_ff, :din]
  port :clk => [:iob_jbi_mondo_nack_ff, :clk]
  port :rst_l => [:iob_jbi_mondo_nack_ff, :rst_l]
  port [:iob_jbi_mondo_nack_ff, :q] => :iob_jbi_mondo_nack

  instance :io_buf_tail_ff, DffrleNs30, SIZE: 5
  port :io_buf_tail_plus => [:io_buf_tail_ff, :din]
  port :rst_l => [:io_buf_tail_ff, :rst_l]
  port :io_buf_wr => [:io_buf_tail_ff, :en]
  port :clk => [:io_buf_tail_ff, :clk]
  port [:io_buf_tail_ff, :q] => :io_buf_tail

  instance :io_buf_tail_s_ff, DffrlNs188, SIZE: 5
  port :io_buf_tail => [:io_buf_tail_s_ff, :din]
  port :clk => [:io_buf_tail_s_ff, :clk]
  port :rst_l => [:io_buf_tail_s_ff, :rst_l]
  port [:io_buf_tail_s_ff, :q] => :io_buf_tail_s

  instance :io_buf_head_ff, DffrlNs188, SIZE: 5
  port :io_buf_head_f => [:io_buf_head_ff, :din]
  port :clk => [:io_buf_head_ff, :clk]
  port :rst_l => [:io_buf_head_ff, :rst_l]
  port [:io_buf_head_ff, :q] => :io_buf_head

  behavior do
    avail_mondo_vec <= jbi_mondo_vld
    avail_int_vec <= cat(
      lit(0, width: 1), lit(0, width: 1), spi_int_vld, lit(0, width: 1), iob_man_int_vld,
      dram1_int_vld, dram0_int_vld, clk_int_vld, jbi_int_vld
    )
    avail_ack_vec <= cat(
      rd_nack_vld, bounce_ack_vld, spi_ack_vld, iob_int_ack_vld, iob_man_ack_vld, dram1_ack_vld,
      dram0_ack_vld, clk_ack_vld, jbi_ack_vld
    )
    snap_now <= (((~mondo_vld) & (~int_vld)) & (~ack_vld))
    snapd_mondo_vec_next <= mux(snap_now, avail_mondo_vec, mux(mondo_srvcd, lit(0, width: 1), snapd_mondo_vec))
    mondo_vld <= snapd_mondo_vec
    mondo_srvcd <= (mondo_vld & (~io_buf_hit_hwm))
    jbi_mondo_rd <= mondo_srvcd
    srvcd_int_vec <= (snapd_int_vec & (~int_sel))
    snapd_int_vec_next <= mux(snap_now, avail_int_vec, mux(int_srvcd, srvcd_int_vec, snapd_int_vec))
    int_vld <= reduce_or(snapd_int_vec)
    _int_selected_1 = cat(
      cat(lit(0, width: 8), snapd_int_vec[0])[8..2],
      (snapd_int_vec[1] | cat(lit(0, width: 8), snapd_int_vec[0])[0]),
      cat(lit(0, width: 8), snapd_int_vec[0])[0]
    )
    _int_selected_2 = cat(_int_selected_1[8..3], (snapd_int_vec[2] | _int_selected_1[1]), _int_selected_1[1..0])[8..4]
    _int_selected_3 = (snapd_int_vec[3] | cat(_int_selected_1[8..3], (snapd_int_vec[2] | _int_selected_1[1]), _int_selected_1[1..0])[2])
    _int_selected_4 = cat(_int_selected_1[8..3], (snapd_int_vec[2] | _int_selected_1[1]), _int_selected_1[1..0])[2..0]
    _int_selected_5 = cat(
      cat(_int_selected_2, _int_selected_3, _int_selected_4)[8..5],
      (snapd_int_vec[4] | cat(_int_selected_2, _int_selected_3, _int_selected_4)[3]),
      cat(_int_selected_2, _int_selected_3, _int_selected_4)[3..0]
    )
    _int_selected_6 = cat(_int_selected_5[8..6], (snapd_int_vec[5] | _int_selected_5[4]), _int_selected_5[4..0])[8..7]
    _int_selected_7 = (snapd_int_vec[6] | cat(_int_selected_5[8..6], (snapd_int_vec[5] | _int_selected_5[4]), _int_selected_5[4..0])[5])
    _int_selected_8 = cat(_int_selected_5[8..6], (snapd_int_vec[5] | _int_selected_5[4]), _int_selected_5[4..0])[5..0]
    _int_selected_9 = cat(
      cat(_int_selected_6, _int_selected_7, _int_selected_8)[8],
      (snapd_int_vec[7] | cat(_int_selected_6, _int_selected_7, _int_selected_8)[6]),
      cat(_int_selected_6, _int_selected_7, _int_selected_8)[6..0]
    )
    int_selected <= cat((snapd_int_vec[8] | _int_selected_9[7]), _int_selected_9[7..0])
    _int_sel_10 = cat(
      cat(lit(0, width: 8), snapd_int_vec[0])[8..2], (snapd_int_vec[1] & (~_int_selected_1[0])),
      cat(lit(0, width: 8), snapd_int_vec[0])[0]
    )
    _int_sel_11 = (~cat(_int_selected_1[8..3], (snapd_int_vec[2] | _int_selected_1[1]), _int_selected_1[1..0])[1])
    _int_sel_12 = cat(
      cat(_int_sel_10[8..3], (snapd_int_vec[2] & _int_sel_11), _int_sel_10[1..0])[8..4],
      (snapd_int_vec[3] & (~cat(_int_selected_2, _int_selected_3, _int_selected_4)[2])),
      cat(_int_sel_10[8..3], (snapd_int_vec[2] & _int_sel_11), _int_sel_10[1..0])[2..0]
    )
    _int_sel_13 = (~cat(_int_selected_5[8..6], (snapd_int_vec[5] | _int_selected_5[4]), _int_selected_5[4..0])[4])
    _int_sel_14 = cat(
      cat(_int_sel_12[8..5], (snapd_int_vec[4] & (~_int_selected_5[3])), _int_sel_12[3..0])[8..6],
      (snapd_int_vec[5] & _int_sel_13),
      cat(_int_sel_12[8..5], (snapd_int_vec[4] & (~_int_selected_5[3])), _int_sel_12[3..0])[4..0]
    )
    _int_sel_15 = cat(
      _int_sel_14[8..7],
      (snapd_int_vec[6] & (~cat(_int_selected_6, _int_selected_7, _int_selected_8)[5])),
      _int_sel_14[5..0]
    )
    int_sel <= cat(
      (snapd_int_vec[8] & (~cat((snapd_int_vec[8] | _int_selected_9[7]), _int_selected_9[7..0])[7])),
      cat(_int_sel_15[8], (snapd_int_vec[7] & (~_int_selected_9[6])), _int_sel_15[6..0])[7..0]
    )
    int_srvcd <= ((((int_vld & (~mondo_vld)) & (~io_buf_hit_hwm)) & (~cpu_intman_acc)) & (~cpu_intctrl_acc))
    jbi_int_rd <= (int_srvcd & int_sel[0])
    clk_int_rd <= (int_srvcd & int_sel[1])
    dram0_int_rd <= (int_srvcd & int_sel[2])
    dram1_int_rd <= (int_srvcd & int_sel[3])
    iob_man_int_rd <= (int_srvcd & int_sel[4])
    spi_int_rd <= (int_srvcd & int_sel[6])
    srvcd_ack_vec <= (snapd_ack_vec & (~ack_sel))
    snapd_ack_vec_next <= mux(snap_now, avail_ack_vec, mux(ack_srvcd, srvcd_ack_vec, snapd_ack_vec))
    ack_vld <= reduce_or(snapd_ack_vec)
    _ack_selected_16 = cat(
      cat(lit(0, width: 8), snapd_ack_vec[0])[8..2],
      (snapd_ack_vec[1] | cat(lit(0, width: 8), snapd_ack_vec[0])[0]),
      cat(lit(0, width: 8), snapd_ack_vec[0])[0]
    )
    _ack_selected_17 = cat(_ack_selected_16[8..3], (snapd_ack_vec[2] | _ack_selected_16[1]), _ack_selected_16[1..0])[8..4]
    _ack_selected_18 = cat(_ack_selected_16[8..3], (snapd_ack_vec[2] | _ack_selected_16[1]), _ack_selected_16[1..0])[2]
    _ack_selected_19 = cat(_ack_selected_16[8..3], (snapd_ack_vec[2] | _ack_selected_16[1]), _ack_selected_16[1..0])[2..0]
    _ack_selected_20 = (snapd_ack_vec[4] | cat(_ack_selected_17, (snapd_ack_vec[3] | _ack_selected_18), _ack_selected_19)[3])
    _ack_selected_21 = cat(
      cat(_ack_selected_17, (snapd_ack_vec[3] | _ack_selected_18), _ack_selected_19)[8..5],
      _ack_selected_20,
      cat(_ack_selected_17, (snapd_ack_vec[3] | _ack_selected_18), _ack_selected_19)[3..0]
    )
    _ack_selected_22 = cat(_ack_selected_21[8..6], (snapd_ack_vec[5] | _ack_selected_21[4]), _ack_selected_21[4..0])[8..7]
    _ack_selected_23 = cat(_ack_selected_21[8..6], (snapd_ack_vec[5] | _ack_selected_21[4]), _ack_selected_21[4..0])[5]
    _ack_selected_24 = cat(_ack_selected_21[8..6], (snapd_ack_vec[5] | _ack_selected_21[4]), _ack_selected_21[4..0])[5..0]
    _ack_selected_25 = (snapd_ack_vec[7] | cat(_ack_selected_22, (snapd_ack_vec[6] | _ack_selected_23), _ack_selected_24)[6])
    _ack_selected_26 = cat(
      cat(_ack_selected_22, (snapd_ack_vec[6] | _ack_selected_23), _ack_selected_24)[8],
      _ack_selected_25,
      cat(_ack_selected_22, (snapd_ack_vec[6] | _ack_selected_23), _ack_selected_24)[6..0]
    )
    ack_selected <= cat((snapd_ack_vec[8] | _ack_selected_26[7]), _ack_selected_26[7..0])
    _ack_sel_27 = (snapd_ack_vec[8] & (~cat((snapd_ack_vec[8] | _ack_selected_26[7]), _ack_selected_26[7..0])[7]))
    _ack_sel_28 = cat(
      cat(lit(0, width: 8), snapd_ack_vec[0])[8..2], (snapd_ack_vec[1] & (~_ack_selected_16[0])),
      cat(lit(0, width: 8), snapd_ack_vec[0])[0]
    )
    _ack_sel_29 = cat(_ack_selected_16[8..3], (snapd_ack_vec[2] | _ack_selected_16[1]), _ack_selected_16[1..0])[1]
    _ack_sel_30 = (snapd_ack_vec[3] & (~cat(_ack_selected_17, (snapd_ack_vec[3] | _ack_selected_18), _ack_selected_19)[2]))
    _ack_sel_31 = cat(
      cat(_ack_sel_28[8..3], (snapd_ack_vec[2] & (~_ack_sel_29)), _ack_sel_28[1..0])[8..4],
      _ack_sel_30,
      cat(_ack_sel_28[8..3], (snapd_ack_vec[2] & (~_ack_sel_29)), _ack_sel_28[1..0])[2..0]
    )
    _ack_sel_32 = cat(_ack_selected_21[8..6], (snapd_ack_vec[5] | _ack_selected_21[4]), _ack_selected_21[4..0])[4]
    _ack_sel_33 = cat(
      cat(_ack_sel_31[8..5], (snapd_ack_vec[4] & (~_ack_selected_21[3])), _ack_sel_31[3..0])[8..6],
      (snapd_ack_vec[5] & (~_ack_sel_32)),
      cat(_ack_sel_31[8..5], (snapd_ack_vec[4] & (~_ack_selected_21[3])), _ack_sel_31[3..0])[4..0]
    )
    _ack_sel_34 = (snapd_ack_vec[6] & (~cat(_ack_selected_22, (snapd_ack_vec[6] | _ack_selected_23), _ack_selected_24)[5]))
    _ack_sel_35 = cat(
      cat(_ack_sel_33[8..7], _ack_sel_34, _ack_sel_33[5..0])[8],
      (snapd_ack_vec[7] & (~_ack_selected_26[6])),
      cat(_ack_sel_33[8..7], _ack_sel_34, _ack_sel_33[5..0])[6..0]
    )
    ack_sel <= cat(_ack_sel_27, _ack_sel_35[7..0])
    ack_srvcd <= (((((ack_vld & (~mondo_vld)) & (~int_vld)) & (~io_buf_hit_hwm)) & (~tap_iob_busy)) & (~(ack_srvcd_d1 & ack_to_tap_d1)))
    jbi_ack_rd <= (ack_srvcd & ack_sel[0])
    clk_ack_rd <= (ack_srvcd & ack_sel[1])
    dram0_ack_rd <= (ack_srvcd & ack_sel[2])
    dram1_ack_rd <= (ack_srvcd & ack_sel[3])
    iob_man_ack_rd <= (ack_srvcd & ack_sel[4])
    iob_int_ack_rd <= (ack_srvcd & ack_sel[5])
    spi_ack_rd <= (ack_srvcd & ack_sel[6])
    bounce_ack_rd <= (ack_srvcd & ack_sel[7])
    rd_nack_rd <= (ack_srvcd & ack_sel[8])
    _ack_to_cpx_d1_36 = (((ack_packet_d1[3..0] == lit(0, width: 4)) | (ack_packet_d1[3..0] == lit(1, width: 4))) | (ack_packet_d1[3..0] == lit(7, width: 4)))
    _ack_to_cpx_d1_37 = ((_ack_to_cpx_d1_36 | (ack_packet_d1[3..0] == lit(3, width: 4))) & (ack_packet_d1[11..10] == lit(0, width: 2)))
    _ack_to_cpx_d1_38 = ((ack_packet_d1[54..47].ule(lit(191, width: 8)) & ack_packet_d1[54..47].uge(lit(160, width: 8))) | (ack_packet_d1[54..47].ule(lit(127, width: 8)) & ack_packet_d1[54..47].uge(lit(0, width: 8))))
    _ack_to_cpx_d1_39 = (((ack_packet_d1[3..0] == lit(4, width: 4)) | (ack_packet_d1[3..0] == lit(5, width: 4))) & (_ack_to_cpx_d1_38 | (ack_packet_d1[54..47] == lit(158, width: 8))))
    ack_to_cpx_d1 <= (_ack_to_cpx_d1_37 | _ack_to_cpx_d1_39)
    _ack_to_tap_d1_40 = (((ack_packet_d1[3..0] == lit(0, width: 4)) | (ack_packet_d1[3..0] == lit(1, width: 4))) | (ack_packet_d1[3..0] == lit(2, width: 4)))
    _ack_to_tap_d1_41 = (((ack_packet_d1[3..0] == lit(4, width: 4)) | (ack_packet_d1[3..0] == lit(5, width: 4))) & (ack_packet_d1[54..47] == lit(153, width: 8)))
    ack_to_tap_d1 <= ((_ack_to_tap_d1_40 & (ack_packet_d1[11..10] == lit(1, width: 2))) | _ack_to_tap_d1_41)
    mondo_busy <= reduce_or((mondo_busy_vec & (lit(1, width: 32) << jbi_mondo_target)))
    iob_jbi_mondo_ack_a1 <= (mondo_srvcd & (~mondo_busy))
    iob_jbi_mondo_nack_a1 <= (mondo_srvcd & mondo_busy)
    io_buf_avail <= ((((~io_buf_hit_hwm) & (~mondo_srvcd_d1)) & (~int_srvcd_d1)) & (~ack_srvcd_d1))
    _io_buf_wr_42 = (((mondo_srvcd_d1 & (~mondo_busy_d1)) | (int_srvcd_d1 & (~creg_intctrl_mask))) | (ack_srvcd_d1 & ack_to_cpx_d1))
    io_buf_wr <= (_io_buf_wr_42 | srvc_wr_ack)
    io_buf_tail_plus <= (io_buf_tail + lit(1, width: 5)).resize(5)
    io_buf_tail_ptr <= io_buf_tail[3..0]
    io_buf_hit_hwm <= (((io_buf_tail_plus[4] != io_buf_head[4]) & io_buf_tail_plus[3..0].uge(io_buf_head[3..0])) | ((io_buf_tail_plus[4] == io_buf_head[4]) & io_buf_tail_plus[3..0].ule(io_buf_head[3..0])))
    iob_tap_packet_vld <= (ack_srvcd_d1 & ack_to_tap_d1)
    io_mondo_data_wr_s_ff_din <= (mondo_srvcd & (~mondo_busy))
  end
end
