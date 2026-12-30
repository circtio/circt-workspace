# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_lsurpt.v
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

# design/sys/iop/sparc/spu/rtl/spu_lsurpt.v:23 (fixed configuration)
class SpuLsurpt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_lsurpt"
  end

  output :spu_lsurpt_ldxa_data_out, width: 64
  output :spu_lsurpt_ldst_pckt_out, width: 123
  output :spu_lsurpt_cpx_data_out, width: 135
  input :spu_lsurpt_ldxa_data_in, width: 64
  input :spu_lsurpt_ldst_pckt_in, width: 123
  input :spu_lsurpt_cpx_data_in, width: 135

  behavior do
    spu_lsurpt_ldxa_data_out <= spu_lsurpt_ldxa_data_in
    spu_lsurpt_ldst_pckt_out <= spu_lsurpt_ldst_pckt_in
    spu_lsurpt_cpx_data_out <= spu_lsurpt_cpx_data_in
  end
end
