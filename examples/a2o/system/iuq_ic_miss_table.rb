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
# //********************************************************************
# //*
# //* DESCRIPTION: State Machine Table for ICache Miss
# //*
# //* NAME: iuq_ic_miss_table.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_ic_miss_table.v:40 (fixed configuration)
class IuqIcMissTable < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_ic_miss_table"
  end

  input :new_miss
  input :miss_ci_l2
  input :reld_r1_val_l2
  input :r2_crit_qw_l2
  input :ecc_err
  input :ecc_err_ue
  input :addr_match
  input :iu2_flush
  input :release_sm
  input :miss_flushed_l2
  input :miss_inval_l2
  input :miss_tid_sm_l2, width: 6
  input :last_data
  output :miss_tid_sm_d, width: 6
  output :reset_state
  output :request_tag
  output :write_dir_inval
  output :write_dir_val
  output :hold_tid
  output :data_write
  output :dir_write
  output :load_tag
  output :release_sm_hold

  wire :miss_sm_pt, width: 23
  wire :miss_sm_pt_0_0
  wire :miss_sm_pt_1_1
  wire :miss_sm_pt_2_2
  wire :miss_sm_pt_3_3
  wire :miss_sm_pt_4_4
  wire :miss_sm_pt_5_5
  wire :miss_sm_pt_6_6
  wire :miss_sm_pt_7_7
  wire :miss_sm_pt_8_8
  wire :miss_sm_pt_9_9
  wire :miss_sm_pt_10_10
  wire :miss_sm_pt_11_11
  wire :miss_sm_pt_12_12
  wire :miss_sm_pt_13_13
  wire :miss_sm_pt_14_14
  wire :miss_sm_pt_15_15
  wire :miss_sm_pt_16_16
  wire :miss_sm_pt_17_17
  wire :miss_sm_pt_18_18
  wire :miss_sm_pt_19_19
  wire :miss_sm_pt_20_20
  wire :miss_sm_pt_21_21
  wire :miss_sm_pt_22_22
  wire :miss_tid_sm_d_0_0
  wire :miss_tid_sm_d_1_1
  wire :miss_tid_sm_d_2_2
  wire :miss_tid_sm_d_3_3
  wire :miss_tid_sm_d_4_4
  wire :miss_tid_sm_d_5_5

  behavior do
    reset_state <= miss_sm_pt_15_15
    request_tag <= miss_sm_pt_1_1
    write_dir_inval <= miss_sm_pt_22_22
    write_dir_val <= miss_sm_pt_19_19
    hold_tid <= (miss_sm_pt_20_20 | miss_sm_pt_16_16)
    data_write <= miss_sm_pt_11_11
    dir_write <= miss_sm_pt_22_22
    load_tag <= (miss_sm_pt_13_13 | miss_sm_pt_10_10)
    release_sm_hold <= ((miss_sm_pt_18_18 | miss_sm_pt_15_15) | miss_sm_pt_12_12)
    miss_sm_pt_0_0 <= (cat(new_miss, miss_tid_sm_l2[5]) == lit(1, width: 2))
    miss_sm_pt_1_1 <= (cat(new_miss, addr_match, iu2_flush, miss_tid_sm_l2[5]) == lit(9, width: 4))
    miss_sm_pt_2_2 <= (cat(addr_match, release_sm, miss_tid_sm_l2[5]) == lit(7, width: 3))
    miss_sm_pt_3_3 <= (cat(new_miss, addr_match, iu2_flush, release_sm, miss_tid_sm_l2[5]) == lit(25, width: 5))
    miss_sm_pt_4_4 <= (cat(release_sm, miss_tid_sm_l2[4]) == lit(3, width: 2))
    miss_sm_pt_5_5 <= (cat(iu2_flush, release_sm, miss_tid_sm_l2[4]) == lit(1, width: 3))
    miss_sm_pt_6_6 <= (cat(miss_ci_l2, reld_r1_val_l2, miss_tid_sm_l2[3]) == lit(7, width: 3))
    miss_sm_pt_7_7 <= (cat(miss_ci_l2, reld_r1_val_l2, miss_tid_sm_l2[3]) == lit(3, width: 3))
    miss_sm_pt_8_8 <= (cat(reld_r1_val_l2, miss_tid_sm_l2[3]) == lit(1, width: 2))
    miss_sm_pt_9_9 <= (cat(reld_r1_val_l2, miss_tid_sm_l2[2]) == lit(3, width: 2))
    miss_sm_pt_10_10 <= (cat(r2_crit_qw_l2, miss_flushed_l2, miss_tid_sm_l2[2]) == lit(5, width: 3))
    miss_sm_pt_11_11 <= (cat(miss_flushed_l2, miss_inval_l2, miss_tid_sm_l2[2]) == lit(1, width: 3))
    miss_sm_pt_12_12 <= (miss_tid_sm_l2[1] == lit(1, width: 1))
    miss_sm_pt_13_13 <= (cat(miss_flushed_l2, miss_tid_sm_l2[1]) == lit(1, width: 2))
    miss_sm_pt_14_14 <= (cat(ecc_err, miss_tid_sm_l2[0]) == lit(3, width: 2))
    miss_sm_pt_15_15 <= (cat(ecc_err, miss_tid_sm_l2[0]) == lit(1, width: 2))
    miss_sm_pt_16_16 <= (cat(miss_tid_sm_l2[5], miss_tid_sm_l2[2], miss_tid_sm_l2[1], miss_tid_sm_l2[0]) == lit(0, width: 4))
    miss_sm_pt_17_17 <= (cat(iu2_flush, miss_tid_sm_l2[3], miss_tid_sm_l2[2], miss_tid_sm_l2[1], miss_tid_sm_l2[0]) == lit(16, width: 5))
    miss_sm_pt_18_18 <= (cat(miss_tid_sm_l2[2], last_data) == lit(3, width: 2))
    miss_sm_pt_19_19 <= (cat(ecc_err, ecc_err_ue, miss_flushed_l2, miss_inval_l2, miss_tid_sm_l2[2], last_data) == lit(3, width: 6))
    miss_sm_pt_20_20 <= (cat(miss_tid_sm_l2[2], last_data) == lit(2, width: 2))
    miss_sm_pt_21_21 <= (cat(reld_r1_val_l2, miss_tid_sm_l2[2], last_data) == lit(2, width: 3))
    miss_sm_pt_22_22 <= (cat(miss_flushed_l2, miss_inval_l2, miss_tid_sm_l2[2], last_data) == lit(2, width: 4))
    miss_sm_pt <= cat(
      miss_sm_pt_22_22, miss_sm_pt_21_21, miss_sm_pt_20_20, miss_sm_pt_19_19, miss_sm_pt_18_18,
      miss_sm_pt_17_17, miss_sm_pt_16_16, miss_sm_pt_15_15, miss_sm_pt_14_14, miss_sm_pt_13_13,
      miss_sm_pt_12_12, miss_sm_pt_11_11, miss_sm_pt_10_10, miss_sm_pt_9_9, miss_sm_pt_8_8,
      miss_sm_pt_7_7, miss_sm_pt_6_6, miss_sm_pt_5_5, miss_sm_pt_4_4, miss_sm_pt_3_3, miss_sm_pt_2_2,
      miss_sm_pt_1_1, miss_sm_pt_0_0
    )
    miss_tid_sm_d_0_0 <= (miss_sm_pt_18_18 | miss_sm_pt_12_12)
    miss_tid_sm_d_1_1 <= miss_sm_pt_6_6
    miss_tid_sm_d_2_2 <= (miss_sm_pt_9_9 | miss_sm_pt_7_7)
    miss_tid_sm_d_3_3 <= (((miss_sm_pt_21_21 | miss_sm_pt_14_14) | miss_sm_pt_8_8) | miss_sm_pt_1_1)
    miss_tid_sm_d_4_4 <= (miss_sm_pt_5_5 | miss_sm_pt_3_3)
    miss_tid_sm_d_5_5 <= ((((miss_sm_pt_17_17 | miss_sm_pt_15_15) | miss_sm_pt_4_4) | miss_sm_pt_2_2) | miss_sm_pt_0_0)
    miss_tid_sm_d <= cat(
      miss_tid_sm_d_5_5, miss_tid_sm_d_4_4, miss_tid_sm_d_3_3, miss_tid_sm_d_2_2, miss_tid_sm_d_1_1,
      miss_tid_sm_d_0_0
    )
  end
end
