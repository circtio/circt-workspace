# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_int_mondo_addr_dec.v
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

# design/sys/iop/iobdg/common/rtl/iobdg_int_mondo_addr_dec.v:42 (fixed configuration)
class IobdgIntMondoAddrDec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_int_mondo_addr_dec"
  end

  output :creg_mdata0_dec
  output :creg_mdata1_dec
  output :creg_mbusy_dec
  output :mondo_data_addr, width: 5
  output :addr_invld
  input :addr_in, width: 40
  input :thr_id_in, width: 5

  wire :creg_mdata0_alias_dec
  wire :creg_mdata1_alias_dec
  wire :creg_mbusy_alias_dec
  wire :creg_mdata0_proper_dec
  wire :creg_mdata1_proper_dec
  wire :creg_mbusy_proper_dec
  wire :use_thr_addr

  behavior do
    creg_mdata0_alias_dec <= (addr_in[31..0] == lit(0x600, width: 32))
    creg_mdata1_alias_dec <= (addr_in[31..0] == lit(0x700, width: 32))
    creg_mbusy_alias_dec <= (addr_in[31..0] == lit(0xb00, width: 32))
    creg_mdata0_proper_dec <= ((addr_in[31..0] & lit(0xffffff07, width: 32)) == lit(0x400, width: 32))
    creg_mdata1_proper_dec <= ((addr_in[31..0] & lit(0xffffff07, width: 32)) == lit(0x500, width: 32))
    creg_mbusy_proper_dec <= ((addr_in[31..0] & lit(0xffffff07, width: 32)) == lit(0x900, width: 32))
    creg_mdata0_dec <= (creg_mdata0_proper_dec | creg_mdata0_alias_dec)
    creg_mdata1_dec <= (creg_mdata1_proper_dec | creg_mdata1_alias_dec)
    creg_mbusy_dec <= (creg_mbusy_proper_dec | creg_mbusy_alias_dec)
    use_thr_addr <= ((creg_mdata0_alias_dec | creg_mdata1_alias_dec) | creg_mbusy_alias_dec)
    mondo_data_addr <= mux(use_thr_addr, thr_id_in, addr_in[7..3])
    addr_invld <= (((~creg_mdata0_dec) & (~creg_mdata1_dec)) & (~creg_mbusy_dec))
  end
end
