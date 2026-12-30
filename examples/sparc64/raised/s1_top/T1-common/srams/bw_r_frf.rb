# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_frf.v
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

# T1-common/srams/bw_r_frf.v:33 (fixed configuration)
class BwRFrf < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_frf"
  end

  output :so
  output :frf_dp_data, width: 78
  input :rclk
  input :si
  input :se
  input :sehold
  input :rst_tri_en
  input :ctl_frf_wen, width: 2
  input :ctl_frf_ren
  input :dp_frf_data, width: 78
  input :ctl_frf_addr, width: 7

  wire :regfile_index, width: 8
  wire :regfile_index_low, width: 8
  wire :regfile_index_high, width: 8
  wire :rst_tri_en_negedge
  wire :read_data, width: 78
  wire :ren_d1
  wire :addr_d1, width: 7
  wire :wen_d1, width: 2
  wire :write_data_d1, width: 78
  wire :sehold_write_data, width: 78
  wire :sehold_cntl_data, width: 10
  wire :cntl_scan_data, width: 10
  wire :write_scan_data_hi, width: 39
  wire :write_scan_data_lo, width: 39
  wire :read_scan_data_hi, width: 39
  wire :read_scan_data_lo, width: 39
  wire :real_se
  wire :regfile_low_write_en
  wire :regfile_low_write_addr, width: 7
  wire :regfile_low_write_data, width: 39
  wire :regfile_high_write_en
  wire :regfile_high_write_addr, width: 7
  wire :regfile_high_write_data, width: 39
  wire :rclk_n
  wire :datain_dff1_din, width: 39
  wire :datain_dff1_q, width: 39
  wire :datain_dff1_si, width: 39
  wire :datain_dff1_so, width: 39
  wire :datain_dff2_din, width: 39
  wire :datain_dff2_q, width: 39
  wire :datain_dff2_so, width: 39
  wire :controlin_dff_q, width: 10
  wire :controlin_dff_si, width: 10
  wire :controlin_dff_so, width: 10
  wire :dataout_dff1_din, width: 39
  wire :dataout_dff1_q, width: 39
  wire :dataout_dff1_so, width: 39
  wire :dataout_dff2_din, width: 39
  wire :dataout_dff2_q, width: 39
  wire :dataout_dff2_si, width: 39
  wire :dataout_dff2_so, width: 39

  memory :regfile_high, depth: 128, width: 39
  memory :regfile_low, depth: 128, width: 39
  sync_write :regfile_low, clock: :rclk, enable: :regfile_low_write_en,
             addr: :regfile_low_write_addr, data: :regfile_low_write_data
  sync_write :regfile_high, clock: :rclk, enable: :regfile_high_write_en,
             addr: :regfile_high_write_addr, data: :regfile_high_write_data

  instance :datain_dff1, DffS39, SIZE: 39
  port :datain_dff1_din => [:datain_dff1, :din]
  port :rclk => [:datain_dff1, :clk]
  port [:datain_dff1, :q] => :datain_dff1_q
  port :real_se => [:datain_dff1, :se]
  port :datain_dff1_si => [:datain_dff1, :si]
  port [:datain_dff1, :so] => :datain_dff1_so

  instance :datain_dff2, DffS39, SIZE: 39
  port :datain_dff2_din => [:datain_dff2, :din]
  port :rclk => [:datain_dff2, :clk]
  port [:datain_dff2, :q] => :datain_dff2_q
  port :real_se => [:datain_dff2, :se]
  port :write_scan_data_hi => [:datain_dff2, :si]
  port [:datain_dff2, :so] => :datain_dff2_so

  instance :controlin_dff, DffS67, SIZE: 10
  port :sehold_cntl_data => [:controlin_dff, :din]
  port :rclk => [:controlin_dff, :clk]
  port [:controlin_dff, :q] => :controlin_dff_q
  port :real_se => [:controlin_dff, :se]
  port :controlin_dff_si => [:controlin_dff, :si]
  port [:controlin_dff, :so] => :controlin_dff_so

  instance :dataout_dff1, DffS39, SIZE: 39
  port :dataout_dff1_din => [:dataout_dff1, :din]
  port :rclk => [:dataout_dff1, :clk]
  port [:dataout_dff1, :q] => :dataout_dff1_q
  port :real_se => [:dataout_dff1, :se]
  port :read_scan_data_lo => [:dataout_dff1, :si]
  port [:dataout_dff1, :so] => :dataout_dff1_so

  instance :dataout_dff2, DffS39, SIZE: 39
  port :dataout_dff2_din => [:dataout_dff2, :din]
  port :rclk => [:dataout_dff2, :clk]
  port [:dataout_dff2, :q] => :dataout_dff2_q
  port :real_se => [:dataout_dff2, :se]
  port :dataout_dff2_si => [:dataout_dff2, :si]
  port [:dataout_dff2, :so] => :dataout_dff2_so

  sequential clock: :rclk_n do
    rst_tri_en_negedge <= rst_tri_en
  end

  behavior do
    real_se <= (se & (~sehold))
    regfile_index <= cat(ctl_frf_addr, lit(0, width: 1))
    regfile_index_low <= cat(addr_d1, lit(0, width: 1))
    regfile_index_high <= cat(addr_d1, lit(1, width: 1))
    sehold_write_data <= mux(sehold, write_data_d1, dp_frf_data)
    sehold_cntl_data <= mux(sehold, cat(addr_d1, wen_d1, ren_d1), cat(ctl_frf_addr, ctl_frf_wen, ctl_frf_ren))
    _read_data_1 = cat(
      mem_read_expr(:regfile_high, regfile_index_high[7..1], width: 39),
      mem_read_expr(:regfile_low, regfile_index_low[7..1], width: 39)
    )
    read_data <= mux((~ren_d1), lit(0, width: 78), mux((wen_d1[1] | wen_d1[0]), lit(0, width: 78), _read_data_1))
    so <= read_scan_data_hi[38]
    regfile_low_write_en <= ((wen_d1[0] & (~ren_d1)) & (~rst_tri_en_negedge))
    regfile_low_write_addr <= regfile_index_low[7..1]
    regfile_low_write_data <= datain_dff2_q
    regfile_high_write_en <= ((wen_d1[1] & (~ren_d1)) & (~rst_tri_en_negedge))
    regfile_high_write_addr <= regfile_index_high[7..1]
    regfile_high_write_data <= datain_dff1_q
    rclk_n <= (~rclk)
    datain_dff1_din <= sehold_write_data[77..39]
    datain_dff1_si <= cat(cntl_scan_data[0], write_scan_data_lo[38..1])
    write_scan_data_hi <= datain_dff1_so
    datain_dff2_din <= sehold_write_data[38..0]
    write_scan_data_lo <= datain_dff2_so
    ren_d1 <= controlin_dff_q[0]
    wen_d1 <= controlin_dff_q[2..1]
    addr_d1 <= controlin_dff_q[9..3]
    controlin_dff_si <= cat(si, cntl_scan_data[9..1])
    cntl_scan_data <= controlin_dff_so
    dataout_dff1_din <= read_data[77..39]
    read_scan_data_hi <= dataout_dff1_so
    dataout_dff2_din <= read_data[38..0]
    dataout_dff2_si <= cat(read_scan_data_hi[37..0], write_scan_data_lo[0])
    read_scan_data_lo <= dataout_dff2_so
    write_data_d1 <= cat(datain_dff1_q, datain_dff2_q)
    frf_dp_data <= cat(dataout_dff1_q, dataout_dff2_q)
  end
end
