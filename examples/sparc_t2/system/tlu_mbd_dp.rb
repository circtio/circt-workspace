# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_mbd_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_mbd_dp.v:35 (fixed configuration)
class TluMbdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_mbd_dp"
  end

  input :asi_mbd_compare_data, width: 8
  input :asi_mbd_sel_tsd0
  input :asi_mbd_sel_tsd1
  input :asi_mbd_sel_tic
  input :tic_mbist_data, width: 32
  input :tsd0_mbist_data, width: 32
  input :tsd1_mbist_data, width: 32
  input :tlu_pc_0_prebuf_d, width: 46
  output :mbd_compare
  output :tlu_pc_0_d, width: 46

  wire :read_data, width: 32
  wire :read_data_mux_dout, width: 32
  wire :mbist_cmp_din1, width: 32
  wire :pc_0_d_buf_dout, width: 46

  instance :read_data_mux, TluMbdDpMuxMacroMuxAonpePorts3Stack32rWidth32
  port :tsd0_mbist_data => [:read_data_mux, :din0]
  port :asi_mbd_sel_tsd0 => [:read_data_mux, :sel0]
  port :tsd1_mbist_data => [:read_data_mux, :din1]
  port :asi_mbd_sel_tsd1 => [:read_data_mux, :sel1]
  port :tic_mbist_data => [:read_data_mux, :din2]
  port :asi_mbd_sel_tic => [:read_data_mux, :sel2]
  port [:read_data_mux, :dout] => :read_data_mux_dout

  instance :mbist_cmp, TluMbdDpCmpMacroWidth32
  port :read_data => [:mbist_cmp, :din0]
  port :mbist_cmp_din1 => [:mbist_cmp, :din1]
  port [:mbist_cmp, :dout] => :mbd_compare

  instance :pc_0_d_buf, TluMbdDpBuffMacroDbuff40xRep1StackNoneWidth46
  port :tlu_pc_0_prebuf_d => [:pc_0_d_buf, :din]
  port [:pc_0_d_buf, :dout] => :pc_0_d_buf_dout

  behavior do
    read_data <= read_data_mux_dout
    mbist_cmp_din1 <= asi_mbd_compare_data.replicate(4)
    tlu_pc_0_d <= pc_0_d_buf_dout
  end
end
