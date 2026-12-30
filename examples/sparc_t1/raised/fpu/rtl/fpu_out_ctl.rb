# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_out_ctl.v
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

# design/sys/iop/fpu/rtl/fpu_out_ctl.v:28 (fixed configuration)
class FpuOutCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_out_ctl"
  end

  input :d8stg_fdiv_in
  input :m6stg_fmul_in
  input :a6stg_fadd_in
  input :div_id_out_in, width: 10
  input :m6stg_id_in, width: 10
  input :add_id_out_in, width: 10
  input :arst_l
  input :grst_l
  input :rclk
  output :fp_cpx_req_cq, width: 8
  output :req_thread, width: 2
  output :dest_rdy, width: 3
  output :add_dest_rdy
  output :mul_dest_rdy
  output :div_dest_rdy
  input :se
  input :si
  output :so

  wire :reset
  wire :add_req_in
  wire :add_req_step
  wire :add_req
  wire :div_req_sel
  wire :mul_req_sel
  wire :add_req_sel
  wire :out_id, width: 10
  wire :dest_rdy_in, width: 3
  wire :out_ctl_rst_l
  wire :dffrl_out_ctl_si
  wire :i_add_req_si
  wire :i_fp_cpx_req_cq_din, width: 8
  wire :i_fp_cpx_req_cq_q, width: 8
  wire :i_fp_cpx_req_cq_si, width: 8
  wire :i_req_thread_din, width: 2
  wire :i_req_thread_q, width: 2
  wire :i_req_thread_si, width: 2
  wire :i_dest_rdy_q, width: 3
  wire :i_dest_rdy_si, width: 3
  wire :i_add_dest_rdy_si
  wire :i_mul_dest_rdy_si
  wire :i_div_dest_rdy_si

  instance :dffrl_out_ctl, DffrlAsync, SIZE: 1
  port :grst_l => [:dffrl_out_ctl, :din]
  port :rclk => [:dffrl_out_ctl, :clk]
  port :arst_l => [:dffrl_out_ctl, :rst_l]
  port [:dffrl_out_ctl, :q] => :out_ctl_rst_l
  port :se => [:dffrl_out_ctl, :se]
  port :dffrl_out_ctl_si => [:dffrl_out_ctl, :si]

  instance :i_add_req, DffreS107, SIZE: 1
  port :add_req_in => [:i_add_req, :din]
  port :reset => [:i_add_req, :rst]
  port :add_req_step => [:i_add_req, :en]
  port :rclk => [:i_add_req, :clk]
  port [:i_add_req, :q] => :add_req
  port :se => [:i_add_req, :se]
  port :i_add_req_si => [:i_add_req, :si]

  instance :i_fp_cpx_req_cq, DffS99, SIZE: 8
  port :i_fp_cpx_req_cq_din => [:i_fp_cpx_req_cq, :din]
  port :rclk => [:i_fp_cpx_req_cq, :clk]
  port [:i_fp_cpx_req_cq, :q] => :i_fp_cpx_req_cq_q
  port :se => [:i_fp_cpx_req_cq, :se]
  port :i_fp_cpx_req_cq_si => [:i_fp_cpx_req_cq, :si]

  instance :i_req_thread, DffS76, SIZE: 2
  port :i_req_thread_din => [:i_req_thread, :din]
  port :rclk => [:i_req_thread, :clk]
  port [:i_req_thread, :q] => :i_req_thread_q
  port :se => [:i_req_thread, :se]
  port :i_req_thread_si => [:i_req_thread, :si]

  instance :i_dest_rdy, DffS67, SIZE: 3
  port :dest_rdy_in => [:i_dest_rdy, :din]
  port :rclk => [:i_dest_rdy, :clk]
  port [:i_dest_rdy, :q] => :i_dest_rdy_q
  port :se => [:i_dest_rdy, :se]
  port :i_dest_rdy_si => [:i_dest_rdy, :si]

  instance :i_add_dest_rdy, DffS0, SIZE: 1
  port :add_req_sel => [:i_add_dest_rdy, :din]
  port :rclk => [:i_add_dest_rdy, :clk]
  port [:i_add_dest_rdy, :q] => :add_dest_rdy
  port :se => [:i_add_dest_rdy, :se]
  port :i_add_dest_rdy_si => [:i_add_dest_rdy, :si]

  instance :i_mul_dest_rdy, DffS0, SIZE: 1
  port :mul_req_sel => [:i_mul_dest_rdy, :din]
  port :rclk => [:i_mul_dest_rdy, :clk]
  port [:i_mul_dest_rdy, :q] => :mul_dest_rdy
  port :se => [:i_mul_dest_rdy, :se]
  port :i_mul_dest_rdy_si => [:i_mul_dest_rdy, :si]

  instance :i_div_dest_rdy, DffS0, SIZE: 1
  port :div_req_sel => [:i_div_dest_rdy, :din]
  port :rclk => [:i_div_dest_rdy, :clk]
  port [:i_div_dest_rdy, :q] => :div_dest_rdy
  port :se => [:i_div_dest_rdy, :se]
  port :i_div_dest_rdy_si => [:i_div_dest_rdy, :si]

  behavior do
    reset <= (~out_ctl_rst_l)
    add_req_in <= (~add_req)
    add_req_step <= (add_req_sel | mul_req_sel)
    div_req_sel <= d8stg_fdiv_in
    mul_req_sel <= ((m6stg_fmul_in & ((~add_req) | (~a6stg_fadd_in))) & (~div_req_sel))
    add_req_sel <= ((a6stg_fadd_in & (add_req | (~m6stg_fmul_in))) & (~div_req_sel))
    out_id <= (((div_req_sel.replicate(10) & div_id_out_in) | (mul_req_sel.replicate(10) & m6stg_id_in)) | (add_req_sel.replicate(10) & add_id_out_in))
    dest_rdy_in <= cat(div_req_sel, mul_req_sel, add_req_sel)
    dffrl_out_ctl_si <= lit(0, width: 1)
    i_add_req_si <= lit(0, width: 1)
    i_fp_cpx_req_cq_din <= out_id[9..2]
    fp_cpx_req_cq <= i_fp_cpx_req_cq_q
    i_fp_cpx_req_cq_si <= lit(0, width: 8)
    i_req_thread_din <= out_id[1..0]
    req_thread <= i_req_thread_q
    i_req_thread_si <= lit(0, width: 2)
    dest_rdy <= i_dest_rdy_q
    i_dest_rdy_si <= lit(0, width: 3)
    i_add_dest_rdy_si <= lit(0, width: 1)
    i_mul_dest_rdy_si <= lit(0, width: 1)
    i_div_dest_rdy_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end
