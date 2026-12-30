# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: i2c_cpx_cnt.v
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

# design/sys/iop/iobdg/i2c/rtl/i2c_cpx_cnt.v:41 (fixed configuration)
class I2cCpxCnt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "i2c_cpx_cnt"
  end

  output :cpx_buf_full
  input :rst_l
  input :clk
  input :iob_cpx_req_next
  input :cpx_iob_grant

  wire :cpx_cnt_plus1_sel
  wire :cpx_cnt_minus1_sel
  wire :cpx_cnt_plus1, width: 2
  wire :cpx_cnt_minus1, width: 2
  wire :cpx_cnt, width: 2
  wire :cpx_cnt_next, width: 2

  instance :cpx_cnt_ff, DffrlNs236, SIZE: 2
  port :cpx_cnt_next => [:cpx_cnt_ff, :din]
  port :clk => [:cpx_cnt_ff, :clk]
  port :rst_l => [:cpx_cnt_ff, :rst_l]
  port [:cpx_cnt_ff, :q] => :cpx_cnt

  behavior do
    cpx_cnt_plus1_sel <= (iob_cpx_req_next & (~cpx_iob_grant))
    cpx_cnt_minus1_sel <= (cpx_iob_grant & (~iob_cpx_req_next))
    cpx_cnt_plus1 <= (cpx_cnt + lit(1, width: 2)).resize(2)
    cpx_cnt_minus1 <= (cpx_cnt - lit(1, width: 2))
    cpx_cnt_next <= case_expr(cat(cpx_cnt_minus1_sel, cpx_cnt_plus1_sel), {
      0 => cpx_cnt,
      1 => cpx_cnt_plus1,
      2 => cpx_cnt_minus1
    }, default: cpx_cnt, width: 2)
    cpx_buf_full <= cpx_cnt[1]
  end
end
