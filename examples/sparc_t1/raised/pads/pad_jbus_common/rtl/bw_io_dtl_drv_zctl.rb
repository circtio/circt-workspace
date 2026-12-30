# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtl_drv_zctl.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_dtl_drv_zctl.v:28 (fixed configuration)
class BwIoDtlDrvZctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dtl_drv_zctl"
  end

  output :pad_out
  output :pad_oe
  output :pad_invalid
  input :cbu, width: 8
  input :cbd, width: 8
  input :sel_data_n
  input :pad_up
  input :pad_dn_l
  input :pad_dn25_l
  input :por
  input :bsr_up
  input :bsr_dn_l
  input :bsr_dn25_l
  input :vddo

  wire :up
  wire :down_l
  wire :down25_l
  wire :low
  wire :high

  behavior do
    up <= mux(sel_data_n, bsr_up, pad_up)
    down_l <= mux(sel_data_n, bsr_dn_l, pad_dn_l)
    down25_l <= mux(sel_data_n, bsr_dn25_l, pad_dn25_l)
    low <= ((~up) & (~down_l))
    high <= ((up & down_l) & down25_l)
    pad_out <= mux(por, lit(0, width: 1), high)
    pad_oe <= mux(por, lit(0, width: 1), (high | low))
    pad_invalid <= ((~por) & ((up & (~down_l)) | (down_l & (~down25_l))))
  end
end
