# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_misc_chunk6.v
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

# design/sys/iop/pads/pad_misc/rtl/bw_io_misc_chunk6.v:22 (fixed configuration)
class BwIoMiscChunk6 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_misc_chunk6"
  end

  output :io_pmi
  input :pcm_misc_oe
  input :vddo
  input :pmo_in
  output :pmo_out
  output :pmo_oe
  output :pmo_invalid
  input :io_pmo
  input :por_l
  input :pmi_in
  output :pmi_out
  output :pmi_oe
  output :pmi_invalid

  wire :pmo
  wire :pmi
  wire :vss
  wire :net26

  instance :pmi_pad, BwIoCmos2Pad
  port :vss => [:pmi_pad, :oe]
  port :vss => [:pmi_pad, :data]
  port [:pmi_pad, :to_core] => :io_pmi
  port :pmi => [:pmi_pad, :pad_in]
  port [:pmi_pad, :pad_out] => :pmi_out
  port [:pmi_pad, :pad_oe] => :pmi_oe
  port [:pmi_pad, :pad_invalid] => :pmi_invalid
  port :por_l => [:pmi_pad, :por_l]
  port :vddo => [:pmi_pad, :vddo]

  instance :pmo_pad, BwIoCmos2Pad
  port :pcm_misc_oe => [:pmo_pad, :oe]
  port :io_pmo => [:pmo_pad, :data]
  port [:pmo_pad, :to_core] => :net26
  port :pmo => [:pmo_pad, :pad_in]
  port [:pmo_pad, :pad_out] => :pmo_out
  port [:pmo_pad, :pad_oe] => :pmo_oe
  port [:pmo_pad, :pad_invalid] => :pmo_invalid
  port :por_l => [:pmo_pad, :por_l]
  port :vddo => [:pmo_pad, :vddo]

  behavior do
    pmo <= pmo_in
    pmi <= pmi_in
    vss <= lit(0, width: 1)
  end
end
