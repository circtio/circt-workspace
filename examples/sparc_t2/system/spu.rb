# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: spu.v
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

# design/sys/iop/spc/spu/rtl/spu.v:35 (fixed configuration)
class Spu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu"
  end

  input :scan_in
  output :scan_out
  input :l2clk
  input :in_rngl_cdbus, width: 65
  output :spu_mbi_mam_fail_
  output :spu_mbi_mam_fail2_
  output :spu_mbi_arf_fail_
  output :spu_mbi_rrf_fail_
  output :spu_rngl_cdbus, width: 65
  output :spu_l15_valid
  output :spu_l15_addr, width: 36
  output :spu_l15_cpkt, width: 13
  output :spu_l15_data, width: 64
  output :spu_mult_request
  output :spu_fgu_rs1_e, width: 64
  output :spu_fgu_rs2_e, width: 64
  output :spu_fgu_fpy_ctl_d, width: 7
  output :spu_pmu_cwq_busy, width: 5
  output :spu_pmu_cwq_tid, width: 3
  output :spu_pmu_ma_busy, width: 4
  output :spu_tlu_cwq_busy
  output :spu_tlu_cwq_int_req, width: 4
  output :spu_tlu_ma_int_req, width: 5
  output :spu_tlu_mamu_err_req, width: 11
  output :spu_tlu_l2_error, width: 6

  wire :in_rngl_cdbus_d1, width: 65
  wire :in_rngl_cdbus_d2, width: 65

  behavior do
    scan_out <= scan_in
    spu_mbi_arf_fail_ <= lit(1, width: 1)
    spu_mbi_mam_fail2_ <= lit(1, width: 1)
    spu_mbi_mam_fail_ <= lit(1, width: 1)
    spu_mbi_rrf_fail_ <= lit(1, width: 1)
    in_rngl_cdbus_d1 <= in_rngl_cdbus
    in_rngl_cdbus_d2 <= in_rngl_cdbus
    spu_rngl_cdbus <= in_rngl_cdbus_d2
    spu_mult_request <= lit(0, width: 1)
    spu_fgu_rs1_e <= lit(0, width: 64)
    spu_fgu_rs2_e <= lit(0, width: 64)
    spu_fgu_fpy_ctl_d <= lit(0, width: 7)
    spu_l15_valid <= lit(0, width: 1)
    spu_l15_addr <= lit(0, width: 36)
    spu_l15_data <= lit(0, width: 64)
    spu_l15_cpkt <= lit(0, width: 13)
    spu_pmu_cwq_tid <= lit(0, width: 3)
    spu_pmu_ma_busy <= lit(0, width: 4)
    spu_pmu_cwq_busy <= lit(0, width: 5)
    spu_tlu_cwq_busy <= lit(0, width: 1)
    spu_tlu_mamu_err_req <= lit(0, width: 11)
    spu_tlu_cwq_int_req <= lit(0, width: 4)
    spu_tlu_ma_int_req <= lit(0, width: 5)
    spu_tlu_l2_error <= lit(0, width: 6)
  end
end
