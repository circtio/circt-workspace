# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_mout_csr.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_mout_csr.v:29 (fixed configuration)
class JbiMoutCsr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_mout_csr"
  end

  output :mout_port_4_present
  output :mout_port_5_present
  output :mout_csr_err_read_to
  output :mout_nack
  output :nack_error_id, width: 4
  output :mout_csr_err_cpar
  output :mout_csr_jbi_log_par_jpar
  output :mout_csr_jbi_log_par_jpack0, width: 3
  output :mout_csr_jbi_log_par_jpack1, width: 3
  output :mout_csr_jbi_log_par_jpack4, width: 3
  output :mout_csr_jbi_log_par_jpack5, width: 3
  output :mout_csr_jbi_log_par_jreq, width: 7
  output :inj_err_j_ad, width: 4
  output :mout_min_inject_err_done
  output :mout_csr_inject_output_done
  input :alloc
  input :unused_jid, width: 4
  input :min_free
  input :min_free_jid, width: 4
  input :trans_timeout_timeval, width: 32
  input :ncio_mout_nack_pop
  input :csr_jbi_log_enb_read_to
  input :j_par
  input :j_req4_in_l_p1
  input :j_req5_in_l_p1
  input :j_req0_out_l_m1
  input :j_pack0_m1, width: 3
  input :j_pack1_m1, width: 3
  input :j_pack4_p1, width: 3
  input :j_pack5_p1, width: 3
  input :min_mout_inject_err
  input :jbi_err_inject_xormask, width: 4
  input :jbi_err_inject_errtype
  input :jbus_out_addr_cycle
  input :jbus_out_data_cycle
  input :clk
  input :rst_l

  wire :inject_error_now
  wire :inject_err_p1
  wire :set_err_req_p1
  wire :clr_err_req_p1
  wire :err_req_p1
  wire :next_inject_err_p1
  wire :cycle_type_match
  wire :next_inject_error_now_p1
  wire :inject_error_now_p1

  instance :ncrd_timeout, JbiNcrdTimeout
  port [:ncrd_timeout, :mout_nack] => :mout_nack
  port [:ncrd_timeout, :nack_error_id] => :nack_error_id
  port [:ncrd_timeout, :mout_csr_err_read_to] => :mout_csr_err_read_to
  port :alloc => [:ncrd_timeout, :ncrd_sent]
  port :unused_jid => [:ncrd_timeout, :ncrd_id]
  port :min_free => [:ncrd_timeout, :rtn_data_seen]
  port :min_free_jid => [:ncrd_timeout, :rtn_data_id]
  port :ncio_mout_nack_pop => [:ncrd_timeout, :ncio_mout_nack_pop]
  port :csr_jbi_log_enb_read_to => [:ncrd_timeout, :csr_jbi_log_enb_read_to]
  port :trans_timeout_timeval => [:ncrd_timeout, :trans_timeout_timeval]
  port :clk => [:ncrd_timeout, :clk]
  port :rst_l => [:ncrd_timeout, :rst_l]

  instance :j_par_chk, JbiJParChk
  port [:j_par_chk, :mout_csr_err_cpar] => :mout_csr_err_cpar
  port [:j_par_chk, :mout_csr_jbi_log_par_jpar] => :mout_csr_jbi_log_par_jpar
  port [:j_par_chk, :mout_csr_jbi_log_par_jpack0] => :mout_csr_jbi_log_par_jpack0
  port [:j_par_chk, :mout_csr_jbi_log_par_jpack1] => :mout_csr_jbi_log_par_jpack1
  port [:j_par_chk, :mout_csr_jbi_log_par_jpack4] => :mout_csr_jbi_log_par_jpack4
  port [:j_par_chk, :mout_csr_jbi_log_par_jpack5] => :mout_csr_jbi_log_par_jpack5
  port [:j_par_chk, :mout_csr_jbi_log_par_jreq] => :mout_csr_jbi_log_par_jreq
  port [:j_par_chk, :mout_port_4_present] => :mout_port_4_present
  port [:j_par_chk, :mout_port_5_present] => :mout_port_5_present
  port :j_par => [:j_par_chk, :j_par_p1]
  port :j_req4_in_l_p1 => [:j_par_chk, :j_req4_in_l_p1]
  port :j_req5_in_l_p1 => [:j_par_chk, :j_req5_in_l_p1]
  port :j_req0_out_l_m1 => [:j_par_chk, :j_req0_out_l_m1]
  port :j_pack0_m1 => [:j_par_chk, :j_pack0_m1]
  port :j_pack1_m1 => [:j_par_chk, :j_pack1_m1]
  port :j_pack4_p1 => [:j_par_chk, :j_pack4_p1]
  port :j_pack5_p1 => [:j_par_chk, :j_pack5_p1]
  port :clk => [:j_par_chk, :clk]
  port :rst_l => [:j_par_chk, :rst_l]

  instance :err_req_p1_reg, SrffrlNs
  port [:err_req_p1_reg, :q] => :err_req_p1
  port :set_err_req_p1 => [:err_req_p1_reg, :set]
  port :clr_err_req_p1 => [:err_req_p1_reg, :clr]
  port :rst_l => [:err_req_p1_reg, :rst_l]
  port :clk => [:err_req_p1_reg, :clk]

  instance :inject_err_p1_reg, DffNs, SIZE: 1
  port :next_inject_err_p1 => [:inject_err_p1_reg, :din]
  port :clk => [:inject_err_p1_reg, :clk]
  port [:inject_err_p1_reg, :q] => :inject_err_p1

  instance :inject_error_now_p1_reg, DffNs, SIZE: 1
  port :next_inject_error_now_p1 => [:inject_error_now_p1_reg, :din]
  port :clk => [:inject_error_now_p1_reg, :clk]
  port [:inject_error_now_p1_reg, :q] => :inject_error_now_p1

  behavior do
    set_err_req_p1 <= (min_mout_inject_err & (~inject_err_p1))
    clr_err_req_p1 <= inject_error_now
    next_inject_err_p1 <= min_mout_inject_err
    cycle_type_match <= mux(jbi_err_inject_errtype, jbus_out_addr_cycle, jbus_out_data_cycle)
    inject_error_now <= (err_req_p1 & cycle_type_match)
    inj_err_j_ad <= (jbi_err_inject_xormask & inject_error_now.replicate(4))
    next_inject_error_now_p1 <= inject_error_now
    mout_min_inject_err_done <= inject_error_now_p1
    mout_csr_inject_output_done <= inject_error_now_p1
  end
end
