# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_rq_tag_slice.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_rq_tag_slice.v:39 (fixed configuration)
class JbiMinRqTagSlice < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_rq_tag_slice"
  end

  output :tag_byps_ff
  input :cpu_clk
  input :cpu_rst_l
  input :wrtrk_oldest_wri_tag, width: 8
  input :c_tag_byps_in
  input :c_tag_in, width: 8
  input :tag_cs_wr

  wire :tag_ff, width: 8
  wire :next_tag_ff, width: 8
  wire :next_tag_byps_ff
  wire :comp_tag_byps
  wire :tag_ff_en

  instance :u_dffrl_tag_byps_ff, DffrlNs20, SIZE: 1
  port :next_tag_byps_ff => [:u_dffrl_tag_byps_ff, :din]
  port :cpu_clk => [:u_dffrl_tag_byps_ff, :clk]
  port :cpu_rst_l => [:u_dffrl_tag_byps_ff, :rst_l]
  port [:u_dffrl_tag_byps_ff, :q] => :tag_byps_ff

  instance :u_dffrle_tag_ff, DffrleNs215, SIZE: 8
  port :next_tag_ff => [:u_dffrle_tag_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag_ff, :rst_l]
  port :tag_ff_en => [:u_dffrle_tag_ff, :en]
  port :cpu_clk => [:u_dffrle_tag_ff, :clk]
  port [:u_dffrle_tag_ff, :q] => :tag_ff

  behavior do
    comp_tag_byps <= mux((tag_ff == wrtrk_oldest_wri_tag), lit(1, width: 1), tag_byps_ff)
    next_tag_byps_ff <= mux(tag_cs_wr, c_tag_byps_in, comp_tag_byps)
    tag_ff_en <= tag_cs_wr
    next_tag_ff <= c_tag_in
  end
end
