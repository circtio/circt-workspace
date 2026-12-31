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
# // *! FILENAME    : tri_lcbcntl_array_mac.v
# // *! DESCRIPTION : Used to generate control signals for LCBs
# // *!****************************************************************

# dev/verilog/trilib/tri_lcbcntl_array_mac.v:38 (fixed configuration)
class TriLcbcntlArrayMac < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_lcbcntl_array_mac"
  end

  input :vdd
  input :gnd
  input :sg
  input :clk
  input :rst
  input :scan_in
  input :scan_diag_dc
  input :thold
  output :clkoff_dc_b
  output :delay_lclkr_dc, width: 5
  output :act_dis_dc
  output :d_mode_dc
  output :mpw1_dc_b, width: 5
  output :mpw2_dc_b
  output :scan_out

  wire :unused

  behavior do
    clkoff_dc_b <= lit(1, width: 1)
    delay_lclkr_dc <= lit(0, width: 5)
    act_dis_dc <= lit(0, width: 1)
    d_mode_dc <= lit(0, width: 1)
    mpw1_dc_b <= lit(31, width: 5)
    mpw2_dc_b <= lit(1, width: 1)
    scan_out <= lit(0, width: 1)
    unused <= (((sg | scan_in) | scan_diag_dc) | thold)
  end
end
