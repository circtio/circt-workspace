# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2022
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
# // *! FILENAME    : tri_rlmreg_p.v
# // *! DESCRIPTION : Multi-bit latch, LCB included
# // *!****************************************************************

# dev/verilog/trilib/tri_rlmreg_p.v:38 (fixed configuration)
class TriRlmregP287 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "tri_rlmreg_p_287"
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
  input :scin, width: 1760
  input :din, width: 1760
  output :scout, width: 1760
  output :dout, width: 1760

  wire :sreset
  wire :int_din, width: 1760
  wire :int_dout, width: 1760
  wire :unused, width: 1761
  wire :unused_1760_1760

  sequential clock: :clk do
    int_dout <= mux(sreset, lit(0, width: 1760), mux(((act | force_t) & thold_b), int_din, int_dout))
  end

  behavior do
    sreset <= rst.resize(32).resize(1)
    int_din <= mux(sreset, lit(0, width: 1760), din)
    dout <= int_dout
    scout <= lit(0, width: 1760)
    unused_1760_1760 <= ((((d_mode | sg) | delay_lclkr) | mpw1_b) | mpw2_b)
    unused <= cat(unused_1760_1760, scin)
  end
end
