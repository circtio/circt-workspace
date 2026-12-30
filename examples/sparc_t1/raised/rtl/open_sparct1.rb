# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iop.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/rtl/iop.v:25 (fixed configuration)
class OpenSparct1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "OpenSPARCT1"
  end

  input :phase_10ps
  input :fast_boot
  output :retire_valid, width: 8
  output :retire_strand, width: 16
  output :retire_pc, width: 384
  output :retire_pa, width: 320
  output :clock_disagree, width: 5
  output :dram_read, width: 4
  output :dram_write, width: 4
  output :dram_address, width: 160
  input :physical_accelerate
  output :physical_dram_queue_empty
  input :physical_efa_word0, width: 32
  input :physical_efa_ack
  output :physical_efa_request
  output :physical_efa_valid
  input :physical_rng_step
  input :pll_raw_clock
  input :pll_vco_clock
  output :pll_feedback
  output :pll_bypassed
  output :pll_reset_n
  output :physical_all_cken
  output :physical_cmp_clock
  output :physical_dram_clock
  output :physical_jbus_clock
  output :physical_feedback_clock
  output :physical_pad_invalid
  output :physical_ddr_clock_disagree, width: 4
  output :physical_jbus_clock_disagree, width: 3
  output :DRAM0_RAS_L
  output :DRAM0_RAS_L_out
  output :DRAM0_RAS_L_oe
  output :DRAM0_RAS_L_invalid
  output :DRAM0_CAS_L
  output :DRAM0_CAS_L_out
  output :DRAM0_CAS_L_oe
  output :DRAM0_CAS_L_invalid
  output :DRAM0_WE_L
  output :DRAM0_WE_L_out
  output :DRAM0_WE_L_oe
  output :DRAM0_WE_L_invalid
  output :DRAM0_CS_L, width: 4
  output :DRAM0_CS_L_out, width: 4
  output :DRAM0_CS_L_oe, width: 4
  output :DRAM0_CS_L_invalid, width: 4
  output :DRAM0_CKE
  output :DRAM0_CKE_out
  output :DRAM0_CKE_oe
  output :DRAM0_CKE_invalid
  output :DRAM0_ADDR, width: 15
  output :DRAM0_ADDR_out, width: 15
  output :DRAM0_ADDR_oe, width: 15
  output :DRAM0_ADDR_invalid, width: 15
  output :DRAM0_BA, width: 3
  output :DRAM0_BA_out, width: 3
  output :DRAM0_BA_oe, width: 3
  output :DRAM0_BA_invalid, width: 3
  output :DRAM0_CK_P, width: 4
  output :DRAM0_CK_P_out, width: 4
  output :DRAM0_CK_P_oe, width: 4
  output :DRAM0_CK_P_invalid, width: 4
  output :DRAM0_CK_N, width: 4
  output :DRAM0_CK_N_out, width: 4
  output :DRAM0_CK_N_oe, width: 4
  output :DRAM0_CK_N_invalid, width: 4
  output :DRAM1_RAS_L
  output :DRAM1_RAS_L_out
  output :DRAM1_RAS_L_oe
  output :DRAM1_RAS_L_invalid
  output :DRAM1_CAS_L
  output :DRAM1_CAS_L_out
  output :DRAM1_CAS_L_oe
  output :DRAM1_CAS_L_invalid
  output :DRAM1_WE_L
  output :DRAM1_WE_L_out
  output :DRAM1_WE_L_oe
  output :DRAM1_WE_L_invalid
  output :DRAM1_CS_L, width: 4
  output :DRAM1_CS_L_out, width: 4
  output :DRAM1_CS_L_oe, width: 4
  output :DRAM1_CS_L_invalid, width: 4
  output :DRAM1_CKE
  output :DRAM1_CKE_out
  output :DRAM1_CKE_oe
  output :DRAM1_CKE_invalid
  output :DRAM1_ADDR, width: 15
  output :DRAM1_ADDR_out, width: 15
  output :DRAM1_ADDR_oe, width: 15
  output :DRAM1_ADDR_invalid, width: 15
  output :DRAM1_BA, width: 3
  output :DRAM1_BA_out, width: 3
  output :DRAM1_BA_oe, width: 3
  output :DRAM1_BA_invalid, width: 3
  output :DRAM1_CK_P, width: 4
  output :DRAM1_CK_P_out, width: 4
  output :DRAM1_CK_P_oe, width: 4
  output :DRAM1_CK_P_invalid, width: 4
  output :DRAM1_CK_N, width: 4
  output :DRAM1_CK_N_out, width: 4
  output :DRAM1_CK_N_oe, width: 4
  output :DRAM1_CK_N_invalid, width: 4
  output :DRAM2_RAS_L
  output :DRAM2_RAS_L_out
  output :DRAM2_RAS_L_oe
  output :DRAM2_RAS_L_invalid
  output :DRAM2_CAS_L
  output :DRAM2_CAS_L_out
  output :DRAM2_CAS_L_oe
  output :DRAM2_CAS_L_invalid
  output :DRAM2_WE_L
  output :DRAM2_WE_L_out
  output :DRAM2_WE_L_oe
  output :DRAM2_WE_L_invalid
  output :DRAM2_CS_L, width: 4
  output :DRAM2_CS_L_out, width: 4
  output :DRAM2_CS_L_oe, width: 4
  output :DRAM2_CS_L_invalid, width: 4
  output :DRAM2_CKE
  output :DRAM2_CKE_out
  output :DRAM2_CKE_oe
  output :DRAM2_CKE_invalid
  output :DRAM2_ADDR, width: 15
  output :DRAM2_ADDR_out, width: 15
  output :DRAM2_ADDR_oe, width: 15
  output :DRAM2_ADDR_invalid, width: 15
  output :DRAM2_BA, width: 3
  output :DRAM2_BA_out, width: 3
  output :DRAM2_BA_oe, width: 3
  output :DRAM2_BA_invalid, width: 3
  output :DRAM2_CK_P, width: 4
  output :DRAM2_CK_P_out, width: 4
  output :DRAM2_CK_P_oe, width: 4
  output :DRAM2_CK_P_invalid, width: 4
  output :DRAM2_CK_N, width: 4
  output :DRAM2_CK_N_out, width: 4
  output :DRAM2_CK_N_oe, width: 4
  output :DRAM2_CK_N_invalid, width: 4
  output :DRAM3_RAS_L
  output :DRAM3_RAS_L_out
  output :DRAM3_RAS_L_oe
  output :DRAM3_RAS_L_invalid
  output :DRAM3_CAS_L
  output :DRAM3_CAS_L_out
  output :DRAM3_CAS_L_oe
  output :DRAM3_CAS_L_invalid
  output :DRAM3_WE_L
  output :DRAM3_WE_L_out
  output :DRAM3_WE_L_oe
  output :DRAM3_WE_L_invalid
  output :DRAM3_CS_L, width: 4
  output :DRAM3_CS_L_out, width: 4
  output :DRAM3_CS_L_oe, width: 4
  output :DRAM3_CS_L_invalid, width: 4
  output :DRAM3_CKE
  output :DRAM3_CKE_out
  output :DRAM3_CKE_oe
  output :DRAM3_CKE_invalid
  output :DRAM3_ADDR, width: 15
  output :DRAM3_ADDR_out, width: 15
  output :DRAM3_ADDR_oe, width: 15
  output :DRAM3_ADDR_invalid, width: 15
  output :DRAM3_BA, width: 3
  output :DRAM3_BA_out, width: 3
  output :DRAM3_BA_oe, width: 3
  output :DRAM3_BA_invalid, width: 3
  output :DRAM3_CK_P, width: 4
  output :DRAM3_CK_P_out, width: 4
  output :DRAM3_CK_P_oe, width: 4
  output :DRAM3_CK_P_invalid, width: 4
  output :DRAM3_CK_N, width: 4
  output :DRAM3_CK_N_out, width: 4
  output :DRAM3_CK_N_oe, width: 4
  output :DRAM3_CK_N_invalid, width: 4
  output :J_PACK0, width: 3
  input :J_PACK0_in, width: 3
  output :J_PACK0_out, width: 3
  output :J_PACK0_oe, width: 3
  output :J_PACK0_invalid, width: 3
  output :J_PACK1, width: 3
  input :J_PACK1_in, width: 3
  output :J_PACK1_out, width: 3
  output :J_PACK1_oe, width: 3
  output :J_PACK1_invalid, width: 3
  output :J_REQ0_OUT_L
  input :J_REQ0_OUT_L_in
  output :J_REQ0_OUT_L_out
  output :J_REQ0_OUT_L_oe
  output :J_REQ0_OUT_L_invalid
  output :J_REQ1_OUT_L
  input :J_REQ1_OUT_L_in
  output :J_REQ1_OUT_L_out
  output :J_REQ1_OUT_L_oe
  output :J_REQ1_OUT_L_invalid
  output :J_ERR
  input :J_ERR_in
  output :J_ERR_out
  output :J_ERR_oe
  output :J_ERR_invalid
  output :TSR_TESTIO, width: 2
  output :TDO
  output :TDO_out
  output :TDO_oe
  output :TDO_invalid
  input :DRAM0_DQ_in, width: 128
  output :DRAM0_DQ_out, width: 128
  output :DRAM0_DQ_oe, width: 128
  output :DRAM0_DQ_invalid, width: 128
  input :DRAM0_CB_in, width: 16
  output :DRAM0_CB_out, width: 16
  output :DRAM0_CB_oe, width: 16
  output :DRAM0_CB_invalid, width: 16
  input :DRAM0_DQS_in, width: 36
  output :DRAM0_DQS_out, width: 36
  output :DRAM0_DQS_oe, width: 36
  output :DRAM0_DQS_invalid, width: 36
  output :DRAM0_DQS_delay_src, width: 36
  input :DRAM0_DQS_delayed, width: 36
  input :SPARE_DDR0_PIN_in
  output :SPARE_DDR0_PIN_out
  output :SPARE_DDR0_PIN_oe
  output :SPARE_DDR0_PIN_invalid
  input :DRAM1_DQ_in, width: 128
  output :DRAM1_DQ_out, width: 128
  output :DRAM1_DQ_oe, width: 128
  output :DRAM1_DQ_invalid, width: 128
  input :DRAM1_CB_in, width: 16
  output :DRAM1_CB_out, width: 16
  output :DRAM1_CB_oe, width: 16
  output :DRAM1_CB_invalid, width: 16
  input :DRAM1_DQS_in, width: 36
  output :DRAM1_DQS_out, width: 36
  output :DRAM1_DQS_oe, width: 36
  output :DRAM1_DQS_invalid, width: 36
  output :DRAM1_DQS_delay_src, width: 36
  input :DRAM1_DQS_delayed, width: 36
  input :CLKOBS_in, width: 2
  output :CLKOBS_out, width: 2
  output :CLKOBS_oe, width: 2
  output :CLKOBS_invalid, width: 2
  input :SPARE_DDR1_PIN_in, width: 3
  output :SPARE_DDR1_PIN_out, width: 3
  output :SPARE_DDR1_PIN_oe, width: 3
  output :SPARE_DDR1_PIN_invalid, width: 3
  input :DRAM2_DQ_in, width: 128
  output :DRAM2_DQ_out, width: 128
  output :DRAM2_DQ_oe, width: 128
  output :DRAM2_DQ_invalid, width: 128
  input :DRAM2_CB_in, width: 16
  output :DRAM2_CB_out, width: 16
  output :DRAM2_CB_oe, width: 16
  output :DRAM2_CB_invalid, width: 16
  input :DRAM2_DQS_in, width: 36
  output :DRAM2_DQS_out, width: 36
  output :DRAM2_DQS_oe, width: 36
  output :DRAM2_DQS_invalid, width: 36
  output :DRAM2_DQS_delay_src, width: 36
  input :DRAM2_DQS_delayed, width: 36
  input :SPARE_DDR2_PIN_in, width: 3
  output :SPARE_DDR2_PIN_out, width: 3
  output :SPARE_DDR2_PIN_oe, width: 3
  output :SPARE_DDR2_PIN_invalid, width: 3
  input :DRAM3_DQ_in, width: 128
  output :DRAM3_DQ_out, width: 128
  output :DRAM3_DQ_oe, width: 128
  output :DRAM3_DQ_invalid, width: 128
  input :DRAM3_CB_in, width: 16
  output :DRAM3_CB_out, width: 16
  output :DRAM3_CB_oe, width: 16
  output :DRAM3_CB_invalid, width: 16
  input :DRAM3_DQS_in, width: 36
  output :DRAM3_DQS_out, width: 36
  output :DRAM3_DQS_oe, width: 36
  output :DRAM3_DQS_invalid, width: 36
  output :DRAM3_DQS_delay_src, width: 36
  input :DRAM3_DQS_delayed, width: 36
  input :SPARE_DDR3_PIN_in, width: 3
  output :SPARE_DDR3_PIN_out, width: 3
  output :SPARE_DDR3_PIN_oe, width: 3
  output :SPARE_DDR3_PIN_invalid, width: 3
  input :J_AD_in, width: 128
  output :J_AD_out, width: 128
  output :J_AD_oe, width: 128
  output :J_AD_invalid, width: 128
  input :J_ADP_in, width: 4
  output :J_ADP_out, width: 4
  output :J_ADP_oe, width: 4
  output :J_ADP_invalid, width: 4
  input :J_ADTYPE_in, width: 8
  output :J_ADTYPE_out, width: 8
  output :J_ADTYPE_oe, width: 8
  output :J_ADTYPE_invalid, width: 8
  input :SPARE_JBUSR_PIN_in
  output :SPARE_JBUSR_PIN_out
  output :SPARE_JBUSR_PIN_oe
  output :SPARE_JBUSR_PIN_invalid
  input :DBG_DQ_in, width: 40
  output :DBG_DQ_out, width: 40
  output :DBG_DQ_oe, width: 40
  output :DBG_DQ_invalid, width: 40
  input :DBG_CK_P_in, width: 3
  output :DBG_CK_P_out, width: 3
  output :DBG_CK_P_oe, width: 3
  output :DBG_CK_P_invalid, width: 3
  input :DBG_CK_N_in, width: 3
  output :DBG_CK_N_out, width: 3
  output :DBG_CK_N_oe, width: 3
  output :DBG_CK_N_invalid, width: 3
  input :VDDA_in
  output :VDDA_out
  output :VDDA_oe
  output :VDDA_invalid
  input :VDDBO_in
  output :VDDBO_out
  output :VDDBO_oe
  output :VDDBO_invalid
  input :VDDCO_in
  output :VDDCO_out
  output :VDDCO_oe
  output :VDDCO_invalid
  input :VDDTO_in
  output :VDDTO_out
  output :VDDTO_oe
  output :VDDTO_invalid
  input :VDDL18_in
  output :VDDL18_out
  output :VDDL18_oe
  output :VDDL18_invalid
  input :VDDR18_in
  output :VDDR18_out
  output :VDDR18_oe
  output :VDDR18_invalid
  input :DIODE_TOP_in, width: 3
  output :DIODE_TOP_out, width: 3
  output :DIODE_TOP_oe, width: 3
  output :DIODE_TOP_invalid, width: 3
  input :DIODE_BOT_in, width: 3
  output :DIODE_BOT_out, width: 3
  output :DIODE_BOT_oe, width: 3
  output :DIODE_BOT_invalid, width: 3
  input :VPP_in
  output :VPP_out
  output :VPP_oe
  output :VPP_invalid
  input :SSI_MISO_in
  output :SSI_MISO_out
  output :SSI_MISO_oe
  output :SSI_MISO_invalid
  input :SSI_MOSI_in
  output :SSI_MOSI_out
  output :SSI_MOSI_oe
  output :SSI_MOSI_invalid
  input :SSI_SCK_in
  output :SSI_SCK_out
  output :SSI_SCK_oe
  output :SSI_SCK_invalid
  input :PMO_in
  output :PMO_out
  output :PMO_oe
  output :PMO_invalid
  input :VDD_SENSE_in
  output :VDD_SENSE_out
  output :VDD_SENSE_oe
  output :VDD_SENSE_invalid
  input :VSS_SENSE_in
  output :VSS_SENSE_out
  output :VSS_SENSE_oe
  output :VSS_SENSE_invalid
  input :SPARE_MISC_PIN_in
  output :SPARE_MISC_PIN_out
  output :SPARE_MISC_PIN_oe
  output :SPARE_MISC_PIN_invalid
  input :SPARE_MISC_PAD_in, width: 3
  output :SPARE_MISC_PAD_out, width: 3
  output :SPARE_MISC_PAD_oe, width: 3
  output :SPARE_MISC_PAD_invalid, width: 3
  input :SPARE_DDR0_PAD_in, width: 7
  output :SPARE_DDR0_PAD_out, width: 7
  output :SPARE_DDR0_PAD_oe, width: 7
  output :SPARE_DDR0_PAD_invalid, width: 7
  input :SPARE_DDR1_PAD_in, width: 7
  output :SPARE_DDR1_PAD_out, width: 7
  output :SPARE_DDR1_PAD_oe, width: 7
  output :SPARE_DDR1_PAD_invalid, width: 7
  input :SPARE_DDR2_PAD_in, width: 7
  output :SPARE_DDR2_PAD_out, width: 7
  output :SPARE_DDR2_PAD_oe, width: 7
  output :SPARE_DDR2_PAD_invalid, width: 7
  input :SPARE_DDR3_PAD_in, width: 7
  output :SPARE_DDR3_PAD_out, width: 7
  output :SPARE_DDR3_PAD_oe, width: 7
  output :SPARE_DDR3_PAD_invalid, width: 7
  input :SPARE_DBG_PAD_in, width: 24
  output :SPARE_DBG_PAD_out, width: 24
  output :SPARE_DBG_PAD_oe, width: 24
  output :SPARE_DBG_PAD_invalid, width: 24
  input :DRAM01_P_REF_RES
  output :DRAM01_P_REF_RES_out
  output :DRAM01_P_REF_RES_oe
  output :DRAM01_P_REF_RES_invalid
  input :DRAM01_N_REF_RES
  output :DRAM01_N_REF_RES_out
  output :DRAM01_N_REF_RES_oe
  output :DRAM01_N_REF_RES_invalid
  input :DRAM23_P_REF_RES
  output :DRAM23_P_REF_RES_out
  output :DRAM23_P_REF_RES_oe
  output :DRAM23_P_REF_RES_invalid
  input :DRAM23_N_REF_RES
  output :DRAM23_N_REF_RES_out
  output :DRAM23_N_REF_RES_oe
  output :DRAM23_N_REF_RES_invalid
  input :J_PAR
  output :J_PAR_out
  output :J_PAR_oe
  output :J_PAR_invalid
  input :J_PACK4, width: 3
  output :J_PACK4_out, width: 3
  output :J_PACK4_oe, width: 3
  output :J_PACK4_invalid, width: 3
  input :J_PACK5, width: 3
  output :J_PACK5_out, width: 3
  output :J_PACK5_oe, width: 3
  output :J_PACK5_invalid, width: 3
  input :J_REQ4_IN_L
  output :J_REQ4_IN_L_out
  output :J_REQ4_IN_L_oe
  output :J_REQ4_IN_L_invalid
  input :J_REQ5_IN_L
  output :J_REQ5_IN_L_out
  output :J_REQ5_IN_L_oe
  output :J_REQ5_IN_L_invalid
  input :J_RST_L
  output :J_RST_L_out
  output :J_RST_L_oe
  output :J_RST_L_invalid
  input :DTL_L_VREF
  output :DTL_L_VREF_out
  output :DTL_L_VREF_oe
  output :DTL_L_VREF_invalid
  input :DTL_R_VREF
  output :DTL_R_VREF_out
  output :DTL_R_VREF_oe
  output :DTL_R_VREF_invalid
  input :JBUS_P_REF_RES
  output :JBUS_P_REF_RES_out
  output :JBUS_P_REF_RES_oe
  output :JBUS_P_REF_RES_invalid
  input :JBUS_N_REF_RES
  output :JBUS_N_REF_RES_out
  output :JBUS_N_REF_RES_oe
  output :JBUS_N_REF_RES_invalid
  input :DBG_VREF
  output :DBG_VREF_out
  output :DBG_VREF_oe
  output :DBG_VREF_invalid
  input :J_CLK, width: 2
  input :TCK
  output :TCK_out
  output :TCK_oe
  output :TCK_invalid
  input :TCK2
  output :TCK2_out
  output :TCK2_oe
  output :TCK2_invalid
  input :TRST_L
  output :TRST_L_out
  output :TRST_L_oe
  output :TRST_L_invalid
  input :TDI
  output :TDI_out
  output :TDI_oe
  output :TDI_invalid
  input :TMS
  output :TMS_out
  output :TMS_oe
  output :TMS_invalid
  input :TEST_MODE
  output :TEST_MODE_out
  output :TEST_MODE_oe
  output :TEST_MODE_invalid
  input :TEMP_TRIG
  output :TEMP_TRIG_out
  output :TEMP_TRIG_oe
  output :TEMP_TRIG_invalid
  input :PWRON_RST_L
  output :PWRON_RST_L_out
  output :PWRON_RST_L_oe
  output :PWRON_RST_L_invalid
  input :CLK_STRETCH
  output :CLK_STRETCH_out
  output :CLK_STRETCH_oe
  output :CLK_STRETCH_invalid
  input :DO_BIST
  output :DO_BIST_out
  output :DO_BIST_oe
  output :DO_BIST_invalid
  input :EXT_INT_L
  output :EXT_INT_L_out
  output :EXT_INT_L_oe
  output :EXT_INT_L_invalid
  input :BURNIN
  output :BURNIN_out
  output :BURNIN_oe
  output :BURNIN_invalid
  input :PMI
  output :PMI_out
  output :PMI_oe
  output :PMI_invalid
  input :PGRM_EN
  output :PGRM_EN_out
  output :PGRM_EN_oe
  output :PGRM_EN_invalid
  input :PLL_CHAR_IN
  output :PLL_CHAR_IN_out
  output :PLL_CHAR_IN_oe
  output :PLL_CHAR_IN_invalid
  input :VREG_SELBG_L
  output :VREG_SELBG_L_out
  output :VREG_SELBG_L_oe
  output :VREG_SELBG_L_invalid
  input :TRIGIN
  output :TRIGIN_out
  output :TRIGIN_oe
  output :TRIGIN_invalid
  input :HSTL_VREF
  output :HSTL_VREF_out
  output :HSTL_VREF_oe
  output :HSTL_VREF_invalid

  wire :dram_queue_idle, width: 2
  wire :DRAM0_DQ, width: 128
  wire :DRAM0_CB, width: 16
  wire :DRAM0_DQS, width: 36
  wire :SPARE_DDR0_PIN
  wire :DRAM1_DQ, width: 128
  wire :DRAM1_CB, width: 16
  wire :DRAM1_DQS, width: 36
  wire :CLKOBS, width: 2
  wire :SPARE_DDR1_PIN, width: 3
  wire :DRAM2_DQ, width: 128
  wire :DRAM2_CB, width: 16
  wire :DRAM2_DQS, width: 36
  wire :SPARE_DDR2_PIN, width: 3
  wire :DRAM3_DQ, width: 128
  wire :DRAM3_CB, width: 16
  wire :DRAM3_DQS, width: 36
  wire :SPARE_DDR3_PIN, width: 3
  wire :J_AD, width: 128
  wire :J_ADP, width: 4
  wire :J_ADTYPE, width: 8
  wire :SPARE_JBUSR_PIN
  wire :DBG_DQ, width: 40
  wire :DBG_CK_P, width: 3
  wire :DBG_CK_N, width: 3
  wire :VDDA
  wire :VDDBO
  wire :VDDCO
  wire :VDDTO
  wire :VDDL18
  wire :VDDR18
  wire :DIODE_TOP, width: 3
  wire :DIODE_BOT, width: 3
  wire :VPP
  wire :SSI_MISO
  wire :SSI_MOSI
  wire :SSI_SCK
  wire :PMO
  wire :VDD_SENSE
  wire :VSS_SENSE
  wire :SPARE_MISC_PIN
  wire :SPARE_MISC_PAD, width: 3
  wire :SPARE_DDR0_PAD, width: 7
  wire :SPARE_DDR1_PAD, width: 7
  wire :SPARE_DDR2_PAD, width: 7
  wire :SPARE_DDR3_PAD, width: 7
  wire :SPARE_DBG_PAD, width: 24
  wire :afi_bist_mode
  wire :afi_bypass_mode
  wire :afi_pll_char_mode
  wire :afi_pll_clamp_fltr
  wire :afi_pll_div2, width: 6
  wire :afi_pll_trst_l
  wire :afi_rng_ctl, width: 3
  wire :afi_rt_addr_data
  wire :afi_rt_data_in, width: 32
  wire :afi_rt_high_low
  wire :afi_rt_read_write
  wire :afi_rt_valid
  wire :afi_tsr_div, width: 9
  wire :afi_tsr_mode
  wire :afi_tsr_tsel, width: 8
  wire :afo_rng_clk
  wire :afo_rng_data
  wire :afo_rt_ack
  wire :afo_rt_data_out, width: 32
  wire :afo_tsr_dout, width: 8
  wire :ccx_rclk
  wire :clsp_iob_data, width: 4
  wire :clsp_iob_stall
  wire :clsp_iob_vld
  wire :cmp_adbginit_l
  wire :cmp_arst_l
  wire :cmp_gclk
  wire :cmp_gclk_c0_r, width: 8
  wire :cmp_gclk_c1_r, width: 8
  wire :cmp_gclk_c2_r, width: 8
  wire :cmp_gclk_c3_r, width: 8
  wire :cmp_gdbginit_out_l
  wire :cmp_grst_out_l
  wire :cpx_iob_grant_cx2, width: 8
  wire :cpx_sctag0_grant_cx, width: 8
  wire :cpx_sctag1_grant_cx, width: 8
  wire :cpx_sctag2_grant_cx, width: 8
  wire :cpx_sctag3_grant_cx, width: 8
  wire :cpx_spc0_data_cx2, width: 145
  wire :cpx_spc0_data_cx2_buf1, width: 145
  wire :cpx_spc0_data_rdy_cx2
  wire :cpx_spc0_data_rdy_cx2_buf1
  wire :cpx_spc1_data_cx2, width: 145
  wire :cpx_spc1_data_cx2_buf1, width: 145
  wire :cpx_spc1_data_rdy_cx2
  wire :cpx_spc1_data_rdy_cx2_buf1
  wire :cpx_spc2_data_cx2, width: 145
  wire :cpx_spc2_data_cx2_buf1, width: 145
  wire :cpx_spc2_data_rdy_cx2
  wire :cpx_spc2_data_rdy_cx2_buf1
  wire :cpx_spc3_data_cx2, width: 145
  wire :cpx_spc3_data_cx2_buf1, width: 145
  wire :cpx_spc3_data_rdy_cx2
  wire :cpx_spc3_data_rdy_cx2_buf1
  wire :cpx_spc4_data_cx2, width: 145
  wire :cpx_spc4_data_cx2_buf1, width: 145
  wire :cpx_spc4_data_rdy_cx2
  wire :cpx_spc4_data_rdy_cx2_buf1
  wire :cpx_spc5_data_cx2, width: 145
  wire :cpx_spc5_data_cx2_buf1, width: 145
  wire :cpx_spc5_data_rdy_cx2
  wire :cpx_spc5_data_rdy_cx2_buf1
  wire :cpx_spc6_data_cx2, width: 145
  wire :cpx_spc6_data_cx2_buf1, width: 145
  wire :cpx_spc6_data_rdy_cx2
  wire :cpx_spc6_data_rdy_cx2_buf1
  wire :cpx_spc7_data_cx2, width: 145
  wire :cpx_spc7_data_cx2_buf1, width: 145
  wire :cpx_spc7_data_rdy_cx2
  wire :cpx_spc7_data_rdy_cx2_buf1
  wire :ctu_ccx_cmp_cken
  wire :ctu_dbg_jbus_cken
  wire :ctu_ddr0_clock_dr
  wire :ctu_ddr0_dll_delayctr, width: 3
  wire :ctu_ddr0_dram_cken
  wire :ctu_ddr0_hiz_l
  wire :ctu_ddr0_iodll_rst_l
  wire :ctu_ddr0_mode_ctl
  wire :ctu_ddr0_shift_dr
  wire :ctu_ddr0_update_dr
  wire :ctu_ddr1_bso
  wire :ctu_ddr1_clock_dr
  wire :ctu_ddr1_dll_delayctr, width: 3
  wire :ctu_ddr1_dram_cken
  wire :ctu_ddr1_hiz_l
  wire :ctu_ddr1_iodll_rst_l
  wire :ctu_ddr1_mode_ctl
  wire :ctu_ddr1_shift_dr
  wire :ctu_ddr1_update_dr
  wire :ctu_ddr2_clock_dr
  wire :ctu_ddr2_dll_delayctr, width: 3
  wire :ctu_ddr2_dram_cken
  wire :ctu_ddr2_hiz_l
  wire :ctu_ddr2_iodll_rst_l
  wire :ctu_ddr2_mode_ctl
  wire :ctu_ddr2_shift_dr
  wire :ctu_ddr2_update_dr
  wire :ctu_ddr3_clock_dr
  wire :ctu_ddr3_dll_delayctr, width: 3
  wire :ctu_ddr3_dram_cken
  wire :ctu_ddr3_hiz_l
  wire :ctu_ddr3_iodll_rst_l
  wire :ctu_ddr3_mode_ctl
  wire :ctu_ddr3_shift_dr
  wire :ctu_ddr3_update_dr
  wire :ctu_ddr_testmode_l
  wire :ctu_debug_clock_dr
  wire :ctu_debug_hiz_l
  wire :ctu_debug_mode_ctl
  wire :ctu_debug_shift_dr
  wire :ctu_debug_update_dr
  wire :ctu_dll0_byp_l
  wire :ctu_dll0_byp_val, width: 5
  wire :ctu_dll0_ctu_ctrl, width: 5
  wire :ctu_dll1_byp_l
  wire :ctu_dll1_byp_val, width: 5
  wire :ctu_dll1_ctu_ctrl, width: 5
  wire :ctu_dll2_byp_l
  wire :ctu_dll2_byp_val, width: 5
  wire :ctu_dll2_ctu_ctrl, width: 5
  wire :ctu_dll3_byp_l
  wire :ctu_dll3_byp_val, width: 5
  wire :ctu_dll3_ctu_ctrl, width: 5
  wire :ctu_dram02_cmp_cken
  wire :ctu_dram02_dram_cken
  wire :ctu_dram02_jbus_cken
  wire :ctu_dram13_cmp_cken
  wire :ctu_dram13_dram_cken
  wire :ctu_dram13_jbus_cken
  wire :ctu_dram_rx_sync_out
  wire :ctu_dram_selfrsh
  wire :ctu_dram_tx_sync_out
  wire :ctu_efc_capturedr
  wire :ctu_efc_coladdr, width: 5
  wire :ctu_efc_data_in
  wire :ctu_efc_dest_sample
  wire :ctu_efc_fuse_bypass
  wire :ctu_efc_jbus_cken
  wire :ctu_efc_read_en
  wire :ctu_efc_read_mode, width: 3
  wire :ctu_efc_read_start
  wire :ctu_efc_rowaddr, width: 7
  wire :ctu_efc_shiftdr
  wire :ctu_efc_tck
  wire :ctu_efc_updatedr
  wire :ctu_fpu_cmp_cken
  wire :ctu_global_snap
  wire :ctu_io_clkobs, width: 2
  wire :ctu_io_j_err
  wire :ctu_io_tdo
  wire :ctu_io_tdo_en
  wire :ctu_iob_cmp_cken
  wire :ctu_iob_jbus_cken
  wire :ctu_iob_resetstat, width: 3
  wire :ctu_iob_resetstat_wr
  wire :ctu_iob_wake_thr
  wire :ctu_jbi_cmp_cken
  wire :ctu_jbi_jbus_cken
  wire :ctu_jbi_ssiclk
  wire :ctu_jbus_rx_sync_out
  wire :ctu_jbus_tx_sync_out
  wire :ctu_jbusl_clock_dr
  wire :ctu_jbusl_hiz_l
  wire :ctu_jbusl_jbus_cken
  wire :ctu_jbusl_mode_ctl
  wire :ctu_jbusl_shift_dr
  wire :ctu_jbusl_update_dr
  wire :ctu_jbusr_clock_dr
  wire :ctu_jbusr_hiz_l
  wire :ctu_jbusr_jbus_cken
  wire :ctu_jbusr_mode_ctl
  wire :ctu_jbusr_shift_dr
  wire :ctu_jbusr_update_dr
  wire :ctu_misc_clock_dr
  wire :ctu_misc_hiz_l
  wire :ctu_misc_jbus_cken
  wire :ctu_misc_mode_ctl
  wire :ctu_misc_shift_dr
  wire :ctu_misc_update_dr
  wire :ctu_pads_sscan_update
  wire :ctu_rtop2_so
  wire :ctu_scdata0_cmp_cken
  wire :ctu_scdata1_cmp_cken
  wire :ctu_scdata2_cmp_cken
  wire :ctu_scdata3_cmp_cken
  wire :ctu_sctag0_cmp_cken
  wire :ctu_sctag0_mbisten
  wire :ctu_sctag0_mbisten_buf2
  wire :ctu_sctag1_cmp_cken
  wire :ctu_sctag1_mbisten
  wire :ctu_sctag1_mbisten_buf2
  wire :ctu_sctag2_cmp_cken
  wire :ctu_sctag2_mbisten
  wire :ctu_sctag2_mbisten_buf2
  wire :ctu_sctag3_cmp_cken
  wire :ctu_sctag3_mbisten
  wire :ctu_sctag3_mbisten_buf2
  wire :ctu_spc0_cmp_cken
  wire :ctu_spc0_mbisten
  wire :ctu_spc0_mbisten_buf2
  wire :ctu_spc0_sscan_se
  wire :ctu_spc0_tck
  wire :ctu_spc1_cmp_cken
  wire :ctu_spc1_mbisten
  wire :ctu_spc1_mbisten_buf2
  wire :ctu_spc1_sscan_se
  wire :ctu_spc1_tck
  wire :ctu_spc2_cmp_cken
  wire :ctu_spc2_mbisten
  wire :ctu_spc2_mbisten_buf2
  wire :ctu_spc2_sscan_se
  wire :ctu_spc2_tck
  wire :ctu_spc3_cmp_cken
  wire :ctu_spc3_mbisten
  wire :ctu_spc3_mbisten_buf2
  wire :ctu_spc3_sscan_se
  wire :ctu_spc3_tck
  wire :ctu_spc4_cmp_cken
  wire :ctu_spc4_mbisten
  wire :ctu_spc4_mbisten_buf2
  wire :ctu_spc4_sscan_se
  wire :ctu_spc4_tck
  wire :ctu_spc5_cmp_cken
  wire :ctu_spc5_mbisten
  wire :ctu_spc5_mbisten_buf2
  wire :ctu_spc5_sscan_se
  wire :ctu_spc5_tck
  wire :ctu_spc6_cmp_cken
  wire :ctu_spc6_mbisten
  wire :ctu_spc6_mbisten_buf2
  wire :ctu_spc6_sscan_se
  wire :ctu_spc6_tck
  wire :ctu_spc7_cmp_cken
  wire :ctu_spc7_mbisten
  wire :ctu_spc7_mbisten_buf2
  wire :ctu_spc7_sscan_se
  wire :ctu_spc7_tck
  wire :ctu_spc_const_maskid, width: 8
  wire :ctu_spc_sscan_tid, width: 4
  wire :ctu_tst_macrotest
  wire :ctu_tst_pre_grst_l
  wire :ctu_tst_scan_disable
  wire :ctu_tst_scanmode
  wire :ctu_tst_short_chain
  wire :dbg_ddr0_bso
  wire :dbg_en_01
  wire :dbg_en_23
  wire :ddr0_ctu_bso
  wire :ddr0_ctu_dll_lock
  wire :ddr0_ctu_dll_overflow
  wire :ddr0_ddr0_bso
  wire :ddr0_ddr1_cbd, width: 8
  wire :ddr0_ddr1_cbu, width: 8
  wire :ddr1_ctu_dll_lock
  wire :ddr1_ctu_dll_overflow
  wire :ddr1_jbusl_bso
  wire :ddr2_ctu_dll_lock
  wire :ddr2_ctu_dll_overflow
  wire :ddr2_ddr2_bso
  wire :ddr2_ddr3_cbd, width: 8
  wire :ddr2_ddr3_cbu, width: 8
  wire :ddr2_misc_sscan_out
  wire :ddr3_ctu_dll_lock
  wire :ddr3_ctu_dll_overflow
  wire :ddr3_ddr2_bso
  wire :dram02_ctu_tr
  wire :dram02_iob_data, width: 4
  wire :dram02_iob_stall
  wire :dram02_iob_vld
  wire :dram02_scbuf0_data_r2, width: 128
  wire :dram02_scbuf0_data_r2_buf1, width: 128
  wire :dram02_scbuf0_data_r2_buf2, width: 128
  wire :dram02_scbuf0_data_r2_buf3, width: 128
  wire :dram02_scbuf0_data_r2_d1, width: 128
  wire :dram02_scbuf0_ecc_r2, width: 28
  wire :dram02_scbuf0_ecc_r2_buf1, width: 28
  wire :dram02_scbuf0_ecc_r2_buf2, width: 28
  wire :dram02_scbuf0_ecc_r2_buf3, width: 28
  wire :dram02_scbuf0_ecc_r2_d1, width: 28
  wire :dram02_scbuf2_data_r2, width: 128
  wire :dram02_scbuf2_data_r2_buf1, width: 128
  wire :dram02_scbuf2_data_r2_buf2, width: 128
  wire :dram02_scbuf2_data_r2_buf3, width: 128
  wire :dram02_scbuf2_data_r2_d1, width: 128
  wire :dram02_scbuf2_ecc_r2, width: 28
  wire :dram02_scbuf2_ecc_r2_buf1, width: 28
  wire :dram02_scbuf2_ecc_r2_buf2, width: 28
  wire :dram02_scbuf2_ecc_r2_buf3, width: 28
  wire :dram02_scbuf2_ecc_r2_d1, width: 28
  wire :dram02_sctag0_chunk_id_r0, width: 2
  wire :dram02_sctag0_chunk_id_r0_buf1, width: 2
  wire :dram02_sctag0_chunk_id_r0_buf2, width: 2
  wire :dram02_sctag0_chunk_id_r0_d1, width: 2
  wire :dram02_sctag0_data_vld_r0
  wire :dram02_sctag0_data_vld_r0_buf1
  wire :dram02_sctag0_data_vld_r0_buf2
  wire :dram02_sctag0_data_vld_r0_d1
  wire :dram02_sctag0_mecc_err_r2
  wire :dram02_sctag0_mecc_err_r2_buf1
  wire :dram02_sctag0_mecc_err_r2_buf2
  wire :dram02_sctag0_mecc_err_r2_d1
  wire :dram02_sctag0_rd_ack
  wire :dram02_sctag0_rd_ack_buf1
  wire :dram02_sctag0_rd_ack_buf2
  wire :dram02_sctag0_rd_ack_d1
  wire :dram02_sctag0_rd_req_id_r0, width: 3
  wire :dram02_sctag0_rd_req_id_r0_buf1, width: 3
  wire :dram02_sctag0_rd_req_id_r0_buf2, width: 3
  wire :dram02_sctag0_rd_req_id_r0_d1, width: 3
  wire :dram02_sctag0_scb_mecc_err
  wire :dram02_sctag0_scb_mecc_err_buf1
  wire :dram02_sctag0_scb_mecc_err_buf2
  wire :dram02_sctag0_scb_mecc_err_d1
  wire :dram02_sctag0_scb_secc_err
  wire :dram02_sctag0_scb_secc_err_buf1
  wire :dram02_sctag0_scb_secc_err_buf2
  wire :dram02_sctag0_scb_secc_err_d1
  wire :dram02_sctag0_secc_err_r2
  wire :dram02_sctag0_secc_err_r2_buf1
  wire :dram02_sctag0_secc_err_r2_buf2
  wire :dram02_sctag0_secc_err_r2_d1
  wire :dram02_sctag0_wr_ack
  wire :dram02_sctag0_wr_ack_buf1
  wire :dram02_sctag0_wr_ack_buf2
  wire :dram02_sctag0_wr_ack_d1
  wire :dram02_sctag2_chunk_id_r0, width: 2
  wire :dram02_sctag2_chunk_id_r0_buf1, width: 2
  wire :dram02_sctag2_chunk_id_r0_buf2, width: 2
  wire :dram02_sctag2_chunk_id_r0_d1, width: 2
  wire :dram02_sctag2_data_vld_r0
  wire :dram02_sctag2_data_vld_r0_buf1
  wire :dram02_sctag2_data_vld_r0_buf2
  wire :dram02_sctag2_data_vld_r0_d1
  wire :dram02_sctag2_mecc_err_r2
  wire :dram02_sctag2_mecc_err_r2_buf1
  wire :dram02_sctag2_mecc_err_r2_buf2
  wire :dram02_sctag2_mecc_err_r2_d1
  wire :dram02_sctag2_rd_ack
  wire :dram02_sctag2_rd_ack_buf1
  wire :dram02_sctag2_rd_ack_buf2
  wire :dram02_sctag2_rd_ack_d1
  wire :dram02_sctag2_rd_req_id_r0, width: 3
  wire :dram02_sctag2_rd_req_id_r0_buf1, width: 3
  wire :dram02_sctag2_rd_req_id_r0_buf2, width: 3
  wire :dram02_sctag2_rd_req_id_r0_d1, width: 3
  wire :dram02_sctag2_scb_mecc_err
  wire :dram02_sctag2_scb_mecc_err_buf1
  wire :dram02_sctag2_scb_mecc_err_buf2
  wire :dram02_sctag2_scb_mecc_err_d1
  wire :dram02_sctag2_scb_secc_err
  wire :dram02_sctag2_scb_secc_err_buf1
  wire :dram02_sctag2_scb_secc_err_buf2
  wire :dram02_sctag2_scb_secc_err_d1
  wire :dram02_sctag2_secc_err_r2
  wire :dram02_sctag2_secc_err_r2_buf1
  wire :dram02_sctag2_secc_err_r2_buf2
  wire :dram02_sctag2_secc_err_r2_d1
  wire :dram02_sctag2_wr_ack
  wire :dram02_sctag2_wr_ack_buf1
  wire :dram02_sctag2_wr_ack_buf2
  wire :dram02_sctag2_wr_ack_d1
  wire :dram0_io_addr, width: 15
  wire :dram0_io_bank, width: 3
  wire :dram0_io_cas_l
  wire :dram0_io_cas_l_buf2
  wire :dram0_io_channel_disabled
  wire :dram0_io_channel_disabled_buf2
  wire :dram0_io_cke
  wire :dram0_io_cke_buf2
  wire :dram0_io_clk_enable
  wire :dram0_io_clk_enable_buf2
  wire :dram0_io_cs_l, width: 4
  wire :dram0_io_data_out, width: 288
  wire :dram0_io_drive_data
  wire :dram0_io_drive_data_buf2
  wire :dram0_io_drive_enable
  wire :dram0_io_drive_enable_buf2
  wire :dram0_io_pad_clk_inv
  wire :dram0_io_pad_clk_inv_buf2
  wire :dram0_io_pad_enable
  wire :dram0_io_pad_enable_buf2
  wire :dram0_io_ptr_clk_inv, width: 5
  wire :dram0_io_ras_l
  wire :dram0_io_ras_l_buf2
  wire :dram0_io_write_en_l
  wire :dram0_io_write_en_l_buf2
  wire :dram13_ctu_tr
  wire :dram13_iob_data, width: 4
  wire :dram13_iob_stall
  wire :dram13_iob_vld
  wire :dram13_scbuf1_data_r2, width: 128
  wire :dram13_scbuf1_data_r2_buf1, width: 128
  wire :dram13_scbuf1_data_r2_buf2, width: 128
  wire :dram13_scbuf1_data_r2_buf3, width: 128
  wire :dram13_scbuf1_data_r2_d1, width: 128
  wire :dram13_scbuf1_ecc_r2, width: 28
  wire :dram13_scbuf1_ecc_r2_buf1, width: 28
  wire :dram13_scbuf1_ecc_r2_buf2, width: 28
  wire :dram13_scbuf1_ecc_r2_buf3, width: 28
  wire :dram13_scbuf1_ecc_r2_d1, width: 28
  wire :dram13_scbuf3_data_r2, width: 128
  wire :dram13_scbuf3_data_r2_buf1, width: 128
  wire :dram13_scbuf3_data_r2_buf2, width: 128
  wire :dram13_scbuf3_data_r2_buf3, width: 128
  wire :dram13_scbuf3_data_r2_d1, width: 128
  wire :dram13_scbuf3_ecc_r2, width: 28
  wire :dram13_scbuf3_ecc_r2_buf1, width: 28
  wire :dram13_scbuf3_ecc_r2_buf2, width: 28
  wire :dram13_scbuf3_ecc_r2_buf3, width: 28
  wire :dram13_scbuf3_ecc_r2_d1, width: 28
  wire :dram13_sctag1_chunk_id_r0, width: 2
  wire :dram13_sctag1_chunk_id_r0_buf1, width: 2
  wire :dram13_sctag1_chunk_id_r0_buf2, width: 2
  wire :dram13_sctag1_chunk_id_r0_d1, width: 2
  wire :dram13_sctag1_data_vld_r0
  wire :dram13_sctag1_data_vld_r0_buf1
  wire :dram13_sctag1_data_vld_r0_buf2
  wire :dram13_sctag1_data_vld_r0_d1
  wire :dram13_sctag1_mecc_err_r2
  wire :dram13_sctag1_mecc_err_r2_buf1
  wire :dram13_sctag1_mecc_err_r2_buf2
  wire :dram13_sctag1_mecc_err_r2_d1
  wire :dram13_sctag1_rd_ack
  wire :dram13_sctag1_rd_ack_buf1
  wire :dram13_sctag1_rd_ack_buf2
  wire :dram13_sctag1_rd_ack_d1
  wire :dram13_sctag1_rd_req_id_r0, width: 3
  wire :dram13_sctag1_rd_req_id_r0_buf1, width: 3
  wire :dram13_sctag1_rd_req_id_r0_buf2, width: 3
  wire :dram13_sctag1_rd_req_id_r0_d1, width: 3
  wire :dram13_sctag1_scb_mecc_err
  wire :dram13_sctag1_scb_mecc_err_buf1
  wire :dram13_sctag1_scb_mecc_err_buf2
  wire :dram13_sctag1_scb_mecc_err_d1
  wire :dram13_sctag1_scb_secc_err
  wire :dram13_sctag1_scb_secc_err_buf1
  wire :dram13_sctag1_scb_secc_err_buf2
  wire :dram13_sctag1_scb_secc_err_d1
  wire :dram13_sctag1_secc_err_r2
  wire :dram13_sctag1_secc_err_r2_buf1
  wire :dram13_sctag1_secc_err_r2_buf2
  wire :dram13_sctag1_secc_err_r2_d1
  wire :dram13_sctag1_wr_ack
  wire :dram13_sctag1_wr_ack_buf1
  wire :dram13_sctag1_wr_ack_buf2
  wire :dram13_sctag1_wr_ack_d1
  wire :dram13_sctag3_chunk_id_r0, width: 2
  wire :dram13_sctag3_chunk_id_r0_buf1, width: 2
  wire :dram13_sctag3_chunk_id_r0_buf2, width: 2
  wire :dram13_sctag3_chunk_id_r0_d1, width: 2
  wire :dram13_sctag3_data_vld_r0
  wire :dram13_sctag3_data_vld_r0_buf1
  wire :dram13_sctag3_data_vld_r0_buf2
  wire :dram13_sctag3_data_vld_r0_d1
  wire :dram13_sctag3_mecc_err_r2
  wire :dram13_sctag3_mecc_err_r2_buf1
  wire :dram13_sctag3_mecc_err_r2_buf2
  wire :dram13_sctag3_mecc_err_r2_d1
  wire :dram13_sctag3_rd_ack
  wire :dram13_sctag3_rd_ack_buf1
  wire :dram13_sctag3_rd_ack_buf2
  wire :dram13_sctag3_rd_ack_d1
  wire :dram13_sctag3_rd_req_id_r0, width: 3
  wire :dram13_sctag3_rd_req_id_r0_buf1, width: 3
  wire :dram13_sctag3_rd_req_id_r0_buf2, width: 3
  wire :dram13_sctag3_rd_req_id_r0_d1, width: 3
  wire :dram13_sctag3_scb_mecc_err
  wire :dram13_sctag3_scb_mecc_err_buf1
  wire :dram13_sctag3_scb_mecc_err_buf2
  wire :dram13_sctag3_scb_mecc_err_d1
  wire :dram13_sctag3_scb_secc_err
  wire :dram13_sctag3_scb_secc_err_buf1
  wire :dram13_sctag3_scb_secc_err_buf2
  wire :dram13_sctag3_scb_secc_err_d1
  wire :dram13_sctag3_secc_err_r2
  wire :dram13_sctag3_secc_err_r2_buf1
  wire :dram13_sctag3_secc_err_r2_buf2
  wire :dram13_sctag3_secc_err_r2_d1
  wire :dram13_sctag3_wr_ack
  wire :dram13_sctag3_wr_ack_buf1
  wire :dram13_sctag3_wr_ack_buf2
  wire :dram13_sctag3_wr_ack_d1
  wire :dram1_io_addr, width: 15
  wire :dram1_io_bank, width: 3
  wire :dram1_io_cas_l
  wire :dram1_io_cas_l_buf2
  wire :dram1_io_channel_disabled
  wire :dram1_io_channel_disabled_buf2
  wire :dram1_io_cke
  wire :dram1_io_cke_buf2
  wire :dram1_io_clk_enable
  wire :dram1_io_clk_enable_buf2
  wire :dram1_io_cs_l, width: 4
  wire :dram1_io_data_out, width: 288
  wire :dram1_io_drive_data
  wire :dram1_io_drive_data_buf2
  wire :dram1_io_drive_enable
  wire :dram1_io_drive_enable_buf2
  wire :dram1_io_pad_clk_inv
  wire :dram1_io_pad_clk_inv_buf2
  wire :dram1_io_pad_enable
  wire :dram1_io_pad_enable_buf2
  wire :dram1_io_ptr_clk_inv, width: 5
  wire :dram1_io_ras_l
  wire :dram1_io_ras_l_buf2
  wire :dram1_io_write_en_l
  wire :dram1_io_write_en_l_buf2
  wire :dram2_io_addr, width: 15
  wire :dram2_io_bank, width: 3
  wire :dram2_io_cas_l
  wire :dram2_io_cas_l_buf2
  wire :dram2_io_channel_disabled
  wire :dram2_io_channel_disabled_buf2
  wire :dram2_io_cke
  wire :dram2_io_cke_buf2
  wire :dram2_io_clk_enable
  wire :dram2_io_clk_enable_buf2
  wire :dram2_io_cs_l, width: 4
  wire :dram2_io_data_out, width: 288
  wire :dram2_io_drive_data
  wire :dram2_io_drive_data_buf2
  wire :dram2_io_drive_enable
  wire :dram2_io_drive_enable_buf2
  wire :dram2_io_pad_clk_inv
  wire :dram2_io_pad_clk_inv_buf2
  wire :dram2_io_pad_enable
  wire :dram2_io_pad_enable_buf2
  wire :dram2_io_ptr_clk_inv, width: 5
  wire :dram2_io_ras_l
  wire :dram2_io_ras_l_buf2
  wire :dram2_io_write_en_l
  wire :dram2_io_write_en_l_buf2
  wire :dram3_io_addr, width: 15
  wire :dram3_io_bank, width: 3
  wire :dram3_io_cas_l
  wire :dram3_io_cas_l_buf2
  wire :dram3_io_channel_disabled
  wire :dram3_io_channel_disabled_buf2
  wire :dram3_io_cke
  wire :dram3_io_cke_buf2
  wire :dram3_io_clk_enable
  wire :dram3_io_clk_enable_buf2
  wire :dram3_io_cs_l, width: 4
  wire :dram3_io_data_out, width: 288
  wire :dram3_io_drive_data
  wire :dram3_io_drive_data_buf2
  wire :dram3_io_drive_enable
  wire :dram3_io_drive_enable_buf2
  wire :dram3_io_pad_clk_inv
  wire :dram3_io_pad_clk_inv_buf2
  wire :dram3_io_pad_enable
  wire :dram3_io_pad_enable_buf2
  wire :dram3_io_ptr_clk_inv, width: 5
  wire :dram3_io_ras_l
  wire :dram3_io_ras_l_buf2
  wire :dram3_io_write_en_l
  wire :dram3_io_write_en_l_buf2
  wire :dram_adbginit_l
  wire :dram_arst_l
  wire :dram_gclk
  wire :dram_gclk_c0_r, width: 8
  wire :dram_gclk_c1_r, width: 8
  wire :dram_gclk_c2_r, width: 8
  wire :dram_gclk_c3_r, width: 8
  wire :dram_gdbginit_l
  wire :dram_grst_l
  wire :dram_pt02_max_banks_open_valid
  wire :dram_pt02_max_time_valid
  wire :dram_pt02_ucb_data, width: 17
  wire :dram_pt0_opened_bank
  wire :dram_pt13_max_banks_open_valid
  wire :dram_pt13_max_time_valid
  wire :dram_pt13_ucb_data, width: 17
  wire :dram_pt1_opened_bank
  wire :dram_pt2_opened_bank
  wire :dram_pt3_opened_bank
  wire :efc_ctu_data_out
  wire :efc_iob_coreavail_dshift
  wire :efc_iob_fuse_clk1
  wire :efc_iob_fuse_data
  wire :efc_iob_fusestat_dshift
  wire :efc_iob_sernum0_dshift
  wire :efc_iob_sernum1_dshift
  wire :efc_iob_sernum2_dshift
  wire :efc_scdata02_fuse_clk1
  wire :efc_scdata02_fuse_clk2
  wire :efc_scdata02_fuse_data
  wire :efc_scdata0_fuse_ashift
  wire :efc_scdata0_fuse_dshift
  wire :efc_scdata13_fuse_clk1
  wire :efc_scdata13_fuse_clk2
  wire :efc_scdata13_fuse_data
  wire :efc_scdata1_fuse_ashift
  wire :efc_scdata1_fuse_dshift
  wire :efc_scdata2_fuse_ashift
  wire :efc_scdata2_fuse_dshift
  wire :efc_scdata3_fuse_ashift
  wire :efc_scdata3_fuse_dshift
  wire :efc_sctag02_fuse_clk1
  wire :efc_sctag02_fuse_clk2
  wire :efc_sctag02_fuse_data
  wire :efc_sctag0_fuse_ashift
  wire :efc_sctag0_fuse_dshift
  wire :efc_sctag13_fuse_clk1
  wire :efc_sctag13_fuse_clk2
  wire :efc_sctag13_fuse_data
  wire :efc_sctag1_fuse_ashift
  wire :efc_sctag1_fuse_dshift
  wire :efc_sctag2_fuse_ashift
  wire :efc_sctag2_fuse_dshift
  wire :efc_sctag3_fuse_ashift
  wire :efc_sctag3_fuse_dshift
  wire :efc_spc0246_fuse_clk1
  wire :efc_spc0246_fuse_clk2
  wire :efc_spc0246_fuse_data
  wire :efc_spc0_dfuse_ashift
  wire :efc_spc0_dfuse_dshift
  wire :efc_spc0_ifuse_ashift
  wire :efc_spc0_ifuse_dshift
  wire :efc_spc1357_fuse_clk1
  wire :efc_spc1357_fuse_clk2
  wire :efc_spc1357_fuse_data
  wire :efc_spc1_dfuse_ashift
  wire :efc_spc1_dfuse_dshift
  wire :efc_spc1_ifuse_ashift
  wire :efc_spc1_ifuse_dshift
  wire :efc_spc2_dfuse_ashift
  wire :efc_spc2_dfuse_dshift
  wire :efc_spc2_ifuse_ashift
  wire :efc_spc2_ifuse_dshift
  wire :efc_spc3_dfuse_ashift
  wire :efc_spc3_dfuse_dshift
  wire :efc_spc3_ifuse_ashift
  wire :efc_spc3_ifuse_dshift
  wire :efc_spc4_dfuse_ashift
  wire :efc_spc4_dfuse_dshift
  wire :efc_spc4_ifuse_ashift
  wire :efc_spc4_ifuse_dshift
  wire :efc_spc5_dfuse_ashift
  wire :efc_spc5_dfuse_dshift
  wire :efc_spc5_ifuse_ashift
  wire :efc_spc5_ifuse_dshift
  wire :efc_spc6_dfuse_ashift
  wire :efc_spc6_dfuse_dshift
  wire :efc_spc6_ifuse_ashift
  wire :efc_spc6_ifuse_dshift
  wire :efc_spc7_dfuse_ashift
  wire :efc_spc7_dfuse_dshift
  wire :efc_spc7_ifuse_ashift
  wire :efc_spc7_ifuse_dshift
  wire :fp_cpx_data_ca, width: 145
  wire :fp_cpx_req_cq, width: 8
  wire :fpu_rdram3_so
  wire :global_scan_bypass_en
  wire :global_shift_enable
  wire :io_clk_stretch
  wire :io_do_bist
  wire :io_dram0_data_in, width: 256
  wire :io_dram0_data_valid
  wire :io_dram0_data_valid_buf0
  wire :io_dram0_ecc_in, width: 32
  wire :io_dram1_data_in, width: 256
  wire :io_dram1_data_valid
  wire :io_dram1_data_valid_buf0
  wire :io_dram1_ecc_in, width: 32
  wire :io_dram2_data_in, width: 256
  wire :io_dram2_data_valid
  wire :io_dram2_data_valid_buf0
  wire :io_dram2_ecc_in, width: 32
  wire :io_dram3_data_in, width: 256
  wire :io_dram3_data_valid
  wire :io_dram3_data_valid_buf0
  wire :io_dram3_ecc_in, width: 32
  wire :io_ext_int_l
  wire :io_j_rst_l
  wire :io_jbi_j_ad, width: 128
  wire :io_jbi_j_adp, width: 4
  wire :io_jbi_j_adtype, width: 8
  wire :io_jbi_j_pack4, width: 3
  wire :io_jbi_j_pack5, width: 3
  wire :io_jbi_j_par
  wire :io_jbi_j_req4_in_l
  wire :io_jbi_j_req5_in_l
  wire :io_jbi_ssi_miso
  wire :io_pcm_pmi
  wire :io_pgrm_en
  wire :io_pll_char_in
  wire :io_pwron_rst_l
  wire :io_tck
  wire :io_tck2
  wire :io_tdi
  wire :io_temp_trig
  wire :io_test_mode
  wire :io_tms
  wire :io_trigin
  wire :io_trst_l
  wire :io_vreg_selbg_l
  wire :iob_clsp_data, width: 4
  wire :iob_clsp_stall
  wire :iob_clsp_vld
  wire :iob_cpx_data_ca, width: 145
  wire :iob_cpx_req_cq, width: 8
  wire :iob_ctu_coreavail, width: 8
  wire :iob_ctu_l2_tr
  wire :iob_ctu_tr
  wire :iob_dram02_data, width: 4
  wire :iob_dram02_stall
  wire :iob_dram02_vld
  wire :iob_dram13_data, width: 4
  wire :iob_dram13_stall
  wire :iob_dram13_vld
  wire :iob_io_dbg_ck_n, width: 3
  wire :iob_io_dbg_ck_p, width: 3
  wire :iob_io_dbg_data, width: 40
  wire :iob_io_dbg_en
  wire :iob_jbi_dbg_hi_data, width: 48
  wire :iob_jbi_dbg_hi_vld
  wire :iob_jbi_dbg_lo_data, width: 48
  wire :iob_jbi_dbg_lo_vld
  wire :iob_jbi_mondo_ack
  wire :iob_jbi_mondo_nack
  wire :iob_jbi_pio_data, width: 64
  wire :iob_jbi_pio_stall
  wire :iob_jbi_pio_vld
  wire :iob_jbi_spi_data, width: 4
  wire :iob_jbi_spi_stall
  wire :iob_jbi_spi_vld
  wire :iob_pcx_stall_pq
  wire :iob_tap_data, width: 8
  wire :iob_tap_stall
  wire :iob_tap_vld
  wire :jbi_ctu_tr
  wire :jbi_io_config_dtl, width: 2
  wire :jbi_io_j_ad, width: 128
  wire :jbi_io_j_ad_en, width: 4
  wire :jbi_io_j_adp, width: 4
  wire :jbi_io_j_adp_en
  wire :jbi_io_j_adtype, width: 8
  wire :jbi_io_j_adtype_en
  wire :jbi_io_j_pack0, width: 3
  wire :jbi_io_j_pack0_en
  wire :jbi_io_j_pack1, width: 3
  wire :jbi_io_j_pack1_en
  wire :jbi_io_j_req0_out_en
  wire :jbi_io_j_req0_out_l
  wire :jbi_io_ssi_mosi
  wire :jbi_io_ssi_sck
  wire :jbi_iob_mondo_data, width: 8
  wire :jbi_iob_mondo_vld
  wire :jbi_iob_pio_data, width: 16
  wire :jbi_iob_pio_stall
  wire :jbi_iob_pio_vld
  wire :jbi_iob_spi_data, width: 4
  wire :jbi_iob_spi_stall
  wire :jbi_iob_spi_vld
  wire :jbi_scbuf0_ecc, width: 7
  wire :jbi_scbuf0_ecc_d1, width: 7
  wire :jbi_scbuf0_ecc_d1_buf1, width: 7
  wire :jbi_scbuf0_ecc_d2, width: 7
  wire :jbi_scbuf0_ecc_d2_buf1, width: 7
  wire :jbi_scbuf1_ecc, width: 7
  wire :jbi_scbuf1_ecc_d1, width: 7
  wire :jbi_scbuf1_ecc_d1_buf1, width: 7
  wire :jbi_scbuf1_ecc_d2, width: 7
  wire :jbi_scbuf1_ecc_d2_buf1, width: 7
  wire :jbi_scbuf2_ecc, width: 7
  wire :jbi_scbuf2_ecc_d1, width: 7
  wire :jbi_scbuf2_ecc_d1_buf1, width: 7
  wire :jbi_scbuf2_ecc_d2, width: 7
  wire :jbi_scbuf2_ecc_d2_buf1, width: 7
  wire :jbi_scbuf3_ecc, width: 7
  wire :jbi_scbuf3_ecc_d1, width: 7
  wire :jbi_scbuf3_ecc_d1_buf1, width: 7
  wire :jbi_scbuf3_ecc_d2, width: 7
  wire :jbi_scbuf3_ecc_d2_buf1, width: 7
  wire :jbi_sctag0_req, width: 32
  wire :jbi_sctag0_req_d1, width: 32
  wire :jbi_sctag0_req_d1_buf1, width: 32
  wire :jbi_sctag0_req_d2, width: 32
  wire :jbi_sctag0_req_d2_buf1, width: 32
  wire :jbi_sctag0_req_vld
  wire :jbi_sctag0_req_vld_d1
  wire :jbi_sctag0_req_vld_d1_buf1
  wire :jbi_sctag0_req_vld_d2
  wire :jbi_sctag1_req, width: 32
  wire :jbi_sctag1_req_d1, width: 32
  wire :jbi_sctag1_req_d1_buf1, width: 32
  wire :jbi_sctag1_req_d2, width: 32
  wire :jbi_sctag1_req_d2_buf1, width: 32
  wire :jbi_sctag1_req_vld
  wire :jbi_sctag1_req_vld_d1
  wire :jbi_sctag1_req_vld_d1_buf1
  wire :jbi_sctag1_req_vld_d2
  wire :jbi_sctag2_req, width: 32
  wire :jbi_sctag2_req_d1, width: 32
  wire :jbi_sctag2_req_d1_buf1, width: 32
  wire :jbi_sctag2_req_d2, width: 32
  wire :jbi_sctag2_req_d2_buf1, width: 32
  wire :jbi_sctag2_req_vld
  wire :jbi_sctag2_req_vld_d1
  wire :jbi_sctag2_req_vld_d1_buf1
  wire :jbi_sctag2_req_vld_d2
  wire :jbi_sctag3_req, width: 32
  wire :jbi_sctag3_req_d1, width: 32
  wire :jbi_sctag3_req_d1_buf1, width: 32
  wire :jbi_sctag3_req_d2, width: 32
  wire :jbi_sctag3_req_d2_buf1, width: 32
  wire :jbi_sctag3_req_vld
  wire :jbi_sctag3_req_vld_d1
  wire :jbi_sctag3_req_vld_d1_buf1
  wire :jbi_sctag3_req_vld_d2
  wire :jbus_adbginit_l
  wire :jbus_arst_l
  wire :jbus_gclk
  wire :jbus_gclk_c0_r, width: 8
  wire :jbus_gclk_c1_r, width: 8
  wire :jbus_gclk_c2_r, width: 8
  wire :jbus_gclk_c3_r, width: 8
  wire :jbus_gclk_dup
  wire :jbus_gclk_dup_out
  wire :jbus_gdbginit_l
  wire :jbus_grst_l
  wire :jbusl_jbusr_bso
  wire :jbusr_ddr3_sscan_out
  wire :jbusr_jbusl_cbd, width: 8
  wire :jbusr_jbusl_cbu, width: 8
  wire :jbusr_jbusr_bso
  wire :l2_dbgbus_01, width: 40
  wire :l2_dbgbus_23, width: 40
  wire :misc_dbg_bso
  wire :par_scan_head, width: 31
  wire :par_scan_tail, width: 31
  wire :pcm_io_burnin
  wire :pcm_io_pmo
  wire :pcm_misc_oe
  wire :pcx_fp_data_px2, width: 124
  wire :pcx_fp_data_rdy_px2
  wire :pcx_iob_data_px2, width: 124
  wire :pcx_iob_data_rdy_px2
  wire :pcx_sctag0_atm_px1
  wire :pcx_sctag0_data_px2, width: 124
  wire :pcx_sctag0_data_rdy_px1
  wire :pcx_sctag1_atm_px1
  wire :pcx_sctag1_data_px2, width: 124
  wire :pcx_sctag1_data_rdy_px1
  wire :pcx_sctag2_atm_px1
  wire :pcx_sctag2_data_px2, width: 124
  wire :pcx_sctag2_data_rdy_px1
  wire :pcx_sctag3_atm_px1
  wire :pcx_sctag3_data_px2, width: 124
  wire :pcx_sctag3_data_rdy_px1
  wire :pcx_spc0_grant_px, width: 5
  wire :pcx_spc0_grant_px_buf, width: 5
  wire :pcx_spc0_grant_px_buf1, width: 5
  wire :pcx_spc1_grant_px, width: 5
  wire :pcx_spc1_grant_px_buf, width: 5
  wire :pcx_spc1_grant_px_buf1, width: 5
  wire :pcx_spc2_grant_px, width: 5
  wire :pcx_spc2_grant_px_buf, width: 5
  wire :pcx_spc2_grant_px_buf1, width: 5
  wire :pcx_spc3_grant_px, width: 5
  wire :pcx_spc3_grant_px_buf, width: 5
  wire :pcx_spc3_grant_px_buf1, width: 5
  wire :pcx_spc4_grant_px, width: 5
  wire :pcx_spc4_grant_px_buf, width: 5
  wire :pcx_spc4_grant_px_buf1, width: 5
  wire :pcx_spc5_grant_px, width: 5
  wire :pcx_spc5_grant_px_buf, width: 5
  wire :pcx_spc5_grant_px_buf1, width: 5
  wire :pcx_spc6_grant_px, width: 5
  wire :pcx_spc6_grant_px_buf, width: 5
  wire :pcx_spc6_grant_px_buf1, width: 5
  wire :pcx_spc7_grant_px, width: 5
  wire :pcx_spc7_grant_px_buf, width: 5
  wire :pcx_spc7_grant_px_buf1, width: 5
  wire :pdbg_pddr1_so
  wire :pddr0_jbi_so
  wire :pddr1_pjbusl_so
  wire :pddr2_rsc22_so
  wire :pddr3_pjbusr_so
  wire :pjbusl_rptrs_so
  wire :pjbusr_rptrs_so
  wire :pmisc_pddr2_so
  wire :pscan_select
  wire :rbot2_ctu_so
  wire :rbot_rdram1_so
  wire :rdbg01_rsc02_so
  wire :rdbg23_rdbg01_so
  wire :rdram0_rtop_so
  wire :rdram1_rbot2_so
  wire :rdram2_fpu_so
  wire :rdram3_rbot_so
  wire :rpt_ccx_cmp_cken
  wire :rpt_cmp_dram_rx_sync_c1
  wire :rpt_cmp_dram_rx_sync_c6
  wire :rpt_cmp_dram_tx_sync_c1
  wire :rpt_cmp_dram_tx_sync_c6
  wire :rpt_cmp_gdbginit_l_c0
  wire :rpt_cmp_gdbginit_l_c1
  wire :rpt_cmp_gdbginit_l_c2
  wire :rpt_cmp_gdbginit_l_c3
  wire :rpt_cmp_gdbginit_l_c4
  wire :rpt_cmp_gdbginit_l_c5
  wire :rpt_cmp_gdbginit_l_c7
  wire :rpt_cmp_grst_l_c0
  wire :rpt_cmp_grst_l_c1
  wire :rpt_cmp_grst_l_c2
  wire :rpt_cmp_grst_l_c3
  wire :rpt_cmp_grst_l_c4
  wire :rpt_cmp_grst_l_c5
  wire :rpt_cmp_grst_l_c6
  wire :rpt_cmp_grst_l_c7
  wire :rpt_cmp_jbus_rx_sync_c1
  wire :rpt_cmp_jbus_rx_sync_c4
  wire :rpt_cmp_jbus_rx_sync_c6
  wire :rpt_cmp_jbus_tx_sync_c1
  wire :rpt_cmp_jbus_tx_sync_c4
  wire :rpt_cmp_jbus_tx_sync_c6
  wire :rpt_dram02_cmp_cken
  wire :rpt_dram13_cmp_cken
  wire :rpt_fpu_cmp_cken
  wire :rpt_iob_cmp_cken
  wire :rpt_jbi_cmp_cken
  wire :rpt_scbuf0_cmp_cken
  wire :rpt_scbuf1_cmp_cken
  wire :rpt_scbuf2_cmp_cken
  wire :rpt_scbuf3_cmp_cken
  wire :rpt_scdata0_cmp_cken
  wire :rpt_scdata1_cmp_cken
  wire :rpt_scdata2_cmp_cken
  wire :rpt_scdata3_cmp_cken
  wire :rpt_sctag0_cmp_cken
  wire :rpt_sctag1_cmp_cken
  wire :rpt_sctag2_cmp_cken
  wire :rpt_sctag3_cmp_cken
  wire :rpt_spc0_cmp_cken
  wire :rpt_spc1_cmp_cken
  wire :rpt_spc2_cmp_cken
  wire :rpt_spc3_cmp_cken
  wire :rpt_spc4_cmp_cken
  wire :rpt_spc5_cmp_cken
  wire :rpt_spc6_cmp_cken
  wire :rpt_spc7_cmp_cken
  wire :rptrs_pdbg_so
  wire :rptrs_pmisc_so
  wire :rptrs_rsc12_so
  wire :rsc01_rsc11_so
  wire :rsc02_rptrs_so
  wire :rsc11_rsc21_so
  wire :rsc12_rsc01_so
  wire :rsc21_rsc31_so
  wire :rsc21_rsc32_so
  wire :rsc22_rdbg23_so
  wire :rsc32_efc_so
  wire :rtop2_rdram0_so
  wire :rtop_rdram2_so
  wire :scbuf0_dram02_data_mecc_r5
  wire :scbuf0_dram02_data_mecc_r5_buf1
  wire :scbuf0_dram02_data_mecc_r5_buf2
  wire :scbuf0_dram02_data_mecc_r5_buf3
  wire :scbuf0_dram02_data_mecc_r5_d1
  wire :scbuf0_dram02_data_vld_r5
  wire :scbuf0_dram02_data_vld_r5_buf1
  wire :scbuf0_dram02_data_vld_r5_buf2
  wire :scbuf0_dram02_data_vld_r5_buf3
  wire :scbuf0_dram02_data_vld_r5_d1
  wire :scbuf0_dram02_wr_data_r5, width: 64
  wire :scbuf0_dram02_wr_data_r5_buf1, width: 64
  wire :scbuf0_dram02_wr_data_r5_buf2, width: 64
  wire :scbuf0_dram02_wr_data_r5_buf3, width: 64
  wire :scbuf0_dram02_wr_data_r5_d1, width: 64
  wire :scbuf0_jbi_ctag_vld
  wire :scbuf0_jbi_ctag_vld_buf1
  wire :scbuf0_jbi_ctag_vld_d1
  wire :scbuf0_jbi_ctag_vld_d1_buf1
  wire :scbuf0_jbi_ctag_vld_d2
  wire :scbuf0_jbi_data, width: 32
  wire :scbuf0_jbi_data_buf1, width: 32
  wire :scbuf0_jbi_data_d1, width: 32
  wire :scbuf0_jbi_data_d1_buf1, width: 32
  wire :scbuf0_jbi_data_d2, width: 32
  wire :scbuf0_jbi_ue_err
  wire :scbuf0_jbi_ue_err_buf1
  wire :scbuf0_jbi_ue_err_d1
  wire :scbuf0_jbi_ue_err_d1_buf1
  wire :scbuf0_jbi_ue_err_d2
  wire :scbuf0_scdata0_fbdecc_c4, width: 624
  wire :scbuf0_scdata0_scanout
  wire :scbuf0_sctag0_ev_cerr_r5
  wire :scbuf0_sctag0_ev_cerr_r5_buf
  wire :scbuf0_sctag0_ev_uerr_r5
  wire :scbuf0_sctag0_ev_uerr_r5_buf
  wire :scbuf0_sctag0_rdma_cerr_c10
  wire :scbuf0_sctag0_rdma_cerr_c10_buf
  wire :scbuf0_sctag0_rdma_uerr_c10
  wire :scbuf0_sctag0_rdma_uerr_c10_buf
  wire :scbuf1_dram13_data_mecc_r5
  wire :scbuf1_dram13_data_mecc_r5_buf1
  wire :scbuf1_dram13_data_mecc_r5_buf2
  wire :scbuf1_dram13_data_mecc_r5_buf3
  wire :scbuf1_dram13_data_mecc_r5_d1
  wire :scbuf1_dram13_data_vld_r5
  wire :scbuf1_dram13_data_vld_r5_buf1
  wire :scbuf1_dram13_data_vld_r5_buf2
  wire :scbuf1_dram13_data_vld_r5_buf3
  wire :scbuf1_dram13_data_vld_r5_d1
  wire :scbuf1_dram13_wr_data_r5, width: 64
  wire :scbuf1_dram13_wr_data_r5_buf1, width: 64
  wire :scbuf1_dram13_wr_data_r5_buf2, width: 64
  wire :scbuf1_dram13_wr_data_r5_buf3, width: 64
  wire :scbuf1_dram13_wr_data_r5_d1, width: 64
  wire :scbuf1_jbi_ctag_vld
  wire :scbuf1_jbi_ctag_vld_buf1
  wire :scbuf1_jbi_ctag_vld_d1
  wire :scbuf1_jbi_ctag_vld_d1_buf1
  wire :scbuf1_jbi_ctag_vld_d2
  wire :scbuf1_jbi_data, width: 32
  wire :scbuf1_jbi_data_buf1, width: 32
  wire :scbuf1_jbi_data_d1, width: 32
  wire :scbuf1_jbi_data_d1_buf1, width: 32
  wire :scbuf1_jbi_data_d2, width: 32
  wire :scbuf1_jbi_ue_err
  wire :scbuf1_jbi_ue_err_buf1
  wire :scbuf1_jbi_ue_err_d1
  wire :scbuf1_jbi_ue_err_d1_buf1
  wire :scbuf1_jbi_ue_err_d2
  wire :scbuf1_scdata1_fbdecc_c4, width: 624
  wire :scbuf1_scdata1_scanout
  wire :scbuf1_sctag1_ev_cerr_r5
  wire :scbuf1_sctag1_ev_cerr_r5_buf
  wire :scbuf1_sctag1_ev_uerr_r5
  wire :scbuf1_sctag1_ev_uerr_r5_buf
  wire :scbuf1_sctag1_rdma_cerr_c10
  wire :scbuf1_sctag1_rdma_cerr_c10_buf
  wire :scbuf1_sctag1_rdma_uerr_c10
  wire :scbuf1_sctag1_rdma_uerr_c10_buf
  wire :scbuf2_dram02_data_mecc_r5
  wire :scbuf2_dram02_data_mecc_r5_buf1
  wire :scbuf2_dram02_data_mecc_r5_buf2
  wire :scbuf2_dram02_data_mecc_r5_buf3
  wire :scbuf2_dram02_data_mecc_r5_d1
  wire :scbuf2_dram02_data_vld_r5
  wire :scbuf2_dram02_data_vld_r5_buf1
  wire :scbuf2_dram02_data_vld_r5_buf2
  wire :scbuf2_dram02_data_vld_r5_buf3
  wire :scbuf2_dram02_data_vld_r5_d1
  wire :scbuf2_dram02_wr_data_r5, width: 64
  wire :scbuf2_dram02_wr_data_r5_buf1, width: 64
  wire :scbuf2_dram02_wr_data_r5_buf2, width: 64
  wire :scbuf2_dram02_wr_data_r5_buf3, width: 64
  wire :scbuf2_dram02_wr_data_r5_d1, width: 64
  wire :scbuf2_jbi_ctag_vld
  wire :scbuf2_jbi_ctag_vld_buf1
  wire :scbuf2_jbi_ctag_vld_d1
  wire :scbuf2_jbi_ctag_vld_d1_buf1
  wire :scbuf2_jbi_ctag_vld_d2
  wire :scbuf2_jbi_data, width: 32
  wire :scbuf2_jbi_data_buf1, width: 32
  wire :scbuf2_jbi_data_d1, width: 32
  wire :scbuf2_jbi_data_d1_buf1, width: 32
  wire :scbuf2_jbi_data_d2, width: 32
  wire :scbuf2_jbi_ue_err
  wire :scbuf2_jbi_ue_err_buf1
  wire :scbuf2_jbi_ue_err_d1
  wire :scbuf2_jbi_ue_err_d1_buf1
  wire :scbuf2_jbi_ue_err_d2
  wire :scbuf2_scdata2_fbdecc_c4, width: 624
  wire :scbuf2_scdata2_scanout
  wire :scbuf2_sctag2_ev_cerr_r5
  wire :scbuf2_sctag2_ev_cerr_r5_buf
  wire :scbuf2_sctag2_ev_uerr_r5
  wire :scbuf2_sctag2_ev_uerr_r5_buf
  wire :scbuf2_sctag2_rdma_cerr_c10
  wire :scbuf2_sctag2_rdma_cerr_c10_buf
  wire :scbuf2_sctag2_rdma_uerr_c10
  wire :scbuf2_sctag2_rdma_uerr_c10_buf
  wire :scbuf3_dram13_data_mecc_r5
  wire :scbuf3_dram13_data_mecc_r5_buf1
  wire :scbuf3_dram13_data_mecc_r5_buf2
  wire :scbuf3_dram13_data_mecc_r5_buf3
  wire :scbuf3_dram13_data_mecc_r5_d1
  wire :scbuf3_dram13_data_vld_r5
  wire :scbuf3_dram13_data_vld_r5_buf1
  wire :scbuf3_dram13_data_vld_r5_buf2
  wire :scbuf3_dram13_data_vld_r5_buf3
  wire :scbuf3_dram13_data_vld_r5_d1
  wire :scbuf3_dram13_wr_data_r5, width: 64
  wire :scbuf3_dram13_wr_data_r5_buf1, width: 64
  wire :scbuf3_dram13_wr_data_r5_buf2, width: 64
  wire :scbuf3_dram13_wr_data_r5_buf3, width: 64
  wire :scbuf3_dram13_wr_data_r5_d1, width: 64
  wire :scbuf3_jbi_ctag_vld
  wire :scbuf3_jbi_ctag_vld_buf1
  wire :scbuf3_jbi_ctag_vld_d1
  wire :scbuf3_jbi_ctag_vld_d1_buf1
  wire :scbuf3_jbi_ctag_vld_d2
  wire :scbuf3_jbi_data, width: 32
  wire :scbuf3_jbi_data_buf1, width: 32
  wire :scbuf3_jbi_data_d1, width: 32
  wire :scbuf3_jbi_data_d1_buf1, width: 32
  wire :scbuf3_jbi_data_d2, width: 32
  wire :scbuf3_jbi_ue_err
  wire :scbuf3_jbi_ue_err_buf1
  wire :scbuf3_jbi_ue_err_d1
  wire :scbuf3_jbi_ue_err_d1_buf1
  wire :scbuf3_jbi_ue_err_d2
  wire :scbuf3_scdata3_fbdecc_c4, width: 624
  wire :scbuf3_scdata3_scanout
  wire :scbuf3_sctag3_ev_cerr_r5
  wire :scbuf3_sctag3_ev_cerr_r5_buf
  wire :scbuf3_sctag3_ev_uerr_r5
  wire :scbuf3_sctag3_ev_uerr_r5_buf
  wire :scbuf3_sctag3_rdma_cerr_c10
  wire :scbuf3_sctag3_rdma_cerr_c10_buf
  wire :scbuf3_sctag3_rdma_uerr_c10
  wire :scbuf3_sctag3_rdma_uerr_c10_buf
  wire :scdata0_efc_fuse_data
  wire :scdata0_scbuf0_decc_out_c7, width: 624
  wire :scdata0_sctag0_decc_c6, width: 156
  wire :scdata1_efc_fuse_data
  wire :scdata1_scbuf1_decc_out_c7, width: 624
  wire :scdata1_sctag1_decc_c6, width: 156
  wire :scdata2_efc_fuse_data
  wire :scdata2_scbuf2_decc_out_c7, width: 624
  wire :scdata2_sctag2_decc_c6, width: 156
  wire :scdata3_efc_fuse_data
  wire :scdata3_scbuf3_decc_out_c7, width: 624
  wire :scdata3_sctag3_decc_c6, width: 156
  wire :sctag0_cpx_atom_cq
  wire :sctag0_cpx_data_ca, width: 145
  wire :sctag0_cpx_req_cq, width: 8
  wire :sctag0_ctu_mbistdone
  wire :sctag0_ctu_mbistdone_buf2
  wire :sctag0_ctu_mbisterr
  wire :sctag0_ctu_mbisterr_buf2
  wire :sctag0_ctu_tr
  wire :sctag0_ctu_tr_buf2
  wire :sctag0_dbgbus_out, width: 41
  wire :sctag0_dram02_addr, width: 35
  wire :sctag0_dram02_addr_buf2, width: 35
  wire :sctag0_dram02_addr_buf3, width: 35
  wire :sctag0_dram02_addr_d1, width: 35
  wire :sctag0_dram02_rd_dummy_req
  wire :sctag0_dram02_rd_dummy_req_buf2
  wire :sctag0_dram02_rd_dummy_req_buf3
  wire :sctag0_dram02_rd_dummy_req_d1
  wire :sctag0_dram02_rd_req
  wire :sctag0_dram02_rd_req_buf2
  wire :sctag0_dram02_rd_req_buf3
  wire :sctag0_dram02_rd_req_d1
  wire :sctag0_dram02_rd_req_id, width: 3
  wire :sctag0_dram02_rd_req_id_buf2, width: 3
  wire :sctag0_dram02_rd_req_id_buf3, width: 3
  wire :sctag0_dram02_rd_req_id_d1, width: 3
  wire :sctag0_dram02_wr_req
  wire :sctag0_dram02_wr_req_buf2
  wire :sctag0_dram02_wr_req_buf3
  wire :sctag0_dram02_wr_req_d1
  wire :sctag0_efc_fuse_data
  wire :sctag0_jbi_iq_dequeue
  wire :sctag0_jbi_iq_dequeue_d1
  wire :sctag0_jbi_iq_dequeue_d1_buf1
  wire :sctag0_jbi_iq_dequeue_d2
  wire :sctag0_jbi_por_req
  wire :sctag0_jbi_por_req_d1
  wire :sctag0_jbi_por_req_d1_buf1
  wire :sctag0_jbi_por_req_d2
  wire :sctag0_jbi_wib_dequeue
  wire :sctag0_jbi_wib_dequeue_d1
  wire :sctag0_jbi_wib_dequeue_d1_buf1
  wire :sctag0_jbi_wib_dequeue_d2
  wire :sctag0_pcx_stall_pq
  wire :sctag0_scbuf0_ctag_c7, width: 15
  wire :sctag0_scbuf0_ctag_c7_buf, width: 15
  wire :sctag0_scbuf0_ctag_en_c7
  wire :sctag0_scbuf0_ctag_en_c7_buf
  wire :sctag0_scbuf0_ev_dword_r0, width: 3
  wire :sctag0_scbuf0_ev_dword_r0_buf, width: 3
  wire :sctag0_scbuf0_evict_en_r0
  wire :sctag0_scbuf0_evict_en_r0_buf
  wire :sctag0_scbuf0_fbd_stdatasel_c3
  wire :sctag0_scbuf0_fbd_stdatasel_c3_buf
  wire :sctag0_scbuf0_fbrd_en_c3
  wire :sctag0_scbuf0_fbrd_en_c3_buf
  wire :sctag0_scbuf0_fbrd_wl_c3, width: 3
  wire :sctag0_scbuf0_fbrd_wl_c3_buf, width: 3
  wire :sctag0_scbuf0_fbwr_wen_r2, width: 16
  wire :sctag0_scbuf0_fbwr_wen_r2_buf, width: 16
  wire :sctag0_scbuf0_fbwr_wl_r2, width: 3
  wire :sctag0_scbuf0_fbwr_wl_r2_buf, width: 3
  wire :sctag0_scbuf0_rdma_rden_r0
  wire :sctag0_scbuf0_rdma_rden_r0_buf
  wire :sctag0_scbuf0_rdma_rdwl_r0, width: 2
  wire :sctag0_scbuf0_rdma_rdwl_r0_buf, width: 2
  wire :sctag0_scbuf0_rdma_wren_s2, width: 16
  wire :sctag0_scbuf0_rdma_wren_s2_buf, width: 16
  wire :sctag0_scbuf0_rdma_wrwl_s2, width: 2
  wire :sctag0_scbuf0_rdma_wrwl_s2_buf, width: 2
  wire :sctag0_scbuf0_req_en_c7
  wire :sctag0_scbuf0_req_en_c7_buf
  wire :sctag0_scbuf0_stdecc_c3, width: 78
  wire :sctag0_scbuf0_stdecc_c3_buf, width: 78
  wire :sctag0_scbuf0_wbrd_en_r0
  wire :sctag0_scbuf0_wbrd_en_r0_buf
  wire :sctag0_scbuf0_wbrd_wl_r0, width: 3
  wire :sctag0_scbuf0_wbrd_wl_r0_buf, width: 3
  wire :sctag0_scbuf0_wbwr_wen_c6, width: 4
  wire :sctag0_scbuf0_wbwr_wen_c6_buf, width: 4
  wire :sctag0_scbuf0_wbwr_wl_c6, width: 3
  wire :sctag0_scbuf0_wbwr_wl_c6_buf, width: 3
  wire :sctag0_scbuf0_word_c7, width: 4
  wire :sctag0_scbuf0_word_c7_buf, width: 4
  wire :sctag0_scbuf0_word_vld_c7
  wire :sctag0_scbuf0_word_vld_c7_buf
  wire :sctag0_scdata0_col_offset_c2, width: 4
  wire :sctag0_scdata0_fb_hit_c3
  wire :sctag0_scdata0_fbrd_c3
  wire :sctag0_scdata0_rd_wr_c2
  wire :sctag0_scdata0_set_c2, width: 10
  wire :sctag0_scdata0_stdecc_c2, width: 78
  wire :sctag0_scdata0_way_sel_c2, width: 12
  wire :sctag0_scdata0_word_en_c2, width: 16
  wire :sctag1_cpx_atom_cq
  wire :sctag1_cpx_data_ca, width: 145
  wire :sctag1_cpx_req_cq, width: 8
  wire :sctag1_ctu_mbistdone
  wire :sctag1_ctu_mbistdone_buf2
  wire :sctag1_ctu_mbisterr
  wire :sctag1_ctu_mbisterr_buf2
  wire :sctag1_ctu_tr
  wire :sctag1_ctu_tr_buf2
  wire :sctag1_dbgbus_out, width: 41
  wire :sctag1_dram13_addr, width: 35
  wire :sctag1_dram13_addr_buf2, width: 35
  wire :sctag1_dram13_addr_buf3, width: 35
  wire :sctag1_dram13_addr_d1, width: 35
  wire :sctag1_dram13_rd_dummy_req
  wire :sctag1_dram13_rd_dummy_req_buf2
  wire :sctag1_dram13_rd_dummy_req_buf3
  wire :sctag1_dram13_rd_dummy_req_d1
  wire :sctag1_dram13_rd_req
  wire :sctag1_dram13_rd_req_buf2
  wire :sctag1_dram13_rd_req_buf3
  wire :sctag1_dram13_rd_req_d1
  wire :sctag1_dram13_rd_req_id, width: 3
  wire :sctag1_dram13_rd_req_id_buf2, width: 3
  wire :sctag1_dram13_rd_req_id_buf3, width: 3
  wire :sctag1_dram13_rd_req_id_d1, width: 3
  wire :sctag1_dram13_wr_req
  wire :sctag1_dram13_wr_req_buf2
  wire :sctag1_dram13_wr_req_buf3
  wire :sctag1_dram13_wr_req_d1
  wire :sctag1_efc_fuse_data
  wire :sctag1_jbi_iq_dequeue
  wire :sctag1_jbi_iq_dequeue_d1
  wire :sctag1_jbi_iq_dequeue_d1_buf1
  wire :sctag1_jbi_iq_dequeue_d2
  wire :sctag1_jbi_por_req
  wire :sctag1_jbi_por_req_d1
  wire :sctag1_jbi_por_req_d1_buf1
  wire :sctag1_jbi_por_req_d2
  wire :sctag1_jbi_wib_dequeue
  wire :sctag1_jbi_wib_dequeue_d1
  wire :sctag1_jbi_wib_dequeue_d1_buf1
  wire :sctag1_jbi_wib_dequeue_d2
  wire :sctag1_pcx_stall_pq
  wire :sctag1_scbuf1_ctag_c7, width: 15
  wire :sctag1_scbuf1_ctag_c7_buf, width: 15
  wire :sctag1_scbuf1_ctag_en_c7
  wire :sctag1_scbuf1_ctag_en_c7_buf
  wire :sctag1_scbuf1_ev_dword_r0, width: 3
  wire :sctag1_scbuf1_ev_dword_r0_buf, width: 3
  wire :sctag1_scbuf1_evict_en_r0
  wire :sctag1_scbuf1_evict_en_r0_buf
  wire :sctag1_scbuf1_fbd_stdatasel_c3
  wire :sctag1_scbuf1_fbd_stdatasel_c3_buf
  wire :sctag1_scbuf1_fbrd_en_c3
  wire :sctag1_scbuf1_fbrd_en_c3_buf
  wire :sctag1_scbuf1_fbrd_wl_c3, width: 3
  wire :sctag1_scbuf1_fbrd_wl_c3_buf, width: 3
  wire :sctag1_scbuf1_fbwr_wen_r2, width: 16
  wire :sctag1_scbuf1_fbwr_wen_r2_buf, width: 16
  wire :sctag1_scbuf1_fbwr_wl_r2, width: 3
  wire :sctag1_scbuf1_fbwr_wl_r2_buf, width: 3
  wire :sctag1_scbuf1_rdma_rden_r0
  wire :sctag1_scbuf1_rdma_rden_r0_buf
  wire :sctag1_scbuf1_rdma_rdwl_r0, width: 2
  wire :sctag1_scbuf1_rdma_rdwl_r0_buf, width: 2
  wire :sctag1_scbuf1_rdma_wren_s2, width: 16
  wire :sctag1_scbuf1_rdma_wren_s2_buf, width: 16
  wire :sctag1_scbuf1_rdma_wrwl_s2, width: 2
  wire :sctag1_scbuf1_rdma_wrwl_s2_buf, width: 2
  wire :sctag1_scbuf1_req_en_c7
  wire :sctag1_scbuf1_req_en_c7_buf
  wire :sctag1_scbuf1_stdecc_c3, width: 78
  wire :sctag1_scbuf1_stdecc_c3_buf, width: 78
  wire :sctag1_scbuf1_wbrd_en_r0
  wire :sctag1_scbuf1_wbrd_en_r0_buf
  wire :sctag1_scbuf1_wbrd_wl_r0, width: 3
  wire :sctag1_scbuf1_wbrd_wl_r0_buf, width: 3
  wire :sctag1_scbuf1_wbwr_wen_c6, width: 4
  wire :sctag1_scbuf1_wbwr_wen_c6_buf, width: 4
  wire :sctag1_scbuf1_wbwr_wl_c6, width: 3
  wire :sctag1_scbuf1_wbwr_wl_c6_buf, width: 3
  wire :sctag1_scbuf1_word_c7, width: 4
  wire :sctag1_scbuf1_word_c7_buf, width: 4
  wire :sctag1_scbuf1_word_vld_c7
  wire :sctag1_scbuf1_word_vld_c7_buf
  wire :sctag1_scdata1_col_offset_c2, width: 4
  wire :sctag1_scdata1_fb_hit_c3
  wire :sctag1_scdata1_fbrd_c3
  wire :sctag1_scdata1_rd_wr_c2
  wire :sctag1_scdata1_set_c2, width: 10
  wire :sctag1_scdata1_stdecc_c2, width: 78
  wire :sctag1_scdata1_way_sel_c2, width: 12
  wire :sctag1_scdata1_word_en_c2, width: 16
  wire :sctag2_cpx_atom_cq
  wire :sctag2_cpx_data_ca, width: 145
  wire :sctag2_cpx_req_cq, width: 8
  wire :sctag2_ctu_mbistdone
  wire :sctag2_ctu_mbistdone_buf2
  wire :sctag2_ctu_mbisterr
  wire :sctag2_ctu_mbisterr_buf2
  wire :sctag2_ctu_tr
  wire :sctag2_ctu_tr_buf2
  wire :sctag2_dbgbus_out, width: 41
  wire :sctag2_dram02_addr, width: 35
  wire :sctag2_dram02_addr_buf2, width: 35
  wire :sctag2_dram02_addr_buf3, width: 35
  wire :sctag2_dram02_addr_d1, width: 35
  wire :sctag2_dram02_rd_dummy_req
  wire :sctag2_dram02_rd_dummy_req_buf2
  wire :sctag2_dram02_rd_dummy_req_buf3
  wire :sctag2_dram02_rd_dummy_req_d1
  wire :sctag2_dram02_rd_req
  wire :sctag2_dram02_rd_req_buf2
  wire :sctag2_dram02_rd_req_buf3
  wire :sctag2_dram02_rd_req_d1
  wire :sctag2_dram02_rd_req_id, width: 3
  wire :sctag2_dram02_rd_req_id_buf2, width: 3
  wire :sctag2_dram02_rd_req_id_buf3, width: 3
  wire :sctag2_dram02_rd_req_id_d1, width: 3
  wire :sctag2_dram02_wr_req
  wire :sctag2_dram02_wr_req_buf2
  wire :sctag2_dram02_wr_req_buf3
  wire :sctag2_dram02_wr_req_d1
  wire :sctag2_efc_fuse_data
  wire :sctag2_jbi_iq_dequeue
  wire :sctag2_jbi_iq_dequeue_d1
  wire :sctag2_jbi_iq_dequeue_d1_buf1
  wire :sctag2_jbi_iq_dequeue_d2
  wire :sctag2_jbi_por_req
  wire :sctag2_jbi_por_req_d1
  wire :sctag2_jbi_por_req_d1_buf1
  wire :sctag2_jbi_por_req_d2
  wire :sctag2_jbi_wib_dequeue
  wire :sctag2_jbi_wib_dequeue_d1
  wire :sctag2_jbi_wib_dequeue_d1_buf1
  wire :sctag2_jbi_wib_dequeue_d2
  wire :sctag2_pcx_stall_pq
  wire :sctag2_scbuf2_ctag_c7, width: 15
  wire :sctag2_scbuf2_ctag_c7_buf, width: 15
  wire :sctag2_scbuf2_ctag_en_c7
  wire :sctag2_scbuf2_ctag_en_c7_buf
  wire :sctag2_scbuf2_ev_dword_r0, width: 3
  wire :sctag2_scbuf2_ev_dword_r0_buf, width: 3
  wire :sctag2_scbuf2_evict_en_r0
  wire :sctag2_scbuf2_evict_en_r0_buf
  wire :sctag2_scbuf2_fbd_stdatasel_c3
  wire :sctag2_scbuf2_fbd_stdatasel_c3_buf
  wire :sctag2_scbuf2_fbrd_en_c3
  wire :sctag2_scbuf2_fbrd_en_c3_buf
  wire :sctag2_scbuf2_fbrd_wl_c3, width: 3
  wire :sctag2_scbuf2_fbrd_wl_c3_buf, width: 3
  wire :sctag2_scbuf2_fbwr_wen_r2, width: 16
  wire :sctag2_scbuf2_fbwr_wen_r2_buf, width: 16
  wire :sctag2_scbuf2_fbwr_wl_r2, width: 3
  wire :sctag2_scbuf2_fbwr_wl_r2_buf, width: 3
  wire :sctag2_scbuf2_rdma_rden_r0
  wire :sctag2_scbuf2_rdma_rden_r0_buf
  wire :sctag2_scbuf2_rdma_rdwl_r0, width: 2
  wire :sctag2_scbuf2_rdma_rdwl_r0_buf, width: 2
  wire :sctag2_scbuf2_rdma_wren_s2, width: 16
  wire :sctag2_scbuf2_rdma_wren_s2_buf, width: 16
  wire :sctag2_scbuf2_rdma_wrwl_s2, width: 2
  wire :sctag2_scbuf2_rdma_wrwl_s2_buf, width: 2
  wire :sctag2_scbuf2_req_en_c7
  wire :sctag2_scbuf2_req_en_c7_buf
  wire :sctag2_scbuf2_stdecc_c3, width: 78
  wire :sctag2_scbuf2_stdecc_c3_buf, width: 78
  wire :sctag2_scbuf2_wbrd_en_r0
  wire :sctag2_scbuf2_wbrd_en_r0_buf
  wire :sctag2_scbuf2_wbrd_wl_r0, width: 3
  wire :sctag2_scbuf2_wbrd_wl_r0_buf, width: 3
  wire :sctag2_scbuf2_wbwr_wen_c6, width: 4
  wire :sctag2_scbuf2_wbwr_wen_c6_buf, width: 4
  wire :sctag2_scbuf2_wbwr_wl_c6, width: 3
  wire :sctag2_scbuf2_wbwr_wl_c6_buf, width: 3
  wire :sctag2_scbuf2_word_c7, width: 4
  wire :sctag2_scbuf2_word_c7_buf, width: 4
  wire :sctag2_scbuf2_word_vld_c7
  wire :sctag2_scbuf2_word_vld_c7_buf
  wire :sctag2_scdata2_col_offset_c2, width: 4
  wire :sctag2_scdata2_fb_hit_c3
  wire :sctag2_scdata2_fbrd_c3
  wire :sctag2_scdata2_rd_wr_c2
  wire :sctag2_scdata2_set_c2, width: 10
  wire :sctag2_scdata2_stdecc_c2, width: 78
  wire :sctag2_scdata2_way_sel_c2, width: 12
  wire :sctag2_scdata2_word_en_c2, width: 16
  wire :sctag3_cpx_atom_cq
  wire :sctag3_cpx_data_ca, width: 145
  wire :sctag3_cpx_req_cq, width: 8
  wire :sctag3_ctu_mbistdone
  wire :sctag3_ctu_mbistdone_buf2
  wire :sctag3_ctu_mbisterr
  wire :sctag3_ctu_mbisterr_buf2
  wire :sctag3_ctu_tr
  wire :sctag3_ctu_tr_buf2
  wire :sctag3_dbgbus_out, width: 41
  wire :sctag3_dram13_addr, width: 35
  wire :sctag3_dram13_addr_buf2, width: 35
  wire :sctag3_dram13_addr_buf3, width: 35
  wire :sctag3_dram13_addr_d1, width: 35
  wire :sctag3_dram13_rd_dummy_req
  wire :sctag3_dram13_rd_dummy_req_buf2
  wire :sctag3_dram13_rd_dummy_req_buf3
  wire :sctag3_dram13_rd_dummy_req_d1
  wire :sctag3_dram13_rd_req
  wire :sctag3_dram13_rd_req_buf2
  wire :sctag3_dram13_rd_req_buf3
  wire :sctag3_dram13_rd_req_d1
  wire :sctag3_dram13_rd_req_id, width: 3
  wire :sctag3_dram13_rd_req_id_buf2, width: 3
  wire :sctag3_dram13_rd_req_id_buf3, width: 3
  wire :sctag3_dram13_rd_req_id_d1, width: 3
  wire :sctag3_dram13_wr_req
  wire :sctag3_dram13_wr_req_buf2
  wire :sctag3_dram13_wr_req_buf3
  wire :sctag3_dram13_wr_req_d1
  wire :sctag3_efc_fuse_data
  wire :sctag3_jbi_iq_dequeue
  wire :sctag3_jbi_iq_dequeue_d1
  wire :sctag3_jbi_iq_dequeue_d1_buf1
  wire :sctag3_jbi_iq_dequeue_d2
  wire :sctag3_jbi_por_req
  wire :sctag3_jbi_por_req_d1
  wire :sctag3_jbi_por_req_d1_buf1
  wire :sctag3_jbi_por_req_d2
  wire :sctag3_jbi_wib_dequeue
  wire :sctag3_jbi_wib_dequeue_d1
  wire :sctag3_jbi_wib_dequeue_d1_buf1
  wire :sctag3_jbi_wib_dequeue_d2
  wire :sctag3_pcx_stall_pq
  wire :sctag3_scbuf3_ctag_c7, width: 15
  wire :sctag3_scbuf3_ctag_c7_buf, width: 15
  wire :sctag3_scbuf3_ctag_en_c7
  wire :sctag3_scbuf3_ctag_en_c7_buf
  wire :sctag3_scbuf3_ev_dword_r0, width: 3
  wire :sctag3_scbuf3_ev_dword_r0_buf, width: 3
  wire :sctag3_scbuf3_evict_en_r0
  wire :sctag3_scbuf3_evict_en_r0_buf
  wire :sctag3_scbuf3_fbd_stdatasel_c3
  wire :sctag3_scbuf3_fbd_stdatasel_c3_buf
  wire :sctag3_scbuf3_fbrd_en_c3
  wire :sctag3_scbuf3_fbrd_en_c3_buf
  wire :sctag3_scbuf3_fbrd_wl_c3, width: 3
  wire :sctag3_scbuf3_fbrd_wl_c3_buf, width: 3
  wire :sctag3_scbuf3_fbwr_wen_r2, width: 16
  wire :sctag3_scbuf3_fbwr_wen_r2_buf, width: 16
  wire :sctag3_scbuf3_fbwr_wl_r2, width: 3
  wire :sctag3_scbuf3_fbwr_wl_r2_buf, width: 3
  wire :sctag3_scbuf3_rdma_rden_r0
  wire :sctag3_scbuf3_rdma_rden_r0_buf
  wire :sctag3_scbuf3_rdma_rdwl_r0, width: 2
  wire :sctag3_scbuf3_rdma_rdwl_r0_buf, width: 2
  wire :sctag3_scbuf3_rdma_wren_s2, width: 16
  wire :sctag3_scbuf3_rdma_wren_s2_buf, width: 16
  wire :sctag3_scbuf3_rdma_wrwl_s2, width: 2
  wire :sctag3_scbuf3_rdma_wrwl_s2_buf, width: 2
  wire :sctag3_scbuf3_req_en_c7
  wire :sctag3_scbuf3_req_en_c7_buf
  wire :sctag3_scbuf3_stdecc_c3, width: 78
  wire :sctag3_scbuf3_stdecc_c3_buf, width: 78
  wire :sctag3_scbuf3_wbrd_en_r0
  wire :sctag3_scbuf3_wbrd_en_r0_buf
  wire :sctag3_scbuf3_wbrd_wl_r0, width: 3
  wire :sctag3_scbuf3_wbrd_wl_r0_buf, width: 3
  wire :sctag3_scbuf3_wbwr_wen_c6, width: 4
  wire :sctag3_scbuf3_wbwr_wen_c6_buf, width: 4
  wire :sctag3_scbuf3_wbwr_wl_c6, width: 3
  wire :sctag3_scbuf3_wbwr_wl_c6_buf, width: 3
  wire :sctag3_scbuf3_word_c7, width: 4
  wire :sctag3_scbuf3_word_c7_buf, width: 4
  wire :sctag3_scbuf3_word_vld_c7
  wire :sctag3_scbuf3_word_vld_c7_buf
  wire :sctag3_scdata3_col_offset_c2, width: 4
  wire :sctag3_scdata3_fb_hit_c3
  wire :sctag3_scdata3_fbrd_c3
  wire :sctag3_scdata3_rd_wr_c2
  wire :sctag3_scdata3_set_c2, width: 10
  wire :sctag3_scdata3_stdecc_c2, width: 78
  wire :sctag3_scdata3_way_sel_c2, width: 12
  wire :sctag3_scdata3_word_en_c2, width: 16
  wire :ser_scan_out, width: 31
  wire :spc0_ctu_mbistdone
  wire :spc0_ctu_mbistdone_buf2
  wire :spc0_ctu_mbisterr
  wire :spc0_ctu_mbisterr_buf2
  wire :spc0_ctu_sscan_out
  wire :spc0_efc_dfuse_data
  wire :spc0_efc_ifuse_data
  wire :spc0_pcx_atom_pq
  wire :spc0_pcx_atom_pq_buf
  wire :spc0_pcx_atom_pq_buf1
  wire :spc0_pcx_data_pa, width: 124
  wire :spc0_pcx_data_pa_buf, width: 124
  wire :spc0_pcx_data_pa_buf1, width: 124
  wire :spc0_pcx_req_pq, width: 5
  wire :spc0_pcx_req_pq_buf, width: 5
  wire :spc0_pcx_req_pq_buf1, width: 5
  wire :spc1_ctu_mbistdone
  wire :spc1_ctu_mbistdone_buf2
  wire :spc1_ctu_mbisterr
  wire :spc1_ctu_mbisterr_buf2
  wire :spc1_ctu_sscan_out
  wire :spc1_efc_dfuse_data
  wire :spc1_efc_ifuse_data
  wire :spc1_pcx_atom_pq
  wire :spc1_pcx_atom_pq_buf
  wire :spc1_pcx_atom_pq_buf1
  wire :spc1_pcx_data_pa, width: 124
  wire :spc1_pcx_data_pa_buf, width: 124
  wire :spc1_pcx_data_pa_buf1, width: 124
  wire :spc1_pcx_req_pq, width: 5
  wire :spc1_pcx_req_pq_buf, width: 5
  wire :spc1_pcx_req_pq_buf1, width: 5
  wire :spc2_ctu_mbistdone
  wire :spc2_ctu_mbistdone_buf2
  wire :spc2_ctu_mbisterr
  wire :spc2_ctu_mbisterr_buf2
  wire :spc2_ctu_sscan_out
  wire :spc2_efc_dfuse_data
  wire :spc2_efc_ifuse_data
  wire :spc2_pcx_atom_pq
  wire :spc2_pcx_atom_pq_buf
  wire :spc2_pcx_atom_pq_buf1
  wire :spc2_pcx_data_pa, width: 124
  wire :spc2_pcx_data_pa_buf, width: 124
  wire :spc2_pcx_data_pa_buf1, width: 124
  wire :spc2_pcx_req_pq, width: 5
  wire :spc2_pcx_req_pq_buf, width: 5
  wire :spc2_pcx_req_pq_buf1, width: 5
  wire :spc3_ctu_mbistdone
  wire :spc3_ctu_mbistdone_buf2
  wire :spc3_ctu_mbisterr
  wire :spc3_ctu_mbisterr_buf2
  wire :spc3_ctu_sscan_out
  wire :spc3_efc_dfuse_data
  wire :spc3_efc_ifuse_data
  wire :spc3_pcx_atom_pq
  wire :spc3_pcx_atom_pq_buf
  wire :spc3_pcx_atom_pq_buf1
  wire :spc3_pcx_data_pa, width: 124
  wire :spc3_pcx_data_pa_buf, width: 124
  wire :spc3_pcx_data_pa_buf1, width: 124
  wire :spc3_pcx_req_pq, width: 5
  wire :spc3_pcx_req_pq_buf, width: 5
  wire :spc3_pcx_req_pq_buf1, width: 5
  wire :spc4_ctu_mbistdone
  wire :spc4_ctu_mbistdone_buf2
  wire :spc4_ctu_mbisterr
  wire :spc4_ctu_mbisterr_buf2
  wire :spc4_ctu_sscan_out
  wire :spc4_efc_dfuse_data
  wire :spc4_efc_ifuse_data
  wire :spc4_pcx_atom_pq
  wire :spc4_pcx_atom_pq_buf
  wire :spc4_pcx_atom_pq_buf1
  wire :spc4_pcx_data_pa, width: 124
  wire :spc4_pcx_data_pa_buf, width: 124
  wire :spc4_pcx_data_pa_buf1, width: 124
  wire :spc4_pcx_req_pq, width: 5
  wire :spc4_pcx_req_pq_buf, width: 5
  wire :spc4_pcx_req_pq_buf1, width: 5
  wire :spc5_ctu_mbistdone
  wire :spc5_ctu_mbistdone_buf2
  wire :spc5_ctu_mbisterr
  wire :spc5_ctu_mbisterr_buf2
  wire :spc5_ctu_sscan_out
  wire :spc5_efc_dfuse_data
  wire :spc5_efc_ifuse_data
  wire :spc5_pcx_atom_pq
  wire :spc5_pcx_atom_pq_buf
  wire :spc5_pcx_atom_pq_buf1
  wire :spc5_pcx_data_pa, width: 124
  wire :spc5_pcx_data_pa_buf, width: 124
  wire :spc5_pcx_data_pa_buf1, width: 124
  wire :spc5_pcx_req_pq, width: 5
  wire :spc5_pcx_req_pq_buf, width: 5
  wire :spc5_pcx_req_pq_buf1, width: 5
  wire :spc6_ctu_mbistdone
  wire :spc6_ctu_mbistdone_buf2
  wire :spc6_ctu_mbisterr
  wire :spc6_ctu_mbisterr_buf2
  wire :spc6_ctu_sscan_out
  wire :spc6_efc_dfuse_data
  wire :spc6_efc_ifuse_data
  wire :spc6_pcx_atom_pq
  wire :spc6_pcx_atom_pq_buf
  wire :spc6_pcx_atom_pq_buf1
  wire :spc6_pcx_data_pa, width: 124
  wire :spc6_pcx_data_pa_buf, width: 124
  wire :spc6_pcx_data_pa_buf1, width: 124
  wire :spc6_pcx_req_pq, width: 5
  wire :spc6_pcx_req_pq_buf, width: 5
  wire :spc6_pcx_req_pq_buf1, width: 5
  wire :spc7_ctu_mbistdone
  wire :spc7_ctu_mbistdone_buf2
  wire :spc7_ctu_mbisterr
  wire :spc7_ctu_mbisterr_buf2
  wire :spc7_ctu_sscan_out
  wire :spc7_efc_dfuse_data
  wire :spc7_efc_ifuse_data
  wire :spc7_pcx_atom_pq
  wire :spc7_pcx_atom_pq_buf
  wire :spc7_pcx_atom_pq_buf1
  wire :spc7_pcx_data_pa, width: 124
  wire :spc7_pcx_data_pa_buf, width: 124
  wire :spc7_pcx_data_pa_buf1, width: 124
  wire :spc7_pcx_req_pq, width: 5
  wire :spc7_pcx_req_pq_buf, width: 5
  wire :spc7_pcx_req_pq_buf1, width: 5
  wire :tap_iob_data, width: 8
  wire :tap_iob_stall
  wire :tap_iob_vld
  wire :ddr0_afo, width: 144
  wire :ddr1_afo, width: 144
  wire :ddr2_afo, width: 144
  wire :ddr3_afo, width: 144
  wire :ddr0_sin, width: 144
  wire :ddr1_sin, width: 144
  wire :ddr2_sin, width: 144
  wire :ddr3_sin, width: 144
  wire :jbusr_sin, width: 57
  wire :jbusl_sin, width: 71
  wire :dbg_sin, width: 71
  wire :dbg_from_core_unused, width: 71
  wire :ddr0_sot, width: 144
  wire :ddr1_sot, width: 144
  wire :ddr2_sot, width: 144
  wire :ddr3_sot, width: 144
  wire :jbusr_sot, width: 57
  wire :jbusl_sot, width: 71
  wire :dbg_sot, width: 71
  wire :ddr0_afi, width: 144
  wire :ddr1_afi, width: 144
  wire :ddr2_afi, width: 144
  wire :ddr3_afi, width: 144
  wire :io_dram0_data_in_buf0, width: 256
  wire :io_dram0_ecc_in_buf0, width: 32
  wire :io_dram0_data_in_buf2, width: 256
  wire :io_dram0_ecc_in_buf2, width: 32
  wire :io_dram0_data_in_buf1, width: 256
  wire :io_dram0_ecc_in_buf1, width: 32
  wire :io_dram1_data_in_buf0, width: 256
  wire :io_dram1_ecc_in_buf0, width: 32
  wire :io_dram1_data_in_buf2, width: 256
  wire :io_dram1_ecc_in_buf2, width: 32
  wire :io_dram1_data_in_buf1, width: 256
  wire :io_dram1_ecc_in_buf1, width: 32
  wire :io_dram2_data_in_buf0, width: 256
  wire :io_dram2_ecc_in_buf0, width: 32
  wire :io_dram2_data_in_buf2, width: 256
  wire :io_dram2_ecc_in_buf2, width: 32
  wire :io_dram2_data_in_buf1, width: 256
  wire :io_dram2_ecc_in_buf1, width: 32
  wire :io_dram3_data_in_buf0, width: 256
  wire :io_dram3_ecc_in_buf0, width: 32
  wire :io_dram3_data_in_buf2, width: 256
  wire :io_dram3_ecc_in_buf2, width: 32
  wire :io_dram3_data_in_buf1, width: 256
  wire :io_dram3_ecc_in_buf1, width: 32
  wire :dram0_io_ptr_clk_inv_buf0, width: 5
  wire :dram0_io_addr_buf0, width: 15
  wire :dram0_io_data_out_buf0, width: 288
  wire :dram0_io_cs_l_buf0, width: 4
  wire :dram0_io_bank_buf0, width: 3
  wire :dram0_io_ptr_clk_inv_buf1, width: 5
  wire :dram0_io_addr_buf1, width: 15
  wire :dram0_io_data_out_buf1, width: 288
  wire :dram0_io_cs_l_buf1, width: 4
  wire :dram0_io_bank_buf1, width: 3
  wire :dram0_io_ptr_clk_inv_buf2, width: 5
  wire :dram0_io_addr_buf2, width: 15
  wire :dram0_io_data_out_buf2, width: 288
  wire :dram0_io_cs_l_buf2, width: 4
  wire :dram0_io_bank_buf2, width: 3
  wire :dram1_io_ptr_clk_inv_buf0, width: 5
  wire :dram1_io_addr_buf0, width: 15
  wire :dram1_io_data_out_buf0, width: 288
  wire :dram1_io_cs_l_buf0, width: 4
  wire :dram1_io_bank_buf0, width: 3
  wire :dram1_io_ptr_clk_inv_buf1, width: 5
  wire :dram1_io_addr_buf1, width: 15
  wire :dram1_io_data_out_buf1, width: 288
  wire :dram1_io_cs_l_buf1, width: 4
  wire :dram1_io_bank_buf1, width: 3
  wire :dram1_io_ptr_clk_inv_buf2, width: 5
  wire :dram1_io_addr_buf2, width: 15
  wire :dram1_io_data_out_buf2, width: 288
  wire :dram1_io_cs_l_buf2, width: 4
  wire :dram1_io_bank_buf2, width: 3
  wire :dram2_io_ptr_clk_inv_buf0, width: 5
  wire :dram2_io_addr_buf0, width: 15
  wire :dram2_io_data_out_buf0, width: 288
  wire :dram2_io_cs_l_buf0, width: 4
  wire :dram2_io_bank_buf0, width: 3
  wire :dram2_io_ptr_clk_inv_buf1, width: 5
  wire :dram2_io_addr_buf1, width: 15
  wire :dram2_io_data_out_buf1, width: 288
  wire :dram2_io_cs_l_buf1, width: 4
  wire :dram2_io_bank_buf1, width: 3
  wire :dram2_io_ptr_clk_inv_buf2, width: 5
  wire :dram2_io_addr_buf2, width: 15
  wire :dram2_io_data_out_buf2, width: 288
  wire :dram2_io_cs_l_buf2, width: 4
  wire :dram2_io_bank_buf2, width: 3
  wire :dram3_io_ptr_clk_inv_buf0, width: 5
  wire :dram3_io_addr_buf0, width: 15
  wire :dram3_io_data_out_buf0, width: 288
  wire :dram3_io_cs_l_buf0, width: 4
  wire :dram3_io_bank_buf0, width: 3
  wire :dram3_io_ptr_clk_inv_buf1, width: 5
  wire :dram3_io_addr_buf1, width: 15
  wire :dram3_io_data_out_buf1, width: 288
  wire :dram3_io_cs_l_buf1, width: 4
  wire :dram3_io_bank_buf1, width: 3
  wire :dram3_io_ptr_clk_inv_buf2, width: 5
  wire :dram3_io_addr_buf2, width: 15
  wire :dram3_io_data_out_buf2, width: 288
  wire :dram3_io_cs_l_buf2, width: 4
  wire :dram3_io_bank_buf2, width: 3
  wire :dbg_to_core_unused, width: 71
  wire :ctu_top_rptr_unused, width: 20
  wire :ctu_top_rptr2_unused, width: 20
  wire :ctu_bottom_rptr_unused, width: 20
  wire :ctu_bottom_rptr2_unused, width: 20
  wire :unused_sctag_pcx_rptr_0i, width: 37
  wire :unused_sctag_pcx_rptr_0, width: 37
  wire :unused_sctag_pcx_rptr_1i, width: 37
  wire :unused_sctag_pcx_rptr_1, width: 37
  wire :unused_sctag_pcx_rptr_2i, width: 37
  wire :unused_sctag_pcx_rptr_2, width: 37
  wire :unused_sctag_pcx_rptr_3i, width: 37
  wire :unused_sctag_pcx_rptr_3, width: 37
  wire :pcx_sctag0_data_px2_buf, width: 124
  wire :pcx_sctag1_data_px2_buf, width: 124
  wire :pcx_sctag2_data_px2_buf, width: 124
  wire :pcx_sctag3_data_px2_buf, width: 124
  wire :sctag0_pcx_stall_pq_buf
  wire :sctag1_pcx_stall_pq_buf
  wire :sctag2_pcx_stall_pq_buf
  wire :sctag3_pcx_stall_pq_buf
  wire :pcx_sctag0_data_rdy_px1_buf
  wire :pcx_sctag1_data_rdy_px1_buf
  wire :pcx_sctag2_data_rdy_px1_buf
  wire :pcx_sctag3_data_rdy_px1_buf
  wire :pcx_sctag0_atm_px1_buf
  wire :pcx_sctag1_atm_px1_buf
  wire :pcx_sctag2_atm_px1_buf
  wire :pcx_sctag3_atm_px1_buf
  wire :unused_sctag_cpx_rptr_0i, width: 2
  wire :unused_sctag_cpx_rptr_0, width: 2
  wire :unused_sctag_cpx_rptr_1i, width: 2
  wire :unused_sctag_cpx_rptr_1, width: 2
  wire :unused_sctag_cpx_rptr_2i, width: 2
  wire :unused_sctag_cpx_rptr_2, width: 2
  wire :unused_sctag_cpx_rptr_3i, width: 2
  wire :unused_sctag_cpx_rptr_3, width: 2
  wire :cpx_sctag0_grant_cx_buf, width: 8
  wire :cpx_sctag1_grant_cx_buf, width: 8
  wire :cpx_sctag2_grant_cx_buf, width: 8
  wire :cpx_sctag3_grant_cx_buf, width: 8
  wire :sctag0_cpx_req_cq_buf, width: 8
  wire :sctag1_cpx_req_cq_buf, width: 8
  wire :sctag2_cpx_req_cq_buf, width: 8
  wire :sctag3_cpx_req_cq_buf, width: 8
  wire :sctag0_cpx_atom_cq_buf
  wire :sctag1_cpx_atom_cq_buf
  wire :sctag2_cpx_atom_cq_buf
  wire :sctag3_cpx_atom_cq_buf
  wire :sctag0_cpx_data_ca_buf, width: 145
  wire :sctag1_cpx_data_ca_buf, width: 145
  wire :sctag2_cpx_data_ca_buf, width: 145
  wire :sctag3_cpx_data_ca_buf, width: 145
  wire :cpx_iob_grant_cx2_buf, width: 8
  wire :pcx_iob_data_px2_buf, width: 124
  wire :pcx_iob_data_rdy_px2_buf
  wire :unused_ccx_iob_rptri, width: 3
  wire :unused_ccx_iob_rptr, width: 3
  wire :iob_cpx_data_ca_buf, width: 145
  wire :iob_cpx_req_cq_buf, width: 8
  wire :iob_pcx_stall_pq_buf
  wire :unused_iob_ccx_rptr_bufi, width: 10
  wire :unused_iob_ccx_rptr_buf, width: 10
  wire :iob_jbi_dbg_hi_data_buf, width: 48
  wire :iob_jbi_dbg_lo_data_buf, width: 48
  wire :iob_jbi_pio_data_buf, width: 64
  wire :iob_jbi_spi_data_buf, width: 4
  wire :jbi_iob_mondo_data_buf, width: 8
  wire :jbi_iob_mondo_vld_buf
  wire :jbi_iob_pio_data_buf, width: 16
  wire :jbi_iob_pio_stall_buf
  wire :jbi_iob_pio_vld_buf
  wire :jbi_iob_spi_data_buf, width: 4
  wire :jbi_iob_spi_stall_buf
  wire :jbi_iob_spi_vld_buf
  wire :iob_jbi_dbg_hi_vld_buf
  wire :iob_jbi_dbg_lo_vld_buf
  wire :iob_jbi_mondo_ack_buf
  wire :iob_jbi_mondo_nack_buf
  wire :iob_jbi_pio_stall_buf
  wire :iob_jbi_pio_vld_buf
  wire :iob_jbi_spi_stall_buf
  wire :iob_jbi_spi_vld_buf
  wire :unused_iob_jbi_rptr_1i, width: 95
  wire :unused_iob_jbi_rptr_1, width: 95
  wire :sctag0_ctu_mbistdone_buf
  wire :sctag0_ctu_mbisterr_buf
  wire :sctag2_ctu_mbistdone_buf
  wire :sctag2_ctu_mbisterr_buf
  wire :spc0_ctu_mbistdone_buf
  wire :spc0_ctu_mbisterr_buf
  wire :spc2_ctu_mbistdone_buf
  wire :spc2_ctu_mbisterr_buf
  wire :spc4_ctu_mbistdone_buf
  wire :spc4_ctu_mbisterr_buf
  wire :spc6_ctu_mbistdone_buf
  wire :spc6_ctu_mbisterr_buf
  wire :sctag0_ctu_tr_buf
  wire :sctag2_ctu_tr_buf
  wire :ctu_sctag0_mbisten_buf
  wire :ctu_sctag2_mbisten_buf
  wire :ctu_spc0_mbisten_buf
  wire :ctu_spc2_mbisten_buf
  wire :ctu_spc4_mbisten_buf
  wire :ctu_spc6_mbisten_buf
  wire :sctag1_ctu_mbistdone_buf
  wire :sctag1_ctu_mbisterr_buf
  wire :sctag3_ctu_mbistdone_buf
  wire :sctag3_ctu_mbisterr_buf
  wire :spc1_ctu_mbistdone_buf
  wire :spc1_ctu_mbisterr_buf
  wire :spc3_ctu_mbistdone_buf
  wire :spc3_ctu_mbisterr_buf
  wire :spc5_ctu_mbistdone_buf
  wire :spc5_ctu_mbisterr_buf
  wire :spc7_ctu_mbistdone_buf
  wire :spc7_ctu_mbisterr_buf
  wire :sctag1_ctu_tr_buf
  wire :sctag3_ctu_tr_buf
  wire :ctu_sctag1_mbisten_buf
  wire :ctu_sctag3_mbisten_buf
  wire :ctu_spc1_mbisten_buf
  wire :ctu_spc3_mbisten_buf
  wire :ctu_spc5_mbisten_buf
  wire :ctu_spc7_mbisten_buf
  wire :rptrs_xc6_so
  wire :rptrs_xc7_so
  wire :rptrs_xc4_so
  wire :rptrs_xc5_so
  wire :rptrs_xc1_so
  wire :rptrs_xc0_so
  wire :rptrs_xb3_so
  wire :rptrs_xb2_so
  wire :rptrs_xb1_so
  wire :rptrs_xa1_so
  wire :rptrs_xa0_so
  wire :dram0_io_cas_l_buf0
  wire :dram0_io_channel_disabled_buf0
  wire :dram0_io_cke_buf0
  wire :dram0_io_clk_enable_buf0
  wire :dram0_io_drive_data_buf0
  wire :dram0_io_drive_enable_buf0
  wire :dram0_io_pad_clk_inv_buf0
  wire :dram0_io_pad_enable_buf0
  wire :dram0_io_ras_l_buf0
  wire :dram0_io_write_en_l_buf0
  wire :io_dram0_data_valid_buf1
  wire :dram0_io_cas_l_buf1
  wire :dram0_io_channel_disabled_buf1
  wire :dram0_io_cke_buf1
  wire :dram0_io_clk_enable_buf1
  wire :dram0_io_drive_data_buf1
  wire :dram0_io_drive_enable_buf1
  wire :dram0_io_pad_clk_inv_buf1
  wire :dram0_io_pad_enable_buf1
  wire :dram0_io_ras_l_buf1
  wire :dram0_io_write_en_l_buf1
  wire :io_dram0_data_valid_buf2
  wire :dram1_io_cas_l_buf0
  wire :dram1_io_channel_disabled_buf0
  wire :dram1_io_cke_buf0
  wire :dram1_io_clk_enable_buf0
  wire :dram1_io_drive_data_buf0
  wire :dram1_io_drive_enable_buf0
  wire :dram1_io_pad_clk_inv_buf0
  wire :dram1_io_pad_enable_buf0
  wire :dram1_io_ras_l_buf0
  wire :dram1_io_write_en_l_buf0
  wire :io_dram1_data_valid_buf1
  wire :dram1_io_cas_l_buf1
  wire :dram1_io_channel_disabled_buf1
  wire :dram1_io_cke_buf1
  wire :dram1_io_clk_enable_buf1
  wire :dram1_io_drive_data_buf1
  wire :dram1_io_drive_enable_buf1
  wire :dram1_io_pad_clk_inv_buf1
  wire :dram1_io_pad_enable_buf1
  wire :dram1_io_ras_l_buf1
  wire :dram1_io_write_en_l_buf1
  wire :io_dram1_data_valid_buf2
  wire :dram2_io_cas_l_buf0
  wire :dram2_io_channel_disabled_buf0
  wire :dram2_io_cke_buf0
  wire :dram2_io_clk_enable_buf0
  wire :dram2_io_drive_data_buf0
  wire :dram2_io_drive_enable_buf0
  wire :dram2_io_pad_clk_inv_buf0
  wire :dram2_io_pad_enable_buf0
  wire :dram2_io_ras_l_buf0
  wire :dram2_io_write_en_l_buf0
  wire :io_dram2_data_valid_buf1
  wire :dram2_io_cas_l_buf1
  wire :dram2_io_channel_disabled_buf1
  wire :dram2_io_cke_buf1
  wire :dram2_io_clk_enable_buf1
  wire :dram2_io_drive_data_buf1
  wire :dram2_io_drive_enable_buf1
  wire :dram2_io_pad_clk_inv_buf1
  wire :dram2_io_pad_enable_buf1
  wire :dram2_io_ras_l_buf1
  wire :dram2_io_write_en_l_buf1
  wire :io_dram2_data_valid_buf2
  wire :dram3_io_cas_l_buf0
  wire :dram3_io_channel_disabled_buf0
  wire :dram3_io_cke_buf0
  wire :dram3_io_clk_enable_buf0
  wire :dram3_io_drive_data_buf0
  wire :dram3_io_drive_enable_buf0
  wire :dram3_io_pad_clk_inv_buf0
  wire :dram3_io_pad_enable_buf0
  wire :dram3_io_ras_l_buf0
  wire :dram3_io_write_en_l_buf0
  wire :io_dram3_data_valid_buf1
  wire :dram3_io_cas_l_buf1
  wire :dram3_io_channel_disabled_buf1
  wire :dram3_io_cke_buf1
  wire :dram3_io_clk_enable_buf1
  wire :dram3_io_drive_data_buf1
  wire :dram3_io_drive_enable_buf1
  wire :dram3_io_pad_clk_inv_buf1
  wire :dram3_io_pad_enable_buf1
  wire :dram3_io_ras_l_buf1
  wire :dram3_io_write_en_l_buf1
  wire :io_dram3_data_valid_buf2
  wire :pad_diode0_b
  wire :pad_diode0_c
  wire :pad_diode0_e
  wire :pad_diode1_b
  wire :pad_diode1_c
  wire :pad_diode1_e
  wire :ctu_tap_iob_data, width: 8
  wire :ctu_ctu_spc_sscan_tid, width: 4
  wire :ctu_ctu_spc_const_maskid, width: 8
  wire :ctu_ctu_iob_resetstat, width: 3
  wire :ctu_ctu_io_tsr_testio, width: 2
  wire :ctu_ctu_io_clkobs, width: 2
  wire :ctu_ctu_efc_rowaddr, width: 7
  wire :ctu_ctu_efc_read_mode, width: 3
  wire :ctu_ctu_efc_coladdr, width: 5
  wire :ctu_ctu_dll3_byp_val, width: 5
  wire :ctu_ctu_dll2_byp_val, width: 5
  wire :ctu_ctu_dll1_byp_val, width: 5
  wire :ctu_ctu_dll0_byp_val, width: 5
  wire :ctu_ctu_ddr3_dll_delayctr, width: 3
  wire :ctu_ctu_ddr2_dll_delayctr, width: 3
  wire :ctu_ctu_ddr1_dll_delayctr, width: 3
  wire :ctu_ctu_ddr0_dll_delayctr, width: 3
  wire :ctu_clsp_iob_data, width: 4
  wire :ctu_afo_tsr_dout, width: 8
  wire :ctu_afo_rt_data_out, width: 32
  wire :ctu_sctag2_ctu_serial_scan_in
  wire :ctu_jbus_gclk_cts
  wire :ctu_jbus_gclk
  wire :ctu_dram_gclk_cts
  wire :ctu_cmp_gclk_cts
  wire :ctu_cmp_gclk
  wire :ctu_top_rptr_l2_dbgbus_out, width: 40
  wire :ctu_top_rptr_dbgbus_b0, width: 41
  wire :ctu_top_rptr_dbgbus_b1, width: 41
  wire :ctu_top_rptr2_l2_dbgbus_out, width: 40
  wire :ctu_top_rptr2_dbgbus_b0, width: 41
  wire :ctu_top_rptr2_dbgbus_b1, width: 41
  wire :ctu_bottom_rptr_l2_dbgbus_out, width: 40
  wire :ctu_bottom_rptr_dbgbus_b0, width: 41
  wire :ctu_bottom_rptr_dbgbus_b1, width: 41
  wire :ctu_bottom_rptr2_l2_dbgbus_out, width: 40
  wire :ctu_bottom_rptr2_dbgbus_b0, width: 41
  wire :ctu_bottom_rptr2_dbgbus_b1, width: 41
  wire :bw_clk_gl_gclk_jbus_c0_r, width: 8
  wire :bw_clk_gl_gclk_cmp_c3_r, width: 8
  wire :bw_clk_gl_gclk_ddr_c3_r, width: 8
  wire :bw_clk_gl_gclk_jbus_c2_r, width: 8
  wire :bw_clk_gl_gclk_cmp_c2_r, width: 8
  wire :bw_clk_gl_gclk_ddr_c2_r, width: 8
  wire :bw_clk_gl_gclk_jbus_c1_r, width: 8
  wire :bw_clk_gl_gclk_cmp_c1_r, width: 8
  wire :bw_clk_gl_gclk_ddr_c1_r, width: 8
  wire :bw_clk_gl_gclk_cmp_c0_r, width: 8
  wire :bw_clk_gl_gclk_jbus_c3_r, width: 8
  wire :bw_clk_gl_gclk_ddr_c0_r, width: 8
  wire :flop_rptrs_sd, width: 14
  wire :flop_rptrs_so, width: 14
  wire :flop_rptrs_gclk_a0
  wire :flop_rptrs_gclk_a1
  wire :flop_rptrs_gclk_b0
  wire :flop_rptrs_gclk_b1
  wire :flop_rptrs_gclk_b2
  wire :flop_rptrs_gclk_b3
  wire :flop_rptrs_gclk_c0
  wire :flop_rptrs_gclk_c1
  wire :flop_rptrs_gclk_c2
  wire :flop_rptrs_gclk_c3
  wire :flop_rptrs_gclk_c4
  wire :flop_rptrs_gclk_c5
  wire :flop_rptrs_gclk_c6
  wire :flop_rptrs_gclk_c7
  wire :efc_efc_ctu_scanout
  wire :efc_jbus_gclk
  wire :iobdg_iob_jbi_dbg_lo_data, width: 48
  wire :iobdg_iob_jbi_dbg_hi_data, width: 48
  wire :iobdg_iob_io_dbg_data, width: 40
  wire :iobdg_iob_io_dbg_ck_p, width: 3
  wire :iobdg_iob_io_dbg_ck_n, width: 3
  wire :iobdg_iob_ctu_coreavail, width: 8
  wire :iobdg_iob_cpx_req_cq, width: 8
  wire :iobdg_iob_cpx_data_ca, width: 145
  wire :iobdg_iob_clk_data, width: 4
  wire :iobdg_iob_dram02_data, width: 4
  wire :iobdg_iob_dram13_data, width: 4
  wire :iobdg_iob_jbi_pio_data, width: 64
  wire :iobdg_iob_jbi_spi_data, width: 4
  wire :iobdg_iob_tap_data, width: 8
  wire :iobdg_iob_scanout
  wire :iobdg_jbus_gclk
  wire :iobdg_cmp_gclk
  wire :iobdg_iob_scanin
  wire :jbi_jbi_ddr3_scanout18
  wire :jbi_jbi_sctag0_req, width: 32
  wire :jbi_jbi_scbuf0_ecc, width: 7
  wire :jbi_jbi_sctag1_req, width: 32
  wire :jbi_jbi_scbuf1_ecc, width: 7
  wire :jbi_jbi_sctag2_req, width: 32
  wire :jbi_jbi_scbuf2_ecc, width: 7
  wire :jbi_jbi_sctag3_req, width: 32
  wire :jbi_jbi_scbuf3_ecc, width: 7
  wire :jbi_jbi_iob_pio_data, width: 16
  wire :jbi_jbi_iob_mondo_data, width: 8
  wire :jbi_jbi_iob_spi_data, width: 4
  wire :jbi_jbi_io_j_adtype, width: 8
  wire :jbi_jbi_io_j_ad, width: 128
  wire :jbi_jbi_io_j_ad_en, width: 4
  wire :jbi_jbi_io_j_pack0, width: 3
  wire :jbi_jbi_io_j_pack1, width: 3
  wire :jbi_jbi_io_j_adp, width: 4
  wire :jbi_jbi_io_config_dtl, width: 2
  wire :jbi_cmp_gclk
  wire :jbi_jbus_gclk
  wire :jbi_jbusr_jbi_si
  wire :sparc0_retire_valid
  wire :sparc0_retire_strand, width: 2
  wire :sparc0_retire_pc, width: 48
  wire :sparc0_retire_pa, width: 40
  wire :sparc0_spc_pcx_req_pq, width: 5
  wire :sparc0_spc_pcx_data_pa, width: 124
  wire :sparc0_spc_scanout0
  wire :sparc0_spc_scanout1
  wire :sparc0_const_cpuid, width: 4
  wire :sparc0_spc_scanin0
  wire :sparc0_spc_scanin1
  wire :sparc0_gclk
  wire :sparc1_retire_valid
  wire :sparc1_retire_strand, width: 2
  wire :sparc1_retire_pc, width: 48
  wire :sparc1_retire_pa, width: 40
  wire :sparc1_spc_pcx_req_pq, width: 5
  wire :sparc1_spc_pcx_data_pa, width: 124
  wire :sparc1_spc_scanout0
  wire :sparc1_spc_scanout1
  wire :sparc1_const_cpuid, width: 4
  wire :sparc1_spc_scanin0
  wire :sparc1_spc_scanin1
  wire :sparc1_gclk
  wire :sparc2_retire_valid
  wire :sparc2_retire_strand, width: 2
  wire :sparc2_retire_pc, width: 48
  wire :sparc2_retire_pa, width: 40
  wire :sparc2_spc_pcx_req_pq, width: 5
  wire :sparc2_spc_pcx_data_pa, width: 124
  wire :sparc2_spc_scanout0
  wire :sparc2_spc_scanout1
  wire :sparc2_const_cpuid, width: 4
  wire :sparc2_spc_scanin0
  wire :sparc2_spc_scanin1
  wire :sparc2_gclk
  wire :sparc3_retire_valid
  wire :sparc3_retire_strand, width: 2
  wire :sparc3_retire_pc, width: 48
  wire :sparc3_retire_pa, width: 40
  wire :sparc3_spc_pcx_req_pq, width: 5
  wire :sparc3_spc_pcx_data_pa, width: 124
  wire :sparc3_spc_scanout0
  wire :sparc3_spc_scanout1
  wire :sparc3_const_cpuid, width: 4
  wire :sparc3_spc_scanin0
  wire :sparc3_spc_scanin1
  wire :sparc3_gclk
  wire :sparc4_retire_valid
  wire :sparc4_retire_strand, width: 2
  wire :sparc4_retire_pc, width: 48
  wire :sparc4_retire_pa, width: 40
  wire :sparc4_spc_pcx_req_pq, width: 5
  wire :sparc4_spc_pcx_data_pa, width: 124
  wire :sparc4_spc_scanout0
  wire :sparc4_spc_scanout1
  wire :sparc4_const_cpuid, width: 4
  wire :sparc4_spc_scanin0
  wire :sparc4_spc_scanin1
  wire :sparc4_gclk
  wire :sparc5_retire_valid
  wire :sparc5_retire_strand, width: 2
  wire :sparc5_retire_pc, width: 48
  wire :sparc5_retire_pa, width: 40
  wire :sparc5_spc_pcx_req_pq, width: 5
  wire :sparc5_spc_pcx_data_pa, width: 124
  wire :sparc5_spc_scanout0
  wire :sparc5_spc_scanout1
  wire :sparc5_const_cpuid, width: 4
  wire :sparc5_spc_scanin0
  wire :sparc5_spc_scanin1
  wire :sparc5_gclk
  wire :sparc6_retire_valid
  wire :sparc6_retire_strand, width: 2
  wire :sparc6_retire_pc, width: 48
  wire :sparc6_retire_pa, width: 40
  wire :sparc6_spc_pcx_req_pq, width: 5
  wire :sparc6_spc_pcx_data_pa, width: 124
  wire :sparc6_spc_scanout0
  wire :sparc6_spc_scanout1
  wire :sparc6_const_cpuid, width: 4
  wire :sparc6_spc_scanin0
  wire :sparc6_spc_scanin1
  wire :sparc6_gclk
  wire :sparc7_retire_valid
  wire :sparc7_retire_strand, width: 2
  wire :sparc7_retire_pc, width: 48
  wire :sparc7_retire_pa, width: 40
  wire :sparc7_spc_pcx_req_pq, width: 5
  wire :sparc7_spc_pcx_data_pa, width: 124
  wire :sparc7_spc_scanout0
  wire :sparc7_spc_scanout1
  wire :sparc7_const_cpuid, width: 4
  wire :sparc7_spc_scanin0
  wire :sparc7_spc_scanin1
  wire :sparc7_gclk
  wire :fpu_gclk
  wire :fpu_fp_cpx_req_cq, width: 8
  wire :fpu_fp_cpx_data_ca, width: 145
  wire :ccx_clock_disagree
  wire :ccx_pcx_spc7_grant_px, width: 5
  wire :ccx_pcx_spc6_grant_px, width: 5
  wire :ccx_pcx_spc5_grant_px, width: 5
  wire :ccx_pcx_spc4_grant_px, width: 5
  wire :ccx_pcx_spc3_grant_px, width: 5
  wire :ccx_pcx_spc2_grant_px, width: 5
  wire :ccx_pcx_spc1_grant_px, width: 5
  wire :ccx_pcx_spc0_grant_px, width: 5
  wire :ccx_pcx_sctag3_data_px2, width: 124
  wire :ccx_pcx_sctag2_data_px2, width: 124
  wire :ccx_pcx_sctag1_data_px2, width: 124
  wire :ccx_pcx_sctag0_data_px2, width: 124
  wire :ccx_pcx_iob_data_px2, width: 124
  wire :ccx_pcx_fp_data_px2, width: 124
  wire :ccx_cpx_spc7_data_cx2, width: 145
  wire :ccx_cpx_spc6_data_cx2, width: 145
  wire :ccx_cpx_spc5_data_cx2, width: 145
  wire :ccx_cpx_spc4_data_cx2, width: 145
  wire :ccx_cpx_spc3_data_cx2, width: 145
  wire :ccx_cpx_spc2_data_cx2, width: 145
  wire :ccx_cpx_spc1_data_cx2, width: 145
  wire :ccx_cpx_spc0_data_cx2, width: 145
  wire :ccx_cpx_sctag3_grant_cx, width: 8
  wire :ccx_cpx_sctag2_grant_cx, width: 8
  wire :ccx_cpx_sctag1_grant_cx, width: 8
  wire :ccx_cpx_sctag0_grant_cx, width: 8
  wire :ccx_cpx_iob_grant_cx2, width: 8
  wire :ccx_ccx_scanout1
  wire :ccx_ccx_scanout0
  wire :ccx_gclk, width: 2
  wire :ccx_ccx_scanin1
  wire :ccx_ccx_scanin0
  wire :sctag_pcx_rptr_0_sig_buf, width: 164
  wire :sctag_pcx_rptr_0_sig, width: 164
  wire :sctag_pcx_rptr_1_sig_buf, width: 164
  wire :sctag_pcx_rptr_1_sig, width: 164
  wire :sctag_pcx_rptr_2_sig_buf, width: 164
  wire :sctag_pcx_rptr_2_sig, width: 164
  wire :sctag_pcx_rptr_3_sig_buf, width: 164
  wire :sctag_pcx_rptr_3_sig, width: 164
  wire :sctag_cpx_rptr_0_sig_buf, width: 164
  wire :sctag_cpx_rptr_0_sig, width: 164
  wire :sctag_cpx_rptr_1_sig_buf, width: 164
  wire :sctag_cpx_rptr_1_sig, width: 164
  wire :sctag_cpx_rptr_2_sig_buf, width: 164
  wire :sctag_cpx_rptr_2_sig, width: 164
  wire :sctag_cpx_rptr_3_sig_buf, width: 164
  wire :sctag_cpx_rptr_3_sig, width: 164
  wire :ccx_iob_rptr_sig_buf, width: 136
  wire :ccx_iob_rptr_sig, width: 136
  wire :iob_ccx_rptr_sig_buf, width: 164
  wire :iob_ccx_rptr_sig, width: 164
  wire :iob_jbi_rptr_0_sig_buf, width: 164
  wire :iob_jbi_rptr_0_sig, width: 164
  wire :iob_jbi_rptr_1_sig_buf, width: 136
  wire :iob_jbi_rptr_1_sig, width: 136
  wire :dram02_physical_dram_queue_empty
  wire :dram02_dram_io_addr0, width: 15
  wire :dram02_dram_io_addr1, width: 15
  wire :dram02_dram_io_bank0, width: 3
  wire :dram02_dram_io_bank1, width: 3
  wire :dram02_dram_io_cs0_l, width: 4
  wire :dram02_dram_io_cs1_l, width: 4
  wire :dram02_dram_io_data0_out, width: 288
  wire :dram02_dram_io_data1_out, width: 288
  wire :dram02_dram_io_ptr_clk_inv0, width: 5
  wire :dram02_dram_io_ptr_clk_inv1, width: 5
  wire :dram02_ucb_iob_data, width: 4
  wire :dram02_dram_sctag0_chunk_id_r0, width: 2
  wire :dram02_dram_sctag0_rd_req_id_r0, width: 3
  wire :dram02_dram_sctag1_chunk_id_r0, width: 2
  wire :dram02_dram_sctag1_rd_req_id_r0, width: 3
  wire :dram02_dram_scbuf0_data_r2, width: 128
  wire :dram02_dram_scbuf0_ecc_r2, width: 28
  wire :dram02_dram_scbuf1_data_r2, width: 128
  wire :dram02_dram_scbuf1_ecc_r2, width: 28
  wire :dram02_dram_pt_ucb_data, width: 17
  wire :dram02_dram_so
  wire :dram02_dram_si
  wire :dram02_jbus_gclk
  wire :dram02_dram_gclk
  wire :dram02_cmp_gclk
  wire :dram13_physical_dram_queue_empty
  wire :dram13_dram_io_addr0, width: 15
  wire :dram13_dram_io_addr1, width: 15
  wire :dram13_dram_io_bank0, width: 3
  wire :dram13_dram_io_bank1, width: 3
  wire :dram13_dram_io_cs0_l, width: 4
  wire :dram13_dram_io_cs1_l, width: 4
  wire :dram13_dram_io_data0_out, width: 288
  wire :dram13_dram_io_data1_out, width: 288
  wire :dram13_dram_io_ptr_clk_inv0, width: 5
  wire :dram13_dram_io_ptr_clk_inv1, width: 5
  wire :dram13_ucb_iob_data, width: 4
  wire :dram13_dram_sctag0_chunk_id_r0, width: 2
  wire :dram13_dram_sctag0_rd_req_id_r0, width: 3
  wire :dram13_dram_sctag1_chunk_id_r0, width: 2
  wire :dram13_dram_sctag1_rd_req_id_r0, width: 3
  wire :dram13_dram_scbuf0_data_r2, width: 128
  wire :dram13_dram_scbuf0_ecc_r2, width: 28
  wire :dram13_dram_scbuf1_data_r2, width: 128
  wire :dram13_dram_scbuf1_ecc_r2, width: 28
  wire :dram13_dram_pt_ucb_data, width: 17
  wire :dram13_dram_so
  wire :dram13_dram_si
  wire :dram13_jbus_gclk
  wire :dram13_dram_gclk
  wire :dram13_cmp_gclk
  wire :scbuf0_scbuf_jbi_data, width: 32
  wire :scbuf0_scbuf_scdata_fbdecc_c4, width: 624
  wire :scbuf0_scbuf_dram_wr_data_r5, width: 64
  wire :scbuf0_cmp_gclk
  wire :scbuf0_si
  wire :scbuf1_scbuf_jbi_data, width: 32
  wire :scbuf1_scbuf_scdata_fbdecc_c4, width: 624
  wire :scbuf1_scbuf_dram_wr_data_r5, width: 64
  wire :scbuf1_cmp_gclk
  wire :scbuf1_si
  wire :scbuf2_scbuf_jbi_data, width: 32
  wire :scbuf2_scbuf_scdata_fbdecc_c4, width: 624
  wire :scbuf2_scbuf_dram_wr_data_r5, width: 64
  wire :scbuf2_cmp_gclk
  wire :scbuf2_si
  wire :scbuf3_scbuf_jbi_data, width: 32
  wire :scbuf3_scbuf_scdata_fbdecc_c4, width: 624
  wire :scbuf3_scbuf_dram_wr_data_r5, width: 64
  wire :scbuf3_cmp_gclk
  wire :scbuf3_si
  wire :scdata0_clock_disagree
  wire :scdata0_scdata_sctag_decc_c6, width: 156
  wire :scdata0_scdata_scbuf_decc_out_c7, width: 624
  wire :scdata0_so
  wire :scdata0_cmp_gclk, width: 2
  wire :scdata1_clock_disagree
  wire :scdata1_scdata_sctag_decc_c6, width: 156
  wire :scdata1_scdata_scbuf_decc_out_c7, width: 624
  wire :scdata1_so
  wire :scdata1_cmp_gclk, width: 2
  wire :scdata2_clock_disagree
  wire :scdata2_scdata_sctag_decc_c6, width: 156
  wire :scdata2_scdata_scbuf_decc_out_c7, width: 624
  wire :scdata2_so
  wire :scdata2_cmp_gclk, width: 2
  wire :scdata3_clock_disagree
  wire :scdata3_scdata_sctag_decc_c6, width: 156
  wire :scdata3_scdata_scbuf_decc_out_c7, width: 624
  wire :scdata3_so
  wire :scdata3_cmp_gclk, width: 2
  wire :sctag0_sctag_cpx_req_cq, width: 8
  wire :sctag0_sctag_cpx_data_ca, width: 145
  wire :sctag0_sctag_scdata_way_sel_c2, width: 12
  wire :sctag0_sctag_scdata_set_c2, width: 10
  wire :sctag0_sctag_scdata_col_offset_c2, width: 4
  wire :sctag0_sctag_scdata_word_en_c2, width: 16
  wire :sctag0_sctag_scdata_stdecc_c2, width: 78
  wire :sctag0_sctag_scbuf_stdecc_c3, width: 78
  wire :sctag0_sctag_scbuf_fbrd_wl_c3, width: 3
  wire :sctag0_sctag_scbuf_fbwr_wen_r2, width: 16
  wire :sctag0_sctag_scbuf_fbwr_wl_r2, width: 3
  wire :sctag0_sctag_scbuf_wbwr_wen_c6, width: 4
  wire :sctag0_sctag_scbuf_wbwr_wl_c6, width: 3
  wire :sctag0_sctag_scbuf_wbrd_wl_r0, width: 3
  wire :sctag0_sctag_scbuf_ev_dword_r0, width: 3
  wire :sctag0_sctag_scbuf_rdma_wren_s2, width: 16
  wire :sctag0_sctag_scbuf_rdma_wrwl_s2, width: 2
  wire :sctag0_sctag_scbuf_rdma_rdwl_r0, width: 2
  wire :sctag0_sctag_scbuf_ctag_c7, width: 15
  wire :sctag0_sctag_scbuf_word_c7, width: 4
  wire :sctag0_sctag_dram_rd_req_id, width: 3
  wire :sctag0_sctag_dram_addr, width: 35
  wire :sctag0_sctag_dbgbus_out, width: 41
  wire :sctag0_sctag_ctu_scanout
  wire :sctag0_cmp_gclk
  wire :sctag0_ctu_sctag_scanin
  wire :sctag0_scdata_sctag_scanout
  wire :sctag1_sctag_cpx_req_cq, width: 8
  wire :sctag1_sctag_cpx_data_ca, width: 145
  wire :sctag1_sctag_scdata_way_sel_c2, width: 12
  wire :sctag1_sctag_scdata_set_c2, width: 10
  wire :sctag1_sctag_scdata_col_offset_c2, width: 4
  wire :sctag1_sctag_scdata_word_en_c2, width: 16
  wire :sctag1_sctag_scdata_stdecc_c2, width: 78
  wire :sctag1_sctag_scbuf_stdecc_c3, width: 78
  wire :sctag1_sctag_scbuf_fbrd_wl_c3, width: 3
  wire :sctag1_sctag_scbuf_fbwr_wen_r2, width: 16
  wire :sctag1_sctag_scbuf_fbwr_wl_r2, width: 3
  wire :sctag1_sctag_scbuf_wbwr_wen_c6, width: 4
  wire :sctag1_sctag_scbuf_wbwr_wl_c6, width: 3
  wire :sctag1_sctag_scbuf_wbrd_wl_r0, width: 3
  wire :sctag1_sctag_scbuf_ev_dword_r0, width: 3
  wire :sctag1_sctag_scbuf_rdma_wren_s2, width: 16
  wire :sctag1_sctag_scbuf_rdma_wrwl_s2, width: 2
  wire :sctag1_sctag_scbuf_rdma_rdwl_r0, width: 2
  wire :sctag1_sctag_scbuf_ctag_c7, width: 15
  wire :sctag1_sctag_scbuf_word_c7, width: 4
  wire :sctag1_sctag_dram_rd_req_id, width: 3
  wire :sctag1_sctag_dram_addr, width: 35
  wire :sctag1_sctag_dbgbus_out, width: 41
  wire :sctag1_sctag_ctu_scanout
  wire :sctag1_cmp_gclk
  wire :sctag1_ctu_sctag_scanin
  wire :sctag1_scdata_sctag_scanout
  wire :sctag2_sctag_cpx_req_cq, width: 8
  wire :sctag2_sctag_cpx_data_ca, width: 145
  wire :sctag2_sctag_scdata_way_sel_c2, width: 12
  wire :sctag2_sctag_scdata_set_c2, width: 10
  wire :sctag2_sctag_scdata_col_offset_c2, width: 4
  wire :sctag2_sctag_scdata_word_en_c2, width: 16
  wire :sctag2_sctag_scdata_stdecc_c2, width: 78
  wire :sctag2_sctag_scbuf_stdecc_c3, width: 78
  wire :sctag2_sctag_scbuf_fbrd_wl_c3, width: 3
  wire :sctag2_sctag_scbuf_fbwr_wen_r2, width: 16
  wire :sctag2_sctag_scbuf_fbwr_wl_r2, width: 3
  wire :sctag2_sctag_scbuf_wbwr_wen_c6, width: 4
  wire :sctag2_sctag_scbuf_wbwr_wl_c6, width: 3
  wire :sctag2_sctag_scbuf_wbrd_wl_r0, width: 3
  wire :sctag2_sctag_scbuf_ev_dword_r0, width: 3
  wire :sctag2_sctag_scbuf_rdma_wren_s2, width: 16
  wire :sctag2_sctag_scbuf_rdma_wrwl_s2, width: 2
  wire :sctag2_sctag_scbuf_rdma_rdwl_r0, width: 2
  wire :sctag2_sctag_scbuf_ctag_c7, width: 15
  wire :sctag2_sctag_scbuf_word_c7, width: 4
  wire :sctag2_sctag_dram_rd_req_id, width: 3
  wire :sctag2_sctag_dram_addr, width: 35
  wire :sctag2_sctag_dbgbus_out, width: 41
  wire :sctag2_sctag_ctu_scanout
  wire :sctag2_cmp_gclk
  wire :sctag2_ctu_sctag_scanin
  wire :sctag2_scdata_sctag_scanout
  wire :sctag3_sctag_cpx_req_cq, width: 8
  wire :sctag3_sctag_cpx_data_ca, width: 145
  wire :sctag3_sctag_scdata_way_sel_c2, width: 12
  wire :sctag3_sctag_scdata_set_c2, width: 10
  wire :sctag3_sctag_scdata_col_offset_c2, width: 4
  wire :sctag3_sctag_scdata_word_en_c2, width: 16
  wire :sctag3_sctag_scdata_stdecc_c2, width: 78
  wire :sctag3_sctag_scbuf_stdecc_c3, width: 78
  wire :sctag3_sctag_scbuf_fbrd_wl_c3, width: 3
  wire :sctag3_sctag_scbuf_fbwr_wen_r2, width: 16
  wire :sctag3_sctag_scbuf_fbwr_wl_r2, width: 3
  wire :sctag3_sctag_scbuf_wbwr_wen_c6, width: 4
  wire :sctag3_sctag_scbuf_wbwr_wl_c6, width: 3
  wire :sctag3_sctag_scbuf_wbrd_wl_r0, width: 3
  wire :sctag3_sctag_scbuf_ev_dword_r0, width: 3
  wire :sctag3_sctag_scbuf_rdma_wren_s2, width: 16
  wire :sctag3_sctag_scbuf_rdma_wrwl_s2, width: 2
  wire :sctag3_sctag_scbuf_rdma_rdwl_r0, width: 2
  wire :sctag3_sctag_scbuf_ctag_c7, width: 15
  wire :sctag3_sctag_scbuf_word_c7, width: 4
  wire :sctag3_sctag_dram_rd_req_id, width: 3
  wire :sctag3_sctag_dram_addr, width: 35
  wire :sctag3_sctag_dbgbus_out, width: 41
  wire :sctag3_sctag_ctu_scanout
  wire :sctag3_cmp_gclk
  wire :sctag3_ctu_sctag_scanin
  wire :sctag3_scdata_sctag_scanout
  wire :pad_ddr0_physical_clock_disagree
  wire :pad_ddr0_spare_ddr0_paddata, width: 7
  wire :pad_ddr0_ddr_si
  wire :pad_ddr0_clkobs_out, width: 2
  wire :pad_ddr0_clkobs_oe, width: 2
  wire :pad_ddr0_clkobs_invalid, width: 2
  wire :pad_ddr0_spare_ddr0_pindata
  wire :pad_ddr0_spare_ddr0_pad_out, width: 7
  wire :pad_ddr0_spare_ddr0_pad_oe, width: 7
  wire :pad_ddr0_spare_ddr0_pad_invalid, width: 7
  wire :pad_ddr0_afo, width: 144
  wire :pad_ddr0_serial_in, width: 144
  wire :pad_ddr0_serial_out, width: 144
  wire :pad_ddr0_afi, width: 144
  wire :pad_ddr0_dram0_dq_out, width: 128
  wire :pad_ddr0_dram0_dq_oe, width: 128
  wire :pad_ddr0_dram0_dq_invalid, width: 128
  wire :pad_ddr0_dram0_dqs_out, width: 36
  wire :pad_ddr0_dram0_dqs_oe, width: 36
  wire :pad_ddr0_dram0_dqs_invalid, width: 36
  wire :pad_ddr0_dram0_dqs_delay_src, width: 36
  wire :pad_ddr0_dram0_cb_out, width: 16
  wire :pad_ddr0_dram0_cb_oe, width: 16
  wire :pad_ddr0_dram0_cb_invalid, width: 16
  wire :pad_ddr0_dram0_addr_out, width: 15
  wire :pad_ddr0_dram0_addr_oe, width: 15
  wire :pad_ddr0_dram0_addr_invalid, width: 15
  wire :pad_ddr0_dram0_ba_out, width: 3
  wire :pad_ddr0_dram0_ba_oe, width: 3
  wire :pad_ddr0_dram0_ba_invalid, width: 3
  wire :pad_ddr0_dram0_cs_l_out, width: 4
  wire :pad_ddr0_dram0_cs_l_oe, width: 4
  wire :pad_ddr0_dram0_cs_l_invalid, width: 4
  wire :pad_ddr0_dram0_ck_n_out, width: 4
  wire :pad_ddr0_dram0_ck_n_oe, width: 4
  wire :pad_ddr0_dram0_ck_n_invalid, width: 4
  wire :pad_ddr0_dram0_ck_p_out, width: 4
  wire :pad_ddr0_dram0_ck_p_oe, width: 4
  wire :pad_ddr0_dram0_ck_p_invalid, width: 4
  wire :pad_ddr0_ddr0_ddr1_cbd, width: 8
  wire :pad_ddr0_ddr0_ddr1_cbu, width: 8
  wire :pad_ddr0_dram_gclk, width: 2
  wire :pad_ddr0_io_dram0_data_in, width: 256
  wire :pad_ddr0_io_dram0_ecc_in, width: 32
  wire :pad_ddr0_ddr0_lpf_code, width: 5
  wire :pad_ddr1_physical_clock_disagree
  wire :pad_ddr1_spare_ddr1_pindata, width: 3
  wire :pad_ddr1_spare_ddr1_pin_out, width: 3
  wire :pad_ddr1_spare_ddr1_pin_oe, width: 3
  wire :pad_ddr1_spare_ddr1_pin_invalid, width: 3
  wire :pad_ddr1_spare_ddr1_pad_out, width: 7
  wire :pad_ddr1_spare_ddr1_pad_oe, width: 7
  wire :pad_ddr1_spare_ddr1_pad_invalid, width: 7
  wire :pad_ddr1_spare_ddr1_paddata, width: 7
  wire :pad_ddr1_serial_in, width: 144
  wire :pad_ddr1_afo, width: 144
  wire :pad_ddr1_serial_out, width: 144
  wire :pad_ddr1_afi, width: 144
  wire :pad_ddr1_dram1_dq_out, width: 128
  wire :pad_ddr1_dram1_dq_oe, width: 128
  wire :pad_ddr1_dram1_dq_invalid, width: 128
  wire :pad_ddr1_dram_gclk, width: 2
  wire :pad_ddr1_dram1_cb_out, width: 16
  wire :pad_ddr1_dram1_cb_oe, width: 16
  wire :pad_ddr1_dram1_cb_invalid, width: 16
  wire :pad_ddr1_dram1_ck_p_out, width: 4
  wire :pad_ddr1_dram1_ck_p_oe, width: 4
  wire :pad_ddr1_dram1_ck_p_invalid, width: 4
  wire :pad_ddr1_dram1_ba_out, width: 3
  wire :pad_ddr1_dram1_ba_oe, width: 3
  wire :pad_ddr1_dram1_ba_invalid, width: 3
  wire :pad_ddr1_dram1_dqs_out, width: 36
  wire :pad_ddr1_dram1_dqs_oe, width: 36
  wire :pad_ddr1_dram1_dqs_invalid, width: 36
  wire :pad_ddr1_dram1_dqs_delay_src, width: 36
  wire :pad_ddr1_dram1_addr_out, width: 15
  wire :pad_ddr1_dram1_addr_oe, width: 15
  wire :pad_ddr1_dram1_addr_invalid, width: 15
  wire :pad_ddr1_dram1_ck_n_out, width: 4
  wire :pad_ddr1_dram1_ck_n_oe, width: 4
  wire :pad_ddr1_dram1_ck_n_invalid, width: 4
  wire :pad_ddr1_io_dram1_data_in, width: 256
  wire :pad_ddr1_io_dram1_ecc_in, width: 32
  wire :pad_ddr1_dram1_cs_l_out, width: 4
  wire :pad_ddr1_dram1_cs_l_oe, width: 4
  wire :pad_ddr1_dram1_cs_l_invalid, width: 4
  wire :pad_ddr1_ddr1_lpf_code, width: 5
  wire :pad_ddr2_physical_clock_disagree
  wire :pad_ddr2_spare_ddr2_pin_out, width: 3
  wire :pad_ddr2_spare_ddr2_pin_oe, width: 3
  wire :pad_ddr2_spare_ddr2_pin_invalid, width: 3
  wire :pad_ddr2_spare_ddr2_pad_out, width: 7
  wire :pad_ddr2_spare_ddr2_pad_oe, width: 7
  wire :pad_ddr2_spare_ddr2_pad_invalid, width: 7
  wire :pad_ddr2_dram2_dq_out, width: 128
  wire :pad_ddr2_dram2_dq_oe, width: 128
  wire :pad_ddr2_dram2_dq_invalid, width: 128
  wire :pad_ddr2_dram2_cb_out, width: 16
  wire :pad_ddr2_dram2_cb_oe, width: 16
  wire :pad_ddr2_dram2_cb_invalid, width: 16
  wire :pad_ddr2_dram2_ba_out, width: 3
  wire :pad_ddr2_dram2_ba_oe, width: 3
  wire :pad_ddr2_dram2_ba_invalid, width: 3
  wire :pad_ddr2_afo, width: 144
  wire :pad_ddr2_serial_out, width: 144
  wire :pad_ddr2_afi, width: 144
  wire :pad_ddr2_dram_gclk, width: 2
  wire :pad_ddr2_dram2_ck_p_out, width: 4
  wire :pad_ddr2_dram2_ck_p_oe, width: 4
  wire :pad_ddr2_dram2_ck_p_invalid, width: 4
  wire :pad_ddr2_serial_in, width: 144
  wire :pad_ddr2_spare_ddr2_paddata, width: 7
  wire :pad_ddr2_ddr2_ddr3_cbd, width: 8
  wire :pad_ddr2_dram2_dqs_out, width: 36
  wire :pad_ddr2_dram2_dqs_oe, width: 36
  wire :pad_ddr2_dram2_dqs_invalid, width: 36
  wire :pad_ddr2_dram2_dqs_delay_src, width: 36
  wire :pad_ddr2_dram2_addr_out, width: 15
  wire :pad_ddr2_dram2_addr_oe, width: 15
  wire :pad_ddr2_dram2_addr_invalid, width: 15
  wire :pad_ddr2_dram2_ck_n_out, width: 4
  wire :pad_ddr2_dram2_ck_n_oe, width: 4
  wire :pad_ddr2_dram2_ck_n_invalid, width: 4
  wire :pad_ddr2_ddr2_ddr3_cbu, width: 8
  wire :pad_ddr2_io_dram2_data_in, width: 256
  wire :pad_ddr2_io_dram2_ecc_in, width: 32
  wire :pad_ddr2_dram2_cs_l_out, width: 4
  wire :pad_ddr2_dram2_cs_l_oe, width: 4
  wire :pad_ddr2_dram2_cs_l_invalid, width: 4
  wire :pad_ddr2_spare_ddr2_pindata, width: 3
  wire :pad_ddr2_ddr2_lpf_code, width: 5
  wire :pad_ddr3_physical_clock_disagree
  wire :pad_ddr3_spare_ddr3_pad_out, width: 7
  wire :pad_ddr3_spare_ddr3_pad_oe, width: 7
  wire :pad_ddr3_spare_ddr3_pad_invalid, width: 7
  wire :pad_ddr3_spare_ddr3_paddata, width: 7
  wire :pad_ddr3_spare_ddr3_pindata, width: 3
  wire :pad_ddr3_spare_ddr3_pin_out, width: 3
  wire :pad_ddr3_spare_ddr3_pin_oe, width: 3
  wire :pad_ddr3_spare_ddr3_pin_invalid, width: 3
  wire :pad_ddr3_dram_gclk, width: 2
  wire :pad_ddr3_dram3_dq_out, width: 128
  wire :pad_ddr3_dram3_dq_oe, width: 128
  wire :pad_ddr3_dram3_dq_invalid, width: 128
  wire :pad_ddr3_dram3_cb_out, width: 16
  wire :pad_ddr3_dram3_cb_oe, width: 16
  wire :pad_ddr3_dram3_cb_invalid, width: 16
  wire :pad_ddr3_dram3_ck_p_out, width: 4
  wire :pad_ddr3_dram3_ck_p_oe, width: 4
  wire :pad_ddr3_dram3_ck_p_invalid, width: 4
  wire :pad_ddr3_dram3_ba_out, width: 3
  wire :pad_ddr3_dram3_ba_oe, width: 3
  wire :pad_ddr3_dram3_ba_invalid, width: 3
  wire :pad_ddr3_serial_out, width: 144
  wire :pad_ddr3_afi, width: 144
  wire :pad_ddr3_serial_in, width: 144
  wire :pad_ddr3_ddr_si
  wire :pad_ddr3_dram3_dqs_out, width: 36
  wire :pad_ddr3_dram3_dqs_oe, width: 36
  wire :pad_ddr3_dram3_dqs_invalid, width: 36
  wire :pad_ddr3_dram3_dqs_delay_src, width: 36
  wire :pad_ddr3_dram3_addr_out, width: 15
  wire :pad_ddr3_dram3_addr_oe, width: 15
  wire :pad_ddr3_dram3_addr_invalid, width: 15
  wire :pad_ddr3_dram3_ck_n_out, width: 4
  wire :pad_ddr3_dram3_ck_n_oe, width: 4
  wire :pad_ddr3_dram3_ck_n_invalid, width: 4
  wire :pad_ddr3_afo, width: 144
  wire :pad_ddr3_io_dram3_data_in, width: 256
  wire :pad_ddr3_io_dram3_ecc_in, width: 32
  wire :pad_ddr3_dram3_cs_l_out, width: 4
  wire :pad_ddr3_dram3_cs_l_oe, width: 4
  wire :pad_ddr3_dram3_cs_l_invalid, width: 4
  wire :pad_ddr3_ddr3_lpf_code, width: 5
  wire :pad_jbusr_physical_clock_disagree
  wire :pad_jbusr_jbi_io_j_ad, width: 57
  wire :pad_jbusr_j_adp_out, width: 4
  wire :pad_jbusr_j_adp_oe, width: 4
  wire :pad_jbusr_j_adp_invalid, width: 4
  wire :pad_jbusr_j_pack5_out, width: 3
  wire :pad_jbusr_j_pack5_oe, width: 3
  wire :pad_jbusr_j_pack5_invalid, width: 3
  wire :pad_jbusr_j_pack4_out, width: 3
  wire :pad_jbusr_j_pack4_oe, width: 3
  wire :pad_jbusr_j_pack4_invalid, width: 3
  wire :pad_jbusr_j_pack1_out, width: 3
  wire :pad_jbusr_j_pack1_oe, width: 3
  wire :pad_jbusr_j_pack1_invalid, width: 3
  wire :pad_jbusr_j_pack0_out, width: 3
  wire :pad_jbusr_j_pack0_oe, width: 3
  wire :pad_jbusr_j_pack0_invalid, width: 3
  wire :pad_jbusr_j_adtype_out, width: 8
  wire :pad_jbusr_j_adtype_oe, width: 8
  wire :pad_jbusr_j_adtype_invalid, width: 8
  wire :pad_jbusr_serial_in, width: 57
  wire :pad_jbusr_j_ad_in, width: 57
  wire :pad_jbusr_j_ad_out, width: 57
  wire :pad_jbusr_j_ad_oe, width: 57
  wire :pad_jbusr_j_ad_invalid, width: 57
  wire :pad_jbusr_spare_jbusr_pin_out
  wire :pad_jbusr_spare_jbusr_pin_oe
  wire :pad_jbusr_spare_jbusr_pin_invalid
  wire :pad_jbusr_io_jbi_j_ad, width: 57
  wire :pad_jbusr_jbus_gclk
  wire :pad_jbusr_jbus_grst_l
  wire :pad_jbusr_serial_out, width: 57
  wire :pad_jbusr_rst_val_up
  wire :pad_jbusr_jbi_io_j_ad_en, width: 2
  wire :pad_jbusr_sel_bypass
  wire :pad_jbusr_rst_val_dn
  wire :pad_jbusr_rst_io_l
  wire :pad_jbusr_spare_jbusr_data
  wire :pad_jbusr_jbi_io_j_par_en
  wire :pad_jbusr_jbi_io_j_par
  wire :pad_jbusr_spare_jbusr_oe
  wire :pad_jbusr_io_jbi_j_adtype, width: 8
  wire :pad_jbusr_io_jbi_j_pack4, width: 3
  wire :pad_jbusr_io_jbi_j_adp, width: 4
  wire :pad_jbusr_io_jbi_j_pack5, width: 3
  wire :pad_jbusr_jbusr_jbusl_cbu, width: 8
  wire :pad_jbusr_jbusr_jbusl_cbd, width: 8
  wire :pad_jbusl_physical_clock_disagree
  wire :pad_jbusl_jbi_io_j_ad_en_chunk56
  wire :pad_jbusl_jbi_io_config_dtl_chunk0
  wire :pad_jbusl_serial_out, width: 71
  wire :pad_jbusl_jbus_gclk
  wire :pad_jbusl_jbus_grst_l
  wire :pad_jbusl_serial_in, width: 71
  wire :pad_jbusl_j_ad_in, width: 71
  wire :pad_jbusl_j_ad_out, width: 71
  wire :pad_jbusl_j_ad_oe, width: 71
  wire :pad_jbusl_j_ad_invalid, width: 71
  wire :pad_jbusl_jbi_io_j_ad, width: 71
  wire :pad_jbusl_io_jbi_j_ad, width: 71
  wire :pad_jbusl_jbi_io_j_ad_en, width: 2
  wire :pad_jbusl_rst_io_l
  wire :pad_jbusl_rst_val_up
  wire :pad_jbusl_rst_val_dn
  wire :pad_jbusl_sel_bypass
  wire :pad_dbg_physical_clock_disagree
  wire :pad_dbg_jbi_io_j_ad_en_chunk56
  wire :pad_dbg_jbi_io_config_dtl_chunk0
  wire :pad_dbg_serial_out, width: 71
  wire :pad_dbg_jbi_io_config_dtl, width: 2
  wire :pad_dbg_jbus_gclk
  wire :pad_dbg_jbus_grst_l
  wire :pad_dbg_serial_in, width: 71
  wire :pad_dbg_j_ad_in, width: 71
  wire :pad_dbg_j_ad_out, width: 71
  wire :pad_dbg_j_ad_oe, width: 71
  wire :pad_dbg_j_ad_invalid, width: 71
  wire :pad_dbg_jbi_io_j_ad, width: 71
  wire :pad_dbg_io_jbi_j_ad, width: 71
  wire :pad_dbg_jbi_io_j_ad_en, width: 2
  wire :pad_dbg_rst_io_l
  wire :pad_dbg_rst_val_up
  wire :pad_dbg_rst_val_dn
  wire :pad_dbg_sel_bypass
  wire :pad_misc_spare_misc_pad_out, width: 3
  wire :pad_misc_spare_misc_pad_oe, width: 3
  wire :pad_misc_spare_misc_pad_invalid, width: 3
  wire :pad_misc_spare_misc_pindata
  wire :pad_misc_spare_misc_paddata, width: 3
  wire :pad_misc_spare_misc_padoe, width: 3
  wire :pad_misc_jbus_grst_l
  wire :pad_misc_jbus_gclk
  wire :pad_misc_spare_misc_pinoe
  wire :sctag_scbuf_rptr0_sctag_scbuf_fbrd_wl_c3_buf, width: 3
  wire :sctag_scbuf_rptr0_sctag_scbuf_fbwr_wen_r2_buf, width: 16
  wire :sctag_scbuf_rptr0_sctag_scbuf_fbwr_wl_r2_buf, width: 3
  wire :sctag_scbuf_rptr0_sctag_scbuf_stdecc_c3_buf, width: 78
  wire :sctag_scbuf_rptr0_sctag_scbuf_ev_dword_r0_buf, width: 3
  wire :sctag_scbuf_rptr0_sctag_scbuf_wbwr_wen_c6_buf, width: 4
  wire :sctag_scbuf_rptr0_sctag_scbuf_wbwr_wl_c6_buf, width: 3
  wire :sctag_scbuf_rptr0_sctag_scbuf_wbrd_wl_r0_buf, width: 3
  wire :sctag_scbuf_rptr0_sctag_scbuf_rdma_wren_s2_buf, width: 16
  wire :sctag_scbuf_rptr0_sctag_scbuf_rdma_wrwl_s2_buf, width: 2
  wire :sctag_scbuf_rptr0_sctag_scbuf_rdma_rdwl_r0_buf, width: 2
  wire :sctag_scbuf_rptr0_sctag_scbuf_ctag_c7_buf, width: 15
  wire :sctag_scbuf_rptr0_sctag_scbuf_word_c7_buf, width: 4
  wire :sctag_scbuf_rptr1_sctag_scbuf_fbrd_wl_c3_buf, width: 3
  wire :sctag_scbuf_rptr1_sctag_scbuf_fbwr_wen_r2_buf, width: 16
  wire :sctag_scbuf_rptr1_sctag_scbuf_fbwr_wl_r2_buf, width: 3
  wire :sctag_scbuf_rptr1_sctag_scbuf_stdecc_c3_buf, width: 78
  wire :sctag_scbuf_rptr1_sctag_scbuf_ev_dword_r0_buf, width: 3
  wire :sctag_scbuf_rptr1_sctag_scbuf_wbwr_wen_c6_buf, width: 4
  wire :sctag_scbuf_rptr1_sctag_scbuf_wbwr_wl_c6_buf, width: 3
  wire :sctag_scbuf_rptr1_sctag_scbuf_wbrd_wl_r0_buf, width: 3
  wire :sctag_scbuf_rptr1_sctag_scbuf_rdma_wren_s2_buf, width: 16
  wire :sctag_scbuf_rptr1_sctag_scbuf_rdma_wrwl_s2_buf, width: 2
  wire :sctag_scbuf_rptr1_sctag_scbuf_rdma_rdwl_r0_buf, width: 2
  wire :sctag_scbuf_rptr1_sctag_scbuf_ctag_c7_buf, width: 15
  wire :sctag_scbuf_rptr1_sctag_scbuf_word_c7_buf, width: 4
  wire :sctag_scbuf_rptr2_sctag_scbuf_fbrd_wl_c3_buf, width: 3
  wire :sctag_scbuf_rptr2_sctag_scbuf_fbwr_wen_r2_buf, width: 16
  wire :sctag_scbuf_rptr2_sctag_scbuf_fbwr_wl_r2_buf, width: 3
  wire :sctag_scbuf_rptr2_sctag_scbuf_stdecc_c3_buf, width: 78
  wire :sctag_scbuf_rptr2_sctag_scbuf_ev_dword_r0_buf, width: 3
  wire :sctag_scbuf_rptr2_sctag_scbuf_wbwr_wen_c6_buf, width: 4
  wire :sctag_scbuf_rptr2_sctag_scbuf_wbwr_wl_c6_buf, width: 3
  wire :sctag_scbuf_rptr2_sctag_scbuf_wbrd_wl_r0_buf, width: 3
  wire :sctag_scbuf_rptr2_sctag_scbuf_rdma_wren_s2_buf, width: 16
  wire :sctag_scbuf_rptr2_sctag_scbuf_rdma_wrwl_s2_buf, width: 2
  wire :sctag_scbuf_rptr2_sctag_scbuf_rdma_rdwl_r0_buf, width: 2
  wire :sctag_scbuf_rptr2_sctag_scbuf_ctag_c7_buf, width: 15
  wire :sctag_scbuf_rptr2_sctag_scbuf_word_c7_buf, width: 4
  wire :sctag_scbuf_rptr3_sctag_scbuf_fbrd_wl_c3_buf, width: 3
  wire :sctag_scbuf_rptr3_sctag_scbuf_fbwr_wen_r2_buf, width: 16
  wire :sctag_scbuf_rptr3_sctag_scbuf_fbwr_wl_r2_buf, width: 3
  wire :sctag_scbuf_rptr3_sctag_scbuf_stdecc_c3_buf, width: 78
  wire :sctag_scbuf_rptr3_sctag_scbuf_ev_dword_r0_buf, width: 3
  wire :sctag_scbuf_rptr3_sctag_scbuf_wbwr_wen_c6_buf, width: 4
  wire :sctag_scbuf_rptr3_sctag_scbuf_wbwr_wl_c6_buf, width: 3
  wire :sctag_scbuf_rptr3_sctag_scbuf_wbrd_wl_r0_buf, width: 3
  wire :sctag_scbuf_rptr3_sctag_scbuf_rdma_wren_s2_buf, width: 16
  wire :sctag_scbuf_rptr3_sctag_scbuf_rdma_wrwl_s2_buf, width: 2
  wire :sctag_scbuf_rptr3_sctag_scbuf_rdma_rdwl_r0_buf, width: 2
  wire :sctag_scbuf_rptr3_sctag_scbuf_ctag_c7_buf, width: 15
  wire :sctag_scbuf_rptr3_sctag_scbuf_word_c7_buf, width: 4
  wire :ff_dram_sc_bank0_dram_scbuf_data_r2_d1, width: 128
  wire :ff_dram_sc_bank0_dram_scbuf_ecc_r2_d1, width: 28
  wire :ff_dram_sc_bank0_scbuf_dram_wr_data_r5_d1, width: 64
  wire :ff_dram_sc_bank0_sctag_dram_rd_req_id_d1, width: 3
  wire :ff_dram_sc_bank0_sctag_dram_addr_d1, width: 35
  wire :ff_dram_sc_bank0_dram_sctag_chunk_id_r0_d1, width: 2
  wire :ff_dram_sc_bank0_dram_sctag_rd_req_id_r0_d1, width: 3
  wire :ff_dram_sc_bank2_dram_scbuf_data_r2_d1, width: 128
  wire :ff_dram_sc_bank2_dram_scbuf_ecc_r2_d1, width: 28
  wire :ff_dram_sc_bank2_scbuf_dram_wr_data_r5_d1, width: 64
  wire :ff_dram_sc_bank2_sctag_dram_rd_req_id_d1, width: 3
  wire :ff_dram_sc_bank2_sctag_dram_addr_d1, width: 35
  wire :ff_dram_sc_bank2_dram_sctag_chunk_id_r0_d1, width: 2
  wire :ff_dram_sc_bank2_dram_sctag_rd_req_id_r0_d1, width: 3
  wire :ff_dram_sc_bank1_dram_scbuf_data_r2_d1, width: 128
  wire :ff_dram_sc_bank1_dram_scbuf_ecc_r2_d1, width: 28
  wire :ff_dram_sc_bank1_scbuf_dram_wr_data_r5_d1, width: 64
  wire :ff_dram_sc_bank1_sctag_dram_rd_req_id_d1, width: 3
  wire :ff_dram_sc_bank1_sctag_dram_addr_d1, width: 35
  wire :ff_dram_sc_bank1_dram_sctag_chunk_id_r0_d1, width: 2
  wire :ff_dram_sc_bank1_dram_sctag_rd_req_id_r0_d1, width: 3
  wire :ff_dram_sc_bank3_dram_scbuf_data_r2_d1, width: 128
  wire :ff_dram_sc_bank3_dram_scbuf_ecc_r2_d1, width: 28
  wire :ff_dram_sc_bank3_scbuf_dram_wr_data_r5_d1, width: 64
  wire :ff_dram_sc_bank3_sctag_dram_rd_req_id_d1, width: 3
  wire :ff_dram_sc_bank3_sctag_dram_addr_d1, width: 35
  wire :ff_dram_sc_bank3_dram_sctag_chunk_id_r0_d1, width: 2
  wire :ff_dram_sc_bank3_dram_sctag_rd_req_id_r0_d1, width: 3
  wire :dram_sc_0_rep1_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_0_rep1_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_0_rep1_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_0_rep1_sctag_dram_rd_req_id_buf, width: 3
  wire :dram_sc_0_rep1_sctag_dram_addr_buf, width: 35
  wire :dram_sc_0_rep1_dram_sctag_chunk_id_r0_buf, width: 2
  wire :dram_sc_0_rep1_dram_sctag_rd_req_id_r0_buf, width: 3
  wire :dram_sc_1_rep1_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_1_rep1_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_1_rep1_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_1_rep1_sctag_dram_rd_req_id_buf, width: 3
  wire :dram_sc_1_rep1_sctag_dram_addr_buf, width: 35
  wire :dram_sc_1_rep1_dram_sctag_chunk_id_r0_buf, width: 2
  wire :dram_sc_1_rep1_dram_sctag_rd_req_id_r0_buf, width: 3
  wire :dram_sc_2_rep1_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_2_rep1_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_2_rep1_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_2_rep1_sctag_dram_rd_req_id_buf, width: 3
  wire :dram_sc_2_rep1_sctag_dram_addr_buf, width: 35
  wire :dram_sc_2_rep1_dram_sctag_chunk_id_r0_buf, width: 2
  wire :dram_sc_2_rep1_dram_sctag_rd_req_id_r0_buf, width: 3
  wire :dram_sc_3_rep1_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_3_rep1_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_3_rep1_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_3_rep1_sctag_dram_rd_req_id_buf, width: 3
  wire :dram_sc_3_rep1_sctag_dram_addr_buf, width: 35
  wire :dram_sc_3_rep1_dram_sctag_chunk_id_r0_buf, width: 2
  wire :dram_sc_3_rep1_dram_sctag_rd_req_id_r0_buf, width: 3
  wire :dram_sc_0_rep2_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_0_rep2_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_0_rep2_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_0_rep2_sctag_dram_rd_req_id_buf, width: 3
  wire :dram_sc_0_rep2_sctag_dram_addr_buf, width: 35
  wire :dram_sc_0_rep2_dram_sctag_chunk_id_r0_buf, width: 2
  wire :dram_sc_0_rep2_dram_sctag_rd_req_id_r0_buf, width: 3
  wire :dram_sc_1_rep2_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_1_rep2_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_1_rep2_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_1_rep2_sctag_dram_rd_req_id_buf, width: 3
  wire :dram_sc_1_rep2_sctag_dram_addr_buf, width: 35
  wire :dram_sc_1_rep2_dram_sctag_chunk_id_r0_buf, width: 2
  wire :dram_sc_1_rep2_dram_sctag_rd_req_id_r0_buf, width: 3
  wire :dram_sc_2_rep2_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_2_rep2_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_2_rep2_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_2_rep2_sctag_dram_rd_req_id_buf, width: 3
  wire :dram_sc_2_rep2_sctag_dram_addr_buf, width: 35
  wire :dram_sc_2_rep2_dram_sctag_chunk_id_r0_buf, width: 2
  wire :dram_sc_2_rep2_dram_sctag_rd_req_id_r0_buf, width: 3
  wire :dram_sc_3_rep2_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_3_rep2_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_3_rep2_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_3_rep2_sctag_dram_rd_req_id_buf, width: 3
  wire :dram_sc_3_rep2_sctag_dram_addr_buf, width: 35
  wire :dram_sc_3_rep2_dram_sctag_chunk_id_r0_buf, width: 2
  wire :dram_sc_3_rep2_dram_sctag_rd_req_id_r0_buf, width: 3
  wire :dram_sc_0_rep3_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_0_rep3_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_0_rep3_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_0_rep3_sctag_dram_rd_req
  wire :dram_sc_0_rep3_sctag_dram_rd_dummy_req
  wire :dram_sc_0_rep3_sctag_dram_rd_req_id, width: 3
  wire :dram_sc_0_rep3_sctag_dram_addr, width: 35
  wire :dram_sc_0_rep3_sctag_dram_wr_req
  wire :dram_sc_0_rep3_dram_sctag_rd_ack
  wire :dram_sc_0_rep3_dram_sctag_wr_ack
  wire :dram_sc_0_rep3_dram_sctag_chunk_id_r0, width: 2
  wire :dram_sc_0_rep3_dram_sctag_data_vld_r0
  wire :dram_sc_0_rep3_dram_sctag_rd_req_id_r0, width: 3
  wire :dram_sc_0_rep3_dram_sctag_secc_err_r2
  wire :dram_sc_0_rep3_dram_sctag_mecc_err_r2
  wire :dram_sc_0_rep3_dram_sctag_scb_mecc_err
  wire :dram_sc_0_rep3_dram_sctag_scb_secc_err
  wire :dram_sc_1_rep3_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_1_rep3_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_1_rep3_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_1_rep3_sctag_dram_rd_req
  wire :dram_sc_1_rep3_sctag_dram_rd_dummy_req
  wire :dram_sc_1_rep3_sctag_dram_rd_req_id, width: 3
  wire :dram_sc_1_rep3_sctag_dram_addr, width: 35
  wire :dram_sc_1_rep3_sctag_dram_wr_req
  wire :dram_sc_1_rep3_dram_sctag_rd_ack
  wire :dram_sc_1_rep3_dram_sctag_wr_ack
  wire :dram_sc_1_rep3_dram_sctag_chunk_id_r0, width: 2
  wire :dram_sc_1_rep3_dram_sctag_data_vld_r0
  wire :dram_sc_1_rep3_dram_sctag_rd_req_id_r0, width: 3
  wire :dram_sc_1_rep3_dram_sctag_secc_err_r2
  wire :dram_sc_1_rep3_dram_sctag_mecc_err_r2
  wire :dram_sc_1_rep3_dram_sctag_scb_mecc_err
  wire :dram_sc_1_rep3_dram_sctag_scb_secc_err
  wire :dram_sc_2_rep3_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_2_rep3_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_2_rep3_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_2_rep3_sctag_dram_rd_req
  wire :dram_sc_2_rep3_sctag_dram_rd_dummy_req
  wire :dram_sc_2_rep3_sctag_dram_rd_req_id, width: 3
  wire :dram_sc_2_rep3_sctag_dram_addr, width: 35
  wire :dram_sc_2_rep3_sctag_dram_wr_req
  wire :dram_sc_2_rep3_dram_sctag_rd_ack
  wire :dram_sc_2_rep3_dram_sctag_wr_ack
  wire :dram_sc_2_rep3_dram_sctag_chunk_id_r0, width: 2
  wire :dram_sc_2_rep3_dram_sctag_data_vld_r0
  wire :dram_sc_2_rep3_dram_sctag_rd_req_id_r0, width: 3
  wire :dram_sc_2_rep3_dram_sctag_secc_err_r2
  wire :dram_sc_2_rep3_dram_sctag_mecc_err_r2
  wire :dram_sc_2_rep3_dram_sctag_scb_mecc_err
  wire :dram_sc_2_rep3_dram_sctag_scb_secc_err
  wire :dram_sc_3_rep3_dram_scbuf_data_r2_buf, width: 128
  wire :dram_sc_3_rep3_dram_scbuf_ecc_r2_buf, width: 28
  wire :dram_sc_3_rep3_scbuf_dram_wr_data_r5_buf, width: 64
  wire :dram_sc_3_rep3_sctag_dram_rd_req
  wire :dram_sc_3_rep3_sctag_dram_rd_dummy_req
  wire :dram_sc_3_rep3_sctag_dram_rd_req_id, width: 3
  wire :dram_sc_3_rep3_sctag_dram_addr, width: 35
  wire :dram_sc_3_rep3_sctag_dram_wr_req
  wire :dram_sc_3_rep3_dram_sctag_rd_ack
  wire :dram_sc_3_rep3_dram_sctag_wr_ack
  wire :dram_sc_3_rep3_dram_sctag_chunk_id_r0, width: 2
  wire :dram_sc_3_rep3_dram_sctag_data_vld_r0
  wire :dram_sc_3_rep3_dram_sctag_rd_req_id_r0, width: 3
  wire :dram_sc_3_rep3_dram_sctag_secc_err_r2
  wire :dram_sc_3_rep3_dram_sctag_mecc_err_r2
  wire :dram_sc_3_rep3_dram_sctag_scb_mecc_err
  wire :dram_sc_3_rep3_dram_sctag_scb_secc_err
  wire :ff_jbi_sc0_1_jbi_sctag_req_d1, width: 32
  wire :ff_jbi_sc0_1_scbuf_jbi_data_d1, width: 32
  wire :ff_jbi_sc0_1_jbi_scbuf_ecc_d1, width: 7
  wire :ff_jbi_sc1_1_jbi_sctag_req_d1, width: 32
  wire :ff_jbi_sc1_1_scbuf_jbi_data_d1, width: 32
  wire :ff_jbi_sc1_1_jbi_scbuf_ecc_d1, width: 7
  wire :ff_jbi_sc2_1_jbi_sctag_req_d1, width: 32
  wire :ff_jbi_sc2_1_scbuf_jbi_data_d1, width: 32
  wire :ff_jbi_sc2_1_jbi_scbuf_ecc_d1, width: 7
  wire :ff_jbi_sc3_1_jbi_sctag_req_d1, width: 32
  wire :ff_jbi_sc3_1_scbuf_jbi_data_d1, width: 32
  wire :ff_jbi_sc3_1_jbi_scbuf_ecc_d1, width: 7
  wire :rep_jbi_sc0_1_jbi_sctag_req_buf, width: 32
  wire :rep_jbi_sc0_1_scbuf_jbi_data_buf, width: 32
  wire :rep_jbi_sc0_1_jbi_scbuf_ecc_buf, width: 7
  wire :rep_jbi_sc1_1_jbi_sctag_req_buf, width: 32
  wire :rep_jbi_sc1_1_scbuf_jbi_data_buf, width: 32
  wire :rep_jbi_sc1_1_jbi_scbuf_ecc_buf, width: 7
  wire :rep_jbi_sc2_1_jbi_sctag_req_buf, width: 32
  wire :rep_jbi_sc2_1_scbuf_jbi_data_buf, width: 32
  wire :rep_jbi_sc2_1_jbi_scbuf_ecc_buf, width: 7
  wire :rep_jbi_sc3_1_jbi_sctag_req_buf, width: 32
  wire :rep_jbi_sc3_1_scbuf_jbi_data_buf, width: 32
  wire :rep_jbi_sc3_1_jbi_scbuf_ecc_buf, width: 7
  wire :ff_jbi_sc0_2_jbi_sctag_req_d1, width: 32
  wire :ff_jbi_sc0_2_scbuf_jbi_data_d1, width: 32
  wire :ff_jbi_sc0_2_jbi_scbuf_ecc_d1, width: 7
  wire :ff_jbi_sc1_2_jbi_sctag_req_d1, width: 32
  wire :ff_jbi_sc1_2_scbuf_jbi_data_d1, width: 32
  wire :ff_jbi_sc1_2_jbi_scbuf_ecc_d1, width: 7
  wire :ff_jbi_sc2_2_jbi_sctag_req_d1, width: 32
  wire :ff_jbi_sc2_2_scbuf_jbi_data_d1, width: 32
  wire :ff_jbi_sc2_2_jbi_scbuf_ecc_d1, width: 7
  wire :ff_jbi_sc3_2_jbi_sctag_req_d1, width: 32
  wire :ff_jbi_sc3_2_scbuf_jbi_data_d1, width: 32
  wire :ff_jbi_sc3_2_jbi_scbuf_ecc_d1, width: 7
  wire :rep_jbi_sc0_2_jbi_sctag_req_buf, width: 32
  wire :rep_jbi_sc0_2_scbuf_jbi_data_buf, width: 32
  wire :rep_jbi_sc0_2_jbi_scbuf_ecc_buf, width: 7
  wire :rep_jbi_sc0_2_jbi_sctag_req_vld
  wire :rep_jbi_sc0_2_sctag_jbi_iq_dequeue
  wire :rep_jbi_sc0_2_sctag_jbi_wib_dequeue
  wire :rep_jbi_sc0_2_sctag_jbi_por_req
  wire :rep_jbi_sc1_2_jbi_sctag_req_buf, width: 32
  wire :rep_jbi_sc1_2_scbuf_jbi_data_buf, width: 32
  wire :rep_jbi_sc1_2_jbi_scbuf_ecc_buf, width: 7
  wire :rep_jbi_sc1_2_jbi_sctag_req_vld
  wire :rep_jbi_sc1_2_sctag_jbi_iq_dequeue
  wire :rep_jbi_sc1_2_sctag_jbi_wib_dequeue
  wire :rep_jbi_sc1_2_sctag_jbi_por_req
  wire :rep_jbi_sc2_2_jbi_sctag_req_buf, width: 32
  wire :rep_jbi_sc2_2_scbuf_jbi_data_buf, width: 32
  wire :rep_jbi_sc2_2_jbi_scbuf_ecc_buf, width: 7
  wire :rep_jbi_sc2_2_jbi_sctag_req_vld
  wire :rep_jbi_sc2_2_sctag_jbi_iq_dequeue
  wire :rep_jbi_sc2_2_sctag_jbi_wib_dequeue
  wire :rep_jbi_sc2_2_sctag_jbi_por_req
  wire :rep_jbi_sc3_2_jbi_sctag_req_buf, width: 32
  wire :rep_jbi_sc3_2_scbuf_jbi_data_buf, width: 32
  wire :rep_jbi_sc3_2_jbi_scbuf_ecc_buf, width: 7
  wire :rep_jbi_sc3_2_jbi_sctag_req_vld
  wire :rep_jbi_sc3_2_sctag_jbi_iq_dequeue
  wire :rep_jbi_sc3_2_sctag_jbi_wib_dequeue
  wire :rep_jbi_sc3_2_sctag_jbi_por_req
  wire :sc_0_1_dbg_rptr_l2_dbgbus_out, width: 40
  wire :sc_2_3_dbg_rptr_l2_dbgbus_out, width: 40
  wire :buf_pcx_0_spc_pcx_data_pa, width: 124
  wire :buf_pcx_0_spc_pcx_req_pq, width: 5
  wire :buf_pcx_0_pcx_spc_grant_px_buf, width: 5
  wire :buf_pcx_1_spc_pcx_data_pa, width: 124
  wire :buf_pcx_1_spc_pcx_req_pq, width: 5
  wire :buf_pcx_1_pcx_spc_grant_px_buf, width: 5
  wire :buf_pcx_2_spc_pcx_data_pa, width: 124
  wire :buf_pcx_2_spc_pcx_req_pq, width: 5
  wire :buf_pcx_2_pcx_spc_grant_px_buf, width: 5
  wire :buf_pcx_3_spc_pcx_data_pa, width: 124
  wire :buf_pcx_3_spc_pcx_req_pq, width: 5
  wire :buf_pcx_3_pcx_spc_grant_px_buf, width: 5
  wire :buf_pcx_4_spc_pcx_data_pa, width: 124
  wire :buf_pcx_4_spc_pcx_req_pq, width: 5
  wire :buf_pcx_4_pcx_spc_grant_px_buf, width: 5
  wire :buf_pcx_5_spc_pcx_data_pa, width: 124
  wire :buf_pcx_5_spc_pcx_req_pq, width: 5
  wire :buf_pcx_5_pcx_spc_grant_px_buf, width: 5
  wire :buf_pcx_6_spc_pcx_data_pa, width: 124
  wire :buf_pcx_6_spc_pcx_req_pq, width: 5
  wire :buf_pcx_6_pcx_spc_grant_px_buf, width: 5
  wire :buf_pcx_7_spc_pcx_data_pa, width: 124
  wire :buf_pcx_7_spc_pcx_req_pq, width: 5
  wire :buf_pcx_7_pcx_spc_grant_px_buf, width: 5
  wire :ccx_spc_rpt0_spc_pcx_req_pq_buf, width: 5
  wire :ccx_spc_rpt0_spc_pcx_data_pa_buf, width: 124
  wire :ccx_spc_rpt0_pcx_spc_grant_px_buf, width: 5
  wire :ccx_spc_rpt0_cpx_spc_data_cx2_buf, width: 145
  wire :ccx_spc_rpt1_spc_pcx_req_pq_buf, width: 5
  wire :ccx_spc_rpt1_spc_pcx_data_pa_buf, width: 124
  wire :ccx_spc_rpt1_pcx_spc_grant_px_buf, width: 5
  wire :ccx_spc_rpt1_cpx_spc_data_cx2_buf, width: 145
  wire :ccx_spc_rpt2_spc_pcx_req_pq_buf, width: 5
  wire :ccx_spc_rpt2_spc_pcx_data_pa_buf, width: 124
  wire :ccx_spc_rpt2_pcx_spc_grant_px_buf, width: 5
  wire :ccx_spc_rpt2_cpx_spc_data_cx2_buf, width: 145
  wire :ccx_spc_rpt3_spc_pcx_req_pq_buf, width: 5
  wire :ccx_spc_rpt3_spc_pcx_data_pa_buf, width: 124
  wire :ccx_spc_rpt3_pcx_spc_grant_px_buf, width: 5
  wire :ccx_spc_rpt3_cpx_spc_data_cx2_buf, width: 145
  wire :ccx_spc_rpt4_spc_pcx_req_pq_buf, width: 5
  wire :ccx_spc_rpt4_spc_pcx_data_pa_buf, width: 124
  wire :ccx_spc_rpt4_pcx_spc_grant_px_buf, width: 5
  wire :ccx_spc_rpt4_cpx_spc_data_cx2_buf, width: 145
  wire :ccx_spc_rpt5_spc_pcx_req_pq_buf, width: 5
  wire :ccx_spc_rpt5_spc_pcx_data_pa_buf, width: 124
  wire :ccx_spc_rpt5_pcx_spc_grant_px_buf, width: 5
  wire :ccx_spc_rpt5_cpx_spc_data_cx2_buf, width: 145
  wire :ccx_spc_rpt6_spc_pcx_req_pq_buf, width: 5
  wire :ccx_spc_rpt6_spc_pcx_data_pa_buf, width: 124
  wire :ccx_spc_rpt6_pcx_spc_grant_px_buf, width: 5
  wire :ccx_spc_rpt6_cpx_spc_data_cx2_buf, width: 145
  wire :ccx_spc_rpt7_spc_pcx_req_pq_buf, width: 5
  wire :ccx_spc_rpt7_spc_pcx_data_pa_buf, width: 124
  wire :ccx_spc_rpt7_pcx_spc_grant_px_buf, width: 5
  wire :ccx_spc_rpt7_cpx_spc_data_cx2_buf, width: 145
  wire :dram0_ddr0_rptr0_io_dram_ecc_in_buf, width: 32
  wire :dram0_ddr0_rptr0_io_dram_data_in_buf, width: 256
  wire :dram0_ddr0_rptr0_dram_io_addr_buf, width: 15
  wire :dram0_ddr0_rptr0_dram_io_bank_buf, width: 3
  wire :dram0_ddr0_rptr0_dram_io_cs_l_buf, width: 4
  wire :dram0_ddr0_rptr0_dram_io_data_out_buf, width: 288
  wire :dram0_ddr0_rptr0_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram0_ddr0_rptr1_io_dram_ecc_in_buf, width: 32
  wire :dram0_ddr0_rptr1_io_dram_data_in_buf, width: 256
  wire :dram0_ddr0_rptr1_dram_io_addr_buf, width: 15
  wire :dram0_ddr0_rptr1_dram_io_bank_buf, width: 3
  wire :dram0_ddr0_rptr1_dram_io_cs_l_buf, width: 4
  wire :dram0_ddr0_rptr1_dram_io_data_out_buf, width: 288
  wire :dram0_ddr0_rptr1_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram0_ddr0_rptr2_io_dram_ecc_in_buf, width: 32
  wire :dram0_ddr0_rptr2_io_dram_data_in_buf, width: 256
  wire :dram0_ddr0_rptr2_dram_io_addr_buf, width: 15
  wire :dram0_ddr0_rptr2_dram_io_bank_buf, width: 3
  wire :dram0_ddr0_rptr2_dram_io_cs_l_buf, width: 4
  wire :dram0_ddr0_rptr2_dram_io_data_out_buf, width: 288
  wire :dram0_ddr0_rptr2_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram1_ddr1_rptr0_io_dram_ecc_in_buf, width: 32
  wire :dram1_ddr1_rptr0_io_dram_data_in_buf, width: 256
  wire :dram1_ddr1_rptr0_dram_io_addr_buf, width: 15
  wire :dram1_ddr1_rptr0_dram_io_bank_buf, width: 3
  wire :dram1_ddr1_rptr0_dram_io_cs_l_buf, width: 4
  wire :dram1_ddr1_rptr0_dram_io_data_out_buf, width: 288
  wire :dram1_ddr1_rptr0_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram1_ddr1_rptr1_io_dram_ecc_in_buf, width: 32
  wire :dram1_ddr1_rptr1_io_dram_data_in_buf, width: 256
  wire :dram1_ddr1_rptr1_dram_io_addr_buf, width: 15
  wire :dram1_ddr1_rptr1_dram_io_bank_buf, width: 3
  wire :dram1_ddr1_rptr1_dram_io_cs_l_buf, width: 4
  wire :dram1_ddr1_rptr1_dram_io_data_out_buf, width: 288
  wire :dram1_ddr1_rptr1_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram1_ddr1_rptr2_io_dram_ecc_in_buf, width: 32
  wire :dram1_ddr1_rptr2_io_dram_data_in_buf, width: 256
  wire :dram1_ddr1_rptr2_dram_io_addr_buf, width: 15
  wire :dram1_ddr1_rptr2_dram_io_bank_buf, width: 3
  wire :dram1_ddr1_rptr2_dram_io_cs_l_buf, width: 4
  wire :dram1_ddr1_rptr2_dram_io_data_out_buf, width: 288
  wire :dram1_ddr1_rptr2_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram2_ddr2_rptr0_io_dram_ecc_in_buf, width: 32
  wire :dram2_ddr2_rptr0_io_dram_data_in_buf, width: 256
  wire :dram2_ddr2_rptr0_dram_io_addr_buf, width: 15
  wire :dram2_ddr2_rptr0_dram_io_bank_buf, width: 3
  wire :dram2_ddr2_rptr0_dram_io_cs_l_buf, width: 4
  wire :dram2_ddr2_rptr0_dram_io_data_out_buf, width: 288
  wire :dram2_ddr2_rptr0_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram2_ddr2_rptr1_io_dram_ecc_in_buf, width: 32
  wire :dram2_ddr2_rptr1_io_dram_data_in_buf, width: 256
  wire :dram2_ddr2_rptr1_dram_io_addr_buf, width: 15
  wire :dram2_ddr2_rptr1_dram_io_bank_buf, width: 3
  wire :dram2_ddr2_rptr1_dram_io_cs_l_buf, width: 4
  wire :dram2_ddr2_rptr1_dram_io_data_out_buf, width: 288
  wire :dram2_ddr2_rptr1_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram2_ddr2_rptr2_io_dram_ecc_in_buf, width: 32
  wire :dram2_ddr2_rptr2_io_dram_data_in_buf, width: 256
  wire :dram2_ddr2_rptr2_dram_io_addr_buf, width: 15
  wire :dram2_ddr2_rptr2_dram_io_bank_buf, width: 3
  wire :dram2_ddr2_rptr2_dram_io_cs_l_buf, width: 4
  wire :dram2_ddr2_rptr2_dram_io_data_out_buf, width: 288
  wire :dram2_ddr2_rptr2_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram3_ddr3_rptr0_io_dram_ecc_in_buf, width: 32
  wire :dram3_ddr3_rptr0_io_dram_data_in_buf, width: 256
  wire :dram3_ddr3_rptr0_dram_io_addr_buf, width: 15
  wire :dram3_ddr3_rptr0_dram_io_bank_buf, width: 3
  wire :dram3_ddr3_rptr0_dram_io_cs_l_buf, width: 4
  wire :dram3_ddr3_rptr0_dram_io_data_out_buf, width: 288
  wire :dram3_ddr3_rptr0_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram3_ddr3_rptr1_io_dram_ecc_in_buf, width: 32
  wire :dram3_ddr3_rptr1_io_dram_data_in_buf, width: 256
  wire :dram3_ddr3_rptr1_dram_io_addr_buf, width: 15
  wire :dram3_ddr3_rptr1_dram_io_bank_buf, width: 3
  wire :dram3_ddr3_rptr1_dram_io_cs_l_buf, width: 4
  wire :dram3_ddr3_rptr1_dram_io_data_out_buf, width: 288
  wire :dram3_ddr3_rptr1_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram3_ddr3_rptr2_io_dram_ecc_in_buf, width: 32
  wire :dram3_ddr3_rptr2_io_dram_data_in_buf, width: 256
  wire :dram3_ddr3_rptr2_dram_io_addr_buf, width: 15
  wire :dram3_ddr3_rptr2_dram_io_bank_buf, width: 3
  wire :dram3_ddr3_rptr2_dram_io_cs_l_buf, width: 4
  wire :dram3_ddr3_rptr2_dram_io_data_out_buf, width: 288
  wire :dram3_ddr3_rptr2_dram_io_ptr_clk_inv_buf, width: 5
  wire :dram_address_39_0, width: 40
  wire :dram_address_79_40, width: 40
  wire :dram_address_119_80, width: 40
  wire :dram_address_159_120, width: 40
  wire :iob_cpx_data_ca_buf_0_0
  wire :iob_cpx_data_ca_buf_1_1
  wire :iob_cpx_data_ca_buf_2_2
  wire :iob_cpx_data_ca_buf_3_3
  wire :iob_cpx_data_ca_buf_4_4
  wire :iob_cpx_data_ca_buf_5_5
  wire :iob_cpx_data_ca_buf_6_6
  wire :iob_cpx_data_ca_buf_7_7
  wire :iob_cpx_data_ca_buf_8_8
  wire :iob_cpx_data_ca_buf_9_9
  wire :iob_cpx_data_ca_buf_10_10
  wire :iob_cpx_data_ca_buf_11_11
  wire :iob_cpx_data_ca_buf_12_12
  wire :iob_cpx_data_ca_buf_13_13
  wire :iob_cpx_data_ca_buf_14_14
  wire :iob_cpx_data_ca_buf_15_15
  wire :iob_cpx_data_ca_buf_16_16
  wire :iob_cpx_data_ca_buf_17_17
  wire :iob_cpx_data_ca_buf_18_18
  wire :iob_cpx_data_ca_buf_19_19
  wire :iob_cpx_data_ca_buf_20_20
  wire :iob_cpx_data_ca_buf_21_21
  wire :iob_cpx_data_ca_buf_22_22
  wire :iob_cpx_data_ca_buf_23_23
  wire :iob_cpx_data_ca_buf_24_24
  wire :iob_cpx_data_ca_buf_25_25
  wire :iob_cpx_data_ca_buf_26_26
  wire :iob_cpx_data_ca_buf_27_27
  wire :iob_cpx_data_ca_buf_28_28
  wire :iob_cpx_data_ca_buf_29_29
  wire :iob_cpx_data_ca_buf_30_30
  wire :iob_cpx_data_ca_buf_31_31
  wire :iob_cpx_data_ca_buf_32_32
  wire :iob_cpx_data_ca_buf_33_33
  wire :iob_cpx_data_ca_buf_34_34
  wire :iob_cpx_data_ca_buf_35_35
  wire :iob_cpx_data_ca_buf_36_36
  wire :iob_cpx_data_ca_buf_37_37
  wire :iob_cpx_data_ca_buf_38_38
  wire :iob_cpx_data_ca_buf_39_39
  wire :iob_cpx_data_ca_buf_40_40
  wire :iob_cpx_data_ca_buf_41_41
  wire :iob_cpx_data_ca_buf_42_42
  wire :iob_cpx_data_ca_buf_43_43
  wire :iob_cpx_data_ca_buf_44_44
  wire :iob_cpx_data_ca_buf_45_45
  wire :iob_cpx_data_ca_buf_46_46
  wire :iob_cpx_data_ca_buf_47_47
  wire :iob_cpx_data_ca_buf_48_48
  wire :iob_cpx_data_ca_buf_49_49
  wire :iob_cpx_data_ca_buf_50_50
  wire :iob_cpx_data_ca_buf_51_51
  wire :iob_cpx_data_ca_buf_52_52
  wire :iob_cpx_data_ca_buf_53_53
  wire :iob_cpx_data_ca_buf_54_54
  wire :iob_cpx_data_ca_buf_55_55
  wire :iob_cpx_data_ca_buf_56_56
  wire :iob_cpx_data_ca_buf_57_57
  wire :iob_cpx_data_ca_buf_58_58
  wire :iob_cpx_data_ca_buf_59_59
  wire :iob_cpx_data_ca_buf_60_60
  wire :iob_cpx_data_ca_buf_61_61
  wire :iob_cpx_data_ca_buf_62_62
  wire :iob_cpx_data_ca_buf_63_63
  wire :iob_cpx_data_ca_buf_64_64
  wire :iob_cpx_data_ca_buf_65_65
  wire :iob_cpx_data_ca_buf_66_66
  wire :iob_cpx_data_ca_buf_67_67
  wire :iob_cpx_data_ca_buf_68_68
  wire :iob_cpx_data_ca_buf_69_69
  wire :iob_cpx_data_ca_buf_70_70
  wire :iob_cpx_data_ca_buf_71_71
  wire :iob_cpx_data_ca_buf_72_72
  wire :iob_cpx_data_ca_buf_73_73
  wire :iob_cpx_data_ca_buf_74_74
  wire :iob_cpx_data_ca_buf_75_75
  wire :iob_cpx_data_ca_buf_76_76
  wire :iob_cpx_data_ca_buf_77_77
  wire :iob_cpx_data_ca_buf_78_78
  wire :iob_cpx_data_ca_buf_79_79
  wire :iob_cpx_data_ca_buf_80_80
  wire :iob_cpx_data_ca_buf_81_81
  wire :iob_cpx_data_ca_buf_82_82
  wire :iob_cpx_data_ca_buf_83_83
  wire :iob_cpx_data_ca_buf_84_84
  wire :iob_cpx_data_ca_buf_85_85
  wire :iob_cpx_data_ca_buf_86_86
  wire :iob_cpx_data_ca_buf_87_87
  wire :iob_cpx_data_ca_buf_88_88
  wire :iob_cpx_data_ca_buf_89_89
  wire :iob_cpx_data_ca_buf_90_90
  wire :iob_cpx_data_ca_buf_91_91
  wire :iob_cpx_data_ca_buf_92_92
  wire :iob_cpx_data_ca_buf_93_93
  wire :iob_cpx_data_ca_buf_94_94
  wire :iob_cpx_data_ca_buf_95_95
  wire :iob_cpx_data_ca_buf_96_96
  wire :iob_cpx_data_ca_buf_97_97
  wire :iob_cpx_data_ca_buf_98_98
  wire :iob_cpx_data_ca_buf_99_99
  wire :iob_cpx_data_ca_buf_100_100
  wire :iob_cpx_data_ca_buf_101_101
  wire :iob_cpx_data_ca_buf_102_102
  wire :iob_cpx_data_ca_buf_103_103
  wire :iob_cpx_data_ca_buf_104_104
  wire :iob_cpx_data_ca_buf_105_105
  wire :iob_cpx_data_ca_buf_106_106
  wire :iob_cpx_data_ca_buf_107_107
  wire :iob_cpx_data_ca_buf_108_108
  wire :iob_cpx_data_ca_buf_109_109
  wire :iob_cpx_data_ca_buf_110_110
  wire :iob_cpx_data_ca_buf_111_111
  wire :iob_cpx_data_ca_buf_112_112
  wire :iob_cpx_data_ca_buf_113_113
  wire :iob_cpx_data_ca_buf_114_114
  wire :iob_cpx_data_ca_buf_115_115
  wire :iob_cpx_data_ca_buf_116_116
  wire :iob_cpx_data_ca_buf_117_117
  wire :iob_cpx_data_ca_buf_118_118
  wire :iob_cpx_data_ca_buf_119_119
  wire :iob_cpx_data_ca_buf_120_120
  wire :iob_cpx_data_ca_buf_121_121
  wire :iob_cpx_data_ca_buf_122_122
  wire :iob_cpx_data_ca_buf_123_123
  wire :iob_cpx_data_ca_buf_124_124
  wire :iob_cpx_data_ca_buf_125_125
  wire :iob_cpx_data_ca_buf_126_126
  wire :iob_cpx_data_ca_buf_127_127
  wire :iob_cpx_data_ca_buf_128_128
  wire :iob_cpx_data_ca_buf_129_129
  wire :iob_cpx_data_ca_buf_130_130
  wire :iob_cpx_data_ca_buf_131_131
  wire :iob_cpx_data_ca_buf_132_132
  wire :iob_cpx_data_ca_buf_133_133
  wire :iob_cpx_data_ca_buf_134_134
  wire :iob_cpx_data_ca_buf_135_135
  wire :iob_cpx_data_ca_buf_136_136
  wire :iob_cpx_data_ca_buf_137_137
  wire :iob_cpx_data_ca_buf_138_138
  wire :iob_cpx_data_ca_buf_139_139
  wire :iob_cpx_data_ca_buf_140_140
  wire :iob_cpx_data_ca_buf_141_141
  wire :iob_cpx_data_ca_buf_142_142
  wire :iob_cpx_data_ca_buf_143_143
  wire :iob_cpx_data_ca_buf_144_144
  wire :iob_cpx_req_cq_buf_0_0
  wire :iob_cpx_req_cq_buf_1_1
  wire :iob_cpx_req_cq_buf_2_2
  wire :iob_cpx_req_cq_buf_3_3
  wire :iob_cpx_req_cq_buf_4_4
  wire :iob_cpx_req_cq_buf_5_5
  wire :iob_cpx_req_cq_buf_6_6
  wire :iob_cpx_req_cq_buf_7_7
  wire :iob_jbi_pio_data_buf_0_0
  wire :iob_jbi_pio_data_buf_1_1
  wire :iob_jbi_pio_data_buf_2_2
  wire :iob_jbi_pio_data_buf_3_3
  wire :iob_jbi_pio_data_buf_4_4
  wire :iob_jbi_pio_data_buf_5_5
  wire :iob_jbi_pio_data_buf_6_6
  wire :iob_jbi_pio_data_buf_7_7
  wire :iob_jbi_pio_data_buf_8_8
  wire :iob_jbi_pio_data_buf_9_9
  wire :iob_jbi_pio_data_buf_10_10
  wire :iob_jbi_pio_data_buf_11_11
  wire :iob_jbi_pio_data_buf_12_12
  wire :iob_jbi_pio_data_buf_13_13
  wire :iob_jbi_pio_data_buf_14_14
  wire :iob_jbi_pio_data_buf_15_15
  wire :iob_jbi_pio_data_buf_16_16
  wire :iob_jbi_pio_data_buf_17_17
  wire :iob_jbi_pio_data_buf_18_18
  wire :iob_jbi_pio_data_buf_19_19
  wire :iob_jbi_pio_data_buf_20_20
  wire :iob_jbi_pio_data_buf_21_21
  wire :iob_jbi_pio_data_buf_22_22
  wire :iob_jbi_pio_data_buf_23_23
  wire :iob_jbi_pio_data_buf_24_24
  wire :iob_jbi_pio_data_buf_25_25
  wire :iob_jbi_pio_data_buf_26_26
  wire :iob_jbi_pio_data_buf_27_27
  wire :iob_jbi_pio_data_buf_28_28
  wire :iob_jbi_pio_data_buf_29_29
  wire :iob_jbi_pio_data_buf_30_30
  wire :iob_jbi_pio_data_buf_31_31
  wire :iob_jbi_pio_data_buf_32_32
  wire :iob_jbi_pio_data_buf_33_33
  wire :iob_jbi_pio_data_buf_34_34
  wire :iob_jbi_pio_data_buf_35_35
  wire :iob_jbi_pio_data_buf_36_36
  wire :iob_jbi_pio_data_buf_37_37
  wire :iob_jbi_pio_data_buf_38_38
  wire :iob_jbi_pio_data_buf_39_39
  wire :iob_jbi_pio_data_buf_40_40
  wire :iob_jbi_pio_data_buf_41_41
  wire :iob_jbi_pio_data_buf_42_42
  wire :iob_jbi_pio_data_buf_43_43
  wire :iob_jbi_pio_data_buf_44_44
  wire :iob_jbi_pio_data_buf_45_45
  wire :iob_jbi_pio_data_buf_46_46
  wire :iob_jbi_pio_data_buf_47_47
  wire :iob_jbi_pio_data_buf_48_48
  wire :iob_jbi_pio_data_buf_49_49
  wire :iob_jbi_pio_data_buf_50_50
  wire :iob_jbi_pio_data_buf_51_51
  wire :iob_jbi_pio_data_buf_52_52
  wire :iob_jbi_pio_data_buf_53_53
  wire :iob_jbi_pio_data_buf_54_54
  wire :iob_jbi_pio_data_buf_55_55
  wire :iob_jbi_pio_data_buf_56_56
  wire :iob_jbi_pio_data_buf_57_57
  wire :iob_jbi_pio_data_buf_58_58
  wire :iob_jbi_pio_data_buf_59_59
  wire :iob_jbi_pio_data_buf_60_60
  wire :iob_jbi_pio_data_buf_61_61
  wire :iob_jbi_pio_data_buf_62_62
  wire :iob_jbi_pio_data_buf_63_63
  wire :iob_jbi_dbg_lo_data_buf_0_0
  wire :iob_jbi_dbg_lo_data_buf_1_1
  wire :iob_jbi_dbg_lo_data_buf_2_2
  wire :iob_jbi_dbg_lo_data_buf_3_3
  wire :iob_jbi_dbg_lo_data_buf_4_4
  wire :iob_jbi_dbg_lo_data_buf_5_5
  wire :iob_jbi_dbg_lo_data_buf_6_6
  wire :iob_jbi_dbg_lo_data_buf_7_7
  wire :iob_jbi_dbg_lo_data_buf_8_8
  wire :iob_jbi_dbg_lo_data_buf_9_9
  wire :iob_jbi_dbg_lo_data_buf_10_10
  wire :iob_jbi_dbg_lo_data_buf_11_11
  wire :iob_jbi_dbg_lo_data_buf_12_12
  wire :iob_jbi_dbg_lo_data_buf_13_13
  wire :iob_jbi_dbg_lo_data_buf_14_14
  wire :iob_jbi_dbg_lo_data_buf_15_15
  wire :iob_jbi_dbg_lo_data_buf_16_16
  wire :iob_jbi_dbg_lo_data_buf_17_17
  wire :iob_jbi_dbg_lo_data_buf_18_18
  wire :iob_jbi_dbg_lo_data_buf_19_19
  wire :iob_jbi_dbg_lo_data_buf_20_20
  wire :iob_jbi_dbg_lo_data_buf_21_21
  wire :iob_jbi_dbg_lo_data_buf_22_22
  wire :iob_jbi_dbg_lo_data_buf_23_23
  wire :iob_jbi_dbg_lo_data_buf_24_24
  wire :iob_jbi_dbg_lo_data_buf_25_25
  wire :iob_jbi_dbg_lo_data_buf_26_26
  wire :iob_jbi_dbg_lo_data_buf_27_27
  wire :iob_jbi_dbg_lo_data_buf_28_28
  wire :iob_jbi_dbg_lo_data_buf_29_29
  wire :iob_jbi_dbg_lo_data_buf_30_30
  wire :iob_jbi_dbg_lo_data_buf_31_31
  wire :iob_jbi_dbg_lo_data_buf_32_32
  wire :iob_jbi_dbg_lo_data_buf_33_33
  wire :iob_jbi_dbg_lo_data_buf_34_34
  wire :iob_jbi_dbg_lo_data_buf_35_35
  wire :iob_jbi_dbg_lo_data_buf_36_36
  wire :iob_jbi_dbg_lo_data_buf_37_37
  wire :iob_jbi_dbg_lo_data_buf_38_38
  wire :iob_jbi_dbg_lo_data_buf_39_39
  wire :iob_jbi_dbg_lo_data_buf_40_40
  wire :iob_jbi_dbg_lo_data_buf_41_41
  wire :iob_jbi_dbg_lo_data_buf_42_42
  wire :iob_jbi_dbg_lo_data_buf_43_43
  wire :iob_jbi_dbg_lo_data_buf_44_44
  wire :iob_jbi_dbg_lo_data_buf_45_45
  wire :iob_jbi_dbg_lo_data_buf_46_46
  wire :iob_jbi_dbg_lo_data_buf_47_47
  wire :iob_jbi_dbg_hi_data_buf_0_0
  wire :iob_jbi_dbg_hi_data_buf_1_1
  wire :iob_jbi_dbg_hi_data_buf_2_2
  wire :iob_jbi_dbg_hi_data_buf_3_3
  wire :iob_jbi_dbg_hi_data_buf_4_4
  wire :iob_jbi_dbg_hi_data_buf_5_5
  wire :iob_jbi_dbg_hi_data_buf_6_6
  wire :iob_jbi_dbg_hi_data_buf_7_7
  wire :iob_jbi_dbg_hi_data_buf_8_8
  wire :iob_jbi_dbg_hi_data_buf_9_9
  wire :iob_jbi_dbg_hi_data_buf_10_10
  wire :iob_jbi_dbg_hi_data_buf_11_11
  wire :iob_jbi_dbg_hi_data_buf_12_12
  wire :iob_jbi_dbg_hi_data_buf_13_13
  wire :iob_jbi_dbg_hi_data_buf_14_14
  wire :iob_jbi_dbg_hi_data_buf_15_15
  wire :iob_jbi_dbg_hi_data_buf_16_16
  wire :iob_jbi_dbg_hi_data_buf_17_17
  wire :iob_jbi_dbg_hi_data_buf_18_18
  wire :iob_jbi_dbg_hi_data_buf_19_19
  wire :iob_jbi_dbg_hi_data_buf_20_20
  wire :iob_jbi_dbg_hi_data_buf_21_21
  wire :iob_jbi_dbg_hi_data_buf_22_22
  wire :iob_jbi_dbg_hi_data_buf_23_23
  wire :iob_jbi_dbg_hi_data_buf_24_24
  wire :iob_jbi_dbg_hi_data_buf_25_25
  wire :iob_jbi_dbg_hi_data_buf_26_26
  wire :iob_jbi_dbg_hi_data_buf_27_27
  wire :iob_jbi_dbg_hi_data_buf_28_28
  wire :iob_jbi_dbg_hi_data_buf_29_29
  wire :iob_jbi_dbg_hi_data_buf_30_30
  wire :iob_jbi_dbg_hi_data_buf_31_31
  wire :iob_jbi_dbg_hi_data_buf_32_32
  wire :iob_jbi_dbg_hi_data_buf_33_33
  wire :iob_jbi_dbg_hi_data_buf_34_34
  wire :iob_jbi_dbg_hi_data_buf_35_35
  wire :iob_jbi_dbg_hi_data_buf_36_36
  wire :iob_jbi_dbg_hi_data_buf_37_37
  wire :iob_jbi_dbg_hi_data_buf_38_38
  wire :iob_jbi_dbg_hi_data_buf_39_39
  wire :iob_jbi_dbg_hi_data_buf_40_40
  wire :iob_jbi_dbg_hi_data_buf_41_41
  wire :iob_jbi_dbg_hi_data_buf_42_42
  wire :iob_jbi_dbg_hi_data_buf_43_43
  wire :iob_jbi_dbg_hi_data_buf_44_44
  wire :iob_jbi_dbg_hi_data_buf_45_45
  wire :iob_jbi_dbg_hi_data_buf_46_46
  wire :iob_jbi_dbg_hi_data_buf_47_47
  wire :iob_jbi_spi_data_buf_0_0
  wire :iob_jbi_spi_data_buf_1_1
  wire :iob_jbi_spi_data_buf_2_2
  wire :iob_jbi_spi_data_buf_3_3
  wire :jbi_iob_spi_data_buf_0_0
  wire :jbi_iob_spi_data_buf_1_1
  wire :jbi_iob_spi_data_buf_2_2
  wire :jbi_iob_spi_data_buf_3_3
  wire :jbi_iob_pio_data_buf_0_0
  wire :jbi_iob_pio_data_buf_1_1
  wire :jbi_iob_pio_data_buf_2_2
  wire :jbi_iob_pio_data_buf_3_3
  wire :jbi_iob_pio_data_buf_4_4
  wire :jbi_iob_pio_data_buf_5_5
  wire :jbi_iob_pio_data_buf_6_6
  wire :jbi_iob_pio_data_buf_7_7
  wire :jbi_iob_pio_data_buf_8_8
  wire :jbi_iob_pio_data_buf_9_9
  wire :jbi_iob_pio_data_buf_10_10
  wire :jbi_iob_pio_data_buf_11_11
  wire :jbi_iob_pio_data_buf_12_12
  wire :jbi_iob_pio_data_buf_13_13
  wire :jbi_iob_pio_data_buf_14_14
  wire :jbi_iob_pio_data_buf_15_15
  wire :jbi_iob_mondo_data_buf_0_0
  wire :jbi_iob_mondo_data_buf_1_1
  wire :jbi_iob_mondo_data_buf_2_2
  wire :jbi_iob_mondo_data_buf_3_3
  wire :jbi_iob_mondo_data_buf_4_4
  wire :jbi_iob_mondo_data_buf_5_5
  wire :jbi_iob_mondo_data_buf_6_6
  wire :jbi_iob_mondo_data_buf_7_7
  wire :ddr0_sot_31_0, width: 32
  wire :ddr0_sot_71_36, width: 36
  wire :ddr0_sot_119_76, width: 44
  wire :ddr0_sot_143_124, width: 20
  wire :par_scan_head_0_0
  wire :par_scan_head_1_1
  wire :par_scan_head_2_2
  wire :par_scan_head_3_3
  wire :par_scan_head_4_4
  wire :par_scan_head_5_5
  wire :par_scan_head_6_6
  wire :par_scan_head_7_7
  wire :par_scan_head_8_8
  wire :par_scan_head_9_9
  wire :par_scan_head_10_10
  wire :par_scan_head_11_11
  wire :par_scan_head_12_12
  wire :par_scan_head_13_13
  wire :par_scan_head_14_14
  wire :par_scan_head_15_15
  wire :par_scan_head_16_16
  wire :par_scan_head_17_17
  wire :par_scan_head_18_18
  wire :par_scan_head_19_19
  wire :par_scan_head_20_20
  wire :par_scan_head_21_21
  wire :par_scan_head_22_22
  wire :par_scan_head_23_23
  wire :par_scan_head_24_24
  wire :par_scan_head_25_25
  wire :par_scan_head_26_26
  wire :par_scan_head_27_27
  wire :par_scan_head_28_28
  wire :par_scan_head_29_29
  wire :par_scan_head_30_30
  wire :ser_scan_out_0_0
  wire :ser_scan_out_1_1
  wire :ser_scan_out_2_2
  wire :ser_scan_out_3_3
  wire :ser_scan_out_4_4
  wire :ser_scan_out_5_5
  wire :ser_scan_out_6_6
  wire :ser_scan_out_7_7
  wire :ser_scan_out_8_8
  wire :ser_scan_out_9_9
  wire :ser_scan_out_10_10
  wire :ser_scan_out_11_11
  wire :ser_scan_out_12_12
  wire :ser_scan_out_13_13
  wire :ser_scan_out_14_14
  wire :ser_scan_out_15_15
  wire :ser_scan_out_16_16
  wire :ser_scan_out_17_17
  wire :ser_scan_out_18_18
  wire :ser_scan_out_19_19
  wire :ser_scan_out_20_20
  wire :ser_scan_out_21_21
  wire :ser_scan_out_22_22
  wire :ser_scan_out_23_23
  wire :ser_scan_out_24_24
  wire :ser_scan_out_25_25
  wire :ser_scan_out_26_26
  wire :ser_scan_out_27_27
  wire :ser_scan_out_28_28
  wire :ser_scan_out_29_29
  wire :ser_scan_out_30_30
  wire :ddr0_afi_1_0, width: 2
  wire :ddr0_afi_31_3, width: 29
  wire :ddr0_afi_33_33
  wire :ddr0_afi_71_35, width: 37
  wire :ddr0_afi_73_73
  wire :ddr0_afi_101_75, width: 27
  wire :ddr0_afi_106_103, width: 4
  wire :ddr0_afi_107_107
  wire :ddr0_afi_109_109
  wire :ddr0_afi_111_111
  wire :ddr0_afi_113_113
  wire :ddr0_afi_115_115
  wire :ddr0_afi_117_117
  wire :ddr0_afi_119_119
  wire :ddr0_afi_121_121
  wire :ddr0_afi_123_123
  wire :ddr0_afi_125_125
  wire :ddr0_afi_127_127
  wire :ddr0_afi_129_129
  wire :ddr0_afi_143_131, width: 13
  wire :afi_rt_data_in_0_0
  wire :afi_rt_data_in_1_1
  wire :afi_rt_data_in_2_2
  wire :afi_rt_data_in_3_3
  wire :afi_rt_data_in_4_4
  wire :afi_rt_data_in_5_5
  wire :afi_rt_data_in_6_6
  wire :afi_rt_data_in_7_7
  wire :afi_rt_data_in_8_8
  wire :afi_rt_data_in_9_9
  wire :afi_rt_data_in_10_10
  wire :afi_rt_data_in_11_11
  wire :afi_rt_data_in_12_12
  wire :afi_rt_data_in_13_13
  wire :afi_rt_data_in_14_14
  wire :afi_rt_data_in_15_15
  wire :afi_rt_data_in_16_16
  wire :afi_rt_data_in_17_17
  wire :afi_rt_data_in_18_18
  wire :afi_rt_data_in_19_19
  wire :afi_rt_data_in_20_20
  wire :afi_rt_data_in_21_21
  wire :afi_rt_data_in_22_22
  wire :afi_rt_data_in_23_23
  wire :afi_rt_data_in_24_24
  wire :afi_rt_data_in_25_25
  wire :afi_rt_data_in_26_26
  wire :afi_rt_data_in_27_27
  wire :afi_rt_data_in_28_28
  wire :afi_rt_data_in_29_29
  wire :afi_rt_data_in_30_30
  wire :afi_rt_data_in_31_31
  wire :afi_rng_ctl_0_0
  wire :afi_rng_ctl_1_1
  wire :afi_rng_ctl_2_2
  wire :afi_tsr_tsel_0_0
  wire :afi_tsr_tsel_1_1
  wire :afi_tsr_tsel_2_2
  wire :afi_tsr_tsel_3_3
  wire :afi_tsr_tsel_4_4
  wire :afi_tsr_tsel_5_5
  wire :afi_tsr_tsel_6_6
  wire :afi_tsr_tsel_7_7
  wire :ddr1_sot_47_4, width: 44
  wire :ddr1_sot_87_52, width: 36
  wire :ddr1_sot_143_92, width: 52
  wire :ddr1_afi_1_1
  wire :ddr1_afi_3_3
  wire :ddr1_afi_5_5
  wire :ddr1_afi_7_7
  wire :ddr1_afi_9_9
  wire :ddr1_afi_11_11
  wire :ddr1_afi_13_13
  wire :ddr1_afi_15_15
  wire :ddr1_afi_17_17
  wire :ddr1_afi_23_19, width: 5
  wire :ddr1_afi_25_25
  wire :ddr1_afi_27_27
  wire :ddr1_afi_29_29
  wire :ddr1_afi_31_31
  wire :ddr1_afi_33_33
  wire :ddr1_afi_39_35, width: 5
  wire :ddr1_afi_41_41
  wire :ddr1_afi_43_43
  wire :ddr1_afi_45_45
  wire :ddr1_afi_47_47
  wire :ddr1_afi_49_49
  wire :ddr1_afi_51_51
  wire :ddr1_afi_53_53
  wire :ddr1_afi_63_55, width: 9
  wire :ddr1_afi_67_65, width: 3
  wire :ddr1_afi_69_69
  wire :ddr1_afi_73_71, width: 3
  wire :ddr1_afi_87_75, width: 13
  wire :ddr1_afi_89_89
  wire :ddr1_afi_103_91, width: 13
  wire :ddr1_afi_143_105, width: 39
  wire :afi_tsr_div_0_0
  wire :afi_tsr_div_1_1
  wire :afi_tsr_div_2_2
  wire :afi_tsr_div_3_3
  wire :afi_tsr_div_4_4
  wire :afi_tsr_div_5_5
  wire :afi_tsr_div_6_6
  wire :afi_tsr_div_7_7
  wire :afi_tsr_div_8_8
  wire :afi_pll_div2_0_0
  wire :afi_pll_div2_1_1
  wire :afi_pll_div2_2_2
  wire :afi_pll_div2_3_3
  wire :afi_pll_div2_4_4
  wire :afi_pll_div2_5_5
  wire :ddr2_sot_15_0, width: 16
  wire :ddr2_sot_31_18, width: 14
  wire :ddr2_sot_63_36, width: 28
  wire :ddr2_sot_87_68, width: 20
  wire :ddr2_sot_143_92, width: 52
  wire :ddr2_afi_1_0, width: 2
  wire :ddr2_afi_15_3, width: 13
  wire :ddr2_afi_31_17, width: 15
  wire :ddr2_afi_33_33
  wire :ddr2_afi_63_35, width: 29
  wire :ddr2_afi_65_65
  wire :ddr2_afi_87_67, width: 21
  wire :ddr2_afi_89_89
  wire :ddr2_afi_143_91, width: 53
  wire :ddr3_sot_31_0, width: 32
  wire :ddr3_sot_47_36, width: 12
  wire :ddr3_sot_71_52, width: 20
  wire :ddr3_sot_143_76, width: 68
  wire :ddr3_afi_31_0, width: 32
  wire :ddr3_afi_33_33
  wire :ddr3_afi_47_35, width: 13
  wire :ddr3_afi_49_49
  wire :ddr3_afi_71_51, width: 21
  wire :ddr3_afi_73_73
  wire :ddr3_afi_87_75, width: 13
  wire :ddr3_afi_89_89
  wire :ddr3_afi_103_91, width: 13
  wire :ddr3_afi_105_105
  wire :ddr3_afi_119_107, width: 13
  wire :ddr3_afi_143_121, width: 23
  wire :jbusr_sot_11_0, width: 12
  wire :jbusr_sot_32_14, width: 19
  wire :jbusr_sot_36_35, width: 2
  wire :jbusr_sot_56_39, width: 18
  wire :jbusl_sot_46_0, width: 47
  wire :jbusl_sot_50_49, width: 2
  wire :jbusl_sot_70_53, width: 18
  wire :dbg_sot_70_2, width: 69
  wire :SPARE_DBG_PAD_out_0_0
  wire :SPARE_DBG_PAD_out_23_1, width: 23
  wire :SPARE_DBG_PAD_oe_0_0
  wire :SPARE_DBG_PAD_oe_23_1, width: 23
  wire :SPARE_DBG_PAD_invalid_0_0
  wire :SPARE_DBG_PAD_invalid_23_1, width: 23
  wire :dbg_to_core_unused_46_0, width: 47
  wire :dbg_to_core_unused_70_48, width: 23

  instance :pad_diode0, BwTempDiode
  port :pad_diode0_b => [:pad_diode0, :b]
  port :pad_diode0_c => [:pad_diode0, :c]
  port :pad_diode0_e => [:pad_diode0, :e]

  instance :pad_diode1, BwTempDiode
  port :pad_diode1_b => [:pad_diode1, :b]
  port :pad_diode1_c => [:pad_diode1, :c]
  port :pad_diode1_e => [:pad_diode1, :e]

  instance :ctu, Ctu
  port :phase_10ps => [:ctu, :phase_10ps]
  port :physical_accelerate => [:ctu, :physical_accelerate]
  port :physical_dram_queue_empty => [:ctu, :physical_dram_queue_empty]
  port :physical_rng_step => [:ctu, :physical_rng_step]
  port :pll_raw_clock => [:ctu, :pll_raw_clock]
  port :pll_vco_clock => [:ctu, :pll_vco_clock]
  port [:ctu, :pll_feedback] => :pll_feedback
  port [:ctu, :pll_bypassed] => :pll_bypassed
  port [:ctu, :pll_reset_n] => :pll_reset_n
  port [:ctu, :tap_iob_vld] => :tap_iob_vld
  port [:ctu, :tap_iob_stall] => :tap_iob_stall
  port [:ctu, :tap_iob_data] => :ctu_tap_iob_data
  port [:ctu, :pscan_select] => :pscan_select
  port [:ctu, :jbus_grst_out_l] => :jbus_grst_l
  port [:ctu, :jbus_gdbginit_out_l] => :jbus_gdbginit_l
  port [:ctu, :jbus_gclk_out] => :jbus_gclk
  port [:ctu, :jbus_gclk_dup_out] => :jbus_gclk_dup_out
  port [:ctu, :jbus_arst_l] => :jbus_arst_l
  port [:ctu, :jbus_adbginit_l] => :jbus_adbginit_l
  port [:ctu, :global_scan_bypass_en] => :global_scan_bypass_en
  port [:ctu, :dram_grst_out_l] => :dram_grst_l
  port [:ctu, :dram_gdbginit_out_l] => :dram_gdbginit_l
  port [:ctu, :dram_gclk_out] => :dram_gclk
  port [:ctu, :dram_arst_l] => :dram_arst_l
  port [:ctu, :dram_adbginit_l] => :dram_adbginit_l
  port [:ctu, :ctu_tst_scan_disable] => :ctu_tst_scan_disable
  port [:ctu, :ctu_spc_sscan_tid] => :ctu_ctu_spc_sscan_tid
  port [:ctu, :ctu_spc_const_maskid] => :ctu_ctu_spc_const_maskid
  port [:ctu, :ctu_spc7_tck] => :ctu_spc7_tck
  port [:ctu, :ctu_spc7_sscan_se] => :ctu_spc7_sscan_se
  port [:ctu, :ctu_spc7_mbisten] => :ctu_spc7_mbisten
  port [:ctu, :ctu_spc7_cmp_cken] => :ctu_spc7_cmp_cken
  port [:ctu, :ctu_spc6_tck] => :ctu_spc6_tck
  port [:ctu, :ctu_spc6_sscan_se] => :ctu_spc6_sscan_se
  port [:ctu, :ctu_spc6_mbisten] => :ctu_spc6_mbisten
  port [:ctu, :ctu_spc6_cmp_cken] => :ctu_spc6_cmp_cken
  port [:ctu, :ctu_spc5_tck] => :ctu_spc5_tck
  port [:ctu, :ctu_spc5_sscan_se] => :ctu_spc5_sscan_se
  port [:ctu, :ctu_spc5_mbisten] => :ctu_spc5_mbisten
  port [:ctu, :ctu_spc5_cmp_cken] => :ctu_spc5_cmp_cken
  port [:ctu, :ctu_spc4_tck] => :ctu_spc4_tck
  port [:ctu, :ctu_spc4_sscan_se] => :ctu_spc4_sscan_se
  port [:ctu, :ctu_spc4_mbisten] => :ctu_spc4_mbisten
  port [:ctu, :ctu_spc4_cmp_cken] => :ctu_spc4_cmp_cken
  port [:ctu, :ctu_spc3_tck] => :ctu_spc3_tck
  port [:ctu, :ctu_spc3_sscan_se] => :ctu_spc3_sscan_se
  port [:ctu, :ctu_spc3_mbisten] => :ctu_spc3_mbisten
  port [:ctu, :ctu_spc3_cmp_cken] => :ctu_spc3_cmp_cken
  port [:ctu, :ctu_spc2_tck] => :ctu_spc2_tck
  port [:ctu, :ctu_spc2_sscan_se] => :ctu_spc2_sscan_se
  port [:ctu, :ctu_spc2_mbisten] => :ctu_spc2_mbisten
  port [:ctu, :ctu_spc2_cmp_cken] => :ctu_spc2_cmp_cken
  port [:ctu, :ctu_spc1_tck] => :ctu_spc1_tck
  port [:ctu, :ctu_spc1_sscan_se] => :ctu_spc1_sscan_se
  port [:ctu, :ctu_spc1_mbisten] => :ctu_spc1_mbisten
  port [:ctu, :ctu_spc1_cmp_cken] => :ctu_spc1_cmp_cken
  port [:ctu, :ctu_spc0_tck] => :ctu_spc0_tck
  port [:ctu, :ctu_spc0_sscan_se] => :ctu_spc0_sscan_se
  port [:ctu, :ctu_spc0_mbisten] => :ctu_spc0_mbisten
  port [:ctu, :ctu_spc0_cmp_cken] => :ctu_spc0_cmp_cken
  port [:ctu, :ctu_sctag3_mbisten] => :ctu_sctag3_mbisten
  port [:ctu, :ctu_sctag3_cmp_cken] => :ctu_sctag3_cmp_cken
  port [:ctu, :ctu_sctag2_mbisten] => :ctu_sctag2_mbisten
  port [:ctu, :ctu_sctag2_cmp_cken] => :ctu_sctag2_cmp_cken
  port [:ctu, :ctu_sctag1_mbisten] => :ctu_sctag1_mbisten
  port [:ctu, :ctu_sctag1_cmp_cken] => :ctu_sctag1_cmp_cken
  port [:ctu, :ctu_sctag0_mbisten] => :ctu_sctag0_mbisten
  port [:ctu, :ctu_sctag0_cmp_cken] => :ctu_sctag0_cmp_cken
  port [:ctu, :ctu_scdata3_cmp_cken] => :ctu_scdata3_cmp_cken
  port [:ctu, :ctu_scdata2_cmp_cken] => :ctu_scdata2_cmp_cken
  port [:ctu, :ctu_scdata1_cmp_cken] => :ctu_scdata1_cmp_cken
  port [:ctu, :ctu_scdata0_cmp_cken] => :ctu_scdata0_cmp_cken
  port [:ctu, :ctu_pads_sscan_update] => :ctu_pads_sscan_update
  port [:ctu, :ctu_pads_bso] => :ctu_ddr1_bso
  port [:ctu, :ctu_misc_update_dr] => :ctu_misc_update_dr
  port [:ctu, :ctu_misc_shift_dr] => :ctu_misc_shift_dr
  port [:ctu, :ctu_misc_mode_ctl] => :ctu_misc_mode_ctl
  port [:ctu, :ctu_misc_jbus_cken] => :ctu_misc_jbus_cken
  port [:ctu, :ctu_misc_hiz_l] => :ctu_misc_hiz_l
  port [:ctu, :ctu_misc_clock_dr] => :ctu_misc_clock_dr
  port [:ctu, :ctu_jbusr_update_dr] => :ctu_jbusr_update_dr
  port [:ctu, :ctu_jbusr_shift_dr] => :ctu_jbusr_shift_dr
  port [:ctu, :ctu_jbusr_mode_ctl] => :ctu_jbusr_mode_ctl
  port [:ctu, :ctu_jbusr_jbus_cken] => :ctu_jbusr_jbus_cken
  port [:ctu, :ctu_jbusr_hiz_l] => :ctu_jbusr_hiz_l
  port [:ctu, :ctu_jbusr_clock_dr] => :ctu_jbusr_clock_dr
  port [:ctu, :ctu_jbusl_update_dr] => :ctu_jbusl_update_dr
  port [:ctu, :ctu_jbusl_shift_dr] => :ctu_jbusl_shift_dr
  port [:ctu, :ctu_jbusl_mode_ctl] => :ctu_jbusl_mode_ctl
  port [:ctu, :ctu_jbusl_jbus_cken] => :ctu_jbusl_jbus_cken
  port [:ctu, :ctu_jbusl_hiz_l] => :ctu_jbusl_hiz_l
  port [:ctu, :ctu_jbusl_clock_dr] => :ctu_jbusl_clock_dr
  port [:ctu, :ctu_jbi_jbus_cken] => :ctu_jbi_jbus_cken
  port [:ctu, :ctu_jbi_cmp_cken] => :ctu_jbi_cmp_cken
  port [:ctu, :ctu_iob_wake_thr] => :ctu_iob_wake_thr
  port [:ctu, :ctu_iob_resetstat_wr] => :ctu_iob_resetstat_wr
  port [:ctu, :ctu_iob_resetstat] => :ctu_ctu_iob_resetstat
  port [:ctu, :ctu_iob_jbus_cken] => :ctu_iob_jbus_cken
  port [:ctu, :ctu_iob_cmp_cken] => :ctu_iob_cmp_cken
  port [:ctu, :ctu_io_tsr_testio] => :ctu_ctu_io_tsr_testio
  port [:ctu, :ctu_io_tdo_en] => :ctu_io_tdo_en
  port [:ctu, :ctu_io_tdo] => :ctu_io_tdo
  port [:ctu, :ctu_io_j_err] => :ctu_io_j_err
  port [:ctu, :ctu_io_clkobs] => :ctu_ctu_io_clkobs
  port [:ctu, :ctu_global_snap] => :ctu_global_snap
  port [:ctu, :ctu_fpu_so] => :ctu_rtop2_so
  port [:ctu, :ctu_fpu_cmp_cken] => :ctu_fpu_cmp_cken
  port [:ctu, :ctu_efc_updatedr] => :ctu_efc_updatedr
  port [:ctu, :ctu_efc_tck] => :ctu_efc_tck
  port [:ctu, :ctu_efc_shiftdr] => :ctu_efc_shiftdr
  port [:ctu, :ctu_efc_rowaddr] => :ctu_ctu_efc_rowaddr
  port [:ctu, :ctu_efc_read_mode] => :ctu_ctu_efc_read_mode
  port [:ctu, :ctu_efc_read_en] => :ctu_efc_read_en
  port [:ctu, :ctu_efc_jbus_cken] => :ctu_efc_jbus_cken
  port [:ctu, :ctu_efc_fuse_bypass] => :ctu_efc_fuse_bypass
  port [:ctu, :ctu_efc_dest_sample] => :ctu_efc_dest_sample
  port [:ctu, :ctu_efc_data_in] => :ctu_efc_data_in
  port [:ctu, :ctu_efc_coladdr] => :ctu_ctu_efc_coladdr
  port [:ctu, :ctu_efc_capturedr] => :ctu_efc_capturedr
  port [:ctu, :ctu_dram_selfrsh] => :ctu_dram_selfrsh
  port [:ctu, :ctu_dram13_jbus_cken] => :ctu_dram13_jbus_cken
  port [:ctu, :ctu_dram13_dram_cken] => :ctu_dram13_dram_cken
  port [:ctu, :ctu_dram13_cmp_cken] => :ctu_dram13_cmp_cken
  port [:ctu, :ctu_dram02_jbus_cken] => :ctu_dram02_jbus_cken
  port [:ctu, :ctu_dram02_dram_cken] => :ctu_dram02_dram_cken
  port [:ctu, :ctu_dram02_cmp_cken] => :ctu_dram02_cmp_cken
  port [:ctu, :ctu_dll3_byp_val] => :ctu_ctu_dll3_byp_val
  port [:ctu, :ctu_dll3_byp_l] => :ctu_dll3_byp_l
  port [:ctu, :ctu_dll2_byp_val] => :ctu_ctu_dll2_byp_val
  port [:ctu, :ctu_dll2_byp_l] => :ctu_dll2_byp_l
  port [:ctu, :ctu_dll1_byp_val] => :ctu_ctu_dll1_byp_val
  port [:ctu, :ctu_dll1_byp_l] => :ctu_dll1_byp_l
  port [:ctu, :ctu_dll0_byp_val] => :ctu_ctu_dll0_byp_val
  port [:ctu, :ctu_dll0_byp_l] => :ctu_dll0_byp_l
  port [:ctu, :ctu_debug_update_dr] => :ctu_debug_update_dr
  port [:ctu, :ctu_debug_shift_dr] => :ctu_debug_shift_dr
  port [:ctu, :ctu_debug_mode_ctl] => :ctu_debug_mode_ctl
  port [:ctu, :ctu_debug_hiz_l] => :ctu_debug_hiz_l
  port [:ctu, :ctu_debug_clock_dr] => :ctu_debug_clock_dr
  port [:ctu, :ctu_ddr_testmode_l] => :ctu_ddr_testmode_l
  port [:ctu, :ctu_ddr3_update_dr] => :ctu_ddr3_update_dr
  port [:ctu, :ctu_ddr3_shift_dr] => :ctu_ddr3_shift_dr
  port [:ctu, :ctu_ddr3_mode_ctl] => :ctu_ddr3_mode_ctl
  port [:ctu, :ctu_ddr3_iodll_rst_l] => :ctu_ddr3_iodll_rst_l
  port [:ctu, :ctu_ddr3_hiz_l] => :ctu_ddr3_hiz_l
  port [:ctu, :ctu_ddr3_dram_cken] => :ctu_ddr3_dram_cken
  port [:ctu, :ctu_ddr3_dll_delayctr] => :ctu_ctu_ddr3_dll_delayctr
  port [:ctu, :ctu_ddr3_clock_dr] => :ctu_ddr3_clock_dr
  port [:ctu, :ctu_ddr2_update_dr] => :ctu_ddr2_update_dr
  port [:ctu, :ctu_ddr2_shift_dr] => :ctu_ddr2_shift_dr
  port [:ctu, :ctu_ddr2_mode_ctl] => :ctu_ddr2_mode_ctl
  port [:ctu, :ctu_ddr2_iodll_rst_l] => :ctu_ddr2_iodll_rst_l
  port [:ctu, :ctu_ddr2_hiz_l] => :ctu_ddr2_hiz_l
  port [:ctu, :ctu_ddr2_dram_cken] => :ctu_ddr2_dram_cken
  port [:ctu, :ctu_ddr2_dll_delayctr] => :ctu_ctu_ddr2_dll_delayctr
  port [:ctu, :ctu_ddr2_clock_dr] => :ctu_ddr2_clock_dr
  port [:ctu, :ctu_ddr1_update_dr] => :ctu_ddr1_update_dr
  port [:ctu, :ctu_ddr1_shift_dr] => :ctu_ddr1_shift_dr
  port [:ctu, :ctu_ddr1_mode_ctl] => :ctu_ddr1_mode_ctl
  port [:ctu, :ctu_ddr1_iodll_rst_l] => :ctu_ddr1_iodll_rst_l
  port [:ctu, :ctu_ddr1_hiz_l] => :ctu_ddr1_hiz_l
  port [:ctu, :ctu_ddr1_dram_cken] => :ctu_ddr1_dram_cken
  port [:ctu, :ctu_ddr1_dll_delayctr] => :ctu_ctu_ddr1_dll_delayctr
  port [:ctu, :ctu_ddr1_clock_dr] => :ctu_ddr1_clock_dr
  port [:ctu, :ctu_ddr0_update_dr] => :ctu_ddr0_update_dr
  port [:ctu, :ctu_ddr0_shift_dr] => :ctu_ddr0_shift_dr
  port [:ctu, :ctu_ddr0_mode_ctl] => :ctu_ddr0_mode_ctl
  port [:ctu, :ctu_ddr0_iodll_rst_l] => :ctu_ddr0_iodll_rst_l
  port [:ctu, :ctu_ddr0_hiz_l] => :ctu_ddr0_hiz_l
  port [:ctu, :ctu_ddr0_dram_cken] => :ctu_ddr0_dram_cken
  port [:ctu, :ctu_ddr0_dll_delayctr] => :ctu_ctu_ddr0_dll_delayctr
  port [:ctu, :ctu_ddr0_clock_dr] => :ctu_ddr0_clock_dr
  port [:ctu, :ctu_dbg_jbus_cken] => :ctu_dbg_jbus_cken
  port [:ctu, :ctu_ccx_cmp_cken] => :ctu_ccx_cmp_cken
  port [:ctu, :cmp_gdbginit_out_l] => :cmp_gdbginit_out_l
  port [:ctu, :cmp_gclk_out] => :cmp_gclk
  port [:ctu, :cmp_arst_l] => :cmp_arst_l
  port [:ctu, :cmp_adbginit_l] => :cmp_adbginit_l
  port [:ctu, :clsp_iob_vld] => :clsp_iob_vld
  port [:ctu, :clsp_iob_stall] => :clsp_iob_stall
  port [:ctu, :clsp_iob_data] => :ctu_clsp_iob_data
  port [:ctu, :afo_tsr_dout] => :ctu_afo_tsr_dout
  port [:ctu, :afo_rt_data_out] => :ctu_afo_rt_data_out
  port [:ctu, :afo_rt_ack] => :afo_rt_ack
  port [:ctu, :afo_rng_data] => :afo_rng_data
  port [:ctu, :afo_rng_clk] => :afo_rng_clk
  port [:ctu, :ctu_tst_pre_grst_l] => :ctu_tst_pre_grst_l
  port [:ctu, :global_shift_enable] => :global_shift_enable
  port [:ctu, :ctu_tst_scanmode] => :ctu_tst_scanmode
  port [:ctu, :ctu_tst_macrotest] => :ctu_tst_macrotest
  port [:ctu, :ctu_tst_short_chain] => :ctu_tst_short_chain
  port [:ctu, :ctu_efc_read_start] => :ctu_efc_read_start
  port [:ctu, :ctu_jbi_ssiclk] => :ctu_jbi_ssiclk
  port [:ctu, :ctu_dram_rx_sync_out] => :ctu_dram_rx_sync_out
  port [:ctu, :ctu_dram_tx_sync_out] => :ctu_dram_tx_sync_out
  port [:ctu, :ctu_jbus_rx_sync_out] => :ctu_jbus_rx_sync_out
  port [:ctu, :ctu_jbus_tx_sync_out] => :ctu_jbus_tx_sync_out
  port [:ctu, :cmp_grst_out_l] => :cmp_grst_out_l
  port :spc7_ctu_sscan_out => [:ctu, :spc7_ctu_sscan_out]
  port :spc7_ctu_mbisterr_buf2 => [:ctu, :spc7_ctu_mbisterr]
  port :spc7_ctu_mbistdone_buf2 => [:ctu, :spc7_ctu_mbistdone]
  port :spc6_ctu_sscan_out => [:ctu, :spc6_ctu_sscan_out]
  port :spc6_ctu_mbisterr_buf2 => [:ctu, :spc6_ctu_mbisterr]
  port :spc6_ctu_mbistdone_buf2 => [:ctu, :spc6_ctu_mbistdone]
  port :spc5_ctu_sscan_out => [:ctu, :spc5_ctu_sscan_out]
  port :spc5_ctu_mbisterr_buf2 => [:ctu, :spc5_ctu_mbisterr]
  port :spc5_ctu_mbistdone_buf2 => [:ctu, :spc5_ctu_mbistdone]
  port :spc4_ctu_sscan_out => [:ctu, :spc4_ctu_sscan_out]
  port :spc4_ctu_mbisterr_buf2 => [:ctu, :spc4_ctu_mbisterr]
  port :spc4_ctu_mbistdone_buf2 => [:ctu, :spc4_ctu_mbistdone]
  port :spc3_ctu_sscan_out => [:ctu, :spc3_ctu_sscan_out]
  port :spc3_ctu_mbisterr_buf2 => [:ctu, :spc3_ctu_mbisterr]
  port :spc3_ctu_mbistdone_buf2 => [:ctu, :spc3_ctu_mbistdone]
  port :spc2_ctu_sscan_out => [:ctu, :spc2_ctu_sscan_out]
  port :spc2_ctu_mbisterr_buf2 => [:ctu, :spc2_ctu_mbisterr]
  port :spc2_ctu_mbistdone_buf2 => [:ctu, :spc2_ctu_mbistdone]
  port :spc1_ctu_sscan_out => [:ctu, :spc1_ctu_sscan_out]
  port :spc1_ctu_mbisterr_buf2 => [:ctu, :spc1_ctu_mbisterr]
  port :spc1_ctu_mbistdone_buf2 => [:ctu, :spc1_ctu_mbistdone]
  port :spc0_ctu_sscan_out => [:ctu, :spc0_ctu_sscan_out]
  port :spc0_ctu_mbisterr_buf2 => [:ctu, :spc0_ctu_mbisterr]
  port :spc0_ctu_mbistdone_buf2 => [:ctu, :spc0_ctu_mbistdone]
  port :sctag3_ctu_tr_buf2 => [:ctu, :sctag3_ctu_tr]
  port :sctag3_ctu_mbisterr_buf2 => [:ctu, :sctag3_ctu_mbisterr]
  port :sctag3_ctu_mbistdone_buf2 => [:ctu, :sctag3_ctu_mbistdone]
  port :sctag2_ctu_tr_buf2 => [:ctu, :sctag2_ctu_tr]
  port :ctu_sctag2_ctu_serial_scan_in => [:ctu, :sctag2_ctu_serial_scan_in]
  port :sctag2_ctu_mbisterr_buf2 => [:ctu, :sctag2_ctu_mbisterr]
  port :sctag2_ctu_mbistdone_buf2 => [:ctu, :sctag2_ctu_mbistdone]
  port :sctag1_ctu_tr_buf2 => [:ctu, :sctag1_ctu_tr]
  port :sctag1_ctu_mbisterr_buf2 => [:ctu, :sctag1_ctu_mbisterr]
  port :sctag1_ctu_mbistdone_buf2 => [:ctu, :sctag1_ctu_mbistdone]
  port :sctag0_ctu_tr_buf2 => [:ctu, :sctag0_ctu_tr]
  port :sctag0_ctu_mbisterr_buf2 => [:ctu, :sctag0_ctu_mbisterr]
  port :sctag0_ctu_mbistdone_buf2 => [:ctu, :sctag0_ctu_mbistdone]
  port :rbot2_ctu_so => [:ctu, :pads_ctu_si]
  port :ddr0_ctu_bso => [:ctu, :pads_ctu_bsi]
  port :jbus_grst_l => [:ctu, :jbus_grst_l]
  port :jbus_gclk_dup => [:ctu, :jbus_gclk_dup]
  port :ctu_jbus_gclk_cts => [:ctu, :jbus_gclk_cts]
  port :ctu_jbus_gclk => [:ctu, :jbus_gclk]
  port :jbi_ctu_tr => [:ctu, :jbi_ctu_tr]
  port :iob_tap_vld => [:ctu, :iob_tap_vld]
  port :iob_tap_stall => [:ctu, :iob_tap_stall]
  port :iob_tap_data => [:ctu, :iob_tap_data]
  port :iob_ctu_tr => [:ctu, :iob_ctu_tr]
  port :iob_ctu_l2_tr => [:ctu, :iob_ctu_l2_tr]
  port :iob_ctu_coreavail => [:ctu, :iob_ctu_coreavail]
  port :iob_clsp_vld => [:ctu, :iob_clsp_vld]
  port :iob_clsp_stall => [:ctu, :iob_clsp_stall]
  port :iob_clsp_data => [:ctu, :iob_clsp_data]
  port :io_vreg_selbg_l => [:ctu, :io_vreg_selbg_l]
  port :VDDA => [:ctu, :io_vdda_tsr]
  port :VDDA => [:ctu, :io_vdda_rng]
  port :VDDA => [:ctu, :io_vdda_pll]
  port :io_trst_l => [:ctu, :io_trst_l]
  port :io_tms => [:ctu, :io_tms]
  port :io_test_mode => [:ctu, :io_test_mode]
  port :io_tdi => [:ctu, :io_tdi]
  port :io_tck2 => [:ctu, :io_tck2]
  port :io_tck => [:ctu, :io_tck]
  port :io_pwron_rst_l => [:ctu, :io_pwron_rst_l]
  port :io_pll_char_in => [:ctu, :io_pll_char_in]
  port :io_j_rst_l => [:ctu, :io_j_rst_l]
  port :io_do_bist => [:ctu, :io_do_bist]
  port :io_clk_stretch => [:ctu, :io_clk_stretch]
  port :efc_ctu_data_out => [:ctu, :efc_ctu_data_out]
  port :ctu_dram_gclk_cts => [:ctu, :dram_gclk_cts]
  port :dram13_ctu_tr => [:ctu, :dram13_ctu_tr]
  port :dram02_ctu_tr => [:ctu, :dram02_ctu_tr]
  port :ctu_dll3_ctu_ctrl => [:ctu, :dll3_ctu_ctrl]
  port :ctu_dll2_ctu_ctrl => [:ctu, :dll2_ctu_ctrl]
  port :ctu_dll1_ctu_ctrl => [:ctu, :dll1_ctu_ctrl]
  port :ctu_dll0_ctu_ctrl => [:ctu, :dll0_ctu_ctrl]
  port :ddr3_ctu_dll_overflow => [:ctu, :ddr3_ctu_dll_overflow]
  port :ddr3_ctu_dll_lock => [:ctu, :ddr3_ctu_dll_lock]
  port :ddr2_ctu_dll_overflow => [:ctu, :ddr2_ctu_dll_overflow]
  port :ddr2_ctu_dll_lock => [:ctu, :ddr2_ctu_dll_lock]
  port :ddr1_ctu_dll_overflow => [:ctu, :ddr1_ctu_dll_overflow]
  port :ddr1_ctu_dll_lock => [:ctu, :ddr1_ctu_dll_lock]
  port :ddr0_ctu_dll_overflow => [:ctu, :ddr0_ctu_dll_overflow]
  port :ddr0_ctu_dll_lock => [:ctu, :ddr0_ctu_dll_lock]
  port :ctu_cmp_gclk_cts => [:ctu, :cmp_gclk_cts]
  port :ctu_cmp_gclk => [:ctu, :cmp_gclk]
  port :afi_tsr_tsel => [:ctu, :afi_tsr_tsel]
  port :afi_tsr_div => [:ctu, :afi_tsr_div]
  port :afi_rt_valid => [:ctu, :afi_rt_valid]
  port :afi_rt_read_write => [:ctu, :afi_rt_read_write]
  port :afi_rt_high_low => [:ctu, :afi_rt_high_low]
  port :afi_rt_data_in => [:ctu, :afi_rt_data_in]
  port :afi_rt_addr_data => [:ctu, :afi_rt_addr_data]
  port :afi_rng_ctl => [:ctu, :afi_rng_ctl]
  port :afi_pll_div2 => [:ctu, :afi_pll_div2]
  port :afi_pll_clamp_fltr => [:ctu, :afi_pll_clamp_fltr]
  port :afi_pll_char_mode => [:ctu, :afi_pll_char_mode]
  port :afi_bypass_mode => [:ctu, :afi_bypass_mode]
  port :afi_bist_mode => [:ctu, :afi_bist_mode]
  port :afi_pll_trst_l => [:ctu, :afi_pll_trst_l]
  port :afi_tsr_mode => [:ctu, :afi_tsr_mode]
  port :J_CLK => [:ctu, :io_j_clk]

  instance :ctu_top_rptr, CtuTopRptr
  port [:ctu_top_rptr, :l2_dbgbus_out] => :ctu_top_rptr_l2_dbgbus_out
  port [:ctu_top_rptr, :so] => :rtop_rdram2_so
  port :ctu_top_rptr_dbgbus_b0 => [:ctu_top_rptr, :dbgbus_b0]
  port :ctu_top_rptr_dbgbus_b1 => [:ctu_top_rptr, :dbgbus_b1]
  port :ccx_rclk => [:ctu_top_rptr, :rclk]
  port :rdram0_rtop_so => [:ctu_top_rptr, :si]
  port :global_shift_enable => [:ctu_top_rptr, :se]

  instance :ctu_top_rptr2, CtuTopRptr2
  port [:ctu_top_rptr2, :l2_dbgbus_out] => :ctu_top_rptr2_l2_dbgbus_out
  port [:ctu_top_rptr2, :so] => :rtop2_rdram0_so
  port :ctu_top_rptr2_dbgbus_b0 => [:ctu_top_rptr2, :dbgbus_b0]
  port :ctu_top_rptr2_dbgbus_b1 => [:ctu_top_rptr2, :dbgbus_b1]
  port :ccx_rclk => [:ctu_top_rptr2, :rclk]
  port :ctu_rtop2_so => [:ctu_top_rptr2, :si]
  port :global_shift_enable => [:ctu_top_rptr2, :se]

  instance :ctu_bottom_rptr, CtuBottomRptr
  port [:ctu_bottom_rptr, :l2_dbgbus_out] => :ctu_bottom_rptr_l2_dbgbus_out
  port [:ctu_bottom_rptr, :so] => :rbot_rdram1_so
  port :ctu_bottom_rptr_dbgbus_b0 => [:ctu_bottom_rptr, :dbgbus_b0]
  port :ctu_bottom_rptr_dbgbus_b1 => [:ctu_bottom_rptr, :dbgbus_b1]
  port :ccx_rclk => [:ctu_bottom_rptr, :rclk]
  port :rdram3_rbot_so => [:ctu_bottom_rptr, :si]
  port :global_shift_enable => [:ctu_bottom_rptr, :se]

  instance :ctu_bottom_rptr2, CtuBottomRptr2
  port [:ctu_bottom_rptr2, :l2_dbgbus_out] => :ctu_bottom_rptr2_l2_dbgbus_out
  port [:ctu_bottom_rptr2, :so] => :rbot2_ctu_so
  port :ctu_bottom_rptr2_dbgbus_b0 => [:ctu_bottom_rptr2, :dbgbus_b0]
  port :ctu_bottom_rptr2_dbgbus_b1 => [:ctu_bottom_rptr2, :dbgbus_b1]
  port :ccx_rclk => [:ctu_bottom_rptr2, :rclk]
  port :rdram1_rbot2_so => [:ctu_bottom_rptr2, :si]
  port :global_shift_enable => [:ctu_bottom_rptr2, :se]

  instance :bw_clk_gl, BwClkGl
  port :phase_10ps => [:bw_clk_gl, :phase_10ps]
  port [:bw_clk_gl, :gclk_jbus_c0_r] => :bw_clk_gl_gclk_jbus_c0_r
  port :jbus_gclk_dup_out => [:bw_clk_gl, :clk_fdbk_in]
  port [:bw_clk_gl, :clk_fdbk_out] => :jbus_gclk_dup
  port [:bw_clk_gl, :gclk_cmp_c3_r] => :bw_clk_gl_gclk_cmp_c3_r
  port [:bw_clk_gl, :gclk_ddr_c3_r] => :bw_clk_gl_gclk_ddr_c3_r
  port [:bw_clk_gl, :gclk_jbus_c2_r] => :bw_clk_gl_gclk_jbus_c2_r
  port [:bw_clk_gl, :gclk_cmp_c2_r] => :bw_clk_gl_gclk_cmp_c2_r
  port [:bw_clk_gl, :gclk_ddr_c2_r] => :bw_clk_gl_gclk_ddr_c2_r
  port [:bw_clk_gl, :gclk_jbus_c1_r] => :bw_clk_gl_gclk_jbus_c1_r
  port [:bw_clk_gl, :gclk_cmp_c1_r] => :bw_clk_gl_gclk_cmp_c1_r
  port [:bw_clk_gl, :gclk_ddr_c1_r] => :bw_clk_gl_gclk_ddr_c1_r
  port [:bw_clk_gl, :gclk_cmp_c0_r] => :bw_clk_gl_gclk_cmp_c0_r
  port :jbus_gclk => [:bw_clk_gl, :gclk_jbus]
  port :dram_gclk => [:bw_clk_gl, :gclk_ddr]
  port :cmp_gclk => [:bw_clk_gl, :gclk_cmp]
  port [:bw_clk_gl, :gclk_jbus_c3_r] => :bw_clk_gl_gclk_jbus_c3_r
  port [:bw_clk_gl, :gclk_ddr_c0_r] => :bw_clk_gl_gclk_ddr_c0_r

  instance :flop_rptrs, BwClkGlRstceRtl
  port :flop_rptrs_sd => [:flop_rptrs, :sd]
  port :cmp_adbginit_l => [:flop_rptrs, :cmp_agdbginit_l]
  port [:flop_rptrs, :grst_l_c0] => :rpt_cmp_grst_l_c0
  port [:flop_rptrs, :grst_l_c1] => :rpt_cmp_grst_l_c1
  port [:flop_rptrs, :grst_l_c2] => :rpt_cmp_grst_l_c2
  port [:flop_rptrs, :grst_l_c3] => :rpt_cmp_grst_l_c3
  port [:flop_rptrs, :grst_l_c4] => :rpt_cmp_grst_l_c4
  port [:flop_rptrs, :grst_l_c5] => :rpt_cmp_grst_l_c5
  port [:flop_rptrs, :grst_l_c6] => :rpt_cmp_grst_l_c6
  port [:flop_rptrs, :grst_l_c7] => :rpt_cmp_grst_l_c7
  port [:flop_rptrs, :so] => :flop_rptrs_so
  port [:flop_rptrs, :gclk_ccx_cken] => :rpt_ccx_cmp_cken
  port [:flop_rptrs, :gclk_scdata0_cken] => :rpt_scdata0_cmp_cken
  port [:flop_rptrs, :gclk_scbuf3_cken] => :rpt_scbuf3_cmp_cken
  port [:flop_rptrs, :gclk_scbuf2_cken] => :rpt_scbuf2_cmp_cken
  port [:flop_rptrs, :gclk_scbuf1_cken] => :rpt_scbuf1_cmp_cken
  port [:flop_rptrs, :gclk_scbuf0_cken] => :rpt_scbuf0_cmp_cken
  port [:flop_rptrs, :gclk_jbi_cken] => :rpt_jbi_cmp_cken
  port [:flop_rptrs, :gclk_spc7_cken] => :rpt_spc7_cmp_cken
  port [:flop_rptrs, :gclk_spc6_cken] => :rpt_spc6_cmp_cken
  port [:flop_rptrs, :gclk_spc5_cken] => :rpt_spc5_cmp_cken
  port [:flop_rptrs, :gclk_spc4_cken] => :rpt_spc4_cmp_cken
  port [:flop_rptrs, :gclk_spc3_cken] => :rpt_spc3_cmp_cken
  port [:flop_rptrs, :gclk_spc2_cken] => :rpt_spc2_cmp_cken
  port [:flop_rptrs, :gclk_spc1_cken] => :rpt_spc1_cmp_cken
  port [:flop_rptrs, :gclk_spc0_cken] => :rpt_spc0_cmp_cken
  port [:flop_rptrs, :gclk_sctag3_cken] => :rpt_sctag3_cmp_cken
  port [:flop_rptrs, :gclk_sctag2_cken] => :rpt_sctag2_cmp_cken
  port [:flop_rptrs, :gclk_sctag1_cken] => :rpt_sctag1_cmp_cken
  port [:flop_rptrs, :gclk_sctag0_cken] => :rpt_sctag0_cmp_cken
  port [:flop_rptrs, :gclk_scdata3_cken] => :rpt_scdata3_cmp_cken
  port [:flop_rptrs, :gclk_scdata2_cken] => :rpt_scdata2_cmp_cken
  port [:flop_rptrs, :gclk_scdata1_cken] => :rpt_scdata1_cmp_cken
  port [:flop_rptrs, :gclk_iob_cken] => :rpt_iob_cmp_cken
  port [:flop_rptrs, :gclk_fpu_cken] => :rpt_fpu_cmp_cken
  port [:flop_rptrs, :gclk_dram13_cken] => :rpt_dram13_cmp_cken
  port [:flop_rptrs, :gclk_dram02_cken] => :rpt_dram02_cmp_cken
  port :flop_rptrs_gclk_a0 => [:flop_rptrs, :gclk_a0]
  port :flop_rptrs_gclk_a1 => [:flop_rptrs, :gclk_a1]
  port :flop_rptrs_gclk_b0 => [:flop_rptrs, :gclk_b0]
  port :flop_rptrs_gclk_b1 => [:flop_rptrs, :gclk_b1]
  port :flop_rptrs_gclk_b2 => [:flop_rptrs, :gclk_b2]
  port :flop_rptrs_gclk_b3 => [:flop_rptrs, :gclk_b3]
  port :flop_rptrs_gclk_c0 => [:flop_rptrs, :gclk_c0]
  port :flop_rptrs_gclk_c1 => [:flop_rptrs, :gclk_c1]
  port :flop_rptrs_gclk_c2 => [:flop_rptrs, :gclk_c2]
  port :flop_rptrs_gclk_c3 => [:flop_rptrs, :gclk_c3]
  port :flop_rptrs_gclk_c4 => [:flop_rptrs, :gclk_c4]
  port :flop_rptrs_gclk_c5 => [:flop_rptrs, :gclk_c5]
  port :flop_rptrs_gclk_c6 => [:flop_rptrs, :gclk_c6]
  port :flop_rptrs_gclk_c7 => [:flop_rptrs, :gclk_c7]
  port [:flop_rptrs, :dram_tx_sync_c6] => :rpt_cmp_dram_tx_sync_c6
  port [:flop_rptrs, :jbus_rx_sync_c6] => :rpt_cmp_jbus_rx_sync_c6
  port [:flop_rptrs, :gdbginit_l_c7] => :rpt_cmp_gdbginit_l_c7
  port [:flop_rptrs, :dram_rx_sync_c6] => :rpt_cmp_dram_rx_sync_c6
  port [:flop_rptrs, :jbus_tx_sync_c6] => :rpt_cmp_jbus_tx_sync_c6
  port [:flop_rptrs, :gdbginit_l_c5] => :rpt_cmp_gdbginit_l_c5
  port [:flop_rptrs, :jbus_rx_sync_c4] => :rpt_cmp_jbus_rx_sync_c4
  port [:flop_rptrs, :gdbginit_l_c4] => :rpt_cmp_gdbginit_l_c4
  port [:flop_rptrs, :gdbginit_l_c3] => :rpt_cmp_gdbginit_l_c3
  port [:flop_rptrs, :jbus_tx_sync_c4] => :rpt_cmp_jbus_tx_sync_c4
  port [:flop_rptrs, :gdbginit_l_c2] => :rpt_cmp_gdbginit_l_c2
  port [:flop_rptrs, :gdbginit_l_c1] => :rpt_cmp_gdbginit_l_c1
  port [:flop_rptrs, :dram_rx_sync_c1] => :rpt_cmp_dram_rx_sync_c1
  port [:flop_rptrs, :jbus_rx_sync_c1] => :rpt_cmp_jbus_rx_sync_c1
  port [:flop_rptrs, :jbus_tx_sync_c1] => :rpt_cmp_jbus_tx_sync_c1
  port [:flop_rptrs, :dram_tx_sync_c1] => :rpt_cmp_dram_tx_sync_c1
  port [:flop_rptrs, :gdbginit_l_c0] => :rpt_cmp_gdbginit_l_c0
  port :ctu_jbi_cmp_cken => [:flop_rptrs, :ctu_jbi_cken]
  port :ctu_scdata3_cmp_cken => [:flop_rptrs, :ctu_scbuf3_cken]
  port :ctu_scdata2_cmp_cken => [:flop_rptrs, :ctu_scbuf2_cken]
  port :ctu_scdata1_cmp_cken => [:flop_rptrs, :ctu_scbuf1_cken]
  port :ctu_scdata0_cmp_cken => [:flop_rptrs, :ctu_scbuf0_cken]
  port :ctu_scdata0_cmp_cken => [:flop_rptrs, :ctu_scdata0_cken]
  port :ctu_spc7_cmp_cken => [:flop_rptrs, :ctu_spc7_cken]
  port :ctu_spc6_cmp_cken => [:flop_rptrs, :ctu_spc6_cken]
  port :ctu_spc5_cmp_cken => [:flop_rptrs, :ctu_spc5_cken]
  port :ctu_spc4_cmp_cken => [:flop_rptrs, :ctu_spc4_cken]
  port :ctu_spc3_cmp_cken => [:flop_rptrs, :ctu_spc3_cken]
  port :ctu_spc2_cmp_cken => [:flop_rptrs, :ctu_spc2_cken]
  port :ctu_spc1_cmp_cken => [:flop_rptrs, :ctu_spc1_cken]
  port :ctu_spc0_cmp_cken => [:flop_rptrs, :ctu_spc0_cken]
  port :ctu_sctag3_cmp_cken => [:flop_rptrs, :ctu_sctag3_cken]
  port :ctu_sctag2_cmp_cken => [:flop_rptrs, :ctu_sctag2_cken]
  port :ctu_sctag1_cmp_cken => [:flop_rptrs, :ctu_sctag1_cken]
  port :ctu_sctag0_cmp_cken => [:flop_rptrs, :ctu_sctag0_cken]
  port :ctu_scdata3_cmp_cken => [:flop_rptrs, :ctu_scdata3_cken]
  port :ctu_scdata2_cmp_cken => [:flop_rptrs, :ctu_scdata2_cken]
  port :ctu_scdata1_cmp_cken => [:flop_rptrs, :ctu_scdata1_cken]
  port :ctu_iob_cmp_cken => [:flop_rptrs, :ctu_iob_cken]
  port :ctu_fpu_cmp_cken => [:flop_rptrs, :ctu_fpu_cken]
  port :ctu_dram13_cmp_cken => [:flop_rptrs, :ctu_dram13_cken]
  port :ctu_dram02_cmp_cken => [:flop_rptrs, :ctu_dram02_cken]
  port :cmp_arst_l => [:flop_rptrs, :cmp_agrst_l]
  port :cmp_grst_out_l => [:flop_rptrs, :cmp_grst_l]
  port :ctu_dram_rx_sync_out => [:flop_rptrs, :ctu_dram_rx_sync]
  port :global_shift_enable => [:flop_rptrs, :se]
  port :ctu_ccx_cmp_cken => [:flop_rptrs, :ctu_ccx_cken]
  port :ctu_jbus_tx_sync_out => [:flop_rptrs, :ctu_jbus_tx_sync]
  port :cmp_gdbginit_out_l => [:flop_rptrs, :cmp_gdbginit_l]
  port :ctu_jbus_rx_sync_out => [:flop_rptrs, :ctu_jbus_rx_sync]
  port :ctu_dram_tx_sync_out => [:flop_rptrs, :ctu_dram_tx_sync]

  instance :efc, Efc
  port :phase_10ps => [:efc, :phase_10ps]
  port :physical_efa_word0 => [:efc, :physical_efa_word0]
  port :physical_efa_ack => [:efc, :physical_efa_ack]
  port [:efc, :physical_efa_request] => :physical_efa_request
  port [:efc, :physical_efa_valid] => :physical_efa_valid
  port [:efc, :efc_ctu_scanout] => :efc_efc_ctu_scanout
  port [:efc, :efc_ctu_data_out] => :efc_ctu_data_out
  port [:efc, :efc_spc1357_fuse_clk1] => :efc_spc1357_fuse_clk1
  port [:efc, :efc_spc1357_fuse_clk2] => :efc_spc1357_fuse_clk2
  port [:efc, :efc_spc0246_fuse_clk1] => :efc_spc0246_fuse_clk1
  port [:efc, :efc_spc0246_fuse_clk2] => :efc_spc0246_fuse_clk2
  port [:efc, :efc_spc1357_fuse_data] => :efc_spc1357_fuse_data
  port [:efc, :efc_spc0246_fuse_data] => :efc_spc0246_fuse_data
  port [:efc, :efc_spc7_ifuse_ashift] => :efc_spc7_ifuse_ashift
  port [:efc, :efc_spc7_ifuse_dshift] => :efc_spc7_ifuse_dshift
  port [:efc, :efc_spc7_dfuse_ashift] => :efc_spc7_dfuse_ashift
  port [:efc, :efc_spc7_dfuse_dshift] => :efc_spc7_dfuse_dshift
  port [:efc, :efc_spc6_ifuse_ashift] => :efc_spc6_ifuse_ashift
  port [:efc, :efc_spc6_ifuse_dshift] => :efc_spc6_ifuse_dshift
  port [:efc, :efc_spc6_dfuse_ashift] => :efc_spc6_dfuse_ashift
  port [:efc, :efc_spc6_dfuse_dshift] => :efc_spc6_dfuse_dshift
  port [:efc, :efc_spc5_ifuse_ashift] => :efc_spc5_ifuse_ashift
  port [:efc, :efc_spc5_ifuse_dshift] => :efc_spc5_ifuse_dshift
  port [:efc, :efc_spc5_dfuse_ashift] => :efc_spc5_dfuse_ashift
  port [:efc, :efc_spc5_dfuse_dshift] => :efc_spc5_dfuse_dshift
  port [:efc, :efc_spc4_ifuse_ashift] => :efc_spc4_ifuse_ashift
  port [:efc, :efc_spc4_ifuse_dshift] => :efc_spc4_ifuse_dshift
  port [:efc, :efc_spc4_dfuse_ashift] => :efc_spc4_dfuse_ashift
  port [:efc, :efc_spc4_dfuse_dshift] => :efc_spc4_dfuse_dshift
  port [:efc, :efc_spc3_ifuse_ashift] => :efc_spc3_ifuse_ashift
  port [:efc, :efc_spc3_ifuse_dshift] => :efc_spc3_ifuse_dshift
  port [:efc, :efc_spc3_dfuse_ashift] => :efc_spc3_dfuse_ashift
  port [:efc, :efc_spc3_dfuse_dshift] => :efc_spc3_dfuse_dshift
  port [:efc, :efc_spc2_ifuse_ashift] => :efc_spc2_ifuse_ashift
  port [:efc, :efc_spc2_ifuse_dshift] => :efc_spc2_ifuse_dshift
  port [:efc, :efc_spc2_dfuse_ashift] => :efc_spc2_dfuse_ashift
  port [:efc, :efc_spc2_dfuse_dshift] => :efc_spc2_dfuse_dshift
  port [:efc, :efc_spc1_ifuse_ashift] => :efc_spc1_ifuse_ashift
  port [:efc, :efc_spc1_ifuse_dshift] => :efc_spc1_ifuse_dshift
  port [:efc, :efc_spc1_dfuse_ashift] => :efc_spc1_dfuse_ashift
  port [:efc, :efc_spc1_dfuse_dshift] => :efc_spc1_dfuse_dshift
  port [:efc, :efc_spc0_ifuse_ashift] => :efc_spc0_ifuse_ashift
  port [:efc, :efc_spc0_ifuse_dshift] => :efc_spc0_ifuse_dshift
  port [:efc, :efc_spc0_dfuse_ashift] => :efc_spc0_dfuse_ashift
  port [:efc, :efc_spc0_dfuse_dshift] => :efc_spc0_dfuse_dshift
  port [:efc, :efc_sctag02_fuse_clk1] => :efc_sctag02_fuse_clk1
  port [:efc, :efc_sctag02_fuse_clk2] => :efc_sctag02_fuse_clk2
  port [:efc, :efc_sctag02_fuse_data] => :efc_sctag02_fuse_data
  port [:efc, :efc_sctag13_fuse_clk1] => :efc_sctag13_fuse_clk1
  port [:efc, :efc_sctag13_fuse_clk2] => :efc_sctag13_fuse_clk2
  port [:efc, :efc_sctag13_fuse_data] => :efc_sctag13_fuse_data
  port [:efc, :efc_sctag3_fuse_ashift] => :efc_sctag3_fuse_ashift
  port [:efc, :efc_sctag3_fuse_dshift] => :efc_sctag3_fuse_dshift
  port [:efc, :efc_sctag2_fuse_ashift] => :efc_sctag2_fuse_ashift
  port [:efc, :efc_sctag2_fuse_dshift] => :efc_sctag2_fuse_dshift
  port [:efc, :efc_sctag1_fuse_ashift] => :efc_sctag1_fuse_ashift
  port [:efc, :efc_sctag1_fuse_dshift] => :efc_sctag1_fuse_dshift
  port [:efc, :efc_sctag0_fuse_ashift] => :efc_sctag0_fuse_ashift
  port [:efc, :efc_sctag0_fuse_dshift] => :efc_sctag0_fuse_dshift
  port [:efc, :efc_scdata02_fuse_clk1] => :efc_scdata02_fuse_clk1
  port [:efc, :efc_scdata02_fuse_clk2] => :efc_scdata02_fuse_clk2
  port [:efc, :efc_scdata02_fuse_data] => :efc_scdata02_fuse_data
  port [:efc, :efc_scdata13_fuse_clk1] => :efc_scdata13_fuse_clk1
  port [:efc, :efc_scdata13_fuse_clk2] => :efc_scdata13_fuse_clk2
  port [:efc, :efc_scdata13_fuse_data] => :efc_scdata13_fuse_data
  port [:efc, :efc_scdata3_fuse_ashift] => :efc_scdata3_fuse_ashift
  port [:efc, :efc_scdata3_fuse_dshift] => :efc_scdata3_fuse_dshift
  port [:efc, :efc_scdata2_fuse_ashift] => :efc_scdata2_fuse_ashift
  port [:efc, :efc_scdata2_fuse_dshift] => :efc_scdata2_fuse_dshift
  port [:efc, :efc_scdata1_fuse_ashift] => :efc_scdata1_fuse_ashift
  port [:efc, :efc_scdata1_fuse_dshift] => :efc_scdata1_fuse_dshift
  port [:efc, :efc_scdata0_fuse_ashift] => :efc_scdata0_fuse_ashift
  port [:efc, :efc_scdata0_fuse_dshift] => :efc_scdata0_fuse_dshift
  port [:efc, :efc_iob_fuse_clk1] => :efc_iob_fuse_clk1
  port [:efc, :efc_iob_fuse_data] => :efc_iob_fuse_data
  port [:efc, :efc_iob_sernum0_dshift] => :efc_iob_sernum0_dshift
  port [:efc, :efc_iob_sernum1_dshift] => :efc_iob_sernum1_dshift
  port [:efc, :efc_iob_sernum2_dshift] => :efc_iob_sernum2_dshift
  port [:efc, :efc_iob_fusestat_dshift] => :efc_iob_fusestat_dshift
  port [:efc, :efc_iob_coreavail_dshift] => :efc_iob_coreavail_dshift
  port :VPP => [:efc, :io_vpp]
  port :VDDCO => [:efc, :vddo]
  port :efc_jbus_gclk => [:efc, :jbus_gclk]
  port :jbus_arst_l => [:efc, :jbus_arst_l]
  port :jbus_grst_l => [:efc, :jbus_grst_l]
  port :ctu_tst_scanmode => [:efc, :ctu_tst_scanmode]
  port :ctu_efc_jbus_cken => [:efc, :clk_efc_cken]
  port :global_shift_enable => [:efc, :global_shift_enable]
  port :rsc32_efc_so => [:efc, :ctu_efc_scanin]
  port :jbus_adbginit_l => [:efc, :jbus_adbginit_l]
  port :jbus_gdbginit_l => [:efc, :jbus_gdbginit_l]
  port :ctu_tst_pre_grst_l => [:efc, :ctu_tst_pre_grst_l]
  port :ctu_tst_scan_disable => [:efc, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:efc, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:efc, :ctu_tst_short_chain]
  port :ctu_efc_rowaddr => [:efc, :ctu_efc_rowaddr]
  port :ctu_efc_coladdr => [:efc, :ctu_efc_coladdr]
  port :io_pgrm_en => [:efc, :io_pgrm_en]
  port :ctu_efc_read_en => [:efc, :ctu_efc_read_en]
  port :ctu_efc_read_mode => [:efc, :ctu_efc_read_mode]
  port :ctu_efc_read_start => [:efc, :ctu_efc_read_start]
  port :ctu_efc_fuse_bypass => [:efc, :ctu_efc_fuse_bypass]
  port :ctu_efc_dest_sample => [:efc, :ctu_efc_dest_sample]
  port :ctu_efc_data_in => [:efc, :ctu_efc_data_in]
  port :ctu_efc_updatedr => [:efc, :ctu_efc_updatedr]
  port :ctu_efc_shiftdr => [:efc, :ctu_efc_shiftdr]
  port :ctu_efc_capturedr => [:efc, :ctu_efc_capturedr]
  port :ctu_efc_tck => [:efc, :tck]
  port :spc7_efc_ifuse_data => [:efc, :spc7_efc_ifuse_data]
  port :spc7_efc_dfuse_data => [:efc, :spc7_efc_dfuse_data]
  port :spc6_efc_ifuse_data => [:efc, :spc6_efc_ifuse_data]
  port :spc6_efc_dfuse_data => [:efc, :spc6_efc_dfuse_data]
  port :spc5_efc_ifuse_data => [:efc, :spc5_efc_ifuse_data]
  port :spc5_efc_dfuse_data => [:efc, :spc5_efc_dfuse_data]
  port :spc4_efc_ifuse_data => [:efc, :spc4_efc_ifuse_data]
  port :spc4_efc_dfuse_data => [:efc, :spc4_efc_dfuse_data]
  port :spc3_efc_ifuse_data => [:efc, :spc3_efc_ifuse_data]
  port :spc3_efc_dfuse_data => [:efc, :spc3_efc_dfuse_data]
  port :spc2_efc_ifuse_data => [:efc, :spc2_efc_ifuse_data]
  port :spc2_efc_dfuse_data => [:efc, :spc2_efc_dfuse_data]
  port :spc1_efc_ifuse_data => [:efc, :spc1_efc_ifuse_data]
  port :spc1_efc_dfuse_data => [:efc, :spc1_efc_dfuse_data]
  port :spc0_efc_ifuse_data => [:efc, :spc0_efc_ifuse_data]
  port :spc0_efc_dfuse_data => [:efc, :spc0_efc_dfuse_data]
  port :sctag3_efc_fuse_data => [:efc, :sctag3_efc_fuse_data]
  port :sctag2_efc_fuse_data => [:efc, :sctag2_efc_fuse_data]
  port :sctag1_efc_fuse_data => [:efc, :sctag1_efc_fuse_data]
  port :sctag0_efc_fuse_data => [:efc, :sctag0_efc_fuse_data]
  port :scdata3_efc_fuse_data => [:efc, :scdata3_efc_fuse_data]
  port :scdata2_efc_fuse_data => [:efc, :scdata2_efc_fuse_data]
  port :scdata1_efc_fuse_data => [:efc, :scdata1_efc_fuse_data]
  port :scdata0_efc_fuse_data => [:efc, :scdata0_efc_fuse_data]

  instance :iobdg, Iobdg
  port :phase_10ps => [:iobdg, :phase_10ps]
  port [:iobdg, :iob_pcx_stall_pq] => :iob_pcx_stall_pq
  port [:iobdg, :iob_jbi_mondo_nack] => :iob_jbi_mondo_nack
  port [:iobdg, :iob_jbi_mondo_ack] => :iob_jbi_mondo_ack
  port [:iobdg, :iob_jbi_dbg_lo_vld] => :iob_jbi_dbg_lo_vld
  port [:iobdg, :iob_jbi_dbg_lo_data] => :iobdg_iob_jbi_dbg_lo_data
  port [:iobdg, :iob_jbi_dbg_hi_vld] => :iob_jbi_dbg_hi_vld
  port [:iobdg, :iob_jbi_dbg_hi_data] => :iobdg_iob_jbi_dbg_hi_data
  port [:iobdg, :iob_io_dbg_en] => :iob_io_dbg_en
  port [:iobdg, :iob_io_dbg_data] => :iobdg_iob_io_dbg_data
  port [:iobdg, :iob_io_dbg_ck_p] => :iobdg_iob_io_dbg_ck_p
  port [:iobdg, :iob_io_dbg_ck_n] => :iobdg_iob_io_dbg_ck_n
  port [:iobdg, :iob_ctu_coreavail] => :iobdg_iob_ctu_coreavail
  port [:iobdg, :iob_cpx_req_cq] => :iobdg_iob_cpx_req_cq
  port [:iobdg, :iob_cpx_data_ca] => :iobdg_iob_cpx_data_ca
  port [:iobdg, :iob_clk_tr] => :iob_ctu_tr
  port [:iobdg, :iob_clk_l2_tr] => :iob_ctu_l2_tr
  port [:iobdg, :iob_clk_data] => :iobdg_iob_clk_data
  port [:iobdg, :iob_clk_stall] => :iob_clsp_stall
  port [:iobdg, :iob_clk_vld] => :iob_clsp_vld
  port [:iobdg, :iob_dram02_data] => :iobdg_iob_dram02_data
  port [:iobdg, :iob_dram02_stall] => :iob_dram02_stall
  port [:iobdg, :iob_dram02_vld] => :iob_dram02_vld
  port [:iobdg, :iob_dram13_data] => :iobdg_iob_dram13_data
  port [:iobdg, :iob_dram13_stall] => :iob_dram13_stall
  port [:iobdg, :iob_dram13_vld] => :iob_dram13_vld
  port [:iobdg, :iob_jbi_pio_data] => :iobdg_iob_jbi_pio_data
  port [:iobdg, :iob_jbi_pio_stall] => :iob_jbi_pio_stall
  port [:iobdg, :iob_jbi_pio_vld] => :iob_jbi_pio_vld
  port [:iobdg, :iob_jbi_spi_data] => :iobdg_iob_jbi_spi_data
  port [:iobdg, :iob_jbi_spi_stall] => :iob_jbi_spi_stall
  port [:iobdg, :iob_jbi_spi_vld] => :iob_jbi_spi_vld
  port [:iobdg, :iob_tap_data] => :iobdg_iob_tap_data
  port [:iobdg, :iob_tap_stall] => :iob_tap_stall
  port [:iobdg, :iob_tap_vld] => :iob_tap_vld
  port [:iobdg, :iob_scanout] => :iobdg_iob_scanout
  port :tap_iob_vld => [:iobdg, :tap_iob_vld]
  port :tap_iob_stall => [:iobdg, :tap_iob_stall]
  port :tap_iob_data => [:iobdg, :tap_iob_data]
  port :pcx_iob_data_rdy_px2_buf => [:iobdg, :pcx_iob_data_rdy_px2]
  port :pcx_iob_data_px2_buf => [:iobdg, :pcx_iob_data_px2]
  port :l2_dbgbus_23 => [:iobdg, :l2_dbgbus_23]
  port :l2_dbgbus_01 => [:iobdg, :l2_dbgbus_01]
  port :jbus_grst_l => [:iobdg, :jbus_grst_l]
  port :jbus_gdbginit_l => [:iobdg, :jbus_gdbginit_l]
  port :iobdg_jbus_gclk => [:iobdg, :jbus_gclk]
  port :jbus_arst_l => [:iobdg, :jbus_arst_l]
  port :jbus_adbginit_l => [:iobdg, :jbus_adbginit_l]
  port :jbi_iob_spi_vld_buf => [:iobdg, :jbi_iob_spi_vld]
  port :jbi_iob_spi_stall_buf => [:iobdg, :jbi_iob_spi_stall]
  port :jbi_iob_spi_data_buf => [:iobdg, :jbi_iob_spi_data]
  port :jbi_iob_pio_vld_buf => [:iobdg, :jbi_iob_pio_vld]
  port :jbi_iob_pio_stall_buf => [:iobdg, :jbi_iob_pio_stall]
  port :jbi_iob_pio_data_buf => [:iobdg, :jbi_iob_pio_data]
  port :jbi_iob_mondo_vld_buf => [:iobdg, :jbi_iob_mondo_vld]
  port :jbi_iob_mondo_data_buf => [:iobdg, :jbi_iob_mondo_data]
  port :io_trigin => [:iobdg, :io_trigin]
  port :io_temp_trig => [:iobdg, :io_temp_trig]
  port :global_shift_enable => [:iobdg, :global_shift_enable]
  port :efc_iob_sernum2_dshift => [:iobdg, :efc_iob_sernum2_dshift]
  port :efc_iob_sernum1_dshift => [:iobdg, :efc_iob_sernum1_dshift]
  port :efc_iob_sernum0_dshift => [:iobdg, :efc_iob_sernum0_dshift]
  port :efc_iob_fusestat_dshift => [:iobdg, :efc_iob_fusestat_dshift]
  port :efc_iob_fuse_data => [:iobdg, :efc_iob_fuse_data]
  port :efc_iob_coreavail_dshift => [:iobdg, :efc_iob_coreavail_dshift]
  port :dram13_iob_vld => [:iobdg, :dram13_iob_vld]
  port :dram13_iob_stall => [:iobdg, :dram13_iob_stall]
  port :dram13_iob_data => [:iobdg, :dram13_iob_data]
  port :dram02_iob_vld => [:iobdg, :dram02_iob_vld]
  port :dram02_iob_stall => [:iobdg, :dram02_iob_stall]
  port :dram02_iob_data => [:iobdg, :dram02_iob_data]
  port :dbg_en_23 => [:iobdg, :dbg_en_23]
  port :dbg_en_01 => [:iobdg, :dbg_en_01]
  port :ctu_tst_short_chain => [:iobdg, :ctu_tst_short_chain]
  port :ctu_tst_scanmode => [:iobdg, :ctu_tst_scanmode]
  port :ctu_tst_scan_disable => [:iobdg, :ctu_tst_scan_disable]
  port :ctu_tst_pre_grst_l => [:iobdg, :ctu_tst_pre_grst_l]
  port :ctu_tst_macrotest => [:iobdg, :ctu_tst_macrotest]
  port :ctu_iob_wake_thr => [:iobdg, :ctu_iob_wake_thr]
  port :cpx_iob_grant_cx2_buf => [:iobdg, :cpx_iob_grant_cx2]
  port :rpt_cmp_grst_l_c1 => [:iobdg, :cmp_grst_l]
  port :rpt_cmp_gdbginit_l_c2 => [:iobdg, :cmp_gdbginit_l]
  port :iobdg_cmp_gclk => [:iobdg, :cmp_gclk]
  port :cmp_arst_l => [:iobdg, :cmp_arst_l]
  port :cmp_adbginit_l => [:iobdg, :cmp_adbginit_l]
  port :rpt_cmp_jbus_tx_sync_c1 => [:iobdg, :clspine_jbus_tx_sync]
  port :rpt_cmp_jbus_rx_sync_c1 => [:iobdg, :clspine_jbus_rx_sync]
  port :ctu_iob_resetstat_wr => [:iobdg, :clspine_iob_resetstat_wr]
  port :ctu_iob_resetstat => [:iobdg, :clspine_iob_resetstat]
  port :clsp_iob_vld => [:iobdg, :clk_iob_vld]
  port :clsp_iob_stall => [:iobdg, :clk_iob_stall]
  port :ctu_iob_jbus_cken => [:iobdg, :clk_iob_jbus_cken]
  port :clsp_iob_data => [:iobdg, :clk_iob_data]
  port :rpt_iob_cmp_cken => [:iobdg, :clk_iob_cmp_cken]
  port :efc_iob_fuse_clk1 => [:iobdg, :efc_iob_fuse_clk1]
  port :iobdg_iob_scanin => [:iobdg, :iob_scanin]

  instance :jbi, Jbi
  port :phase_10ps => [:jbi, :phase_10ps]
  port [:jbi, :jbi_ddr3_scanout18] => :jbi_jbi_ddr3_scanout18
  port [:jbi, :jbi_clk_tr] => :jbi_ctu_tr
  port [:jbi, :jbi_sctag0_req] => :jbi_jbi_sctag0_req
  port [:jbi, :jbi_scbuf0_ecc] => :jbi_jbi_scbuf0_ecc
  port [:jbi, :jbi_sctag0_req_vld] => :jbi_sctag0_req_vld
  port [:jbi, :jbi_sctag1_req] => :jbi_jbi_sctag1_req
  port [:jbi, :jbi_scbuf1_ecc] => :jbi_jbi_scbuf1_ecc
  port [:jbi, :jbi_sctag1_req_vld] => :jbi_sctag1_req_vld
  port [:jbi, :jbi_sctag2_req] => :jbi_jbi_sctag2_req
  port [:jbi, :jbi_scbuf2_ecc] => :jbi_jbi_scbuf2_ecc
  port [:jbi, :jbi_sctag2_req_vld] => :jbi_sctag2_req_vld
  port [:jbi, :jbi_sctag3_req] => :jbi_jbi_sctag3_req
  port [:jbi, :jbi_scbuf3_ecc] => :jbi_jbi_scbuf3_ecc
  port [:jbi, :jbi_sctag3_req_vld] => :jbi_sctag3_req_vld
  port [:jbi, :jbi_iob_pio_vld] => :jbi_iob_pio_vld
  port [:jbi, :jbi_iob_pio_data] => :jbi_jbi_iob_pio_data
  port [:jbi, :jbi_iob_pio_stall] => :jbi_iob_pio_stall
  port [:jbi, :jbi_iob_mondo_vld] => :jbi_iob_mondo_vld
  port [:jbi, :jbi_iob_mondo_data] => :jbi_jbi_iob_mondo_data
  port [:jbi, :jbi_io_ssi_mosi] => :jbi_io_ssi_mosi
  port [:jbi, :jbi_io_ssi_sck] => :jbi_io_ssi_sck
  port [:jbi, :jbi_iob_spi_vld] => :jbi_iob_spi_vld
  port [:jbi, :jbi_iob_spi_data] => :jbi_jbi_iob_spi_data
  port [:jbi, :jbi_iob_spi_stall] => :jbi_iob_spi_stall
  port [:jbi, :jbi_io_j_req0_out_l] => :jbi_io_j_req0_out_l
  port [:jbi, :jbi_io_j_req0_out_en] => :jbi_io_j_req0_out_en
  port [:jbi, :jbi_io_j_adtype] => :jbi_jbi_io_j_adtype
  port [:jbi, :jbi_io_j_adtype_en] => :jbi_io_j_adtype_en
  port [:jbi, :jbi_io_j_ad] => :jbi_jbi_io_j_ad
  port [:jbi, :jbi_io_j_ad_en] => :jbi_jbi_io_j_ad_en
  port [:jbi, :jbi_io_j_pack0] => :jbi_jbi_io_j_pack0
  port [:jbi, :jbi_io_j_pack0_en] => :jbi_io_j_pack0_en
  port [:jbi, :jbi_io_j_pack1] => :jbi_jbi_io_j_pack1
  port [:jbi, :jbi_io_j_pack1_en] => :jbi_io_j_pack1_en
  port [:jbi, :jbi_io_j_adp] => :jbi_jbi_io_j_adp
  port [:jbi, :jbi_io_j_adp_en] => :jbi_io_j_adp_en
  port [:jbi, :jbi_io_config_dtl] => :jbi_jbi_io_config_dtl
  port :jbi_cmp_gclk => [:jbi, :cmp_gclk]
  port :cmp_arst_l => [:jbi, :cmp_arst_l]
  port :rpt_cmp_grst_l_c4 => [:jbi, :cmp_grst_l]
  port :jbi_jbus_gclk => [:jbi, :jbus_gclk]
  port :jbus_arst_l => [:jbi, :jbus_arst_l]
  port :jbus_grst_l => [:jbi, :jbus_grst_l]
  port :ctu_jbi_ssiclk => [:jbi, :ctu_jbi_ssiclk]
  port :rpt_cmp_jbus_tx_sync_c4 => [:jbi, :ctu_jbi_tx_en]
  port :rpt_cmp_jbus_rx_sync_c4 => [:jbi, :ctu_jbi_rx_en]
  port :io_j_rst_l => [:jbi, :ctu_jbi_fst_rst_l]
  port :ctu_jbi_jbus_cken => [:jbi, :clk_jbi_jbus_cken]
  port :rpt_jbi_cmp_cken => [:jbi, :clk_jbi_cmp_cken]
  port :global_shift_enable => [:jbi, :global_shift_enable]
  port :ctu_tst_scanmode => [:jbi, :ctu_tst_scanmode]
  port :ctu_tst_pre_grst_l => [:jbi, :ctu_tst_pre_grst_l]
  port :ctu_tst_scan_disable => [:jbi, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:jbi, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:jbi, :ctu_tst_short_chain]
  port :pddr0_jbi_so => [:jbi, :ddr3_jbi_scanin18]
  port :jbi_jbusr_jbi_si => [:jbi, :jbusr_jbi_si]
  port :sctag0_jbi_iq_dequeue_d2 => [:jbi, :sctag0_jbi_iq_dequeue]
  port :sctag0_jbi_wib_dequeue_d2 => [:jbi, :sctag0_jbi_wib_dequeue]
  port :scbuf0_jbi_data_d2 => [:jbi, :scbuf0_jbi_data]
  port :scbuf0_jbi_ctag_vld_d2 => [:jbi, :scbuf0_jbi_ctag_vld]
  port :scbuf0_jbi_ue_err_d2 => [:jbi, :scbuf0_jbi_ue_err]
  port :sctag0_jbi_por_req_d2 => [:jbi, :sctag0_jbi_por_req_buf]
  port :sctag1_jbi_iq_dequeue_d2 => [:jbi, :sctag1_jbi_iq_dequeue]
  port :sctag1_jbi_wib_dequeue_d2 => [:jbi, :sctag1_jbi_wib_dequeue]
  port :scbuf1_jbi_data_d2 => [:jbi, :scbuf1_jbi_data]
  port :scbuf1_jbi_ctag_vld_d2 => [:jbi, :scbuf1_jbi_ctag_vld]
  port :scbuf1_jbi_ue_err_d2 => [:jbi, :scbuf1_jbi_ue_err]
  port :sctag1_jbi_por_req_d2 => [:jbi, :sctag1_jbi_por_req_buf]
  port :sctag2_jbi_iq_dequeue_d2 => [:jbi, :sctag2_jbi_iq_dequeue]
  port :sctag2_jbi_wib_dequeue_d2 => [:jbi, :sctag2_jbi_wib_dequeue]
  port :scbuf2_jbi_data_d2 => [:jbi, :scbuf2_jbi_data]
  port :scbuf2_jbi_ctag_vld_d2 => [:jbi, :scbuf2_jbi_ctag_vld]
  port :scbuf2_jbi_ue_err_d2 => [:jbi, :scbuf2_jbi_ue_err]
  port :sctag2_jbi_por_req_d2 => [:jbi, :sctag2_jbi_por_req_buf]
  port :sctag3_jbi_iq_dequeue_d2 => [:jbi, :sctag3_jbi_iq_dequeue]
  port :sctag3_jbi_wib_dequeue_d2 => [:jbi, :sctag3_jbi_wib_dequeue]
  port :scbuf3_jbi_data_d2 => [:jbi, :scbuf3_jbi_data]
  port :scbuf3_jbi_ctag_vld_d2 => [:jbi, :scbuf3_jbi_ctag_vld]
  port :scbuf3_jbi_ue_err_d2 => [:jbi, :scbuf3_jbi_ue_err]
  port :sctag3_jbi_por_req_d2 => [:jbi, :sctag3_jbi_por_req_buf]
  port :iob_jbi_pio_stall_buf => [:jbi, :iob_jbi_pio_stall]
  port :iob_jbi_pio_vld_buf => [:jbi, :iob_jbi_pio_vld]
  port :iob_jbi_pio_data_buf => [:jbi, :iob_jbi_pio_data]
  port :iob_jbi_mondo_ack_buf => [:jbi, :iob_jbi_mondo_ack]
  port :iob_jbi_mondo_nack_buf => [:jbi, :iob_jbi_mondo_nack]
  port :io_jbi_ssi_miso => [:jbi, :io_jbi_ssi_miso]
  port :io_ext_int_l => [:jbi, :io_jbi_ext_int_l]
  port :iob_jbi_spi_vld_buf => [:jbi, :iob_jbi_spi_vld]
  port :iob_jbi_spi_data_buf => [:jbi, :iob_jbi_spi_data]
  port :iob_jbi_spi_stall_buf => [:jbi, :iob_jbi_spi_stall]
  port :io_jbi_j_req4_in_l => [:jbi, :io_jbi_j_req4_in_l]
  port :io_jbi_j_req5_in_l => [:jbi, :io_jbi_j_req5_in_l]
  port :io_jbi_j_adtype => [:jbi, :io_jbi_j_adtype]
  port :io_jbi_j_ad => [:jbi, :io_jbi_j_ad]
  port :io_jbi_j_pack4 => [:jbi, :io_jbi_j_pack4]
  port :io_jbi_j_pack5 => [:jbi, :io_jbi_j_pack5]
  port :io_jbi_j_adp => [:jbi, :io_jbi_j_adp]
  port :io_jbi_j_par => [:jbi, :io_jbi_j_par]
  port :iob_jbi_dbg_hi_data_buf => [:jbi, :iob_jbi_dbg_hi_data]
  port :iob_jbi_dbg_hi_vld_buf => [:jbi, :iob_jbi_dbg_hi_vld]
  port :iob_jbi_dbg_lo_data_buf => [:jbi, :iob_jbi_dbg_lo_data]
  port :iob_jbi_dbg_lo_vld_buf => [:jbi, :iob_jbi_dbg_lo_vld]

  instance :sparc0, Sparc
  port :phase_10ps => [:sparc0, :phase_10ps]
  port [:sparc0, :retire_valid] => :sparc0_retire_valid
  port [:sparc0, :retire_strand] => :sparc0_retire_strand
  port [:sparc0, :retire_pc] => :sparc0_retire_pc
  port [:sparc0, :retire_pa] => :sparc0_retire_pa
  port :fast_boot => [:sparc0, :fast_boot]
  port [:sparc0, :spc_pcx_req_pq] => :sparc0_spc_pcx_req_pq
  port [:sparc0, :spc_pcx_atom_pq] => :spc0_pcx_atom_pq
  port [:sparc0, :spc_pcx_data_pa] => :sparc0_spc_pcx_data_pa
  port [:sparc0, :spc_sscan_so] => :spc0_ctu_sscan_out
  port [:sparc0, :spc_scanout0] => :sparc0_spc_scanout0
  port [:sparc0, :spc_scanout1] => :sparc0_spc_scanout1
  port [:sparc0, :tst_ctu_mbist_done] => :spc0_ctu_mbistdone
  port [:sparc0, :tst_ctu_mbist_fail] => :spc0_ctu_mbisterr
  port [:sparc0, :spc_efc_ifuse_data] => :spc0_efc_ifuse_data
  port [:sparc0, :spc_efc_dfuse_data] => :spc0_efc_dfuse_data
  port :pcx_spc0_grant_px_buf1 => [:sparc0, :pcx_spc_grant_px]
  port :cpx_spc0_data_rdy_cx2_buf1 => [:sparc0, :cpx_spc_data_rdy_cx2]
  port :cpx_spc0_data_cx2_buf1 => [:sparc0, :cpx_spc_data_cx2]
  port :sparc0_const_cpuid => [:sparc0, :const_cpuid]
  port :ctu_spc_const_maskid => [:sparc0, :const_maskid]
  port :ctu_spc0_tck => [:sparc0, :ctu_tck]
  port :ctu_spc0_sscan_se => [:sparc0, :ctu_sscan_se]
  port :ctu_global_snap => [:sparc0, :ctu_sscan_snap]
  port :ctu_spc_sscan_tid => [:sparc0, :ctu_sscan_tid]
  port :ctu_spc0_mbisten_buf2 => [:sparc0, :ctu_tst_mbist_enable]
  port :efc_spc0246_fuse_clk1 => [:sparc0, :efc_spc_fuse_clk1]
  port :efc_spc0246_fuse_clk2 => [:sparc0, :efc_spc_fuse_clk2]
  port :efc_spc0_ifuse_ashift => [:sparc0, :efc_spc_ifuse_ashift]
  port :efc_spc0_ifuse_dshift => [:sparc0, :efc_spc_ifuse_dshift]
  port :efc_spc0246_fuse_data => [:sparc0, :efc_spc_ifuse_data]
  port :efc_spc0_dfuse_ashift => [:sparc0, :efc_spc_dfuse_ashift]
  port :efc_spc0_dfuse_dshift => [:sparc0, :efc_spc_dfuse_dshift]
  port :efc_spc0246_fuse_data => [:sparc0, :efc_spc_dfuse_data]
  port :ctu_tst_macrotest => [:sparc0, :ctu_tst_macrotest]
  port :ctu_tst_scan_disable => [:sparc0, :ctu_tst_scan_disable]
  port :ctu_tst_short_chain => [:sparc0, :ctu_tst_short_chain]
  port :global_shift_enable => [:sparc0, :global_shift_enable]
  port :ctu_tst_scanmode => [:sparc0, :ctu_tst_scanmode]
  port :sparc0_spc_scanin0 => [:sparc0, :spc_scanin0]
  port :sparc0_spc_scanin1 => [:sparc0, :spc_scanin1]
  port :rpt_spc0_cmp_cken => [:sparc0, :cluster_cken]
  port :sparc0_gclk => [:sparc0, :gclk]
  port :rpt_cmp_grst_l_c0 => [:sparc0, :cmp_grst_l]
  port :cmp_arst_l => [:sparc0, :cmp_arst_l]
  port :ctu_tst_pre_grst_l => [:sparc0, :ctu_tst_pre_grst_l]
  port :cmp_adbginit_l => [:sparc0, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c0 => [:sparc0, :gdbginit_l]

  instance :sparc1, Sparc
  port :phase_10ps => [:sparc1, :phase_10ps]
  port [:sparc1, :retire_valid] => :sparc1_retire_valid
  port [:sparc1, :retire_strand] => :sparc1_retire_strand
  port [:sparc1, :retire_pc] => :sparc1_retire_pc
  port [:sparc1, :retire_pa] => :sparc1_retire_pa
  port :fast_boot => [:sparc1, :fast_boot]
  port [:sparc1, :spc_pcx_req_pq] => :sparc1_spc_pcx_req_pq
  port [:sparc1, :spc_pcx_atom_pq] => :spc1_pcx_atom_pq
  port [:sparc1, :spc_pcx_data_pa] => :sparc1_spc_pcx_data_pa
  port [:sparc1, :spc_sscan_so] => :spc1_ctu_sscan_out
  port [:sparc1, :spc_scanout0] => :sparc1_spc_scanout0
  port [:sparc1, :spc_scanout1] => :sparc1_spc_scanout1
  port [:sparc1, :tst_ctu_mbist_done] => :spc1_ctu_mbistdone
  port [:sparc1, :tst_ctu_mbist_fail] => :spc1_ctu_mbisterr
  port [:sparc1, :spc_efc_ifuse_data] => :spc1_efc_ifuse_data
  port [:sparc1, :spc_efc_dfuse_data] => :spc1_efc_dfuse_data
  port :pcx_spc1_grant_px_buf1 => [:sparc1, :pcx_spc_grant_px]
  port :cpx_spc1_data_rdy_cx2_buf1 => [:sparc1, :cpx_spc_data_rdy_cx2]
  port :cpx_spc1_data_cx2_buf1 => [:sparc1, :cpx_spc_data_cx2]
  port :sparc1_const_cpuid => [:sparc1, :const_cpuid]
  port :ctu_spc_const_maskid => [:sparc1, :const_maskid]
  port :ctu_spc1_tck => [:sparc1, :ctu_tck]
  port :ctu_spc1_sscan_se => [:sparc1, :ctu_sscan_se]
  port :ctu_global_snap => [:sparc1, :ctu_sscan_snap]
  port :ctu_spc_sscan_tid => [:sparc1, :ctu_sscan_tid]
  port :ctu_spc1_mbisten_buf2 => [:sparc1, :ctu_tst_mbist_enable]
  port :efc_spc1357_fuse_clk1 => [:sparc1, :efc_spc_fuse_clk1]
  port :efc_spc1357_fuse_clk2 => [:sparc1, :efc_spc_fuse_clk2]
  port :efc_spc1_ifuse_ashift => [:sparc1, :efc_spc_ifuse_ashift]
  port :efc_spc1_ifuse_dshift => [:sparc1, :efc_spc_ifuse_dshift]
  port :efc_spc1357_fuse_data => [:sparc1, :efc_spc_ifuse_data]
  port :efc_spc1_dfuse_ashift => [:sparc1, :efc_spc_dfuse_ashift]
  port :efc_spc1_dfuse_dshift => [:sparc1, :efc_spc_dfuse_dshift]
  port :efc_spc1357_fuse_data => [:sparc1, :efc_spc_dfuse_data]
  port :ctu_tst_macrotest => [:sparc1, :ctu_tst_macrotest]
  port :ctu_tst_scan_disable => [:sparc1, :ctu_tst_scan_disable]
  port :ctu_tst_short_chain => [:sparc1, :ctu_tst_short_chain]
  port :global_shift_enable => [:sparc1, :global_shift_enable]
  port :ctu_tst_scanmode => [:sparc1, :ctu_tst_scanmode]
  port :sparc1_spc_scanin0 => [:sparc1, :spc_scanin0]
  port :sparc1_spc_scanin1 => [:sparc1, :spc_scanin1]
  port :rpt_spc1_cmp_cken => [:sparc1, :cluster_cken]
  port :sparc1_gclk => [:sparc1, :gclk]
  port :rpt_cmp_grst_l_c5 => [:sparc1, :cmp_grst_l]
  port :cmp_arst_l => [:sparc1, :cmp_arst_l]
  port :ctu_tst_pre_grst_l => [:sparc1, :ctu_tst_pre_grst_l]
  port :cmp_adbginit_l => [:sparc1, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c5 => [:sparc1, :gdbginit_l]

  instance :sparc2, Sparc
  port :phase_10ps => [:sparc2, :phase_10ps]
  port [:sparc2, :retire_valid] => :sparc2_retire_valid
  port [:sparc2, :retire_strand] => :sparc2_retire_strand
  port [:sparc2, :retire_pc] => :sparc2_retire_pc
  port [:sparc2, :retire_pa] => :sparc2_retire_pa
  port :fast_boot => [:sparc2, :fast_boot]
  port [:sparc2, :spc_pcx_req_pq] => :sparc2_spc_pcx_req_pq
  port [:sparc2, :spc_pcx_atom_pq] => :spc2_pcx_atom_pq
  port [:sparc2, :spc_pcx_data_pa] => :sparc2_spc_pcx_data_pa
  port [:sparc2, :spc_sscan_so] => :spc2_ctu_sscan_out
  port [:sparc2, :spc_scanout0] => :sparc2_spc_scanout0
  port [:sparc2, :spc_scanout1] => :sparc2_spc_scanout1
  port [:sparc2, :tst_ctu_mbist_done] => :spc2_ctu_mbistdone
  port [:sparc2, :tst_ctu_mbist_fail] => :spc2_ctu_mbisterr
  port [:sparc2, :spc_efc_ifuse_data] => :spc2_efc_ifuse_data
  port [:sparc2, :spc_efc_dfuse_data] => :spc2_efc_dfuse_data
  port :pcx_spc2_grant_px_buf1 => [:sparc2, :pcx_spc_grant_px]
  port :cpx_spc2_data_rdy_cx2_buf1 => [:sparc2, :cpx_spc_data_rdy_cx2]
  port :cpx_spc2_data_cx2_buf1 => [:sparc2, :cpx_spc_data_cx2]
  port :sparc2_const_cpuid => [:sparc2, :const_cpuid]
  port :ctu_spc_const_maskid => [:sparc2, :const_maskid]
  port :ctu_spc2_tck => [:sparc2, :ctu_tck]
  port :ctu_spc2_sscan_se => [:sparc2, :ctu_sscan_se]
  port :ctu_global_snap => [:sparc2, :ctu_sscan_snap]
  port :ctu_spc_sscan_tid => [:sparc2, :ctu_sscan_tid]
  port :ctu_spc2_mbisten_buf2 => [:sparc2, :ctu_tst_mbist_enable]
  port :efc_spc0246_fuse_clk1 => [:sparc2, :efc_spc_fuse_clk1]
  port :efc_spc0246_fuse_clk2 => [:sparc2, :efc_spc_fuse_clk2]
  port :efc_spc2_ifuse_ashift => [:sparc2, :efc_spc_ifuse_ashift]
  port :efc_spc2_ifuse_dshift => [:sparc2, :efc_spc_ifuse_dshift]
  port :efc_spc0246_fuse_data => [:sparc2, :efc_spc_ifuse_data]
  port :efc_spc2_dfuse_ashift => [:sparc2, :efc_spc_dfuse_ashift]
  port :efc_spc2_dfuse_dshift => [:sparc2, :efc_spc_dfuse_dshift]
  port :efc_spc0246_fuse_data => [:sparc2, :efc_spc_dfuse_data]
  port :ctu_tst_macrotest => [:sparc2, :ctu_tst_macrotest]
  port :ctu_tst_scan_disable => [:sparc2, :ctu_tst_scan_disable]
  port :ctu_tst_short_chain => [:sparc2, :ctu_tst_short_chain]
  port :global_shift_enable => [:sparc2, :global_shift_enable]
  port :ctu_tst_scanmode => [:sparc2, :ctu_tst_scanmode]
  port :sparc2_spc_scanin0 => [:sparc2, :spc_scanin0]
  port :sparc2_spc_scanin1 => [:sparc2, :spc_scanin1]
  port :rpt_spc2_cmp_cken => [:sparc2, :cluster_cken]
  port :sparc2_gclk => [:sparc2, :gclk]
  port :rpt_cmp_grst_l_c0 => [:sparc2, :cmp_grst_l]
  port :cmp_arst_l => [:sparc2, :cmp_arst_l]
  port :ctu_tst_pre_grst_l => [:sparc2, :ctu_tst_pre_grst_l]
  port :cmp_adbginit_l => [:sparc2, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c0 => [:sparc2, :gdbginit_l]

  instance :sparc3, Sparc
  port :phase_10ps => [:sparc3, :phase_10ps]
  port [:sparc3, :retire_valid] => :sparc3_retire_valid
  port [:sparc3, :retire_strand] => :sparc3_retire_strand
  port [:sparc3, :retire_pc] => :sparc3_retire_pc
  port [:sparc3, :retire_pa] => :sparc3_retire_pa
  port :fast_boot => [:sparc3, :fast_boot]
  port [:sparc3, :spc_pcx_req_pq] => :sparc3_spc_pcx_req_pq
  port [:sparc3, :spc_pcx_atom_pq] => :spc3_pcx_atom_pq
  port [:sparc3, :spc_pcx_data_pa] => :sparc3_spc_pcx_data_pa
  port [:sparc3, :spc_sscan_so] => :spc3_ctu_sscan_out
  port [:sparc3, :spc_scanout0] => :sparc3_spc_scanout0
  port [:sparc3, :spc_scanout1] => :sparc3_spc_scanout1
  port [:sparc3, :tst_ctu_mbist_done] => :spc3_ctu_mbistdone
  port [:sparc3, :tst_ctu_mbist_fail] => :spc3_ctu_mbisterr
  port [:sparc3, :spc_efc_ifuse_data] => :spc3_efc_ifuse_data
  port [:sparc3, :spc_efc_dfuse_data] => :spc3_efc_dfuse_data
  port :pcx_spc3_grant_px_buf1 => [:sparc3, :pcx_spc_grant_px]
  port :cpx_spc3_data_rdy_cx2_buf1 => [:sparc3, :cpx_spc_data_rdy_cx2]
  port :cpx_spc3_data_cx2_buf1 => [:sparc3, :cpx_spc_data_cx2]
  port :sparc3_const_cpuid => [:sparc3, :const_cpuid]
  port :ctu_spc_const_maskid => [:sparc3, :const_maskid]
  port :ctu_spc3_tck => [:sparc3, :ctu_tck]
  port :ctu_spc3_sscan_se => [:sparc3, :ctu_sscan_se]
  port :ctu_global_snap => [:sparc3, :ctu_sscan_snap]
  port :ctu_spc_sscan_tid => [:sparc3, :ctu_sscan_tid]
  port :ctu_spc3_mbisten_buf2 => [:sparc3, :ctu_tst_mbist_enable]
  port :efc_spc1357_fuse_clk1 => [:sparc3, :efc_spc_fuse_clk1]
  port :efc_spc1357_fuse_clk2 => [:sparc3, :efc_spc_fuse_clk2]
  port :efc_spc3_ifuse_ashift => [:sparc3, :efc_spc_ifuse_ashift]
  port :efc_spc3_ifuse_dshift => [:sparc3, :efc_spc_ifuse_dshift]
  port :efc_spc1357_fuse_data => [:sparc3, :efc_spc_ifuse_data]
  port :efc_spc3_dfuse_ashift => [:sparc3, :efc_spc_dfuse_ashift]
  port :efc_spc3_dfuse_dshift => [:sparc3, :efc_spc_dfuse_dshift]
  port :efc_spc1357_fuse_data => [:sparc3, :efc_spc_dfuse_data]
  port :ctu_tst_macrotest => [:sparc3, :ctu_tst_macrotest]
  port :ctu_tst_scan_disable => [:sparc3, :ctu_tst_scan_disable]
  port :ctu_tst_short_chain => [:sparc3, :ctu_tst_short_chain]
  port :global_shift_enable => [:sparc3, :global_shift_enable]
  port :ctu_tst_scanmode => [:sparc3, :ctu_tst_scanmode]
  port :sparc3_spc_scanin0 => [:sparc3, :spc_scanin0]
  port :sparc3_spc_scanin1 => [:sparc3, :spc_scanin1]
  port :rpt_spc3_cmp_cken => [:sparc3, :cluster_cken]
  port :sparc3_gclk => [:sparc3, :gclk]
  port :rpt_cmp_grst_l_c5 => [:sparc3, :cmp_grst_l]
  port :cmp_arst_l => [:sparc3, :cmp_arst_l]
  port :ctu_tst_pre_grst_l => [:sparc3, :ctu_tst_pre_grst_l]
  port :cmp_adbginit_l => [:sparc3, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c5 => [:sparc3, :gdbginit_l]

  instance :sparc4, Sparc
  port :phase_10ps => [:sparc4, :phase_10ps]
  port [:sparc4, :retire_valid] => :sparc4_retire_valid
  port [:sparc4, :retire_strand] => :sparc4_retire_strand
  port [:sparc4, :retire_pc] => :sparc4_retire_pc
  port [:sparc4, :retire_pa] => :sparc4_retire_pa
  port :fast_boot => [:sparc4, :fast_boot]
  port [:sparc4, :spc_pcx_req_pq] => :sparc4_spc_pcx_req_pq
  port [:sparc4, :spc_pcx_atom_pq] => :spc4_pcx_atom_pq
  port [:sparc4, :spc_pcx_data_pa] => :sparc4_spc_pcx_data_pa
  port [:sparc4, :spc_sscan_so] => :spc4_ctu_sscan_out
  port [:sparc4, :spc_scanout0] => :sparc4_spc_scanout0
  port [:sparc4, :spc_scanout1] => :sparc4_spc_scanout1
  port [:sparc4, :tst_ctu_mbist_done] => :spc4_ctu_mbistdone
  port [:sparc4, :tst_ctu_mbist_fail] => :spc4_ctu_mbisterr
  port [:sparc4, :spc_efc_ifuse_data] => :spc4_efc_ifuse_data
  port [:sparc4, :spc_efc_dfuse_data] => :spc4_efc_dfuse_data
  port :pcx_spc4_grant_px_buf1 => [:sparc4, :pcx_spc_grant_px]
  port :cpx_spc4_data_rdy_cx2_buf1 => [:sparc4, :cpx_spc_data_rdy_cx2]
  port :cpx_spc4_data_cx2_buf1 => [:sparc4, :cpx_spc_data_cx2]
  port :sparc4_const_cpuid => [:sparc4, :const_cpuid]
  port :ctu_spc_const_maskid => [:sparc4, :const_maskid]
  port :ctu_spc4_tck => [:sparc4, :ctu_tck]
  port :ctu_spc4_sscan_se => [:sparc4, :ctu_sscan_se]
  port :ctu_global_snap => [:sparc4, :ctu_sscan_snap]
  port :ctu_spc_sscan_tid => [:sparc4, :ctu_sscan_tid]
  port :ctu_spc4_mbisten_buf2 => [:sparc4, :ctu_tst_mbist_enable]
  port :efc_spc0246_fuse_clk1 => [:sparc4, :efc_spc_fuse_clk1]
  port :efc_spc0246_fuse_clk2 => [:sparc4, :efc_spc_fuse_clk2]
  port :efc_spc4_ifuse_ashift => [:sparc4, :efc_spc_ifuse_ashift]
  port :efc_spc4_ifuse_dshift => [:sparc4, :efc_spc_ifuse_dshift]
  port :efc_spc0246_fuse_data => [:sparc4, :efc_spc_ifuse_data]
  port :efc_spc4_dfuse_ashift => [:sparc4, :efc_spc_dfuse_ashift]
  port :efc_spc4_dfuse_dshift => [:sparc4, :efc_spc_dfuse_dshift]
  port :efc_spc0246_fuse_data => [:sparc4, :efc_spc_dfuse_data]
  port :ctu_tst_macrotest => [:sparc4, :ctu_tst_macrotest]
  port :ctu_tst_scan_disable => [:sparc4, :ctu_tst_scan_disable]
  port :ctu_tst_short_chain => [:sparc4, :ctu_tst_short_chain]
  port :global_shift_enable => [:sparc4, :global_shift_enable]
  port :ctu_tst_scanmode => [:sparc4, :ctu_tst_scanmode]
  port :sparc4_spc_scanin0 => [:sparc4, :spc_scanin0]
  port :sparc4_spc_scanin1 => [:sparc4, :spc_scanin1]
  port :rpt_spc4_cmp_cken => [:sparc4, :cluster_cken]
  port :sparc4_gclk => [:sparc4, :gclk]
  port :rpt_cmp_grst_l_c2 => [:sparc4, :cmp_grst_l]
  port :cmp_arst_l => [:sparc4, :cmp_arst_l]
  port :ctu_tst_pre_grst_l => [:sparc4, :ctu_tst_pre_grst_l]
  port :cmp_adbginit_l => [:sparc4, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c2 => [:sparc4, :gdbginit_l]

  instance :sparc5, Sparc
  port :phase_10ps => [:sparc5, :phase_10ps]
  port [:sparc5, :retire_valid] => :sparc5_retire_valid
  port [:sparc5, :retire_strand] => :sparc5_retire_strand
  port [:sparc5, :retire_pc] => :sparc5_retire_pc
  port [:sparc5, :retire_pa] => :sparc5_retire_pa
  port :fast_boot => [:sparc5, :fast_boot]
  port [:sparc5, :spc_pcx_req_pq] => :sparc5_spc_pcx_req_pq
  port [:sparc5, :spc_pcx_atom_pq] => :spc5_pcx_atom_pq
  port [:sparc5, :spc_pcx_data_pa] => :sparc5_spc_pcx_data_pa
  port [:sparc5, :spc_sscan_so] => :spc5_ctu_sscan_out
  port [:sparc5, :spc_scanout0] => :sparc5_spc_scanout0
  port [:sparc5, :spc_scanout1] => :sparc5_spc_scanout1
  port [:sparc5, :tst_ctu_mbist_done] => :spc5_ctu_mbistdone
  port [:sparc5, :tst_ctu_mbist_fail] => :spc5_ctu_mbisterr
  port [:sparc5, :spc_efc_ifuse_data] => :spc5_efc_ifuse_data
  port [:sparc5, :spc_efc_dfuse_data] => :spc5_efc_dfuse_data
  port :pcx_spc5_grant_px_buf1 => [:sparc5, :pcx_spc_grant_px]
  port :cpx_spc5_data_rdy_cx2_buf1 => [:sparc5, :cpx_spc_data_rdy_cx2]
  port :cpx_spc5_data_cx2_buf1 => [:sparc5, :cpx_spc_data_cx2]
  port :sparc5_const_cpuid => [:sparc5, :const_cpuid]
  port :ctu_spc_const_maskid => [:sparc5, :const_maskid]
  port :ctu_spc5_tck => [:sparc5, :ctu_tck]
  port :ctu_spc5_sscan_se => [:sparc5, :ctu_sscan_se]
  port :ctu_global_snap => [:sparc5, :ctu_sscan_snap]
  port :ctu_spc_sscan_tid => [:sparc5, :ctu_sscan_tid]
  port :ctu_spc5_mbisten_buf2 => [:sparc5, :ctu_tst_mbist_enable]
  port :efc_spc1357_fuse_clk1 => [:sparc5, :efc_spc_fuse_clk1]
  port :efc_spc1357_fuse_clk2 => [:sparc5, :efc_spc_fuse_clk2]
  port :efc_spc5_ifuse_ashift => [:sparc5, :efc_spc_ifuse_ashift]
  port :efc_spc5_ifuse_dshift => [:sparc5, :efc_spc_ifuse_dshift]
  port :efc_spc1357_fuse_data => [:sparc5, :efc_spc_ifuse_data]
  port :efc_spc5_dfuse_ashift => [:sparc5, :efc_spc_dfuse_ashift]
  port :efc_spc5_dfuse_dshift => [:sparc5, :efc_spc_dfuse_dshift]
  port :efc_spc1357_fuse_data => [:sparc5, :efc_spc_dfuse_data]
  port :ctu_tst_macrotest => [:sparc5, :ctu_tst_macrotest]
  port :ctu_tst_scan_disable => [:sparc5, :ctu_tst_scan_disable]
  port :ctu_tst_short_chain => [:sparc5, :ctu_tst_short_chain]
  port :global_shift_enable => [:sparc5, :global_shift_enable]
  port :ctu_tst_scanmode => [:sparc5, :ctu_tst_scanmode]
  port :sparc5_spc_scanin0 => [:sparc5, :spc_scanin0]
  port :sparc5_spc_scanin1 => [:sparc5, :spc_scanin1]
  port :rpt_spc5_cmp_cken => [:sparc5, :cluster_cken]
  port :sparc5_gclk => [:sparc5, :gclk]
  port :rpt_cmp_grst_l_c7 => [:sparc5, :cmp_grst_l]
  port :cmp_arst_l => [:sparc5, :cmp_arst_l]
  port :ctu_tst_pre_grst_l => [:sparc5, :ctu_tst_pre_grst_l]
  port :cmp_adbginit_l => [:sparc5, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c7 => [:sparc5, :gdbginit_l]

  instance :sparc6, Sparc
  port :phase_10ps => [:sparc6, :phase_10ps]
  port [:sparc6, :retire_valid] => :sparc6_retire_valid
  port [:sparc6, :retire_strand] => :sparc6_retire_strand
  port [:sparc6, :retire_pc] => :sparc6_retire_pc
  port [:sparc6, :retire_pa] => :sparc6_retire_pa
  port :fast_boot => [:sparc6, :fast_boot]
  port [:sparc6, :spc_pcx_req_pq] => :sparc6_spc_pcx_req_pq
  port [:sparc6, :spc_pcx_atom_pq] => :spc6_pcx_atom_pq
  port [:sparc6, :spc_pcx_data_pa] => :sparc6_spc_pcx_data_pa
  port [:sparc6, :spc_sscan_so] => :spc6_ctu_sscan_out
  port [:sparc6, :spc_scanout0] => :sparc6_spc_scanout0
  port [:sparc6, :spc_scanout1] => :sparc6_spc_scanout1
  port [:sparc6, :tst_ctu_mbist_done] => :spc6_ctu_mbistdone
  port [:sparc6, :tst_ctu_mbist_fail] => :spc6_ctu_mbisterr
  port [:sparc6, :spc_efc_ifuse_data] => :spc6_efc_ifuse_data
  port [:sparc6, :spc_efc_dfuse_data] => :spc6_efc_dfuse_data
  port :pcx_spc6_grant_px_buf1 => [:sparc6, :pcx_spc_grant_px]
  port :cpx_spc6_data_rdy_cx2_buf1 => [:sparc6, :cpx_spc_data_rdy_cx2]
  port :cpx_spc6_data_cx2_buf1 => [:sparc6, :cpx_spc_data_cx2]
  port :sparc6_const_cpuid => [:sparc6, :const_cpuid]
  port :ctu_spc_const_maskid => [:sparc6, :const_maskid]
  port :ctu_spc6_tck => [:sparc6, :ctu_tck]
  port :ctu_spc6_sscan_se => [:sparc6, :ctu_sscan_se]
  port :ctu_global_snap => [:sparc6, :ctu_sscan_snap]
  port :ctu_spc_sscan_tid => [:sparc6, :ctu_sscan_tid]
  port :ctu_spc6_mbisten_buf2 => [:sparc6, :ctu_tst_mbist_enable]
  port :efc_spc0246_fuse_clk1 => [:sparc6, :efc_spc_fuse_clk1]
  port :efc_spc0246_fuse_clk2 => [:sparc6, :efc_spc_fuse_clk2]
  port :efc_spc6_ifuse_ashift => [:sparc6, :efc_spc_ifuse_ashift]
  port :efc_spc6_ifuse_dshift => [:sparc6, :efc_spc_ifuse_dshift]
  port :efc_spc0246_fuse_data => [:sparc6, :efc_spc_ifuse_data]
  port :efc_spc6_dfuse_ashift => [:sparc6, :efc_spc_dfuse_ashift]
  port :efc_spc6_dfuse_dshift => [:sparc6, :efc_spc_dfuse_dshift]
  port :efc_spc0246_fuse_data => [:sparc6, :efc_spc_dfuse_data]
  port :ctu_tst_macrotest => [:sparc6, :ctu_tst_macrotest]
  port :ctu_tst_scan_disable => [:sparc6, :ctu_tst_scan_disable]
  port :ctu_tst_short_chain => [:sparc6, :ctu_tst_short_chain]
  port :global_shift_enable => [:sparc6, :global_shift_enable]
  port :ctu_tst_scanmode => [:sparc6, :ctu_tst_scanmode]
  port :sparc6_spc_scanin0 => [:sparc6, :spc_scanin0]
  port :sparc6_spc_scanin1 => [:sparc6, :spc_scanin1]
  port :rpt_spc6_cmp_cken => [:sparc6, :cluster_cken]
  port :sparc6_gclk => [:sparc6, :gclk]
  port :rpt_cmp_grst_l_c2 => [:sparc6, :cmp_grst_l]
  port :cmp_arst_l => [:sparc6, :cmp_arst_l]
  port :ctu_tst_pre_grst_l => [:sparc6, :ctu_tst_pre_grst_l]
  port :cmp_adbginit_l => [:sparc6, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c2 => [:sparc6, :gdbginit_l]

  instance :sparc7, Sparc
  port :phase_10ps => [:sparc7, :phase_10ps]
  port [:sparc7, :retire_valid] => :sparc7_retire_valid
  port [:sparc7, :retire_strand] => :sparc7_retire_strand
  port [:sparc7, :retire_pc] => :sparc7_retire_pc
  port [:sparc7, :retire_pa] => :sparc7_retire_pa
  port :fast_boot => [:sparc7, :fast_boot]
  port [:sparc7, :spc_pcx_req_pq] => :sparc7_spc_pcx_req_pq
  port [:sparc7, :spc_pcx_atom_pq] => :spc7_pcx_atom_pq
  port [:sparc7, :spc_pcx_data_pa] => :sparc7_spc_pcx_data_pa
  port [:sparc7, :spc_sscan_so] => :spc7_ctu_sscan_out
  port [:sparc7, :spc_scanout0] => :sparc7_spc_scanout0
  port [:sparc7, :spc_scanout1] => :sparc7_spc_scanout1
  port [:sparc7, :tst_ctu_mbist_done] => :spc7_ctu_mbistdone
  port [:sparc7, :tst_ctu_mbist_fail] => :spc7_ctu_mbisterr
  port [:sparc7, :spc_efc_ifuse_data] => :spc7_efc_ifuse_data
  port [:sparc7, :spc_efc_dfuse_data] => :spc7_efc_dfuse_data
  port :pcx_spc7_grant_px_buf1 => [:sparc7, :pcx_spc_grant_px]
  port :cpx_spc7_data_rdy_cx2_buf1 => [:sparc7, :cpx_spc_data_rdy_cx2]
  port :cpx_spc7_data_cx2_buf1 => [:sparc7, :cpx_spc_data_cx2]
  port :sparc7_const_cpuid => [:sparc7, :const_cpuid]
  port :ctu_spc_const_maskid => [:sparc7, :const_maskid]
  port :ctu_spc7_tck => [:sparc7, :ctu_tck]
  port :ctu_spc7_sscan_se => [:sparc7, :ctu_sscan_se]
  port :ctu_global_snap => [:sparc7, :ctu_sscan_snap]
  port :ctu_spc_sscan_tid => [:sparc7, :ctu_sscan_tid]
  port :ctu_spc7_mbisten_buf2 => [:sparc7, :ctu_tst_mbist_enable]
  port :efc_spc1357_fuse_clk1 => [:sparc7, :efc_spc_fuse_clk1]
  port :efc_spc1357_fuse_clk2 => [:sparc7, :efc_spc_fuse_clk2]
  port :efc_spc7_ifuse_ashift => [:sparc7, :efc_spc_ifuse_ashift]
  port :efc_spc7_ifuse_dshift => [:sparc7, :efc_spc_ifuse_dshift]
  port :efc_spc1357_fuse_data => [:sparc7, :efc_spc_ifuse_data]
  port :efc_spc7_dfuse_ashift => [:sparc7, :efc_spc_dfuse_ashift]
  port :efc_spc7_dfuse_dshift => [:sparc7, :efc_spc_dfuse_dshift]
  port :efc_spc1357_fuse_data => [:sparc7, :efc_spc_dfuse_data]
  port :ctu_tst_macrotest => [:sparc7, :ctu_tst_macrotest]
  port :ctu_tst_scan_disable => [:sparc7, :ctu_tst_scan_disable]
  port :ctu_tst_short_chain => [:sparc7, :ctu_tst_short_chain]
  port :global_shift_enable => [:sparc7, :global_shift_enable]
  port :ctu_tst_scanmode => [:sparc7, :ctu_tst_scanmode]
  port :sparc7_spc_scanin0 => [:sparc7, :spc_scanin0]
  port :sparc7_spc_scanin1 => [:sparc7, :spc_scanin1]
  port :rpt_spc7_cmp_cken => [:sparc7, :cluster_cken]
  port :sparc7_gclk => [:sparc7, :gclk]
  port :rpt_cmp_grst_l_c7 => [:sparc7, :cmp_grst_l]
  port :cmp_arst_l => [:sparc7, :cmp_arst_l]
  port :ctu_tst_pre_grst_l => [:sparc7, :ctu_tst_pre_grst_l]
  port :cmp_adbginit_l => [:sparc7, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c7 => [:sparc7, :gdbginit_l]

  instance :fpu, Fpu
  port :phase_10ps => [:fpu, :phase_10ps]
  port :pcx_fp_data_rdy_px2 => [:fpu, :pcx_fpio_data_rdy_px2]
  port :pcx_fp_data_px2 => [:fpu, :pcx_fpio_data_px2]
  port :cmp_arst_l => [:fpu, :arst_l]
  port :rpt_cmp_grst_l_c6 => [:fpu, :grst_l]
  port :fpu_gclk => [:fpu, :gclk]
  port :rpt_fpu_cmp_cken => [:fpu, :cluster_cken]
  port [:fpu, :fp_cpx_req_cq] => :fpu_fp_cpx_req_cq
  port [:fpu, :fp_cpx_data_ca] => :fpu_fp_cpx_data_ca
  port :ctu_tst_pre_grst_l => [:fpu, :ctu_tst_pre_grst_l]
  port :global_shift_enable => [:fpu, :global_shift_enable]
  port :ctu_tst_scan_disable => [:fpu, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:fpu, :ctu_tst_scanmode]
  port :ctu_tst_macrotest => [:fpu, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:fpu, :ctu_tst_short_chain]
  port :rdram2_fpu_so => [:fpu, :si]
  port [:fpu, :so] => :fpu_rdram3_so

  instance :ccx, Ccx
  port :phase_10ps => [:ccx, :phase_10ps]
  port [:ccx, :clock_disagree] => :ccx_clock_disagree
  port [:ccx, :pcx_spc7_grant_px] => :ccx_pcx_spc7_grant_px
  port [:ccx, :pcx_spc6_grant_px] => :ccx_pcx_spc6_grant_px
  port [:ccx, :pcx_spc5_grant_px] => :ccx_pcx_spc5_grant_px
  port [:ccx, :pcx_spc4_grant_px] => :ccx_pcx_spc4_grant_px
  port [:ccx, :pcx_spc3_grant_px] => :ccx_pcx_spc3_grant_px
  port [:ccx, :pcx_spc2_grant_px] => :ccx_pcx_spc2_grant_px
  port [:ccx, :pcx_spc1_grant_px] => :ccx_pcx_spc1_grant_px
  port [:ccx, :pcx_spc0_grant_px] => :ccx_pcx_spc0_grant_px
  port [:ccx, :pcx_sctag3_data_rdy_px1] => :pcx_sctag3_data_rdy_px1
  port [:ccx, :pcx_sctag3_data_px2] => :ccx_pcx_sctag3_data_px2
  port [:ccx, :pcx_sctag3_atm_px1] => :pcx_sctag3_atm_px1
  port [:ccx, :pcx_sctag2_data_rdy_px1] => :pcx_sctag2_data_rdy_px1
  port [:ccx, :pcx_sctag2_data_px2] => :ccx_pcx_sctag2_data_px2
  port [:ccx, :pcx_sctag2_atm_px1] => :pcx_sctag2_atm_px1
  port [:ccx, :pcx_sctag1_data_rdy_px1] => :pcx_sctag1_data_rdy_px1
  port [:ccx, :pcx_sctag1_data_px2] => :ccx_pcx_sctag1_data_px2
  port [:ccx, :pcx_sctag1_atm_px1] => :pcx_sctag1_atm_px1
  port [:ccx, :pcx_sctag0_data_rdy_px1] => :pcx_sctag0_data_rdy_px1
  port [:ccx, :pcx_sctag0_data_px2] => :ccx_pcx_sctag0_data_px2
  port [:ccx, :pcx_sctag0_atm_px1] => :pcx_sctag0_atm_px1
  port [:ccx, :pcx_iob_data_rdy_px2] => :pcx_iob_data_rdy_px2
  port [:ccx, :pcx_iob_data_px2] => :ccx_pcx_iob_data_px2
  port [:ccx, :pcx_fp_data_rdy_px2] => :pcx_fp_data_rdy_px2
  port [:ccx, :pcx_fp_data_px2] => :ccx_pcx_fp_data_px2
  port [:ccx, :cpx_spc7_data_rdy_cx2] => :cpx_spc7_data_rdy_cx2
  port [:ccx, :cpx_spc7_data_cx2] => :ccx_cpx_spc7_data_cx2
  port [:ccx, :cpx_spc6_data_rdy_cx2] => :cpx_spc6_data_rdy_cx2
  port [:ccx, :cpx_spc6_data_cx2] => :ccx_cpx_spc6_data_cx2
  port [:ccx, :cpx_spc5_data_rdy_cx2] => :cpx_spc5_data_rdy_cx2
  port [:ccx, :cpx_spc5_data_cx2] => :ccx_cpx_spc5_data_cx2
  port [:ccx, :cpx_spc4_data_rdy_cx2] => :cpx_spc4_data_rdy_cx2
  port [:ccx, :cpx_spc4_data_cx2] => :ccx_cpx_spc4_data_cx2
  port [:ccx, :cpx_spc3_data_rdy_cx2] => :cpx_spc3_data_rdy_cx2
  port [:ccx, :cpx_spc3_data_cx2] => :ccx_cpx_spc3_data_cx2
  port [:ccx, :cpx_spc2_data_rdy_cx2] => :cpx_spc2_data_rdy_cx2
  port [:ccx, :cpx_spc2_data_cx2] => :ccx_cpx_spc2_data_cx2
  port [:ccx, :cpx_spc1_data_rdy_cx2] => :cpx_spc1_data_rdy_cx2
  port [:ccx, :cpx_spc1_data_cx2] => :ccx_cpx_spc1_data_cx2
  port [:ccx, :cpx_spc0_data_rdy_cx2] => :cpx_spc0_data_rdy_cx2
  port [:ccx, :cpx_spc0_data_cx2] => :ccx_cpx_spc0_data_cx2
  port [:ccx, :cpx_sctag3_grant_cx] => :ccx_cpx_sctag3_grant_cx
  port [:ccx, :cpx_sctag2_grant_cx] => :ccx_cpx_sctag2_grant_cx
  port [:ccx, :cpx_sctag1_grant_cx] => :ccx_cpx_sctag1_grant_cx
  port [:ccx, :cpx_sctag0_grant_cx] => :ccx_cpx_sctag0_grant_cx
  port [:ccx, :cpx_iob_grant_cx2] => :ccx_cpx_iob_grant_cx2
  port [:ccx, :ccx_scanout1] => :ccx_ccx_scanout1
  port [:ccx, :ccx_scanout0] => :ccx_ccx_scanout0
  port [:ccx, :rclk] => :ccx_rclk
  port :spc7_pcx_req_pq_buf1 => [:ccx, :spc7_pcx_req_pq]
  port :spc7_pcx_data_pa_buf1 => [:ccx, :spc7_pcx_data_pa]
  port :spc7_pcx_atom_pq_buf1 => [:ccx, :spc7_pcx_atom_pq]
  port :spc6_pcx_req_pq_buf1 => [:ccx, :spc6_pcx_req_pq]
  port :spc6_pcx_data_pa_buf1 => [:ccx, :spc6_pcx_data_pa]
  port :spc6_pcx_atom_pq_buf1 => [:ccx, :spc6_pcx_atom_pq]
  port :spc5_pcx_req_pq_buf1 => [:ccx, :spc5_pcx_req_pq]
  port :spc5_pcx_data_pa_buf1 => [:ccx, :spc5_pcx_data_pa]
  port :spc5_pcx_atom_pq_buf1 => [:ccx, :spc5_pcx_atom_pq]
  port :spc4_pcx_req_pq_buf1 => [:ccx, :spc4_pcx_req_pq]
  port :spc4_pcx_data_pa_buf1 => [:ccx, :spc4_pcx_data_pa]
  port :spc4_pcx_atom_pq_buf1 => [:ccx, :spc4_pcx_atom_pq]
  port :spc3_pcx_req_pq_buf1 => [:ccx, :spc3_pcx_req_pq]
  port :spc3_pcx_data_pa_buf1 => [:ccx, :spc3_pcx_data_pa]
  port :spc3_pcx_atom_pq_buf1 => [:ccx, :spc3_pcx_atom_pq]
  port :spc2_pcx_req_pq_buf1 => [:ccx, :spc2_pcx_req_pq]
  port :spc2_pcx_data_pa_buf1 => [:ccx, :spc2_pcx_data_pa]
  port :spc2_pcx_atom_pq_buf1 => [:ccx, :spc2_pcx_atom_pq]
  port :spc1_pcx_req_pq_buf1 => [:ccx, :spc1_pcx_req_pq]
  port :spc1_pcx_data_pa_buf1 => [:ccx, :spc1_pcx_data_pa]
  port :spc1_pcx_atom_pq_buf1 => [:ccx, :spc1_pcx_atom_pq]
  port :spc0_pcx_req_pq_buf1 => [:ccx, :spc0_pcx_req_pq]
  port :spc0_pcx_data_pa_buf1 => [:ccx, :spc0_pcx_data_pa]
  port :spc0_pcx_atom_pq_buf1 => [:ccx, :spc0_pcx_atom_pq]
  port :sctag3_pcx_stall_pq_buf => [:ccx, :sctag3_pcx_stall_pq]
  port :sctag3_cpx_req_cq_buf => [:ccx, :sctag3_cpx_req_cq]
  port :sctag3_cpx_data_ca_buf => [:ccx, :sctag3_cpx_data_ca]
  port :sctag3_cpx_atom_cq_buf => [:ccx, :sctag3_cpx_atom_cq]
  port :sctag2_pcx_stall_pq_buf => [:ccx, :sctag2_pcx_stall_pq]
  port :sctag2_cpx_req_cq_buf => [:ccx, :sctag2_cpx_req_cq]
  port :sctag2_cpx_data_ca_buf => [:ccx, :sctag2_cpx_data_ca]
  port :sctag2_cpx_atom_cq_buf => [:ccx, :sctag2_cpx_atom_cq]
  port :sctag1_pcx_stall_pq_buf => [:ccx, :sctag1_pcx_stall_pq]
  port :sctag1_cpx_req_cq_buf => [:ccx, :sctag1_cpx_req_cq]
  port :sctag1_cpx_data_ca_buf => [:ccx, :sctag1_cpx_data_ca]
  port :sctag1_cpx_atom_cq_buf => [:ccx, :sctag1_cpx_atom_cq]
  port :sctag0_pcx_stall_pq_buf => [:ccx, :sctag0_pcx_stall_pq]
  port :sctag0_cpx_req_cq_buf => [:ccx, :sctag0_cpx_req_cq]
  port :sctag0_cpx_data_ca_buf => [:ccx, :sctag0_cpx_data_ca]
  port :sctag0_cpx_atom_cq_buf => [:ccx, :sctag0_cpx_atom_cq]
  port :iob_cpx_req_cq_buf => [:ccx, :iob_cpx_req_cq]
  port :iob_cpx_data_ca_buf => [:ccx, :iob_cpx_data_ca]
  port :global_shift_enable => [:ccx, :global_shift_enable]
  port :rpt_cmp_gdbginit_l_c3 => [:ccx, :gdbginit_l]
  port :ccx_gclk => [:ccx, :gclk]
  port :fp_cpx_req_cq => [:ccx, :fp_cpx_req_cq]
  port :fp_cpx_data_ca => [:ccx, :fp_cpx_data_ca]
  port :ctu_tst_short_chain => [:ccx, :ctu_tst_short_chain]
  port :ctu_tst_scanmode => [:ccx, :ctu_tst_scanmode]
  port :ctu_tst_scan_disable => [:ccx, :ctu_tst_scan_disable]
  port :ctu_tst_pre_grst_l => [:ccx, :ctu_tst_pre_grst_l]
  port :ctu_tst_macrotest => [:ccx, :ctu_tst_macrotest]
  port :rpt_cmp_grst_l_c3 => [:ccx, :cmp_grst_l]
  port :cmp_arst_l => [:ccx, :cmp_arst_l]
  port :rpt_ccx_cmp_cken => [:ccx, :clk_ccx_cken]
  port :ccx_ccx_scanin1 => [:ccx, :ccx_scanin1]
  port :ccx_ccx_scanin0 => [:ccx, :ccx_scanin0]
  port :cmp_adbginit_l => [:ccx, :adbginit_l]
  port :iob_pcx_stall_pq_buf => [:ccx, :iob_pcx_stall_pq]

  instance :sctag_pcx_rptr_0, SctagPcxRptr0
  port [:sctag_pcx_rptr_0, :sig_buf] => :sctag_pcx_rptr_0_sig_buf
  port :sctag_pcx_rptr_0_sig => [:sctag_pcx_rptr_0, :sig]

  instance :sctag_pcx_rptr_1, SctagPcxRptr1
  port [:sctag_pcx_rptr_1, :sig_buf] => :sctag_pcx_rptr_1_sig_buf
  port :sctag_pcx_rptr_1_sig => [:sctag_pcx_rptr_1, :sig]

  instance :sctag_pcx_rptr_2, SctagPcxRptr2
  port [:sctag_pcx_rptr_2, :sig_buf] => :sctag_pcx_rptr_2_sig_buf
  port :sctag_pcx_rptr_2_sig => [:sctag_pcx_rptr_2, :sig]

  instance :sctag_pcx_rptr_3, SctagPcxRptr3
  port [:sctag_pcx_rptr_3, :sig_buf] => :sctag_pcx_rptr_3_sig_buf
  port :sctag_pcx_rptr_3_sig => [:sctag_pcx_rptr_3, :sig]

  instance :sctag_cpx_rptr_0, SctagCpxRptr0
  port [:sctag_cpx_rptr_0, :sig_buf] => :sctag_cpx_rptr_0_sig_buf
  port :sctag_cpx_rptr_0_sig => [:sctag_cpx_rptr_0, :sig]

  instance :sctag_cpx_rptr_1, SctagCpxRptr1
  port [:sctag_cpx_rptr_1, :sig_buf] => :sctag_cpx_rptr_1_sig_buf
  port :sctag_cpx_rptr_1_sig => [:sctag_cpx_rptr_1, :sig]

  instance :sctag_cpx_rptr_2, SctagCpxRptr2
  port [:sctag_cpx_rptr_2, :sig_buf] => :sctag_cpx_rptr_2_sig_buf
  port :sctag_cpx_rptr_2_sig => [:sctag_cpx_rptr_2, :sig]

  instance :sctag_cpx_rptr_3, SctagCpxRptr3
  port [:sctag_cpx_rptr_3, :sig_buf] => :sctag_cpx_rptr_3_sig_buf
  port :sctag_cpx_rptr_3_sig => [:sctag_cpx_rptr_3, :sig]

  instance :ccx_iob_rptr, CcxIobRptr
  port [:ccx_iob_rptr, :sig_buf] => :ccx_iob_rptr_sig_buf
  port :ccx_iob_rptr_sig => [:ccx_iob_rptr, :sig]

  instance :iob_ccx_rptr, IobCcxRptr
  port [:iob_ccx_rptr, :sig_buf] => :iob_ccx_rptr_sig_buf
  port :iob_ccx_rptr_sig => [:iob_ccx_rptr, :sig]

  instance :iob_jbi_rptr_0, IobJbiRptr0
  port [:iob_jbi_rptr_0, :sig_buf] => :iob_jbi_rptr_0_sig_buf
  port :iob_jbi_rptr_0_sig => [:iob_jbi_rptr_0, :sig]

  instance :iob_jbi_rptr_1, IobJbiRptr1
  port [:iob_jbi_rptr_1, :sig_buf] => :iob_jbi_rptr_1_sig_buf
  port :iob_jbi_rptr_1_sig => [:iob_jbi_rptr_1, :sig]

  instance :dram02, Dram
  port :phase_10ps => [:dram02, :phase_10ps]
  port :fast_boot => [:dram02, :fast_boot]
  port [:dram02, :physical_dram_queue_empty] => :dram02_physical_dram_queue_empty
  port [:dram02, :dram_io_addr0] => :dram02_dram_io_addr0
  port [:dram02, :dram_io_addr1] => :dram02_dram_io_addr1
  port [:dram02, :dram_io_bank0] => :dram02_dram_io_bank0
  port [:dram02, :dram_io_bank1] => :dram02_dram_io_bank1
  port [:dram02, :dram_io_cas0_l] => :dram0_io_cas_l
  port [:dram02, :dram_io_cas1_l] => :dram2_io_cas_l
  port [:dram02, :dram_io_channel_disabled0] => :dram0_io_channel_disabled
  port [:dram02, :dram_io_channel_disabled1] => :dram2_io_channel_disabled
  port [:dram02, :dram_io_cke0] => :dram0_io_cke
  port [:dram02, :dram_io_cke1] => :dram2_io_cke
  port [:dram02, :dram_io_clk_enable0] => :dram0_io_clk_enable
  port [:dram02, :dram_io_clk_enable1] => :dram2_io_clk_enable
  port [:dram02, :dram_io_cs0_l] => :dram02_dram_io_cs0_l
  port [:dram02, :dram_io_cs1_l] => :dram02_dram_io_cs1_l
  port [:dram02, :dram_io_data0_out] => :dram02_dram_io_data0_out
  port [:dram02, :dram_io_data1_out] => :dram02_dram_io_data1_out
  port [:dram02, :dram_io_drive_data0] => :dram0_io_drive_data
  port [:dram02, :dram_io_drive_data1] => :dram2_io_drive_data
  port [:dram02, :dram_io_drive_enable0] => :dram0_io_drive_enable
  port [:dram02, :dram_io_drive_enable1] => :dram2_io_drive_enable
  port [:dram02, :dram_io_pad_clk_inv0] => :dram0_io_pad_clk_inv
  port [:dram02, :dram_io_pad_clk_inv1] => :dram2_io_pad_clk_inv
  port [:dram02, :dram_io_pad_enable0] => :dram0_io_pad_enable
  port [:dram02, :dram_io_pad_enable1] => :dram2_io_pad_enable
  port [:dram02, :dram_io_ptr_clk_inv0] => :dram02_dram_io_ptr_clk_inv0
  port [:dram02, :dram_io_ptr_clk_inv1] => :dram02_dram_io_ptr_clk_inv1
  port [:dram02, :dram_io_ras0_l] => :dram0_io_ras_l
  port [:dram02, :dram_io_ras1_l] => :dram2_io_ras_l
  port [:dram02, :dram_io_write_en0_l] => :dram0_io_write_en_l
  port [:dram02, :dram_io_write_en1_l] => :dram2_io_write_en_l
  port [:dram02, :dram_sctag0_data_vld_r0] => :dram02_sctag0_data_vld_r0
  port [:dram02, :dram_sctag0_rd_ack] => :dram02_sctag0_rd_ack
  port [:dram02, :dram_sctag0_scb_mecc_err] => :dram02_sctag0_scb_mecc_err
  port [:dram02, :dram_sctag0_scb_secc_err] => :dram02_sctag0_scb_secc_err
  port [:dram02, :dram_sctag0_wr_ack] => :dram02_sctag0_wr_ack
  port [:dram02, :dram_sctag1_data_vld_r0] => :dram02_sctag2_data_vld_r0
  port [:dram02, :dram_sctag1_rd_ack] => :dram02_sctag2_rd_ack
  port [:dram02, :dram_sctag1_scb_mecc_err] => :dram02_sctag2_scb_mecc_err
  port [:dram02, :dram_sctag1_scb_secc_err] => :dram02_sctag2_scb_secc_err
  port [:dram02, :dram_sctag1_wr_ack] => :dram02_sctag2_wr_ack
  port [:dram02, :ucb_iob_data] => :dram02_ucb_iob_data
  port [:dram02, :ucb_iob_stall] => :dram02_iob_stall
  port [:dram02, :ucb_iob_vld] => :dram02_iob_vld
  port [:dram02, :dram_sctag0_chunk_id_r0] => :dram02_dram_sctag0_chunk_id_r0
  port [:dram02, :dram_sctag0_mecc_err_r2] => :dram02_sctag0_mecc_err_r2
  port [:dram02, :dram_sctag0_rd_req_id_r0] => :dram02_dram_sctag0_rd_req_id_r0
  port [:dram02, :dram_sctag0_secc_err_r2] => :dram02_sctag0_secc_err_r2
  port [:dram02, :dram_sctag1_chunk_id_r0] => :dram02_dram_sctag1_chunk_id_r0
  port [:dram02, :dram_sctag1_mecc_err_r2] => :dram02_sctag2_mecc_err_r2
  port [:dram02, :dram_sctag1_rd_req_id_r0] => :dram02_dram_sctag1_rd_req_id_r0
  port [:dram02, :dram_sctag1_secc_err_r2] => :dram02_sctag2_secc_err_r2
  port [:dram02, :dram_scbuf0_data_r2] => :dram02_dram_scbuf0_data_r2
  port [:dram02, :dram_scbuf0_ecc_r2] => :dram02_dram_scbuf0_ecc_r2
  port [:dram02, :dram_scbuf1_data_r2] => :dram02_dram_scbuf1_data_r2
  port [:dram02, :dram_scbuf1_ecc_r2] => :dram02_dram_scbuf1_ecc_r2
  port [:dram02, :dram_local_pt0_opened_bank] => :dram_pt0_opened_bank
  port [:dram02, :dram_local_pt1_opened_bank] => :dram_pt2_opened_bank
  port [:dram02, :dram_pt_max_banks_open_valid] => :dram_pt02_max_banks_open_valid
  port [:dram02, :dram_pt_max_time_valid] => :dram_pt02_max_time_valid
  port [:dram02, :dram_pt_ucb_data] => :dram02_dram_pt_ucb_data
  port [:dram02, :dram_clk_tr] => :dram02_ctu_tr
  port [:dram02, :dram_so] => :dram02_dram_so
  port :dram_pt13_max_banks_open_valid => [:dram02, :dram_other_pt_max_banks_open_valid]
  port :dram_pt13_max_time_valid => [:dram02, :dram_other_pt_max_time_valid]
  port :dram_pt13_ucb_data => [:dram02, :dram_other_pt_ucb_data]
  port :dram_pt1_opened_bank => [:dram02, :dram_other_pt0_opened_bank]
  port :dram_pt3_opened_bank => [:dram02, :dram_other_pt1_opened_bank]
  port :io_dram0_data_in_buf0 => [:dram02, :io_dram0_data_in]
  port :io_dram0_data_valid_buf0 => [:dram02, :io_dram0_data_valid]
  port :io_dram0_ecc_in_buf0 => [:dram02, :io_dram0_ecc_in]
  port :io_dram2_data_in_buf0 => [:dram02, :io_dram1_data_in]
  port :io_dram2_data_valid_buf0 => [:dram02, :io_dram1_data_valid]
  port :io_dram2_ecc_in_buf0 => [:dram02, :io_dram1_ecc_in]
  port :iob_dram02_data => [:dram02, :iob_ucb_data]
  port :iob_dram02_stall => [:dram02, :iob_ucb_stall]
  port :iob_dram02_vld => [:dram02, :iob_ucb_vld]
  port :scbuf0_dram02_data_mecc_r5_d1 => [:dram02, :scbuf0_dram_data_mecc_r5]
  port :scbuf0_dram02_data_vld_r5_d1 => [:dram02, :scbuf0_dram_data_vld_r5]
  port :scbuf0_dram02_wr_data_r5_d1 => [:dram02, :scbuf0_dram_wr_data_r5]
  port :scbuf2_dram02_data_mecc_r5_d1 => [:dram02, :scbuf1_dram_data_mecc_r5]
  port :scbuf2_dram02_data_vld_r5_d1 => [:dram02, :scbuf1_dram_data_vld_r5]
  port :scbuf2_dram02_wr_data_r5_d1 => [:dram02, :scbuf1_dram_wr_data_r5]
  port :sctag0_dram02_addr_d1 => [:dram02, :sctag0_dram_addr]
  port :sctag0_dram02_rd_dummy_req_d1 => [:dram02, :sctag0_dram_rd_dummy_req]
  port :sctag0_dram02_rd_req_d1 => [:dram02, :sctag0_dram_rd_req]
  port :sctag0_dram02_rd_req_id_d1 => [:dram02, :sctag0_dram_rd_req_id]
  port :sctag0_dram02_wr_req_d1 => [:dram02, :sctag0_dram_wr_req]
  port :sctag2_dram02_addr_d1 => [:dram02, :sctag1_dram_addr]
  port :sctag2_dram02_rd_dummy_req_d1 => [:dram02, :sctag1_dram_rd_dummy_req]
  port :sctag2_dram02_rd_req_d1 => [:dram02, :sctag1_dram_rd_req]
  port :sctag2_dram02_rd_req_id_d1 => [:dram02, :sctag1_dram_rd_req_id]
  port :sctag2_dram02_wr_req_d1 => [:dram02, :sctag1_dram_wr_req]
  port :rpt_cmp_dram_rx_sync_c1 => [:dram02, :clspine_dram_rx_sync]
  port :rpt_cmp_dram_tx_sync_c1 => [:dram02, :clspine_dram_tx_sync]
  port :rpt_cmp_jbus_rx_sync_c1 => [:dram02, :clspine_jbus_rx_sync]
  port :rpt_cmp_jbus_tx_sync_c1 => [:dram02, :clspine_jbus_tx_sync]
  port :dram_gdbginit_l => [:dram02, :dram_gdbginit_l]
  port :ctu_dram02_jbus_cken => [:dram02, :clk_dram_jbus_cken]
  port :ctu_dram02_dram_cken => [:dram02, :clk_dram_dram_cken]
  port :rpt_dram02_cmp_cken => [:dram02, :clk_dram_cmp_cken]
  port :ctu_dram_selfrsh => [:dram02, :clspine_dram_selfrsh]
  port :global_shift_enable => [:dram02, :global_shift_enable]
  port :dram02_dram_si => [:dram02, :dram_si]
  port :dram02_jbus_gclk => [:dram02, :jbus_gclk]
  port :dram02_dram_gclk => [:dram02, :dram_gclk]
  port :dram02_cmp_gclk => [:dram02, :cmp_gclk]
  port :dram_adbginit_l => [:dram02, :dram_adbginit_l]
  port :dram_arst_l => [:dram02, :dram_arst_l]
  port :jbus_grst_l => [:dram02, :jbus_grst_l]
  port :dram_grst_l => [:dram02, :dram_grst_l]
  port :rpt_cmp_grst_l_c1 => [:dram02, :cmp_grst_l]
  port :ctu_tst_scanmode => [:dram02, :ctu_tst_scanmode]
  port :ctu_tst_pre_grst_l => [:dram02, :ctu_tst_pre_grst_l]
  port :ctu_tst_scan_disable => [:dram02, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:dram02, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:dram02, :ctu_tst_short_chain]

  instance :dram13, Dram
  port :phase_10ps => [:dram13, :phase_10ps]
  port :fast_boot => [:dram13, :fast_boot]
  port [:dram13, :physical_dram_queue_empty] => :dram13_physical_dram_queue_empty
  port [:dram13, :dram_io_addr0] => :dram13_dram_io_addr0
  port [:dram13, :dram_io_addr1] => :dram13_dram_io_addr1
  port [:dram13, :dram_io_bank0] => :dram13_dram_io_bank0
  port [:dram13, :dram_io_bank1] => :dram13_dram_io_bank1
  port [:dram13, :dram_io_cas0_l] => :dram1_io_cas_l
  port [:dram13, :dram_io_cas1_l] => :dram3_io_cas_l
  port [:dram13, :dram_io_channel_disabled0] => :dram1_io_channel_disabled
  port [:dram13, :dram_io_channel_disabled1] => :dram3_io_channel_disabled
  port [:dram13, :dram_io_cke0] => :dram1_io_cke
  port [:dram13, :dram_io_cke1] => :dram3_io_cke
  port [:dram13, :dram_io_clk_enable0] => :dram1_io_clk_enable
  port [:dram13, :dram_io_clk_enable1] => :dram3_io_clk_enable
  port [:dram13, :dram_io_cs0_l] => :dram13_dram_io_cs0_l
  port [:dram13, :dram_io_cs1_l] => :dram13_dram_io_cs1_l
  port [:dram13, :dram_io_data0_out] => :dram13_dram_io_data0_out
  port [:dram13, :dram_io_data1_out] => :dram13_dram_io_data1_out
  port [:dram13, :dram_io_drive_data0] => :dram1_io_drive_data
  port [:dram13, :dram_io_drive_data1] => :dram3_io_drive_data
  port [:dram13, :dram_io_drive_enable0] => :dram1_io_drive_enable
  port [:dram13, :dram_io_drive_enable1] => :dram3_io_drive_enable
  port [:dram13, :dram_io_pad_clk_inv0] => :dram1_io_pad_clk_inv
  port [:dram13, :dram_io_pad_clk_inv1] => :dram3_io_pad_clk_inv
  port [:dram13, :dram_io_pad_enable0] => :dram1_io_pad_enable
  port [:dram13, :dram_io_pad_enable1] => :dram3_io_pad_enable
  port [:dram13, :dram_io_ptr_clk_inv0] => :dram13_dram_io_ptr_clk_inv0
  port [:dram13, :dram_io_ptr_clk_inv1] => :dram13_dram_io_ptr_clk_inv1
  port [:dram13, :dram_io_ras0_l] => :dram1_io_ras_l
  port [:dram13, :dram_io_ras1_l] => :dram3_io_ras_l
  port [:dram13, :dram_io_write_en0_l] => :dram1_io_write_en_l
  port [:dram13, :dram_io_write_en1_l] => :dram3_io_write_en_l
  port [:dram13, :dram_sctag0_data_vld_r0] => :dram13_sctag1_data_vld_r0
  port [:dram13, :dram_sctag0_rd_ack] => :dram13_sctag1_rd_ack
  port [:dram13, :dram_sctag0_scb_mecc_err] => :dram13_sctag1_scb_mecc_err
  port [:dram13, :dram_sctag0_scb_secc_err] => :dram13_sctag1_scb_secc_err
  port [:dram13, :dram_sctag0_wr_ack] => :dram13_sctag1_wr_ack
  port [:dram13, :dram_sctag1_data_vld_r0] => :dram13_sctag3_data_vld_r0
  port [:dram13, :dram_sctag1_rd_ack] => :dram13_sctag3_rd_ack
  port [:dram13, :dram_sctag1_scb_mecc_err] => :dram13_sctag3_scb_mecc_err
  port [:dram13, :dram_sctag1_scb_secc_err] => :dram13_sctag3_scb_secc_err
  port [:dram13, :dram_sctag1_wr_ack] => :dram13_sctag3_wr_ack
  port [:dram13, :ucb_iob_data] => :dram13_ucb_iob_data
  port [:dram13, :ucb_iob_stall] => :dram13_iob_stall
  port [:dram13, :ucb_iob_vld] => :dram13_iob_vld
  port [:dram13, :dram_sctag0_chunk_id_r0] => :dram13_dram_sctag0_chunk_id_r0
  port [:dram13, :dram_sctag0_mecc_err_r2] => :dram13_sctag1_mecc_err_r2
  port [:dram13, :dram_sctag0_rd_req_id_r0] => :dram13_dram_sctag0_rd_req_id_r0
  port [:dram13, :dram_sctag0_secc_err_r2] => :dram13_sctag1_secc_err_r2
  port [:dram13, :dram_sctag1_chunk_id_r0] => :dram13_dram_sctag1_chunk_id_r0
  port [:dram13, :dram_sctag1_mecc_err_r2] => :dram13_sctag3_mecc_err_r2
  port [:dram13, :dram_sctag1_rd_req_id_r0] => :dram13_dram_sctag1_rd_req_id_r0
  port [:dram13, :dram_sctag1_secc_err_r2] => :dram13_sctag3_secc_err_r2
  port [:dram13, :dram_scbuf0_data_r2] => :dram13_dram_scbuf0_data_r2
  port [:dram13, :dram_scbuf0_ecc_r2] => :dram13_dram_scbuf0_ecc_r2
  port [:dram13, :dram_scbuf1_data_r2] => :dram13_dram_scbuf1_data_r2
  port [:dram13, :dram_scbuf1_ecc_r2] => :dram13_dram_scbuf1_ecc_r2
  port [:dram13, :dram_local_pt0_opened_bank] => :dram_pt1_opened_bank
  port [:dram13, :dram_local_pt1_opened_bank] => :dram_pt3_opened_bank
  port [:dram13, :dram_pt_max_banks_open_valid] => :dram_pt13_max_banks_open_valid
  port [:dram13, :dram_pt_max_time_valid] => :dram_pt13_max_time_valid
  port [:dram13, :dram_pt_ucb_data] => :dram13_dram_pt_ucb_data
  port [:dram13, :dram_clk_tr] => :dram13_ctu_tr
  port [:dram13, :dram_so] => :dram13_dram_so
  port :dram_pt02_max_banks_open_valid => [:dram13, :dram_other_pt_max_banks_open_valid]
  port :dram_pt02_max_time_valid => [:dram13, :dram_other_pt_max_time_valid]
  port :dram_pt02_ucb_data => [:dram13, :dram_other_pt_ucb_data]
  port :dram_pt0_opened_bank => [:dram13, :dram_other_pt0_opened_bank]
  port :dram_pt2_opened_bank => [:dram13, :dram_other_pt1_opened_bank]
  port :io_dram1_data_in_buf0 => [:dram13, :io_dram0_data_in]
  port :io_dram1_data_valid_buf0 => [:dram13, :io_dram0_data_valid]
  port :io_dram1_ecc_in_buf0 => [:dram13, :io_dram0_ecc_in]
  port :io_dram3_data_in_buf0 => [:dram13, :io_dram1_data_in]
  port :io_dram3_data_valid_buf0 => [:dram13, :io_dram1_data_valid]
  port :io_dram3_ecc_in_buf0 => [:dram13, :io_dram1_ecc_in]
  port :iob_dram13_data => [:dram13, :iob_ucb_data]
  port :iob_dram13_stall => [:dram13, :iob_ucb_stall]
  port :iob_dram13_vld => [:dram13, :iob_ucb_vld]
  port :scbuf1_dram13_data_mecc_r5_d1 => [:dram13, :scbuf0_dram_data_mecc_r5]
  port :scbuf1_dram13_data_vld_r5_d1 => [:dram13, :scbuf0_dram_data_vld_r5]
  port :scbuf1_dram13_wr_data_r5_d1 => [:dram13, :scbuf0_dram_wr_data_r5]
  port :scbuf3_dram13_data_mecc_r5_d1 => [:dram13, :scbuf1_dram_data_mecc_r5]
  port :scbuf3_dram13_data_vld_r5_d1 => [:dram13, :scbuf1_dram_data_vld_r5]
  port :scbuf3_dram13_wr_data_r5_d1 => [:dram13, :scbuf1_dram_wr_data_r5]
  port :sctag1_dram13_addr_d1 => [:dram13, :sctag0_dram_addr]
  port :sctag1_dram13_rd_dummy_req_d1 => [:dram13, :sctag0_dram_rd_dummy_req]
  port :sctag1_dram13_rd_req_d1 => [:dram13, :sctag0_dram_rd_req]
  port :sctag1_dram13_rd_req_id_d1 => [:dram13, :sctag0_dram_rd_req_id]
  port :sctag1_dram13_wr_req_d1 => [:dram13, :sctag0_dram_wr_req]
  port :sctag3_dram13_addr_d1 => [:dram13, :sctag1_dram_addr]
  port :sctag3_dram13_rd_dummy_req_d1 => [:dram13, :sctag1_dram_rd_dummy_req]
  port :sctag3_dram13_rd_req_d1 => [:dram13, :sctag1_dram_rd_req]
  port :sctag3_dram13_rd_req_id_d1 => [:dram13, :sctag1_dram_rd_req_id]
  port :sctag3_dram13_wr_req_d1 => [:dram13, :sctag1_dram_wr_req]
  port :rpt_cmp_dram_rx_sync_c6 => [:dram13, :clspine_dram_rx_sync]
  port :rpt_cmp_dram_tx_sync_c6 => [:dram13, :clspine_dram_tx_sync]
  port :rpt_cmp_jbus_rx_sync_c6 => [:dram13, :clspine_jbus_rx_sync]
  port :rpt_cmp_jbus_tx_sync_c6 => [:dram13, :clspine_jbus_tx_sync]
  port :dram_gdbginit_l => [:dram13, :dram_gdbginit_l]
  port :ctu_dram13_jbus_cken => [:dram13, :clk_dram_jbus_cken]
  port :ctu_dram13_dram_cken => [:dram13, :clk_dram_dram_cken]
  port :rpt_dram13_cmp_cken => [:dram13, :clk_dram_cmp_cken]
  port :ctu_dram_selfrsh => [:dram13, :clspine_dram_selfrsh]
  port :global_shift_enable => [:dram13, :global_shift_enable]
  port :dram13_dram_si => [:dram13, :dram_si]
  port :dram13_jbus_gclk => [:dram13, :jbus_gclk]
  port :dram13_dram_gclk => [:dram13, :dram_gclk]
  port :dram13_cmp_gclk => [:dram13, :cmp_gclk]
  port :dram_adbginit_l => [:dram13, :dram_adbginit_l]
  port :dram_arst_l => [:dram13, :dram_arst_l]
  port :jbus_grst_l => [:dram13, :jbus_grst_l]
  port :dram_grst_l => [:dram13, :dram_grst_l]
  port :rpt_cmp_grst_l_c6 => [:dram13, :cmp_grst_l]
  port :ctu_tst_scanmode => [:dram13, :ctu_tst_scanmode]
  port :ctu_tst_pre_grst_l => [:dram13, :ctu_tst_pre_grst_l]
  port :ctu_tst_scan_disable => [:dram13, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:dram13, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:dram13, :ctu_tst_short_chain]

  instance :scbuf0, Scbuf
  port :phase_10ps => [:scbuf0, :phase_10ps]
  port [:scbuf0, :scbuf_sctag_ev_uerr_r5] => :scbuf0_sctag0_ev_uerr_r5
  port [:scbuf0, :scbuf_sctag_ev_cerr_r5] => :scbuf0_sctag0_ev_cerr_r5
  port [:scbuf0, :scbuf_jbi_ctag_vld] => :scbuf0_jbi_ctag_vld
  port [:scbuf0, :scbuf_jbi_data] => :scbuf0_scbuf_jbi_data
  port [:scbuf0, :scbuf_jbi_ue_err] => :scbuf0_jbi_ue_err
  port [:scbuf0, :scbuf_sctag_rdma_uerr_c10] => :scbuf0_sctag0_rdma_uerr_c10
  port [:scbuf0, :scbuf_sctag_rdma_cerr_c10] => :scbuf0_sctag0_rdma_cerr_c10
  port [:scbuf0, :scbuf_scdata_fbdecc_c4] => :scbuf0_scbuf_scdata_fbdecc_c4
  port [:scbuf0, :scbuf_dram_data_mecc_r5] => :scbuf0_dram02_data_mecc_r5
  port [:scbuf0, :scbuf_dram_wr_data_r5] => :scbuf0_scbuf_dram_wr_data_r5
  port [:scbuf0, :scbuf_dram_data_vld_r5] => :scbuf0_dram02_data_vld_r5
  port [:scbuf0, :so] => :scbuf0_scdata0_scanout
  port :sctag0_scbuf0_fbrd_en_c3_buf => [:scbuf0, :sctag_scbuf_fbrd_en_c3]
  port :sctag0_scbuf0_fbrd_wl_c3_buf => [:scbuf0, :sctag_scbuf_fbrd_wl_c3]
  port :sctag0_scbuf0_fbwr_wen_r2_buf => [:scbuf0, :sctag_scbuf_fbwr_wen_r2]
  port :sctag0_scbuf0_fbwr_wl_r2_buf => [:scbuf0, :sctag_scbuf_fbwr_wl_r2]
  port :sctag0_scbuf0_fbd_stdatasel_c3_buf => [:scbuf0, :sctag_scbuf_fbd_stdatasel_c3]
  port :sctag0_scbuf0_stdecc_c3_buf => [:scbuf0, :sctag_scbuf_stdecc_c3]
  port :sctag0_scbuf0_evict_en_r0_buf => [:scbuf0, :sctag_scbuf_evict_en_r0]
  port :sctag0_scbuf0_wbwr_wen_c6_buf => [:scbuf0, :sctag_scbuf_wbwr_wen_c6]
  port :sctag0_scbuf0_wbwr_wl_c6_buf => [:scbuf0, :sctag_scbuf_wbwr_wl_c6]
  port :sctag0_scbuf0_wbrd_en_r0_buf => [:scbuf0, :sctag_scbuf_wbrd_en_r0]
  port :sctag0_scbuf0_wbrd_wl_r0_buf => [:scbuf0, :sctag_scbuf_wbrd_wl_r0]
  port :sctag0_scbuf0_ev_dword_r0_buf => [:scbuf0, :sctag_scbuf_ev_dword_r0]
  port :sctag0_scbuf0_rdma_wren_s2_buf => [:scbuf0, :sctag_scbuf_rdma_wren_s2]
  port :sctag0_scbuf0_rdma_wrwl_s2_buf => [:scbuf0, :sctag_scbuf_rdma_wrwl_s2]
  port :jbi_sctag0_req_d2_buf1 => [:scbuf0, :jbi_sctag_req]
  port :jbi_scbuf0_ecc_d2_buf1 => [:scbuf0, :jbi_scbuf_ecc]
  port :sctag0_scbuf0_rdma_rden_r0_buf => [:scbuf0, :sctag_scbuf_rdma_rden_r0]
  port :sctag0_scbuf0_rdma_rdwl_r0_buf => [:scbuf0, :sctag_scbuf_rdma_rdwl_r0]
  port :sctag0_scbuf0_ctag_en_c7_buf => [:scbuf0, :sctag_scbuf_ctag_en_c7]
  port :sctag0_scbuf0_ctag_c7_buf => [:scbuf0, :sctag_scbuf_ctag_c7]
  port :sctag0_scbuf0_req_en_c7_buf => [:scbuf0, :sctag_scbuf_req_en_c7]
  port :sctag0_scbuf0_word_c7_buf => [:scbuf0, :sctag_scbuf_word_c7]
  port :sctag0_scbuf0_word_vld_c7_buf => [:scbuf0, :sctag_scbuf_word_vld_c7]
  port :scdata0_scbuf0_decc_out_c7 => [:scbuf0, :scdata_scbuf_decc_out_c7]
  port :dram02_scbuf0_data_r2_buf3 => [:scbuf0, :dram_scbuf_data_r2]
  port :dram02_scbuf0_ecc_r2_buf3 => [:scbuf0, :dram_scbuf_ecc_r2]
  port :scbuf0_cmp_gclk => [:scbuf0, :cmp_gclk]
  port :cmp_arst_l => [:scbuf0, :arst_l]
  port :rpt_cmp_grst_l_c3 => [:scbuf0, :grst_l]
  port :global_shift_enable => [:scbuf0, :global_shift_enable]
  port :scbuf0_si => [:scbuf0, :si]
  port :rpt_scbuf0_cmp_cken => [:scbuf0, :cluster_cken]
  port :ctu_tst_pre_grst_l => [:scbuf0, :ctu_tst_pre_grst_l]
  port :ctu_tst_scanmode => [:scbuf0, :ctu_tst_scanmode]
  port :ctu_tst_scan_disable => [:scbuf0, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:scbuf0, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:scbuf0, :ctu_tst_short_chain]

  instance :scbuf1, Scbuf
  port :phase_10ps => [:scbuf1, :phase_10ps]
  port [:scbuf1, :scbuf_sctag_ev_uerr_r5] => :scbuf1_sctag1_ev_uerr_r5
  port [:scbuf1, :scbuf_sctag_ev_cerr_r5] => :scbuf1_sctag1_ev_cerr_r5
  port [:scbuf1, :scbuf_jbi_ctag_vld] => :scbuf1_jbi_ctag_vld
  port [:scbuf1, :scbuf_jbi_data] => :scbuf1_scbuf_jbi_data
  port [:scbuf1, :scbuf_jbi_ue_err] => :scbuf1_jbi_ue_err
  port [:scbuf1, :scbuf_sctag_rdma_uerr_c10] => :scbuf1_sctag1_rdma_uerr_c10
  port [:scbuf1, :scbuf_sctag_rdma_cerr_c10] => :scbuf1_sctag1_rdma_cerr_c10
  port [:scbuf1, :scbuf_scdata_fbdecc_c4] => :scbuf1_scbuf_scdata_fbdecc_c4
  port [:scbuf1, :scbuf_dram_data_mecc_r5] => :scbuf1_dram13_data_mecc_r5
  port [:scbuf1, :scbuf_dram_wr_data_r5] => :scbuf1_scbuf_dram_wr_data_r5
  port [:scbuf1, :scbuf_dram_data_vld_r5] => :scbuf1_dram13_data_vld_r5
  port [:scbuf1, :so] => :scbuf1_scdata1_scanout
  port :sctag1_scbuf1_fbrd_en_c3_buf => [:scbuf1, :sctag_scbuf_fbrd_en_c3]
  port :sctag1_scbuf1_fbrd_wl_c3_buf => [:scbuf1, :sctag_scbuf_fbrd_wl_c3]
  port :sctag1_scbuf1_fbwr_wen_r2_buf => [:scbuf1, :sctag_scbuf_fbwr_wen_r2]
  port :sctag1_scbuf1_fbwr_wl_r2_buf => [:scbuf1, :sctag_scbuf_fbwr_wl_r2]
  port :sctag1_scbuf1_fbd_stdatasel_c3_buf => [:scbuf1, :sctag_scbuf_fbd_stdatasel_c3]
  port :sctag1_scbuf1_stdecc_c3_buf => [:scbuf1, :sctag_scbuf_stdecc_c3]
  port :sctag1_scbuf1_evict_en_r0_buf => [:scbuf1, :sctag_scbuf_evict_en_r0]
  port :sctag1_scbuf1_wbwr_wen_c6_buf => [:scbuf1, :sctag_scbuf_wbwr_wen_c6]
  port :sctag1_scbuf1_wbwr_wl_c6_buf => [:scbuf1, :sctag_scbuf_wbwr_wl_c6]
  port :sctag1_scbuf1_wbrd_en_r0_buf => [:scbuf1, :sctag_scbuf_wbrd_en_r0]
  port :sctag1_scbuf1_wbrd_wl_r0_buf => [:scbuf1, :sctag_scbuf_wbrd_wl_r0]
  port :sctag1_scbuf1_ev_dword_r0_buf => [:scbuf1, :sctag_scbuf_ev_dword_r0]
  port :sctag1_scbuf1_rdma_wren_s2_buf => [:scbuf1, :sctag_scbuf_rdma_wren_s2]
  port :sctag1_scbuf1_rdma_wrwl_s2_buf => [:scbuf1, :sctag_scbuf_rdma_wrwl_s2]
  port :jbi_sctag1_req_d2_buf1 => [:scbuf1, :jbi_sctag_req]
  port :jbi_scbuf1_ecc_d2_buf1 => [:scbuf1, :jbi_scbuf_ecc]
  port :sctag1_scbuf1_rdma_rden_r0_buf => [:scbuf1, :sctag_scbuf_rdma_rden_r0]
  port :sctag1_scbuf1_rdma_rdwl_r0_buf => [:scbuf1, :sctag_scbuf_rdma_rdwl_r0]
  port :sctag1_scbuf1_ctag_en_c7_buf => [:scbuf1, :sctag_scbuf_ctag_en_c7]
  port :sctag1_scbuf1_ctag_c7_buf => [:scbuf1, :sctag_scbuf_ctag_c7]
  port :sctag1_scbuf1_req_en_c7_buf => [:scbuf1, :sctag_scbuf_req_en_c7]
  port :sctag1_scbuf1_word_c7_buf => [:scbuf1, :sctag_scbuf_word_c7]
  port :sctag1_scbuf1_word_vld_c7_buf => [:scbuf1, :sctag_scbuf_word_vld_c7]
  port :scdata1_scbuf1_decc_out_c7 => [:scbuf1, :scdata_scbuf_decc_out_c7]
  port :dram13_scbuf1_data_r2_buf3 => [:scbuf1, :dram_scbuf_data_r2]
  port :dram13_scbuf1_ecc_r2_buf3 => [:scbuf1, :dram_scbuf_ecc_r2]
  port :scbuf1_cmp_gclk => [:scbuf1, :cmp_gclk]
  port :cmp_arst_l => [:scbuf1, :arst_l]
  port :rpt_cmp_grst_l_c3 => [:scbuf1, :grst_l]
  port :global_shift_enable => [:scbuf1, :global_shift_enable]
  port :scbuf1_si => [:scbuf1, :si]
  port :rpt_scbuf1_cmp_cken => [:scbuf1, :cluster_cken]
  port :ctu_tst_pre_grst_l => [:scbuf1, :ctu_tst_pre_grst_l]
  port :ctu_tst_scanmode => [:scbuf1, :ctu_tst_scanmode]
  port :ctu_tst_scan_disable => [:scbuf1, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:scbuf1, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:scbuf1, :ctu_tst_short_chain]

  instance :scbuf2, Scbuf
  port :phase_10ps => [:scbuf2, :phase_10ps]
  port [:scbuf2, :scbuf_sctag_ev_uerr_r5] => :scbuf2_sctag2_ev_uerr_r5
  port [:scbuf2, :scbuf_sctag_ev_cerr_r5] => :scbuf2_sctag2_ev_cerr_r5
  port [:scbuf2, :scbuf_jbi_ctag_vld] => :scbuf2_jbi_ctag_vld
  port [:scbuf2, :scbuf_jbi_data] => :scbuf2_scbuf_jbi_data
  port [:scbuf2, :scbuf_jbi_ue_err] => :scbuf2_jbi_ue_err
  port [:scbuf2, :scbuf_sctag_rdma_uerr_c10] => :scbuf2_sctag2_rdma_uerr_c10
  port [:scbuf2, :scbuf_sctag_rdma_cerr_c10] => :scbuf2_sctag2_rdma_cerr_c10
  port [:scbuf2, :scbuf_scdata_fbdecc_c4] => :scbuf2_scbuf_scdata_fbdecc_c4
  port [:scbuf2, :scbuf_dram_data_mecc_r5] => :scbuf2_dram02_data_mecc_r5
  port [:scbuf2, :scbuf_dram_wr_data_r5] => :scbuf2_scbuf_dram_wr_data_r5
  port [:scbuf2, :scbuf_dram_data_vld_r5] => :scbuf2_dram02_data_vld_r5
  port [:scbuf2, :so] => :scbuf2_scdata2_scanout
  port :sctag2_scbuf2_fbrd_en_c3_buf => [:scbuf2, :sctag_scbuf_fbrd_en_c3]
  port :sctag2_scbuf2_fbrd_wl_c3_buf => [:scbuf2, :sctag_scbuf_fbrd_wl_c3]
  port :sctag2_scbuf2_fbwr_wen_r2_buf => [:scbuf2, :sctag_scbuf_fbwr_wen_r2]
  port :sctag2_scbuf2_fbwr_wl_r2_buf => [:scbuf2, :sctag_scbuf_fbwr_wl_r2]
  port :sctag2_scbuf2_fbd_stdatasel_c3_buf => [:scbuf2, :sctag_scbuf_fbd_stdatasel_c3]
  port :sctag2_scbuf2_stdecc_c3_buf => [:scbuf2, :sctag_scbuf_stdecc_c3]
  port :sctag2_scbuf2_evict_en_r0_buf => [:scbuf2, :sctag_scbuf_evict_en_r0]
  port :sctag2_scbuf2_wbwr_wen_c6_buf => [:scbuf2, :sctag_scbuf_wbwr_wen_c6]
  port :sctag2_scbuf2_wbwr_wl_c6_buf => [:scbuf2, :sctag_scbuf_wbwr_wl_c6]
  port :sctag2_scbuf2_wbrd_en_r0_buf => [:scbuf2, :sctag_scbuf_wbrd_en_r0]
  port :sctag2_scbuf2_wbrd_wl_r0_buf => [:scbuf2, :sctag_scbuf_wbrd_wl_r0]
  port :sctag2_scbuf2_ev_dword_r0_buf => [:scbuf2, :sctag_scbuf_ev_dword_r0]
  port :sctag2_scbuf2_rdma_wren_s2_buf => [:scbuf2, :sctag_scbuf_rdma_wren_s2]
  port :sctag2_scbuf2_rdma_wrwl_s2_buf => [:scbuf2, :sctag_scbuf_rdma_wrwl_s2]
  port :jbi_sctag2_req_d2_buf1 => [:scbuf2, :jbi_sctag_req]
  port :jbi_scbuf2_ecc_d2_buf1 => [:scbuf2, :jbi_scbuf_ecc]
  port :sctag2_scbuf2_rdma_rden_r0_buf => [:scbuf2, :sctag_scbuf_rdma_rden_r0]
  port :sctag2_scbuf2_rdma_rdwl_r0_buf => [:scbuf2, :sctag_scbuf_rdma_rdwl_r0]
  port :sctag2_scbuf2_ctag_en_c7_buf => [:scbuf2, :sctag_scbuf_ctag_en_c7]
  port :sctag2_scbuf2_ctag_c7_buf => [:scbuf2, :sctag_scbuf_ctag_c7]
  port :sctag2_scbuf2_req_en_c7_buf => [:scbuf2, :sctag_scbuf_req_en_c7]
  port :sctag2_scbuf2_word_c7_buf => [:scbuf2, :sctag_scbuf_word_c7]
  port :sctag2_scbuf2_word_vld_c7_buf => [:scbuf2, :sctag_scbuf_word_vld_c7]
  port :scdata2_scbuf2_decc_out_c7 => [:scbuf2, :scdata_scbuf_decc_out_c7]
  port :dram02_scbuf2_data_r2_buf3 => [:scbuf2, :dram_scbuf_data_r2]
  port :dram02_scbuf2_ecc_r2_buf3 => [:scbuf2, :dram_scbuf_ecc_r2]
  port :scbuf2_cmp_gclk => [:scbuf2, :cmp_gclk]
  port :cmp_arst_l => [:scbuf2, :arst_l]
  port :rpt_cmp_grst_l_c6 => [:scbuf2, :grst_l]
  port :global_shift_enable => [:scbuf2, :global_shift_enable]
  port :scbuf2_si => [:scbuf2, :si]
  port :rpt_scbuf2_cmp_cken => [:scbuf2, :cluster_cken]
  port :ctu_tst_pre_grst_l => [:scbuf2, :ctu_tst_pre_grst_l]
  port :ctu_tst_scanmode => [:scbuf2, :ctu_tst_scanmode]
  port :ctu_tst_scan_disable => [:scbuf2, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:scbuf2, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:scbuf2, :ctu_tst_short_chain]

  instance :scbuf3, Scbuf
  port :phase_10ps => [:scbuf3, :phase_10ps]
  port [:scbuf3, :scbuf_sctag_ev_uerr_r5] => :scbuf3_sctag3_ev_uerr_r5
  port [:scbuf3, :scbuf_sctag_ev_cerr_r5] => :scbuf3_sctag3_ev_cerr_r5
  port [:scbuf3, :scbuf_jbi_ctag_vld] => :scbuf3_jbi_ctag_vld
  port [:scbuf3, :scbuf_jbi_data] => :scbuf3_scbuf_jbi_data
  port [:scbuf3, :scbuf_jbi_ue_err] => :scbuf3_jbi_ue_err
  port [:scbuf3, :scbuf_sctag_rdma_uerr_c10] => :scbuf3_sctag3_rdma_uerr_c10
  port [:scbuf3, :scbuf_sctag_rdma_cerr_c10] => :scbuf3_sctag3_rdma_cerr_c10
  port [:scbuf3, :scbuf_scdata_fbdecc_c4] => :scbuf3_scbuf_scdata_fbdecc_c4
  port [:scbuf3, :scbuf_dram_data_mecc_r5] => :scbuf3_dram13_data_mecc_r5
  port [:scbuf3, :scbuf_dram_wr_data_r5] => :scbuf3_scbuf_dram_wr_data_r5
  port [:scbuf3, :scbuf_dram_data_vld_r5] => :scbuf3_dram13_data_vld_r5
  port [:scbuf3, :so] => :scbuf3_scdata3_scanout
  port :sctag3_scbuf3_fbrd_en_c3_buf => [:scbuf3, :sctag_scbuf_fbrd_en_c3]
  port :sctag3_scbuf3_fbrd_wl_c3_buf => [:scbuf3, :sctag_scbuf_fbrd_wl_c3]
  port :sctag3_scbuf3_fbwr_wen_r2_buf => [:scbuf3, :sctag_scbuf_fbwr_wen_r2]
  port :sctag3_scbuf3_fbwr_wl_r2_buf => [:scbuf3, :sctag_scbuf_fbwr_wl_r2]
  port :sctag3_scbuf3_fbd_stdatasel_c3_buf => [:scbuf3, :sctag_scbuf_fbd_stdatasel_c3]
  port :sctag3_scbuf3_stdecc_c3_buf => [:scbuf3, :sctag_scbuf_stdecc_c3]
  port :sctag3_scbuf3_evict_en_r0_buf => [:scbuf3, :sctag_scbuf_evict_en_r0]
  port :sctag3_scbuf3_wbwr_wen_c6_buf => [:scbuf3, :sctag_scbuf_wbwr_wen_c6]
  port :sctag3_scbuf3_wbwr_wl_c6_buf => [:scbuf3, :sctag_scbuf_wbwr_wl_c6]
  port :sctag3_scbuf3_wbrd_en_r0_buf => [:scbuf3, :sctag_scbuf_wbrd_en_r0]
  port :sctag3_scbuf3_wbrd_wl_r0_buf => [:scbuf3, :sctag_scbuf_wbrd_wl_r0]
  port :sctag3_scbuf3_ev_dword_r0_buf => [:scbuf3, :sctag_scbuf_ev_dword_r0]
  port :sctag3_scbuf3_rdma_wren_s2_buf => [:scbuf3, :sctag_scbuf_rdma_wren_s2]
  port :sctag3_scbuf3_rdma_wrwl_s2_buf => [:scbuf3, :sctag_scbuf_rdma_wrwl_s2]
  port :jbi_sctag3_req_d2_buf1 => [:scbuf3, :jbi_sctag_req]
  port :jbi_scbuf3_ecc_d2_buf1 => [:scbuf3, :jbi_scbuf_ecc]
  port :sctag3_scbuf3_rdma_rden_r0_buf => [:scbuf3, :sctag_scbuf_rdma_rden_r0]
  port :sctag3_scbuf3_rdma_rdwl_r0_buf => [:scbuf3, :sctag_scbuf_rdma_rdwl_r0]
  port :sctag3_scbuf3_ctag_en_c7_buf => [:scbuf3, :sctag_scbuf_ctag_en_c7]
  port :sctag3_scbuf3_ctag_c7_buf => [:scbuf3, :sctag_scbuf_ctag_c7]
  port :sctag3_scbuf3_req_en_c7_buf => [:scbuf3, :sctag_scbuf_req_en_c7]
  port :sctag3_scbuf3_word_c7_buf => [:scbuf3, :sctag_scbuf_word_c7]
  port :sctag3_scbuf3_word_vld_c7_buf => [:scbuf3, :sctag_scbuf_word_vld_c7]
  port :scdata3_scbuf3_decc_out_c7 => [:scbuf3, :scdata_scbuf_decc_out_c7]
  port :dram13_scbuf3_data_r2_buf3 => [:scbuf3, :dram_scbuf_data_r2]
  port :dram13_scbuf3_ecc_r2_buf3 => [:scbuf3, :dram_scbuf_ecc_r2]
  port :scbuf3_cmp_gclk => [:scbuf3, :cmp_gclk]
  port :cmp_arst_l => [:scbuf3, :arst_l]
  port :rpt_cmp_grst_l_c6 => [:scbuf3, :grst_l]
  port :global_shift_enable => [:scbuf3, :global_shift_enable]
  port :scbuf3_si => [:scbuf3, :si]
  port :rpt_scbuf3_cmp_cken => [:scbuf3, :cluster_cken]
  port :ctu_tst_pre_grst_l => [:scbuf3, :ctu_tst_pre_grst_l]
  port :ctu_tst_scanmode => [:scbuf3, :ctu_tst_scanmode]
  port :ctu_tst_scan_disable => [:scbuf3, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:scbuf3, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:scbuf3, :ctu_tst_short_chain]

  instance :scdata0, Scdata
  port :phase_10ps => [:scdata0, :phase_10ps]
  port [:scdata0, :clock_disagree] => :scdata0_clock_disagree
  port [:scdata0, :scdata_sctag_decc_c6] => :scdata0_scdata_sctag_decc_c6
  port [:scdata0, :scdata_scbuf_decc_out_c7] => :scdata0_scdata_scbuf_decc_out_c7
  port [:scdata0, :scdata_efc_fuse_data] => :scdata0_efc_fuse_data
  port [:scdata0, :so] => :scdata0_so
  port :sctag0_scdata0_word_en_c2 => [:scdata0, :sctag_scdata_word_en_c2]
  port :sctag0_scdata0_way_sel_c2 => [:scdata0, :sctag_scdata_way_sel_c2]
  port :sctag0_scdata0_stdecc_c2 => [:scdata0, :sctag_scdata_stdecc_c2]
  port :sctag0_scdata0_set_c2 => [:scdata0, :sctag_scdata_set_c2]
  port :sctag0_scdata0_rd_wr_c2 => [:scdata0, :sctag_scdata_rd_wr_c2]
  port :sctag0_scdata0_fbrd_c3 => [:scdata0, :sctag_scdata_fbrd_c3]
  port :sctag0_scdata0_fb_hit_c3 => [:scdata0, :sctag_scdata_fb_hit_c3]
  port :sctag0_scdata0_col_offset_c2 => [:scdata0, :sctag_scdata_col_offset_c2]
  port :scbuf0_scdata0_fbdecc_c4 => [:scdata0, :scbuf_scdata_fbdecc_c4]
  port :efc_scdata0_fuse_dshift => [:scdata0, :efc_scdata_fuse_dshift]
  port :efc_scdata02_fuse_data => [:scdata0, :efc_scdata_fuse_data]
  port :efc_scdata02_fuse_clk2 => [:scdata0, :efc_scdata_fuse_clk2]
  port :efc_scdata02_fuse_clk1 => [:scdata0, :efc_scdata_fuse_clk1]
  port :efc_scdata0_fuse_ashift => [:scdata0, :efc_scdata_fuse_ashift]
  port :scdata0_cmp_gclk => [:scdata0, :cmp_gclk]
  port :global_shift_enable => [:scdata0, :global_shift_enable]
  port :scbuf0_scdata0_scanout => [:scdata0, :si]
  port :cmp_arst_l => [:scdata0, :arst_l]
  port :rpt_cmp_grst_l_c1 => [:scdata0, :grst_l]
  port :rpt_scdata0_cmp_cken => [:scdata0, :cluster_cken]
  port :ctu_tst_pre_grst_l => [:scdata0, :ctu_tst_pre_grst_l]
  port :ctu_tst_scanmode => [:scdata0, :ctu_tst_scanmode]
  port :ctu_tst_scan_disable => [:scdata0, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:scdata0, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:scdata0, :ctu_tst_short_chain]

  instance :scdata1, Scdata
  port :phase_10ps => [:scdata1, :phase_10ps]
  port [:scdata1, :clock_disagree] => :scdata1_clock_disagree
  port [:scdata1, :scdata_sctag_decc_c6] => :scdata1_scdata_sctag_decc_c6
  port [:scdata1, :scdata_scbuf_decc_out_c7] => :scdata1_scdata_scbuf_decc_out_c7
  port [:scdata1, :scdata_efc_fuse_data] => :scdata1_efc_fuse_data
  port [:scdata1, :so] => :scdata1_so
  port :sctag1_scdata1_word_en_c2 => [:scdata1, :sctag_scdata_word_en_c2]
  port :sctag1_scdata1_way_sel_c2 => [:scdata1, :sctag_scdata_way_sel_c2]
  port :sctag1_scdata1_stdecc_c2 => [:scdata1, :sctag_scdata_stdecc_c2]
  port :sctag1_scdata1_set_c2 => [:scdata1, :sctag_scdata_set_c2]
  port :sctag1_scdata1_rd_wr_c2 => [:scdata1, :sctag_scdata_rd_wr_c2]
  port :sctag1_scdata1_fbrd_c3 => [:scdata1, :sctag_scdata_fbrd_c3]
  port :sctag1_scdata1_fb_hit_c3 => [:scdata1, :sctag_scdata_fb_hit_c3]
  port :sctag1_scdata1_col_offset_c2 => [:scdata1, :sctag_scdata_col_offset_c2]
  port :scbuf1_scdata1_fbdecc_c4 => [:scdata1, :scbuf_scdata_fbdecc_c4]
  port :efc_scdata1_fuse_dshift => [:scdata1, :efc_scdata_fuse_dshift]
  port :efc_scdata13_fuse_data => [:scdata1, :efc_scdata_fuse_data]
  port :efc_scdata13_fuse_clk2 => [:scdata1, :efc_scdata_fuse_clk2]
  port :efc_scdata13_fuse_clk1 => [:scdata1, :efc_scdata_fuse_clk1]
  port :efc_scdata1_fuse_ashift => [:scdata1, :efc_scdata_fuse_ashift]
  port :scdata1_cmp_gclk => [:scdata1, :cmp_gclk]
  port :global_shift_enable => [:scdata1, :global_shift_enable]
  port :scbuf1_scdata1_scanout => [:scdata1, :si]
  port :cmp_arst_l => [:scdata1, :arst_l]
  port :rpt_cmp_grst_l_c4 => [:scdata1, :grst_l]
  port :rpt_scdata1_cmp_cken => [:scdata1, :cluster_cken]
  port :ctu_tst_pre_grst_l => [:scdata1, :ctu_tst_pre_grst_l]
  port :ctu_tst_scanmode => [:scdata1, :ctu_tst_scanmode]
  port :ctu_tst_scan_disable => [:scdata1, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:scdata1, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:scdata1, :ctu_tst_short_chain]

  instance :scdata2, Scdata
  port :phase_10ps => [:scdata2, :phase_10ps]
  port [:scdata2, :clock_disagree] => :scdata2_clock_disagree
  port [:scdata2, :scdata_sctag_decc_c6] => :scdata2_scdata_sctag_decc_c6
  port [:scdata2, :scdata_scbuf_decc_out_c7] => :scdata2_scdata_scbuf_decc_out_c7
  port [:scdata2, :scdata_efc_fuse_data] => :scdata2_efc_fuse_data
  port [:scdata2, :so] => :scdata2_so
  port :sctag2_scdata2_word_en_c2 => [:scdata2, :sctag_scdata_word_en_c2]
  port :sctag2_scdata2_way_sel_c2 => [:scdata2, :sctag_scdata_way_sel_c2]
  port :sctag2_scdata2_stdecc_c2 => [:scdata2, :sctag_scdata_stdecc_c2]
  port :sctag2_scdata2_set_c2 => [:scdata2, :sctag_scdata_set_c2]
  port :sctag2_scdata2_rd_wr_c2 => [:scdata2, :sctag_scdata_rd_wr_c2]
  port :sctag2_scdata2_fbrd_c3 => [:scdata2, :sctag_scdata_fbrd_c3]
  port :sctag2_scdata2_fb_hit_c3 => [:scdata2, :sctag_scdata_fb_hit_c3]
  port :sctag2_scdata2_col_offset_c2 => [:scdata2, :sctag_scdata_col_offset_c2]
  port :scbuf2_scdata2_fbdecc_c4 => [:scdata2, :scbuf_scdata_fbdecc_c4]
  port :efc_scdata2_fuse_dshift => [:scdata2, :efc_scdata_fuse_dshift]
  port :efc_scdata02_fuse_data => [:scdata2, :efc_scdata_fuse_data]
  port :efc_scdata02_fuse_clk2 => [:scdata2, :efc_scdata_fuse_clk2]
  port :efc_scdata02_fuse_clk1 => [:scdata2, :efc_scdata_fuse_clk1]
  port :efc_scdata2_fuse_ashift => [:scdata2, :efc_scdata_fuse_ashift]
  port :scdata2_cmp_gclk => [:scdata2, :cmp_gclk]
  port :global_shift_enable => [:scdata2, :global_shift_enable]
  port :scbuf2_scdata2_scanout => [:scdata2, :si]
  port :cmp_arst_l => [:scdata2, :arst_l]
  port :rpt_cmp_grst_l_c2 => [:scdata2, :grst_l]
  port :rpt_scdata2_cmp_cken => [:scdata2, :cluster_cken]
  port :ctu_tst_pre_grst_l => [:scdata2, :ctu_tst_pre_grst_l]
  port :ctu_tst_scanmode => [:scdata2, :ctu_tst_scanmode]
  port :ctu_tst_scan_disable => [:scdata2, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:scdata2, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:scdata2, :ctu_tst_short_chain]

  instance :scdata3, Scdata
  port :phase_10ps => [:scdata3, :phase_10ps]
  port [:scdata3, :clock_disagree] => :scdata3_clock_disagree
  port [:scdata3, :scdata_sctag_decc_c6] => :scdata3_scdata_sctag_decc_c6
  port [:scdata3, :scdata_scbuf_decc_out_c7] => :scdata3_scdata_scbuf_decc_out_c7
  port [:scdata3, :scdata_efc_fuse_data] => :scdata3_efc_fuse_data
  port [:scdata3, :so] => :scdata3_so
  port :sctag3_scdata3_word_en_c2 => [:scdata3, :sctag_scdata_word_en_c2]
  port :sctag3_scdata3_way_sel_c2 => [:scdata3, :sctag_scdata_way_sel_c2]
  port :sctag3_scdata3_stdecc_c2 => [:scdata3, :sctag_scdata_stdecc_c2]
  port :sctag3_scdata3_set_c2 => [:scdata3, :sctag_scdata_set_c2]
  port :sctag3_scdata3_rd_wr_c2 => [:scdata3, :sctag_scdata_rd_wr_c2]
  port :sctag3_scdata3_fbrd_c3 => [:scdata3, :sctag_scdata_fbrd_c3]
  port :sctag3_scdata3_fb_hit_c3 => [:scdata3, :sctag_scdata_fb_hit_c3]
  port :sctag3_scdata3_col_offset_c2 => [:scdata3, :sctag_scdata_col_offset_c2]
  port :scbuf3_scdata3_fbdecc_c4 => [:scdata3, :scbuf_scdata_fbdecc_c4]
  port :efc_scdata3_fuse_dshift => [:scdata3, :efc_scdata_fuse_dshift]
  port :efc_scdata13_fuse_data => [:scdata3, :efc_scdata_fuse_data]
  port :efc_scdata13_fuse_clk2 => [:scdata3, :efc_scdata_fuse_clk2]
  port :efc_scdata13_fuse_clk1 => [:scdata3, :efc_scdata_fuse_clk1]
  port :efc_scdata3_fuse_ashift => [:scdata3, :efc_scdata_fuse_ashift]
  port :scdata3_cmp_gclk => [:scdata3, :cmp_gclk]
  port :global_shift_enable => [:scdata3, :global_shift_enable]
  port :scbuf3_scdata3_scanout => [:scdata3, :si]
  port :cmp_arst_l => [:scdata3, :arst_l]
  port :rpt_cmp_grst_l_c7 => [:scdata3, :grst_l]
  port :rpt_scdata3_cmp_cken => [:scdata3, :cluster_cken]
  port :ctu_tst_pre_grst_l => [:scdata3, :ctu_tst_pre_grst_l]
  port :ctu_tst_scanmode => [:scdata3, :ctu_tst_scanmode]
  port :ctu_tst_scan_disable => [:scdata3, :ctu_tst_scan_disable]
  port :ctu_tst_macrotest => [:scdata3, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:scdata3, :ctu_tst_short_chain]

  instance :sctag0, Sctag
  port :phase_10ps => [:sctag0, :phase_10ps]
  port [:sctag0, :sctag_cpx_req_cq] => :sctag0_sctag_cpx_req_cq
  port [:sctag0, :sctag_cpx_atom_cq] => :sctag0_cpx_atom_cq
  port [:sctag0, :sctag_cpx_data_ca] => :sctag0_sctag_cpx_data_ca
  port [:sctag0, :sctag_pcx_stall_pq] => :sctag0_pcx_stall_pq
  port [:sctag0, :sctag_jbi_por_req] => :sctag0_jbi_por_req
  port [:sctag0, :sctag_scdata_way_sel_c2] => :sctag0_sctag_scdata_way_sel_c2
  port [:sctag0, :sctag_scdata_rd_wr_c2] => :sctag0_scdata0_rd_wr_c2
  port [:sctag0, :sctag_scdata_set_c2] => :sctag0_sctag_scdata_set_c2
  port [:sctag0, :sctag_scdata_col_offset_c2] => :sctag0_sctag_scdata_col_offset_c2
  port [:sctag0, :sctag_scdata_word_en_c2] => :sctag0_sctag_scdata_word_en_c2
  port [:sctag0, :sctag_scdata_fbrd_c3] => :sctag0_scdata0_fbrd_c3
  port [:sctag0, :sctag_scdata_fb_hit_c3] => :sctag0_scdata0_fb_hit_c3
  port [:sctag0, :sctag_scdata_stdecc_c2] => :sctag0_sctag_scdata_stdecc_c2
  port [:sctag0, :sctag_scbuf_stdecc_c3] => :sctag0_sctag_scbuf_stdecc_c3
  port [:sctag0, :sctag_scbuf_fbrd_en_c3] => :sctag0_scbuf0_fbrd_en_c3
  port [:sctag0, :sctag_scbuf_fbrd_wl_c3] => :sctag0_sctag_scbuf_fbrd_wl_c3
  port [:sctag0, :sctag_scbuf_fbwr_wen_r2] => :sctag0_sctag_scbuf_fbwr_wen_r2
  port [:sctag0, :sctag_scbuf_fbwr_wl_r2] => :sctag0_sctag_scbuf_fbwr_wl_r2
  port [:sctag0, :sctag_scbuf_fbd_stdatasel_c3] => :sctag0_scbuf0_fbd_stdatasel_c3
  port [:sctag0, :sctag_scbuf_wbwr_wen_c6] => :sctag0_sctag_scbuf_wbwr_wen_c6
  port [:sctag0, :sctag_scbuf_wbwr_wl_c6] => :sctag0_sctag_scbuf_wbwr_wl_c6
  port [:sctag0, :sctag_scbuf_wbrd_en_r0] => :sctag0_scbuf0_wbrd_en_r0
  port [:sctag0, :sctag_scbuf_wbrd_wl_r0] => :sctag0_sctag_scbuf_wbrd_wl_r0
  port [:sctag0, :sctag_scbuf_ev_dword_r0] => :sctag0_sctag_scbuf_ev_dword_r0
  port [:sctag0, :sctag_scbuf_evict_en_r0] => :sctag0_scbuf0_evict_en_r0
  port [:sctag0, :sctag_scbuf_rdma_wren_s2] => :sctag0_sctag_scbuf_rdma_wren_s2
  port [:sctag0, :sctag_scbuf_rdma_wrwl_s2] => :sctag0_sctag_scbuf_rdma_wrwl_s2
  port [:sctag0, :sctag_scbuf_rdma_rdwl_r0] => :sctag0_sctag_scbuf_rdma_rdwl_r0
  port [:sctag0, :sctag_scbuf_rdma_rden_r0] => :sctag0_scbuf0_rdma_rden_r0
  port [:sctag0, :sctag_scbuf_ctag_en_c7] => :sctag0_scbuf0_ctag_en_c7
  port [:sctag0, :sctag_scbuf_ctag_c7] => :sctag0_sctag_scbuf_ctag_c7
  port [:sctag0, :sctag_scbuf_word_c7] => :sctag0_sctag_scbuf_word_c7
  port [:sctag0, :sctag_scbuf_req_en_c7] => :sctag0_scbuf0_req_en_c7
  port [:sctag0, :sctag_scbuf_word_vld_c7] => :sctag0_scbuf0_word_vld_c7
  port [:sctag0, :sctag_dram_rd_req] => :sctag0_dram02_rd_req
  port [:sctag0, :sctag_dram_rd_dummy_req] => :sctag0_dram02_rd_dummy_req
  port [:sctag0, :sctag_dram_rd_req_id] => :sctag0_sctag_dram_rd_req_id
  port [:sctag0, :sctag_dram_addr] => :sctag0_sctag_dram_addr
  port [:sctag0, :sctag_dram_wr_req] => :sctag0_dram02_wr_req
  port [:sctag0, :sctag_jbi_iq_dequeue] => :sctag0_jbi_iq_dequeue
  port [:sctag0, :sctag_jbi_wib_dequeue] => :sctag0_jbi_wib_dequeue
  port [:sctag0, :sctag_dbgbus_out] => :sctag0_sctag_dbgbus_out
  port [:sctag0, :sctag_clk_tr] => :sctag0_ctu_tr
  port [:sctag0, :sctag_ctu_mbistdone] => :sctag0_ctu_mbistdone
  port [:sctag0, :sctag_ctu_mbisterr] => :sctag0_ctu_mbisterr
  port [:sctag0, :sctag_ctu_scanout] => :sctag0_sctag_ctu_scanout
  port [:sctag0, :sctag_efc_fuse_data] => :sctag0_efc_fuse_data
  port :pcx_sctag0_data_rdy_px1_buf => [:sctag0, :pcx_sctag_data_rdy_px1]
  port :pcx_sctag0_data_px2_buf => [:sctag0, :pcx_sctag_data_px2]
  port :pcx_sctag0_atm_px1_buf => [:sctag0, :pcx_sctag_atm_px1]
  port :cpx_sctag0_grant_cx_buf => [:sctag0, :cpx_sctag_grant_cx]
  port :scdata0_sctag0_decc_c6 => [:sctag0, :scdata_sctag_decc_c6]
  port :scbuf0_sctag0_ev_uerr_r5_buf => [:sctag0, :scbuf_sctag_ev_uerr_r5]
  port :scbuf0_sctag0_ev_cerr_r5_buf => [:sctag0, :scbuf_sctag_ev_cerr_r5]
  port :scbuf0_sctag0_rdma_uerr_c10_buf => [:sctag0, :scbuf_sctag_rdma_uerr_c10]
  port :scbuf0_sctag0_rdma_cerr_c10_buf => [:sctag0, :scbuf_sctag_rdma_cerr_c10]
  port :dram02_sctag0_rd_ack_buf2 => [:sctag0, :dram_sctag_rd_ack]
  port :dram02_sctag0_wr_ack_buf2 => [:sctag0, :dram_sctag_wr_ack]
  port :dram02_sctag0_chunk_id_r0_buf2 => [:sctag0, :dram_sctag_chunk_id_r0]
  port :dram02_sctag0_data_vld_r0_buf2 => [:sctag0, :dram_sctag_data_vld_r0]
  port :dram02_sctag0_rd_req_id_r0_buf2 => [:sctag0, :dram_sctag_rd_req_id_r0]
  port :dram02_sctag0_secc_err_r2_buf2 => [:sctag0, :dram_sctag_secc_err_r2]
  port :dram02_sctag0_mecc_err_r2_buf2 => [:sctag0, :dram_sctag_mecc_err_r2]
  port :dram02_sctag0_scb_mecc_err_buf2 => [:sctag0, :dram_sctag_scb_mecc_err]
  port :dram02_sctag0_scb_secc_err_buf2 => [:sctag0, :dram_sctag_scb_secc_err]
  port :jbi_sctag0_req_vld_d2 => [:sctag0, :jbi_sctag_req_vld]
  port :jbi_sctag0_req_d2 => [:sctag0, :jbi_sctag_req]
  port :cmp_arst_l => [:sctag0, :arst_l]
  port :rpt_cmp_grst_l_c1 => [:sctag0, :grst_l]
  port :cmp_adbginit_l => [:sctag0, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c1 => [:sctag0, :gdbginit_l]
  port :rpt_sctag0_cmp_cken => [:sctag0, :cluster_cken]
  port :sctag0_cmp_gclk => [:sctag0, :cmp_gclk]
  port :global_shift_enable => [:sctag0, :global_shift_enable]
  port :ctu_sctag0_mbisten_buf2 => [:sctag0, :ctu_sctag_mbisten]
  port :sctag0_ctu_sctag_scanin => [:sctag0, :ctu_sctag_scanin]
  port :sctag0_scdata_sctag_scanout => [:sctag0, :scdata_sctag_scanout]
  port :ctu_tst_macrotest => [:sctag0, :ctu_tst_macrotest]
  port :ctu_tst_pre_grst_l => [:sctag0, :ctu_tst_pre_grst_l]
  port :ctu_tst_scan_disable => [:sctag0, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:sctag0, :ctu_tst_scanmode]
  port :ctu_tst_short_chain => [:sctag0, :ctu_tst_short_chain]
  port :efc_sctag02_fuse_clk1 => [:sctag0, :efc_sctag_fuse_clk1]
  port :efc_sctag02_fuse_clk2 => [:sctag0, :efc_sctag_fuse_clk2]
  port :efc_sctag0_fuse_ashift => [:sctag0, :efc_sctag_fuse_ashift]
  port :efc_sctag0_fuse_dshift => [:sctag0, :efc_sctag_fuse_dshift]
  port :efc_sctag02_fuse_data => [:sctag0, :efc_sctag_fuse_data]

  instance :sctag1, Sctag
  port :phase_10ps => [:sctag1, :phase_10ps]
  port [:sctag1, :sctag_cpx_req_cq] => :sctag1_sctag_cpx_req_cq
  port [:sctag1, :sctag_cpx_atom_cq] => :sctag1_cpx_atom_cq
  port [:sctag1, :sctag_cpx_data_ca] => :sctag1_sctag_cpx_data_ca
  port [:sctag1, :sctag_pcx_stall_pq] => :sctag1_pcx_stall_pq
  port [:sctag1, :sctag_jbi_por_req] => :sctag1_jbi_por_req
  port [:sctag1, :sctag_scdata_way_sel_c2] => :sctag1_sctag_scdata_way_sel_c2
  port [:sctag1, :sctag_scdata_rd_wr_c2] => :sctag1_scdata1_rd_wr_c2
  port [:sctag1, :sctag_scdata_set_c2] => :sctag1_sctag_scdata_set_c2
  port [:sctag1, :sctag_scdata_col_offset_c2] => :sctag1_sctag_scdata_col_offset_c2
  port [:sctag1, :sctag_scdata_word_en_c2] => :sctag1_sctag_scdata_word_en_c2
  port [:sctag1, :sctag_scdata_fbrd_c3] => :sctag1_scdata1_fbrd_c3
  port [:sctag1, :sctag_scdata_fb_hit_c3] => :sctag1_scdata1_fb_hit_c3
  port [:sctag1, :sctag_scdata_stdecc_c2] => :sctag1_sctag_scdata_stdecc_c2
  port [:sctag1, :sctag_scbuf_stdecc_c3] => :sctag1_sctag_scbuf_stdecc_c3
  port [:sctag1, :sctag_scbuf_fbrd_en_c3] => :sctag1_scbuf1_fbrd_en_c3
  port [:sctag1, :sctag_scbuf_fbrd_wl_c3] => :sctag1_sctag_scbuf_fbrd_wl_c3
  port [:sctag1, :sctag_scbuf_fbwr_wen_r2] => :sctag1_sctag_scbuf_fbwr_wen_r2
  port [:sctag1, :sctag_scbuf_fbwr_wl_r2] => :sctag1_sctag_scbuf_fbwr_wl_r2
  port [:sctag1, :sctag_scbuf_fbd_stdatasel_c3] => :sctag1_scbuf1_fbd_stdatasel_c3
  port [:sctag1, :sctag_scbuf_wbwr_wen_c6] => :sctag1_sctag_scbuf_wbwr_wen_c6
  port [:sctag1, :sctag_scbuf_wbwr_wl_c6] => :sctag1_sctag_scbuf_wbwr_wl_c6
  port [:sctag1, :sctag_scbuf_wbrd_en_r0] => :sctag1_scbuf1_wbrd_en_r0
  port [:sctag1, :sctag_scbuf_wbrd_wl_r0] => :sctag1_sctag_scbuf_wbrd_wl_r0
  port [:sctag1, :sctag_scbuf_ev_dword_r0] => :sctag1_sctag_scbuf_ev_dword_r0
  port [:sctag1, :sctag_scbuf_evict_en_r0] => :sctag1_scbuf1_evict_en_r0
  port [:sctag1, :sctag_scbuf_rdma_wren_s2] => :sctag1_sctag_scbuf_rdma_wren_s2
  port [:sctag1, :sctag_scbuf_rdma_wrwl_s2] => :sctag1_sctag_scbuf_rdma_wrwl_s2
  port [:sctag1, :sctag_scbuf_rdma_rdwl_r0] => :sctag1_sctag_scbuf_rdma_rdwl_r0
  port [:sctag1, :sctag_scbuf_rdma_rden_r0] => :sctag1_scbuf1_rdma_rden_r0
  port [:sctag1, :sctag_scbuf_ctag_en_c7] => :sctag1_scbuf1_ctag_en_c7
  port [:sctag1, :sctag_scbuf_ctag_c7] => :sctag1_sctag_scbuf_ctag_c7
  port [:sctag1, :sctag_scbuf_word_c7] => :sctag1_sctag_scbuf_word_c7
  port [:sctag1, :sctag_scbuf_req_en_c7] => :sctag1_scbuf1_req_en_c7
  port [:sctag1, :sctag_scbuf_word_vld_c7] => :sctag1_scbuf1_word_vld_c7
  port [:sctag1, :sctag_dram_rd_req] => :sctag1_dram13_rd_req
  port [:sctag1, :sctag_dram_rd_dummy_req] => :sctag1_dram13_rd_dummy_req
  port [:sctag1, :sctag_dram_rd_req_id] => :sctag1_sctag_dram_rd_req_id
  port [:sctag1, :sctag_dram_addr] => :sctag1_sctag_dram_addr
  port [:sctag1, :sctag_dram_wr_req] => :sctag1_dram13_wr_req
  port [:sctag1, :sctag_jbi_iq_dequeue] => :sctag1_jbi_iq_dequeue
  port [:sctag1, :sctag_jbi_wib_dequeue] => :sctag1_jbi_wib_dequeue
  port [:sctag1, :sctag_dbgbus_out] => :sctag1_sctag_dbgbus_out
  port [:sctag1, :sctag_clk_tr] => :sctag1_ctu_tr
  port [:sctag1, :sctag_ctu_mbistdone] => :sctag1_ctu_mbistdone
  port [:sctag1, :sctag_ctu_mbisterr] => :sctag1_ctu_mbisterr
  port [:sctag1, :sctag_ctu_scanout] => :sctag1_sctag_ctu_scanout
  port [:sctag1, :sctag_efc_fuse_data] => :sctag1_efc_fuse_data
  port :pcx_sctag1_data_rdy_px1_buf => [:sctag1, :pcx_sctag_data_rdy_px1]
  port :pcx_sctag1_data_px2_buf => [:sctag1, :pcx_sctag_data_px2]
  port :pcx_sctag1_atm_px1_buf => [:sctag1, :pcx_sctag_atm_px1]
  port :cpx_sctag1_grant_cx_buf => [:sctag1, :cpx_sctag_grant_cx]
  port :scdata1_sctag1_decc_c6 => [:sctag1, :scdata_sctag_decc_c6]
  port :scbuf1_sctag1_ev_uerr_r5_buf => [:sctag1, :scbuf_sctag_ev_uerr_r5]
  port :scbuf1_sctag1_ev_cerr_r5_buf => [:sctag1, :scbuf_sctag_ev_cerr_r5]
  port :scbuf1_sctag1_rdma_uerr_c10_buf => [:sctag1, :scbuf_sctag_rdma_uerr_c10]
  port :scbuf1_sctag1_rdma_cerr_c10_buf => [:sctag1, :scbuf_sctag_rdma_cerr_c10]
  port :dram13_sctag1_rd_ack_buf2 => [:sctag1, :dram_sctag_rd_ack]
  port :dram13_sctag1_wr_ack_buf2 => [:sctag1, :dram_sctag_wr_ack]
  port :dram13_sctag1_chunk_id_r0_buf2 => [:sctag1, :dram_sctag_chunk_id_r0]
  port :dram13_sctag1_data_vld_r0_buf2 => [:sctag1, :dram_sctag_data_vld_r0]
  port :dram13_sctag1_rd_req_id_r0_buf2 => [:sctag1, :dram_sctag_rd_req_id_r0]
  port :dram13_sctag1_secc_err_r2_buf2 => [:sctag1, :dram_sctag_secc_err_r2]
  port :dram13_sctag1_mecc_err_r2_buf2 => [:sctag1, :dram_sctag_mecc_err_r2]
  port :dram13_sctag1_scb_mecc_err_buf2 => [:sctag1, :dram_sctag_scb_mecc_err]
  port :dram13_sctag1_scb_secc_err_buf2 => [:sctag1, :dram_sctag_scb_secc_err]
  port :jbi_sctag1_req_vld_d2 => [:sctag1, :jbi_sctag_req_vld]
  port :jbi_sctag1_req_d2 => [:sctag1, :jbi_sctag_req]
  port :cmp_arst_l => [:sctag1, :arst_l]
  port :rpt_cmp_grst_l_c4 => [:sctag1, :grst_l]
  port :cmp_adbginit_l => [:sctag1, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c4 => [:sctag1, :gdbginit_l]
  port :rpt_sctag1_cmp_cken => [:sctag1, :cluster_cken]
  port :sctag1_cmp_gclk => [:sctag1, :cmp_gclk]
  port :global_shift_enable => [:sctag1, :global_shift_enable]
  port :ctu_sctag1_mbisten_buf2 => [:sctag1, :ctu_sctag_mbisten]
  port :sctag1_ctu_sctag_scanin => [:sctag1, :ctu_sctag_scanin]
  port :sctag1_scdata_sctag_scanout => [:sctag1, :scdata_sctag_scanout]
  port :ctu_tst_macrotest => [:sctag1, :ctu_tst_macrotest]
  port :ctu_tst_pre_grst_l => [:sctag1, :ctu_tst_pre_grst_l]
  port :ctu_tst_scan_disable => [:sctag1, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:sctag1, :ctu_tst_scanmode]
  port :ctu_tst_short_chain => [:sctag1, :ctu_tst_short_chain]
  port :efc_sctag13_fuse_clk1 => [:sctag1, :efc_sctag_fuse_clk1]
  port :efc_sctag13_fuse_clk2 => [:sctag1, :efc_sctag_fuse_clk2]
  port :efc_sctag1_fuse_ashift => [:sctag1, :efc_sctag_fuse_ashift]
  port :efc_sctag1_fuse_dshift => [:sctag1, :efc_sctag_fuse_dshift]
  port :efc_sctag13_fuse_data => [:sctag1, :efc_sctag_fuse_data]

  instance :sctag2, Sctag
  port :phase_10ps => [:sctag2, :phase_10ps]
  port [:sctag2, :sctag_cpx_req_cq] => :sctag2_sctag_cpx_req_cq
  port [:sctag2, :sctag_cpx_atom_cq] => :sctag2_cpx_atom_cq
  port [:sctag2, :sctag_cpx_data_ca] => :sctag2_sctag_cpx_data_ca
  port [:sctag2, :sctag_pcx_stall_pq] => :sctag2_pcx_stall_pq
  port [:sctag2, :sctag_jbi_por_req] => :sctag2_jbi_por_req
  port [:sctag2, :sctag_scdata_way_sel_c2] => :sctag2_sctag_scdata_way_sel_c2
  port [:sctag2, :sctag_scdata_rd_wr_c2] => :sctag2_scdata2_rd_wr_c2
  port [:sctag2, :sctag_scdata_set_c2] => :sctag2_sctag_scdata_set_c2
  port [:sctag2, :sctag_scdata_col_offset_c2] => :sctag2_sctag_scdata_col_offset_c2
  port [:sctag2, :sctag_scdata_word_en_c2] => :sctag2_sctag_scdata_word_en_c2
  port [:sctag2, :sctag_scdata_fbrd_c3] => :sctag2_scdata2_fbrd_c3
  port [:sctag2, :sctag_scdata_fb_hit_c3] => :sctag2_scdata2_fb_hit_c3
  port [:sctag2, :sctag_scdata_stdecc_c2] => :sctag2_sctag_scdata_stdecc_c2
  port [:sctag2, :sctag_scbuf_stdecc_c3] => :sctag2_sctag_scbuf_stdecc_c3
  port [:sctag2, :sctag_scbuf_fbrd_en_c3] => :sctag2_scbuf2_fbrd_en_c3
  port [:sctag2, :sctag_scbuf_fbrd_wl_c3] => :sctag2_sctag_scbuf_fbrd_wl_c3
  port [:sctag2, :sctag_scbuf_fbwr_wen_r2] => :sctag2_sctag_scbuf_fbwr_wen_r2
  port [:sctag2, :sctag_scbuf_fbwr_wl_r2] => :sctag2_sctag_scbuf_fbwr_wl_r2
  port [:sctag2, :sctag_scbuf_fbd_stdatasel_c3] => :sctag2_scbuf2_fbd_stdatasel_c3
  port [:sctag2, :sctag_scbuf_wbwr_wen_c6] => :sctag2_sctag_scbuf_wbwr_wen_c6
  port [:sctag2, :sctag_scbuf_wbwr_wl_c6] => :sctag2_sctag_scbuf_wbwr_wl_c6
  port [:sctag2, :sctag_scbuf_wbrd_en_r0] => :sctag2_scbuf2_wbrd_en_r0
  port [:sctag2, :sctag_scbuf_wbrd_wl_r0] => :sctag2_sctag_scbuf_wbrd_wl_r0
  port [:sctag2, :sctag_scbuf_ev_dword_r0] => :sctag2_sctag_scbuf_ev_dword_r0
  port [:sctag2, :sctag_scbuf_evict_en_r0] => :sctag2_scbuf2_evict_en_r0
  port [:sctag2, :sctag_scbuf_rdma_wren_s2] => :sctag2_sctag_scbuf_rdma_wren_s2
  port [:sctag2, :sctag_scbuf_rdma_wrwl_s2] => :sctag2_sctag_scbuf_rdma_wrwl_s2
  port [:sctag2, :sctag_scbuf_rdma_rdwl_r0] => :sctag2_sctag_scbuf_rdma_rdwl_r0
  port [:sctag2, :sctag_scbuf_rdma_rden_r0] => :sctag2_scbuf2_rdma_rden_r0
  port [:sctag2, :sctag_scbuf_ctag_en_c7] => :sctag2_scbuf2_ctag_en_c7
  port [:sctag2, :sctag_scbuf_ctag_c7] => :sctag2_sctag_scbuf_ctag_c7
  port [:sctag2, :sctag_scbuf_word_c7] => :sctag2_sctag_scbuf_word_c7
  port [:sctag2, :sctag_scbuf_req_en_c7] => :sctag2_scbuf2_req_en_c7
  port [:sctag2, :sctag_scbuf_word_vld_c7] => :sctag2_scbuf2_word_vld_c7
  port [:sctag2, :sctag_dram_rd_req] => :sctag2_dram02_rd_req
  port [:sctag2, :sctag_dram_rd_dummy_req] => :sctag2_dram02_rd_dummy_req
  port [:sctag2, :sctag_dram_rd_req_id] => :sctag2_sctag_dram_rd_req_id
  port [:sctag2, :sctag_dram_addr] => :sctag2_sctag_dram_addr
  port [:sctag2, :sctag_dram_wr_req] => :sctag2_dram02_wr_req
  port [:sctag2, :sctag_jbi_iq_dequeue] => :sctag2_jbi_iq_dequeue
  port [:sctag2, :sctag_jbi_wib_dequeue] => :sctag2_jbi_wib_dequeue
  port [:sctag2, :sctag_dbgbus_out] => :sctag2_sctag_dbgbus_out
  port [:sctag2, :sctag_clk_tr] => :sctag2_ctu_tr
  port [:sctag2, :sctag_ctu_mbistdone] => :sctag2_ctu_mbistdone
  port [:sctag2, :sctag_ctu_mbisterr] => :sctag2_ctu_mbisterr
  port [:sctag2, :sctag_ctu_scanout] => :sctag2_sctag_ctu_scanout
  port [:sctag2, :sctag_efc_fuse_data] => :sctag2_efc_fuse_data
  port :pcx_sctag2_data_rdy_px1_buf => [:sctag2, :pcx_sctag_data_rdy_px1]
  port :pcx_sctag2_data_px2_buf => [:sctag2, :pcx_sctag_data_px2]
  port :pcx_sctag2_atm_px1_buf => [:sctag2, :pcx_sctag_atm_px1]
  port :cpx_sctag2_grant_cx_buf => [:sctag2, :cpx_sctag_grant_cx]
  port :scdata2_sctag2_decc_c6 => [:sctag2, :scdata_sctag_decc_c6]
  port :scbuf2_sctag2_ev_uerr_r5_buf => [:sctag2, :scbuf_sctag_ev_uerr_r5]
  port :scbuf2_sctag2_ev_cerr_r5_buf => [:sctag2, :scbuf_sctag_ev_cerr_r5]
  port :scbuf2_sctag2_rdma_uerr_c10_buf => [:sctag2, :scbuf_sctag_rdma_uerr_c10]
  port :scbuf2_sctag2_rdma_cerr_c10_buf => [:sctag2, :scbuf_sctag_rdma_cerr_c10]
  port :dram02_sctag2_rd_ack_buf2 => [:sctag2, :dram_sctag_rd_ack]
  port :dram02_sctag2_wr_ack_buf2 => [:sctag2, :dram_sctag_wr_ack]
  port :dram02_sctag2_chunk_id_r0_buf2 => [:sctag2, :dram_sctag_chunk_id_r0]
  port :dram02_sctag2_data_vld_r0_buf2 => [:sctag2, :dram_sctag_data_vld_r0]
  port :dram02_sctag2_rd_req_id_r0_buf2 => [:sctag2, :dram_sctag_rd_req_id_r0]
  port :dram02_sctag2_secc_err_r2_buf2 => [:sctag2, :dram_sctag_secc_err_r2]
  port :dram02_sctag2_mecc_err_r2_buf2 => [:sctag2, :dram_sctag_mecc_err_r2]
  port :dram02_sctag2_scb_mecc_err_buf2 => [:sctag2, :dram_sctag_scb_mecc_err]
  port :dram02_sctag2_scb_secc_err_buf2 => [:sctag2, :dram_sctag_scb_secc_err]
  port :jbi_sctag2_req_vld_d2 => [:sctag2, :jbi_sctag_req_vld]
  port :jbi_sctag2_req_d2 => [:sctag2, :jbi_sctag_req]
  port :cmp_arst_l => [:sctag2, :arst_l]
  port :rpt_cmp_grst_l_c2 => [:sctag2, :grst_l]
  port :cmp_adbginit_l => [:sctag2, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c2 => [:sctag2, :gdbginit_l]
  port :rpt_sctag2_cmp_cken => [:sctag2, :cluster_cken]
  port :sctag2_cmp_gclk => [:sctag2, :cmp_gclk]
  port :global_shift_enable => [:sctag2, :global_shift_enable]
  port :ctu_sctag2_mbisten_buf2 => [:sctag2, :ctu_sctag_mbisten]
  port :sctag2_ctu_sctag_scanin => [:sctag2, :ctu_sctag_scanin]
  port :sctag2_scdata_sctag_scanout => [:sctag2, :scdata_sctag_scanout]
  port :ctu_tst_macrotest => [:sctag2, :ctu_tst_macrotest]
  port :ctu_tst_pre_grst_l => [:sctag2, :ctu_tst_pre_grst_l]
  port :ctu_tst_scan_disable => [:sctag2, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:sctag2, :ctu_tst_scanmode]
  port :ctu_tst_short_chain => [:sctag2, :ctu_tst_short_chain]
  port :efc_sctag02_fuse_clk1 => [:sctag2, :efc_sctag_fuse_clk1]
  port :efc_sctag02_fuse_clk2 => [:sctag2, :efc_sctag_fuse_clk2]
  port :efc_sctag2_fuse_ashift => [:sctag2, :efc_sctag_fuse_ashift]
  port :efc_sctag2_fuse_dshift => [:sctag2, :efc_sctag_fuse_dshift]
  port :efc_sctag02_fuse_data => [:sctag2, :efc_sctag_fuse_data]

  instance :sctag3, Sctag
  port :phase_10ps => [:sctag3, :phase_10ps]
  port [:sctag3, :sctag_cpx_req_cq] => :sctag3_sctag_cpx_req_cq
  port [:sctag3, :sctag_cpx_atom_cq] => :sctag3_cpx_atom_cq
  port [:sctag3, :sctag_cpx_data_ca] => :sctag3_sctag_cpx_data_ca
  port [:sctag3, :sctag_pcx_stall_pq] => :sctag3_pcx_stall_pq
  port [:sctag3, :sctag_jbi_por_req] => :sctag3_jbi_por_req
  port [:sctag3, :sctag_scdata_way_sel_c2] => :sctag3_sctag_scdata_way_sel_c2
  port [:sctag3, :sctag_scdata_rd_wr_c2] => :sctag3_scdata3_rd_wr_c2
  port [:sctag3, :sctag_scdata_set_c2] => :sctag3_sctag_scdata_set_c2
  port [:sctag3, :sctag_scdata_col_offset_c2] => :sctag3_sctag_scdata_col_offset_c2
  port [:sctag3, :sctag_scdata_word_en_c2] => :sctag3_sctag_scdata_word_en_c2
  port [:sctag3, :sctag_scdata_fbrd_c3] => :sctag3_scdata3_fbrd_c3
  port [:sctag3, :sctag_scdata_fb_hit_c3] => :sctag3_scdata3_fb_hit_c3
  port [:sctag3, :sctag_scdata_stdecc_c2] => :sctag3_sctag_scdata_stdecc_c2
  port [:sctag3, :sctag_scbuf_stdecc_c3] => :sctag3_sctag_scbuf_stdecc_c3
  port [:sctag3, :sctag_scbuf_fbrd_en_c3] => :sctag3_scbuf3_fbrd_en_c3
  port [:sctag3, :sctag_scbuf_fbrd_wl_c3] => :sctag3_sctag_scbuf_fbrd_wl_c3
  port [:sctag3, :sctag_scbuf_fbwr_wen_r2] => :sctag3_sctag_scbuf_fbwr_wen_r2
  port [:sctag3, :sctag_scbuf_fbwr_wl_r2] => :sctag3_sctag_scbuf_fbwr_wl_r2
  port [:sctag3, :sctag_scbuf_fbd_stdatasel_c3] => :sctag3_scbuf3_fbd_stdatasel_c3
  port [:sctag3, :sctag_scbuf_wbwr_wen_c6] => :sctag3_sctag_scbuf_wbwr_wen_c6
  port [:sctag3, :sctag_scbuf_wbwr_wl_c6] => :sctag3_sctag_scbuf_wbwr_wl_c6
  port [:sctag3, :sctag_scbuf_wbrd_en_r0] => :sctag3_scbuf3_wbrd_en_r0
  port [:sctag3, :sctag_scbuf_wbrd_wl_r0] => :sctag3_sctag_scbuf_wbrd_wl_r0
  port [:sctag3, :sctag_scbuf_ev_dword_r0] => :sctag3_sctag_scbuf_ev_dword_r0
  port [:sctag3, :sctag_scbuf_evict_en_r0] => :sctag3_scbuf3_evict_en_r0
  port [:sctag3, :sctag_scbuf_rdma_wren_s2] => :sctag3_sctag_scbuf_rdma_wren_s2
  port [:sctag3, :sctag_scbuf_rdma_wrwl_s2] => :sctag3_sctag_scbuf_rdma_wrwl_s2
  port [:sctag3, :sctag_scbuf_rdma_rdwl_r0] => :sctag3_sctag_scbuf_rdma_rdwl_r0
  port [:sctag3, :sctag_scbuf_rdma_rden_r0] => :sctag3_scbuf3_rdma_rden_r0
  port [:sctag3, :sctag_scbuf_ctag_en_c7] => :sctag3_scbuf3_ctag_en_c7
  port [:sctag3, :sctag_scbuf_ctag_c7] => :sctag3_sctag_scbuf_ctag_c7
  port [:sctag3, :sctag_scbuf_word_c7] => :sctag3_sctag_scbuf_word_c7
  port [:sctag3, :sctag_scbuf_req_en_c7] => :sctag3_scbuf3_req_en_c7
  port [:sctag3, :sctag_scbuf_word_vld_c7] => :sctag3_scbuf3_word_vld_c7
  port [:sctag3, :sctag_dram_rd_req] => :sctag3_dram13_rd_req
  port [:sctag3, :sctag_dram_rd_dummy_req] => :sctag3_dram13_rd_dummy_req
  port [:sctag3, :sctag_dram_rd_req_id] => :sctag3_sctag_dram_rd_req_id
  port [:sctag3, :sctag_dram_addr] => :sctag3_sctag_dram_addr
  port [:sctag3, :sctag_dram_wr_req] => :sctag3_dram13_wr_req
  port [:sctag3, :sctag_jbi_iq_dequeue] => :sctag3_jbi_iq_dequeue
  port [:sctag3, :sctag_jbi_wib_dequeue] => :sctag3_jbi_wib_dequeue
  port [:sctag3, :sctag_dbgbus_out] => :sctag3_sctag_dbgbus_out
  port [:sctag3, :sctag_clk_tr] => :sctag3_ctu_tr
  port [:sctag3, :sctag_ctu_mbistdone] => :sctag3_ctu_mbistdone
  port [:sctag3, :sctag_ctu_mbisterr] => :sctag3_ctu_mbisterr
  port [:sctag3, :sctag_ctu_scanout] => :sctag3_sctag_ctu_scanout
  port [:sctag3, :sctag_efc_fuse_data] => :sctag3_efc_fuse_data
  port :pcx_sctag3_data_rdy_px1_buf => [:sctag3, :pcx_sctag_data_rdy_px1]
  port :pcx_sctag3_data_px2_buf => [:sctag3, :pcx_sctag_data_px2]
  port :pcx_sctag3_atm_px1_buf => [:sctag3, :pcx_sctag_atm_px1]
  port :cpx_sctag3_grant_cx_buf => [:sctag3, :cpx_sctag_grant_cx]
  port :scdata3_sctag3_decc_c6 => [:sctag3, :scdata_sctag_decc_c6]
  port :scbuf3_sctag3_ev_uerr_r5_buf => [:sctag3, :scbuf_sctag_ev_uerr_r5]
  port :scbuf3_sctag3_ev_cerr_r5_buf => [:sctag3, :scbuf_sctag_ev_cerr_r5]
  port :scbuf3_sctag3_rdma_uerr_c10_buf => [:sctag3, :scbuf_sctag_rdma_uerr_c10]
  port :scbuf3_sctag3_rdma_cerr_c10_buf => [:sctag3, :scbuf_sctag_rdma_cerr_c10]
  port :dram13_sctag3_rd_ack_buf2 => [:sctag3, :dram_sctag_rd_ack]
  port :dram13_sctag3_wr_ack_buf2 => [:sctag3, :dram_sctag_wr_ack]
  port :dram13_sctag3_chunk_id_r0_buf2 => [:sctag3, :dram_sctag_chunk_id_r0]
  port :dram13_sctag3_data_vld_r0_buf2 => [:sctag3, :dram_sctag_data_vld_r0]
  port :dram13_sctag3_rd_req_id_r0_buf2 => [:sctag3, :dram_sctag_rd_req_id_r0]
  port :dram13_sctag3_secc_err_r2_buf2 => [:sctag3, :dram_sctag_secc_err_r2]
  port :dram13_sctag3_mecc_err_r2_buf2 => [:sctag3, :dram_sctag_mecc_err_r2]
  port :dram13_sctag3_scb_mecc_err_buf2 => [:sctag3, :dram_sctag_scb_mecc_err]
  port :dram13_sctag3_scb_secc_err_buf2 => [:sctag3, :dram_sctag_scb_secc_err]
  port :jbi_sctag3_req_vld_d2 => [:sctag3, :jbi_sctag_req_vld]
  port :jbi_sctag3_req_d2 => [:sctag3, :jbi_sctag_req]
  port :cmp_arst_l => [:sctag3, :arst_l]
  port :rpt_cmp_grst_l_c7 => [:sctag3, :grst_l]
  port :cmp_adbginit_l => [:sctag3, :adbginit_l]
  port :rpt_cmp_gdbginit_l_c7 => [:sctag3, :gdbginit_l]
  port :rpt_sctag3_cmp_cken => [:sctag3, :cluster_cken]
  port :sctag3_cmp_gclk => [:sctag3, :cmp_gclk]
  port :global_shift_enable => [:sctag3, :global_shift_enable]
  port :ctu_sctag3_mbisten_buf2 => [:sctag3, :ctu_sctag_mbisten]
  port :sctag3_ctu_sctag_scanin => [:sctag3, :ctu_sctag_scanin]
  port :sctag3_scdata_sctag_scanout => [:sctag3, :scdata_sctag_scanout]
  port :ctu_tst_macrotest => [:sctag3, :ctu_tst_macrotest]
  port :ctu_tst_pre_grst_l => [:sctag3, :ctu_tst_pre_grst_l]
  port :ctu_tst_scan_disable => [:sctag3, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:sctag3, :ctu_tst_scanmode]
  port :ctu_tst_short_chain => [:sctag3, :ctu_tst_short_chain]
  port :efc_sctag13_fuse_clk1 => [:sctag3, :efc_sctag_fuse_clk1]
  port :efc_sctag13_fuse_clk2 => [:sctag3, :efc_sctag_fuse_clk2]
  port :efc_sctag3_fuse_ashift => [:sctag3, :efc_sctag_fuse_ashift]
  port :efc_sctag3_fuse_dshift => [:sctag3, :efc_sctag_fuse_dshift]
  port :efc_sctag13_fuse_data => [:sctag3, :efc_sctag_fuse_data]

  instance :pad_ctu, BwCtuPadCluster
  port :J_CLK => [:pad_ctu, :jclk]
  port :TSR_TESTIO => [:pad_ctu, :tsr_testio]
  port :VDDCO => [:pad_ctu, :vddo]
  port :VDDA => [:pad_ctu, :vdda]

  instance :pad_ddr0, PadDdr0
  port :phase_10ps => [:pad_ddr0, :phase_10ps]
  port [:pad_ddr0, :physical_clock_disagree] => :pad_ddr0_physical_clock_disagree
  port :ctu_ddr0_mode_ctl => [:pad_ddr0, :bscan_mode_ctl_in]
  port :pad_ddr0_spare_ddr0_paddata => [:pad_ddr0, :spare_ddr0_paddata]
  port :pad_ddr0_ddr_si => [:pad_ddr0, :ddr_si]
  port :ctu_dll0_byp_l => [:pad_ddr0, :ddr0_dll_bypass_l]
  port :ctu_dll0_byp_val => [:pad_ddr0, :ddr0_bypass_data]
  port :SPARE_DDR0_PIN => [:pad_ddr0, :spare_ddr0_pin_in]
  port [:pad_ddr0, :spare_ddr0_pin_out] => :SPARE_DDR0_PIN_out
  port [:pad_ddr0, :spare_ddr0_pin_oe] => :SPARE_DDR0_PIN_oe
  port [:pad_ddr0, :spare_ddr0_pin_invalid] => :SPARE_DDR0_PIN_invalid
  port :CLKOBS => [:pad_ddr0, :clkobs_in]
  port [:pad_ddr0, :clkobs_out] => :pad_ddr0_clkobs_out
  port [:pad_ddr0, :clkobs_oe] => :pad_ddr0_clkobs_oe
  port [:pad_ddr0, :clkobs_invalid] => :pad_ddr0_clkobs_invalid
  port :pad_ddr0_spare_ddr0_pindata => [:pad_ddr0, :spare_ddr0_pindata]
  port :ctu_io_clkobs => [:pad_ddr0, :ctu_io_clkobs]
  port :ctu_ddr0_clock_dr => [:pad_ddr0, :tck]
  port :SPARE_DDR0_PAD => [:pad_ddr0, :spare_ddr0_pad_in]
  port [:pad_ddr0, :spare_ddr0_pad_out] => :pad_ddr0_spare_ddr0_pad_out
  port [:pad_ddr0, :spare_ddr0_pad_oe] => :pad_ddr0_spare_ddr0_pad_oe
  port [:pad_ddr0, :spare_ddr0_pad_invalid] => :pad_ddr0_spare_ddr0_pad_invalid
  port :ctu_ddr_testmode_l => [:pad_ddr0, :ddr_testmode_l]
  port :global_shift_enable => [:pad_ddr0, :ddr_se]
  port :pscan_select => [:pad_ddr0, :ps_select]
  port [:pad_ddr0, :ddr_so] => :pddr0_jbi_so
  port [:pad_ddr0, :pad_ddr0_sscan_out] => :ddr0_ctu_bso
  port :pad_ddr0_afo => [:pad_ddr0, :afo]
  port :global_scan_bypass_en => [:pad_ddr0, :bypass_enable]
  port :VDDL18 => [:pad_ddr0, :vdd18]
  port :io_test_mode => [:pad_ddr0, :test_mode]
  port :pad_ddr0_serial_in => [:pad_ddr0, :serial_in]
  port [:pad_ddr0, :serial_out] => :pad_ddr0_serial_out
  port [:pad_ddr0, :afi] => :pad_ddr0_afi
  port :ctu_ddr0_hiz_l => [:pad_ddr0, :bscan_hiz_l_in]
  port :DRAM0_DQ => [:pad_ddr0, :dram0_dq_in]
  port [:pad_ddr0, :dram0_dq_out] => :pad_ddr0_dram0_dq_out
  port [:pad_ddr0, :dram0_dq_oe] => :pad_ddr0_dram0_dq_oe
  port [:pad_ddr0, :dram0_dq_invalid] => :pad_ddr0_dram0_dq_invalid
  port :DRAM0_DQS => [:pad_ddr0, :dram0_dqs_in]
  port [:pad_ddr0, :dram0_dqs_out] => :pad_ddr0_dram0_dqs_out
  port [:pad_ddr0, :dram0_dqs_oe] => :pad_ddr0_dram0_dqs_oe
  port [:pad_ddr0, :dram0_dqs_invalid] => :pad_ddr0_dram0_dqs_invalid
  port [:pad_ddr0, :dram0_dqs_delay_src] => :pad_ddr0_dram0_dqs_delay_src
  port :DRAM0_DQS_delayed => [:pad_ddr0, :dram0_dqs_delayed]
  port :DRAM0_CB => [:pad_ddr0, :dram0_cb_in]
  port [:pad_ddr0, :dram0_cb_out] => :pad_ddr0_dram0_cb_out
  port [:pad_ddr0, :dram0_cb_oe] => :pad_ddr0_dram0_cb_oe
  port [:pad_ddr0, :dram0_cb_invalid] => :pad_ddr0_dram0_cb_invalid
  port :DRAM0_ADDR => [:pad_ddr0, :dram0_addr_in]
  port [:pad_ddr0, :dram0_addr_out] => :pad_ddr0_dram0_addr_out
  port [:pad_ddr0, :dram0_addr_oe] => :pad_ddr0_dram0_addr_oe
  port [:pad_ddr0, :dram0_addr_invalid] => :pad_ddr0_dram0_addr_invalid
  port :DRAM0_BA => [:pad_ddr0, :dram0_ba_in]
  port [:pad_ddr0, :dram0_ba_out] => :pad_ddr0_dram0_ba_out
  port [:pad_ddr0, :dram0_ba_oe] => :pad_ddr0_dram0_ba_oe
  port [:pad_ddr0, :dram0_ba_invalid] => :pad_ddr0_dram0_ba_invalid
  port :DRAM0_CS_L => [:pad_ddr0, :dram0_cs_l_in]
  port [:pad_ddr0, :dram0_cs_l_out] => :pad_ddr0_dram0_cs_l_out
  port [:pad_ddr0, :dram0_cs_l_oe] => :pad_ddr0_dram0_cs_l_oe
  port [:pad_ddr0, :dram0_cs_l_invalid] => :pad_ddr0_dram0_cs_l_invalid
  port :DRAM0_WE_L => [:pad_ddr0, :dram0_we_l_in]
  port [:pad_ddr0, :dram0_we_l_out] => :DRAM0_WE_L_out
  port [:pad_ddr0, :dram0_we_l_oe] => :DRAM0_WE_L_oe
  port [:pad_ddr0, :dram0_we_l_invalid] => :DRAM0_WE_L_invalid
  port :DRAM0_CAS_L => [:pad_ddr0, :dram0_cas_l_in]
  port [:pad_ddr0, :dram0_cas_l_out] => :DRAM0_CAS_L_out
  port [:pad_ddr0, :dram0_cas_l_oe] => :DRAM0_CAS_L_oe
  port [:pad_ddr0, :dram0_cas_l_invalid] => :DRAM0_CAS_L_invalid
  port :DRAM0_RAS_L => [:pad_ddr0, :dram0_ras_l_in]
  port [:pad_ddr0, :dram0_ras_l_out] => :DRAM0_RAS_L_out
  port [:pad_ddr0, :dram0_ras_l_oe] => :DRAM0_RAS_L_oe
  port [:pad_ddr0, :dram0_ras_l_invalid] => :DRAM0_RAS_L_invalid
  port :DRAM0_CKE => [:pad_ddr0, :dram0_cke_in]
  port [:pad_ddr0, :dram0_cke_out] => :DRAM0_CKE_out
  port [:pad_ddr0, :dram0_cke_oe] => :DRAM0_CKE_oe
  port [:pad_ddr0, :dram0_cke_invalid] => :DRAM0_CKE_invalid
  port :DRAM0_CK_N => [:pad_ddr0, :dram0_ck_n_in]
  port [:pad_ddr0, :dram0_ck_n_out] => :pad_ddr0_dram0_ck_n_out
  port [:pad_ddr0, :dram0_ck_n_oe] => :pad_ddr0_dram0_ck_n_oe
  port [:pad_ddr0, :dram0_ck_n_invalid] => :pad_ddr0_dram0_ck_n_invalid
  port :DRAM0_CK_P => [:pad_ddr0, :dram0_ck_p_in]
  port [:pad_ddr0, :dram0_ck_p_out] => :pad_ddr0_dram0_ck_p_out
  port [:pad_ddr0, :dram0_ck_p_oe] => :pad_ddr0_dram0_ck_p_oe
  port [:pad_ddr0, :dram0_ck_p_invalid] => :pad_ddr0_dram0_ck_p_invalid
  port :ctu_ddr0_iodll_rst_l => [:pad_ddr0, :ctu_ddr0_iodll_rst_l]
  port :dram_adbginit_l => [:pad_ddr0, :dram_adbginit_l]
  port [:pad_ddr0, :pad_ddr0_bso] => :ddr0_ddr0_bso
  port [:pad_ddr0, :ddr0_ddr1_cbd] => :pad_ddr0_ddr0_ddr1_cbd
  port :dram_arst_l => [:pad_ddr0, :dram_arst_l]
  port :dram_gdbginit_l => [:pad_ddr0, :dram_gdbginit_l]
  port :ctu_ddr0_clock_dr => [:pad_ddr0, :bscan_clock_dr_in]
  port :ctu_ddr0_dll_delayctr => [:pad_ddr0, :ctu_ddr0_dll_delayctr]
  port :dbg_ddr0_bso => [:pad_ddr0, :pad_ddr0_bsi]
  port :ddr0_ddr0_bso => [:pad_ddr0, :pad_ddr0_sscan_in]
  port :ctu_ddr0_shift_dr => [:pad_ddr0, :ctu_io_sscan_se]
  port :ctu_pads_sscan_update => [:pad_ddr0, :ctu_io_sscan_update]
  port :ctu_global_snap => [:pad_ddr0, :ctu_global_snap]
  port :DRAM01_P_REF_RES => [:pad_ddr0, :dram01_p_ref_res]
  port [:pad_ddr0, :dram01_p_ref_res_out] => :DRAM01_P_REF_RES_out
  port [:pad_ddr0, :dram01_p_ref_res_oe] => :DRAM01_P_REF_RES_oe
  port [:pad_ddr0, :dram01_p_ref_res_invalid] => :DRAM01_P_REF_RES_invalid
  port [:pad_ddr0, :ddr0_ddr1_cbu] => :pad_ddr0_ddr0_ddr1_cbu
  port :ctu_ddr0_shift_dr => [:pad_ddr0, :bscan_shift_dr_in]
  port :DRAM01_N_REF_RES => [:pad_ddr0, :dram01_n_ref_res]
  port [:pad_ddr0, :dram01_n_ref_res_out] => :DRAM01_N_REF_RES_out
  port [:pad_ddr0, :dram01_n_ref_res_oe] => :DRAM01_N_REF_RES_oe
  port [:pad_ddr0, :dram01_n_ref_res_invalid] => :DRAM01_N_REF_RES_invalid
  port [:pad_ddr0, :ddr0_ctu_dll_overflow] => :ddr0_ctu_dll_overflow
  port :ctu_ddr0_update_dr => [:pad_ddr0, :bscan_update_dr_in]
  port :dram0_io_ptr_clk_inv_buf2 => [:pad_ddr0, :dram0_io_ptr_clk_inv]
  port :pad_ddr0_dram_gclk => [:pad_ddr0, :dram_gclk]
  port :dram0_io_write_en_l_buf2 => [:pad_ddr0, :dram0_io_write_en_l]
  port :dram0_io_ras_l_buf2 => [:pad_ddr0, :dram0_io_ras_l]
  port :dram0_io_cke_buf2 => [:pad_ddr0, :dram0_io_cke]
  port [:pad_ddr0, :io_dram0_data_in] => :pad_ddr0_io_dram0_data_in
  port :dram0_io_drive_data_buf2 => [:pad_ddr0, :dram0_io_drive_data]
  port :dram0_io_addr_buf2 => [:pad_ddr0, :dram0_io_addr]
  port [:pad_ddr0, :io_dram0_data_valid] => :io_dram0_data_valid
  port :dram0_io_pad_enable_buf2 => [:pad_ddr0, :dram0_io_pad_enable]
  port [:pad_ddr0, :io_dram0_ecc_in] => :pad_ddr0_io_dram0_ecc_in
  port :dram0_io_data_out_buf2 => [:pad_ddr0, :dram0_io_data_out]
  port :dram0_io_drive_enable_buf2 => [:pad_ddr0, :dram0_io_drive_enable]
  port :dram0_io_channel_disabled_buf2 => [:pad_ddr0, :dram0_io_channel_disabled]
  port :dram_grst_l => [:pad_ddr0, :dram_grst_l]
  port :ctu_ddr0_dram_cken => [:pad_ddr0, :clk_ddr0_cken]
  port :dram0_io_cs_l_buf2 => [:pad_ddr0, :dram0_io_cs_l]
  port :dram0_io_cas_l_buf2 => [:pad_ddr0, :dram0_io_cas_l]
  port :dram0_io_clk_enable_buf2 => [:pad_ddr0, :dram0_io_clk_enable]
  port :dram0_io_bank_buf2 => [:pad_ddr0, :dram0_io_bank]
  port :dram0_io_pad_clk_inv_buf2 => [:pad_ddr0, :dram0_io_pad_clk_inv]
  port [:pad_ddr0, :ddr0_ctu_dll_lock] => :ddr0_ctu_dll_lock
  port [:pad_ddr0, :ddr0_lpf_code] => :pad_ddr0_ddr0_lpf_code

  instance :pad_ddr1, PadDdr1
  port :phase_10ps => [:pad_ddr1, :phase_10ps]
  port [:pad_ddr1, :physical_clock_disagree] => :pad_ddr1_physical_clock_disagree
  port :ctu_dll1_byp_val => [:pad_ddr1, :ddr1_bypass_data]
  port :pad_ddr1_spare_ddr1_pindata => [:pad_ddr1, :spare_ddr1_pindata]
  port :SPARE_DDR1_PIN => [:pad_ddr1, :spare_ddr1_pin_in]
  port [:pad_ddr1, :spare_ddr1_pin_out] => :pad_ddr1_spare_ddr1_pin_out
  port [:pad_ddr1, :spare_ddr1_pin_oe] => :pad_ddr1_spare_ddr1_pin_oe
  port [:pad_ddr1, :spare_ddr1_pin_invalid] => :pad_ddr1_spare_ddr1_pin_invalid
  port :ctu_ddr_testmode_l => [:pad_ddr1, :ddr_testmode_l]
  port :ctu_dll1_byp_l => [:pad_ddr1, :ddr1_dll_bypass_l]
  port :ctu_ddr1_mode_ctl => [:pad_ddr1, :bscan_mode_ctl_in]
  port :SPARE_DDR1_PAD => [:pad_ddr1, :spare_ddr1_pad_in]
  port [:pad_ddr1, :spare_ddr1_pad_out] => :pad_ddr1_spare_ddr1_pad_out
  port [:pad_ddr1, :spare_ddr1_pad_oe] => :pad_ddr1_spare_ddr1_pad_oe
  port [:pad_ddr1, :spare_ddr1_pad_invalid] => :pad_ddr1_spare_ddr1_pad_invalid
  port :pad_ddr1_spare_ddr1_paddata => [:pad_ddr1, :spare_ddr1_paddata]
  port :pscan_select => [:pad_ddr1, :ps_select]
  port :global_shift_enable => [:pad_ddr1, :ddr_se]
  port [:pad_ddr1, :ddr_so] => :pddr1_pjbusl_so
  port :pdbg_pddr1_so => [:pad_ddr1, :ddr_si]
  port :ctu_ddr1_hiz_l => [:pad_ddr1, :bscan_hiz_l_in]
  port :io_test_mode => [:pad_ddr1, :test_mode]
  port :pad_ddr1_serial_in => [:pad_ddr1, :serial_in]
  port :pad_ddr1_afo => [:pad_ddr1, :afo]
  port :global_scan_bypass_en => [:pad_ddr1, :bypass_enable]
  port [:pad_ddr1, :serial_out] => :pad_ddr1_serial_out
  port [:pad_ddr1, :afi] => :pad_ddr1_afi
  port [:pad_ddr1, :pad_ddr1_bso] => :ddr1_jbusl_bso
  port :dram_arst_l => [:pad_ddr1, :dram_arst_l]
  port :dram_gdbginit_l => [:pad_ddr1, :dram_gdbginit_l]
  port :ddr0_ddr1_cbu => [:pad_ddr1, :ddr0_ddr1_cbu]
  port :dram1_io_ptr_clk_inv_buf2 => [:pad_ddr1, :dram1_io_ptr_clk_inv]
  port :dram1_io_bank_buf2 => [:pad_ddr1, :dram1_io_bank]
  port :DRAM1_DQ => [:pad_ddr1, :dram1_dq_in]
  port [:pad_ddr1, :dram1_dq_out] => :pad_ddr1_dram1_dq_out
  port [:pad_ddr1, :dram1_dq_oe] => :pad_ddr1_dram1_dq_oe
  port [:pad_ddr1, :dram1_dq_invalid] => :pad_ddr1_dram1_dq_invalid
  port :pad_ddr1_dram_gclk => [:pad_ddr1, :dram_gclk]
  port :ctu_ddr1_dram_cken => [:pad_ddr1, :clk_ddr1_cken]
  port :DRAM1_CB => [:pad_ddr1, :dram1_cb_in]
  port [:pad_ddr1, :dram1_cb_out] => :pad_ddr1_dram1_cb_out
  port [:pad_ddr1, :dram1_cb_oe] => :pad_ddr1_dram1_cb_oe
  port [:pad_ddr1, :dram1_cb_invalid] => :pad_ddr1_dram1_cb_invalid
  port :DRAM1_CK_P => [:pad_ddr1, :dram1_ck_p_in]
  port [:pad_ddr1, :dram1_ck_p_out] => :pad_ddr1_dram1_ck_p_out
  port [:pad_ddr1, :dram1_ck_p_oe] => :pad_ddr1_dram1_ck_p_oe
  port [:pad_ddr1, :dram1_ck_p_invalid] => :pad_ddr1_dram1_ck_p_invalid
  port :ddr0_ddr1_cbd => [:pad_ddr1, :ddr0_ddr1_cbd]
  port :dram_grst_l => [:pad_ddr1, :dram_grst_l]
  port :DRAM1_BA => [:pad_ddr1, :dram1_ba_in]
  port [:pad_ddr1, :dram1_ba_out] => :pad_ddr1_dram1_ba_out
  port [:pad_ddr1, :dram1_ba_oe] => :pad_ddr1_dram1_ba_oe
  port [:pad_ddr1, :dram1_ba_invalid] => :pad_ddr1_dram1_ba_invalid
  port :DRAM1_CAS_L => [:pad_ddr1, :dram1_cas_l_in]
  port [:pad_ddr1, :dram1_cas_l_out] => :DRAM1_CAS_L_out
  port [:pad_ddr1, :dram1_cas_l_oe] => :DRAM1_CAS_L_oe
  port [:pad_ddr1, :dram1_cas_l_invalid] => :DRAM1_CAS_L_invalid
  port :DRAM1_RAS_L => [:pad_ddr1, :dram1_ras_l_in]
  port [:pad_ddr1, :dram1_ras_l_out] => :DRAM1_RAS_L_out
  port [:pad_ddr1, :dram1_ras_l_oe] => :DRAM1_RAS_L_oe
  port [:pad_ddr1, :dram1_ras_l_invalid] => :DRAM1_RAS_L_invalid
  port :DRAM1_CKE => [:pad_ddr1, :dram1_cke_in]
  port [:pad_ddr1, :dram1_cke_out] => :DRAM1_CKE_out
  port [:pad_ddr1, :dram1_cke_oe] => :DRAM1_CKE_oe
  port [:pad_ddr1, :dram1_cke_invalid] => :DRAM1_CKE_invalid
  port :VDDL18 => [:pad_ddr1, :vdd18]
  port :ctu_ddr1_dll_delayctr => [:pad_ddr1, :ctu_ddr1_dll_delayctr]
  port :ctu_ddr1_clock_dr => [:pad_ddr1, :bscan_clock_dr_in]
  port :ctu_ddr1_iodll_rst_l => [:pad_ddr1, :ctu_ddr1_iodll_rst_l]
  port :dram1_io_pad_enable_buf2 => [:pad_ddr1, :dram1_io_pad_enable]
  port :ctu_ddr1_bso => [:pad_ddr1, :pad_ddr1_bsi]
  port [:pad_ddr1, :ddr1_ctu_dll_lock] => :ddr1_ctu_dll_lock
  port :dram_adbginit_l => [:pad_ddr1, :dram_adbginit_l]
  port :DRAM1_DQS => [:pad_ddr1, :dram1_dqs_in]
  port [:pad_ddr1, :dram1_dqs_out] => :pad_ddr1_dram1_dqs_out
  port [:pad_ddr1, :dram1_dqs_oe] => :pad_ddr1_dram1_dqs_oe
  port [:pad_ddr1, :dram1_dqs_invalid] => :pad_ddr1_dram1_dqs_invalid
  port [:pad_ddr1, :dram1_dqs_delay_src] => :pad_ddr1_dram1_dqs_delay_src
  port :DRAM1_DQS_delayed => [:pad_ddr1, :dram1_dqs_delayed]
  port :DRAM1_ADDR => [:pad_ddr1, :dram1_addr_in]
  port [:pad_ddr1, :dram1_addr_out] => :pad_ddr1_dram1_addr_out
  port [:pad_ddr1, :dram1_addr_oe] => :pad_ddr1_dram1_addr_oe
  port [:pad_ddr1, :dram1_addr_invalid] => :pad_ddr1_dram1_addr_invalid
  port :DRAM1_WE_L => [:pad_ddr1, :dram1_we_l_in]
  port [:pad_ddr1, :dram1_we_l_out] => :DRAM1_WE_L_out
  port [:pad_ddr1, :dram1_we_l_oe] => :DRAM1_WE_L_oe
  port [:pad_ddr1, :dram1_we_l_invalid] => :DRAM1_WE_L_invalid
  port :DRAM1_CK_N => [:pad_ddr1, :dram1_ck_n_in]
  port [:pad_ddr1, :dram1_ck_n_out] => :pad_ddr1_dram1_ck_n_out
  port [:pad_ddr1, :dram1_ck_n_oe] => :pad_ddr1_dram1_ck_n_oe
  port [:pad_ddr1, :dram1_ck_n_invalid] => :pad_ddr1_dram1_ck_n_invalid
  port :dram1_io_cs_l_buf2 => [:pad_ddr1, :dram1_io_cs_l]
  port :ctu_ddr1_shift_dr => [:pad_ddr1, :bscan_shift_dr_in]
  port :dram1_io_write_en_l_buf2 => [:pad_ddr1, :dram1_io_write_en_l]
  port :ctu_ddr1_update_dr => [:pad_ddr1, :bscan_update_dr_in]
  port :dram1_io_drive_enable_buf2 => [:pad_ddr1, :dram1_io_drive_enable]
  port [:pad_ddr1, :ddr1_ctu_dll_overflow] => :ddr1_ctu_dll_overflow
  port :dram1_io_cas_l_buf2 => [:pad_ddr1, :dram1_io_cas_l]
  port :dram1_io_ras_l_buf2 => [:pad_ddr1, :dram1_io_ras_l]
  port :dram1_io_clk_enable_buf2 => [:pad_ddr1, :dram1_io_clk_enable]
  port [:pad_ddr1, :io_dram1_data_valid] => :io_dram1_data_valid
  port :dram1_io_addr_buf2 => [:pad_ddr1, :dram1_io_addr]
  port [:pad_ddr1, :io_dram1_data_in] => :pad_ddr1_io_dram1_data_in
  port :dram1_io_channel_disabled_buf2 => [:pad_ddr1, :dram1_io_channel_disabled]
  port [:pad_ddr1, :io_dram1_ecc_in] => :pad_ddr1_io_dram1_ecc_in
  port :dram1_io_drive_data_buf2 => [:pad_ddr1, :dram1_io_drive_data]
  port :dram1_io_data_out_buf2 => [:pad_ddr1, :dram1_io_data_out]
  port :dram1_io_cke_buf2 => [:pad_ddr1, :dram1_io_cke]
  port :dram1_io_pad_clk_inv_buf2 => [:pad_ddr1, :dram1_io_pad_clk_inv]
  port :DRAM1_CS_L => [:pad_ddr1, :dram1_cs_l_in]
  port [:pad_ddr1, :dram1_cs_l_out] => :pad_ddr1_dram1_cs_l_out
  port [:pad_ddr1, :dram1_cs_l_oe] => :pad_ddr1_dram1_cs_l_oe
  port [:pad_ddr1, :dram1_cs_l_invalid] => :pad_ddr1_dram1_cs_l_invalid
  port [:pad_ddr1, :ddr1_lpf_code] => :pad_ddr1_ddr1_lpf_code

  instance :pad_ddr2, PadDdr2
  port :phase_10ps => [:pad_ddr2, :phase_10ps]
  port [:pad_ddr2, :physical_clock_disagree] => :pad_ddr2_physical_clock_disagree
  port :ctu_dll2_byp_l => [:pad_ddr2, :ddr2_dll_bypass_l]
  port :ctu_dll2_byp_val => [:pad_ddr2, :ddr2_bypass_data]
  port :ctu_ddr2_dram_cken => [:pad_ddr2, :clk_ddr2_cken]
  port :SPARE_DDR2_PIN => [:pad_ddr2, :spare_ddr2_pin_in]
  port [:pad_ddr2, :spare_ddr2_pin_out] => :pad_ddr2_spare_ddr2_pin_out
  port [:pad_ddr2, :spare_ddr2_pin_oe] => :pad_ddr2_spare_ddr2_pin_oe
  port [:pad_ddr2, :spare_ddr2_pin_invalid] => :pad_ddr2_spare_ddr2_pin_invalid
  port :ctu_ddr2_mode_ctl => [:pad_ddr2, :bscan_mode_ctl_in]
  port :SPARE_DDR2_PAD => [:pad_ddr2, :spare_ddr2_pad_in]
  port [:pad_ddr2, :spare_ddr2_pad_out] => :pad_ddr2_spare_ddr2_pad_out
  port [:pad_ddr2, :spare_ddr2_pad_oe] => :pad_ddr2_spare_ddr2_pad_oe
  port [:pad_ddr2, :spare_ddr2_pad_invalid] => :pad_ddr2_spare_ddr2_pad_invalid
  port :ctu_ddr2_hiz_l => [:pad_ddr2, :bscan_hiz_l_in]
  port :pmisc_pddr2_so => [:pad_ddr2, :ddr_si]
  port :ctu_ddr2_clock_dr => [:pad_ddr2, :tck]
  port [:pad_ddr2, :pad_ddr2_sscan_out] => :ddr2_misc_sscan_out
  port :dram2_io_bank_buf2 => [:pad_ddr2, :dram2_io_bank]
  port :DRAM2_DQ => [:pad_ddr2, :dram2_dq_in]
  port [:pad_ddr2, :dram2_dq_out] => :pad_ddr2_dram2_dq_out
  port [:pad_ddr2, :dram2_dq_oe] => :pad_ddr2_dram2_dq_oe
  port [:pad_ddr2, :dram2_dq_invalid] => :pad_ddr2_dram2_dq_invalid
  port :DRAM2_CB => [:pad_ddr2, :dram2_cb_in]
  port [:pad_ddr2, :dram2_cb_out] => :pad_ddr2_dram2_cb_out
  port [:pad_ddr2, :dram2_cb_oe] => :pad_ddr2_dram2_cb_oe
  port [:pad_ddr2, :dram2_cb_invalid] => :pad_ddr2_dram2_cb_invalid
  port :DRAM2_BA => [:pad_ddr2, :dram2_ba_in]
  port [:pad_ddr2, :dram2_ba_out] => :pad_ddr2_dram2_ba_out
  port [:pad_ddr2, :dram2_ba_oe] => :pad_ddr2_dram2_ba_oe
  port [:pad_ddr2, :dram2_ba_invalid] => :pad_ddr2_dram2_ba_invalid
  port :DRAM2_CAS_L => [:pad_ddr2, :dram2_cas_l_in]
  port [:pad_ddr2, :dram2_cas_l_out] => :DRAM2_CAS_L_out
  port [:pad_ddr2, :dram2_cas_l_oe] => :DRAM2_CAS_L_oe
  port [:pad_ddr2, :dram2_cas_l_invalid] => :DRAM2_CAS_L_invalid
  port :DRAM2_RAS_L => [:pad_ddr2, :dram2_ras_l_in]
  port [:pad_ddr2, :dram2_ras_l_out] => :DRAM2_RAS_L_out
  port [:pad_ddr2, :dram2_ras_l_oe] => :DRAM2_RAS_L_oe
  port [:pad_ddr2, :dram2_ras_l_invalid] => :DRAM2_RAS_L_invalid
  port :DRAM2_CKE => [:pad_ddr2, :dram2_cke_in]
  port [:pad_ddr2, :dram2_cke_out] => :DRAM2_CKE_out
  port [:pad_ddr2, :dram2_cke_oe] => :DRAM2_CKE_oe
  port [:pad_ddr2, :dram2_cke_invalid] => :DRAM2_CKE_invalid
  port :ddr2_ddr2_bso => [:pad_ddr2, :pad_ddr2_sscan_in]
  port :ctu_ddr_testmode_l => [:pad_ddr2, :ddr_testmode_l]
  port :ctu_ddr2_dll_delayctr => [:pad_ddr2, :ctu_ddr2_dll_delayctr]
  port :dram2_io_cs_l_buf2 => [:pad_ddr2, :dram2_io_cs_l]
  port :pad_ddr2_afo => [:pad_ddr2, :afo]
  port :global_scan_bypass_en => [:pad_ddr2, :bypass_enable]
  port [:pad_ddr2, :serial_out] => :pad_ddr2_serial_out
  port [:pad_ddr2, :afi] => :pad_ddr2_afi
  port :VDDR18 => [:pad_ddr2, :vdd18]
  port [:pad_ddr2, :ddr2_ctu_dll_overflow] => :ddr2_ctu_dll_overflow
  port :ddr3_ddr2_bso => [:pad_ddr2, :pad_ddr2_bsi]
  port :dram_arst_l => [:pad_ddr2, :dram_arst_l]
  port :dram_grst_l => [:pad_ddr2, :dram_grst_l]
  port :pad_ddr2_dram_gclk => [:pad_ddr2, :dram_gclk]
  port :DRAM2_CK_P => [:pad_ddr2, :dram2_ck_p_in]
  port [:pad_ddr2, :dram2_ck_p_out] => :pad_ddr2_dram2_ck_p_out
  port [:pad_ddr2, :dram2_ck_p_oe] => :pad_ddr2_dram2_ck_p_oe
  port [:pad_ddr2, :dram2_ck_p_invalid] => :pad_ddr2_dram2_ck_p_invalid
  port :ctu_global_snap => [:pad_ddr2, :ctu_global_snap]
  port :dram_gdbginit_l => [:pad_ddr2, :dram_gdbginit_l]
  port :ctu_ddr2_iodll_rst_l => [:pad_ddr2, :ctu_ddr2_iodll_rst_l]
  port :io_test_mode => [:pad_ddr2, :test_mode]
  port :ctu_ddr2_clock_dr => [:pad_ddr2, :bscan_clock_dr_in]
  port :pad_ddr2_serial_in => [:pad_ddr2, :serial_in]
  port :dram2_io_ptr_clk_inv_buf2 => [:pad_ddr2, :dram2_io_ptr_clk_inv]
  port :ctu_pads_sscan_update => [:pad_ddr2, :ctu_io_sscan_update]
  port :ctu_ddr2_shift_dr => [:pad_ddr2, :ctu_io_sscan_se]
  port :pad_ddr2_spare_ddr2_paddata => [:pad_ddr2, :spare_ddr2_paddata]
  port :DRAM23_P_REF_RES => [:pad_ddr2, :dram23_p_ref_res]
  port [:pad_ddr2, :dram23_p_ref_res_out] => :DRAM23_P_REF_RES_out
  port [:pad_ddr2, :dram23_p_ref_res_oe] => :DRAM23_P_REF_RES_oe
  port [:pad_ddr2, :dram23_p_ref_res_invalid] => :DRAM23_P_REF_RES_invalid
  port [:pad_ddr2, :ddr2_ddr3_cbd] => :pad_ddr2_ddr2_ddr3_cbd
  port [:pad_ddr2, :ddr_so] => :pddr2_rsc22_so
  port :pscan_select => [:pad_ddr2, :ps_select]
  port :DRAM23_N_REF_RES => [:pad_ddr2, :dram23_n_ref_res]
  port [:pad_ddr2, :dram23_n_ref_res_out] => :DRAM23_N_REF_RES_out
  port [:pad_ddr2, :dram23_n_ref_res_oe] => :DRAM23_N_REF_RES_oe
  port [:pad_ddr2, :dram23_n_ref_res_invalid] => :DRAM23_N_REF_RES_invalid
  port :DRAM2_DQS => [:pad_ddr2, :dram2_dqs_in]
  port [:pad_ddr2, :dram2_dqs_out] => :pad_ddr2_dram2_dqs_out
  port [:pad_ddr2, :dram2_dqs_oe] => :pad_ddr2_dram2_dqs_oe
  port [:pad_ddr2, :dram2_dqs_invalid] => :pad_ddr2_dram2_dqs_invalid
  port [:pad_ddr2, :dram2_dqs_delay_src] => :pad_ddr2_dram2_dqs_delay_src
  port :DRAM2_DQS_delayed => [:pad_ddr2, :dram2_dqs_delayed]
  port [:pad_ddr2, :pad_ddr2_bso] => :ddr2_ddr2_bso
  port :global_shift_enable => [:pad_ddr2, :ddr_se]
  port :DRAM2_ADDR => [:pad_ddr2, :dram2_addr_in]
  port [:pad_ddr2, :dram2_addr_out] => :pad_ddr2_dram2_addr_out
  port [:pad_ddr2, :dram2_addr_oe] => :pad_ddr2_dram2_addr_oe
  port [:pad_ddr2, :dram2_addr_invalid] => :pad_ddr2_dram2_addr_invalid
  port :DRAM2_WE_L => [:pad_ddr2, :dram2_we_l_in]
  port [:pad_ddr2, :dram2_we_l_out] => :DRAM2_WE_L_out
  port [:pad_ddr2, :dram2_we_l_oe] => :DRAM2_WE_L_oe
  port [:pad_ddr2, :dram2_we_l_invalid] => :DRAM2_WE_L_invalid
  port :DRAM2_CK_N => [:pad_ddr2, :dram2_ck_n_in]
  port [:pad_ddr2, :dram2_ck_n_out] => :pad_ddr2_dram2_ck_n_out
  port [:pad_ddr2, :dram2_ck_n_oe] => :pad_ddr2_dram2_ck_n_oe
  port [:pad_ddr2, :dram2_ck_n_invalid] => :pad_ddr2_dram2_ck_n_invalid
  port :dram_adbginit_l => [:pad_ddr2, :dram_adbginit_l]
  port [:pad_ddr2, :ddr2_ddr3_cbu] => :pad_ddr2_ddr2_ddr3_cbu
  port :ctu_ddr2_shift_dr => [:pad_ddr2, :bscan_shift_dr_in]
  port [:pad_ddr2, :ddr2_ctu_dll_lock] => :ddr2_ctu_dll_lock
  port :dram2_io_pad_enable_buf2 => [:pad_ddr2, :dram2_io_pad_enable]
  port :ctu_ddr2_update_dr => [:pad_ddr2, :bscan_update_dr_in]
  port :dram2_io_drive_enable_buf2 => [:pad_ddr2, :dram2_io_drive_enable]
  port :dram2_io_write_en_l_buf2 => [:pad_ddr2, :dram2_io_write_en_l]
  port :dram2_io_cas_l_buf2 => [:pad_ddr2, :dram2_io_cas_l]
  port :dram2_io_ras_l_buf2 => [:pad_ddr2, :dram2_io_ras_l]
  port :dram2_io_clk_enable_buf2 => [:pad_ddr2, :dram2_io_clk_enable]
  port [:pad_ddr2, :io_dram2_data_valid] => :io_dram2_data_valid
  port :dram2_io_addr_buf2 => [:pad_ddr2, :dram2_io_addr]
  port [:pad_ddr2, :io_dram2_data_in] => :pad_ddr2_io_dram2_data_in
  port :dram2_io_channel_disabled_buf2 => [:pad_ddr2, :dram2_io_channel_disabled]
  port [:pad_ddr2, :io_dram2_ecc_in] => :pad_ddr2_io_dram2_ecc_in
  port :dram2_io_drive_data_buf2 => [:pad_ddr2, :dram2_io_drive_data]
  port :dram2_io_data_out_buf2 => [:pad_ddr2, :dram2_io_data_out]
  port :dram2_io_cke_buf2 => [:pad_ddr2, :dram2_io_cke]
  port :dram2_io_pad_clk_inv_buf2 => [:pad_ddr2, :dram2_io_pad_clk_inv]
  port :DRAM2_CS_L => [:pad_ddr2, :dram2_cs_l_in]
  port [:pad_ddr2, :dram2_cs_l_out] => :pad_ddr2_dram2_cs_l_out
  port [:pad_ddr2, :dram2_cs_l_oe] => :pad_ddr2_dram2_cs_l_oe
  port [:pad_ddr2, :dram2_cs_l_invalid] => :pad_ddr2_dram2_cs_l_invalid
  port :pad_ddr2_spare_ddr2_pindata => [:pad_ddr2, :spare_ddr2_pindata]
  port [:pad_ddr2, :ddr2_lpf_code] => :pad_ddr2_ddr2_lpf_code

  instance :pad_ddr3, PadDdr3
  port :phase_10ps => [:pad_ddr3, :phase_10ps]
  port [:pad_ddr3, :physical_clock_disagree] => :pad_ddr3_physical_clock_disagree
  port :pscan_select => [:pad_ddr3, :ps_select]
  port :ctu_ddr3_mode_ctl => [:pad_ddr3, :bscan_mode_ctl_in]
  port :SPARE_DDR3_PAD => [:pad_ddr3, :spare_ddr3_pad_in]
  port [:pad_ddr3, :spare_ddr3_pad_out] => :pad_ddr3_spare_ddr3_pad_out
  port [:pad_ddr3, :spare_ddr3_pad_oe] => :pad_ddr3_spare_ddr3_pad_oe
  port [:pad_ddr3, :spare_ddr3_pad_invalid] => :pad_ddr3_spare_ddr3_pad_invalid
  port :pad_ddr3_spare_ddr3_paddata => [:pad_ddr3, :spare_ddr3_paddata]
  port :ctu_ddr_testmode_l => [:pad_ddr3, :ddr_testmode_l]
  port :ctu_ddr3_clock_dr => [:pad_ddr3, :bscan_clock_dr_in]
  port :ctu_dll3_byp_val => [:pad_ddr3, :ddr3_bypass_data]
  port :ctu_dll3_byp_l => [:pad_ddr3, :ddr3_dll_bypass_l]
  port :pad_ddr3_spare_ddr3_pindata => [:pad_ddr3, :spare_ddr3_pindata]
  port :SPARE_DDR3_PIN => [:pad_ddr3, :spare_ddr3_pin_in]
  port [:pad_ddr3, :spare_ddr3_pin_out] => :pad_ddr3_spare_ddr3_pin_out
  port [:pad_ddr3, :spare_ddr3_pin_oe] => :pad_ddr3_spare_ddr3_pin_oe
  port [:pad_ddr3, :spare_ddr3_pin_invalid] => :pad_ddr3_spare_ddr3_pin_invalid
  port [:pad_ddr3, :pad_ddr3_bso] => :ddr3_ddr2_bso
  port :dram_adbginit_l => [:pad_ddr3, :dram_adbginit_l]
  port :pad_ddr3_dram_gclk => [:pad_ddr3, :dram_gclk]
  port :ddr2_ddr3_cbd => [:pad_ddr3, :ddr2_ddr3_cbd]
  port :DRAM3_DQ => [:pad_ddr3, :dram3_dq_in]
  port [:pad_ddr3, :dram3_dq_out] => :pad_ddr3_dram3_dq_out
  port [:pad_ddr3, :dram3_dq_oe] => :pad_ddr3_dram3_dq_oe
  port [:pad_ddr3, :dram3_dq_invalid] => :pad_ddr3_dram3_dq_invalid
  port :ctu_ddr3_dram_cken => [:pad_ddr3, :clk_ddr3_cken]
  port :DRAM3_CB => [:pad_ddr3, :dram3_cb_in]
  port [:pad_ddr3, :dram3_cb_out] => :pad_ddr3_dram3_cb_out
  port [:pad_ddr3, :dram3_cb_oe] => :pad_ddr3_dram3_cb_oe
  port [:pad_ddr3, :dram3_cb_invalid] => :pad_ddr3_dram3_cb_invalid
  port :DRAM3_CK_P => [:pad_ddr3, :dram3_ck_p_in]
  port [:pad_ddr3, :dram3_ck_p_out] => :pad_ddr3_dram3_ck_p_out
  port [:pad_ddr3, :dram3_ck_p_oe] => :pad_ddr3_dram3_ck_p_oe
  port [:pad_ddr3, :dram3_ck_p_invalid] => :pad_ddr3_dram3_ck_p_invalid
  port :dram_arst_l => [:pad_ddr3, :dram_arst_l]
  port :dram_gdbginit_l => [:pad_ddr3, :dram_gdbginit_l]
  port :DRAM3_BA => [:pad_ddr3, :dram3_ba_in]
  port [:pad_ddr3, :dram3_ba_out] => :pad_ddr3_dram3_ba_out
  port [:pad_ddr3, :dram3_ba_oe] => :pad_ddr3_dram3_ba_oe
  port [:pad_ddr3, :dram3_ba_invalid] => :pad_ddr3_dram3_ba_invalid
  port :DRAM3_CAS_L => [:pad_ddr3, :dram3_cas_l_in]
  port [:pad_ddr3, :dram3_cas_l_out] => :DRAM3_CAS_L_out
  port [:pad_ddr3, :dram3_cas_l_oe] => :DRAM3_CAS_L_oe
  port [:pad_ddr3, :dram3_cas_l_invalid] => :DRAM3_CAS_L_invalid
  port :DRAM3_RAS_L => [:pad_ddr3, :dram3_ras_l_in]
  port [:pad_ddr3, :dram3_ras_l_out] => :DRAM3_RAS_L_out
  port [:pad_ddr3, :dram3_ras_l_oe] => :DRAM3_RAS_L_oe
  port [:pad_ddr3, :dram3_ras_l_invalid] => :DRAM3_RAS_L_invalid
  port :DRAM3_CKE => [:pad_ddr3, :dram3_cke_in]
  port [:pad_ddr3, :dram3_cke_out] => :DRAM3_CKE_out
  port [:pad_ddr3, :dram3_cke_oe] => :DRAM3_CKE_oe
  port [:pad_ddr3, :dram3_cke_invalid] => :DRAM3_CKE_invalid
  port :ctu_ddr3_dll_delayctr => [:pad_ddr3, :ctu_ddr3_dll_delayctr]
  port :dram3_io_bank_buf2 => [:pad_ddr3, :dram3_io_bank]
  port :ctu_ddr3_hiz_l => [:pad_ddr3, :bscan_hiz_l_in]
  port [:pad_ddr3, :serial_out] => :pad_ddr3_serial_out
  port [:pad_ddr3, :ddr_so] => :pddr3_pjbusr_so
  port :dram3_io_pad_enable_buf2 => [:pad_ddr3, :dram3_io_pad_enable]
  port :VDDR18 => [:pad_ddr3, :vdd18]
  port :ctu_ddr3_iodll_rst_l => [:pad_ddr3, :ctu_ddr3_iodll_rst_l]
  port :dram3_io_ptr_clk_inv_buf2 => [:pad_ddr3, :dram3_io_ptr_clk_inv]
  port [:pad_ddr3, :afi] => :pad_ddr3_afi
  port :global_scan_bypass_en => [:pad_ddr3, :bypass_enable]
  port :pad_ddr3_serial_in => [:pad_ddr3, :serial_in]
  port :jbusr_ddr3_sscan_out => [:pad_ddr3, :pad_ddr3_bsi]
  port :io_test_mode => [:pad_ddr3, :test_mode]
  port [:pad_ddr3, :ddr3_ctu_dll_lock] => :ddr3_ctu_dll_lock
  port :pad_ddr3_ddr_si => [:pad_ddr3, :ddr_si]
  port :dram_grst_l => [:pad_ddr3, :dram_grst_l]
  port :global_shift_enable => [:pad_ddr3, :ddr_se]
  port :DRAM3_DQS => [:pad_ddr3, :dram3_dqs_in]
  port [:pad_ddr3, :dram3_dqs_out] => :pad_ddr3_dram3_dqs_out
  port [:pad_ddr3, :dram3_dqs_oe] => :pad_ddr3_dram3_dqs_oe
  port [:pad_ddr3, :dram3_dqs_invalid] => :pad_ddr3_dram3_dqs_invalid
  port [:pad_ddr3, :dram3_dqs_delay_src] => :pad_ddr3_dram3_dqs_delay_src
  port :DRAM3_DQS_delayed => [:pad_ddr3, :dram3_dqs_delayed]
  port :DRAM3_ADDR => [:pad_ddr3, :dram3_addr_in]
  port [:pad_ddr3, :dram3_addr_out] => :pad_ddr3_dram3_addr_out
  port [:pad_ddr3, :dram3_addr_oe] => :pad_ddr3_dram3_addr_oe
  port [:pad_ddr3, :dram3_addr_invalid] => :pad_ddr3_dram3_addr_invalid
  port :DRAM3_WE_L => [:pad_ddr3, :dram3_we_l_in]
  port [:pad_ddr3, :dram3_we_l_out] => :DRAM3_WE_L_out
  port [:pad_ddr3, :dram3_we_l_oe] => :DRAM3_WE_L_oe
  port [:pad_ddr3, :dram3_we_l_invalid] => :DRAM3_WE_L_invalid
  port :DRAM3_CK_N => [:pad_ddr3, :dram3_ck_n_in]
  port [:pad_ddr3, :dram3_ck_n_out] => :pad_ddr3_dram3_ck_n_out
  port [:pad_ddr3, :dram3_ck_n_oe] => :pad_ddr3_dram3_ck_n_oe
  port [:pad_ddr3, :dram3_ck_n_invalid] => :pad_ddr3_dram3_ck_n_invalid
  port :dram3_io_cs_l_buf2 => [:pad_ddr3, :dram3_io_cs_l]
  port :pad_ddr3_afo => [:pad_ddr3, :afo]
  port :ctu_ddr3_shift_dr => [:pad_ddr3, :bscan_shift_dr_in]
  port :dram3_io_write_en_l_buf2 => [:pad_ddr3, :dram3_io_write_en_l]
  port :ctu_ddr3_update_dr => [:pad_ddr3, :bscan_update_dr_in]
  port :dram3_io_drive_enable_buf2 => [:pad_ddr3, :dram3_io_drive_enable]
  port [:pad_ddr3, :ddr3_ctu_dll_overflow] => :ddr3_ctu_dll_overflow
  port :dram3_io_cas_l_buf2 => [:pad_ddr3, :dram3_io_cas_l]
  port :dram3_io_ras_l_buf2 => [:pad_ddr3, :dram3_io_ras_l]
  port :dram3_io_clk_enable_buf2 => [:pad_ddr3, :dram3_io_clk_enable]
  port [:pad_ddr3, :io_dram3_data_valid] => :io_dram3_data_valid
  port :dram3_io_addr_buf2 => [:pad_ddr3, :dram3_io_addr]
  port [:pad_ddr3, :io_dram3_data_in] => :pad_ddr3_io_dram3_data_in
  port :ddr2_ddr3_cbu => [:pad_ddr3, :ddr2_ddr3_cbu]
  port :dram3_io_channel_disabled_buf2 => [:pad_ddr3, :dram3_io_channel_disabled]
  port [:pad_ddr3, :io_dram3_ecc_in] => :pad_ddr3_io_dram3_ecc_in
  port :dram3_io_drive_data_buf2 => [:pad_ddr3, :dram3_io_drive_data]
  port :dram3_io_data_out_buf2 => [:pad_ddr3, :dram3_io_data_out]
  port :dram3_io_cke_buf2 => [:pad_ddr3, :dram3_io_cke]
  port :dram3_io_pad_clk_inv_buf2 => [:pad_ddr3, :dram3_io_pad_clk_inv]
  port :DRAM3_CS_L => [:pad_ddr3, :dram3_cs_l_in]
  port [:pad_ddr3, :dram3_cs_l_out] => :pad_ddr3_dram3_cs_l_out
  port [:pad_ddr3, :dram3_cs_l_oe] => :pad_ddr3_dram3_cs_l_oe
  port [:pad_ddr3, :dram3_cs_l_invalid] => :pad_ddr3_dram3_cs_l_invalid
  port [:pad_ddr3, :ddr3_lpf_code] => :pad_ddr3_ddr3_lpf_code

  instance :pad_efc, PadEfc
  port :VPP => [:pad_efc, :vpp]
  port :VDDCO => [:pad_efc, :vddo]

  instance :pad_jbusr, PadJbusr
  port :phase_10ps => [:pad_jbusr, :phase_10ps]
  port [:pad_jbusr, :physical_clock_disagree] => :pad_jbusr_physical_clock_disagree
  port :ctu_jbusr_clock_dr => [:pad_jbusr, :bscan_clock_dr_in]
  port :JBUS_N_REF_RES => [:pad_jbusr, :jbus_n_ref_res]
  port [:pad_jbusr, :jbus_n_ref_res_out] => :JBUS_N_REF_RES_out
  port [:pad_jbusr, :jbus_n_ref_res_oe] => :JBUS_N_REF_RES_oe
  port [:pad_jbusr, :jbus_n_ref_res_invalid] => :JBUS_N_REF_RES_invalid
  port :pad_jbusr_jbi_io_j_ad => [:pad_jbusr, :jbi_io_j_ad]
  port :J_ADP => [:pad_jbusr, :j_adp_in]
  port [:pad_jbusr, :j_adp_out] => :pad_jbusr_j_adp_out
  port [:pad_jbusr, :j_adp_oe] => :pad_jbusr_j_adp_oe
  port [:pad_jbusr, :j_adp_invalid] => :pad_jbusr_j_adp_invalid
  port :J_REQ1_OUT_L_in => [:pad_jbusr, :j_req1_out_l_in]
  port [:pad_jbusr, :j_req1_out_l_out] => :J_REQ1_OUT_L_out
  port [:pad_jbusr, :j_req1_out_l_oe] => :J_REQ1_OUT_L_oe
  port [:pad_jbusr, :j_req1_out_l_invalid] => :J_REQ1_OUT_L_invalid
  port :J_PACK5 => [:pad_jbusr, :j_pack5]
  port [:pad_jbusr, :j_pack5_out] => :pad_jbusr_j_pack5_out
  port [:pad_jbusr, :j_pack5_oe] => :pad_jbusr_j_pack5_oe
  port [:pad_jbusr, :j_pack5_invalid] => :pad_jbusr_j_pack5_invalid
  port :J_PACK4 => [:pad_jbusr, :j_pack4]
  port [:pad_jbusr, :j_pack4_out] => :pad_jbusr_j_pack4_out
  port [:pad_jbusr, :j_pack4_oe] => :pad_jbusr_j_pack4_oe
  port [:pad_jbusr, :j_pack4_invalid] => :pad_jbusr_j_pack4_invalid
  port :J_PACK1_in => [:pad_jbusr, :j_pack1_in]
  port [:pad_jbusr, :j_pack1_out] => :pad_jbusr_j_pack1_out
  port [:pad_jbusr, :j_pack1_oe] => :pad_jbusr_j_pack1_oe
  port [:pad_jbusr, :j_pack1_invalid] => :pad_jbusr_j_pack1_invalid
  port :J_PACK0_in => [:pad_jbusr, :j_pack0_in]
  port [:pad_jbusr, :j_pack0_out] => :pad_jbusr_j_pack0_out
  port [:pad_jbusr, :j_pack0_oe] => :pad_jbusr_j_pack0_oe
  port [:pad_jbusr, :j_pack0_invalid] => :pad_jbusr_j_pack0_invalid
  port :J_REQ4_IN_L => [:pad_jbusr, :j_req4_in_l]
  port [:pad_jbusr, :j_req4_in_l_out] => :J_REQ4_IN_L_out
  port [:pad_jbusr, :j_req4_in_l_oe] => :J_REQ4_IN_L_oe
  port [:pad_jbusr, :j_req4_in_l_invalid] => :J_REQ4_IN_L_invalid
  port :DTL_R_VREF => [:pad_jbusr, :dtl_r_vref_in]
  port [:pad_jbusr, :dtl_r_vref_out] => :DTL_R_VREF_out
  port [:pad_jbusr, :dtl_r_vref_oe] => :DTL_R_VREF_oe
  port [:pad_jbusr, :dtl_r_vref_invalid] => :DTL_R_VREF_invalid
  port :JBUS_P_REF_RES => [:pad_jbusr, :jbus_p_ref_res]
  port [:pad_jbusr, :jbus_p_ref_res_out] => :JBUS_P_REF_RES_out
  port [:pad_jbusr, :jbus_p_ref_res_oe] => :JBUS_P_REF_RES_oe
  port [:pad_jbusr, :jbus_p_ref_res_invalid] => :JBUS_P_REF_RES_invalid
  port :jbi_io_j_req0_out_en => [:pad_jbusr, :jbi_io_j_req1_out_en]
  port :J_ADTYPE => [:pad_jbusr, :j_adtype_in]
  port [:pad_jbusr, :j_adtype_out] => :pad_jbusr_j_adtype_out
  port [:pad_jbusr, :j_adtype_oe] => :pad_jbusr_j_adtype_oe
  port [:pad_jbusr, :j_adtype_invalid] => :pad_jbusr_j_adtype_invalid
  port :jbi_io_j_req0_out_l => [:pad_jbusr, :jbi_io_j_req1_out_l]
  port :pad_jbusr_serial_in => [:pad_jbusr, :serial_in]
  port :pad_jbusr_j_ad_in => [:pad_jbusr, :j_ad_in]
  port [:pad_jbusr, :j_ad_out] => :pad_jbusr_j_ad_out
  port [:pad_jbusr, :j_ad_oe] => :pad_jbusr_j_ad_oe
  port [:pad_jbusr, :j_ad_invalid] => :pad_jbusr_j_ad_invalid
  port :SPARE_JBUSR_PIN => [:pad_jbusr, :spare_jbusr_pin_in]
  port [:pad_jbusr, :spare_jbusr_pin_out] => :pad_jbusr_spare_jbusr_pin_out
  port [:pad_jbusr, :spare_jbusr_pin_oe] => :pad_jbusr_spare_jbusr_pin_oe
  port [:pad_jbusr, :spare_jbusr_pin_invalid] => :pad_jbusr_spare_jbusr_pin_invalid
  port :jbi_io_config_dtl => [:pad_jbusr, :jbi_io_config_dtl]
  port [:pad_jbusr, :io_jbi_j_ad] => :pad_jbusr_io_jbi_j_ad
  port :pscan_select => [:pad_jbusr, :ps_select]
  port :global_scan_bypass_en => [:pad_jbusr, :bypass_enable]
  port :ctu_jbusr_jbus_cken => [:pad_jbusr, :clk_jbusr_cken]
  port :pad_jbusr_jbus_gclk => [:pad_jbusr, :jbus_gclk]
  port :pad_jbusr_jbus_grst_l => [:pad_jbusr, :jbus_grst_l]
  port :jbus_arst_l => [:pad_jbusr, :jbus_arst_l]
  port :jbus_gdbginit_l => [:pad_jbusr, :jbus_gdbginit_l]
  port :jbus_adbginit_l => [:pad_jbusr, :jbus_adbginit_l]
  port :global_shift_enable => [:pad_jbusr, :pad_jbusr_se]
  port :J_REQ0_OUT_L_in => [:pad_jbusr, :j_req0_out_l_in]
  port [:pad_jbusr, :j_req0_out_l_out] => :J_REQ0_OUT_L_out
  port [:pad_jbusr, :j_req0_out_l_oe] => :J_REQ0_OUT_L_oe
  port [:pad_jbusr, :j_req0_out_l_invalid] => :J_REQ0_OUT_L_invalid
  port :ctu_jbusr_shift_dr => [:pad_jbusr, :bscan_shift_dr_in]
  port :J_PAR => [:pad_jbusr, :j_par_in]
  port [:pad_jbusr, :j_par_out] => :J_PAR_out
  port [:pad_jbusr, :j_par_oe] => :J_PAR_oe
  port [:pad_jbusr, :j_par_invalid] => :J_PAR_invalid
  port [:pad_jbusr, :pad_jbusr_sscan_out] => :jbusr_ddr3_sscan_out
  port :ctu_io_j_err => [:pad_jbusr, :jbi_io_j_err]
  port :ctu_jbusr_clock_dr => [:pad_jbusr, :tclk]
  port [:pad_jbusr, :serial_out] => :pad_jbusr_serial_out
  port [:pad_jbusr, :pad_jbusr_so] => :pjbusr_rptrs_so
  port :pddr3_pjbusr_so => [:pad_jbusr, :pad_jbusr_si]
  port :jbusl_jbusr_bso => [:pad_jbusr, :pad_jbusr_bsi]
  port :VDDBO => [:pad_jbusr, :vddo]
  port :jbi_io_j_adtype => [:pad_jbusr, :jbi_io_j_adtype]
  port :pad_jbusr_rst_val_up => [:pad_jbusr, :rst_val_up]
  port :ctu_jbusr_hiz_l => [:pad_jbusr, :bscan_hiz_l_in]
  port :pad_jbusr_jbi_io_j_ad_en => [:pad_jbusr, :jbi_io_j_ad_en]
  port :pad_jbusr_sel_bypass => [:pad_jbusr, :sel_bypass]
  port :ctu_jbusr_mode_ctl => [:pad_jbusr, :bscan_mode_ctl_in]
  port :ctu_jbusr_update_dr => [:pad_jbusr, :bscan_update_dr_in]
  port :pad_jbusr_rst_val_dn => [:pad_jbusr, :rst_val_dn]
  port :pad_jbusr_rst_io_l => [:pad_jbusr, :rst_io_l]
  port :jbus_arst_l => [:pad_jbusr, :por_l]
  port :jbi_io_j_adp_en => [:pad_jbusr, :jbi_io_j_adp_en]
  port :jbi_io_j_pack0 => [:pad_jbusr, :jbi_io_j_pack0]
  port :jbi_io_j_pack1 => [:pad_jbusr, :jbi_io_j_pack1]
  port :jbi_io_j_pack0_en => [:pad_jbusr, :jbi_io_j_pack0_en]
  port :jbi_io_j_pack1_en => [:pad_jbusr, :jbi_io_j_pack1_en]
  port :pad_jbusr_spare_jbusr_data => [:pad_jbusr, :spare_jbusr_data]
  port :jbi_io_j_adtype_en => [:pad_jbusr, :jbi_io_j_adtype_en]
  port :jbus_grst_l => [:pad_jbusr, :hard_rst_l]
  port :pad_jbusr_jbi_io_j_par_en => [:pad_jbusr, :jbi_io_j_par_en]
  port :jbi_io_j_adp => [:pad_jbusr, :jbi_io_j_adp]
  port :jbi_io_j_req0_out_en => [:pad_jbusr, :jbi_io_j_req0_out_en]
  port :ctu_pads_sscan_update => [:pad_jbusr, :ctu_io_sscan_update]
  port :jbi_io_j_req0_out_l => [:pad_jbusr, :jbi_io_j_req0_out_l]
  port :pad_jbusr_jbi_io_j_par => [:pad_jbusr, :jbi_io_j_par]
  port :jbusr_jbusr_bso => [:pad_jbusr, :pad_jbusr_sscan_in]
  port :ctu_jbusr_shift_dr => [:pad_jbusr, :ctu_io_sscan_se]
  port :J_REQ5_IN_L => [:pad_jbusr, :j_req5_in_l]
  port [:pad_jbusr, :j_req5_in_l_out] => :J_REQ5_IN_L_out
  port [:pad_jbusr, :j_req5_in_l_oe] => :J_REQ5_IN_L_oe
  port [:pad_jbusr, :j_req5_in_l_invalid] => :J_REQ5_IN_L_invalid
  port :pad_jbusr_spare_jbusr_oe => [:pad_jbusr, :spare_jbusr_oe]
  port :J_RST_L => [:pad_jbusr, :j_rst_l]
  port [:pad_jbusr, :j_rst_l_out] => :J_RST_L_out
  port [:pad_jbusr, :j_rst_l_oe] => :J_RST_L_oe
  port [:pad_jbusr, :j_rst_l_invalid] => :J_RST_L_invalid
  port [:pad_jbusr, :pad_jbusr_bso] => :jbusr_jbusr_bso
  port :J_ERR_in => [:pad_jbusr, :j_err_in]
  port [:pad_jbusr, :j_err_out] => :J_ERR_out
  port [:pad_jbusr, :j_err_oe] => :J_ERR_oe
  port [:pad_jbusr, :j_err_invalid] => :J_ERR_invalid
  port [:pad_jbusr, :io_jbi_j_adtype] => :pad_jbusr_io_jbi_j_adtype
  port [:pad_jbusr, :io_jbi_j_pack4] => :pad_jbusr_io_jbi_j_pack4
  port [:pad_jbusr, :io_jbi_j_adp] => :pad_jbusr_io_jbi_j_adp
  port [:pad_jbusr, :io_jbi_j_pack5] => :pad_jbusr_io_jbi_j_pack5
  port [:pad_jbusr, :io_jbi_j_req5_in_l] => :io_jbi_j_req5_in_l
  port [:pad_jbusr, :io_jbi_j_req4_in_l] => :io_jbi_j_req4_in_l
  port [:pad_jbusr, :io_jbi_j_par] => :io_jbi_j_par
  port [:pad_jbusr, :io_jbi_j_rst_l] => :io_j_rst_l
  port [:pad_jbusr, :jbusr_jbusl_cbu] => :pad_jbusr_jbusr_jbusl_cbu
  port [:pad_jbusr, :jbusr_jbusl_cbd] => :pad_jbusr_jbusr_jbusl_cbd
  port :ctu_global_snap => [:pad_jbusr, :ctu_global_snap]

  instance :pad_jbusl, PadJbusl
  port :phase_10ps => [:pad_jbusl, :phase_10ps]
  port [:pad_jbusl, :physical_clock_disagree] => :pad_jbusl_physical_clock_disagree
  port :pad_jbusl_jbi_io_j_ad_en_chunk56 => [:pad_jbusl, :jbi_io_j_ad_en_chunk56]
  port :pad_jbusl_jbi_io_config_dtl_chunk0 => [:pad_jbusl, :jbi_io_config_dtl_chunk0]
  port :DTL_L_VREF => [:pad_jbusl, :dtl_l_vref_in]
  port [:pad_jbusl, :dtl_l_vref_out] => :DTL_L_VREF_out
  port [:pad_jbusl, :dtl_l_vref_oe] => :DTL_L_VREF_oe
  port [:pad_jbusl, :dtl_l_vref_invalid] => :DTL_L_VREF_invalid
  port :ctu_jbusl_hiz_l => [:pad_jbusl, :bscan_hiz_l_in]
  port [:pad_jbusl, :serial_out] => :pad_jbusl_serial_out
  port :global_shift_enable => [:pad_jbusl, :pad_jbusl_se]
  port :jbus_arst_l => [:pad_jbusl, :jbus_arst_l]
  port :jbus_adbginit_l => [:pad_jbusl, :jbus_adbginit_l]
  port :jbi_io_config_dtl => [:pad_jbusl, :jbi_io_config_dtl]
  port :pad_jbusl_jbus_gclk => [:pad_jbusl, :jbus_gclk]
  port :pad_jbusl_jbus_grst_l => [:pad_jbusl, :jbus_grst_l]
  port :ctu_jbusl_jbus_cken => [:pad_jbusl, :clk_jbusl_cken]
  port :jbus_gdbginit_l => [:pad_jbusl, :jbus_gdbginit_l]
  port :ctu_jbusl_update_dr => [:pad_jbusl, :bscan_update_dr_in]
  port :pddr1_pjbusl_so => [:pad_jbusl, :pad_jbusl_si]
  port :pad_jbusl_serial_in => [:pad_jbusl, :serial_in]
  port :ctu_jbusl_mode_ctl => [:pad_jbusl, :bscan_mode_ctl_in]
  port :ctu_jbusl_clock_dr => [:pad_jbusl, :bscan_clock_dr_in]
  port :global_scan_bypass_en => [:pad_jbusl, :bypass_enable]
  port :pscan_select => [:pad_jbusl, :ps_select]
  port :pad_jbusl_j_ad_in => [:pad_jbusl, :j_ad_in]
  port [:pad_jbusl, :j_ad_out] => :pad_jbusl_j_ad_out
  port [:pad_jbusl, :j_ad_oe] => :pad_jbusl_j_ad_oe
  port [:pad_jbusl, :j_ad_invalid] => :pad_jbusl_j_ad_invalid
  port :pad_jbusl_jbi_io_j_ad => [:pad_jbusl, :jbi_io_j_ad]
  port [:pad_jbusl, :pad_jbusl_bso] => :jbusl_jbusr_bso
  port [:pad_jbusl, :io_jbi_j_ad] => :pad_jbusl_io_jbi_j_ad
  port :jbusr_jbusl_cbd => [:pad_jbusl, :jbusr_jbusl_cbd]
  port :ctu_jbusl_shift_dr => [:pad_jbusl, :bscan_shift_dr_in]
  port :pad_jbusl_jbi_io_j_ad_en => [:pad_jbusl, :jbi_io_j_ad_en]
  port :ddr1_jbusl_bso => [:pad_jbusl, :pad_jbusl_bsi]
  port :jbus_arst_l => [:pad_jbusl, :por_l]
  port :pad_jbusl_rst_io_l => [:pad_jbusl, :rst_io_l]
  port :pad_jbusl_rst_val_up => [:pad_jbusl, :rst_val_up]
  port [:pad_jbusl, :pad_jbusl_so] => :pjbusl_rptrs_so
  port :pad_jbusl_rst_val_dn => [:pad_jbusl, :rst_val_dn]
  port :VDDBO => [:pad_jbusl, :vddo]
  port :jbusr_jbusl_cbu => [:pad_jbusl, :jbusr_jbusl_cbu]
  port :pad_jbusl_sel_bypass => [:pad_jbusl, :sel_bypass]

  instance :pad_dbg, PadJbusl
  port :phase_10ps => [:pad_dbg, :phase_10ps]
  port [:pad_dbg, :physical_clock_disagree] => :pad_dbg_physical_clock_disagree
  port :pad_dbg_jbi_io_j_ad_en_chunk56 => [:pad_dbg, :jbi_io_j_ad_en_chunk56]
  port :pad_dbg_jbi_io_config_dtl_chunk0 => [:pad_dbg, :jbi_io_config_dtl_chunk0]
  port :DBG_VREF => [:pad_dbg, :dtl_l_vref_in]
  port [:pad_dbg, :dtl_l_vref_out] => :DBG_VREF_out
  port [:pad_dbg, :dtl_l_vref_oe] => :DBG_VREF_oe
  port [:pad_dbg, :dtl_l_vref_invalid] => :DBG_VREF_invalid
  port :ctu_debug_hiz_l => [:pad_dbg, :bscan_hiz_l_in]
  port [:pad_dbg, :serial_out] => :pad_dbg_serial_out
  port :global_shift_enable => [:pad_dbg, :pad_jbusl_se]
  port :jbus_arst_l => [:pad_dbg, :jbus_arst_l]
  port :jbus_adbginit_l => [:pad_dbg, :jbus_adbginit_l]
  port :pad_dbg_jbi_io_config_dtl => [:pad_dbg, :jbi_io_config_dtl]
  port :pad_dbg_jbus_gclk => [:pad_dbg, :jbus_gclk]
  port :pad_dbg_jbus_grst_l => [:pad_dbg, :jbus_grst_l]
  port :ctu_dbg_jbus_cken => [:pad_dbg, :clk_jbusl_cken]
  port :jbus_gdbginit_l => [:pad_dbg, :jbus_gdbginit_l]
  port :ctu_debug_update_dr => [:pad_dbg, :bscan_update_dr_in]
  port :rptrs_pdbg_so => [:pad_dbg, :pad_jbusl_si]
  port :pad_dbg_serial_in => [:pad_dbg, :serial_in]
  port :ctu_debug_mode_ctl => [:pad_dbg, :bscan_mode_ctl_in]
  port :ctu_debug_clock_dr => [:pad_dbg, :bscan_clock_dr_in]
  port :global_scan_bypass_en => [:pad_dbg, :bypass_enable]
  port :pscan_select => [:pad_dbg, :ps_select]
  port :pad_dbg_j_ad_in => [:pad_dbg, :j_ad_in]
  port [:pad_dbg, :j_ad_out] => :pad_dbg_j_ad_out
  port [:pad_dbg, :j_ad_oe] => :pad_dbg_j_ad_oe
  port [:pad_dbg, :j_ad_invalid] => :pad_dbg_j_ad_invalid
  port :pad_dbg_jbi_io_j_ad => [:pad_dbg, :jbi_io_j_ad]
  port [:pad_dbg, :pad_jbusl_bso] => :dbg_ddr0_bso
  port [:pad_dbg, :io_jbi_j_ad] => :pad_dbg_io_jbi_j_ad
  port :jbusr_jbusl_cbd => [:pad_dbg, :jbusr_jbusl_cbd]
  port :ctu_debug_shift_dr => [:pad_dbg, :bscan_shift_dr_in]
  port :pad_dbg_jbi_io_j_ad_en => [:pad_dbg, :jbi_io_j_ad_en]
  port :misc_dbg_bso => [:pad_dbg, :pad_jbusl_bsi]
  port :jbus_arst_l => [:pad_dbg, :por_l]
  port :pad_dbg_rst_io_l => [:pad_dbg, :rst_io_l]
  port :pad_dbg_rst_val_up => [:pad_dbg, :rst_val_up]
  port [:pad_dbg, :pad_jbusl_so] => :pdbg_pddr1_so
  port :pad_dbg_rst_val_dn => [:pad_dbg, :rst_val_dn]
  port :VDDTO => [:pad_dbg, :vddo]
  port :jbusr_jbusl_cbu => [:pad_dbg, :jbusr_jbusl_cbu]
  port :pad_dbg_sel_bypass => [:pad_dbg, :sel_bypass]

  instance :pad_misc, PadMisc
  port :phase_10ps => [:pad_misc, :phase_10ps]
  port :ctu_io_tdo_en => [:pad_misc, :io_tdo_en]
  port :ctu_misc_hiz_l => [:pad_misc, :bscan_hiz_l_in]
  port :ctu_misc_update_dr => [:pad_misc, :bscan_update_dr_in]
  port :TDI => [:pad_misc, :tdi_in]
  port [:pad_misc, :tdi_out] => :TDI_out
  port [:pad_misc, :tdi_oe] => :TDI_oe
  port [:pad_misc, :tdi_invalid] => :TDI_invalid
  port :SPARE_MISC_PAD => [:pad_misc, :spare_misc_pad_in]
  port [:pad_misc, :spare_misc_pad_out] => :pad_misc_spare_misc_pad_out
  port [:pad_misc, :spare_misc_pad_oe] => :pad_misc_spare_misc_pad_oe
  port [:pad_misc, :spare_misc_pad_invalid] => :pad_misc_spare_misc_pad_invalid
  port :pad_misc_spare_misc_pindata => [:pad_misc, :spare_misc_pindata]
  port :SPARE_MISC_PIN => [:pad_misc, :spare_misc_pin_in]
  port [:pad_misc, :spare_misc_pin_out] => :SPARE_MISC_PIN_out
  port [:pad_misc, :spare_misc_pin_oe] => :SPARE_MISC_PIN_oe
  port [:pad_misc, :spare_misc_pin_invalid] => :SPARE_MISC_PIN_invalid
  port :BURNIN => [:pad_misc, :burnin_in]
  port [:pad_misc, :burnin_out] => :BURNIN_out
  port [:pad_misc, :burnin_oe] => :BURNIN_oe
  port [:pad_misc, :burnin_invalid] => :BURNIN_invalid
  port [:pad_misc, :io_burnin] => :pcm_io_burnin
  port :pad_misc_spare_misc_paddata => [:pad_misc, :spare_misc_paddata]
  port :pad_misc_spare_misc_padoe => [:pad_misc, :spare_misc_padoe]
  port :VREG_SELBG_L => [:pad_misc, :vreg_selbg_l_in]
  port [:pad_misc, :vreg_selbg_l_out] => :VREG_SELBG_L_out
  port [:pad_misc, :vreg_selbg_l_oe] => :VREG_SELBG_L_oe
  port [:pad_misc, :vreg_selbg_l_invalid] => :VREG_SELBG_L_invalid
  port [:pad_misc, :io_pmi] => :io_pcm_pmi
  port :TCK2 => [:pad_misc, :tck2_in]
  port [:pad_misc, :tck2_out] => :TCK2_out
  port [:pad_misc, :tck2_oe] => :TCK2_oe
  port [:pad_misc, :tck2_invalid] => :TCK2_invalid
  port :ddr2_misc_sscan_out => [:pad_misc, :pad_misc_bsi]
  port :global_shift_enable => [:pad_misc, :pad_misc_se]
  port :rptrs_pmisc_so => [:pad_misc, :pad_misc_si]
  port [:pad_misc, :pad_misc_so] => :pmisc_pddr2_so
  port :ctu_misc_clock_dr => [:pad_misc, :bscan_clock_dr_in]
  port :SSI_MISO => [:pad_misc, :ssi_miso_in]
  port [:pad_misc, :ssi_miso_out] => :SSI_MISO_out
  port [:pad_misc, :ssi_miso_oe] => :SSI_MISO_oe
  port [:pad_misc, :ssi_miso_invalid] => :SSI_MISO_invalid
  port :SSI_MOSI => [:pad_misc, :ssi_mosi_in]
  port [:pad_misc, :ssi_mosi_out] => :SSI_MOSI_out
  port [:pad_misc, :ssi_mosi_oe] => :SSI_MOSI_oe
  port [:pad_misc, :ssi_mosi_invalid] => :SSI_MOSI_invalid
  port :TEMP_TRIG => [:pad_misc, :temp_trig_in]
  port [:pad_misc, :temp_trig_out] => :TEMP_TRIG_out
  port [:pad_misc, :temp_trig_oe] => :TEMP_TRIG_oe
  port [:pad_misc, :temp_trig_invalid] => :TEMP_TRIG_invalid
  port :jbus_arst_l => [:pad_misc, :jbus_arst_l]
  port :jbus_adbginit_l => [:pad_misc, :jbus_adbginit_l]
  port :EXT_INT_L => [:pad_misc, :ext_int_l_in]
  port [:pad_misc, :ext_int_l_out] => :EXT_INT_L_out
  port [:pad_misc, :ext_int_l_oe] => :EXT_INT_L_oe
  port [:pad_misc, :ext_int_l_invalid] => :EXT_INT_L_invalid
  port :VDD_SENSE => [:pad_misc, :vdd_sense]
  port :jbus_gdbginit_l => [:pad_misc, :jbus_gdbginit_l]
  port :PMI => [:pad_misc, :pmi_in]
  port [:pad_misc, :pmi_out] => :PMI_out
  port [:pad_misc, :pmi_oe] => :PMI_oe
  port [:pad_misc, :pmi_invalid] => :PMI_invalid
  port [:pad_misc, :io_ext_int_l] => :io_ext_int_l
  port :PLL_CHAR_IN => [:pad_misc, :pll_char_in_in]
  port [:pad_misc, :pll_char_in_out] => :PLL_CHAR_IN_out
  port [:pad_misc, :pll_char_in_oe] => :PLL_CHAR_IN_oe
  port [:pad_misc, :pll_char_in_invalid] => :PLL_CHAR_IN_invalid
  port :pad_misc_jbus_grst_l => [:pad_misc, :jbus_grst_l]
  port :pad_misc_jbus_gclk => [:pad_misc, :jbus_gclk]
  port :VSS_SENSE => [:pad_misc, :vss_sense]
  port :CLK_STRETCH => [:pad_misc, :clk_stretch_in]
  port [:pad_misc, :clk_stretch_out] => :CLK_STRETCH_out
  port [:pad_misc, :clk_stretch_oe] => :CLK_STRETCH_oe
  port [:pad_misc, :clk_stretch_invalid] => :CLK_STRETCH_invalid
  port :PWRON_RST_L => [:pad_misc, :pwron_rst_l_in]
  port [:pad_misc, :pwron_rst_l_out] => :PWRON_RST_L_out
  port [:pad_misc, :pwron_rst_l_oe] => :PWRON_RST_L_oe
  port [:pad_misc, :pwron_rst_l_invalid] => :PWRON_RST_L_invalid
  port :TEST_MODE => [:pad_misc, :test_mode_in]
  port [:pad_misc, :test_mode_out] => :TEST_MODE_out
  port [:pad_misc, :test_mode_oe] => :TEST_MODE_oe
  port [:pad_misc, :test_mode_invalid] => :TEST_MODE_invalid
  port :VDDTO => [:pad_misc, :vddo]
  port [:pad_misc, :io_trigin] => :io_trigin
  port :PMO => [:pad_misc, :pmo_in]
  port [:pad_misc, :pmo_out] => :PMO_out
  port [:pad_misc, :pmo_oe] => :PMO_oe
  port [:pad_misc, :pmo_invalid] => :PMO_invalid
  port :PGRM_EN => [:pad_misc, :pgrm_en_in]
  port [:pad_misc, :pgrm_en_out] => :PGRM_EN_out
  port [:pad_misc, :pgrm_en_oe] => :PGRM_EN_oe
  port [:pad_misc, :pgrm_en_invalid] => :PGRM_EN_invalid
  port [:pad_misc, :io_test_mode] => :io_test_mode
  port :ctu_misc_jbus_cken => [:pad_misc, :clk_misc_cken]
  port :HSTL_VREF => [:pad_misc, :hstl_vref_in]
  port [:pad_misc, :hstl_vref_out] => :HSTL_VREF_out
  port [:pad_misc, :hstl_vref_oe] => :HSTL_VREF_oe
  port [:pad_misc, :hstl_vref_invalid] => :HSTL_VREF_invalid
  port :TMS => [:pad_misc, :tms_in]
  port [:pad_misc, :tms_out] => :TMS_out
  port [:pad_misc, :tms_oe] => :TMS_oe
  port [:pad_misc, :tms_invalid] => :TMS_invalid
  port :pcm_misc_oe => [:pad_misc, :pcm_misc_oe]
  port [:pad_misc, :io_pwron_rst_l] => :io_pwron_rst_l
  port [:pad_misc, :io_tms] => :io_tms
  port :pcm_io_pmo => [:pad_misc, :io_pmo]
  port [:pad_misc, :io_pgrm_en] => :io_pgrm_en
  port [:pad_misc, :io_pll_char_in] => :io_pll_char_in
  port :ctu_io_tdo => [:pad_misc, :io_tdo]
  port :jbi_io_ssi_sck => [:pad_misc, :jbi_io_ssi_sck]
  port :jbi_io_ssi_mosi => [:pad_misc, :jbi_io_ssi_mosi]
  port [:pad_misc, :io_trst_l] => :io_trst_l
  port [:pad_misc, :io_tck] => :io_tck
  port [:pad_misc, :io_tdi] => :io_tdi
  port [:pad_misc, :io_temp_trig] => :io_temp_trig
  port [:pad_misc, :io_jbi_ssi_miso] => :io_jbi_ssi_miso
  port :TCK => [:pad_misc, :tck_in]
  port [:pad_misc, :tck_out] => :TCK_out
  port [:pad_misc, :tck_oe] => :TCK_oe
  port [:pad_misc, :tck_invalid] => :TCK_invalid
  port :TDO => [:pad_misc, :tdo_in]
  port [:pad_misc, :tdo_out] => :TDO_out
  port [:pad_misc, :tdo_oe] => :TDO_oe
  port [:pad_misc, :tdo_invalid] => :TDO_invalid
  port :TRST_L => [:pad_misc, :trst_l_in]
  port [:pad_misc, :trst_l_out] => :TRST_L_out
  port [:pad_misc, :trst_l_oe] => :TRST_L_oe
  port [:pad_misc, :trst_l_invalid] => :TRST_L_invalid
  port :SSI_SCK => [:pad_misc, :ssi_sck_in]
  port [:pad_misc, :ssi_sck_out] => :SSI_SCK_out
  port [:pad_misc, :ssi_sck_oe] => :SSI_SCK_oe
  port [:pad_misc, :ssi_sck_invalid] => :SSI_SCK_invalid
  port :ctu_misc_mode_ctl => [:pad_misc, :bscan_mode_ctl_in]
  port :ctu_misc_shift_dr => [:pad_misc, :bscan_shift_dr_in]
  port [:pad_misc, :pad_misc_bso] => :misc_dbg_bso
  port [:pad_misc, :io_tck2] => :io_tck2
  port :pad_misc_spare_misc_pinoe => [:pad_misc, :spare_misc_pinoe]
  port [:pad_misc, :io_vreg_selbg_l] => :io_vreg_selbg_l
  port [:pad_misc, :io_clk_stretch] => :io_clk_stretch
  port :TRIGIN => [:pad_misc, :trigin_in]
  port [:pad_misc, :trigin_out] => :TRIGIN_out
  port [:pad_misc, :trigin_oe] => :TRIGIN_oe
  port [:pad_misc, :trigin_invalid] => :TRIGIN_invalid

  instance :sctag_scbuf_rptr0, SctagScbufRptr0
  port [:sctag_scbuf_rptr0, :sctag_scbuf_fbrd_en_c3_buf] => :sctag0_scbuf0_fbrd_en_c3_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_fbrd_wl_c3_buf] => :sctag_scbuf_rptr0_sctag_scbuf_fbrd_wl_c3_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_fbwr_wen_r2_buf] => :sctag_scbuf_rptr0_sctag_scbuf_fbwr_wen_r2_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_fbwr_wl_r2_buf] => :sctag_scbuf_rptr0_sctag_scbuf_fbwr_wl_r2_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_fbd_stdatasel_c3_buf] => :sctag0_scbuf0_fbd_stdatasel_c3_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_stdecc_c3_buf] => :sctag_scbuf_rptr0_sctag_scbuf_stdecc_c3_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_ev_dword_r0_buf] => :sctag_scbuf_rptr0_sctag_scbuf_ev_dword_r0_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_evict_en_r0_buf] => :sctag0_scbuf0_evict_en_r0_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_wbwr_wen_c6_buf] => :sctag_scbuf_rptr0_sctag_scbuf_wbwr_wen_c6_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_wbwr_wl_c6_buf] => :sctag_scbuf_rptr0_sctag_scbuf_wbwr_wl_c6_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_wbrd_en_r0_buf] => :sctag0_scbuf0_wbrd_en_r0_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_wbrd_wl_r0_buf] => :sctag_scbuf_rptr0_sctag_scbuf_wbrd_wl_r0_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_rdma_wren_s2_buf] => :sctag_scbuf_rptr0_sctag_scbuf_rdma_wren_s2_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_rdma_wrwl_s2_buf] => :sctag_scbuf_rptr0_sctag_scbuf_rdma_wrwl_s2_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_rdma_rden_r0_buf] => :sctag0_scbuf0_rdma_rden_r0_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_rdma_rdwl_r0_buf] => :sctag_scbuf_rptr0_sctag_scbuf_rdma_rdwl_r0_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_ctag_en_c7_buf] => :sctag0_scbuf0_ctag_en_c7_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_ctag_c7_buf] => :sctag_scbuf_rptr0_sctag_scbuf_ctag_c7_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_req_en_c7_buf] => :sctag0_scbuf0_req_en_c7_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_word_c7_buf] => :sctag_scbuf_rptr0_sctag_scbuf_word_c7_buf
  port [:sctag_scbuf_rptr0, :sctag_scbuf_word_vld_c7_buf] => :sctag0_scbuf0_word_vld_c7_buf
  port [:sctag_scbuf_rptr0, :scbuf_sctag_ev_uerr_r5_buf] => :scbuf0_sctag0_ev_uerr_r5_buf
  port [:sctag_scbuf_rptr0, :scbuf_sctag_ev_cerr_r5_buf] => :scbuf0_sctag0_ev_cerr_r5_buf
  port [:sctag_scbuf_rptr0, :scbuf_sctag_rdma_uerr_c10_buf] => :scbuf0_sctag0_rdma_uerr_c10_buf
  port [:sctag_scbuf_rptr0, :scbuf_sctag_rdma_cerr_c10_buf] => :scbuf0_sctag0_rdma_cerr_c10_buf
  port :sctag0_scbuf0_fbrd_en_c3 => [:sctag_scbuf_rptr0, :sctag_scbuf_fbrd_en_c3]
  port :sctag0_scbuf0_fbrd_wl_c3 => [:sctag_scbuf_rptr0, :sctag_scbuf_fbrd_wl_c3]
  port :sctag0_scbuf0_fbwr_wen_r2 => [:sctag_scbuf_rptr0, :sctag_scbuf_fbwr_wen_r2]
  port :sctag0_scbuf0_fbwr_wl_r2 => [:sctag_scbuf_rptr0, :sctag_scbuf_fbwr_wl_r2]
  port :sctag0_scbuf0_fbd_stdatasel_c3 => [:sctag_scbuf_rptr0, :sctag_scbuf_fbd_stdatasel_c3]
  port :sctag0_scbuf0_stdecc_c3 => [:sctag_scbuf_rptr0, :sctag_scbuf_stdecc_c3]
  port :sctag0_scbuf0_ev_dword_r0 => [:sctag_scbuf_rptr0, :sctag_scbuf_ev_dword_r0]
  port :sctag0_scbuf0_evict_en_r0 => [:sctag_scbuf_rptr0, :sctag_scbuf_evict_en_r0]
  port :sctag0_scbuf0_wbwr_wen_c6 => [:sctag_scbuf_rptr0, :sctag_scbuf_wbwr_wen_c6]
  port :sctag0_scbuf0_wbwr_wl_c6 => [:sctag_scbuf_rptr0, :sctag_scbuf_wbwr_wl_c6]
  port :sctag0_scbuf0_wbrd_en_r0 => [:sctag_scbuf_rptr0, :sctag_scbuf_wbrd_en_r0]
  port :sctag0_scbuf0_wbrd_wl_r0 => [:sctag_scbuf_rptr0, :sctag_scbuf_wbrd_wl_r0]
  port :sctag0_scbuf0_rdma_wren_s2 => [:sctag_scbuf_rptr0, :sctag_scbuf_rdma_wren_s2]
  port :sctag0_scbuf0_rdma_wrwl_s2 => [:sctag_scbuf_rptr0, :sctag_scbuf_rdma_wrwl_s2]
  port :sctag0_scbuf0_rdma_rden_r0 => [:sctag_scbuf_rptr0, :sctag_scbuf_rdma_rden_r0]
  port :sctag0_scbuf0_rdma_rdwl_r0 => [:sctag_scbuf_rptr0, :sctag_scbuf_rdma_rdwl_r0]
  port :sctag0_scbuf0_ctag_en_c7 => [:sctag_scbuf_rptr0, :sctag_scbuf_ctag_en_c7]
  port :sctag0_scbuf0_ctag_c7 => [:sctag_scbuf_rptr0, :sctag_scbuf_ctag_c7]
  port :sctag0_scbuf0_req_en_c7 => [:sctag_scbuf_rptr0, :sctag_scbuf_req_en_c7]
  port :sctag0_scbuf0_word_c7 => [:sctag_scbuf_rptr0, :sctag_scbuf_word_c7]
  port :sctag0_scbuf0_word_vld_c7 => [:sctag_scbuf_rptr0, :sctag_scbuf_word_vld_c7]
  port :scbuf0_sctag0_ev_uerr_r5 => [:sctag_scbuf_rptr0, :scbuf_sctag_ev_uerr_r5]
  port :scbuf0_sctag0_ev_cerr_r5 => [:sctag_scbuf_rptr0, :scbuf_sctag_ev_cerr_r5]
  port :scbuf0_sctag0_rdma_uerr_c10 => [:sctag_scbuf_rptr0, :scbuf_sctag_rdma_uerr_c10]
  port :scbuf0_sctag0_rdma_cerr_c10 => [:sctag_scbuf_rptr0, :scbuf_sctag_rdma_cerr_c10]

  instance :sctag_scbuf_rptr1, SctagScbufRptr1
  port [:sctag_scbuf_rptr1, :sctag_scbuf_fbrd_en_c3_buf] => :sctag1_scbuf1_fbrd_en_c3_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_fbrd_wl_c3_buf] => :sctag_scbuf_rptr1_sctag_scbuf_fbrd_wl_c3_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_fbwr_wen_r2_buf] => :sctag_scbuf_rptr1_sctag_scbuf_fbwr_wen_r2_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_fbwr_wl_r2_buf] => :sctag_scbuf_rptr1_sctag_scbuf_fbwr_wl_r2_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_fbd_stdatasel_c3_buf] => :sctag1_scbuf1_fbd_stdatasel_c3_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_stdecc_c3_buf] => :sctag_scbuf_rptr1_sctag_scbuf_stdecc_c3_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_ev_dword_r0_buf] => :sctag_scbuf_rptr1_sctag_scbuf_ev_dword_r0_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_evict_en_r0_buf] => :sctag1_scbuf1_evict_en_r0_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_wbwr_wen_c6_buf] => :sctag_scbuf_rptr1_sctag_scbuf_wbwr_wen_c6_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_wbwr_wl_c6_buf] => :sctag_scbuf_rptr1_sctag_scbuf_wbwr_wl_c6_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_wbrd_en_r0_buf] => :sctag1_scbuf1_wbrd_en_r0_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_wbrd_wl_r0_buf] => :sctag_scbuf_rptr1_sctag_scbuf_wbrd_wl_r0_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_rdma_wren_s2_buf] => :sctag_scbuf_rptr1_sctag_scbuf_rdma_wren_s2_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_rdma_wrwl_s2_buf] => :sctag_scbuf_rptr1_sctag_scbuf_rdma_wrwl_s2_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_rdma_rden_r0_buf] => :sctag1_scbuf1_rdma_rden_r0_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_rdma_rdwl_r0_buf] => :sctag_scbuf_rptr1_sctag_scbuf_rdma_rdwl_r0_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_ctag_en_c7_buf] => :sctag1_scbuf1_ctag_en_c7_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_ctag_c7_buf] => :sctag_scbuf_rptr1_sctag_scbuf_ctag_c7_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_req_en_c7_buf] => :sctag1_scbuf1_req_en_c7_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_word_c7_buf] => :sctag_scbuf_rptr1_sctag_scbuf_word_c7_buf
  port [:sctag_scbuf_rptr1, :sctag_scbuf_word_vld_c7_buf] => :sctag1_scbuf1_word_vld_c7_buf
  port [:sctag_scbuf_rptr1, :scbuf_sctag_ev_uerr_r5_buf] => :scbuf1_sctag1_ev_uerr_r5_buf
  port [:sctag_scbuf_rptr1, :scbuf_sctag_ev_cerr_r5_buf] => :scbuf1_sctag1_ev_cerr_r5_buf
  port [:sctag_scbuf_rptr1, :scbuf_sctag_rdma_uerr_c10_buf] => :scbuf1_sctag1_rdma_uerr_c10_buf
  port [:sctag_scbuf_rptr1, :scbuf_sctag_rdma_cerr_c10_buf] => :scbuf1_sctag1_rdma_cerr_c10_buf
  port :sctag1_scbuf1_fbrd_en_c3 => [:sctag_scbuf_rptr1, :sctag_scbuf_fbrd_en_c3]
  port :sctag1_scbuf1_fbrd_wl_c3 => [:sctag_scbuf_rptr1, :sctag_scbuf_fbrd_wl_c3]
  port :sctag1_scbuf1_fbwr_wen_r2 => [:sctag_scbuf_rptr1, :sctag_scbuf_fbwr_wen_r2]
  port :sctag1_scbuf1_fbwr_wl_r2 => [:sctag_scbuf_rptr1, :sctag_scbuf_fbwr_wl_r2]
  port :sctag1_scbuf1_fbd_stdatasel_c3 => [:sctag_scbuf_rptr1, :sctag_scbuf_fbd_stdatasel_c3]
  port :sctag1_scbuf1_stdecc_c3 => [:sctag_scbuf_rptr1, :sctag_scbuf_stdecc_c3]
  port :sctag1_scbuf1_ev_dword_r0 => [:sctag_scbuf_rptr1, :sctag_scbuf_ev_dword_r0]
  port :sctag1_scbuf1_evict_en_r0 => [:sctag_scbuf_rptr1, :sctag_scbuf_evict_en_r0]
  port :sctag1_scbuf1_wbwr_wen_c6 => [:sctag_scbuf_rptr1, :sctag_scbuf_wbwr_wen_c6]
  port :sctag1_scbuf1_wbwr_wl_c6 => [:sctag_scbuf_rptr1, :sctag_scbuf_wbwr_wl_c6]
  port :sctag1_scbuf1_wbrd_en_r0 => [:sctag_scbuf_rptr1, :sctag_scbuf_wbrd_en_r0]
  port :sctag1_scbuf1_wbrd_wl_r0 => [:sctag_scbuf_rptr1, :sctag_scbuf_wbrd_wl_r0]
  port :sctag1_scbuf1_rdma_wren_s2 => [:sctag_scbuf_rptr1, :sctag_scbuf_rdma_wren_s2]
  port :sctag1_scbuf1_rdma_wrwl_s2 => [:sctag_scbuf_rptr1, :sctag_scbuf_rdma_wrwl_s2]
  port :sctag1_scbuf1_rdma_rden_r0 => [:sctag_scbuf_rptr1, :sctag_scbuf_rdma_rden_r0]
  port :sctag1_scbuf1_rdma_rdwl_r0 => [:sctag_scbuf_rptr1, :sctag_scbuf_rdma_rdwl_r0]
  port :sctag1_scbuf1_ctag_en_c7 => [:sctag_scbuf_rptr1, :sctag_scbuf_ctag_en_c7]
  port :sctag1_scbuf1_ctag_c7 => [:sctag_scbuf_rptr1, :sctag_scbuf_ctag_c7]
  port :sctag1_scbuf1_req_en_c7 => [:sctag_scbuf_rptr1, :sctag_scbuf_req_en_c7]
  port :sctag1_scbuf1_word_c7 => [:sctag_scbuf_rptr1, :sctag_scbuf_word_c7]
  port :sctag1_scbuf1_word_vld_c7 => [:sctag_scbuf_rptr1, :sctag_scbuf_word_vld_c7]
  port :scbuf1_sctag1_ev_uerr_r5 => [:sctag_scbuf_rptr1, :scbuf_sctag_ev_uerr_r5]
  port :scbuf1_sctag1_ev_cerr_r5 => [:sctag_scbuf_rptr1, :scbuf_sctag_ev_cerr_r5]
  port :scbuf1_sctag1_rdma_uerr_c10 => [:sctag_scbuf_rptr1, :scbuf_sctag_rdma_uerr_c10]
  port :scbuf1_sctag1_rdma_cerr_c10 => [:sctag_scbuf_rptr1, :scbuf_sctag_rdma_cerr_c10]

  instance :sctag_scbuf_rptr2, SctagScbufRptr2
  port [:sctag_scbuf_rptr2, :sctag_scbuf_fbrd_en_c3_buf] => :sctag2_scbuf2_fbrd_en_c3_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_fbrd_wl_c3_buf] => :sctag_scbuf_rptr2_sctag_scbuf_fbrd_wl_c3_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_fbwr_wen_r2_buf] => :sctag_scbuf_rptr2_sctag_scbuf_fbwr_wen_r2_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_fbwr_wl_r2_buf] => :sctag_scbuf_rptr2_sctag_scbuf_fbwr_wl_r2_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_fbd_stdatasel_c3_buf] => :sctag2_scbuf2_fbd_stdatasel_c3_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_stdecc_c3_buf] => :sctag_scbuf_rptr2_sctag_scbuf_stdecc_c3_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_ev_dword_r0_buf] => :sctag_scbuf_rptr2_sctag_scbuf_ev_dword_r0_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_evict_en_r0_buf] => :sctag2_scbuf2_evict_en_r0_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_wbwr_wen_c6_buf] => :sctag_scbuf_rptr2_sctag_scbuf_wbwr_wen_c6_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_wbwr_wl_c6_buf] => :sctag_scbuf_rptr2_sctag_scbuf_wbwr_wl_c6_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_wbrd_en_r0_buf] => :sctag2_scbuf2_wbrd_en_r0_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_wbrd_wl_r0_buf] => :sctag_scbuf_rptr2_sctag_scbuf_wbrd_wl_r0_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_rdma_wren_s2_buf] => :sctag_scbuf_rptr2_sctag_scbuf_rdma_wren_s2_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_rdma_wrwl_s2_buf] => :sctag_scbuf_rptr2_sctag_scbuf_rdma_wrwl_s2_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_rdma_rden_r0_buf] => :sctag2_scbuf2_rdma_rden_r0_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_rdma_rdwl_r0_buf] => :sctag_scbuf_rptr2_sctag_scbuf_rdma_rdwl_r0_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_ctag_en_c7_buf] => :sctag2_scbuf2_ctag_en_c7_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_ctag_c7_buf] => :sctag_scbuf_rptr2_sctag_scbuf_ctag_c7_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_req_en_c7_buf] => :sctag2_scbuf2_req_en_c7_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_word_c7_buf] => :sctag_scbuf_rptr2_sctag_scbuf_word_c7_buf
  port [:sctag_scbuf_rptr2, :sctag_scbuf_word_vld_c7_buf] => :sctag2_scbuf2_word_vld_c7_buf
  port [:sctag_scbuf_rptr2, :scbuf_sctag_ev_uerr_r5_buf] => :scbuf2_sctag2_ev_uerr_r5_buf
  port [:sctag_scbuf_rptr2, :scbuf_sctag_ev_cerr_r5_buf] => :scbuf2_sctag2_ev_cerr_r5_buf
  port [:sctag_scbuf_rptr2, :scbuf_sctag_rdma_uerr_c10_buf] => :scbuf2_sctag2_rdma_uerr_c10_buf
  port [:sctag_scbuf_rptr2, :scbuf_sctag_rdma_cerr_c10_buf] => :scbuf2_sctag2_rdma_cerr_c10_buf
  port :sctag2_scbuf2_fbrd_en_c3 => [:sctag_scbuf_rptr2, :sctag_scbuf_fbrd_en_c3]
  port :sctag2_scbuf2_fbrd_wl_c3 => [:sctag_scbuf_rptr2, :sctag_scbuf_fbrd_wl_c3]
  port :sctag2_scbuf2_fbwr_wen_r2 => [:sctag_scbuf_rptr2, :sctag_scbuf_fbwr_wen_r2]
  port :sctag2_scbuf2_fbwr_wl_r2 => [:sctag_scbuf_rptr2, :sctag_scbuf_fbwr_wl_r2]
  port :sctag2_scbuf2_fbd_stdatasel_c3 => [:sctag_scbuf_rptr2, :sctag_scbuf_fbd_stdatasel_c3]
  port :sctag2_scbuf2_stdecc_c3 => [:sctag_scbuf_rptr2, :sctag_scbuf_stdecc_c3]
  port :sctag2_scbuf2_ev_dword_r0 => [:sctag_scbuf_rptr2, :sctag_scbuf_ev_dword_r0]
  port :sctag2_scbuf2_evict_en_r0 => [:sctag_scbuf_rptr2, :sctag_scbuf_evict_en_r0]
  port :sctag2_scbuf2_wbwr_wen_c6 => [:sctag_scbuf_rptr2, :sctag_scbuf_wbwr_wen_c6]
  port :sctag2_scbuf2_wbwr_wl_c6 => [:sctag_scbuf_rptr2, :sctag_scbuf_wbwr_wl_c6]
  port :sctag2_scbuf2_wbrd_en_r0 => [:sctag_scbuf_rptr2, :sctag_scbuf_wbrd_en_r0]
  port :sctag2_scbuf2_wbrd_wl_r0 => [:sctag_scbuf_rptr2, :sctag_scbuf_wbrd_wl_r0]
  port :sctag2_scbuf2_rdma_wren_s2 => [:sctag_scbuf_rptr2, :sctag_scbuf_rdma_wren_s2]
  port :sctag2_scbuf2_rdma_wrwl_s2 => [:sctag_scbuf_rptr2, :sctag_scbuf_rdma_wrwl_s2]
  port :sctag2_scbuf2_rdma_rden_r0 => [:sctag_scbuf_rptr2, :sctag_scbuf_rdma_rden_r0]
  port :sctag2_scbuf2_rdma_rdwl_r0 => [:sctag_scbuf_rptr2, :sctag_scbuf_rdma_rdwl_r0]
  port :sctag2_scbuf2_ctag_en_c7 => [:sctag_scbuf_rptr2, :sctag_scbuf_ctag_en_c7]
  port :sctag2_scbuf2_ctag_c7 => [:sctag_scbuf_rptr2, :sctag_scbuf_ctag_c7]
  port :sctag2_scbuf2_req_en_c7 => [:sctag_scbuf_rptr2, :sctag_scbuf_req_en_c7]
  port :sctag2_scbuf2_word_c7 => [:sctag_scbuf_rptr2, :sctag_scbuf_word_c7]
  port :sctag2_scbuf2_word_vld_c7 => [:sctag_scbuf_rptr2, :sctag_scbuf_word_vld_c7]
  port :scbuf2_sctag2_ev_uerr_r5 => [:sctag_scbuf_rptr2, :scbuf_sctag_ev_uerr_r5]
  port :scbuf2_sctag2_ev_cerr_r5 => [:sctag_scbuf_rptr2, :scbuf_sctag_ev_cerr_r5]
  port :scbuf2_sctag2_rdma_uerr_c10 => [:sctag_scbuf_rptr2, :scbuf_sctag_rdma_uerr_c10]
  port :scbuf2_sctag2_rdma_cerr_c10 => [:sctag_scbuf_rptr2, :scbuf_sctag_rdma_cerr_c10]

  instance :sctag_scbuf_rptr3, SctagScbufRptr3
  port [:sctag_scbuf_rptr3, :sctag_scbuf_fbrd_en_c3_buf] => :sctag3_scbuf3_fbrd_en_c3_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_fbrd_wl_c3_buf] => :sctag_scbuf_rptr3_sctag_scbuf_fbrd_wl_c3_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_fbwr_wen_r2_buf] => :sctag_scbuf_rptr3_sctag_scbuf_fbwr_wen_r2_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_fbwr_wl_r2_buf] => :sctag_scbuf_rptr3_sctag_scbuf_fbwr_wl_r2_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_fbd_stdatasel_c3_buf] => :sctag3_scbuf3_fbd_stdatasel_c3_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_stdecc_c3_buf] => :sctag_scbuf_rptr3_sctag_scbuf_stdecc_c3_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_ev_dword_r0_buf] => :sctag_scbuf_rptr3_sctag_scbuf_ev_dword_r0_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_evict_en_r0_buf] => :sctag3_scbuf3_evict_en_r0_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_wbwr_wen_c6_buf] => :sctag_scbuf_rptr3_sctag_scbuf_wbwr_wen_c6_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_wbwr_wl_c6_buf] => :sctag_scbuf_rptr3_sctag_scbuf_wbwr_wl_c6_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_wbrd_en_r0_buf] => :sctag3_scbuf3_wbrd_en_r0_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_wbrd_wl_r0_buf] => :sctag_scbuf_rptr3_sctag_scbuf_wbrd_wl_r0_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_rdma_wren_s2_buf] => :sctag_scbuf_rptr3_sctag_scbuf_rdma_wren_s2_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_rdma_wrwl_s2_buf] => :sctag_scbuf_rptr3_sctag_scbuf_rdma_wrwl_s2_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_rdma_rden_r0_buf] => :sctag3_scbuf3_rdma_rden_r0_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_rdma_rdwl_r0_buf] => :sctag_scbuf_rptr3_sctag_scbuf_rdma_rdwl_r0_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_ctag_en_c7_buf] => :sctag3_scbuf3_ctag_en_c7_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_ctag_c7_buf] => :sctag_scbuf_rptr3_sctag_scbuf_ctag_c7_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_req_en_c7_buf] => :sctag3_scbuf3_req_en_c7_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_word_c7_buf] => :sctag_scbuf_rptr3_sctag_scbuf_word_c7_buf
  port [:sctag_scbuf_rptr3, :sctag_scbuf_word_vld_c7_buf] => :sctag3_scbuf3_word_vld_c7_buf
  port [:sctag_scbuf_rptr3, :scbuf_sctag_ev_uerr_r5_buf] => :scbuf3_sctag3_ev_uerr_r5_buf
  port [:sctag_scbuf_rptr3, :scbuf_sctag_ev_cerr_r5_buf] => :scbuf3_sctag3_ev_cerr_r5_buf
  port [:sctag_scbuf_rptr3, :scbuf_sctag_rdma_uerr_c10_buf] => :scbuf3_sctag3_rdma_uerr_c10_buf
  port [:sctag_scbuf_rptr3, :scbuf_sctag_rdma_cerr_c10_buf] => :scbuf3_sctag3_rdma_cerr_c10_buf
  port :sctag3_scbuf3_fbrd_en_c3 => [:sctag_scbuf_rptr3, :sctag_scbuf_fbrd_en_c3]
  port :sctag3_scbuf3_fbrd_wl_c3 => [:sctag_scbuf_rptr3, :sctag_scbuf_fbrd_wl_c3]
  port :sctag3_scbuf3_fbwr_wen_r2 => [:sctag_scbuf_rptr3, :sctag_scbuf_fbwr_wen_r2]
  port :sctag3_scbuf3_fbwr_wl_r2 => [:sctag_scbuf_rptr3, :sctag_scbuf_fbwr_wl_r2]
  port :sctag3_scbuf3_fbd_stdatasel_c3 => [:sctag_scbuf_rptr3, :sctag_scbuf_fbd_stdatasel_c3]
  port :sctag3_scbuf3_stdecc_c3 => [:sctag_scbuf_rptr3, :sctag_scbuf_stdecc_c3]
  port :sctag3_scbuf3_ev_dword_r0 => [:sctag_scbuf_rptr3, :sctag_scbuf_ev_dword_r0]
  port :sctag3_scbuf3_evict_en_r0 => [:sctag_scbuf_rptr3, :sctag_scbuf_evict_en_r0]
  port :sctag3_scbuf3_wbwr_wen_c6 => [:sctag_scbuf_rptr3, :sctag_scbuf_wbwr_wen_c6]
  port :sctag3_scbuf3_wbwr_wl_c6 => [:sctag_scbuf_rptr3, :sctag_scbuf_wbwr_wl_c6]
  port :sctag3_scbuf3_wbrd_en_r0 => [:sctag_scbuf_rptr3, :sctag_scbuf_wbrd_en_r0]
  port :sctag3_scbuf3_wbrd_wl_r0 => [:sctag_scbuf_rptr3, :sctag_scbuf_wbrd_wl_r0]
  port :sctag3_scbuf3_rdma_wren_s2 => [:sctag_scbuf_rptr3, :sctag_scbuf_rdma_wren_s2]
  port :sctag3_scbuf3_rdma_wrwl_s2 => [:sctag_scbuf_rptr3, :sctag_scbuf_rdma_wrwl_s2]
  port :sctag3_scbuf3_rdma_rden_r0 => [:sctag_scbuf_rptr3, :sctag_scbuf_rdma_rden_r0]
  port :sctag3_scbuf3_rdma_rdwl_r0 => [:sctag_scbuf_rptr3, :sctag_scbuf_rdma_rdwl_r0]
  port :sctag3_scbuf3_ctag_en_c7 => [:sctag_scbuf_rptr3, :sctag_scbuf_ctag_en_c7]
  port :sctag3_scbuf3_ctag_c7 => [:sctag_scbuf_rptr3, :sctag_scbuf_ctag_c7]
  port :sctag3_scbuf3_req_en_c7 => [:sctag_scbuf_rptr3, :sctag_scbuf_req_en_c7]
  port :sctag3_scbuf3_word_c7 => [:sctag_scbuf_rptr3, :sctag_scbuf_word_c7]
  port :sctag3_scbuf3_word_vld_c7 => [:sctag_scbuf_rptr3, :sctag_scbuf_word_vld_c7]
  port :scbuf3_sctag3_ev_uerr_r5 => [:sctag_scbuf_rptr3, :scbuf_sctag_ev_uerr_r5]
  port :scbuf3_sctag3_ev_cerr_r5 => [:sctag_scbuf_rptr3, :scbuf_sctag_ev_cerr_r5]
  port :scbuf3_sctag3_rdma_uerr_c10 => [:sctag_scbuf_rptr3, :scbuf_sctag_rdma_uerr_c10]
  port :scbuf3_sctag3_rdma_cerr_c10 => [:sctag_scbuf_rptr3, :scbuf_sctag_rdma_cerr_c10]

  instance :ff_dram_sc_bank0, FfDramScBank0
  port [:ff_dram_sc_bank0, :dram_scbuf_data_r2_d1] => :ff_dram_sc_bank0_dram_scbuf_data_r2_d1
  port [:ff_dram_sc_bank0, :dram_scbuf_ecc_r2_d1] => :ff_dram_sc_bank0_dram_scbuf_ecc_r2_d1
  port [:ff_dram_sc_bank0, :scbuf_dram_wr_data_r5_d1] => :ff_dram_sc_bank0_scbuf_dram_wr_data_r5_d1
  port [:ff_dram_sc_bank0, :scbuf_dram_data_vld_r5_d1] => :scbuf0_dram02_data_vld_r5_d1
  port [:ff_dram_sc_bank0, :scbuf_dram_data_mecc_r5_d1] => :scbuf0_dram02_data_mecc_r5_d1
  port [:ff_dram_sc_bank0, :sctag_dram_rd_req_d1] => :sctag0_dram02_rd_req_d1
  port [:ff_dram_sc_bank0, :sctag_dram_rd_dummy_req_d1] => :sctag0_dram02_rd_dummy_req_d1
  port [:ff_dram_sc_bank0, :sctag_dram_rd_req_id_d1] => :ff_dram_sc_bank0_sctag_dram_rd_req_id_d1
  port [:ff_dram_sc_bank0, :sctag_dram_addr_d1] => :ff_dram_sc_bank0_sctag_dram_addr_d1
  port [:ff_dram_sc_bank0, :sctag_dram_wr_req_d1] => :sctag0_dram02_wr_req_d1
  port [:ff_dram_sc_bank0, :dram_sctag_rd_ack_d1] => :dram02_sctag0_rd_ack_d1
  port [:ff_dram_sc_bank0, :dram_sctag_wr_ack_d1] => :dram02_sctag0_wr_ack_d1
  port [:ff_dram_sc_bank0, :dram_sctag_chunk_id_r0_d1] => :ff_dram_sc_bank0_dram_sctag_chunk_id_r0_d1
  port [:ff_dram_sc_bank0, :dram_sctag_data_vld_r0_d1] => :dram02_sctag0_data_vld_r0_d1
  port [:ff_dram_sc_bank0, :dram_sctag_rd_req_id_r0_d1] => :ff_dram_sc_bank0_dram_sctag_rd_req_id_r0_d1
  port [:ff_dram_sc_bank0, :dram_sctag_secc_err_r2_d1] => :dram02_sctag0_secc_err_r2_d1
  port [:ff_dram_sc_bank0, :dram_sctag_mecc_err_r2_d1] => :dram02_sctag0_mecc_err_r2_d1
  port [:ff_dram_sc_bank0, :dram_sctag_scb_mecc_err_d1] => :dram02_sctag0_scb_mecc_err_d1
  port [:ff_dram_sc_bank0, :dram_sctag_scb_secc_err_d1] => :dram02_sctag0_scb_secc_err_d1
  port [:ff_dram_sc_bank0, :so] => :rdram0_rtop_so
  port :dram02_scbuf0_data_r2 => [:ff_dram_sc_bank0, :dram_scbuf_data_r2]
  port :dram02_scbuf0_ecc_r2 => [:ff_dram_sc_bank0, :dram_scbuf_ecc_r2]
  port :scbuf0_dram02_wr_data_r5_buf3 => [:ff_dram_sc_bank0, :scbuf_dram_wr_data_r5]
  port :scbuf0_dram02_data_vld_r5_buf3 => [:ff_dram_sc_bank0, :scbuf_dram_data_vld_r5]
  port :scbuf0_dram02_data_mecc_r5_buf3 => [:ff_dram_sc_bank0, :scbuf_dram_data_mecc_r5]
  port :sctag0_dram02_rd_req_buf3 => [:ff_dram_sc_bank0, :sctag_dram_rd_req]
  port :sctag0_dram02_rd_dummy_req_buf3 => [:ff_dram_sc_bank0, :sctag_dram_rd_dummy_req]
  port :sctag0_dram02_rd_req_id_buf3 => [:ff_dram_sc_bank0, :sctag_dram_rd_req_id]
  port :sctag0_dram02_addr_buf3 => [:ff_dram_sc_bank0, :sctag_dram_addr]
  port :sctag0_dram02_wr_req_buf3 => [:ff_dram_sc_bank0, :sctag_dram_wr_req]
  port :dram02_sctag0_rd_ack => [:ff_dram_sc_bank0, :dram_sctag_rd_ack]
  port :dram02_sctag0_wr_ack => [:ff_dram_sc_bank0, :dram_sctag_wr_ack]
  port :dram02_sctag0_chunk_id_r0 => [:ff_dram_sc_bank0, :dram_sctag_chunk_id_r0]
  port :dram02_sctag0_data_vld_r0 => [:ff_dram_sc_bank0, :dram_sctag_data_vld_r0]
  port :dram02_sctag0_rd_req_id_r0 => [:ff_dram_sc_bank0, :dram_sctag_rd_req_id_r0]
  port :dram02_sctag0_secc_err_r2 => [:ff_dram_sc_bank0, :dram_sctag_secc_err_r2]
  port :dram02_sctag0_mecc_err_r2 => [:ff_dram_sc_bank0, :dram_sctag_mecc_err_r2]
  port :dram02_sctag0_scb_mecc_err => [:ff_dram_sc_bank0, :dram_sctag_scb_mecc_err]
  port :dram02_sctag0_scb_secc_err => [:ff_dram_sc_bank0, :dram_sctag_scb_secc_err]
  port :ccx_rclk => [:ff_dram_sc_bank0, :rclk]
  port :rtop2_rdram0_so => [:ff_dram_sc_bank0, :si]
  port :global_shift_enable => [:ff_dram_sc_bank0, :se]

  instance :ff_dram_sc_bank2, FfDramScBank2
  port [:ff_dram_sc_bank2, :dram_scbuf_data_r2_d1] => :ff_dram_sc_bank2_dram_scbuf_data_r2_d1
  port [:ff_dram_sc_bank2, :dram_scbuf_ecc_r2_d1] => :ff_dram_sc_bank2_dram_scbuf_ecc_r2_d1
  port [:ff_dram_sc_bank2, :scbuf_dram_wr_data_r5_d1] => :ff_dram_sc_bank2_scbuf_dram_wr_data_r5_d1
  port [:ff_dram_sc_bank2, :scbuf_dram_data_vld_r5_d1] => :scbuf2_dram02_data_vld_r5_d1
  port [:ff_dram_sc_bank2, :scbuf_dram_data_mecc_r5_d1] => :scbuf2_dram02_data_mecc_r5_d1
  port [:ff_dram_sc_bank2, :sctag_dram_rd_req_d1] => :sctag2_dram02_rd_req_d1
  port [:ff_dram_sc_bank2, :sctag_dram_rd_dummy_req_d1] => :sctag2_dram02_rd_dummy_req_d1
  port [:ff_dram_sc_bank2, :sctag_dram_rd_req_id_d1] => :ff_dram_sc_bank2_sctag_dram_rd_req_id_d1
  port [:ff_dram_sc_bank2, :sctag_dram_addr_d1] => :ff_dram_sc_bank2_sctag_dram_addr_d1
  port [:ff_dram_sc_bank2, :sctag_dram_wr_req_d1] => :sctag2_dram02_wr_req_d1
  port [:ff_dram_sc_bank2, :dram_sctag_rd_ack_d1] => :dram02_sctag2_rd_ack_d1
  port [:ff_dram_sc_bank2, :dram_sctag_wr_ack_d1] => :dram02_sctag2_wr_ack_d1
  port [:ff_dram_sc_bank2, :dram_sctag_chunk_id_r0_d1] => :ff_dram_sc_bank2_dram_sctag_chunk_id_r0_d1
  port [:ff_dram_sc_bank2, :dram_sctag_data_vld_r0_d1] => :dram02_sctag2_data_vld_r0_d1
  port [:ff_dram_sc_bank2, :dram_sctag_rd_req_id_r0_d1] => :ff_dram_sc_bank2_dram_sctag_rd_req_id_r0_d1
  port [:ff_dram_sc_bank2, :dram_sctag_secc_err_r2_d1] => :dram02_sctag2_secc_err_r2_d1
  port [:ff_dram_sc_bank2, :dram_sctag_mecc_err_r2_d1] => :dram02_sctag2_mecc_err_r2_d1
  port [:ff_dram_sc_bank2, :dram_sctag_scb_mecc_err_d1] => :dram02_sctag2_scb_mecc_err_d1
  port [:ff_dram_sc_bank2, :dram_sctag_scb_secc_err_d1] => :dram02_sctag2_scb_secc_err_d1
  port [:ff_dram_sc_bank2, :so] => :rdram2_fpu_so
  port :dram02_scbuf2_data_r2 => [:ff_dram_sc_bank2, :dram_scbuf_data_r2]
  port :dram02_scbuf2_ecc_r2 => [:ff_dram_sc_bank2, :dram_scbuf_ecc_r2]
  port :scbuf2_dram02_wr_data_r5_buf3 => [:ff_dram_sc_bank2, :scbuf_dram_wr_data_r5]
  port :scbuf2_dram02_data_vld_r5_buf3 => [:ff_dram_sc_bank2, :scbuf_dram_data_vld_r5]
  port :scbuf2_dram02_data_mecc_r5_buf3 => [:ff_dram_sc_bank2, :scbuf_dram_data_mecc_r5]
  port :sctag2_dram02_rd_req_buf3 => [:ff_dram_sc_bank2, :sctag_dram_rd_req]
  port :sctag2_dram02_rd_dummy_req_buf3 => [:ff_dram_sc_bank2, :sctag_dram_rd_dummy_req]
  port :sctag2_dram02_rd_req_id_buf3 => [:ff_dram_sc_bank2, :sctag_dram_rd_req_id]
  port :sctag2_dram02_addr_buf3 => [:ff_dram_sc_bank2, :sctag_dram_addr]
  port :sctag2_dram02_wr_req_buf3 => [:ff_dram_sc_bank2, :sctag_dram_wr_req]
  port :dram02_sctag2_rd_ack => [:ff_dram_sc_bank2, :dram_sctag_rd_ack]
  port :dram02_sctag2_wr_ack => [:ff_dram_sc_bank2, :dram_sctag_wr_ack]
  port :dram02_sctag2_chunk_id_r0 => [:ff_dram_sc_bank2, :dram_sctag_chunk_id_r0]
  port :dram02_sctag2_data_vld_r0 => [:ff_dram_sc_bank2, :dram_sctag_data_vld_r0]
  port :dram02_sctag2_rd_req_id_r0 => [:ff_dram_sc_bank2, :dram_sctag_rd_req_id_r0]
  port :dram02_sctag2_secc_err_r2 => [:ff_dram_sc_bank2, :dram_sctag_secc_err_r2]
  port :dram02_sctag2_mecc_err_r2 => [:ff_dram_sc_bank2, :dram_sctag_mecc_err_r2]
  port :dram02_sctag2_scb_mecc_err => [:ff_dram_sc_bank2, :dram_sctag_scb_mecc_err]
  port :dram02_sctag2_scb_secc_err => [:ff_dram_sc_bank2, :dram_sctag_scb_secc_err]
  port :ccx_rclk => [:ff_dram_sc_bank2, :rclk]
  port :rtop_rdram2_so => [:ff_dram_sc_bank2, :si]
  port :global_shift_enable => [:ff_dram_sc_bank2, :se]

  instance :ff_dram_sc_bank1, FfDramScBank1
  port [:ff_dram_sc_bank1, :dram_scbuf_data_r2_d1] => :ff_dram_sc_bank1_dram_scbuf_data_r2_d1
  port [:ff_dram_sc_bank1, :dram_scbuf_ecc_r2_d1] => :ff_dram_sc_bank1_dram_scbuf_ecc_r2_d1
  port [:ff_dram_sc_bank1, :scbuf_dram_wr_data_r5_d1] => :ff_dram_sc_bank1_scbuf_dram_wr_data_r5_d1
  port [:ff_dram_sc_bank1, :scbuf_dram_data_vld_r5_d1] => :scbuf1_dram13_data_vld_r5_d1
  port [:ff_dram_sc_bank1, :scbuf_dram_data_mecc_r5_d1] => :scbuf1_dram13_data_mecc_r5_d1
  port [:ff_dram_sc_bank1, :sctag_dram_rd_req_d1] => :sctag1_dram13_rd_req_d1
  port [:ff_dram_sc_bank1, :sctag_dram_rd_dummy_req_d1] => :sctag1_dram13_rd_dummy_req_d1
  port [:ff_dram_sc_bank1, :sctag_dram_rd_req_id_d1] => :ff_dram_sc_bank1_sctag_dram_rd_req_id_d1
  port [:ff_dram_sc_bank1, :sctag_dram_addr_d1] => :ff_dram_sc_bank1_sctag_dram_addr_d1
  port [:ff_dram_sc_bank1, :sctag_dram_wr_req_d1] => :sctag1_dram13_wr_req_d1
  port [:ff_dram_sc_bank1, :dram_sctag_rd_ack_d1] => :dram13_sctag1_rd_ack_d1
  port [:ff_dram_sc_bank1, :dram_sctag_wr_ack_d1] => :dram13_sctag1_wr_ack_d1
  port [:ff_dram_sc_bank1, :dram_sctag_chunk_id_r0_d1] => :ff_dram_sc_bank1_dram_sctag_chunk_id_r0_d1
  port [:ff_dram_sc_bank1, :dram_sctag_data_vld_r0_d1] => :dram13_sctag1_data_vld_r0_d1
  port [:ff_dram_sc_bank1, :dram_sctag_rd_req_id_r0_d1] => :ff_dram_sc_bank1_dram_sctag_rd_req_id_r0_d1
  port [:ff_dram_sc_bank1, :dram_sctag_secc_err_r2_d1] => :dram13_sctag1_secc_err_r2_d1
  port [:ff_dram_sc_bank1, :dram_sctag_mecc_err_r2_d1] => :dram13_sctag1_mecc_err_r2_d1
  port [:ff_dram_sc_bank1, :dram_sctag_scb_mecc_err_d1] => :dram13_sctag1_scb_mecc_err_d1
  port [:ff_dram_sc_bank1, :dram_sctag_scb_secc_err_d1] => :dram13_sctag1_scb_secc_err_d1
  port [:ff_dram_sc_bank1, :so] => :rdram1_rbot2_so
  port :dram13_scbuf1_data_r2 => [:ff_dram_sc_bank1, :dram_scbuf_data_r2]
  port :dram13_scbuf1_ecc_r2 => [:ff_dram_sc_bank1, :dram_scbuf_ecc_r2]
  port :scbuf1_dram13_wr_data_r5_buf3 => [:ff_dram_sc_bank1, :scbuf_dram_wr_data_r5]
  port :scbuf1_dram13_data_vld_r5_buf3 => [:ff_dram_sc_bank1, :scbuf_dram_data_vld_r5]
  port :scbuf1_dram13_data_mecc_r5_buf3 => [:ff_dram_sc_bank1, :scbuf_dram_data_mecc_r5]
  port :sctag1_dram13_rd_req_buf3 => [:ff_dram_sc_bank1, :sctag_dram_rd_req]
  port :sctag1_dram13_rd_dummy_req_buf3 => [:ff_dram_sc_bank1, :sctag_dram_rd_dummy_req]
  port :sctag1_dram13_rd_req_id_buf3 => [:ff_dram_sc_bank1, :sctag_dram_rd_req_id]
  port :sctag1_dram13_addr_buf3 => [:ff_dram_sc_bank1, :sctag_dram_addr]
  port :sctag1_dram13_wr_req_buf3 => [:ff_dram_sc_bank1, :sctag_dram_wr_req]
  port :dram13_sctag1_rd_ack => [:ff_dram_sc_bank1, :dram_sctag_rd_ack]
  port :dram13_sctag1_wr_ack => [:ff_dram_sc_bank1, :dram_sctag_wr_ack]
  port :dram13_sctag1_chunk_id_r0 => [:ff_dram_sc_bank1, :dram_sctag_chunk_id_r0]
  port :dram13_sctag1_data_vld_r0 => [:ff_dram_sc_bank1, :dram_sctag_data_vld_r0]
  port :dram13_sctag1_rd_req_id_r0 => [:ff_dram_sc_bank1, :dram_sctag_rd_req_id_r0]
  port :dram13_sctag1_secc_err_r2 => [:ff_dram_sc_bank1, :dram_sctag_secc_err_r2]
  port :dram13_sctag1_mecc_err_r2 => [:ff_dram_sc_bank1, :dram_sctag_mecc_err_r2]
  port :dram13_sctag1_scb_mecc_err => [:ff_dram_sc_bank1, :dram_sctag_scb_mecc_err]
  port :dram13_sctag1_scb_secc_err => [:ff_dram_sc_bank1, :dram_sctag_scb_secc_err]
  port :ccx_rclk => [:ff_dram_sc_bank1, :rclk]
  port :rbot_rdram1_so => [:ff_dram_sc_bank1, :si]
  port :global_shift_enable => [:ff_dram_sc_bank1, :se]

  instance :ff_dram_sc_bank3, FfDramScBank3
  port [:ff_dram_sc_bank3, :dram_scbuf_data_r2_d1] => :ff_dram_sc_bank3_dram_scbuf_data_r2_d1
  port [:ff_dram_sc_bank3, :dram_scbuf_ecc_r2_d1] => :ff_dram_sc_bank3_dram_scbuf_ecc_r2_d1
  port [:ff_dram_sc_bank3, :scbuf_dram_wr_data_r5_d1] => :ff_dram_sc_bank3_scbuf_dram_wr_data_r5_d1
  port [:ff_dram_sc_bank3, :scbuf_dram_data_vld_r5_d1] => :scbuf3_dram13_data_vld_r5_d1
  port [:ff_dram_sc_bank3, :scbuf_dram_data_mecc_r5_d1] => :scbuf3_dram13_data_mecc_r5_d1
  port [:ff_dram_sc_bank3, :sctag_dram_rd_req_d1] => :sctag3_dram13_rd_req_d1
  port [:ff_dram_sc_bank3, :sctag_dram_rd_dummy_req_d1] => :sctag3_dram13_rd_dummy_req_d1
  port [:ff_dram_sc_bank3, :sctag_dram_rd_req_id_d1] => :ff_dram_sc_bank3_sctag_dram_rd_req_id_d1
  port [:ff_dram_sc_bank3, :sctag_dram_addr_d1] => :ff_dram_sc_bank3_sctag_dram_addr_d1
  port [:ff_dram_sc_bank3, :sctag_dram_wr_req_d1] => :sctag3_dram13_wr_req_d1
  port [:ff_dram_sc_bank3, :dram_sctag_rd_ack_d1] => :dram13_sctag3_rd_ack_d1
  port [:ff_dram_sc_bank3, :dram_sctag_wr_ack_d1] => :dram13_sctag3_wr_ack_d1
  port [:ff_dram_sc_bank3, :dram_sctag_chunk_id_r0_d1] => :ff_dram_sc_bank3_dram_sctag_chunk_id_r0_d1
  port [:ff_dram_sc_bank3, :dram_sctag_data_vld_r0_d1] => :dram13_sctag3_data_vld_r0_d1
  port [:ff_dram_sc_bank3, :dram_sctag_rd_req_id_r0_d1] => :ff_dram_sc_bank3_dram_sctag_rd_req_id_r0_d1
  port [:ff_dram_sc_bank3, :dram_sctag_secc_err_r2_d1] => :dram13_sctag3_secc_err_r2_d1
  port [:ff_dram_sc_bank3, :dram_sctag_mecc_err_r2_d1] => :dram13_sctag3_mecc_err_r2_d1
  port [:ff_dram_sc_bank3, :dram_sctag_scb_mecc_err_d1] => :dram13_sctag3_scb_mecc_err_d1
  port [:ff_dram_sc_bank3, :dram_sctag_scb_secc_err_d1] => :dram13_sctag3_scb_secc_err_d1
  port [:ff_dram_sc_bank3, :so] => :rdram3_rbot_so
  port :dram13_scbuf3_data_r2 => [:ff_dram_sc_bank3, :dram_scbuf_data_r2]
  port :dram13_scbuf3_ecc_r2 => [:ff_dram_sc_bank3, :dram_scbuf_ecc_r2]
  port :scbuf3_dram13_wr_data_r5_buf3 => [:ff_dram_sc_bank3, :scbuf_dram_wr_data_r5]
  port :scbuf3_dram13_data_vld_r5_buf3 => [:ff_dram_sc_bank3, :scbuf_dram_data_vld_r5]
  port :scbuf3_dram13_data_mecc_r5_buf3 => [:ff_dram_sc_bank3, :scbuf_dram_data_mecc_r5]
  port :sctag3_dram13_rd_req_buf3 => [:ff_dram_sc_bank3, :sctag_dram_rd_req]
  port :sctag3_dram13_rd_dummy_req_buf3 => [:ff_dram_sc_bank3, :sctag_dram_rd_dummy_req]
  port :sctag3_dram13_rd_req_id_buf3 => [:ff_dram_sc_bank3, :sctag_dram_rd_req_id]
  port :sctag3_dram13_addr_buf3 => [:ff_dram_sc_bank3, :sctag_dram_addr]
  port :sctag3_dram13_wr_req_buf3 => [:ff_dram_sc_bank3, :sctag_dram_wr_req]
  port :dram13_sctag3_rd_ack => [:ff_dram_sc_bank3, :dram_sctag_rd_ack]
  port :dram13_sctag3_wr_ack => [:ff_dram_sc_bank3, :dram_sctag_wr_ack]
  port :dram13_sctag3_chunk_id_r0 => [:ff_dram_sc_bank3, :dram_sctag_chunk_id_r0]
  port :dram13_sctag3_data_vld_r0 => [:ff_dram_sc_bank3, :dram_sctag_data_vld_r0]
  port :dram13_sctag3_rd_req_id_r0 => [:ff_dram_sc_bank3, :dram_sctag_rd_req_id_r0]
  port :dram13_sctag3_secc_err_r2 => [:ff_dram_sc_bank3, :dram_sctag_secc_err_r2]
  port :dram13_sctag3_mecc_err_r2 => [:ff_dram_sc_bank3, :dram_sctag_mecc_err_r2]
  port :dram13_sctag3_scb_mecc_err => [:ff_dram_sc_bank3, :dram_sctag_scb_mecc_err]
  port :dram13_sctag3_scb_secc_err => [:ff_dram_sc_bank3, :dram_sctag_scb_secc_err]
  port :ccx_rclk => [:ff_dram_sc_bank3, :rclk]
  port :fpu_rdram3_so => [:ff_dram_sc_bank3, :si]
  port :global_shift_enable => [:ff_dram_sc_bank3, :se]

  instance :dram_sc_0_rep1, DramL2Buf2
  port [:dram_sc_0_rep1, :dram_scbuf_data_r2_buf] => :dram_sc_0_rep1_dram_scbuf_data_r2_buf
  port [:dram_sc_0_rep1, :dram_scbuf_ecc_r2_buf] => :dram_sc_0_rep1_dram_scbuf_ecc_r2_buf
  port [:dram_sc_0_rep1, :scbuf_dram_wr_data_r5_buf] => :dram_sc_0_rep1_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_0_rep1, :scbuf_dram_data_vld_r5_buf] => :scbuf0_dram02_data_vld_r5_buf3
  port [:dram_sc_0_rep1, :scbuf_dram_data_mecc_r5_buf] => :scbuf0_dram02_data_mecc_r5_buf3
  port [:dram_sc_0_rep1, :sctag_dram_rd_req_buf] => :sctag0_dram02_rd_req_buf3
  port [:dram_sc_0_rep1, :sctag_dram_rd_dummy_req_buf] => :sctag0_dram02_rd_dummy_req_buf3
  port [:dram_sc_0_rep1, :sctag_dram_rd_req_id_buf] => :dram_sc_0_rep1_sctag_dram_rd_req_id_buf
  port [:dram_sc_0_rep1, :sctag_dram_addr_buf] => :dram_sc_0_rep1_sctag_dram_addr_buf
  port [:dram_sc_0_rep1, :sctag_dram_wr_req_buf] => :sctag0_dram02_wr_req_buf3
  port [:dram_sc_0_rep1, :dram_sctag_rd_ack_buf] => :dram02_sctag0_rd_ack_buf1
  port [:dram_sc_0_rep1, :dram_sctag_wr_ack_buf] => :dram02_sctag0_wr_ack_buf1
  port [:dram_sc_0_rep1, :dram_sctag_chunk_id_r0_buf] => :dram_sc_0_rep1_dram_sctag_chunk_id_r0_buf
  port [:dram_sc_0_rep1, :dram_sctag_data_vld_r0_buf] => :dram02_sctag0_data_vld_r0_buf1
  port [:dram_sc_0_rep1, :dram_sctag_rd_req_id_r0_buf] => :dram_sc_0_rep1_dram_sctag_rd_req_id_r0_buf
  port [:dram_sc_0_rep1, :dram_sctag_secc_err_r2_buf] => :dram02_sctag0_secc_err_r2_buf1
  port [:dram_sc_0_rep1, :dram_sctag_mecc_err_r2_buf] => :dram02_sctag0_mecc_err_r2_buf1
  port [:dram_sc_0_rep1, :dram_sctag_scb_mecc_err_buf] => :dram02_sctag0_scb_mecc_err_buf1
  port [:dram_sc_0_rep1, :dram_sctag_scb_secc_err_buf] => :dram02_sctag0_scb_secc_err_buf1
  port :dram02_scbuf0_data_r2_d1 => [:dram_sc_0_rep1, :dram_scbuf_data_r2]
  port :dram02_scbuf0_ecc_r2_d1 => [:dram_sc_0_rep1, :dram_scbuf_ecc_r2]
  port :scbuf0_dram02_wr_data_r5_buf2 => [:dram_sc_0_rep1, :scbuf_dram_wr_data_r5]
  port :scbuf0_dram02_data_vld_r5_buf2 => [:dram_sc_0_rep1, :scbuf_dram_data_vld_r5]
  port :scbuf0_dram02_data_mecc_r5_buf2 => [:dram_sc_0_rep1, :scbuf_dram_data_mecc_r5]
  port :sctag0_dram02_rd_req_buf2 => [:dram_sc_0_rep1, :sctag_dram_rd_req]
  port :sctag0_dram02_rd_dummy_req_buf2 => [:dram_sc_0_rep1, :sctag_dram_rd_dummy_req]
  port :sctag0_dram02_rd_req_id_buf2 => [:dram_sc_0_rep1, :sctag_dram_rd_req_id]
  port :sctag0_dram02_addr_buf2 => [:dram_sc_0_rep1, :sctag_dram_addr]
  port :sctag0_dram02_wr_req_buf2 => [:dram_sc_0_rep1, :sctag_dram_wr_req]
  port :dram02_sctag0_rd_ack_d1 => [:dram_sc_0_rep1, :dram_sctag_rd_ack]
  port :dram02_sctag0_wr_ack_d1 => [:dram_sc_0_rep1, :dram_sctag_wr_ack]
  port :dram02_sctag0_chunk_id_r0_d1 => [:dram_sc_0_rep1, :dram_sctag_chunk_id_r0]
  port :dram02_sctag0_data_vld_r0_d1 => [:dram_sc_0_rep1, :dram_sctag_data_vld_r0]
  port :dram02_sctag0_rd_req_id_r0_d1 => [:dram_sc_0_rep1, :dram_sctag_rd_req_id_r0]
  port :dram02_sctag0_secc_err_r2_d1 => [:dram_sc_0_rep1, :dram_sctag_secc_err_r2]
  port :dram02_sctag0_mecc_err_r2_d1 => [:dram_sc_0_rep1, :dram_sctag_mecc_err_r2]
  port :dram02_sctag0_scb_mecc_err_d1 => [:dram_sc_0_rep1, :dram_sctag_scb_mecc_err]
  port :dram02_sctag0_scb_secc_err_d1 => [:dram_sc_0_rep1, :dram_sctag_scb_secc_err]

  instance :dram_sc_1_rep1, DramL2Buf2
  port [:dram_sc_1_rep1, :dram_scbuf_data_r2_buf] => :dram_sc_1_rep1_dram_scbuf_data_r2_buf
  port [:dram_sc_1_rep1, :dram_scbuf_ecc_r2_buf] => :dram_sc_1_rep1_dram_scbuf_ecc_r2_buf
  port [:dram_sc_1_rep1, :scbuf_dram_wr_data_r5_buf] => :dram_sc_1_rep1_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_1_rep1, :scbuf_dram_data_vld_r5_buf] => :scbuf1_dram13_data_vld_r5_buf3
  port [:dram_sc_1_rep1, :scbuf_dram_data_mecc_r5_buf] => :scbuf1_dram13_data_mecc_r5_buf3
  port [:dram_sc_1_rep1, :sctag_dram_rd_req_buf] => :sctag1_dram13_rd_req_buf3
  port [:dram_sc_1_rep1, :sctag_dram_rd_dummy_req_buf] => :sctag1_dram13_rd_dummy_req_buf3
  port [:dram_sc_1_rep1, :sctag_dram_rd_req_id_buf] => :dram_sc_1_rep1_sctag_dram_rd_req_id_buf
  port [:dram_sc_1_rep1, :sctag_dram_addr_buf] => :dram_sc_1_rep1_sctag_dram_addr_buf
  port [:dram_sc_1_rep1, :sctag_dram_wr_req_buf] => :sctag1_dram13_wr_req_buf3
  port [:dram_sc_1_rep1, :dram_sctag_rd_ack_buf] => :dram13_sctag1_rd_ack_buf1
  port [:dram_sc_1_rep1, :dram_sctag_wr_ack_buf] => :dram13_sctag1_wr_ack_buf1
  port [:dram_sc_1_rep1, :dram_sctag_chunk_id_r0_buf] => :dram_sc_1_rep1_dram_sctag_chunk_id_r0_buf
  port [:dram_sc_1_rep1, :dram_sctag_data_vld_r0_buf] => :dram13_sctag1_data_vld_r0_buf1
  port [:dram_sc_1_rep1, :dram_sctag_rd_req_id_r0_buf] => :dram_sc_1_rep1_dram_sctag_rd_req_id_r0_buf
  port [:dram_sc_1_rep1, :dram_sctag_secc_err_r2_buf] => :dram13_sctag1_secc_err_r2_buf1
  port [:dram_sc_1_rep1, :dram_sctag_mecc_err_r2_buf] => :dram13_sctag1_mecc_err_r2_buf1
  port [:dram_sc_1_rep1, :dram_sctag_scb_mecc_err_buf] => :dram13_sctag1_scb_mecc_err_buf1
  port [:dram_sc_1_rep1, :dram_sctag_scb_secc_err_buf] => :dram13_sctag1_scb_secc_err_buf1
  port :dram13_scbuf1_data_r2_d1 => [:dram_sc_1_rep1, :dram_scbuf_data_r2]
  port :dram13_scbuf1_ecc_r2_d1 => [:dram_sc_1_rep1, :dram_scbuf_ecc_r2]
  port :scbuf1_dram13_wr_data_r5_buf2 => [:dram_sc_1_rep1, :scbuf_dram_wr_data_r5]
  port :scbuf1_dram13_data_vld_r5_buf2 => [:dram_sc_1_rep1, :scbuf_dram_data_vld_r5]
  port :scbuf1_dram13_data_mecc_r5_buf2 => [:dram_sc_1_rep1, :scbuf_dram_data_mecc_r5]
  port :sctag1_dram13_rd_req_buf2 => [:dram_sc_1_rep1, :sctag_dram_rd_req]
  port :sctag1_dram13_rd_dummy_req_buf2 => [:dram_sc_1_rep1, :sctag_dram_rd_dummy_req]
  port :sctag1_dram13_rd_req_id_buf2 => [:dram_sc_1_rep1, :sctag_dram_rd_req_id]
  port :sctag1_dram13_addr_buf2 => [:dram_sc_1_rep1, :sctag_dram_addr]
  port :sctag1_dram13_wr_req_buf2 => [:dram_sc_1_rep1, :sctag_dram_wr_req]
  port :dram13_sctag1_rd_ack_d1 => [:dram_sc_1_rep1, :dram_sctag_rd_ack]
  port :dram13_sctag1_wr_ack_d1 => [:dram_sc_1_rep1, :dram_sctag_wr_ack]
  port :dram13_sctag1_chunk_id_r0_d1 => [:dram_sc_1_rep1, :dram_sctag_chunk_id_r0]
  port :dram13_sctag1_data_vld_r0_d1 => [:dram_sc_1_rep1, :dram_sctag_data_vld_r0]
  port :dram13_sctag1_rd_req_id_r0_d1 => [:dram_sc_1_rep1, :dram_sctag_rd_req_id_r0]
  port :dram13_sctag1_secc_err_r2_d1 => [:dram_sc_1_rep1, :dram_sctag_secc_err_r2]
  port :dram13_sctag1_mecc_err_r2_d1 => [:dram_sc_1_rep1, :dram_sctag_mecc_err_r2]
  port :dram13_sctag1_scb_mecc_err_d1 => [:dram_sc_1_rep1, :dram_sctag_scb_mecc_err]
  port :dram13_sctag1_scb_secc_err_d1 => [:dram_sc_1_rep1, :dram_sctag_scb_secc_err]

  instance :dram_sc_2_rep1, DramL2Buf2
  port [:dram_sc_2_rep1, :dram_scbuf_data_r2_buf] => :dram_sc_2_rep1_dram_scbuf_data_r2_buf
  port [:dram_sc_2_rep1, :dram_scbuf_ecc_r2_buf] => :dram_sc_2_rep1_dram_scbuf_ecc_r2_buf
  port [:dram_sc_2_rep1, :scbuf_dram_wr_data_r5_buf] => :dram_sc_2_rep1_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_2_rep1, :scbuf_dram_data_vld_r5_buf] => :scbuf2_dram02_data_vld_r5_buf3
  port [:dram_sc_2_rep1, :scbuf_dram_data_mecc_r5_buf] => :scbuf2_dram02_data_mecc_r5_buf3
  port [:dram_sc_2_rep1, :sctag_dram_rd_req_buf] => :sctag2_dram02_rd_req_buf3
  port [:dram_sc_2_rep1, :sctag_dram_rd_dummy_req_buf] => :sctag2_dram02_rd_dummy_req_buf3
  port [:dram_sc_2_rep1, :sctag_dram_rd_req_id_buf] => :dram_sc_2_rep1_sctag_dram_rd_req_id_buf
  port [:dram_sc_2_rep1, :sctag_dram_addr_buf] => :dram_sc_2_rep1_sctag_dram_addr_buf
  port [:dram_sc_2_rep1, :sctag_dram_wr_req_buf] => :sctag2_dram02_wr_req_buf3
  port [:dram_sc_2_rep1, :dram_sctag_rd_ack_buf] => :dram02_sctag2_rd_ack_buf1
  port [:dram_sc_2_rep1, :dram_sctag_wr_ack_buf] => :dram02_sctag2_wr_ack_buf1
  port [:dram_sc_2_rep1, :dram_sctag_chunk_id_r0_buf] => :dram_sc_2_rep1_dram_sctag_chunk_id_r0_buf
  port [:dram_sc_2_rep1, :dram_sctag_data_vld_r0_buf] => :dram02_sctag2_data_vld_r0_buf1
  port [:dram_sc_2_rep1, :dram_sctag_rd_req_id_r0_buf] => :dram_sc_2_rep1_dram_sctag_rd_req_id_r0_buf
  port [:dram_sc_2_rep1, :dram_sctag_secc_err_r2_buf] => :dram02_sctag2_secc_err_r2_buf1
  port [:dram_sc_2_rep1, :dram_sctag_mecc_err_r2_buf] => :dram02_sctag2_mecc_err_r2_buf1
  port [:dram_sc_2_rep1, :dram_sctag_scb_mecc_err_buf] => :dram02_sctag2_scb_mecc_err_buf1
  port [:dram_sc_2_rep1, :dram_sctag_scb_secc_err_buf] => :dram02_sctag2_scb_secc_err_buf1
  port :dram02_scbuf2_data_r2_d1 => [:dram_sc_2_rep1, :dram_scbuf_data_r2]
  port :dram02_scbuf2_ecc_r2_d1 => [:dram_sc_2_rep1, :dram_scbuf_ecc_r2]
  port :scbuf2_dram02_wr_data_r5_buf2 => [:dram_sc_2_rep1, :scbuf_dram_wr_data_r5]
  port :scbuf2_dram02_data_vld_r5_buf2 => [:dram_sc_2_rep1, :scbuf_dram_data_vld_r5]
  port :scbuf2_dram02_data_mecc_r5_buf2 => [:dram_sc_2_rep1, :scbuf_dram_data_mecc_r5]
  port :sctag2_dram02_rd_req_buf2 => [:dram_sc_2_rep1, :sctag_dram_rd_req]
  port :sctag2_dram02_rd_dummy_req_buf2 => [:dram_sc_2_rep1, :sctag_dram_rd_dummy_req]
  port :sctag2_dram02_rd_req_id_buf2 => [:dram_sc_2_rep1, :sctag_dram_rd_req_id]
  port :sctag2_dram02_addr_buf2 => [:dram_sc_2_rep1, :sctag_dram_addr]
  port :sctag2_dram02_wr_req_buf2 => [:dram_sc_2_rep1, :sctag_dram_wr_req]
  port :dram02_sctag2_rd_ack_d1 => [:dram_sc_2_rep1, :dram_sctag_rd_ack]
  port :dram02_sctag2_wr_ack_d1 => [:dram_sc_2_rep1, :dram_sctag_wr_ack]
  port :dram02_sctag2_chunk_id_r0_d1 => [:dram_sc_2_rep1, :dram_sctag_chunk_id_r0]
  port :dram02_sctag2_data_vld_r0_d1 => [:dram_sc_2_rep1, :dram_sctag_data_vld_r0]
  port :dram02_sctag2_rd_req_id_r0_d1 => [:dram_sc_2_rep1, :dram_sctag_rd_req_id_r0]
  port :dram02_sctag2_secc_err_r2_d1 => [:dram_sc_2_rep1, :dram_sctag_secc_err_r2]
  port :dram02_sctag2_mecc_err_r2_d1 => [:dram_sc_2_rep1, :dram_sctag_mecc_err_r2]
  port :dram02_sctag2_scb_mecc_err_d1 => [:dram_sc_2_rep1, :dram_sctag_scb_mecc_err]
  port :dram02_sctag2_scb_secc_err_d1 => [:dram_sc_2_rep1, :dram_sctag_scb_secc_err]

  instance :dram_sc_3_rep1, DramL2Buf2
  port [:dram_sc_3_rep1, :dram_scbuf_data_r2_buf] => :dram_sc_3_rep1_dram_scbuf_data_r2_buf
  port [:dram_sc_3_rep1, :dram_scbuf_ecc_r2_buf] => :dram_sc_3_rep1_dram_scbuf_ecc_r2_buf
  port [:dram_sc_3_rep1, :scbuf_dram_wr_data_r5_buf] => :dram_sc_3_rep1_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_3_rep1, :scbuf_dram_data_vld_r5_buf] => :scbuf3_dram13_data_vld_r5_buf3
  port [:dram_sc_3_rep1, :scbuf_dram_data_mecc_r5_buf] => :scbuf3_dram13_data_mecc_r5_buf3
  port [:dram_sc_3_rep1, :sctag_dram_rd_req_buf] => :sctag3_dram13_rd_req_buf3
  port [:dram_sc_3_rep1, :sctag_dram_rd_dummy_req_buf] => :sctag3_dram13_rd_dummy_req_buf3
  port [:dram_sc_3_rep1, :sctag_dram_rd_req_id_buf] => :dram_sc_3_rep1_sctag_dram_rd_req_id_buf
  port [:dram_sc_3_rep1, :sctag_dram_addr_buf] => :dram_sc_3_rep1_sctag_dram_addr_buf
  port [:dram_sc_3_rep1, :sctag_dram_wr_req_buf] => :sctag3_dram13_wr_req_buf3
  port [:dram_sc_3_rep1, :dram_sctag_rd_ack_buf] => :dram13_sctag3_rd_ack_buf1
  port [:dram_sc_3_rep1, :dram_sctag_wr_ack_buf] => :dram13_sctag3_wr_ack_buf1
  port [:dram_sc_3_rep1, :dram_sctag_chunk_id_r0_buf] => :dram_sc_3_rep1_dram_sctag_chunk_id_r0_buf
  port [:dram_sc_3_rep1, :dram_sctag_data_vld_r0_buf] => :dram13_sctag3_data_vld_r0_buf1
  port [:dram_sc_3_rep1, :dram_sctag_rd_req_id_r0_buf] => :dram_sc_3_rep1_dram_sctag_rd_req_id_r0_buf
  port [:dram_sc_3_rep1, :dram_sctag_secc_err_r2_buf] => :dram13_sctag3_secc_err_r2_buf1
  port [:dram_sc_3_rep1, :dram_sctag_mecc_err_r2_buf] => :dram13_sctag3_mecc_err_r2_buf1
  port [:dram_sc_3_rep1, :dram_sctag_scb_mecc_err_buf] => :dram13_sctag3_scb_mecc_err_buf1
  port [:dram_sc_3_rep1, :dram_sctag_scb_secc_err_buf] => :dram13_sctag3_scb_secc_err_buf1
  port :dram13_scbuf3_data_r2_d1 => [:dram_sc_3_rep1, :dram_scbuf_data_r2]
  port :dram13_scbuf3_ecc_r2_d1 => [:dram_sc_3_rep1, :dram_scbuf_ecc_r2]
  port :scbuf3_dram13_wr_data_r5_buf2 => [:dram_sc_3_rep1, :scbuf_dram_wr_data_r5]
  port :scbuf3_dram13_data_vld_r5_buf2 => [:dram_sc_3_rep1, :scbuf_dram_data_vld_r5]
  port :scbuf3_dram13_data_mecc_r5_buf2 => [:dram_sc_3_rep1, :scbuf_dram_data_mecc_r5]
  port :sctag3_dram13_rd_req_buf2 => [:dram_sc_3_rep1, :sctag_dram_rd_req]
  port :sctag3_dram13_rd_dummy_req_buf2 => [:dram_sc_3_rep1, :sctag_dram_rd_dummy_req]
  port :sctag3_dram13_rd_req_id_buf2 => [:dram_sc_3_rep1, :sctag_dram_rd_req_id]
  port :sctag3_dram13_addr_buf2 => [:dram_sc_3_rep1, :sctag_dram_addr]
  port :sctag3_dram13_wr_req_buf2 => [:dram_sc_3_rep1, :sctag_dram_wr_req]
  port :dram13_sctag3_rd_ack_d1 => [:dram_sc_3_rep1, :dram_sctag_rd_ack]
  port :dram13_sctag3_wr_ack_d1 => [:dram_sc_3_rep1, :dram_sctag_wr_ack]
  port :dram13_sctag3_chunk_id_r0_d1 => [:dram_sc_3_rep1, :dram_sctag_chunk_id_r0]
  port :dram13_sctag3_data_vld_r0_d1 => [:dram_sc_3_rep1, :dram_sctag_data_vld_r0]
  port :dram13_sctag3_rd_req_id_r0_d1 => [:dram_sc_3_rep1, :dram_sctag_rd_req_id_r0]
  port :dram13_sctag3_secc_err_r2_d1 => [:dram_sc_3_rep1, :dram_sctag_secc_err_r2]
  port :dram13_sctag3_mecc_err_r2_d1 => [:dram_sc_3_rep1, :dram_sctag_mecc_err_r2]
  port :dram13_sctag3_scb_mecc_err_d1 => [:dram_sc_3_rep1, :dram_sctag_scb_mecc_err]
  port :dram13_sctag3_scb_secc_err_d1 => [:dram_sc_3_rep1, :dram_sctag_scb_secc_err]

  instance :dram_sc_0_rep2, DramSc0Rep2
  port [:dram_sc_0_rep2, :dram_scbuf_data_r2_buf] => :dram_sc_0_rep2_dram_scbuf_data_r2_buf
  port [:dram_sc_0_rep2, :dram_scbuf_ecc_r2_buf] => :dram_sc_0_rep2_dram_scbuf_ecc_r2_buf
  port [:dram_sc_0_rep2, :scbuf_dram_wr_data_r5_buf] => :dram_sc_0_rep2_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_0_rep2, :scbuf_dram_data_vld_r5_buf] => :scbuf0_dram02_data_vld_r5_buf2
  port [:dram_sc_0_rep2, :scbuf_dram_data_mecc_r5_buf] => :scbuf0_dram02_data_mecc_r5_buf2
  port [:dram_sc_0_rep2, :sctag_dram_rd_req_buf] => :sctag0_dram02_rd_req_buf2
  port [:dram_sc_0_rep2, :sctag_dram_rd_dummy_req_buf] => :sctag0_dram02_rd_dummy_req_buf2
  port [:dram_sc_0_rep2, :sctag_dram_rd_req_id_buf] => :dram_sc_0_rep2_sctag_dram_rd_req_id_buf
  port [:dram_sc_0_rep2, :sctag_dram_addr_buf] => :dram_sc_0_rep2_sctag_dram_addr_buf
  port [:dram_sc_0_rep2, :sctag_dram_wr_req_buf] => :sctag0_dram02_wr_req_buf2
  port [:dram_sc_0_rep2, :dram_sctag_rd_ack_buf] => :dram02_sctag0_rd_ack_buf2
  port [:dram_sc_0_rep2, :dram_sctag_wr_ack_buf] => :dram02_sctag0_wr_ack_buf2
  port [:dram_sc_0_rep2, :dram_sctag_chunk_id_r0_buf] => :dram_sc_0_rep2_dram_sctag_chunk_id_r0_buf
  port [:dram_sc_0_rep2, :dram_sctag_data_vld_r0_buf] => :dram02_sctag0_data_vld_r0_buf2
  port [:dram_sc_0_rep2, :dram_sctag_rd_req_id_r0_buf] => :dram_sc_0_rep2_dram_sctag_rd_req_id_r0_buf
  port [:dram_sc_0_rep2, :dram_sctag_secc_err_r2_buf] => :dram02_sctag0_secc_err_r2_buf2
  port [:dram_sc_0_rep2, :dram_sctag_mecc_err_r2_buf] => :dram02_sctag0_mecc_err_r2_buf2
  port [:dram_sc_0_rep2, :dram_sctag_scb_mecc_err_buf] => :dram02_sctag0_scb_mecc_err_buf2
  port [:dram_sc_0_rep2, :dram_sctag_scb_secc_err_buf] => :dram02_sctag0_scb_secc_err_buf2
  port :dram02_scbuf0_data_r2_buf1 => [:dram_sc_0_rep2, :dram_scbuf_data_r2]
  port :dram02_scbuf0_ecc_r2_buf1 => [:dram_sc_0_rep2, :dram_scbuf_ecc_r2]
  port :scbuf0_dram02_wr_data_r5_buf1 => [:dram_sc_0_rep2, :scbuf_dram_wr_data_r5]
  port :scbuf0_dram02_data_vld_r5_buf1 => [:dram_sc_0_rep2, :scbuf_dram_data_vld_r5]
  port :scbuf0_dram02_data_mecc_r5_buf1 => [:dram_sc_0_rep2, :scbuf_dram_data_mecc_r5]
  port :sctag0_dram02_rd_req => [:dram_sc_0_rep2, :sctag_dram_rd_req]
  port :sctag0_dram02_rd_dummy_req => [:dram_sc_0_rep2, :sctag_dram_rd_dummy_req]
  port :sctag0_dram02_rd_req_id => [:dram_sc_0_rep2, :sctag_dram_rd_req_id]
  port :sctag0_dram02_addr => [:dram_sc_0_rep2, :sctag_dram_addr]
  port :sctag0_dram02_wr_req => [:dram_sc_0_rep2, :sctag_dram_wr_req]
  port :dram02_sctag0_rd_ack_buf1 => [:dram_sc_0_rep2, :dram_sctag_rd_ack]
  port :dram02_sctag0_wr_ack_buf1 => [:dram_sc_0_rep2, :dram_sctag_wr_ack]
  port :dram02_sctag0_chunk_id_r0_buf1 => [:dram_sc_0_rep2, :dram_sctag_chunk_id_r0]
  port :dram02_sctag0_data_vld_r0_buf1 => [:dram_sc_0_rep2, :dram_sctag_data_vld_r0]
  port :dram02_sctag0_rd_req_id_r0_buf1 => [:dram_sc_0_rep2, :dram_sctag_rd_req_id_r0]
  port :dram02_sctag0_secc_err_r2_buf1 => [:dram_sc_0_rep2, :dram_sctag_secc_err_r2]
  port :dram02_sctag0_mecc_err_r2_buf1 => [:dram_sc_0_rep2, :dram_sctag_mecc_err_r2]
  port :dram02_sctag0_scb_mecc_err_buf1 => [:dram_sc_0_rep2, :dram_sctag_scb_mecc_err]
  port :dram02_sctag0_scb_secc_err_buf1 => [:dram_sc_0_rep2, :dram_sctag_scb_secc_err]

  instance :dram_sc_1_rep2, DramSc1Rep2
  port [:dram_sc_1_rep2, :dram_scbuf_data_r2_buf] => :dram_sc_1_rep2_dram_scbuf_data_r2_buf
  port [:dram_sc_1_rep2, :dram_scbuf_ecc_r2_buf] => :dram_sc_1_rep2_dram_scbuf_ecc_r2_buf
  port [:dram_sc_1_rep2, :scbuf_dram_wr_data_r5_buf] => :dram_sc_1_rep2_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_1_rep2, :scbuf_dram_data_vld_r5_buf] => :scbuf1_dram13_data_vld_r5_buf2
  port [:dram_sc_1_rep2, :scbuf_dram_data_mecc_r5_buf] => :scbuf1_dram13_data_mecc_r5_buf2
  port [:dram_sc_1_rep2, :sctag_dram_rd_req_buf] => :sctag1_dram13_rd_req_buf2
  port [:dram_sc_1_rep2, :sctag_dram_rd_dummy_req_buf] => :sctag1_dram13_rd_dummy_req_buf2
  port [:dram_sc_1_rep2, :sctag_dram_rd_req_id_buf] => :dram_sc_1_rep2_sctag_dram_rd_req_id_buf
  port [:dram_sc_1_rep2, :sctag_dram_addr_buf] => :dram_sc_1_rep2_sctag_dram_addr_buf
  port [:dram_sc_1_rep2, :sctag_dram_wr_req_buf] => :sctag1_dram13_wr_req_buf2
  port [:dram_sc_1_rep2, :dram_sctag_rd_ack_buf] => :dram13_sctag1_rd_ack_buf2
  port [:dram_sc_1_rep2, :dram_sctag_wr_ack_buf] => :dram13_sctag1_wr_ack_buf2
  port [:dram_sc_1_rep2, :dram_sctag_chunk_id_r0_buf] => :dram_sc_1_rep2_dram_sctag_chunk_id_r0_buf
  port [:dram_sc_1_rep2, :dram_sctag_data_vld_r0_buf] => :dram13_sctag1_data_vld_r0_buf2
  port [:dram_sc_1_rep2, :dram_sctag_rd_req_id_r0_buf] => :dram_sc_1_rep2_dram_sctag_rd_req_id_r0_buf
  port [:dram_sc_1_rep2, :dram_sctag_secc_err_r2_buf] => :dram13_sctag1_secc_err_r2_buf2
  port [:dram_sc_1_rep2, :dram_sctag_mecc_err_r2_buf] => :dram13_sctag1_mecc_err_r2_buf2
  port [:dram_sc_1_rep2, :dram_sctag_scb_mecc_err_buf] => :dram13_sctag1_scb_mecc_err_buf2
  port [:dram_sc_1_rep2, :dram_sctag_scb_secc_err_buf] => :dram13_sctag1_scb_secc_err_buf2
  port :dram13_scbuf1_data_r2_buf1 => [:dram_sc_1_rep2, :dram_scbuf_data_r2]
  port :dram13_scbuf1_ecc_r2_buf1 => [:dram_sc_1_rep2, :dram_scbuf_ecc_r2]
  port :scbuf1_dram13_wr_data_r5_buf1 => [:dram_sc_1_rep2, :scbuf_dram_wr_data_r5]
  port :scbuf1_dram13_data_vld_r5_buf1 => [:dram_sc_1_rep2, :scbuf_dram_data_vld_r5]
  port :scbuf1_dram13_data_mecc_r5_buf1 => [:dram_sc_1_rep2, :scbuf_dram_data_mecc_r5]
  port :sctag1_dram13_rd_req => [:dram_sc_1_rep2, :sctag_dram_rd_req]
  port :sctag1_dram13_rd_dummy_req => [:dram_sc_1_rep2, :sctag_dram_rd_dummy_req]
  port :sctag1_dram13_rd_req_id => [:dram_sc_1_rep2, :sctag_dram_rd_req_id]
  port :sctag1_dram13_addr => [:dram_sc_1_rep2, :sctag_dram_addr]
  port :sctag1_dram13_wr_req => [:dram_sc_1_rep2, :sctag_dram_wr_req]
  port :dram13_sctag1_rd_ack_buf1 => [:dram_sc_1_rep2, :dram_sctag_rd_ack]
  port :dram13_sctag1_wr_ack_buf1 => [:dram_sc_1_rep2, :dram_sctag_wr_ack]
  port :dram13_sctag1_chunk_id_r0_buf1 => [:dram_sc_1_rep2, :dram_sctag_chunk_id_r0]
  port :dram13_sctag1_data_vld_r0_buf1 => [:dram_sc_1_rep2, :dram_sctag_data_vld_r0]
  port :dram13_sctag1_rd_req_id_r0_buf1 => [:dram_sc_1_rep2, :dram_sctag_rd_req_id_r0]
  port :dram13_sctag1_secc_err_r2_buf1 => [:dram_sc_1_rep2, :dram_sctag_secc_err_r2]
  port :dram13_sctag1_mecc_err_r2_buf1 => [:dram_sc_1_rep2, :dram_sctag_mecc_err_r2]
  port :dram13_sctag1_scb_mecc_err_buf1 => [:dram_sc_1_rep2, :dram_sctag_scb_mecc_err]
  port :dram13_sctag1_scb_secc_err_buf1 => [:dram_sc_1_rep2, :dram_sctag_scb_secc_err]

  instance :dram_sc_2_rep2, DramSc2Rep2
  port [:dram_sc_2_rep2, :dram_scbuf_data_r2_buf] => :dram_sc_2_rep2_dram_scbuf_data_r2_buf
  port [:dram_sc_2_rep2, :dram_scbuf_ecc_r2_buf] => :dram_sc_2_rep2_dram_scbuf_ecc_r2_buf
  port [:dram_sc_2_rep2, :scbuf_dram_wr_data_r5_buf] => :dram_sc_2_rep2_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_2_rep2, :scbuf_dram_data_vld_r5_buf] => :scbuf2_dram02_data_vld_r5_buf2
  port [:dram_sc_2_rep2, :scbuf_dram_data_mecc_r5_buf] => :scbuf2_dram02_data_mecc_r5_buf2
  port [:dram_sc_2_rep2, :sctag_dram_rd_req_buf] => :sctag2_dram02_rd_req_buf2
  port [:dram_sc_2_rep2, :sctag_dram_rd_dummy_req_buf] => :sctag2_dram02_rd_dummy_req_buf2
  port [:dram_sc_2_rep2, :sctag_dram_rd_req_id_buf] => :dram_sc_2_rep2_sctag_dram_rd_req_id_buf
  port [:dram_sc_2_rep2, :sctag_dram_addr_buf] => :dram_sc_2_rep2_sctag_dram_addr_buf
  port [:dram_sc_2_rep2, :sctag_dram_wr_req_buf] => :sctag2_dram02_wr_req_buf2
  port [:dram_sc_2_rep2, :dram_sctag_rd_ack_buf] => :dram02_sctag2_rd_ack_buf2
  port [:dram_sc_2_rep2, :dram_sctag_wr_ack_buf] => :dram02_sctag2_wr_ack_buf2
  port [:dram_sc_2_rep2, :dram_sctag_chunk_id_r0_buf] => :dram_sc_2_rep2_dram_sctag_chunk_id_r0_buf
  port [:dram_sc_2_rep2, :dram_sctag_data_vld_r0_buf] => :dram02_sctag2_data_vld_r0_buf2
  port [:dram_sc_2_rep2, :dram_sctag_rd_req_id_r0_buf] => :dram_sc_2_rep2_dram_sctag_rd_req_id_r0_buf
  port [:dram_sc_2_rep2, :dram_sctag_secc_err_r2_buf] => :dram02_sctag2_secc_err_r2_buf2
  port [:dram_sc_2_rep2, :dram_sctag_mecc_err_r2_buf] => :dram02_sctag2_mecc_err_r2_buf2
  port [:dram_sc_2_rep2, :dram_sctag_scb_mecc_err_buf] => :dram02_sctag2_scb_mecc_err_buf2
  port [:dram_sc_2_rep2, :dram_sctag_scb_secc_err_buf] => :dram02_sctag2_scb_secc_err_buf2
  port :dram02_scbuf2_data_r2_buf1 => [:dram_sc_2_rep2, :dram_scbuf_data_r2]
  port :dram02_scbuf2_ecc_r2_buf1 => [:dram_sc_2_rep2, :dram_scbuf_ecc_r2]
  port :scbuf2_dram02_wr_data_r5_buf1 => [:dram_sc_2_rep2, :scbuf_dram_wr_data_r5]
  port :scbuf2_dram02_data_vld_r5_buf1 => [:dram_sc_2_rep2, :scbuf_dram_data_vld_r5]
  port :scbuf2_dram02_data_mecc_r5_buf1 => [:dram_sc_2_rep2, :scbuf_dram_data_mecc_r5]
  port :sctag2_dram02_rd_req => [:dram_sc_2_rep2, :sctag_dram_rd_req]
  port :sctag2_dram02_rd_dummy_req => [:dram_sc_2_rep2, :sctag_dram_rd_dummy_req]
  port :sctag2_dram02_rd_req_id => [:dram_sc_2_rep2, :sctag_dram_rd_req_id]
  port :sctag2_dram02_addr => [:dram_sc_2_rep2, :sctag_dram_addr]
  port :sctag2_dram02_wr_req => [:dram_sc_2_rep2, :sctag_dram_wr_req]
  port :dram02_sctag2_rd_ack_buf1 => [:dram_sc_2_rep2, :dram_sctag_rd_ack]
  port :dram02_sctag2_wr_ack_buf1 => [:dram_sc_2_rep2, :dram_sctag_wr_ack]
  port :dram02_sctag2_chunk_id_r0_buf1 => [:dram_sc_2_rep2, :dram_sctag_chunk_id_r0]
  port :dram02_sctag2_data_vld_r0_buf1 => [:dram_sc_2_rep2, :dram_sctag_data_vld_r0]
  port :dram02_sctag2_rd_req_id_r0_buf1 => [:dram_sc_2_rep2, :dram_sctag_rd_req_id_r0]
  port :dram02_sctag2_secc_err_r2_buf1 => [:dram_sc_2_rep2, :dram_sctag_secc_err_r2]
  port :dram02_sctag2_mecc_err_r2_buf1 => [:dram_sc_2_rep2, :dram_sctag_mecc_err_r2]
  port :dram02_sctag2_scb_mecc_err_buf1 => [:dram_sc_2_rep2, :dram_sctag_scb_mecc_err]
  port :dram02_sctag2_scb_secc_err_buf1 => [:dram_sc_2_rep2, :dram_sctag_scb_secc_err]

  instance :dram_sc_3_rep2, DramSc3Rep2
  port [:dram_sc_3_rep2, :dram_scbuf_data_r2_buf] => :dram_sc_3_rep2_dram_scbuf_data_r2_buf
  port [:dram_sc_3_rep2, :dram_scbuf_ecc_r2_buf] => :dram_sc_3_rep2_dram_scbuf_ecc_r2_buf
  port [:dram_sc_3_rep2, :scbuf_dram_wr_data_r5_buf] => :dram_sc_3_rep2_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_3_rep2, :scbuf_dram_data_vld_r5_buf] => :scbuf3_dram13_data_vld_r5_buf2
  port [:dram_sc_3_rep2, :scbuf_dram_data_mecc_r5_buf] => :scbuf3_dram13_data_mecc_r5_buf2
  port [:dram_sc_3_rep2, :sctag_dram_rd_req_buf] => :sctag3_dram13_rd_req_buf2
  port [:dram_sc_3_rep2, :sctag_dram_rd_dummy_req_buf] => :sctag3_dram13_rd_dummy_req_buf2
  port [:dram_sc_3_rep2, :sctag_dram_rd_req_id_buf] => :dram_sc_3_rep2_sctag_dram_rd_req_id_buf
  port [:dram_sc_3_rep2, :sctag_dram_addr_buf] => :dram_sc_3_rep2_sctag_dram_addr_buf
  port [:dram_sc_3_rep2, :sctag_dram_wr_req_buf] => :sctag3_dram13_wr_req_buf2
  port [:dram_sc_3_rep2, :dram_sctag_rd_ack_buf] => :dram13_sctag3_rd_ack_buf2
  port [:dram_sc_3_rep2, :dram_sctag_wr_ack_buf] => :dram13_sctag3_wr_ack_buf2
  port [:dram_sc_3_rep2, :dram_sctag_chunk_id_r0_buf] => :dram_sc_3_rep2_dram_sctag_chunk_id_r0_buf
  port [:dram_sc_3_rep2, :dram_sctag_data_vld_r0_buf] => :dram13_sctag3_data_vld_r0_buf2
  port [:dram_sc_3_rep2, :dram_sctag_rd_req_id_r0_buf] => :dram_sc_3_rep2_dram_sctag_rd_req_id_r0_buf
  port [:dram_sc_3_rep2, :dram_sctag_secc_err_r2_buf] => :dram13_sctag3_secc_err_r2_buf2
  port [:dram_sc_3_rep2, :dram_sctag_mecc_err_r2_buf] => :dram13_sctag3_mecc_err_r2_buf2
  port [:dram_sc_3_rep2, :dram_sctag_scb_mecc_err_buf] => :dram13_sctag3_scb_mecc_err_buf2
  port [:dram_sc_3_rep2, :dram_sctag_scb_secc_err_buf] => :dram13_sctag3_scb_secc_err_buf2
  port :dram13_scbuf3_data_r2_buf1 => [:dram_sc_3_rep2, :dram_scbuf_data_r2]
  port :dram13_scbuf3_ecc_r2_buf1 => [:dram_sc_3_rep2, :dram_scbuf_ecc_r2]
  port :scbuf3_dram13_wr_data_r5_buf1 => [:dram_sc_3_rep2, :scbuf_dram_wr_data_r5]
  port :scbuf3_dram13_data_vld_r5_buf1 => [:dram_sc_3_rep2, :scbuf_dram_data_vld_r5]
  port :scbuf3_dram13_data_mecc_r5_buf1 => [:dram_sc_3_rep2, :scbuf_dram_data_mecc_r5]
  port :sctag3_dram13_rd_req => [:dram_sc_3_rep2, :sctag_dram_rd_req]
  port :sctag3_dram13_rd_dummy_req => [:dram_sc_3_rep2, :sctag_dram_rd_dummy_req]
  port :sctag3_dram13_rd_req_id => [:dram_sc_3_rep2, :sctag_dram_rd_req_id]
  port :sctag3_dram13_addr => [:dram_sc_3_rep2, :sctag_dram_addr]
  port :sctag3_dram13_wr_req => [:dram_sc_3_rep2, :sctag_dram_wr_req]
  port :dram13_sctag3_rd_ack_buf1 => [:dram_sc_3_rep2, :dram_sctag_rd_ack]
  port :dram13_sctag3_wr_ack_buf1 => [:dram_sc_3_rep2, :dram_sctag_wr_ack]
  port :dram13_sctag3_chunk_id_r0_buf1 => [:dram_sc_3_rep2, :dram_sctag_chunk_id_r0]
  port :dram13_sctag3_data_vld_r0_buf1 => [:dram_sc_3_rep2, :dram_sctag_data_vld_r0]
  port :dram13_sctag3_rd_req_id_r0_buf1 => [:dram_sc_3_rep2, :dram_sctag_rd_req_id_r0]
  port :dram13_sctag3_secc_err_r2_buf1 => [:dram_sc_3_rep2, :dram_sctag_secc_err_r2]
  port :dram13_sctag3_mecc_err_r2_buf1 => [:dram_sc_3_rep2, :dram_sctag_mecc_err_r2]
  port :dram13_sctag3_scb_mecc_err_buf1 => [:dram_sc_3_rep2, :dram_sctag_scb_mecc_err]
  port :dram13_sctag3_scb_secc_err_buf1 => [:dram_sc_3_rep2, :dram_sctag_scb_secc_err]

  instance :dram_sc_0_rep3, DramL2Buf2
  port [:dram_sc_0_rep3, :dram_scbuf_data_r2_buf] => :dram_sc_0_rep3_dram_scbuf_data_r2_buf
  port [:dram_sc_0_rep3, :dram_scbuf_ecc_r2_buf] => :dram_sc_0_rep3_dram_scbuf_ecc_r2_buf
  port [:dram_sc_0_rep3, :scbuf_dram_wr_data_r5_buf] => :dram_sc_0_rep3_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_0_rep3, :scbuf_dram_data_vld_r5_buf] => :scbuf0_dram02_data_vld_r5_buf1
  port [:dram_sc_0_rep3, :scbuf_dram_data_mecc_r5_buf] => :scbuf0_dram02_data_mecc_r5_buf1
  port :dram02_scbuf0_data_r2_buf2 => [:dram_sc_0_rep3, :dram_scbuf_data_r2]
  port :dram02_scbuf0_ecc_r2_buf2 => [:dram_sc_0_rep3, :dram_scbuf_ecc_r2]
  port :scbuf0_dram02_wr_data_r5 => [:dram_sc_0_rep3, :scbuf_dram_wr_data_r5]
  port :scbuf0_dram02_data_vld_r5 => [:dram_sc_0_rep3, :scbuf_dram_data_vld_r5]
  port :scbuf0_dram02_data_mecc_r5 => [:dram_sc_0_rep3, :scbuf_dram_data_mecc_r5]
  port :dram_sc_0_rep3_sctag_dram_rd_req => [:dram_sc_0_rep3, :sctag_dram_rd_req]
  port :dram_sc_0_rep3_sctag_dram_rd_dummy_req => [:dram_sc_0_rep3, :sctag_dram_rd_dummy_req]
  port :dram_sc_0_rep3_sctag_dram_rd_req_id => [:dram_sc_0_rep3, :sctag_dram_rd_req_id]
  port :dram_sc_0_rep3_sctag_dram_addr => [:dram_sc_0_rep3, :sctag_dram_addr]
  port :dram_sc_0_rep3_sctag_dram_wr_req => [:dram_sc_0_rep3, :sctag_dram_wr_req]
  port :dram_sc_0_rep3_dram_sctag_rd_ack => [:dram_sc_0_rep3, :dram_sctag_rd_ack]
  port :dram_sc_0_rep3_dram_sctag_wr_ack => [:dram_sc_0_rep3, :dram_sctag_wr_ack]
  port :dram_sc_0_rep3_dram_sctag_chunk_id_r0 => [:dram_sc_0_rep3, :dram_sctag_chunk_id_r0]
  port :dram_sc_0_rep3_dram_sctag_data_vld_r0 => [:dram_sc_0_rep3, :dram_sctag_data_vld_r0]
  port :dram_sc_0_rep3_dram_sctag_rd_req_id_r0 => [:dram_sc_0_rep3, :dram_sctag_rd_req_id_r0]
  port :dram_sc_0_rep3_dram_sctag_secc_err_r2 => [:dram_sc_0_rep3, :dram_sctag_secc_err_r2]
  port :dram_sc_0_rep3_dram_sctag_mecc_err_r2 => [:dram_sc_0_rep3, :dram_sctag_mecc_err_r2]
  port :dram_sc_0_rep3_dram_sctag_scb_mecc_err => [:dram_sc_0_rep3, :dram_sctag_scb_mecc_err]
  port :dram_sc_0_rep3_dram_sctag_scb_secc_err => [:dram_sc_0_rep3, :dram_sctag_scb_secc_err]

  instance :dram_sc_1_rep3, DramL2Buf2
  port [:dram_sc_1_rep3, :dram_scbuf_data_r2_buf] => :dram_sc_1_rep3_dram_scbuf_data_r2_buf
  port [:dram_sc_1_rep3, :dram_scbuf_ecc_r2_buf] => :dram_sc_1_rep3_dram_scbuf_ecc_r2_buf
  port [:dram_sc_1_rep3, :scbuf_dram_wr_data_r5_buf] => :dram_sc_1_rep3_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_1_rep3, :scbuf_dram_data_vld_r5_buf] => :scbuf1_dram13_data_vld_r5_buf1
  port [:dram_sc_1_rep3, :scbuf_dram_data_mecc_r5_buf] => :scbuf1_dram13_data_mecc_r5_buf1
  port :dram13_scbuf1_data_r2_buf2 => [:dram_sc_1_rep3, :dram_scbuf_data_r2]
  port :dram13_scbuf1_ecc_r2_buf2 => [:dram_sc_1_rep3, :dram_scbuf_ecc_r2]
  port :scbuf1_dram13_wr_data_r5 => [:dram_sc_1_rep3, :scbuf_dram_wr_data_r5]
  port :scbuf1_dram13_data_vld_r5 => [:dram_sc_1_rep3, :scbuf_dram_data_vld_r5]
  port :scbuf1_dram13_data_mecc_r5 => [:dram_sc_1_rep3, :scbuf_dram_data_mecc_r5]
  port :dram_sc_1_rep3_sctag_dram_rd_req => [:dram_sc_1_rep3, :sctag_dram_rd_req]
  port :dram_sc_1_rep3_sctag_dram_rd_dummy_req => [:dram_sc_1_rep3, :sctag_dram_rd_dummy_req]
  port :dram_sc_1_rep3_sctag_dram_rd_req_id => [:dram_sc_1_rep3, :sctag_dram_rd_req_id]
  port :dram_sc_1_rep3_sctag_dram_addr => [:dram_sc_1_rep3, :sctag_dram_addr]
  port :dram_sc_1_rep3_sctag_dram_wr_req => [:dram_sc_1_rep3, :sctag_dram_wr_req]
  port :dram_sc_1_rep3_dram_sctag_rd_ack => [:dram_sc_1_rep3, :dram_sctag_rd_ack]
  port :dram_sc_1_rep3_dram_sctag_wr_ack => [:dram_sc_1_rep3, :dram_sctag_wr_ack]
  port :dram_sc_1_rep3_dram_sctag_chunk_id_r0 => [:dram_sc_1_rep3, :dram_sctag_chunk_id_r0]
  port :dram_sc_1_rep3_dram_sctag_data_vld_r0 => [:dram_sc_1_rep3, :dram_sctag_data_vld_r0]
  port :dram_sc_1_rep3_dram_sctag_rd_req_id_r0 => [:dram_sc_1_rep3, :dram_sctag_rd_req_id_r0]
  port :dram_sc_1_rep3_dram_sctag_secc_err_r2 => [:dram_sc_1_rep3, :dram_sctag_secc_err_r2]
  port :dram_sc_1_rep3_dram_sctag_mecc_err_r2 => [:dram_sc_1_rep3, :dram_sctag_mecc_err_r2]
  port :dram_sc_1_rep3_dram_sctag_scb_mecc_err => [:dram_sc_1_rep3, :dram_sctag_scb_mecc_err]
  port :dram_sc_1_rep3_dram_sctag_scb_secc_err => [:dram_sc_1_rep3, :dram_sctag_scb_secc_err]

  instance :dram_sc_2_rep3, DramL2Buf2
  port [:dram_sc_2_rep3, :dram_scbuf_data_r2_buf] => :dram_sc_2_rep3_dram_scbuf_data_r2_buf
  port [:dram_sc_2_rep3, :dram_scbuf_ecc_r2_buf] => :dram_sc_2_rep3_dram_scbuf_ecc_r2_buf
  port [:dram_sc_2_rep3, :scbuf_dram_wr_data_r5_buf] => :dram_sc_2_rep3_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_2_rep3, :scbuf_dram_data_vld_r5_buf] => :scbuf2_dram02_data_vld_r5_buf1
  port [:dram_sc_2_rep3, :scbuf_dram_data_mecc_r5_buf] => :scbuf2_dram02_data_mecc_r5_buf1
  port :dram02_scbuf2_data_r2_buf2 => [:dram_sc_2_rep3, :dram_scbuf_data_r2]
  port :dram02_scbuf2_ecc_r2_buf2 => [:dram_sc_2_rep3, :dram_scbuf_ecc_r2]
  port :scbuf2_dram02_wr_data_r5 => [:dram_sc_2_rep3, :scbuf_dram_wr_data_r5]
  port :scbuf2_dram02_data_vld_r5 => [:dram_sc_2_rep3, :scbuf_dram_data_vld_r5]
  port :scbuf2_dram02_data_mecc_r5 => [:dram_sc_2_rep3, :scbuf_dram_data_mecc_r5]
  port :dram_sc_2_rep3_sctag_dram_rd_req => [:dram_sc_2_rep3, :sctag_dram_rd_req]
  port :dram_sc_2_rep3_sctag_dram_rd_dummy_req => [:dram_sc_2_rep3, :sctag_dram_rd_dummy_req]
  port :dram_sc_2_rep3_sctag_dram_rd_req_id => [:dram_sc_2_rep3, :sctag_dram_rd_req_id]
  port :dram_sc_2_rep3_sctag_dram_addr => [:dram_sc_2_rep3, :sctag_dram_addr]
  port :dram_sc_2_rep3_sctag_dram_wr_req => [:dram_sc_2_rep3, :sctag_dram_wr_req]
  port :dram_sc_2_rep3_dram_sctag_rd_ack => [:dram_sc_2_rep3, :dram_sctag_rd_ack]
  port :dram_sc_2_rep3_dram_sctag_wr_ack => [:dram_sc_2_rep3, :dram_sctag_wr_ack]
  port :dram_sc_2_rep3_dram_sctag_chunk_id_r0 => [:dram_sc_2_rep3, :dram_sctag_chunk_id_r0]
  port :dram_sc_2_rep3_dram_sctag_data_vld_r0 => [:dram_sc_2_rep3, :dram_sctag_data_vld_r0]
  port :dram_sc_2_rep3_dram_sctag_rd_req_id_r0 => [:dram_sc_2_rep3, :dram_sctag_rd_req_id_r0]
  port :dram_sc_2_rep3_dram_sctag_secc_err_r2 => [:dram_sc_2_rep3, :dram_sctag_secc_err_r2]
  port :dram_sc_2_rep3_dram_sctag_mecc_err_r2 => [:dram_sc_2_rep3, :dram_sctag_mecc_err_r2]
  port :dram_sc_2_rep3_dram_sctag_scb_mecc_err => [:dram_sc_2_rep3, :dram_sctag_scb_mecc_err]
  port :dram_sc_2_rep3_dram_sctag_scb_secc_err => [:dram_sc_2_rep3, :dram_sctag_scb_secc_err]

  instance :dram_sc_3_rep3, DramL2Buf2
  port [:dram_sc_3_rep3, :dram_scbuf_data_r2_buf] => :dram_sc_3_rep3_dram_scbuf_data_r2_buf
  port [:dram_sc_3_rep3, :dram_scbuf_ecc_r2_buf] => :dram_sc_3_rep3_dram_scbuf_ecc_r2_buf
  port [:dram_sc_3_rep3, :scbuf_dram_wr_data_r5_buf] => :dram_sc_3_rep3_scbuf_dram_wr_data_r5_buf
  port [:dram_sc_3_rep3, :scbuf_dram_data_vld_r5_buf] => :scbuf3_dram13_data_vld_r5_buf1
  port [:dram_sc_3_rep3, :scbuf_dram_data_mecc_r5_buf] => :scbuf3_dram13_data_mecc_r5_buf1
  port :dram13_scbuf3_data_r2_buf2 => [:dram_sc_3_rep3, :dram_scbuf_data_r2]
  port :dram13_scbuf3_ecc_r2_buf2 => [:dram_sc_3_rep3, :dram_scbuf_ecc_r2]
  port :scbuf3_dram13_wr_data_r5 => [:dram_sc_3_rep3, :scbuf_dram_wr_data_r5]
  port :scbuf3_dram13_data_vld_r5 => [:dram_sc_3_rep3, :scbuf_dram_data_vld_r5]
  port :scbuf3_dram13_data_mecc_r5 => [:dram_sc_3_rep3, :scbuf_dram_data_mecc_r5]
  port :dram_sc_3_rep3_sctag_dram_rd_req => [:dram_sc_3_rep3, :sctag_dram_rd_req]
  port :dram_sc_3_rep3_sctag_dram_rd_dummy_req => [:dram_sc_3_rep3, :sctag_dram_rd_dummy_req]
  port :dram_sc_3_rep3_sctag_dram_rd_req_id => [:dram_sc_3_rep3, :sctag_dram_rd_req_id]
  port :dram_sc_3_rep3_sctag_dram_addr => [:dram_sc_3_rep3, :sctag_dram_addr]
  port :dram_sc_3_rep3_sctag_dram_wr_req => [:dram_sc_3_rep3, :sctag_dram_wr_req]
  port :dram_sc_3_rep3_dram_sctag_rd_ack => [:dram_sc_3_rep3, :dram_sctag_rd_ack]
  port :dram_sc_3_rep3_dram_sctag_wr_ack => [:dram_sc_3_rep3, :dram_sctag_wr_ack]
  port :dram_sc_3_rep3_dram_sctag_chunk_id_r0 => [:dram_sc_3_rep3, :dram_sctag_chunk_id_r0]
  port :dram_sc_3_rep3_dram_sctag_data_vld_r0 => [:dram_sc_3_rep3, :dram_sctag_data_vld_r0]
  port :dram_sc_3_rep3_dram_sctag_rd_req_id_r0 => [:dram_sc_3_rep3, :dram_sctag_rd_req_id_r0]
  port :dram_sc_3_rep3_dram_sctag_secc_err_r2 => [:dram_sc_3_rep3, :dram_sctag_secc_err_r2]
  port :dram_sc_3_rep3_dram_sctag_mecc_err_r2 => [:dram_sc_3_rep3, :dram_sctag_mecc_err_r2]
  port :dram_sc_3_rep3_dram_sctag_scb_mecc_err => [:dram_sc_3_rep3, :dram_sctag_scb_mecc_err]
  port :dram_sc_3_rep3_dram_sctag_scb_secc_err => [:dram_sc_3_rep3, :dram_sctag_scb_secc_err]

  instance :ff_jbi_sc0_1, FfJbiSc01
  port [:ff_jbi_sc0_1, :jbi_sctag_req_d1] => :ff_jbi_sc0_1_jbi_sctag_req_d1
  port [:ff_jbi_sc0_1, :scbuf_jbi_data_d1] => :ff_jbi_sc0_1_scbuf_jbi_data_d1
  port [:ff_jbi_sc0_1, :jbi_scbuf_ecc_d1] => :ff_jbi_sc0_1_jbi_scbuf_ecc_d1
  port [:ff_jbi_sc0_1, :jbi_sctag_req_vld_d1] => :jbi_sctag0_req_vld_d1
  port [:ff_jbi_sc0_1, :scbuf_jbi_ctag_vld_d1] => :scbuf0_jbi_ctag_vld_d2
  port [:ff_jbi_sc0_1, :scbuf_jbi_ue_err_d1] => :scbuf0_jbi_ue_err_d2
  port [:ff_jbi_sc0_1, :sctag_jbi_iq_dequeue_d1] => :sctag0_jbi_iq_dequeue_d2
  port [:ff_jbi_sc0_1, :sctag_jbi_wib_dequeue_d1] => :sctag0_jbi_wib_dequeue_d2
  port [:ff_jbi_sc0_1, :sctag_jbi_por_req_d1] => :sctag0_jbi_por_req_d2
  port [:ff_jbi_sc0_1, :so] => :rsc01_rsc11_so
  port :jbi_sctag0_req => [:ff_jbi_sc0_1, :jbi_sctag_req]
  port :scbuf0_jbi_data_d1_buf1 => [:ff_jbi_sc0_1, :scbuf_jbi_data]
  port :jbi_scbuf0_ecc => [:ff_jbi_sc0_1, :jbi_scbuf_ecc]
  port :jbi_sctag0_req_vld => [:ff_jbi_sc0_1, :jbi_sctag_req_vld]
  port :scbuf0_jbi_ctag_vld_d1_buf1 => [:ff_jbi_sc0_1, :scbuf_jbi_ctag_vld]
  port :scbuf0_jbi_ue_err_d1_buf1 => [:ff_jbi_sc0_1, :scbuf_jbi_ue_err]
  port :sctag0_jbi_iq_dequeue_d1_buf1 => [:ff_jbi_sc0_1, :sctag_jbi_iq_dequeue]
  port :sctag0_jbi_wib_dequeue_d1_buf1 => [:ff_jbi_sc0_1, :sctag_jbi_wib_dequeue]
  port :sctag0_jbi_por_req_d1_buf1 => [:ff_jbi_sc0_1, :sctag_jbi_por_req]
  port :ccx_rclk => [:ff_jbi_sc0_1, :rclk]
  port :rsc12_rsc01_so => [:ff_jbi_sc0_1, :si]
  port :global_shift_enable => [:ff_jbi_sc0_1, :se]

  instance :ff_jbi_sc1_1, FfJbiSc11
  port [:ff_jbi_sc1_1, :jbi_sctag_req_d1] => :ff_jbi_sc1_1_jbi_sctag_req_d1
  port [:ff_jbi_sc1_1, :scbuf_jbi_data_d1] => :ff_jbi_sc1_1_scbuf_jbi_data_d1
  port [:ff_jbi_sc1_1, :jbi_scbuf_ecc_d1] => :ff_jbi_sc1_1_jbi_scbuf_ecc_d1
  port [:ff_jbi_sc1_1, :jbi_sctag_req_vld_d1] => :jbi_sctag1_req_vld_d1
  port [:ff_jbi_sc1_1, :scbuf_jbi_ctag_vld_d1] => :scbuf1_jbi_ctag_vld_d2
  port [:ff_jbi_sc1_1, :scbuf_jbi_ue_err_d1] => :scbuf1_jbi_ue_err_d2
  port [:ff_jbi_sc1_1, :sctag_jbi_iq_dequeue_d1] => :sctag1_jbi_iq_dequeue_d2
  port [:ff_jbi_sc1_1, :sctag_jbi_wib_dequeue_d1] => :sctag1_jbi_wib_dequeue_d2
  port [:ff_jbi_sc1_1, :sctag_jbi_por_req_d1] => :sctag1_jbi_por_req_d2
  port [:ff_jbi_sc1_1, :so] => :rsc11_rsc21_so
  port :jbi_sctag1_req => [:ff_jbi_sc1_1, :jbi_sctag_req]
  port :scbuf1_jbi_data_d1_buf1 => [:ff_jbi_sc1_1, :scbuf_jbi_data]
  port :jbi_scbuf1_ecc => [:ff_jbi_sc1_1, :jbi_scbuf_ecc]
  port :jbi_sctag1_req_vld => [:ff_jbi_sc1_1, :jbi_sctag_req_vld]
  port :scbuf1_jbi_ctag_vld_d1_buf1 => [:ff_jbi_sc1_1, :scbuf_jbi_ctag_vld]
  port :scbuf1_jbi_ue_err_d1_buf1 => [:ff_jbi_sc1_1, :scbuf_jbi_ue_err]
  port :sctag1_jbi_iq_dequeue_d1_buf1 => [:ff_jbi_sc1_1, :sctag_jbi_iq_dequeue]
  port :sctag1_jbi_wib_dequeue_d1_buf1 => [:ff_jbi_sc1_1, :sctag_jbi_wib_dequeue]
  port :sctag1_jbi_por_req_d1_buf1 => [:ff_jbi_sc1_1, :sctag_jbi_por_req]
  port :ccx_rclk => [:ff_jbi_sc1_1, :rclk]
  port :rsc01_rsc11_so => [:ff_jbi_sc1_1, :si]
  port :global_shift_enable => [:ff_jbi_sc1_1, :se]

  instance :ff_jbi_sc2_1, FfJbiSc21
  port [:ff_jbi_sc2_1, :jbi_sctag_req_d1] => :ff_jbi_sc2_1_jbi_sctag_req_d1
  port [:ff_jbi_sc2_1, :scbuf_jbi_data_d1] => :ff_jbi_sc2_1_scbuf_jbi_data_d1
  port [:ff_jbi_sc2_1, :jbi_scbuf_ecc_d1] => :ff_jbi_sc2_1_jbi_scbuf_ecc_d1
  port [:ff_jbi_sc2_1, :jbi_sctag_req_vld_d1] => :jbi_sctag2_req_vld_d1
  port [:ff_jbi_sc2_1, :scbuf_jbi_ctag_vld_d1] => :scbuf2_jbi_ctag_vld_d2
  port [:ff_jbi_sc2_1, :scbuf_jbi_ue_err_d1] => :scbuf2_jbi_ue_err_d2
  port [:ff_jbi_sc2_1, :sctag_jbi_iq_dequeue_d1] => :sctag2_jbi_iq_dequeue_d2
  port [:ff_jbi_sc2_1, :sctag_jbi_wib_dequeue_d1] => :sctag2_jbi_wib_dequeue_d2
  port [:ff_jbi_sc2_1, :sctag_jbi_por_req_d1] => :sctag2_jbi_por_req_d2
  port [:ff_jbi_sc2_1, :so] => :rsc21_rsc31_so
  port :jbi_sctag2_req => [:ff_jbi_sc2_1, :jbi_sctag_req]
  port :scbuf2_jbi_data_d1_buf1 => [:ff_jbi_sc2_1, :scbuf_jbi_data]
  port :jbi_scbuf2_ecc => [:ff_jbi_sc2_1, :jbi_scbuf_ecc]
  port :jbi_sctag2_req_vld => [:ff_jbi_sc2_1, :jbi_sctag_req_vld]
  port :scbuf2_jbi_ctag_vld_d1_buf1 => [:ff_jbi_sc2_1, :scbuf_jbi_ctag_vld]
  port :scbuf2_jbi_ue_err_d1_buf1 => [:ff_jbi_sc2_1, :scbuf_jbi_ue_err]
  port :sctag2_jbi_iq_dequeue_d1_buf1 => [:ff_jbi_sc2_1, :sctag_jbi_iq_dequeue]
  port :sctag2_jbi_wib_dequeue_d1_buf1 => [:ff_jbi_sc2_1, :sctag_jbi_wib_dequeue]
  port :sctag2_jbi_por_req_d1_buf1 => [:ff_jbi_sc2_1, :sctag_jbi_por_req]
  port :ccx_rclk => [:ff_jbi_sc2_1, :rclk]
  port :rsc11_rsc21_so => [:ff_jbi_sc2_1, :si]
  port :global_shift_enable => [:ff_jbi_sc2_1, :se]

  instance :ff_jbi_sc3_1, FfJbiSc31
  port [:ff_jbi_sc3_1, :jbi_sctag_req_d1] => :ff_jbi_sc3_1_jbi_sctag_req_d1
  port [:ff_jbi_sc3_1, :scbuf_jbi_data_d1] => :ff_jbi_sc3_1_scbuf_jbi_data_d1
  port [:ff_jbi_sc3_1, :jbi_scbuf_ecc_d1] => :ff_jbi_sc3_1_jbi_scbuf_ecc_d1
  port [:ff_jbi_sc3_1, :jbi_sctag_req_vld_d1] => :jbi_sctag3_req_vld_d1
  port [:ff_jbi_sc3_1, :scbuf_jbi_ctag_vld_d1] => :scbuf3_jbi_ctag_vld_d2
  port [:ff_jbi_sc3_1, :scbuf_jbi_ue_err_d1] => :scbuf3_jbi_ue_err_d2
  port [:ff_jbi_sc3_1, :sctag_jbi_iq_dequeue_d1] => :sctag3_jbi_iq_dequeue_d2
  port [:ff_jbi_sc3_1, :sctag_jbi_wib_dequeue_d1] => :sctag3_jbi_wib_dequeue_d2
  port [:ff_jbi_sc3_1, :sctag_jbi_por_req_d1] => :sctag3_jbi_por_req_d2
  port [:ff_jbi_sc3_1, :so] => :rsc21_rsc32_so
  port :jbi_sctag3_req => [:ff_jbi_sc3_1, :jbi_sctag_req]
  port :scbuf3_jbi_data_d1_buf1 => [:ff_jbi_sc3_1, :scbuf_jbi_data]
  port :jbi_scbuf3_ecc => [:ff_jbi_sc3_1, :jbi_scbuf_ecc]
  port :jbi_sctag3_req_vld => [:ff_jbi_sc3_1, :jbi_sctag_req_vld]
  port :scbuf3_jbi_ctag_vld_d1_buf1 => [:ff_jbi_sc3_1, :scbuf_jbi_ctag_vld]
  port :scbuf3_jbi_ue_err_d1_buf1 => [:ff_jbi_sc3_1, :scbuf_jbi_ue_err]
  port :sctag3_jbi_iq_dequeue_d1_buf1 => [:ff_jbi_sc3_1, :sctag_jbi_iq_dequeue]
  port :sctag3_jbi_wib_dequeue_d1_buf1 => [:ff_jbi_sc3_1, :sctag_jbi_wib_dequeue]
  port :sctag3_jbi_por_req_d1_buf1 => [:ff_jbi_sc3_1, :sctag_jbi_por_req]
  port :ccx_rclk => [:ff_jbi_sc3_1, :rclk]
  port :rsc21_rsc31_so => [:ff_jbi_sc3_1, :si]
  port :global_shift_enable => [:ff_jbi_sc3_1, :se]

  instance :rep_jbi_sc0_1, JbiL2Buf2
  port [:rep_jbi_sc0_1, :jbi_sctag_req_buf] => :rep_jbi_sc0_1_jbi_sctag_req_buf
  port [:rep_jbi_sc0_1, :scbuf_jbi_data_buf] => :rep_jbi_sc0_1_scbuf_jbi_data_buf
  port [:rep_jbi_sc0_1, :jbi_scbuf_ecc_buf] => :rep_jbi_sc0_1_jbi_scbuf_ecc_buf
  port [:rep_jbi_sc0_1, :jbi_sctag_req_vld_buf] => :jbi_sctag0_req_vld_d1_buf1
  port [:rep_jbi_sc0_1, :scbuf_jbi_ctag_vld_buf] => :scbuf0_jbi_ctag_vld_d1_buf1
  port [:rep_jbi_sc0_1, :scbuf_jbi_ue_err_buf] => :scbuf0_jbi_ue_err_d1_buf1
  port [:rep_jbi_sc0_1, :sctag_jbi_iq_dequeue_buf] => :sctag0_jbi_iq_dequeue_d1_buf1
  port [:rep_jbi_sc0_1, :sctag_jbi_wib_dequeue_buf] => :sctag0_jbi_wib_dequeue_d1_buf1
  port [:rep_jbi_sc0_1, :sctag_jbi_por_req_buf] => :sctag0_jbi_por_req_d1_buf1
  port :jbi_sctag0_req_d1 => [:rep_jbi_sc0_1, :jbi_sctag_req]
  port :scbuf0_jbi_data_d1 => [:rep_jbi_sc0_1, :scbuf_jbi_data]
  port :jbi_scbuf0_ecc_d1 => [:rep_jbi_sc0_1, :jbi_scbuf_ecc]
  port :jbi_sctag0_req_vld_d1 => [:rep_jbi_sc0_1, :jbi_sctag_req_vld]
  port :scbuf0_jbi_ctag_vld_d1 => [:rep_jbi_sc0_1, :scbuf_jbi_ctag_vld]
  port :scbuf0_jbi_ue_err_d1 => [:rep_jbi_sc0_1, :scbuf_jbi_ue_err]
  port :sctag0_jbi_iq_dequeue_d1 => [:rep_jbi_sc0_1, :sctag_jbi_iq_dequeue]
  port :sctag0_jbi_wib_dequeue_d1 => [:rep_jbi_sc0_1, :sctag_jbi_wib_dequeue]
  port :sctag0_jbi_por_req_d1 => [:rep_jbi_sc0_1, :sctag_jbi_por_req]

  instance :rep_jbi_sc1_1, JbiL2Buf2
  port [:rep_jbi_sc1_1, :jbi_sctag_req_buf] => :rep_jbi_sc1_1_jbi_sctag_req_buf
  port [:rep_jbi_sc1_1, :scbuf_jbi_data_buf] => :rep_jbi_sc1_1_scbuf_jbi_data_buf
  port [:rep_jbi_sc1_1, :jbi_scbuf_ecc_buf] => :rep_jbi_sc1_1_jbi_scbuf_ecc_buf
  port [:rep_jbi_sc1_1, :jbi_sctag_req_vld_buf] => :jbi_sctag1_req_vld_d1_buf1
  port [:rep_jbi_sc1_1, :scbuf_jbi_ctag_vld_buf] => :scbuf1_jbi_ctag_vld_d1_buf1
  port [:rep_jbi_sc1_1, :scbuf_jbi_ue_err_buf] => :scbuf1_jbi_ue_err_d1_buf1
  port [:rep_jbi_sc1_1, :sctag_jbi_iq_dequeue_buf] => :sctag1_jbi_iq_dequeue_d1_buf1
  port [:rep_jbi_sc1_1, :sctag_jbi_wib_dequeue_buf] => :sctag1_jbi_wib_dequeue_d1_buf1
  port [:rep_jbi_sc1_1, :sctag_jbi_por_req_buf] => :sctag1_jbi_por_req_d1_buf1
  port :jbi_sctag1_req_d1 => [:rep_jbi_sc1_1, :jbi_sctag_req]
  port :scbuf1_jbi_data_d1 => [:rep_jbi_sc1_1, :scbuf_jbi_data]
  port :jbi_scbuf1_ecc_d1 => [:rep_jbi_sc1_1, :jbi_scbuf_ecc]
  port :jbi_sctag1_req_vld_d1 => [:rep_jbi_sc1_1, :jbi_sctag_req_vld]
  port :scbuf1_jbi_ctag_vld_d1 => [:rep_jbi_sc1_1, :scbuf_jbi_ctag_vld]
  port :scbuf1_jbi_ue_err_d1 => [:rep_jbi_sc1_1, :scbuf_jbi_ue_err]
  port :sctag1_jbi_iq_dequeue_d1 => [:rep_jbi_sc1_1, :sctag_jbi_iq_dequeue]
  port :sctag1_jbi_wib_dequeue_d1 => [:rep_jbi_sc1_1, :sctag_jbi_wib_dequeue]
  port :sctag1_jbi_por_req_d1 => [:rep_jbi_sc1_1, :sctag_jbi_por_req]

  instance :rep_jbi_sc2_1, JbiL2Buf2
  port [:rep_jbi_sc2_1, :jbi_sctag_req_buf] => :rep_jbi_sc2_1_jbi_sctag_req_buf
  port [:rep_jbi_sc2_1, :scbuf_jbi_data_buf] => :rep_jbi_sc2_1_scbuf_jbi_data_buf
  port [:rep_jbi_sc2_1, :jbi_scbuf_ecc_buf] => :rep_jbi_sc2_1_jbi_scbuf_ecc_buf
  port [:rep_jbi_sc2_1, :jbi_sctag_req_vld_buf] => :jbi_sctag2_req_vld_d1_buf1
  port [:rep_jbi_sc2_1, :scbuf_jbi_ctag_vld_buf] => :scbuf2_jbi_ctag_vld_d1_buf1
  port [:rep_jbi_sc2_1, :scbuf_jbi_ue_err_buf] => :scbuf2_jbi_ue_err_d1_buf1
  port [:rep_jbi_sc2_1, :sctag_jbi_iq_dequeue_buf] => :sctag2_jbi_iq_dequeue_d1_buf1
  port [:rep_jbi_sc2_1, :sctag_jbi_wib_dequeue_buf] => :sctag2_jbi_wib_dequeue_d1_buf1
  port [:rep_jbi_sc2_1, :sctag_jbi_por_req_buf] => :sctag2_jbi_por_req_d1_buf1
  port :jbi_sctag2_req_d1 => [:rep_jbi_sc2_1, :jbi_sctag_req]
  port :scbuf2_jbi_data_d1 => [:rep_jbi_sc2_1, :scbuf_jbi_data]
  port :jbi_scbuf2_ecc_d1 => [:rep_jbi_sc2_1, :jbi_scbuf_ecc]
  port :jbi_sctag2_req_vld_d1 => [:rep_jbi_sc2_1, :jbi_sctag_req_vld]
  port :scbuf2_jbi_ctag_vld_d1 => [:rep_jbi_sc2_1, :scbuf_jbi_ctag_vld]
  port :scbuf2_jbi_ue_err_d1 => [:rep_jbi_sc2_1, :scbuf_jbi_ue_err]
  port :sctag2_jbi_iq_dequeue_d1 => [:rep_jbi_sc2_1, :sctag_jbi_iq_dequeue]
  port :sctag2_jbi_wib_dequeue_d1 => [:rep_jbi_sc2_1, :sctag_jbi_wib_dequeue]
  port :sctag2_jbi_por_req_d1 => [:rep_jbi_sc2_1, :sctag_jbi_por_req]

  instance :rep_jbi_sc3_1, JbiL2Buf2
  port [:rep_jbi_sc3_1, :jbi_sctag_req_buf] => :rep_jbi_sc3_1_jbi_sctag_req_buf
  port [:rep_jbi_sc3_1, :scbuf_jbi_data_buf] => :rep_jbi_sc3_1_scbuf_jbi_data_buf
  port [:rep_jbi_sc3_1, :jbi_scbuf_ecc_buf] => :rep_jbi_sc3_1_jbi_scbuf_ecc_buf
  port [:rep_jbi_sc3_1, :jbi_sctag_req_vld_buf] => :jbi_sctag3_req_vld_d1_buf1
  port [:rep_jbi_sc3_1, :scbuf_jbi_ctag_vld_buf] => :scbuf3_jbi_ctag_vld_d1_buf1
  port [:rep_jbi_sc3_1, :scbuf_jbi_ue_err_buf] => :scbuf3_jbi_ue_err_d1_buf1
  port [:rep_jbi_sc3_1, :sctag_jbi_iq_dequeue_buf] => :sctag3_jbi_iq_dequeue_d1_buf1
  port [:rep_jbi_sc3_1, :sctag_jbi_wib_dequeue_buf] => :sctag3_jbi_wib_dequeue_d1_buf1
  port [:rep_jbi_sc3_1, :sctag_jbi_por_req_buf] => :sctag3_jbi_por_req_d1_buf1
  port :jbi_sctag3_req_d1 => [:rep_jbi_sc3_1, :jbi_sctag_req]
  port :scbuf3_jbi_data_d1 => [:rep_jbi_sc3_1, :scbuf_jbi_data]
  port :jbi_scbuf3_ecc_d1 => [:rep_jbi_sc3_1, :jbi_scbuf_ecc]
  port :jbi_sctag3_req_vld_d1 => [:rep_jbi_sc3_1, :jbi_sctag_req_vld]
  port :scbuf3_jbi_ctag_vld_d1 => [:rep_jbi_sc3_1, :scbuf_jbi_ctag_vld]
  port :scbuf3_jbi_ue_err_d1 => [:rep_jbi_sc3_1, :scbuf_jbi_ue_err]
  port :sctag3_jbi_iq_dequeue_d1 => [:rep_jbi_sc3_1, :sctag_jbi_iq_dequeue]
  port :sctag3_jbi_wib_dequeue_d1 => [:rep_jbi_sc3_1, :sctag_jbi_wib_dequeue]
  port :sctag3_jbi_por_req_d1 => [:rep_jbi_sc3_1, :sctag_jbi_por_req]

  instance :ff_jbi_sc0_2, FfJbiSc02
  port [:ff_jbi_sc0_2, :jbi_sctag_req_d1] => :ff_jbi_sc0_2_jbi_sctag_req_d1
  port [:ff_jbi_sc0_2, :scbuf_jbi_data_d1] => :ff_jbi_sc0_2_scbuf_jbi_data_d1
  port [:ff_jbi_sc0_2, :jbi_scbuf_ecc_d1] => :ff_jbi_sc0_2_jbi_scbuf_ecc_d1
  port [:ff_jbi_sc0_2, :jbi_sctag_req_vld_d1] => :jbi_sctag0_req_vld_d2
  port [:ff_jbi_sc0_2, :scbuf_jbi_ctag_vld_d1] => :scbuf0_jbi_ctag_vld_d1
  port [:ff_jbi_sc0_2, :scbuf_jbi_ue_err_d1] => :scbuf0_jbi_ue_err_d1
  port [:ff_jbi_sc0_2, :sctag_jbi_iq_dequeue_d1] => :sctag0_jbi_iq_dequeue_d1
  port [:ff_jbi_sc0_2, :sctag_jbi_wib_dequeue_d1] => :sctag0_jbi_wib_dequeue_d1
  port [:ff_jbi_sc0_2, :sctag_jbi_por_req_d1] => :sctag0_jbi_por_req_d1
  port [:ff_jbi_sc0_2, :so] => :rsc02_rptrs_so
  port :jbi_sctag0_req_d1_buf1 => [:ff_jbi_sc0_2, :jbi_sctag_req]
  port :scbuf0_jbi_data_buf1 => [:ff_jbi_sc0_2, :scbuf_jbi_data]
  port :jbi_scbuf0_ecc_d1_buf1 => [:ff_jbi_sc0_2, :jbi_scbuf_ecc]
  port :jbi_sctag0_req_vld_d1_buf1 => [:ff_jbi_sc0_2, :jbi_sctag_req_vld]
  port :scbuf0_jbi_ctag_vld_buf1 => [:ff_jbi_sc0_2, :scbuf_jbi_ctag_vld]
  port :scbuf0_jbi_ue_err_buf1 => [:ff_jbi_sc0_2, :scbuf_jbi_ue_err]
  port :sctag0_jbi_iq_dequeue => [:ff_jbi_sc0_2, :sctag_jbi_iq_dequeue]
  port :sctag0_jbi_wib_dequeue => [:ff_jbi_sc0_2, :sctag_jbi_wib_dequeue]
  port :sctag0_jbi_por_req => [:ff_jbi_sc0_2, :sctag_jbi_por_req]
  port :ccx_rclk => [:ff_jbi_sc0_2, :rclk]
  port :rdbg01_rsc02_so => [:ff_jbi_sc0_2, :si]
  port :global_shift_enable => [:ff_jbi_sc0_2, :se]

  instance :ff_jbi_sc1_2, FfJbiSc12
  port [:ff_jbi_sc1_2, :jbi_sctag_req_d1] => :ff_jbi_sc1_2_jbi_sctag_req_d1
  port [:ff_jbi_sc1_2, :scbuf_jbi_data_d1] => :ff_jbi_sc1_2_scbuf_jbi_data_d1
  port [:ff_jbi_sc1_2, :jbi_scbuf_ecc_d1] => :ff_jbi_sc1_2_jbi_scbuf_ecc_d1
  port [:ff_jbi_sc1_2, :jbi_sctag_req_vld_d1] => :jbi_sctag1_req_vld_d2
  port [:ff_jbi_sc1_2, :scbuf_jbi_ctag_vld_d1] => :scbuf1_jbi_ctag_vld_d1
  port [:ff_jbi_sc1_2, :scbuf_jbi_ue_err_d1] => :scbuf1_jbi_ue_err_d1
  port [:ff_jbi_sc1_2, :sctag_jbi_iq_dequeue_d1] => :sctag1_jbi_iq_dequeue_d1
  port [:ff_jbi_sc1_2, :sctag_jbi_wib_dequeue_d1] => :sctag1_jbi_wib_dequeue_d1
  port [:ff_jbi_sc1_2, :sctag_jbi_por_req_d1] => :sctag1_jbi_por_req_d1
  port [:ff_jbi_sc1_2, :so] => :rsc12_rsc01_so
  port :jbi_sctag1_req_d1_buf1 => [:ff_jbi_sc1_2, :jbi_sctag_req]
  port :scbuf1_jbi_data_buf1 => [:ff_jbi_sc1_2, :scbuf_jbi_data]
  port :jbi_scbuf1_ecc_d1_buf1 => [:ff_jbi_sc1_2, :jbi_scbuf_ecc]
  port :jbi_sctag1_req_vld_d1_buf1 => [:ff_jbi_sc1_2, :jbi_sctag_req_vld]
  port :scbuf1_jbi_ctag_vld_buf1 => [:ff_jbi_sc1_2, :scbuf_jbi_ctag_vld]
  port :scbuf1_jbi_ue_err_buf1 => [:ff_jbi_sc1_2, :scbuf_jbi_ue_err]
  port :sctag1_jbi_iq_dequeue => [:ff_jbi_sc1_2, :sctag_jbi_iq_dequeue]
  port :sctag1_jbi_wib_dequeue => [:ff_jbi_sc1_2, :sctag_jbi_wib_dequeue]
  port :sctag1_jbi_por_req => [:ff_jbi_sc1_2, :sctag_jbi_por_req]
  port :ccx_rclk => [:ff_jbi_sc1_2, :rclk]
  port :rptrs_rsc12_so => [:ff_jbi_sc1_2, :si]
  port :global_shift_enable => [:ff_jbi_sc1_2, :se]

  instance :ff_jbi_sc2_2, FfJbiSc22
  port [:ff_jbi_sc2_2, :jbi_sctag_req_d1] => :ff_jbi_sc2_2_jbi_sctag_req_d1
  port [:ff_jbi_sc2_2, :scbuf_jbi_data_d1] => :ff_jbi_sc2_2_scbuf_jbi_data_d1
  port [:ff_jbi_sc2_2, :jbi_scbuf_ecc_d1] => :ff_jbi_sc2_2_jbi_scbuf_ecc_d1
  port [:ff_jbi_sc2_2, :jbi_sctag_req_vld_d1] => :jbi_sctag2_req_vld_d2
  port [:ff_jbi_sc2_2, :scbuf_jbi_ctag_vld_d1] => :scbuf2_jbi_ctag_vld_d1
  port [:ff_jbi_sc2_2, :scbuf_jbi_ue_err_d1] => :scbuf2_jbi_ue_err_d1
  port [:ff_jbi_sc2_2, :sctag_jbi_iq_dequeue_d1] => :sctag2_jbi_iq_dequeue_d1
  port [:ff_jbi_sc2_2, :sctag_jbi_wib_dequeue_d1] => :sctag2_jbi_wib_dequeue_d1
  port [:ff_jbi_sc2_2, :sctag_jbi_por_req_d1] => :sctag2_jbi_por_req_d1
  port [:ff_jbi_sc2_2, :so] => :rsc22_rdbg23_so
  port :jbi_sctag2_req_d1_buf1 => [:ff_jbi_sc2_2, :jbi_sctag_req]
  port :scbuf2_jbi_data_buf1 => [:ff_jbi_sc2_2, :scbuf_jbi_data]
  port :jbi_scbuf2_ecc_d1_buf1 => [:ff_jbi_sc2_2, :jbi_scbuf_ecc]
  port :jbi_sctag2_req_vld_d1_buf1 => [:ff_jbi_sc2_2, :jbi_sctag_req_vld]
  port :scbuf2_jbi_ctag_vld_buf1 => [:ff_jbi_sc2_2, :scbuf_jbi_ctag_vld]
  port :scbuf2_jbi_ue_err_buf1 => [:ff_jbi_sc2_2, :scbuf_jbi_ue_err]
  port :sctag2_jbi_iq_dequeue => [:ff_jbi_sc2_2, :sctag_jbi_iq_dequeue]
  port :sctag2_jbi_wib_dequeue => [:ff_jbi_sc2_2, :sctag_jbi_wib_dequeue]
  port :sctag2_jbi_por_req => [:ff_jbi_sc2_2, :sctag_jbi_por_req]
  port :ccx_rclk => [:ff_jbi_sc2_2, :rclk]
  port :pddr2_rsc22_so => [:ff_jbi_sc2_2, :si]
  port :global_shift_enable => [:ff_jbi_sc2_2, :se]

  instance :ff_jbi_sc3_2, FfJbiSc32
  port [:ff_jbi_sc3_2, :jbi_sctag_req_d1] => :ff_jbi_sc3_2_jbi_sctag_req_d1
  port [:ff_jbi_sc3_2, :scbuf_jbi_data_d1] => :ff_jbi_sc3_2_scbuf_jbi_data_d1
  port [:ff_jbi_sc3_2, :jbi_scbuf_ecc_d1] => :ff_jbi_sc3_2_jbi_scbuf_ecc_d1
  port [:ff_jbi_sc3_2, :jbi_sctag_req_vld_d1] => :jbi_sctag3_req_vld_d2
  port [:ff_jbi_sc3_2, :scbuf_jbi_ctag_vld_d1] => :scbuf3_jbi_ctag_vld_d1
  port [:ff_jbi_sc3_2, :scbuf_jbi_ue_err_d1] => :scbuf3_jbi_ue_err_d1
  port [:ff_jbi_sc3_2, :sctag_jbi_iq_dequeue_d1] => :sctag3_jbi_iq_dequeue_d1
  port [:ff_jbi_sc3_2, :sctag_jbi_wib_dequeue_d1] => :sctag3_jbi_wib_dequeue_d1
  port [:ff_jbi_sc3_2, :sctag_jbi_por_req_d1] => :sctag3_jbi_por_req_d1
  port [:ff_jbi_sc3_2, :so] => :rsc32_efc_so
  port :jbi_sctag3_req_d1_buf1 => [:ff_jbi_sc3_2, :jbi_sctag_req]
  port :scbuf3_jbi_data_buf1 => [:ff_jbi_sc3_2, :scbuf_jbi_data]
  port :jbi_scbuf3_ecc_d1_buf1 => [:ff_jbi_sc3_2, :jbi_scbuf_ecc]
  port :jbi_sctag3_req_vld_d1_buf1 => [:ff_jbi_sc3_2, :jbi_sctag_req_vld]
  port :scbuf3_jbi_ctag_vld_buf1 => [:ff_jbi_sc3_2, :scbuf_jbi_ctag_vld]
  port :scbuf3_jbi_ue_err_buf1 => [:ff_jbi_sc3_2, :scbuf_jbi_ue_err]
  port :sctag3_jbi_iq_dequeue => [:ff_jbi_sc3_2, :sctag_jbi_iq_dequeue]
  port :sctag3_jbi_wib_dequeue => [:ff_jbi_sc3_2, :sctag_jbi_wib_dequeue]
  port :sctag3_jbi_por_req => [:ff_jbi_sc3_2, :sctag_jbi_por_req]
  port :ccx_rclk => [:ff_jbi_sc3_2, :rclk]
  port :rsc21_rsc32_so => [:ff_jbi_sc3_2, :si]
  port :global_shift_enable => [:ff_jbi_sc3_2, :se]

  instance :rep_jbi_sc0_2, RepJbiSc02
  port [:rep_jbi_sc0_2, :jbi_sctag_req_buf] => :rep_jbi_sc0_2_jbi_sctag_req_buf
  port [:rep_jbi_sc0_2, :scbuf_jbi_data_buf] => :rep_jbi_sc0_2_scbuf_jbi_data_buf
  port [:rep_jbi_sc0_2, :jbi_scbuf_ecc_buf] => :rep_jbi_sc0_2_jbi_scbuf_ecc_buf
  port [:rep_jbi_sc0_2, :scbuf_jbi_ctag_vld_buf] => :scbuf0_jbi_ctag_vld_buf1
  port [:rep_jbi_sc0_2, :scbuf_jbi_ue_err_buf] => :scbuf0_jbi_ue_err_buf1
  port :jbi_sctag0_req_d2 => [:rep_jbi_sc0_2, :jbi_sctag_req]
  port :scbuf0_jbi_data => [:rep_jbi_sc0_2, :scbuf_jbi_data]
  port :jbi_scbuf0_ecc_d2 => [:rep_jbi_sc0_2, :jbi_scbuf_ecc]
  port :rep_jbi_sc0_2_jbi_sctag_req_vld => [:rep_jbi_sc0_2, :jbi_sctag_req_vld]
  port :scbuf0_jbi_ctag_vld => [:rep_jbi_sc0_2, :scbuf_jbi_ctag_vld]
  port :scbuf0_jbi_ue_err => [:rep_jbi_sc0_2, :scbuf_jbi_ue_err]
  port :rep_jbi_sc0_2_sctag_jbi_iq_dequeue => [:rep_jbi_sc0_2, :sctag_jbi_iq_dequeue]
  port :rep_jbi_sc0_2_sctag_jbi_wib_dequeue => [:rep_jbi_sc0_2, :sctag_jbi_wib_dequeue]
  port :rep_jbi_sc0_2_sctag_jbi_por_req => [:rep_jbi_sc0_2, :sctag_jbi_por_req]

  instance :rep_jbi_sc1_2, RepJbiSc12
  port [:rep_jbi_sc1_2, :jbi_sctag_req_buf] => :rep_jbi_sc1_2_jbi_sctag_req_buf
  port [:rep_jbi_sc1_2, :scbuf_jbi_data_buf] => :rep_jbi_sc1_2_scbuf_jbi_data_buf
  port [:rep_jbi_sc1_2, :jbi_scbuf_ecc_buf] => :rep_jbi_sc1_2_jbi_scbuf_ecc_buf
  port [:rep_jbi_sc1_2, :scbuf_jbi_ctag_vld_buf] => :scbuf1_jbi_ctag_vld_buf1
  port [:rep_jbi_sc1_2, :scbuf_jbi_ue_err_buf] => :scbuf1_jbi_ue_err_buf1
  port :jbi_sctag1_req_d2 => [:rep_jbi_sc1_2, :jbi_sctag_req]
  port :scbuf1_jbi_data => [:rep_jbi_sc1_2, :scbuf_jbi_data]
  port :jbi_scbuf1_ecc_d2 => [:rep_jbi_sc1_2, :jbi_scbuf_ecc]
  port :rep_jbi_sc1_2_jbi_sctag_req_vld => [:rep_jbi_sc1_2, :jbi_sctag_req_vld]
  port :scbuf1_jbi_ctag_vld => [:rep_jbi_sc1_2, :scbuf_jbi_ctag_vld]
  port :scbuf1_jbi_ue_err => [:rep_jbi_sc1_2, :scbuf_jbi_ue_err]
  port :rep_jbi_sc1_2_sctag_jbi_iq_dequeue => [:rep_jbi_sc1_2, :sctag_jbi_iq_dequeue]
  port :rep_jbi_sc1_2_sctag_jbi_wib_dequeue => [:rep_jbi_sc1_2, :sctag_jbi_wib_dequeue]
  port :rep_jbi_sc1_2_sctag_jbi_por_req => [:rep_jbi_sc1_2, :sctag_jbi_por_req]

  instance :rep_jbi_sc2_2, RepJbiSc22
  port [:rep_jbi_sc2_2, :jbi_sctag_req_buf] => :rep_jbi_sc2_2_jbi_sctag_req_buf
  port [:rep_jbi_sc2_2, :scbuf_jbi_data_buf] => :rep_jbi_sc2_2_scbuf_jbi_data_buf
  port [:rep_jbi_sc2_2, :jbi_scbuf_ecc_buf] => :rep_jbi_sc2_2_jbi_scbuf_ecc_buf
  port [:rep_jbi_sc2_2, :scbuf_jbi_ctag_vld_buf] => :scbuf2_jbi_ctag_vld_buf1
  port [:rep_jbi_sc2_2, :scbuf_jbi_ue_err_buf] => :scbuf2_jbi_ue_err_buf1
  port :jbi_sctag2_req_d2 => [:rep_jbi_sc2_2, :jbi_sctag_req]
  port :scbuf2_jbi_data => [:rep_jbi_sc2_2, :scbuf_jbi_data]
  port :jbi_scbuf2_ecc_d2 => [:rep_jbi_sc2_2, :jbi_scbuf_ecc]
  port :rep_jbi_sc2_2_jbi_sctag_req_vld => [:rep_jbi_sc2_2, :jbi_sctag_req_vld]
  port :scbuf2_jbi_ctag_vld => [:rep_jbi_sc2_2, :scbuf_jbi_ctag_vld]
  port :scbuf2_jbi_ue_err => [:rep_jbi_sc2_2, :scbuf_jbi_ue_err]
  port :rep_jbi_sc2_2_sctag_jbi_iq_dequeue => [:rep_jbi_sc2_2, :sctag_jbi_iq_dequeue]
  port :rep_jbi_sc2_2_sctag_jbi_wib_dequeue => [:rep_jbi_sc2_2, :sctag_jbi_wib_dequeue]
  port :rep_jbi_sc2_2_sctag_jbi_por_req => [:rep_jbi_sc2_2, :sctag_jbi_por_req]

  instance :rep_jbi_sc3_2, RepJbiSc32
  port [:rep_jbi_sc3_2, :jbi_sctag_req_buf] => :rep_jbi_sc3_2_jbi_sctag_req_buf
  port [:rep_jbi_sc3_2, :scbuf_jbi_data_buf] => :rep_jbi_sc3_2_scbuf_jbi_data_buf
  port [:rep_jbi_sc3_2, :jbi_scbuf_ecc_buf] => :rep_jbi_sc3_2_jbi_scbuf_ecc_buf
  port [:rep_jbi_sc3_2, :scbuf_jbi_ctag_vld_buf] => :scbuf3_jbi_ctag_vld_buf1
  port [:rep_jbi_sc3_2, :scbuf_jbi_ue_err_buf] => :scbuf3_jbi_ue_err_buf1
  port :jbi_sctag3_req_d2 => [:rep_jbi_sc3_2, :jbi_sctag_req]
  port :scbuf3_jbi_data => [:rep_jbi_sc3_2, :scbuf_jbi_data]
  port :jbi_scbuf3_ecc_d2 => [:rep_jbi_sc3_2, :jbi_scbuf_ecc]
  port :rep_jbi_sc3_2_jbi_sctag_req_vld => [:rep_jbi_sc3_2, :jbi_sctag_req_vld]
  port :scbuf3_jbi_ctag_vld => [:rep_jbi_sc3_2, :scbuf_jbi_ctag_vld]
  port :scbuf3_jbi_ue_err => [:rep_jbi_sc3_2, :scbuf_jbi_ue_err]
  port :rep_jbi_sc3_2_sctag_jbi_iq_dequeue => [:rep_jbi_sc3_2, :sctag_jbi_iq_dequeue]
  port :rep_jbi_sc3_2_sctag_jbi_wib_dequeue => [:rep_jbi_sc3_2, :sctag_jbi_wib_dequeue]
  port :rep_jbi_sc3_2_sctag_jbi_por_req => [:rep_jbi_sc3_2, :sctag_jbi_por_req]

  instance :sc_0_1_dbg_rptr, Sc01DbgRptr
  port [:sc_0_1_dbg_rptr, :l2_dbgbus_out] => :sc_0_1_dbg_rptr_l2_dbgbus_out
  port [:sc_0_1_dbg_rptr, :enable_01] => :dbg_en_01
  port [:sc_0_1_dbg_rptr, :so] => :rdbg01_rsc02_so
  port :sctag0_dbgbus_out => [:sc_0_1_dbg_rptr, :dbgbus_b0]
  port :sctag1_dbgbus_out => [:sc_0_1_dbg_rptr, :dbgbus_b1]
  port :ccx_rclk => [:sc_0_1_dbg_rptr, :rclk]
  port :rdbg23_rdbg01_so => [:sc_0_1_dbg_rptr, :si]
  port :global_shift_enable => [:sc_0_1_dbg_rptr, :se]

  instance :sc_2_3_dbg_rptr, Sc23DbgRptr
  port [:sc_2_3_dbg_rptr, :l2_dbgbus_out] => :sc_2_3_dbg_rptr_l2_dbgbus_out
  port [:sc_2_3_dbg_rptr, :enable_01] => :dbg_en_23
  port [:sc_2_3_dbg_rptr, :so] => :rdbg23_rdbg01_so
  port :sctag2_dbgbus_out => [:sc_2_3_dbg_rptr, :dbgbus_b0]
  port :sctag3_dbgbus_out => [:sc_2_3_dbg_rptr, :dbgbus_b1]
  port :ccx_rclk => [:sc_2_3_dbg_rptr, :rclk]
  port :rsc22_rdbg23_so => [:sc_2_3_dbg_rptr, :si]
  port :global_shift_enable => [:sc_2_3_dbg_rptr, :se]

  instance :buf_pcx_0, SpcPcxBuf
  port [:buf_pcx_0, :spc_pcx_data_pa] => :buf_pcx_0_spc_pcx_data_pa
  port [:buf_pcx_0, :spc_pcx_atom_pq] => :spc0_pcx_atom_pq_buf
  port [:buf_pcx_0, :spc_pcx_req_pq] => :buf_pcx_0_spc_pcx_req_pq
  port [:buf_pcx_0, :pcx_spc_grant_px_buf] => :buf_pcx_0_pcx_spc_grant_px_buf
  port :spc0_pcx_data_pa => [:buf_pcx_0, :spc_pcx_data_pa_buf]
  port :spc0_pcx_atom_pq => [:buf_pcx_0, :spc_pcx_atom_pq_buf]
  port :spc0_pcx_req_pq => [:buf_pcx_0, :spc_pcx_req_pq_buf]
  port :pcx_spc0_grant_px_buf => [:buf_pcx_0, :pcx_spc_grant_px]

  instance :buf_pcx_1, SpcPcxBuf
  port [:buf_pcx_1, :spc_pcx_data_pa] => :buf_pcx_1_spc_pcx_data_pa
  port [:buf_pcx_1, :spc_pcx_atom_pq] => :spc1_pcx_atom_pq_buf
  port [:buf_pcx_1, :spc_pcx_req_pq] => :buf_pcx_1_spc_pcx_req_pq
  port [:buf_pcx_1, :pcx_spc_grant_px_buf] => :buf_pcx_1_pcx_spc_grant_px_buf
  port :spc1_pcx_data_pa => [:buf_pcx_1, :spc_pcx_data_pa_buf]
  port :spc1_pcx_atom_pq => [:buf_pcx_1, :spc_pcx_atom_pq_buf]
  port :spc1_pcx_req_pq => [:buf_pcx_1, :spc_pcx_req_pq_buf]
  port :pcx_spc1_grant_px_buf => [:buf_pcx_1, :pcx_spc_grant_px]

  instance :buf_pcx_2, SpcPcxBuf
  port [:buf_pcx_2, :spc_pcx_data_pa] => :buf_pcx_2_spc_pcx_data_pa
  port [:buf_pcx_2, :spc_pcx_atom_pq] => :spc2_pcx_atom_pq_buf
  port [:buf_pcx_2, :spc_pcx_req_pq] => :buf_pcx_2_spc_pcx_req_pq
  port [:buf_pcx_2, :pcx_spc_grant_px_buf] => :buf_pcx_2_pcx_spc_grant_px_buf
  port :spc2_pcx_data_pa => [:buf_pcx_2, :spc_pcx_data_pa_buf]
  port :spc2_pcx_atom_pq => [:buf_pcx_2, :spc_pcx_atom_pq_buf]
  port :spc2_pcx_req_pq => [:buf_pcx_2, :spc_pcx_req_pq_buf]
  port :pcx_spc2_grant_px_buf => [:buf_pcx_2, :pcx_spc_grant_px]

  instance :buf_pcx_3, SpcPcxBuf
  port [:buf_pcx_3, :spc_pcx_data_pa] => :buf_pcx_3_spc_pcx_data_pa
  port [:buf_pcx_3, :spc_pcx_atom_pq] => :spc3_pcx_atom_pq_buf
  port [:buf_pcx_3, :spc_pcx_req_pq] => :buf_pcx_3_spc_pcx_req_pq
  port [:buf_pcx_3, :pcx_spc_grant_px_buf] => :buf_pcx_3_pcx_spc_grant_px_buf
  port :spc3_pcx_data_pa => [:buf_pcx_3, :spc_pcx_data_pa_buf]
  port :spc3_pcx_atom_pq => [:buf_pcx_3, :spc_pcx_atom_pq_buf]
  port :spc3_pcx_req_pq => [:buf_pcx_3, :spc_pcx_req_pq_buf]
  port :pcx_spc3_grant_px_buf => [:buf_pcx_3, :pcx_spc_grant_px]

  instance :buf_pcx_4, SpcPcxBuf
  port [:buf_pcx_4, :spc_pcx_data_pa] => :buf_pcx_4_spc_pcx_data_pa
  port [:buf_pcx_4, :spc_pcx_atom_pq] => :spc4_pcx_atom_pq_buf
  port [:buf_pcx_4, :spc_pcx_req_pq] => :buf_pcx_4_spc_pcx_req_pq
  port [:buf_pcx_4, :pcx_spc_grant_px_buf] => :buf_pcx_4_pcx_spc_grant_px_buf
  port :spc4_pcx_data_pa => [:buf_pcx_4, :spc_pcx_data_pa_buf]
  port :spc4_pcx_atom_pq => [:buf_pcx_4, :spc_pcx_atom_pq_buf]
  port :spc4_pcx_req_pq => [:buf_pcx_4, :spc_pcx_req_pq_buf]
  port :pcx_spc4_grant_px_buf => [:buf_pcx_4, :pcx_spc_grant_px]

  instance :buf_pcx_5, SpcPcxBuf
  port [:buf_pcx_5, :spc_pcx_data_pa] => :buf_pcx_5_spc_pcx_data_pa
  port [:buf_pcx_5, :spc_pcx_atom_pq] => :spc5_pcx_atom_pq_buf
  port [:buf_pcx_5, :spc_pcx_req_pq] => :buf_pcx_5_spc_pcx_req_pq
  port [:buf_pcx_5, :pcx_spc_grant_px_buf] => :buf_pcx_5_pcx_spc_grant_px_buf
  port :spc5_pcx_data_pa => [:buf_pcx_5, :spc_pcx_data_pa_buf]
  port :spc5_pcx_atom_pq => [:buf_pcx_5, :spc_pcx_atom_pq_buf]
  port :spc5_pcx_req_pq => [:buf_pcx_5, :spc_pcx_req_pq_buf]
  port :pcx_spc5_grant_px_buf => [:buf_pcx_5, :pcx_spc_grant_px]

  instance :buf_pcx_6, SpcPcxBuf
  port [:buf_pcx_6, :spc_pcx_data_pa] => :buf_pcx_6_spc_pcx_data_pa
  port [:buf_pcx_6, :spc_pcx_atom_pq] => :spc6_pcx_atom_pq_buf
  port [:buf_pcx_6, :spc_pcx_req_pq] => :buf_pcx_6_spc_pcx_req_pq
  port [:buf_pcx_6, :pcx_spc_grant_px_buf] => :buf_pcx_6_pcx_spc_grant_px_buf
  port :spc6_pcx_data_pa => [:buf_pcx_6, :spc_pcx_data_pa_buf]
  port :spc6_pcx_atom_pq => [:buf_pcx_6, :spc_pcx_atom_pq_buf]
  port :spc6_pcx_req_pq => [:buf_pcx_6, :spc_pcx_req_pq_buf]
  port :pcx_spc6_grant_px_buf => [:buf_pcx_6, :pcx_spc_grant_px]

  instance :buf_pcx_7, SpcPcxBuf
  port [:buf_pcx_7, :spc_pcx_data_pa] => :buf_pcx_7_spc_pcx_data_pa
  port [:buf_pcx_7, :spc_pcx_atom_pq] => :spc7_pcx_atom_pq_buf
  port [:buf_pcx_7, :spc_pcx_req_pq] => :buf_pcx_7_spc_pcx_req_pq
  port [:buf_pcx_7, :pcx_spc_grant_px_buf] => :buf_pcx_7_pcx_spc_grant_px_buf
  port :spc7_pcx_data_pa => [:buf_pcx_7, :spc_pcx_data_pa_buf]
  port :spc7_pcx_atom_pq => [:buf_pcx_7, :spc_pcx_atom_pq_buf]
  port :spc7_pcx_req_pq => [:buf_pcx_7, :spc_pcx_req_pq_buf]
  port :pcx_spc7_grant_px_buf => [:buf_pcx_7, :pcx_spc_grant_px]

  instance :ccx_spc_rpt0, CcxSpcRpt
  port [:ccx_spc_rpt0, :spc_pcx_req_pq_buf] => :ccx_spc_rpt0_spc_pcx_req_pq_buf
  port [:ccx_spc_rpt0, :spc_pcx_atom_pq_buf] => :spc0_pcx_atom_pq_buf1
  port [:ccx_spc_rpt0, :spc_pcx_data_pa_buf] => :ccx_spc_rpt0_spc_pcx_data_pa_buf
  port [:ccx_spc_rpt0, :pcx_spc_grant_px_buf] => :ccx_spc_rpt0_pcx_spc_grant_px_buf
  port [:ccx_spc_rpt0, :cpx_spc_data_cx2_buf] => :ccx_spc_rpt0_cpx_spc_data_cx2_buf
  port [:ccx_spc_rpt0, :cpx_spc_data_rdy_cx2_buf] => :cpx_spc0_data_rdy_cx2_buf1
  port :spc0_pcx_req_pq_buf => [:ccx_spc_rpt0, :spc_pcx_req_pq]
  port :spc0_pcx_atom_pq_buf => [:ccx_spc_rpt0, :spc_pcx_atom_pq]
  port :spc0_pcx_data_pa_buf => [:ccx_spc_rpt0, :spc_pcx_data_pa]
  port :pcx_spc0_grant_px => [:ccx_spc_rpt0, :pcx_spc_grant_px]
  port :cpx_spc0_data_cx2 => [:ccx_spc_rpt0, :cpx_spc_data_cx2]
  port :cpx_spc0_data_rdy_cx2 => [:ccx_spc_rpt0, :cpx_spc_data_rdy_cx2]

  instance :ccx_spc_rpt1, CcxSpcRpt
  port [:ccx_spc_rpt1, :spc_pcx_req_pq_buf] => :ccx_spc_rpt1_spc_pcx_req_pq_buf
  port [:ccx_spc_rpt1, :spc_pcx_atom_pq_buf] => :spc1_pcx_atom_pq_buf1
  port [:ccx_spc_rpt1, :spc_pcx_data_pa_buf] => :ccx_spc_rpt1_spc_pcx_data_pa_buf
  port [:ccx_spc_rpt1, :pcx_spc_grant_px_buf] => :ccx_spc_rpt1_pcx_spc_grant_px_buf
  port [:ccx_spc_rpt1, :cpx_spc_data_cx2_buf] => :ccx_spc_rpt1_cpx_spc_data_cx2_buf
  port [:ccx_spc_rpt1, :cpx_spc_data_rdy_cx2_buf] => :cpx_spc1_data_rdy_cx2_buf1
  port :spc1_pcx_req_pq_buf => [:ccx_spc_rpt1, :spc_pcx_req_pq]
  port :spc1_pcx_atom_pq_buf => [:ccx_spc_rpt1, :spc_pcx_atom_pq]
  port :spc1_pcx_data_pa_buf => [:ccx_spc_rpt1, :spc_pcx_data_pa]
  port :pcx_spc1_grant_px => [:ccx_spc_rpt1, :pcx_spc_grant_px]
  port :cpx_spc1_data_cx2 => [:ccx_spc_rpt1, :cpx_spc_data_cx2]
  port :cpx_spc1_data_rdy_cx2 => [:ccx_spc_rpt1, :cpx_spc_data_rdy_cx2]

  instance :ccx_spc_rpt2, CcxSpcRpt
  port [:ccx_spc_rpt2, :spc_pcx_req_pq_buf] => :ccx_spc_rpt2_spc_pcx_req_pq_buf
  port [:ccx_spc_rpt2, :spc_pcx_atom_pq_buf] => :spc2_pcx_atom_pq_buf1
  port [:ccx_spc_rpt2, :spc_pcx_data_pa_buf] => :ccx_spc_rpt2_spc_pcx_data_pa_buf
  port [:ccx_spc_rpt2, :pcx_spc_grant_px_buf] => :ccx_spc_rpt2_pcx_spc_grant_px_buf
  port [:ccx_spc_rpt2, :cpx_spc_data_cx2_buf] => :ccx_spc_rpt2_cpx_spc_data_cx2_buf
  port [:ccx_spc_rpt2, :cpx_spc_data_rdy_cx2_buf] => :cpx_spc2_data_rdy_cx2_buf1
  port :spc2_pcx_req_pq_buf => [:ccx_spc_rpt2, :spc_pcx_req_pq]
  port :spc2_pcx_atom_pq_buf => [:ccx_spc_rpt2, :spc_pcx_atom_pq]
  port :spc2_pcx_data_pa_buf => [:ccx_spc_rpt2, :spc_pcx_data_pa]
  port :pcx_spc2_grant_px => [:ccx_spc_rpt2, :pcx_spc_grant_px]
  port :cpx_spc2_data_cx2 => [:ccx_spc_rpt2, :cpx_spc_data_cx2]
  port :cpx_spc2_data_rdy_cx2 => [:ccx_spc_rpt2, :cpx_spc_data_rdy_cx2]

  instance :ccx_spc_rpt3, CcxSpcRpt
  port [:ccx_spc_rpt3, :spc_pcx_req_pq_buf] => :ccx_spc_rpt3_spc_pcx_req_pq_buf
  port [:ccx_spc_rpt3, :spc_pcx_atom_pq_buf] => :spc3_pcx_atom_pq_buf1
  port [:ccx_spc_rpt3, :spc_pcx_data_pa_buf] => :ccx_spc_rpt3_spc_pcx_data_pa_buf
  port [:ccx_spc_rpt3, :pcx_spc_grant_px_buf] => :ccx_spc_rpt3_pcx_spc_grant_px_buf
  port [:ccx_spc_rpt3, :cpx_spc_data_cx2_buf] => :ccx_spc_rpt3_cpx_spc_data_cx2_buf
  port [:ccx_spc_rpt3, :cpx_spc_data_rdy_cx2_buf] => :cpx_spc3_data_rdy_cx2_buf1
  port :spc3_pcx_req_pq_buf => [:ccx_spc_rpt3, :spc_pcx_req_pq]
  port :spc3_pcx_atom_pq_buf => [:ccx_spc_rpt3, :spc_pcx_atom_pq]
  port :spc3_pcx_data_pa_buf => [:ccx_spc_rpt3, :spc_pcx_data_pa]
  port :pcx_spc3_grant_px => [:ccx_spc_rpt3, :pcx_spc_grant_px]
  port :cpx_spc3_data_cx2 => [:ccx_spc_rpt3, :cpx_spc_data_cx2]
  port :cpx_spc3_data_rdy_cx2 => [:ccx_spc_rpt3, :cpx_spc_data_rdy_cx2]

  instance :ccx_spc_rpt4, CcxSpcRpt
  port [:ccx_spc_rpt4, :spc_pcx_req_pq_buf] => :ccx_spc_rpt4_spc_pcx_req_pq_buf
  port [:ccx_spc_rpt4, :spc_pcx_atom_pq_buf] => :spc4_pcx_atom_pq_buf1
  port [:ccx_spc_rpt4, :spc_pcx_data_pa_buf] => :ccx_spc_rpt4_spc_pcx_data_pa_buf
  port [:ccx_spc_rpt4, :pcx_spc_grant_px_buf] => :ccx_spc_rpt4_pcx_spc_grant_px_buf
  port [:ccx_spc_rpt4, :cpx_spc_data_cx2_buf] => :ccx_spc_rpt4_cpx_spc_data_cx2_buf
  port [:ccx_spc_rpt4, :cpx_spc_data_rdy_cx2_buf] => :cpx_spc4_data_rdy_cx2_buf1
  port :spc4_pcx_req_pq_buf => [:ccx_spc_rpt4, :spc_pcx_req_pq]
  port :spc4_pcx_atom_pq_buf => [:ccx_spc_rpt4, :spc_pcx_atom_pq]
  port :spc4_pcx_data_pa_buf => [:ccx_spc_rpt4, :spc_pcx_data_pa]
  port :pcx_spc4_grant_px => [:ccx_spc_rpt4, :pcx_spc_grant_px]
  port :cpx_spc4_data_cx2 => [:ccx_spc_rpt4, :cpx_spc_data_cx2]
  port :cpx_spc4_data_rdy_cx2 => [:ccx_spc_rpt4, :cpx_spc_data_rdy_cx2]

  instance :ccx_spc_rpt5, CcxSpcRpt
  port [:ccx_spc_rpt5, :spc_pcx_req_pq_buf] => :ccx_spc_rpt5_spc_pcx_req_pq_buf
  port [:ccx_spc_rpt5, :spc_pcx_atom_pq_buf] => :spc5_pcx_atom_pq_buf1
  port [:ccx_spc_rpt5, :spc_pcx_data_pa_buf] => :ccx_spc_rpt5_spc_pcx_data_pa_buf
  port [:ccx_spc_rpt5, :pcx_spc_grant_px_buf] => :ccx_spc_rpt5_pcx_spc_grant_px_buf
  port [:ccx_spc_rpt5, :cpx_spc_data_cx2_buf] => :ccx_spc_rpt5_cpx_spc_data_cx2_buf
  port [:ccx_spc_rpt5, :cpx_spc_data_rdy_cx2_buf] => :cpx_spc5_data_rdy_cx2_buf1
  port :spc5_pcx_req_pq_buf => [:ccx_spc_rpt5, :spc_pcx_req_pq]
  port :spc5_pcx_atom_pq_buf => [:ccx_spc_rpt5, :spc_pcx_atom_pq]
  port :spc5_pcx_data_pa_buf => [:ccx_spc_rpt5, :spc_pcx_data_pa]
  port :pcx_spc5_grant_px => [:ccx_spc_rpt5, :pcx_spc_grant_px]
  port :cpx_spc5_data_cx2 => [:ccx_spc_rpt5, :cpx_spc_data_cx2]
  port :cpx_spc5_data_rdy_cx2 => [:ccx_spc_rpt5, :cpx_spc_data_rdy_cx2]

  instance :ccx_spc_rpt6, CcxSpcRpt
  port [:ccx_spc_rpt6, :spc_pcx_req_pq_buf] => :ccx_spc_rpt6_spc_pcx_req_pq_buf
  port [:ccx_spc_rpt6, :spc_pcx_atom_pq_buf] => :spc6_pcx_atom_pq_buf1
  port [:ccx_spc_rpt6, :spc_pcx_data_pa_buf] => :ccx_spc_rpt6_spc_pcx_data_pa_buf
  port [:ccx_spc_rpt6, :pcx_spc_grant_px_buf] => :ccx_spc_rpt6_pcx_spc_grant_px_buf
  port [:ccx_spc_rpt6, :cpx_spc_data_cx2_buf] => :ccx_spc_rpt6_cpx_spc_data_cx2_buf
  port [:ccx_spc_rpt6, :cpx_spc_data_rdy_cx2_buf] => :cpx_spc6_data_rdy_cx2_buf1
  port :spc6_pcx_req_pq_buf => [:ccx_spc_rpt6, :spc_pcx_req_pq]
  port :spc6_pcx_atom_pq_buf => [:ccx_spc_rpt6, :spc_pcx_atom_pq]
  port :spc6_pcx_data_pa_buf => [:ccx_spc_rpt6, :spc_pcx_data_pa]
  port :pcx_spc6_grant_px => [:ccx_spc_rpt6, :pcx_spc_grant_px]
  port :cpx_spc6_data_cx2 => [:ccx_spc_rpt6, :cpx_spc_data_cx2]
  port :cpx_spc6_data_rdy_cx2 => [:ccx_spc_rpt6, :cpx_spc_data_rdy_cx2]

  instance :ccx_spc_rpt7, CcxSpcRpt
  port [:ccx_spc_rpt7, :spc_pcx_req_pq_buf] => :ccx_spc_rpt7_spc_pcx_req_pq_buf
  port [:ccx_spc_rpt7, :spc_pcx_atom_pq_buf] => :spc7_pcx_atom_pq_buf1
  port [:ccx_spc_rpt7, :spc_pcx_data_pa_buf] => :ccx_spc_rpt7_spc_pcx_data_pa_buf
  port [:ccx_spc_rpt7, :pcx_spc_grant_px_buf] => :ccx_spc_rpt7_pcx_spc_grant_px_buf
  port [:ccx_spc_rpt7, :cpx_spc_data_cx2_buf] => :ccx_spc_rpt7_cpx_spc_data_cx2_buf
  port [:ccx_spc_rpt7, :cpx_spc_data_rdy_cx2_buf] => :cpx_spc7_data_rdy_cx2_buf1
  port :spc7_pcx_req_pq_buf => [:ccx_spc_rpt7, :spc_pcx_req_pq]
  port :spc7_pcx_atom_pq_buf => [:ccx_spc_rpt7, :spc_pcx_atom_pq]
  port :spc7_pcx_data_pa_buf => [:ccx_spc_rpt7, :spc_pcx_data_pa]
  port :pcx_spc7_grant_px => [:ccx_spc_rpt7, :pcx_spc_grant_px]
  port :cpx_spc7_data_cx2 => [:ccx_spc_rpt7, :cpx_spc_data_cx2]
  port :cpx_spc7_data_rdy_cx2 => [:ccx_spc_rpt7, :cpx_spc_data_rdy_cx2]

  instance :dram0_ddr0_rptr0, Dram0Ddr0Rptr
  port [:dram0_ddr0_rptr0, :io_dram_data_valid_buf] => :io_dram0_data_valid_buf0
  port [:dram0_ddr0_rptr0, :io_dram_ecc_in_buf] => :dram0_ddr0_rptr0_io_dram_ecc_in_buf
  port [:dram0_ddr0_rptr0, :io_dram_data_in_buf] => :dram0_ddr0_rptr0_io_dram_data_in_buf
  port [:dram0_ddr0_rptr0, :dram_io_cas_l_buf] => :dram0_io_cas_l_buf0
  port [:dram0_ddr0_rptr0, :dram_io_channel_disabled_buf] => :dram0_io_channel_disabled_buf0
  port [:dram0_ddr0_rptr0, :dram_io_cke_buf] => :dram0_io_cke_buf0
  port [:dram0_ddr0_rptr0, :dram_io_clk_enable_buf] => :dram0_io_clk_enable_buf0
  port [:dram0_ddr0_rptr0, :dram_io_drive_data_buf] => :dram0_io_drive_data_buf0
  port [:dram0_ddr0_rptr0, :dram_io_drive_enable_buf] => :dram0_io_drive_enable_buf0
  port [:dram0_ddr0_rptr0, :dram_io_pad_clk_inv_buf] => :dram0_io_pad_clk_inv_buf0
  port [:dram0_ddr0_rptr0, :dram_io_pad_enable_buf] => :dram0_io_pad_enable_buf0
  port [:dram0_ddr0_rptr0, :dram_io_ras_l_buf] => :dram0_io_ras_l_buf0
  port [:dram0_ddr0_rptr0, :dram_io_write_en_l_buf] => :dram0_io_write_en_l_buf0
  port [:dram0_ddr0_rptr0, :dram_io_addr_buf] => :dram0_ddr0_rptr0_dram_io_addr_buf
  port [:dram0_ddr0_rptr0, :dram_io_bank_buf] => :dram0_ddr0_rptr0_dram_io_bank_buf
  port [:dram0_ddr0_rptr0, :dram_io_cs_l_buf] => :dram0_ddr0_rptr0_dram_io_cs_l_buf
  port [:dram0_ddr0_rptr0, :dram_io_data_out_buf] => :dram0_ddr0_rptr0_dram_io_data_out_buf
  port [:dram0_ddr0_rptr0, :dram_io_ptr_clk_inv_buf] => :dram0_ddr0_rptr0_dram_io_ptr_clk_inv_buf
  port :io_dram0_data_valid_buf1 => [:dram0_ddr0_rptr0, :io_dram_data_valid]
  port :io_dram0_ecc_in_buf1 => [:dram0_ddr0_rptr0, :io_dram_ecc_in]
  port :io_dram0_data_in_buf1 => [:dram0_ddr0_rptr0, :io_dram_data_in]
  port :dram0_io_cas_l => [:dram0_ddr0_rptr0, :dram_io_cas_l]
  port :dram0_io_channel_disabled => [:dram0_ddr0_rptr0, :dram_io_channel_disabled]
  port :dram0_io_cke => [:dram0_ddr0_rptr0, :dram_io_cke]
  port :dram0_io_clk_enable => [:dram0_ddr0_rptr0, :dram_io_clk_enable]
  port :dram0_io_drive_data => [:dram0_ddr0_rptr0, :dram_io_drive_data]
  port :dram0_io_drive_enable => [:dram0_ddr0_rptr0, :dram_io_drive_enable]
  port :dram0_io_pad_clk_inv => [:dram0_ddr0_rptr0, :dram_io_pad_clk_inv]
  port :dram0_io_pad_enable => [:dram0_ddr0_rptr0, :dram_io_pad_enable]
  port :dram0_io_ras_l => [:dram0_ddr0_rptr0, :dram_io_ras_l]
  port :dram0_io_write_en_l => [:dram0_ddr0_rptr0, :dram_io_write_en_l]
  port :dram0_io_addr => [:dram0_ddr0_rptr0, :dram_io_addr]
  port :dram0_io_bank => [:dram0_ddr0_rptr0, :dram_io_bank]
  port :dram0_io_cs_l => [:dram0_ddr0_rptr0, :dram_io_cs_l]
  port :dram0_io_data_out => [:dram0_ddr0_rptr0, :dram_io_data_out]
  port :dram0_io_ptr_clk_inv => [:dram0_ddr0_rptr0, :dram_io_ptr_clk_inv]

  instance :dram0_ddr0_rptr1, DramDdrRptr
  port [:dram0_ddr0_rptr1, :io_dram_data_valid_buf] => :io_dram0_data_valid_buf1
  port [:dram0_ddr0_rptr1, :io_dram_ecc_in_buf] => :dram0_ddr0_rptr1_io_dram_ecc_in_buf
  port [:dram0_ddr0_rptr1, :io_dram_data_in_buf] => :dram0_ddr0_rptr1_io_dram_data_in_buf
  port [:dram0_ddr0_rptr1, :dram_io_cas_l_buf] => :dram0_io_cas_l_buf1
  port [:dram0_ddr0_rptr1, :dram_io_channel_disabled_buf] => :dram0_io_channel_disabled_buf1
  port [:dram0_ddr0_rptr1, :dram_io_cke_buf] => :dram0_io_cke_buf1
  port [:dram0_ddr0_rptr1, :dram_io_clk_enable_buf] => :dram0_io_clk_enable_buf1
  port [:dram0_ddr0_rptr1, :dram_io_drive_data_buf] => :dram0_io_drive_data_buf1
  port [:dram0_ddr0_rptr1, :dram_io_drive_enable_buf] => :dram0_io_drive_enable_buf1
  port [:dram0_ddr0_rptr1, :dram_io_pad_clk_inv_buf] => :dram0_io_pad_clk_inv_buf1
  port [:dram0_ddr0_rptr1, :dram_io_pad_enable_buf] => :dram0_io_pad_enable_buf1
  port [:dram0_ddr0_rptr1, :dram_io_ras_l_buf] => :dram0_io_ras_l_buf1
  port [:dram0_ddr0_rptr1, :dram_io_write_en_l_buf] => :dram0_io_write_en_l_buf1
  port [:dram0_ddr0_rptr1, :dram_io_addr_buf] => :dram0_ddr0_rptr1_dram_io_addr_buf
  port [:dram0_ddr0_rptr1, :dram_io_bank_buf] => :dram0_ddr0_rptr1_dram_io_bank_buf
  port [:dram0_ddr0_rptr1, :dram_io_cs_l_buf] => :dram0_ddr0_rptr1_dram_io_cs_l_buf
  port [:dram0_ddr0_rptr1, :dram_io_data_out_buf] => :dram0_ddr0_rptr1_dram_io_data_out_buf
  port [:dram0_ddr0_rptr1, :dram_io_ptr_clk_inv_buf] => :dram0_ddr0_rptr1_dram_io_ptr_clk_inv_buf
  port :io_dram0_data_valid_buf2 => [:dram0_ddr0_rptr1, :io_dram_data_valid]
  port :io_dram0_ecc_in_buf2 => [:dram0_ddr0_rptr1, :io_dram_ecc_in]
  port :io_dram0_data_in_buf2 => [:dram0_ddr0_rptr1, :io_dram_data_in]
  port :dram0_io_cas_l_buf0 => [:dram0_ddr0_rptr1, :dram_io_cas_l]
  port :dram0_io_channel_disabled_buf0 => [:dram0_ddr0_rptr1, :dram_io_channel_disabled]
  port :dram0_io_cke_buf0 => [:dram0_ddr0_rptr1, :dram_io_cke]
  port :dram0_io_clk_enable_buf0 => [:dram0_ddr0_rptr1, :dram_io_clk_enable]
  port :dram0_io_drive_data_buf0 => [:dram0_ddr0_rptr1, :dram_io_drive_data]
  port :dram0_io_drive_enable_buf0 => [:dram0_ddr0_rptr1, :dram_io_drive_enable]
  port :dram0_io_pad_clk_inv_buf0 => [:dram0_ddr0_rptr1, :dram_io_pad_clk_inv]
  port :dram0_io_pad_enable_buf0 => [:dram0_ddr0_rptr1, :dram_io_pad_enable]
  port :dram0_io_ras_l_buf0 => [:dram0_ddr0_rptr1, :dram_io_ras_l]
  port :dram0_io_write_en_l_buf0 => [:dram0_ddr0_rptr1, :dram_io_write_en_l]
  port :dram0_io_addr_buf0 => [:dram0_ddr0_rptr1, :dram_io_addr]
  port :dram0_io_bank_buf0 => [:dram0_ddr0_rptr1, :dram_io_bank]
  port :dram0_io_cs_l_buf0 => [:dram0_ddr0_rptr1, :dram_io_cs_l]
  port :dram0_io_data_out_buf0 => [:dram0_ddr0_rptr1, :dram_io_data_out]
  port :dram0_io_ptr_clk_inv_buf0 => [:dram0_ddr0_rptr1, :dram_io_ptr_clk_inv]

  instance :dram0_ddr0_rptr2, DramDdrPadRptr
  port [:dram0_ddr0_rptr2, :io_dram_data_valid_buf] => :io_dram0_data_valid_buf2
  port [:dram0_ddr0_rptr2, :io_dram_ecc_in_buf] => :dram0_ddr0_rptr2_io_dram_ecc_in_buf
  port [:dram0_ddr0_rptr2, :io_dram_data_in_buf] => :dram0_ddr0_rptr2_io_dram_data_in_buf
  port [:dram0_ddr0_rptr2, :dram_io_cas_l_buf] => :dram0_io_cas_l_buf2
  port [:dram0_ddr0_rptr2, :dram_io_channel_disabled_buf] => :dram0_io_channel_disabled_buf2
  port [:dram0_ddr0_rptr2, :dram_io_cke_buf] => :dram0_io_cke_buf2
  port [:dram0_ddr0_rptr2, :dram_io_clk_enable_buf] => :dram0_io_clk_enable_buf2
  port [:dram0_ddr0_rptr2, :dram_io_drive_data_buf] => :dram0_io_drive_data_buf2
  port [:dram0_ddr0_rptr2, :dram_io_drive_enable_buf] => :dram0_io_drive_enable_buf2
  port [:dram0_ddr0_rptr2, :dram_io_pad_clk_inv_buf] => :dram0_io_pad_clk_inv_buf2
  port [:dram0_ddr0_rptr2, :dram_io_pad_enable_buf] => :dram0_io_pad_enable_buf2
  port [:dram0_ddr0_rptr2, :dram_io_ras_l_buf] => :dram0_io_ras_l_buf2
  port [:dram0_ddr0_rptr2, :dram_io_write_en_l_buf] => :dram0_io_write_en_l_buf2
  port [:dram0_ddr0_rptr2, :dram_io_addr_buf] => :dram0_ddr0_rptr2_dram_io_addr_buf
  port [:dram0_ddr0_rptr2, :dram_io_bank_buf] => :dram0_ddr0_rptr2_dram_io_bank_buf
  port [:dram0_ddr0_rptr2, :dram_io_cs_l_buf] => :dram0_ddr0_rptr2_dram_io_cs_l_buf
  port [:dram0_ddr0_rptr2, :dram_io_data_out_buf] => :dram0_ddr0_rptr2_dram_io_data_out_buf
  port [:dram0_ddr0_rptr2, :dram_io_ptr_clk_inv_buf] => :dram0_ddr0_rptr2_dram_io_ptr_clk_inv_buf
  port :io_dram0_data_valid => [:dram0_ddr0_rptr2, :io_dram_data_valid]
  port :io_dram0_ecc_in => [:dram0_ddr0_rptr2, :io_dram_ecc_in]
  port :io_dram0_data_in => [:dram0_ddr0_rptr2, :io_dram_data_in]
  port :dram0_io_cas_l_buf1 => [:dram0_ddr0_rptr2, :dram_io_cas_l]
  port :dram0_io_channel_disabled_buf1 => [:dram0_ddr0_rptr2, :dram_io_channel_disabled]
  port :dram0_io_cke_buf1 => [:dram0_ddr0_rptr2, :dram_io_cke]
  port :dram0_io_clk_enable_buf1 => [:dram0_ddr0_rptr2, :dram_io_clk_enable]
  port :dram0_io_drive_data_buf1 => [:dram0_ddr0_rptr2, :dram_io_drive_data]
  port :dram0_io_drive_enable_buf1 => [:dram0_ddr0_rptr2, :dram_io_drive_enable]
  port :dram0_io_pad_clk_inv_buf1 => [:dram0_ddr0_rptr2, :dram_io_pad_clk_inv]
  port :dram0_io_pad_enable_buf1 => [:dram0_ddr0_rptr2, :dram_io_pad_enable]
  port :dram0_io_ras_l_buf1 => [:dram0_ddr0_rptr2, :dram_io_ras_l]
  port :dram0_io_write_en_l_buf1 => [:dram0_ddr0_rptr2, :dram_io_write_en_l]
  port :dram0_io_addr_buf1 => [:dram0_ddr0_rptr2, :dram_io_addr]
  port :dram0_io_bank_buf1 => [:dram0_ddr0_rptr2, :dram_io_bank]
  port :dram0_io_cs_l_buf1 => [:dram0_ddr0_rptr2, :dram_io_cs_l]
  port :dram0_io_data_out_buf1 => [:dram0_ddr0_rptr2, :dram_io_data_out]
  port :dram0_io_ptr_clk_inv_buf1 => [:dram0_ddr0_rptr2, :dram_io_ptr_clk_inv]

  instance :dram1_ddr1_rptr0, Dram1Ddr1Rptr
  port [:dram1_ddr1_rptr0, :io_dram_data_valid_buf] => :io_dram1_data_valid_buf0
  port [:dram1_ddr1_rptr0, :io_dram_ecc_in_buf] => :dram1_ddr1_rptr0_io_dram_ecc_in_buf
  port [:dram1_ddr1_rptr0, :io_dram_data_in_buf] => :dram1_ddr1_rptr0_io_dram_data_in_buf
  port [:dram1_ddr1_rptr0, :dram_io_cas_l_buf] => :dram1_io_cas_l_buf0
  port [:dram1_ddr1_rptr0, :dram_io_channel_disabled_buf] => :dram1_io_channel_disabled_buf0
  port [:dram1_ddr1_rptr0, :dram_io_cke_buf] => :dram1_io_cke_buf0
  port [:dram1_ddr1_rptr0, :dram_io_clk_enable_buf] => :dram1_io_clk_enable_buf0
  port [:dram1_ddr1_rptr0, :dram_io_drive_data_buf] => :dram1_io_drive_data_buf0
  port [:dram1_ddr1_rptr0, :dram_io_drive_enable_buf] => :dram1_io_drive_enable_buf0
  port [:dram1_ddr1_rptr0, :dram_io_pad_clk_inv_buf] => :dram1_io_pad_clk_inv_buf0
  port [:dram1_ddr1_rptr0, :dram_io_pad_enable_buf] => :dram1_io_pad_enable_buf0
  port [:dram1_ddr1_rptr0, :dram_io_ras_l_buf] => :dram1_io_ras_l_buf0
  port [:dram1_ddr1_rptr0, :dram_io_write_en_l_buf] => :dram1_io_write_en_l_buf0
  port [:dram1_ddr1_rptr0, :dram_io_addr_buf] => :dram1_ddr1_rptr0_dram_io_addr_buf
  port [:dram1_ddr1_rptr0, :dram_io_bank_buf] => :dram1_ddr1_rptr0_dram_io_bank_buf
  port [:dram1_ddr1_rptr0, :dram_io_cs_l_buf] => :dram1_ddr1_rptr0_dram_io_cs_l_buf
  port [:dram1_ddr1_rptr0, :dram_io_data_out_buf] => :dram1_ddr1_rptr0_dram_io_data_out_buf
  port [:dram1_ddr1_rptr0, :dram_io_ptr_clk_inv_buf] => :dram1_ddr1_rptr0_dram_io_ptr_clk_inv_buf
  port :io_dram1_data_valid_buf1 => [:dram1_ddr1_rptr0, :io_dram_data_valid]
  port :io_dram1_ecc_in_buf1 => [:dram1_ddr1_rptr0, :io_dram_ecc_in]
  port :io_dram1_data_in_buf1 => [:dram1_ddr1_rptr0, :io_dram_data_in]
  port :dram1_io_cas_l => [:dram1_ddr1_rptr0, :dram_io_cas_l]
  port :dram1_io_channel_disabled => [:dram1_ddr1_rptr0, :dram_io_channel_disabled]
  port :dram1_io_cke => [:dram1_ddr1_rptr0, :dram_io_cke]
  port :dram1_io_clk_enable => [:dram1_ddr1_rptr0, :dram_io_clk_enable]
  port :dram1_io_drive_data => [:dram1_ddr1_rptr0, :dram_io_drive_data]
  port :dram1_io_drive_enable => [:dram1_ddr1_rptr0, :dram_io_drive_enable]
  port :dram1_io_pad_clk_inv => [:dram1_ddr1_rptr0, :dram_io_pad_clk_inv]
  port :dram1_io_pad_enable => [:dram1_ddr1_rptr0, :dram_io_pad_enable]
  port :dram1_io_ras_l => [:dram1_ddr1_rptr0, :dram_io_ras_l]
  port :dram1_io_write_en_l => [:dram1_ddr1_rptr0, :dram_io_write_en_l]
  port :dram1_io_addr => [:dram1_ddr1_rptr0, :dram_io_addr]
  port :dram1_io_bank => [:dram1_ddr1_rptr0, :dram_io_bank]
  port :dram1_io_cs_l => [:dram1_ddr1_rptr0, :dram_io_cs_l]
  port :dram1_io_data_out => [:dram1_ddr1_rptr0, :dram_io_data_out]
  port :dram1_io_ptr_clk_inv => [:dram1_ddr1_rptr0, :dram_io_ptr_clk_inv]

  instance :dram1_ddr1_rptr1, DramDdrRptrSouth
  port [:dram1_ddr1_rptr1, :io_dram_data_valid_buf] => :io_dram1_data_valid_buf1
  port [:dram1_ddr1_rptr1, :io_dram_ecc_in_buf] => :dram1_ddr1_rptr1_io_dram_ecc_in_buf
  port [:dram1_ddr1_rptr1, :io_dram_data_in_buf] => :dram1_ddr1_rptr1_io_dram_data_in_buf
  port [:dram1_ddr1_rptr1, :dram_io_cas_l_buf] => :dram1_io_cas_l_buf1
  port [:dram1_ddr1_rptr1, :dram_io_channel_disabled_buf] => :dram1_io_channel_disabled_buf1
  port [:dram1_ddr1_rptr1, :dram_io_cke_buf] => :dram1_io_cke_buf1
  port [:dram1_ddr1_rptr1, :dram_io_clk_enable_buf] => :dram1_io_clk_enable_buf1
  port [:dram1_ddr1_rptr1, :dram_io_drive_data_buf] => :dram1_io_drive_data_buf1
  port [:dram1_ddr1_rptr1, :dram_io_drive_enable_buf] => :dram1_io_drive_enable_buf1
  port [:dram1_ddr1_rptr1, :dram_io_pad_clk_inv_buf] => :dram1_io_pad_clk_inv_buf1
  port [:dram1_ddr1_rptr1, :dram_io_pad_enable_buf] => :dram1_io_pad_enable_buf1
  port [:dram1_ddr1_rptr1, :dram_io_ras_l_buf] => :dram1_io_ras_l_buf1
  port [:dram1_ddr1_rptr1, :dram_io_write_en_l_buf] => :dram1_io_write_en_l_buf1
  port [:dram1_ddr1_rptr1, :dram_io_addr_buf] => :dram1_ddr1_rptr1_dram_io_addr_buf
  port [:dram1_ddr1_rptr1, :dram_io_bank_buf] => :dram1_ddr1_rptr1_dram_io_bank_buf
  port [:dram1_ddr1_rptr1, :dram_io_cs_l_buf] => :dram1_ddr1_rptr1_dram_io_cs_l_buf
  port [:dram1_ddr1_rptr1, :dram_io_data_out_buf] => :dram1_ddr1_rptr1_dram_io_data_out_buf
  port [:dram1_ddr1_rptr1, :dram_io_ptr_clk_inv_buf] => :dram1_ddr1_rptr1_dram_io_ptr_clk_inv_buf
  port :io_dram1_data_valid_buf2 => [:dram1_ddr1_rptr1, :io_dram_data_valid]
  port :io_dram1_ecc_in_buf2 => [:dram1_ddr1_rptr1, :io_dram_ecc_in]
  port :io_dram1_data_in_buf2 => [:dram1_ddr1_rptr1, :io_dram_data_in]
  port :dram1_io_cas_l_buf0 => [:dram1_ddr1_rptr1, :dram_io_cas_l]
  port :dram1_io_channel_disabled_buf0 => [:dram1_ddr1_rptr1, :dram_io_channel_disabled]
  port :dram1_io_cke_buf0 => [:dram1_ddr1_rptr1, :dram_io_cke]
  port :dram1_io_clk_enable_buf0 => [:dram1_ddr1_rptr1, :dram_io_clk_enable]
  port :dram1_io_drive_data_buf0 => [:dram1_ddr1_rptr1, :dram_io_drive_data]
  port :dram1_io_drive_enable_buf0 => [:dram1_ddr1_rptr1, :dram_io_drive_enable]
  port :dram1_io_pad_clk_inv_buf0 => [:dram1_ddr1_rptr1, :dram_io_pad_clk_inv]
  port :dram1_io_pad_enable_buf0 => [:dram1_ddr1_rptr1, :dram_io_pad_enable]
  port :dram1_io_ras_l_buf0 => [:dram1_ddr1_rptr1, :dram_io_ras_l]
  port :dram1_io_write_en_l_buf0 => [:dram1_ddr1_rptr1, :dram_io_write_en_l]
  port :dram1_io_addr_buf0 => [:dram1_ddr1_rptr1, :dram_io_addr]
  port :dram1_io_bank_buf0 => [:dram1_ddr1_rptr1, :dram_io_bank]
  port :dram1_io_cs_l_buf0 => [:dram1_ddr1_rptr1, :dram_io_cs_l]
  port :dram1_io_data_out_buf0 => [:dram1_ddr1_rptr1, :dram_io_data_out]
  port :dram1_io_ptr_clk_inv_buf0 => [:dram1_ddr1_rptr1, :dram_io_ptr_clk_inv]

  instance :dram1_ddr1_rptr2, DramDdrPadRptrSouth
  port [:dram1_ddr1_rptr2, :io_dram_data_valid_buf] => :io_dram1_data_valid_buf2
  port [:dram1_ddr1_rptr2, :io_dram_ecc_in_buf] => :dram1_ddr1_rptr2_io_dram_ecc_in_buf
  port [:dram1_ddr1_rptr2, :io_dram_data_in_buf] => :dram1_ddr1_rptr2_io_dram_data_in_buf
  port [:dram1_ddr1_rptr2, :dram_io_cas_l_buf] => :dram1_io_cas_l_buf2
  port [:dram1_ddr1_rptr2, :dram_io_channel_disabled_buf] => :dram1_io_channel_disabled_buf2
  port [:dram1_ddr1_rptr2, :dram_io_cke_buf] => :dram1_io_cke_buf2
  port [:dram1_ddr1_rptr2, :dram_io_clk_enable_buf] => :dram1_io_clk_enable_buf2
  port [:dram1_ddr1_rptr2, :dram_io_drive_data_buf] => :dram1_io_drive_data_buf2
  port [:dram1_ddr1_rptr2, :dram_io_drive_enable_buf] => :dram1_io_drive_enable_buf2
  port [:dram1_ddr1_rptr2, :dram_io_pad_clk_inv_buf] => :dram1_io_pad_clk_inv_buf2
  port [:dram1_ddr1_rptr2, :dram_io_pad_enable_buf] => :dram1_io_pad_enable_buf2
  port [:dram1_ddr1_rptr2, :dram_io_ras_l_buf] => :dram1_io_ras_l_buf2
  port [:dram1_ddr1_rptr2, :dram_io_write_en_l_buf] => :dram1_io_write_en_l_buf2
  port [:dram1_ddr1_rptr2, :dram_io_addr_buf] => :dram1_ddr1_rptr2_dram_io_addr_buf
  port [:dram1_ddr1_rptr2, :dram_io_bank_buf] => :dram1_ddr1_rptr2_dram_io_bank_buf
  port [:dram1_ddr1_rptr2, :dram_io_cs_l_buf] => :dram1_ddr1_rptr2_dram_io_cs_l_buf
  port [:dram1_ddr1_rptr2, :dram_io_data_out_buf] => :dram1_ddr1_rptr2_dram_io_data_out_buf
  port [:dram1_ddr1_rptr2, :dram_io_ptr_clk_inv_buf] => :dram1_ddr1_rptr2_dram_io_ptr_clk_inv_buf
  port :io_dram1_data_valid => [:dram1_ddr1_rptr2, :io_dram_data_valid]
  port :io_dram1_ecc_in => [:dram1_ddr1_rptr2, :io_dram_ecc_in]
  port :io_dram1_data_in => [:dram1_ddr1_rptr2, :io_dram_data_in]
  port :dram1_io_cas_l_buf1 => [:dram1_ddr1_rptr2, :dram_io_cas_l]
  port :dram1_io_channel_disabled_buf1 => [:dram1_ddr1_rptr2, :dram_io_channel_disabled]
  port :dram1_io_cke_buf1 => [:dram1_ddr1_rptr2, :dram_io_cke]
  port :dram1_io_clk_enable_buf1 => [:dram1_ddr1_rptr2, :dram_io_clk_enable]
  port :dram1_io_drive_data_buf1 => [:dram1_ddr1_rptr2, :dram_io_drive_data]
  port :dram1_io_drive_enable_buf1 => [:dram1_ddr1_rptr2, :dram_io_drive_enable]
  port :dram1_io_pad_clk_inv_buf1 => [:dram1_ddr1_rptr2, :dram_io_pad_clk_inv]
  port :dram1_io_pad_enable_buf1 => [:dram1_ddr1_rptr2, :dram_io_pad_enable]
  port :dram1_io_ras_l_buf1 => [:dram1_ddr1_rptr2, :dram_io_ras_l]
  port :dram1_io_write_en_l_buf1 => [:dram1_ddr1_rptr2, :dram_io_write_en_l]
  port :dram1_io_addr_buf1 => [:dram1_ddr1_rptr2, :dram_io_addr]
  port :dram1_io_bank_buf1 => [:dram1_ddr1_rptr2, :dram_io_bank]
  port :dram1_io_cs_l_buf1 => [:dram1_ddr1_rptr2, :dram_io_cs_l]
  port :dram1_io_data_out_buf1 => [:dram1_ddr1_rptr2, :dram_io_data_out]
  port :dram1_io_ptr_clk_inv_buf1 => [:dram1_ddr1_rptr2, :dram_io_ptr_clk_inv]

  instance :dram2_ddr2_rptr0, Dram2Ddr2Rptr
  port [:dram2_ddr2_rptr0, :io_dram_data_valid_buf] => :io_dram2_data_valid_buf0
  port [:dram2_ddr2_rptr0, :io_dram_ecc_in_buf] => :dram2_ddr2_rptr0_io_dram_ecc_in_buf
  port [:dram2_ddr2_rptr0, :io_dram_data_in_buf] => :dram2_ddr2_rptr0_io_dram_data_in_buf
  port [:dram2_ddr2_rptr0, :dram_io_cas_l_buf] => :dram2_io_cas_l_buf0
  port [:dram2_ddr2_rptr0, :dram_io_channel_disabled_buf] => :dram2_io_channel_disabled_buf0
  port [:dram2_ddr2_rptr0, :dram_io_cke_buf] => :dram2_io_cke_buf0
  port [:dram2_ddr2_rptr0, :dram_io_clk_enable_buf] => :dram2_io_clk_enable_buf0
  port [:dram2_ddr2_rptr0, :dram_io_drive_data_buf] => :dram2_io_drive_data_buf0
  port [:dram2_ddr2_rptr0, :dram_io_drive_enable_buf] => :dram2_io_drive_enable_buf0
  port [:dram2_ddr2_rptr0, :dram_io_pad_clk_inv_buf] => :dram2_io_pad_clk_inv_buf0
  port [:dram2_ddr2_rptr0, :dram_io_pad_enable_buf] => :dram2_io_pad_enable_buf0
  port [:dram2_ddr2_rptr0, :dram_io_ras_l_buf] => :dram2_io_ras_l_buf0
  port [:dram2_ddr2_rptr0, :dram_io_write_en_l_buf] => :dram2_io_write_en_l_buf0
  port [:dram2_ddr2_rptr0, :dram_io_addr_buf] => :dram2_ddr2_rptr0_dram_io_addr_buf
  port [:dram2_ddr2_rptr0, :dram_io_bank_buf] => :dram2_ddr2_rptr0_dram_io_bank_buf
  port [:dram2_ddr2_rptr0, :dram_io_cs_l_buf] => :dram2_ddr2_rptr0_dram_io_cs_l_buf
  port [:dram2_ddr2_rptr0, :dram_io_data_out_buf] => :dram2_ddr2_rptr0_dram_io_data_out_buf
  port [:dram2_ddr2_rptr0, :dram_io_ptr_clk_inv_buf] => :dram2_ddr2_rptr0_dram_io_ptr_clk_inv_buf
  port :io_dram2_data_valid_buf1 => [:dram2_ddr2_rptr0, :io_dram_data_valid]
  port :io_dram2_ecc_in_buf1 => [:dram2_ddr2_rptr0, :io_dram_ecc_in]
  port :io_dram2_data_in_buf1 => [:dram2_ddr2_rptr0, :io_dram_data_in]
  port :dram2_io_cas_l => [:dram2_ddr2_rptr0, :dram_io_cas_l]
  port :dram2_io_channel_disabled => [:dram2_ddr2_rptr0, :dram_io_channel_disabled]
  port :dram2_io_cke => [:dram2_ddr2_rptr0, :dram_io_cke]
  port :dram2_io_clk_enable => [:dram2_ddr2_rptr0, :dram_io_clk_enable]
  port :dram2_io_drive_data => [:dram2_ddr2_rptr0, :dram_io_drive_data]
  port :dram2_io_drive_enable => [:dram2_ddr2_rptr0, :dram_io_drive_enable]
  port :dram2_io_pad_clk_inv => [:dram2_ddr2_rptr0, :dram_io_pad_clk_inv]
  port :dram2_io_pad_enable => [:dram2_ddr2_rptr0, :dram_io_pad_enable]
  port :dram2_io_ras_l => [:dram2_ddr2_rptr0, :dram_io_ras_l]
  port :dram2_io_write_en_l => [:dram2_ddr2_rptr0, :dram_io_write_en_l]
  port :dram2_io_addr => [:dram2_ddr2_rptr0, :dram_io_addr]
  port :dram2_io_bank => [:dram2_ddr2_rptr0, :dram_io_bank]
  port :dram2_io_cs_l => [:dram2_ddr2_rptr0, :dram_io_cs_l]
  port :dram2_io_data_out => [:dram2_ddr2_rptr0, :dram_io_data_out]
  port :dram2_io_ptr_clk_inv => [:dram2_ddr2_rptr0, :dram_io_ptr_clk_inv]

  instance :dram2_ddr2_rptr1, DramDdrRptr
  port [:dram2_ddr2_rptr1, :io_dram_data_valid_buf] => :io_dram2_data_valid_buf1
  port [:dram2_ddr2_rptr1, :io_dram_ecc_in_buf] => :dram2_ddr2_rptr1_io_dram_ecc_in_buf
  port [:dram2_ddr2_rptr1, :io_dram_data_in_buf] => :dram2_ddr2_rptr1_io_dram_data_in_buf
  port [:dram2_ddr2_rptr1, :dram_io_cas_l_buf] => :dram2_io_cas_l_buf1
  port [:dram2_ddr2_rptr1, :dram_io_channel_disabled_buf] => :dram2_io_channel_disabled_buf1
  port [:dram2_ddr2_rptr1, :dram_io_cke_buf] => :dram2_io_cke_buf1
  port [:dram2_ddr2_rptr1, :dram_io_clk_enable_buf] => :dram2_io_clk_enable_buf1
  port [:dram2_ddr2_rptr1, :dram_io_drive_data_buf] => :dram2_io_drive_data_buf1
  port [:dram2_ddr2_rptr1, :dram_io_drive_enable_buf] => :dram2_io_drive_enable_buf1
  port [:dram2_ddr2_rptr1, :dram_io_pad_clk_inv_buf] => :dram2_io_pad_clk_inv_buf1
  port [:dram2_ddr2_rptr1, :dram_io_pad_enable_buf] => :dram2_io_pad_enable_buf1
  port [:dram2_ddr2_rptr1, :dram_io_ras_l_buf] => :dram2_io_ras_l_buf1
  port [:dram2_ddr2_rptr1, :dram_io_write_en_l_buf] => :dram2_io_write_en_l_buf1
  port [:dram2_ddr2_rptr1, :dram_io_addr_buf] => :dram2_ddr2_rptr1_dram_io_addr_buf
  port [:dram2_ddr2_rptr1, :dram_io_bank_buf] => :dram2_ddr2_rptr1_dram_io_bank_buf
  port [:dram2_ddr2_rptr1, :dram_io_cs_l_buf] => :dram2_ddr2_rptr1_dram_io_cs_l_buf
  port [:dram2_ddr2_rptr1, :dram_io_data_out_buf] => :dram2_ddr2_rptr1_dram_io_data_out_buf
  port [:dram2_ddr2_rptr1, :dram_io_ptr_clk_inv_buf] => :dram2_ddr2_rptr1_dram_io_ptr_clk_inv_buf
  port :io_dram2_data_valid_buf2 => [:dram2_ddr2_rptr1, :io_dram_data_valid]
  port :io_dram2_ecc_in_buf2 => [:dram2_ddr2_rptr1, :io_dram_ecc_in]
  port :io_dram2_data_in_buf2 => [:dram2_ddr2_rptr1, :io_dram_data_in]
  port :dram2_io_cas_l_buf0 => [:dram2_ddr2_rptr1, :dram_io_cas_l]
  port :dram2_io_channel_disabled_buf0 => [:dram2_ddr2_rptr1, :dram_io_channel_disabled]
  port :dram2_io_cke_buf0 => [:dram2_ddr2_rptr1, :dram_io_cke]
  port :dram2_io_clk_enable_buf0 => [:dram2_ddr2_rptr1, :dram_io_clk_enable]
  port :dram2_io_drive_data_buf0 => [:dram2_ddr2_rptr1, :dram_io_drive_data]
  port :dram2_io_drive_enable_buf0 => [:dram2_ddr2_rptr1, :dram_io_drive_enable]
  port :dram2_io_pad_clk_inv_buf0 => [:dram2_ddr2_rptr1, :dram_io_pad_clk_inv]
  port :dram2_io_pad_enable_buf0 => [:dram2_ddr2_rptr1, :dram_io_pad_enable]
  port :dram2_io_ras_l_buf0 => [:dram2_ddr2_rptr1, :dram_io_ras_l]
  port :dram2_io_write_en_l_buf0 => [:dram2_ddr2_rptr1, :dram_io_write_en_l]
  port :dram2_io_addr_buf0 => [:dram2_ddr2_rptr1, :dram_io_addr]
  port :dram2_io_bank_buf0 => [:dram2_ddr2_rptr1, :dram_io_bank]
  port :dram2_io_cs_l_buf0 => [:dram2_ddr2_rptr1, :dram_io_cs_l]
  port :dram2_io_data_out_buf0 => [:dram2_ddr2_rptr1, :dram_io_data_out]
  port :dram2_io_ptr_clk_inv_buf0 => [:dram2_ddr2_rptr1, :dram_io_ptr_clk_inv]

  instance :dram2_ddr2_rptr2, DramDdrPadRptr
  port [:dram2_ddr2_rptr2, :io_dram_data_valid_buf] => :io_dram2_data_valid_buf2
  port [:dram2_ddr2_rptr2, :io_dram_ecc_in_buf] => :dram2_ddr2_rptr2_io_dram_ecc_in_buf
  port [:dram2_ddr2_rptr2, :io_dram_data_in_buf] => :dram2_ddr2_rptr2_io_dram_data_in_buf
  port [:dram2_ddr2_rptr2, :dram_io_cas_l_buf] => :dram2_io_cas_l_buf2
  port [:dram2_ddr2_rptr2, :dram_io_channel_disabled_buf] => :dram2_io_channel_disabled_buf2
  port [:dram2_ddr2_rptr2, :dram_io_cke_buf] => :dram2_io_cke_buf2
  port [:dram2_ddr2_rptr2, :dram_io_clk_enable_buf] => :dram2_io_clk_enable_buf2
  port [:dram2_ddr2_rptr2, :dram_io_drive_data_buf] => :dram2_io_drive_data_buf2
  port [:dram2_ddr2_rptr2, :dram_io_drive_enable_buf] => :dram2_io_drive_enable_buf2
  port [:dram2_ddr2_rptr2, :dram_io_pad_clk_inv_buf] => :dram2_io_pad_clk_inv_buf2
  port [:dram2_ddr2_rptr2, :dram_io_pad_enable_buf] => :dram2_io_pad_enable_buf2
  port [:dram2_ddr2_rptr2, :dram_io_ras_l_buf] => :dram2_io_ras_l_buf2
  port [:dram2_ddr2_rptr2, :dram_io_write_en_l_buf] => :dram2_io_write_en_l_buf2
  port [:dram2_ddr2_rptr2, :dram_io_addr_buf] => :dram2_ddr2_rptr2_dram_io_addr_buf
  port [:dram2_ddr2_rptr2, :dram_io_bank_buf] => :dram2_ddr2_rptr2_dram_io_bank_buf
  port [:dram2_ddr2_rptr2, :dram_io_cs_l_buf] => :dram2_ddr2_rptr2_dram_io_cs_l_buf
  port [:dram2_ddr2_rptr2, :dram_io_data_out_buf] => :dram2_ddr2_rptr2_dram_io_data_out_buf
  port [:dram2_ddr2_rptr2, :dram_io_ptr_clk_inv_buf] => :dram2_ddr2_rptr2_dram_io_ptr_clk_inv_buf
  port :io_dram2_data_valid => [:dram2_ddr2_rptr2, :io_dram_data_valid]
  port :io_dram2_ecc_in => [:dram2_ddr2_rptr2, :io_dram_ecc_in]
  port :io_dram2_data_in => [:dram2_ddr2_rptr2, :io_dram_data_in]
  port :dram2_io_cas_l_buf1 => [:dram2_ddr2_rptr2, :dram_io_cas_l]
  port :dram2_io_channel_disabled_buf1 => [:dram2_ddr2_rptr2, :dram_io_channel_disabled]
  port :dram2_io_cke_buf1 => [:dram2_ddr2_rptr2, :dram_io_cke]
  port :dram2_io_clk_enable_buf1 => [:dram2_ddr2_rptr2, :dram_io_clk_enable]
  port :dram2_io_drive_data_buf1 => [:dram2_ddr2_rptr2, :dram_io_drive_data]
  port :dram2_io_drive_enable_buf1 => [:dram2_ddr2_rptr2, :dram_io_drive_enable]
  port :dram2_io_pad_clk_inv_buf1 => [:dram2_ddr2_rptr2, :dram_io_pad_clk_inv]
  port :dram2_io_pad_enable_buf1 => [:dram2_ddr2_rptr2, :dram_io_pad_enable]
  port :dram2_io_ras_l_buf1 => [:dram2_ddr2_rptr2, :dram_io_ras_l]
  port :dram2_io_write_en_l_buf1 => [:dram2_ddr2_rptr2, :dram_io_write_en_l]
  port :dram2_io_addr_buf1 => [:dram2_ddr2_rptr2, :dram_io_addr]
  port :dram2_io_bank_buf1 => [:dram2_ddr2_rptr2, :dram_io_bank]
  port :dram2_io_cs_l_buf1 => [:dram2_ddr2_rptr2, :dram_io_cs_l]
  port :dram2_io_data_out_buf1 => [:dram2_ddr2_rptr2, :dram_io_data_out]
  port :dram2_io_ptr_clk_inv_buf1 => [:dram2_ddr2_rptr2, :dram_io_ptr_clk_inv]

  instance :dram3_ddr3_rptr0, Dram3Ddr3Rptr
  port [:dram3_ddr3_rptr0, :io_dram_data_valid_buf] => :io_dram3_data_valid_buf0
  port [:dram3_ddr3_rptr0, :io_dram_ecc_in_buf] => :dram3_ddr3_rptr0_io_dram_ecc_in_buf
  port [:dram3_ddr3_rptr0, :io_dram_data_in_buf] => :dram3_ddr3_rptr0_io_dram_data_in_buf
  port [:dram3_ddr3_rptr0, :dram_io_cas_l_buf] => :dram3_io_cas_l_buf0
  port [:dram3_ddr3_rptr0, :dram_io_channel_disabled_buf] => :dram3_io_channel_disabled_buf0
  port [:dram3_ddr3_rptr0, :dram_io_cke_buf] => :dram3_io_cke_buf0
  port [:dram3_ddr3_rptr0, :dram_io_clk_enable_buf] => :dram3_io_clk_enable_buf0
  port [:dram3_ddr3_rptr0, :dram_io_drive_data_buf] => :dram3_io_drive_data_buf0
  port [:dram3_ddr3_rptr0, :dram_io_drive_enable_buf] => :dram3_io_drive_enable_buf0
  port [:dram3_ddr3_rptr0, :dram_io_pad_clk_inv_buf] => :dram3_io_pad_clk_inv_buf0
  port [:dram3_ddr3_rptr0, :dram_io_pad_enable_buf] => :dram3_io_pad_enable_buf0
  port [:dram3_ddr3_rptr0, :dram_io_ras_l_buf] => :dram3_io_ras_l_buf0
  port [:dram3_ddr3_rptr0, :dram_io_write_en_l_buf] => :dram3_io_write_en_l_buf0
  port [:dram3_ddr3_rptr0, :dram_io_addr_buf] => :dram3_ddr3_rptr0_dram_io_addr_buf
  port [:dram3_ddr3_rptr0, :dram_io_bank_buf] => :dram3_ddr3_rptr0_dram_io_bank_buf
  port [:dram3_ddr3_rptr0, :dram_io_cs_l_buf] => :dram3_ddr3_rptr0_dram_io_cs_l_buf
  port [:dram3_ddr3_rptr0, :dram_io_data_out_buf] => :dram3_ddr3_rptr0_dram_io_data_out_buf
  port [:dram3_ddr3_rptr0, :dram_io_ptr_clk_inv_buf] => :dram3_ddr3_rptr0_dram_io_ptr_clk_inv_buf
  port :io_dram3_data_valid_buf1 => [:dram3_ddr3_rptr0, :io_dram_data_valid]
  port :io_dram3_ecc_in_buf1 => [:dram3_ddr3_rptr0, :io_dram_ecc_in]
  port :io_dram3_data_in_buf1 => [:dram3_ddr3_rptr0, :io_dram_data_in]
  port :dram3_io_cas_l => [:dram3_ddr3_rptr0, :dram_io_cas_l]
  port :dram3_io_channel_disabled => [:dram3_ddr3_rptr0, :dram_io_channel_disabled]
  port :dram3_io_cke => [:dram3_ddr3_rptr0, :dram_io_cke]
  port :dram3_io_clk_enable => [:dram3_ddr3_rptr0, :dram_io_clk_enable]
  port :dram3_io_drive_data => [:dram3_ddr3_rptr0, :dram_io_drive_data]
  port :dram3_io_drive_enable => [:dram3_ddr3_rptr0, :dram_io_drive_enable]
  port :dram3_io_pad_clk_inv => [:dram3_ddr3_rptr0, :dram_io_pad_clk_inv]
  port :dram3_io_pad_enable => [:dram3_ddr3_rptr0, :dram_io_pad_enable]
  port :dram3_io_ras_l => [:dram3_ddr3_rptr0, :dram_io_ras_l]
  port :dram3_io_write_en_l => [:dram3_ddr3_rptr0, :dram_io_write_en_l]
  port :dram3_io_addr => [:dram3_ddr3_rptr0, :dram_io_addr]
  port :dram3_io_bank => [:dram3_ddr3_rptr0, :dram_io_bank]
  port :dram3_io_cs_l => [:dram3_ddr3_rptr0, :dram_io_cs_l]
  port :dram3_io_data_out => [:dram3_ddr3_rptr0, :dram_io_data_out]
  port :dram3_io_ptr_clk_inv => [:dram3_ddr3_rptr0, :dram_io_ptr_clk_inv]

  instance :dram3_ddr3_rptr1, DramDdrRptrSouth
  port [:dram3_ddr3_rptr1, :io_dram_data_valid_buf] => :io_dram3_data_valid_buf1
  port [:dram3_ddr3_rptr1, :io_dram_ecc_in_buf] => :dram3_ddr3_rptr1_io_dram_ecc_in_buf
  port [:dram3_ddr3_rptr1, :io_dram_data_in_buf] => :dram3_ddr3_rptr1_io_dram_data_in_buf
  port [:dram3_ddr3_rptr1, :dram_io_cas_l_buf] => :dram3_io_cas_l_buf1
  port [:dram3_ddr3_rptr1, :dram_io_channel_disabled_buf] => :dram3_io_channel_disabled_buf1
  port [:dram3_ddr3_rptr1, :dram_io_cke_buf] => :dram3_io_cke_buf1
  port [:dram3_ddr3_rptr1, :dram_io_clk_enable_buf] => :dram3_io_clk_enable_buf1
  port [:dram3_ddr3_rptr1, :dram_io_drive_data_buf] => :dram3_io_drive_data_buf1
  port [:dram3_ddr3_rptr1, :dram_io_drive_enable_buf] => :dram3_io_drive_enable_buf1
  port [:dram3_ddr3_rptr1, :dram_io_pad_clk_inv_buf] => :dram3_io_pad_clk_inv_buf1
  port [:dram3_ddr3_rptr1, :dram_io_pad_enable_buf] => :dram3_io_pad_enable_buf1
  port [:dram3_ddr3_rptr1, :dram_io_ras_l_buf] => :dram3_io_ras_l_buf1
  port [:dram3_ddr3_rptr1, :dram_io_write_en_l_buf] => :dram3_io_write_en_l_buf1
  port [:dram3_ddr3_rptr1, :dram_io_addr_buf] => :dram3_ddr3_rptr1_dram_io_addr_buf
  port [:dram3_ddr3_rptr1, :dram_io_bank_buf] => :dram3_ddr3_rptr1_dram_io_bank_buf
  port [:dram3_ddr3_rptr1, :dram_io_cs_l_buf] => :dram3_ddr3_rptr1_dram_io_cs_l_buf
  port [:dram3_ddr3_rptr1, :dram_io_data_out_buf] => :dram3_ddr3_rptr1_dram_io_data_out_buf
  port [:dram3_ddr3_rptr1, :dram_io_ptr_clk_inv_buf] => :dram3_ddr3_rptr1_dram_io_ptr_clk_inv_buf
  port :io_dram3_data_valid_buf2 => [:dram3_ddr3_rptr1, :io_dram_data_valid]
  port :io_dram3_ecc_in_buf2 => [:dram3_ddr3_rptr1, :io_dram_ecc_in]
  port :io_dram3_data_in_buf2 => [:dram3_ddr3_rptr1, :io_dram_data_in]
  port :dram3_io_cas_l_buf0 => [:dram3_ddr3_rptr1, :dram_io_cas_l]
  port :dram3_io_channel_disabled_buf0 => [:dram3_ddr3_rptr1, :dram_io_channel_disabled]
  port :dram3_io_cke_buf0 => [:dram3_ddr3_rptr1, :dram_io_cke]
  port :dram3_io_clk_enable_buf0 => [:dram3_ddr3_rptr1, :dram_io_clk_enable]
  port :dram3_io_drive_data_buf0 => [:dram3_ddr3_rptr1, :dram_io_drive_data]
  port :dram3_io_drive_enable_buf0 => [:dram3_ddr3_rptr1, :dram_io_drive_enable]
  port :dram3_io_pad_clk_inv_buf0 => [:dram3_ddr3_rptr1, :dram_io_pad_clk_inv]
  port :dram3_io_pad_enable_buf0 => [:dram3_ddr3_rptr1, :dram_io_pad_enable]
  port :dram3_io_ras_l_buf0 => [:dram3_ddr3_rptr1, :dram_io_ras_l]
  port :dram3_io_write_en_l_buf0 => [:dram3_ddr3_rptr1, :dram_io_write_en_l]
  port :dram3_io_addr_buf0 => [:dram3_ddr3_rptr1, :dram_io_addr]
  port :dram3_io_bank_buf0 => [:dram3_ddr3_rptr1, :dram_io_bank]
  port :dram3_io_cs_l_buf0 => [:dram3_ddr3_rptr1, :dram_io_cs_l]
  port :dram3_io_data_out_buf0 => [:dram3_ddr3_rptr1, :dram_io_data_out]
  port :dram3_io_ptr_clk_inv_buf0 => [:dram3_ddr3_rptr1, :dram_io_ptr_clk_inv]

  instance :dram3_ddr3_rptr2, DramDdrPadRptrSouth
  port [:dram3_ddr3_rptr2, :io_dram_data_valid_buf] => :io_dram3_data_valid_buf2
  port [:dram3_ddr3_rptr2, :io_dram_ecc_in_buf] => :dram3_ddr3_rptr2_io_dram_ecc_in_buf
  port [:dram3_ddr3_rptr2, :io_dram_data_in_buf] => :dram3_ddr3_rptr2_io_dram_data_in_buf
  port [:dram3_ddr3_rptr2, :dram_io_cas_l_buf] => :dram3_io_cas_l_buf2
  port [:dram3_ddr3_rptr2, :dram_io_channel_disabled_buf] => :dram3_io_channel_disabled_buf2
  port [:dram3_ddr3_rptr2, :dram_io_cke_buf] => :dram3_io_cke_buf2
  port [:dram3_ddr3_rptr2, :dram_io_clk_enable_buf] => :dram3_io_clk_enable_buf2
  port [:dram3_ddr3_rptr2, :dram_io_drive_data_buf] => :dram3_io_drive_data_buf2
  port [:dram3_ddr3_rptr2, :dram_io_drive_enable_buf] => :dram3_io_drive_enable_buf2
  port [:dram3_ddr3_rptr2, :dram_io_pad_clk_inv_buf] => :dram3_io_pad_clk_inv_buf2
  port [:dram3_ddr3_rptr2, :dram_io_pad_enable_buf] => :dram3_io_pad_enable_buf2
  port [:dram3_ddr3_rptr2, :dram_io_ras_l_buf] => :dram3_io_ras_l_buf2
  port [:dram3_ddr3_rptr2, :dram_io_write_en_l_buf] => :dram3_io_write_en_l_buf2
  port [:dram3_ddr3_rptr2, :dram_io_addr_buf] => :dram3_ddr3_rptr2_dram_io_addr_buf
  port [:dram3_ddr3_rptr2, :dram_io_bank_buf] => :dram3_ddr3_rptr2_dram_io_bank_buf
  port [:dram3_ddr3_rptr2, :dram_io_cs_l_buf] => :dram3_ddr3_rptr2_dram_io_cs_l_buf
  port [:dram3_ddr3_rptr2, :dram_io_data_out_buf] => :dram3_ddr3_rptr2_dram_io_data_out_buf
  port [:dram3_ddr3_rptr2, :dram_io_ptr_clk_inv_buf] => :dram3_ddr3_rptr2_dram_io_ptr_clk_inv_buf
  port :io_dram3_data_valid => [:dram3_ddr3_rptr2, :io_dram_data_valid]
  port :io_dram3_ecc_in => [:dram3_ddr3_rptr2, :io_dram_ecc_in]
  port :io_dram3_data_in => [:dram3_ddr3_rptr2, :io_dram_data_in]
  port :dram3_io_cas_l_buf1 => [:dram3_ddr3_rptr2, :dram_io_cas_l]
  port :dram3_io_channel_disabled_buf1 => [:dram3_ddr3_rptr2, :dram_io_channel_disabled]
  port :dram3_io_cke_buf1 => [:dram3_ddr3_rptr2, :dram_io_cke]
  port :dram3_io_clk_enable_buf1 => [:dram3_ddr3_rptr2, :dram_io_clk_enable]
  port :dram3_io_drive_data_buf1 => [:dram3_ddr3_rptr2, :dram_io_drive_data]
  port :dram3_io_drive_enable_buf1 => [:dram3_ddr3_rptr2, :dram_io_drive_enable]
  port :dram3_io_pad_clk_inv_buf1 => [:dram3_ddr3_rptr2, :dram_io_pad_clk_inv]
  port :dram3_io_pad_enable_buf1 => [:dram3_ddr3_rptr2, :dram_io_pad_enable]
  port :dram3_io_ras_l_buf1 => [:dram3_ddr3_rptr2, :dram_io_ras_l]
  port :dram3_io_write_en_l_buf1 => [:dram3_ddr3_rptr2, :dram_io_write_en_l]
  port :dram3_io_addr_buf1 => [:dram3_ddr3_rptr2, :dram_io_addr]
  port :dram3_io_bank_buf1 => [:dram3_ddr3_rptr2, :dram_io_bank]
  port :dram3_io_cs_l_buf1 => [:dram3_ddr3_rptr2, :dram_io_cs_l]
  port :dram3_io_data_out_buf1 => [:dram3_ddr3_rptr2, :dram_io_data_out]
  port :dram3_io_ptr_clk_inv_buf1 => [:dram3_ddr3_rptr2, :dram_io_ptr_clk_inv]

  behavior do
    physical_dram_queue_empty <= reduce_and(dram_queue_idle)
    self.DRAM0_RAS_L <= (self.DRAM0_RAS_L_out & self.DRAM0_RAS_L_oe)
    self.DRAM0_CAS_L <= (self.DRAM0_CAS_L_out & self.DRAM0_CAS_L_oe)
    self.DRAM0_WE_L <= (self.DRAM0_WE_L_out & self.DRAM0_WE_L_oe)
    self.DRAM0_CS_L <= (self.DRAM0_CS_L_out & self.DRAM0_CS_L_oe)
    self.DRAM0_CKE <= (self.DRAM0_CKE_out & self.DRAM0_CKE_oe)
    self.DRAM0_ADDR <= (self.DRAM0_ADDR_out & self.DRAM0_ADDR_oe)
    self.DRAM0_BA <= (self.DRAM0_BA_out & self.DRAM0_BA_oe)
    self.DRAM0_DQ <= self.DRAM0_DQ_in
    self.DRAM0_CB <= self.DRAM0_CB_in
    self.DRAM0_DQS <= self.DRAM0_DQS_in
    self.DRAM0_CK_P <= (self.DRAM0_CK_P_out & self.DRAM0_CK_P_oe)
    self.DRAM0_CK_N <= (self.DRAM0_CK_N_out & self.DRAM0_CK_N_oe)
    self.SPARE_DDR0_PIN <= self.SPARE_DDR0_PIN_in
    self.DRAM1_RAS_L <= (self.DRAM1_RAS_L_out & self.DRAM1_RAS_L_oe)
    self.DRAM1_CAS_L <= (self.DRAM1_CAS_L_out & self.DRAM1_CAS_L_oe)
    self.DRAM1_WE_L <= (self.DRAM1_WE_L_out & self.DRAM1_WE_L_oe)
    self.DRAM1_CS_L <= (self.DRAM1_CS_L_out & self.DRAM1_CS_L_oe)
    self.DRAM1_CKE <= (self.DRAM1_CKE_out & self.DRAM1_CKE_oe)
    self.DRAM1_ADDR <= (self.DRAM1_ADDR_out & self.DRAM1_ADDR_oe)
    self.DRAM1_BA <= (self.DRAM1_BA_out & self.DRAM1_BA_oe)
    self.DRAM1_DQ <= self.DRAM1_DQ_in
    self.DRAM1_CB <= self.DRAM1_CB_in
    self.DRAM1_DQS <= self.DRAM1_DQS_in
    self.DRAM1_CK_P <= (self.DRAM1_CK_P_out & self.DRAM1_CK_P_oe)
    self.DRAM1_CK_N <= (self.DRAM1_CK_N_out & self.DRAM1_CK_N_oe)
    self.CLKOBS <= self.CLKOBS_in
    self.SPARE_DDR1_PIN <= self.SPARE_DDR1_PIN_in
    self.DRAM2_RAS_L <= (self.DRAM2_RAS_L_out & self.DRAM2_RAS_L_oe)
    self.DRAM2_CAS_L <= (self.DRAM2_CAS_L_out & self.DRAM2_CAS_L_oe)
    self.DRAM2_WE_L <= (self.DRAM2_WE_L_out & self.DRAM2_WE_L_oe)
    self.DRAM2_CS_L <= (self.DRAM2_CS_L_out & self.DRAM2_CS_L_oe)
    self.DRAM2_CKE <= (self.DRAM2_CKE_out & self.DRAM2_CKE_oe)
    self.DRAM2_ADDR <= (self.DRAM2_ADDR_out & self.DRAM2_ADDR_oe)
    self.DRAM2_BA <= (self.DRAM2_BA_out & self.DRAM2_BA_oe)
    self.DRAM2_DQ <= self.DRAM2_DQ_in
    self.DRAM2_CB <= self.DRAM2_CB_in
    self.DRAM2_DQS <= self.DRAM2_DQS_in
    self.DRAM2_CK_P <= (self.DRAM2_CK_P_out & self.DRAM2_CK_P_oe)
    self.DRAM2_CK_N <= (self.DRAM2_CK_N_out & self.DRAM2_CK_N_oe)
    self.SPARE_DDR2_PIN <= self.SPARE_DDR2_PIN_in
    self.DRAM3_RAS_L <= (self.DRAM3_RAS_L_out & self.DRAM3_RAS_L_oe)
    self.DRAM3_CAS_L <= (self.DRAM3_CAS_L_out & self.DRAM3_CAS_L_oe)
    self.DRAM3_WE_L <= (self.DRAM3_WE_L_out & self.DRAM3_WE_L_oe)
    self.DRAM3_CS_L <= (self.DRAM3_CS_L_out & self.DRAM3_CS_L_oe)
    self.DRAM3_CKE <= (self.DRAM3_CKE_out & self.DRAM3_CKE_oe)
    self.DRAM3_ADDR <= (self.DRAM3_ADDR_out & self.DRAM3_ADDR_oe)
    self.DRAM3_BA <= (self.DRAM3_BA_out & self.DRAM3_BA_oe)
    self.DRAM3_DQ <= self.DRAM3_DQ_in
    self.DRAM3_CB <= self.DRAM3_CB_in
    self.DRAM3_DQS <= self.DRAM3_DQS_in
    self.DRAM3_CK_P <= (self.DRAM3_CK_P_out & self.DRAM3_CK_P_oe)
    self.DRAM3_CK_N <= (self.DRAM3_CK_N_out & self.DRAM3_CK_N_oe)
    self.SPARE_DDR3_PIN <= self.SPARE_DDR3_PIN_in
    self.J_AD <= self.J_AD_in
    self.J_ADP <= self.J_ADP_in
    self.J_ADTYPE <= self.J_ADTYPE_in
    self.J_PACK0 <= self.J_PACK0_in
    self.J_PACK1 <= self.J_PACK1_in
    self.J_REQ0_OUT_L <= self.J_REQ0_OUT_L_in
    self.J_REQ1_OUT_L <= self.J_REQ1_OUT_L_in
    self.J_ERR <= self.J_ERR_in
    self.SPARE_JBUSR_PIN <= self.SPARE_JBUSR_PIN_in
    self.DBG_DQ <= self.DBG_DQ_in
    self.DBG_CK_P <= self.DBG_CK_P_in
    self.DBG_CK_N <= self.DBG_CK_N_in
    self.VDDA <= self.VDDA_in
    self.VDDA_out <= lit(0, width: 1)
    self.VDDA_oe <= lit(0, width: 1)
    self.VDDA_invalid <= lit(0, width: 1)
    self.VDDBO <= self.VDDBO_in
    self.VDDBO_out <= lit(0, width: 1)
    self.VDDBO_oe <= lit(0, width: 1)
    self.VDDBO_invalid <= lit(0, width: 1)
    self.VDDCO <= self.VDDCO_in
    self.VDDCO_out <= lit(0, width: 1)
    self.VDDCO_oe <= lit(0, width: 1)
    self.VDDCO_invalid <= lit(0, width: 1)
    self.VDDTO <= self.VDDTO_in
    self.VDDTO_out <= lit(0, width: 1)
    self.VDDTO_oe <= lit(0, width: 1)
    self.VDDTO_invalid <= lit(0, width: 1)
    self.VDDL18 <= self.VDDL18_in
    self.VDDL18_out <= lit(0, width: 1)
    self.VDDL18_oe <= lit(0, width: 1)
    self.VDDL18_invalid <= lit(0, width: 1)
    self.VDDR18 <= self.VDDR18_in
    self.VDDR18_out <= lit(0, width: 1)
    self.VDDR18_oe <= lit(0, width: 1)
    self.VDDR18_invalid <= lit(0, width: 1)
    self.DIODE_TOP <= self.DIODE_TOP_in
    self.DIODE_TOP_out <= lit(0, width: 3)
    self.DIODE_TOP_oe <= lit(0, width: 3)
    self.DIODE_TOP_invalid <= lit(0, width: 3)
    self.DIODE_BOT <= self.DIODE_BOT_in
    self.DIODE_BOT_out <= lit(0, width: 3)
    self.DIODE_BOT_oe <= lit(0, width: 3)
    self.DIODE_BOT_invalid <= lit(0, width: 3)
    self.VPP <= self.VPP_in
    self.VPP_out <= lit(0, width: 1)
    self.VPP_oe <= lit(0, width: 1)
    self.VPP_invalid <= lit(0, width: 1)
    self.TDO <= (self.TDO_out & self.TDO_oe)
    self.SSI_MISO <= self.SSI_MISO_in
    self.SSI_MOSI <= self.SSI_MOSI_in
    self.SSI_SCK <= self.SSI_SCK_in
    self.PMO <= self.PMO_in
    self.VDD_SENSE <= self.VDD_SENSE_in
    self.VDD_SENSE_oe <= lit(1, width: 1)
    self.VDD_SENSE_invalid <= lit(0, width: 1)
    self.VSS_SENSE <= self.VSS_SENSE_in
    self.VSS_SENSE_oe <= lit(1, width: 1)
    self.VSS_SENSE_invalid <= lit(0, width: 1)
    self.SPARE_MISC_PIN <= self.SPARE_MISC_PIN_in
    self.SPARE_MISC_PAD <= self.SPARE_MISC_PAD_in
    self.SPARE_DDR0_PAD <= self.SPARE_DDR0_PAD_in
    self.SPARE_DDR1_PAD <= self.SPARE_DDR1_PAD_in
    self.SPARE_DDR2_PAD <= self.SPARE_DDR2_PAD_in
    self.SPARE_DDR3_PAD <= self.SPARE_DDR3_PAD_in
    self.SPARE_DBG_PAD <= self.SPARE_DBG_PAD_in
    ddr0_afo <= lit(0, width: 144)
    ddr1_afo <= lit(0, width: 144)
    ddr2_afo <= lit(0, width: 144)
    ddr3_afo <= lit(0, width: 144)
    ddr0_sin <= lit(0, width: 144)
    ddr1_sin <= lit(0, width: 144)
    ddr2_sin <= lit(0, width: 144)
    ddr3_sin <= lit(0, width: 144)
    jbusr_sin <= lit(0, width: 57)
    jbusl_sin <= lit(0, width: 71)
    dbg_sin <= lit(0, width: 71)
    dbg_from_core_unused <= lit(0, width: 71)
    self.VDD_SENSE_out <= lit(1, width: 1)
    self.VSS_SENSE_out <= lit(0, width: 1)
    _physical_all_cken_1 = cat(
      ctu_ccx_cmp_cken, ctu_dbg_jbus_cken, ctu_ddr0_dram_cken, ctu_ddr1_dram_cken, ctu_ddr2_dram_cken,
      ctu_ddr3_dram_cken, ctu_dram02_cmp_cken, ctu_dram02_dram_cken, ctu_dram02_jbus_cken,
      ctu_dram13_cmp_cken, ctu_dram13_dram_cken, ctu_dram13_jbus_cken, ctu_efc_jbus_cken,
      ctu_fpu_cmp_cken, ctu_iob_cmp_cken, ctu_iob_jbus_cken, ctu_jbi_cmp_cken, ctu_jbi_jbus_cken,
      ctu_jbusl_jbus_cken, ctu_jbusr_jbus_cken, ctu_misc_jbus_cken, ctu_scdata0_cmp_cken,
      ctu_scdata1_cmp_cken, ctu_scdata2_cmp_cken, ctu_scdata3_cmp_cken, ctu_sctag0_cmp_cken,
      ctu_sctag1_cmp_cken, ctu_sctag2_cmp_cken, ctu_sctag3_cmp_cken, ctu_spc0_cmp_cken,
      ctu_spc1_cmp_cken, ctu_spc2_cmp_cken, ctu_spc3_cmp_cken, ctu_spc4_cmp_cken, ctu_spc5_cmp_cken,
      ctu_spc6_cmp_cken, ctu_spc7_cmp_cken
    )
    physical_all_cken <= reduce_and(_physical_all_cken_1)
    physical_cmp_clock <= cmp_gclk
    physical_jbus_clock <= jbus_gclk
    physical_dram_clock <= dram_gclk
    physical_feedback_clock <= jbus_gclk_dup_out
    _physical_pad_invalid_2 = cat(
      self.DRAM0_RAS_L_invalid, self.DRAM0_CAS_L_invalid, self.DRAM0_WE_L_invalid,
      self.DRAM0_CS_L_invalid, self.DRAM0_CKE_invalid, self.DRAM0_ADDR_invalid, self.DRAM0_BA_invalid,
      self.DRAM0_DQ_invalid, self.DRAM0_CB_invalid, self.DRAM0_DQS_invalid, self.DRAM0_CK_P_invalid,
      self.DRAM0_CK_N_invalid, self.DRAM01_P_REF_RES_invalid, self.DRAM01_N_REF_RES_invalid,
      self.SPARE_DDR0_PIN_invalid, self.DRAM1_RAS_L_invalid, self.DRAM1_CAS_L_invalid,
      self.DRAM1_WE_L_invalid, self.DRAM1_CS_L_invalid, self.DRAM1_CKE_invalid,
      self.DRAM1_ADDR_invalid, self.DRAM1_BA_invalid, self.DRAM1_DQ_invalid, self.DRAM1_CB_invalid,
      self.DRAM1_DQS_invalid, self.DRAM1_CK_P_invalid, self.DRAM1_CK_N_invalid,
      self.DRAM23_P_REF_RES_invalid, self.DRAM23_N_REF_RES_invalid, self.CLKOBS_invalid,
      self.SPARE_DDR1_PIN_invalid, self.DRAM2_RAS_L_invalid, self.DRAM2_CAS_L_invalid,
      self.DRAM2_WE_L_invalid, self.DRAM2_CS_L_invalid, self.DRAM2_CKE_invalid,
      self.DRAM2_ADDR_invalid, self.DRAM2_BA_invalid, self.DRAM2_DQ_invalid, self.DRAM2_CB_invalid,
      self.DRAM2_DQS_invalid, self.DRAM2_CK_P_invalid, self.DRAM2_CK_N_invalid,
      self.SPARE_DDR2_PIN_invalid, self.DRAM3_RAS_L_invalid, self.DRAM3_CAS_L_invalid,
      self.DRAM3_WE_L_invalid, self.DRAM3_CS_L_invalid, self.DRAM3_CKE_invalid,
      self.DRAM3_ADDR_invalid, self.DRAM3_BA_invalid, self.DRAM3_DQ_invalid, self.DRAM3_CB_invalid,
      self.DRAM3_DQS_invalid, self.DRAM3_CK_P_invalid, self.DRAM3_CK_N_invalid,
      self.SPARE_DDR3_PIN_invalid, self.J_AD_invalid, self.J_ADP_invalid, self.J_ADTYPE_invalid,
      self.J_PAR_invalid, self.J_PACK0_invalid, self.J_PACK1_invalid, self.J_PACK4_invalid,
      self.J_PACK5_invalid, self.J_REQ0_OUT_L_invalid, self.J_REQ1_OUT_L_invalid,
      self.J_REQ4_IN_L_invalid, self.J_REQ5_IN_L_invalid, self.J_ERR_invalid, self.J_RST_L_invalid,
      self.DTL_L_VREF_invalid, self.DTL_R_VREF_invalid, self.JBUS_P_REF_RES_invalid,
      self.JBUS_N_REF_RES_invalid, self.SPARE_JBUSR_PIN_invalid, self.DBG_DQ_invalid,
      self.DBG_CK_P_invalid, self.DBG_CK_N_invalid, self.DBG_VREF_invalid, self.VDDA_invalid,
      self.VDDBO_invalid, self.VDDCO_invalid, self.VDDTO_invalid, self.VDDL18_invalid,
      self.VDDR18_invalid, self.DIODE_TOP_invalid, self.DIODE_BOT_invalid, self.VPP_invalid,
      self.TCK_invalid, self.TCK2_invalid, self.TRST_L_invalid, self.TDI_invalid, self.TDO_invalid,
      self.TMS_invalid, self.TEST_MODE_invalid, self.TEMP_TRIG_invalid, self.PWRON_RST_L_invalid,
      self.SSI_MISO_invalid, self.SSI_MOSI_invalid, self.SSI_SCK_invalid, self.CLK_STRETCH_invalid,
      self.DO_BIST_invalid, self.EXT_INT_L_invalid, self.BURNIN_invalid, self.PMI_invalid,
      self.PMO_invalid, self.PGRM_EN_invalid, self.PLL_CHAR_IN_invalid, self.VREG_SELBG_L_invalid,
      self.TRIGIN_invalid, self.VDD_SENSE_invalid, self.VSS_SENSE_invalid, self.HSTL_VREF_invalid,
      self.SPARE_MISC_PIN_invalid, self.SPARE_MISC_PAD_invalid, self.SPARE_DDR0_PAD_invalid,
      self.SPARE_DDR1_PAD_invalid, self.SPARE_DDR2_PAD_invalid, self.SPARE_DDR3_PAD_invalid,
      self.SPARE_DBG_PAD_invalid
    )
    physical_pad_invalid <= reduce_or(_physical_pad_invalid_2)
    pad_diode0_b <= self.DIODE_TOP[0]
    pad_diode0_c <= self.DIODE_TOP[1]
    pad_diode0_e <= self.DIODE_TOP[2]
    pad_diode1_b <= self.DIODE_BOT[0]
    pad_diode1_c <= self.DIODE_BOT[1]
    pad_diode1_e <= self.DIODE_BOT[2]
    tap_iob_data <= ctu_tap_iob_data
    ctu_spc_sscan_tid <= ctu_ctu_spc_sscan_tid
    ctu_spc_const_maskid <= ctu_ctu_spc_const_maskid
    ctu_iob_resetstat <= ctu_ctu_iob_resetstat
    self.TSR_TESTIO <= ctu_ctu_io_tsr_testio
    ctu_io_clkobs <= ctu_ctu_io_clkobs
    ctu_efc_rowaddr <= ctu_ctu_efc_rowaddr
    ctu_efc_read_mode <= ctu_ctu_efc_read_mode
    ctu_efc_coladdr <= ctu_ctu_efc_coladdr
    ctu_dll3_byp_val <= ctu_ctu_dll3_byp_val
    ctu_dll2_byp_val <= ctu_ctu_dll2_byp_val
    ctu_dll1_byp_val <= ctu_ctu_dll1_byp_val
    ctu_dll0_byp_val <= ctu_ctu_dll0_byp_val
    ctu_ddr3_dll_delayctr <= ctu_ctu_ddr3_dll_delayctr
    ctu_ddr2_dll_delayctr <= ctu_ctu_ddr2_dll_delayctr
    ctu_ddr1_dll_delayctr <= ctu_ctu_ddr1_dll_delayctr
    ctu_ddr0_dll_delayctr <= ctu_ctu_ddr0_dll_delayctr
    clsp_iob_data <= ctu_clsp_iob_data
    afo_tsr_dout <= ctu_afo_tsr_dout
    afo_rt_data_out <= ctu_afo_rt_data_out
    ctu_sctag2_ctu_serial_scan_in <= ser_scan_out_30_30
    ctu_jbus_gclk_cts <= jbus_gclk_c1_r[4]
    ctu_jbus_gclk <= jbus_gclk_c1_r[4]
    ctu_dram_gclk_cts <= dram_gclk_c1_r[4]
    ctu_cmp_gclk_cts <= cmp_gclk_c1_r[4]
    ctu_cmp_gclk <= cmp_gclk_c1_r[4]
    sctag2_ctu_tr_buf <= ctu_top_rptr_l2_dbgbus_out[0]
    sctag0_ctu_tr_buf <= ctu_top_rptr_l2_dbgbus_out[1]
    spc6_ctu_mbisterr_buf <= ctu_top_rptr_l2_dbgbus_out[2]
    spc6_ctu_mbistdone_buf <= ctu_top_rptr_l2_dbgbus_out[3]
    spc4_ctu_mbisterr_buf <= ctu_top_rptr_l2_dbgbus_out[4]
    spc4_ctu_mbistdone_buf <= ctu_top_rptr_l2_dbgbus_out[5]
    spc2_ctu_mbisterr_buf <= ctu_top_rptr_l2_dbgbus_out[6]
    spc2_ctu_mbistdone_buf <= ctu_top_rptr_l2_dbgbus_out[7]
    spc0_ctu_mbisterr_buf <= ctu_top_rptr_l2_dbgbus_out[8]
    spc0_ctu_mbistdone_buf <= ctu_top_rptr_l2_dbgbus_out[9]
    sctag2_ctu_mbisterr_buf <= ctu_top_rptr_l2_dbgbus_out[10]
    sctag2_ctu_mbistdone_buf <= ctu_top_rptr_l2_dbgbus_out[11]
    sctag0_ctu_mbisterr_buf <= ctu_top_rptr_l2_dbgbus_out[12]
    sctag0_ctu_mbistdone_buf <= ctu_top_rptr_l2_dbgbus_out[13]
    ctu_spc6_mbisten_buf2 <= ctu_top_rptr_l2_dbgbus_out[14]
    ctu_spc4_mbisten_buf2 <= ctu_top_rptr_l2_dbgbus_out[15]
    ctu_spc2_mbisten_buf2 <= ctu_top_rptr_l2_dbgbus_out[16]
    ctu_spc0_mbisten_buf2 <= ctu_top_rptr_l2_dbgbus_out[17]
    ctu_sctag2_mbisten_buf2 <= ctu_top_rptr_l2_dbgbus_out[18]
    ctu_sctag0_mbisten_buf2 <= ctu_top_rptr_l2_dbgbus_out[19]
    ctu_top_rptr_unused <= ctu_top_rptr_l2_dbgbus_out[39..20]
    ctu_top_rptr_dbgbus_b0 <= lit(0, width: 41)
    ctu_top_rptr_dbgbus_b1 <= cat(
      lit(0, width: 1), lit(0, width: 20), ctu_sctag0_mbisten_buf, ctu_sctag2_mbisten_buf,
      ctu_spc0_mbisten_buf, ctu_spc2_mbisten_buf, ctu_spc4_mbisten_buf, ctu_spc6_mbisten_buf,
      sctag0_ctu_mbistdone, sctag0_ctu_mbisterr, sctag2_ctu_mbistdone, sctag2_ctu_mbisterr,
      spc0_ctu_mbistdone, spc0_ctu_mbisterr, spc2_ctu_mbistdone, spc2_ctu_mbisterr,
      spc4_ctu_mbistdone, spc4_ctu_mbisterr, spc6_ctu_mbistdone, spc6_ctu_mbisterr, sctag0_ctu_tr,
      sctag2_ctu_tr
    )
    sctag2_ctu_tr_buf2 <= ctu_top_rptr2_l2_dbgbus_out[0]
    sctag0_ctu_tr_buf2 <= ctu_top_rptr2_l2_dbgbus_out[1]
    spc6_ctu_mbisterr_buf2 <= ctu_top_rptr2_l2_dbgbus_out[2]
    spc6_ctu_mbistdone_buf2 <= ctu_top_rptr2_l2_dbgbus_out[3]
    spc4_ctu_mbisterr_buf2 <= ctu_top_rptr2_l2_dbgbus_out[4]
    spc4_ctu_mbistdone_buf2 <= ctu_top_rptr2_l2_dbgbus_out[5]
    spc2_ctu_mbisterr_buf2 <= ctu_top_rptr2_l2_dbgbus_out[6]
    spc2_ctu_mbistdone_buf2 <= ctu_top_rptr2_l2_dbgbus_out[7]
    spc0_ctu_mbisterr_buf2 <= ctu_top_rptr2_l2_dbgbus_out[8]
    spc0_ctu_mbistdone_buf2 <= ctu_top_rptr2_l2_dbgbus_out[9]
    sctag2_ctu_mbisterr_buf2 <= ctu_top_rptr2_l2_dbgbus_out[10]
    sctag2_ctu_mbistdone_buf2 <= ctu_top_rptr2_l2_dbgbus_out[11]
    sctag0_ctu_mbisterr_buf2 <= ctu_top_rptr2_l2_dbgbus_out[12]
    sctag0_ctu_mbistdone_buf2 <= ctu_top_rptr2_l2_dbgbus_out[13]
    ctu_spc6_mbisten_buf <= ctu_top_rptr2_l2_dbgbus_out[14]
    ctu_spc4_mbisten_buf <= ctu_top_rptr2_l2_dbgbus_out[15]
    ctu_spc2_mbisten_buf <= ctu_top_rptr2_l2_dbgbus_out[16]
    ctu_spc0_mbisten_buf <= ctu_top_rptr2_l2_dbgbus_out[17]
    ctu_sctag2_mbisten_buf <= ctu_top_rptr2_l2_dbgbus_out[18]
    ctu_sctag0_mbisten_buf <= ctu_top_rptr2_l2_dbgbus_out[19]
    ctu_top_rptr2_unused <= ctu_top_rptr2_l2_dbgbus_out[39..20]
    ctu_top_rptr2_dbgbus_b0 <= lit(0, width: 41)
    ctu_top_rptr2_dbgbus_b1 <= cat(
      lit(0, width: 1), lit(0, width: 20), ctu_sctag0_mbisten, ctu_sctag2_mbisten, ctu_spc0_mbisten,
      ctu_spc2_mbisten, ctu_spc4_mbisten, ctu_spc6_mbisten, sctag0_ctu_mbistdone_buf,
      sctag0_ctu_mbisterr_buf, sctag2_ctu_mbistdone_buf, sctag2_ctu_mbisterr_buf,
      spc0_ctu_mbistdone_buf, spc0_ctu_mbisterr_buf, spc2_ctu_mbistdone_buf, spc2_ctu_mbisterr_buf,
      spc4_ctu_mbistdone_buf, spc4_ctu_mbisterr_buf, spc6_ctu_mbistdone_buf, spc6_ctu_mbisterr_buf,
      sctag0_ctu_tr_buf, sctag2_ctu_tr_buf
    )
    sctag3_ctu_tr_buf <= ctu_bottom_rptr_l2_dbgbus_out[0]
    sctag1_ctu_tr_buf <= ctu_bottom_rptr_l2_dbgbus_out[1]
    spc7_ctu_mbisterr_buf <= ctu_bottom_rptr_l2_dbgbus_out[2]
    spc7_ctu_mbistdone_buf <= ctu_bottom_rptr_l2_dbgbus_out[3]
    spc5_ctu_mbisterr_buf <= ctu_bottom_rptr_l2_dbgbus_out[4]
    spc5_ctu_mbistdone_buf <= ctu_bottom_rptr_l2_dbgbus_out[5]
    spc3_ctu_mbisterr_buf <= ctu_bottom_rptr_l2_dbgbus_out[6]
    spc3_ctu_mbistdone_buf <= ctu_bottom_rptr_l2_dbgbus_out[7]
    spc1_ctu_mbisterr_buf <= ctu_bottom_rptr_l2_dbgbus_out[8]
    spc1_ctu_mbistdone_buf <= ctu_bottom_rptr_l2_dbgbus_out[9]
    sctag3_ctu_mbisterr_buf <= ctu_bottom_rptr_l2_dbgbus_out[10]
    sctag3_ctu_mbistdone_buf <= ctu_bottom_rptr_l2_dbgbus_out[11]
    sctag1_ctu_mbisterr_buf <= ctu_bottom_rptr_l2_dbgbus_out[12]
    sctag1_ctu_mbistdone_buf <= ctu_bottom_rptr_l2_dbgbus_out[13]
    ctu_spc7_mbisten_buf2 <= ctu_bottom_rptr_l2_dbgbus_out[14]
    ctu_spc5_mbisten_buf2 <= ctu_bottom_rptr_l2_dbgbus_out[15]
    ctu_spc3_mbisten_buf2 <= ctu_bottom_rptr_l2_dbgbus_out[16]
    ctu_spc1_mbisten_buf2 <= ctu_bottom_rptr_l2_dbgbus_out[17]
    ctu_sctag3_mbisten_buf2 <= ctu_bottom_rptr_l2_dbgbus_out[18]
    ctu_sctag1_mbisten_buf2 <= ctu_bottom_rptr_l2_dbgbus_out[19]
    ctu_bottom_rptr_unused <= ctu_bottom_rptr_l2_dbgbus_out[39..20]
    ctu_bottom_rptr_dbgbus_b0 <= lit(0, width: 41)
    ctu_bottom_rptr_dbgbus_b1 <= cat(
      lit(0, width: 1), lit(0, width: 20), ctu_sctag1_mbisten_buf, ctu_sctag3_mbisten_buf,
      ctu_spc1_mbisten_buf, ctu_spc3_mbisten_buf, ctu_spc5_mbisten_buf, ctu_spc7_mbisten_buf,
      sctag1_ctu_mbistdone, sctag1_ctu_mbisterr, sctag3_ctu_mbistdone, sctag3_ctu_mbisterr,
      spc1_ctu_mbistdone, spc1_ctu_mbisterr, spc3_ctu_mbistdone, spc3_ctu_mbisterr,
      spc5_ctu_mbistdone, spc5_ctu_mbisterr, spc7_ctu_mbistdone, spc7_ctu_mbisterr, sctag1_ctu_tr,
      sctag3_ctu_tr
    )
    sctag3_ctu_tr_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[0]
    sctag1_ctu_tr_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[1]
    spc7_ctu_mbisterr_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[2]
    spc7_ctu_mbistdone_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[3]
    spc5_ctu_mbisterr_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[4]
    spc5_ctu_mbistdone_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[5]
    spc3_ctu_mbisterr_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[6]
    spc3_ctu_mbistdone_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[7]
    spc1_ctu_mbisterr_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[8]
    spc1_ctu_mbistdone_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[9]
    sctag3_ctu_mbisterr_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[10]
    sctag3_ctu_mbistdone_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[11]
    sctag1_ctu_mbisterr_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[12]
    sctag1_ctu_mbistdone_buf2 <= ctu_bottom_rptr2_l2_dbgbus_out[13]
    ctu_spc7_mbisten_buf <= ctu_bottom_rptr2_l2_dbgbus_out[14]
    ctu_spc5_mbisten_buf <= ctu_bottom_rptr2_l2_dbgbus_out[15]
    ctu_spc3_mbisten_buf <= ctu_bottom_rptr2_l2_dbgbus_out[16]
    ctu_spc1_mbisten_buf <= ctu_bottom_rptr2_l2_dbgbus_out[17]
    ctu_sctag3_mbisten_buf <= ctu_bottom_rptr2_l2_dbgbus_out[18]
    ctu_sctag1_mbisten_buf <= ctu_bottom_rptr2_l2_dbgbus_out[19]
    ctu_bottom_rptr2_unused <= ctu_bottom_rptr2_l2_dbgbus_out[39..20]
    ctu_bottom_rptr2_dbgbus_b0 <= lit(0, width: 41)
    ctu_bottom_rptr2_dbgbus_b1 <= cat(
      lit(0, width: 1), lit(0, width: 20), ctu_sctag1_mbisten, ctu_sctag3_mbisten, ctu_spc1_mbisten,
      ctu_spc3_mbisten, ctu_spc5_mbisten, ctu_spc7_mbisten, sctag1_ctu_mbistdone_buf,
      sctag1_ctu_mbisterr_buf, sctag3_ctu_mbistdone_buf, sctag3_ctu_mbisterr_buf,
      spc1_ctu_mbistdone_buf, spc1_ctu_mbisterr_buf, spc3_ctu_mbistdone_buf, spc3_ctu_mbisterr_buf,
      spc5_ctu_mbistdone_buf, spc5_ctu_mbisterr_buf, spc7_ctu_mbistdone_buf, spc7_ctu_mbisterr_buf,
      sctag1_ctu_tr_buf, sctag3_ctu_tr_buf
    )
    jbus_gclk_c0_r <= bw_clk_gl_gclk_jbus_c0_r
    cmp_gclk_c3_r <= bw_clk_gl_gclk_cmp_c3_r
    dram_gclk_c3_r <= bw_clk_gl_gclk_ddr_c3_r
    jbus_gclk_c2_r <= bw_clk_gl_gclk_jbus_c2_r
    cmp_gclk_c2_r <= bw_clk_gl_gclk_cmp_c2_r
    dram_gclk_c2_r <= bw_clk_gl_gclk_ddr_c2_r
    jbus_gclk_c1_r <= bw_clk_gl_gclk_jbus_c1_r
    cmp_gclk_c1_r <= bw_clk_gl_gclk_cmp_c1_r
    dram_gclk_c1_r <= bw_clk_gl_gclk_ddr_c1_r
    cmp_gclk_c0_r <= bw_clk_gl_gclk_cmp_c0_r
    jbus_gclk_c3_r <= bw_clk_gl_gclk_jbus_c3_r
    dram_gclk_c0_r <= bw_clk_gl_gclk_ddr_c0_r
    flop_rptrs_sd <= cat(
      rptrs_xc7_so, pjbusr_rptrs_so, pjbusl_rptrs_so, rptrs_xc4_so, rptrs_xa1_so, rptrs_xb1_so,
      rptrs_xa0_so, rptrs_xc1_so, rptrs_xc6_so, rptrs_xc5_so, rptrs_xb3_so, rptrs_xc0_so,
      rptrs_xb2_so, rsc02_rptrs_so
    )
    rptrs_xa0_so <= flop_rptrs_so[0]
    rptrs_xa1_so <= flop_rptrs_so[1]
    rptrs_pdbg_so <= flop_rptrs_so[2]
    rptrs_xb1_so <= flop_rptrs_so[3]
    rptrs_xb2_so <= flop_rptrs_so[4]
    rptrs_xb3_so <= flop_rptrs_so[5]
    rptrs_xc0_so <= flop_rptrs_so[6]
    rptrs_xc1_so <= flop_rptrs_so[7]
    rptrs_pmisc_so <= flop_rptrs_so[8]
    rptrs_rsc12_so <= flop_rptrs_so[9]
    rptrs_xc5_so <= flop_rptrs_so[10]
    rptrs_xc4_so <= flop_rptrs_so[11]
    rptrs_xc7_so <= flop_rptrs_so[12]
    rptrs_xc6_so <= flop_rptrs_so[13]
    flop_rptrs_gclk_a0 <= cmp_gclk_c1_r[3]
    flop_rptrs_gclk_a1 <= cmp_gclk_c1_r[4]
    flop_rptrs_gclk_b0 <= cmp_gclk_c1_r[2]
    flop_rptrs_gclk_b1 <= cmp_gclk_c2_r[3]
    flop_rptrs_gclk_b2 <= cmp_gclk_c1_r[5]
    flop_rptrs_gclk_b3 <= cmp_gclk_c2_r[4]
    flop_rptrs_gclk_c0 <= cmp_gclk_c1_r[1]
    flop_rptrs_gclk_c1 <= cmp_gclk_c1_r[2]
    flop_rptrs_gclk_c2 <= cmp_gclk_c2_r[2]
    flop_rptrs_gclk_c3 <= cmp_gclk_c1_r[4]
    flop_rptrs_gclk_c4 <= cmp_gclk_c1_r[5]
    flop_rptrs_gclk_c5 <= cmp_gclk_c1_r[6]
    flop_rptrs_gclk_c6 <= cmp_gclk_c2_r[4]
    flop_rptrs_gclk_c7 <= cmp_gclk_c2_r[5]
    efc_jbus_gclk <= jbus_gclk_c3_r[3]
    iob_jbi_dbg_lo_data <= iobdg_iob_jbi_dbg_lo_data
    iob_jbi_dbg_hi_data <= iobdg_iob_jbi_dbg_hi_data
    iob_io_dbg_data <= iobdg_iob_io_dbg_data
    iob_io_dbg_ck_p <= iobdg_iob_io_dbg_ck_p
    iob_io_dbg_ck_n <= iobdg_iob_io_dbg_ck_n
    iob_ctu_coreavail <= iobdg_iob_ctu_coreavail
    iob_cpx_req_cq <= iobdg_iob_cpx_req_cq
    iob_cpx_data_ca <= iobdg_iob_cpx_data_ca
    iob_clsp_data <= iobdg_iob_clk_data
    iob_dram02_data <= iobdg_iob_dram02_data
    iob_dram13_data <= iobdg_iob_dram13_data
    iob_jbi_pio_data <= iobdg_iob_jbi_pio_data
    iob_jbi_spi_data <= iobdg_iob_jbi_spi_data
    iob_tap_data <= iobdg_iob_tap_data
    iobdg_jbus_gclk <= jbus_gclk_c1_r[3]
    iobdg_cmp_gclk <= cmp_gclk_c1_r[3]
    iobdg_iob_scanin <= par_scan_head_10_10
    jbi_sctag0_req <= jbi_jbi_sctag0_req
    jbi_scbuf0_ecc <= jbi_jbi_scbuf0_ecc
    jbi_sctag1_req <= jbi_jbi_sctag1_req
    jbi_scbuf1_ecc <= jbi_jbi_scbuf1_ecc
    jbi_sctag2_req <= jbi_jbi_sctag2_req
    jbi_scbuf2_ecc <= jbi_jbi_scbuf2_ecc
    jbi_sctag3_req <= jbi_jbi_sctag3_req
    jbi_scbuf3_ecc <= jbi_jbi_scbuf3_ecc
    jbi_iob_pio_data <= jbi_jbi_iob_pio_data
    jbi_iob_mondo_data <= jbi_jbi_iob_mondo_data
    jbi_iob_spi_data <= jbi_jbi_iob_spi_data
    jbi_io_j_adtype <= jbi_jbi_io_j_adtype
    jbi_io_j_ad <= jbi_jbi_io_j_ad
    jbi_io_j_ad_en <= jbi_jbi_io_j_ad_en
    jbi_io_j_pack0 <= jbi_jbi_io_j_pack0
    jbi_io_j_pack1 <= jbi_jbi_io_j_pack1
    jbi_io_j_adp <= jbi_jbi_io_j_adp
    jbi_io_config_dtl <= jbi_jbi_io_config_dtl
    jbi_cmp_gclk <= cmp_gclk_c2_r[5]
    jbi_jbus_gclk <= jbus_gclk_c2_r[5]
    jbi_jbusr_jbi_si <= lit(0, width: 1)
    spc0_pcx_req_pq <= sparc0_spc_pcx_req_pq
    spc0_pcx_data_pa <= sparc0_spc_pcx_data_pa
    sparc0_const_cpuid <= lit(0, width: 4)
    sparc0_spc_scanin0 <= par_scan_head_3_3
    sparc0_spc_scanin1 <= par_scan_head_4_4
    sparc0_gclk <= cmp_gclk_c1_r[0]
    spc1_pcx_req_pq <= sparc1_spc_pcx_req_pq
    spc1_pcx_data_pa <= sparc1_spc_pcx_data_pa
    sparc1_const_cpuid <= lit(1, width: 4)
    sparc1_spc_scanin0 <= par_scan_head_11_11
    sparc1_spc_scanin1 <= par_scan_head_12_12
    sparc1_gclk <= cmp_gclk_c1_r[7]
    spc2_pcx_req_pq <= sparc2_spc_pcx_req_pq
    spc2_pcx_data_pa <= sparc2_spc_pcx_data_pa
    sparc2_const_cpuid <= lit(2, width: 4)
    sparc2_spc_scanin0 <= par_scan_head_1_1
    sparc2_spc_scanin1 <= par_scan_head_2_2
    sparc2_gclk <= cmp_gclk_c1_r[0]
    spc3_pcx_req_pq <= sparc3_spc_pcx_req_pq
    spc3_pcx_data_pa <= sparc3_spc_pcx_data_pa
    sparc3_const_cpuid <= lit(3, width: 4)
    sparc3_spc_scanin0 <= par_scan_head_13_13
    sparc3_spc_scanin1 <= par_scan_head_14_14
    sparc3_gclk <= cmp_gclk_c1_r[7]
    spc4_pcx_req_pq <= sparc4_spc_pcx_req_pq
    spc4_pcx_data_pa <= sparc4_spc_pcx_data_pa
    sparc4_const_cpuid <= lit(4, width: 4)
    sparc4_spc_scanin0 <= par_scan_head_26_26
    sparc4_spc_scanin1 <= par_scan_head_27_27
    sparc4_gclk <= cmp_gclk_c2_r[0]
    spc5_pcx_req_pq <= sparc5_spc_pcx_req_pq
    spc5_pcx_data_pa <= sparc5_spc_pcx_data_pa
    sparc5_const_cpuid <= lit(5, width: 4)
    sparc5_spc_scanin0 <= par_scan_head_15_15
    sparc5_spc_scanin1 <= par_scan_head_16_16
    sparc5_gclk <= cmp_gclk_c2_r[7]
    spc6_pcx_req_pq <= sparc6_spc_pcx_req_pq
    spc6_pcx_data_pa <= sparc6_spc_pcx_data_pa
    sparc6_const_cpuid <= lit(6, width: 4)
    sparc6_spc_scanin0 <= par_scan_head_28_28
    sparc6_spc_scanin1 <= par_scan_head_29_29
    sparc6_gclk <= cmp_gclk_c2_r[0]
    spc7_pcx_req_pq <= sparc7_spc_pcx_req_pq
    spc7_pcx_data_pa <= sparc7_spc_pcx_data_pa
    sparc7_const_cpuid <= lit(7, width: 4)
    sparc7_spc_scanin0 <= par_scan_head_18_18
    sparc7_spc_scanin1 <= par_scan_head_19_19
    sparc7_gclk <= cmp_gclk_c2_r[7]
    fpu_gclk <= cmp_gclk_c2_r[4]
    fp_cpx_req_cq <= fpu_fp_cpx_req_cq
    fp_cpx_data_ca <= fpu_fp_cpx_data_ca
    pcx_spc7_grant_px <= ccx_pcx_spc7_grant_px
    pcx_spc6_grant_px <= ccx_pcx_spc6_grant_px
    pcx_spc5_grant_px <= ccx_pcx_spc5_grant_px
    pcx_spc4_grant_px <= ccx_pcx_spc4_grant_px
    pcx_spc3_grant_px <= ccx_pcx_spc3_grant_px
    pcx_spc2_grant_px <= ccx_pcx_spc2_grant_px
    pcx_spc1_grant_px <= ccx_pcx_spc1_grant_px
    pcx_spc0_grant_px <= ccx_pcx_spc0_grant_px
    pcx_sctag3_data_px2 <= ccx_pcx_sctag3_data_px2
    pcx_sctag2_data_px2 <= ccx_pcx_sctag2_data_px2
    pcx_sctag1_data_px2 <= ccx_pcx_sctag1_data_px2
    pcx_sctag0_data_px2 <= ccx_pcx_sctag0_data_px2
    pcx_iob_data_px2 <= ccx_pcx_iob_data_px2
    pcx_fp_data_px2 <= ccx_pcx_fp_data_px2
    cpx_spc7_data_cx2 <= ccx_cpx_spc7_data_cx2
    cpx_spc6_data_cx2 <= ccx_cpx_spc6_data_cx2
    cpx_spc5_data_cx2 <= ccx_cpx_spc5_data_cx2
    cpx_spc4_data_cx2 <= ccx_cpx_spc4_data_cx2
    cpx_spc3_data_cx2 <= ccx_cpx_spc3_data_cx2
    cpx_spc2_data_cx2 <= ccx_cpx_spc2_data_cx2
    cpx_spc1_data_cx2 <= ccx_cpx_spc1_data_cx2
    cpx_spc0_data_cx2 <= ccx_cpx_spc0_data_cx2
    cpx_sctag3_grant_cx <= ccx_cpx_sctag3_grant_cx
    cpx_sctag2_grant_cx <= ccx_cpx_sctag2_grant_cx
    cpx_sctag1_grant_cx <= ccx_cpx_sctag1_grant_cx
    cpx_sctag0_grant_cx <= ccx_cpx_sctag0_grant_cx
    cpx_iob_grant_cx2 <= ccx_cpx_iob_grant_cx2
    ccx_gclk <= cat(cmp_gclk_c2_r[3], cmp_gclk_c2_r[3])
    ccx_ccx_scanin1 <= par_scan_head_25_25
    ccx_ccx_scanin0 <= par_scan_head_24_24
    pcx_sctag0_atm_px1_buf <= sctag_pcx_rptr_0_sig_buf[0]
    pcx_sctag0_data_rdy_px1_buf <= sctag_pcx_rptr_0_sig_buf[1]
    sctag0_pcx_stall_pq_buf <= sctag_pcx_rptr_0_sig_buf[2]
    pcx_sctag0_data_px2_buf <= sctag_pcx_rptr_0_sig_buf[126..3]
    unused_sctag_pcx_rptr_0 <= sctag_pcx_rptr_0_sig_buf[163..127]
    sctag_pcx_rptr_0_sig <= cat(
      unused_sctag_pcx_rptr_0i, pcx_sctag0_data_px2, sctag0_pcx_stall_pq, pcx_sctag0_data_rdy_px1,
      pcx_sctag0_atm_px1
    )
    pcx_sctag1_atm_px1_buf <= sctag_pcx_rptr_1_sig_buf[0]
    pcx_sctag1_data_rdy_px1_buf <= sctag_pcx_rptr_1_sig_buf[1]
    sctag1_pcx_stall_pq_buf <= sctag_pcx_rptr_1_sig_buf[2]
    pcx_sctag1_data_px2_buf <= sctag_pcx_rptr_1_sig_buf[126..3]
    unused_sctag_pcx_rptr_1 <= sctag_pcx_rptr_1_sig_buf[163..127]
    sctag_pcx_rptr_1_sig <= cat(
      unused_sctag_pcx_rptr_1i, pcx_sctag1_data_px2, sctag1_pcx_stall_pq, pcx_sctag1_data_rdy_px1,
      pcx_sctag1_atm_px1
    )
    pcx_sctag2_atm_px1_buf <= sctag_pcx_rptr_2_sig_buf[0]
    pcx_sctag2_data_rdy_px1_buf <= sctag_pcx_rptr_2_sig_buf[1]
    sctag2_pcx_stall_pq_buf <= sctag_pcx_rptr_2_sig_buf[2]
    pcx_sctag2_data_px2_buf <= sctag_pcx_rptr_2_sig_buf[126..3]
    unused_sctag_pcx_rptr_2 <= sctag_pcx_rptr_2_sig_buf[163..127]
    sctag_pcx_rptr_2_sig <= cat(
      unused_sctag_pcx_rptr_2i, pcx_sctag2_data_px2, sctag2_pcx_stall_pq, pcx_sctag2_data_rdy_px1,
      pcx_sctag2_atm_px1
    )
    pcx_sctag3_atm_px1_buf <= sctag_pcx_rptr_3_sig_buf[0]
    pcx_sctag3_data_rdy_px1_buf <= sctag_pcx_rptr_3_sig_buf[1]
    sctag3_pcx_stall_pq_buf <= sctag_pcx_rptr_3_sig_buf[2]
    pcx_sctag3_data_px2_buf <= sctag_pcx_rptr_3_sig_buf[126..3]
    unused_sctag_pcx_rptr_3 <= sctag_pcx_rptr_3_sig_buf[163..127]
    sctag_pcx_rptr_3_sig <= cat(
      unused_sctag_pcx_rptr_3i, pcx_sctag3_data_px2, sctag3_pcx_stall_pq, pcx_sctag3_data_rdy_px1,
      pcx_sctag3_atm_px1
    )
    sctag0_cpx_data_ca_buf <= sctag_cpx_rptr_0_sig_buf[144..0]
    sctag0_cpx_atom_cq_buf <= sctag_cpx_rptr_0_sig_buf[145]
    sctag0_cpx_req_cq_buf <= sctag_cpx_rptr_0_sig_buf[153..146]
    cpx_sctag0_grant_cx_buf <= sctag_cpx_rptr_0_sig_buf[161..154]
    unused_sctag_cpx_rptr_0 <= sctag_cpx_rptr_0_sig_buf[163..162]
    sctag_cpx_rptr_0_sig <= cat(
      unused_sctag_cpx_rptr_0i, cpx_sctag0_grant_cx, sctag0_cpx_req_cq, sctag0_cpx_atom_cq,
      sctag0_cpx_data_ca
    )
    sctag1_cpx_data_ca_buf <= sctag_cpx_rptr_1_sig_buf[144..0]
    sctag1_cpx_atom_cq_buf <= sctag_cpx_rptr_1_sig_buf[145]
    sctag1_cpx_req_cq_buf <= sctag_cpx_rptr_1_sig_buf[153..146]
    cpx_sctag1_grant_cx_buf <= sctag_cpx_rptr_1_sig_buf[161..154]
    unused_sctag_cpx_rptr_1 <= sctag_cpx_rptr_1_sig_buf[163..162]
    sctag_cpx_rptr_1_sig <= cat(
      unused_sctag_cpx_rptr_1i, cpx_sctag1_grant_cx, sctag1_cpx_req_cq, sctag1_cpx_atom_cq,
      sctag1_cpx_data_ca
    )
    sctag2_cpx_data_ca_buf <= sctag_cpx_rptr_2_sig_buf[144..0]
    sctag2_cpx_atom_cq_buf <= sctag_cpx_rptr_2_sig_buf[145]
    sctag2_cpx_req_cq_buf <= sctag_cpx_rptr_2_sig_buf[153..146]
    cpx_sctag2_grant_cx_buf <= sctag_cpx_rptr_2_sig_buf[161..154]
    unused_sctag_cpx_rptr_2 <= sctag_cpx_rptr_2_sig_buf[163..162]
    sctag_cpx_rptr_2_sig <= cat(
      unused_sctag_cpx_rptr_2i, cpx_sctag2_grant_cx, sctag2_cpx_req_cq, sctag2_cpx_atom_cq,
      sctag2_cpx_data_ca
    )
    sctag3_cpx_data_ca_buf <= sctag_cpx_rptr_3_sig_buf[144..0]
    sctag3_cpx_atom_cq_buf <= sctag_cpx_rptr_3_sig_buf[145]
    sctag3_cpx_req_cq_buf <= sctag_cpx_rptr_3_sig_buf[153..146]
    cpx_sctag3_grant_cx_buf <= sctag_cpx_rptr_3_sig_buf[161..154]
    unused_sctag_cpx_rptr_3 <= sctag_cpx_rptr_3_sig_buf[163..162]
    sctag_cpx_rptr_3_sig <= cat(
      unused_sctag_cpx_rptr_3i, cpx_sctag3_grant_cx, sctag3_cpx_req_cq, sctag3_cpx_atom_cq,
      sctag3_cpx_data_ca
    )
    unused_ccx_iob_rptr <= ccx_iob_rptr_sig_buf[2..0]
    pcx_iob_data_rdy_px2_buf <= ccx_iob_rptr_sig_buf[3]
    pcx_iob_data_px2_buf <= ccx_iob_rptr_sig_buf[127..4]
    cpx_iob_grant_cx2_buf <= ccx_iob_rptr_sig_buf[135..128]
    ccx_iob_rptr_sig <= cat(cpx_iob_grant_cx2, pcx_iob_data_px2, pcx_iob_data_rdy_px2, unused_ccx_iob_rptri)
    unused_iob_ccx_rptr_buf <= iob_ccx_rptr_sig_buf[9..0]
    iob_pcx_stall_pq_buf <= iob_ccx_rptr_sig_buf[10]
    iob_ccx_rptr_sig <= cat(
      iob_cpx_data_ca[115], iob_cpx_data_ca[113], iob_cpx_data_ca[111], iob_cpx_data_ca[109],
      iob_cpx_data_ca[107], iob_cpx_data_ca[105], iob_cpx_data_ca[103], iob_cpx_data_ca[101],
      iob_cpx_data_ca[99], iob_cpx_data_ca[97], iob_cpx_data_ca[95], iob_cpx_data_ca[93],
      iob_cpx_data_ca[91], iob_cpx_data_ca[89], iob_cpx_data_ca[87], iob_cpx_data_ca[85],
      iob_cpx_data_ca[83], iob_cpx_data_ca[81], iob_cpx_data_ca[79], iob_cpx_data_ca[77],
      iob_cpx_data_ca[75], iob_cpx_data_ca[73], iob_cpx_data_ca[71], iob_cpx_data_ca[69],
      iob_cpx_data_ca[67], iob_cpx_data_ca[65], iob_cpx_data_ca[63], iob_cpx_data_ca[61],
      iob_cpx_data_ca[59], iob_cpx_data_ca[57], iob_cpx_data_ca[55], iob_cpx_data_ca[53],
      iob_cpx_data_ca[51], iob_cpx_data_ca[49], iob_cpx_data_ca[47], iob_cpx_data_ca[45],
      iob_cpx_data_ca[43], iob_cpx_data_ca[41], iob_cpx_data_ca[39], iob_cpx_data_ca[37],
      iob_cpx_data_ca[35], iob_cpx_data_ca[33], iob_cpx_data_ca[32], iob_cpx_data_ca[30],
      iob_cpx_data_ca[28], iob_cpx_data_ca[26], iob_cpx_data_ca[24], iob_cpx_data_ca[22],
      iob_cpx_data_ca[20], iob_cpx_data_ca[18], iob_cpx_data_ca[16], iob_cpx_data_ca[14],
      iob_cpx_data_ca[12], iob_cpx_data_ca[10], iob_cpx_data_ca[8], iob_cpx_data_ca[6],
      iob_cpx_data_ca[4], iob_cpx_data_ca[2], iob_cpx_data_ca[0], iob_cpx_req_cq[6],
      iob_cpx_req_cq[4], iob_cpx_req_cq[2], iob_cpx_req_cq[0], iob_cpx_data_ca[143],
      iob_cpx_data_ca[141], iob_cpx_data_ca[139], iob_cpx_data_ca[137], iob_cpx_data_ca[135],
      iob_cpx_data_ca[133], iob_cpx_data_ca[131], iob_cpx_data_ca[129], iob_cpx_data_ca[127],
      iob_cpx_data_ca[125], iob_cpx_data_ca[123], iob_cpx_data_ca[121], iob_cpx_data_ca[119],
      iob_cpx_data_ca[117], iob_cpx_data_ca[118], iob_cpx_data_ca[120], iob_cpx_data_ca[122],
      iob_cpx_data_ca[124], iob_cpx_data_ca[126], iob_cpx_data_ca[128], iob_cpx_data_ca[130],
      iob_cpx_data_ca[132], iob_cpx_data_ca[134], iob_cpx_data_ca[136], iob_cpx_data_ca[138],
      iob_cpx_data_ca[140], iob_cpx_data_ca[142], iob_cpx_data_ca[144], iob_cpx_req_cq[1],
      iob_cpx_req_cq[3], iob_cpx_req_cq[5], iob_cpx_req_cq[7], iob_cpx_data_ca[1], iob_cpx_data_ca[3],
      iob_cpx_data_ca[5], iob_cpx_data_ca[7], iob_cpx_data_ca[9], iob_cpx_data_ca[11],
      iob_cpx_data_ca[13], iob_cpx_data_ca[15], iob_cpx_data_ca[17], iob_cpx_data_ca[19],
      iob_cpx_data_ca[21], iob_cpx_data_ca[23], iob_cpx_data_ca[25], iob_cpx_data_ca[27],
      iob_cpx_data_ca[29], iob_cpx_data_ca[31], iob_cpx_data_ca[34], iob_cpx_data_ca[36],
      iob_cpx_data_ca[38], iob_cpx_data_ca[40], iob_cpx_data_ca[42], iob_cpx_data_ca[44],
      iob_cpx_data_ca[46], iob_cpx_data_ca[48], iob_cpx_data_ca[50], iob_cpx_data_ca[52],
      iob_cpx_data_ca[54], iob_cpx_data_ca[56], iob_cpx_data_ca[58], iob_cpx_data_ca[60],
      iob_cpx_data_ca[62], iob_cpx_data_ca[64], iob_cpx_data_ca[66], iob_cpx_data_ca[68],
      iob_cpx_data_ca[70], iob_cpx_data_ca[72], iob_cpx_data_ca[74], iob_cpx_data_ca[76],
      iob_cpx_data_ca[78], iob_cpx_data_ca[80], iob_cpx_data_ca[82], iob_cpx_data_ca[84],
      iob_cpx_data_ca[86], iob_cpx_data_ca[88], iob_cpx_data_ca[90], iob_cpx_data_ca[92],
      iob_cpx_data_ca[94], iob_cpx_data_ca[96], iob_cpx_data_ca[98], iob_cpx_data_ca[100],
      iob_cpx_data_ca[102], iob_cpx_data_ca[104], iob_cpx_data_ca[106], iob_cpx_data_ca[108],
      iob_cpx_data_ca[110], iob_cpx_data_ca[112], iob_cpx_data_ca[114], iob_cpx_data_ca[116],
      iob_pcx_stall_pq, unused_iob_ccx_rptr_bufi
    )
    iob_jbi_rptr_0_sig <= cat(
      iob_jbi_pio_data[49], iob_jbi_pio_data[47], iob_jbi_pio_data[45], iob_jbi_pio_data[43],
      iob_jbi_pio_data[41], iob_jbi_pio_data[39], iob_jbi_pio_data[37], iob_jbi_pio_data[35],
      iob_jbi_pio_data[33], iob_jbi_pio_data[31], iob_jbi_pio_data[29], iob_jbi_pio_data[27],
      iob_jbi_pio_data[25], iob_jbi_pio_data[23], iob_jbi_pio_data[21], iob_jbi_pio_data[19],
      iob_jbi_pio_data[17], iob_jbi_pio_data[15], iob_jbi_pio_data[13], iob_jbi_pio_data[11],
      iob_jbi_pio_data[9], iob_jbi_pio_data[7], iob_jbi_pio_data[5], iob_jbi_pio_data[3],
      iob_jbi_pio_data[1], iob_jbi_pio_data[0], iob_jbi_dbg_lo_data[47], iob_jbi_dbg_lo_data[45],
      iob_jbi_dbg_lo_data[43], iob_jbi_dbg_lo_data[41], iob_jbi_dbg_lo_data[39],
      iob_jbi_dbg_lo_data[37], iob_jbi_dbg_lo_data[34], iob_jbi_dbg_lo_data[32],
      iob_jbi_dbg_lo_data[30], iob_jbi_dbg_lo_data[28], iob_jbi_dbg_lo_data[26],
      iob_jbi_dbg_lo_data[24], iob_jbi_dbg_lo_data[22], iob_jbi_dbg_lo_data[20],
      iob_jbi_dbg_lo_data[18], iob_jbi_dbg_lo_data[16], iob_jbi_dbg_lo_data[14],
      iob_jbi_dbg_lo_data[12], iob_jbi_dbg_lo_data[10], iob_jbi_dbg_lo_data[9],
      iob_jbi_dbg_lo_data[7], iob_jbi_dbg_lo_data[5], iob_jbi_dbg_lo_data[2], iob_jbi_dbg_lo_data[0],
      iob_jbi_dbg_hi_data[47], iob_jbi_dbg_hi_data[45], iob_jbi_dbg_hi_data[43],
      iob_jbi_dbg_hi_data[41], iob_jbi_dbg_hi_data[39], iob_jbi_dbg_hi_data[37],
      iob_jbi_dbg_hi_data[35], iob_jbi_dbg_hi_data[33], iob_jbi_dbg_hi_data[31],
      iob_jbi_dbg_hi_data[30], iob_jbi_dbg_hi_data[29], iob_jbi_dbg_hi_data[28],
      iob_jbi_dbg_hi_data[27], iob_jbi_dbg_hi_data[25], iob_jbi_dbg_hi_data[23],
      iob_jbi_dbg_hi_data[21], iob_jbi_dbg_hi_data[19], iob_jbi_dbg_hi_data[17],
      iob_jbi_dbg_hi_data[16], iob_jbi_dbg_hi_data[15], iob_jbi_dbg_hi_data[14],
      iob_jbi_dbg_hi_data[13], iob_jbi_dbg_hi_data[12], iob_jbi_dbg_hi_data[11],
      iob_jbi_dbg_hi_data[10], iob_jbi_dbg_hi_data[9], iob_jbi_dbg_hi_data[8], iob_jbi_dbg_hi_data[7],
      iob_jbi_dbg_hi_data[6], iob_jbi_dbg_hi_data[5], iob_jbi_dbg_hi_data[4], iob_jbi_dbg_hi_data[3],
      iob_jbi_spi_data[3], iob_jbi_spi_data[1], iob_jbi_pio_data[63], iob_jbi_pio_data[61],
      iob_jbi_pio_data[60], iob_jbi_pio_data[59], iob_jbi_pio_data[58], iob_jbi_pio_data[57],
      iob_jbi_pio_data[56], iob_jbi_pio_data[55], iob_jbi_pio_data[54], iob_jbi_pio_data[53],
      iob_jbi_pio_data[52], iob_jbi_pio_data[51], iob_jbi_pio_data[50], iob_jbi_dbg_hi_data[2],
      iob_jbi_dbg_hi_data[1], iob_jbi_dbg_hi_data[0], iob_jbi_pio_data[62], iob_jbi_spi_data[0],
      iob_jbi_spi_data[2], iob_jbi_dbg_hi_data[18], iob_jbi_dbg_hi_data[20], iob_jbi_dbg_hi_data[22],
      iob_jbi_dbg_hi_data[24], iob_jbi_dbg_hi_data[26], iob_jbi_dbg_hi_data[32],
      iob_jbi_dbg_hi_data[34], iob_jbi_dbg_hi_data[36], iob_jbi_dbg_hi_data[38],
      iob_jbi_dbg_hi_data[40], iob_jbi_dbg_hi_data[42], iob_jbi_dbg_hi_data[44],
      iob_jbi_dbg_hi_data[46], iob_jbi_dbg_lo_data[1], iob_jbi_dbg_lo_data[3], iob_jbi_dbg_lo_data[4],
      iob_jbi_dbg_lo_data[6], iob_jbi_dbg_lo_data[8], iob_jbi_dbg_lo_data[11],
      iob_jbi_dbg_lo_data[13], iob_jbi_dbg_lo_data[15], iob_jbi_dbg_lo_data[17],
      iob_jbi_dbg_lo_data[19], iob_jbi_dbg_lo_data[21], iob_jbi_dbg_lo_data[23],
      iob_jbi_dbg_lo_data[25], iob_jbi_dbg_lo_data[27], iob_jbi_dbg_lo_data[29],
      iob_jbi_dbg_lo_data[31], iob_jbi_dbg_lo_data[33], iob_jbi_dbg_lo_data[35],
      iob_jbi_dbg_lo_data[36], iob_jbi_dbg_lo_data[38], iob_jbi_dbg_lo_data[40],
      iob_jbi_dbg_lo_data[42], iob_jbi_dbg_lo_data[44], iob_jbi_dbg_lo_data[46], iob_jbi_pio_data[2],
      iob_jbi_pio_data[4], iob_jbi_pio_data[6], iob_jbi_pio_data[8], iob_jbi_pio_data[10],
      iob_jbi_pio_data[12], iob_jbi_pio_data[14], iob_jbi_pio_data[16], iob_jbi_pio_data[18],
      iob_jbi_pio_data[20], iob_jbi_pio_data[22], iob_jbi_pio_data[24], iob_jbi_pio_data[26],
      iob_jbi_pio_data[28], iob_jbi_pio_data[30], iob_jbi_pio_data[32], iob_jbi_pio_data[34],
      iob_jbi_pio_data[36], iob_jbi_pio_data[38], iob_jbi_pio_data[40], iob_jbi_pio_data[42],
      iob_jbi_pio_data[44], iob_jbi_pio_data[46], iob_jbi_pio_data[48]
    )
    unused_iob_jbi_rptr_1 <= iob_jbi_rptr_1_sig_buf[94..0]
    jbi_iob_spi_vld_buf <= iob_jbi_rptr_1_sig_buf[95]
    jbi_iob_pio_vld_buf <= iob_jbi_rptr_1_sig_buf[98]
    jbi_iob_mondo_vld_buf <= iob_jbi_rptr_1_sig_buf[107]
    iob_jbi_mondo_nack_buf <= iob_jbi_rptr_1_sig_buf[112]
    iob_jbi_dbg_lo_vld_buf <= iob_jbi_rptr_1_sig_buf[113]
    iob_jbi_dbg_hi_vld_buf <= iob_jbi_rptr_1_sig_buf[114]
    iob_jbi_spi_stall_buf <= iob_jbi_rptr_1_sig_buf[115]
    iob_jbi_pio_stall_buf <= iob_jbi_rptr_1_sig_buf[116]
    iob_jbi_pio_vld_buf <= iob_jbi_rptr_1_sig_buf[117]
    iob_jbi_spi_vld_buf <= iob_jbi_rptr_1_sig_buf[118]
    iob_jbi_mondo_ack_buf <= iob_jbi_rptr_1_sig_buf[119]
    jbi_iob_pio_stall_buf <= iob_jbi_rptr_1_sig_buf[132]
    jbi_iob_spi_stall_buf <= iob_jbi_rptr_1_sig_buf[135]
    iob_jbi_rptr_1_sig <= cat(
      jbi_iob_spi_stall, jbi_iob_spi_data[2], jbi_iob_spi_data[0], jbi_iob_pio_stall,
      jbi_iob_pio_data[14], jbi_iob_pio_data[12], jbi_iob_pio_data[10], jbi_iob_pio_data[8],
      jbi_iob_pio_data[6], jbi_iob_pio_data[4], jbi_iob_pio_data[2], jbi_iob_pio_data[0],
      jbi_iob_mondo_data[7], jbi_iob_mondo_data[5], jbi_iob_mondo_data[3], jbi_iob_mondo_data[1],
      iob_jbi_mondo_ack, iob_jbi_spi_vld, iob_jbi_pio_vld, iob_jbi_pio_stall, iob_jbi_spi_stall,
      iob_jbi_dbg_hi_vld, iob_jbi_dbg_lo_vld, iob_jbi_mondo_nack, jbi_iob_mondo_data[0],
      jbi_iob_mondo_data[2], jbi_iob_mondo_data[4], jbi_iob_mondo_data[6], jbi_iob_mondo_vld,
      jbi_iob_pio_data[1], jbi_iob_pio_data[3], jbi_iob_pio_data[5], jbi_iob_pio_data[7],
      jbi_iob_pio_data[9], jbi_iob_pio_data[11], jbi_iob_pio_data[13], jbi_iob_pio_data[15],
      jbi_iob_pio_vld, jbi_iob_spi_data[1], jbi_iob_spi_data[3], jbi_iob_spi_vld,
      unused_iob_jbi_rptr_1i
    )
    dram0_io_addr <= dram02_dram_io_addr0
    dram2_io_addr <= dram02_dram_io_addr1
    dram0_io_bank <= dram02_dram_io_bank0
    dram2_io_bank <= dram02_dram_io_bank1
    dram0_io_cs_l <= dram02_dram_io_cs0_l
    dram2_io_cs_l <= dram02_dram_io_cs1_l
    dram0_io_data_out <= dram02_dram_io_data0_out
    dram2_io_data_out <= dram02_dram_io_data1_out
    dram0_io_ptr_clk_inv <= dram02_dram_io_ptr_clk_inv0
    dram2_io_ptr_clk_inv <= dram02_dram_io_ptr_clk_inv1
    dram02_iob_data <= dram02_ucb_iob_data
    dram02_sctag0_chunk_id_r0 <= dram02_dram_sctag0_chunk_id_r0
    dram02_sctag0_rd_req_id_r0 <= dram02_dram_sctag0_rd_req_id_r0
    dram02_sctag2_chunk_id_r0 <= dram02_dram_sctag1_chunk_id_r0
    dram02_sctag2_rd_req_id_r0 <= dram02_dram_sctag1_rd_req_id_r0
    dram02_scbuf0_data_r2 <= dram02_dram_scbuf0_data_r2
    dram02_scbuf0_ecc_r2 <= dram02_dram_scbuf0_ecc_r2
    dram02_scbuf2_data_r2 <= dram02_dram_scbuf1_data_r2
    dram02_scbuf2_ecc_r2 <= dram02_dram_scbuf1_ecc_r2
    dram_pt02_ucb_data <= dram02_dram_pt_ucb_data
    dram02_dram_si <= par_scan_head_0_0
    dram02_jbus_gclk <= jbus_gclk_c1_r[3]
    dram02_dram_gclk <= dram_gclk_c1_r[3]
    dram02_cmp_gclk <= cmp_gclk_c1_r[3]
    dram1_io_addr <= dram13_dram_io_addr0
    dram3_io_addr <= dram13_dram_io_addr1
    dram1_io_bank <= dram13_dram_io_bank0
    dram3_io_bank <= dram13_dram_io_bank1
    dram1_io_cs_l <= dram13_dram_io_cs0_l
    dram3_io_cs_l <= dram13_dram_io_cs1_l
    dram1_io_data_out <= dram13_dram_io_data0_out
    dram3_io_data_out <= dram13_dram_io_data1_out
    dram1_io_ptr_clk_inv <= dram13_dram_io_ptr_clk_inv0
    dram3_io_ptr_clk_inv <= dram13_dram_io_ptr_clk_inv1
    dram13_iob_data <= dram13_ucb_iob_data
    dram13_sctag1_chunk_id_r0 <= dram13_dram_sctag0_chunk_id_r0
    dram13_sctag1_rd_req_id_r0 <= dram13_dram_sctag0_rd_req_id_r0
    dram13_sctag3_chunk_id_r0 <= dram13_dram_sctag1_chunk_id_r0
    dram13_sctag3_rd_req_id_r0 <= dram13_dram_sctag1_rd_req_id_r0
    dram13_scbuf1_data_r2 <= dram13_dram_scbuf0_data_r2
    dram13_scbuf1_ecc_r2 <= dram13_dram_scbuf0_ecc_r2
    dram13_scbuf3_data_r2 <= dram13_dram_scbuf1_data_r2
    dram13_scbuf3_ecc_r2 <= dram13_dram_scbuf1_ecc_r2
    dram_pt13_ucb_data <= dram13_dram_pt_ucb_data
    dram13_dram_si <= par_scan_head_20_20
    dram13_jbus_gclk <= jbus_gclk_c1_r[5]
    dram13_dram_gclk <= dram_gclk_c1_r[5]
    dram13_cmp_gclk <= cmp_gclk_c1_r[5]
    scbuf0_jbi_data <= scbuf0_scbuf_jbi_data
    scbuf0_scdata0_fbdecc_c4 <= scbuf0_scbuf_scdata_fbdecc_c4
    scbuf0_dram02_wr_data_r5 <= scbuf0_scbuf_dram_wr_data_r5
    scbuf0_cmp_gclk <= cmp_gclk_c0_r[3]
    scbuf0_si <= par_scan_head_7_7
    scbuf1_jbi_data <= scbuf1_scbuf_jbi_data
    scbuf1_scdata1_fbdecc_c4 <= scbuf1_scbuf_scdata_fbdecc_c4
    scbuf1_dram13_wr_data_r5 <= scbuf1_scbuf_dram_wr_data_r5
    scbuf1_cmp_gclk <= cmp_gclk_c0_r[4]
    scbuf1_si <= par_scan_head_8_8
    scbuf2_jbi_data <= scbuf2_scbuf_jbi_data
    scbuf2_scdata2_fbdecc_c4 <= scbuf2_scbuf_scdata_fbdecc_c4
    scbuf2_dram02_wr_data_r5 <= scbuf2_scbuf_dram_wr_data_r5
    scbuf2_cmp_gclk <= cmp_gclk_c3_r[3]
    scbuf2_si <= par_scan_head_23_23
    scbuf3_jbi_data <= scbuf3_scbuf_jbi_data
    scbuf3_scdata3_fbdecc_c4 <= scbuf3_scbuf_scdata_fbdecc_c4
    scbuf3_dram13_wr_data_r5 <= scbuf3_scbuf_dram_wr_data_r5
    scbuf3_cmp_gclk <= cmp_gclk_c3_r[4]
    scbuf3_si <= par_scan_head_22_22
    scdata0_sctag0_decc_c6 <= scdata0_scdata_sctag_decc_c6
    scdata0_scbuf0_decc_out_c7 <= scdata0_scdata_scbuf_decc_out_c7
    scdata0_cmp_gclk <= cat(cmp_gclk_c0_r[1], cmp_gclk_c0_r[2])
    scdata1_sctag1_decc_c6 <= scdata1_scdata_sctag_decc_c6
    scdata1_scbuf1_decc_out_c7 <= scdata1_scdata_scbuf_decc_out_c7
    scdata1_cmp_gclk <= cat(cmp_gclk_c0_r[6], cmp_gclk_c0_r[5])
    scdata2_sctag2_decc_c6 <= scdata2_scdata_sctag_decc_c6
    scdata2_scbuf2_decc_out_c7 <= scdata2_scdata_scbuf_decc_out_c7
    scdata2_cmp_gclk <= cat(cmp_gclk_c3_r[1], cmp_gclk_c3_r[2])
    scdata3_sctag3_decc_c6 <= scdata3_scdata_sctag_decc_c6
    scdata3_scbuf3_decc_out_c7 <= scdata3_scdata_scbuf_decc_out_c7
    scdata3_cmp_gclk <= cat(cmp_gclk_c3_r[6], cmp_gclk_c3_r[5])
    sctag0_cpx_req_cq <= sctag0_sctag_cpx_req_cq
    sctag0_cpx_data_ca <= sctag0_sctag_cpx_data_ca
    sctag0_scdata0_way_sel_c2 <= sctag0_sctag_scdata_way_sel_c2
    sctag0_scdata0_set_c2 <= sctag0_sctag_scdata_set_c2
    sctag0_scdata0_col_offset_c2 <= sctag0_sctag_scdata_col_offset_c2
    sctag0_scdata0_word_en_c2 <= sctag0_sctag_scdata_word_en_c2
    sctag0_scdata0_stdecc_c2 <= sctag0_sctag_scdata_stdecc_c2
    sctag0_scbuf0_stdecc_c3 <= sctag0_sctag_scbuf_stdecc_c3
    sctag0_scbuf0_fbrd_wl_c3 <= sctag0_sctag_scbuf_fbrd_wl_c3
    sctag0_scbuf0_fbwr_wen_r2 <= sctag0_sctag_scbuf_fbwr_wen_r2
    sctag0_scbuf0_fbwr_wl_r2 <= sctag0_sctag_scbuf_fbwr_wl_r2
    sctag0_scbuf0_wbwr_wen_c6 <= sctag0_sctag_scbuf_wbwr_wen_c6
    sctag0_scbuf0_wbwr_wl_c6 <= sctag0_sctag_scbuf_wbwr_wl_c6
    sctag0_scbuf0_wbrd_wl_r0 <= sctag0_sctag_scbuf_wbrd_wl_r0
    sctag0_scbuf0_ev_dword_r0 <= sctag0_sctag_scbuf_ev_dword_r0
    sctag0_scbuf0_rdma_wren_s2 <= sctag0_sctag_scbuf_rdma_wren_s2
    sctag0_scbuf0_rdma_wrwl_s2 <= sctag0_sctag_scbuf_rdma_wrwl_s2
    sctag0_scbuf0_rdma_rdwl_r0 <= sctag0_sctag_scbuf_rdma_rdwl_r0
    sctag0_scbuf0_ctag_c7 <= sctag0_sctag_scbuf_ctag_c7
    sctag0_scbuf0_word_c7 <= sctag0_sctag_scbuf_word_c7
    sctag0_dram02_rd_req_id <= sctag0_sctag_dram_rd_req_id
    sctag0_dram02_addr <= sctag0_sctag_dram_addr
    sctag0_dbgbus_out <= sctag0_sctag_dbgbus_out
    sctag0_cmp_gclk <= cmp_gclk_c1_r[2]
    sctag0_ctu_sctag_scanin <= par_scan_head_5_5
    sctag0_scdata_sctag_scanout <= lit(0, width: 1)
    sctag1_cpx_req_cq <= sctag1_sctag_cpx_req_cq
    sctag1_cpx_data_ca <= sctag1_sctag_cpx_data_ca
    sctag1_scdata1_way_sel_c2 <= sctag1_sctag_scdata_way_sel_c2
    sctag1_scdata1_set_c2 <= sctag1_sctag_scdata_set_c2
    sctag1_scdata1_col_offset_c2 <= sctag1_sctag_scdata_col_offset_c2
    sctag1_scdata1_word_en_c2 <= sctag1_sctag_scdata_word_en_c2
    sctag1_scdata1_stdecc_c2 <= sctag1_sctag_scdata_stdecc_c2
    sctag1_scbuf1_stdecc_c3 <= sctag1_sctag_scbuf_stdecc_c3
    sctag1_scbuf1_fbrd_wl_c3 <= sctag1_sctag_scbuf_fbrd_wl_c3
    sctag1_scbuf1_fbwr_wen_r2 <= sctag1_sctag_scbuf_fbwr_wen_r2
    sctag1_scbuf1_fbwr_wl_r2 <= sctag1_sctag_scbuf_fbwr_wl_r2
    sctag1_scbuf1_wbwr_wen_c6 <= sctag1_sctag_scbuf_wbwr_wen_c6
    sctag1_scbuf1_wbwr_wl_c6 <= sctag1_sctag_scbuf_wbwr_wl_c6
    sctag1_scbuf1_wbrd_wl_r0 <= sctag1_sctag_scbuf_wbrd_wl_r0
    sctag1_scbuf1_ev_dword_r0 <= sctag1_sctag_scbuf_ev_dword_r0
    sctag1_scbuf1_rdma_wren_s2 <= sctag1_sctag_scbuf_rdma_wren_s2
    sctag1_scbuf1_rdma_wrwl_s2 <= sctag1_sctag_scbuf_rdma_wrwl_s2
    sctag1_scbuf1_rdma_rdwl_r0 <= sctag1_sctag_scbuf_rdma_rdwl_r0
    sctag1_scbuf1_ctag_c7 <= sctag1_sctag_scbuf_ctag_c7
    sctag1_scbuf1_word_c7 <= sctag1_sctag_scbuf_word_c7
    sctag1_dram13_rd_req_id <= sctag1_sctag_dram_rd_req_id
    sctag1_dram13_addr <= sctag1_sctag_dram_addr
    sctag1_dbgbus_out <= sctag1_sctag_dbgbus_out
    sctag1_cmp_gclk <= cmp_gclk_c1_r[4]
    sctag1_ctu_sctag_scanin <= par_scan_head_9_9
    sctag1_scdata_sctag_scanout <= lit(0, width: 1)
    sctag2_cpx_req_cq <= sctag2_sctag_cpx_req_cq
    sctag2_cpx_data_ca <= sctag2_sctag_cpx_data_ca
    sctag2_scdata2_way_sel_c2 <= sctag2_sctag_scdata_way_sel_c2
    sctag2_scdata2_set_c2 <= sctag2_sctag_scdata_set_c2
    sctag2_scdata2_col_offset_c2 <= sctag2_sctag_scdata_col_offset_c2
    sctag2_scdata2_word_en_c2 <= sctag2_sctag_scdata_word_en_c2
    sctag2_scdata2_stdecc_c2 <= sctag2_sctag_scdata_stdecc_c2
    sctag2_scbuf2_stdecc_c3 <= sctag2_sctag_scbuf_stdecc_c3
    sctag2_scbuf2_fbrd_wl_c3 <= sctag2_sctag_scbuf_fbrd_wl_c3
    sctag2_scbuf2_fbwr_wen_r2 <= sctag2_sctag_scbuf_fbwr_wen_r2
    sctag2_scbuf2_fbwr_wl_r2 <= sctag2_sctag_scbuf_fbwr_wl_r2
    sctag2_scbuf2_wbwr_wen_c6 <= sctag2_sctag_scbuf_wbwr_wen_c6
    sctag2_scbuf2_wbwr_wl_c6 <= sctag2_sctag_scbuf_wbwr_wl_c6
    sctag2_scbuf2_wbrd_wl_r0 <= sctag2_sctag_scbuf_wbrd_wl_r0
    sctag2_scbuf2_ev_dword_r0 <= sctag2_sctag_scbuf_ev_dword_r0
    sctag2_scbuf2_rdma_wren_s2 <= sctag2_sctag_scbuf_rdma_wren_s2
    sctag2_scbuf2_rdma_wrwl_s2 <= sctag2_sctag_scbuf_rdma_wrwl_s2
    sctag2_scbuf2_rdma_rdwl_r0 <= sctag2_sctag_scbuf_rdma_rdwl_r0
    sctag2_scbuf2_ctag_c7 <= sctag2_sctag_scbuf_ctag_c7
    sctag2_scbuf2_word_c7 <= sctag2_sctag_scbuf_word_c7
    sctag2_dram02_rd_req_id <= sctag2_sctag_dram_rd_req_id
    sctag2_dram02_addr <= sctag2_sctag_dram_addr
    sctag2_dbgbus_out <= sctag2_sctag_dbgbus_out
    sctag2_cmp_gclk <= cmp_gclk_c2_r[2]
    sctag2_ctu_sctag_scanin <= par_scan_head_30_30
    sctag2_scdata_sctag_scanout <= lit(0, width: 1)
    sctag3_cpx_req_cq <= sctag3_sctag_cpx_req_cq
    sctag3_cpx_data_ca <= sctag3_sctag_cpx_data_ca
    sctag3_scdata3_way_sel_c2 <= sctag3_sctag_scdata_way_sel_c2
    sctag3_scdata3_set_c2 <= sctag3_sctag_scdata_set_c2
    sctag3_scdata3_col_offset_c2 <= sctag3_sctag_scdata_col_offset_c2
    sctag3_scdata3_word_en_c2 <= sctag3_sctag_scdata_word_en_c2
    sctag3_scdata3_stdecc_c2 <= sctag3_sctag_scdata_stdecc_c2
    sctag3_scbuf3_stdecc_c3 <= sctag3_sctag_scbuf_stdecc_c3
    sctag3_scbuf3_fbrd_wl_c3 <= sctag3_sctag_scbuf_fbrd_wl_c3
    sctag3_scbuf3_fbwr_wen_r2 <= sctag3_sctag_scbuf_fbwr_wen_r2
    sctag3_scbuf3_fbwr_wl_r2 <= sctag3_sctag_scbuf_fbwr_wl_r2
    sctag3_scbuf3_wbwr_wen_c6 <= sctag3_sctag_scbuf_wbwr_wen_c6
    sctag3_scbuf3_wbwr_wl_c6 <= sctag3_sctag_scbuf_wbwr_wl_c6
    sctag3_scbuf3_wbrd_wl_r0 <= sctag3_sctag_scbuf_wbrd_wl_r0
    sctag3_scbuf3_ev_dword_r0 <= sctag3_sctag_scbuf_ev_dword_r0
    sctag3_scbuf3_rdma_wren_s2 <= sctag3_sctag_scbuf_rdma_wren_s2
    sctag3_scbuf3_rdma_wrwl_s2 <= sctag3_sctag_scbuf_rdma_wrwl_s2
    sctag3_scbuf3_rdma_rdwl_r0 <= sctag3_sctag_scbuf_rdma_rdwl_r0
    sctag3_scbuf3_ctag_c7 <= sctag3_sctag_scbuf_ctag_c7
    sctag3_scbuf3_word_c7 <= sctag3_sctag_scbuf_word_c7
    sctag3_dram13_rd_req_id <= sctag3_sctag_dram_rd_req_id
    sctag3_dram13_addr <= sctag3_sctag_dram_addr
    sctag3_dbgbus_out <= sctag3_sctag_dbgbus_out
    sctag3_cmp_gclk <= cmp_gclk_c2_r[4]
    sctag3_ctu_sctag_scanin <= par_scan_head_17_17
    sctag3_scdata_sctag_scanout <= lit(0, width: 1)
    pad_ddr0_spare_ddr0_paddata <= lit(42, width: 7)
    pad_ddr0_ddr_si <= par_scan_head_6_6
    self.CLKOBS_out <= pad_ddr0_clkobs_out
    self.CLKOBS_oe <= pad_ddr0_clkobs_oe
    self.CLKOBS_invalid <= pad_ddr0_clkobs_invalid
    pad_ddr0_spare_ddr0_pindata <= lit(0, width: 1)
    self.SPARE_DDR0_PAD_out <= pad_ddr0_spare_ddr0_pad_out
    self.SPARE_DDR0_PAD_oe <= pad_ddr0_spare_ddr0_pad_oe
    self.SPARE_DDR0_PAD_invalid <= pad_ddr0_spare_ddr0_pad_invalid
    pad_ddr0_afo <= cat(
      ddr0_afo[143..132], afo_tsr_dout[5], ddr0_afo[130], afo_tsr_dout[4], ddr0_afo[128],
      afo_tsr_dout[7], ddr0_afo[126], afo_tsr_dout[6], ddr0_afo[124], afo_rt_data_out[6],
      ddr0_afo[122], afo_rt_data_out[5], ddr0_afo[120], afo_rng_data, ddr0_afo[118..116],
      afo_tsr_dout[1], ddr0_afo[114..112], afo_tsr_dout[3], ddr0_afo[110], afo_tsr_dout[2],
      ddr0_afo[108], afo_rng_clk, ddr0_afo[106], afo_tsr_dout[0], ddr0_afo[104..76],
      afo_rt_data_out[4], ddr0_afo[74], afo_rt_data_out[3], ddr0_afo[72..36], afo_rt_data_out[2],
      ddr0_afo[34], afo_rt_data_out[1], ddr0_afo[32..4], afo_rt_data_out[0], ddr0_afo[2..0]
    )
    pad_ddr0_serial_in <= cat(
      ddr0_sin[143..124], jbi_jbi_ddr3_scanout18, ser_scan_out_5_5, sctag0_sctag_ctu_scanout,
      ser_scan_out_4_4, ddr0_sin[119..76], sparc0_spc_scanout1, ser_scan_out_3_3, sparc0_spc_scanout0,
      ser_scan_out_2_2, ddr0_sin[71..36], sparc2_spc_scanout1, ser_scan_out_1_1, sparc2_spc_scanout0,
      ser_scan_out_0_0, ddr0_sin[31..0]
    )
    self.DRAM0_DQ_out <= pad_ddr0_dram0_dq_out
    self.DRAM0_DQ_oe <= pad_ddr0_dram0_dq_oe
    self.DRAM0_DQ_invalid <= pad_ddr0_dram0_dq_invalid
    self.DRAM0_DQS_out <= pad_ddr0_dram0_dqs_out
    self.DRAM0_DQS_oe <= pad_ddr0_dram0_dqs_oe
    self.DRAM0_DQS_invalid <= pad_ddr0_dram0_dqs_invalid
    self.DRAM0_DQS_delay_src <= pad_ddr0_dram0_dqs_delay_src
    self.DRAM0_CB_out <= pad_ddr0_dram0_cb_out
    self.DRAM0_CB_oe <= pad_ddr0_dram0_cb_oe
    self.DRAM0_CB_invalid <= pad_ddr0_dram0_cb_invalid
    self.DRAM0_ADDR_out <= pad_ddr0_dram0_addr_out
    self.DRAM0_ADDR_oe <= pad_ddr0_dram0_addr_oe
    self.DRAM0_ADDR_invalid <= pad_ddr0_dram0_addr_invalid
    self.DRAM0_BA_out <= pad_ddr0_dram0_ba_out
    self.DRAM0_BA_oe <= pad_ddr0_dram0_ba_oe
    self.DRAM0_BA_invalid <= pad_ddr0_dram0_ba_invalid
    self.DRAM0_CS_L_out <= pad_ddr0_dram0_cs_l_out
    self.DRAM0_CS_L_oe <= pad_ddr0_dram0_cs_l_oe
    self.DRAM0_CS_L_invalid <= pad_ddr0_dram0_cs_l_invalid
    self.DRAM0_CK_N_out <= pad_ddr0_dram0_ck_n_out
    self.DRAM0_CK_N_oe <= pad_ddr0_dram0_ck_n_oe
    self.DRAM0_CK_N_invalid <= pad_ddr0_dram0_ck_n_invalid
    self.DRAM0_CK_P_out <= pad_ddr0_dram0_ck_p_out
    self.DRAM0_CK_P_oe <= pad_ddr0_dram0_ck_p_oe
    self.DRAM0_CK_P_invalid <= pad_ddr0_dram0_ck_p_invalid
    ddr0_ddr1_cbd <= pad_ddr0_ddr0_ddr1_cbd
    ddr0_ddr1_cbu <= pad_ddr0_ddr0_ddr1_cbu
    pad_ddr0_dram_gclk <= cat(dram_gclk_c0_r[3], dram_gclk_c0_r[1])
    io_dram0_data_in <= pad_ddr0_io_dram0_data_in
    io_dram0_ecc_in <= pad_ddr0_io_dram0_ecc_in
    ctu_dll0_ctu_ctrl <= pad_ddr0_ddr0_lpf_code
    pad_ddr1_spare_ddr1_pindata <= lit(2, width: 3)
    self.SPARE_DDR1_PIN_out <= pad_ddr1_spare_ddr1_pin_out
    self.SPARE_DDR1_PIN_oe <= pad_ddr1_spare_ddr1_pin_oe
    self.SPARE_DDR1_PIN_invalid <= pad_ddr1_spare_ddr1_pin_invalid
    self.SPARE_DDR1_PAD_out <= pad_ddr1_spare_ddr1_pad_out
    self.SPARE_DDR1_PAD_oe <= pad_ddr1_spare_ddr1_pad_oe
    self.SPARE_DDR1_PAD_invalid <= pad_ddr1_spare_ddr1_pad_invalid
    pad_ddr1_spare_ddr1_paddata <= lit(42, width: 7)
    pad_ddr1_serial_in <= cat(
      ddr1_sin[143..92], sparc1_spc_scanout1, ser_scan_out_11_11, sparc1_spc_scanout0,
      ser_scan_out_10_10, ddr1_sin[87..52], iobdg_iob_scanout, ser_scan_out_9_9,
      sctag1_sctag_ctu_scanout, ser_scan_out_8_8, ddr1_sin[47..4], scdata1_so, ser_scan_out_7_7,
      scdata0_so, ser_scan_out_6_6
    )
    pad_ddr1_afo <= cat(
      ddr1_afo[143..92], afo_rt_data_out[12], ddr1_afo[90], afo_rt_data_out[11], ddr1_afo[88..52],
      afo_rt_data_out[10], ddr1_afo[50], afo_rt_data_out[9], ddr1_afo[48..18], afo_rt_ack,
      ddr1_afo[16..4], afo_rt_data_out[8], ddr1_afo[2], afo_rt_data_out[7], ddr1_afo[0]
    )
    afi_rt_addr_data <= pad_ddr1_afi[16]
    afi_rt_valid <= pad_ddr1_afi[18]
    afi_tsr_mode <= pad_ddr1_afi[30]
    afi_rt_high_low <= pad_ddr1_afi[32]
    afi_rt_read_write <= pad_ddr1_afi[34]
    afi_pll_clamp_fltr <= pad_ddr1_afi[40]
    afi_pll_char_mode <= pad_ddr1_afi[64]
    afi_pll_trst_l <= pad_ddr1_afi[70]
    afi_bypass_mode <= pad_ddr1_afi[74]
    afi_bist_mode <= pad_ddr1_afi[104]
    self.DRAM1_DQ_out <= pad_ddr1_dram1_dq_out
    self.DRAM1_DQ_oe <= pad_ddr1_dram1_dq_oe
    self.DRAM1_DQ_invalid <= pad_ddr1_dram1_dq_invalid
    pad_ddr1_dram_gclk <= cat(dram_gclk_c0_r[7], dram_gclk_c0_r[5])
    self.DRAM1_CB_out <= pad_ddr1_dram1_cb_out
    self.DRAM1_CB_oe <= pad_ddr1_dram1_cb_oe
    self.DRAM1_CB_invalid <= pad_ddr1_dram1_cb_invalid
    self.DRAM1_CK_P_out <= pad_ddr1_dram1_ck_p_out
    self.DRAM1_CK_P_oe <= pad_ddr1_dram1_ck_p_oe
    self.DRAM1_CK_P_invalid <= pad_ddr1_dram1_ck_p_invalid
    self.DRAM1_BA_out <= pad_ddr1_dram1_ba_out
    self.DRAM1_BA_oe <= pad_ddr1_dram1_ba_oe
    self.DRAM1_BA_invalid <= pad_ddr1_dram1_ba_invalid
    self.DRAM1_DQS_out <= pad_ddr1_dram1_dqs_out
    self.DRAM1_DQS_oe <= pad_ddr1_dram1_dqs_oe
    self.DRAM1_DQS_invalid <= pad_ddr1_dram1_dqs_invalid
    self.DRAM1_DQS_delay_src <= pad_ddr1_dram1_dqs_delay_src
    self.DRAM1_ADDR_out <= pad_ddr1_dram1_addr_out
    self.DRAM1_ADDR_oe <= pad_ddr1_dram1_addr_oe
    self.DRAM1_ADDR_invalid <= pad_ddr1_dram1_addr_invalid
    self.DRAM1_CK_N_out <= pad_ddr1_dram1_ck_n_out
    self.DRAM1_CK_N_oe <= pad_ddr1_dram1_ck_n_oe
    self.DRAM1_CK_N_invalid <= pad_ddr1_dram1_ck_n_invalid
    io_dram1_data_in <= pad_ddr1_io_dram1_data_in
    io_dram1_ecc_in <= pad_ddr1_io_dram1_ecc_in
    self.DRAM1_CS_L_out <= pad_ddr1_dram1_cs_l_out
    self.DRAM1_CS_L_oe <= pad_ddr1_dram1_cs_l_oe
    self.DRAM1_CS_L_invalid <= pad_ddr1_dram1_cs_l_invalid
    ctu_dll1_ctu_ctrl <= pad_ddr1_ddr1_lpf_code
    self.SPARE_DDR2_PIN_out <= pad_ddr2_spare_ddr2_pin_out
    self.SPARE_DDR2_PIN_oe <= pad_ddr2_spare_ddr2_pin_oe
    self.SPARE_DDR2_PIN_invalid <= pad_ddr2_spare_ddr2_pin_invalid
    self.SPARE_DDR2_PAD_out <= pad_ddr2_spare_ddr2_pad_out
    self.SPARE_DDR2_PAD_oe <= pad_ddr2_spare_ddr2_pad_oe
    self.SPARE_DDR2_PAD_invalid <= pad_ddr2_spare_ddr2_pad_invalid
    self.DRAM2_DQ_out <= pad_ddr2_dram2_dq_out
    self.DRAM2_DQ_oe <= pad_ddr2_dram2_dq_oe
    self.DRAM2_DQ_invalid <= pad_ddr2_dram2_dq_invalid
    self.DRAM2_CB_out <= pad_ddr2_dram2_cb_out
    self.DRAM2_CB_oe <= pad_ddr2_dram2_cb_oe
    self.DRAM2_CB_invalid <= pad_ddr2_dram2_cb_invalid
    self.DRAM2_BA_out <= pad_ddr2_dram2_ba_out
    self.DRAM2_BA_oe <= pad_ddr2_dram2_ba_oe
    self.DRAM2_BA_invalid <= pad_ddr2_dram2_ba_invalid
    pad_ddr2_afo <= cat(
      ddr2_afo[143..92], afo_rt_data_out[24], ddr2_afo[90], afo_rt_data_out[25], ddr2_afo[88..68],
      afo_rt_data_out[26], ddr2_afo[66], afo_rt_data_out[27], ddr2_afo[64..36], afo_rt_data_out[28],
      ddr2_afo[34], afo_rt_data_out[29], ddr2_afo[32..18], afo_rt_data_out[30], ddr2_afo[16..4],
      afo_rt_data_out[31], ddr2_afo[2..0]
    )
    pad_ddr2_dram_gclk <= cat(dram_gclk_c3_r[3], dram_gclk_c3_r[1])
    self.DRAM2_CK_P_out <= pad_ddr2_dram2_ck_p_out
    self.DRAM2_CK_P_oe <= pad_ddr2_dram2_ck_p_oe
    self.DRAM2_CK_P_invalid <= pad_ddr2_dram2_ck_p_invalid
    pad_ddr2_serial_in <= cat(
      ddr2_sin[143..92], ccx_ccx_scanout0, ser_scan_out_23_23, ccx_ccx_scanout1, ser_scan_out_24_24,
      ddr2_sin[87..68], sparc4_spc_scanout0, ser_scan_out_25_25, sparc4_spc_scanout1,
      ser_scan_out_26_26, ddr2_sin[63..36], sparc6_spc_scanout0, ser_scan_out_27_27,
      sparc6_spc_scanout1, ser_scan_out_28_28, ddr2_sin[31..18], sctag2_sctag_ctu_scanout,
      ser_scan_out_29_29, ddr2_sin[15..0]
    )
    pad_ddr2_spare_ddr2_paddata <= lit(42, width: 7)
    ddr2_ddr3_cbd <= pad_ddr2_ddr2_ddr3_cbd
    self.DRAM2_DQS_out <= pad_ddr2_dram2_dqs_out
    self.DRAM2_DQS_oe <= pad_ddr2_dram2_dqs_oe
    self.DRAM2_DQS_invalid <= pad_ddr2_dram2_dqs_invalid
    self.DRAM2_DQS_delay_src <= pad_ddr2_dram2_dqs_delay_src
    self.DRAM2_ADDR_out <= pad_ddr2_dram2_addr_out
    self.DRAM2_ADDR_oe <= pad_ddr2_dram2_addr_oe
    self.DRAM2_ADDR_invalid <= pad_ddr2_dram2_addr_invalid
    self.DRAM2_CK_N_out <= pad_ddr2_dram2_ck_n_out
    self.DRAM2_CK_N_oe <= pad_ddr2_dram2_ck_n_oe
    self.DRAM2_CK_N_invalid <= pad_ddr2_dram2_ck_n_invalid
    ddr2_ddr3_cbu <= pad_ddr2_ddr2_ddr3_cbu
    io_dram2_data_in <= pad_ddr2_io_dram2_data_in
    io_dram2_ecc_in <= pad_ddr2_io_dram2_ecc_in
    self.DRAM2_CS_L_out <= pad_ddr2_dram2_cs_l_out
    self.DRAM2_CS_L_oe <= pad_ddr2_dram2_cs_l_oe
    self.DRAM2_CS_L_invalid <= pad_ddr2_dram2_cs_l_invalid
    pad_ddr2_spare_ddr2_pindata <= lit(2, width: 3)
    ctu_dll2_ctu_ctrl <= pad_ddr2_ddr2_lpf_code
    self.SPARE_DDR3_PAD_out <= pad_ddr3_spare_ddr3_pad_out
    self.SPARE_DDR3_PAD_oe <= pad_ddr3_spare_ddr3_pad_oe
    self.SPARE_DDR3_PAD_invalid <= pad_ddr3_spare_ddr3_pad_invalid
    pad_ddr3_spare_ddr3_paddata <= lit(42, width: 7)
    pad_ddr3_spare_ddr3_pindata <= lit(2, width: 3)
    self.SPARE_DDR3_PIN_out <= pad_ddr3_spare_ddr3_pin_out
    self.SPARE_DDR3_PIN_oe <= pad_ddr3_spare_ddr3_pin_oe
    self.SPARE_DDR3_PIN_invalid <= pad_ddr3_spare_ddr3_pin_invalid
    pad_ddr3_dram_gclk <= cat(dram_gclk_c3_r[7], dram_gclk_c3_r[5])
    self.DRAM3_DQ_out <= pad_ddr3_dram3_dq_out
    self.DRAM3_DQ_oe <= pad_ddr3_dram3_dq_oe
    self.DRAM3_DQ_invalid <= pad_ddr3_dram3_dq_invalid
    self.DRAM3_CB_out <= pad_ddr3_dram3_cb_out
    self.DRAM3_CB_oe <= pad_ddr3_dram3_cb_oe
    self.DRAM3_CB_invalid <= pad_ddr3_dram3_cb_invalid
    self.DRAM3_CK_P_out <= pad_ddr3_dram3_ck_p_out
    self.DRAM3_CK_P_oe <= pad_ddr3_dram3_ck_p_oe
    self.DRAM3_CK_P_invalid <= pad_ddr3_dram3_ck_p_invalid
    self.DRAM3_BA_out <= pad_ddr3_dram3_ba_out
    self.DRAM3_BA_oe <= pad_ddr3_dram3_ba_oe
    self.DRAM3_BA_invalid <= pad_ddr3_dram3_ba_invalid
    pad_ddr3_serial_in <= cat(
      ddr3_sin[143..76], sparc7_spc_scanout0, ser_scan_out_17_17, sparc7_spc_scanout1,
      ser_scan_out_18_18, ddr3_sin[71..52], dram13_dram_so, ser_scan_out_19_19, efc_efc_ctu_scanout,
      ser_scan_out_20_20, ddr3_sin[47..36], scdata3_so, ser_scan_out_21_21, scdata2_so,
      ser_scan_out_22_22, ddr3_sin[31..0]
    )
    pad_ddr3_ddr_si <= par_scan_head_21_21
    self.DRAM3_DQS_out <= pad_ddr3_dram3_dqs_out
    self.DRAM3_DQS_oe <= pad_ddr3_dram3_dqs_oe
    self.DRAM3_DQS_invalid <= pad_ddr3_dram3_dqs_invalid
    self.DRAM3_DQS_delay_src <= pad_ddr3_dram3_dqs_delay_src
    self.DRAM3_ADDR_out <= pad_ddr3_dram3_addr_out
    self.DRAM3_ADDR_oe <= pad_ddr3_dram3_addr_oe
    self.DRAM3_ADDR_invalid <= pad_ddr3_dram3_addr_invalid
    self.DRAM3_CK_N_out <= pad_ddr3_dram3_ck_n_out
    self.DRAM3_CK_N_oe <= pad_ddr3_dram3_ck_n_oe
    self.DRAM3_CK_N_invalid <= pad_ddr3_dram3_ck_n_invalid
    pad_ddr3_afo <= cat(
      ddr3_afo[143..122], afo_rt_data_out[13], ddr3_afo[120..108], afo_rt_data_out[14], ddr3_afo[106],
      afo_rt_data_out[15], ddr3_afo[104..92], afo_rt_data_out[16], ddr3_afo[90], afo_rt_data_out[17],
      ddr3_afo[88..76], afo_rt_data_out[18], ddr3_afo[74], afo_rt_data_out[19], ddr3_afo[72..52],
      afo_rt_data_out[20], ddr3_afo[50], afo_rt_data_out[21], ddr3_afo[48..36], afo_rt_data_out[22],
      ddr3_afo[34], afo_rt_data_out[23], ddr3_afo[32..0]
    )
    io_dram3_data_in <= pad_ddr3_io_dram3_data_in
    io_dram3_ecc_in <= pad_ddr3_io_dram3_ecc_in
    self.DRAM3_CS_L_out <= pad_ddr3_dram3_cs_l_out
    self.DRAM3_CS_L_oe <= pad_ddr3_dram3_cs_l_oe
    self.DRAM3_CS_L_invalid <= pad_ddr3_dram3_cs_l_invalid
    ctu_dll3_ctu_ctrl <= pad_ddr3_ddr3_lpf_code
    pad_jbusr_jbi_io_j_ad <= jbi_io_j_ad[56..0]
    self.J_ADP_out <= pad_jbusr_j_adp_out
    self.J_ADP_oe <= pad_jbusr_j_adp_oe
    self.J_ADP_invalid <= pad_jbusr_j_adp_invalid
    self.J_PACK5_out <= pad_jbusr_j_pack5_out
    self.J_PACK5_oe <= pad_jbusr_j_pack5_oe
    self.J_PACK5_invalid <= pad_jbusr_j_pack5_invalid
    self.J_PACK4_out <= pad_jbusr_j_pack4_out
    self.J_PACK4_oe <= pad_jbusr_j_pack4_oe
    self.J_PACK4_invalid <= pad_jbusr_j_pack4_invalid
    self.J_PACK1_out <= pad_jbusr_j_pack1_out
    self.J_PACK1_oe <= pad_jbusr_j_pack1_oe
    self.J_PACK1_invalid <= pad_jbusr_j_pack1_invalid
    self.J_PACK0_out <= pad_jbusr_j_pack0_out
    self.J_PACK0_oe <= pad_jbusr_j_pack0_oe
    self.J_PACK0_invalid <= pad_jbusr_j_pack0_invalid
    self.J_ADTYPE_out <= pad_jbusr_j_adtype_out
    self.J_ADTYPE_oe <= pad_jbusr_j_adtype_oe
    self.J_ADTYPE_invalid <= pad_jbusr_j_adtype_invalid
    pad_jbusr_serial_in <= cat(
      jbusr_sin[56..39], ser_scan_out_14_14, sparc5_spc_scanout0, jbusr_sin[36..35],
      ser_scan_out_15_15, sparc5_spc_scanout1, jbusr_sin[32..14], ser_scan_out_16_16,
      sctag3_sctag_ctu_scanout, jbusr_sin[11..0]
    )
    pad_jbusr_j_ad_in <= self.J_AD[56..0]
    self.SPARE_JBUSR_PIN_out <= pad_jbusr_spare_jbusr_pin_out
    self.SPARE_JBUSR_PIN_oe <= pad_jbusr_spare_jbusr_pin_oe
    self.SPARE_JBUSR_PIN_invalid <= pad_jbusr_spare_jbusr_pin_invalid
    pad_jbusr_jbus_gclk <= jbus_gclk_c3_r[7]
    pad_jbusr_jbus_grst_l <= lit(1, width: 1)
    pad_jbusr_rst_val_up <= lit(1, width: 1)
    pad_jbusr_jbi_io_j_ad_en <= jbi_io_j_ad_en[1..0]
    pad_jbusr_sel_bypass <= lit(0, width: 1)
    pad_jbusr_rst_val_dn <= lit(1, width: 1)
    pad_jbusr_rst_io_l <= lit(1, width: 1)
    pad_jbusr_spare_jbusr_data <= lit(0, width: 1)
    pad_jbusr_jbi_io_j_par_en <= lit(0, width: 1)
    pad_jbusr_jbi_io_j_par <= lit(0, width: 1)
    pad_jbusr_spare_jbusr_oe <= lit(0, width: 1)
    io_jbi_j_adtype <= pad_jbusr_io_jbi_j_adtype
    io_jbi_j_pack4 <= pad_jbusr_io_jbi_j_pack4
    io_jbi_j_adp <= pad_jbusr_io_jbi_j_adp
    io_jbi_j_pack5 <= pad_jbusr_io_jbi_j_pack5
    jbusr_jbusl_cbu <= pad_jbusr_jbusr_jbusl_cbu
    jbusr_jbusl_cbd <= pad_jbusr_jbusr_jbusl_cbd
    pad_jbusl_jbi_io_j_ad_en_chunk56 <= jbi_io_j_ad_en[3]
    pad_jbusl_jbi_io_config_dtl_chunk0 <= jbi_io_config_dtl[0]
    pad_jbusl_jbus_gclk <= jbus_gclk_c0_r[7]
    pad_jbusl_jbus_grst_l <= lit(1, width: 1)
    pad_jbusl_serial_in <= cat(
      jbusl_sin[70..53], ser_scan_out_12_12, sparc3_spc_scanout0, jbusl_sin[50..49],
      ser_scan_out_13_13, sparc3_spc_scanout1, jbusl_sin[46..0]
    )
    pad_jbusl_j_ad_in <= self.J_AD[127..57]
    pad_jbusl_jbi_io_j_ad <= jbi_io_j_ad[127..57]
    pad_jbusl_jbi_io_j_ad_en <= jbi_io_j_ad_en[3..2]
    pad_jbusl_rst_io_l <= lit(1, width: 1)
    pad_jbusl_rst_val_up <= lit(1, width: 1)
    pad_jbusl_rst_val_dn <= lit(1, width: 1)
    pad_jbusl_sel_bypass <= lit(0, width: 1)
    pad_dbg_jbi_io_j_ad_en_chunk56 <= lit(0, width: 1)
    pad_dbg_jbi_io_config_dtl_chunk0 <= lit(1, width: 1)
    pad_dbg_jbi_io_config_dtl <= lit(0, width: 2)
    pad_dbg_jbus_gclk <= jbus_gclk_c0_r[0]
    pad_dbg_jbus_grst_l <= lit(1, width: 1)
    pad_dbg_serial_in <= cat(dbg_sin[70..2], io_tdi, dram02_dram_so)
    pad_dbg_j_ad_in <= cat(
      self.SPARE_DBG_PAD[23..1], self.DO_BIST, self.SPARE_DBG_PAD[0], self.DBG_CK_P, self.DBG_CK_N,
      self.DBG_DQ
    )
    self.DBG_DQ_out <= pad_dbg_j_ad_out[39..0]
    self.DBG_CK_N_out <= pad_dbg_j_ad_out[42..40]
    self.DBG_CK_P_out <= pad_dbg_j_ad_out[45..43]
    self.DO_BIST_out <= pad_dbg_j_ad_out[47]
    self.DBG_DQ_oe <= pad_dbg_j_ad_oe[39..0]
    self.DBG_CK_N_oe <= pad_dbg_j_ad_oe[42..40]
    self.DBG_CK_P_oe <= pad_dbg_j_ad_oe[45..43]
    self.DO_BIST_oe <= pad_dbg_j_ad_oe[47]
    self.DBG_DQ_invalid <= pad_dbg_j_ad_invalid[39..0]
    self.DBG_CK_N_invalid <= pad_dbg_j_ad_invalid[42..40]
    self.DBG_CK_P_invalid <= pad_dbg_j_ad_invalid[45..43]
    self.DO_BIST_invalid <= pad_dbg_j_ad_invalid[47]
    pad_dbg_jbi_io_j_ad <= cat(dbg_from_core_unused[70..46], iob_io_dbg_ck_p, iob_io_dbg_ck_n, iob_io_dbg_data)
    io_do_bist <= pad_dbg_io_jbi_j_ad[47]
    pad_dbg_jbi_io_j_ad_en <= cat(iob_io_dbg_en, iob_io_dbg_en)
    pad_dbg_rst_io_l <= lit(1, width: 1)
    pad_dbg_rst_val_up <= lit(1, width: 1)
    pad_dbg_rst_val_dn <= lit(1, width: 1)
    pad_dbg_sel_bypass <= lit(0, width: 1)
    self.SPARE_MISC_PAD_out <= pad_misc_spare_misc_pad_out
    self.SPARE_MISC_PAD_oe <= pad_misc_spare_misc_pad_oe
    self.SPARE_MISC_PAD_invalid <= pad_misc_spare_misc_pad_invalid
    pad_misc_spare_misc_pindata <= lit(0, width: 1)
    pad_misc_spare_misc_paddata <= lit(0, width: 3)
    pad_misc_spare_misc_padoe <= lit(0, width: 3)
    pad_misc_jbus_grst_l <= lit(1, width: 1)
    pad_misc_jbus_gclk <= jbus_gclk_c3_r[0]
    pad_misc_spare_misc_pinoe <= lit(1, width: 1)
    sctag0_scbuf0_fbrd_wl_c3_buf <= sctag_scbuf_rptr0_sctag_scbuf_fbrd_wl_c3_buf
    sctag0_scbuf0_fbwr_wen_r2_buf <= sctag_scbuf_rptr0_sctag_scbuf_fbwr_wen_r2_buf
    sctag0_scbuf0_fbwr_wl_r2_buf <= sctag_scbuf_rptr0_sctag_scbuf_fbwr_wl_r2_buf
    sctag0_scbuf0_stdecc_c3_buf <= sctag_scbuf_rptr0_sctag_scbuf_stdecc_c3_buf
    sctag0_scbuf0_ev_dword_r0_buf <= sctag_scbuf_rptr0_sctag_scbuf_ev_dword_r0_buf
    sctag0_scbuf0_wbwr_wen_c6_buf <= sctag_scbuf_rptr0_sctag_scbuf_wbwr_wen_c6_buf
    sctag0_scbuf0_wbwr_wl_c6_buf <= sctag_scbuf_rptr0_sctag_scbuf_wbwr_wl_c6_buf
    sctag0_scbuf0_wbrd_wl_r0_buf <= sctag_scbuf_rptr0_sctag_scbuf_wbrd_wl_r0_buf
    sctag0_scbuf0_rdma_wren_s2_buf <= sctag_scbuf_rptr0_sctag_scbuf_rdma_wren_s2_buf
    sctag0_scbuf0_rdma_wrwl_s2_buf <= sctag_scbuf_rptr0_sctag_scbuf_rdma_wrwl_s2_buf
    sctag0_scbuf0_rdma_rdwl_r0_buf <= sctag_scbuf_rptr0_sctag_scbuf_rdma_rdwl_r0_buf
    sctag0_scbuf0_ctag_c7_buf <= sctag_scbuf_rptr0_sctag_scbuf_ctag_c7_buf
    sctag0_scbuf0_word_c7_buf <= sctag_scbuf_rptr0_sctag_scbuf_word_c7_buf
    sctag1_scbuf1_fbrd_wl_c3_buf <= sctag_scbuf_rptr1_sctag_scbuf_fbrd_wl_c3_buf
    sctag1_scbuf1_fbwr_wen_r2_buf <= sctag_scbuf_rptr1_sctag_scbuf_fbwr_wen_r2_buf
    sctag1_scbuf1_fbwr_wl_r2_buf <= sctag_scbuf_rptr1_sctag_scbuf_fbwr_wl_r2_buf
    sctag1_scbuf1_stdecc_c3_buf <= sctag_scbuf_rptr1_sctag_scbuf_stdecc_c3_buf
    sctag1_scbuf1_ev_dword_r0_buf <= sctag_scbuf_rptr1_sctag_scbuf_ev_dword_r0_buf
    sctag1_scbuf1_wbwr_wen_c6_buf <= sctag_scbuf_rptr1_sctag_scbuf_wbwr_wen_c6_buf
    sctag1_scbuf1_wbwr_wl_c6_buf <= sctag_scbuf_rptr1_sctag_scbuf_wbwr_wl_c6_buf
    sctag1_scbuf1_wbrd_wl_r0_buf <= sctag_scbuf_rptr1_sctag_scbuf_wbrd_wl_r0_buf
    sctag1_scbuf1_rdma_wren_s2_buf <= sctag_scbuf_rptr1_sctag_scbuf_rdma_wren_s2_buf
    sctag1_scbuf1_rdma_wrwl_s2_buf <= sctag_scbuf_rptr1_sctag_scbuf_rdma_wrwl_s2_buf
    sctag1_scbuf1_rdma_rdwl_r0_buf <= sctag_scbuf_rptr1_sctag_scbuf_rdma_rdwl_r0_buf
    sctag1_scbuf1_ctag_c7_buf <= sctag_scbuf_rptr1_sctag_scbuf_ctag_c7_buf
    sctag1_scbuf1_word_c7_buf <= sctag_scbuf_rptr1_sctag_scbuf_word_c7_buf
    sctag2_scbuf2_fbrd_wl_c3_buf <= sctag_scbuf_rptr2_sctag_scbuf_fbrd_wl_c3_buf
    sctag2_scbuf2_fbwr_wen_r2_buf <= sctag_scbuf_rptr2_sctag_scbuf_fbwr_wen_r2_buf
    sctag2_scbuf2_fbwr_wl_r2_buf <= sctag_scbuf_rptr2_sctag_scbuf_fbwr_wl_r2_buf
    sctag2_scbuf2_stdecc_c3_buf <= sctag_scbuf_rptr2_sctag_scbuf_stdecc_c3_buf
    sctag2_scbuf2_ev_dword_r0_buf <= sctag_scbuf_rptr2_sctag_scbuf_ev_dword_r0_buf
    sctag2_scbuf2_wbwr_wen_c6_buf <= sctag_scbuf_rptr2_sctag_scbuf_wbwr_wen_c6_buf
    sctag2_scbuf2_wbwr_wl_c6_buf <= sctag_scbuf_rptr2_sctag_scbuf_wbwr_wl_c6_buf
    sctag2_scbuf2_wbrd_wl_r0_buf <= sctag_scbuf_rptr2_sctag_scbuf_wbrd_wl_r0_buf
    sctag2_scbuf2_rdma_wren_s2_buf <= sctag_scbuf_rptr2_sctag_scbuf_rdma_wren_s2_buf
    sctag2_scbuf2_rdma_wrwl_s2_buf <= sctag_scbuf_rptr2_sctag_scbuf_rdma_wrwl_s2_buf
    sctag2_scbuf2_rdma_rdwl_r0_buf <= sctag_scbuf_rptr2_sctag_scbuf_rdma_rdwl_r0_buf
    sctag2_scbuf2_ctag_c7_buf <= sctag_scbuf_rptr2_sctag_scbuf_ctag_c7_buf
    sctag2_scbuf2_word_c7_buf <= sctag_scbuf_rptr2_sctag_scbuf_word_c7_buf
    sctag3_scbuf3_fbrd_wl_c3_buf <= sctag_scbuf_rptr3_sctag_scbuf_fbrd_wl_c3_buf
    sctag3_scbuf3_fbwr_wen_r2_buf <= sctag_scbuf_rptr3_sctag_scbuf_fbwr_wen_r2_buf
    sctag3_scbuf3_fbwr_wl_r2_buf <= sctag_scbuf_rptr3_sctag_scbuf_fbwr_wl_r2_buf
    sctag3_scbuf3_stdecc_c3_buf <= sctag_scbuf_rptr3_sctag_scbuf_stdecc_c3_buf
    sctag3_scbuf3_ev_dword_r0_buf <= sctag_scbuf_rptr3_sctag_scbuf_ev_dword_r0_buf
    sctag3_scbuf3_wbwr_wen_c6_buf <= sctag_scbuf_rptr3_sctag_scbuf_wbwr_wen_c6_buf
    sctag3_scbuf3_wbwr_wl_c6_buf <= sctag_scbuf_rptr3_sctag_scbuf_wbwr_wl_c6_buf
    sctag3_scbuf3_wbrd_wl_r0_buf <= sctag_scbuf_rptr3_sctag_scbuf_wbrd_wl_r0_buf
    sctag3_scbuf3_rdma_wren_s2_buf <= sctag_scbuf_rptr3_sctag_scbuf_rdma_wren_s2_buf
    sctag3_scbuf3_rdma_wrwl_s2_buf <= sctag_scbuf_rptr3_sctag_scbuf_rdma_wrwl_s2_buf
    sctag3_scbuf3_rdma_rdwl_r0_buf <= sctag_scbuf_rptr3_sctag_scbuf_rdma_rdwl_r0_buf
    sctag3_scbuf3_ctag_c7_buf <= sctag_scbuf_rptr3_sctag_scbuf_ctag_c7_buf
    sctag3_scbuf3_word_c7_buf <= sctag_scbuf_rptr3_sctag_scbuf_word_c7_buf
    dram02_scbuf0_data_r2_d1 <= ff_dram_sc_bank0_dram_scbuf_data_r2_d1
    dram02_scbuf0_ecc_r2_d1 <= ff_dram_sc_bank0_dram_scbuf_ecc_r2_d1
    scbuf0_dram02_wr_data_r5_d1 <= ff_dram_sc_bank0_scbuf_dram_wr_data_r5_d1
    sctag0_dram02_rd_req_id_d1 <= ff_dram_sc_bank0_sctag_dram_rd_req_id_d1
    sctag0_dram02_addr_d1 <= ff_dram_sc_bank0_sctag_dram_addr_d1
    dram02_sctag0_chunk_id_r0_d1 <= ff_dram_sc_bank0_dram_sctag_chunk_id_r0_d1
    dram02_sctag0_rd_req_id_r0_d1 <= ff_dram_sc_bank0_dram_sctag_rd_req_id_r0_d1
    dram02_scbuf2_data_r2_d1 <= ff_dram_sc_bank2_dram_scbuf_data_r2_d1
    dram02_scbuf2_ecc_r2_d1 <= ff_dram_sc_bank2_dram_scbuf_ecc_r2_d1
    scbuf2_dram02_wr_data_r5_d1 <= ff_dram_sc_bank2_scbuf_dram_wr_data_r5_d1
    sctag2_dram02_rd_req_id_d1 <= ff_dram_sc_bank2_sctag_dram_rd_req_id_d1
    sctag2_dram02_addr_d1 <= ff_dram_sc_bank2_sctag_dram_addr_d1
    dram02_sctag2_chunk_id_r0_d1 <= ff_dram_sc_bank2_dram_sctag_chunk_id_r0_d1
    dram02_sctag2_rd_req_id_r0_d1 <= ff_dram_sc_bank2_dram_sctag_rd_req_id_r0_d1
    dram13_scbuf1_data_r2_d1 <= ff_dram_sc_bank1_dram_scbuf_data_r2_d1
    dram13_scbuf1_ecc_r2_d1 <= ff_dram_sc_bank1_dram_scbuf_ecc_r2_d1
    scbuf1_dram13_wr_data_r5_d1 <= ff_dram_sc_bank1_scbuf_dram_wr_data_r5_d1
    sctag1_dram13_rd_req_id_d1 <= ff_dram_sc_bank1_sctag_dram_rd_req_id_d1
    sctag1_dram13_addr_d1 <= ff_dram_sc_bank1_sctag_dram_addr_d1
    dram13_sctag1_chunk_id_r0_d1 <= ff_dram_sc_bank1_dram_sctag_chunk_id_r0_d1
    dram13_sctag1_rd_req_id_r0_d1 <= ff_dram_sc_bank1_dram_sctag_rd_req_id_r0_d1
    dram13_scbuf3_data_r2_d1 <= ff_dram_sc_bank3_dram_scbuf_data_r2_d1
    dram13_scbuf3_ecc_r2_d1 <= ff_dram_sc_bank3_dram_scbuf_ecc_r2_d1
    scbuf3_dram13_wr_data_r5_d1 <= ff_dram_sc_bank3_scbuf_dram_wr_data_r5_d1
    sctag3_dram13_rd_req_id_d1 <= ff_dram_sc_bank3_sctag_dram_rd_req_id_d1
    sctag3_dram13_addr_d1 <= ff_dram_sc_bank3_sctag_dram_addr_d1
    dram13_sctag3_chunk_id_r0_d1 <= ff_dram_sc_bank3_dram_sctag_chunk_id_r0_d1
    dram13_sctag3_rd_req_id_r0_d1 <= ff_dram_sc_bank3_dram_sctag_rd_req_id_r0_d1
    dram02_scbuf0_data_r2_buf1 <= dram_sc_0_rep1_dram_scbuf_data_r2_buf
    dram02_scbuf0_ecc_r2_buf1 <= dram_sc_0_rep1_dram_scbuf_ecc_r2_buf
    scbuf0_dram02_wr_data_r5_buf3 <= dram_sc_0_rep1_scbuf_dram_wr_data_r5_buf
    sctag0_dram02_rd_req_id_buf3 <= dram_sc_0_rep1_sctag_dram_rd_req_id_buf
    sctag0_dram02_addr_buf3 <= dram_sc_0_rep1_sctag_dram_addr_buf
    dram02_sctag0_chunk_id_r0_buf1 <= dram_sc_0_rep1_dram_sctag_chunk_id_r0_buf
    dram02_sctag0_rd_req_id_r0_buf1 <= dram_sc_0_rep1_dram_sctag_rd_req_id_r0_buf
    dram13_scbuf1_data_r2_buf1 <= dram_sc_1_rep1_dram_scbuf_data_r2_buf
    dram13_scbuf1_ecc_r2_buf1 <= dram_sc_1_rep1_dram_scbuf_ecc_r2_buf
    scbuf1_dram13_wr_data_r5_buf3 <= dram_sc_1_rep1_scbuf_dram_wr_data_r5_buf
    sctag1_dram13_rd_req_id_buf3 <= dram_sc_1_rep1_sctag_dram_rd_req_id_buf
    sctag1_dram13_addr_buf3 <= dram_sc_1_rep1_sctag_dram_addr_buf
    dram13_sctag1_chunk_id_r0_buf1 <= dram_sc_1_rep1_dram_sctag_chunk_id_r0_buf
    dram13_sctag1_rd_req_id_r0_buf1 <= dram_sc_1_rep1_dram_sctag_rd_req_id_r0_buf
    dram02_scbuf2_data_r2_buf1 <= dram_sc_2_rep1_dram_scbuf_data_r2_buf
    dram02_scbuf2_ecc_r2_buf1 <= dram_sc_2_rep1_dram_scbuf_ecc_r2_buf
    scbuf2_dram02_wr_data_r5_buf3 <= dram_sc_2_rep1_scbuf_dram_wr_data_r5_buf
    sctag2_dram02_rd_req_id_buf3 <= dram_sc_2_rep1_sctag_dram_rd_req_id_buf
    sctag2_dram02_addr_buf3 <= dram_sc_2_rep1_sctag_dram_addr_buf
    dram02_sctag2_chunk_id_r0_buf1 <= dram_sc_2_rep1_dram_sctag_chunk_id_r0_buf
    dram02_sctag2_rd_req_id_r0_buf1 <= dram_sc_2_rep1_dram_sctag_rd_req_id_r0_buf
    dram13_scbuf3_data_r2_buf1 <= dram_sc_3_rep1_dram_scbuf_data_r2_buf
    dram13_scbuf3_ecc_r2_buf1 <= dram_sc_3_rep1_dram_scbuf_ecc_r2_buf
    scbuf3_dram13_wr_data_r5_buf3 <= dram_sc_3_rep1_scbuf_dram_wr_data_r5_buf
    sctag3_dram13_rd_req_id_buf3 <= dram_sc_3_rep1_sctag_dram_rd_req_id_buf
    sctag3_dram13_addr_buf3 <= dram_sc_3_rep1_sctag_dram_addr_buf
    dram13_sctag3_chunk_id_r0_buf1 <= dram_sc_3_rep1_dram_sctag_chunk_id_r0_buf
    dram13_sctag3_rd_req_id_r0_buf1 <= dram_sc_3_rep1_dram_sctag_rd_req_id_r0_buf
    dram02_scbuf0_data_r2_buf2 <= dram_sc_0_rep2_dram_scbuf_data_r2_buf
    dram02_scbuf0_ecc_r2_buf2 <= dram_sc_0_rep2_dram_scbuf_ecc_r2_buf
    scbuf0_dram02_wr_data_r5_buf2 <= dram_sc_0_rep2_scbuf_dram_wr_data_r5_buf
    sctag0_dram02_rd_req_id_buf2 <= dram_sc_0_rep2_sctag_dram_rd_req_id_buf
    sctag0_dram02_addr_buf2 <= dram_sc_0_rep2_sctag_dram_addr_buf
    dram02_sctag0_chunk_id_r0_buf2 <= dram_sc_0_rep2_dram_sctag_chunk_id_r0_buf
    dram02_sctag0_rd_req_id_r0_buf2 <= dram_sc_0_rep2_dram_sctag_rd_req_id_r0_buf
    dram13_scbuf1_data_r2_buf2 <= dram_sc_1_rep2_dram_scbuf_data_r2_buf
    dram13_scbuf1_ecc_r2_buf2 <= dram_sc_1_rep2_dram_scbuf_ecc_r2_buf
    scbuf1_dram13_wr_data_r5_buf2 <= dram_sc_1_rep2_scbuf_dram_wr_data_r5_buf
    sctag1_dram13_rd_req_id_buf2 <= dram_sc_1_rep2_sctag_dram_rd_req_id_buf
    sctag1_dram13_addr_buf2 <= dram_sc_1_rep2_sctag_dram_addr_buf
    dram13_sctag1_chunk_id_r0_buf2 <= dram_sc_1_rep2_dram_sctag_chunk_id_r0_buf
    dram13_sctag1_rd_req_id_r0_buf2 <= dram_sc_1_rep2_dram_sctag_rd_req_id_r0_buf
    dram02_scbuf2_data_r2_buf2 <= dram_sc_2_rep2_dram_scbuf_data_r2_buf
    dram02_scbuf2_ecc_r2_buf2 <= dram_sc_2_rep2_dram_scbuf_ecc_r2_buf
    scbuf2_dram02_wr_data_r5_buf2 <= dram_sc_2_rep2_scbuf_dram_wr_data_r5_buf
    sctag2_dram02_rd_req_id_buf2 <= dram_sc_2_rep2_sctag_dram_rd_req_id_buf
    sctag2_dram02_addr_buf2 <= dram_sc_2_rep2_sctag_dram_addr_buf
    dram02_sctag2_chunk_id_r0_buf2 <= dram_sc_2_rep2_dram_sctag_chunk_id_r0_buf
    dram02_sctag2_rd_req_id_r0_buf2 <= dram_sc_2_rep2_dram_sctag_rd_req_id_r0_buf
    dram13_scbuf3_data_r2_buf2 <= dram_sc_3_rep2_dram_scbuf_data_r2_buf
    dram13_scbuf3_ecc_r2_buf2 <= dram_sc_3_rep2_dram_scbuf_ecc_r2_buf
    scbuf3_dram13_wr_data_r5_buf2 <= dram_sc_3_rep2_scbuf_dram_wr_data_r5_buf
    sctag3_dram13_rd_req_id_buf2 <= dram_sc_3_rep2_sctag_dram_rd_req_id_buf
    sctag3_dram13_addr_buf2 <= dram_sc_3_rep2_sctag_dram_addr_buf
    dram13_sctag3_chunk_id_r0_buf2 <= dram_sc_3_rep2_dram_sctag_chunk_id_r0_buf
    dram13_sctag3_rd_req_id_r0_buf2 <= dram_sc_3_rep2_dram_sctag_rd_req_id_r0_buf
    dram02_scbuf0_data_r2_buf3 <= dram_sc_0_rep3_dram_scbuf_data_r2_buf
    dram02_scbuf0_ecc_r2_buf3 <= dram_sc_0_rep3_dram_scbuf_ecc_r2_buf
    scbuf0_dram02_wr_data_r5_buf1 <= dram_sc_0_rep3_scbuf_dram_wr_data_r5_buf
    dram_sc_0_rep3_sctag_dram_rd_req <= lit(0, width: 1)
    dram_sc_0_rep3_sctag_dram_rd_dummy_req <= lit(0, width: 1)
    dram_sc_0_rep3_sctag_dram_rd_req_id <= lit(0, width: 3)
    dram_sc_0_rep3_sctag_dram_addr <= lit(0, width: 35)
    dram_sc_0_rep3_sctag_dram_wr_req <= lit(0, width: 1)
    dram_sc_0_rep3_dram_sctag_rd_ack <= lit(0, width: 1)
    dram_sc_0_rep3_dram_sctag_wr_ack <= lit(0, width: 1)
    dram_sc_0_rep3_dram_sctag_chunk_id_r0 <= lit(0, width: 2)
    dram_sc_0_rep3_dram_sctag_data_vld_r0 <= lit(0, width: 1)
    dram_sc_0_rep3_dram_sctag_rd_req_id_r0 <= lit(0, width: 3)
    dram_sc_0_rep3_dram_sctag_secc_err_r2 <= lit(0, width: 1)
    dram_sc_0_rep3_dram_sctag_mecc_err_r2 <= lit(0, width: 1)
    dram_sc_0_rep3_dram_sctag_scb_mecc_err <= lit(0, width: 1)
    dram_sc_0_rep3_dram_sctag_scb_secc_err <= lit(0, width: 1)
    dram13_scbuf1_data_r2_buf3 <= dram_sc_1_rep3_dram_scbuf_data_r2_buf
    dram13_scbuf1_ecc_r2_buf3 <= dram_sc_1_rep3_dram_scbuf_ecc_r2_buf
    scbuf1_dram13_wr_data_r5_buf1 <= dram_sc_1_rep3_scbuf_dram_wr_data_r5_buf
    dram_sc_1_rep3_sctag_dram_rd_req <= lit(0, width: 1)
    dram_sc_1_rep3_sctag_dram_rd_dummy_req <= lit(0, width: 1)
    dram_sc_1_rep3_sctag_dram_rd_req_id <= lit(0, width: 3)
    dram_sc_1_rep3_sctag_dram_addr <= lit(0, width: 35)
    dram_sc_1_rep3_sctag_dram_wr_req <= lit(0, width: 1)
    dram_sc_1_rep3_dram_sctag_rd_ack <= lit(0, width: 1)
    dram_sc_1_rep3_dram_sctag_wr_ack <= lit(0, width: 1)
    dram_sc_1_rep3_dram_sctag_chunk_id_r0 <= lit(0, width: 2)
    dram_sc_1_rep3_dram_sctag_data_vld_r0 <= lit(0, width: 1)
    dram_sc_1_rep3_dram_sctag_rd_req_id_r0 <= lit(0, width: 3)
    dram_sc_1_rep3_dram_sctag_secc_err_r2 <= lit(0, width: 1)
    dram_sc_1_rep3_dram_sctag_mecc_err_r2 <= lit(0, width: 1)
    dram_sc_1_rep3_dram_sctag_scb_mecc_err <= lit(0, width: 1)
    dram_sc_1_rep3_dram_sctag_scb_secc_err <= lit(0, width: 1)
    dram02_scbuf2_data_r2_buf3 <= dram_sc_2_rep3_dram_scbuf_data_r2_buf
    dram02_scbuf2_ecc_r2_buf3 <= dram_sc_2_rep3_dram_scbuf_ecc_r2_buf
    scbuf2_dram02_wr_data_r5_buf1 <= dram_sc_2_rep3_scbuf_dram_wr_data_r5_buf
    dram_sc_2_rep3_sctag_dram_rd_req <= lit(0, width: 1)
    dram_sc_2_rep3_sctag_dram_rd_dummy_req <= lit(0, width: 1)
    dram_sc_2_rep3_sctag_dram_rd_req_id <= lit(0, width: 3)
    dram_sc_2_rep3_sctag_dram_addr <= lit(0, width: 35)
    dram_sc_2_rep3_sctag_dram_wr_req <= lit(0, width: 1)
    dram_sc_2_rep3_dram_sctag_rd_ack <= lit(0, width: 1)
    dram_sc_2_rep3_dram_sctag_wr_ack <= lit(0, width: 1)
    dram_sc_2_rep3_dram_sctag_chunk_id_r0 <= lit(0, width: 2)
    dram_sc_2_rep3_dram_sctag_data_vld_r0 <= lit(0, width: 1)
    dram_sc_2_rep3_dram_sctag_rd_req_id_r0 <= lit(0, width: 3)
    dram_sc_2_rep3_dram_sctag_secc_err_r2 <= lit(0, width: 1)
    dram_sc_2_rep3_dram_sctag_mecc_err_r2 <= lit(0, width: 1)
    dram_sc_2_rep3_dram_sctag_scb_mecc_err <= lit(0, width: 1)
    dram_sc_2_rep3_dram_sctag_scb_secc_err <= lit(0, width: 1)
    dram13_scbuf3_data_r2_buf3 <= dram_sc_3_rep3_dram_scbuf_data_r2_buf
    dram13_scbuf3_ecc_r2_buf3 <= dram_sc_3_rep3_dram_scbuf_ecc_r2_buf
    scbuf3_dram13_wr_data_r5_buf1 <= dram_sc_3_rep3_scbuf_dram_wr_data_r5_buf
    dram_sc_3_rep3_sctag_dram_rd_req <= lit(0, width: 1)
    dram_sc_3_rep3_sctag_dram_rd_dummy_req <= lit(0, width: 1)
    dram_sc_3_rep3_sctag_dram_rd_req_id <= lit(0, width: 3)
    dram_sc_3_rep3_sctag_dram_addr <= lit(0, width: 35)
    dram_sc_3_rep3_sctag_dram_wr_req <= lit(0, width: 1)
    dram_sc_3_rep3_dram_sctag_rd_ack <= lit(0, width: 1)
    dram_sc_3_rep3_dram_sctag_wr_ack <= lit(0, width: 1)
    dram_sc_3_rep3_dram_sctag_chunk_id_r0 <= lit(0, width: 2)
    dram_sc_3_rep3_dram_sctag_data_vld_r0 <= lit(0, width: 1)
    dram_sc_3_rep3_dram_sctag_rd_req_id_r0 <= lit(0, width: 3)
    dram_sc_3_rep3_dram_sctag_secc_err_r2 <= lit(0, width: 1)
    dram_sc_3_rep3_dram_sctag_mecc_err_r2 <= lit(0, width: 1)
    dram_sc_3_rep3_dram_sctag_scb_mecc_err <= lit(0, width: 1)
    dram_sc_3_rep3_dram_sctag_scb_secc_err <= lit(0, width: 1)
    jbi_sctag0_req_d1 <= ff_jbi_sc0_1_jbi_sctag_req_d1
    scbuf0_jbi_data_d2 <= ff_jbi_sc0_1_scbuf_jbi_data_d1
    jbi_scbuf0_ecc_d1 <= ff_jbi_sc0_1_jbi_scbuf_ecc_d1
    jbi_sctag1_req_d1 <= ff_jbi_sc1_1_jbi_sctag_req_d1
    scbuf1_jbi_data_d2 <= ff_jbi_sc1_1_scbuf_jbi_data_d1
    jbi_scbuf1_ecc_d1 <= ff_jbi_sc1_1_jbi_scbuf_ecc_d1
    jbi_sctag2_req_d1 <= ff_jbi_sc2_1_jbi_sctag_req_d1
    scbuf2_jbi_data_d2 <= ff_jbi_sc2_1_scbuf_jbi_data_d1
    jbi_scbuf2_ecc_d1 <= ff_jbi_sc2_1_jbi_scbuf_ecc_d1
    jbi_sctag3_req_d1 <= ff_jbi_sc3_1_jbi_sctag_req_d1
    scbuf3_jbi_data_d2 <= ff_jbi_sc3_1_scbuf_jbi_data_d1
    jbi_scbuf3_ecc_d1 <= ff_jbi_sc3_1_jbi_scbuf_ecc_d1
    jbi_sctag0_req_d1_buf1 <= rep_jbi_sc0_1_jbi_sctag_req_buf
    scbuf0_jbi_data_d1_buf1 <= rep_jbi_sc0_1_scbuf_jbi_data_buf
    jbi_scbuf0_ecc_d1_buf1 <= rep_jbi_sc0_1_jbi_scbuf_ecc_buf
    jbi_sctag1_req_d1_buf1 <= rep_jbi_sc1_1_jbi_sctag_req_buf
    scbuf1_jbi_data_d1_buf1 <= rep_jbi_sc1_1_scbuf_jbi_data_buf
    jbi_scbuf1_ecc_d1_buf1 <= rep_jbi_sc1_1_jbi_scbuf_ecc_buf
    jbi_sctag2_req_d1_buf1 <= rep_jbi_sc2_1_jbi_sctag_req_buf
    scbuf2_jbi_data_d1_buf1 <= rep_jbi_sc2_1_scbuf_jbi_data_buf
    jbi_scbuf2_ecc_d1_buf1 <= rep_jbi_sc2_1_jbi_scbuf_ecc_buf
    jbi_sctag3_req_d1_buf1 <= rep_jbi_sc3_1_jbi_sctag_req_buf
    scbuf3_jbi_data_d1_buf1 <= rep_jbi_sc3_1_scbuf_jbi_data_buf
    jbi_scbuf3_ecc_d1_buf1 <= rep_jbi_sc3_1_jbi_scbuf_ecc_buf
    jbi_sctag0_req_d2 <= ff_jbi_sc0_2_jbi_sctag_req_d1
    scbuf0_jbi_data_d1 <= ff_jbi_sc0_2_scbuf_jbi_data_d1
    jbi_scbuf0_ecc_d2 <= ff_jbi_sc0_2_jbi_scbuf_ecc_d1
    jbi_sctag1_req_d2 <= ff_jbi_sc1_2_jbi_sctag_req_d1
    scbuf1_jbi_data_d1 <= ff_jbi_sc1_2_scbuf_jbi_data_d1
    jbi_scbuf1_ecc_d2 <= ff_jbi_sc1_2_jbi_scbuf_ecc_d1
    jbi_sctag2_req_d2 <= ff_jbi_sc2_2_jbi_sctag_req_d1
    scbuf2_jbi_data_d1 <= ff_jbi_sc2_2_scbuf_jbi_data_d1
    jbi_scbuf2_ecc_d2 <= ff_jbi_sc2_2_jbi_scbuf_ecc_d1
    jbi_sctag3_req_d2 <= ff_jbi_sc3_2_jbi_sctag_req_d1
    scbuf3_jbi_data_d1 <= ff_jbi_sc3_2_scbuf_jbi_data_d1
    jbi_scbuf3_ecc_d2 <= ff_jbi_sc3_2_jbi_scbuf_ecc_d1
    jbi_sctag0_req_d2_buf1 <= rep_jbi_sc0_2_jbi_sctag_req_buf
    scbuf0_jbi_data_buf1 <= rep_jbi_sc0_2_scbuf_jbi_data_buf
    jbi_scbuf0_ecc_d2_buf1 <= rep_jbi_sc0_2_jbi_scbuf_ecc_buf
    rep_jbi_sc0_2_jbi_sctag_req_vld <= lit(0, width: 1)
    rep_jbi_sc0_2_sctag_jbi_iq_dequeue <= lit(0, width: 1)
    rep_jbi_sc0_2_sctag_jbi_wib_dequeue <= lit(0, width: 1)
    rep_jbi_sc0_2_sctag_jbi_por_req <= lit(0, width: 1)
    jbi_sctag1_req_d2_buf1 <= rep_jbi_sc1_2_jbi_sctag_req_buf
    scbuf1_jbi_data_buf1 <= rep_jbi_sc1_2_scbuf_jbi_data_buf
    jbi_scbuf1_ecc_d2_buf1 <= rep_jbi_sc1_2_jbi_scbuf_ecc_buf
    rep_jbi_sc1_2_jbi_sctag_req_vld <= lit(0, width: 1)
    rep_jbi_sc1_2_sctag_jbi_iq_dequeue <= lit(0, width: 1)
    rep_jbi_sc1_2_sctag_jbi_wib_dequeue <= lit(0, width: 1)
    rep_jbi_sc1_2_sctag_jbi_por_req <= lit(0, width: 1)
    jbi_sctag2_req_d2_buf1 <= rep_jbi_sc2_2_jbi_sctag_req_buf
    scbuf2_jbi_data_buf1 <= rep_jbi_sc2_2_scbuf_jbi_data_buf
    jbi_scbuf2_ecc_d2_buf1 <= rep_jbi_sc2_2_jbi_scbuf_ecc_buf
    rep_jbi_sc2_2_jbi_sctag_req_vld <= lit(0, width: 1)
    rep_jbi_sc2_2_sctag_jbi_iq_dequeue <= lit(0, width: 1)
    rep_jbi_sc2_2_sctag_jbi_wib_dequeue <= lit(0, width: 1)
    rep_jbi_sc2_2_sctag_jbi_por_req <= lit(0, width: 1)
    jbi_sctag3_req_d2_buf1 <= rep_jbi_sc3_2_jbi_sctag_req_buf
    scbuf3_jbi_data_buf1 <= rep_jbi_sc3_2_scbuf_jbi_data_buf
    jbi_scbuf3_ecc_d2_buf1 <= rep_jbi_sc3_2_jbi_scbuf_ecc_buf
    rep_jbi_sc3_2_jbi_sctag_req_vld <= lit(0, width: 1)
    rep_jbi_sc3_2_sctag_jbi_iq_dequeue <= lit(0, width: 1)
    rep_jbi_sc3_2_sctag_jbi_wib_dequeue <= lit(0, width: 1)
    rep_jbi_sc3_2_sctag_jbi_por_req <= lit(0, width: 1)
    l2_dbgbus_01 <= sc_0_1_dbg_rptr_l2_dbgbus_out
    l2_dbgbus_23 <= sc_2_3_dbg_rptr_l2_dbgbus_out
    spc0_pcx_data_pa_buf <= buf_pcx_0_spc_pcx_data_pa
    spc0_pcx_req_pq_buf <= buf_pcx_0_spc_pcx_req_pq
    pcx_spc0_grant_px_buf1 <= buf_pcx_0_pcx_spc_grant_px_buf
    spc1_pcx_data_pa_buf <= buf_pcx_1_spc_pcx_data_pa
    spc1_pcx_req_pq_buf <= buf_pcx_1_spc_pcx_req_pq
    pcx_spc1_grant_px_buf1 <= buf_pcx_1_pcx_spc_grant_px_buf
    spc2_pcx_data_pa_buf <= buf_pcx_2_spc_pcx_data_pa
    spc2_pcx_req_pq_buf <= buf_pcx_2_spc_pcx_req_pq
    pcx_spc2_grant_px_buf1 <= buf_pcx_2_pcx_spc_grant_px_buf
    spc3_pcx_data_pa_buf <= buf_pcx_3_spc_pcx_data_pa
    spc3_pcx_req_pq_buf <= buf_pcx_3_spc_pcx_req_pq
    pcx_spc3_grant_px_buf1 <= buf_pcx_3_pcx_spc_grant_px_buf
    spc4_pcx_data_pa_buf <= buf_pcx_4_spc_pcx_data_pa
    spc4_pcx_req_pq_buf <= buf_pcx_4_spc_pcx_req_pq
    pcx_spc4_grant_px_buf1 <= buf_pcx_4_pcx_spc_grant_px_buf
    spc5_pcx_data_pa_buf <= buf_pcx_5_spc_pcx_data_pa
    spc5_pcx_req_pq_buf <= buf_pcx_5_spc_pcx_req_pq
    pcx_spc5_grant_px_buf1 <= buf_pcx_5_pcx_spc_grant_px_buf
    spc6_pcx_data_pa_buf <= buf_pcx_6_spc_pcx_data_pa
    spc6_pcx_req_pq_buf <= buf_pcx_6_spc_pcx_req_pq
    pcx_spc6_grant_px_buf1 <= buf_pcx_6_pcx_spc_grant_px_buf
    spc7_pcx_data_pa_buf <= buf_pcx_7_spc_pcx_data_pa
    spc7_pcx_req_pq_buf <= buf_pcx_7_spc_pcx_req_pq
    pcx_spc7_grant_px_buf1 <= buf_pcx_7_pcx_spc_grant_px_buf
    spc0_pcx_req_pq_buf1 <= ccx_spc_rpt0_spc_pcx_req_pq_buf
    spc0_pcx_data_pa_buf1 <= ccx_spc_rpt0_spc_pcx_data_pa_buf
    pcx_spc0_grant_px_buf <= ccx_spc_rpt0_pcx_spc_grant_px_buf
    cpx_spc0_data_cx2_buf1 <= ccx_spc_rpt0_cpx_spc_data_cx2_buf
    spc1_pcx_req_pq_buf1 <= ccx_spc_rpt1_spc_pcx_req_pq_buf
    spc1_pcx_data_pa_buf1 <= ccx_spc_rpt1_spc_pcx_data_pa_buf
    pcx_spc1_grant_px_buf <= ccx_spc_rpt1_pcx_spc_grant_px_buf
    cpx_spc1_data_cx2_buf1 <= ccx_spc_rpt1_cpx_spc_data_cx2_buf
    spc2_pcx_req_pq_buf1 <= ccx_spc_rpt2_spc_pcx_req_pq_buf
    spc2_pcx_data_pa_buf1 <= ccx_spc_rpt2_spc_pcx_data_pa_buf
    pcx_spc2_grant_px_buf <= ccx_spc_rpt2_pcx_spc_grant_px_buf
    cpx_spc2_data_cx2_buf1 <= ccx_spc_rpt2_cpx_spc_data_cx2_buf
    spc3_pcx_req_pq_buf1 <= ccx_spc_rpt3_spc_pcx_req_pq_buf
    spc3_pcx_data_pa_buf1 <= ccx_spc_rpt3_spc_pcx_data_pa_buf
    pcx_spc3_grant_px_buf <= ccx_spc_rpt3_pcx_spc_grant_px_buf
    cpx_spc3_data_cx2_buf1 <= ccx_spc_rpt3_cpx_spc_data_cx2_buf
    spc4_pcx_req_pq_buf1 <= ccx_spc_rpt4_spc_pcx_req_pq_buf
    spc4_pcx_data_pa_buf1 <= ccx_spc_rpt4_spc_pcx_data_pa_buf
    pcx_spc4_grant_px_buf <= ccx_spc_rpt4_pcx_spc_grant_px_buf
    cpx_spc4_data_cx2_buf1 <= ccx_spc_rpt4_cpx_spc_data_cx2_buf
    spc5_pcx_req_pq_buf1 <= ccx_spc_rpt5_spc_pcx_req_pq_buf
    spc5_pcx_data_pa_buf1 <= ccx_spc_rpt5_spc_pcx_data_pa_buf
    pcx_spc5_grant_px_buf <= ccx_spc_rpt5_pcx_spc_grant_px_buf
    cpx_spc5_data_cx2_buf1 <= ccx_spc_rpt5_cpx_spc_data_cx2_buf
    spc6_pcx_req_pq_buf1 <= ccx_spc_rpt6_spc_pcx_req_pq_buf
    spc6_pcx_data_pa_buf1 <= ccx_spc_rpt6_spc_pcx_data_pa_buf
    pcx_spc6_grant_px_buf <= ccx_spc_rpt6_pcx_spc_grant_px_buf
    cpx_spc6_data_cx2_buf1 <= ccx_spc_rpt6_cpx_spc_data_cx2_buf
    spc7_pcx_req_pq_buf1 <= ccx_spc_rpt7_spc_pcx_req_pq_buf
    spc7_pcx_data_pa_buf1 <= ccx_spc_rpt7_spc_pcx_data_pa_buf
    pcx_spc7_grant_px_buf <= ccx_spc_rpt7_pcx_spc_grant_px_buf
    cpx_spc7_data_cx2_buf1 <= ccx_spc_rpt7_cpx_spc_data_cx2_buf
    io_dram0_ecc_in_buf0 <= dram0_ddr0_rptr0_io_dram_ecc_in_buf
    io_dram0_data_in_buf0 <= dram0_ddr0_rptr0_io_dram_data_in_buf
    dram0_io_addr_buf0 <= dram0_ddr0_rptr0_dram_io_addr_buf
    dram0_io_bank_buf0 <= dram0_ddr0_rptr0_dram_io_bank_buf
    dram0_io_cs_l_buf0 <= dram0_ddr0_rptr0_dram_io_cs_l_buf
    dram0_io_data_out_buf0 <= dram0_ddr0_rptr0_dram_io_data_out_buf
    dram0_io_ptr_clk_inv_buf0 <= dram0_ddr0_rptr0_dram_io_ptr_clk_inv_buf
    io_dram0_ecc_in_buf1 <= dram0_ddr0_rptr1_io_dram_ecc_in_buf
    io_dram0_data_in_buf1 <= dram0_ddr0_rptr1_io_dram_data_in_buf
    dram0_io_addr_buf1 <= dram0_ddr0_rptr1_dram_io_addr_buf
    dram0_io_bank_buf1 <= dram0_ddr0_rptr1_dram_io_bank_buf
    dram0_io_cs_l_buf1 <= dram0_ddr0_rptr1_dram_io_cs_l_buf
    dram0_io_data_out_buf1 <= dram0_ddr0_rptr1_dram_io_data_out_buf
    dram0_io_ptr_clk_inv_buf1 <= dram0_ddr0_rptr1_dram_io_ptr_clk_inv_buf
    io_dram0_ecc_in_buf2 <= dram0_ddr0_rptr2_io_dram_ecc_in_buf
    io_dram0_data_in_buf2 <= dram0_ddr0_rptr2_io_dram_data_in_buf
    dram0_io_addr_buf2 <= dram0_ddr0_rptr2_dram_io_addr_buf
    dram0_io_bank_buf2 <= dram0_ddr0_rptr2_dram_io_bank_buf
    dram0_io_cs_l_buf2 <= dram0_ddr0_rptr2_dram_io_cs_l_buf
    dram0_io_data_out_buf2 <= dram0_ddr0_rptr2_dram_io_data_out_buf
    dram0_io_ptr_clk_inv_buf2 <= dram0_ddr0_rptr2_dram_io_ptr_clk_inv_buf
    io_dram1_ecc_in_buf0 <= dram1_ddr1_rptr0_io_dram_ecc_in_buf
    io_dram1_data_in_buf0 <= dram1_ddr1_rptr0_io_dram_data_in_buf
    dram1_io_addr_buf0 <= dram1_ddr1_rptr0_dram_io_addr_buf
    dram1_io_bank_buf0 <= dram1_ddr1_rptr0_dram_io_bank_buf
    dram1_io_cs_l_buf0 <= dram1_ddr1_rptr0_dram_io_cs_l_buf
    dram1_io_data_out_buf0 <= dram1_ddr1_rptr0_dram_io_data_out_buf
    dram1_io_ptr_clk_inv_buf0 <= dram1_ddr1_rptr0_dram_io_ptr_clk_inv_buf
    io_dram1_ecc_in_buf1 <= dram1_ddr1_rptr1_io_dram_ecc_in_buf
    io_dram1_data_in_buf1 <= dram1_ddr1_rptr1_io_dram_data_in_buf
    dram1_io_addr_buf1 <= dram1_ddr1_rptr1_dram_io_addr_buf
    dram1_io_bank_buf1 <= dram1_ddr1_rptr1_dram_io_bank_buf
    dram1_io_cs_l_buf1 <= dram1_ddr1_rptr1_dram_io_cs_l_buf
    dram1_io_data_out_buf1 <= dram1_ddr1_rptr1_dram_io_data_out_buf
    dram1_io_ptr_clk_inv_buf1 <= dram1_ddr1_rptr1_dram_io_ptr_clk_inv_buf
    io_dram1_ecc_in_buf2 <= dram1_ddr1_rptr2_io_dram_ecc_in_buf
    io_dram1_data_in_buf2 <= dram1_ddr1_rptr2_io_dram_data_in_buf
    dram1_io_addr_buf2 <= dram1_ddr1_rptr2_dram_io_addr_buf
    dram1_io_bank_buf2 <= dram1_ddr1_rptr2_dram_io_bank_buf
    dram1_io_cs_l_buf2 <= dram1_ddr1_rptr2_dram_io_cs_l_buf
    dram1_io_data_out_buf2 <= dram1_ddr1_rptr2_dram_io_data_out_buf
    dram1_io_ptr_clk_inv_buf2 <= dram1_ddr1_rptr2_dram_io_ptr_clk_inv_buf
    io_dram2_ecc_in_buf0 <= dram2_ddr2_rptr0_io_dram_ecc_in_buf
    io_dram2_data_in_buf0 <= dram2_ddr2_rptr0_io_dram_data_in_buf
    dram2_io_addr_buf0 <= dram2_ddr2_rptr0_dram_io_addr_buf
    dram2_io_bank_buf0 <= dram2_ddr2_rptr0_dram_io_bank_buf
    dram2_io_cs_l_buf0 <= dram2_ddr2_rptr0_dram_io_cs_l_buf
    dram2_io_data_out_buf0 <= dram2_ddr2_rptr0_dram_io_data_out_buf
    dram2_io_ptr_clk_inv_buf0 <= dram2_ddr2_rptr0_dram_io_ptr_clk_inv_buf
    io_dram2_ecc_in_buf1 <= dram2_ddr2_rptr1_io_dram_ecc_in_buf
    io_dram2_data_in_buf1 <= dram2_ddr2_rptr1_io_dram_data_in_buf
    dram2_io_addr_buf1 <= dram2_ddr2_rptr1_dram_io_addr_buf
    dram2_io_bank_buf1 <= dram2_ddr2_rptr1_dram_io_bank_buf
    dram2_io_cs_l_buf1 <= dram2_ddr2_rptr1_dram_io_cs_l_buf
    dram2_io_data_out_buf1 <= dram2_ddr2_rptr1_dram_io_data_out_buf
    dram2_io_ptr_clk_inv_buf1 <= dram2_ddr2_rptr1_dram_io_ptr_clk_inv_buf
    io_dram2_ecc_in_buf2 <= dram2_ddr2_rptr2_io_dram_ecc_in_buf
    io_dram2_data_in_buf2 <= dram2_ddr2_rptr2_io_dram_data_in_buf
    dram2_io_addr_buf2 <= dram2_ddr2_rptr2_dram_io_addr_buf
    dram2_io_bank_buf2 <= dram2_ddr2_rptr2_dram_io_bank_buf
    dram2_io_cs_l_buf2 <= dram2_ddr2_rptr2_dram_io_cs_l_buf
    dram2_io_data_out_buf2 <= dram2_ddr2_rptr2_dram_io_data_out_buf
    dram2_io_ptr_clk_inv_buf2 <= dram2_ddr2_rptr2_dram_io_ptr_clk_inv_buf
    io_dram3_ecc_in_buf0 <= dram3_ddr3_rptr0_io_dram_ecc_in_buf
    io_dram3_data_in_buf0 <= dram3_ddr3_rptr0_io_dram_data_in_buf
    dram3_io_addr_buf0 <= dram3_ddr3_rptr0_dram_io_addr_buf
    dram3_io_bank_buf0 <= dram3_ddr3_rptr0_dram_io_bank_buf
    dram3_io_cs_l_buf0 <= dram3_ddr3_rptr0_dram_io_cs_l_buf
    dram3_io_data_out_buf0 <= dram3_ddr3_rptr0_dram_io_data_out_buf
    dram3_io_ptr_clk_inv_buf0 <= dram3_ddr3_rptr0_dram_io_ptr_clk_inv_buf
    io_dram3_ecc_in_buf1 <= dram3_ddr3_rptr1_io_dram_ecc_in_buf
    io_dram3_data_in_buf1 <= dram3_ddr3_rptr1_io_dram_data_in_buf
    dram3_io_addr_buf1 <= dram3_ddr3_rptr1_dram_io_addr_buf
    dram3_io_bank_buf1 <= dram3_ddr3_rptr1_dram_io_bank_buf
    dram3_io_cs_l_buf1 <= dram3_ddr3_rptr1_dram_io_cs_l_buf
    dram3_io_data_out_buf1 <= dram3_ddr3_rptr1_dram_io_data_out_buf
    dram3_io_ptr_clk_inv_buf1 <= dram3_ddr3_rptr1_dram_io_ptr_clk_inv_buf
    io_dram3_ecc_in_buf2 <= dram3_ddr3_rptr2_io_dram_ecc_in_buf
    io_dram3_data_in_buf2 <= dram3_ddr3_rptr2_io_dram_data_in_buf
    dram3_io_addr_buf2 <= dram3_ddr3_rptr2_dram_io_addr_buf
    dram3_io_bank_buf2 <= dram3_ddr3_rptr2_dram_io_bank_buf
    dram3_io_cs_l_buf2 <= dram3_ddr3_rptr2_dram_io_cs_l_buf
    dram3_io_data_out_buf2 <= dram3_ddr3_rptr2_dram_io_data_out_buf
    dram3_io_ptr_clk_inv_buf2 <= dram3_ddr3_rptr2_dram_io_ptr_clk_inv_buf
    dram_read <= cat(sctag3_dram13_rd_req, sctag2_dram02_rd_req, sctag1_dram13_rd_req, sctag0_dram02_rd_req)
    dram_write <= cat(sctag3_dram13_wr_req, sctag2_dram02_wr_req, sctag1_dram13_wr_req, sctag0_dram02_wr_req)
    dram_address_39_0 <= cat(sctag0_dram02_addr, lit(0, width: 5))
    dram_address_79_40 <= cat(sctag1_dram13_addr, lit(0, width: 5))
    dram_address_119_80 <= cat(sctag2_dram02_addr, lit(0, width: 5))
    dram_address_159_120 <= cat(sctag3_dram13_addr, lit(0, width: 5))
    dram_address <= cat(dram_address_159_120, dram_address_119_80, dram_address_79_40, dram_address_39_0)
    par_scan_tail <= cat(
      sctag2_sctag_ctu_scanout, sparc6_spc_scanout1, sparc6_spc_scanout0, sparc4_spc_scanout1,
      sparc4_spc_scanout0, ccx_ccx_scanout1, ccx_ccx_scanout0, scdata2_so, scdata3_so,
      efc_efc_ctu_scanout, dram13_dram_so, sparc7_spc_scanout1, sparc7_spc_scanout0,
      sctag3_sctag_ctu_scanout, sparc5_spc_scanout1, sparc5_spc_scanout0, sparc3_spc_scanout1,
      sparc3_spc_scanout0, sparc1_spc_scanout1, sparc1_spc_scanout0, iobdg_iob_scanout,
      sctag1_sctag_ctu_scanout, scdata1_so, scdata0_so, jbi_jbi_ddr3_scanout18,
      sctag0_sctag_ctu_scanout, sparc0_spc_scanout1, sparc0_spc_scanout0, sparc2_spc_scanout1,
      sparc2_spc_scanout0, dram02_dram_so
    )
    retire_valid <= cat(
      sparc7_retire_valid, sparc6_retire_valid, sparc5_retire_valid, sparc4_retire_valid,
      sparc3_retire_valid, sparc2_retire_valid, sparc1_retire_valid, sparc0_retire_valid
    )
    retire_strand <= cat(
      sparc7_retire_strand, sparc6_retire_strand, sparc5_retire_strand, sparc4_retire_strand,
      sparc3_retire_strand, sparc2_retire_strand, sparc1_retire_strand, sparc0_retire_strand
    )
    retire_pc <= cat(
      sparc7_retire_pc, sparc6_retire_pc, sparc5_retire_pc, sparc4_retire_pc, sparc3_retire_pc,
      sparc2_retire_pc, sparc1_retire_pc, sparc0_retire_pc
    )
    retire_pa <= cat(
      sparc7_retire_pa, sparc6_retire_pa, sparc5_retire_pa, sparc4_retire_pa, sparc3_retire_pa,
      sparc2_retire_pa, sparc1_retire_pa, sparc0_retire_pa
    )
    clock_disagree <= cat(
      ccx_clock_disagree, scdata3_clock_disagree, scdata2_clock_disagree, scdata1_clock_disagree,
      scdata0_clock_disagree
    )
    iob_cpx_data_ca_buf_0_0 <= iob_ccx_rptr_sig_buf[105]
    iob_cpx_data_ca_buf_1_1 <= iob_ccx_rptr_sig_buf[68]
    iob_cpx_data_ca_buf_2_2 <= iob_ccx_rptr_sig_buf[106]
    iob_cpx_data_ca_buf_3_3 <= iob_ccx_rptr_sig_buf[67]
    iob_cpx_data_ca_buf_4_4 <= iob_ccx_rptr_sig_buf[107]
    iob_cpx_data_ca_buf_5_5 <= iob_ccx_rptr_sig_buf[66]
    iob_cpx_data_ca_buf_6_6 <= iob_ccx_rptr_sig_buf[108]
    iob_cpx_data_ca_buf_7_7 <= iob_ccx_rptr_sig_buf[65]
    iob_cpx_data_ca_buf_8_8 <= iob_ccx_rptr_sig_buf[109]
    iob_cpx_data_ca_buf_9_9 <= iob_ccx_rptr_sig_buf[64]
    iob_cpx_data_ca_buf_10_10 <= iob_ccx_rptr_sig_buf[110]
    iob_cpx_data_ca_buf_11_11 <= iob_ccx_rptr_sig_buf[63]
    iob_cpx_data_ca_buf_12_12 <= iob_ccx_rptr_sig_buf[111]
    iob_cpx_data_ca_buf_13_13 <= iob_ccx_rptr_sig_buf[62]
    iob_cpx_data_ca_buf_14_14 <= iob_ccx_rptr_sig_buf[112]
    iob_cpx_data_ca_buf_15_15 <= iob_ccx_rptr_sig_buf[61]
    iob_cpx_data_ca_buf_16_16 <= iob_ccx_rptr_sig_buf[113]
    iob_cpx_data_ca_buf_17_17 <= iob_ccx_rptr_sig_buf[60]
    iob_cpx_data_ca_buf_18_18 <= iob_ccx_rptr_sig_buf[114]
    iob_cpx_data_ca_buf_19_19 <= iob_ccx_rptr_sig_buf[59]
    iob_cpx_data_ca_buf_20_20 <= iob_ccx_rptr_sig_buf[115]
    iob_cpx_data_ca_buf_21_21 <= iob_ccx_rptr_sig_buf[58]
    iob_cpx_data_ca_buf_22_22 <= iob_ccx_rptr_sig_buf[116]
    iob_cpx_data_ca_buf_23_23 <= iob_ccx_rptr_sig_buf[57]
    iob_cpx_data_ca_buf_24_24 <= iob_ccx_rptr_sig_buf[117]
    iob_cpx_data_ca_buf_25_25 <= iob_ccx_rptr_sig_buf[56]
    iob_cpx_data_ca_buf_26_26 <= iob_ccx_rptr_sig_buf[118]
    iob_cpx_data_ca_buf_27_27 <= iob_ccx_rptr_sig_buf[55]
    iob_cpx_data_ca_buf_28_28 <= iob_ccx_rptr_sig_buf[119]
    iob_cpx_data_ca_buf_29_29 <= iob_ccx_rptr_sig_buf[54]
    iob_cpx_data_ca_buf_30_30 <= iob_ccx_rptr_sig_buf[120]
    iob_cpx_data_ca_buf_31_31 <= iob_ccx_rptr_sig_buf[53]
    iob_cpx_data_ca_buf_32_32 <= iob_ccx_rptr_sig_buf[121]
    iob_cpx_data_ca_buf_33_33 <= iob_ccx_rptr_sig_buf[122]
    iob_cpx_data_ca_buf_34_34 <= iob_ccx_rptr_sig_buf[52]
    iob_cpx_data_ca_buf_35_35 <= iob_ccx_rptr_sig_buf[123]
    iob_cpx_data_ca_buf_36_36 <= iob_ccx_rptr_sig_buf[51]
    iob_cpx_data_ca_buf_37_37 <= iob_ccx_rptr_sig_buf[124]
    iob_cpx_data_ca_buf_38_38 <= iob_ccx_rptr_sig_buf[50]
    iob_cpx_data_ca_buf_39_39 <= iob_ccx_rptr_sig_buf[125]
    iob_cpx_data_ca_buf_40_40 <= iob_ccx_rptr_sig_buf[49]
    iob_cpx_data_ca_buf_41_41 <= iob_ccx_rptr_sig_buf[126]
    iob_cpx_data_ca_buf_42_42 <= iob_ccx_rptr_sig_buf[48]
    iob_cpx_data_ca_buf_43_43 <= iob_ccx_rptr_sig_buf[127]
    iob_cpx_data_ca_buf_44_44 <= iob_ccx_rptr_sig_buf[47]
    iob_cpx_data_ca_buf_45_45 <= iob_ccx_rptr_sig_buf[128]
    iob_cpx_data_ca_buf_46_46 <= iob_ccx_rptr_sig_buf[46]
    iob_cpx_data_ca_buf_47_47 <= iob_ccx_rptr_sig_buf[129]
    iob_cpx_data_ca_buf_48_48 <= iob_ccx_rptr_sig_buf[45]
    iob_cpx_data_ca_buf_49_49 <= iob_ccx_rptr_sig_buf[130]
    iob_cpx_data_ca_buf_50_50 <= iob_ccx_rptr_sig_buf[44]
    iob_cpx_data_ca_buf_51_51 <= iob_ccx_rptr_sig_buf[131]
    iob_cpx_data_ca_buf_52_52 <= iob_ccx_rptr_sig_buf[43]
    iob_cpx_data_ca_buf_53_53 <= iob_ccx_rptr_sig_buf[132]
    iob_cpx_data_ca_buf_54_54 <= iob_ccx_rptr_sig_buf[42]
    iob_cpx_data_ca_buf_55_55 <= iob_ccx_rptr_sig_buf[133]
    iob_cpx_data_ca_buf_56_56 <= iob_ccx_rptr_sig_buf[41]
    iob_cpx_data_ca_buf_57_57 <= iob_ccx_rptr_sig_buf[134]
    iob_cpx_data_ca_buf_58_58 <= iob_ccx_rptr_sig_buf[40]
    iob_cpx_data_ca_buf_59_59 <= iob_ccx_rptr_sig_buf[135]
    iob_cpx_data_ca_buf_60_60 <= iob_ccx_rptr_sig_buf[39]
    iob_cpx_data_ca_buf_61_61 <= iob_ccx_rptr_sig_buf[136]
    iob_cpx_data_ca_buf_62_62 <= iob_ccx_rptr_sig_buf[38]
    iob_cpx_data_ca_buf_63_63 <= iob_ccx_rptr_sig_buf[137]
    iob_cpx_data_ca_buf_64_64 <= iob_ccx_rptr_sig_buf[37]
    iob_cpx_data_ca_buf_65_65 <= iob_ccx_rptr_sig_buf[138]
    iob_cpx_data_ca_buf_66_66 <= iob_ccx_rptr_sig_buf[36]
    iob_cpx_data_ca_buf_67_67 <= iob_ccx_rptr_sig_buf[139]
    iob_cpx_data_ca_buf_68_68 <= iob_ccx_rptr_sig_buf[35]
    iob_cpx_data_ca_buf_69_69 <= iob_ccx_rptr_sig_buf[140]
    iob_cpx_data_ca_buf_70_70 <= iob_ccx_rptr_sig_buf[34]
    iob_cpx_data_ca_buf_71_71 <= iob_ccx_rptr_sig_buf[141]
    iob_cpx_data_ca_buf_72_72 <= iob_ccx_rptr_sig_buf[33]
    iob_cpx_data_ca_buf_73_73 <= iob_ccx_rptr_sig_buf[142]
    iob_cpx_data_ca_buf_74_74 <= iob_ccx_rptr_sig_buf[32]
    iob_cpx_data_ca_buf_75_75 <= iob_ccx_rptr_sig_buf[143]
    iob_cpx_data_ca_buf_76_76 <= iob_ccx_rptr_sig_buf[31]
    iob_cpx_data_ca_buf_77_77 <= iob_ccx_rptr_sig_buf[144]
    iob_cpx_data_ca_buf_78_78 <= iob_ccx_rptr_sig_buf[30]
    iob_cpx_data_ca_buf_79_79 <= iob_ccx_rptr_sig_buf[145]
    iob_cpx_data_ca_buf_80_80 <= iob_ccx_rptr_sig_buf[29]
    iob_cpx_data_ca_buf_81_81 <= iob_ccx_rptr_sig_buf[146]
    iob_cpx_data_ca_buf_82_82 <= iob_ccx_rptr_sig_buf[28]
    iob_cpx_data_ca_buf_83_83 <= iob_ccx_rptr_sig_buf[147]
    iob_cpx_data_ca_buf_84_84 <= iob_ccx_rptr_sig_buf[27]
    iob_cpx_data_ca_buf_85_85 <= iob_ccx_rptr_sig_buf[148]
    iob_cpx_data_ca_buf_86_86 <= iob_ccx_rptr_sig_buf[26]
    iob_cpx_data_ca_buf_87_87 <= iob_ccx_rptr_sig_buf[149]
    iob_cpx_data_ca_buf_88_88 <= iob_ccx_rptr_sig_buf[25]
    iob_cpx_data_ca_buf_89_89 <= iob_ccx_rptr_sig_buf[150]
    iob_cpx_data_ca_buf_90_90 <= iob_ccx_rptr_sig_buf[24]
    iob_cpx_data_ca_buf_91_91 <= iob_ccx_rptr_sig_buf[151]
    iob_cpx_data_ca_buf_92_92 <= iob_ccx_rptr_sig_buf[23]
    iob_cpx_data_ca_buf_93_93 <= iob_ccx_rptr_sig_buf[152]
    iob_cpx_data_ca_buf_94_94 <= iob_ccx_rptr_sig_buf[22]
    iob_cpx_data_ca_buf_95_95 <= iob_ccx_rptr_sig_buf[153]
    iob_cpx_data_ca_buf_96_96 <= iob_ccx_rptr_sig_buf[21]
    iob_cpx_data_ca_buf_97_97 <= iob_ccx_rptr_sig_buf[154]
    iob_cpx_data_ca_buf_98_98 <= iob_ccx_rptr_sig_buf[20]
    iob_cpx_data_ca_buf_99_99 <= iob_ccx_rptr_sig_buf[155]
    iob_cpx_data_ca_buf_100_100 <= iob_ccx_rptr_sig_buf[19]
    iob_cpx_data_ca_buf_101_101 <= iob_ccx_rptr_sig_buf[156]
    iob_cpx_data_ca_buf_102_102 <= iob_ccx_rptr_sig_buf[18]
    iob_cpx_data_ca_buf_103_103 <= iob_ccx_rptr_sig_buf[157]
    iob_cpx_data_ca_buf_104_104 <= iob_ccx_rptr_sig_buf[17]
    iob_cpx_data_ca_buf_105_105 <= iob_ccx_rptr_sig_buf[158]
    iob_cpx_data_ca_buf_106_106 <= iob_ccx_rptr_sig_buf[16]
    iob_cpx_data_ca_buf_107_107 <= iob_ccx_rptr_sig_buf[159]
    iob_cpx_data_ca_buf_108_108 <= iob_ccx_rptr_sig_buf[15]
    iob_cpx_data_ca_buf_109_109 <= iob_ccx_rptr_sig_buf[160]
    iob_cpx_data_ca_buf_110_110 <= iob_ccx_rptr_sig_buf[14]
    iob_cpx_data_ca_buf_111_111 <= iob_ccx_rptr_sig_buf[161]
    iob_cpx_data_ca_buf_112_112 <= iob_ccx_rptr_sig_buf[13]
    iob_cpx_data_ca_buf_113_113 <= iob_ccx_rptr_sig_buf[162]
    iob_cpx_data_ca_buf_114_114 <= iob_ccx_rptr_sig_buf[12]
    iob_cpx_data_ca_buf_115_115 <= iob_ccx_rptr_sig_buf[163]
    iob_cpx_data_ca_buf_116_116 <= iob_ccx_rptr_sig_buf[11]
    iob_cpx_data_ca_buf_117_117 <= iob_ccx_rptr_sig_buf[87]
    iob_cpx_data_ca_buf_118_118 <= iob_ccx_rptr_sig_buf[86]
    iob_cpx_data_ca_buf_119_119 <= iob_ccx_rptr_sig_buf[88]
    iob_cpx_data_ca_buf_120_120 <= iob_ccx_rptr_sig_buf[85]
    iob_cpx_data_ca_buf_121_121 <= iob_ccx_rptr_sig_buf[89]
    iob_cpx_data_ca_buf_122_122 <= iob_ccx_rptr_sig_buf[84]
    iob_cpx_data_ca_buf_123_123 <= iob_ccx_rptr_sig_buf[90]
    iob_cpx_data_ca_buf_124_124 <= iob_ccx_rptr_sig_buf[83]
    iob_cpx_data_ca_buf_125_125 <= iob_ccx_rptr_sig_buf[91]
    iob_cpx_data_ca_buf_126_126 <= iob_ccx_rptr_sig_buf[82]
    iob_cpx_data_ca_buf_127_127 <= iob_ccx_rptr_sig_buf[92]
    iob_cpx_data_ca_buf_128_128 <= iob_ccx_rptr_sig_buf[81]
    iob_cpx_data_ca_buf_129_129 <= iob_ccx_rptr_sig_buf[93]
    iob_cpx_data_ca_buf_130_130 <= iob_ccx_rptr_sig_buf[80]
    iob_cpx_data_ca_buf_131_131 <= iob_ccx_rptr_sig_buf[94]
    iob_cpx_data_ca_buf_132_132 <= iob_ccx_rptr_sig_buf[79]
    iob_cpx_data_ca_buf_133_133 <= iob_ccx_rptr_sig_buf[95]
    iob_cpx_data_ca_buf_134_134 <= iob_ccx_rptr_sig_buf[78]
    iob_cpx_data_ca_buf_135_135 <= iob_ccx_rptr_sig_buf[96]
    iob_cpx_data_ca_buf_136_136 <= iob_ccx_rptr_sig_buf[77]
    iob_cpx_data_ca_buf_137_137 <= iob_ccx_rptr_sig_buf[97]
    iob_cpx_data_ca_buf_138_138 <= iob_ccx_rptr_sig_buf[76]
    iob_cpx_data_ca_buf_139_139 <= iob_ccx_rptr_sig_buf[98]
    iob_cpx_data_ca_buf_140_140 <= iob_ccx_rptr_sig_buf[75]
    iob_cpx_data_ca_buf_141_141 <= iob_ccx_rptr_sig_buf[99]
    iob_cpx_data_ca_buf_142_142 <= iob_ccx_rptr_sig_buf[74]
    iob_cpx_data_ca_buf_143_143 <= iob_ccx_rptr_sig_buf[100]
    iob_cpx_data_ca_buf_144_144 <= iob_ccx_rptr_sig_buf[73]
    iob_cpx_data_ca_buf <= cat(
      iob_cpx_data_ca_buf_144_144, iob_cpx_data_ca_buf_143_143, iob_cpx_data_ca_buf_142_142,
      iob_cpx_data_ca_buf_141_141, iob_cpx_data_ca_buf_140_140, iob_cpx_data_ca_buf_139_139,
      iob_cpx_data_ca_buf_138_138, iob_cpx_data_ca_buf_137_137, iob_cpx_data_ca_buf_136_136,
      iob_cpx_data_ca_buf_135_135, iob_cpx_data_ca_buf_134_134, iob_cpx_data_ca_buf_133_133,
      iob_cpx_data_ca_buf_132_132, iob_cpx_data_ca_buf_131_131, iob_cpx_data_ca_buf_130_130,
      iob_cpx_data_ca_buf_129_129, iob_cpx_data_ca_buf_128_128, iob_cpx_data_ca_buf_127_127,
      iob_cpx_data_ca_buf_126_126, iob_cpx_data_ca_buf_125_125, iob_cpx_data_ca_buf_124_124,
      iob_cpx_data_ca_buf_123_123, iob_cpx_data_ca_buf_122_122, iob_cpx_data_ca_buf_121_121,
      iob_cpx_data_ca_buf_120_120, iob_cpx_data_ca_buf_119_119, iob_cpx_data_ca_buf_118_118,
      iob_cpx_data_ca_buf_117_117, iob_cpx_data_ca_buf_116_116, iob_cpx_data_ca_buf_115_115,
      iob_cpx_data_ca_buf_114_114, iob_cpx_data_ca_buf_113_113, iob_cpx_data_ca_buf_112_112,
      iob_cpx_data_ca_buf_111_111, iob_cpx_data_ca_buf_110_110, iob_cpx_data_ca_buf_109_109,
      iob_cpx_data_ca_buf_108_108, iob_cpx_data_ca_buf_107_107, iob_cpx_data_ca_buf_106_106,
      iob_cpx_data_ca_buf_105_105, iob_cpx_data_ca_buf_104_104, iob_cpx_data_ca_buf_103_103,
      iob_cpx_data_ca_buf_102_102, iob_cpx_data_ca_buf_101_101, iob_cpx_data_ca_buf_100_100,
      iob_cpx_data_ca_buf_99_99, iob_cpx_data_ca_buf_98_98, iob_cpx_data_ca_buf_97_97,
      iob_cpx_data_ca_buf_96_96, iob_cpx_data_ca_buf_95_95, iob_cpx_data_ca_buf_94_94,
      iob_cpx_data_ca_buf_93_93, iob_cpx_data_ca_buf_92_92, iob_cpx_data_ca_buf_91_91,
      iob_cpx_data_ca_buf_90_90, iob_cpx_data_ca_buf_89_89, iob_cpx_data_ca_buf_88_88,
      iob_cpx_data_ca_buf_87_87, iob_cpx_data_ca_buf_86_86, iob_cpx_data_ca_buf_85_85,
      iob_cpx_data_ca_buf_84_84, iob_cpx_data_ca_buf_83_83, iob_cpx_data_ca_buf_82_82,
      iob_cpx_data_ca_buf_81_81, iob_cpx_data_ca_buf_80_80, iob_cpx_data_ca_buf_79_79,
      iob_cpx_data_ca_buf_78_78, iob_cpx_data_ca_buf_77_77, iob_cpx_data_ca_buf_76_76,
      iob_cpx_data_ca_buf_75_75, iob_cpx_data_ca_buf_74_74, iob_cpx_data_ca_buf_73_73,
      iob_cpx_data_ca_buf_72_72, iob_cpx_data_ca_buf_71_71, iob_cpx_data_ca_buf_70_70,
      iob_cpx_data_ca_buf_69_69, iob_cpx_data_ca_buf_68_68, iob_cpx_data_ca_buf_67_67,
      iob_cpx_data_ca_buf_66_66, iob_cpx_data_ca_buf_65_65, iob_cpx_data_ca_buf_64_64,
      iob_cpx_data_ca_buf_63_63, iob_cpx_data_ca_buf_62_62, iob_cpx_data_ca_buf_61_61,
      iob_cpx_data_ca_buf_60_60, iob_cpx_data_ca_buf_59_59, iob_cpx_data_ca_buf_58_58,
      iob_cpx_data_ca_buf_57_57, iob_cpx_data_ca_buf_56_56, iob_cpx_data_ca_buf_55_55,
      iob_cpx_data_ca_buf_54_54, iob_cpx_data_ca_buf_53_53, iob_cpx_data_ca_buf_52_52,
      iob_cpx_data_ca_buf_51_51, iob_cpx_data_ca_buf_50_50, iob_cpx_data_ca_buf_49_49,
      iob_cpx_data_ca_buf_48_48, iob_cpx_data_ca_buf_47_47, iob_cpx_data_ca_buf_46_46,
      iob_cpx_data_ca_buf_45_45, iob_cpx_data_ca_buf_44_44, iob_cpx_data_ca_buf_43_43,
      iob_cpx_data_ca_buf_42_42, iob_cpx_data_ca_buf_41_41, iob_cpx_data_ca_buf_40_40,
      iob_cpx_data_ca_buf_39_39, iob_cpx_data_ca_buf_38_38, iob_cpx_data_ca_buf_37_37,
      iob_cpx_data_ca_buf_36_36, iob_cpx_data_ca_buf_35_35, iob_cpx_data_ca_buf_34_34,
      iob_cpx_data_ca_buf_33_33, iob_cpx_data_ca_buf_32_32, iob_cpx_data_ca_buf_31_31,
      iob_cpx_data_ca_buf_30_30, iob_cpx_data_ca_buf_29_29, iob_cpx_data_ca_buf_28_28,
      iob_cpx_data_ca_buf_27_27, iob_cpx_data_ca_buf_26_26, iob_cpx_data_ca_buf_25_25,
      iob_cpx_data_ca_buf_24_24, iob_cpx_data_ca_buf_23_23, iob_cpx_data_ca_buf_22_22,
      iob_cpx_data_ca_buf_21_21, iob_cpx_data_ca_buf_20_20, iob_cpx_data_ca_buf_19_19,
      iob_cpx_data_ca_buf_18_18, iob_cpx_data_ca_buf_17_17, iob_cpx_data_ca_buf_16_16,
      iob_cpx_data_ca_buf_15_15, iob_cpx_data_ca_buf_14_14, iob_cpx_data_ca_buf_13_13,
      iob_cpx_data_ca_buf_12_12, iob_cpx_data_ca_buf_11_11, iob_cpx_data_ca_buf_10_10,
      iob_cpx_data_ca_buf_9_9, iob_cpx_data_ca_buf_8_8, iob_cpx_data_ca_buf_7_7,
      iob_cpx_data_ca_buf_6_6, iob_cpx_data_ca_buf_5_5, iob_cpx_data_ca_buf_4_4,
      iob_cpx_data_ca_buf_3_3, iob_cpx_data_ca_buf_2_2, iob_cpx_data_ca_buf_1_1,
      iob_cpx_data_ca_buf_0_0
    )
    iob_cpx_req_cq_buf_0_0 <= iob_ccx_rptr_sig_buf[101]
    iob_cpx_req_cq_buf_1_1 <= iob_ccx_rptr_sig_buf[72]
    iob_cpx_req_cq_buf_2_2 <= iob_ccx_rptr_sig_buf[102]
    iob_cpx_req_cq_buf_3_3 <= iob_ccx_rptr_sig_buf[71]
    iob_cpx_req_cq_buf_4_4 <= iob_ccx_rptr_sig_buf[103]
    iob_cpx_req_cq_buf_5_5 <= iob_ccx_rptr_sig_buf[70]
    iob_cpx_req_cq_buf_6_6 <= iob_ccx_rptr_sig_buf[104]
    iob_cpx_req_cq_buf_7_7 <= iob_ccx_rptr_sig_buf[69]
    iob_cpx_req_cq_buf <= cat(
      iob_cpx_req_cq_buf_7_7, iob_cpx_req_cq_buf_6_6, iob_cpx_req_cq_buf_5_5, iob_cpx_req_cq_buf_4_4,
      iob_cpx_req_cq_buf_3_3, iob_cpx_req_cq_buf_2_2, iob_cpx_req_cq_buf_1_1, iob_cpx_req_cq_buf_0_0
    )
    iob_jbi_pio_data_buf_0_0 <= iob_jbi_rptr_0_sig_buf[138]
    iob_jbi_pio_data_buf_1_1 <= iob_jbi_rptr_0_sig_buf[139]
    iob_jbi_pio_data_buf_2_2 <= iob_jbi_rptr_0_sig_buf[23]
    iob_jbi_pio_data_buf_3_3 <= iob_jbi_rptr_0_sig_buf[140]
    iob_jbi_pio_data_buf_4_4 <= iob_jbi_rptr_0_sig_buf[22]
    iob_jbi_pio_data_buf_5_5 <= iob_jbi_rptr_0_sig_buf[141]
    iob_jbi_pio_data_buf_6_6 <= iob_jbi_rptr_0_sig_buf[21]
    iob_jbi_pio_data_buf_7_7 <= iob_jbi_rptr_0_sig_buf[142]
    iob_jbi_pio_data_buf_8_8 <= iob_jbi_rptr_0_sig_buf[20]
    iob_jbi_pio_data_buf_9_9 <= iob_jbi_rptr_0_sig_buf[143]
    iob_jbi_pio_data_buf_10_10 <= iob_jbi_rptr_0_sig_buf[19]
    iob_jbi_pio_data_buf_11_11 <= iob_jbi_rptr_0_sig_buf[144]
    iob_jbi_pio_data_buf_12_12 <= iob_jbi_rptr_0_sig_buf[18]
    iob_jbi_pio_data_buf_13_13 <= iob_jbi_rptr_0_sig_buf[145]
    iob_jbi_pio_data_buf_14_14 <= iob_jbi_rptr_0_sig_buf[17]
    iob_jbi_pio_data_buf_15_15 <= iob_jbi_rptr_0_sig_buf[146]
    iob_jbi_pio_data_buf_16_16 <= iob_jbi_rptr_0_sig_buf[16]
    iob_jbi_pio_data_buf_17_17 <= iob_jbi_rptr_0_sig_buf[147]
    iob_jbi_pio_data_buf_18_18 <= iob_jbi_rptr_0_sig_buf[15]
    iob_jbi_pio_data_buf_19_19 <= iob_jbi_rptr_0_sig_buf[148]
    iob_jbi_pio_data_buf_20_20 <= iob_jbi_rptr_0_sig_buf[14]
    iob_jbi_pio_data_buf_21_21 <= iob_jbi_rptr_0_sig_buf[149]
    iob_jbi_pio_data_buf_22_22 <= iob_jbi_rptr_0_sig_buf[13]
    iob_jbi_pio_data_buf_23_23 <= iob_jbi_rptr_0_sig_buf[150]
    iob_jbi_pio_data_buf_24_24 <= iob_jbi_rptr_0_sig_buf[12]
    iob_jbi_pio_data_buf_25_25 <= iob_jbi_rptr_0_sig_buf[151]
    iob_jbi_pio_data_buf_26_26 <= iob_jbi_rptr_0_sig_buf[11]
    iob_jbi_pio_data_buf_27_27 <= iob_jbi_rptr_0_sig_buf[152]
    iob_jbi_pio_data_buf_28_28 <= iob_jbi_rptr_0_sig_buf[10]
    iob_jbi_pio_data_buf_29_29 <= iob_jbi_rptr_0_sig_buf[153]
    iob_jbi_pio_data_buf_30_30 <= iob_jbi_rptr_0_sig_buf[9]
    iob_jbi_pio_data_buf_31_31 <= iob_jbi_rptr_0_sig_buf[154]
    iob_jbi_pio_data_buf_32_32 <= iob_jbi_rptr_0_sig_buf[8]
    iob_jbi_pio_data_buf_33_33 <= iob_jbi_rptr_0_sig_buf[155]
    iob_jbi_pio_data_buf_34_34 <= iob_jbi_rptr_0_sig_buf[7]
    iob_jbi_pio_data_buf_35_35 <= iob_jbi_rptr_0_sig_buf[156]
    iob_jbi_pio_data_buf_36_36 <= iob_jbi_rptr_0_sig_buf[6]
    iob_jbi_pio_data_buf_37_37 <= iob_jbi_rptr_0_sig_buf[157]
    iob_jbi_pio_data_buf_38_38 <= iob_jbi_rptr_0_sig_buf[5]
    iob_jbi_pio_data_buf_39_39 <= iob_jbi_rptr_0_sig_buf[158]
    iob_jbi_pio_data_buf_40_40 <= iob_jbi_rptr_0_sig_buf[4]
    iob_jbi_pio_data_buf_41_41 <= iob_jbi_rptr_0_sig_buf[159]
    iob_jbi_pio_data_buf_42_42 <= iob_jbi_rptr_0_sig_buf[3]
    iob_jbi_pio_data_buf_43_43 <= iob_jbi_rptr_0_sig_buf[160]
    iob_jbi_pio_data_buf_44_44 <= iob_jbi_rptr_0_sig_buf[2]
    iob_jbi_pio_data_buf_45_45 <= iob_jbi_rptr_0_sig_buf[161]
    iob_jbi_pio_data_buf_46_46 <= iob_jbi_rptr_0_sig_buf[1]
    iob_jbi_pio_data_buf_47_47 <= iob_jbi_rptr_0_sig_buf[162]
    iob_jbi_pio_data_buf_48_48 <= iob_jbi_rptr_0_sig_buf[0]
    iob_jbi_pio_data_buf_49_49 <= iob_jbi_rptr_0_sig_buf[163]
    iob_jbi_pio_data_buf_50_50 <= iob_jbi_rptr_0_sig_buf[67]
    iob_jbi_pio_data_buf_51_51 <= iob_jbi_rptr_0_sig_buf[68]
    iob_jbi_pio_data_buf_52_52 <= iob_jbi_rptr_0_sig_buf[69]
    iob_jbi_pio_data_buf_53_53 <= iob_jbi_rptr_0_sig_buf[70]
    iob_jbi_pio_data_buf_54_54 <= iob_jbi_rptr_0_sig_buf[71]
    iob_jbi_pio_data_buf_55_55 <= iob_jbi_rptr_0_sig_buf[72]
    iob_jbi_pio_data_buf_56_56 <= iob_jbi_rptr_0_sig_buf[73]
    iob_jbi_pio_data_buf_57_57 <= iob_jbi_rptr_0_sig_buf[74]
    iob_jbi_pio_data_buf_58_58 <= iob_jbi_rptr_0_sig_buf[75]
    iob_jbi_pio_data_buf_59_59 <= iob_jbi_rptr_0_sig_buf[76]
    iob_jbi_pio_data_buf_60_60 <= iob_jbi_rptr_0_sig_buf[77]
    iob_jbi_pio_data_buf_61_61 <= iob_jbi_rptr_0_sig_buf[78]
    iob_jbi_pio_data_buf_62_62 <= iob_jbi_rptr_0_sig_buf[63]
    iob_jbi_pio_data_buf_63_63 <= iob_jbi_rptr_0_sig_buf[79]
    iob_jbi_pio_data_buf <= cat(
      iob_jbi_pio_data_buf_63_63, iob_jbi_pio_data_buf_62_62, iob_jbi_pio_data_buf_61_61,
      iob_jbi_pio_data_buf_60_60, iob_jbi_pio_data_buf_59_59, iob_jbi_pio_data_buf_58_58,
      iob_jbi_pio_data_buf_57_57, iob_jbi_pio_data_buf_56_56, iob_jbi_pio_data_buf_55_55,
      iob_jbi_pio_data_buf_54_54, iob_jbi_pio_data_buf_53_53, iob_jbi_pio_data_buf_52_52,
      iob_jbi_pio_data_buf_51_51, iob_jbi_pio_data_buf_50_50, iob_jbi_pio_data_buf_49_49,
      iob_jbi_pio_data_buf_48_48, iob_jbi_pio_data_buf_47_47, iob_jbi_pio_data_buf_46_46,
      iob_jbi_pio_data_buf_45_45, iob_jbi_pio_data_buf_44_44, iob_jbi_pio_data_buf_43_43,
      iob_jbi_pio_data_buf_42_42, iob_jbi_pio_data_buf_41_41, iob_jbi_pio_data_buf_40_40,
      iob_jbi_pio_data_buf_39_39, iob_jbi_pio_data_buf_38_38, iob_jbi_pio_data_buf_37_37,
      iob_jbi_pio_data_buf_36_36, iob_jbi_pio_data_buf_35_35, iob_jbi_pio_data_buf_34_34,
      iob_jbi_pio_data_buf_33_33, iob_jbi_pio_data_buf_32_32, iob_jbi_pio_data_buf_31_31,
      iob_jbi_pio_data_buf_30_30, iob_jbi_pio_data_buf_29_29, iob_jbi_pio_data_buf_28_28,
      iob_jbi_pio_data_buf_27_27, iob_jbi_pio_data_buf_26_26, iob_jbi_pio_data_buf_25_25,
      iob_jbi_pio_data_buf_24_24, iob_jbi_pio_data_buf_23_23, iob_jbi_pio_data_buf_22_22,
      iob_jbi_pio_data_buf_21_21, iob_jbi_pio_data_buf_20_20, iob_jbi_pio_data_buf_19_19,
      iob_jbi_pio_data_buf_18_18, iob_jbi_pio_data_buf_17_17, iob_jbi_pio_data_buf_16_16,
      iob_jbi_pio_data_buf_15_15, iob_jbi_pio_data_buf_14_14, iob_jbi_pio_data_buf_13_13,
      iob_jbi_pio_data_buf_12_12, iob_jbi_pio_data_buf_11_11, iob_jbi_pio_data_buf_10_10,
      iob_jbi_pio_data_buf_9_9, iob_jbi_pio_data_buf_8_8, iob_jbi_pio_data_buf_7_7,
      iob_jbi_pio_data_buf_6_6, iob_jbi_pio_data_buf_5_5, iob_jbi_pio_data_buf_4_4,
      iob_jbi_pio_data_buf_3_3, iob_jbi_pio_data_buf_2_2, iob_jbi_pio_data_buf_1_1,
      iob_jbi_pio_data_buf_0_0
    )
    iob_jbi_dbg_lo_data_buf_0_0 <= iob_jbi_rptr_0_sig_buf[114]
    iob_jbi_dbg_lo_data_buf_1_1 <= iob_jbi_rptr_0_sig_buf[47]
    iob_jbi_dbg_lo_data_buf_2_2 <= iob_jbi_rptr_0_sig_buf[115]
    iob_jbi_dbg_lo_data_buf_3_3 <= iob_jbi_rptr_0_sig_buf[46]
    iob_jbi_dbg_lo_data_buf_4_4 <= iob_jbi_rptr_0_sig_buf[45]
    iob_jbi_dbg_lo_data_buf_5_5 <= iob_jbi_rptr_0_sig_buf[116]
    iob_jbi_dbg_lo_data_buf_6_6 <= iob_jbi_rptr_0_sig_buf[44]
    iob_jbi_dbg_lo_data_buf_7_7 <= iob_jbi_rptr_0_sig_buf[117]
    iob_jbi_dbg_lo_data_buf_8_8 <= iob_jbi_rptr_0_sig_buf[43]
    iob_jbi_dbg_lo_data_buf_9_9 <= iob_jbi_rptr_0_sig_buf[118]
    iob_jbi_dbg_lo_data_buf_10_10 <= iob_jbi_rptr_0_sig_buf[119]
    iob_jbi_dbg_lo_data_buf_11_11 <= iob_jbi_rptr_0_sig_buf[42]
    iob_jbi_dbg_lo_data_buf_12_12 <= iob_jbi_rptr_0_sig_buf[120]
    iob_jbi_dbg_lo_data_buf_13_13 <= iob_jbi_rptr_0_sig_buf[41]
    iob_jbi_dbg_lo_data_buf_14_14 <= iob_jbi_rptr_0_sig_buf[121]
    iob_jbi_dbg_lo_data_buf_15_15 <= iob_jbi_rptr_0_sig_buf[40]
    iob_jbi_dbg_lo_data_buf_16_16 <= iob_jbi_rptr_0_sig_buf[122]
    iob_jbi_dbg_lo_data_buf_17_17 <= iob_jbi_rptr_0_sig_buf[39]
    iob_jbi_dbg_lo_data_buf_18_18 <= iob_jbi_rptr_0_sig_buf[123]
    iob_jbi_dbg_lo_data_buf_19_19 <= iob_jbi_rptr_0_sig_buf[38]
    iob_jbi_dbg_lo_data_buf_20_20 <= iob_jbi_rptr_0_sig_buf[124]
    iob_jbi_dbg_lo_data_buf_21_21 <= iob_jbi_rptr_0_sig_buf[37]
    iob_jbi_dbg_lo_data_buf_22_22 <= iob_jbi_rptr_0_sig_buf[125]
    iob_jbi_dbg_lo_data_buf_23_23 <= iob_jbi_rptr_0_sig_buf[36]
    iob_jbi_dbg_lo_data_buf_24_24 <= iob_jbi_rptr_0_sig_buf[126]
    iob_jbi_dbg_lo_data_buf_25_25 <= iob_jbi_rptr_0_sig_buf[35]
    iob_jbi_dbg_lo_data_buf_26_26 <= iob_jbi_rptr_0_sig_buf[127]
    iob_jbi_dbg_lo_data_buf_27_27 <= iob_jbi_rptr_0_sig_buf[34]
    iob_jbi_dbg_lo_data_buf_28_28 <= iob_jbi_rptr_0_sig_buf[128]
    iob_jbi_dbg_lo_data_buf_29_29 <= iob_jbi_rptr_0_sig_buf[33]
    iob_jbi_dbg_lo_data_buf_30_30 <= iob_jbi_rptr_0_sig_buf[129]
    iob_jbi_dbg_lo_data_buf_31_31 <= iob_jbi_rptr_0_sig_buf[32]
    iob_jbi_dbg_lo_data_buf_32_32 <= iob_jbi_rptr_0_sig_buf[130]
    iob_jbi_dbg_lo_data_buf_33_33 <= iob_jbi_rptr_0_sig_buf[31]
    iob_jbi_dbg_lo_data_buf_34_34 <= iob_jbi_rptr_0_sig_buf[131]
    iob_jbi_dbg_lo_data_buf_35_35 <= iob_jbi_rptr_0_sig_buf[30]
    iob_jbi_dbg_lo_data_buf_36_36 <= iob_jbi_rptr_0_sig_buf[29]
    iob_jbi_dbg_lo_data_buf_37_37 <= iob_jbi_rptr_0_sig_buf[132]
    iob_jbi_dbg_lo_data_buf_38_38 <= iob_jbi_rptr_0_sig_buf[28]
    iob_jbi_dbg_lo_data_buf_39_39 <= iob_jbi_rptr_0_sig_buf[133]
    iob_jbi_dbg_lo_data_buf_40_40 <= iob_jbi_rptr_0_sig_buf[27]
    iob_jbi_dbg_lo_data_buf_41_41 <= iob_jbi_rptr_0_sig_buf[134]
    iob_jbi_dbg_lo_data_buf_42_42 <= iob_jbi_rptr_0_sig_buf[26]
    iob_jbi_dbg_lo_data_buf_43_43 <= iob_jbi_rptr_0_sig_buf[135]
    iob_jbi_dbg_lo_data_buf_44_44 <= iob_jbi_rptr_0_sig_buf[25]
    iob_jbi_dbg_lo_data_buf_45_45 <= iob_jbi_rptr_0_sig_buf[136]
    iob_jbi_dbg_lo_data_buf_46_46 <= iob_jbi_rptr_0_sig_buf[24]
    iob_jbi_dbg_lo_data_buf_47_47 <= iob_jbi_rptr_0_sig_buf[137]
    iob_jbi_dbg_lo_data_buf <= cat(
      iob_jbi_dbg_lo_data_buf_47_47, iob_jbi_dbg_lo_data_buf_46_46, iob_jbi_dbg_lo_data_buf_45_45,
      iob_jbi_dbg_lo_data_buf_44_44, iob_jbi_dbg_lo_data_buf_43_43, iob_jbi_dbg_lo_data_buf_42_42,
      iob_jbi_dbg_lo_data_buf_41_41, iob_jbi_dbg_lo_data_buf_40_40, iob_jbi_dbg_lo_data_buf_39_39,
      iob_jbi_dbg_lo_data_buf_38_38, iob_jbi_dbg_lo_data_buf_37_37, iob_jbi_dbg_lo_data_buf_36_36,
      iob_jbi_dbg_lo_data_buf_35_35, iob_jbi_dbg_lo_data_buf_34_34, iob_jbi_dbg_lo_data_buf_33_33,
      iob_jbi_dbg_lo_data_buf_32_32, iob_jbi_dbg_lo_data_buf_31_31, iob_jbi_dbg_lo_data_buf_30_30,
      iob_jbi_dbg_lo_data_buf_29_29, iob_jbi_dbg_lo_data_buf_28_28, iob_jbi_dbg_lo_data_buf_27_27,
      iob_jbi_dbg_lo_data_buf_26_26, iob_jbi_dbg_lo_data_buf_25_25, iob_jbi_dbg_lo_data_buf_24_24,
      iob_jbi_dbg_lo_data_buf_23_23, iob_jbi_dbg_lo_data_buf_22_22, iob_jbi_dbg_lo_data_buf_21_21,
      iob_jbi_dbg_lo_data_buf_20_20, iob_jbi_dbg_lo_data_buf_19_19, iob_jbi_dbg_lo_data_buf_18_18,
      iob_jbi_dbg_lo_data_buf_17_17, iob_jbi_dbg_lo_data_buf_16_16, iob_jbi_dbg_lo_data_buf_15_15,
      iob_jbi_dbg_lo_data_buf_14_14, iob_jbi_dbg_lo_data_buf_13_13, iob_jbi_dbg_lo_data_buf_12_12,
      iob_jbi_dbg_lo_data_buf_11_11, iob_jbi_dbg_lo_data_buf_10_10, iob_jbi_dbg_lo_data_buf_9_9,
      iob_jbi_dbg_lo_data_buf_8_8, iob_jbi_dbg_lo_data_buf_7_7, iob_jbi_dbg_lo_data_buf_6_6,
      iob_jbi_dbg_lo_data_buf_5_5, iob_jbi_dbg_lo_data_buf_4_4, iob_jbi_dbg_lo_data_buf_3_3,
      iob_jbi_dbg_lo_data_buf_2_2, iob_jbi_dbg_lo_data_buf_1_1, iob_jbi_dbg_lo_data_buf_0_0
    )
    iob_jbi_dbg_hi_data_buf_0_0 <= iob_jbi_rptr_0_sig_buf[64]
    iob_jbi_dbg_hi_data_buf_1_1 <= iob_jbi_rptr_0_sig_buf[65]
    iob_jbi_dbg_hi_data_buf_2_2 <= iob_jbi_rptr_0_sig_buf[66]
    iob_jbi_dbg_hi_data_buf_3_3 <= iob_jbi_rptr_0_sig_buf[82]
    iob_jbi_dbg_hi_data_buf_4_4 <= iob_jbi_rptr_0_sig_buf[83]
    iob_jbi_dbg_hi_data_buf_5_5 <= iob_jbi_rptr_0_sig_buf[84]
    iob_jbi_dbg_hi_data_buf_6_6 <= iob_jbi_rptr_0_sig_buf[85]
    iob_jbi_dbg_hi_data_buf_7_7 <= iob_jbi_rptr_0_sig_buf[86]
    iob_jbi_dbg_hi_data_buf_8_8 <= iob_jbi_rptr_0_sig_buf[87]
    iob_jbi_dbg_hi_data_buf_9_9 <= iob_jbi_rptr_0_sig_buf[88]
    iob_jbi_dbg_hi_data_buf_10_10 <= iob_jbi_rptr_0_sig_buf[89]
    iob_jbi_dbg_hi_data_buf_11_11 <= iob_jbi_rptr_0_sig_buf[90]
    iob_jbi_dbg_hi_data_buf_12_12 <= iob_jbi_rptr_0_sig_buf[91]
    iob_jbi_dbg_hi_data_buf_13_13 <= iob_jbi_rptr_0_sig_buf[92]
    iob_jbi_dbg_hi_data_buf_14_14 <= iob_jbi_rptr_0_sig_buf[93]
    iob_jbi_dbg_hi_data_buf_15_15 <= iob_jbi_rptr_0_sig_buf[94]
    iob_jbi_dbg_hi_data_buf_16_16 <= iob_jbi_rptr_0_sig_buf[95]
    iob_jbi_dbg_hi_data_buf_17_17 <= iob_jbi_rptr_0_sig_buf[96]
    iob_jbi_dbg_hi_data_buf_18_18 <= iob_jbi_rptr_0_sig_buf[60]
    iob_jbi_dbg_hi_data_buf_19_19 <= iob_jbi_rptr_0_sig_buf[97]
    iob_jbi_dbg_hi_data_buf_20_20 <= iob_jbi_rptr_0_sig_buf[59]
    iob_jbi_dbg_hi_data_buf_21_21 <= iob_jbi_rptr_0_sig_buf[98]
    iob_jbi_dbg_hi_data_buf_22_22 <= iob_jbi_rptr_0_sig_buf[58]
    iob_jbi_dbg_hi_data_buf_23_23 <= iob_jbi_rptr_0_sig_buf[99]
    iob_jbi_dbg_hi_data_buf_24_24 <= iob_jbi_rptr_0_sig_buf[57]
    iob_jbi_dbg_hi_data_buf_25_25 <= iob_jbi_rptr_0_sig_buf[100]
    iob_jbi_dbg_hi_data_buf_26_26 <= iob_jbi_rptr_0_sig_buf[56]
    iob_jbi_dbg_hi_data_buf_27_27 <= iob_jbi_rptr_0_sig_buf[101]
    iob_jbi_dbg_hi_data_buf_28_28 <= iob_jbi_rptr_0_sig_buf[102]
    iob_jbi_dbg_hi_data_buf_29_29 <= iob_jbi_rptr_0_sig_buf[103]
    iob_jbi_dbg_hi_data_buf_30_30 <= iob_jbi_rptr_0_sig_buf[104]
    iob_jbi_dbg_hi_data_buf_31_31 <= iob_jbi_rptr_0_sig_buf[105]
    iob_jbi_dbg_hi_data_buf_32_32 <= iob_jbi_rptr_0_sig_buf[55]
    iob_jbi_dbg_hi_data_buf_33_33 <= iob_jbi_rptr_0_sig_buf[106]
    iob_jbi_dbg_hi_data_buf_34_34 <= iob_jbi_rptr_0_sig_buf[54]
    iob_jbi_dbg_hi_data_buf_35_35 <= iob_jbi_rptr_0_sig_buf[107]
    iob_jbi_dbg_hi_data_buf_36_36 <= iob_jbi_rptr_0_sig_buf[53]
    iob_jbi_dbg_hi_data_buf_37_37 <= iob_jbi_rptr_0_sig_buf[108]
    iob_jbi_dbg_hi_data_buf_38_38 <= iob_jbi_rptr_0_sig_buf[52]
    iob_jbi_dbg_hi_data_buf_39_39 <= iob_jbi_rptr_0_sig_buf[109]
    iob_jbi_dbg_hi_data_buf_40_40 <= iob_jbi_rptr_0_sig_buf[51]
    iob_jbi_dbg_hi_data_buf_41_41 <= iob_jbi_rptr_0_sig_buf[110]
    iob_jbi_dbg_hi_data_buf_42_42 <= iob_jbi_rptr_0_sig_buf[50]
    iob_jbi_dbg_hi_data_buf_43_43 <= iob_jbi_rptr_0_sig_buf[111]
    iob_jbi_dbg_hi_data_buf_44_44 <= iob_jbi_rptr_0_sig_buf[49]
    iob_jbi_dbg_hi_data_buf_45_45 <= iob_jbi_rptr_0_sig_buf[112]
    iob_jbi_dbg_hi_data_buf_46_46 <= iob_jbi_rptr_0_sig_buf[48]
    iob_jbi_dbg_hi_data_buf_47_47 <= iob_jbi_rptr_0_sig_buf[113]
    iob_jbi_dbg_hi_data_buf <= cat(
      iob_jbi_dbg_hi_data_buf_47_47, iob_jbi_dbg_hi_data_buf_46_46, iob_jbi_dbg_hi_data_buf_45_45,
      iob_jbi_dbg_hi_data_buf_44_44, iob_jbi_dbg_hi_data_buf_43_43, iob_jbi_dbg_hi_data_buf_42_42,
      iob_jbi_dbg_hi_data_buf_41_41, iob_jbi_dbg_hi_data_buf_40_40, iob_jbi_dbg_hi_data_buf_39_39,
      iob_jbi_dbg_hi_data_buf_38_38, iob_jbi_dbg_hi_data_buf_37_37, iob_jbi_dbg_hi_data_buf_36_36,
      iob_jbi_dbg_hi_data_buf_35_35, iob_jbi_dbg_hi_data_buf_34_34, iob_jbi_dbg_hi_data_buf_33_33,
      iob_jbi_dbg_hi_data_buf_32_32, iob_jbi_dbg_hi_data_buf_31_31, iob_jbi_dbg_hi_data_buf_30_30,
      iob_jbi_dbg_hi_data_buf_29_29, iob_jbi_dbg_hi_data_buf_28_28, iob_jbi_dbg_hi_data_buf_27_27,
      iob_jbi_dbg_hi_data_buf_26_26, iob_jbi_dbg_hi_data_buf_25_25, iob_jbi_dbg_hi_data_buf_24_24,
      iob_jbi_dbg_hi_data_buf_23_23, iob_jbi_dbg_hi_data_buf_22_22, iob_jbi_dbg_hi_data_buf_21_21,
      iob_jbi_dbg_hi_data_buf_20_20, iob_jbi_dbg_hi_data_buf_19_19, iob_jbi_dbg_hi_data_buf_18_18,
      iob_jbi_dbg_hi_data_buf_17_17, iob_jbi_dbg_hi_data_buf_16_16, iob_jbi_dbg_hi_data_buf_15_15,
      iob_jbi_dbg_hi_data_buf_14_14, iob_jbi_dbg_hi_data_buf_13_13, iob_jbi_dbg_hi_data_buf_12_12,
      iob_jbi_dbg_hi_data_buf_11_11, iob_jbi_dbg_hi_data_buf_10_10, iob_jbi_dbg_hi_data_buf_9_9,
      iob_jbi_dbg_hi_data_buf_8_8, iob_jbi_dbg_hi_data_buf_7_7, iob_jbi_dbg_hi_data_buf_6_6,
      iob_jbi_dbg_hi_data_buf_5_5, iob_jbi_dbg_hi_data_buf_4_4, iob_jbi_dbg_hi_data_buf_3_3,
      iob_jbi_dbg_hi_data_buf_2_2, iob_jbi_dbg_hi_data_buf_1_1, iob_jbi_dbg_hi_data_buf_0_0
    )
    iob_jbi_spi_data_buf_0_0 <= iob_jbi_rptr_0_sig_buf[62]
    iob_jbi_spi_data_buf_1_1 <= iob_jbi_rptr_0_sig_buf[80]
    iob_jbi_spi_data_buf_2_2 <= iob_jbi_rptr_0_sig_buf[61]
    iob_jbi_spi_data_buf_3_3 <= iob_jbi_rptr_0_sig_buf[81]
    iob_jbi_spi_data_buf <= cat(
      iob_jbi_spi_data_buf_3_3, iob_jbi_spi_data_buf_2_2, iob_jbi_spi_data_buf_1_1,
      iob_jbi_spi_data_buf_0_0
    )
    jbi_iob_spi_data_buf_0_0 <= iob_jbi_rptr_1_sig_buf[133]
    jbi_iob_spi_data_buf_1_1 <= iob_jbi_rptr_1_sig_buf[97]
    jbi_iob_spi_data_buf_2_2 <= iob_jbi_rptr_1_sig_buf[134]
    jbi_iob_spi_data_buf_3_3 <= iob_jbi_rptr_1_sig_buf[96]
    jbi_iob_spi_data_buf <= cat(
      jbi_iob_spi_data_buf_3_3, jbi_iob_spi_data_buf_2_2, jbi_iob_spi_data_buf_1_1,
      jbi_iob_spi_data_buf_0_0
    )
    jbi_iob_pio_data_buf_0_0 <= iob_jbi_rptr_1_sig_buf[124]
    jbi_iob_pio_data_buf_1_1 <= iob_jbi_rptr_1_sig_buf[106]
    jbi_iob_pio_data_buf_2_2 <= iob_jbi_rptr_1_sig_buf[125]
    jbi_iob_pio_data_buf_3_3 <= iob_jbi_rptr_1_sig_buf[105]
    jbi_iob_pio_data_buf_4_4 <= iob_jbi_rptr_1_sig_buf[126]
    jbi_iob_pio_data_buf_5_5 <= iob_jbi_rptr_1_sig_buf[104]
    jbi_iob_pio_data_buf_6_6 <= iob_jbi_rptr_1_sig_buf[127]
    jbi_iob_pio_data_buf_7_7 <= iob_jbi_rptr_1_sig_buf[103]
    jbi_iob_pio_data_buf_8_8 <= iob_jbi_rptr_1_sig_buf[128]
    jbi_iob_pio_data_buf_9_9 <= iob_jbi_rptr_1_sig_buf[102]
    jbi_iob_pio_data_buf_10_10 <= iob_jbi_rptr_1_sig_buf[129]
    jbi_iob_pio_data_buf_11_11 <= iob_jbi_rptr_1_sig_buf[101]
    jbi_iob_pio_data_buf_12_12 <= iob_jbi_rptr_1_sig_buf[130]
    jbi_iob_pio_data_buf_13_13 <= iob_jbi_rptr_1_sig_buf[100]
    jbi_iob_pio_data_buf_14_14 <= iob_jbi_rptr_1_sig_buf[131]
    jbi_iob_pio_data_buf_15_15 <= iob_jbi_rptr_1_sig_buf[99]
    jbi_iob_pio_data_buf <= cat(
      jbi_iob_pio_data_buf_15_15, jbi_iob_pio_data_buf_14_14, jbi_iob_pio_data_buf_13_13,
      jbi_iob_pio_data_buf_12_12, jbi_iob_pio_data_buf_11_11, jbi_iob_pio_data_buf_10_10,
      jbi_iob_pio_data_buf_9_9, jbi_iob_pio_data_buf_8_8, jbi_iob_pio_data_buf_7_7,
      jbi_iob_pio_data_buf_6_6, jbi_iob_pio_data_buf_5_5, jbi_iob_pio_data_buf_4_4,
      jbi_iob_pio_data_buf_3_3, jbi_iob_pio_data_buf_2_2, jbi_iob_pio_data_buf_1_1,
      jbi_iob_pio_data_buf_0_0
    )
    jbi_iob_mondo_data_buf_0_0 <= iob_jbi_rptr_1_sig_buf[111]
    jbi_iob_mondo_data_buf_1_1 <= iob_jbi_rptr_1_sig_buf[120]
    jbi_iob_mondo_data_buf_2_2 <= iob_jbi_rptr_1_sig_buf[110]
    jbi_iob_mondo_data_buf_3_3 <= iob_jbi_rptr_1_sig_buf[121]
    jbi_iob_mondo_data_buf_4_4 <= iob_jbi_rptr_1_sig_buf[109]
    jbi_iob_mondo_data_buf_5_5 <= iob_jbi_rptr_1_sig_buf[122]
    jbi_iob_mondo_data_buf_6_6 <= iob_jbi_rptr_1_sig_buf[108]
    jbi_iob_mondo_data_buf_7_7 <= iob_jbi_rptr_1_sig_buf[123]
    jbi_iob_mondo_data_buf <= cat(
      jbi_iob_mondo_data_buf_7_7, jbi_iob_mondo_data_buf_6_6, jbi_iob_mondo_data_buf_5_5,
      jbi_iob_mondo_data_buf_4_4, jbi_iob_mondo_data_buf_3_3, jbi_iob_mondo_data_buf_2_2,
      jbi_iob_mondo_data_buf_1_1, jbi_iob_mondo_data_buf_0_0
    )
    dram_queue_idle <= cat(dram13_physical_dram_queue_empty, dram02_physical_dram_queue_empty)
    physical_ddr_clock_disagree <= cat(
      pad_ddr3_physical_clock_disagree, pad_ddr2_physical_clock_disagree,
      pad_ddr1_physical_clock_disagree, pad_ddr0_physical_clock_disagree
    )
    ddr0_sot_31_0 <= pad_ddr0_serial_out[31..0]
    ddr0_sot_71_36 <= pad_ddr0_serial_out[71..36]
    ddr0_sot_119_76 <= pad_ddr0_serial_out[119..76]
    ddr0_sot_143_124 <= pad_ddr0_serial_out[143..124]
    ddr0_sot <= cat(
      ddr0_sot_143_124, lit(0, width: 4), ddr0_sot_119_76, lit(0, width: 4), ddr0_sot_71_36,
      lit(0, width: 4), ddr0_sot_31_0
    )
    par_scan_head_0_0 <= pad_dbg_serial_out[1]
    par_scan_head_1_1 <= pad_ddr0_serial_out[32]
    par_scan_head_2_2 <= pad_ddr0_serial_out[34]
    par_scan_head_3_3 <= pad_ddr0_serial_out[72]
    par_scan_head_4_4 <= pad_ddr0_serial_out[74]
    par_scan_head_5_5 <= pad_ddr0_serial_out[120]
    par_scan_head_6_6 <= pad_ddr0_serial_out[122]
    par_scan_head_7_7 <= pad_ddr1_serial_out[0]
    par_scan_head_8_8 <= pad_ddr1_serial_out[2]
    par_scan_head_9_9 <= pad_ddr1_serial_out[48]
    par_scan_head_10_10 <= pad_ddr1_serial_out[50]
    par_scan_head_11_11 <= pad_ddr1_serial_out[88]
    par_scan_head_12_12 <= pad_ddr1_serial_out[90]
    par_scan_head_13_13 <= pad_jbusl_serial_out[52]
    par_scan_head_14_14 <= pad_jbusl_serial_out[48]
    par_scan_head_15_15 <= pad_jbusr_serial_out[38]
    par_scan_head_16_16 <= pad_jbusr_serial_out[34]
    par_scan_head_17_17 <= pad_jbusr_serial_out[13]
    par_scan_head_18_18 <= pad_ddr3_serial_out[74]
    par_scan_head_19_19 <= pad_ddr3_serial_out[72]
    par_scan_head_20_20 <= pad_ddr3_serial_out[50]
    par_scan_head_21_21 <= pad_ddr3_serial_out[48]
    par_scan_head_22_22 <= pad_ddr3_serial_out[34]
    par_scan_head_23_23 <= pad_ddr3_serial_out[32]
    par_scan_head_24_24 <= pad_ddr2_serial_out[90]
    par_scan_head_25_25 <= pad_ddr2_serial_out[88]
    par_scan_head_26_26 <= pad_ddr2_serial_out[66]
    par_scan_head_27_27 <= pad_ddr2_serial_out[64]
    par_scan_head_28_28 <= pad_ddr2_serial_out[34]
    par_scan_head_29_29 <= pad_ddr2_serial_out[32]
    par_scan_head_30_30 <= pad_ddr2_serial_out[16]
    par_scan_head <= cat(
      par_scan_head_30_30, par_scan_head_29_29, par_scan_head_28_28, par_scan_head_27_27,
      par_scan_head_26_26, par_scan_head_25_25, par_scan_head_24_24, par_scan_head_23_23,
      par_scan_head_22_22, par_scan_head_21_21, par_scan_head_20_20, par_scan_head_19_19,
      par_scan_head_18_18, par_scan_head_17_17, par_scan_head_16_16, par_scan_head_15_15,
      par_scan_head_14_14, par_scan_head_13_13, par_scan_head_12_12, par_scan_head_11_11,
      par_scan_head_10_10, par_scan_head_9_9, par_scan_head_8_8, par_scan_head_7_7, par_scan_head_6_6,
      par_scan_head_5_5, par_scan_head_4_4, par_scan_head_3_3, par_scan_head_2_2, par_scan_head_1_1,
      par_scan_head_0_0
    )
    ser_scan_out_0_0 <= pad_dbg_serial_out[0]
    ser_scan_out_1_1 <= pad_ddr0_serial_out[33]
    ser_scan_out_2_2 <= pad_ddr0_serial_out[35]
    ser_scan_out_3_3 <= pad_ddr0_serial_out[73]
    ser_scan_out_4_4 <= pad_ddr0_serial_out[75]
    ser_scan_out_5_5 <= pad_ddr0_serial_out[121]
    ser_scan_out_6_6 <= pad_ddr0_serial_out[123]
    ser_scan_out_7_7 <= pad_ddr1_serial_out[1]
    ser_scan_out_8_8 <= pad_ddr1_serial_out[3]
    ser_scan_out_9_9 <= pad_ddr1_serial_out[49]
    ser_scan_out_10_10 <= pad_ddr1_serial_out[51]
    ser_scan_out_11_11 <= pad_ddr1_serial_out[89]
    ser_scan_out_12_12 <= pad_ddr1_serial_out[91]
    ser_scan_out_13_13 <= pad_jbusl_serial_out[51]
    ser_scan_out_14_14 <= pad_jbusl_serial_out[47]
    ser_scan_out_15_15 <= pad_jbusr_serial_out[37]
    ser_scan_out_16_16 <= pad_jbusr_serial_out[33]
    ser_scan_out_17_17 <= pad_jbusr_serial_out[12]
    ser_scan_out_18_18 <= pad_ddr3_serial_out[75]
    ser_scan_out_19_19 <= pad_ddr3_serial_out[73]
    ser_scan_out_20_20 <= pad_ddr3_serial_out[51]
    ser_scan_out_21_21 <= pad_ddr3_serial_out[49]
    ser_scan_out_22_22 <= pad_ddr3_serial_out[35]
    ser_scan_out_23_23 <= pad_ddr3_serial_out[33]
    ser_scan_out_24_24 <= pad_ddr2_serial_out[91]
    ser_scan_out_25_25 <= pad_ddr2_serial_out[89]
    ser_scan_out_26_26 <= pad_ddr2_serial_out[67]
    ser_scan_out_27_27 <= pad_ddr2_serial_out[65]
    ser_scan_out_28_28 <= pad_ddr2_serial_out[35]
    ser_scan_out_29_29 <= pad_ddr2_serial_out[33]
    ser_scan_out_30_30 <= pad_ddr2_serial_out[17]
    ser_scan_out <= cat(
      ser_scan_out_30_30, ser_scan_out_29_29, ser_scan_out_28_28, ser_scan_out_27_27,
      ser_scan_out_26_26, ser_scan_out_25_25, ser_scan_out_24_24, ser_scan_out_23_23,
      ser_scan_out_22_22, ser_scan_out_21_21, ser_scan_out_20_20, ser_scan_out_19_19,
      ser_scan_out_18_18, ser_scan_out_17_17, ser_scan_out_16_16, ser_scan_out_15_15,
      ser_scan_out_14_14, ser_scan_out_13_13, ser_scan_out_12_12, ser_scan_out_11_11,
      ser_scan_out_10_10, ser_scan_out_9_9, ser_scan_out_8_8, ser_scan_out_7_7, ser_scan_out_6_6,
      ser_scan_out_5_5, ser_scan_out_4_4, ser_scan_out_3_3, ser_scan_out_2_2, ser_scan_out_1_1,
      ser_scan_out_0_0
    )
    ddr0_afi_1_0 <= pad_ddr0_afi[1..0]
    ddr0_afi_31_3 <= pad_ddr0_afi[31..3]
    ddr0_afi_33_33 <= pad_ddr0_afi[33]
    ddr0_afi_71_35 <= pad_ddr0_afi[71..35]
    ddr0_afi_73_73 <= pad_ddr0_afi[73]
    ddr0_afi_101_75 <= pad_ddr0_afi[101..75]
    ddr0_afi_106_103 <= pad_ddr0_afi[106..103]
    ddr0_afi_107_107 <= pad_ddr0_afi[107]
    ddr0_afi_109_109 <= pad_ddr0_afi[109]
    ddr0_afi_111_111 <= pad_ddr0_afi[111]
    ddr0_afi_113_113 <= pad_ddr0_afi[113]
    ddr0_afi_115_115 <= pad_ddr0_afi[115]
    ddr0_afi_117_117 <= pad_ddr0_afi[117]
    ddr0_afi_119_119 <= pad_ddr0_afi[119]
    ddr0_afi_121_121 <= pad_ddr0_afi[121]
    ddr0_afi_123_123 <= pad_ddr0_afi[123]
    ddr0_afi_125_125 <= pad_ddr0_afi[125]
    ddr0_afi_127_127 <= pad_ddr0_afi[127]
    ddr0_afi_129_129 <= pad_ddr0_afi[129]
    ddr0_afi_143_131 <= pad_ddr0_afi[143..131]
    ddr0_afi <= cat(
      ddr0_afi_143_131, lit(0, width: 1), ddr0_afi_129_129, lit(0, width: 1), ddr0_afi_127_127,
      lit(0, width: 1), ddr0_afi_125_125, lit(0, width: 1), ddr0_afi_123_123, lit(0, width: 1),
      ddr0_afi_121_121, lit(0, width: 1), ddr0_afi_119_119, lit(0, width: 1), ddr0_afi_117_117,
      lit(0, width: 1), ddr0_afi_115_115, lit(0, width: 1), ddr0_afi_113_113, lit(0, width: 1),
      ddr0_afi_111_111, lit(0, width: 1), ddr0_afi_109_109, lit(0, width: 1), ddr0_afi_107_107,
      ddr0_afi_106_103, lit(0, width: 1), ddr0_afi_101_75, lit(0, width: 1), ddr0_afi_73_73,
      lit(0, width: 1), ddr0_afi_71_35, lit(0, width: 1), ddr0_afi_33_33, lit(0, width: 1),
      ddr0_afi_31_3, lit(0, width: 1), ddr0_afi_1_0
    )
    afi_rt_data_in_0_0 <= pad_ddr0_afi[2]
    afi_rt_data_in_1_1 <= pad_ddr0_afi[32]
    afi_rt_data_in_2_2 <= pad_ddr0_afi[34]
    afi_rt_data_in_3_3 <= pad_ddr0_afi[72]
    afi_rt_data_in_4_4 <= pad_ddr0_afi[74]
    afi_rt_data_in_5_5 <= pad_ddr0_afi[120]
    afi_rt_data_in_6_6 <= pad_ddr0_afi[122]
    afi_rt_data_in_7_7 <= pad_ddr1_afi[0]
    afi_rt_data_in_8_8 <= pad_ddr1_afi[2]
    afi_rt_data_in_9_9 <= pad_ddr1_afi[48]
    afi_rt_data_in_10_10 <= pad_ddr1_afi[50]
    afi_rt_data_in_11_11 <= pad_ddr1_afi[88]
    afi_rt_data_in_12_12 <= pad_ddr1_afi[90]
    afi_rt_data_in_13_13 <= pad_ddr3_afi[120]
    afi_rt_data_in_14_14 <= pad_ddr3_afi[106]
    afi_rt_data_in_15_15 <= pad_ddr3_afi[104]
    afi_rt_data_in_16_16 <= pad_ddr3_afi[90]
    afi_rt_data_in_17_17 <= pad_ddr3_afi[88]
    afi_rt_data_in_18_18 <= pad_ddr3_afi[74]
    afi_rt_data_in_19_19 <= pad_ddr3_afi[72]
    afi_rt_data_in_20_20 <= pad_ddr3_afi[50]
    afi_rt_data_in_21_21 <= pad_ddr3_afi[48]
    afi_rt_data_in_22_22 <= pad_ddr3_afi[34]
    afi_rt_data_in_23_23 <= pad_ddr3_afi[32]
    afi_rt_data_in_24_24 <= pad_ddr2_afi[90]
    afi_rt_data_in_25_25 <= pad_ddr2_afi[88]
    afi_rt_data_in_26_26 <= pad_ddr2_afi[66]
    afi_rt_data_in_27_27 <= pad_ddr2_afi[64]
    afi_rt_data_in_28_28 <= pad_ddr2_afi[34]
    afi_rt_data_in_29_29 <= pad_ddr2_afi[32]
    afi_rt_data_in_30_30 <= pad_ddr2_afi[16]
    afi_rt_data_in_31_31 <= pad_ddr2_afi[2]
    afi_rt_data_in <= cat(
      afi_rt_data_in_31_31, afi_rt_data_in_30_30, afi_rt_data_in_29_29, afi_rt_data_in_28_28,
      afi_rt_data_in_27_27, afi_rt_data_in_26_26, afi_rt_data_in_25_25, afi_rt_data_in_24_24,
      afi_rt_data_in_23_23, afi_rt_data_in_22_22, afi_rt_data_in_21_21, afi_rt_data_in_20_20,
      afi_rt_data_in_19_19, afi_rt_data_in_18_18, afi_rt_data_in_17_17, afi_rt_data_in_16_16,
      afi_rt_data_in_15_15, afi_rt_data_in_14_14, afi_rt_data_in_13_13, afi_rt_data_in_12_12,
      afi_rt_data_in_11_11, afi_rt_data_in_10_10, afi_rt_data_in_9_9, afi_rt_data_in_8_8,
      afi_rt_data_in_7_7, afi_rt_data_in_6_6, afi_rt_data_in_5_5, afi_rt_data_in_4_4,
      afi_rt_data_in_3_3, afi_rt_data_in_2_2, afi_rt_data_in_1_1, afi_rt_data_in_0_0
    )
    afi_rng_ctl_0_0 <= pad_ddr0_afi[102]
    afi_rng_ctl_1_1 <= pad_ddr0_afi[116]
    afi_rng_ctl_2_2 <= pad_ddr0_afi[118]
    afi_rng_ctl <= cat(afi_rng_ctl_2_2, afi_rng_ctl_1_1, afi_rng_ctl_0_0)
    afi_tsr_tsel_0_0 <= pad_ddr0_afi[112]
    afi_tsr_tsel_1_1 <= pad_ddr0_afi[114]
    afi_tsr_tsel_2_2 <= pad_ddr0_afi[108]
    afi_tsr_tsel_3_3 <= pad_ddr0_afi[110]
    afi_tsr_tsel_4_4 <= pad_ddr0_afi[128]
    afi_tsr_tsel_5_5 <= pad_ddr0_afi[130]
    afi_tsr_tsel_6_6 <= pad_ddr0_afi[124]
    afi_tsr_tsel_7_7 <= pad_ddr0_afi[126]
    afi_tsr_tsel <= cat(
      afi_tsr_tsel_7_7, afi_tsr_tsel_6_6, afi_tsr_tsel_5_5, afi_tsr_tsel_4_4, afi_tsr_tsel_3_3,
      afi_tsr_tsel_2_2, afi_tsr_tsel_1_1, afi_tsr_tsel_0_0
    )
    ddr1_sot_47_4 <= pad_ddr1_serial_out[47..4]
    ddr1_sot_87_52 <= pad_ddr1_serial_out[87..52]
    ddr1_sot_143_92 <= pad_ddr1_serial_out[143..92]
    ddr1_sot <= cat(
      ddr1_sot_143_92, lit(0, width: 4), ddr1_sot_87_52, lit(0, width: 4), ddr1_sot_47_4,
      lit(0, width: 4)
    )
    ddr1_afi_1_1 <= pad_ddr1_afi[1]
    ddr1_afi_3_3 <= pad_ddr1_afi[3]
    ddr1_afi_5_5 <= pad_ddr1_afi[5]
    ddr1_afi_7_7 <= pad_ddr1_afi[7]
    ddr1_afi_9_9 <= pad_ddr1_afi[9]
    ddr1_afi_11_11 <= pad_ddr1_afi[11]
    ddr1_afi_13_13 <= pad_ddr1_afi[13]
    ddr1_afi_15_15 <= pad_ddr1_afi[15]
    ddr1_afi_17_17 <= pad_ddr1_afi[17]
    ddr1_afi_23_19 <= pad_ddr1_afi[23..19]
    ddr1_afi_25_25 <= pad_ddr1_afi[25]
    ddr1_afi_27_27 <= pad_ddr1_afi[27]
    ddr1_afi_29_29 <= pad_ddr1_afi[29]
    ddr1_afi_31_31 <= pad_ddr1_afi[31]
    ddr1_afi_33_33 <= pad_ddr1_afi[33]
    ddr1_afi_39_35 <= pad_ddr1_afi[39..35]
    ddr1_afi_41_41 <= pad_ddr1_afi[41]
    ddr1_afi_43_43 <= pad_ddr1_afi[43]
    ddr1_afi_45_45 <= pad_ddr1_afi[45]
    ddr1_afi_47_47 <= pad_ddr1_afi[47]
    ddr1_afi_49_49 <= pad_ddr1_afi[49]
    ddr1_afi_51_51 <= pad_ddr1_afi[51]
    ddr1_afi_53_53 <= pad_ddr1_afi[53]
    ddr1_afi_63_55 <= pad_ddr1_afi[63..55]
    ddr1_afi_67_65 <= pad_ddr1_afi[67..65]
    ddr1_afi_69_69 <= pad_ddr1_afi[69]
    ddr1_afi_73_71 <= pad_ddr1_afi[73..71]
    ddr1_afi_87_75 <= pad_ddr1_afi[87..75]
    ddr1_afi_89_89 <= pad_ddr1_afi[89]
    ddr1_afi_103_91 <= pad_ddr1_afi[103..91]
    ddr1_afi_143_105 <= pad_ddr1_afi[143..105]
    ddr1_afi <= cat(
      ddr1_afi_143_105, lit(0, width: 1), ddr1_afi_103_91, lit(0, width: 1), ddr1_afi_89_89,
      lit(0, width: 1), ddr1_afi_87_75, lit(0, width: 1), ddr1_afi_73_71, lit(0, width: 1),
      ddr1_afi_69_69, lit(0, width: 1), ddr1_afi_67_65, lit(0, width: 1), ddr1_afi_63_55,
      lit(0, width: 1), ddr1_afi_53_53, lit(0, width: 1), ddr1_afi_51_51, lit(0, width: 1),
      ddr1_afi_49_49, lit(0, width: 1), ddr1_afi_47_47, lit(0, width: 1), ddr1_afi_45_45,
      lit(0, width: 1), ddr1_afi_43_43, lit(0, width: 1), ddr1_afi_41_41, lit(0, width: 1),
      ddr1_afi_39_35, lit(0, width: 1), ddr1_afi_33_33, lit(0, width: 1), ddr1_afi_31_31,
      lit(0, width: 1), ddr1_afi_29_29, lit(0, width: 1), ddr1_afi_27_27, lit(0, width: 1),
      ddr1_afi_25_25, lit(0, width: 1), ddr1_afi_23_19, lit(0, width: 1), ddr1_afi_17_17,
      lit(0, width: 1), ddr1_afi_15_15, lit(0, width: 1), ddr1_afi_13_13, lit(0, width: 1),
      ddr1_afi_11_11, lit(0, width: 1), ddr1_afi_9_9, lit(0, width: 1), ddr1_afi_7_7,
      lit(0, width: 1), ddr1_afi_5_5, lit(0, width: 1), ddr1_afi_3_3, lit(0, width: 1), ddr1_afi_1_1,
      lit(0, width: 1)
    )
    afi_tsr_div_0_0 <= pad_ddr1_afi[4]
    afi_tsr_div_1_1 <= pad_ddr1_afi[6]
    afi_tsr_div_2_2 <= pad_ddr1_afi[8]
    afi_tsr_div_3_3 <= pad_ddr1_afi[10]
    afi_tsr_div_4_4 <= pad_ddr1_afi[12]
    afi_tsr_div_5_5 <= pad_ddr1_afi[14]
    afi_tsr_div_6_6 <= pad_ddr1_afi[24]
    afi_tsr_div_7_7 <= pad_ddr1_afi[26]
    afi_tsr_div_8_8 <= pad_ddr1_afi[28]
    afi_tsr_div <= cat(
      afi_tsr_div_8_8, afi_tsr_div_7_7, afi_tsr_div_6_6, afi_tsr_div_5_5, afi_tsr_div_4_4,
      afi_tsr_div_3_3, afi_tsr_div_2_2, afi_tsr_div_1_1, afi_tsr_div_0_0
    )
    afi_pll_div2_0_0 <= pad_ddr1_afi[42]
    afi_pll_div2_1_1 <= pad_ddr1_afi[44]
    afi_pll_div2_2_2 <= pad_ddr1_afi[46]
    afi_pll_div2_3_3 <= pad_ddr1_afi[52]
    afi_pll_div2_4_4 <= pad_ddr1_afi[54]
    afi_pll_div2_5_5 <= pad_ddr1_afi[68]
    afi_pll_div2 <= cat(
      afi_pll_div2_5_5, afi_pll_div2_4_4, afi_pll_div2_3_3, afi_pll_div2_2_2, afi_pll_div2_1_1,
      afi_pll_div2_0_0
    )
    ddr2_sot_15_0 <= pad_ddr2_serial_out[15..0]
    ddr2_sot_31_18 <= pad_ddr2_serial_out[31..18]
    ddr2_sot_63_36 <= pad_ddr2_serial_out[63..36]
    ddr2_sot_87_68 <= pad_ddr2_serial_out[87..68]
    ddr2_sot_143_92 <= pad_ddr2_serial_out[143..92]
    ddr2_sot <= cat(
      ddr2_sot_143_92, lit(0, width: 4), ddr2_sot_87_68, lit(0, width: 4), ddr2_sot_63_36,
      lit(0, width: 4), ddr2_sot_31_18, lit(0, width: 2), ddr2_sot_15_0
    )
    ddr2_afi_1_0 <= pad_ddr2_afi[1..0]
    ddr2_afi_15_3 <= pad_ddr2_afi[15..3]
    ddr2_afi_31_17 <= pad_ddr2_afi[31..17]
    ddr2_afi_33_33 <= pad_ddr2_afi[33]
    ddr2_afi_63_35 <= pad_ddr2_afi[63..35]
    ddr2_afi_65_65 <= pad_ddr2_afi[65]
    ddr2_afi_87_67 <= pad_ddr2_afi[87..67]
    ddr2_afi_89_89 <= pad_ddr2_afi[89]
    ddr2_afi_143_91 <= pad_ddr2_afi[143..91]
    ddr2_afi <= cat(
      ddr2_afi_143_91, lit(0, width: 1), ddr2_afi_89_89, lit(0, width: 1), ddr2_afi_87_67,
      lit(0, width: 1), ddr2_afi_65_65, lit(0, width: 1), ddr2_afi_63_35, lit(0, width: 1),
      ddr2_afi_33_33, lit(0, width: 1), ddr2_afi_31_17, lit(0, width: 1), ddr2_afi_15_3,
      lit(0, width: 1), ddr2_afi_1_0
    )
    ddr3_sot_31_0 <= pad_ddr3_serial_out[31..0]
    ddr3_sot_47_36 <= pad_ddr3_serial_out[47..36]
    ddr3_sot_71_52 <= pad_ddr3_serial_out[71..52]
    ddr3_sot_143_76 <= pad_ddr3_serial_out[143..76]
    ddr3_sot <= cat(
      ddr3_sot_143_76, lit(0, width: 4), ddr3_sot_71_52, lit(0, width: 4), ddr3_sot_47_36,
      lit(0, width: 4), ddr3_sot_31_0
    )
    ddr3_afi_31_0 <= pad_ddr3_afi[31..0]
    ddr3_afi_33_33 <= pad_ddr3_afi[33]
    ddr3_afi_47_35 <= pad_ddr3_afi[47..35]
    ddr3_afi_49_49 <= pad_ddr3_afi[49]
    ddr3_afi_71_51 <= pad_ddr3_afi[71..51]
    ddr3_afi_73_73 <= pad_ddr3_afi[73]
    ddr3_afi_87_75 <= pad_ddr3_afi[87..75]
    ddr3_afi_89_89 <= pad_ddr3_afi[89]
    ddr3_afi_103_91 <= pad_ddr3_afi[103..91]
    ddr3_afi_105_105 <= pad_ddr3_afi[105]
    ddr3_afi_119_107 <= pad_ddr3_afi[119..107]
    ddr3_afi_143_121 <= pad_ddr3_afi[143..121]
    ddr3_afi <= cat(
      ddr3_afi_143_121, lit(0, width: 1), ddr3_afi_119_107, lit(0, width: 1), ddr3_afi_105_105,
      lit(0, width: 1), ddr3_afi_103_91, lit(0, width: 1), ddr3_afi_89_89, lit(0, width: 1),
      ddr3_afi_87_75, lit(0, width: 1), ddr3_afi_73_73, lit(0, width: 1), ddr3_afi_71_51,
      lit(0, width: 1), ddr3_afi_49_49, lit(0, width: 1), ddr3_afi_47_35, lit(0, width: 1),
      ddr3_afi_33_33, lit(0, width: 1), ddr3_afi_31_0
    )
    physical_jbus_clock_disagree <= cat(
      pad_dbg_physical_clock_disagree, pad_jbusr_physical_clock_disagree,
      pad_jbusl_physical_clock_disagree
    )
    self.J_AD_out <= cat(pad_jbusl_j_ad_out, pad_jbusr_j_ad_out)
    self.J_AD_oe <= cat(pad_jbusl_j_ad_oe, pad_jbusr_j_ad_oe)
    self.J_AD_invalid <= cat(pad_jbusl_j_ad_invalid, pad_jbusr_j_ad_invalid)
    io_jbi_j_ad <= cat(pad_jbusl_io_jbi_j_ad, pad_jbusr_io_jbi_j_ad)
    jbusr_sot_11_0 <= pad_jbusr_serial_out[11..0]
    jbusr_sot_32_14 <= pad_jbusr_serial_out[32..14]
    jbusr_sot_36_35 <= pad_jbusr_serial_out[36..35]
    jbusr_sot_56_39 <= pad_jbusr_serial_out[56..39]
    jbusr_sot <= cat(
      jbusr_sot_56_39, lit(0, width: 2), jbusr_sot_36_35, lit(0, width: 2), jbusr_sot_32_14,
      lit(0, width: 2), jbusr_sot_11_0
    )
    jbusl_sot_46_0 <= pad_jbusl_serial_out[46..0]
    jbusl_sot_50_49 <= pad_jbusl_serial_out[50..49]
    jbusl_sot_70_53 <= pad_jbusl_serial_out[70..53]
    jbusl_sot <= cat(jbusl_sot_70_53, lit(0, width: 2), jbusl_sot_50_49, lit(0, width: 2), jbusl_sot_46_0)
    dbg_sot_70_2 <= pad_dbg_serial_out[70..2]
    dbg_sot <= cat(dbg_sot_70_2, lit(0, width: 2))
    self.SPARE_DBG_PAD_out_0_0 <= pad_dbg_j_ad_out[46]
    self.SPARE_DBG_PAD_out_23_1 <= pad_dbg_j_ad_out[70..48]
    self.SPARE_DBG_PAD_out <= cat(self.SPARE_DBG_PAD_out_23_1, self.SPARE_DBG_PAD_out_0_0)
    self.SPARE_DBG_PAD_oe_0_0 <= pad_dbg_j_ad_oe[46]
    self.SPARE_DBG_PAD_oe_23_1 <= pad_dbg_j_ad_oe[70..48]
    self.SPARE_DBG_PAD_oe <= cat(self.SPARE_DBG_PAD_oe_23_1, self.SPARE_DBG_PAD_oe_0_0)
    self.SPARE_DBG_PAD_invalid_0_0 <= pad_dbg_j_ad_invalid[46]
    self.SPARE_DBG_PAD_invalid_23_1 <= pad_dbg_j_ad_invalid[70..48]
    self.SPARE_DBG_PAD_invalid <= cat(self.SPARE_DBG_PAD_invalid_23_1, self.SPARE_DBG_PAD_invalid_0_0)
    dbg_to_core_unused_46_0 <= pad_dbg_io_jbi_j_ad[46..0]
    dbg_to_core_unused_70_48 <= pad_dbg_io_jbi_j_ad[70..48]
    dbg_to_core_unused <= cat(dbg_to_core_unused_70_48, lit(0, width: 1), dbg_to_core_unused_46_0)
    pcm_io_pmo <= lit(0, width: 1)
    pcm_misc_oe <= lit(0, width: 1)
    unused_ccx_iob_rptri <= lit(0, width: 3)
    unused_iob_ccx_rptr_bufi <= lit(0, width: 10)
    unused_iob_jbi_rptr_1i <= lit(0, width: 95)
    unused_sctag_cpx_rptr_0i <= lit(0, width: 2)
    unused_sctag_cpx_rptr_1i <= lit(0, width: 2)
    unused_sctag_cpx_rptr_2i <= lit(0, width: 2)
    unused_sctag_cpx_rptr_3i <= lit(0, width: 2)
    unused_sctag_pcx_rptr_0i <= lit(0, width: 37)
    unused_sctag_pcx_rptr_1i <= lit(0, width: 37)
    unused_sctag_pcx_rptr_2i <= lit(0, width: 37)
    unused_sctag_pcx_rptr_3i <= lit(0, width: 37)
  end
end
