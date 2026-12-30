# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncio_mto_slice.v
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

# design/sys/iop/jbi/jbi_ncio/rtl/jbi_ncio_mto_slice.v:27 (fixed configuration)
class JbiNcioMtoSlice < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncio_mto_slice"
  end

  output :timeout_err
  input :clk
  input :timeout_wrap
  input :int_rst_l
  input :int_vld

  wire :vld
  wire :timeout
  wire :next_vld
  wire :next_timeout
  wire :vld_rst_l
  wire :timeout_rst_l

  instance :u_dffrl_vld, DffrlNs20, SIZE: 1
  port :next_vld => [:u_dffrl_vld, :din]
  port :clk => [:u_dffrl_vld, :clk]
  port :vld_rst_l => [:u_dffrl_vld, :rst_l]
  port [:u_dffrl_vld, :q] => :vld

  instance :u_dffrl_timeout, DffrlNs20, SIZE: 1
  port :next_timeout => [:u_dffrl_timeout, :din]
  port :clk => [:u_dffrl_timeout, :clk]
  port :timeout_rst_l => [:u_dffrl_timeout, :rst_l]
  port [:u_dffrl_timeout, :q] => :timeout

  behavior do
    vld_rst_l <= int_rst_l
    next_vld <= (int_vld | vld)
    timeout_rst_l <= int_rst_l
    next_timeout <= (vld & (timeout_wrap | timeout))
    timeout_err <= ((vld & timeout_wrap) & timeout)
  end
end
