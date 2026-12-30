# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ucb_bus_in.v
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

# design/sys/iop/common/rtl/ucb_bus_in.v:41 (fixed configuration)
class UcbBusIn226 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ucb_bus_in_226"
  end

  output :stall
  output :indata_buf_vld
  output :indata_buf, width: 192
  input :rst_l
  input :clk
  input :vld
  input :data, width: 16
  input :stall_a1

  wire :vld_d1
  wire :stall_d1
  wire :data_d1, width: 16
  wire :skid_buf0_en
  wire :vld_buf0
  wire :data_buf0, width: 16
  wire :skid_buf1_en
  wire :vld_buf1
  wire :data_buf1, width: 16
  wire :skid_buf0_sel
  wire :skid_buf1_sel
  wire :vld_mux
  wire :data_mux, width: 16
  wire :indata_vec_next, width: 12
  wire :indata_vec, width: 12
  wire :indata_buf_next, width: 192
  wire :indata_vec0_d1
  wire :vld_d1_ff_en
  wire :data_d1_ff_en
  wire :indata_vec_ff_en
  wire :indata_buf_ff_en
  wire :indata_vec0_d1_ff_din
  wire :indata_vec0_d1_ff_en

  instance :vld_d1_ff, DffrleNs28, SIZE: 1
  port :vld => [:vld_d1_ff, :din]
  port :rst_l => [:vld_d1_ff, :rst_l]
  port :vld_d1_ff_en => [:vld_d1_ff, :en]
  port :clk => [:vld_d1_ff, :clk]
  port [:vld_d1_ff, :q] => :vld_d1

  instance :data_d1_ff, DffeNs430, SIZE: 16
  port :data => [:data_d1_ff, :din]
  port :data_d1_ff_en => [:data_d1_ff, :en]
  port :clk => [:data_d1_ff, :clk]
  port [:data_d1_ff, :q] => :data_d1

  instance :stall_ff, DffrlNs20, SIZE: 1
  port :stall_a1 => [:stall_ff, :din]
  port :clk => [:stall_ff, :clk]
  port :rst_l => [:stall_ff, :rst_l]
  port [:stall_ff, :q] => :stall

  instance :stall_d1_ff, DffrlNs20, SIZE: 1
  port :stall => [:stall_d1_ff, :din]
  port :clk => [:stall_d1_ff, :clk]
  port :rst_l => [:stall_d1_ff, :rst_l]
  port [:stall_d1_ff, :q] => :stall_d1

  instance :vld_buf0_ff, DffrleNs28, SIZE: 1
  port :vld_d1 => [:vld_buf0_ff, :din]
  port :rst_l => [:vld_buf0_ff, :rst_l]
  port :skid_buf0_en => [:vld_buf0_ff, :en]
  port :clk => [:vld_buf0_ff, :clk]
  port [:vld_buf0_ff, :q] => :vld_buf0

  instance :data_buf0_ff, DffeNs430, SIZE: 16
  port :data_d1 => [:data_buf0_ff, :din]
  port :skid_buf0_en => [:data_buf0_ff, :en]
  port :clk => [:data_buf0_ff, :clk]
  port [:data_buf0_ff, :q] => :data_buf0

  instance :skid_buf1_en_ff, DffrlNs20, SIZE: 1
  port :skid_buf0_en => [:skid_buf1_en_ff, :din]
  port :clk => [:skid_buf1_en_ff, :clk]
  port :rst_l => [:skid_buf1_en_ff, :rst_l]
  port [:skid_buf1_en_ff, :q] => :skid_buf1_en

  instance :vld_buf1_ff, DffrleNs28, SIZE: 1
  port :vld_d1 => [:vld_buf1_ff, :din]
  port :rst_l => [:vld_buf1_ff, :rst_l]
  port :skid_buf1_en => [:vld_buf1_ff, :en]
  port :clk => [:vld_buf1_ff, :clk]
  port [:vld_buf1_ff, :q] => :vld_buf1

  instance :data_buf1_ff, DffeNs430, SIZE: 16
  port :data_d1 => [:data_buf1_ff, :din]
  port :skid_buf1_en => [:data_buf1_ff, :en]
  port :clk => [:data_buf1_ff, :clk]
  port [:data_buf1_ff, :q] => :data_buf1

  instance :skid_buf1_sel_ff, DffrlNs20, SIZE: 1
  port :skid_buf0_sel => [:skid_buf1_sel_ff, :din]
  port :clk => [:skid_buf1_sel_ff, :clk]
  port :rst_l => [:skid_buf1_sel_ff, :rst_l]
  port [:skid_buf1_sel_ff, :q] => :skid_buf1_sel

  instance :indata_vec_ff, DffrleNs206, SIZE: 12
  port :indata_vec_next => [:indata_vec_ff, :din]
  port :rst_l => [:indata_vec_ff, :rst_l]
  port :indata_vec_ff_en => [:indata_vec_ff, :en]
  port :clk => [:indata_vec_ff, :clk]
  port [:indata_vec_ff, :q] => :indata_vec

  instance :indata_buf_ff, DffeNs441, SIZE: 192
  port :indata_buf_next => [:indata_buf_ff, :din]
  port :indata_buf_ff_en => [:indata_buf_ff, :en]
  port :clk => [:indata_buf_ff, :clk]
  port [:indata_buf_ff, :q] => :indata_buf

  instance :indata_vec0_d1_ff, DffrleNs28, SIZE: 1
  port :indata_vec0_d1_ff_din => [:indata_vec0_d1_ff, :din]
  port :rst_l => [:indata_vec0_d1_ff, :rst_l]
  port :indata_vec0_d1_ff_en => [:indata_vec0_d1_ff, :en]
  port :clk => [:indata_vec0_d1_ff, :clk]
  port [:indata_vec0_d1_ff, :q] => :indata_vec0_d1

  behavior do
    skid_buf0_en <= (stall_a1 & (~stall))
    skid_buf0_sel <= ((~stall_a1) & stall)
    vld_mux <= mux(skid_buf0_sel, vld_buf0, mux(skid_buf1_sel, vld_buf1, vld_d1))
    data_mux <= mux(skid_buf0_sel, data_buf0, mux(skid_buf1_sel, data_buf1, data_d1))
    indata_vec_next <= cat(vld_mux, indata_vec[11..1])
    indata_buf_next <= cat(data_mux, indata_buf[191..16])
    indata_buf_vld <= (indata_vec[0] & (~indata_vec0_d1))
    vld_d1_ff_en <= (~stall_d1)
    data_d1_ff_en <= (~stall_d1)
    indata_vec_ff_en <= (~stall_a1)
    indata_buf_ff_en <= (~stall_a1)
    indata_vec0_d1_ff_din <= indata_vec[0]
    indata_vec0_d1_ff_en <= (~stall_a1)
  end
end
