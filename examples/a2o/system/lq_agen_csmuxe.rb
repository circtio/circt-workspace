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
# // input phase is importent
# // (change X (B) by switching xor/xnor )

# dev/verilog/work/lq_agen_csmuxe.v:36 (fixed configuration)
class LqAgenCsmuxe < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_agen_csmuxe"
  end

  input :sum_0, width: 4
  input :sum_1, width: 4
  input :ci_b
  output :sum, width: 4

  wire :sum0_b, width: 4
  wire :sum1_b, width: 4
  wire :int_ci
  wire :int_ci_t
  wire :int_ci_b
  wire :sum0_b_0_y, width: 4
  wire :sum0_b_0_b, width: 4
  wire :sum1_b_0_y, width: 4
  wire :sum1_b_0_b, width: 4
  wire :sum0_y, width: 4

  instance :int_ci_0, TriInv
  port [:int_ci_0, :y] => :int_ci
  port :ci_b => [:int_ci_0, :a]

  instance :int_ci_t_0, TriInv
  port [:int_ci_t_0, :y] => :int_ci_t
  port :ci_b => [:int_ci_t_0, :a]

  instance :int_ci_b_0, TriInv
  port [:int_ci_b_0, :y] => :int_ci_b
  port :int_ci_t => [:int_ci_b_0, :a]

  instance :sum0_b_0, TriNand2466
  port [:sum0_b_0, :y] => :sum0_b_0_y
  port :sum_0 => [:sum0_b_0, :a]
  port :sum0_b_0_b => [:sum0_b_0, :b]

  instance :sum1_b_0, TriNand2466
  port [:sum1_b_0, :y] => :sum1_b_0_y
  port :sum_1 => [:sum1_b_0, :a]
  port :sum1_b_0_b => [:sum1_b_0, :b]

  instance :sum0, TriNand2466
  port [:sum0, :y] => :sum0_y
  port :sum0_b => [:sum0, :a]
  port :sum1_b => [:sum0, :b]

  behavior do
    sum0_b <= sum0_b_0_y
    sum0_b_0_b <= int_ci_b.replicate(4)
    sum1_b <= sum1_b_0_y
    sum1_b_0_b <= int_ci.replicate(4)
    sum <= sum0_y
  end
end
