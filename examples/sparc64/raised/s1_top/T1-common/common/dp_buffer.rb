# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: swrvr_dlib.v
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

# T1-common/common/swrvr_dlib.v:251 (reusable configuration)
class DpBuffer < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dp_buffer"
  end

  parameter :SIZE, default: 33

  output :dout, width: :SIZE
  input :_in, width: :SIZE

  def self.define_logic
    behavior do
      dout <= _in
    end
  end

  define_logic
end
