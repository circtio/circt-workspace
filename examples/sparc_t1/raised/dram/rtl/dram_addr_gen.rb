# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_addr_gen.v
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

# design/sys/iop/dram/rtl/dram_addr_gen.v:21 (fixed configuration)
class DramAddrGen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_addr_gen"
  end

  output :addr_err
  output :rank_adr
  output :stack_adr
  output :bank_adr, width: 3
  output :ras_adr, width: 15
  output :cas_adr, width: 14
  output :addr_parity
  input :addr_in, width: 36
  input :config_reg, width: 9
  input :two_channel_mode
  input :rank1_present
  input :eight_bank_mode

  wire :ras_adr_cas12, width: 15
  wire :ras_adr_cas11, width: 15
  wire :stack_adr_present
  wire :rank_adr_present
  wire :upper_addr_no_sd_no_rank, width: 9
  wire :upper_addr_sd_or_rank, width: 8
  wire :upper_addr_sd_and_rank, width: 7
  wire :upper_addr, width: 9

  behavior do
    _ras_adr_cas12_1 = case_expr(config_reg[8..5], {
      14 => cat(lit(0, width: 1), addr_in[29..16]),
      13 => cat(lit(0, width: 2), addr_in[28..16])
    }, default: addr_in[30..16], width: 15)
    _ras_adr_cas12_2 = case_expr(config_reg[8..5], {
      14 => cat(lit(0, width: 1), addr_in[28..15]),
      13 => cat(lit(0, width: 2), addr_in[27..15])
    }, default: addr_in[29..15], width: 15)
    _ras_adr_cas12_3 = case_expr(config_reg[8..5], {
      14 => cat(lit(0, width: 1), addr_in[30..17]),
      13 => cat(lit(0, width: 2), addr_in[29..17])
    }, default: addr_in[31..17], width: 15)
    ras_adr_cas12 <= mux(two_channel_mode, mux(eight_bank_mode, _ras_adr_cas12_1, _ras_adr_cas12_2), mux(eight_bank_mode, _ras_adr_cas12_3, _ras_adr_cas12_1))
    _ras_adr_cas11_4 = case_expr(config_reg[8..5], {
      14 => cat(lit(0, width: 1), addr_in[27..14]),
      13 => cat(lit(0, width: 2), addr_in[26..14])
    }, default: addr_in[28..14], width: 15)
    ras_adr_cas11 <= mux(two_channel_mode, mux(eight_bank_mode, _ras_adr_cas12_2, _ras_adr_cas11_4), mux(eight_bank_mode, _ras_adr_cas12_1, _ras_adr_cas12_2))
    ras_adr <= mux((config_reg[4..1] == lit(12, width: 4)), ras_adr_cas12, ras_adr_cas11)
    _stack_adr_present_5 = case_expr(config_reg[8..5], {
      14 => mux((config_reg[4..1] == lit(12, width: 4)), addr_in[30], addr_in[29]),
      13 => mux((config_reg[4..1] == lit(12, width: 4)), addr_in[29], addr_in[28])
    }, default: mux((config_reg[4..1] == lit(12, width: 4)), addr_in[31], addr_in[30]), width: 1)
    _stack_adr_present_6 = case_expr(config_reg[8..5], {
      14 => mux((config_reg[4..1] == lit(12, width: 4)), addr_in[29], addr_in[28]),
      13 => mux((config_reg[4..1] == lit(12, width: 4)), addr_in[28], addr_in[27])
    }, default: mux((config_reg[4..1] == lit(12, width: 4)), addr_in[30], addr_in[29]), width: 1)
    _stack_adr_present_7 = case_expr(config_reg[8..5], {
      14 => mux((config_reg[4..1] == lit(12, width: 4)), addr_in[31], addr_in[30]),
      13 => mux((config_reg[4..1] == lit(12, width: 4)), addr_in[30], addr_in[29])
    }, default: mux((config_reg[4..1] == lit(12, width: 4)), addr_in[32], addr_in[31]), width: 1)
    stack_adr_present <= mux(two_channel_mode, mux(eight_bank_mode, _stack_adr_present_5, _stack_adr_present_6), mux(eight_bank_mode, _stack_adr_present_7, _stack_adr_present_5))
    stack_adr <= mux(config_reg[0], stack_adr_present, lit(0, width: 1))
    _rank_adr_present_8 = mux(eight_bank_mode, mux(config_reg[0], _stack_adr_present_7, _stack_adr_present_5), mux(config_reg[0], _stack_adr_present_5, _stack_adr_present_6))
    _rank_adr_present_9 = case_expr(config_reg[8..5], {
      14 => mux((config_reg[4..1] == lit(12, width: 4)), addr_in[32], addr_in[31]),
      13 => mux((config_reg[4..1] == lit(12, width: 4)), addr_in[31], addr_in[30])
    }, default: mux((config_reg[4..1] == lit(12, width: 4)), addr_in[33], addr_in[32]), width: 1)
    _rank_adr_present_10 = mux(eight_bank_mode, mux(config_reg[0], _rank_adr_present_9, _stack_adr_present_7), mux(config_reg[0], _stack_adr_present_7, _stack_adr_present_5))
    rank_adr_present <= mux(two_channel_mode, _rank_adr_present_8, _rank_adr_present_10)
    rank_adr <= mux(rank1_present, rank_adr_present, lit(0, width: 1))
    _upper_addr_no_sd_no_rank_11 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 3), addr_in[35..30]), cat(lit(0, width: 2), addr_in[35..29]))
    _upper_addr_no_sd_no_rank_12 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 2), addr_in[35..29]), cat(lit(0, width: 1), addr_in[35..28]))
    _upper_addr_no_sd_no_rank_13 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 4), addr_in[35..31]), cat(lit(0, width: 3), addr_in[35..30]))
    _upper_addr_no_sd_no_rank_14 = case_expr(config_reg[8..5], {
      14 => _upper_addr_no_sd_no_rank_11,
      13 => _upper_addr_no_sd_no_rank_12
    }, default: _upper_addr_no_sd_no_rank_13, width: 9)
    _upper_addr_no_sd_no_rank_15 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), addr_in[35..28]), addr_in[35..27])
    _upper_addr_no_sd_no_rank_16 = case_expr(config_reg[8..5], {
      14 => _upper_addr_no_sd_no_rank_12,
      13 => _upper_addr_no_sd_no_rank_15
    }, default: _upper_addr_no_sd_no_rank_11, width: 9)
    _upper_addr_no_sd_no_rank_17 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 5), addr_in[35..32]), cat(lit(0, width: 4), addr_in[35..31]))
    _upper_addr_no_sd_no_rank_18 = case_expr(config_reg[8..5], {
      14 => _upper_addr_no_sd_no_rank_13,
      13 => _upper_addr_no_sd_no_rank_11
    }, default: _upper_addr_no_sd_no_rank_17, width: 9)
    upper_addr_no_sd_no_rank <= mux(two_channel_mode, mux(eight_bank_mode, _upper_addr_no_sd_no_rank_14, _upper_addr_no_sd_no_rank_16), mux(eight_bank_mode, _upper_addr_no_sd_no_rank_18, _upper_addr_no_sd_no_rank_14))
    _upper_addr_sd_or_rank_19 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 3), addr_in[35..31]), cat(lit(0, width: 2), addr_in[35..30]))
    _upper_addr_sd_or_rank_20 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 2), addr_in[35..30]), cat(lit(0, width: 1), addr_in[35..29]))
    _upper_addr_sd_or_rank_21 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 4), addr_in[35..32]), cat(lit(0, width: 3), addr_in[35..31]))
    _upper_addr_sd_or_rank_22 = case_expr(config_reg[8..5], {
      14 => _upper_addr_sd_or_rank_19,
      13 => _upper_addr_sd_or_rank_20
    }, default: _upper_addr_sd_or_rank_21, width: 8)
    _upper_addr_sd_or_rank_23 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), addr_in[35..29]), addr_in[35..28])
    _upper_addr_sd_or_rank_24 = case_expr(config_reg[8..5], {
      14 => _upper_addr_sd_or_rank_20,
      13 => _upper_addr_sd_or_rank_23
    }, default: _upper_addr_sd_or_rank_19, width: 8)
    _upper_addr_sd_or_rank_25 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 5), addr_in[35..33]), cat(lit(0, width: 4), addr_in[35..32]))
    _upper_addr_sd_or_rank_26 = case_expr(config_reg[8..5], {
      14 => _upper_addr_sd_or_rank_21,
      13 => _upper_addr_sd_or_rank_19
    }, default: _upper_addr_sd_or_rank_25, width: 8)
    upper_addr_sd_or_rank <= mux(two_channel_mode, mux(eight_bank_mode, _upper_addr_sd_or_rank_22, _upper_addr_sd_or_rank_24), mux(eight_bank_mode, _upper_addr_sd_or_rank_26, _upper_addr_sd_or_rank_22))
    _upper_addr_sd_and_rank_27 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 3), addr_in[35..32]), cat(lit(0, width: 2), addr_in[35..31]))
    _upper_addr_sd_and_rank_28 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 2), addr_in[35..31]), cat(lit(0, width: 1), addr_in[35..30]))
    _upper_addr_sd_and_rank_29 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 4), addr_in[35..33]), cat(lit(0, width: 3), addr_in[35..32]))
    _upper_addr_sd_and_rank_30 = case_expr(config_reg[8..5], {
      14 => _upper_addr_sd_and_rank_27,
      13 => _upper_addr_sd_and_rank_28
    }, default: _upper_addr_sd_and_rank_29, width: 7)
    _upper_addr_sd_and_rank_31 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), addr_in[35..30]), addr_in[35..29])
    _upper_addr_sd_and_rank_32 = case_expr(config_reg[8..5], {
      14 => _upper_addr_sd_and_rank_28,
      13 => _upper_addr_sd_and_rank_31
    }, default: _upper_addr_sd_and_rank_27, width: 7)
    _upper_addr_sd_and_rank_33 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 5), addr_in[35..34]), cat(lit(0, width: 4), addr_in[35..33]))
    _upper_addr_sd_and_rank_34 = case_expr(config_reg[8..5], {
      14 => _upper_addr_sd_and_rank_29,
      13 => _upper_addr_sd_and_rank_27
    }, default: _upper_addr_sd_and_rank_33, width: 7)
    upper_addr_sd_and_rank <= mux(two_channel_mode, mux(eight_bank_mode, _upper_addr_sd_and_rank_30, _upper_addr_sd_and_rank_32), mux(eight_bank_mode, _upper_addr_sd_and_rank_34, _upper_addr_sd_and_rank_30))
    _upper_addr_35 = mux((rank1_present | config_reg[0]), cat(upper_addr_sd_or_rank, lit(0, width: 1)), upper_addr_no_sd_no_rank)
    upper_addr <= mux((rank1_present & config_reg[0]), cat(upper_addr_sd_and_rank, lit(0, width: 2)), _upper_addr_35)
    addr_err <= reduce_or(upper_addr)
    _cas_adr_36 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), addr_in[15..14], lit(1, width: 1), addr_in[13..6], addr_in[1..0]), cat(lit(0, width: 2), addr_in[14], lit(1, width: 1), addr_in[13..6], addr_in[1..0]))
    _cas_adr_37 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), addr_in[14..13], lit(1, width: 1), addr_in[12..5], addr_in[1..0]), cat(lit(0, width: 2), addr_in[13], lit(1, width: 1), addr_in[12..5], addr_in[1..0]))
    _cas_adr_38 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), addr_in[16..15], lit(1, width: 1), addr_in[14..7], addr_in[1..0]), cat(lit(0, width: 2), addr_in[15], lit(1, width: 1), addr_in[14..7], addr_in[1..0]))
    cas_adr <= mux(two_channel_mode, mux(eight_bank_mode, _cas_adr_36, _cas_adr_37), mux(eight_bank_mode, _cas_adr_38, _cas_adr_36))
    _bank_adr_39 = mux(rank1_present, cat(rank_adr, ((addr_in[4..3] ^ addr_in[15..14]) ^ addr_in[25..24])), cat(lit(0, width: 1), ((addr_in[4..3] ^ addr_in[15..14]) ^ addr_in[25..24])))
    _bank_adr_40 = mux(config_reg[0], cat(stack_adr, ((addr_in[4..3] ^ addr_in[15..14]) ^ addr_in[25..24])), _bank_adr_39)
    _bank_adr_41 = mux(rank1_present, cat(rank_adr, ((addr_in[5..4] ^ addr_in[15..14]) ^ addr_in[25..24])), cat(lit(0, width: 1), ((addr_in[5..4] ^ addr_in[15..14]) ^ addr_in[25..24])))
    _bank_adr_42 = mux(config_reg[0], cat(stack_adr, ((addr_in[5..4] ^ addr_in[15..14]) ^ addr_in[25..24])), _bank_adr_41)
    bank_adr <= mux(two_channel_mode, mux(eight_bank_mode, ((addr_in[5..3] ^ addr_in[16..14]) ^ addr_in[26..24]), _bank_adr_40), mux(eight_bank_mode, ((addr_in[6..4] ^ addr_in[16..14]) ^ addr_in[26..24]), _bank_adr_42))
    addr_parity <= mux(two_channel_mode, reduce_xor(addr_in[35..3]), reduce_xor(addr_in[35..4]))
  end
end
