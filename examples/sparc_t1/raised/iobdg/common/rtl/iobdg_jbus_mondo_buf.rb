# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_jbus_mondo_buf.v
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

# design/sys/iop/iobdg/common/rtl/iobdg_jbus_mondo_buf.v:42 (fixed configuration)
class IobdgJbusMondoBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_jbus_mondo_buf"
  end

  output :mondo_vld
  output :mondo_data0, width: 64
  output :mondo_data1, width: 64
  output :mondo_target, width: 5
  output :mondo_source, width: 5
  input :rst_l
  input :clk
  input :jbi_iob_vld
  input :jbi_iob_data, width: 8
  input :rd_mondo_buf

  wire :vldreg_next, width: 18
  wire :vldreg, width: 18
  wire :datareg_next, width: 144
  wire :datareg, width: 144
  wire :shift_en

  instance :vldreg_ff, DffrleNs228, SIZE: 18
  port :vldreg_next => [:vldreg_ff, :din]
  port :rst_l => [:vldreg_ff, :rst_l]
  port :shift_en => [:vldreg_ff, :en]
  port :clk => [:vldreg_ff, :clk]
  port [:vldreg_ff, :q] => :vldreg

  instance :datareg_ff, DffrleNs229, SIZE: 144
  port :datareg_next => [:datareg_ff, :din]
  port :rst_l => [:datareg_ff, :rst_l]
  port :shift_en => [:datareg_ff, :en]
  port :clk => [:datareg_ff, :clk]
  port [:datareg_ff, :q] => :datareg

  behavior do
    vldreg_next <= cat(vldreg[16..0], jbi_iob_vld)
    datareg_next <= cat(datareg[135..0], jbi_iob_data)
    shift_en <= ((~reduce_and(vldreg)) | rd_mondo_buf)
    mondo_vld <= reduce_and(vldreg)
    mondo_target <= datareg[140..136]
    mondo_source <= datareg[132..128]
    mondo_data0 <= datareg[127..64]
    mondo_data1 <= datareg[63..0]
  end
end
