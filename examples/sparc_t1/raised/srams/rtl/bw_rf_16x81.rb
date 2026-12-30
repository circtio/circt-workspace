# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_rf_16x81.v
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

# design/sys/iop/srams/rtl/bw_rf_16x81.v:22 (fixed configuration)
class BwRf16x81 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_rf_16x81"
  end

  input :rd_clk
  input :wr_clk
  input :csn_rd
  input :csn_wr
  input :hold
  input :testmux_sel
  input :scan_en
  input :margin, width: 5
  input :rd_a, width: 4
  input :wr_a, width: 4
  input :di, width: 81
  input :si
  output :so
  output :listen_out, width: 81
  output :sun_do, width: 81

  wire :array_out, width: 81
  wire :array_out_latch, width: 81
  wire :rd_a_ff, width: 4
  wire :rd_a_ff_so, width: 4
  wire :rd_a_ff_si, width: 4
  wire :wr_a_ff, width: 4
  wire :wr_a_ff_so, width: 4
  wire :wr_a_ff_si, width: 4
  wire :di_ff, width: 81
  wire :di_ff_so, width: 81
  wire :di_ff_si, width: 81
  wire :listen_out_so, width: 81
  wire :listen_out_si, width: 81
  wire :csn_rd_ff
  wire :csn_rd_ff_si
  wire :csn_rd_ff_so
  wire :csn_wr_ff
  wire :csn_wr_ff_si
  wire :csn_wr_ff_so
  wire :di_ff_latch_so
  wire :rd_ssclk
  wire :rd_local_clk
  wire :rd_smclk
  wire :wr_ssclk
  wire :wr_local_clk
  wire :wr_smclk
  wire :csn_rd_ff_inst_mdata
  wire :csn_rd_ff_inst_smin
  wire :csn_rd_ff_scan_out
  wire :rd_a_ff_inst_mdata, width: 4
  wire :rd_a_ff_inst_smin, width: 4
  wire :rd_a_ff_scan_out, width: 4
  wire :csn_wr_ff_inst_mdata
  wire :csn_wr_ff_inst_smin
  wire :wr_a_ff_inst_mdata, width: 4
  wire :wr_a_ff_inst_smin, width: 4
  wire :di_ff_inst_mdata, width: 81
  wire :di_ff_inst_smin, width: 81
  wire :wr_enable_l
  wire :rd_enable_l
  wire :listen_out_ff_inst_mdata, width: 81
  wire :listen_out_ff_inst_smin, width: 81
  wire :wr_ssclk_n
  wire :memarray_write_en

  memory :memarray, depth: 16, width: 81
  sync_write :memarray, clock: :wr_ssclk_n, enable: :memarray_write_en,
             addr: :wr_a_ff, data: :di_ff

  sequential clock: :rd_ssclk do
    csn_rd_ff_scan_out <= csn_rd_ff_inst_mdata
  end

  sequential clock: :rd_ssclk do
    rd_a_ff_scan_out <= rd_a_ff_inst_mdata
  end

  sequential clock: :wr_ssclk do
    csn_wr_ff <= csn_wr_ff_inst_mdata
  end

  sequential clock: :wr_ssclk do
    wr_a_ff <= wr_a_ff_inst_mdata
  end

  sequential clock: :wr_ssclk do
    di_ff <= di_ff_inst_mdata
  end

  sequential clock: :rd_ssclk do
    array_out <= mux((csn_rd_ff_inst_mdata | scan_en), lit(0x1ffffffffffffffffffff, width: 81), mem_read_expr(:memarray, rd_a_ff_inst_mdata, width: 81))
  end

  sequential clock: :rd_ssclk do
    listen_out <= listen_out_ff_inst_mdata
  end

  behavior do
    wr_a_ff_si <= cat(si, wr_a_ff_so[3..1])
    csn_wr_ff_si <= wr_a_ff_so[0]
    di_ff_si <= cat(csn_wr_ff_so, di_ff_so[80..1])
    listen_out_si <= cat(listen_out_so[79..0], di_ff_latch_so)
    csn_rd_ff_si <= listen_out_so[80]
    rd_a_ff_si <= cat(rd_a_ff_so[2..0], csn_rd_ff_so)
    so <= rd_a_ff_so[3]
    rd_ssclk <= rd_clk
    rd_local_clk <= ((rd_ssclk | scan_en) | hold)
    rd_smclk <= (rd_ssclk | (~(scan_en | hold)))
    wr_ssclk <= wr_clk
    wr_local_clk <= ((wr_ssclk | scan_en) | hold)
    wr_smclk <= (wr_ssclk | (~(scan_en | hold)))
    csn_rd_ff_inst_smin <= mux(hold, csn_rd_ff_scan_out, csn_rd_ff_si)
    csn_rd_ff_inst_mdata <= mux((~rd_smclk), csn_rd_ff_inst_smin, mux((~rd_local_clk), csn_rd, csn_rd_ff_inst_mdata))
    csn_rd_ff <= mux(rd_local_clk, csn_rd_ff_inst_mdata, csn_rd_ff)
    csn_rd_ff_so <= csn_rd_ff_scan_out
    rd_a_ff_inst_smin <= mux(hold, rd_a_ff_scan_out, rd_a_ff_si)
    rd_a_ff_inst_mdata <= mux((~rd_smclk), rd_a_ff_inst_smin, mux((~rd_local_clk), rd_a, rd_a_ff_inst_mdata))
    rd_a_ff <= mux(rd_local_clk, rd_a_ff_inst_mdata, rd_a_ff)
    rd_a_ff_so <= rd_a_ff_scan_out
    csn_wr_ff_inst_smin <= mux(hold, csn_wr_ff, csn_wr_ff_si)
    csn_wr_ff_inst_mdata <= mux((~wr_smclk), csn_wr_ff_inst_smin, mux((~wr_local_clk), csn_wr, csn_wr_ff_inst_mdata))
    csn_wr_ff_so <= csn_wr_ff
    wr_a_ff_inst_smin <= mux(hold, wr_a_ff, wr_a_ff_si)
    wr_a_ff_inst_mdata <= mux((~wr_smclk), wr_a_ff_inst_smin, mux((~wr_local_clk), wr_a, wr_a_ff_inst_mdata))
    wr_a_ff_so <= wr_a_ff
    di_ff_inst_smin <= mux(hold, di_ff, di_ff_si)
    di_ff_inst_mdata <= mux((~wr_smclk), di_ff_inst_smin, mux((~wr_local_clk), di, di_ff_inst_mdata))
    di_ff_so <= di_ff
    wr_enable_l <= (csn_wr_ff | scan_en)
    rd_enable_l <= (csn_rd_ff | scan_en)
    wr_ssclk_n <= (~wr_ssclk)
    memarray_write_en <= (~wr_enable_l)
    array_out_latch <= mux(rd_ssclk, array_out, array_out_latch)
    di_ff_latch_so <= mux((~wr_ssclk), di_ff_so[0], di_ff_latch_so)
    sun_do <= mux(testmux_sel, di_ff, array_out_latch)
    listen_out_ff_inst_smin <= mux(hold, sun_do, listen_out_si)
    listen_out_ff_inst_mdata <= mux((~rd_smclk), listen_out_ff_inst_smin, mux((~rd_local_clk), sun_do, listen_out_ff_inst_mdata))
    listen_out_so <= listen_out
  end
end
