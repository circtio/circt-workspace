# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_mast.v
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

# design/sys/iop/sparc/spu/rtl/spu_mast.v:27 (fixed configuration)
class SpuMast < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_mast"
  end

  output :spu_mast_maaddr_addrinc
  output :spu_mast_memren
  output :spu_mast_stbuf_wen
  output :spu_mast_mpa_addrinc
  output :spu_mast_streq
  output :spu_mast_done_set
  input :spu_mactl_iss_pulse_dly
  input :mactl_stop
  input :streq_ack
  input :len_neqz
  input :spu_wen_allma_stacks_ok
  input :spu_mactl_perr_set
  input :spu_mactl_stxa_force_abort
  input :se
  input :reset
  input :rclk

  wire :spu_mast_st_done
  wire :tr2rdmem_frm_wait4stdrain
  wire :ok_to_signal_cmplt
  wire :start_set
  wire :spu_mast_allow_rdmem
  wire :rd_cntr_add, width: 2
  wire :rd_cntr_q, width: 2
  wire :tr2laststreq_frm_wait4stdrain
  wire :local_kill_abort
  wire :streq_ack_dly
  wire :spu_mast_done_wen
  wire :spu_mast_done_rst
  wire :spu_mast_done_set_q
  wire :spu_mast_done_wen_dly
  wire :spu_mast_done_set_stack
  wire :state_reset
  wire :nxt_idle_state
  wire :cur_idle_state
  wire :nxt_rdmem_state
  wire :cur_rdmem_state
  wire :nxt_wait4stdrain_state
  wire :cur_wait4stdrain_state
  wire :nxt_laststreq_state
  wire :cur_laststreq_state
  wire :start_stop
  wire :tr2rdmem_frm_idle
  wire :dly_tr2rdmem_frm_idle
  wire :tr2laststreq_frm_wait4stdrain_dly
  wire :cur_rdmem_state_dly
  wire :cur_rdmem_state_dly2
  wire :cur_rdmem_state_dly3
  wire :tr2rdmem_frm_wait4stdrain_dly
  wire :tr2rdmem_frm_wait4stdrain_dly2
  wire :rd_cntr_en
  wire :rd_cntr_rst
  wire :streq_ack_ff_si
  wire :spu_mast_done_ff_din
  wire :spu_mast_done_ff_si
  wire :spu_mast_done_wen_ff_si
  wire :spu_mast_done_stack_ff_din
  wire :spu_mast_done_stack_ff_si
  wire :idle_state_ff_si
  wire :rdmem_state_ff_si
  wire :wait4stdrain_state_ff_si
  wire :laststreq_state_ff_si
  wire :dly_tr2rdmem_frm_idle_ff_si
  wire :tr2laststreq_frm_wait4stdrain_ff_si
  wire :cur_rdmem_state_ff_si
  wire :cur_rdmem_state_dly_ff_din, width: 2
  wire :cur_rdmem_state_dly_ff_q, width: 2
  wire :cur_rdmem_state_dly_ff_si, width: 2
  wire :tr2rdmem_frm_wait4stdrain_ff_si
  wire :tr2rdmem_frm_wait4stdrain_dly_ff_si
  wire :rd_cntr_ff_q, width: 2
  wire :rd_cntr_ff_si, width: 2
  wire :start_stop_ff_din
  wire :start_stop_ff_rst
  wire :start_stop_ff_si

  instance :streq_ack_ff, DffS0, SIZE: 1
  port :streq_ack => [:streq_ack_ff, :din]
  port :rclk => [:streq_ack_ff, :clk]
  port [:streq_ack_ff, :q] => :streq_ack_dly
  port :se => [:streq_ack_ff, :se]
  port :streq_ack_ff_si => [:streq_ack_ff, :si]

  instance :spu_mast_done_ff, DffreS107, SIZE: 1
  port :spu_mast_done_ff_din => [:spu_mast_done_ff, :din]
  port :spu_mast_done_rst => [:spu_mast_done_ff, :rst]
  port :spu_mast_done_wen => [:spu_mast_done_ff, :en]
  port :rclk => [:spu_mast_done_ff, :clk]
  port [:spu_mast_done_ff, :q] => :spu_mast_done_set_q
  port :se => [:spu_mast_done_ff, :se]
  port :spu_mast_done_ff_si => [:spu_mast_done_ff, :si]

  instance :spu_mast_done_wen_ff, DffS0, SIZE: 1
  port :spu_mast_done_wen => [:spu_mast_done_wen_ff, :din]
  port :rclk => [:spu_mast_done_wen_ff, :clk]
  port [:spu_mast_done_wen_ff, :q] => :spu_mast_done_wen_dly
  port :se => [:spu_mast_done_wen_ff, :se]
  port :spu_mast_done_wen_ff_si => [:spu_mast_done_wen_ff, :si]

  instance :spu_mast_done_stack_ff, DffreS107, SIZE: 1
  port :spu_mast_done_stack_ff_din => [:spu_mast_done_stack_ff, :din]
  port :spu_mast_done_rst => [:spu_mast_done_stack_ff, :rst]
  port :spu_mast_done_wen_dly => [:spu_mast_done_stack_ff, :en]
  port :rclk => [:spu_mast_done_stack_ff, :clk]
  port [:spu_mast_done_stack_ff, :q] => :spu_mast_done_set_stack
  port :se => [:spu_mast_done_stack_ff, :se]
  port :spu_mast_done_stack_ff_si => [:spu_mast_done_stack_ff, :si]

  instance :idle_state_ff, DffS0, SIZE: 1
  port :nxt_idle_state => [:idle_state_ff, :din]
  port :rclk => [:idle_state_ff, :clk]
  port [:idle_state_ff, :q] => :cur_idle_state
  port :se => [:idle_state_ff, :se]
  port :idle_state_ff_si => [:idle_state_ff, :si]

  instance :rdmem_state_ff, DffrS246, SIZE: 1
  port :nxt_rdmem_state => [:rdmem_state_ff, :din]
  port :rclk => [:rdmem_state_ff, :clk]
  port :state_reset => [:rdmem_state_ff, :rst]
  port [:rdmem_state_ff, :q] => :cur_rdmem_state
  port :se => [:rdmem_state_ff, :se]
  port :rdmem_state_ff_si => [:rdmem_state_ff, :si]

  instance :wait4stdrain_state_ff, DffrS246, SIZE: 1
  port :nxt_wait4stdrain_state => [:wait4stdrain_state_ff, :din]
  port :rclk => [:wait4stdrain_state_ff, :clk]
  port :state_reset => [:wait4stdrain_state_ff, :rst]
  port [:wait4stdrain_state_ff, :q] => :cur_wait4stdrain_state
  port :se => [:wait4stdrain_state_ff, :se]
  port :wait4stdrain_state_ff_si => [:wait4stdrain_state_ff, :si]

  instance :laststreq_state_ff, DffrS246, SIZE: 1
  port :nxt_laststreq_state => [:laststreq_state_ff, :din]
  port :rclk => [:laststreq_state_ff, :clk]
  port :state_reset => [:laststreq_state_ff, :rst]
  port [:laststreq_state_ff, :q] => :cur_laststreq_state
  port :se => [:laststreq_state_ff, :se]
  port :laststreq_state_ff_si => [:laststreq_state_ff, :si]

  instance :dly_tr2rdmem_frm_idle_ff, DffS0, SIZE: 1
  port :tr2rdmem_frm_idle => [:dly_tr2rdmem_frm_idle_ff, :din]
  port :rclk => [:dly_tr2rdmem_frm_idle_ff, :clk]
  port [:dly_tr2rdmem_frm_idle_ff, :q] => :dly_tr2rdmem_frm_idle
  port :se => [:dly_tr2rdmem_frm_idle_ff, :se]
  port :dly_tr2rdmem_frm_idle_ff_si => [:dly_tr2rdmem_frm_idle_ff, :si]

  instance :tr2laststreq_frm_wait4stdrain_ff, DffS0, SIZE: 1
  port :tr2laststreq_frm_wait4stdrain => [:tr2laststreq_frm_wait4stdrain_ff, :din]
  port :rclk => [:tr2laststreq_frm_wait4stdrain_ff, :clk]
  port [:tr2laststreq_frm_wait4stdrain_ff, :q] => :tr2laststreq_frm_wait4stdrain_dly
  port :se => [:tr2laststreq_frm_wait4stdrain_ff, :se]
  port :tr2laststreq_frm_wait4stdrain_ff_si => [:tr2laststreq_frm_wait4stdrain_ff, :si]

  instance :cur_rdmem_state_ff, DffS0, SIZE: 1
  port :cur_rdmem_state => [:cur_rdmem_state_ff, :din]
  port :rclk => [:cur_rdmem_state_ff, :clk]
  port [:cur_rdmem_state_ff, :q] => :cur_rdmem_state_dly
  port :se => [:cur_rdmem_state_ff, :se]
  port :cur_rdmem_state_ff_si => [:cur_rdmem_state_ff, :si]

  instance :cur_rdmem_state_dly_ff, DffS76, SIZE: 2
  port :cur_rdmem_state_dly_ff_din => [:cur_rdmem_state_dly_ff, :din]
  port :rclk => [:cur_rdmem_state_dly_ff, :clk]
  port [:cur_rdmem_state_dly_ff, :q] => :cur_rdmem_state_dly_ff_q
  port :se => [:cur_rdmem_state_dly_ff, :se]
  port :cur_rdmem_state_dly_ff_si => [:cur_rdmem_state_dly_ff, :si]

  instance :tr2rdmem_frm_wait4stdrain_ff, DffS0, SIZE: 1
  port :tr2rdmem_frm_wait4stdrain => [:tr2rdmem_frm_wait4stdrain_ff, :din]
  port :rclk => [:tr2rdmem_frm_wait4stdrain_ff, :clk]
  port [:tr2rdmem_frm_wait4stdrain_ff, :q] => :tr2rdmem_frm_wait4stdrain_dly
  port :se => [:tr2rdmem_frm_wait4stdrain_ff, :se]
  port :tr2rdmem_frm_wait4stdrain_ff_si => [:tr2rdmem_frm_wait4stdrain_ff, :si]

  instance :tr2rdmem_frm_wait4stdrain_dly_ff, DffS0, SIZE: 1
  port :tr2rdmem_frm_wait4stdrain_dly => [:tr2rdmem_frm_wait4stdrain_dly_ff, :din]
  port :rclk => [:tr2rdmem_frm_wait4stdrain_dly_ff, :clk]
  port [:tr2rdmem_frm_wait4stdrain_dly_ff, :q] => :tr2rdmem_frm_wait4stdrain_dly2
  port :se => [:tr2rdmem_frm_wait4stdrain_dly_ff, :se]
  port :tr2rdmem_frm_wait4stdrain_dly_ff_si => [:tr2rdmem_frm_wait4stdrain_dly_ff, :si]

  instance :rd_cntr_ff, DffreS117, SIZE: 2
  port :rd_cntr_add => [:rd_cntr_ff, :din]
  port :rd_cntr_rst => [:rd_cntr_ff, :rst]
  port :rd_cntr_en => [:rd_cntr_ff, :en]
  port :rclk => [:rd_cntr_ff, :clk]
  port [:rd_cntr_ff, :q] => :rd_cntr_ff_q
  port :se => [:rd_cntr_ff, :se]
  port :rd_cntr_ff_si => [:rd_cntr_ff, :si]

  instance :start_stop_ff, DffreS107, SIZE: 1
  port :start_stop_ff_din => [:start_stop_ff, :din]
  port :start_stop_ff_rst => [:start_stop_ff, :rst]
  port :start_stop => [:start_stop_ff, :en]
  port :rclk => [:start_stop_ff, :clk]
  port [:start_stop_ff, :q] => :start_set
  port :se => [:start_stop_ff, :se]
  port :start_stop_ff_si => [:start_stop_ff, :si]

  behavior do
    spu_mast_done_wen <= ((spu_mast_st_done | local_kill_abort) & mactl_stop)
    spu_mast_done_rst <= (reset | spu_mactl_iss_pulse_dly)
    spu_mast_done_set <= (spu_mast_done_set_q & ok_to_signal_cmplt)
    ok_to_signal_cmplt <= (spu_wen_allma_stacks_ok & spu_mast_done_set_stack)
    state_reset <= (reset | local_kill_abort)
    start_stop <= (spu_mactl_iss_pulse_dly & mactl_stop)
    spu_mast_st_done <= ((((cur_wait4stdrain_state & (~len_neqz)) & rd_cntr_q[0]) | cur_laststreq_state) & streq_ack)
    nxt_idle_state <= ((state_reset | spu_mast_st_done) | (cur_idle_state & (~start_stop)))
    tr2rdmem_frm_idle <= (cur_idle_state & start_stop)
    tr2rdmem_frm_wait4stdrain <= ((cur_wait4stdrain_state & (streq_ack | spu_mast_allow_rdmem)) & len_neqz)
    nxt_rdmem_state <= (dly_tr2rdmem_frm_idle | tr2rdmem_frm_wait4stdrain)
    nxt_wait4stdrain_state <= (cur_rdmem_state | (cur_wait4stdrain_state & (~(streq_ack | (spu_mast_allow_rdmem & len_neqz)))))
    tr2laststreq_frm_wait4stdrain <= (((cur_wait4stdrain_state & streq_ack) & (~len_neqz)) & (~rd_cntr_q[0]))
    nxt_laststreq_state <= (tr2laststreq_frm_wait4stdrain | (cur_laststreq_state & (~streq_ack)))
    spu_mast_maaddr_addrinc <= cur_rdmem_state
    spu_mast_memren <= (cur_rdmem_state & (~local_kill_abort))
    spu_mast_stbuf_wen <= cur_rdmem_state_dly
    _spu_mast_streq_1 = ((((cur_rdmem_state_dly3 & start_set) & (~rd_cntr_q[1])) | (streq_ack_dly & len_neqz)) | tr2laststreq_frm_wait4stdrain_dly)
    spu_mast_streq <= (((_spu_mast_streq_1 & (~cur_idle_state)) & (~spu_mactl_perr_set)) & (~spu_mactl_stxa_force_abort))
    local_kill_abort <= (_spu_mast_streq_1 & (spu_mactl_perr_set | spu_mactl_stxa_force_abort))
    spu_mast_mpa_addrinc <= tr2rdmem_frm_wait4stdrain_dly2
    rd_cntr_en <= cur_rdmem_state
    rd_cntr_rst <= ((state_reset | streq_ack_dly) | start_stop)
    rd_cntr_add <= (rd_cntr_q + lit(1, width: 2)).resize(2)
    spu_mast_allow_rdmem <= ((start_set & (~rd_cntr_q[1])) & cur_rdmem_state_dly3)
    streq_ack_ff_si <= lit(0, width: 1)
    spu_mast_done_ff_din <= lit(1, width: 1)
    spu_mast_done_ff_si <= lit(0, width: 1)
    spu_mast_done_wen_ff_si <= lit(0, width: 1)
    spu_mast_done_stack_ff_din <= lit(1, width: 1)
    spu_mast_done_stack_ff_si <= lit(0, width: 1)
    idle_state_ff_si <= lit(0, width: 1)
    rdmem_state_ff_si <= lit(0, width: 1)
    wait4stdrain_state_ff_si <= lit(0, width: 1)
    laststreq_state_ff_si <= lit(0, width: 1)
    dly_tr2rdmem_frm_idle_ff_si <= lit(0, width: 1)
    tr2laststreq_frm_wait4stdrain_ff_si <= lit(0, width: 1)
    cur_rdmem_state_ff_si <= lit(0, width: 1)
    cur_rdmem_state_dly_ff_din <= cat(cur_rdmem_state_dly, cur_rdmem_state_dly2)
    cur_rdmem_state_dly3 <= cur_rdmem_state_dly_ff_q[0]
    cur_rdmem_state_dly2 <= cur_rdmem_state_dly_ff_q[1]
    cur_rdmem_state_dly_ff_si <= lit(0, width: 2)
    tr2rdmem_frm_wait4stdrain_ff_si <= lit(0, width: 1)
    tr2rdmem_frm_wait4stdrain_dly_ff_si <= lit(0, width: 1)
    rd_cntr_q <= rd_cntr_ff_q
    rd_cntr_ff_si <= lit(0, width: 2)
    start_stop_ff_din <= lit(1, width: 1)
    start_stop_ff_rst <= (state_reset | streq_ack_dly)
    start_stop_ff_si <= lit(0, width: 1)
  end
end
