# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_wen.v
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

# design/sys/iop/sparc/spu/rtl/spu_wen.v:29 (fixed configuration)
class SpuWen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_wen"
  end

  output :spu_wen_maln_wen
  output :spu_wen_vld_maln
  output :spu_wen_mast_ack
  output :spu_wen_mald_ack
  output :spu_wen_ldst_pcx_vld
  output :spu_wen_allma_stacks_ok
  output :spu_wen_ma_unc_err_pulse
  output :spu_wen_ma_unc_err
  output :spu_wen_ma_cor_err
  output :spu_wen_pckt_req, width: 19
  input :spu_mald_ldreq
  input :spu_mactl_streq
  input :lsu_spu_vload_rtntyp, width: 4
  input :lsu_spu_vload_vld
  input :lsu_spu_st_ack_tid, width: 2
  input :lsu_spu_st_asop
  input :lsu_spu_st_ackvld
  input :lsu_spu_ld_ack_tid, width: 2
  input :lsu_spu_ld_asop
  input :lsu_spu_ld_ackvld
  input :spu_mald_done
  input :spu_mald_rstln
  input :lsu_spu_strm_ack_cmplt, width: 2
  input :l2_err, width: 2
  input :spu_mactl_uncerr_rst
  input :cpuid, width: 3
  input :se
  input :reset
  input :rclk

  wire :spu_wen_maln_wen_local
  wire :l2_err_q, width: 2
  wire :spu_wen_maln_wen_local_q
  wire :spu_wen_ma_unc_err_decode
  wire :spu_lsu_load_req
  wire :spu_lsu_store_req
  wire :lsu_spu_st_ack_tid_q, width: 2
  wire :lsu_spu_st_asop_q
  wire :lsu_spu_ld_ack_tid_q, width: 2
  wire :lsu_spu_ld_asop_q
  wire :spu_wen_ma_st_req_q
  wire :load_rtntyp
  wire :spu_wen_mast_ack_prequal
  wire :spu_wen_mald_ack_prequal
  wire :spu_wen_ma_reset
  wire :reset_vld_maln
  wire :lsu_spu_strm_ack_cmplt_q, width: 2
  wire :lsu_spu_st_ackvld_q
  wire :spu_wen_ma_st_req_qq
  wire :ma_stack_decr_sel
  wire :ma_stack_incr_sel
  wire :ma_stack_cntr_wen
  wire :ma_stack_cntr_q, width: 6
  wire :ma_stack_incrdecr_val, width: 6
  wire :l2_err_ff_din, width: 3
  wire :l2_err_ff_q, width: 3
  wire :l2_err_ff_si, width: 3
  wire :ma_unc_err_ff_din
  wire :ma_unc_err_ff_rst
  wire :ma_unc_err_ff_si
  wire :lsu_spu_st_ack_tid_ff_q, width: 2
  wire :lsu_spu_st_ack_tid_ff_si, width: 2
  wire :lsu_spu_st_asop_ff_si
  wire :lsu_spu_ld_ack_tid_ff_q, width: 2
  wire :lsu_spu_ld_ack_tid_ff_si, width: 2
  wire :lsu_spu_ld_asop_ff_si
  wire :spu_wen_ma_st_req_ff_si
  wire :maln_vld_bit_ff_din
  wire :maln_vld_bit_ff_si
  wire :lsu_spu_strm_ff_q, width: 2
  wire :lsu_spu_strm_ff_si, width: 2
  wire :lsu_spu_st_ackvld_ff_si
  wire :spu_wen_ma_st_req_q_ff_si
  wire :ma_stack_cntr_ff_q, width: 6
  wire :ma_stack_cntr_ff_si, width: 6
  wire :ldstreq_misc_mx_dout, width: 19
  wire :ldstreq_misc_mx_in0, width: 19
  wire :ldstreq_misc_mx_in1, width: 19

  instance :l2_err_ff, DffS67, SIZE: 3
  port :l2_err_ff_din => [:l2_err_ff, :din]
  port :rclk => [:l2_err_ff, :clk]
  port [:l2_err_ff, :q] => :l2_err_ff_q
  port :se => [:l2_err_ff, :se]
  port :l2_err_ff_si => [:l2_err_ff, :si]

  instance :ma_unc_err_ff, DffreS107, SIZE: 1
  port :ma_unc_err_ff_din => [:ma_unc_err_ff, :din]
  port :ma_unc_err_ff_rst => [:ma_unc_err_ff, :rst]
  port :spu_wen_ma_unc_err_decode => [:ma_unc_err_ff, :en]
  port :rclk => [:ma_unc_err_ff, :clk]
  port [:ma_unc_err_ff, :q] => :spu_wen_ma_unc_err
  port :se => [:ma_unc_err_ff, :se]
  port :ma_unc_err_ff_si => [:ma_unc_err_ff, :si]

  instance :lsu_spu_st_ack_tid_ff, DffS76, SIZE: 2
  port :lsu_spu_st_ack_tid => [:lsu_spu_st_ack_tid_ff, :din]
  port :rclk => [:lsu_spu_st_ack_tid_ff, :clk]
  port [:lsu_spu_st_ack_tid_ff, :q] => :lsu_spu_st_ack_tid_ff_q
  port :se => [:lsu_spu_st_ack_tid_ff, :se]
  port :lsu_spu_st_ack_tid_ff_si => [:lsu_spu_st_ack_tid_ff, :si]

  instance :lsu_spu_st_asop_ff, DffS0, SIZE: 1
  port :lsu_spu_st_asop => [:lsu_spu_st_asop_ff, :din]
  port :rclk => [:lsu_spu_st_asop_ff, :clk]
  port [:lsu_spu_st_asop_ff, :q] => :lsu_spu_st_asop_q
  port :se => [:lsu_spu_st_asop_ff, :se]
  port :lsu_spu_st_asop_ff_si => [:lsu_spu_st_asop_ff, :si]

  instance :lsu_spu_ld_ack_tid_ff, DffS76, SIZE: 2
  port :lsu_spu_ld_ack_tid => [:lsu_spu_ld_ack_tid_ff, :din]
  port :rclk => [:lsu_spu_ld_ack_tid_ff, :clk]
  port [:lsu_spu_ld_ack_tid_ff, :q] => :lsu_spu_ld_ack_tid_ff_q
  port :se => [:lsu_spu_ld_ack_tid_ff, :se]
  port :lsu_spu_ld_ack_tid_ff_si => [:lsu_spu_ld_ack_tid_ff, :si]

  instance :lsu_spu_ld_asop_ff, DffS0, SIZE: 1
  port :lsu_spu_ld_asop => [:lsu_spu_ld_asop_ff, :din]
  port :rclk => [:lsu_spu_ld_asop_ff, :clk]
  port [:lsu_spu_ld_asop_ff, :q] => :lsu_spu_ld_asop_q
  port :se => [:lsu_spu_ld_asop_ff, :se]
  port :lsu_spu_ld_asop_ff_si => [:lsu_spu_ld_asop_ff, :si]

  instance :spu_wen_ma_st_req_ff, DffS0, SIZE: 1
  port :spu_lsu_store_req => [:spu_wen_ma_st_req_ff, :din]
  port :rclk => [:spu_wen_ma_st_req_ff, :clk]
  port [:spu_wen_ma_st_req_ff, :q] => :spu_wen_ma_st_req_q
  port :se => [:spu_wen_ma_st_req_ff, :se]
  port :spu_wen_ma_st_req_ff_si => [:spu_wen_ma_st_req_ff, :si]

  instance :maln_vld_bit_ff, DffreS107, SIZE: 1
  port :maln_vld_bit_ff_din => [:maln_vld_bit_ff, :din]
  port :reset_vld_maln => [:maln_vld_bit_ff, :rst]
  port :spu_wen_maln_wen_local => [:maln_vld_bit_ff, :en]
  port :rclk => [:maln_vld_bit_ff, :clk]
  port [:maln_vld_bit_ff, :q] => :spu_wen_vld_maln
  port :se => [:maln_vld_bit_ff, :se]
  port :maln_vld_bit_ff_si => [:maln_vld_bit_ff, :si]

  instance :lsu_spu_strm_ff, DffS76, SIZE: 2
  port :lsu_spu_strm_ack_cmplt => [:lsu_spu_strm_ff, :din]
  port :rclk => [:lsu_spu_strm_ff, :clk]
  port [:lsu_spu_strm_ff, :q] => :lsu_spu_strm_ff_q
  port :se => [:lsu_spu_strm_ff, :se]
  port :lsu_spu_strm_ff_si => [:lsu_spu_strm_ff, :si]

  instance :lsu_spu_st_ackvld_ff, DffS0, SIZE: 1
  port :lsu_spu_st_ackvld => [:lsu_spu_st_ackvld_ff, :din]
  port :rclk => [:lsu_spu_st_ackvld_ff, :clk]
  port [:lsu_spu_st_ackvld_ff, :q] => :lsu_spu_st_ackvld_q
  port :se => [:lsu_spu_st_ackvld_ff, :se]
  port :lsu_spu_st_ackvld_ff_si => [:lsu_spu_st_ackvld_ff, :si]

  instance :spu_wen_ma_st_req_q_ff, DffS0, SIZE: 1
  port :spu_wen_ma_st_req_q => [:spu_wen_ma_st_req_q_ff, :din]
  port :rclk => [:spu_wen_ma_st_req_q_ff, :clk]
  port [:spu_wen_ma_st_req_q_ff, :q] => :spu_wen_ma_st_req_qq
  port :se => [:spu_wen_ma_st_req_q_ff, :se]
  port :spu_wen_ma_st_req_q_ff_si => [:spu_wen_ma_st_req_q_ff, :si]

  instance :ma_stack_cntr_ff, DffreS295, SIZE: 6
  port :ma_stack_incrdecr_val => [:ma_stack_cntr_ff, :din]
  port :reset => [:ma_stack_cntr_ff, :rst]
  port :ma_stack_cntr_wen => [:ma_stack_cntr_ff, :en]
  port :rclk => [:ma_stack_cntr_ff, :clk]
  port [:ma_stack_cntr_ff, :q] => :ma_stack_cntr_ff_q
  port :se => [:ma_stack_cntr_ff, :se]
  port :ma_stack_cntr_ff_si => [:ma_stack_cntr_ff, :si]

  instance :ldstreq_misc_mx, DpMux2es447, SIZE: 19
  port [:ldstreq_misc_mx, :dout] => :ldstreq_misc_mx_dout
  port :ldstreq_misc_mx_in0 => [:ldstreq_misc_mx, :in0]
  port :ldstreq_misc_mx_in1 => [:ldstreq_misc_mx, :in1]
  port :spu_lsu_store_req => [:ldstreq_misc_mx, :sel]

  behavior do
    spu_wen_ma_unc_err_decode <= (l2_err_q[1] & spu_wen_maln_wen_local_q)
    spu_wen_ma_unc_err_pulse <= spu_wen_ma_unc_err_decode
    spu_wen_ma_cor_err <= (((~l2_err_q[1]) & l2_err_q[0]) & spu_wen_maln_wen_local_q)
    spu_wen_ldst_pcx_vld <= (spu_mald_ldreq | spu_mactl_streq)
    spu_lsu_load_req <= spu_mald_ldreq
    spu_lsu_store_req <= spu_mactl_streq
    load_rtntyp <= (lsu_spu_vload_rtntyp == lit(2, width: 4))
    spu_wen_maln_wen <= (lsu_spu_vload_vld & load_rtntyp)
    spu_wen_maln_wen_local <= spu_wen_maln_wen
    spu_wen_mast_ack_prequal <= (((lsu_spu_st_ack_tid_q == lit(0, width: 2)) & lsu_spu_st_asop_q) & spu_lsu_store_req)
    spu_wen_mast_ack <= (lsu_spu_st_ackvld & spu_wen_mast_ack_prequal)
    spu_wen_mald_ack_prequal <= ((((lsu_spu_ld_ack_tid_q == lit(0, width: 2)) & lsu_spu_ld_asop_q) & spu_lsu_load_req) & (~spu_lsu_store_req))
    spu_wen_mald_ack <= (lsu_spu_ld_ackvld & spu_wen_mald_ack_prequal)
    spu_wen_ma_reset <= reset
    reset_vld_maln <= ((spu_wen_ma_reset | spu_mald_rstln) | spu_mald_done)
    ma_stack_decr_sel <= (lsu_spu_strm_ack_cmplt_q[0] | lsu_spu_strm_ack_cmplt_q[1])
    ma_stack_incr_sel <= (spu_wen_ma_st_req_qq & lsu_spu_st_ackvld_q)
    ma_stack_cntr_wen <= (ma_stack_incr_sel | ma_stack_decr_sel)
    ma_stack_incrdecr_val <= ((ma_stack_cntr_q + cat(lit(0, width: 5), ma_stack_incr_sel)).resize(6) - cat(lit(0, width: 4), lsu_spu_strm_ack_cmplt_q))
    spu_wen_allma_stacks_ok <= (~reduce_or(ma_stack_cntr_q))
    l2_err_ff_din <= cat(l2_err, spu_wen_maln_wen_local)
    spu_wen_maln_wen_local_q <= l2_err_ff_q[0]
    l2_err_q <= l2_err_ff_q[2..1]
    l2_err_ff_si <= lit(0, width: 3)
    ma_unc_err_ff_din <= lit(1, width: 1)
    ma_unc_err_ff_rst <= (reset | spu_mactl_uncerr_rst)
    ma_unc_err_ff_si <= lit(0, width: 1)
    lsu_spu_st_ack_tid_q <= lsu_spu_st_ack_tid_ff_q
    lsu_spu_st_ack_tid_ff_si <= lit(0, width: 2)
    lsu_spu_st_asop_ff_si <= lit(0, width: 1)
    lsu_spu_ld_ack_tid_q <= lsu_spu_ld_ack_tid_ff_q
    lsu_spu_ld_ack_tid_ff_si <= lit(0, width: 2)
    lsu_spu_ld_asop_ff_si <= lit(0, width: 1)
    spu_wen_ma_st_req_ff_si <= lit(0, width: 1)
    maln_vld_bit_ff_din <= lit(1, width: 1)
    maln_vld_bit_ff_si <= lit(0, width: 1)
    lsu_spu_strm_ack_cmplt_q <= lsu_spu_strm_ff_q
    lsu_spu_strm_ff_si <= lit(0, width: 2)
    lsu_spu_st_ackvld_ff_si <= lit(0, width: 1)
    spu_wen_ma_st_req_q_ff_si <= lit(0, width: 1)
    ma_stack_cntr_q <= ma_stack_cntr_ff_q
    ma_stack_cntr_ff_si <= lit(0, width: 6)
    spu_wen_pckt_req <= ldstreq_misc_mx_dout
    ldstreq_misc_mx_in0 <= cat(lit(9, width: 6), cpuid, lit(0, width: 1), lit(0, width: 1), lit(4, width: 8))
    ldstreq_misc_mx_in1 <= cat(lit(11, width: 6), cpuid, lit(0, width: 1), lit(0, width: 1), lit(16, width: 8))
  end
end
