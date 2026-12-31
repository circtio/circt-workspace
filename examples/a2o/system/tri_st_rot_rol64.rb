# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
#
# //  Description:  XU Rotate - Rotate Component
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_rot_rol64.v:35 (fixed configuration)
class TriStRotRol64 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_rot_rol64"
  end

  input :word, width: 2
  input :right, width: 3
  input :amt, width: 6
  input :data_i, width: 64
  output :res_rot, width: 64

  wire :right_b, width: 3
  wire :amt_b, width: 6
  wire :word_b, width: 2
  wire :word_bus, width: 32
  wire :word_bus_b, width: 32
  wire :data_i0_adj_b, width: 32
  wire :data_i_adj, width: 64
  wire :data_i1_adj_b, width: 64
  wire :rolx16_0, width: 64
  wire :rolx16_1, width: 64
  wire :rolx16_2, width: 64
  wire :rolx16_3, width: 64
  wire :rolx04_0, width: 64
  wire :rolx04_1, width: 64
  wire :rolx04_2, width: 64
  wire :rolx04_3, width: 64
  wire :rolx01_0, width: 64
  wire :rolx01_1, width: 64
  wire :rolx01_2, width: 64
  wire :rolx01_3, width: 64
  wire :rolx01_4, width: 64
  wire :shd16, width: 64
  wire :shd16_0_b, width: 64
  wire :shd16_1_b, width: 64
  wire :shd04, width: 64
  wire :shd04_0_b, width: 64
  wire :shd04_1_b, width: 64
  wire :shd01_0_b, width: 64
  wire :shd01_1_b, width: 64
  wire :shd01_2_b, width: 64
  wire :x16_lft_b, width: 4
  wire :x16_rgt_b, width: 4
  wire :lftx16, width: 4
  wire :x04_lft_b, width: 4
  wire :x04_rgt_b, width: 4
  wire :lftx04, width: 4
  wire :x01_lft_b, width: 4
  wire :x01_rgt_b, width: 4
  wire :lftx01, width: 5
  wire :lftx01_inv, width: 5
  wire :lftx01_buf0, width: 5
  wire :lftx01_buf1, width: 5
  wire :lftx04_inv, width: 4
  wire :lftx04_buf0, width: 4
  wire :lftx04_buf1, width: 4
  wire :lftx16_inv, width: 4
  wire :lftx16_buf0, width: 4
  wire :lftx16_buf1, width: 4
  wire :lftx16_0_bus, width: 64
  wire :lftx16_1_bus, width: 64
  wire :lftx16_2_bus, width: 64
  wire :lftx16_3_bus, width: 64
  wire :lftx04_0_bus, width: 64
  wire :lftx04_1_bus, width: 64
  wire :lftx04_2_bus, width: 64
  wire :lftx04_3_bus, width: 64
  wire :lftx01_0_bus, width: 64
  wire :lftx01_1_bus, width: 64
  wire :lftx01_2_bus, width: 64
  wire :lftx01_3_bus, width: 64
  wire :lftx01_4_bus, width: 64
  wire :word_bus_b_15_0, width: 16
  wire :word_bus_b_31_16, width: 16
  wire :word_bus_15_0, width: 16
  wire :word_bus_31_16, width: 16
  wire :data_i1_adj_b_31_0, width: 32
  wire :data_i1_adj_b_63_32, width: 32
  wire :data_i_adj_31_0, width: 32
  wire :data_i_adj_63_32, width: 32
  wire :x16_lft_b_0_0
  wire :x16_lft_b_1_1
  wire :x16_lft_b_2_2
  wire :x16_lft_b_3_3
  wire :x16_rgt_b_0_0
  wire :x16_rgt_b_1_1
  wire :x16_rgt_b_2_2
  wire :x16_rgt_b_3_3
  wire :lftx16_0_0
  wire :lftx16_1_1
  wire :lftx16_2_2
  wire :lftx16_3_3
  wire :x04_lft_b_0_0
  wire :x04_lft_b_1_1
  wire :x04_lft_b_2_2
  wire :x04_lft_b_3_3
  wire :x04_rgt_b_0_0
  wire :x04_rgt_b_1_1
  wire :x04_rgt_b_2_2
  wire :x04_rgt_b_3_3
  wire :lftx04_0_0
  wire :lftx04_1_1
  wire :lftx04_2_2
  wire :lftx04_3_3
  wire :x01_lft_b_0_0
  wire :x01_lft_b_1_1
  wire :x01_lft_b_2_2
  wire :x01_lft_b_3_3
  wire :x01_rgt_b_0_0
  wire :x01_rgt_b_1_1
  wire :x01_rgt_b_2_2
  wire :x01_rgt_b_3_3
  wire :lftx01_0_0
  wire :lftx01_1_1
  wire :lftx01_2_2
  wire :lftx01_3_3
  wire :lftx01_4_4
  wire :lftx16_0_bus_31_0, width: 32
  wire :lftx16_0_bus_63_32, width: 32
  wire :lftx16_1_bus_31_0, width: 32
  wire :lftx16_1_bus_63_32, width: 32
  wire :lftx16_2_bus_31_0, width: 32
  wire :lftx16_2_bus_63_32, width: 32
  wire :lftx16_3_bus_31_0, width: 32
  wire :lftx16_3_bus_63_32, width: 32
  wire :lftx04_0_bus_31_0, width: 32
  wire :lftx04_0_bus_63_32, width: 32
  wire :lftx04_1_bus_31_0, width: 32
  wire :lftx04_1_bus_63_32, width: 32
  wire :lftx04_2_bus_31_0, width: 32
  wire :lftx04_2_bus_63_32, width: 32
  wire :lftx04_3_bus_31_0, width: 32
  wire :lftx04_3_bus_63_32, width: 32
  wire :lftx01_0_bus_31_0, width: 32
  wire :lftx01_0_bus_63_32, width: 32
  wire :lftx01_1_bus_31_0, width: 32
  wire :lftx01_1_bus_63_32, width: 32
  wire :lftx01_2_bus_31_0, width: 32
  wire :lftx01_2_bus_63_32, width: 32
  wire :lftx01_3_bus_31_0, width: 32
  wire :lftx01_3_bus_63_32, width: 32
  wire :lftx01_4_bus_31_0, width: 32
  wire :lftx01_4_bus_63_32, width: 32

  behavior do
    word_b <= (~word)
    data_i0_adj_b <= (~(data_i[63..32] & word_bus_b))
    right_b <= (~right)
    amt_b <= (~amt)
    lftx16_inv <= (~lftx16)
    lftx16_buf0 <= (~lftx16_inv)
    lftx16_buf1 <= (~lftx16_inv)
    lftx04_inv <= (~lftx04)
    lftx04_buf0 <= (~lftx04_inv)
    lftx04_buf1 <= (~lftx04_inv)
    lftx01_inv <= (~lftx01)
    lftx01_buf0 <= (~lftx01_inv)
    lftx01_buf1 <= (~lftx01_inv)
    rolx16_0 <= data_i_adj
    rolx16_1 <= cat(
      cat((~(data_i0_adj_b[15..0] & data_i1_adj_b_63_32[15..0])), data_i_adj_31_0),
      (~(data_i0_adj_b[31..16] & data_i1_adj_b_63_32[31..16]))
    )
    rolx16_2 <= cat(data_i_adj_31_0, data_i_adj_63_32)
    rolx16_3 <= cat((~data_i1_adj_b_31_0[15..0]), cat(data_i_adj_63_32, (~data_i1_adj_b_31_0[31..16])))
    shd16_0_b <= (~((lftx16_0_bus & rolx16_0) | (lftx16_1_bus & rolx16_1)))
    shd16_1_b <= (~((lftx16_2_bus & rolx16_2) | (lftx16_3_bus & rolx16_3)))
    shd16 <= (~(shd16_0_b & shd16_1_b))
    rolx04_0 <= shd16
    rolx04_1 <= cat(shd16[59..0], shd16[63..60])
    rolx04_2 <= cat(shd16[55..0], shd16[63..56])
    rolx04_3 <= cat(shd16[51..0], shd16[63..52])
    shd04_0_b <= (~((lftx04_0_bus & rolx04_0) | (lftx04_1_bus & rolx04_1)))
    shd04_1_b <= (~((lftx04_2_bus & rolx04_2) | (lftx04_3_bus & rolx04_3)))
    shd04 <= (~(shd04_0_b & shd04_1_b))
    rolx01_0 <= shd04
    rolx01_1 <= cat(shd04[62..0], shd04[63])
    rolx01_2 <= cat(shd04[61..0], shd04[63..62])
    rolx01_3 <= cat(shd04[60..0], shd04[63..61])
    rolx01_4 <= cat(shd04[59..0], shd04[63..60])
    shd01_0_b <= (~((lftx01_0_bus & rolx01_0) | (lftx01_1_bus & rolx01_1)))
    shd01_1_b <= (~((lftx01_2_bus & rolx01_2) | (lftx01_3_bus & rolx01_3)))
    shd01_2_b <= (~(lftx01_4_bus & rolx01_4))
    res_rot <= (~((shd01_0_b & shd01_1_b) & shd01_2_b))
    word_bus_b_15_0 <= word_b[0].replicate(16)
    word_bus_b_31_16 <= word_b[1].replicate(16)
    word_bus_b <= cat(word_bus_b_31_16, word_bus_b_15_0)
    word_bus_15_0 <= word[0].replicate(16)
    word_bus_31_16 <= word[1].replicate(16)
    word_bus <= cat(word_bus_31_16, word_bus_15_0)
    data_i1_adj_b_31_0 <= (~data_i[31..0])
    data_i1_adj_b_63_32 <= (~(data_i[31..0] & word_bus))
    data_i1_adj_b <= cat(data_i1_adj_b_63_32, data_i1_adj_b_31_0)
    data_i_adj_31_0 <= (~data_i1_adj_b_31_0)
    data_i_adj_63_32 <= (~(data_i0_adj_b & data_i1_adj_b_63_32))
    data_i_adj <= cat(data_i_adj_63_32, data_i_adj_31_0)
    x16_lft_b_0_0 <= (~((right_b[2] & amt[5]) & amt[4]))
    x16_lft_b_1_1 <= (~((right_b[2] & amt[5]) & amt_b[4]))
    x16_lft_b_2_2 <= (~((right_b[2] & amt_b[5]) & amt[4]))
    x16_lft_b_3_3 <= (~((right_b[2] & amt_b[5]) & amt_b[4]))
    x16_lft_b <= cat(x16_lft_b_3_3, x16_lft_b_2_2, x16_lft_b_1_1, x16_lft_b_0_0)
    x16_rgt_b_0_0 <= (~((right[2] & amt[5]) & amt[4]))
    x16_rgt_b_1_1 <= (~((right[2] & amt[5]) & amt_b[4]))
    x16_rgt_b_2_2 <= (~((right[2] & amt_b[5]) & amt[4]))
    x16_rgt_b_3_3 <= (~((right[2] & amt_b[5]) & amt_b[4]))
    x16_rgt_b <= cat(x16_rgt_b_3_3, x16_rgt_b_2_2, x16_rgt_b_1_1, x16_rgt_b_0_0)
    lftx16_0_0 <= (~(x16_lft_b_0_0 & x16_rgt_b_3_3))
    lftx16_1_1 <= (~(x16_lft_b_1_1 & x16_rgt_b_2_2))
    lftx16_2_2 <= (~(x16_lft_b_2_2 & x16_rgt_b_1_1))
    lftx16_3_3 <= (~(x16_lft_b_3_3 & x16_rgt_b_0_0))
    lftx16 <= cat(lftx16_3_3, lftx16_2_2, lftx16_1_1, lftx16_0_0)
    x04_lft_b_0_0 <= (~((right_b[1] & amt[3]) & amt[2]))
    x04_lft_b_1_1 <= (~((right_b[1] & amt[3]) & amt_b[2]))
    x04_lft_b_2_2 <= (~((right_b[1] & amt_b[3]) & amt[2]))
    x04_lft_b_3_3 <= (~((right_b[1] & amt_b[3]) & amt_b[2]))
    x04_lft_b <= cat(x04_lft_b_3_3, x04_lft_b_2_2, x04_lft_b_1_1, x04_lft_b_0_0)
    x04_rgt_b_0_0 <= (~((right[1] & amt[3]) & amt[2]))
    x04_rgt_b_1_1 <= (~((right[1] & amt[3]) & amt_b[2]))
    x04_rgt_b_2_2 <= (~((right[1] & amt_b[3]) & amt[2]))
    x04_rgt_b_3_3 <= (~((right[1] & amt_b[3]) & amt_b[2]))
    x04_rgt_b <= cat(x04_rgt_b_3_3, x04_rgt_b_2_2, x04_rgt_b_1_1, x04_rgt_b_0_0)
    lftx04_0_0 <= (~(x04_lft_b_0_0 & x04_rgt_b_3_3))
    lftx04_1_1 <= (~(x04_lft_b_1_1 & x04_rgt_b_2_2))
    lftx04_2_2 <= (~(x04_lft_b_2_2 & x04_rgt_b_1_1))
    lftx04_3_3 <= (~(x04_lft_b_3_3 & x04_rgt_b_0_0))
    lftx04 <= cat(lftx04_3_3, lftx04_2_2, lftx04_1_1, lftx04_0_0)
    x01_lft_b_0_0 <= (~((right_b[0] & amt[1]) & amt[0]))
    x01_lft_b_1_1 <= (~((right_b[0] & amt[1]) & amt_b[0]))
    x01_lft_b_2_2 <= (~((right_b[0] & amt_b[1]) & amt[0]))
    x01_lft_b_3_3 <= (~((right_b[0] & amt_b[1]) & amt_b[0]))
    x01_lft_b <= cat(x01_lft_b_3_3, x01_lft_b_2_2, x01_lft_b_1_1, x01_lft_b_0_0)
    x01_rgt_b_0_0 <= (~((right[0] & amt[1]) & amt[0]))
    x01_rgt_b_1_1 <= (~((right[0] & amt[1]) & amt_b[0]))
    x01_rgt_b_2_2 <= (~((right[0] & amt_b[1]) & amt[0]))
    x01_rgt_b_3_3 <= (~((right[0] & amt_b[1]) & amt_b[0]))
    x01_rgt_b <= cat(x01_rgt_b_3_3, x01_rgt_b_2_2, x01_rgt_b_1_1, x01_rgt_b_0_0)
    lftx01_0_0 <= (~x01_rgt_b_3_3)
    lftx01_1_1 <= (~(x01_lft_b_0_0 & x01_rgt_b_2_2))
    lftx01_2_2 <= (~(x01_lft_b_1_1 & x01_rgt_b_1_1))
    lftx01_3_3 <= (~(x01_lft_b_2_2 & x01_rgt_b_0_0))
    lftx01_4_4 <= (~x01_lft_b_3_3)
    lftx01 <= cat(lftx01_4_4, lftx01_3_3, lftx01_2_2, lftx01_1_1, lftx01_0_0)
    lftx16_0_bus_31_0 <= lftx16_buf1[3].replicate(32)
    lftx16_0_bus_63_32 <= lftx16_buf0[3].replicate(32)
    lftx16_0_bus <= cat(lftx16_0_bus_63_32, lftx16_0_bus_31_0)
    lftx16_1_bus_31_0 <= lftx16_buf1[2].replicate(32)
    lftx16_1_bus_63_32 <= lftx16_buf0[2].replicate(32)
    lftx16_1_bus <= cat(lftx16_1_bus_63_32, lftx16_1_bus_31_0)
    lftx16_2_bus_31_0 <= lftx16_buf1[1].replicate(32)
    lftx16_2_bus_63_32 <= lftx16_buf0[1].replicate(32)
    lftx16_2_bus <= cat(lftx16_2_bus_63_32, lftx16_2_bus_31_0)
    lftx16_3_bus_31_0 <= lftx16_buf1[0].replicate(32)
    lftx16_3_bus_63_32 <= lftx16_buf0[0].replicate(32)
    lftx16_3_bus <= cat(lftx16_3_bus_63_32, lftx16_3_bus_31_0)
    lftx04_0_bus_31_0 <= lftx04_buf1[3].replicate(32)
    lftx04_0_bus_63_32 <= lftx04_buf0[3].replicate(32)
    lftx04_0_bus <= cat(lftx04_0_bus_63_32, lftx04_0_bus_31_0)
    lftx04_1_bus_31_0 <= lftx04_buf1[2].replicate(32)
    lftx04_1_bus_63_32 <= lftx04_buf0[2].replicate(32)
    lftx04_1_bus <= cat(lftx04_1_bus_63_32, lftx04_1_bus_31_0)
    lftx04_2_bus_31_0 <= lftx04_buf1[1].replicate(32)
    lftx04_2_bus_63_32 <= lftx04_buf0[1].replicate(32)
    lftx04_2_bus <= cat(lftx04_2_bus_63_32, lftx04_2_bus_31_0)
    lftx04_3_bus_31_0 <= lftx04_buf1[0].replicate(32)
    lftx04_3_bus_63_32 <= lftx04_buf0[0].replicate(32)
    lftx04_3_bus <= cat(lftx04_3_bus_63_32, lftx04_3_bus_31_0)
    lftx01_0_bus_31_0 <= lftx01_buf1[4].replicate(32)
    lftx01_0_bus_63_32 <= lftx01_buf0[4].replicate(32)
    lftx01_0_bus <= cat(lftx01_0_bus_63_32, lftx01_0_bus_31_0)
    lftx01_1_bus_31_0 <= lftx01_buf1[3].replicate(32)
    lftx01_1_bus_63_32 <= lftx01_buf0[3].replicate(32)
    lftx01_1_bus <= cat(lftx01_1_bus_63_32, lftx01_1_bus_31_0)
    lftx01_2_bus_31_0 <= lftx01_buf1[2].replicate(32)
    lftx01_2_bus_63_32 <= lftx01_buf0[2].replicate(32)
    lftx01_2_bus <= cat(lftx01_2_bus_63_32, lftx01_2_bus_31_0)
    lftx01_3_bus_31_0 <= lftx01_buf1[1].replicate(32)
    lftx01_3_bus_63_32 <= lftx01_buf0[1].replicate(32)
    lftx01_3_bus <= cat(lftx01_3_bus_63_32, lftx01_3_bus_31_0)
    lftx01_4_bus_31_0 <= lftx01_buf1[0].replicate(32)
    lftx01_4_bus_63_32 <= lftx01_buf0[0].replicate(32)
    lftx01_4_bus <= cat(lftx01_4_bus_63_32, lftx01_4_bus_31_0)
  end
end
