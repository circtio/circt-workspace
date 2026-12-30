# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncrd_timeout.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_ncrd_timeout.v:30 (fixed configuration)
class JbiNcrdTimeout < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncrd_timeout"
  end

  output :mout_nack
  output :nack_error_id, width: 4
  output :mout_csr_err_read_to
  input :ncrd_sent
  input :ncrd_id, width: 4
  input :rtn_data_seen
  input :rtn_data_id, width: 4
  input :ncio_mout_nack_pop
  input :csr_jbi_log_enb_read_to
  input :trans_timeout_timeval, width: 32
  input :clk
  input :rst_l

  wire :tick
  wire :no_ncrds_outstanding
  wire :error_found
  wire :error, width: 16
  wire :busy, width: 16
  wire :error_reported, width: 16
  wire :tick_cntr, width: 32
  wire :scrub_id, width: 4
  wire :next_tick_cntr, width: 32
  wire :start, width: 16
  wire :stopnclear, width: 16
  wire :errors_to_report
  wire :next_scrub_id, width: 4
  wire :next_mout_nack
  wire :ncrd_15_busy
  wire :ncrd_15_error
  wire :ncrd_15_start
  wire :ncrd_15_stopnclear
  wire :ncrd_14_busy
  wire :ncrd_14_error
  wire :ncrd_14_start
  wire :ncrd_14_stopnclear
  wire :ncrd_13_busy
  wire :ncrd_13_error
  wire :ncrd_13_start
  wire :ncrd_13_stopnclear
  wire :ncrd_12_busy
  wire :ncrd_12_error
  wire :ncrd_12_start
  wire :ncrd_12_stopnclear
  wire :ncrd_11_busy
  wire :ncrd_11_error
  wire :ncrd_11_start
  wire :ncrd_11_stopnclear
  wire :ncrd_10_busy
  wire :ncrd_10_error
  wire :ncrd_10_start
  wire :ncrd_10_stopnclear
  wire :ncrd_09_busy
  wire :ncrd_09_error
  wire :ncrd_09_start
  wire :ncrd_09_stopnclear
  wire :ncrd_08_busy
  wire :ncrd_08_error
  wire :ncrd_08_start
  wire :ncrd_08_stopnclear
  wire :ncrd_07_busy
  wire :ncrd_07_error
  wire :ncrd_07_start
  wire :ncrd_07_stopnclear
  wire :ncrd_06_busy
  wire :ncrd_06_error
  wire :ncrd_06_start
  wire :ncrd_06_stopnclear
  wire :ncrd_05_busy
  wire :ncrd_05_error
  wire :ncrd_05_start
  wire :ncrd_05_stopnclear
  wire :ncrd_04_busy
  wire :ncrd_04_error
  wire :ncrd_04_start
  wire :ncrd_04_stopnclear
  wire :ncrd_03_busy
  wire :ncrd_03_error
  wire :ncrd_03_start
  wire :ncrd_03_stopnclear
  wire :ncrd_02_busy
  wire :ncrd_02_error
  wire :ncrd_02_start
  wire :ncrd_02_stopnclear
  wire :ncrd_01_busy
  wire :ncrd_01_error
  wire :ncrd_01_start
  wire :ncrd_01_stopnclear
  wire :ncrd_00_busy
  wire :ncrd_00_error
  wire :ncrd_00_start
  wire :ncrd_00_stopnclear

  instance :tick_cntr_reg, DffrlNs224, SIZE: 32
  port :next_tick_cntr => [:tick_cntr_reg, :din]
  port :clk => [:tick_cntr_reg, :clk]
  port :rst_l => [:tick_cntr_reg, :rst_l]
  port [:tick_cntr_reg, :q] => :tick_cntr

  instance :ncrd_15, JbiTimer
  port [:ncrd_15, :busy] => :ncrd_15_busy
  port [:ncrd_15, :error] => :ncrd_15_error
  port :ncrd_15_start => [:ncrd_15, :start]
  port :ncrd_15_stopnclear => [:ncrd_15, :stopnclear]
  port :tick => [:ncrd_15, :tick]
  port :clk => [:ncrd_15, :clk]
  port :rst_l => [:ncrd_15, :rst_l]

  instance :ncrd_14, JbiTimer
  port [:ncrd_14, :busy] => :ncrd_14_busy
  port [:ncrd_14, :error] => :ncrd_14_error
  port :ncrd_14_start => [:ncrd_14, :start]
  port :ncrd_14_stopnclear => [:ncrd_14, :stopnclear]
  port :tick => [:ncrd_14, :tick]
  port :clk => [:ncrd_14, :clk]
  port :rst_l => [:ncrd_14, :rst_l]

  instance :ncrd_13, JbiTimer
  port [:ncrd_13, :busy] => :ncrd_13_busy
  port [:ncrd_13, :error] => :ncrd_13_error
  port :ncrd_13_start => [:ncrd_13, :start]
  port :ncrd_13_stopnclear => [:ncrd_13, :stopnclear]
  port :tick => [:ncrd_13, :tick]
  port :clk => [:ncrd_13, :clk]
  port :rst_l => [:ncrd_13, :rst_l]

  instance :ncrd_12, JbiTimer
  port [:ncrd_12, :busy] => :ncrd_12_busy
  port [:ncrd_12, :error] => :ncrd_12_error
  port :ncrd_12_start => [:ncrd_12, :start]
  port :ncrd_12_stopnclear => [:ncrd_12, :stopnclear]
  port :tick => [:ncrd_12, :tick]
  port :clk => [:ncrd_12, :clk]
  port :rst_l => [:ncrd_12, :rst_l]

  instance :ncrd_11, JbiTimer
  port [:ncrd_11, :busy] => :ncrd_11_busy
  port [:ncrd_11, :error] => :ncrd_11_error
  port :ncrd_11_start => [:ncrd_11, :start]
  port :ncrd_11_stopnclear => [:ncrd_11, :stopnclear]
  port :tick => [:ncrd_11, :tick]
  port :clk => [:ncrd_11, :clk]
  port :rst_l => [:ncrd_11, :rst_l]

  instance :ncrd_10, JbiTimer
  port [:ncrd_10, :busy] => :ncrd_10_busy
  port [:ncrd_10, :error] => :ncrd_10_error
  port :ncrd_10_start => [:ncrd_10, :start]
  port :ncrd_10_stopnclear => [:ncrd_10, :stopnclear]
  port :tick => [:ncrd_10, :tick]
  port :clk => [:ncrd_10, :clk]
  port :rst_l => [:ncrd_10, :rst_l]

  instance :ncrd_09, JbiTimer
  port [:ncrd_09, :busy] => :ncrd_09_busy
  port [:ncrd_09, :error] => :ncrd_09_error
  port :ncrd_09_start => [:ncrd_09, :start]
  port :ncrd_09_stopnclear => [:ncrd_09, :stopnclear]
  port :tick => [:ncrd_09, :tick]
  port :clk => [:ncrd_09, :clk]
  port :rst_l => [:ncrd_09, :rst_l]

  instance :ncrd_08, JbiTimer
  port [:ncrd_08, :busy] => :ncrd_08_busy
  port [:ncrd_08, :error] => :ncrd_08_error
  port :ncrd_08_start => [:ncrd_08, :start]
  port :ncrd_08_stopnclear => [:ncrd_08, :stopnclear]
  port :tick => [:ncrd_08, :tick]
  port :clk => [:ncrd_08, :clk]
  port :rst_l => [:ncrd_08, :rst_l]

  instance :ncrd_07, JbiTimer
  port [:ncrd_07, :busy] => :ncrd_07_busy
  port [:ncrd_07, :error] => :ncrd_07_error
  port :ncrd_07_start => [:ncrd_07, :start]
  port :ncrd_07_stopnclear => [:ncrd_07, :stopnclear]
  port :tick => [:ncrd_07, :tick]
  port :clk => [:ncrd_07, :clk]
  port :rst_l => [:ncrd_07, :rst_l]

  instance :ncrd_06, JbiTimer
  port [:ncrd_06, :busy] => :ncrd_06_busy
  port [:ncrd_06, :error] => :ncrd_06_error
  port :ncrd_06_start => [:ncrd_06, :start]
  port :ncrd_06_stopnclear => [:ncrd_06, :stopnclear]
  port :tick => [:ncrd_06, :tick]
  port :clk => [:ncrd_06, :clk]
  port :rst_l => [:ncrd_06, :rst_l]

  instance :ncrd_05, JbiTimer
  port [:ncrd_05, :busy] => :ncrd_05_busy
  port [:ncrd_05, :error] => :ncrd_05_error
  port :ncrd_05_start => [:ncrd_05, :start]
  port :ncrd_05_stopnclear => [:ncrd_05, :stopnclear]
  port :tick => [:ncrd_05, :tick]
  port :clk => [:ncrd_05, :clk]
  port :rst_l => [:ncrd_05, :rst_l]

  instance :ncrd_04, JbiTimer
  port [:ncrd_04, :busy] => :ncrd_04_busy
  port [:ncrd_04, :error] => :ncrd_04_error
  port :ncrd_04_start => [:ncrd_04, :start]
  port :ncrd_04_stopnclear => [:ncrd_04, :stopnclear]
  port :tick => [:ncrd_04, :tick]
  port :clk => [:ncrd_04, :clk]
  port :rst_l => [:ncrd_04, :rst_l]

  instance :ncrd_03, JbiTimer
  port [:ncrd_03, :busy] => :ncrd_03_busy
  port [:ncrd_03, :error] => :ncrd_03_error
  port :ncrd_03_start => [:ncrd_03, :start]
  port :ncrd_03_stopnclear => [:ncrd_03, :stopnclear]
  port :tick => [:ncrd_03, :tick]
  port :clk => [:ncrd_03, :clk]
  port :rst_l => [:ncrd_03, :rst_l]

  instance :ncrd_02, JbiTimer
  port [:ncrd_02, :busy] => :ncrd_02_busy
  port [:ncrd_02, :error] => :ncrd_02_error
  port :ncrd_02_start => [:ncrd_02, :start]
  port :ncrd_02_stopnclear => [:ncrd_02, :stopnclear]
  port :tick => [:ncrd_02, :tick]
  port :clk => [:ncrd_02, :clk]
  port :rst_l => [:ncrd_02, :rst_l]

  instance :ncrd_01, JbiTimer
  port [:ncrd_01, :busy] => :ncrd_01_busy
  port [:ncrd_01, :error] => :ncrd_01_error
  port :ncrd_01_start => [:ncrd_01, :start]
  port :ncrd_01_stopnclear => [:ncrd_01, :stopnclear]
  port :tick => [:ncrd_01, :tick]
  port :clk => [:ncrd_01, :clk]
  port :rst_l => [:ncrd_01, :rst_l]

  instance :ncrd_00, JbiTimer
  port [:ncrd_00, :busy] => :ncrd_00_busy
  port [:ncrd_00, :error] => :ncrd_00_error
  port :ncrd_00_start => [:ncrd_00, :start]
  port :ncrd_00_stopnclear => [:ncrd_00, :stopnclear]
  port :tick => [:ncrd_00, :tick]
  port :clk => [:ncrd_00, :clk]
  port :rst_l => [:ncrd_00, :rst_l]

  instance :scrub_id_reg, DffrlNs, SIZE: 4
  port :next_scrub_id => [:scrub_id_reg, :din]
  port :clk => [:scrub_id_reg, :clk]
  port :rst_l => [:scrub_id_reg, :rst_l]
  port [:scrub_id_reg, :q] => :scrub_id

  instance :mout_nack_reg, DffNs, SIZE: 1
  port :next_mout_nack => [:mout_nack_reg, :din]
  port :clk => [:mout_nack_reg, :clk]
  port [:mout_nack_reg, :q] => :mout_nack

  behavior do
    next_tick_cntr <= mux((tick | no_ncrds_outstanding), lit(0, width: 32), (tick_cntr + lit(1, width: 32)).resize(32))
    tick <= tick_cntr.uge(trans_timeout_timeval)
    _start_1 = case_expr(ncrd_id, {
      0 => lit(1, width: 16),
      1 => lit(2, width: 16),
      2 => lit(4, width: 16),
      3 => lit(8, width: 16),
      4 => lit(16, width: 16),
      5 => lit(32, width: 16),
      6 => lit(64, width: 16),
      7 => lit(128, width: 16),
      8 => lit(0x100, width: 16),
      9 => lit(0x200, width: 16),
      10 => lit(0x400, width: 16),
      11 => lit(0x800, width: 16),
      12 => lit(0x1000, width: 16),
      13 => lit(0x2000, width: 16),
      14 => lit(0x4000, width: 16),
      15 => lit(0x8000, width: 16)
    }, default: lit(0, width: 16), width: 16)
    start <= (ncrd_sent.replicate(16) & _start_1)
    _stopnclear_2 = case_expr(rtn_data_id, {
      0 => lit(1, width: 16),
      1 => lit(2, width: 16),
      2 => lit(4, width: 16),
      3 => lit(8, width: 16),
      4 => lit(16, width: 16),
      5 => lit(32, width: 16),
      6 => lit(64, width: 16),
      7 => lit(128, width: 16),
      8 => lit(0x100, width: 16),
      9 => lit(0x200, width: 16),
      10 => lit(0x400, width: 16),
      11 => lit(0x800, width: 16),
      12 => lit(0x1000, width: 16),
      13 => lit(0x2000, width: 16),
      14 => lit(0x4000, width: 16),
      15 => lit(0x8000, width: 16)
    }, default: lit(0, width: 16), width: 16)
    stopnclear <= ((rtn_data_seen.replicate(16) & _stopnclear_2) | error_reported)
    no_ncrds_outstanding <= (busy == lit(0, width: 16))
    errors_to_report <= (error != lit(0, width: 16))
    next_scrub_id <= mux((~errors_to_report), lit(0, width: 4), mux(error_found, scrub_id, (scrub_id + lit(1, width: 4)).resize(4)))
    _error_found_3 = case_expr(scrub_id, {
      0 => lit(1, width: 16),
      1 => lit(2, width: 16),
      2 => lit(4, width: 16),
      3 => lit(8, width: 16),
      4 => lit(16, width: 16),
      5 => lit(32, width: 16),
      6 => lit(64, width: 16),
      7 => lit(128, width: 16),
      8 => lit(0x100, width: 16),
      9 => lit(0x200, width: 16),
      10 => lit(0x400, width: 16),
      11 => lit(0x800, width: 16),
      12 => lit(0x1000, width: 16),
      13 => lit(0x2000, width: 16),
      14 => lit(0x4000, width: 16),
      15 => lit(0x8000, width: 16)
    }, default: lit(0, width: 16), width: 16)
    error_found <= reduce_or((_error_found_3 & error))
    next_mout_nack <= (error_found & csr_jbi_log_enb_read_to)
    nack_error_id <= scrub_id
    mout_csr_err_read_to <= ncio_mout_nack_pop
    error_reported <= (ncio_mout_nack_pop.replicate(16) & _error_found_3)
    ncrd_15_start <= start[15]
    ncrd_15_stopnclear <= stopnclear[15]
    ncrd_14_start <= start[14]
    ncrd_14_stopnclear <= stopnclear[14]
    ncrd_13_start <= start[13]
    ncrd_13_stopnclear <= stopnclear[13]
    ncrd_12_start <= start[12]
    ncrd_12_stopnclear <= stopnclear[12]
    ncrd_11_start <= start[11]
    ncrd_11_stopnclear <= stopnclear[11]
    ncrd_10_start <= start[10]
    ncrd_10_stopnclear <= stopnclear[10]
    ncrd_09_start <= start[9]
    ncrd_09_stopnclear <= stopnclear[9]
    ncrd_08_start <= start[8]
    ncrd_08_stopnclear <= stopnclear[8]
    ncrd_07_start <= start[7]
    ncrd_07_stopnclear <= stopnclear[7]
    ncrd_06_start <= start[6]
    ncrd_06_stopnclear <= stopnclear[6]
    ncrd_05_start <= start[5]
    ncrd_05_stopnclear <= stopnclear[5]
    ncrd_04_start <= start[4]
    ncrd_04_stopnclear <= stopnclear[4]
    ncrd_03_start <= start[3]
    ncrd_03_stopnclear <= stopnclear[3]
    ncrd_02_start <= start[2]
    ncrd_02_stopnclear <= stopnclear[2]
    ncrd_01_start <= start[1]
    ncrd_01_stopnclear <= stopnclear[1]
    ncrd_00_start <= start[0]
    ncrd_00_stopnclear <= stopnclear[0]
    busy <= cat(
      ncrd_15_busy, ncrd_14_busy, ncrd_13_busy, ncrd_12_busy, ncrd_11_busy, ncrd_10_busy,
      ncrd_09_busy, ncrd_08_busy, ncrd_07_busy, ncrd_06_busy, ncrd_05_busy, ncrd_04_busy,
      ncrd_03_busy, ncrd_02_busy, ncrd_01_busy, ncrd_00_busy
    )
    error <= cat(
      ncrd_15_error, ncrd_14_error, ncrd_13_error, ncrd_12_error, ncrd_11_error, ncrd_10_error,
      ncrd_09_error, ncrd_08_error, ncrd_07_error, ncrd_06_error, ncrd_05_error, ncrd_04_error,
      ncrd_03_error, ncrd_02_error, ncrd_01_error, ncrd_00_error
    )
  end
end
