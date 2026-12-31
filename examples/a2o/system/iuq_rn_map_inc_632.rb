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
# //*****************************************************************************
# //  Description:  Saturating Incrementer
# //
# //*****************************************************************************

# dev/verilog/work/iuq_rn_map_inc.v:39 (fixed configuration)
class IuqRnMapInc632 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_rn_map_inc_632"
  end

  input :inc, width: 2
  input :i, width: 5
  output :o, width: 5

  wire :a, width: 6
  wire :b, width: 6
  wire :rslt, width: 6
  wire :rollover
  wire :rollover_m1
  wire :inc_1
  wire :inc_2
  wire :wrap_sel, width: 2
  wire :wrap_sel_0_0
  wire :wrap_sel_1_1

  behavior do
    a <= cat(i, inc[0])
    b <= cat(lit(0, width: 4), inc[1], inc[0])
    rslt <= (a + b).resize(6)
    rollover <= (i.resize(32) == lit(30, width: 32))
    rollover_m1 <= (i.resize(32) == lit(29, width: 32))
    inc_1 <= (inc[1] ^ inc[0])
    inc_2 <= (inc[1] & inc[0])
    o <= case_expr(wrap_sel, {
      2 => lit(0, width: 5),
      1 => lit(1, width: 5)
    }, default: rslt[5..1], width: 5)
    wrap_sel_0_0 <= (rollover & inc_2)
    wrap_sel_1_1 <= ((rollover & inc_1) | (rollover_m1 & inc_2))
    wrap_sel <= cat(wrap_sel_1_1, wrap_sel_0_0)
  end
end
