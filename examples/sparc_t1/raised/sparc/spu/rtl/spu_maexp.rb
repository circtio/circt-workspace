# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_maexp.v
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

# design/sys/iop/sparc/spu/rtl/spu_maexp.v:22 (fixed configuration)
class SpuMaexp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_maexp"
  end

  output :spu_maexp_e_rd_oprnd_sel
  output :spu_maexp_shift_e
  output :spu_maexp_e_data_wen
  output :spu_maexp_incr_es_ptr
  output :spu_maexp_es_max_init
  output :spu_maexp_es_e_ptr_rst
  output :spu_maexp_done_set
  output :spu_maexp_memren
  output :spu_maexp_start_mulred_aequb
  output :spu_maexp_start_mulred_anoteqb
  input :spu_mactl_stxa_force_abort
  input :spu_maaddr_esmax
  input :spu_maaddr_esmod64
  input :spu_madp_e_eq_one
  input :spu_mared_red_done
  input :spu_mactl_iss_pulse_dly
  input :spu_mactl_expop
  input :spu_mactl_kill_op
  input :se
  input :reset
  input :rclk

  wire :spu_maexp_exp_done
  wire :tr2idle_frm_esmax
  wire :tr2rde_frm_idle
  wire :tr2rde_frm_esmax
  wire :tr2gotomulred1_frm_rde
  wire :tr2gotomulred1_frm_esmax
  wire :tr2echk_frm_gotomulred1
  wire :tr2gotomulred2_frm_echk
  wire :tr2esmax_frm_gotomulred2
  wire :tr2esmax_frm_echk
  wire :cur_rde_state
  wire :local_stxa_abort
  wire :spu_maexp_done_wen
  wire :spu_maexp_done_rst
  wire :state_reset
  wire :expop_start
  wire :nxt_idle_state
  wire :cur_idle_state
  wire :nxt_rde_state
  wire :nxt_gotomulred1_state
  wire :cur_gotomulred1_state
  wire :nxt_echk_state
  wire :cur_echk_state
  wire :nxt_gotomulred2_state
  wire :cur_gotomulred2_state
  wire :nxt_esmax_state
  wire :cur_esmax_state
  wire :spu_maexp_done_ff_din
  wire :spu_maexp_done_ff_si
  wire :idle_state_ff_si
  wire :rde_state_ff_si
  wire :gotomulred1_state_ff_si
  wire :echk_state_ff_si
  wire :gotomulred2_state_ff_si
  wire :esmax_state_ff_si

  instance :spu_maexp_done_ff, DffreS107, SIZE: 1
  port :spu_maexp_done_ff_din => [:spu_maexp_done_ff, :din]
  port :spu_maexp_done_rst => [:spu_maexp_done_ff, :rst]
  port :spu_maexp_done_wen => [:spu_maexp_done_ff, :en]
  port :rclk => [:spu_maexp_done_ff, :clk]
  port [:spu_maexp_done_ff, :q] => :spu_maexp_done_set
  port :se => [:spu_maexp_done_ff, :se]
  port :spu_maexp_done_ff_si => [:spu_maexp_done_ff, :si]

  instance :idle_state_ff, DffS0, SIZE: 1
  port :nxt_idle_state => [:idle_state_ff, :din]
  port :rclk => [:idle_state_ff, :clk]
  port [:idle_state_ff, :q] => :cur_idle_state
  port :se => [:idle_state_ff, :se]
  port :idle_state_ff_si => [:idle_state_ff, :si]

  instance :rde_state_ff, DffrS246, SIZE: 1
  port :nxt_rde_state => [:rde_state_ff, :din]
  port :rclk => [:rde_state_ff, :clk]
  port :state_reset => [:rde_state_ff, :rst]
  port [:rde_state_ff, :q] => :cur_rde_state
  port :se => [:rde_state_ff, :se]
  port :rde_state_ff_si => [:rde_state_ff, :si]

  instance :gotomulred1_state_ff, DffrS246, SIZE: 1
  port :nxt_gotomulred1_state => [:gotomulred1_state_ff, :din]
  port :rclk => [:gotomulred1_state_ff, :clk]
  port :state_reset => [:gotomulred1_state_ff, :rst]
  port [:gotomulred1_state_ff, :q] => :cur_gotomulred1_state
  port :se => [:gotomulred1_state_ff, :se]
  port :gotomulred1_state_ff_si => [:gotomulred1_state_ff, :si]

  instance :echk_state_ff, DffrS246, SIZE: 1
  port :nxt_echk_state => [:echk_state_ff, :din]
  port :rclk => [:echk_state_ff, :clk]
  port :state_reset => [:echk_state_ff, :rst]
  port [:echk_state_ff, :q] => :cur_echk_state
  port :se => [:echk_state_ff, :se]
  port :echk_state_ff_si => [:echk_state_ff, :si]

  instance :gotomulred2_state_ff, DffrS246, SIZE: 1
  port :nxt_gotomulred2_state => [:gotomulred2_state_ff, :din]
  port :rclk => [:gotomulred2_state_ff, :clk]
  port :state_reset => [:gotomulred2_state_ff, :rst]
  port [:gotomulred2_state_ff, :q] => :cur_gotomulred2_state
  port :se => [:gotomulred2_state_ff, :se]
  port :gotomulred2_state_ff_si => [:gotomulred2_state_ff, :si]

  instance :esmax_state_ff, DffrS246, SIZE: 1
  port :nxt_esmax_state => [:esmax_state_ff, :din]
  port :rclk => [:esmax_state_ff, :clk]
  port :state_reset => [:esmax_state_ff, :rst]
  port [:esmax_state_ff, :q] => :cur_esmax_state
  port :se => [:esmax_state_ff, :se]
  port :esmax_state_ff_si => [:esmax_state_ff, :si]

  behavior do
    spu_maexp_done_wen <= (((spu_maexp_exp_done | spu_mactl_kill_op) | local_stxa_abort) & spu_mactl_expop)
    spu_maexp_done_rst <= (reset | spu_mactl_iss_pulse_dly)
    local_stxa_abort <= (spu_mared_red_done & spu_mactl_stxa_force_abort)
    state_reset <= (((reset | spu_maexp_exp_done) | spu_mactl_kill_op) | local_stxa_abort)
    expop_start <= (spu_mactl_iss_pulse_dly & spu_mactl_expop)
    tr2idle_frm_esmax <= (spu_maaddr_esmax & cur_esmax_state)
    spu_maexp_exp_done <= tr2idle_frm_esmax
    nxt_idle_state <= ((state_reset | tr2idle_frm_esmax) | (cur_idle_state & (~expop_start)))
    tr2rde_frm_idle <= (cur_idle_state & expop_start)
    tr2rde_frm_esmax <= ((cur_esmax_state & (~spu_maaddr_esmax)) & spu_maaddr_esmod64)
    nxt_rde_state <= (tr2rde_frm_idle | tr2rde_frm_esmax)
    tr2gotomulred1_frm_rde <= cur_rde_state
    tr2gotomulred1_frm_esmax <= ((cur_esmax_state & (~spu_maaddr_esmax)) & (~spu_maaddr_esmod64))
    nxt_gotomulred1_state <= ((tr2gotomulred1_frm_rde | tr2gotomulred1_frm_esmax) | (cur_gotomulred1_state & (~spu_mared_red_done)))
    tr2echk_frm_gotomulred1 <= (cur_gotomulred1_state & spu_mared_red_done)
    nxt_echk_state <= tr2echk_frm_gotomulred1
    tr2gotomulred2_frm_echk <= (cur_echk_state & spu_madp_e_eq_one)
    nxt_gotomulred2_state <= (tr2gotomulred2_frm_echk | (cur_gotomulred2_state & (~spu_mared_red_done)))
    tr2esmax_frm_gotomulred2 <= (cur_gotomulred2_state & spu_mared_red_done)
    tr2esmax_frm_echk <= (cur_echk_state & (~spu_madp_e_eq_one))
    nxt_esmax_state <= (tr2esmax_frm_gotomulred2 | tr2esmax_frm_echk)
    spu_maexp_e_rd_oprnd_sel <= (tr2rde_frm_idle | tr2rde_frm_esmax)
    spu_maexp_memren <= spu_maexp_e_rd_oprnd_sel
    spu_maexp_shift_e <= nxt_esmax_state
    spu_maexp_e_data_wen <= (cur_rde_state | nxt_esmax_state)
    spu_maexp_incr_es_ptr <= (tr2rde_frm_esmax | tr2gotomulred1_frm_esmax)
    spu_maexp_es_max_init <= tr2rde_frm_idle
    spu_maexp_es_e_ptr_rst <= state_reset
    spu_maexp_start_mulred_aequb <= (tr2gotomulred1_frm_rde | tr2gotomulred1_frm_esmax)
    spu_maexp_start_mulred_anoteqb <= tr2gotomulred2_frm_echk
    spu_maexp_done_ff_din <= lit(1, width: 1)
    spu_maexp_done_ff_si <= lit(0, width: 1)
    idle_state_ff_si <= lit(0, width: 1)
    rde_state_ff_si <= lit(0, width: 1)
    gotomulred1_state_ff_si <= lit(0, width: 1)
    echk_state_ff_si <= lit(0, width: 1)
    gotomulred2_state_ff_si <= lit(0, width: 1)
    esmax_state_ff_si <= lit(0, width: 1)
  end
end
