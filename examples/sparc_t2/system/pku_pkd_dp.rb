# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: pku_pkd_dp.v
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

# design/sys/iop/spc/pku/rtl/pku_pkd_dp.v:35 (fixed configuration)
class PkuPkdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pku_pkd_dp"
  end

  input :dec_valid_d
  input :dec_decode_d
  input :swl_cancel_pick_p, width: 4
  input :pku_flush_buffer0, width: 4
  input :pku_raw_pick_p, width: 4
  output :pku_base_pick_p, width: 4
  output :pku_pick_p, width: 4

  wire :cancel_pick_p_, width: 4
  wire :flush_buffer0_, width: 4
  wire :valid_d_
  wire :decode_cancel
  wire :qraw_pick_, width: 4
  wire :qraw_pick, width: 4
  wire :early0, width: 4
  wire :base_pick_p_, width: 4
  wire :final_pick_p_, width: 4
  wire :inv00_dout, width: 4
  wire :inv01_dout, width: 4
  wire :nand03_dout, width: 4
  wire :inv05_dout, width: 4
  wire :nor01_din0, width: 4
  wire :nor01_dout, width: 4
  wire :nand01_dout, width: 4
  wire :inv03_dout, width: 4
  wire :nand02_dout, width: 4
  wire :inv04_dout, width: 4

  instance :inv00, PkuPkdDpInvMacroDinv12xWidth4
  port :swl_cancel_pick_p => [:inv00, :din]
  port [:inv00, :dout] => :inv00_dout

  instance :inv01, PkuPkdDpInvMacroDinv8xWidth4
  port :pku_flush_buffer0 => [:inv01, :din]
  port [:inv01, :dout] => :inv01_dout

  instance :inv02, PkuPkdDpInvMacroDinv6xWidth1
  port :dec_valid_d => [:inv02, :din]
  port [:inv02, :dout] => :valid_d_

  instance :nor02, PkuPkdDpNorMacroDnor8xPorts2Width1
  port :dec_decode_d => [:nor02, :din0]
  port :valid_d_ => [:nor02, :din1]
  port [:nor02, :dout] => :decode_cancel

  instance :nand03, PkuPkdDpNandMacroDnand12xPorts2Width4
  port :pku_raw_pick_p => [:nand03, :din0]
  port :flush_buffer0_ => [:nand03, :din1]
  port [:nand03, :dout] => :nand03_dout

  instance :inv05, PkuPkdDpInvMacroDinv8xWidth4
  port :qraw_pick_ => [:inv05, :din]
  port [:inv05, :dout] => :inv05_dout

  instance :nor01, PkuPkdDpNorMacroDnor12xPorts2Width4
  port :nor01_din0 => [:nor01, :din0]
  port :qraw_pick_ => [:nor01, :din1]
  port [:nor01, :dout] => :nor01_dout

  instance :nand01, PkuPkdDpNandMacroDnand12xPorts2Width4
  port :cancel_pick_p_ => [:nand01, :din0]
  port :qraw_pick => [:nand01, :din1]
  port [:nand01, :dout] => :nand01_dout

  instance :inv03, PkuPkdDpInvMacroDinv28xWidth4
  port :base_pick_p_ => [:inv03, :din]
  port [:inv03, :dout] => :inv03_dout

  instance :nand02, PkuPkdDpNandMacroDnand20xPorts2Width4
  port :cancel_pick_p_ => [:nand02, :din0]
  port :early0 => [:nand02, :din1]
  port [:nand02, :dout] => :nand02_dout

  instance :inv04, PkuPkdDpInvMacroDinv56xWidth4
  port :final_pick_p_ => [:inv04, :din]
  port [:inv04, :dout] => :inv04_dout

  behavior do
    cancel_pick_p_ <= inv00_dout
    flush_buffer0_ <= inv01_dout
    qraw_pick_ <= nand03_dout
    qraw_pick <= inv05_dout
    nor01_din0 <= decode_cancel.replicate(4)
    early0 <= nor01_dout
    base_pick_p_ <= nand01_dout
    pku_base_pick_p <= inv03_dout
    final_pick_p_ <= nand02_dout
    pku_pick_p <= inv04_dout
  end
end
