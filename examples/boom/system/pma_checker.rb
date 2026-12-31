# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/PMAChecker.sv:2 (fixed configuration)
class PmaChecker < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "PMAChecker"
  end

  input :io_paddr, width: 40
  output :io_resp_cacheable
  output :io_resp_r
  output :io_resp_w
  output :io_resp_pp
  output :io_resp_al
  output :io_resp_aa
  output :io_resp_x
  output :io_resp_eff

  wire :_GEN, width: 9
  wire :_GEN_0, width: 10
  wire :_GEN_1, width: 14
  wire :_GEN_2, width: 12
  wire :_GEN_3, width: 4
  wire :legal_address
  wire :_GEN_4, width: 5
  wire :_GEN_5, width: 6
  wire :_GEN_6, width: 7
  wire :_GEN_7, width: 3
  wire :_GEN_8, width: 6
  wire :_GEN_9, width: 4
  wire :_GEN_10, width: 7
  wire :_GEN_11, width: 2

  behavior do
    _GEN <= (io_paddr[20..12] ^ lit(0x100, width: 9))
    _GEN_0 <= (io_paddr[25..16] ^ lit(0x200, width: 10))
    _GEN_1 <= (io_paddr[25..12] ^ lit(0x2010, width: 14))
    _GEN_2 <= (io_paddr[27..16] ^ lit(0x800, width: 12))
    _GEN_3 <= (io_paddr[31..28] ^ lit(8, width: 4))
    _legal_address_1 = ((io_paddr[39..12] == lit(0, width: 28)) | (cat(io_paddr[39..13], (~io_paddr[12])) == lit(0, width: 28)))
    _legal_address_2 = ((_legal_address_1 | (cat(io_paddr[39..14], (~io_paddr[13..12])) == lit(0, width: 28))) | (cat(io_paddr[39..17], (~io_paddr[16])) == lit(0, width: 24)))
    _legal_address_3 = ((_legal_address_2 | (cat(io_paddr[39..21], _GEN) == lit(0, width: 28))) | (cat(io_paddr[39..21], (io_paddr[20..12] ^ lit(0x110, width: 9))) == lit(0, width: 28)))
    _legal_address_4 = ((_legal_address_3 | (cat(io_paddr[39..26], _GEN_0) == lit(0, width: 24))) | (cat(io_paddr[39..26], _GEN_1) == lit(0, width: 28)))
    _legal_address_5 = ((_legal_address_4 | (cat(io_paddr[39..28], _GEN_2) == lit(0, width: 24))) | (cat(io_paddr[39..28], (~io_paddr[27..26])) == lit(0, width: 14)))
    _legal_address_6 = (_legal_address_5 | (cat(io_paddr[39..29], (io_paddr[28..12] ^ lit(0x10020, width: 17))) == lit(0, width: 28)))
    legal_address <= (_legal_address_6 | (cat(io_paddr[39..32], _GEN_3) == lit(0, width: 12)))
    _GEN_4 <= cat(io_paddr[31], io_paddr[28..27], io_paddr[20], io_paddr[16])
    _GEN_5 <= cat(io_paddr[31], io_paddr[28..27], io_paddr[25], _GEN[8], io_paddr[12])
    _GEN_6 <= cat(io_paddr[31], io_paddr[28..27], _GEN_1[13], io_paddr[20], _GEN_1[4], io_paddr[12])
    _GEN_7 <= cat(io_paddr[31], io_paddr[28], _GEN_2[11])
    _GEN_8 <= cat(io_paddr[31], io_paddr[28], _GEN_2[11], io_paddr[25], io_paddr[20], io_paddr[16])
    _GEN_9 <= (io_paddr[28..25] ^ lit(8, width: 4))
    _GEN_10 <= cat(io_paddr[31], _GEN_9[3..2], io_paddr[25], io_paddr[20], io_paddr[16], io_paddr[12])
    _GEN_11 <= cat(_GEN_3[3], io_paddr[28])
    io_resp_cacheable <= (legal_address & ((cat(io_paddr[31], _GEN_2[11..10], io_paddr[16]) == lit(0, width: 4)) | (~_GEN_3[3])))
    io_resp_r <= legal_address
    _io_resp_w_7 = (((((~reduce_or(_GEN_4)) | (~reduce_or(_GEN_5))) | (~reduce_or(_GEN_6))) | (~reduce_or(_GEN_7))) | (~reduce_or(_GEN_8)))
    io_resp_w <= (legal_address & ((_io_resp_w_7 | (~reduce_or(_GEN_10))) | (~reduce_or(_GEN_11))))
    io_resp_pp <= (legal_address & ((_io_resp_w_7 | (~reduce_or(_GEN_10))) | (~reduce_or(_GEN_11))))
    io_resp_al <= (legal_address & ((_io_resp_w_7 | (~reduce_or(_GEN_10))) | (~reduce_or(_GEN_11))))
    io_resp_aa <= (legal_address & ((_io_resp_w_7 | (~reduce_or(_GEN_10))) | (~reduce_or(_GEN_11))))
    _io_resp_x_8 = (cat(io_paddr[31], io_paddr[28..25], io_paddr[20], io_paddr[16], io_paddr[13..12]) == lit(0, width: 9))
    _io_resp_x_9 = (cat(io_paddr[31], io_paddr[28..25], io_paddr[20], io_paddr[16], (~io_paddr[13..12])) == lit(0, width: 9))
    _io_resp_x_10 = ((_io_resp_x_8 | _io_resp_x_9) | (cat(io_paddr[31], io_paddr[28..25], io_paddr[20], (~io_paddr[16])) == lit(0, width: 7)))
    _io_resp_x_11 = (cat(io_paddr[31], io_paddr[28], _GEN_2[11..9], io_paddr[20], io_paddr[16]) == lit(0, width: 7))
    io_resp_x <= (legal_address & ((_io_resp_x_10 | _io_resp_x_11) | (~reduce_or(_GEN_11))))
    _io_resp_eff_12 = (cat(io_paddr[31], io_paddr[28..25], io_paddr[20], io_paddr[16], io_paddr[13]) == lit(0, width: 8))
    _io_resp_eff_13 = (_io_resp_eff_12 | (cat(io_paddr[31], io_paddr[28..25], _GEN[8], io_paddr[13..12]) == lit(0, width: 8)))
    _io_resp_eff_14 = (cat(io_paddr[31], io_paddr[28..26], _GEN_0[9], io_paddr[20], io_paddr[16]) == lit(0, width: 7))
    _io_resp_eff_15 = (cat(io_paddr[31], io_paddr[28..26], _GEN_1[13], io_paddr[20], _GEN_1[4], io_paddr[13..12]) == lit(0, width: 9))
    _io_resp_eff_16 = (((_io_resp_eff_13 | _io_resp_eff_14) | _io_resp_eff_15) | (cat(io_paddr[31], io_paddr[28], (~io_paddr[27..26])) == lit(0, width: 4)))
    _io_resp_eff_17 = (_io_resp_eff_16 | (cat(io_paddr[31], _GEN_9, io_paddr[20], io_paddr[16], io_paddr[13..12]) == lit(0, width: 9)))
    io_resp_eff <= (legal_address & _io_resp_eff_17)
  end
end
