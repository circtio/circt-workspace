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
# // *! FILENAME    : tri_aoi22_nlats_wlcb.v
# // *! DESCRIPTION : Multi-bit aoi22-latch, LCB included
# // *!
# // *!****************************************************************

# dev/verilog/trilib/tri_aoi22_nlats_wlcb.v:39 (fixed configuration)
class TriAoi22NlatsWlcb312 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "tri_aoi22_nlats_wlcb_312"
  end

  input :vd
  input :gd
  input :clk
  input :rst
  input :act
  input :force_t
  input :thold_b
  input :d_mode
  input :sg
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scin, width: 32
  output :scout, width: 32
  input :a1, width: 32
  input :a2, width: 32
  input :b1, width: 32
  input :b2, width: 32
  output :qb, width: 32

  wire :sreset
  wire :int_din, width: 32
  wire :din, width: 32
  wire :int_dout, width: 32
  wire :vact, width: 32
  wire :vact_b, width: 32
  wire :vsreset, width: 32
  wire :vsreset_b, width: 32
  wire :vthold, width: 32
  wire :vthold_b, width: 32
  wire :unused

  sequential clock: :clk do
    int_dout <= mux(sreset, int_din, mux(((act | force_t) & thold_b), int_din, int_dout))
  end

  behavior do
    sreset <= rst
    vsreset <= sreset.replicate(32)
    vsreset_b <= (~sreset).replicate(32)
    din <= ((a1 & a2) | (b1 & b2))
    int_din <= ((vsreset_b & din) | (vsreset & lit(0x7fffffff, width: 32)))
    vact <= (act | force_t).replicate(32)
    vact_b <= (~(act | force_t)).replicate(32)
    vthold_b <= thold_b.replicate(32)
    vthold <= (~thold_b).replicate(32)
    qb <= (~int_dout)
    scout <= lit(0, width: 32)
    _unused_1 = ((((d_mode.resize(32) | sg.resize(32)) | delay_lclkr.resize(32)) | mpw1_b.resize(32)) | mpw2_b.resize(32))
    unused <= (_unused_1 | scin).resize(1)
  end
end
