# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_cxi_ctl.v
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

# design/sys/iop/spc/tlu/rtl/tlu_cxi_ctl.v:35 (fixed configuration)
class TluCxiCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_cxi_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :fls_core_running, width: 8
  input :fls_ss_request
  input :lsu_cpx_req, width: 4
  input :lsu_cpx_err, width: 2
  input :lsu_cpx_sre
  input :lsu_cpx_err_thread_id, width: 3
  input :lsu_cpx_thread_id, width: 3
  input :lsu_cpx_valid
  input :lsu_cpx_type, width: 2
  input :lsu_cpx_vector, width: 6
  input :lsu_cpx_prefetch
  input :lsu_ext_interrupt
  input :lsu_ext_int_type, width: 2
  input :lsu_ext_int_vec, width: 6
  input :lsu_ext_int_tid, width: 3
  input :trl_ss_complete, width: 8
  input :asi_irl_cleared, width: 8
  input :cth_irl_cleared, width: 64
  input :tlu_cerer_l2c_socc
  input :tlu_cerer_l2u_socu
  input :tlu_cerer_l2nd
  output :scan_out
  output :cxi_xir, width: 8
  output :cxi_ivt, width: 8
  output :cxi_wr_int_dis, width: 8
  output :cxi_int_dis_vec, width: 6
  output :cxi_l2_soc_sre
  output :cxi_l2_soc_err_type, width: 2
  output :cxi_l2_soc_tid, width: 3
  output :cxi_l2_err
  output :cxi_soc_err
  output :spc_ss_complete

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :request_lat_scanin
  wire :request_lat_scanout
  wire :cpx_err, width: 2
  wire :cpx_sre
  wire :cpx_err_thr_id, width: 3
  wire :cpx_thr_id, width: 3
  wire :cpx_req, width: 4
  wire :cpx_valid
  wire :cpx_type, width: 2
  wire :cpx_vector, width: 6
  wire :cpx_prefetch
  wire :valid_req
  wire :id_decode, width: 8
  wire :reset_type
  wire :xir_excp
  wire :ivd_lat_scanin
  wire :ivd_lat_scanout
  wire :l_ext_interrupt
  wire :l_ext_int_type, width: 2
  wire :l_ext_int_vec, width: 6
  wire :l_ext_int_tid, width: 3
  wire :ivd_decode, width: 8
  wire :irr_ne_0
  wire :hwint_type
  wire :ivt_excp
  wire :cerer_lat_scanin
  wire :cerer_lat_scanout
  wire :cerer_l2c_socc
  wire :cerer_l2u_socu
  wire :cerer_l2nd
  wire :valid_l2_err
  wire :valid_soc_err
  wire :valid_prefetch_err
  wire :step_pending_in, width: 8
  wire :step_pending, width: 8
  wire :step_pending_lat_scanin
  wire :step_pending_lat_scanout
  wire :ss_complete_in
  wire :ss_complete_lat_scanin
  wire :ss_complete_lat_scanout
  wire :ss_complete
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :request_lat_din, width: 23
  wire :request_lat_dout, width: 23
  wire :ivd_lat_din, width: 12
  wire :ivd_lat_dout, width: 12
  wire :cerer_lat_din, width: 3
  wire :cerer_lat_dout, width: 3
  wire :step_pending_lat_dout, width: 8

  instance :clkgen, TluCxiCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :request_lat, TluCxiCtlMsffCtlMacroWidth23
  port :request_lat_din => [:request_lat, :din]
  port :l1clk => [:request_lat, :l1clk]
  port :request_lat_scanin => [:request_lat, :scan_in]
  port :siclk => [:request_lat, :siclk]
  port :soclk => [:request_lat, :soclk]
  port [:request_lat, :dout] => :request_lat_dout
  port [:request_lat, :scan_out] => :request_lat_scanout

  instance :ivd_lat, TluCxiCtlMsffCtlMacroWidth12
  port :ivd_lat_din => [:ivd_lat, :din]
  port :l1clk => [:ivd_lat, :l1clk]
  port :ivd_lat_scanin => [:ivd_lat, :scan_in]
  port :siclk => [:ivd_lat, :siclk]
  port :soclk => [:ivd_lat, :soclk]
  port [:ivd_lat, :dout] => :ivd_lat_dout
  port [:ivd_lat, :scan_out] => :ivd_lat_scanout

  instance :cerer_lat, TluCxiCtlMsffCtlMacroWidth3
  port :cerer_lat_din => [:cerer_lat, :din]
  port :l1clk => [:cerer_lat, :l1clk]
  port :cerer_lat_scanin => [:cerer_lat, :scan_in]
  port :siclk => [:cerer_lat, :siclk]
  port :soclk => [:cerer_lat, :soclk]
  port [:cerer_lat, :dout] => :cerer_lat_dout
  port [:cerer_lat, :scan_out] => :cerer_lat_scanout

  instance :step_pending_lat, TluCxiCtlMsffCtlMacroWidth8
  port :step_pending_in => [:step_pending_lat, :din]
  port :l1clk => [:step_pending_lat, :l1clk]
  port :step_pending_lat_scanin => [:step_pending_lat, :scan_in]
  port :siclk => [:step_pending_lat, :siclk]
  port :soclk => [:step_pending_lat, :soclk]
  port [:step_pending_lat, :dout] => :step_pending_lat_dout
  port [:step_pending_lat, :scan_out] => :step_pending_lat_scanout

  instance :ss_complete_lat, TluCxiCtlMsffCtlMacroWidth1
  port :ss_complete_in => [:ss_complete_lat, :din]
  port :l1clk => [:ss_complete_lat, :l1clk]
  port :ss_complete_lat_scanin => [:ss_complete_lat, :scan_in]
  port :siclk => [:ss_complete_lat, :siclk]
  port :soclk => [:ss_complete_lat, :soclk]
  port [:ss_complete_lat, :dout] => :ss_complete
  port [:ss_complete_lat, :scan_out] => :ss_complete_lat_scanout

  instance :spares, TluCxiCtlSpareCtlMacroNum1
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    valid_req <= (cpx_valid & (cpx_req == lit(7, width: 4)))
    id_decode <= cat(
      (cpx_thr_id == lit(7, width: 3)), (cpx_thr_id == lit(6, width: 3)),
      (cpx_thr_id == lit(5, width: 3)), (cpx_thr_id == lit(4, width: 3)),
      (cpx_thr_id == lit(3, width: 3)), (cpx_thr_id == lit(2, width: 3)),
      (cpx_thr_id == lit(1, width: 3)), (cpx_thr_id == lit(0, width: 3))
    )
    reset_type <= (cpx_type == lit(1, width: 2))
    xir_excp <= ((valid_req & reset_type) & (cpx_vector == lit(3, width: 6)))
    cxi_xir <= (xir_excp.replicate(8) & id_decode)
    ivd_decode <= cat(
      (l_ext_int_tid == lit(7, width: 3)), (l_ext_int_tid == lit(6, width: 3)),
      (l_ext_int_tid == lit(5, width: 3)), (l_ext_int_tid == lit(4, width: 3)),
      (l_ext_int_tid == lit(3, width: 3)), (l_ext_int_tid == lit(2, width: 3)),
      (l_ext_int_tid == lit(1, width: 3)), (l_ext_int_tid == lit(0, width: 3))
    )
    irr_ne_0 <= reduce_or(cth_irl_cleared)
    hwint_type <= (l_ext_int_type == lit(0, width: 2))
    ivt_excp <= (l_ext_interrupt & hwint_type)
    cxi_ivt <= ((ivt_excp.replicate(8) & ivd_decode) | (irr_ne_0.replicate(8) & asi_irl_cleared))
    cxi_wr_int_dis <= (ivt_excp.replicate(8) & ivd_decode)
    cxi_int_dis_vec <= l_ext_int_vec
    _valid_l2_err_1 = (((cpx_err == lit(1, width: 2)) & cerer_l2c_socc) | ((cpx_err == lit(2, width: 2)) & cerer_l2u_socu))
    valid_l2_err <= ((cpx_valid & (cpx_req == lit(12, width: 4))) & (_valid_l2_err_1 | ((cpx_err == lit(3, width: 2)) & cerer_l2nd)))
    valid_soc_err <= ((cpx_valid & (cpx_req == lit(13, width: 4))) & _valid_l2_err_1)
    valid_prefetch_err <= (((cpx_valid & (cpx_req == lit(0, width: 4))) & cpx_prefetch) & (_valid_l2_err_1 | ((cpx_err == lit(3, width: 2)) & cerer_l2nd)))
    cxi_l2_soc_sre <= (((cpx_sre | ((cpx_req == lit(0, width: 4)) & cpx_prefetch)) & (cpx_err == lit(1, width: 2))) | ((cpx_req == lit(13, width: 4)) & (cpx_err == lit(2, width: 2))))
    cxi_l2_soc_err_type <= cpx_err
    cxi_l2_err <= (valid_l2_err | valid_prefetch_err)
    cxi_soc_err <= valid_soc_err
    cxi_l2_soc_tid <= cpx_err_thr_id
    step_pending_in <= (((fls_core_running & fls_ss_request.replicate(8)) | step_pending) & (~trl_ss_complete))
    ss_complete_in <= (reduce_or(step_pending) & (~reduce_or(step_pending_in)))
    spc_ss_complete <= ss_complete
    request_lat_scanin <= scan_in
    ivd_lat_scanin <= request_lat_scanout
    cerer_lat_scanin <= ivd_lat_scanout
    step_pending_lat_scanin <= cerer_lat_scanout
    ss_complete_lat_scanin <= step_pending_lat_scanout
    spares_scanin <= ss_complete_lat_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    request_lat_din <= cat(
      lsu_cpx_err, lsu_cpx_sre, lsu_cpx_err_thread_id, lsu_cpx_thread_id, lsu_cpx_req, lsu_cpx_valid,
      lsu_cpx_type, lsu_cpx_vector, lsu_cpx_prefetch
    )
    cpx_prefetch <= request_lat_dout[0]
    cpx_vector <= request_lat_dout[6..1]
    cpx_type <= request_lat_dout[8..7]
    cpx_valid <= request_lat_dout[9]
    cpx_req <= request_lat_dout[13..10]
    cpx_thr_id <= request_lat_dout[16..14]
    cpx_err_thr_id <= request_lat_dout[19..17]
    cpx_sre <= request_lat_dout[20]
    cpx_err <= request_lat_dout[22..21]
    ivd_lat_din <= cat(lsu_ext_interrupt, lsu_ext_int_type, lsu_ext_int_vec, lsu_ext_int_tid)
    l_ext_int_tid <= ivd_lat_dout[2..0]
    l_ext_int_vec <= ivd_lat_dout[8..3]
    l_ext_int_type <= ivd_lat_dout[10..9]
    l_ext_interrupt <= ivd_lat_dout[11]
    cerer_lat_din <= cat(tlu_cerer_l2c_socc, tlu_cerer_l2u_socu, tlu_cerer_l2nd)
    cerer_l2nd <= cerer_lat_dout[0]
    cerer_l2u_socu <= cerer_lat_dout[1]
    cerer_l2c_socc <= cerer_lat_dout[2]
    step_pending <= step_pending_lat_dout
  end
end
