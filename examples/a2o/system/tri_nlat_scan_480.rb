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
# // *! FILENAME    : tri_nlat_scan.v
# // *! DESCRIPTION : Basic n-bit latch
# // *!****************************************************************

# dev/verilog/trilib/tri_nlat_scan.v:38 (fixed configuration)
class TriNlatScan480 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "tri_nlat_scan_480"
  end

  input :vd
  input :gd
  input :d1clk
  input :d2clk
  input :clk
  input :rst
  input :din, width: 28
  input :scan_in, width: 28
  output :q, width: 28
  output :q_b, width: 28
  output :scan_out, width: 28

  wire :genblk1_sreset
  wire :genblk1_int_din, width: 28
  wire :genblk1_int_dout, width: 28
  wire :genblk1_vact, width: 28
  wire :genblk1_vact_b, width: 28
  wire :genblk1_vsreset, width: 28
  wire :genblk1_vsreset_b, width: 28
  wire :genblk1_vthold, width: 28
  wire :genblk1_vthold_b, width: 28
  wire :genblk1_unused

  sequential clock: :clk do
    genblk1_int_dout <= mux(genblk1_sreset, genblk1_int_din, mux((d1clk & d2clk), genblk1_int_din, genblk1_int_dout))
  end

  behavior do
    genblk1_sreset <= rst
    genblk1_vsreset <= genblk1_sreset.replicate(28)
    genblk1_vsreset_b <= (~genblk1_sreset).replicate(28)
    genblk1_int_din <= ((genblk1_vsreset_b & din) | (genblk1_vsreset & lit(0xfffffff, width: 28)))
    genblk1_vact <= d1clk.replicate(28)
    genblk1_vact_b <= (~d1clk).replicate(28)
    genblk1_vthold_b <= d2clk.replicate(28)
    genblk1_vthold <= (~d2clk).replicate(28)
    q <= genblk1_int_dout
    q_b <= (~genblk1_int_dout)
    scan_out <= lit(0, width: 28)
    genblk1_unused <= reduce_or(scan_in)
  end
end
