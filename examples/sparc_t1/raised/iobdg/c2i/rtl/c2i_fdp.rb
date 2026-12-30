# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: c2i_fdp.v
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

# design/sys/iop/iobdg/c2i/rtl/c2i_fdp.v:42 (fixed configuration)
class C2iFdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "c2i_fdp"
  end

  output :pcx_iob_vld
  output :pcx_iob_req, width: 5
  output :pcx_iob_addr, width: 40
  output :pcx_iob_cputhr, width: 5
  output :int_buf_din_raw, width: 160
  output :tap_mondo_dout_d2_f, width: 64
  output :mondo_data0_din_lo, width: 65
  output :mondo_data0_din_hi, width: 65
  output :mondo_data1_din_lo, width: 65
  output :mondo_data1_din_hi, width: 65
  output :mondo_source_din, width: 5
  output :mondo_busy_din_p1
  output :mondo_busy_din_p2
  output :cpu_buf_din_lo, width: 65
  output :cpu_buf_din_hi, width: 65
  input :cpu_clk
  input :tx_sync
  input :rx_sync
  input :pcx_iob_data_px2, width: 124
  input :io_mondo_data_wr
  input :mondo_data_bypass_d1
  input :mondo_addr_creg_mdata0_dec_d1
  input :mondo_addr_creg_mdata1_dec_d1
  input :mondo_addr_creg_mbusy_dec_d1
  input :cpu_mondo_rd_d1
  input :tap_mondo_rd_d1
  input :cpu_mondo_rd_d2
  input :cpu_mondo_addr_invld_d2
  input :mondo_data_addr_p0_d1, width: 5
  input :io_mondo_data0_din_s, width: 64
  input :io_mondo_data1_din_s, width: 64
  input :io_mondo_source_din_s, width: 5
  input :tap_mondo_din_s, width: 64
  input :mondo_data0_dout_lo, width: 65
  input :mondo_data0_dout_hi, width: 65
  input :mondo_data1_dout_lo, width: 65
  input :mondo_data1_dout_hi, width: 65
  input :mondo_source_dout, width: 5
  input :mondo_busy_dout

  wire :int_buf_din, width: 153
  wire :mondo_data0_din, width: 64
  wire :mondo_data0_dout, width: 64
  wire :mondo_data1_din, width: 64
  wire :mondo_data1_dout, width: 64
  wire :cpu_buf_din, width: 124
  wire :pcx_iob_data, width: 124
  wire :io_mondo_data0_din, width: 64
  wire :io_mondo_data1_din, width: 64
  wire :io_mondo_source_din, width: 5
  wire :tap_mondo_din, width: 64
  wire :mondo_data0_din_d1, width: 64
  wire :mondo_data1_din_d1, width: 64
  wire :mondo_source_din_d1, width: 5
  wire :mondo_data0_dout_byp, width: 64
  wire :mondo_data1_dout_byp, width: 64
  wire :mondo_source_dout_byp, width: 5
  wire :mondo_dout, width: 64
  wire :cpu_mondo_dout_d2, width: 64
  wire :cpu_mondo_cpu_id_d1, width: 3
  wire :cpu_mondo_cpu_id_d2, width: 3
  wire :cpu_mondo_thr_id_d1, width: 2
  wire :cpu_mondo_thr_id_d2, width: 2
  wire :cpu_mondo_pkt_id_d1, width: 2
  wire :cpu_mondo_pkt_id_d2, width: 2
  wire :cpu_mondo_b109_d1
  wire :cpu_mondo_b109_d2
  wire :cpu_mondo_cpu_id_dec_d2, width: 8
  wire :tap_mondo_dout_d2, width: 64
  wire :cpu_mondo_cpu_id_d1_ff_din, width: 3
  wire :cpu_mondo_thr_id_d1_ff_din, width: 2
  wire :cpu_mondo_pkt_id_d1_ff_din, width: 2
  wire :cpu_mondo_b109_d1_ff_din

  instance :pcx_iob_data_ff, DffNs216, SIZE: 124
  port :pcx_iob_data_px2 => [:pcx_iob_data_ff, :din]
  port :cpu_clk => [:pcx_iob_data_ff, :clk]
  port [:pcx_iob_data_ff, :q] => :pcx_iob_data

  instance :io_mondo_data0_din_ff, DffeNs57, SIZE: 64
  port :io_mondo_data0_din_s => [:io_mondo_data0_din_ff, :din]
  port :rx_sync => [:io_mondo_data0_din_ff, :en]
  port :cpu_clk => [:io_mondo_data0_din_ff, :clk]
  port [:io_mondo_data0_din_ff, :q] => :io_mondo_data0_din

  instance :io_mondo_data1_din_ff, DffeNs57, SIZE: 64
  port :io_mondo_data1_din_s => [:io_mondo_data1_din_ff, :din]
  port :rx_sync => [:io_mondo_data1_din_ff, :en]
  port :cpu_clk => [:io_mondo_data1_din_ff, :clk]
  port [:io_mondo_data1_din_ff, :q] => :io_mondo_data1_din

  instance :io_mondo_source_din_ff, DffeNs46, SIZE: 5
  port :io_mondo_source_din_s => [:io_mondo_source_din_ff, :din]
  port :rx_sync => [:io_mondo_source_din_ff, :en]
  port :cpu_clk => [:io_mondo_source_din_ff, :clk]
  port [:io_mondo_source_din_ff, :q] => :io_mondo_source_din

  instance :tap_mondo_din_ff, DffeNs57, SIZE: 64
  port :tap_mondo_din_s => [:tap_mondo_din_ff, :din]
  port :rx_sync => [:tap_mondo_din_ff, :en]
  port :cpu_clk => [:tap_mondo_din_ff, :clk]
  port [:tap_mondo_din_ff, :q] => :tap_mondo_din

  instance :mondo_data0_din_d1_ff, DffNs13, SIZE: 64
  port :mondo_data0_din => [:mondo_data0_din_d1_ff, :din]
  port :cpu_clk => [:mondo_data0_din_d1_ff, :clk]
  port [:mondo_data0_din_d1_ff, :q] => :mondo_data0_din_d1

  instance :mondo_data1_din_d1_ff, DffNs13, SIZE: 64
  port :mondo_data1_din => [:mondo_data1_din_d1_ff, :din]
  port :cpu_clk => [:mondo_data1_din_d1_ff, :clk]
  port [:mondo_data1_din_d1_ff, :q] => :mondo_data1_din_d1

  instance :mondo_source_din_d1_ff, DffNs45, SIZE: 5
  port :mondo_source_din => [:mondo_source_din_d1_ff, :din]
  port :cpu_clk => [:mondo_source_din_d1_ff, :clk]
  port [:mondo_source_din_d1_ff, :q] => :mondo_source_din_d1

  instance :cpu_mondo_dout_d2_ff, DffeNs57, SIZE: 64
  port :mondo_dout => [:cpu_mondo_dout_d2_ff, :din]
  port :cpu_mondo_rd_d1 => [:cpu_mondo_dout_d2_ff, :en]
  port :cpu_clk => [:cpu_mondo_dout_d2_ff, :clk]
  port [:cpu_mondo_dout_d2_ff, :q] => :cpu_mondo_dout_d2

  instance :cpu_mondo_cpu_id_d1_ff, DffNs200, SIZE: 3
  port :cpu_mondo_cpu_id_d1_ff_din => [:cpu_mondo_cpu_id_d1_ff, :din]
  port :cpu_clk => [:cpu_mondo_cpu_id_d1_ff, :clk]
  port [:cpu_mondo_cpu_id_d1_ff, :q] => :cpu_mondo_cpu_id_d1

  instance :cpu_mondo_cpu_id_d2_ff, DffNs200, SIZE: 3
  port :cpu_mondo_cpu_id_d1 => [:cpu_mondo_cpu_id_d2_ff, :din]
  port :cpu_clk => [:cpu_mondo_cpu_id_d2_ff, :clk]
  port [:cpu_mondo_cpu_id_d2_ff, :q] => :cpu_mondo_cpu_id_d2

  instance :cpu_mondo_thr_id_d1_ff, DffNs24, SIZE: 2
  port :cpu_mondo_thr_id_d1_ff_din => [:cpu_mondo_thr_id_d1_ff, :din]
  port :cpu_clk => [:cpu_mondo_thr_id_d1_ff, :clk]
  port [:cpu_mondo_thr_id_d1_ff, :q] => :cpu_mondo_thr_id_d1

  instance :cpu_mondo_thr_id_d2_ff, DffNs24, SIZE: 2
  port :cpu_mondo_thr_id_d1 => [:cpu_mondo_thr_id_d2_ff, :din]
  port :cpu_clk => [:cpu_mondo_thr_id_d2_ff, :clk]
  port [:cpu_mondo_thr_id_d2_ff, :q] => :cpu_mondo_thr_id_d2

  instance :cpu_mondo_pkt_id_d1_ff, DffNs24, SIZE: 2
  port :cpu_mondo_pkt_id_d1_ff_din => [:cpu_mondo_pkt_id_d1_ff, :din]
  port :cpu_clk => [:cpu_mondo_pkt_id_d1_ff, :clk]
  port [:cpu_mondo_pkt_id_d1_ff, :q] => :cpu_mondo_pkt_id_d1

  instance :cpu_mondo_pkt_id_d2_ff, DffNs24, SIZE: 2
  port :cpu_mondo_pkt_id_d1 => [:cpu_mondo_pkt_id_d2_ff, :din]
  port :cpu_clk => [:cpu_mondo_pkt_id_d2_ff, :clk]
  port [:cpu_mondo_pkt_id_d2_ff, :q] => :cpu_mondo_pkt_id_d2

  instance :cpu_mondo_b109_d1_ff, DffNs, SIZE: 1
  port :cpu_mondo_b109_d1_ff_din => [:cpu_mondo_b109_d1_ff, :din]
  port :cpu_clk => [:cpu_mondo_b109_d1_ff, :clk]
  port [:cpu_mondo_b109_d1_ff, :q] => :cpu_mondo_b109_d1

  instance :cpu_mondo_b109_d2_ff, DffNs, SIZE: 1
  port :cpu_mondo_b109_d1 => [:cpu_mondo_b109_d2_ff, :din]
  port :cpu_clk => [:cpu_mondo_b109_d2_ff, :clk]
  port [:cpu_mondo_b109_d2_ff, :q] => :cpu_mondo_b109_d2

  instance :tap_mondo_dout_d2_ff, DffeNs57, SIZE: 64
  port :mondo_dout => [:tap_mondo_dout_d2_ff, :din]
  port :tap_mondo_rd_d1 => [:tap_mondo_dout_d2_ff, :en]
  port :cpu_clk => [:tap_mondo_dout_d2_ff, :clk]
  port [:tap_mondo_dout_d2_ff, :q] => :tap_mondo_dout_d2

  instance :tap_mondo_dout_d2_f_ff, DffeNs57, SIZE: 64
  port :tap_mondo_dout_d2 => [:tap_mondo_dout_d2_f_ff, :din]
  port :tx_sync => [:tap_mondo_dout_d2_f_ff, :en]
  port :cpu_clk => [:tap_mondo_dout_d2_f_ff, :clk]
  port [:tap_mondo_dout_d2_f_ff, :q] => :tap_mondo_dout_d2_f

  behavior do
    int_buf_din_raw <= cat(lit(0, width: 1).replicate(7), int_buf_din)
    mondo_data0_din_lo <= cat(lit(0, width: 1).replicate(1), mondo_data0_din)
    mondo_data0_din_hi <= cat(lit(0, width: 1).replicate(1), mondo_data0_din)
    mondo_data0_dout <= mux(mondo_data_addr_p0_d1[4], mondo_data0_dout_hi[63..0], mondo_data0_dout_lo[63..0])
    mondo_data1_din_lo <= cat(lit(0, width: 1).replicate(1), mondo_data1_din)
    mondo_data1_din_hi <= cat(lit(0, width: 1).replicate(1), mondo_data1_din)
    mondo_data1_dout <= mux(mondo_data_addr_p0_d1[4], mondo_data1_dout_hi[63..0], mondo_data1_dout_lo[63..0])
    cpu_buf_din_lo <= cat(lit(0, width: 1), cpu_buf_din[63..0])
    cpu_buf_din_hi <= cat(lit(0, width: 1).replicate(5), cpu_buf_din[123..64])
    cpu_buf_din <= pcx_iob_data
    pcx_iob_vld <= pcx_iob_data[123]
    pcx_iob_req <= pcx_iob_data[122..118]
    pcx_iob_addr <= pcx_iob_data[103..64]
    pcx_iob_cputhr <= pcx_iob_data[116..112]
    mondo_data0_din <= mux(io_mondo_data_wr, io_mondo_data0_din, tap_mondo_din)
    mondo_data1_din <= mux(io_mondo_data_wr, io_mondo_data1_din, tap_mondo_din)
    mondo_source_din <= mux(io_mondo_data_wr, io_mondo_source_din, tap_mondo_din[4..0])
    mondo_busy_din_p1 <= mux(io_mondo_data_wr, lit(1, width: 1), tap_mondo_din[5])
    mondo_busy_din_p2 <= pcx_iob_data[5]
    mondo_data0_dout_byp <= mux(mondo_data_bypass_d1, mondo_data0_din_d1, mondo_data0_dout)
    mondo_data1_dout_byp <= mux(mondo_data_bypass_d1, mondo_data1_din_d1, mondo_data1_dout)
    mondo_source_dout_byp <= mux(mondo_data_bypass_d1, mondo_source_din_d1, mondo_source_dout)
    _mondo_dout_1 = ((mondo_addr_creg_mdata0_dec_d1.replicate(64) & mondo_data0_dout_byp) | (mondo_addr_creg_mdata1_dec_d1.replicate(64) & mondo_data1_dout_byp))
    _mondo_dout_2 = (mondo_addr_creg_mbusy_dec_d1.replicate(64) & cat(lit(0, width: 58), mondo_busy_dout, mondo_source_dout_byp))
    mondo_dout <= (_mondo_dout_1 | _mondo_dout_2)
    cpu_mondo_cpu_id_dec_d2 <= (lit(1, width: 8) << cpu_mondo_cpu_id_d2)
    _int_buf_din_3 = cat(
      cpu_mondo_cpu_id_dec_d2, lit(1, width: 1), lit(0, width: 4), lit(0, width: 1),
      cpu_mondo_addr_invld_d2, lit(0, width: 1), lit(1, width: 1), cpu_mondo_thr_id_d2,
      lit(0, width: 3), lit(0, width: 3), cpu_mondo_dout_d2, cpu_mondo_dout_d2
    )
    _int_buf_din_4 = cat(
      cpu_mondo_cpu_id_dec_d2, lit(1, width: 1), lit(4, width: 4), lit(0, width: 3), lit(1, width: 1),
      cpu_mondo_thr_id_d2, lit(0, width: 2), cpu_mondo_pkt_id_d2, lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 2), cpu_mondo_b109_d2, lit(0, width: 4), cpu_mondo_cpu_id_d2, lit(0, width: 118)
    )
    int_buf_din <= mux(cpu_mondo_rd_d2, _int_buf_din_3, _int_buf_din_4)
    cpu_mondo_cpu_id_d1_ff_din <= pcx_iob_data[116..114]
    cpu_mondo_thr_id_d1_ff_din <= pcx_iob_data[113..112]
    cpu_mondo_pkt_id_d1_ff_din <= pcx_iob_data[108..107]
    cpu_mondo_b109_d1_ff_din <= pcx_iob_data[109]
  end
end
