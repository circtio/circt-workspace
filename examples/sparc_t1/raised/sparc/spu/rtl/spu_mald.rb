# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_mald.v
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

# design/sys/iop/sparc/spu/rtl/spu_mald.v:29 (fixed configuration)
class SpuMald < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_mald"
  end

  output :spu_mald_rstln
  output :spu_mald_maaddr_addrinc
  output :spu_mald_memwen
  output :spu_mald_mpa_addrinc
  output :spu_mald_ldreq
  output :spu_mald_done
  output :spu_mald_force_mpa_add16
  output :spu_mald_done_set
  input :ld_inprog
  input :ldreq_ack
  input :ln_received
  input :len_neqz
  input :mactl_ldop
  input :spu_maaddr_mpa1maddr0
  input :spu_mactl_iss_pulse_dly
  input :spu_wen_ma_unc_err_pulse
  input :spu_mactl_stxa_force_abort
  input :se
  input :reset
  input :rclk

  wire :tr2wait4ln_frm_ldreq
  wire :local_stxa_abort
  wire :spu_mald_done_wen
  wire :spu_mald_done_rst
  wire :state_reset
  wire :nxt_idle_state
  wire :cur_idle_state
  wire :nxt_ldreq_state
  wire :cur_ldreq_state
  wire :nxt_wait4ln_state
  wire :cur_wait4ln_state
  wire :nxt_mamemwr_state
  wire :cur_mamemwr_state
  wire :nxt_chk4mpa1maddr0_state
  wire :cur_chk4mpa1maddr0_state
  wire :start_ldop
  wire :tr2mamemwr_frm_wait4ln
  wire :tr2mamemwr_frm_chk4mpa1maddr0
  wire :mald_memwen
  wire :mald_memwen_dly
  wire :spu_mald_done_ff_din
  wire :spu_mald_done_ff_si
  wire :idle_state_ff_si
  wire :ldreq_state_ff_si
  wire :wait4ln_state_ff_si
  wire :mamemwr_state_ff_si
  wire :chk4mpa1maddr0_state_ff_si
  wire :wen_dly_ff_si

  instance :spu_mald_done_ff, DffreS107, SIZE: 1
  port :spu_mald_done_ff_din => [:spu_mald_done_ff, :din]
  port :spu_mald_done_rst => [:spu_mald_done_ff, :rst]
  port :spu_mald_done_wen => [:spu_mald_done_ff, :en]
  port :rclk => [:spu_mald_done_ff, :clk]
  port [:spu_mald_done_ff, :q] => :spu_mald_done_set
  port :se => [:spu_mald_done_ff, :se]
  port :spu_mald_done_ff_si => [:spu_mald_done_ff, :si]

  instance :idle_state_ff, DffS0, SIZE: 1
  port :nxt_idle_state => [:idle_state_ff, :din]
  port :rclk => [:idle_state_ff, :clk]
  port [:idle_state_ff, :q] => :cur_idle_state
  port :se => [:idle_state_ff, :se]
  port :idle_state_ff_si => [:idle_state_ff, :si]

  instance :ldreq_state_ff, DffrS246, SIZE: 1
  port :nxt_ldreq_state => [:ldreq_state_ff, :din]
  port :rclk => [:ldreq_state_ff, :clk]
  port :state_reset => [:ldreq_state_ff, :rst]
  port [:ldreq_state_ff, :q] => :cur_ldreq_state
  port :se => [:ldreq_state_ff, :se]
  port :ldreq_state_ff_si => [:ldreq_state_ff, :si]

  instance :wait4ln_state_ff, DffrS246, SIZE: 1
  port :nxt_wait4ln_state => [:wait4ln_state_ff, :din]
  port :rclk => [:wait4ln_state_ff, :clk]
  port :state_reset => [:wait4ln_state_ff, :rst]
  port [:wait4ln_state_ff, :q] => :cur_wait4ln_state
  port :se => [:wait4ln_state_ff, :se]
  port :wait4ln_state_ff_si => [:wait4ln_state_ff, :si]

  instance :mamemwr_state_ff, DffrS246, SIZE: 1
  port :nxt_mamemwr_state => [:mamemwr_state_ff, :din]
  port :rclk => [:mamemwr_state_ff, :clk]
  port :state_reset => [:mamemwr_state_ff, :rst]
  port [:mamemwr_state_ff, :q] => :cur_mamemwr_state
  port :se => [:mamemwr_state_ff, :se]
  port :mamemwr_state_ff_si => [:mamemwr_state_ff, :si]

  instance :chk4mpa1maddr0_state_ff, DffrS246, SIZE: 1
  port :nxt_chk4mpa1maddr0_state => [:chk4mpa1maddr0_state_ff, :din]
  port :rclk => [:chk4mpa1maddr0_state_ff, :clk]
  port :state_reset => [:chk4mpa1maddr0_state_ff, :rst]
  port [:chk4mpa1maddr0_state_ff, :q] => :cur_chk4mpa1maddr0_state
  port :se => [:chk4mpa1maddr0_state_ff, :se]
  port :chk4mpa1maddr0_state_ff_si => [:chk4mpa1maddr0_state_ff, :si]

  instance :wen_dly_ff, DffrS246, SIZE: 1
  port :mald_memwen => [:wen_dly_ff, :din]
  port :rclk => [:wen_dly_ff, :clk]
  port :state_reset => [:wen_dly_ff, :rst]
  port [:wen_dly_ff, :q] => :mald_memwen_dly
  port :se => [:wen_dly_ff, :se]
  port :wen_dly_ff_si => [:wen_dly_ff, :si]

  behavior do
    spu_mald_done_wen <= (((spu_mald_done | spu_wen_ma_unc_err_pulse) | local_stxa_abort) & mactl_ldop)
    spu_mald_done_rst <= (reset | spu_mactl_iss_pulse_dly)
    state_reset <= (((reset | spu_mald_done) | spu_wen_ma_unc_err_pulse) | local_stxa_abort)
    start_ldop <= (spu_mactl_iss_pulse_dly & mactl_ldop)
    spu_mald_done <= (cur_chk4mpa1maddr0_state & (~len_neqz))
    nxt_idle_state <= ((state_reset | spu_mald_done) | (cur_idle_state & (~start_ldop)))
    _nxt_ldreq_state_1 = (((cur_chk4mpa1maddr0_state & (~spu_maaddr_mpa1maddr0)) & len_neqz) | (cur_idle_state & start_ldop))
    nxt_ldreq_state <= (_nxt_ldreq_state_1 | (cur_ldreq_state & (~ldreq_ack)))
    spu_mald_rstln <= ((((cur_mamemwr_state & ld_inprog) & len_neqz) | local_stxa_abort) | spu_wen_ma_unc_err_pulse)
    tr2wait4ln_frm_ldreq <= (cur_ldreq_state & ldreq_ack)
    nxt_wait4ln_state <= (tr2wait4ln_frm_ldreq | (cur_wait4ln_state & (~ln_received)))
    tr2mamemwr_frm_wait4ln <= (cur_wait4ln_state & ln_received)
    tr2mamemwr_frm_chk4mpa1maddr0 <= ((cur_chk4mpa1maddr0_state & spu_maaddr_mpa1maddr0) & len_neqz)
    mald_memwen <= ((tr2mamemwr_frm_wait4ln | tr2mamemwr_frm_chk4mpa1maddr0) & len_neqz)
    nxt_mamemwr_state <= mald_memwen_dly
    local_stxa_abort <= (mald_memwen_dly & spu_mactl_stxa_force_abort)
    nxt_chk4mpa1maddr0_state <= cur_mamemwr_state
    spu_mald_memwen <= nxt_mamemwr_state
    spu_mald_maaddr_addrinc <= cur_mamemwr_state
    spu_mald_mpa_addrinc <= cur_mamemwr_state
    spu_mald_force_mpa_add16 <= lit(0, width: 1)
    spu_mald_ldreq <= cur_ldreq_state
    spu_mald_done_ff_din <= lit(1, width: 1)
    spu_mald_done_ff_si <= lit(0, width: 1)
    idle_state_ff_si <= lit(0, width: 1)
    ldreq_state_ff_si <= lit(0, width: 1)
    wait4ln_state_ff_si <= lit(0, width: 1)
    mamemwr_state_ff_si <= lit(0, width: 1)
    chk4mpa1maddr0_state_ff_si <= lit(0, width: 1)
    wen_dly_ff_si <= lit(0, width: 1)
  end
end
