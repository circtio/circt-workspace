# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ccx_global_int_buf.v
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

# design/sys/iop/ccx/rtl/ccx_global_int_buf.v:26 (fixed configuration)
class CcxGlobalIntBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_global_int_buf"
  end

  output :rst_l_buf
  output :se_buf
  output :adbginit_l_buf
  input :rst_l
  input :se
  input :adbginit_l

  behavior do
    rst_l_buf <= rst_l
    se_buf <= se
    adbginit_l_buf <= adbginit_l
  end
end
