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
# // *! FILENAME    : tri_slat_scan.v
# // *! DESCRIPTION : n-bit scan-only latch without scan_connect
# // *!
# // *!****************************************************************

# dev/verilog/trilib/tri_slat_scan.v:39 (fixed configuration)
class TriSlatScan229 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_slat_scan_229"
  end

  input :vd
  input :gd
  input :dclk
  input :lclk
  input :scan_in, width: 16
  output :scan_out, width: 16
  output :q, width: 16
  output :q_b, width: 16

  wire :unused

  behavior do
    unused <= reduce_or(cat(dclk, lclk, scan_in))
    scan_out <= lit(0, width: 16)
    q <= lit(0xffff, width: 16)
    q_b <= lit(0, width: 16)
  end
end
