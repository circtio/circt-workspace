# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: i2c_fdp.v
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

# design/sys/iop/iobdg/i2c/rtl/i2c_fdp.v:41 (fixed configuration)
class I2cFdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "i2c_fdp"
  end

  output :iob_cpx_req_cq, width: 8
  output :iob_cpx_data_ca, width: 145
  output :int_buf_cpx_req, width: 8
  output :io_buf_cpx_req, width: 8
  output :iob_cpx_req_next, width: 8
  input :cpu_clk
  input :rx_sync
  input :int_buf_sel_next
  input :io_buf_sel_next
  input :int_buf_rd
  input :io_buf_rd
  input :int_buf_dout_raw, width: 160
  input :io_buf_dout_raw, width: 160

  wire :int_buf_dout, width: 153
  wire :io_buf_dout, width: 153
  wire :iob_cpx_data_next, width: 145
  wire :int_buf_cpx_data, width: 145
  wire :io_buf_cpx_data, width: 145
  wire :iob_cpx_data_cq, width: 145
  wire :int_buf_dout_d1, width: 153
  wire :io_buf_dout_d1, width: 153

  instance :iob_cpx_req_cq_ff, DffNs220, SIZE: 8
  port :iob_cpx_req_next => [:iob_cpx_req_cq_ff, :din]
  port :cpu_clk => [:iob_cpx_req_cq_ff, :clk]
  port [:iob_cpx_req_cq_ff, :q] => :iob_cpx_req_cq

  instance :iob_cpx_data_cq_ff, DffNs221, SIZE: 145
  port :iob_cpx_data_next => [:iob_cpx_data_cq_ff, :din]
  port :cpu_clk => [:iob_cpx_data_cq_ff, :clk]
  port [:iob_cpx_data_cq_ff, :q] => :iob_cpx_data_cq

  instance :iob_cpx_data_ca_ff, DffNs221, SIZE: 145
  port :iob_cpx_data_cq => [:iob_cpx_data_ca_ff, :din]
  port :cpu_clk => [:iob_cpx_data_ca_ff, :clk]
  port [:iob_cpx_data_ca_ff, :q] => :iob_cpx_data_ca

  instance :int_buf_dout_d1_ff, DffeNs222, SIZE: 153
  port :int_buf_dout => [:int_buf_dout_d1_ff, :din]
  port :int_buf_rd => [:int_buf_dout_d1_ff, :en]
  port :cpu_clk => [:int_buf_dout_d1_ff, :clk]
  port [:int_buf_dout_d1_ff, :q] => :int_buf_dout_d1

  instance :io_buf_dout_d1_ff, DffeNs222, SIZE: 153
  port :io_buf_dout => [:io_buf_dout_d1_ff, :din]
  port :io_buf_rd => [:io_buf_dout_d1_ff, :en]
  port :cpu_clk => [:io_buf_dout_d1_ff, :clk]
  port [:io_buf_dout_d1_ff, :q] => :io_buf_dout_d1

  behavior do
    int_buf_dout <= int_buf_dout_raw[152..0]
    io_buf_dout <= io_buf_dout_raw[152..0]
    iob_cpx_req_next <= ((int_buf_sel_next.replicate(8) & int_buf_cpx_req) | (io_buf_sel_next.replicate(8) & io_buf_cpx_req))
    iob_cpx_data_next <= ((int_buf_sel_next.replicate(145) & int_buf_cpx_data) | (io_buf_sel_next.replicate(145) & io_buf_cpx_data))
    int_buf_cpx_data <= int_buf_dout_d1[144..0]
    int_buf_cpx_req <= int_buf_dout_d1[152..145]
    io_buf_cpx_data <= io_buf_dout_d1[144..0]
    io_buf_cpx_req <= io_buf_dout_d1[152..145]
  end
end
