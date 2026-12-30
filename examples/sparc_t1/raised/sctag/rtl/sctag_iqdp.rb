# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_iqdp.v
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

# design/sys/iop/sctag/rtl/sctag_iqdp.v:21 (fixed configuration)
class SctagIqdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_iqdp"
  end

  output :so
  output :iq_arbdp_data_px2, width: 64
  output :iq_arbdp_addr_px2, width: 40
  output :iq_arbdp_inst_px2, width: 19
  output :iq_arbctl_atm_px2
  output :iq_arbctl_csr_px2
  output :iq_arbctl_st_px2
  output :iq_arbctl_vbit_px2
  output :iqdp_iqarray_data_in, width: 125
  input :rclk
  input :se
  input :si
  input :pcx_sctag_data_px2, width: 124
  input :pcx_sctag_atm_px2_p
  input :iq_array_rd_data_c1, width: 125
  input :iqctl_sel_pcx
  input :iqctl_sel_c1
  input :iqctl_hold_rd
  input :sel_c1reg_over_iqarray

  wire :en_clk
  wire :pcx_sctag_data_c1, width: 125
  wire :tmp_iq_array_rd_data_c1, width: 125
  wire :iq_array_rd_data_c2, width: 125
  wire :mux_c1c2_rd_data, width: 125
  wire :inst, width: 125
  wire :ff_pcx_sctag_data_c1_din, width: 125
  wire :ff_pcx_sctag_data_c1_q, width: 125
  wire :ff_pcx_sctag_data_c1_si, width: 125
  wire :clk_buf0_tmb_l
  wire :mux_iq_array_rd_data_c1_dout, width: 125
  wire :mux_iq_array_rd_data_c1_sel0
  wire :ff_iq_array_rd_data_c2_q, width: 125
  wire :ff_iq_array_rd_data_c2_si, width: 125
  wire :u_mux_c1c2_rd_data_dout, width: 125
  wire :u_mux_c1c2_rd_data_sel1
  wire :mux_inst_dout, width: 125
  wire :mux_inst_in0, width: 125
  wire :mux_inst_sel1

  instance :ff_pcx_sctag_data_c1, DffS135, SIZE: 125
  port :ff_pcx_sctag_data_c1_din => [:ff_pcx_sctag_data_c1, :din]
  port :rclk => [:ff_pcx_sctag_data_c1, :clk]
  port [:ff_pcx_sctag_data_c1, :q] => :ff_pcx_sctag_data_c1_q
  port :se => [:ff_pcx_sctag_data_c1, :se]
  port :ff_pcx_sctag_data_c1_si => [:ff_pcx_sctag_data_c1, :si]

  instance :clk_buf0, ClkenBuf
  port [:clk_buf0, :clk] => :en_clk
  port :rclk => [:clk_buf0, :rclk]
  port :iqctl_hold_rd => [:clk_buf0, :enb_l]
  port :clk_buf0_tmb_l => [:clk_buf0, :tmb_l]

  instance :mux_iq_array_rd_data_c1, Mux2ds136, SIZE: 125
  port [:mux_iq_array_rd_data_c1, :dout] => :mux_iq_array_rd_data_c1_dout
  port :iq_array_rd_data_c1 => [:mux_iq_array_rd_data_c1, :in0]
  port :pcx_sctag_data_c1 => [:mux_iq_array_rd_data_c1, :in1]
  port :mux_iq_array_rd_data_c1_sel0 => [:mux_iq_array_rd_data_c1, :sel0]
  port :sel_c1reg_over_iqarray => [:mux_iq_array_rd_data_c1, :sel1]

  instance :ff_iq_array_rd_data_c2, DffS135, SIZE: 125
  port :tmp_iq_array_rd_data_c1 => [:ff_iq_array_rd_data_c2, :din]
  port :en_clk => [:ff_iq_array_rd_data_c2, :clk]
  port [:ff_iq_array_rd_data_c2, :q] => :ff_iq_array_rd_data_c2_q
  port :se => [:ff_iq_array_rd_data_c2, :se]
  port :ff_iq_array_rd_data_c2_si => [:ff_iq_array_rd_data_c2, :si]

  instance :u_mux_c1c2_rd_data, Mux2ds136, SIZE: 125
  port [:u_mux_c1c2_rd_data, :dout] => :u_mux_c1c2_rd_data_dout
  port :pcx_sctag_data_c1 => [:u_mux_c1c2_rd_data, :in0]
  port :iq_array_rd_data_c2 => [:u_mux_c1c2_rd_data, :in1]
  port :iqctl_sel_c1 => [:u_mux_c1c2_rd_data, :sel0]
  port :u_mux_c1c2_rd_data_sel1 => [:u_mux_c1c2_rd_data, :sel1]

  instance :mux_inst, Mux2ds136, SIZE: 125
  port [:mux_inst, :dout] => :mux_inst_dout
  port :mux_inst_in0 => [:mux_inst, :in0]
  port :mux_c1c2_rd_data => [:mux_inst, :in1]
  port :iqctl_sel_pcx => [:mux_inst, :sel0]
  port :mux_inst_sel1 => [:mux_inst, :sel1]

  behavior do
    iqdp_iqarray_data_in <= cat(pcx_sctag_atm_px2_p, pcx_sctag_data_px2)
    iq_arbdp_data_px2 <= inst[63..0]
    iq_arbdp_addr_px2 <= inst[103..64]
    iq_arbdp_inst_px2 <= inst[122..104]
    iq_arbctl_vbit_px2 <= inst[123]
    iq_arbctl_atm_px2 <= inst[124]
    iq_arbctl_csr_px2 <= ((inst[103..101] == lit(5, width: 3)) & (inst[99] == lit(1, width: 1)))
    iq_arbctl_st_px2 <= ((inst[122..118] == lit(1, width: 5)) | ((inst[122..118] == lit(13, width: 5)) & (~inst[117])))
    ff_pcx_sctag_data_c1_din <= cat(pcx_sctag_atm_px2_p, pcx_sctag_data_px2)
    pcx_sctag_data_c1 <= ff_pcx_sctag_data_c1_q
    ff_pcx_sctag_data_c1_si <= lit(0, width: 125)
    clk_buf0_tmb_l <= (~se)
    tmp_iq_array_rd_data_c1 <= mux_iq_array_rd_data_c1_dout
    mux_iq_array_rd_data_c1_sel0 <= (~sel_c1reg_over_iqarray)
    iq_array_rd_data_c2 <= ff_iq_array_rd_data_c2_q
    ff_iq_array_rd_data_c2_si <= lit(0, width: 125)
    mux_c1c2_rd_data <= u_mux_c1c2_rd_data_dout
    u_mux_c1c2_rd_data_sel1 <= (~iqctl_sel_c1)
    inst <= mux_inst_dout
    mux_inst_in0 <= cat(pcx_sctag_atm_px2_p, pcx_sctag_data_px2)
    mux_inst_sel1 <= (~iqctl_sel_pcx)
    so <= lit(0, width: 1)
  end
end
