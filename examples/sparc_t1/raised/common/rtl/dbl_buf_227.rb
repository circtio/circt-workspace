# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dbl_buf.v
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

# design/sys/iop/common/rtl/dbl_buf.v:39 (fixed configuration)
class DblBuf227 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dbl_buf_227"
  end

  output :dout, width: 192
  output :vld
  output :full
  input :clk
  input :rst_l
  input :wr
  input :rd
  input :din, width: 192

  wire :wr_buf0
  wire :wr_buf1
  wire :buf0_vld
  wire :buf1_vld
  wire :buf1_older
  wire :rd_buf0
  wire :rd_buf1
  wire :rd_buf
  wire :en_vld0
  wire :en_vld1
  wire :buf0_obj, width: 192
  wire :buf1_obj, width: 192
  wire :buf1_older_ff_din

  instance :buf1_older_ff, DffrleNs28, SIZE: 1
  port :buf1_older_ff_din => [:buf1_older_ff, :din]
  port :rst_l => [:buf1_older_ff, :rst_l]
  port :rd_buf => [:buf1_older_ff, :en]
  port :clk => [:buf1_older_ff, :clk]
  port [:buf1_older_ff, :q] => :buf1_older

  instance :buf0_vld_ff, DffrleNs28, SIZE: 1
  port :wr_buf0 => [:buf0_vld_ff, :din]
  port :rst_l => [:buf0_vld_ff, :rst_l]
  port :en_vld0 => [:buf0_vld_ff, :en]
  port :clk => [:buf0_vld_ff, :clk]
  port [:buf0_vld_ff, :q] => :buf0_vld

  instance :buf1_vld_ff, DffrleNs28, SIZE: 1
  port :wr_buf1 => [:buf1_vld_ff, :din]
  port :rst_l => [:buf1_vld_ff, :rst_l]
  port :en_vld1 => [:buf1_vld_ff, :en]
  port :clk => [:buf1_vld_ff, :clk]
  port [:buf1_vld_ff, :q] => :buf1_vld

  instance :buf0_obj_ff, DffeNs441, SIZE: 192
  port :din => [:buf0_obj_ff, :din]
  port :wr_buf0 => [:buf0_obj_ff, :en]
  port :clk => [:buf0_obj_ff, :clk]
  port [:buf0_obj_ff, :q] => :buf0_obj

  instance :buf1_obj_ff, DffeNs441, SIZE: 192
  port :din => [:buf1_obj_ff, :din]
  port :wr_buf1 => [:buf1_obj_ff, :en]
  port :clk => [:buf1_obj_ff, :clk]
  port [:buf1_obj_ff, :q] => :buf1_obj

  behavior do
    wr_buf0 <= (wr & (buf1_vld | ((~buf0_vld) & (~buf1_older))))
    wr_buf1 <= (wr & (buf0_vld | ((~buf1_vld) & buf1_older)))
    rd_buf0 <= (rd & (~buf1_older))
    rd_buf1 <= (rd & buf1_older)
    rd_buf <= (rd & (buf0_vld | buf1_vld))
    en_vld0 <= (wr_buf0 | rd_buf0)
    en_vld1 <= (wr_buf1 | rd_buf1)
    dout <= mux(buf1_older, buf1_obj, buf0_obj)
    vld <= (buf0_vld | buf1_vld)
    full <= (buf0_vld & buf1_vld)
    buf1_older_ff_din <= (~buf1_older)
  end
end
