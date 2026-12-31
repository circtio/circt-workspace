# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: l2_dir.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/fpga/rtl/l2_dir.v:36 (fixed configuration)
class L2Dir < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "l2_dir"
  end

  input :clk
  input :reset
  input :pa_in, width: 28
  input :index, width: 7
  input :pa_wr, width: 4
  input :val
  output :way_hit, width: 4
  output :dir_hit_way_enc, width: 2
  input :rd_en

  wire :valid_w0, width: 128
  wire :valid_w1, width: 128
  wire :valid_w2, width: 128
  wire :valid_w3, width: 128
  wire :wr_way_d, width: 4
  wire :way_hit_r, width: 4
  wire :index_y_d, width: 7
  wire :wrtag_y, width: 28
  wire :squash, width: 4
  wire :mult
  wire :dbg_en
  wire :dbg_en2
  wire :wr_way_d_d, width: 4
  wire :wr_way_d_d_d, width: 4
  wire :dta_way0_write_en
  wire :dta_way1_write_en
  wire :dta_way2_write_en
  wire :dta_way3_write_en

  memory :dta_way0, depth: 128, width: 28
  memory :dta_way1, depth: 128, width: 28
  memory :dta_way2, depth: 128, width: 28
  memory :dta_way3, depth: 128, width: 28
  sync_write :dta_way0, clock: :clk, enable: :dta_way0_write_en,
             addr: :index_y_d, data: :wrtag_y
  sync_write :dta_way1, clock: :clk, enable: :dta_way1_write_en,
             addr: :index_y_d, data: :wrtag_y
  sync_write :dta_way2, clock: :clk, enable: :dta_way2_write_en,
             addr: :index_y_d, data: :wrtag_y
  sync_write :dta_way3, clock: :clk, enable: :dta_way3_write_en,
             addr: :index_y_d, data: :wrtag_y

  sequential clock: :clk do
    _valid_w0_1 = ((valid_w0 & (~(lit(1, width: 128) << index_y_d))) | ((val & (~squash[0])).resize(128) << index_y_d))
    valid_w0 <= mux(reset, lit(0, width: 128), mux((wr_way_d[0] | squash[0]), _valid_w0_1, valid_w0))
    _valid_w1_2 = ((valid_w1 & (~(lit(1, width: 128) << index_y_d))) | ((val & (~squash[1])).resize(128) << index_y_d))
    valid_w1 <= mux(reset, lit(0, width: 128), mux((wr_way_d[1] | squash[1]), _valid_w1_2, valid_w1))
    _valid_w2_3 = ((valid_w2 & (~(lit(1, width: 128) << index_y_d))) | ((val & (~squash[2])).resize(128) << index_y_d))
    valid_w2 <= mux(reset, lit(0, width: 128), mux((wr_way_d[2] | squash[2]), _valid_w2_3, valid_w2))
    _valid_w3_4 = ((valid_w3 & (~(lit(1, width: 128) << index_y_d))) | ((val & (~squash[3])).resize(128) << index_y_d))
    valid_w3 <= mux(reset, lit(0, width: 128), mux((wr_way_d[3] | squash[3]), _valid_w3_4, valid_w3))
  end

  sequential clock: :clk do
    wr_way_d_d <= wr_way_d
    wr_way_d_d_d <= wr_way_d_d
    _mult_5 = ((way_hit_r[0].resize(32) + way_hit_r[1].resize(32)).resize(32) + way_hit_r[2].resize(32)).resize(32)
    mult <= ((_mult_5 + way_hit_r[3].resize(32)).resize(32) > lit(1, width: 32))
    _squash_6 = (((_mult_5 + way_hit_r[3].resize(32)).resize(32) > lit(1, width: 32)) & reduce_or(wr_way_d_d_d))
    squash <= mux(_squash_6, (way_hit_r & (~wr_way_d_d_d)), lit(0, width: 4))
    way_hit_r <= cat(
      ((mem_read_expr(:dta_way3, index_y_d, width: 28) == pa_in) & (valid_w3 >> index_y_d)[0]),
      ((mem_read_expr(:dta_way2, index_y_d, width: 28) == pa_in) & (valid_w2 >> index_y_d)[0]),
      ((mem_read_expr(:dta_way1, index_y_d, width: 28) == pa_in) & (valid_w1 >> index_y_d)[0]),
      ((mem_read_expr(:dta_way0, index_y_d, width: 28) == pa_in) & (valid_w0 >> index_y_d)[0])
    )
  end

  behavior do
    wr_way_d <= pa_wr
    index_y_d <= index
    wrtag_y <= pa_in
    _dir_hit_way_enc_7 = mux(way_hit[0], lit(0, width: 32), mux(way_hit[1], lit(1, width: 32), mux(way_hit[2], lit(2, width: 32), lit(3, width: 32))))
    dir_hit_way_enc <= _dir_hit_way_enc_7.resize(2)
    way_hit <= way_hit_r
    dta_way0_write_en <= wr_way_d[0]
    dta_way1_write_en <= wr_way_d[1]
    dta_way2_write_en <= wr_way_d[2]
    dta_way3_write_en <= wr_way_d[3]
  end
end
