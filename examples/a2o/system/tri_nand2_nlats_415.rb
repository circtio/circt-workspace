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
# // *!****************************************************************
# // *! FILENAME    : tri_nand2_nlats.v
# // *! DESCRIPTION : n-bit scannable m/s latch, for bit stacking, with nand2 gate in front
# // *!****************************************************************

# dev/verilog/trilib/tri_nand2_nlats.v:38 (fixed configuration)
class TriNand2Nlats415 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "tri_nand2_nlats_415"
  end

  input :vd
  input :gd
  input :clk
  input :rst
  input :d1clk
  input :d2clk
  input :scanin, width: 53
  output :scanout, width: 53
  input :a1, width: 53
  input :a2, width: 53
  output :qb, width: 53

  wire :sreset
  wire :int_din, width: 53
  wire :int_dout, width: 53
  wire :vact, width: 53
  wire :vact_b, width: 53
  wire :vsreset, width: 53
  wire :vsreset_b, width: 53
  wire :vthold, width: 53
  wire :vthold_b, width: 53
  wire :din, width: 53
  wire :unused

  sequential clock: :clk do
    int_dout <= mux(sreset, int_din, mux((d1clk & d2clk), int_din, int_dout))
  end

  behavior do
    sreset <= lit(0, width: 1)
    vsreset <= sreset.replicate(53)
    vsreset_b <= (~sreset).replicate(53)
    din <= (a1 & a2)
    int_din <= ((vsreset_b & din) | (vsreset & lit(0, width: 53)))
    vact <= d1clk.replicate(53)
    vact_b <= (~d1clk).replicate(53)
    vthold_b <= d2clk.replicate(53)
    vthold <= (~d2clk).replicate(53)
    qb <= (~int_dout)
    scanout <= lit(0, width: 53)
    unused <= reduce_or(scanin)
  end
end
