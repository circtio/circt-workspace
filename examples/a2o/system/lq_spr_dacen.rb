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
# //  Description:  XU SPR - DAC Enable Component
# //
# //*****************************************************************************

# dev/verilog/work/lq_spr_dacen.v:37 (fixed configuration)
class LqSprDacen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_spr_dacen"
  end

  input :spr_msr_pr
  input :spr_msr_ds
  input :spr_dbcr0_dac, width: 2
  input :spr_dbcr_dac_us, width: 2
  input :spr_dbcr_dac_er, width: 2
  input :val
  input :load
  input :store
  output :dacr_en
  output :dacw_en

  wire :spr_dbcr0_dac_tid, width: 2
  wire :spr_dbcr_dac_us_tid, width: 2
  wire :spr_dbcr_dac_er_tid, width: 2
  wire :dac_ld_en
  wire :dac_st_en
  wire :dac_us_en
  wire :dac_er_en

  behavior do
    spr_dbcr0_dac_tid <= spr_dbcr0_dac
    spr_dbcr_dac_us_tid <= spr_dbcr_dac_us
    spr_dbcr_dac_er_tid <= spr_dbcr_dac_er
    dac_ld_en <= (spr_dbcr0_dac_tid[1] & load)
    dac_st_en <= (spr_dbcr0_dac_tid[0] & store)
    dac_us_en <= (((~spr_dbcr_dac_us_tid[1]) & (~spr_dbcr_dac_us_tid[0])) | (spr_dbcr_dac_us_tid[1] & (~(spr_dbcr_dac_us_tid[0] ^ spr_msr_pr))))
    dac_er_en <= (((~spr_dbcr_dac_er_tid[1]) & (~spr_dbcr_dac_er_tid[0])) | (spr_dbcr_dac_er_tid[1] & (~(spr_dbcr_dac_er_tid[0] ^ spr_msr_ds))))
    dacr_en <= (((val & dac_ld_en) & dac_us_en) & dac_er_en)
    dacw_en <= (((val & dac_st_en) & dac_us_en) & dac_er_en)
  end
end
