# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# //////////////////////////////////////////////////////////////////////////////////
# // Company:  (C) Athree, 2009
# // Engineer: Dmitry Rozhdestvenskiy
# // Email dmitry.rozhdestvenskiy@srisc.com dmitryr@a3.spb.ru divx4log@narod.ru
# //
# // Design Name:    SPARC SoC single-core top level for Altera StratixIV devkit
# // Module Name:    W1
# // Project Name:   SPARC SoC single-core
# //
# // LICENSE:
# // This is a Free Hardware Design; you can redistribute it and/or
# // modify it under the terms of the GNU General Public License
# // version 2 as published by the Free Software Foundation.
# // The above named program is distributed in the hope that it will
# // be useful, but WITHOUT ANY WARRANTY; without even the implied
# // warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
# // See the GNU General Public License for more details.
# //
# //////////////////////////////////////////////////////////////////////////////////

# Top/W1.v:22 (fixed configuration)
class W1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "W1"
  end

  input :wb_clk_i
  input :wb_rst_i
  input :eth_irq
  input :m1_dat_i, width: 64
  output :m1_dat_o, width: 64
  input :m1_adr_i, width: 64
  input :m1_sel_i, width: 8
  input :m1_we_i
  input :m1_cyc_i
  input :m1_stb_i
  output :m1_ack_o
  output :m1_err_o
  output :m1_rty_o
  input :m1_cab_i
  input :s0_dat_i, width: 64
  output :s0_dat_o, width: 64
  output :s0_adr_o, width: 64
  output :s0_sel_o, width: 8
  output :s0_we_o
  output :s0_cyc_o
  output :s0_stb_o
  input :s0_ack_i
  input :s1_dat_i, width: 64
  output :s1_dat_o, width: 64
  output :s1_adr_o, width: 64
  output :s1_sel_o, width: 8
  output :s1_we_o
  output :s1_cyc_o
  output :s1_stb_o
  input :s1_ack_i
  input :s1_err_i
  input :s1_rty_i
  output :s1_cab_o
  input :s2_dat_i, width: 64
  output :s2_dat_o, width: 64
  output :s2_adr_o, width: 64
  output :s2_sel_o, width: 8
  output :s2_we_o
  output :s2_cyc_o
  output :s2_stb_o
  input :s2_ack_i
  input :s2_err_i
  input :s2_rty_i
  output :s2_cab_o
  input :s3_dat_i, width: 64
  output :s3_dat_o, width: 64
  output :s3_adr_o, width: 64
  output :s3_sel_o, width: 8
  output :s3_we_o
  output :s3_cyc_o
  output :s3_stb_o
  input :s3_ack_i
  input :s3_err_i
  input :s3_rty_i
  output :s3_cab_o
  input :s4_dat_i, width: 64
  output :s4_dat_o, width: 64
  output :s4_adr_o, width: 64
  output :s4_sel_o, width: 8
  output :s4_we_o
  output :s4_cyc_o
  output :s4_stb_o
  input :s4_ack_i
  input :s4_err_i
  input :s4_rty_i
  output :s4_cab_o

  wire :m0_dat_i, width: 64
  wire :m0_dat_o, width: 64
  wire :m0_adr_i, width: 64
  wire :m0_sel_i, width: 8
  wire :m0_we_i
  wire :m0_cyc_i
  wire :m0_stb_i
  wire :m0_ack_o
  wire :wishbone_m0_cab_i
  wire :wishbone_m2_dat_i, width: 64
  wire :wishbone_m2_adr_i, width: 64
  wire :wishbone_m2_sel_i, width: 8
  wire :wishbone_m2_we_i
  wire :wishbone_m2_cyc_i
  wire :wishbone_m2_stb_i
  wire :wishbone_m2_cab_i
  wire :wishbone_m3_dat_i, width: 64
  wire :wishbone_m3_adr_i, width: 64
  wire :wishbone_m3_sel_i, width: 8
  wire :wishbone_m3_we_i
  wire :wishbone_m3_cyc_i
  wire :wishbone_m3_stb_i
  wire :wishbone_m3_cab_i
  wire :wishbone_m4_dat_i, width: 64
  wire :wishbone_m4_adr_i, width: 64
  wire :wishbone_m4_sel_i, width: 8
  wire :wishbone_m4_we_i
  wire :wishbone_m4_cyc_i
  wire :wishbone_m4_stb_i
  wire :wishbone_m4_cab_i
  wire :wishbone_m5_dat_i, width: 64
  wire :wishbone_m5_adr_i, width: 64
  wire :wishbone_m5_sel_i, width: 8
  wire :wishbone_m5_we_i
  wire :wishbone_m5_cyc_i
  wire :wishbone_m5_stb_i
  wire :wishbone_m5_cab_i
  wire :wishbone_m6_dat_i, width: 64
  wire :wishbone_m6_adr_i, width: 64
  wire :wishbone_m6_sel_i, width: 8
  wire :wishbone_m6_we_i
  wire :wishbone_m6_cyc_i
  wire :wishbone_m6_stb_i
  wire :wishbone_m6_cab_i
  wire :wishbone_m7_dat_i, width: 64
  wire :wishbone_m7_adr_i, width: 64
  wire :wishbone_m7_sel_i, width: 8
  wire :wishbone_m7_we_i
  wire :wishbone_m7_cyc_i
  wire :wishbone_m7_stb_i
  wire :wishbone_m7_cab_i
  wire :wishbone_s0_err_i
  wire :wishbone_s0_rty_i
  wire :wishbone_s3_dat_i, width: 64
  wire :wishbone_s5_dat_i, width: 64
  wire :wishbone_s5_ack_i
  wire :wishbone_s5_err_i
  wire :wishbone_s5_rty_i
  wire :wishbone_s6_dat_i, width: 64
  wire :wishbone_s6_ack_i
  wire :wishbone_s6_err_i
  wire :wishbone_s6_rty_i
  wire :wishbone_s7_dat_i, width: 64
  wire :wishbone_s7_ack_i
  wire :wishbone_s7_err_i
  wire :wishbone_s7_rty_i

  instance :wishbone, WbConbusTop
  port :wb_clk_i => [:wishbone, :clk_i]
  port :wb_rst_i => [:wishbone, :rst_i]
  port :m0_dat_i => [:wishbone, :m0_dat_i]
  port [:wishbone, :m0_dat_o] => :m0_dat_o
  port :m0_adr_i => [:wishbone, :m0_adr_i]
  port :m0_sel_i => [:wishbone, :m0_sel_i]
  port :m0_we_i => [:wishbone, :m0_we_i]
  port :m0_cyc_i => [:wishbone, :m0_cyc_i]
  port :m0_stb_i => [:wishbone, :m0_stb_i]
  port [:wishbone, :m0_ack_o] => :m0_ack_o
  port :wishbone_m0_cab_i => [:wishbone, :m0_cab_i]
  port :m1_dat_i => [:wishbone, :m1_dat_i]
  port [:wishbone, :m1_dat_o] => :m1_dat_o
  port :m1_adr_i => [:wishbone, :m1_adr_i]
  port :m1_sel_i => [:wishbone, :m1_sel_i]
  port :m1_we_i => [:wishbone, :m1_we_i]
  port :m1_cyc_i => [:wishbone, :m1_cyc_i]
  port :m1_stb_i => [:wishbone, :m1_stb_i]
  port [:wishbone, :m1_ack_o] => :m1_ack_o
  port [:wishbone, :m1_err_o] => :m1_err_o
  port [:wishbone, :m1_rty_o] => :m1_rty_o
  port :m1_cab_i => [:wishbone, :m1_cab_i]
  port :wishbone_m2_dat_i => [:wishbone, :m2_dat_i]
  port :wishbone_m2_adr_i => [:wishbone, :m2_adr_i]
  port :wishbone_m2_sel_i => [:wishbone, :m2_sel_i]
  port :wishbone_m2_we_i => [:wishbone, :m2_we_i]
  port :wishbone_m2_cyc_i => [:wishbone, :m2_cyc_i]
  port :wishbone_m2_stb_i => [:wishbone, :m2_stb_i]
  port :wishbone_m2_cab_i => [:wishbone, :m2_cab_i]
  port :wishbone_m3_dat_i => [:wishbone, :m3_dat_i]
  port :wishbone_m3_adr_i => [:wishbone, :m3_adr_i]
  port :wishbone_m3_sel_i => [:wishbone, :m3_sel_i]
  port :wishbone_m3_we_i => [:wishbone, :m3_we_i]
  port :wishbone_m3_cyc_i => [:wishbone, :m3_cyc_i]
  port :wishbone_m3_stb_i => [:wishbone, :m3_stb_i]
  port :wishbone_m3_cab_i => [:wishbone, :m3_cab_i]
  port :wishbone_m4_dat_i => [:wishbone, :m4_dat_i]
  port :wishbone_m4_adr_i => [:wishbone, :m4_adr_i]
  port :wishbone_m4_sel_i => [:wishbone, :m4_sel_i]
  port :wishbone_m4_we_i => [:wishbone, :m4_we_i]
  port :wishbone_m4_cyc_i => [:wishbone, :m4_cyc_i]
  port :wishbone_m4_stb_i => [:wishbone, :m4_stb_i]
  port :wishbone_m4_cab_i => [:wishbone, :m4_cab_i]
  port :wishbone_m5_dat_i => [:wishbone, :m5_dat_i]
  port :wishbone_m5_adr_i => [:wishbone, :m5_adr_i]
  port :wishbone_m5_sel_i => [:wishbone, :m5_sel_i]
  port :wishbone_m5_we_i => [:wishbone, :m5_we_i]
  port :wishbone_m5_cyc_i => [:wishbone, :m5_cyc_i]
  port :wishbone_m5_stb_i => [:wishbone, :m5_stb_i]
  port :wishbone_m5_cab_i => [:wishbone, :m5_cab_i]
  port :wishbone_m6_dat_i => [:wishbone, :m6_dat_i]
  port :wishbone_m6_adr_i => [:wishbone, :m6_adr_i]
  port :wishbone_m6_sel_i => [:wishbone, :m6_sel_i]
  port :wishbone_m6_we_i => [:wishbone, :m6_we_i]
  port :wishbone_m6_cyc_i => [:wishbone, :m6_cyc_i]
  port :wishbone_m6_stb_i => [:wishbone, :m6_stb_i]
  port :wishbone_m6_cab_i => [:wishbone, :m6_cab_i]
  port :wishbone_m7_dat_i => [:wishbone, :m7_dat_i]
  port :wishbone_m7_adr_i => [:wishbone, :m7_adr_i]
  port :wishbone_m7_sel_i => [:wishbone, :m7_sel_i]
  port :wishbone_m7_we_i => [:wishbone, :m7_we_i]
  port :wishbone_m7_cyc_i => [:wishbone, :m7_cyc_i]
  port :wishbone_m7_stb_i => [:wishbone, :m7_stb_i]
  port :wishbone_m7_cab_i => [:wishbone, :m7_cab_i]
  port :s0_dat_i => [:wishbone, :s0_dat_i]
  port [:wishbone, :s0_dat_o] => :s0_dat_o
  port [:wishbone, :s0_adr_o] => :s0_adr_o
  port [:wishbone, :s0_sel_o] => :s0_sel_o
  port [:wishbone, :s0_we_o] => :s0_we_o
  port [:wishbone, :s0_cyc_o] => :s0_cyc_o
  port [:wishbone, :s0_stb_o] => :s0_stb_o
  port :s0_ack_i => [:wishbone, :s0_ack_i]
  port :wishbone_s0_err_i => [:wishbone, :s0_err_i]
  port :wishbone_s0_rty_i => [:wishbone, :s0_rty_i]
  port :s1_dat_i => [:wishbone, :s1_dat_i]
  port [:wishbone, :s1_dat_o] => :s1_dat_o
  port [:wishbone, :s1_adr_o] => :s1_adr_o
  port [:wishbone, :s1_sel_o] => :s1_sel_o
  port [:wishbone, :s1_we_o] => :s1_we_o
  port [:wishbone, :s1_cyc_o] => :s1_cyc_o
  port [:wishbone, :s1_stb_o] => :s1_stb_o
  port :s1_ack_i => [:wishbone, :s1_ack_i]
  port :s1_err_i => [:wishbone, :s1_err_i]
  port :s1_rty_i => [:wishbone, :s1_rty_i]
  port [:wishbone, :s1_cab_o] => :s1_cab_o
  port :s2_dat_i => [:wishbone, :s2_dat_i]
  port [:wishbone, :s2_dat_o] => :s2_dat_o
  port [:wishbone, :s2_adr_o] => :s2_adr_o
  port [:wishbone, :s2_sel_o] => :s2_sel_o
  port [:wishbone, :s2_we_o] => :s2_we_o
  port [:wishbone, :s2_cyc_o] => :s2_cyc_o
  port [:wishbone, :s2_stb_o] => :s2_stb_o
  port :s2_ack_i => [:wishbone, :s2_ack_i]
  port :s2_err_i => [:wishbone, :s2_err_i]
  port :s2_rty_i => [:wishbone, :s2_rty_i]
  port [:wishbone, :s2_cab_o] => :s2_cab_o
  port :wishbone_s3_dat_i => [:wishbone, :s3_dat_i]
  port [:wishbone, :s3_dat_o] => :s3_dat_o
  port [:wishbone, :s3_adr_o] => :s3_adr_o
  port [:wishbone, :s3_sel_o] => :s3_sel_o
  port [:wishbone, :s3_we_o] => :s3_we_o
  port [:wishbone, :s3_cyc_o] => :s3_cyc_o
  port [:wishbone, :s3_stb_o] => :s3_stb_o
  port :s3_ack_i => [:wishbone, :s3_ack_i]
  port :s3_err_i => [:wishbone, :s3_err_i]
  port :s3_rty_i => [:wishbone, :s3_rty_i]
  port [:wishbone, :s3_cab_o] => :s3_cab_o
  port :s4_dat_i => [:wishbone, :s4_dat_i]
  port [:wishbone, :s4_dat_o] => :s4_dat_o
  port [:wishbone, :s4_adr_o] => :s4_adr_o
  port [:wishbone, :s4_sel_o] => :s4_sel_o
  port [:wishbone, :s4_we_o] => :s4_we_o
  port [:wishbone, :s4_cyc_o] => :s4_cyc_o
  port [:wishbone, :s4_stb_o] => :s4_stb_o
  port :s4_ack_i => [:wishbone, :s4_ack_i]
  port :s4_err_i => [:wishbone, :s4_err_i]
  port :s4_rty_i => [:wishbone, :s4_rty_i]
  port [:wishbone, :s4_cab_o] => :s4_cab_o
  port :wishbone_s5_dat_i => [:wishbone, :s5_dat_i]
  port :wishbone_s5_ack_i => [:wishbone, :s5_ack_i]
  port :wishbone_s5_err_i => [:wishbone, :s5_err_i]
  port :wishbone_s5_rty_i => [:wishbone, :s5_rty_i]
  port :wishbone_s6_dat_i => [:wishbone, :s6_dat_i]
  port :wishbone_s6_ack_i => [:wishbone, :s6_ack_i]
  port :wishbone_s6_err_i => [:wishbone, :s6_err_i]
  port :wishbone_s6_rty_i => [:wishbone, :s6_rty_i]
  port :wishbone_s7_dat_i => [:wishbone, :s7_dat_i]
  port :wishbone_s7_ack_i => [:wishbone, :s7_ack_i]
  port :wishbone_s7_err_i => [:wishbone, :s7_err_i]
  port :wishbone_s7_rty_i => [:wishbone, :s7_rty_i]

  instance :cpu, S1Top
  port :wb_clk_i => [:cpu, :sys_clock_i]
  port :wb_rst_i => [:cpu, :sys_reset_i]
  port :eth_irq => [:cpu, :eth_irq_i]
  port :m0_ack_o => [:cpu, :wbm_ack_i]
  port :m0_dat_o => [:cpu, :wbm_data_i]
  port [:cpu, :wbm_cycle_o] => :m0_cyc_i
  port [:cpu, :wbm_strobe_o] => :m0_stb_i
  port [:cpu, :wbm_we_o] => :m0_we_i
  port [:cpu, :wbm_addr_o] => :m0_adr_i
  port [:cpu, :wbm_data_o] => :m0_dat_i
  port [:cpu, :wbm_sel_o] => :m0_sel_i

  behavior do
    wishbone_m0_cab_i <= lit(0, width: 1)
    wishbone_m2_dat_i <= lit(0, width: 64)
    wishbone_m2_adr_i <= lit(0, width: 64)
    wishbone_m2_sel_i <= lit(0, width: 8)
    wishbone_m2_we_i <= lit(0, width: 1)
    wishbone_m2_cyc_i <= lit(0, width: 1)
    wishbone_m2_stb_i <= lit(0, width: 1)
    wishbone_m2_cab_i <= lit(0, width: 1)
    wishbone_m3_dat_i <= lit(0, width: 64)
    wishbone_m3_adr_i <= lit(0, width: 64)
    wishbone_m3_sel_i <= lit(0, width: 8)
    wishbone_m3_we_i <= lit(0, width: 1)
    wishbone_m3_cyc_i <= lit(0, width: 1)
    wishbone_m3_stb_i <= lit(0, width: 1)
    wishbone_m3_cab_i <= lit(0, width: 1)
    wishbone_m4_dat_i <= lit(0, width: 64)
    wishbone_m4_adr_i <= lit(0, width: 64)
    wishbone_m4_sel_i <= lit(0, width: 8)
    wishbone_m4_we_i <= lit(0, width: 1)
    wishbone_m4_cyc_i <= lit(0, width: 1)
    wishbone_m4_stb_i <= lit(0, width: 1)
    wishbone_m4_cab_i <= lit(0, width: 1)
    wishbone_m5_dat_i <= lit(0, width: 64)
    wishbone_m5_adr_i <= lit(0, width: 64)
    wishbone_m5_sel_i <= lit(0, width: 8)
    wishbone_m5_we_i <= lit(0, width: 1)
    wishbone_m5_cyc_i <= lit(0, width: 1)
    wishbone_m5_stb_i <= lit(0, width: 1)
    wishbone_m5_cab_i <= lit(0, width: 1)
    wishbone_m6_dat_i <= lit(0, width: 64)
    wishbone_m6_adr_i <= lit(0, width: 64)
    wishbone_m6_sel_i <= lit(0, width: 8)
    wishbone_m6_we_i <= lit(0, width: 1)
    wishbone_m6_cyc_i <= lit(0, width: 1)
    wishbone_m6_stb_i <= lit(0, width: 1)
    wishbone_m6_cab_i <= lit(0, width: 1)
    wishbone_m7_dat_i <= lit(0, width: 64)
    wishbone_m7_adr_i <= lit(0, width: 64)
    wishbone_m7_sel_i <= lit(0, width: 8)
    wishbone_m7_we_i <= lit(0, width: 1)
    wishbone_m7_cyc_i <= lit(0, width: 1)
    wishbone_m7_stb_i <= lit(0, width: 1)
    wishbone_m7_cab_i <= lit(0, width: 1)
    wishbone_s0_err_i <= lit(0, width: 1)
    wishbone_s0_rty_i <= lit(0, width: 1)
    wishbone_s3_dat_i <= cat(s3_dat_i[31..0], s3_dat_i[31..0])
    wishbone_s5_dat_i <= lit(0, width: 64)
    wishbone_s5_ack_i <= lit(0, width: 1)
    wishbone_s5_err_i <= lit(0, width: 1)
    wishbone_s5_rty_i <= lit(0, width: 1)
    wishbone_s6_dat_i <= lit(0, width: 64)
    wishbone_s6_ack_i <= lit(0, width: 1)
    wishbone_s6_err_i <= lit(0, width: 1)
    wishbone_s6_rty_i <= lit(0, width: 1)
    wishbone_s7_dat_i <= lit(0, width: 64)
    wishbone_s7_ack_i <= lit(0, width: 1)
    wishbone_s7_err_i <= lit(0, width: 1)
    wishbone_s7_rty_i <= lit(0, width: 1)
  end
end
