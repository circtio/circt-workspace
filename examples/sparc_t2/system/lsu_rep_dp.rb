# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_rep_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_rep_dp.v:35 (fixed configuration)
class LsuRepDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_rep_dp"
  end

  input :lmd_fill_or_byp_data_m, width: 64
  output :lmd_fill_or_byp_data_m_rep1, width: 64
  input :stb_ram_data, width: 64
  output :stb_ram_data_rep0, width: 64
  input :stb_cam_data, width: 45
  output :stb_cam_data_rep0, width: 45
  input :sbd_st_data2_b, width: 64
  output :sbd_st_data2_b_rep0, width: 64
  input :sbd_st_predata_b, width: 48
  output :sbd_st_predata_b_rep0, width: 48
  input :bist_cmp_data, width: 8
  output :bist_cmp_data_rep0, width: 8
  input :tlb_tte_ie_b
  output :tlb_tte_ie_b_rep00
  output :tlb_tte_ie_b_rep01
  input :stb_cam_hit
  output :stb_cam_hit_rep0
  input :tlb_cache_way_hit_b, width: 4
  output :cache_way_hit_top_b, width: 4
  output :cache_way_hit_bot_b, width: 4
  input :exu_lsu_store_data_e, width: 64
  output :exu_lsu_store_data_e_rep0, width: 64
  input :exu_lsu_address_e, width: 7
  output :exu_lsu_address_e_rep0, width: 7

  wire :lmd_fill_or_byp_data_m_rep0, width: 64
  wire :fill_or_byp_data_rep0_dout, width: 64
  wire :fill_or_byp_data_rep1_dout, width: 64
  wire :i0_stb_ram_data_rep0_din, width: 32
  wire :i0_stb_ram_data_rep0_dout, width: 32
  wire :i1_stb_ram_data_rep0_din, width: 32
  wire :i1_stb_ram_data_rep0_dout, width: 32
  wire :i_stb_cam_data_rep0_dout, width: 45
  wire :st_predata_b_rep0_dout, width: 48
  wire :st_data2_b_rep0_dout, width: 64
  wire :i_bist_cmp_data_rep0_dout, width: 8
  wire :i_cache_way_hit_top_dout, width: 4
  wire :i_cache_way_hit_bot_dout, width: 4
  wire :store_data_rep0_dout, width: 64
  wire :exu_address_rep0_dout, width: 7

  instance :fill_or_byp_data_rep0, LsuRepDpBuffMacroRep1Width64
  port :lmd_fill_or_byp_data_m => [:fill_or_byp_data_rep0, :din]
  port [:fill_or_byp_data_rep0, :dout] => :fill_or_byp_data_rep0_dout

  instance :fill_or_byp_data_rep1, LsuRepDpBuffMacroRep1Width64
  port :lmd_fill_or_byp_data_m_rep0 => [:fill_or_byp_data_rep1, :din]
  port [:fill_or_byp_data_rep1, :dout] => :fill_or_byp_data_rep1_dout

  instance :i0_stb_ram_data_rep0, LsuRepDpBuffMacroRep1Stack32cWidth32
  port :i0_stb_ram_data_rep0_din => [:i0_stb_ram_data_rep0, :din]
  port [:i0_stb_ram_data_rep0, :dout] => :i0_stb_ram_data_rep0_dout

  instance :i1_stb_ram_data_rep0, LsuRepDpBuffMacroRep1Stack32cWidth32
  port :i1_stb_ram_data_rep0_din => [:i1_stb_ram_data_rep0, :din]
  port [:i1_stb_ram_data_rep0, :dout] => :i1_stb_ram_data_rep0_dout

  instance :i_stb_cam_data_rep0, LsuRepDpBuffMacroRep1Width45
  port :stb_cam_data => [:i_stb_cam_data_rep0, :din]
  port [:i_stb_cam_data_rep0, :dout] => :i_stb_cam_data_rep0_dout

  instance :st_predata_b_rep0, LsuRepDpBuffMacroRep1Width48
  port :sbd_st_predata_b => [:st_predata_b_rep0, :din]
  port [:st_predata_b_rep0, :dout] => :st_predata_b_rep0_dout

  instance :st_data2_b_rep0, LsuRepDpBuffMacroRep1Width64
  port :sbd_st_data2_b => [:st_data2_b_rep0, :din]
  port [:st_data2_b_rep0, :dout] => :st_data2_b_rep0_dout

  instance :i_bist_cmp_data_rep0, LsuRepDpBuffMacroRep1Width8
  port :bist_cmp_data => [:i_bist_cmp_data_rep0, :din]
  port [:i_bist_cmp_data_rep0, :dout] => :i_bist_cmp_data_rep0_dout

  instance :tte_ie_rep00, LsuRepDpBuffMacroRep1Width1
  port :tlb_tte_ie_b => [:tte_ie_rep00, :din]
  port [:tte_ie_rep00, :dout] => :tlb_tte_ie_b_rep00

  instance :tte_ie_rep01, LsuRepDpBuffMacroRep1Width1
  port :tlb_tte_ie_b => [:tte_ie_rep01, :din]
  port [:tte_ie_rep01, :dout] => :tlb_tte_ie_b_rep01

  instance :i_stb_cam_hit_rep0, LsuRepDpBuffMacroRep1Width1
  port :stb_cam_hit => [:i_stb_cam_hit_rep0, :din]
  port [:i_stb_cam_hit_rep0, :dout] => :stb_cam_hit_rep0

  instance :i_cache_way_hit_top, LsuRepDpBuffMacroRep1Width4
  port :tlb_cache_way_hit_b => [:i_cache_way_hit_top, :din]
  port [:i_cache_way_hit_top, :dout] => :i_cache_way_hit_top_dout

  instance :i_cache_way_hit_bot, LsuRepDpBuffMacroRep1Width4
  port :tlb_cache_way_hit_b => [:i_cache_way_hit_bot, :din]
  port [:i_cache_way_hit_bot, :dout] => :i_cache_way_hit_bot_dout

  instance :store_data_rep0, LsuRepDpBuffMacroRep1Width64
  port :exu_lsu_store_data_e => [:store_data_rep0, :din]
  port [:store_data_rep0, :dout] => :store_data_rep0_dout

  instance :exu_address_rep0, LsuRepDpBuffMacroDbuff32xRep1StackNoneWidth7
  port :exu_lsu_address_e => [:exu_address_rep0, :din]
  port [:exu_address_rep0, :dout] => :exu_address_rep0_dout

  behavior do
    lmd_fill_or_byp_data_m_rep0 <= fill_or_byp_data_rep0_dout
    lmd_fill_or_byp_data_m_rep1 <= fill_or_byp_data_rep1_dout
    i0_stb_ram_data_rep0_din <= stb_ram_data[63..32]
    i1_stb_ram_data_rep0_din <= stb_ram_data[31..0]
    stb_cam_data_rep0 <= i_stb_cam_data_rep0_dout
    sbd_st_predata_b_rep0 <= st_predata_b_rep0_dout
    sbd_st_data2_b_rep0 <= st_data2_b_rep0_dout
    bist_cmp_data_rep0 <= i_bist_cmp_data_rep0_dout
    cache_way_hit_top_b <= i_cache_way_hit_top_dout
    cache_way_hit_bot_b <= i_cache_way_hit_bot_dout
    exu_lsu_store_data_e_rep0 <= store_data_rep0_dout
    exu_lsu_address_e_rep0 <= exu_address_rep0_dout
    stb_ram_data_rep0 <= cat(i0_stb_ram_data_rep0_dout, i1_stb_ram_data_rep0_dout)
  end
end
