# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# /*
#  * Bridge from SPARC Core to Wishbone Master
#  *
#  * (C) 2007 Simply RISC LLP
#  * AUTHOR: Fabrizio Fazzino <fabrizio.fazzino@srisc.com>
#  *
#  * LICENSE:
#  * This is a Free Hardware Design; you can redistribute it and/or
#  * modify it under the terms of the GNU General Public License
#  * version 2 as published by the Free Software Foundation.
#  * The above named program is distributed in the hope that it will
#  * be useful, but WITHOUT ANY WARRANTY; without even the implied
#  * warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#  * See the GNU General Public License for more details.
#  *
#  * DESCRIPTION:
#  * This block implements a bridge from one SPARC Core of the
#  * OpenSPARC T1 to a master interface that makes use of the
#  * Wishbone interconnect protocol.
#  * For informations about Sun Microsystems' OpenSPARC T1
#  * refer to the web site http://www.opensparc.net
#  * For informations about OpenCores' Wishbone interconnect
#  * please refer to the web site http://www.opencores.org
#  */

# design/fpga/opencores/spc2wbm.v:28 (fixed configuration)
class Spc2wbm < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "spc2wbm"
  end

  output :monitor, width: 3
  input :sys_clock_i
  input :sys_reset_i
  input :sys_interrupt_source_i, width: 6
  input :spc_req_i, width: 5
  input :spc_atom_i
  input :spc_packetout_i, width: 130
  output :spc_grant_o, width: 5
  output :spc_ready_o
  output :spc_packetin_o, width: 146
  output :spc_stallreq_o
  input :wbm_ack_i
  input :wbm_data_i, width: 64
  output :wbm_cycle_o
  output :wbm_strobe_o
  output :wbm_we_o
  output :wbm_addr_o, width: 64
  output :wbm_data_o, width: 64
  output :wbm_sel_o, width: 8

  wire :spc_req_w, width: 5
  wire :spc_atom_w
  wire :spc_atom_r
  wire :spc_packetout_w, width: 130
  wire :spc_packetout_i_save, width: 130
  wire :spc_packetout_i_save2, width: 130
  wire :spc_grant_w, width: 5
  wire :spc_packetin_w, width: 146
  wire :spc_stallreq_w
  wire :state, width: 4
  wire :spc2wbm_region, width: 5
  wire :spc2wbm_atomic
  wire :fifo_vld
  wire :fifo_vld2
  wire :spc2wbm_packet, width: 130
  wire :wbm2spc_valid
  wire :wbm2spc_type, width: 4
  wire :wbm2spc_miss
  wire :wbm2spc_error, width: 2
  wire :wbm2spc_nc
  wire :wbm2spc_thread, width: 3
  wire :wbm2spc_way_valid
  wire :wbm2spc_way, width: 2
  wire :wbm2spc_boot_fetch
  wire :wbm2spc_atomic
  wire :wbm2spc_pfl
  wire :wbm2spc_data, width: 128
  wire :wbm2spc_interrupt_source, width: 7
  wire :wbm2spc_interrupt_new
  wire :spc2wbm_req
  wire :spc2wbm_valid
  wire :spc2wbm_type, width: 5
  wire :spc2wbm_nc
  wire :spc2wbm_cpu_id, width: 3
  wire :spc2wbm_thread, width: 3
  wire :spc2wbm_invalidate
  wire :spc2wbm_way, width: 2
  wire :spc2wbm_size, width: 8
  wire :spc2wbm_addr, width: 40
  wire :spc2wbm_data, width: 64
  wire :wbm2spc_packet, width: 146
  wire :dir_rd_en
  wire :val_ic
  wire :val_dc
  wire :dc_dir_wen, width: 4
  wire :dc_dir_hit, width: 4
  wire :old_dc_hit, width: 4
  wire :ic_dir_wen, width: 5
  wire :ic_dir_hit, width: 8
  wire :old_ic_hit, width: 8
  wire :ic_dir_hit_way_enc, width: 3
  wire :dc_dir_hit_way_enc, width: 2
  wire :spc2wbm_addr_subword
  wire :spc_stallreq_d
  wire :fifo_vld_d
  wire :cas1_matched
  wire :wbm_sel_o_bytemask, width: 64
  wire :ic_dir_hit_way_enc0, width: 2
  wire :ic_dir_hit_way_enc1, width: 2
  wire :l2_dird_pa_in, width: 28
  wire :l2_dird_index, width: 7
  wire :l2_diri0_pa_in, width: 28
  wire :l2_diri0_index, width: 7
  wire :l2_diri0_pa_wr, width: 4
  wire :l2_diri0_way_hit, width: 4
  wire :l2_diri1_pa_in, width: 28
  wire :l2_diri1_index, width: 7
  wire :l2_diri1_pa_wr, width: 4
  wire :l2_diri1_way_hit, width: 4

  instance :l2_dird, L2Dir
  port :sys_clock_i => [:l2_dird, :clk]
  port :sys_reset_i => [:l2_dird, :reset]
  port :l2_dird_pa_in => [:l2_dird, :pa_in]
  port :l2_dird_index => [:l2_dird, :index]
  port :dc_dir_wen => [:l2_dird, :pa_wr]
  port :val_dc => [:l2_dird, :val]
  port [:l2_dird, :way_hit] => :dc_dir_hit
  port [:l2_dird, :dir_hit_way_enc] => :dc_dir_hit_way_enc
  port :dir_rd_en => [:l2_dird, :rd_en]

  instance :l2_diri0, L2Dir
  port :sys_clock_i => [:l2_diri0, :clk]
  port :sys_reset_i => [:l2_diri0, :reset]
  port :l2_diri0_pa_in => [:l2_diri0, :pa_in]
  port :l2_diri0_index => [:l2_diri0, :index]
  port :l2_diri0_pa_wr => [:l2_diri0, :pa_wr]
  port :val_ic => [:l2_diri0, :val]
  port [:l2_diri0, :way_hit] => :l2_diri0_way_hit
  port [:l2_diri0, :dir_hit_way_enc] => :ic_dir_hit_way_enc0
  port :dir_rd_en => [:l2_diri0, :rd_en]

  instance :l2_diri1, L2Dir
  port :sys_clock_i => [:l2_diri1, :clk]
  port :sys_reset_i => [:l2_diri1, :reset]
  port :l2_diri1_pa_in => [:l2_diri1, :pa_in]
  port :l2_diri1_index => [:l2_diri1, :index]
  port :l2_diri1_pa_wr => [:l2_diri1, :pa_wr]
  port :val_ic => [:l2_diri1, :val]
  port [:l2_diri1, :way_hit] => :l2_diri1_way_hit
  port [:l2_diri1, :dir_hit_way_enc] => :ic_dir_hit_way_enc1
  port :dir_rd_en => [:l2_diri1, :rd_en]

  sequential clock: :sys_clock_i do
    spc_packetout_i_save <= mux(((spc_packetout_i[129] & spc_stallreq_d) & (~fifo_vld)), spc_packetout_i, mux((fifo_vld & spc_stallreq_d), spc_packetout_i_save, spc_packetout_i_save2))
    spc_packetout_i_save2 <= mux((spc_packetout_i[129] & fifo_vld), spc_packetout_i, mux(fifo_vld2, spc_packetout_i_save2, lit(0, width: 130)))
    _fifo_vld_1 = mux((spc_packetout_i[129] & spc_stallreq_d), lit(1, width: 32), mux(spc_stallreq_w, fifo_vld.resize(32), fifo_vld2.resize(32)))
    fifo_vld <= _fifo_vld_1.resize(1)
    _fifo_vld2_2 = mux((spc_packetout_i[129] & fifo_vld), lit(1, width: 32), mux(spc_stallreq_w, fifo_vld2.resize(32), lit(0, width: 32)))
    fifo_vld2 <= _fifo_vld2_2.resize(1)
    spc_stallreq_d <= spc_stallreq_w
    spc_atom_r <= mux(fifo_vld, spc_atom_r, spc_atom_i)
    fifo_vld_d <= fifo_vld
  end

  sequential clock: :sys_clock_i do
    spc_packetin_o <= spc_packetin_w
    _dir_rd_en_3 = case_expr(state, {
      0 => dir_rd_en,
      1 => dir_rd_en,
      2 => dir_rd_en,
      3 => dir_rd_en,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(1, width: 1), dir_rd_en),
      5 => lit(0, width: 1),
      6 => dir_rd_en,
      7 => lit(1, width: 1),
      8 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(1, width: 1), dir_rd_en),
      9 => mux((spc2wbm_type == lit(7, width: 5)), lit(1, width: 1), dir_rd_en),
      10 => dir_rd_en,
      11 => lit(0, width: 1)
    }, default: dir_rd_en, width: 1)
    dir_rd_en <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _dir_rd_en_3)
    _spc_grant_w_4 = case_expr(state, {
      0 => spc_grant_w,
      1 => spc_grant_w,
      2 => spc2wbm_region,
      3 => lit(0, width: 5)
    }, default: spc_grant_w, width: 5)
    spc_grant_w <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 5), _spc_grant_w_4)
    _spc_ready_o_5 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), spc_ready_o, ((wbm2spc_interrupt_source != lit(0, width: 7)) & wbm2spc_interrupt_new))
    _spc_ready_o_6 = mux((wbm_ack_i.resize(32) == lit(1, width: 32)), (~(spc2wbm_type == lit(7, width: 5))), lit(0, width: 1))
    _spc_ready_o_7 = case_expr(state, {
      0 => spc_ready_o,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), lit(0, width: 1), _spc_ready_o_5),
      2 => spc_ready_o,
      3 => spc_ready_o,
      4 => spc_ready_o,
      5 => spc_ready_o,
      6 => spc_ready_o,
      7 => spc_ready_o,
      8 => lit(0, width: 1),
      9 => mux((spc2wbm_type == lit(7, width: 5)), lit(1, width: 1), spc_ready_o),
      10 => _spc_ready_o_6,
      11 => lit(1, width: 1)
    }, default: spc_ready_o, width: 1)
    spc_ready_o <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _spc_ready_o_7)
    _spc_packetin_w_8 = mux(((wbm2spc_interrupt_source != lit(0, width: 7)) & wbm2spc_interrupt_new), wbm2spc_packet, lit(0, width: 146))
    _spc_packetin_w_9 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), spc_packetin_w, _spc_packetin_w_8)
    _spc_packetin_w_10 = case_expr(state, {
      0 => wbm2spc_packet,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), lit(0, width: 146), _spc_packetin_w_9),
      2 => spc_packetin_w,
      3 => spc_packetin_w,
      4 => spc_packetin_w,
      5 => spc_packetin_w,
      6 => spc_packetin_w,
      7 => wbm2spc_packet,
      8 => spc_packetin_w,
      9 => mux((spc2wbm_type == lit(7, width: 5)), wbm2spc_packet, spc_packetin_w),
      10 => spc_packetin_w,
      11 => wbm2spc_packet
    }, default: spc_packetin_w, width: 146)
    spc_packetin_w <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 146), _spc_packetin_w_10)
    _spc_stallreq_w_11 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), lit(1, width: 1), ((wbm2spc_interrupt_source != lit(0, width: 7)) & wbm2spc_interrupt_new))
    _spc_stallreq_w_12 = case_expr(state, {
      0 => spc_stallreq_w,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), lit(1, width: 1), _spc_stallreq_w_11)
    }, default: spc_stallreq_w, width: 1)
    spc_stallreq_w <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _spc_stallreq_w_12)
    _wbm_cycle_o_13 = mux((wbm_ack_i.resize(32) == lit(1, width: 32)), mux((spc2wbm_atomic.resize(32) == lit(0, width: 32)), lit(0, width: 1), wbm_cycle_o), wbm_cycle_o)
    _wbm_cycle_o_14 = case_expr(state, {
      0 => wbm_cycle_o,
      1 => wbm_cycle_o,
      2 => wbm_cycle_o,
      3 => lit(1, width: 1),
      4 => _wbm_cycle_o_13,
      5 => lit(1, width: 1),
      6 => _wbm_cycle_o_13,
      7 => lit(1, width: 1),
      8 => _wbm_cycle_o_13,
      9 => lit(1, width: 1),
      10 => _wbm_cycle_o_13
    }, default: wbm_cycle_o, width: 1)
    wbm_cycle_o <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _wbm_cycle_o_14)
    _wbm_strobe_o_15 = case_expr(state, {
      0 => wbm_strobe_o,
      1 => wbm_strobe_o,
      2 => wbm_strobe_o,
      3 => lit(1, width: 1),
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), wbm_strobe_o),
      5 => lit(1, width: 1),
      6 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), wbm_strobe_o),
      7 => lit(1, width: 1),
      8 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), wbm_strobe_o),
      9 => lit(1, width: 1),
      10 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), wbm_strobe_o)
    }, default: wbm_strobe_o, width: 1)
    wbm_strobe_o <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _wbm_strobe_o_15)
    _wbm_we_o_16 = (((spc2wbm_type == lit(0, width: 5)) | (spc2wbm_type == lit(2, width: 5))) | (spc2wbm_type == lit(7, width: 5)))
    _wbm_we_o_17 = case_expr(spc2wbm_type, {
      16 => lit(0, width: 1),
      8 => lit(0, width: 1)
    }, default: mux(_wbm_we_o_16, mux(spc2wbm_addr[39], lit(0, width: 1), wbm_we_o), lit(1, width: 1)), width: 1)
    _wbm_we_o_18 = case_expr(state, {
      0 => wbm_we_o,
      1 => wbm_we_o,
      2 => wbm_we_o,
      3 => _wbm_we_o_17,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), wbm_we_o),
      5 => lit(0, width: 1),
      6 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), wbm_we_o),
      7 => lit(0, width: 1),
      8 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), wbm_we_o),
      9 => (spc2wbm_type == lit(7, width: 5)),
      10 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), wbm_we_o)
    }, default: wbm_we_o, width: 1)
    wbm_we_o <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _wbm_we_o_18)
    _wbm_addr_o_19 = ((~spc2wbm_addr[39]) & ((spc2wbm_type == lit(0, width: 5)) | (spc2wbm_type == lit(2, width: 5))))
    _wbm_addr_o_20 = mux(_wbm_addr_o_19, cat(spc2wbm_region, lit(0, width: 19), spc2wbm_addr[39..4], lit(0, width: 4)), cat(spc2wbm_region, lit(0, width: 19), spc2wbm_addr[39..3], lit(0, width: 3)))
    _wbm_addr_o_21 = mux((spc2wbm_type == lit(7, width: 5)), cat(spc2wbm_region, lit(0, width: 19), spc2wbm_addr), cat(spc2wbm_region, lit(0, width: 19), spc2wbm_addr[39..5], lit(24, width: 5)))
    _wbm_addr_o_22 = case_expr(state, {
      0 => wbm_addr_o,
      1 => wbm_addr_o,
      2 => wbm_addr_o,
      3 => _wbm_addr_o_20,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 64), wbm_addr_o),
      5 => cat(spc2wbm_region, lit(0, width: 19), spc2wbm_addr[39..4], lit(8, width: 4)),
      6 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 64), wbm_addr_o),
      7 => cat(spc2wbm_region, lit(0, width: 19), spc2wbm_addr[39..5], lit(16, width: 5)),
      8 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 64), wbm_addr_o),
      9 => _wbm_addr_o_21,
      10 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 64), wbm_addr_o)
    }, default: wbm_addr_o, width: 64)
    wbm_addr_o <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 64), _wbm_addr_o_22)
    _wbm_data_o_23 = case_expr(state, {
      0 => wbm_data_o,
      1 => wbm_data_o,
      2 => wbm_data_o,
      3 => spc2wbm_data,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 64), wbm_data_o),
      5 => lit(0, width: 64),
      6 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 64), wbm_data_o),
      7 => lit(0, width: 64),
      8 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 64), wbm_data_o),
      9 => mux((spc2wbm_type == lit(7, width: 5)), spc2wbm_data, lit(0, width: 64)),
      10 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 64), wbm_data_o)
    }, default: wbm_data_o, width: 64)
    wbm_data_o <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 64), _wbm_data_o_23)
    _wbm_sel_o_24 = mux((spc2wbm_region == lit(16, width: 5)), (lit(15, width: 8) << (spc2wbm_addr[2] << lit(2, width: 32))), lit(255, width: 8))
    _wbm_sel_o_25 = case_expr(spc2wbm_size, {
      0 => (lit(1, width: 8) << spc2wbm_addr[2..0]),
      1 => (lit(3, width: 8) << (spc2wbm_addr[2..1] << lit(1, width: 32))),
      2 => (lit(15, width: 8) << (spc2wbm_addr[2] << lit(2, width: 32))),
      3 => lit(255, width: 8),
      7 => lit(255, width: 8)
    }, default: lit(0, width: 8), width: 8)
    _wbm_sel_o_26 = mux(spc2wbm_addr[39], mux((spc2wbm_type == lit(0, width: 5)), _wbm_sel_o_25, spc2wbm_size), lit(255, width: 8))
    _wbm_sel_o_27 = mux(((spc2wbm_type == lit(1, width: 5)) | ((spc2wbm_type == lit(3, width: 5)) & cas1_matched)), spc2wbm_size, lit(0, width: 8))
    _wbm_sel_o_28 = case_expr(spc2wbm_type, {
      16 => _wbm_sel_o_24,
      8 => lit(255, width: 8)
    }, default: mux(_wbm_we_o_16, _wbm_sel_o_26, _wbm_sel_o_27), width: 8)
    _wbm_sel_o_29 = case_expr(state, {
      0 => wbm_sel_o,
      1 => wbm_sel_o,
      2 => wbm_sel_o,
      3 => _wbm_sel_o_28,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 8), wbm_sel_o),
      5 => lit(255, width: 8),
      6 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 8), wbm_sel_o),
      7 => lit(255, width: 8),
      8 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 8), wbm_sel_o),
      9 => mux((spc2wbm_type == lit(7, width: 5)), spc2wbm_size, lit(255, width: 8)),
      10 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 8), wbm_sel_o)
    }, default: wbm_sel_o, width: 8)
    wbm_sel_o <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 8), _wbm_sel_o_29)
    _spc2wbm_addr_subword_30 = case_expr(state, {
      0 => spc2wbm_addr_subword,
      1 => spc2wbm_addr_subword,
      2 => spc_packetout_w[68],
      3 => spc2wbm_addr[4],
      4 => spc2wbm_addr_subword,
      5 => spc2wbm_addr_subword,
      6 => spc2wbm_addr_subword,
      7 => lit(1, width: 1)
    }, default: spc2wbm_addr_subword, width: 1)
    spc2wbm_addr_subword <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _spc2wbm_addr_subword_30)
    _wbm2spc_valid_31 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), lit(1, width: 1), wbm2spc_valid)
    _wbm2spc_valid_32 = case_expr(state, {
      0 => wbm2spc_valid,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), wbm2spc_valid, _wbm2spc_valid_31),
      2 => wbm2spc_valid,
      3 => wbm2spc_valid,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(1, width: 1), wbm2spc_valid)
    }, default: wbm2spc_valid, width: 1)
    wbm2spc_valid <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(1, width: 1), _wbm2spc_valid_32)
    _wbm2spc_type_33 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), lit(7, width: 4), wbm2spc_type)
    _wbm2spc_type_34 = case_expr(spc2wbm_type, {
      16 => lit(1, width: 4),
      7 => lit(0, width: 4),
      0 => mux(spc2wbm_addr[39], lit(8, width: 4), lit(0, width: 4)),
      8 => lit(5, width: 4),
      1 => lit(4, width: 4),
      2 => lit(0, width: 4),
      3 => lit(4, width: 4)
    }, default: wbm2spc_type, width: 4)
    _wbm2spc_type_35 = mux((wbm_ack_i.resize(32) == lit(1, width: 32)), mux((spc2wbm_type == lit(7, width: 5)), lit(4, width: 4), wbm2spc_type), wbm2spc_type)
    _wbm2spc_type_36 = case_expr(state, {
      0 => wbm2spc_type,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), wbm2spc_type, _wbm2spc_type_33),
      2 => wbm2spc_type,
      3 => wbm2spc_type,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _wbm2spc_type_34, wbm2spc_type),
      5 => wbm2spc_type,
      6 => wbm2spc_type,
      7 => wbm2spc_type,
      8 => wbm2spc_type,
      9 => wbm2spc_type,
      10 => _wbm2spc_type_35
    }, default: wbm2spc_type, width: 4)
    wbm2spc_type <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(7, width: 4), _wbm2spc_type_36)
    _wbm2spc_miss_37 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), lit(0, width: 1), wbm2spc_miss)
    _wbm2spc_miss_38 = case_expr(state, {
      0 => wbm2spc_miss,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), wbm2spc_miss, _wbm2spc_miss_37),
      2 => wbm2spc_miss,
      3 => wbm2spc_miss,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), wbm2spc_miss)
    }, default: wbm2spc_miss, width: 1)
    wbm2spc_miss <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _wbm2spc_miss_38)
    _wbm2spc_error_39 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), lit(0, width: 2), wbm2spc_error)
    _wbm2spc_error_40 = case_expr(state, {
      0 => wbm2spc_error,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), wbm2spc_error, _wbm2spc_error_39),
      2 => wbm2spc_error,
      3 => wbm2spc_error,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(0, width: 2), wbm2spc_error)
    }, default: wbm2spc_error, width: 2)
    wbm2spc_error <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 2), _wbm2spc_error_40)
    _wbm2spc_nc_41 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), lit(0, width: 1), wbm2spc_nc)
    _wbm2spc_nc_42 = case_expr(state, {
      0 => wbm2spc_nc,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), wbm2spc_nc, _wbm2spc_nc_41),
      2 => wbm2spc_nc,
      3 => wbm2spc_nc,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), spc2wbm_nc, wbm2spc_nc)
    }, default: wbm2spc_nc, width: 1)
    wbm2spc_nc <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _wbm2spc_nc_42)
    _wbm2spc_thread_43 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), lit(0, width: 3), wbm2spc_thread)
    _wbm2spc_thread_44 = case_expr(state, {
      0 => wbm2spc_thread,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), wbm2spc_thread, _wbm2spc_thread_43),
      2 => wbm2spc_thread,
      3 => wbm2spc_thread,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), spc2wbm_thread, wbm2spc_thread)
    }, default: wbm2spc_thread, width: 3)
    wbm2spc_thread <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 3), _wbm2spc_thread_44)
    _wbm2spc_way_valid_45 = case_expr(spc2wbm_type, {
      16 => reduce_or(dc_dir_hit),
      7 => wbm2spc_way_valid,
      0 => mux(spc2wbm_addr[39], wbm2spc_way_valid, reduce_or(ic_dir_hit))
    }, default: wbm2spc_way_valid, width: 1)
    _wbm2spc_way_valid_46 = case_expr(state, {
      0 => wbm2spc_way_valid,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), lit(0, width: 1), wbm2spc_way_valid),
      2 => wbm2spc_way_valid,
      3 => wbm2spc_way_valid,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _wbm2spc_way_valid_45, wbm2spc_way_valid),
      5 => wbm2spc_way_valid,
      6 => wbm2spc_way_valid,
      7 => wbm2spc_way_valid,
      8 => reduce_or(dc_dir_hit)
    }, default: wbm2spc_way_valid, width: 1)
    wbm2spc_way_valid <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _wbm2spc_way_valid_46)
    _wbm2spc_way_47 = case_expr(spc2wbm_type, {
      16 => dc_dir_hit_way_enc,
      7 => wbm2spc_way,
      0 => mux(spc2wbm_addr[39], wbm2spc_way, ic_dir_hit_way_enc[2..1])
    }, default: wbm2spc_way, width: 2)
    _wbm2spc_way_48 = case_expr(state, {
      0 => wbm2spc_way,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), lit(0, width: 2), wbm2spc_way),
      2 => wbm2spc_way,
      3 => wbm2spc_way,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _wbm2spc_way_47, wbm2spc_way),
      5 => wbm2spc_way,
      6 => wbm2spc_way,
      7 => wbm2spc_way,
      8 => dc_dir_hit_way_enc
    }, default: wbm2spc_way, width: 2)
    wbm2spc_way <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 2), _wbm2spc_way_48)
    _wbm2spc_boot_fetch_49 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), lit(0, width: 1), wbm2spc_boot_fetch)
    _wbm2spc_boot_fetch_50 = case_expr(spc2wbm_type, {
      16 => wbm2spc_boot_fetch,
      7 => wbm2spc_boot_fetch,
      0 => mux(spc2wbm_addr[39], wbm2spc_boot_fetch, ic_dir_hit_way_enc[0])
    }, default: wbm2spc_boot_fetch, width: 1)
    _wbm2spc_boot_fetch_51 = mux((wbm_ack_i.resize(32) == lit(1, width: 32)), mux(spc2wbm_addr[39], (spc2wbm_region == lit(16, width: 5)), _wbm2spc_boot_fetch_50), wbm2spc_boot_fetch)
    _wbm2spc_boot_fetch_52 = case_expr(state, {
      0 => wbm2spc_boot_fetch,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), wbm2spc_boot_fetch, _wbm2spc_boot_fetch_49),
      2 => wbm2spc_boot_fetch,
      3 => wbm2spc_boot_fetch,
      4 => _wbm2spc_boot_fetch_51
    }, default: wbm2spc_boot_fetch, width: 1)
    wbm2spc_boot_fetch <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _wbm2spc_boot_fetch_52)
    _wbm2spc_atomic_53 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), lit(0, width: 1), wbm2spc_atomic)
    _wbm2spc_atomic_54 = case_expr(spc2wbm_type, {
      16 => lit(0, width: 1),
      7 => lit(1, width: 1),
      0 => lit(0, width: 1),
      8 => spc2wbm_atomic,
      1 => spc2wbm_atomic,
      2 => lit(1, width: 1),
      3 => lit(1, width: 1)
    }, default: wbm2spc_atomic, width: 1)
    _wbm2spc_atomic_55 = case_expr(state, {
      0 => wbm2spc_atomic,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), wbm2spc_atomic, _wbm2spc_atomic_53),
      2 => wbm2spc_atomic,
      3 => wbm2spc_atomic,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _wbm2spc_atomic_54, wbm2spc_atomic),
      5 => wbm2spc_atomic,
      6 => wbm2spc_atomic,
      7 => wbm2spc_atomic,
      8 => wbm2spc_atomic,
      9 => wbm2spc_atomic,
      10 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(1, width: 1), wbm2spc_atomic)
    }, default: wbm2spc_atomic, width: 1)
    wbm2spc_atomic <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _wbm2spc_atomic_55)
    _wbm2spc_pfl_56 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), lit(0, width: 1), wbm2spc_pfl)
    _wbm2spc_pfl_57 = case_expr(spc2wbm_type, {
      16 => wbm2spc_pfl,
      7 => wbm2spc_pfl,
      0 => mux(spc2wbm_addr[39], wbm2spc_pfl, spc2wbm_packet[115])
    }, default: wbm2spc_pfl, width: 1)
    _wbm2spc_pfl_58 = case_expr(state, {
      0 => wbm2spc_pfl,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), lit(0, width: 1), _wbm2spc_pfl_56),
      2 => wbm2spc_pfl,
      3 => wbm2spc_pfl,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _wbm2spc_pfl_57, wbm2spc_pfl)
    }, default: wbm2spc_pfl, width: 1)
    wbm2spc_pfl <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _wbm2spc_pfl_58)
    _wbm2spc_data_59 = cat(
      cat(wbm2spc_data[127..126], spc2wbm_packet[114], wbm2spc_data[124..0])[127..64], spc2wbm_data
    )
    _wbm2spc_data_60 = cat(
      _wbm2spc_data_59[127..68], cat(ic_dir_hit_way_enc, lit(1, width: 1)), _wbm2spc_data_59[63..0]
    )
    _wbm2spc_data_61 = cat(
      cat(_wbm2spc_data_60[127..117], spc2wbm_addr[10..6], _wbm2spc_data_60[111..0])[127..123],
      spc2wbm_addr[5..4],
      cat(_wbm2spc_data_60[127..117], spc2wbm_addr[10..6], _wbm2spc_data_60[111..0])[120..0]
    )
    _wbm2spc_data_62 = cat(
      cat(_wbm2spc_data_61[127..105], spc2wbm_addr[3], _wbm2spc_data_61[103..0])[127..104],
      spc2wbm_size, cat(_wbm2spc_data_61[127..105], spc2wbm_addr[3], _wbm2spc_data_61[103..0])[95..0]
    )
    _wbm2spc_data_63 = cat(
      mux(reduce_or(ic_dir_hit), _wbm2spc_data_62, _wbm2spc_data_59)[127..117], spc2wbm_addr[10..6],
      mux(reduce_or(ic_dir_hit), _wbm2spc_data_62, _wbm2spc_data_59)[111..0]
    )
    _wbm2spc_data_64 = cat(
      cat(_wbm2spc_data_63[127..123], spc2wbm_addr[5..4], _wbm2spc_data_63[120..0])[127..105],
      spc2wbm_addr[3],
      cat(_wbm2spc_data_63[127..123], spc2wbm_addr[5..4], _wbm2spc_data_63[120..0])[103..0]
    )
    _wbm2spc_data_65 = cat(
      cat(_wbm2spc_data_64[127..104], spc2wbm_size, _wbm2spc_data_64[95..0])[127..68],
      cat(dc_dir_hit_way_enc, lit(2, width: 2)),
      cat(_wbm2spc_data_64[127..104], spc2wbm_size, _wbm2spc_data_64[95..0])[63..0]
    )
    _wbm2spc_data_66 = mux(reduce_or(dc_dir_hit), _wbm2spc_data_65, mux(reduce_or(ic_dir_hit), _wbm2spc_data_62, _wbm2spc_data_59))
    _wbm2spc_data_67 = ((spc2wbm_addr[3].resize(32) == lit(0, width: 32)) | ((spc2wbm_addr[39].resize(32) == lit(0, width: 32)) & (spc2wbm_type != lit(7, width: 5))))
    _wbm2spc_data_68 = mux(((spc2wbm_type == lit(1, width: 5)) | (spc2wbm_type == lit(3, width: 5))), _wbm2spc_data_66, mux(_wbm2spc_data_67, cat(wbm_data_i, lit(0, width: 64)), cat(lit(0, width: 64), wbm_data_i)))
    _wbm2spc_data_69 = mux((wbm_ack_i.resize(32) == lit(1, width: 32)), cat(wbm2spc_data[127..64], wbm_data_i), wbm2spc_data)
    _wbm2spc_data_70 = mux((wbm_ack_i.resize(32) == lit(1, width: 32)), cat(wbm_data_i, lit(0, width: 64)), wbm2spc_data)
    _wbm2spc_data_71 = cat(
      cat(cat(lit(0, width: 64), wbm2spc_data[63..0])[127..64], spc2wbm_data)[127..68],
      cat(ic_dir_hit_way_enc, lit(1, width: 1)),
      cat(cat(lit(0, width: 64), wbm2spc_data[63..0])[127..64], spc2wbm_data)[63..0]
    )
    _wbm2spc_data_72 = mux(reduce_or(ic_dir_hit), _wbm2spc_data_71, cat(cat(lit(0, width: 64), wbm2spc_data[63..0])[127..64], spc2wbm_data))
    _wbm2spc_data_73 = cat(
      cat(_wbm2spc_data_72[127..117], spc2wbm_addr[10..6], _wbm2spc_data_72[111..0])[127..123],
      spc2wbm_addr[5..4],
      cat(_wbm2spc_data_72[127..117], spc2wbm_addr[10..6], _wbm2spc_data_72[111..0])[120..0]
    )
    _wbm2spc_data_74 = cat(
      cat(_wbm2spc_data_73[127..105], spc2wbm_addr[3], _wbm2spc_data_73[103..0])[127..104],
      spc2wbm_size, cat(_wbm2spc_data_73[127..105], spc2wbm_addr[3], _wbm2spc_data_73[103..0])[95..0]
    )
    _wbm2spc_data_75 = cat(
      _wbm2spc_data_74[127..68], cat(dc_dir_hit_way_enc, lit(2, width: 2)), _wbm2spc_data_74[63..0]
    )
    _wbm2spc_data_76 = mux((spc2wbm_type == lit(7, width: 5)), mux(reduce_or(dc_dir_hit), _wbm2spc_data_75, _wbm2spc_data_72), cat(wbm2spc_data[127..64], wbm_data_i))
    _wbm2spc_data_77 = case_expr(state, {
      0 => wbm2spc_data,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), lit(0, width: 128), wbm2spc_data),
      2 => wbm2spc_data,
      3 => wbm2spc_data,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _wbm2spc_data_68, wbm2spc_data),
      5 => wbm2spc_data,
      6 => _wbm2spc_data_69,
      7 => wbm2spc_data,
      8 => _wbm2spc_data_70,
      9 => wbm2spc_data,
      10 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _wbm2spc_data_76, wbm2spc_data)
    }, default: wbm2spc_data, width: 128)
    wbm2spc_data <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0x10001, width: 128), _wbm2spc_data_77)
    wbm2spc_interrupt_source <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 7), wbm2spc_interrupt_source)
    _wbm2spc_interrupt_new_78 = mux(((wbm2spc_interrupt_source != lit(0, width: 7)) & wbm2spc_interrupt_new), lit(0, width: 1), wbm2spc_interrupt_new)
    _wbm2spc_interrupt_new_79 = mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), lit(1, width: 1), _wbm2spc_interrupt_new_78)
    _wbm2spc_interrupt_new_80 = mux((spc2wbm_req.resize(32) == lit(1, width: 32)), wbm2spc_interrupt_new, _wbm2spc_interrupt_new_79)
    _wbm2spc_interrupt_new_81 = case_expr(state, {
      0 => wbm2spc_interrupt_new,
      1 => _wbm2spc_interrupt_new_80
    }, default: wbm2spc_interrupt_new, width: 1)
    wbm2spc_interrupt_new <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _wbm2spc_interrupt_new_81)
    _val_ic_82 = case_expr(spc2wbm_type, {
      16 => val_ic,
      7 => val_ic,
      0 => mux(spc2wbm_addr[39], val_ic, mux(reduce_or(ic_dir_hit), lit(0, width: 1), val_ic))
    }, default: val_ic, width: 1)
    _val_ic_83 = mux(((spc2wbm_type == lit(1, width: 5)) | (spc2wbm_type == lit(3, width: 5))), mux(reduce_or(ic_dir_hit), lit(0, width: 1), _val_ic_82), _val_ic_82)
    _val_ic_84 = mux((spc2wbm_type == lit(7, width: 5)), mux(reduce_or(ic_dir_hit), lit(0, width: 1), val_ic), val_ic)
    _val_ic_85 = case_expr(state, {
      0 => val_ic,
      1 => val_ic,
      2 => val_ic,
      3 => mux((spc2wbm_type == lit(16, width: 5)), lit(1, width: 1), val_ic),
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _val_ic_83, val_ic),
      5 => val_ic,
      6 => val_ic,
      7 => val_ic,
      8 => val_ic,
      9 => val_ic,
      10 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _val_ic_84, val_ic)
    }, default: val_ic, width: 1)
    val_ic <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _val_ic_85)
    _val_dc_86 = case_expr(spc2wbm_type, {
      3 => lit(0, width: 1),
      16 => lit(0, width: 1)
    }, default: val_dc, width: 1)
    _val_dc_87 = mux(reduce_or(dc_dir_hit), _val_dc_86, mux((spc2wbm_type == lit(16, width: 5)), lit(0, width: 1), val_dc))
    _val_dc_88 = mux(((spc2wbm_type == lit(1, width: 5)) | (spc2wbm_type == lit(3, width: 5))), _val_dc_87, mux((spc2wbm_type == lit(16, width: 5)), lit(0, width: 1), val_dc))
    _val_dc_89 = case_expr(state, {
      0 => val_dc,
      1 => val_dc,
      2 => val_dc,
      3 => mux(_wbm_addr_o_19, lit(1, width: 1), val_dc),
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _val_dc_88, val_dc),
      5 => val_dc,
      6 => val_dc,
      7 => val_dc,
      8 => mux(reduce_or(dc_dir_hit), lit(0, width: 1), val_dc)
    }, default: val_dc, width: 1)
    val_dc <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 1), _val_dc_89)
    _state_90 = mux((spc2wbm_req.resize(32) == lit(1, width: 32)), lit(2, width: 4), mux((sys_interrupt_source_i.resize(7) != wbm2spc_interrupt_source), state, lit(1, width: 4)))
    _state_91 = (((spc2wbm_type == lit(16, width: 5)) & (spc2wbm_region != lit(16, width: 5))) | (spc2wbm_type == lit(8, width: 5)))
    _state_92 = ((spc2wbm_type == lit(0, width: 5)) & ((spc2wbm_size == lit(7, width: 8)) | (spc2wbm_addr[39].resize(32) == lit(0, width: 32))))
    _state_93 = mux(((_state_91 | (spc2wbm_type == lit(2, width: 5))) | _state_92), lit(5, width: 4), mux((spc2wbm_type == lit(7, width: 5)), lit(9, width: 4), lit(11, width: 4)))
    _state_94 = mux(((spc2wbm_type == lit(16, width: 5)) & (spc2wbm_region != lit(16, width: 5))), lit(7, width: 4), lit(11, width: 4))
    _state_95 = case_expr(state, {
      0 => lit(1, width: 4),
      1 => _state_90,
      2 => lit(3, width: 4),
      3 => lit(4, width: 4),
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _state_93, lit(4, width: 4)),
      5 => lit(6, width: 4),
      6 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _state_94, lit(6, width: 4)),
      7 => lit(8, width: 4),
      8 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(9, width: 4), lit(8, width: 4)),
      9 => lit(10, width: 4),
      10 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), lit(11, width: 4), lit(10, width: 4)),
      11 => lit(1, width: 4)
    }, default: state, width: 4)
    state <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), lit(0, width: 4), _state_95)
    _dc_dir_wen_96 = case_expr(spc2wbm_way.resize(32), {
      0 => lit(1, width: 4),
      1 => lit(2, width: 4),
      2 => lit(4, width: 4)
    }, default: lit(8, width: 4), width: 4)
    _dc_dir_wen_97 = case_expr(spc2wbm_type, {
      3 => dc_dir_hit,
      16 => mux(reduce_or(dc_dir_hit), dc_dir_hit, lit(0, width: 4))
    }, default: lit(0, width: 4), width: 4)
    _dc_dir_wen_98 = mux((spc2wbm_type == lit(16, width: 5)), mux(reduce_or(dc_dir_hit), dc_dir_hit, lit(0, width: 4)), lit(0, width: 4))
    _dc_dir_wen_99 = mux(((spc2wbm_type == lit(1, width: 5)) | (spc2wbm_type == lit(3, width: 5))), mux(reduce_or(dc_dir_hit), _dc_dir_wen_97, _dc_dir_wen_98), _dc_dir_wen_98)
    _dc_dir_wen_100 = case_expr(state, {
      0 => dc_dir_wen,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), lit(0, width: 4), dc_dir_wen),
      2 => dc_dir_wen,
      3 => mux(_wbm_addr_o_19, ((~spc2wbm_nc).replicate(4) & _dc_dir_wen_96), dc_dir_wen),
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _dc_dir_wen_99, lit(0, width: 4)),
      5 => lit(0, width: 4),
      6 => dc_dir_wen,
      7 => dc_dir_wen,
      8 => mux(reduce_or(dc_dir_hit), dc_dir_hit, dc_dir_wen),
      9 => dc_dir_wen,
      10 => dc_dir_wen,
      11 => lit(0, width: 4)
    }, default: dc_dir_wen, width: 4)
    dc_dir_wen <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), dc_dir_wen, _dc_dir_wen_100)
    _ic_dir_wen_101 = mux((spc2wbm_type == lit(16, width: 5)), ((~spc2wbm_nc).replicate(5) & cat(spc2wbm_packet[114], _dc_dir_wen_96)), ic_dir_wen)
    _ic_dir_wen_102 = mux(reduce_or(l2_diri0_way_hit), cat(lit(0, width: 1), l2_diri0_way_hit), cat(lit(1, width: 1), l2_diri1_way_hit))
    _ic_dir_wen_103 = mux(spc2wbm_addr[39], lit(0, width: 5), mux(reduce_or(ic_dir_hit), _ic_dir_wen_102, lit(0, width: 5)))
    _ic_dir_wen_104 = case_expr(spc2wbm_type, {
      16 => lit(0, width: 5),
      7 => lit(0, width: 5),
      0 => _ic_dir_wen_103
    }, default: lit(0, width: 5), width: 5)
    _ic_dir_wen_105 = mux(((spc2wbm_type == lit(1, width: 5)) | (spc2wbm_type == lit(3, width: 5))), mux(reduce_or(ic_dir_hit), _ic_dir_wen_102, _ic_dir_wen_104), _ic_dir_wen_104)
    _ic_dir_wen_106 = mux((spc2wbm_type == lit(7, width: 5)), mux(reduce_or(ic_dir_hit), _ic_dir_wen_102, ic_dir_wen), ic_dir_wen)
    _ic_dir_wen_107 = case_expr(state, {
      0 => ic_dir_wen,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), lit(0, width: 5), ic_dir_wen),
      2 => ic_dir_wen,
      3 => _ic_dir_wen_101,
      4 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _ic_dir_wen_105, lit(0, width: 5)),
      5 => lit(0, width: 5),
      6 => ic_dir_wen,
      7 => ic_dir_wen,
      8 => ic_dir_wen,
      9 => ic_dir_wen,
      10 => mux((wbm_ack_i.resize(32) == lit(1, width: 32)), _ic_dir_wen_106, ic_dir_wen),
      11 => lit(0, width: 5)
    }, default: ic_dir_wen, width: 5)
    ic_dir_wen <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), ic_dir_wen, _ic_dir_wen_107)
    _spc2wbm_region_108 = case_expr(state, {
      0 => spc2wbm_region,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), spc_req_w, spc2wbm_region)
    }, default: spc2wbm_region, width: 5)
    spc2wbm_region <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), spc2wbm_region, _spc2wbm_region_108)
    _spc2wbm_atomic_109 = case_expr(state, {
      0 => spc2wbm_atomic,
      1 => mux((spc2wbm_req.resize(32) == lit(1, width: 32)), spc_atom_w, spc2wbm_atomic)
    }, default: spc2wbm_atomic, width: 1)
    spc2wbm_atomic <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), spc2wbm_atomic, _spc2wbm_atomic_109)
    _spc2wbm_packet_110 = case_expr(state, {
      0 => spc2wbm_packet,
      1 => spc2wbm_packet,
      2 => spc_packetout_w
    }, default: spc2wbm_packet, width: 130)
    spc2wbm_packet <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), spc2wbm_packet, _spc2wbm_packet_110)
    _cas1_matched_111 = (((wbm2spc_data[63..0] & wbm_sel_o_bytemask) == (spc2wbm_data & wbm_sel_o_bytemask)) & spc2wbm_addr[3])
    _cas1_matched_112 = (((wbm2spc_data[127..64] & wbm_sel_o_bytemask) == (spc2wbm_data & wbm_sel_o_bytemask)) & (~spc2wbm_addr[3]))
    _cas1_matched_113 = mux((spc2wbm_type == lit(2, width: 5)), mux(_cas1_matched_111, lit(1, width: 1), _cas1_matched_112), cas1_matched)
    _cas1_matched_114 = case_expr(state, {
      0 => cas1_matched,
      1 => cas1_matched,
      2 => cas1_matched,
      3 => cas1_matched,
      4 => cas1_matched,
      5 => cas1_matched,
      6 => cas1_matched,
      7 => cas1_matched,
      8 => cas1_matched,
      9 => cas1_matched,
      10 => cas1_matched,
      11 => _cas1_matched_113
    }, default: cas1_matched, width: 1)
    cas1_matched <= mux((sys_reset_i.resize(32) == lit(1, width: 32)), cas1_matched, _cas1_matched_114)
  end

  behavior do
    wbm_sel_o_bytemask <= cat(
      spc2wbm_size[7].replicate(8), spc2wbm_size[6].replicate(8), spc2wbm_size[5].replicate(8),
      spc2wbm_size[4].replicate(8), spc2wbm_size[3].replicate(8), spc2wbm_size[2].replicate(8),
      spc2wbm_size[1].replicate(8), spc2wbm_size[0].replicate(8)
    )
    spc2wbm_req <= ((((spc_req_w[4] | spc_req_w[3]) | spc_req_w[2]) | spc_req_w[1]) | spc_req_w[0])
    spc2wbm_valid <= spc2wbm_packet[129]
    spc2wbm_type <= spc2wbm_packet[128..124]
    spc2wbm_nc <= spc2wbm_packet[123]
    spc2wbm_cpu_id <= spc2wbm_packet[122..120]
    spc2wbm_thread <= spc2wbm_packet[119..117]
    spc2wbm_invalidate <= spc2wbm_packet[116]
    spc2wbm_way <= spc2wbm_packet[113..112]
    spc2wbm_size <= spc2wbm_packet[111..104]
    spc2wbm_addr <= spc2wbm_packet[103..64]
    spc2wbm_data <= spc2wbm_packet[63..0]
    wbm2spc_packet <= cat(
      wbm2spc_valid, wbm2spc_type, wbm2spc_miss, wbm2spc_error, wbm2spc_nc, wbm2spc_thread,
      wbm2spc_way_valid, wbm2spc_way, wbm2spc_boot_fetch, wbm2spc_atomic, wbm2spc_pfl, wbm2spc_data
    )
    spc_grant_o <= (spc_grant_w & (~spc_stallreq_o).resize(5))
    spc_atom_w <= spc_atom_r
    spc_req_w <= (spc_req_i | cat(lit(0, width: 4), (fifo_vld & (~spc_stallreq_w))))
    spc_stallreq_o <= ((spc_stallreq_w | fifo_vld) | reduce_or(spc_req_i))
    spc_packetout_w <= mux((fifo_vld | fifo_vld_d), spc_packetout_i_save, spc_packetout_i)
    ic_dir_hit_way_enc <= mux(reduce_or(l2_diri0_way_hit), cat(lit(0, width: 1), ic_dir_hit_way_enc0), cat(lit(1, width: 1), ic_dir_hit_way_enc1))
    monitor <= spc2wbm_thread
    l2_dird_pa_in <= spc2wbm_addr[38..11]
    l2_dird_index <= cat(spc2wbm_addr[10..5], spc2wbm_addr_subword)
    l2_diri0_pa_in <= spc2wbm_addr[38..11]
    l2_diri0_index <= cat(spc2wbm_addr[10..5], lit(0, width: 1))
    l2_diri0_pa_wr <= ((~ic_dir_wen[4]).replicate(4) & ic_dir_wen[3..0])
    l2_diri1_pa_in <= spc2wbm_addr[38..11]
    l2_diri1_index <= cat(spc2wbm_addr[10..5], lit(0, width: 1))
    l2_diri1_pa_wr <= (ic_dir_wen[4].replicate(4) & ic_dir_wen[3..0])
    ic_dir_hit <= cat(l2_diri1_way_hit, l2_diri0_way_hit)
  end
end
