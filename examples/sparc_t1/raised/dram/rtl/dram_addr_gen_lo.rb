# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_addr_gen_lo.v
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

# design/sys/iop/dram/rtl/dram_addr_gen_lo.v:21 (fixed configuration)
class DramAddrGenLo < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_addr_gen_lo"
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
  input :rank1_present
  input :two_channel_mode
  input :eight_bank_mode

  wire :ras_adr_cas12, width: 15
  wire :ras_adr_cas11, width: 15
  wire :upper_addr_cas12, width: 8
  wire :upper_addr_cas11, width: 9
  wire :upper_addr, width: 9

  behavior do
    _ras_adr_cas12_1 = mux(rank1_present, mux(config_reg[0], addr_in[32..18], addr_in[31..17]), mux(config_reg[0], addr_in[31..17], addr_in[30..16]))
    _ras_adr_cas12_2 = mux(rank1_present, mux(config_reg[0], addr_in[31..17], addr_in[30..16]), mux(config_reg[0], addr_in[30..16], addr_in[29..15]))
    _ras_adr_cas12_3 = mux(rank1_present, mux(config_reg[0], addr_in[33..19], addr_in[32..18]), mux(config_reg[0], addr_in[32..18], addr_in[31..17]))
    ras_adr_cas12 <= mux(two_channel_mode, mux(eight_bank_mode, _ras_adr_cas12_1, _ras_adr_cas12_2), mux(eight_bank_mode, _ras_adr_cas12_3, _ras_adr_cas12_1))
    _ras_adr_cas11_4 = mux(rank1_present, mux(config_reg[0], addr_in[30..16], addr_in[29..15]), mux(config_reg[0], addr_in[29..15], addr_in[28..14]))
    ras_adr_cas11 <= mux(two_channel_mode, mux(eight_bank_mode, _ras_adr_cas12_2, _ras_adr_cas11_4), mux(eight_bank_mode, _ras_adr_cas12_1, _ras_adr_cas12_2))
    ras_adr <= mux((config_reg[4..1] == lit(12, width: 4)), ras_adr_cas12, ras_adr_cas11)
    _upper_addr_cas12_5 = case_expr(config_reg[8..5], {
      15 => cat(lit(0, width: 5), addr_in[35..33]),
      14 => cat(lit(0, width: 4), addr_in[35..32])
    }, default: cat(lit(0, width: 3), addr_in[35..31]), width: 8)
    _upper_addr_cas12_6 = case_expr(config_reg[8..5], {
      15 => cat(lit(0, width: 4), addr_in[35..32]),
      14 => cat(lit(0, width: 3), addr_in[35..31])
    }, default: cat(lit(0, width: 2), addr_in[35..30]), width: 8)
    _upper_addr_cas12_7 = case_expr(config_reg[8..5], {
      15 => cat(lit(0, width: 3), addr_in[35..31]),
      14 => cat(lit(0, width: 2), addr_in[35..30])
    }, default: cat(lit(0, width: 1), addr_in[35..29]), width: 8)
    _upper_addr_cas12_8 = mux(rank1_present, mux(config_reg[0], _upper_addr_cas12_5, _upper_addr_cas12_6), mux(config_reg[0], _upper_addr_cas12_6, _upper_addr_cas12_7))
    _upper_addr_cas12_9 = case_expr(config_reg[8..5], {
      15 => cat(lit(0, width: 2), addr_in[35..30]),
      14 => cat(lit(0, width: 1), addr_in[35..29])
    }, default: addr_in[35..28], width: 8)
    _upper_addr_cas12_10 = mux(rank1_present, mux(config_reg[0], _upper_addr_cas12_6, _upper_addr_cas12_7), mux(config_reg[0], _upper_addr_cas12_7, _upper_addr_cas12_9))
    _upper_addr_cas12_11 = case_expr(config_reg[8..5], {
      15 => cat(lit(0, width: 6), addr_in[35..34]),
      14 => cat(lit(0, width: 5), addr_in[35..33])
    }, default: cat(lit(0, width: 4), addr_in[35..32]), width: 8)
    _upper_addr_cas12_12 = mux(rank1_present, mux(config_reg[0], _upper_addr_cas12_11, _upper_addr_cas12_5), mux(config_reg[0], _upper_addr_cas12_5, _upper_addr_cas12_6))
    upper_addr_cas12 <= mux(two_channel_mode, mux(eight_bank_mode, _upper_addr_cas12_8, _upper_addr_cas12_10), mux(eight_bank_mode, _upper_addr_cas12_12, _upper_addr_cas12_8))
    _upper_addr_cas11_13 = case_expr(config_reg[8..5], {
      15 => cat(lit(0, width: 5), addr_in[35..32]),
      14 => cat(lit(0, width: 4), addr_in[35..31])
    }, default: cat(lit(0, width: 3), addr_in[35..30]), width: 9)
    _upper_addr_cas11_14 = case_expr(config_reg[8..5], {
      15 => cat(lit(0, width: 4), addr_in[35..31]),
      14 => cat(lit(0, width: 3), addr_in[35..30])
    }, default: cat(lit(0, width: 2), addr_in[35..29]), width: 9)
    _upper_addr_cas11_15 = case_expr(config_reg[8..5], {
      15 => cat(lit(0, width: 3), addr_in[35..30]),
      14 => cat(lit(0, width: 2), addr_in[35..29])
    }, default: cat(lit(0, width: 1), addr_in[35..28]), width: 9)
    _upper_addr_cas11_16 = mux(rank1_present, mux(config_reg[0], _upper_addr_cas11_13, _upper_addr_cas11_14), mux(config_reg[0], _upper_addr_cas11_14, _upper_addr_cas11_15))
    _upper_addr_cas11_17 = case_expr(config_reg[8..5], {
      15 => cat(lit(0, width: 2), addr_in[35..29]),
      14 => cat(lit(0, width: 1), addr_in[35..28])
    }, default: addr_in[35..27], width: 9)
    _upper_addr_cas11_18 = mux(rank1_present, mux(config_reg[0], _upper_addr_cas11_14, _upper_addr_cas11_15), mux(config_reg[0], _upper_addr_cas11_15, _upper_addr_cas11_17))
    _upper_addr_cas11_19 = case_expr(config_reg[8..5], {
      15 => cat(lit(0, width: 6), addr_in[35..33]),
      14 => cat(lit(0, width: 5), addr_in[35..32])
    }, default: cat(lit(0, width: 4), addr_in[35..31]), width: 9)
    _upper_addr_cas11_20 = mux(rank1_present, mux(config_reg[0], _upper_addr_cas11_19, _upper_addr_cas11_13), mux(config_reg[0], _upper_addr_cas11_13, _upper_addr_cas11_14))
    upper_addr_cas11 <= mux(two_channel_mode, mux(eight_bank_mode, _upper_addr_cas11_16, _upper_addr_cas11_18), mux(eight_bank_mode, _upper_addr_cas11_20, _upper_addr_cas11_16))
    upper_addr <= mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), upper_addr_cas12), upper_addr_cas11)
    addr_err <= reduce_or(upper_addr)
    _cas_adr_21 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), addr_in[17..16], lit(1, width: 1), addr_in[15..8], addr_in[1..0]), cat(lit(0, width: 2), addr_in[16], lit(1, width: 1), addr_in[15..8], addr_in[1..0]))
    _cas_adr_22 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), addr_in[16..15], lit(1, width: 1), addr_in[14..7], addr_in[1..0]), cat(lit(0, width: 2), addr_in[15], lit(1, width: 1), addr_in[14..7], addr_in[1..0]))
    _cas_adr_23 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), addr_in[15..14], lit(1, width: 1), addr_in[13..6], addr_in[1..0]), cat(lit(0, width: 2), addr_in[14], lit(1, width: 1), addr_in[13..6], addr_in[1..0]))
    _cas_adr_24 = mux(rank1_present, mux(config_reg[0], _cas_adr_21, _cas_adr_22), mux(config_reg[0], _cas_adr_22, _cas_adr_23))
    _cas_adr_25 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), addr_in[14..13], lit(1, width: 1), addr_in[12..5], addr_in[1..0]), cat(lit(0, width: 2), addr_in[13], lit(1, width: 1), addr_in[12..5], addr_in[1..0]))
    _cas_adr_26 = mux(rank1_present, mux(config_reg[0], _cas_adr_22, _cas_adr_23), mux(config_reg[0], _cas_adr_23, _cas_adr_25))
    _cas_adr_27 = mux((config_reg[4..1] == lit(12, width: 4)), cat(lit(0, width: 1), addr_in[18..17], lit(1, width: 1), addr_in[16..9], addr_in[1..0]), cat(lit(0, width: 2), addr_in[17], lit(1, width: 1), addr_in[16..9], addr_in[1..0]))
    _cas_adr_28 = mux(rank1_present, mux(config_reg[0], _cas_adr_27, _cas_adr_21), mux(config_reg[0], _cas_adr_21, _cas_adr_22))
    cas_adr <= mux(two_channel_mode, mux(eight_bank_mode, _cas_adr_24, _cas_adr_26), mux(eight_bank_mode, _cas_adr_28, _cas_adr_24))
    _rank_adr_29 = mux(eight_bank_mode, mux(rank1_present, mux(config_reg[0], addr_in[7], addr_in[6]), lit(0, width: 1)), mux(rank1_present, mux(config_reg[0], addr_in[6], addr_in[5]), lit(0, width: 1)))
    _rank_adr_30 = mux(eight_bank_mode, mux(rank1_present, mux(config_reg[0], addr_in[8], addr_in[7]), lit(0, width: 1)), mux(rank1_present, mux(config_reg[0], addr_in[7], addr_in[6]), lit(0, width: 1)))
    rank_adr <= mux(two_channel_mode, _rank_adr_29, _rank_adr_30)
    _stack_adr_31 = mux(eight_bank_mode, mux(config_reg[0], addr_in[6], lit(0, width: 1)), mux(config_reg[0], addr_in[5], lit(0, width: 1)))
    _stack_adr_32 = mux(eight_bank_mode, mux(config_reg[0], addr_in[7], lit(0, width: 1)), mux(config_reg[0], addr_in[6], lit(0, width: 1)))
    stack_adr <= mux(two_channel_mode, _stack_adr_31, _stack_adr_32)
    _bank_adr_33 = mux(rank1_present, cat(rank_adr, ((addr_in[4..3] ^ addr_in[15..14]) ^ addr_in[25..24])), cat(lit(0, width: 1), ((addr_in[4..3] ^ addr_in[15..14]) ^ addr_in[25..24])))
    _bank_adr_34 = mux(config_reg[0], cat(stack_adr, ((addr_in[4..3] ^ addr_in[15..14]) ^ addr_in[25..24])), _bank_adr_33)
    _bank_adr_35 = mux(rank1_present, cat(rank_adr, ((addr_in[5..4] ^ addr_in[15..14]) ^ addr_in[25..24])), cat(lit(0, width: 1), ((addr_in[5..4] ^ addr_in[15..14]) ^ addr_in[25..24])))
    _bank_adr_36 = mux(config_reg[0], cat(stack_adr, ((addr_in[5..4] ^ addr_in[15..14]) ^ addr_in[25..24])), _bank_adr_35)
    bank_adr <= mux(two_channel_mode, mux(eight_bank_mode, ((addr_in[5..3] ^ addr_in[16..14]) ^ addr_in[26..24]), _bank_adr_34), mux(eight_bank_mode, ((addr_in[6..4] ^ addr_in[16..14]) ^ addr_in[26..24]), _bank_adr_36))
    addr_parity <= mux(two_channel_mode, reduce_xor(addr_in[35..3]), reduce_xor(addr_in[35..4]))
  end
end
