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
# //  Description:  XU CPL - Configurable Flush Delay Counter
# //
# //*****************************************************************************

# dev/verilog/work/xu_fctr.v:36 (fixed configuration)
class XuFctr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu_fctr"
  end

  input :clk
  input :rst
  input :force_t
  input :thold_b
  input :sg
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scin
  output :scout
  input :din
  output :dout
  input :delay, width: 4
  input :vdd
  input :gnd

  wire :delay_q, width: 4
  wire :delay_d, width: 4
  wire :siv, width: 4
  wire :sov, width: 4
  wire :set
  wire :zero_b
  wire :act
  wire :threads_gen_0_delay_m1, width: 4
  wire :threads_gen_0_delay_latch_scout, width: 4
  wire :threads_gen_0_delay_latch_dout, width: 4

  instance :threads_gen_0_delay_latch, TriRlmregP14
  port :vdd => [:threads_gen_0_delay_latch, :vd]
  port :gnd => [:threads_gen_0_delay_latch, :gd]
  port :clk => [:threads_gen_0_delay_latch, :clk]
  port :rst => [:threads_gen_0_delay_latch, :rst]
  port :act => [:threads_gen_0_delay_latch, :act]
  port :force_t => [:threads_gen_0_delay_latch, :force_t]
  port :thold_b => [:threads_gen_0_delay_latch, :thold_b]
  port :d_mode => [:threads_gen_0_delay_latch, :d_mode]
  port :sg => [:threads_gen_0_delay_latch, :sg]
  port :delay_lclkr => [:threads_gen_0_delay_latch, :delay_lclkr]
  port :mpw1_b => [:threads_gen_0_delay_latch, :mpw1_b]
  port :mpw2_b => [:threads_gen_0_delay_latch, :mpw2_b]
  port :siv => [:threads_gen_0_delay_latch, :scin]
  port :delay_d => [:threads_gen_0_delay_latch, :din]
  port [:threads_gen_0_delay_latch, :scout] => :threads_gen_0_delay_latch_scout
  port [:threads_gen_0_delay_latch, :dout] => :threads_gen_0_delay_latch_dout

  behavior do
    set <= din
    zero_b <= reduce_or(delay_q)
    threads_gen_0_delay_m1 <= (delay_q - lit(1, width: 4))
    act <= (set | zero_b)
    delay_d <= mux((set == lit(1, width: 1)), delay, threads_gen_0_delay_m1)
    dout <= zero_b
    siv <= cat(sov[2..0], scin)
    scout <= sov[3]
    sov <= threads_gen_0_delay_latch_scout
    delay_q <= threads_gen_0_delay_latch_dout
  end
end
