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
# // *! FILENAME    : tri_err_rpt.v
# // *! DESCRIPTION : Error Reporting Component
# // *!****************************************************************

# dev/verilog/trilib/tri_err_rpt.v:38 (fixed configuration)
class TriErrRpt384 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_err_rpt_384"
  end

  input :vd
  input :gd
  input :err_d1clk
  input :err_d2clk
  input :clk
  input :rst
  input :err_scan_in, width: 11
  output :err_scan_out, width: 11
  input :mode_dclk
  input :mode_lclk
  input :mode_scan_in, width: 11
  output :mode_scan_out, width: 11
  input :err_in, width: 11
  output :err_out, width: 11
  output :hold_out, width: 11
  output :mask_out, width: 11

  wire :hold_in, width: 11
  wire :hold_lt, width: 11
  wire :mask_lt, width: 11
  wire :unused
  wire :unused_q_b, width: 11
  wire :hold_scan_out, width: 11

  instance :hold, TriNlatScan484
  port :vd => [:hold, :vd]
  port :gd => [:hold, :gd]
  port :err_d1clk => [:hold, :d1clk]
  port :err_d2clk => [:hold, :d2clk]
  port :clk => [:hold, :clk]
  port :rst => [:hold, :rst]
  port :hold_in => [:hold, :din]
  port :err_scan_in => [:hold, :scan_in]
  port [:hold, :q] => :hold_lt
  port [:hold, :q_b] => :unused_q_b
  port [:hold, :scan_out] => :hold_scan_out

  behavior do
    hold_in <= (err_in | hold_lt)
    mask_lt <= lit(0, width: 11)
    mode_scan_out <= lit(0, width: 11)
    hold_out <= hold_lt
    mask_out <= mask_lt
    err_out <= (err_in & (~mask_lt))
    unused <= reduce_or(cat(mode_dclk, mode_lclk, mode_scan_in, unused_q_b))
    err_scan_out <= hold_scan_out
  end
end
