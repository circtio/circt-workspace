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
# // *! FILENAME    : tri_inv_nlats.v
# // *! DESCRIPTION : n-bit scannable m/s latch, for bit stacking, with inv gate in front
# // *!****************************************************************

# dev/verilog/trilib/tri_inv_nlats.v:38 (fixed configuration)
class TriInvNlats411 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "tri_inv_nlats_411"
  end

  input :vd
  input :gd
  input :clk
  input :rst
  input :d1clk
  input :d2clk
  input :scanin, width: 163
  output :scanout, width: 163
  input :d, width: 163
  output :qb, width: 163

  wire :genblk1_sreset
  wire :genblk1_int_din, width: 163
  wire :genblk1_int_dout, width: 163
  wire :genblk1_vact, width: 163
  wire :genblk1_vact_b, width: 163
  wire :genblk1_vsreset, width: 163
  wire :genblk1_vsreset_b, width: 163
  wire :genblk1_vthold, width: 163
  wire :genblk1_vthold_b, width: 163
  wire :genblk1_din, width: 163
  wire :genblk1_unused

  sequential clock: :clk do
    genblk1_int_dout <= mux(genblk1_sreset, genblk1_int_din, mux((d1clk & d2clk), genblk1_int_din, genblk1_int_dout))
  end

  behavior do
    genblk1_sreset <= lit(0, width: 1)
    genblk1_vsreset <= genblk1_sreset.replicate(163)
    genblk1_vsreset_b <= (~genblk1_sreset).replicate(163)
    genblk1_din <= d
    genblk1_int_din <= ((genblk1_vsreset_b & genblk1_din) | (genblk1_vsreset & lit(0, width: 163)))
    genblk1_vact <= d1clk.replicate(163)
    genblk1_vact_b <= (~d1clk).replicate(163)
    genblk1_vthold_b <= d2clk.replicate(163)
    genblk1_vthold <= (~d2clk).replicate(163)
    qb <= (~genblk1_int_dout)
    scanout <= lit(0, width: 163)
    genblk1_unused <= reduce_or(scanin)
  end
end
