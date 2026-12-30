# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_rf32x80.v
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

# design/sys/iop/srams/rtl/bw_r_rf32x80.v:276 (fixed configuration)
class BwRRf32x80 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_rf32x80"
  end

  output :dout, width: 80
  output :so
  input :rd_en
  input :rd_adr, width: 5
  input :wr_en
  input :nib_wr_en, width: 20
  input :wr_adr, width: 5
  input :din, width: 80
  input :si
  input :se
  input :sehold
  input :rclk
  input :rst_tri_en
  input :reset_l

  wire :clk
  wire :wr_vld
  wire :wr_vld_d1
  wire :tsa_rdata, width: 80
  wire :local_dout, width: 80
  wire :temp_tlvl, width: 80
  wire :i, width: 32
  wire :j, width: 32
  wire :write_mask, width: 80
  wire :write_mask_d1, width: 80
  wire :sehold_rd_adr, width: 5
  wire :sehold_rd_en
  wire :sehold_wr_en
  wire :sehold_nib_wr_en, width: 20
  wire :sehold_wr_adr, width: 5
  wire :sehold_din, width: 80
  wire :rd_adr_d1, width: 5
  wire :rd_en_d1
  wire :wr_en_d1
  wire :nib_wr_en_d1, width: 20
  wire :wr_adr_d1, width: 5
  wire :din_d1, width: 80
  wire :read_row, width: 5
  wire :write_row, width: 5
  wire :read_enable
  wire :write_enable
  wire :write_word, width: 80
  wire :nibble_mask, width: 80
  wire :row_clk
  wire :write_access
  wire :tsa_mem_write_data, width: 80
  wire :mux_sehold_rd_ctrl_dout, width: 6
  wire :mux_sehold_rd_ctrl_in0, width: 6
  wire :mux_sehold_rd_ctrl_in1, width: 6
  wire :dff_rd_ctrl_d1_din, width: 6
  wire :dff_rd_ctrl_d1_q, width: 6
  wire :dff_rd_ctrl_d1_si, width: 6
  wire :mux_sehold_wr_ctrl_dout, width: 26
  wire :mux_sehold_wr_ctrl_in0, width: 26
  wire :mux_sehold_wr_ctrl_in1, width: 26
  wire :dff_wr_ctrl_d1_din, width: 26
  wire :dff_wr_ctrl_d1_q, width: 26
  wire :dff_wr_ctrl_d1_si, width: 26
  wire :mux_sehold_din_dout, width: 80
  wire :dff_din_d1_q, width: 80
  wire :dff_din_d1_si, width: 80

  memory :tsa_mem, depth: 32, width: 80
  sync_write :tsa_mem, clock: :row_clk, enable: :write_access,
             addr: :write_row, data: :tsa_mem_write_data

  instance :mux_sehold_rd_ctrl, DpMux2es314, SIZE: 6
  port [:mux_sehold_rd_ctrl, :dout] => :mux_sehold_rd_ctrl_dout
  port :mux_sehold_rd_ctrl_in0 => [:mux_sehold_rd_ctrl, :in0]
  port :mux_sehold_rd_ctrl_in1 => [:mux_sehold_rd_ctrl, :in1]
  port :sehold => [:mux_sehold_rd_ctrl, :sel]

  instance :dff_rd_ctrl_d1, DffS98, SIZE: 6
  port :dff_rd_ctrl_d1_din => [:dff_rd_ctrl_d1, :din]
  port :clk => [:dff_rd_ctrl_d1, :clk]
  port [:dff_rd_ctrl_d1, :q] => :dff_rd_ctrl_d1_q
  port :se => [:dff_rd_ctrl_d1, :se]
  port :dff_rd_ctrl_d1_si => [:dff_rd_ctrl_d1, :si]

  instance :mux_sehold_wr_ctrl, DpMux2es315, SIZE: 26
  port [:mux_sehold_wr_ctrl, :dout] => :mux_sehold_wr_ctrl_dout
  port :mux_sehold_wr_ctrl_in0 => [:mux_sehold_wr_ctrl, :in0]
  port :mux_sehold_wr_ctrl_in1 => [:mux_sehold_wr_ctrl, :in1]
  port :sehold => [:mux_sehold_wr_ctrl, :sel]

  instance :dff_wr_ctrl_d1, DffS86, SIZE: 26
  port :dff_wr_ctrl_d1_din => [:dff_wr_ctrl_d1, :din]
  port :clk => [:dff_wr_ctrl_d1, :clk]
  port [:dff_wr_ctrl_d1, :q] => :dff_wr_ctrl_d1_q
  port :se => [:dff_wr_ctrl_d1, :se]
  port :dff_wr_ctrl_d1_si => [:dff_wr_ctrl_d1, :si]

  instance :mux_sehold_din, DpMux2es316, SIZE: 80
  port [:mux_sehold_din, :dout] => :mux_sehold_din_dout
  port :din => [:mux_sehold_din, :in0]
  port :din_d1 => [:mux_sehold_din, :in1]
  port :sehold => [:mux_sehold_din, :sel]

  instance :dff_din_d1, DffS317, SIZE: 80
  port :sehold_din => [:dff_din_d1, :din]
  port :clk => [:dff_din_d1, :clk]
  port [:dff_din_d1, :q] => :dff_din_d1_q
  port :se => [:dff_din_d1, :se]
  port :dff_din_d1_si => [:dff_din_d1, :si]

  sequential clock: :row_clk, reset: :reset_l, reset_active_low: true,
             reset_values: { local_dout: 0 } do
    _local_dout_1 = mux((write_access & (read_row == write_row)), lit(0, width: 80), mem_read_expr(:tsa_mem, read_row, width: 80))
    local_dout <= mux(read_enable, _local_dout_1, local_dout)
  end

  behavior do
    clk <= rclk
    wr_vld <= (sehold_wr_en & (~rst_tri_en))
    wr_vld_d1 <= (wr_en_d1 & (~rst_tri_en))
    write_mask <= cat(
      sehold_nib_wr_en[19].replicate(4), sehold_nib_wr_en[18].replicate(4),
      sehold_nib_wr_en[17].replicate(4), sehold_nib_wr_en[16].replicate(4),
      sehold_nib_wr_en[15].replicate(4), sehold_nib_wr_en[14].replicate(4),
      sehold_nib_wr_en[13].replicate(4), sehold_nib_wr_en[12].replicate(4),
      sehold_nib_wr_en[11].replicate(4), sehold_nib_wr_en[10].replicate(4),
      sehold_nib_wr_en[9].replicate(4), sehold_nib_wr_en[8].replicate(4),
      sehold_nib_wr_en[7].replicate(4), sehold_nib_wr_en[6].replicate(4),
      sehold_nib_wr_en[5].replicate(4), sehold_nib_wr_en[4].replicate(4),
      sehold_nib_wr_en[3].replicate(4), sehold_nib_wr_en[2].replicate(4),
      sehold_nib_wr_en[1].replicate(4), sehold_nib_wr_en[0].replicate(4)
    )
    write_mask_d1 <= cat(
      nib_wr_en_d1[19].replicate(4), nib_wr_en_d1[18].replicate(4), nib_wr_en_d1[17].replicate(4),
      nib_wr_en_d1[16].replicate(4), nib_wr_en_d1[15].replicate(4), nib_wr_en_d1[14].replicate(4),
      nib_wr_en_d1[13].replicate(4), nib_wr_en_d1[12].replicate(4), nib_wr_en_d1[11].replicate(4),
      nib_wr_en_d1[10].replicate(4), nib_wr_en_d1[9].replicate(4), nib_wr_en_d1[8].replicate(4),
      nib_wr_en_d1[7].replicate(4), nib_wr_en_d1[6].replicate(4), nib_wr_en_d1[5].replicate(4),
      nib_wr_en_d1[4].replicate(4), nib_wr_en_d1[3].replicate(4), nib_wr_en_d1[2].replicate(4),
      nib_wr_en_d1[1].replicate(4), nib_wr_en_d1[0].replicate(4)
    )
    read_row <= mux((~clk), sehold_rd_adr, read_row)
    write_row <= mux((~clk), sehold_wr_adr, write_row)
    read_enable <= mux((~clk), sehold_rd_en, read_enable)
    write_enable <= mux((~clk), sehold_wr_en, write_enable)
    write_word <= mux((~clk), sehold_din, write_word)
    nibble_mask <= mux((~clk), write_mask, nibble_mask)
    row_clk <= (clk & reset_l)
    write_access <= (write_enable & (~rst_tri_en))
    tsa_mem_write_data <= ((mem_read_expr(:tsa_mem, write_row, width: 80) & (~nibble_mask)) | (write_word & nibble_mask))
    dout <= local_dout
    sehold_rd_en <= mux_sehold_rd_ctrl_dout[0]
    sehold_rd_adr <= mux_sehold_rd_ctrl_dout[5..1]
    mux_sehold_rd_ctrl_in0 <= cat(rd_adr, rd_en)
    mux_sehold_rd_ctrl_in1 <= cat(rd_adr_d1, rd_en_d1)
    dff_rd_ctrl_d1_din <= cat(sehold_rd_adr, sehold_rd_en)
    rd_en_d1 <= dff_rd_ctrl_d1_q[0]
    rd_adr_d1 <= dff_rd_ctrl_d1_q[5..1]
    dff_rd_ctrl_d1_si <= lit(0, width: 6)
    sehold_wr_en <= mux_sehold_wr_ctrl_dout[0]
    sehold_wr_adr <= mux_sehold_wr_ctrl_dout[5..1]
    sehold_nib_wr_en <= mux_sehold_wr_ctrl_dout[25..6]
    mux_sehold_wr_ctrl_in0 <= cat(nib_wr_en, wr_adr, wr_en)
    mux_sehold_wr_ctrl_in1 <= cat(nib_wr_en_d1, wr_adr_d1, wr_en_d1)
    dff_wr_ctrl_d1_din <= cat(sehold_nib_wr_en, sehold_wr_adr, sehold_wr_en)
    wr_en_d1 <= dff_wr_ctrl_d1_q[0]
    wr_adr_d1 <= dff_wr_ctrl_d1_q[5..1]
    nib_wr_en_d1 <= dff_wr_ctrl_d1_q[25..6]
    dff_wr_ctrl_d1_si <= lit(0, width: 26)
    sehold_din <= mux_sehold_din_dout
    din_d1 <= dff_din_d1_q
    dff_din_d1_si <= lit(0, width: 80)
    so <= lit(0, width: 1)
  end
end
