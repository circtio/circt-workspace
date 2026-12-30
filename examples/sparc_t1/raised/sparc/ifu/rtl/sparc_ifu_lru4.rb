# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_lru4.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_lru4.v:30 (fixed configuration)
class SparcIfuLru4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_lru4"
  end

  output :grant_vec, width: 4
  output :so
  input :clk
  input :reset
  input :se
  input :si
  input :recent_vec, width: 4
  input :load_recent
  input :req_vec, width: 4
  input :spec_vec, width: 4
  input :use_spec

  wire :used0, width: 4
  wire :used1, width: 4
  wire :used2, width: 4
  wire :used3, width: 4
  wire :used23, width: 4
  wire :used23_nxt, width: 4
  wire :used0_buf, width: 4
  wire :used1_buf, width: 4
  wire :used2_buf, width: 4
  wire :used3_buf, width: 4
  wire :sp_used0, width: 4
  wire :sp_used1, width: 4
  wire :sp_used2, width: 4
  wire :sp_used3, width: 4
  wire :nosp_used0, width: 4
  wire :nosp_used1, width: 4
  wire :nosp_used2, width: 4
  wire :nosp_used3, width: 4
  wire :used0_calc, width: 4
  wire :used0_nxt, width: 4
  wire :used1_calc, width: 4
  wire :used1_nxt, width: 4
  wire :used2_calc, width: 4
  wire :used2_nxt, width: 4
  wire :used3_calc, width: 4
  wire :used3_nxt, width: 4
  wire :hit1
  wire :hit2
  wire :hit3
  wire :nospec_grant, width: 4
  wire :spec_grant, width: 4
  wire :reqhit1
  wire :reqhit2
  wire :reqhit3
  wire :reqhit23
  wire :spechit1
  wire :spechit2
  wire :spechit3
  wire :spechit23
  wire :sel_u0
  wire :sel_u1
  wire :sel_u2
  wire :sel_u3
  wire :sel_su0
  wire :sel_su1
  wire :sel_su2
  wire :sel_su3
  wire :use0_reg_si, width: 4
  wire :use1_reg_si, width: 4
  wire :use2_reg_si, width: 4
  wire :use3_reg_si, width: 4
  wire :use23_reg_si, width: 4

  instance :use_buf0, DpBuffer443, SIZE: 4
  port [:use_buf0, :dout] => :used0_buf
  port :used0 => [:use_buf0, :_in]

  instance :use_buf1, DpBuffer443, SIZE: 4
  port [:use_buf1, :dout] => :used1_buf
  port :used1 => [:use_buf1, :_in]

  instance :use_buf2, DpBuffer443, SIZE: 4
  port [:use_buf2, :dout] => :used2_buf
  port :used2 => [:use_buf2, :_in]

  instance :use_buf3, DpBuffer443, SIZE: 4
  port [:use_buf3, :dout] => :used3_buf
  port :used3 => [:use_buf3, :_in]

  instance :use0_reg, DffS73, SIZE: 4
  port :used0_nxt => [:use0_reg, :din]
  port :clk => [:use0_reg, :clk]
  port [:use0_reg, :q] => :used0
  port :se => [:use0_reg, :se]
  port :use0_reg_si => [:use0_reg, :si]

  instance :use1_reg, DffS73, SIZE: 4
  port :used1_nxt => [:use1_reg, :din]
  port :clk => [:use1_reg, :clk]
  port [:use1_reg, :q] => :used1
  port :se => [:use1_reg, :se]
  port :use1_reg_si => [:use1_reg, :si]

  instance :use2_reg, DffS73, SIZE: 4
  port :used2_nxt => [:use2_reg, :din]
  port :clk => [:use2_reg, :clk]
  port [:use2_reg, :q] => :used2
  port :se => [:use2_reg, :se]
  port :use2_reg_si => [:use2_reg, :si]

  instance :use3_reg, DffS73, SIZE: 4
  port :used3_nxt => [:use3_reg, :din]
  port :clk => [:use3_reg, :clk]
  port [:use3_reg, :q] => :used3
  port :se => [:use3_reg, :se]
  port :use3_reg_si => [:use3_reg, :si]

  instance :use23_reg, DffS73, SIZE: 4
  port :used23_nxt => [:use23_reg, :din]
  port :clk => [:use23_reg, :clk]
  port [:use23_reg, :q] => :used23
  port :se => [:use23_reg, :se]
  port :use23_reg_si => [:use23_reg, :si]

  instance :nsgnt_mux, Mux4ds112, SIZE: 4
  port [:nsgnt_mux, :dout] => :nospec_grant
  port :nosp_used0 => [:nsgnt_mux, :in0]
  port :nosp_used1 => [:nsgnt_mux, :in1]
  port :nosp_used2 => [:nsgnt_mux, :in2]
  port :nosp_used3 => [:nsgnt_mux, :in3]
  port :sel_u0 => [:nsgnt_mux, :sel0]
  port :sel_u1 => [:nsgnt_mux, :sel1]
  port :sel_u2 => [:nsgnt_mux, :sel2]
  port :sel_u3 => [:nsgnt_mux, :sel3]

  instance :sgnt_mux, Mux4ds112, SIZE: 4
  port [:sgnt_mux, :dout] => :spec_grant
  port :sp_used0 => [:sgnt_mux, :in0]
  port :sp_used1 => [:sgnt_mux, :in1]
  port :sp_used2 => [:sgnt_mux, :in2]
  port :sp_used3 => [:sgnt_mux, :in3]
  port :sel_su0 => [:sgnt_mux, :sel0]
  port :sel_su1 => [:sgnt_mux, :sel1]
  port :sel_su2 => [:sgnt_mux, :sel2]
  port :sel_su3 => [:sgnt_mux, :sel3]

  behavior do
    _hit1_1 = (((used1_buf[0] & recent_vec[0]) | (used1_buf[1] & recent_vec[1])) | (used1_buf[2] & recent_vec[2]))
    hit1 <= ((_hit1_1 | (used1_buf[3] & recent_vec[3])) & load_recent)
    _hit2_2 = (((used2_buf[0] & recent_vec[0]) | (used2_buf[1] & recent_vec[1])) | (used2_buf[2] & recent_vec[2]))
    hit2 <= ((_hit2_2 | (used2_buf[3] & recent_vec[3])) & load_recent)
    _hit3_3 = (((used3_buf[0] & recent_vec[0]) | (used3_buf[1] & recent_vec[1])) | (used3_buf[2] & recent_vec[2]))
    hit3 <= ((_hit3_3 | (used3_buf[3] & recent_vec[3])) & load_recent)
    used0_calc <= mux(load_recent, recent_vec, used0_buf)
    used1_calc <= mux(((hit3 | hit2) | hit1), used0_buf, used1_buf)
    used2_calc <= mux((hit3 | hit2), used1_buf, used2_buf)
    used3_calc <= mux(hit3, used2_buf, used3_buf)
    used0_nxt <= mux(reset, lit(1, width: 4), used0_calc)
    used1_nxt <= mux(reset, lit(2, width: 4), used1_calc)
    used2_nxt <= mux(reset, lit(4, width: 4), used2_calc)
    used3_nxt <= mux(reset, lit(8, width: 4), used3_calc)
    used23_nxt <= (used2_nxt | used3_nxt)
    reqhit1 <= ((((used1[0] & req_vec[0]) | (used1[1] & req_vec[1])) | (used1[2] & req_vec[2])) | (used1[3] & req_vec[3]))
    reqhit2 <= ((((used2[0] & req_vec[0]) | (used2[1] & req_vec[1])) | (used2[2] & req_vec[2])) | (used2[3] & req_vec[3]))
    reqhit3 <= ((((used3[0] & req_vec[0]) | (used3[1] & req_vec[1])) | (used3[2] & req_vec[2])) | (used3[3] & req_vec[3]))
    reqhit23 <= ((((used23[0] & req_vec[0]) | (used23[1] & req_vec[1])) | (used23[2] & req_vec[2])) | (used23[3] & req_vec[3]))
    sel_u3 <= reqhit3
    sel_u2 <= ((~reqhit3) & reqhit2)
    sel_u1 <= ((~reqhit23) & reqhit1)
    sel_u0 <= ((~reqhit23) & (~reqhit1))
    nosp_used0 <= (used0 & (~use_spec).replicate(4))
    nosp_used1 <= (used1 & (~use_spec).replicate(4))
    nosp_used2 <= (used2 & (~use_spec).replicate(4))
    nosp_used3 <= (used3 & (~use_spec).replicate(4))
    spechit1 <= ((((used1[0] & spec_vec[0]) | (used1[1] & spec_vec[1])) | (used1[2] & spec_vec[2])) | (used1[3] & spec_vec[3]))
    spechit2 <= ((((used2[0] & spec_vec[0]) | (used2[1] & spec_vec[1])) | (used2[2] & spec_vec[2])) | (used2[3] & spec_vec[3]))
    spechit3 <= ((((used3[0] & spec_vec[0]) | (used3[1] & spec_vec[1])) | (used3[2] & spec_vec[2])) | (used3[3] & spec_vec[3]))
    spechit23 <= ((((used23[0] & spec_vec[0]) | (used23[1] & spec_vec[1])) | (used23[2] & spec_vec[2])) | (used23[3] & spec_vec[3]))
    sel_su3 <= spechit3
    sel_su2 <= ((~spechit3) & spechit2)
    sel_su1 <= ((~spechit23) & spechit1)
    sel_su0 <= ((~spechit23) & (~spechit1))
    sp_used0 <= (used0 & use_spec.replicate(4))
    sp_used1 <= (used1 & use_spec.replicate(4))
    sp_used2 <= (used2 & use_spec.replicate(4))
    sp_used3 <= (used3 & use_spec.replicate(4))
    grant_vec <= (spec_grant | nospec_grant)
    use0_reg_si <= lit(0, width: 4)
    use1_reg_si <= lit(0, width: 4)
    use2_reg_si <= lit(0, width: 4)
    use3_reg_si <= lit(0, width: 4)
    use23_reg_si <= lit(0, width: 4)
    so <= lit(0, width: 1)
  end
end
