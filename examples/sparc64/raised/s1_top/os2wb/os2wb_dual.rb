# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# //////////////////////////////////////////////////////////////////////////////////
# // Company:  (C) Athree, 2009
# // Engineer: Dmitry Rozhdestvenskiy
# // Email dmitry.rozhdestvenskiy@srisc.com dmitryr@a3.spb.ru divx4log@narod.ru
# //
# // Design Name:    Bridge from SPARC Core to Wishbone Master
# // Module Name:    os2wb
# // Project Name:   SPARC SoC single-core
# //
# // LICENSE:
# // This is a Free Hardware Design; you can redistribute it and/or
# // modify it under the terms of the GNU General Public License
# // version 2 as published by the Free Software Foundation.
# // The above named program is distributed in the hope that it will
# // be useful, but WITHOUT ANY WARRANTY; without even the implied
# // warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
# // See the GNU General Public License for more details.
# //
# //////////////////////////////////////////////////////////////////////////////////

# os2wb/os2wb_dual.v:21 (fixed configuration)
class Os2wbDual < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "os2wb_dual"
  end

  input :clk
  input :rstn
  input :pcx_req, width: 5
  input :pcx_atom
  input :pcx_data, width: 124
  output :pcx_grant, width: 5
  output :cpx_ready
  output :cpx_packet, width: 145
  input :pcx1_req, width: 5
  input :pcx1_atom
  input :pcx1_data, width: 124
  output :pcx1_grant, width: 5
  output :cpx1_ready
  output :cpx1_packet, width: 145
  input :wb_data_i, width: 64
  input :wb_ack
  output :wb_cycle
  output :wb_strobe
  output :wb_we
  output :wb_sel, width: 8
  output :wb_addr, width: 64
  output :wb_data_o, width: 64
  output :fp_pcx, width: 124
  output :fp_req
  input :fp_cpx, width: 145
  input :fp_rdy
  input :eth_int

  wire :pcx_packet_d, width: 124
  wire :pcx_packet_2nd, width: 124
  wire :pcx_req_d, width: 5
  wire :pcx_atom_d
  wire :state, width: 5
  wire :cpx_packet_1, width: 145
  wire :cpx_packet_2, width: 145
  wire :cpx_two_packet
  wire :inval_vect0, width: 112
  wire :inval_vect1, width: 112
  wire :othercachehit, width: 2
  wire :othercpuhit, width: 2
  wire :wayval0, width: 2
  wire :wayval1, width: 2
  wire :cache_init
  wire :dcache0_hit, width: 4
  wire :dcache1_hit, width: 4
  wire :icache_hit, width: 4
  wire :multi_hit
  wire :multi_hit1
  wire :eth_int_d
  wire :eth_int_send
  wire :eth_int_sent
  wire :cnt, width: 4
  wire :pcx_data_fifo, width: 130
  wire :pcx_fifo_empty
  wire :pcx_req_1, width: 5
  wire :pcx_req_2, width: 5
  wire :pcx_atom_1
  wire :pcx_atom_2
  wire :pcx_data_123_d
  wire :pcx1_data_fifo, width: 130
  wire :pcx1_fifo_empty
  wire :pcx1_req_1, width: 5
  wire :pcx1_req_2, width: 5
  wire :pcx1_atom_1
  wire :pcx1_atom_2
  wire :pcx1_data_123_d
  wire :fifo_rd
  wire :fifo_rd1
  wire :cpu
  wire :cpu2
  wire :wb_ack_d
  wire :pcx_packet, width: 124
  wire :ready
  wire :pcx_fifo_inst_aclr
  wire :pcx_fifo_inst_data, width: 130
  wire :pcx_fifo_inst_wrreq
  wire :pcx_fifo_inst1_aclr
  wire :pcx_fifo_inst1_data, width: 130
  wire :pcx_fifo_inst1_wrreq
  wire :l1dir_inst_reset
  wire :l1dir_inst_strobe
  wire :l1dir_inst_way, width: 2
  wire :l1dir_inst_address, width: 40
  wire :l1dir_inst_load
  wire :l1dir_inst_ifill
  wire :l1dir_inst_store
  wire :l1dir_inst_cas
  wire :l1dir_inst_swap
  wire :l1dir_inst_strload
  wire :l1dir_inst_strstore
  wire :l1dir_inst_cacheable
  wire :l1dir_inst_prefetch
  wire :l1dir_inst_invalidate
  wire :l1dir_inst_blockstore

  instance :pcx_fifo_inst, PcxFifo
  port :pcx_fifo_inst_aclr => [:pcx_fifo_inst, :aclr]
  port :clk => [:pcx_fifo_inst, :clock]
  port :pcx_fifo_inst_data => [:pcx_fifo_inst, :data]
  port :fifo_rd => [:pcx_fifo_inst, :rdreq]
  port :pcx_fifo_inst_wrreq => [:pcx_fifo_inst, :wrreq]
  port [:pcx_fifo_inst, :empty] => :pcx_fifo_empty
  port [:pcx_fifo_inst, :q] => :pcx_data_fifo

  instance :pcx_fifo_inst1, PcxFifo
  port :pcx_fifo_inst1_aclr => [:pcx_fifo_inst1, :aclr]
  port :clk => [:pcx_fifo_inst1, :clock]
  port :pcx_fifo_inst1_data => [:pcx_fifo_inst1, :data]
  port :fifo_rd1 => [:pcx_fifo_inst1, :rdreq]
  port :pcx_fifo_inst1_wrreq => [:pcx_fifo_inst1, :wrreq]
  port [:pcx_fifo_inst1, :empty] => :pcx1_fifo_empty
  port [:pcx_fifo_inst1, :q] => :pcx1_data_fifo

  instance :l1dir_inst, L1dir
  port :clk => [:l1dir_inst, :clk]
  port :l1dir_inst_reset => [:l1dir_inst, :reset]
  port :cpu => [:l1dir_inst, :cpu]
  port :l1dir_inst_strobe => [:l1dir_inst, :strobe]
  port :l1dir_inst_way => [:l1dir_inst, :way]
  port :l1dir_inst_address => [:l1dir_inst, :address]
  port :l1dir_inst_load => [:l1dir_inst, :load]
  port :l1dir_inst_ifill => [:l1dir_inst, :ifill]
  port :l1dir_inst_store => [:l1dir_inst, :store]
  port :l1dir_inst_cas => [:l1dir_inst, :cas]
  port :l1dir_inst_swap => [:l1dir_inst, :swap]
  port :l1dir_inst_strload => [:l1dir_inst, :strload]
  port :l1dir_inst_strstore => [:l1dir_inst, :strstore]
  port :l1dir_inst_cacheable => [:l1dir_inst, :cacheable]
  port :l1dir_inst_prefetch => [:l1dir_inst, :prefetch]
  port :l1dir_inst_invalidate => [:l1dir_inst, :invalidate]
  port :l1dir_inst_blockstore => [:l1dir_inst, :blockstore]
  port [:l1dir_inst, :inval_vect0] => :inval_vect0
  port [:l1dir_inst, :inval_vect1] => :inval_vect1
  port [:l1dir_inst, :othercachehit] => :othercachehit
  port [:l1dir_inst, :othercpuhit] => :othercpuhit
  port [:l1dir_inst, :wayval0] => :wayval0
  port [:l1dir_inst, :wayval1] => :wayval1
  port [:l1dir_inst, :ready] => :ready

  sequential clock: :clk do
    pcx_req_1 <= pcx_req
    pcx_atom_1 <= pcx_atom
    pcx_atom_2 <= pcx_atom_1
    pcx_req_2 <= mux(pcx_atom_1, pcx_req_1, lit(0, width: 5))
    pcx_grant <= (pcx_req_1 | pcx_req_2)
    pcx_data_123_d <= pcx_data[123]
    pcx1_req_1 <= pcx1_req
    pcx1_atom_1 <= pcx1_atom
    pcx1_atom_2 <= pcx1_atom_1
    pcx1_req_2 <= mux(pcx1_atom_1, pcx1_req_1, lit(0, width: 5))
    pcx1_grant <= (pcx1_req_1 | pcx1_req_2)
    pcx1_data_123_d <= pcx1_data[123]
  end

  sequential clock: :clk, reset: :rstn, reset_active_low: true,
             reset_values: { eth_int_send: 0 } do
    wb_ack_d <= mux((~rstn), wb_ack_d, wb_ack)
    eth_int_d <= mux((~rstn), eth_int_d, eth_int)
    eth_int_send <= mux((eth_int & (~eth_int_d)), lit(1, width: 1), mux(eth_int_sent, lit(0, width: 1), eth_int_send))
  end

  sequential clock: :clk, reset: :rstn, reset_active_low: true,
             reset_values: { state: 4, cpx_ready: 0, fifo_rd: 0, cpx_packet: 0, wb_cycle: 0, wb_strobe: 0, wb_we: 0, wb_sel: 0, wb_addr: 0, wb_data_o: 0, pcx_packet_d: 0, fp_pcx: 0, fp_req: 0 } do
    _wb_cycle_1 = mux((pcx_packet_d[111] == lit(1, width: 1)), wb_cycle, mux((pcx_packet_d[122..118] != lit(9, width: 5)), lit(1, width: 1), wb_cycle))
    _wb_cycle_2 = case_expr(pcx_packet_d[122..118], {
      0 => mux((~pcx_req_d[4]), wb_cycle, lit(0, width: 1)),
      1 => lit(0, width: 1),
      2 => wb_cycle,
      4 => wb_cycle,
      5 => lit(0, width: 1),
      6 => wb_cycle,
      16 => mux(pcx_req_d[4], lit(0, width: 1), wb_cycle)
    }, default: lit(0, width: 1), width: 1)
    _wb_cycle_3 = mux(((pcx_packet_d[122..118] != lit(0, width: 5)) & (pcx_packet_d[122..118] != lit(4, width: 5))), wb_cycle, lit(0, width: 1))
    _wb_cycle_4 = mux((wb_ack.resize(32) == lit(1, width: 32)), mux((pcx_packet_d[122..118] == lit(16, width: 5)), wb_cycle, lit(0, width: 1)), wb_cycle)
    _wb_cycle_5 = mux((wb_addr[39..0] < (pcx_packet_d[103..64] + lit(56, width: 40)).resize(40)), wb_cycle, lit(0, width: 1))
    wb_cycle <= case_expr(state, {
      0 => lit(1, width: 1),
      1 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), wb_cycle, lit(0, width: 1)), wb_cycle),
      2 => lit(1, width: 1),
      3 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), wb_cycle, lit(0, width: 1)), wb_cycle),
      4 => lit(1, width: 1),
      5 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), wb_cycle, lit(0, width: 1)), wb_cycle),
      6 => wb_cycle,
      7 => wb_cycle,
      8 => wb_cycle,
      9 => wb_cycle,
      10 => _wb_cycle_1,
      11 => wb_cycle,
      23 => mux((wb_ack | wb_ack_d), _wb_cycle_2, wb_cycle),
      12 => wb_cycle,
      13 => mux((wb_ack.resize(32) == lit(1, width: 32)), _wb_cycle_3, wb_cycle),
      31 => wb_cycle,
      14 => wb_cycle,
      15 => _wb_cycle_4,
      16 => wb_cycle,
      17 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 1), wb_cycle),
      18 => wb_cycle,
      19 => mux(wb_ack, _wb_cycle_5, wb_cycle)
    }, default: wb_cycle, width: 1)
    _wb_strobe_6 = mux((pcx_packet_d[111] == lit(1, width: 1)), wb_strobe, mux((pcx_packet_d[122..118] != lit(9, width: 5)), lit(1, width: 1), wb_strobe))
    wb_strobe <= case_expr(state, {
      0 => lit(1, width: 1),
      1 => mux(wb_ack, lit(0, width: 1), wb_strobe),
      2 => lit(1, width: 1),
      3 => mux(wb_ack, lit(0, width: 1), wb_strobe),
      4 => lit(1, width: 1),
      5 => mux(wb_ack, lit(0, width: 1), wb_strobe),
      6 => wb_strobe,
      7 => wb_strobe,
      8 => wb_strobe,
      9 => wb_strobe,
      10 => _wb_strobe_6,
      11 => wb_strobe,
      23 => mux((wb_ack | wb_ack_d), lit(0, width: 1), wb_strobe),
      12 => lit(1, width: 1),
      13 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 1), wb_strobe),
      31 => wb_strobe,
      14 => lit(1, width: 1),
      15 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 1), wb_strobe),
      16 => lit(1, width: 1),
      17 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 1), wb_strobe),
      18 => lit(1, width: 1),
      19 => mux(wb_ack, lit(0, width: 1), wb_strobe),
      20 => lit(1, width: 1)
    }, default: wb_strobe, width: 1)
    _wb_sel_7 = cat(
      cat(wb_sel[7..2], pcx_packet[113..112])[7..3], lit(1, width: 1),
      cat(wb_sel[7..2], pcx_packet[113..112])[1..0]
    )
    _wb_sel_8 = case_expr(pcx_packet_d[66..64], {
      0 => lit(128, width: 8),
      1 => lit(64, width: 8),
      2 => lit(32, width: 8),
      3 => lit(16, width: 8),
      4 => lit(8, width: 8),
      5 => lit(4, width: 8),
      6 => lit(2, width: 8)
    }, default: lit(1, width: 8), width: 8)
    _wb_sel_9 = case_expr(pcx_packet_d[66..65], {
      0 => lit(192, width: 8),
      1 => lit(48, width: 8),
      2 => lit(12, width: 8)
    }, default: lit(3, width: 8), width: 8)
    _wb_sel_10 = case_expr(pcx_packet_d[106..104], {
      0 => _wb_sel_8,
      1 => _wb_sel_9,
      2 => mux((pcx_packet_d[66].resize(32) == lit(0, width: 32)), lit(240, width: 8), lit(15, width: 8)),
      3 => lit(255, width: 8),
      4 => lit(255, width: 8),
      7 => lit(255, width: 8)
    }, default: lit(90, width: 8), width: 8)
    _wb_sel_11 = case_expr(pcx_packet_d[106..104], {
      0 => _wb_sel_8,
      1 => _wb_sel_9,
      2 => mux((pcx_packet_d[66].resize(32) == lit(0, width: 32)), lit(240, width: 8), lit(15, width: 8)),
      3 => lit(255, width: 8)
    }, default: lit(90, width: 8), width: 8)
    _wb_sel_12 = mux(pcx_req_d[4], mux((pcx_packet_d[66].resize(32) == lit(0, width: 32)), lit(240, width: 8), lit(15, width: 8)), lit(255, width: 8))
    _wb_sel_13 = case_expr(pcx_packet_d[122..118], {
      0 => mux((~pcx_req_d[4]), lit(255, width: 8), _wb_sel_10),
      1 => mux((pcx_packet_d[110..109] != lit(0, width: 2)), lit(255, width: 8), _wb_sel_11),
      2 => lit(255, width: 8),
      4 => lit(255, width: 8),
      5 => _wb_sel_10,
      6 => lit(255, width: 8),
      9 => wb_sel,
      16 => _wb_sel_12
    }, default: lit(170, width: 8), width: 8)
    _wb_sel_14 = mux((pcx_packet_d[106..104] == lit(2, width: 3)), mux((pcx_packet_d[66].resize(32) == lit(0, width: 32)), lit(240, width: 8), lit(15, width: 8)), lit(255, width: 8))
    _wb_sel_15 = mux((pcx_packet_d[106..104] == lit(0, width: 3)), _wb_sel_8, mux((pcx_packet_d[66].resize(32) == lit(0, width: 32)), lit(240, width: 8), lit(15, width: 8)))
    _wb_sel_16 = case_expr(pcx_packet_d[122..118], {
      2 => _wb_sel_14,
      6 => _wb_sel_15
    }, default: lit(255, width: 8), width: 8)
    _wb_sel_17 = mux((wb_addr[39..0] < (pcx_packet_d[103..64] + lit(56, width: 40)).resize(40)), wb_sel, lit(0, width: 8))
    wb_sel <= case_expr(state, {
      0 => lit(255, width: 8),
      1 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), wb_sel, lit(0, width: 8)), wb_sel),
      2 => lit(255, width: 8),
      3 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), wb_sel, lit(0, width: 8)), wb_sel),
      4 => lit(255, width: 8),
      5 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), wb_sel, lit(0, width: 8)), wb_sel),
      6 => wb_sel,
      7 => wb_sel,
      8 => _wb_sel_7,
      9 => mux(pcx_fifo_empty, lit(103, width: 8), wb_sel),
      10 => _wb_sel_13,
      11 => wb_sel,
      23 => mux((wb_ack | wb_ack_d), lit(0, width: 8), wb_sel),
      12 => lit(255, width: 8),
      13 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 8), wb_sel),
      31 => wb_sel,
      14 => _wb_sel_16,
      15 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 8), wb_sel),
      16 => lit(255, width: 8),
      17 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 8), wb_sel),
      18 => lit(255, width: 8),
      19 => mux(wb_ack, _wb_sel_17, wb_sel),
      20 => wb_sel,
      25 => lit(34, width: 8),
      26 => lit(35, width: 8),
      27 => lit(36, width: 8),
      28 => wb_sel,
      29 => wb_sel,
      30 => wb_sel,
      21 => mux((multi_hit | multi_hit1), lit(17, width: 8), wb_sel),
      22 => wb_sel
    }, default: lit(165, width: 8), width: 8)
    _wb_we_18 = case_expr(pcx_packet_d[122..118], {
      0 => lit(0, width: 1),
      1 => lit(1, width: 1),
      2 => lit(0, width: 1),
      4 => lit(0, width: 1),
      5 => lit(1, width: 1),
      6 => lit(0, width: 1),
      9 => wb_we
    }, default: lit(0, width: 1), width: 1)
    _wb_we_19 = mux((wb_addr[39..0] < (pcx_packet_d[103..64] + lit(56, width: 40)).resize(40)), wb_we, lit(0, width: 1))
    wb_we <= case_expr(state, {
      0 => lit(1, width: 1),
      1 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), wb_we, lit(0, width: 1)), wb_we),
      2 => wb_we,
      3 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), wb_we, lit(0, width: 1)), wb_we),
      4 => lit(1, width: 1),
      5 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), wb_we, lit(0, width: 1)), wb_we),
      6 => wb_we,
      7 => wb_we,
      8 => wb_we,
      9 => wb_we,
      10 => _wb_we_18,
      11 => wb_we,
      23 => mux((wb_ack | wb_ack_d), lit(0, width: 1), wb_we),
      12 => wb_we,
      13 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 1), wb_we),
      31 => wb_we,
      14 => (~(pcx_packet_d[122..118] == lit(16, width: 5))),
      15 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 1), wb_we),
      16 => wb_we,
      17 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 1), wb_we),
      18 => lit(1, width: 1),
      19 => mux(wb_ack, _wb_we_19, wb_we)
    }, default: wb_we, width: 1)
    _state_20 = mux((wb_addr < lit(24, width: 64)), mux((wb_data_i == cat(wb_addr[31..0], wb_addr[31..0])), lit(2, width: 5), state), lit(4, width: 5))
    _state_21 = mux(eth_int_send, lit(29, width: 5), mux((~pcx_fifo_empty), lit(8, width: 5), mux((~pcx1_fifo_empty), lit(8, width: 5), state)))
    _state_22 = ((pcx_packet[103..64] == lit(0x9800000800, width: 40)) & (pcx_packet[122..118] == lit(1, width: 5)))
    _state_23 = mux((pcx_atom_d.resize(32) == lit(0, width: 32)), mux((pcx_packet[122..118] == lit(10, width: 5)), lit(25, width: 5), lit(10, width: 5)), lit(9, width: 5))
    _state_24 = mux((pcx_packet_d[111] == lit(1, width: 1)), lit(21, width: 5), mux((pcx_packet_d[122..118] != lit(9, width: 5)), lit(11, width: 5), lit(21, width: 5)))
    _state_25 = case_expr(pcx_packet_d[106..104], {
      0 => lit(21, width: 5),
      1 => lit(21, width: 5),
      2 => lit(21, width: 5),
      3 => lit(21, width: 5),
      4 => lit(21, width: 5),
      7 => lit(21, width: 5)
    }, default: lit(24, width: 5), width: 5)
    _state_26 = case_expr(pcx_packet_d[122..118], {
      0 => mux((~pcx_req_d[4]), lit(12, width: 5), _state_25),
      1 => lit(21, width: 5),
      2 => lit(12, width: 5),
      4 => lit(12, width: 5),
      5 => lit(21, width: 5),
      6 => lit(12, width: 5),
      16 => mux(pcx_req_d[4], lit(21, width: 5), lit(12, width: 5))
    }, default: lit(24, width: 5), width: 5)
    _state_27 = mux(((pcx_packet_d[122..118] != lit(0, width: 5)) & (pcx_packet_d[122..118] != lit(4, width: 5))), mux((pcx_packet_d[122..118] != lit(2, width: 5)), lit(14, width: 5), lit(31, width: 5)), lit(21, width: 5))
    _state_28 = case_expr(pcx_packet_d[67..66], {
      0 => mux((cpx_packet_1[127..96] == pcx_packet_d[63..32]), lit(14, width: 5), lit(21, width: 5)),
      1 => mux((cpx_packet_1[95..64] == pcx_packet_d[63..32]), lit(14, width: 5), lit(21, width: 5)),
      2 => mux((cpx_packet_1[63..32] == pcx_packet_d[63..32]), lit(14, width: 5), lit(21, width: 5))
    }, default: mux((cpx_packet_1[31..0] == pcx_packet_d[63..32]), lit(14, width: 5), lit(21, width: 5)), width: 5)
    _state_29 = mux((pcx_packet_d[67].resize(32) == lit(0, width: 32)), mux((cpx_packet_1[127..64] == pcx_packet_d[63..0]), lit(14, width: 5), lit(21, width: 5)), mux((cpx_packet_1[63..0] == pcx_packet_d[63..0]), lit(14, width: 5), lit(21, width: 5)))
    _state_30 = mux((wb_ack.resize(32) == lit(1, width: 32)), mux((pcx_packet_d[122..118] == lit(16, width: 5)), lit(16, width: 5), lit(21, width: 5)), state)
    _state_31 = mux((wb_addr[39..0] < (pcx_packet_d[103..64] + lit(56, width: 40)).resize(40)), lit(20, width: 5), lit(21, width: 5))
    state <= case_expr(state, {
      0 => lit(1, width: 5),
      1 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), lit(0, width: 5), lit(2, width: 5)), state),
      2 => lit(3, width: 5),
      3 => mux(wb_ack, _state_20, state),
      4 => lit(5, width: 5),
      5 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), lit(4, width: 5), lit(6, width: 5)), state),
      6 => lit(7, width: 5),
      7 => _state_21,
      8 => mux(_state_22, lit(30, width: 5), _state_23),
      9 => mux((pcx_packet_d[122..118] == lit(10, width: 5)), lit(25, width: 5), lit(10, width: 5)),
      10 => _state_24,
      11 => lit(23, width: 5),
      23 => mux((wb_ack | wb_ack_d), _state_26, state),
      12 => lit(13, width: 5),
      13 => mux((wb_ack.resize(32) == lit(1, width: 32)), _state_27, state),
      31 => mux((pcx_packet_d[106..104] == lit(2, width: 3)), _state_28, _state_29),
      14 => lit(15, width: 5),
      15 => _state_30,
      16 => lit(17, width: 5),
      17 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(21, width: 5), state),
      18 => lit(19, width: 5),
      19 => mux(wb_ack, _state_31, state),
      20 => lit(19, width: 5),
      25 => lit(26, width: 5),
      26 => lit(27, width: 5),
      27 => mux(fp_rdy, lit(28, width: 5), state),
      28 => mux(fp_cpx[144], lit(21, width: 5), mux((~fp_rdy), lit(27, width: 5), state)),
      29 => lit(21, width: 5),
      30 => lit(21, width: 5),
      21 => lit(22, width: 5)
    }, default: lit(7, width: 5), width: 5)
    _wb_addr_32 = mux((wb_addr < lit(24, width: 64)), cat(wb_addr[63..32], (wb_addr[31..0] + lit(8, width: 32)).resize(32)), lit(0, width: 64))
    _wb_addr_33 = mux((wb_data_i == cat(wb_addr[31..0], wb_addr[31..0])), cat(wb_addr[63..32], (wb_addr[31..0] + lit(8, width: 32)).resize(32)), wb_addr)
    _wb_addr_34 = (((pcx_packet_d[122..118] == lit(0, width: 5)) & (~pcx_req_d[4])) | (pcx_packet_d[122..118] == lit(2, width: 5)))
    _wb_addr_35 = ((_wb_addr_34 | (pcx_packet_d[122..118] == lit(4, width: 5))) | (pcx_packet_d[122..118] == lit(6, width: 5)))
    _wb_addr_36 = cat(
      pcx_req_d, lit(0, width: 19), (pcx_packet_d[103..67] + lit(0xe00000, width: 37)).resize(37),
      lit(0, width: 3)
    )
    _wb_addr_37 = mux(((pcx_packet_d[103..92] == lit(0xfff, width: 12)) & (pcx_packet_d[91..88] != lit(0, width: 4))), _wb_addr_36, cat(pcx_req_d, lit(0, width: 19), pcx_packet_d[103..67], lit(0, width: 3)))
    _wb_addr_38 = mux(((pcx_packet_d[122..118] == lit(16, width: 5)) & (~pcx_req_d[4])), cat(pcx_req_d, lit(0, width: 19), pcx_packet_d[103..69], lit(0, width: 5)), _wb_addr_37)
    _wb_addr_39 = mux(_wb_addr_35, cat(pcx_req_d, lit(0, width: 19), pcx_packet_d[103..68], lit(0, width: 4)), _wb_addr_38)
    _wb_addr_40 = mux((pcx_packet_d[111] == lit(1, width: 1)), wb_addr, mux((pcx_packet_d[122..118] != lit(9, width: 5)), _wb_addr_39, wb_addr))
    _wb_addr_41 = mux((pcx_packet_d[122..118] == lit(16, width: 5)), cat(pcx_req_d, lit(0, width: 19), pcx_packet_d[103..69], lit(8, width: 5)), cat(pcx_req_d, lit(0, width: 19), pcx_packet_d[103..68], lit(8, width: 4)))
    _wb_addr_42 = mux((pcx_packet_d[122..118] == lit(16, width: 5)), cat(pcx_req_d, lit(0, width: 19), pcx_packet_d[103..69], lit(16, width: 5)), cat(pcx_req_d, lit(0, width: 19), pcx_packet_d[103..67], lit(0, width: 3)))
    _wb_addr_43 = mux((wb_addr[39..0] < (pcx_packet_d[103..64] + lit(56, width: 40)).resize(40)), wb_addr, lit(0, width: 64))
    wb_addr <= case_expr(state, {
      0 => wb_addr,
      1 => mux(wb_ack, _wb_addr_32, wb_addr),
      2 => wb_addr,
      3 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), _wb_addr_33, lit(0, width: 64)), wb_addr),
      4 => wb_addr,
      5 => mux(wb_ack, _wb_addr_32, wb_addr),
      6 => wb_addr,
      7 => wb_addr,
      8 => wb_addr,
      9 => wb_addr,
      10 => _wb_addr_40,
      11 => wb_addr,
      23 => mux((wb_ack | wb_ack_d), lit(0, width: 64), wb_addr),
      12 => _wb_addr_41,
      13 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 64), wb_addr),
      31 => wb_addr,
      14 => _wb_addr_42,
      15 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 64), wb_addr),
      16 => cat(pcx_req_d, lit(0, width: 19), pcx_packet_d[103..69], lit(24, width: 5)),
      17 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 64), wb_addr),
      18 => cat(pcx_req_d, lit(0, width: 19), pcx_packet_d[103..70], lit(8, width: 6)),
      19 => mux(wb_ack, _wb_addr_43, wb_addr),
      20 => cat(wb_addr[63..6], (wb_addr[5..0].resize(32) + lit(8, width: 32)).resize(32).resize(6)),
      25 => pcx_packet_d[103..64].resize(64),
      26 => pcx_packet_2nd[103..64].resize(64),
      27 => wb_addr,
      28 => mux(fp_cpx[144], fp_cpx[63..0], wb_addr)
    }, default: wb_addr, width: 64)
    _wb_data_o_44 = cat(
      (wb_addr[31..0] + lit(8, width: 32)).resize(32),
      (wb_addr[31..0] + lit(8, width: 32)).resize(32)
    )
    _wb_data_o_45 = mux((pcx_packet_d[111] == lit(1, width: 1)), wb_data_o, mux((pcx_packet_d[122..118] != lit(9, width: 5)), pcx_packet_d[63..0], wb_data_o))
    _wb_data_o_46 = mux((pcx_packet_d[122..118] == lit(6, width: 5)), cat(pcx_packet_d[63..32], pcx_packet_d[63..32]), pcx_packet_2nd[63..0])
    wb_data_o <= case_expr(state, {
      0 => wb_data_o,
      1 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), _wb_data_o_44, lit(0, width: 64)), wb_data_o),
      2 => wb_data_o,
      3 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), wb_data_o, lit(0, width: 64)), wb_data_o),
      4 => wb_data_o,
      5 => wb_data_o,
      6 => wb_data_o,
      7 => wb_data_o,
      8 => wb_data_o,
      9 => wb_data_o,
      10 => _wb_data_o_45,
      11 => wb_data_o,
      23 => mux((wb_ack | wb_ack_d), lit(0, width: 64), wb_data_o),
      12 => wb_data_o,
      13 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 64), wb_data_o),
      31 => wb_data_o,
      14 => _wb_data_o_46,
      15 => mux((wb_ack.resize(32) == lit(1, width: 32)), lit(0, width: 64), wb_data_o),
      16 => wb_data_o,
      17 => wb_data_o,
      18 => lit(0, width: 64),
      19 => wb_data_o,
      20 => wb_data_o,
      25 => pcx_packet_d[63..0],
      26 => pcx_packet_d[63..0],
      27 => wb_data_o,
      28 => mux(fp_cpx[144], fp_cpx[127..64], wb_data_o)
    }, default: wb_data_o, width: 64)
    _cache_init_47 = case_expr(state, {
      0 => cache_init,
      1 => cache_init,
      2 => cache_init,
      3 => cache_init,
      4 => lit(1, width: 1),
      5 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), cache_init, lit(0, width: 1)), cache_init)
    }, default: cache_init, width: 1)
    cache_init <= mux((~rstn), cache_init, _cache_init_47)
    _pcx_packet_d_48 = cat(
      pcx_packet_d[123..76],
      (pcx_packet_d[75..68].resize(32) + lit(1, width: 32)).resize(32).resize(8), pcx_packet_d[67..0]
    )
    pcx_packet_d <= case_expr(state, {
      0 => pcx_packet_d,
      1 => pcx_packet_d,
      2 => pcx_packet_d,
      3 => pcx_packet_d,
      4 => pcx_packet_d,
      5 => mux(wb_ack, mux((wb_addr < lit(24, width: 64)), _pcx_packet_d_48, pcx_packet_d), pcx_packet_d),
      6 => pcx_packet_d,
      7 => pcx_packet_d,
      8 => pcx_packet
    }, default: pcx_packet_d, width: 124)
    _cpx_packet_49 = cat(
      lit(1, width: 1), lit(3, width: 4), lit(0, width: 12), lit(0, width: 5), pcx_packet_d[69..68],
      lit(0, width: 3), pcx_packet_d[75..70], inval_vect0
    )
    _cpx_packet_50 = cat(
      lit(1, width: 1), lit(3, width: 4), lit(0, width: 12), lit(0, width: 5), pcx_packet_d[69],
      lit(1, width: 1), lit(0, width: 3), pcx_packet_d[75..70], inval_vect1
    )
    _cpx_packet_51 = mux((cpx_two_packet & (~cpu2)), cpx_packet_2, mux((cpu2 & othercpuhit[1]), _cpx_packet_50, lit(0, width: 145)))
    cpx_packet <= case_expr(state, {
      0 => cpx_packet,
      1 => cpx_packet,
      2 => cpx_packet,
      3 => cpx_packet,
      4 => cpx_packet,
      5 => cpx_packet,
      6 => lit(0x1700000000000000000000000000000010001, width: 145),
      7 => lit(0, width: 145),
      8 => cpx_packet,
      9 => cpx_packet,
      10 => cpx_packet,
      11 => cpx_packet,
      23 => cpx_packet,
      12 => cpx_packet,
      13 => cpx_packet,
      31 => cpx_packet,
      14 => cpx_packet,
      15 => cpx_packet,
      16 => cpx_packet,
      17 => cpx_packet,
      18 => cpx_packet,
      19 => cpx_packet,
      20 => cpx_packet,
      25 => cpx_packet,
      26 => cpx_packet,
      27 => cpx_packet,
      28 => cpx_packet,
      29 => cpx_packet,
      30 => cpx_packet,
      21 => mux((~cpu), cpx_packet_1, mux(othercpuhit[0], _cpx_packet_49, cpx_packet)),
      22 => _cpx_packet_51
    }, default: cpx_packet, width: 145)
    cpx_ready <= case_expr(state, {
      0 => cpx_ready,
      1 => cpx_ready,
      2 => cpx_ready,
      3 => cpx_ready,
      4 => cpx_ready,
      5 => cpx_ready,
      6 => lit(1, width: 1),
      7 => lit(0, width: 1),
      8 => cpx_ready,
      9 => cpx_ready,
      10 => cpx_ready,
      11 => cpx_ready,
      23 => cpx_ready,
      12 => cpx_ready,
      13 => cpx_ready,
      31 => cpx_ready,
      14 => cpx_ready,
      15 => cpx_ready,
      16 => cpx_ready,
      17 => cpx_ready,
      18 => cpx_ready,
      19 => cpx_ready,
      20 => cpx_ready,
      25 => cpx_ready,
      26 => cpx_ready,
      27 => cpx_ready,
      28 => cpx_ready,
      29 => cpx_ready,
      30 => cpx_ready,
      21 => mux((~cpu), lit(1, width: 1), mux(othercpuhit[0], lit(1, width: 1), cpx_ready)),
      22 => mux((cpx_two_packet & (~cpu2)), lit(1, width: 1), (cpu2 & othercpuhit[1]))
    }, default: cpx_ready, width: 1)
    _cnt_52 = case_expr(state, {
      0 => cnt,
      1 => cnt,
      2 => cnt,
      3 => cnt,
      4 => cnt,
      5 => cnt,
      6 => cnt,
      7 => lit(0, width: 4),
      8 => cnt,
      9 => cnt,
      10 => cnt,
      11 => cnt,
      23 => cnt,
      12 => cnt,
      13 => cnt,
      31 => cnt,
      14 => cnt,
      15 => cnt,
      16 => cnt,
      17 => cnt,
      18 => cnt,
      19 => cnt,
      20 => cnt,
      25 => cnt,
      26 => cnt,
      27 => cnt,
      28 => cnt,
      29 => cnt,
      30 => cnt,
      21 => (cnt.resize(32) + lit(1, width: 32)).resize(32).resize(4)
    }, default: cnt, width: 4)
    cnt <= mux((~rstn), cnt, _cnt_52)
    _cpx1_packet_53 = cat(
      lit(1, width: 1), lit(3, width: 4), lit(0, width: 12), lit(0, width: 5), pcx_packet_d[69..68],
      lit(1, width: 3), pcx_packet_d[75..70], inval_vect0
    )
    _cpx1_packet_54 = cat(
      lit(1, width: 1), lit(3, width: 4), lit(0, width: 12), lit(0, width: 5), pcx_packet_d[69],
      lit(1, width: 1), lit(1, width: 3), pcx_packet_d[75..70], inval_vect1
    )
    _cpx1_packet_55 = mux((cpx_two_packet & cpu2), cpx_packet_2, mux(((~cpu2) & othercpuhit[1]), _cpx1_packet_54, lit(0, width: 145)))
    _cpx1_packet_56 = case_expr(state, {
      0 => cpx1_packet,
      1 => cpx1_packet,
      2 => cpx1_packet,
      3 => cpx1_packet,
      4 => cpx1_packet,
      5 => cpx1_packet,
      6 => cpx1_packet,
      7 => lit(0, width: 145),
      8 => cpx1_packet,
      9 => cpx1_packet,
      10 => cpx1_packet,
      11 => cpx1_packet,
      23 => cpx1_packet,
      12 => cpx1_packet,
      13 => cpx1_packet,
      31 => cpx1_packet,
      14 => cpx1_packet,
      15 => cpx1_packet,
      16 => cpx1_packet,
      17 => cpx1_packet,
      18 => cpx1_packet,
      19 => cpx1_packet,
      20 => cpx1_packet,
      25 => cpx1_packet,
      26 => cpx1_packet,
      27 => cpx1_packet,
      28 => cpx1_packet,
      29 => cpx1_packet,
      30 => cpx1_packet,
      21 => mux((~cpu), mux(othercpuhit[0], _cpx1_packet_53, cpx1_packet), cpx_packet_1),
      22 => _cpx1_packet_55
    }, default: cpx1_packet, width: 145)
    cpx1_packet <= mux((~rstn), cpx1_packet, _cpx1_packet_56)
    _cpx1_ready_57 = case_expr(state, {
      0 => cpx1_ready,
      1 => cpx1_ready,
      2 => cpx1_ready,
      3 => cpx1_ready,
      4 => cpx1_ready,
      5 => cpx1_ready,
      6 => cpx1_ready,
      7 => lit(0, width: 1),
      8 => cpx1_ready,
      9 => cpx1_ready,
      10 => cpx1_ready,
      11 => cpx1_ready,
      23 => cpx1_ready,
      12 => cpx1_ready,
      13 => cpx1_ready,
      31 => cpx1_ready,
      14 => cpx1_ready,
      15 => cpx1_ready,
      16 => cpx1_ready,
      17 => cpx1_ready,
      18 => cpx1_ready,
      19 => cpx1_ready,
      20 => cpx1_ready,
      25 => cpx1_ready,
      26 => cpx1_ready,
      27 => cpx1_ready,
      28 => cpx1_ready,
      29 => cpx1_ready,
      30 => cpx1_ready,
      21 => mux((~cpu), mux(othercpuhit[0], lit(1, width: 1), cpx1_ready), lit(1, width: 1)),
      22 => mux((cpx_two_packet & cpu2), lit(1, width: 1), ((~cpu2) & othercpuhit[1]))
    }, default: cpx1_ready, width: 1)
    cpx1_ready <= mux((~rstn), cpx1_ready, _cpx1_ready_57)
    _cpx_two_packet_58 = case_expr(state, {
      0 => cpx_two_packet,
      1 => cpx_two_packet,
      2 => cpx_two_packet,
      3 => cpx_two_packet,
      4 => cpx_two_packet,
      5 => cpx_two_packet,
      6 => cpx_two_packet,
      7 => lit(0, width: 1),
      8 => cpx_two_packet,
      9 => cpx_two_packet,
      10 => cpx_two_packet,
      11 => cpx_two_packet,
      23 => cpx_two_packet,
      12 => cpx_two_packet,
      13 => cpx_two_packet,
      31 => lit(1, width: 1),
      14 => lit(1, width: 1),
      15 => cpx_two_packet,
      16 => cpx_two_packet,
      17 => cpx_two_packet,
      18 => cpx_two_packet,
      19 => cpx_two_packet,
      20 => cpx_two_packet,
      25 => cpx_two_packet,
      26 => cpx_two_packet,
      27 => cpx_two_packet,
      28 => cpx_two_packet,
      29 => cpx_two_packet,
      30 => lit(1, width: 1)
    }, default: cpx_two_packet, width: 1)
    cpx_two_packet <= mux((~rstn), cpx_two_packet, _cpx_two_packet_58)
    _multi_hit_59 = case_expr(state, {
      0 => multi_hit,
      1 => multi_hit,
      2 => multi_hit,
      3 => multi_hit,
      4 => multi_hit,
      5 => multi_hit,
      6 => multi_hit,
      7 => lit(0, width: 1)
    }, default: multi_hit, width: 1)
    multi_hit <= mux((~rstn), multi_hit, _multi_hit_59)
    _multi_hit1_60 = case_expr(state, {
      0 => multi_hit1,
      1 => multi_hit1,
      2 => multi_hit1,
      3 => multi_hit1,
      4 => multi_hit1,
      5 => multi_hit1,
      6 => multi_hit1,
      7 => lit(0, width: 1)
    }, default: multi_hit1, width: 1)
    multi_hit1 <= mux((~rstn), multi_hit1, _multi_hit1_60)
    _eth_int_sent_61 = case_expr(state, {
      0 => eth_int_sent,
      1 => eth_int_sent,
      2 => eth_int_sent,
      3 => eth_int_sent,
      4 => eth_int_sent,
      5 => eth_int_sent,
      6 => eth_int_sent,
      7 => mux(eth_int_send, lit(1, width: 1), eth_int_sent),
      8 => eth_int_sent,
      9 => eth_int_sent,
      10 => eth_int_sent,
      11 => eth_int_sent,
      23 => eth_int_sent,
      12 => eth_int_sent,
      13 => eth_int_sent,
      31 => eth_int_sent,
      14 => eth_int_sent,
      15 => eth_int_sent,
      16 => eth_int_sent,
      17 => eth_int_sent,
      18 => eth_int_sent,
      19 => eth_int_sent,
      20 => eth_int_sent,
      25 => eth_int_sent,
      26 => eth_int_sent,
      27 => eth_int_sent,
      28 => eth_int_sent,
      29 => lit(0, width: 1)
    }, default: eth_int_sent, width: 1)
    eth_int_sent <= mux((~rstn), eth_int_sent, _eth_int_sent_61)
    _pcx_req_d_62 = mux((~pcx_fifo_empty), pcx_data_fifo[128..124], mux((~pcx1_fifo_empty), pcx1_data_fifo[128..124], pcx_req_d))
    _pcx_req_d_63 = case_expr(state, {
      0 => pcx_req_d,
      1 => pcx_req_d,
      2 => pcx_req_d,
      3 => pcx_req_d,
      4 => pcx_req_d,
      5 => pcx_req_d,
      6 => pcx_req_d,
      7 => mux(eth_int_send, pcx_req_d, _pcx_req_d_62)
    }, default: pcx_req_d, width: 5)
    pcx_req_d <= mux((~rstn), pcx_req_d, _pcx_req_d_63)
    _pcx_atom_d_64 = mux((~pcx_fifo_empty), pcx_data_fifo[129], mux((~pcx1_fifo_empty), pcx1_data_fifo[129], pcx_atom_d))
    _pcx_atom_d_65 = case_expr(state, {
      0 => pcx_atom_d,
      1 => pcx_atom_d,
      2 => pcx_atom_d,
      3 => pcx_atom_d,
      4 => pcx_atom_d,
      5 => pcx_atom_d,
      6 => pcx_atom_d,
      7 => mux(eth_int_send, pcx_atom_d, _pcx_atom_d_64)
    }, default: pcx_atom_d, width: 1)
    pcx_atom_d <= mux((~rstn), pcx_atom_d, _pcx_atom_d_65)
    _fifo_rd_66 = mux(_state_22, lit(0, width: 1), mux((pcx_atom_d.resize(32) == lit(0, width: 32)), lit(0, width: 1), fifo_rd))
    fifo_rd <= case_expr(state, {
      0 => fifo_rd,
      1 => fifo_rd,
      2 => fifo_rd,
      3 => fifo_rd,
      4 => fifo_rd,
      5 => fifo_rd,
      6 => fifo_rd,
      7 => mux(eth_int_send, fifo_rd, mux((~pcx_fifo_empty), lit(1, width: 1), fifo_rd)),
      8 => _fifo_rd_66,
      9 => lit(0, width: 1)
    }, default: fifo_rd, width: 1)
    _cpu_67 = mux(eth_int_send, cpu, mux((~pcx_fifo_empty), lit(0, width: 1), mux((~pcx1_fifo_empty), lit(1, width: 1), cpu)))
    _cpu_68 = case_expr(pcx_packet_d[122..118], {
      0 => cpu,
      1 => cpu,
      2 => cpu,
      4 => cpu,
      5 => cpu,
      6 => cpu,
      9 => mux(pcx_packet_d[117], cpu, pcx_packet_d[10])
    }, default: cpu, width: 1)
    _cpu_69 = case_expr(state, {
      0 => cpu,
      1 => cpu,
      2 => cpu,
      3 => cpu,
      4 => cpu,
      5 => cpu,
      6 => cpu,
      7 => _cpu_67,
      8 => cpu,
      9 => cpu,
      10 => _cpu_68
    }, default: cpu, width: 1)
    cpu <= mux((~rstn), cpu, _cpu_69)
    _cpu2_70 = mux(eth_int_send, cpu2, mux((~pcx_fifo_empty), lit(0, width: 1), mux((~pcx1_fifo_empty), lit(1, width: 1), cpu2)))
    _cpu2_71 = case_expr(state, {
      0 => cpu2,
      1 => cpu2,
      2 => cpu2,
      3 => cpu2,
      4 => cpu2,
      5 => cpu2,
      6 => cpu2,
      7 => _cpu2_70,
      8 => cpu2,
      9 => cpu2,
      10 => cpu2,
      11 => cpu2,
      23 => cpu2,
      12 => cpu2,
      13 => cpu2,
      31 => cpu2,
      14 => cpu2,
      15 => cpu2,
      16 => cpu2,
      17 => cpu2,
      18 => cpu2,
      19 => cpu2,
      20 => cpu2,
      25 => cpu2,
      26 => cpu2,
      27 => cpu2,
      28 => cpu2,
      29 => cpu2,
      30 => pcx_packet_d[10]
    }, default: cpu2, width: 1)
    cpu2 <= mux((~rstn), cpu2, _cpu2_71)
    _fifo_rd1_72 = mux(eth_int_send, fifo_rd1, mux((~pcx_fifo_empty), fifo_rd1, mux((~pcx1_fifo_empty), lit(1, width: 1), fifo_rd1)))
    _fifo_rd1_73 = mux(_state_22, lit(0, width: 1), mux((pcx_atom_d.resize(32) == lit(0, width: 32)), lit(0, width: 1), fifo_rd1))
    _fifo_rd1_74 = case_expr(state, {
      0 => fifo_rd1,
      1 => fifo_rd1,
      2 => fifo_rd1,
      3 => fifo_rd1,
      4 => fifo_rd1,
      5 => fifo_rd1,
      6 => fifo_rd1,
      7 => _fifo_rd1_72,
      8 => _fifo_rd1_73,
      9 => lit(0, width: 1)
    }, default: fifo_rd1, width: 1)
    fifo_rd1 <= mux((~rstn), fifo_rd1, _fifo_rd1_74)
    _pcx_packet_2nd_75 = mux((pcx_packet[122..118] == lit(10, width: 5)), cat(lit(0, width: 1), pcx_packet_2nd[122..0]), pcx_packet_2nd)
    _pcx_packet_2nd_76 = mux(_state_22, pcx_packet_2nd, mux((pcx_atom_d.resize(32) == lit(0, width: 32)), _pcx_packet_2nd_75, pcx_packet_2nd))
    _pcx_packet_2nd_77 = case_expr(state, {
      0 => pcx_packet_2nd,
      1 => pcx_packet_2nd,
      2 => pcx_packet_2nd,
      3 => pcx_packet_2nd,
      4 => pcx_packet_2nd,
      5 => pcx_packet_2nd,
      6 => pcx_packet_2nd,
      7 => pcx_packet_2nd,
      8 => _pcx_packet_2nd_76,
      9 => pcx_packet
    }, default: pcx_packet_2nd, width: 124)
    pcx_packet_2nd <= mux((~rstn), pcx_packet_2nd, _pcx_packet_2nd_77)
    _cpx_packet_1_78 = cat(
      cat(lit(1, width: 1), cpx_packet_1[143..0])[144], lit(4, width: 4),
      cat(lit(1, width: 1), cpx_packet_1[143..0])[139..0]
    )
    _cpx_packet_1_79 = cat(
      cat(_cpx_packet_1_78[144..140], lit(1, width: 1), _cpx_packet_1_78[138..0])[144..139],
      lit(0, width: 2),
      cat(_cpx_packet_1_78[144..140], lit(1, width: 1), _cpx_packet_1_78[138..0])[136..0]
    )
    _cpx_packet_1_80 = cat(
      cat(_cpx_packet_1_79[144..137], pcx_packet_d[117], _cpx_packet_1_79[135..0])[144..136],
      pcx_packet_d[113..112],
      cat(_cpx_packet_1_79[144..137], pcx_packet_d[117], _cpx_packet_1_79[135..0])[133..0]
    )
    _cpx_packet_1_81 = mux(((pcx_packet_d[122..118] == lit(16, width: 5)) & (pcx_req_d == lit(16, width: 5))), lit(1, width: 32), lit(0, width: 32))
    _cpx_packet_1_82 = cat(
      cat(_cpx_packet_1_80[144..134], lit(0, width: 3), _cpx_packet_1_80[130..0])[144..131],
      _cpx_packet_1_81.resize(1),
      cat(_cpx_packet_1_80[144..134], lit(0, width: 3), _cpx_packet_1_80[130..0])[129..0]
    )
    _cpx_packet_1_83 = cat(
      cat(_cpx_packet_1_82[144..130], pcx_atom_d, _cpx_packet_1_82[128..0])[144..129],
      pcx_packet_d[110],
      cat(_cpx_packet_1_82[144..130], pcx_atom_d, _cpx_packet_1_82[128..0])[127..0]
    )
    _cpx_packet_1_84 = cat(
      lit(0, width: 2), pcx_packet_d[109],
      mux((pcx_packet_d[122..118] == lit(0, width: 5)), lit(1, width: 2), lit(2, width: 2)),
      pcx_packet_d[69..68], lit(0, width: 2), cpu, pcx_packet_d[75..70], lit(0, width: 112)
    )
    _cpx_packet_1_85 = mux((pcx_packet_d[111] == lit(1, width: 1)), cat(_cpx_packet_1_83[144..128], _cpx_packet_1_84), cpx_packet_1)
    _cpx_packet_1_86 = cat(
      lit(0x171, width: 9), pcx_packet_d[113..112], lit(0, width: 11), pcx_packet_d[69..68],
      lit(0, width: 2), cpu, pcx_packet_d[75..70], lit(0, width: 30), pcx_packet_d[17..0],
      lit(0, width: 46), pcx_packet_d[17..0]
    )
    _cpx_packet_1_87 = cat(
      lit(0x170, width: 9), pcx_packet_d[113..112], lit(0, width: 52), pcx_packet_d[17..0],
      lit(0, width: 46), pcx_packet_d[17..0]
    )
    _cpx_packet_1_88 = case_expr(pcx_packet_d[122..118], {
      0 => _cpx_packet_1_85,
      1 => _cpx_packet_1_85,
      2 => _cpx_packet_1_85,
      4 => _cpx_packet_1_85,
      5 => _cpx_packet_1_85,
      6 => _cpx_packet_1_85,
      9 => mux(pcx_packet_d[117], _cpx_packet_1_86, _cpx_packet_1_87)
    }, default: _cpx_packet_1_85, width: 145)
    _cpx_packet_1_89 = ((((pcx_packet_d[122..118] == lit(0, width: 5)) & (~pcx_packet_d[117])) & (~pcx_packet_d[110])) | (pcx_packet_d[122..118] == lit(16, width: 5)))
    _cpx_packet_1_90 = mux(((pcx_packet_d[122..118] == lit(0, width: 5)) | (pcx_packet_d[122..118] == lit(16, width: 5))), lit(1, width: 32), lit(0, width: 32))
    _cpx_packet_1_91 = cat(
      cat(lit(1, width: 1), cpx_packet_1[143..0])[144..140], _cpx_packet_1_90.resize(1),
      cat(lit(1, width: 1), cpx_packet_1[143..0])[138..0]
    )
    _cpx_packet_1_92 = mux((pcx_packet_d[117] | (pcx_packet_d[122..118] == lit(1, width: 5))), lit(1, width: 32), lit(0, width: 32))
    _cpx_packet_1_93 = cat(
      cat(_cpx_packet_1_91[144..139], lit(0, width: 2), _cpx_packet_1_91[136..0])[144..137],
      _cpx_packet_1_92.resize(1),
      cat(_cpx_packet_1_91[144..139], lit(0, width: 2), _cpx_packet_1_91[136..0])[135..0]
    )
    _cpx_packet_1_94 = cat(
      cat(_cpx_packet_1_93[144..136], pcx_packet_d[113..112], _cpx_packet_1_93[133..0])[144..134],
      cat(othercachehit[0], wayval0),
      cat(_cpx_packet_1_93[144..136], pcx_packet_d[113..112], _cpx_packet_1_93[133..0])[130..0]
    )
    _cpx_packet_1_95 = cat(
      cat(_cpx_packet_1_93[144..136], pcx_packet_d[113..112], _cpx_packet_1_93[133..0])[144..134],
      lit(0, width: 3),
      cat(_cpx_packet_1_93[144..136], pcx_packet_d[113..112], _cpx_packet_1_93[133..0])[130..0]
    )
    _cpx_packet_1_96 = cat(
      mux(_cpx_packet_1_89, _cpx_packet_1_94, _cpx_packet_1_95)[144..131], pcx_packet_d[106],
      mux(_cpx_packet_1_89, _cpx_packet_1_94, _cpx_packet_1_95)[129..0]
    )
    _cpx_packet_1_97 = cat(
      mux(_cpx_packet_1_89, _cpx_packet_1_94, _cpx_packet_1_95)[144..131], pcx_packet_d[108],
      mux(_cpx_packet_1_89, _cpx_packet_1_94, _cpx_packet_1_95)[129..0]
    )
    _cpx_packet_1_98 = mux(((pcx_packet_d[122..118] == lit(16, width: 5)) & pcx_req_d[4]), lit(1, width: 32), lit(0, width: 32))
    _cpx_packet_1_99 = cat(
      mux(_cpx_packet_1_89, _cpx_packet_1_94, _cpx_packet_1_95)[144..131], _cpx_packet_1_98.resize(1),
      mux(_cpx_packet_1_89, _cpx_packet_1_94, _cpx_packet_1_95)[129..0]
    )
    _cpx_packet_1_100 = case_expr(pcx_packet_d[122..118], {
      4 => _cpx_packet_1_96,
      5 => _cpx_packet_1_97
    }, default: _cpx_packet_1_99, width: 145)
    _cpx_packet_1_101 = cat(
      _cpx_packet_1_100[144..130], (pcx_atom_d | (pcx_packet_d[122..118] == lit(6, width: 5))),
      _cpx_packet_1_100[128..0]
    )
    _cpx_packet_1_102 = mux((pcx_packet_d[122..118] == lit(4, width: 5)), cat(_cpx_packet_1_100[144..130], pcx_packet_d[105], _cpx_packet_1_100[128..0]), _cpx_packet_1_101)
    _cpx_packet_1_103 = cat(
      _cpx_packet_1_102[144..129], (pcx_packet_d[110] & (pcx_packet_d[122..118] == lit(0, width: 5))),
      _cpx_packet_1_102[127..0]
    )
    _cpx_packet_1_104 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      cat(wb_data_i, wb_data_i)
    )
    _cpx_packet_1_105 = cat(
      wb_data_i[63..56], wb_data_i[63..56], wb_data_i[63..56], wb_data_i[63..56], wb_data_i[63..56],
      wb_data_i[63..56], wb_data_i[63..56], wb_data_i[63..56], wb_data_i[63..56], wb_data_i[63..56],
      wb_data_i[63..56], wb_data_i[63..56], wb_data_i[63..56], wb_data_i[63..56], wb_data_i[63..56],
      wb_data_i[63..56]
    )
    _cpx_packet_1_106 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_105
    )
    _cpx_packet_1_107 = cat(
      wb_data_i[55..48], wb_data_i[55..48], wb_data_i[55..48], wb_data_i[55..48], wb_data_i[55..48],
      wb_data_i[55..48], wb_data_i[55..48], wb_data_i[55..48], wb_data_i[55..48], wb_data_i[55..48],
      wb_data_i[55..48], wb_data_i[55..48], wb_data_i[55..48], wb_data_i[55..48], wb_data_i[55..48],
      wb_data_i[55..48]
    )
    _cpx_packet_1_108 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_107
    )
    _cpx_packet_1_109 = cat(
      wb_data_i[47..40], wb_data_i[47..40], wb_data_i[47..40], wb_data_i[47..40], wb_data_i[47..40],
      wb_data_i[47..40], wb_data_i[47..40], wb_data_i[47..40], wb_data_i[47..40], wb_data_i[47..40],
      wb_data_i[47..40], wb_data_i[47..40], wb_data_i[47..40], wb_data_i[47..40], wb_data_i[47..40],
      wb_data_i[47..40]
    )
    _cpx_packet_1_110 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_109
    )
    _cpx_packet_1_111 = cat(
      wb_data_i[39..32], wb_data_i[39..32], wb_data_i[39..32], wb_data_i[39..32], wb_data_i[39..32],
      wb_data_i[39..32], wb_data_i[39..32], wb_data_i[39..32], wb_data_i[39..32], wb_data_i[39..32],
      wb_data_i[39..32], wb_data_i[39..32], wb_data_i[39..32], wb_data_i[39..32], wb_data_i[39..32],
      wb_data_i[39..32]
    )
    _cpx_packet_1_112 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_111
    )
    _cpx_packet_1_113 = cat(
      wb_data_i[31..24], wb_data_i[31..24], wb_data_i[31..24], wb_data_i[31..24], wb_data_i[31..24],
      wb_data_i[31..24], wb_data_i[31..24], wb_data_i[31..24], wb_data_i[31..24], wb_data_i[31..24],
      wb_data_i[31..24], wb_data_i[31..24], wb_data_i[31..24], wb_data_i[31..24], wb_data_i[31..24],
      wb_data_i[31..24]
    )
    _cpx_packet_1_114 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_113
    )
    _cpx_packet_1_115 = cat(
      wb_data_i[23..16], wb_data_i[23..16], wb_data_i[23..16], wb_data_i[23..16], wb_data_i[23..16],
      wb_data_i[23..16], wb_data_i[23..16], wb_data_i[23..16], wb_data_i[23..16], wb_data_i[23..16],
      wb_data_i[23..16], wb_data_i[23..16], wb_data_i[23..16], wb_data_i[23..16], wb_data_i[23..16],
      wb_data_i[23..16]
    )
    _cpx_packet_1_116 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_115
    )
    _cpx_packet_1_117 = cat(
      wb_data_i[15..8], wb_data_i[15..8], wb_data_i[15..8], wb_data_i[15..8], wb_data_i[15..8],
      wb_data_i[15..8], wb_data_i[15..8], wb_data_i[15..8], wb_data_i[15..8], wb_data_i[15..8],
      wb_data_i[15..8], wb_data_i[15..8], wb_data_i[15..8], wb_data_i[15..8], wb_data_i[15..8],
      wb_data_i[15..8]
    )
    _cpx_packet_1_118 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_117
    )
    _cpx_packet_1_119 = cat(
      wb_data_i[7..0], wb_data_i[7..0], wb_data_i[7..0], wb_data_i[7..0], wb_data_i[7..0],
      wb_data_i[7..0], wb_data_i[7..0], wb_data_i[7..0], wb_data_i[7..0], wb_data_i[7..0],
      wb_data_i[7..0], wb_data_i[7..0], wb_data_i[7..0], wb_data_i[7..0], wb_data_i[7..0],
      wb_data_i[7..0]
    )
    _cpx_packet_1_120 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_119
    )
    _cpx_packet_1_121 = case_expr(pcx_packet_d[66..64], {
      0 => _cpx_packet_1_106,
      1 => _cpx_packet_1_108,
      2 => _cpx_packet_1_110,
      3 => _cpx_packet_1_112,
      4 => _cpx_packet_1_114,
      5 => _cpx_packet_1_116,
      6 => _cpx_packet_1_118
    }, default: _cpx_packet_1_120, width: 145)
    _cpx_packet_1_122 = cat(
      wb_data_i[63..48], wb_data_i[63..48], wb_data_i[63..48], wb_data_i[63..48], wb_data_i[63..48],
      wb_data_i[63..48], wb_data_i[63..48], wb_data_i[63..48]
    )
    _cpx_packet_1_123 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_122
    )
    _cpx_packet_1_124 = cat(
      wb_data_i[47..32], wb_data_i[47..32], wb_data_i[47..32], wb_data_i[47..32], wb_data_i[47..32],
      wb_data_i[47..32], wb_data_i[47..32], wb_data_i[47..32]
    )
    _cpx_packet_1_125 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_124
    )
    _cpx_packet_1_126 = cat(
      wb_data_i[31..16], wb_data_i[31..16], wb_data_i[31..16], wb_data_i[31..16], wb_data_i[31..16],
      wb_data_i[31..16], wb_data_i[31..16], wb_data_i[31..16]
    )
    _cpx_packet_1_127 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_126
    )
    _cpx_packet_1_128 = cat(
      wb_data_i[15..0], wb_data_i[15..0], wb_data_i[15..0], wb_data_i[15..0], wb_data_i[15..0],
      wb_data_i[15..0], wb_data_i[15..0], wb_data_i[15..0]
    )
    _cpx_packet_1_129 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_128
    )
    _cpx_packet_1_130 = case_expr(pcx_packet_d[66..65], {
      0 => _cpx_packet_1_123,
      1 => _cpx_packet_1_125,
      2 => _cpx_packet_1_127
    }, default: _cpx_packet_1_129, width: 145)
    _cpx_packet_1_131 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      cat(wb_data_i[63..32], wb_data_i[63..32], wb_data_i[63..32], wb_data_i[63..32])
    )
    _cpx_packet_1_132 = cat(
      cat(_cpx_packet_1_103[144], lit(0, width: 4), _cpx_packet_1_103[139..0])[144..128],
      cat(wb_data_i[31..0], wb_data_i[31..0], wb_data_i[31..0], wb_data_i[31..0])
    )
    _cpx_packet_1_133 = case_expr(pcx_packet_d[106..104], {
      0 => _cpx_packet_1_121,
      1 => _cpx_packet_1_130,
      2 => mux((pcx_packet_d[66].resize(32) == lit(0, width: 32)), _cpx_packet_1_131, _cpx_packet_1_132)
    }, default: _cpx_packet_1_104, width: 145)
    _cpx_packet_1_134 = cat(
      lit(0, width: 2), pcx_packet_d[109], lit(0, width: 2), pcx_packet_d[69..68], lit(0, width: 2),
      cpu, pcx_packet_d[75..70], inval_vect0
    )
    _cpx_packet_1_135 = cat(
      cat(_cpx_packet_1_103[144], lit(4, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_134
    )
    _cpx_packet_1_136 = cat(
      cat(_cpx_packet_1_103[144], lit(2, width: 4), _cpx_packet_1_103[139..0])[144..128],
      cat(wb_data_i, wb_data_i)
    )
    _cpx_packet_1_137 = cat(
      lit(0, width: 5), pcx_packet_d[69..68], lit(0, width: 2), cpu, pcx_packet_d[75..70],
      inval_vect0
    )
    _cpx_packet_1_138 = cat(
      cat(_cpx_packet_1_103[144], lit(6, width: 4), _cpx_packet_1_103[139..0])[144..128],
      _cpx_packet_1_137
    )
    _cpx_packet_1_139 = cat(
      cat(_cpx_packet_1_103[144], lit(1, width: 4), _cpx_packet_1_103[139..0])[144..128],
      cat(wb_data_i[63..32], wb_data_i[63..32], wb_data_i[63..32], wb_data_i[63..32])
    )
    _cpx_packet_1_140 = cat(
      cat(_cpx_packet_1_103[144], lit(1, width: 4), _cpx_packet_1_103[139..0])[144..128],
      cat(wb_data_i[31..0], wb_data_i[31..0], wb_data_i[31..0], wb_data_i[31..0])
    )
    _cpx_packet_1_141 = cat(
      cat(_cpx_packet_1_103[144], lit(1, width: 4), _cpx_packet_1_103[139..0])[144..128],
      cat(wb_data_i, wb_data_i)
    )
    _cpx_packet_1_142 = mux(pcx_req_d[4], mux((pcx_packet_d[66].resize(32) == lit(0, width: 32)), _cpx_packet_1_139, _cpx_packet_1_140), _cpx_packet_1_141)
    _cpx_packet_1_143 = case_expr(pcx_packet_d[122..118], {
      0 => mux((~pcx_req_d[4]), _cpx_packet_1_104, _cpx_packet_1_133),
      1 => _cpx_packet_1_135,
      2 => _cpx_packet_1_104,
      4 => _cpx_packet_1_136,
      5 => _cpx_packet_1_138,
      6 => _cpx_packet_1_104,
      16 => _cpx_packet_1_142
    }, default: _cpx_packet_1_103, width: 145)
    _cpx_packet_1_144 = mux((wb_ack.resize(32) == lit(1, width: 32)), cat(cpx_packet_1[144..64], wb_data_i), cpx_packet_1)
    _cpx_packet_1_145 = cat(
      cat(lit(20, width: 5), cpx_packet_1[139..0])[144..140], lit(0, width: 3),
      cat(lit(20, width: 5), cpx_packet_1[139..0])[136..0]
    )
    _cpx_packet_1_146 = cat(
      cat(_cpx_packet_1_145[144..137], lit(1, width: 1), _cpx_packet_1_145[135..0])[144..136],
      pcx_packet_d[113..112],
      cat(_cpx_packet_1_145[144..137], lit(1, width: 1), _cpx_packet_1_145[135..0])[133..0]
    )
    _cpx_packet_1_147 = cat(
      cat(_cpx_packet_1_146[144..134], lit(0, width: 4), _cpx_packet_1_146[129..0])[144..130],
      pcx_atom_d,
      cat(_cpx_packet_1_146[144..134], lit(0, width: 4), _cpx_packet_1_146[129..0])[128..0]
    )
    _cpx_packet_1_148 = cat(
      lit(0, width: 5), pcx_packet_d[69..68], lit(0, width: 2), cpu, pcx_packet_d[75..70],
      lit(0, width: 112)
    )
    _cpx_packet_1_149 = cat(
      cat(_cpx_packet_1_147[144..129], lit(0, width: 1), _cpx_packet_1_147[127..0])[144..128],
      _cpx_packet_1_148
    )
    _cpx_packet_1_150 = case_expr(state, {
      0 => cpx_packet_1,
      1 => cpx_packet_1,
      2 => cpx_packet_1,
      3 => cpx_packet_1,
      4 => cpx_packet_1,
      5 => cpx_packet_1,
      6 => cpx_packet_1,
      7 => cpx_packet_1,
      8 => cpx_packet_1,
      9 => cpx_packet_1,
      10 => _cpx_packet_1_88,
      11 => cpx_packet_1,
      23 => mux((wb_ack | wb_ack_d), _cpx_packet_1_143, cpx_packet_1),
      12 => cpx_packet_1,
      13 => _cpx_packet_1_144,
      31 => cpx_packet_1,
      14 => cpx_packet_1,
      15 => cpx_packet_1,
      16 => cpx_packet_1,
      17 => cpx_packet_1,
      18 => cpx_packet_1,
      19 => cpx_packet_1,
      20 => cpx_packet_1,
      25 => cpx_packet_1,
      26 => cpx_packet_1,
      27 => cpx_packet_1,
      28 => mux(fp_cpx[144], fp_cpx, cpx_packet_1),
      29 => lit(0x17000000000000000001d000000000000001d, width: 145),
      30 => _cpx_packet_1_149
    }, default: cpx_packet_1, width: 145)
    cpx_packet_1 <= mux((~rstn), cpx_packet_1, _cpx_packet_1_150)
    _cpx_packet_2_151 = cat(
      cat(lit(1, width: 1), cpx_packet_2[143..0])[144..140], lit(0, width: 1),
      cat(lit(1, width: 1), cpx_packet_2[143..0])[138..0]
    )
    _cpx_packet_2_152 = cat(
      cat(_cpx_packet_2_151[144..139], lit(0, width: 2), _cpx_packet_2_151[136..0])[144..137],
      _cpx_packet_1_92.resize(1),
      cat(_cpx_packet_2_151[144..139], lit(0, width: 2), _cpx_packet_2_151[136..0])[135..0]
    )
    _cpx_packet_2_153 = cat(
      cat(_cpx_packet_2_152[144..136], pcx_packet_d[113..112], _cpx_packet_2_152[133..0])[144..134],
      cat(othercachehit[1], wayval1),
      cat(_cpx_packet_2_152[144..136], pcx_packet_d[113..112], _cpx_packet_2_152[133..0])[130..0]
    )
    _cpx_packet_2_154 = cat(
      cat(_cpx_packet_2_152[144..136], pcx_packet_d[113..112], _cpx_packet_2_152[133..0])[144..134],
      lit(0, width: 3),
      cat(_cpx_packet_2_152[144..136], pcx_packet_d[113..112], _cpx_packet_2_152[133..0])[130..0]
    )
    _cpx_packet_2_155 = mux((pcx_packet_d[122..118] == lit(16, width: 5)), _cpx_packet_2_153, _cpx_packet_2_154)[144..131]
    _cpx_packet_2_156 = mux((pcx_packet_d[122..118] == lit(16, width: 5)), _cpx_packet_2_153, _cpx_packet_2_154)[129..0]
    _cpx_packet_2_157 = ((pcx_atom_d | (pcx_packet_d[122..118] == lit(6, width: 5))) | ((pcx_packet_d[122..118] == lit(16, width: 5)) & (~pcx_req_d[4])))
    _cpx_packet_2_158 = cat(
      cat(_cpx_packet_2_155, lit(0, width: 1), _cpx_packet_2_156)[144..130], _cpx_packet_2_157,
      cat(_cpx_packet_2_155, lit(0, width: 1), _cpx_packet_2_156)[128..0]
    )
    _cpx_packet_2_159 = cat(
      cat(_cpx_packet_2_158[144..129], lit(0, width: 1), _cpx_packet_2_158[127..0])[144],
      lit(4, width: 4),
      cat(_cpx_packet_2_158[144..129], lit(0, width: 1), _cpx_packet_2_158[127..0])[139..0]
    )
    _cpx_packet_2_160 = cat(
      cat(_cpx_packet_2_158[144..129], lit(0, width: 1), _cpx_packet_2_158[127..0])[144],
      lit(1, width: 4),
      cat(_cpx_packet_2_158[144..129], lit(0, width: 1), _cpx_packet_2_158[127..0])[139..0]
    )
    _cpx_packet_2_161 = case_expr(pcx_packet_d[122..118], {
      0 => cat(_cpx_packet_2_158[144..129], lit(0, width: 1), _cpx_packet_2_158[127..0]),
      1 => cat(_cpx_packet_2_158[144..129], lit(0, width: 1), _cpx_packet_2_158[127..0]),
      2 => cat(_cpx_packet_2_159[144..128], _cpx_packet_1_137),
      4 => cat(_cpx_packet_2_158[144..129], lit(0, width: 1), _cpx_packet_2_158[127..0]),
      5 => cat(_cpx_packet_2_158[144..129], lit(0, width: 1), _cpx_packet_2_158[127..0]),
      6 => cat(_cpx_packet_2_159[144..128], _cpx_packet_1_137),
      16 => _cpx_packet_2_160
    }, default: cat(_cpx_packet_2_158[144..129], lit(0, width: 1), _cpx_packet_2_158[127..0]), width: 145)
    _cpx_packet_2_162 = mux((pcx_packet_d[122..118] == lit(16, width: 5)), cat(cpx_packet_2[144..128], wb_data_i, cpx_packet_2[63..0]), cpx_packet_2)
    _cpx_packet_2_163 = mux((wb_ack.resize(32) == lit(1, width: 32)), cat(cpx_packet_2[144..64], wb_data_i), cpx_packet_2)
    _cpx_packet_2_164 = cat(
      lit(0x170, width: 9), lit(0, width: 54), pcx_packet_d[17..0], lit(0, width: 46),
      pcx_packet_d[17..0]
    )
    _cpx_packet_2_165 = case_expr(state, {
      0 => cpx_packet_2,
      1 => cpx_packet_2,
      2 => cpx_packet_2,
      3 => cpx_packet_2,
      4 => cpx_packet_2,
      5 => cpx_packet_2,
      6 => cpx_packet_2,
      7 => cpx_packet_2,
      8 => cpx_packet_2,
      9 => cpx_packet_2,
      10 => cpx_packet_2,
      11 => cpx_packet_2,
      23 => mux((wb_ack | wb_ack_d), _cpx_packet_2_161, cpx_packet_2),
      12 => cpx_packet_2,
      13 => cpx_packet_2,
      31 => cpx_packet_2,
      14 => cpx_packet_2,
      15 => mux((wb_ack.resize(32) == lit(1, width: 32)), _cpx_packet_2_162, cpx_packet_2),
      16 => cpx_packet_2,
      17 => _cpx_packet_2_163,
      18 => cpx_packet_2,
      19 => cpx_packet_2,
      20 => cpx_packet_2,
      25 => cpx_packet_2,
      26 => cpx_packet_2,
      27 => cpx_packet_2,
      28 => cpx_packet_2,
      29 => cpx_packet_2,
      30 => _cpx_packet_2_164
    }, default: cpx_packet_2, width: 145)
    cpx_packet_2 <= mux((~rstn), cpx_packet_2, _cpx_packet_2_165)
    fp_pcx <= case_expr(state, {
      0 => fp_pcx,
      1 => fp_pcx,
      2 => fp_pcx,
      3 => fp_pcx,
      4 => fp_pcx,
      5 => fp_pcx,
      6 => fp_pcx,
      7 => fp_pcx,
      8 => fp_pcx,
      9 => fp_pcx,
      10 => fp_pcx,
      11 => fp_pcx,
      23 => fp_pcx,
      12 => fp_pcx,
      13 => fp_pcx,
      31 => fp_pcx,
      14 => fp_pcx,
      15 => fp_pcx,
      16 => fp_pcx,
      17 => fp_pcx,
      18 => fp_pcx,
      19 => fp_pcx,
      20 => fp_pcx,
      25 => pcx_packet_d,
      26 => pcx_packet_2nd,
      27 => lit(0, width: 124)
    }, default: fp_pcx, width: 124)
    fp_req <= case_expr(state, {
      0 => fp_req,
      1 => fp_req,
      2 => fp_req,
      3 => fp_req,
      4 => fp_req,
      5 => fp_req,
      6 => fp_req,
      7 => fp_req,
      8 => fp_req,
      9 => fp_req,
      10 => fp_req,
      11 => fp_req,
      23 => fp_req,
      12 => fp_req,
      13 => fp_req,
      31 => fp_req,
      14 => fp_req,
      15 => fp_req,
      16 => fp_req,
      17 => fp_req,
      18 => fp_req,
      19 => fp_req,
      20 => fp_req,
      25 => lit(1, width: 1),
      26 => fp_req,
      27 => lit(0, width: 1)
    }, default: fp_req, width: 1)
  end

  behavior do
    pcx_packet <= mux(cpu, pcx1_data_fifo[123..0], pcx_data_fifo[123..0])
    pcx_fifo_inst_aclr <= (~rstn)
    pcx_fifo_inst_data <= cat(pcx_atom_1, pcx_req_1, pcx_data)
    pcx_fifo_inst_wrreq <= (((pcx_req_1 != lit(0, width: 5)) & pcx_data[123]) | (pcx_atom_2 & pcx_data_123_d))
    pcx_fifo_inst1_aclr <= (~rstn)
    pcx_fifo_inst1_data <= cat(pcx1_atom_1, pcx1_req_1, pcx1_data)
    pcx_fifo_inst1_wrreq <= (((pcx1_req_1 != lit(0, width: 5)) & pcx1_data[123]) | (pcx1_atom_2 & pcx1_data_123_d))
    l1dir_inst_reset <= (~rstn)
    l1dir_inst_strobe <= (state == lit(8, width: 5))
    l1dir_inst_way <= pcx_packet[108..107]
    l1dir_inst_address <= pcx_packet[103..64]
    l1dir_inst_load <= (pcx_packet[122..118] == lit(0, width: 5))
    l1dir_inst_ifill <= (pcx_packet[122..118] == lit(16, width: 5))
    l1dir_inst_store <= (pcx_packet[122..118] == lit(1, width: 5))
    l1dir_inst_cas <= (pcx_packet[122..118] == lit(2, width: 5))
    l1dir_inst_swap <= (pcx_packet[122..118] == lit(6, width: 5))
    l1dir_inst_strload <= (pcx_packet[122..118] == lit(4, width: 5))
    l1dir_inst_strstore <= (pcx_packet[122..118] == lit(5, width: 5))
    l1dir_inst_cacheable <= ((~pcx_packet[117]) & (~pcx_req_d[4]))
    l1dir_inst_prefetch <= pcx_packet[110]
    l1dir_inst_invalidate <= pcx_packet[111]
    l1dir_inst_blockstore <= (pcx_packet[109] | pcx_packet[110])
  end
end
