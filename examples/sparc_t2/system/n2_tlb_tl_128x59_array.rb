# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_tlb_tl_128x59_cust.v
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

# libs/n2sram/tlbs/n2_tlb_tl_128x59_cust_l/n2_tlb_tl_128x59_cust/rtl/n2_tlb_tl_128x59_cust.v:1369 (fixed configuration)
class N2TlbTl128x59Array < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_tlb_tl_128x59_array"
  end

  input :l1clk
  input :disable_clear_ubit
  input :tlb_bypass
  input :tlb_wr_flopped
  input :tlb_rd_flopped
  input :rw_index, width: 7
  input :tlb_cam
  input :tlb_cam_flopped
  input :demap
  input :demap_context
  input :demap_all
  input :demap_real
  input :tte_tag, width: 66
  input :tte_tag_flopped, width: 66
  input :tte_ubit
  input :tte_page_size_mask, width: 3
  input :tte_data, width: 38
  input :va, width: 2
  input :tag_read_mux_control
  output :pa, width: 29
  output :tlb_cam_hit
  output :context0_hit
  output :multiple_match
  output :rd_tte_data, width: 38
  output :rd_tte_tag, width: 66
  output :rd_tte_u_bit
  output :tlb_replacement_index, width: 7

  wire :ram_wwl, width: 128
  wire :ram_rwl, width: 128
  wire :valid, width: 128
  wire :force_data_to_x
  wire :used, width: 128
  wire :vss
  wire :vdd
  wire :cam_rd_tte_tag, width: 66
  wire :cam_ram_wwl, width: 128
  wire :cam_ram_rwl, width: 128
  wire :cam_valid, width: 128
  wire :ram_va, width: 29
  wire :ram_pa, width: 29
  wire :ram_rd_tte_data, width: 38
  wire :ubit_used, width: 128
  wire :repl_index_tlb_replacement_index, width: 7

  instance :cam, N2TlbTl128x59Cam
  port :l1clk => [:cam, :l1clk]
  port :tlb_bypass => [:cam, :tlb_bypass]
  port :tlb_wr_flopped => [:cam, :tlb_wr_flopped]
  port :tlb_rd_flopped => [:cam, :tlb_rd_flopped]
  port :rw_index => [:cam, :rw_index]
  port :tlb_cam => [:cam, :tlb_cam]
  port :tlb_cam_flopped => [:cam, :tlb_cam_flopped]
  port :demap => [:cam, :demap]
  port :demap_context => [:cam, :demap_context]
  port :demap_all => [:cam, :demap_all]
  port :demap_real => [:cam, :demap_real]
  port :tte_tag => [:cam, :tte_tag]
  port :tte_tag_flopped => [:cam, :tte_tag_flopped]
  port :tte_page_size_mask => [:cam, :tte_page_size_mask]
  port :tag_read_mux_control => [:cam, :tag_read_mux_control]
  port [:cam, :tlb_cam_hit] => :tlb_cam_hit
  port [:cam, :context0_hit] => :context0_hit
  port [:cam, :rd_tte_tag] => :cam_rd_tte_tag
  port [:cam, :ram_wwl] => :cam_ram_wwl
  port [:cam, :ram_rwl] => :cam_ram_rwl
  port [:cam, :valid] => :cam_valid

  instance :ram, N2TlbTl128x59Ram
  port :l1clk => [:ram, :l1clk]
  port :tlb_bypass => [:ram, :tlb_bypass]
  port :tlb_cam_flopped => [:ram, :tlb_cam_flopped]
  port :ram_wwl => [:ram, :ram_wwl]
  port :ram_rwl => [:ram, :ram_rwl]
  port :tte_data => [:ram, :tte_data]
  port :ram_va => [:ram, :va]
  port :force_data_to_x => [:ram, :force_data_to_x]
  port [:ram, :pa] => :ram_pa
  port [:ram, :rd_tte_data] => :ram_rd_tte_data

  instance :multihit, N2TlbTl128x59Multihit
  port :ram_rwl => [:multihit, :ram_rwl]
  port :tlb_bypass => [:multihit, :tlb_bypass]
  port [:multihit, :tlb_cam_mhit] => :multiple_match
  port [:multihit, :force_data_to_x] => :force_data_to_x

  instance :ubit, N2TlbTl128x59Ubit
  port :l1clk => [:ubit, :l1clk]
  port :disable_clear_ubit => [:ubit, :disable_clear_ubit]
  port :tlb_bypass => [:ubit, :tlb_bypass]
  port :ram_rwl => [:ubit, :ram_rwl]
  port :ram_wwl => [:ubit, :ram_wwl]
  port :tte_ubit => [:ubit, :tte_ubit]
  port :tlb_wr_flopped => [:ubit, :tlb_wr_flopped]
  port :tlb_rd_flopped => [:ubit, :tlb_rd_flopped]
  port :tlb_cam_flopped => [:ubit, :tlb_cam_flopped]
  port [:ubit, :used] => :ubit_used
  port [:ubit, :rd_tte_u_bit] => :rd_tte_u_bit

  instance :repl_index, N2TlbTl128x59ReplIndex
  port :l1clk => [:repl_index, :l1clk]
  port :used => [:repl_index, :used]
  port :valid => [:repl_index, :valid]
  port [:repl_index, :tlb_replacement_index] => :repl_index_tlb_replacement_index

  behavior do
    rd_tte_tag <= cam_rd_tte_tag
    ram_wwl <= cam_ram_wwl
    ram_rwl <= cam_ram_rwl
    valid <= cam_valid
    ram_va <= cat(
      tte_tag_flopped[40..29], tte_tag_flopped[28..23], tte_tag_flopped[21..16],
      tte_tag_flopped[15..13], va
    )
    pa <= ram_pa
    rd_tte_data <= ram_rd_tte_data
    used <= ubit_used
    tlb_replacement_index <= repl_index_tlb_replacement_index
  end
end
