# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: gkt_pqm_ctl.v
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

# design/sys/iop/spc/gkt/rtl/gkt_pqm_ctl.v:35 (fixed configuration)
class GktPqmCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "gkt_pqm_ctl"
  end

  input :l1clk
  input :scan_in
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  output :pqm_req_drop
  output :pqm_empty
  input :spc_pcx_req_pq
  input :pcx_grant

  wire :siclk
  wire :soclk
  wire :qcnt_inc, width: 2
  wire :qcnt, width: 2
  wire :qcnt_dec, width: 2
  wire :qfull
  wire :incr
  wire :decr
  wire :hold
  wire :qcnt_next, width: 2
  wire :dff_qcnt_scanin
  wire :dff_qcnt_scanout
  wire :dff_qcnt_dout, width: 2

  instance :dff_qcnt, GktPqmCtlMsffCtlMacroWidth2
  port :qcnt_next => [:dff_qcnt, :din]
  port :l1clk => [:dff_qcnt, :l1clk]
  port :dff_qcnt_scanin => [:dff_qcnt, :scan_in]
  port :siclk => [:dff_qcnt, :siclk]
  port :soclk => [:dff_qcnt, :soclk]
  port [:dff_qcnt, :dout] => :dff_qcnt_dout
  port [:dff_qcnt, :scan_out] => :dff_qcnt_scanout

  behavior do
    siclk <= spc_aclk
    soclk <= spc_bclk
    qcnt_inc <= (qcnt + lit(1, width: 2)).resize(2)
    qcnt_dec <= mux((qcnt == lit(0, width: 2)), lit(0, width: 2), (qcnt - lit(1, width: 2)))
    qfull <= qcnt[1]
    pqm_empty <= ((~qcnt[1]) & (~qcnt[0]))
    incr <= ((spc_pcx_req_pq & (~qfull)) & (~pcx_grant))
    decr <= ((~spc_pcx_req_pq) & pcx_grant)
    hold <= ((~incr) & (~decr))
    qcnt_next <= (((incr.replicate(2) & qcnt_inc) | (decr.replicate(2) & qcnt_dec)) | (hold.replicate(2) & qcnt))
    pqm_req_drop <= ((qcnt[1] & spc_pcx_req_pq) & (~pcx_grant))
    dff_qcnt_scanin <= scan_in
    scan_out <= dff_qcnt_scanout
    qcnt <= dff_qcnt_dout
  end
end
