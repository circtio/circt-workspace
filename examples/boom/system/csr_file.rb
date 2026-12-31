# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/CSRFile.sv:64 (fixed configuration)
class CsrFile < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "CSRFile"
  end

  input :clock
  input :reset
  input :io_ungated_clock
  input :io_interrupts_debug
  input :io_interrupts_mtip
  input :io_interrupts_msip
  input :io_interrupts_meip
  input :io_interrupts_seip
  input :io_hartid
  input :io_rw_addr, width: 12
  input :io_rw_cmd, width: 3
  output :io_rw_rdata, width: 64
  input :io_rw_wdata, width: 64
  input :io_decode_0_inst, width: 32
  output :io_decode_0_fp_illegal
  output :io_decode_0_read_illegal
  output :io_decode_0_write_illegal
  output :io_decode_0_write_flush
  output :io_decode_0_system_illegal
  output :io_csr_stall
  output :io_singleStep
  output :io_status_debug
  output :io_status_dprv, width: 2
  output :io_status_prv, width: 2
  output :io_status_mxr
  output :io_status_sum
  output :io_ptbr_mode, width: 4
  output :io_ptbr_ppn, width: 44
  output :io_evec, width: 40
  input :io_exception
  input :io_retire
  input :io_cause, width: 64
  input :io_pc, width: 40
  input :io_tval, width: 40
  output :io_fcsr_rm, width: 3
  input :io_fcsr_flags_valid
  input :io_fcsr_flags_bits, width: 5
  input :io_set_fs_dirty
  output :io_interrupt
  output :io_interrupt_cause, width: 64
  output :io_pmp_0_cfg_l
  output :io_pmp_0_cfg_a, width: 2
  output :io_pmp_0_cfg_x
  output :io_pmp_0_cfg_w
  output :io_pmp_0_cfg_r
  output :io_pmp_0_addr, width: 30
  output :io_pmp_0_mask, width: 32
  output :io_pmp_1_cfg_l
  output :io_pmp_1_cfg_a, width: 2
  output :io_pmp_1_cfg_x
  output :io_pmp_1_cfg_w
  output :io_pmp_1_cfg_r
  output :io_pmp_1_addr, width: 30
  output :io_pmp_1_mask, width: 32
  output :io_pmp_2_cfg_l
  output :io_pmp_2_cfg_a, width: 2
  output :io_pmp_2_cfg_x
  output :io_pmp_2_cfg_w
  output :io_pmp_2_cfg_r
  output :io_pmp_2_addr, width: 30
  output :io_pmp_2_mask, width: 32
  output :io_pmp_3_cfg_l
  output :io_pmp_3_cfg_a, width: 2
  output :io_pmp_3_cfg_x
  output :io_pmp_3_cfg_w
  output :io_pmp_3_cfg_r
  output :io_pmp_3_addr, width: 30
  output :io_pmp_3_mask, width: 32
  output :io_pmp_4_cfg_l
  output :io_pmp_4_cfg_a, width: 2
  output :io_pmp_4_cfg_x
  output :io_pmp_4_cfg_w
  output :io_pmp_4_cfg_r
  output :io_pmp_4_addr, width: 30
  output :io_pmp_4_mask, width: 32
  output :io_pmp_5_cfg_l
  output :io_pmp_5_cfg_a, width: 2
  output :io_pmp_5_cfg_x
  output :io_pmp_5_cfg_w
  output :io_pmp_5_cfg_r
  output :io_pmp_5_addr, width: 30
  output :io_pmp_5_mask, width: 32
  output :io_pmp_6_cfg_l
  output :io_pmp_6_cfg_a, width: 2
  output :io_pmp_6_cfg_x
  output :io_pmp_6_cfg_w
  output :io_pmp_6_cfg_r
  output :io_pmp_6_addr, width: 30
  output :io_pmp_6_mask, width: 32
  output :io_pmp_7_cfg_l
  output :io_pmp_7_cfg_a, width: 2
  output :io_pmp_7_cfg_x
  output :io_pmp_7_cfg_w
  output :io_pmp_7_cfg_r
  output :io_pmp_7_addr, width: 30
  output :io_pmp_7_mask, width: 32
  output :io_counters_0_eventSel, width: 64
  input :io_counters_0_inc
  output :io_counters_1_eventSel, width: 64
  input :io_counters_1_inc
  output :io_customCSRs_0_value, width: 64

  wire :set_fs_dirty
  wire :_io_rw_rdata_T_298, width: 64
  wire :io_status_cease_r
  wire :io_singleStep_0
  wire :reg_mstatus_prv, width: 2
  wire :reg_mstatus_v
  wire :reg_mstatus_mpv
  wire :reg_mstatus_gva
  wire :reg_mstatus_tsr
  wire :reg_mstatus_tw
  wire :reg_mstatus_tvm
  wire :reg_mstatus_mxr
  wire :reg_mstatus_sum
  wire :reg_mstatus_mprv
  wire :reg_mstatus_fs, width: 2
  wire :reg_mstatus_mpp, width: 2
  wire :reg_mstatus_spp
  wire :reg_mstatus_mpie
  wire :reg_mstatus_spie
  wire :reg_mstatus_mie
  wire :reg_mstatus_sie
  wire :reg_dcsr_ebreakm
  wire :reg_dcsr_ebreaks
  wire :reg_dcsr_ebreaku
  wire :reg_dcsr_cause, width: 3
  wire :reg_dcsr_v
  wire :reg_dcsr_step
  wire :reg_dcsr_prv, width: 2
  wire :reg_debug
  wire :reg_dpc, width: 40
  wire :reg_dscratch0, width: 64
  wire :reg_singleStepped
  wire :reg_pmp_0_cfg_l
  wire :reg_pmp_0_cfg_a, width: 2
  wire :reg_pmp_0_cfg_x
  wire :reg_pmp_0_cfg_w
  wire :reg_pmp_0_cfg_r
  wire :reg_pmp_0_addr, width: 30
  wire :reg_pmp_1_cfg_l
  wire :reg_pmp_1_cfg_a, width: 2
  wire :reg_pmp_1_cfg_x
  wire :reg_pmp_1_cfg_w
  wire :reg_pmp_1_cfg_r
  wire :reg_pmp_1_addr, width: 30
  wire :reg_pmp_2_cfg_l
  wire :reg_pmp_2_cfg_a, width: 2
  wire :reg_pmp_2_cfg_x
  wire :reg_pmp_2_cfg_w
  wire :reg_pmp_2_cfg_r
  wire :reg_pmp_2_addr, width: 30
  wire :reg_pmp_3_cfg_l
  wire :reg_pmp_3_cfg_a, width: 2
  wire :reg_pmp_3_cfg_x
  wire :reg_pmp_3_cfg_w
  wire :reg_pmp_3_cfg_r
  wire :reg_pmp_3_addr, width: 30
  wire :reg_pmp_4_cfg_l
  wire :reg_pmp_4_cfg_a, width: 2
  wire :reg_pmp_4_cfg_x
  wire :reg_pmp_4_cfg_w
  wire :reg_pmp_4_cfg_r
  wire :reg_pmp_4_addr, width: 30
  wire :reg_pmp_5_cfg_l
  wire :reg_pmp_5_cfg_a, width: 2
  wire :reg_pmp_5_cfg_x
  wire :reg_pmp_5_cfg_w
  wire :reg_pmp_5_cfg_r
  wire :reg_pmp_5_addr, width: 30
  wire :reg_pmp_6_cfg_l
  wire :reg_pmp_6_cfg_a, width: 2
  wire :reg_pmp_6_cfg_x
  wire :reg_pmp_6_cfg_w
  wire :reg_pmp_6_cfg_r
  wire :reg_pmp_6_addr, width: 30
  wire :reg_pmp_7_cfg_l
  wire :reg_pmp_7_cfg_a, width: 2
  wire :reg_pmp_7_cfg_x
  wire :reg_pmp_7_cfg_w
  wire :reg_pmp_7_cfg_r
  wire :reg_pmp_7_addr, width: 30
  wire :reg_mie, width: 64
  wire :reg_mideleg, width: 64
  wire :_GEN, width: 9
  wire :_GEN_0, width: 16
  wire :_GEN_1, width: 64
  wire :reg_medeleg, width: 64
  wire :_GEN_2, width: 64
  wire :reg_mip_seip
  wire :reg_mip_stip
  wire :reg_mip_ssip
  wire :reg_mepc, width: 40
  wire :reg_mcause, width: 64
  wire :reg_mtval, width: 40
  wire :reg_mscratch, width: 64
  wire :reg_mtvec, width: 32
  wire :reg_menvcfg_fiom
  wire :reg_senvcfg_fiom
  wire :reg_mcounteren, width: 32
  wire :_GEN_3, width: 32
  wire :reg_scounteren, width: 32
  wire :_GEN_4, width: 32
  wire :reg_vsstatus_spp
  wire :reg_vsepc, width: 40
  wire :reg_sepc, width: 40
  wire :reg_scause, width: 64
  wire :reg_stval, width: 40
  wire :reg_sscratch, width: 64
  wire :reg_stvec, width: 39
  wire :reg_satp_mode, width: 4
  wire :reg_satp_ppn, width: 44
  wire :reg_wfi
  wire :reg_fflags, width: 5
  wire :reg_frm, width: 3
  wire :reg_mcountinhibit, width: 5
  wire :small_0, width: 6
  wire :large_0, width: 58
  wire :value, width: 64
  wire :small_1, width: 6
  wire :large_1, width: 58
  wire :value_1, width: 64
  wire :reg_hpmevent_0, width: 64
  wire :reg_hpmevent_1, width: 64
  wire :small_2, width: 6
  wire :large_2, width: 34
  wire :value_2, width: 40
  wire :small_3, width: 6
  wire :large_3, width: 34
  wire :value_3, width: 40
  wire :read_mip, width: 16
  wire :_GEN_5, width: 16
  wire :m_interrupts, width: 16
  wire :s_interrupts, width: 16
  wire :_GEN_6, width: 30
  wire :_GEN_7, width: 30
  wire :_GEN_8, width: 30
  wire :_GEN_9, width: 30
  wire :_GEN_10, width: 30
  wire :_GEN_11, width: 30
  wire :_GEN_12, width: 30
  wire :_GEN_13, width: 30
  wire :_read_mtvec_T_5, width: 32
  wire :_read_stvec_T_5, width: 39
  wire :_io_evec_T_20, width: 40
  wire :_GEN_14, width: 2
  wire :_read_mapping_T_6, width: 40
  wire :_io_evec_T_10, width: 40
  wire :_GEN_15, width: 2
  wire :_debug_csrs_T_4, width: 40
  wire :_io_evec_T, width: 40
  wire :_GEN_16, width: 2
  wire :_GEN_17, width: 40
  wire :reg_custom_0, width: 64
  wire :decoded_addr_decoded_decoded_invInputs, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T, width: 11
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_1, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_2, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_3, width: 10
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_4, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_5, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_6, width: 11
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_7, width: 9
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_8, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_9, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_10, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_11, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_12, width: 10
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_13, width: 5
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_14, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_16, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_17, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_18, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_19, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_20, width: 11
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_21, width: 9
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_22, width: 11
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_23, width: 11
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_24, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_52, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_53, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_54, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_55, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_56, width: 10
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_57, width: 11
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_59, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_60, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_61, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_62, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_63, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_64, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_65, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_66, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_79, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_80, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_81, width: 11
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_82, width: 6
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_83, width: 11
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_84, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_85, width: 12
  wire :_decoded_addr_decoded_decoded_andMatrixOutputs_T_86, width: 12
  wire :_wdata_T_2, width: 64
  wire :_wdata_T_6, width: 64
  wire :system_insn
  wire :_GEN_18, width: 12
  wire :insn_call
  wire :insn_break
  wire :insn_ret
  wire :decoded_invInputs_1, width: 30
  wire :_decoded_orMatrixOutputs_T_10, width: 2
  wire :allow_sfence_vma
  wire :_GEN_19, width: 32
  wire :_io_decode_0_virtual_access_illegal_T_3, width: 32
  wire :_io_decode_0_virtual_access_illegal_T_11, width: 32
  wire :io_decode_0_fp_illegal_0
  wire :io_decode_0_fp_csr_invInputs, width: 4
  wire :_io_decode_0_virtual_access_illegal_T_24
  wire :csr_exists
  wire :_io_decode_0_system_illegal_T
  wire :io_decode_0_read_illegal_invInputs, width: 6
  wire :io_decode_0_write_flush_addr_m, width: 12
  wire :cause, width: 64
  wire :_causeIsDebugTrigger_T_2
  wire :causeIsDebugInt
  wire :causeIsDebugTrigger
  wire :_causeIsDebugBreak_T_4, width: 4
  wire :trapToDebug
  wire :_GEN_20, width: 64
  wire :_delegate_T_3, width: 64
  wire :_delegate_T_5, width: 64
  wire :delegate
  wire :_delegateVS_T_2, width: 64
  wire :_delegateVS_T_4, width: 64
  wire :delegateVS
  wire :notDebugTVec_base, width: 40
  wire :exception
  wire :_GEN_21
  wire :_GEN_22, width: 2
  wire :_io_evec_T_5, width: 40
  wire :_GEN_23
  wire :ret_prv, width: 2
  wire :io_csr_stall_0
  wire :_io_rw_rdata_T_155, width: 64
  wire :_io_rw_rdata_T_161, width: 64
  wire :_io_rw_rdata_T_165, width: 64
  wire :_GEN_24, width: 5
  wire :_GEN_25, width: 8
  wire :_io_rw_rdata_T_172, width: 64
  wire :_io_rw_rdata_T_175, width: 64
  wire :_GEN_26, width: 40
  wire :_io_rw_rdata_T_271, width: 64
  wire :_io_rw_rdata_T_277, width: 64
  wire :_GEN_27, width: 30
  wire :_csr_wen_T_4
  wire :_GEN_29, width: 6
  wire :nextSmall, width: 7
  wire :_GEN_30
  wire :_GEN_31
  wire :_GEN_32
  wire :_GEN_33
  wire :_GEN_34, width: 64
  wire :_GEN_35, width: 16
  wire :nextSmall_2, width: 7
  wire :nextSmall_3, width: 7
  wire :wdata, width: 64
  wire :epc, width: 40
  wire :tval, width: 40
  wire :_GEN_36
  wire :_GEN_37
  wire :_GEN_38
  wire :_GEN_39
  wire :_new_mip_WIRE, width: 9
  wire :_GEN_40, width: 40
  wire :_new_dcsr_WIRE, width: 32
  wire :_GEN_41, width: 40
  wire :_GEN_42, width: 5
  wire :_GEN_43
  wire :_newCfg_WIRE, width: 8
  wire :_GEN_44
  wire :_GEN_45, width: 30
  wire :_newCfg_WIRE_1, width: 8
  wire :_GEN_46
  wire :_newCfg_WIRE_2, width: 8
  wire :_GEN_47
  wire :_newCfg_WIRE_3, width: 8
  wire :_GEN_48
  wire :_newCfg_WIRE_4, width: 8
  wire :_GEN_49
  wire :_newCfg_WIRE_5, width: 8
  wire :_GEN_50
  wire :_newCfg_WIRE_6, width: 8
  wire :_GEN_51
  wire :_GEN_52
  wire :_newCfg_T_49, width: 8
  wire :_GEN_53
  wire :_GEN_54
  wire :_GEN_55
  wire :_GEN_56
  wire :nextSmall_1, width: 7

  sequential clock: :clock do
    _reg_mstatus_prv_1 = mux(exception, mux(trapToDebug, mux(reg_debug, reg_mstatus_prv, lit(3, width: 2)), _GEN_22), reg_mstatus_prv)
    _reg_mstatus_prv_2 = mux((mux(insn_ret, ret_prv, _reg_mstatus_prv_1) == lit(2, width: 2)), lit(0, width: 2), mux(insn_ret, ret_prv, _reg_mstatus_prv_1))
    reg_mstatus_prv <= mux(reset, lit(3, width: 2), _reg_mstatus_prv_2)
    _reg_mstatus_v_3 = ((~insn_ret) & mux(exception, mux(trapToDebug, (reg_debug & reg_mstatus_v), delegateVS), reg_mstatus_v))
    reg_mstatus_v <= mux(reset, lit(0, width: 1), _reg_mstatus_v_3)
    reg_mstatus_mpv <= mux(reset, lit(0, width: 1), (_GEN_32 & mux(_GEN_39, reg_mstatus_mpv, reg_mstatus_v)))
    reg_mstatus_gva <= mux(reset, lit(0, width: 1), (_GEN_39 & reg_mstatus_gva))
    reg_mstatus_tsr <= mux(reset, lit(0, width: 1), mux(_GEN_33, wdata[22], reg_mstatus_tsr))
    reg_mstatus_tw <= mux(reset, lit(0, width: 1), mux(_GEN_33, wdata[21], reg_mstatus_tw))
    reg_mstatus_tvm <= mux(reset, lit(0, width: 1), mux(_GEN_33, wdata[20], reg_mstatus_tvm))
    _reg_mstatus_mxr_4 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_14), wdata[19], reg_mstatus_mxr)
    _reg_mstatus_mxr_5 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_3), wdata[19], _reg_mstatus_mxr_4)
    reg_mstatus_mxr <= mux(reset, lit(0, width: 1), mux(_csr_wen_T_4, _reg_mstatus_mxr_5, reg_mstatus_mxr))
    _reg_mstatus_sum_6 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_14), wdata[18], reg_mstatus_sum)
    _reg_mstatus_sum_7 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_3), wdata[18], _reg_mstatus_sum_6)
    reg_mstatus_sum <= mux(reset, lit(0, width: 1), mux(_csr_wen_T_4, _reg_mstatus_sum_7, reg_mstatus_sum))
    reg_mstatus_mprv <= mux(reset, lit(0, width: 1), mux(_GEN_33, wdata[17], ((~(insn_ret & (~ret_prv[1]))) & reg_mstatus_mprv)))
    _reg_mstatus_fs_8 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_14), wdata[14..13], mux(set_fs_dirty, lit(3, width: 2), reg_mstatus_fs))
    _reg_mstatus_fs_9 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_3), wdata[14..13], _reg_mstatus_fs_8)
    reg_mstatus_fs <= mux(reset, lit(0, width: 2), mux(_csr_wen_T_4, _reg_mstatus_fs_9, mux(set_fs_dirty, lit(3, width: 2), reg_mstatus_fs)))
    _reg_mstatus_mpp_10 = mux(_GEN_33, mux((wdata[12..11] == lit(2, width: 2)), lit(0, width: 2), wdata[12..11]), mux(_GEN_32, mux(_GEN_39, reg_mstatus_mpp, reg_mstatus_prv), lit(0, width: 2)))
    reg_mstatus_mpp <= mux(reset, lit(3, width: 2), _reg_mstatus_mpp_10)
    _reg_mstatus_spp_11 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_3), wdata[8], mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_14), wdata[8], _GEN_56))
    reg_mstatus_spp <= mux(reset, lit(0, width: 1), mux(_csr_wen_T_4, _reg_mstatus_spp_11, _GEN_56))
    _reg_mstatus_mpie_12 = mux(_GEN_33, wdata[7], ((insn_ret & (~_GEN_31)) | mux(_GEN_39, reg_mstatus_mpie, reg_mstatus_mie)))
    reg_mstatus_mpie <= mux(reset, lit(0, width: 1), _reg_mstatus_mpie_12)
    _reg_mstatus_spie_13 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_3), wdata[5], mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_14), wdata[5], _GEN_55))
    reg_mstatus_spie <= mux(reset, lit(0, width: 1), mux(_csr_wen_T_4, _reg_mstatus_spie_13, _GEN_55))
    reg_mstatus_mie <= mux(reset, lit(0, width: 1), mux(_GEN_33, wdata[3], mux(_GEN_32, (_GEN_39 & reg_mstatus_mie), reg_mstatus_mpie)))
    _reg_mstatus_sie_14 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_3), wdata[1], mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_14), wdata[1], _GEN_54))
    reg_mstatus_sie <= mux(reset, lit(0, width: 1), mux(_csr_wen_T_4, _reg_mstatus_sie_14, _GEN_54))
    _reg_dcsr_ebreakm_15 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_79)), _new_dcsr_WIRE[15], reg_dcsr_ebreakm)
    reg_dcsr_ebreakm <= mux(reset, lit(0, width: 1), _reg_dcsr_ebreakm_15)
    _reg_dcsr_ebreaks_16 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_79)), _new_dcsr_WIRE[13], reg_dcsr_ebreaks)
    reg_dcsr_ebreaks <= mux(reset, lit(0, width: 1), _reg_dcsr_ebreaks_16)
    _reg_dcsr_ebreaku_17 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_79)), _new_dcsr_WIRE[12], reg_dcsr_ebreaku)
    reg_dcsr_ebreaku <= mux(reset, lit(0, width: 1), _reg_dcsr_ebreaku_17)
    _reg_dcsr_cause_18 = mux(causeIsDebugInt, lit(3, width: 2), mux(causeIsDebugTrigger, lit(2, width: 2), lit(1, width: 2)))
    _reg_dcsr_cause_19 = mux(_GEN_36, mux(reg_singleStepped, lit(4, width: 3), cat(lit(0, width: 1), _reg_dcsr_cause_18)), reg_dcsr_cause)
    reg_dcsr_cause <= mux(reset, lit(0, width: 3), _reg_dcsr_cause_19)
    reg_dcsr_v <= mux(reset, lit(0, width: 1), mux(_GEN_36, reg_mstatus_v, reg_dcsr_v))
    _reg_dcsr_step_20 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_79)), _new_dcsr_WIRE[2], reg_dcsr_step)
    reg_dcsr_step <= mux(reset, lit(0, width: 1), _reg_dcsr_step_20)
    _reg_dcsr_prv_21 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_79)), mux((_new_dcsr_WIRE[1..0] == lit(2, width: 2)), lit(0, width: 2), _new_dcsr_WIRE[1..0]), mux(_GEN_36, reg_mstatus_prv, reg_dcsr_prv))
    reg_dcsr_prv <= mux(reset, lit(3, width: 2), _reg_dcsr_prv_21)
    reg_debug <= mux(reset, lit(0, width: 1), ((((~insn_ret) | (~io_rw_addr[9])) | (~_GEN_23)) & (_GEN_36 | reg_debug)))
    reg_pmp_0_cfg_l <= mux(reset, lit(0, width: 1), mux(_GEN_44, _newCfg_WIRE[7], reg_pmp_0_cfg_l))
    reg_pmp_0_cfg_a <= mux(reset, lit(0, width: 2), mux(_GEN_44, _newCfg_WIRE[4..3], reg_pmp_0_cfg_a))
    reg_pmp_1_cfg_l <= mux(reset, lit(0, width: 1), mux(_GEN_46, _newCfg_WIRE_1[7], reg_pmp_1_cfg_l))
    reg_pmp_1_cfg_a <= mux(reset, lit(0, width: 2), mux(_GEN_46, _newCfg_WIRE_1[4..3], reg_pmp_1_cfg_a))
    reg_pmp_2_cfg_l <= mux(reset, lit(0, width: 1), mux(_GEN_47, _newCfg_WIRE_2[7], reg_pmp_2_cfg_l))
    reg_pmp_2_cfg_a <= mux(reset, lit(0, width: 2), mux(_GEN_47, _newCfg_WIRE_2[4..3], reg_pmp_2_cfg_a))
    reg_pmp_3_cfg_l <= mux(reset, lit(0, width: 1), mux(_GEN_48, _newCfg_WIRE_3[7], reg_pmp_3_cfg_l))
    reg_pmp_3_cfg_a <= mux(reset, lit(0, width: 2), mux(_GEN_48, _newCfg_WIRE_3[4..3], reg_pmp_3_cfg_a))
    reg_pmp_4_cfg_l <= mux(reset, lit(0, width: 1), mux(_GEN_49, _newCfg_WIRE_4[7], reg_pmp_4_cfg_l))
    reg_pmp_4_cfg_a <= mux(reset, lit(0, width: 2), mux(_GEN_49, _newCfg_WIRE_4[4..3], reg_pmp_4_cfg_a))
    reg_pmp_5_cfg_l <= mux(reset, lit(0, width: 1), mux(_GEN_50, _newCfg_WIRE_5[7], reg_pmp_5_cfg_l))
    reg_pmp_5_cfg_a <= mux(reset, lit(0, width: 2), mux(_GEN_50, _newCfg_WIRE_5[4..3], reg_pmp_5_cfg_a))
    reg_pmp_6_cfg_l <= mux(reset, lit(0, width: 1), mux(_GEN_51, _newCfg_WIRE_6[7], reg_pmp_6_cfg_l))
    reg_pmp_6_cfg_a <= mux(reset, lit(0, width: 2), mux(_GEN_51, _newCfg_WIRE_6[4..3], reg_pmp_6_cfg_a))
    reg_pmp_7_cfg_l <= mux(reset, lit(0, width: 1), mux(_GEN_53, _newCfg_T_49[7], reg_pmp_7_cfg_l))
    reg_pmp_7_cfg_a <= mux(reset, lit(0, width: 2), mux(_GEN_53, _newCfg_T_49[4..3], reg_pmp_7_cfg_a))
    _reg_mcause_22 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_54)), (wdata & lit(0x800000000000000f, width: 64)), mux(_GEN_39, reg_mcause, cause))
    reg_mcause <= mux(reset, lit(0, width: 64), _reg_mcause_22)
    _reg_mtvec_23 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_19)), _new_dcsr_WIRE, reg_mtvec)
    reg_mtvec <= mux(reset, lit(0, width: 32), _reg_mtvec_23)
    _reg_menvcfg_fiom_24 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_21)), wdata[0], reg_menvcfg_fiom)
    reg_menvcfg_fiom <= mux(reset, lit(0, width: 1), _reg_menvcfg_fiom_24)
    _reg_senvcfg_fiom_25 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_7)), wdata[0], reg_senvcfg_fiom)
    reg_senvcfg_fiom <= mux(reset, lit(0, width: 1), _reg_senvcfg_fiom_25)
    reg_satp_mode <= mux(reset, lit(0, width: 4), mux(_GEN_43, cat(wdata[63], lit(0, width: 3)), reg_satp_mode))
    _reg_mcountinhibit_26 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_22)), (_GEN_42 & lit(29, width: 5)), reg_mcountinhibit)
    reg_mcountinhibit <= mux(reset, lit(0, width: 5), _reg_mcountinhibit_26)
    _small_0_27 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_84)), _GEN_29, mux(reg_mcountinhibit[2], small_0, nextSmall[5..0]))
    small_0 <= mux(reset, lit(0, width: 6), _small_0_27)
    _large_0_28 = mux((nextSmall[6] & (~reg_mcountinhibit[2])), (large_0 + lit(1, width: 58)).resize(58), large_0)
    _large_0_29 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_84)), (_wdata_T_2[63..6] & _wdata_T_6[63..6]), _large_0_28)
    large_0 <= mux(reset, lit(0, width: 58), _large_0_29)
    _reg_hpmevent_0_30 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_23)), _GEN_34, reg_hpmevent_0)
    reg_hpmevent_0 <= mux(reset, lit(0, width: 64), _reg_hpmevent_0_30)
    _reg_hpmevent_1_31 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_24)), _GEN_34, reg_hpmevent_1)
    reg_hpmevent_1 <= mux(reset, lit(0, width: 64), _reg_hpmevent_1_31)
    _reg_custom_0_32 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_82)), ((wdata & lit(8, width: 64)) | (reg_custom_0 & lit(0xfffffffffffffff7, width: 64))), reg_custom_0)
    reg_custom_0 <= mux(reset, lit(0, width: 64), _reg_custom_0_32)
    _io_status_cease_r_33 = cat(
      io_rw_addr[2], _GEN_18[3], _GEN_18[4], _GEN_18[5], _GEN_18[6], _GEN_18[7], io_rw_addr[8],
      io_rw_addr[9], _GEN_18[10], _GEN_18[11]
    )
    io_status_cease_r <= mux(reset, lit(0, width: 1), ((system_insn & reduce_and(_io_status_cease_r_33)) | io_status_cease_r))
    reg_dpc <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_80)), _GEN_40, mux(_GEN_36, epc, reg_dpc))
    reg_dscratch0 <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_81)), wdata, reg_dscratch0)
    reg_singleStepped <= (io_singleStep_0 & ((io_retire | exception) | reg_singleStepped))
    reg_pmp_0_cfg_x <= mux(_GEN_44, _newCfg_WIRE[2], reg_pmp_0_cfg_x)
    reg_pmp_0_cfg_w <= mux(_GEN_44, (_newCfg_WIRE[1] & _newCfg_WIRE[0]), reg_pmp_0_cfg_w)
    reg_pmp_0_cfg_r <= mux(_GEN_44, _newCfg_WIRE[0], reg_pmp_0_cfg_r)
    _reg_pmp_0_addr_34 = ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_59)) & (~(reg_pmp_0_cfg_l | ((reg_pmp_1_cfg_l & (~reg_pmp_1_cfg_a[1])) & reg_pmp_1_cfg_a[0]))))
    reg_pmp_0_addr <= mux(_reg_pmp_0_addr_34, _GEN_45, reg_pmp_0_addr)
    reg_pmp_1_cfg_x <= mux(_GEN_46, _newCfg_WIRE_1[2], reg_pmp_1_cfg_x)
    reg_pmp_1_cfg_w <= mux(_GEN_46, (_newCfg_WIRE_1[1] & _newCfg_WIRE_1[0]), reg_pmp_1_cfg_w)
    reg_pmp_1_cfg_r <= mux(_GEN_46, _newCfg_WIRE_1[0], reg_pmp_1_cfg_r)
    _reg_pmp_1_addr_35 = ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_60)) & (~(reg_pmp_1_cfg_l | ((reg_pmp_2_cfg_l & (~reg_pmp_2_cfg_a[1])) & reg_pmp_2_cfg_a[0]))))
    reg_pmp_1_addr <= mux(_reg_pmp_1_addr_35, _GEN_45, reg_pmp_1_addr)
    reg_pmp_2_cfg_x <= mux(_GEN_47, _newCfg_WIRE_2[2], reg_pmp_2_cfg_x)
    reg_pmp_2_cfg_w <= mux(_GEN_47, (_newCfg_WIRE_2[1] & _newCfg_WIRE_2[0]), reg_pmp_2_cfg_w)
    reg_pmp_2_cfg_r <= mux(_GEN_47, _newCfg_WIRE_2[0], reg_pmp_2_cfg_r)
    _reg_pmp_2_addr_36 = ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_61)) & (~(reg_pmp_2_cfg_l | ((reg_pmp_3_cfg_l & (~reg_pmp_3_cfg_a[1])) & reg_pmp_3_cfg_a[0]))))
    reg_pmp_2_addr <= mux(_reg_pmp_2_addr_36, _GEN_45, reg_pmp_2_addr)
    reg_pmp_3_cfg_x <= mux(_GEN_48, _newCfg_WIRE_3[2], reg_pmp_3_cfg_x)
    reg_pmp_3_cfg_w <= mux(_GEN_48, (_newCfg_WIRE_3[1] & _newCfg_WIRE_3[0]), reg_pmp_3_cfg_w)
    reg_pmp_3_cfg_r <= mux(_GEN_48, _newCfg_WIRE_3[0], reg_pmp_3_cfg_r)
    _reg_pmp_3_addr_37 = ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_62)) & (~(reg_pmp_3_cfg_l | ((reg_pmp_4_cfg_l & (~reg_pmp_4_cfg_a[1])) & reg_pmp_4_cfg_a[0]))))
    reg_pmp_3_addr <= mux(_reg_pmp_3_addr_37, _GEN_45, reg_pmp_3_addr)
    reg_pmp_4_cfg_x <= mux(_GEN_49, _newCfg_WIRE_4[2], reg_pmp_4_cfg_x)
    reg_pmp_4_cfg_w <= mux(_GEN_49, (_newCfg_WIRE_4[1] & _newCfg_WIRE_4[0]), reg_pmp_4_cfg_w)
    reg_pmp_4_cfg_r <= mux(_GEN_49, _newCfg_WIRE_4[0], reg_pmp_4_cfg_r)
    _reg_pmp_4_addr_38 = ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_63)) & (~(reg_pmp_4_cfg_l | ((reg_pmp_5_cfg_l & (~reg_pmp_5_cfg_a[1])) & reg_pmp_5_cfg_a[0]))))
    reg_pmp_4_addr <= mux(_reg_pmp_4_addr_38, _GEN_45, reg_pmp_4_addr)
    reg_pmp_5_cfg_x <= mux(_GEN_50, _newCfg_WIRE_5[2], reg_pmp_5_cfg_x)
    reg_pmp_5_cfg_w <= mux(_GEN_50, (_newCfg_WIRE_5[1] & _newCfg_WIRE_5[0]), reg_pmp_5_cfg_w)
    reg_pmp_5_cfg_r <= mux(_GEN_50, _newCfg_WIRE_5[0], reg_pmp_5_cfg_r)
    _reg_pmp_5_addr_39 = ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_64)) & (~(reg_pmp_5_cfg_l | ((reg_pmp_6_cfg_l & (~reg_pmp_6_cfg_a[1])) & reg_pmp_6_cfg_a[0]))))
    reg_pmp_5_addr <= mux(_reg_pmp_5_addr_39, _GEN_45, reg_pmp_5_addr)
    reg_pmp_6_cfg_x <= mux(_GEN_51, _newCfg_WIRE_6[2], reg_pmp_6_cfg_x)
    reg_pmp_6_cfg_w <= mux(_GEN_51, (_newCfg_WIRE_6[1] & _newCfg_WIRE_6[0]), reg_pmp_6_cfg_w)
    reg_pmp_6_cfg_r <= mux(_GEN_51, _newCfg_WIRE_6[0], reg_pmp_6_cfg_r)
    _reg_pmp_6_addr_40 = ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_65)) & (~(reg_pmp_6_cfg_l | _GEN_52)))
    reg_pmp_6_addr <= mux(_reg_pmp_6_addr_40, _GEN_45, reg_pmp_6_addr)
    reg_pmp_7_cfg_x <= mux(_GEN_53, _newCfg_T_49[2], reg_pmp_7_cfg_x)
    reg_pmp_7_cfg_w <= mux(_GEN_53, (_newCfg_T_49[1] & _newCfg_T_49[0]), reg_pmp_7_cfg_w)
    reg_pmp_7_cfg_r <= mux(_GEN_53, _newCfg_T_49[0], reg_pmp_7_cfg_r)
    _reg_pmp_7_addr_41 = ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_66)) & (~(reg_pmp_7_cfg_l | _GEN_52)))
    reg_pmp_7_addr <= mux(_reg_pmp_7_addr_41, _GEN_45, reg_pmp_7_addr)
    _reg_mie_42 = cat(
      reg_mie[63..16],
      ((reg_mie[15..0] & cat(lit(63, width: 6), (~_GEN), lit(1, width: 1))) | (_GEN_35 & _GEN_0))
    )
    _reg_mie_43 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_18), cat(lit(0, width: 48), (_GEN_35 & lit(0xaaa, width: 16))), reg_mie)
    reg_mie <= mux(_csr_wen_T_4, mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_4), _reg_mie_42, _reg_mie_43), reg_mie)
    _reg_mip_ssip_44 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_56), _new_mip_WIRE[0], reg_mip_ssip)
    _reg_mip_ssip_45 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_12), (((~reg_mideleg[1]) & reg_mip_ssip) | (_GEN_35[1] & reg_mideleg[1])), _reg_mip_ssip_44)
    reg_mip_ssip <= mux(_csr_wen_T_4, _reg_mip_ssip_45, reg_mip_ssip)
    _reg_frm_46 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_1), (_wdata_T_2[2..0] & _wdata_T_6[2..0]), reg_frm)
    _reg_frm_47 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_2), (_wdata_T_2[7..5] & _wdata_T_6[7..5]), _reg_frm_46)
    reg_frm <= mux(_csr_wen_T_4, _reg_frm_47, reg_frm)
    reg_mideleg <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_17)), wdata, reg_mideleg)
    reg_medeleg <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_16)), wdata, reg_medeleg)
    reg_mip_seip <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_56)), _new_mip_WIRE[8], reg_mip_seip)
    reg_mip_stip <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_56)), _new_mip_WIRE[4], reg_mip_stip)
    reg_mepc <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_53)), _GEN_40, mux(_GEN_39, reg_mepc, epc))
    reg_mtval <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_55)), _GEN_41, mux(_GEN_39, reg_mtval, tval))
    reg_mscratch <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_52)), wdata, reg_mscratch)
    reg_mcounteren <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_20)), _new_dcsr_WIRE, reg_mcounteren)
    reg_scounteren <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_6)), _new_dcsr_WIRE, reg_scounteren)
    reg_vsstatus_spp <= (((~(insn_ret & (~io_rw_addr[9]))) | (~reg_mstatus_v)) & mux(_GEN_37, reg_vsstatus_spp, reg_mstatus_prv[0]))
    reg_vsepc <= mux(_GEN_37, reg_vsepc, epc)
    reg_sepc <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_9)), _GEN_40, mux(_GEN_38, reg_sepc, epc))
    reg_scause <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_10)), (wdata & lit(0x800000000000001f, width: 64)), mux(_GEN_38, reg_scause, cause))
    reg_stval <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_11)), _GEN_41, mux(_GEN_38, reg_stval, tval))
    reg_sscratch <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_8)), wdata, reg_sscratch)
    reg_stvec <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_5)), (_wdata_T_2[38..0] & _wdata_T_6[38..0]), reg_stvec)
    reg_satp_ppn <= mux(_GEN_43, cat(lit(0, width: 24), wdata[19..0]), reg_satp_ppn)
    _reg_fflags_48 = (reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_2) | reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T))
    reg_fflags <= mux((_csr_wen_T_4 & _reg_fflags_48), _GEN_42, ((io_fcsr_flags_valid.replicate(5) & io_fcsr_flags_bits) | reg_fflags))
    small_2 <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_85)), _GEN_29, mux(reg_mcountinhibit[3], small_2, nextSmall_2[5..0]))
    _large_2_49 = mux((nextSmall_2[6] & (~reg_mcountinhibit[3])), (large_2 + lit(1, width: 34)).resize(34), large_2)
    large_2 <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_85)), (_wdata_T_2[39..6] & _wdata_T_6[39..6]), _large_2_49)
    small_3 <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_86)), _GEN_29, mux(reg_mcountinhibit[4], small_3, nextSmall_3[5..0]))
    _large_3_50 = mux((nextSmall_3[6] & (~reg_mcountinhibit[4])), (large_3 + lit(1, width: 34)).resize(34), large_3)
    large_3 <= mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_86)), (_wdata_T_2[39..6] & _wdata_T_6[39..6]), _large_3_50)
  end

  sequential clock: :io_ungated_clock do
    _reg_wfi_51 = (reduce_or(cat(_GEN_5[11], _GEN_5[9], _GEN_5[7], _GEN_5[5], _GEN_5[3], _GEN_5[1])) | io_interrupts_debug)
    _reg_wfi_52 = cat(
      io_rw_addr[2], _GEN_18[3], _GEN_18[4], _GEN_18[5], _GEN_18[6], _GEN_18[7], io_rw_addr[8],
      _GEN_18[9], _GEN_18[10], _GEN_18[11]
    )
    _reg_wfi_53 = ((~(_reg_wfi_51 | exception)) & ((((system_insn & reduce_and(_reg_wfi_52)) & (~io_singleStep_0)) & (~reg_debug)) | reg_wfi))
    reg_wfi <= mux(reset, lit(0, width: 1), _reg_wfi_53)
    _small_1_54 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_83)), _GEN_29, mux(reg_mcountinhibit[0], small_1, nextSmall_1[5..0]))
    small_1 <= mux(reset, lit(0, width: 6), _small_1_54)
    _large_1_55 = mux((nextSmall_1[6] & (~reg_mcountinhibit[0])), (large_1 + lit(1, width: 58)).resize(58), large_1)
    _large_1_56 = mux((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_83)), (_wdata_T_2[63..6] & _wdata_T_6[63..6]), _large_1_55)
    large_1 <= mux(reset, lit(0, width: 58), _large_1_56)
  end

  behavior do
    _GEN <= (reg_mideleg[9..1] & lit(0x111, width: 9))
    _GEN_0 <= cat(lit(0, width: 6), _GEN, lit(0, width: 1))
    _GEN_1 <= cat(lit(0, width: 54), _GEN, lit(0, width: 1))
    _GEN_2 <= cat(lit(0, width: 48), (reg_medeleg[15..0] & lit(0xb15d, width: 16)))
    _GEN_3 <= cat(lit(0, width: 27), reg_mcounteren[4..0])
    _GEN_4 <= cat(lit(0, width: 27), reg_scounteren[4..0])
    value <= cat(large_0, small_0)
    value_1 <= cat(large_1, small_1)
    value_2 <= cat(large_2, small_2)
    value_3 <= cat(large_3, small_3)
    read_mip <= cat(
      lit(0, width: 4), io_interrupts_meip, lit(0, width: 1), (reg_mip_seip | io_interrupts_seip),
      lit(0, width: 1), io_interrupts_mtip, lit(0, width: 1), reg_mip_stip, lit(0, width: 1),
      io_interrupts_msip, lit(0, width: 1), reg_mip_ssip, lit(0, width: 1)
    )
    _GEN_5 <= (reg_mie[15..0] & read_mip)
    m_interrupts <= mux(((~reg_mstatus_prv[1]) | reg_mstatus_mie), (~((~_GEN_5) | _GEN_0)), lit(0, width: 16))
    _s_interrupts_57 = ((reg_mstatus_v | (reg_mstatus_prv == lit(0, width: 2))) | ((reg_mstatus_prv == lit(1, width: 2)) & reg_mstatus_sie))
    s_interrupts <= mux(_s_interrupts_57, (_GEN_5 & _GEN_0), lit(0, width: 16))
    _GEN_6 <= cat(reg_pmp_0_addr[28..0], reg_pmp_0_cfg_a[0])
    _GEN_7 <= cat(reg_pmp_1_addr[28..0], reg_pmp_1_cfg_a[0])
    _GEN_8 <= cat(reg_pmp_2_addr[28..0], reg_pmp_2_cfg_a[0])
    _GEN_9 <= cat(reg_pmp_3_addr[28..0], reg_pmp_3_cfg_a[0])
    _GEN_10 <= cat(reg_pmp_4_addr[28..0], reg_pmp_4_cfg_a[0])
    _GEN_11 <= cat(reg_pmp_5_addr[28..0], reg_pmp_5_cfg_a[0])
    _GEN_12 <= cat(reg_pmp_6_addr[28..0], reg_pmp_6_cfg_a[0])
    _GEN_13 <= cat(reg_pmp_7_addr[28..0], reg_pmp_7_cfg_a[0])
    _read_mtvec_T_5 <= (reg_mtvec & cat(lit(0xffffff, width: 24), (~mux(reg_mtvec[0], lit(254, width: 8), lit(2, width: 8)))))
    _read_stvec_T_5 <= (reg_stvec & cat(lit(0x7fffffff, width: 31), (~mux(reg_stvec[0], lit(254, width: 8), lit(2, width: 8)))))
    _io_evec_T_20 <= (~reg_mepc)
    _GEN_14 <= (_io_evec_T_20[1..0] | lit(1, width: 2))
    _read_mapping_T_6 <= (~cat(_io_evec_T_20[39..2], _GEN_14))
    _io_evec_T_10 <= (~reg_dpc)
    _GEN_15 <= (_io_evec_T_10[1..0] | lit(1, width: 2))
    _debug_csrs_T_4 <= (~cat(_io_evec_T_10[39..2], _GEN_15))
    _io_evec_T <= (~reg_sepc)
    _GEN_16 <= (_io_evec_T[1..0] | lit(1, width: 2))
    _GEN_17 <= (~cat(_io_evec_T[39..2], _GEN_16))
    decoded_addr_decoded_decoded_invInputs <= (~io_rw_addr)
    _decoded_addr_decoded_decoded_andMatrixOutputs_T <= cat(
      decoded_addr_decoded_decoded_invInputs[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], decoded_addr_decoded_decoded_invInputs[8],
      decoded_addr_decoded_decoded_invInputs[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_1 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], io_rw_addr[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      decoded_addr_decoded_decoded_invInputs[8], decoded_addr_decoded_decoded_invInputs[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_2 <= cat(
      io_rw_addr[0], io_rw_addr[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], decoded_addr_decoded_decoded_invInputs[8],
      decoded_addr_decoded_decoded_invInputs[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_3 <= cat(
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], decoded_addr_decoded_decoded_invInputs[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_4 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], decoded_addr_decoded_decoded_invInputs[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_5 <= cat(
      io_rw_addr[0], decoded_addr_decoded_decoded_invInputs[1], io_rw_addr[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8],
      decoded_addr_decoded_decoded_invInputs[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_6 <= cat(
      io_rw_addr[1], io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], decoded_addr_decoded_decoded_invInputs[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_7 <= cat(
      io_rw_addr[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8],
      decoded_addr_decoded_decoded_invInputs[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_8 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      io_rw_addr[6], decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8],
      decoded_addr_decoded_decoded_invInputs[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_9 <= cat(
      io_rw_addr[0], decoded_addr_decoded_decoded_invInputs[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      io_rw_addr[6], decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8],
      decoded_addr_decoded_decoded_invInputs[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_10 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], io_rw_addr[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      io_rw_addr[6], decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8],
      decoded_addr_decoded_decoded_invInputs[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_11 <= cat(
      io_rw_addr[0], io_rw_addr[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], io_rw_addr[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8],
      decoded_addr_decoded_decoded_invInputs[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_12 <= cat(
      io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      io_rw_addr[6], decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8],
      decoded_addr_decoded_decoded_invInputs[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_13 <= cat(
      io_rw_addr[7], io_rw_addr[8], decoded_addr_decoded_decoded_invInputs[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_14 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_16 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], io_rw_addr[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_17 <= cat(
      io_rw_addr[0], io_rw_addr[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_18 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_19 <= cat(
      io_rw_addr[0], decoded_addr_decoded_decoded_invInputs[1], io_rw_addr[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_20 <= cat(
      io_rw_addr[1], io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_21 <= cat(
      io_rw_addr[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_22 <= cat(
      decoded_addr_decoded_decoded_invInputs[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      io_rw_addr[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_23 <= cat(
      io_rw_addr[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      io_rw_addr[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_24 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], io_rw_addr[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_52 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      io_rw_addr[6], decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_53 <= cat(
      io_rw_addr[0], decoded_addr_decoded_decoded_invInputs[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      io_rw_addr[6], decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_54 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], io_rw_addr[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      io_rw_addr[6], decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_55 <= cat(
      io_rw_addr[0], io_rw_addr[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], io_rw_addr[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_56 <= cat(
      io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      io_rw_addr[6], decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_57 <= cat(
      decoded_addr_decoded_decoded_invInputs[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      io_rw_addr[5], decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7], io_rw_addr[8],
      io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_59 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      io_rw_addr[4], io_rw_addr[5], decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_60 <= cat(
      io_rw_addr[0], decoded_addr_decoded_decoded_invInputs[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      io_rw_addr[4], io_rw_addr[5], decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_61 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], io_rw_addr[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      io_rw_addr[4], io_rw_addr[5], decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_62 <= cat(
      io_rw_addr[0], io_rw_addr[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], io_rw_addr[4], io_rw_addr[5],
      decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_63 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3], io_rw_addr[4], io_rw_addr[5],
      decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_64 <= cat(
      io_rw_addr[0], decoded_addr_decoded_decoded_invInputs[1], io_rw_addr[2],
      decoded_addr_decoded_decoded_invInputs[3], io_rw_addr[4], io_rw_addr[5],
      decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_65 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], io_rw_addr[1], io_rw_addr[2],
      decoded_addr_decoded_decoded_invInputs[3], io_rw_addr[4], io_rw_addr[5],
      decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_66 <= cat(
      io_rw_addr[0], io_rw_addr[1], io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3],
      io_rw_addr[4], io_rw_addr[5], decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_79 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      io_rw_addr[4], io_rw_addr[5], decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7],
      io_rw_addr[8], io_rw_addr[9], io_rw_addr[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_80 <= cat(
      io_rw_addr[0], decoded_addr_decoded_decoded_invInputs[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      io_rw_addr[4], io_rw_addr[5], decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7],
      io_rw_addr[8], io_rw_addr[9], io_rw_addr[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_81 <= cat(
      io_rw_addr[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], io_rw_addr[4], io_rw_addr[5],
      decoded_addr_decoded_decoded_invInputs[6], io_rw_addr[7], io_rw_addr[8], io_rw_addr[9],
      io_rw_addr[10], decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_82 <= cat(
      io_rw_addr[6], io_rw_addr[7], io_rw_addr[8], io_rw_addr[9], io_rw_addr[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_83 <= cat(
      decoded_addr_decoded_decoded_invInputs[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], io_rw_addr[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_84 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], io_rw_addr[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10], io_rw_addr[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_85 <= cat(
      io_rw_addr[0], io_rw_addr[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9],
      decoded_addr_decoded_decoded_invInputs[10], io_rw_addr[11]
    )
    _decoded_addr_decoded_decoded_andMatrixOutputs_T_86 <= cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10], io_rw_addr[11]
    )
    _wdata_T_2 <= (mux(io_rw_cmd[1], _io_rw_rdata_T_298, lit(0, width: 64)) | io_rw_wdata)
    _wdata_T_6 <= (~mux(reduce_and(io_rw_cmd[1..0]), io_rw_wdata, lit(0, width: 64)))
    system_insn <= (io_rw_cmd == lit(4, width: 3))
    _GEN_18 <= (~io_rw_addr)
    _insn_call_58 = cat(
      _GEN_18[0], _GEN_18[1], _GEN_18[2], _GEN_18[3], _GEN_18[4], _GEN_18[5], _GEN_18[6], _GEN_18[7],
      _GEN_18[8], _GEN_18[9], _GEN_18[10], _GEN_18[11]
    )
    insn_call <= (system_insn & reduce_and(_insn_call_58))
    _insn_break_59 = cat(
      io_rw_addr[0], _GEN_18[1], _GEN_18[2], _GEN_18[3], _GEN_18[4], _GEN_18[5], _GEN_18[6],
      _GEN_18[7], _GEN_18[8], _GEN_18[9], _GEN_18[10], _GEN_18[11]
    )
    insn_break <= (system_insn & reduce_and(_insn_break_59))
    _insn_ret_60 = cat(
      _GEN_18[2], _GEN_18[3], _GEN_18[4], _GEN_18[5], _GEN_18[6], _GEN_18[7], io_rw_addr[8],
      _GEN_18[10], _GEN_18[11]
    )
    insn_ret <= (system_insn & reduce_or(cat(reduce_and(_insn_ret_60), reduce_and(cat(io_rw_addr[10], _GEN_18[11])))))
    decoded_invInputs_1 <= (~io_decode_0_inst[31..2])
    __decoded_ormatrixoutputs_t_10_61 = cat(
      io_decode_0_inst[0], decoded_invInputs_1[20], decoded_invInputs_1[21], decoded_invInputs_1[22],
      decoded_invInputs_1[23], decoded_invInputs_1[24], decoded_invInputs_1[25], io_decode_0_inst[28],
      decoded_invInputs_1[28], decoded_invInputs_1[29]
    )
    _decoded_orMatrixOutputs_T_10 <= cat(
      reduce_and(__decoded_ormatrixoutputs_t_10_61),
      reduce_and(cat(io_decode_0_inst[30], decoded_invInputs_1[29]))
    )
    allow_sfence_vma <= (reg_mstatus_prv[1] | (~((~reg_mstatus_v) & reg_mstatus_tvm)))
    _GEN_19 <= cat(lit(0, width: 27), io_decode_0_inst[24..20])
    _io_decode_0_virtual_access_illegal_T_3 <= (_GEN_3 >> _GEN_19)
    _io_decode_0_virtual_access_illegal_T_11 <= (_GEN_4 >> _GEN_19)
    io_decode_0_fp_illegal_0 <= (reg_mstatus_fs == lit(0, width: 2))
    io_decode_0_fp_csr_invInputs <= (~io_decode_0_inst[31..28])
    _io_decode_0_virtual_access_illegal_T_24 <= (io_decode_0_inst[31..20] == lit(0x180, width: 12))
    _csr_exists_62 = ((io_decode_0_inst[31..20] == lit(0x7a0, width: 12)) | (io_decode_0_inst[31..20] == lit(0x7a1, width: 12)))
    _csr_exists_63 = ((_csr_exists_62 | (io_decode_0_inst[31..20] == lit(0x7a2, width: 12))) | (io_decode_0_inst[31..20] == lit(0x7a3, width: 12)))
    _csr_exists_64 = ((_csr_exists_63 | (io_decode_0_inst[31..20] == lit(0x301, width: 12))) | (io_decode_0_inst[31..20] == lit(0x300, width: 12)))
    _csr_exists_65 = ((_csr_exists_64 | (io_decode_0_inst[31..20] == lit(0x305, width: 12))) | (io_decode_0_inst[31..20] == lit(0x344, width: 12)))
    _csr_exists_66 = ((_csr_exists_65 | (io_decode_0_inst[31..20] == lit(0x304, width: 12))) | (io_decode_0_inst[31..20] == lit(0x340, width: 12)))
    _csr_exists_67 = ((_csr_exists_66 | (io_decode_0_inst[31..20] == lit(0x341, width: 12))) | (io_decode_0_inst[31..20] == lit(0x343, width: 12)))
    _csr_exists_68 = ((_csr_exists_67 | (io_decode_0_inst[31..20] == lit(0x342, width: 12))) | (io_decode_0_inst[31..20] == lit(0xf14, width: 12)))
    _csr_exists_69 = ((_csr_exists_68 | (io_decode_0_inst[31..20] == lit(0x7b0, width: 12))) | (io_decode_0_inst[31..20] == lit(0x7b1, width: 12)))
    _csr_exists_70 = ((_csr_exists_69 | (io_decode_0_inst[31..20] == lit(0x7b2, width: 12))) | (io_decode_0_inst[31..20] == lit(1, width: 12)))
    _csr_exists_71 = ((_csr_exists_70 | (io_decode_0_inst[31..20] == lit(2, width: 12))) | (io_decode_0_inst[31..20] == lit(3, width: 12)))
    _csr_exists_72 = ((_csr_exists_71 | (io_decode_0_inst[31..20] == lit(0x320, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb00, width: 12)))
    _csr_exists_73 = ((_csr_exists_72 | (io_decode_0_inst[31..20] == lit(0xb02, width: 12))) | (io_decode_0_inst[31..20] == lit(0x323, width: 12)))
    _csr_exists_74 = ((_csr_exists_73 | (io_decode_0_inst[31..20] == lit(0xb03, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc03, width: 12)))
    _csr_exists_75 = ((_csr_exists_74 | (io_decode_0_inst[31..20] == lit(0x324, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb04, width: 12)))
    _csr_exists_76 = ((_csr_exists_75 | (io_decode_0_inst[31..20] == lit(0xc04, width: 12))) | (io_decode_0_inst[31..20] == lit(0x325, width: 12)))
    _csr_exists_77 = ((_csr_exists_76 | (io_decode_0_inst[31..20] == lit(0xb05, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc05, width: 12)))
    _csr_exists_78 = ((_csr_exists_77 | (io_decode_0_inst[31..20] == lit(0x326, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb06, width: 12)))
    _csr_exists_79 = ((_csr_exists_78 | (io_decode_0_inst[31..20] == lit(0xc06, width: 12))) | (io_decode_0_inst[31..20] == lit(0x327, width: 12)))
    _csr_exists_80 = ((_csr_exists_79 | (io_decode_0_inst[31..20] == lit(0xb07, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc07, width: 12)))
    _csr_exists_81 = ((_csr_exists_80 | (io_decode_0_inst[31..20] == lit(0x328, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb08, width: 12)))
    _csr_exists_82 = ((_csr_exists_81 | (io_decode_0_inst[31..20] == lit(0xc08, width: 12))) | (io_decode_0_inst[31..20] == lit(0x329, width: 12)))
    _csr_exists_83 = ((_csr_exists_82 | (io_decode_0_inst[31..20] == lit(0xb09, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc09, width: 12)))
    _csr_exists_84 = ((_csr_exists_83 | (io_decode_0_inst[31..20] == lit(0x32a, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb0a, width: 12)))
    _csr_exists_85 = ((_csr_exists_84 | (io_decode_0_inst[31..20] == lit(0xc0a, width: 12))) | (io_decode_0_inst[31..20] == lit(0x32b, width: 12)))
    _csr_exists_86 = ((_csr_exists_85 | (io_decode_0_inst[31..20] == lit(0xb0b, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc0b, width: 12)))
    _csr_exists_87 = ((_csr_exists_86 | (io_decode_0_inst[31..20] == lit(0x32c, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb0c, width: 12)))
    _csr_exists_88 = ((_csr_exists_87 | (io_decode_0_inst[31..20] == lit(0xc0c, width: 12))) | (io_decode_0_inst[31..20] == lit(0x32d, width: 12)))
    _csr_exists_89 = ((_csr_exists_88 | (io_decode_0_inst[31..20] == lit(0xb0d, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc0d, width: 12)))
    _csr_exists_90 = ((_csr_exists_89 | (io_decode_0_inst[31..20] == lit(0x32e, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb0e, width: 12)))
    _csr_exists_91 = ((_csr_exists_90 | (io_decode_0_inst[31..20] == lit(0xc0e, width: 12))) | (io_decode_0_inst[31..20] == lit(0x32f, width: 12)))
    _csr_exists_92 = ((_csr_exists_91 | (io_decode_0_inst[31..20] == lit(0xb0f, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc0f, width: 12)))
    _csr_exists_93 = ((_csr_exists_92 | (io_decode_0_inst[31..20] == lit(0x330, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb10, width: 12)))
    _csr_exists_94 = ((_csr_exists_93 | (io_decode_0_inst[31..20] == lit(0xc10, width: 12))) | (io_decode_0_inst[31..20] == lit(0x331, width: 12)))
    _csr_exists_95 = ((_csr_exists_94 | (io_decode_0_inst[31..20] == lit(0xb11, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc11, width: 12)))
    _csr_exists_96 = ((_csr_exists_95 | (io_decode_0_inst[31..20] == lit(0x332, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb12, width: 12)))
    _csr_exists_97 = ((_csr_exists_96 | (io_decode_0_inst[31..20] == lit(0xc12, width: 12))) | (io_decode_0_inst[31..20] == lit(0x333, width: 12)))
    _csr_exists_98 = ((_csr_exists_97 | (io_decode_0_inst[31..20] == lit(0xb13, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc13, width: 12)))
    _csr_exists_99 = ((_csr_exists_98 | (io_decode_0_inst[31..20] == lit(0x334, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb14, width: 12)))
    _csr_exists_100 = ((_csr_exists_99 | (io_decode_0_inst[31..20] == lit(0xc14, width: 12))) | (io_decode_0_inst[31..20] == lit(0x335, width: 12)))
    _csr_exists_101 = ((_csr_exists_100 | (io_decode_0_inst[31..20] == lit(0xb15, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc15, width: 12)))
    _csr_exists_102 = ((_csr_exists_101 | (io_decode_0_inst[31..20] == lit(0x336, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb16, width: 12)))
    _csr_exists_103 = ((_csr_exists_102 | (io_decode_0_inst[31..20] == lit(0xc16, width: 12))) | (io_decode_0_inst[31..20] == lit(0x337, width: 12)))
    _csr_exists_104 = ((_csr_exists_103 | (io_decode_0_inst[31..20] == lit(0xb17, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc17, width: 12)))
    _csr_exists_105 = ((_csr_exists_104 | (io_decode_0_inst[31..20] == lit(0x338, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb18, width: 12)))
    _csr_exists_106 = ((_csr_exists_105 | (io_decode_0_inst[31..20] == lit(0xc18, width: 12))) | (io_decode_0_inst[31..20] == lit(0x339, width: 12)))
    _csr_exists_107 = ((_csr_exists_106 | (io_decode_0_inst[31..20] == lit(0xb19, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc19, width: 12)))
    _csr_exists_108 = ((_csr_exists_107 | (io_decode_0_inst[31..20] == lit(0x33a, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb1a, width: 12)))
    _csr_exists_109 = ((_csr_exists_108 | (io_decode_0_inst[31..20] == lit(0xc1a, width: 12))) | (io_decode_0_inst[31..20] == lit(0x33b, width: 12)))
    _csr_exists_110 = ((_csr_exists_109 | (io_decode_0_inst[31..20] == lit(0xb1b, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc1b, width: 12)))
    _csr_exists_111 = ((_csr_exists_110 | (io_decode_0_inst[31..20] == lit(0x33c, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb1c, width: 12)))
    _csr_exists_112 = ((_csr_exists_111 | (io_decode_0_inst[31..20] == lit(0xc1c, width: 12))) | (io_decode_0_inst[31..20] == lit(0x33d, width: 12)))
    _csr_exists_113 = ((_csr_exists_112 | (io_decode_0_inst[31..20] == lit(0xb1d, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc1d, width: 12)))
    _csr_exists_114 = ((_csr_exists_113 | (io_decode_0_inst[31..20] == lit(0x33e, width: 12))) | (io_decode_0_inst[31..20] == lit(0xb1e, width: 12)))
    _csr_exists_115 = ((_csr_exists_114 | (io_decode_0_inst[31..20] == lit(0xc1e, width: 12))) | (io_decode_0_inst[31..20] == lit(0x33f, width: 12)))
    _csr_exists_116 = ((_csr_exists_115 | (io_decode_0_inst[31..20] == lit(0xb1f, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc1f, width: 12)))
    _csr_exists_117 = ((_csr_exists_116 | (io_decode_0_inst[31..20] == lit(0x306, width: 12))) | (io_decode_0_inst[31..20] == lit(0xc00, width: 12)))
    _csr_exists_118 = ((_csr_exists_117 | (io_decode_0_inst[31..20] == lit(0xc02, width: 12))) | (io_decode_0_inst[31..20] == lit(0x30a, width: 12)))
    _csr_exists_119 = ((_csr_exists_118 | (io_decode_0_inst[31..20] == lit(0x100, width: 12))) | (io_decode_0_inst[31..20] == lit(0x144, width: 12)))
    _csr_exists_120 = ((_csr_exists_119 | (io_decode_0_inst[31..20] == lit(0x104, width: 12))) | (io_decode_0_inst[31..20] == lit(0x140, width: 12)))
    _csr_exists_121 = ((_csr_exists_120 | (io_decode_0_inst[31..20] == lit(0x142, width: 12))) | (io_decode_0_inst[31..20] == lit(0x143, width: 12)))
    _csr_exists_122 = ((_csr_exists_121 | _io_decode_0_virtual_access_illegal_T_24) | (io_decode_0_inst[31..20] == lit(0x141, width: 12)))
    _csr_exists_123 = ((_csr_exists_122 | (io_decode_0_inst[31..20] == lit(0x105, width: 12))) | (io_decode_0_inst[31..20] == lit(0x106, width: 12)))
    _csr_exists_124 = ((_csr_exists_123 | (io_decode_0_inst[31..20] == lit(0x303, width: 12))) | (io_decode_0_inst[31..20] == lit(0x302, width: 12)))
    _csr_exists_125 = ((_csr_exists_124 | (io_decode_0_inst[31..20] == lit(0x10a, width: 12))) | (io_decode_0_inst[31..20] == lit(0x3a0, width: 12)))
    _csr_exists_126 = ((_csr_exists_125 | (io_decode_0_inst[31..20] == lit(0x3a2, width: 12))) | (io_decode_0_inst[31..20] == lit(0x3b0, width: 12)))
    _csr_exists_127 = ((_csr_exists_126 | (io_decode_0_inst[31..20] == lit(0x3b1, width: 12))) | (io_decode_0_inst[31..20] == lit(0x3b2, width: 12)))
    _csr_exists_128 = ((_csr_exists_127 | (io_decode_0_inst[31..20] == lit(0x3b3, width: 12))) | (io_decode_0_inst[31..20] == lit(0x3b4, width: 12)))
    _csr_exists_129 = ((_csr_exists_128 | (io_decode_0_inst[31..20] == lit(0x3b5, width: 12))) | (io_decode_0_inst[31..20] == lit(0x3b6, width: 12)))
    _csr_exists_130 = ((_csr_exists_129 | (io_decode_0_inst[31..20] == lit(0x3b7, width: 12))) | (io_decode_0_inst[31..20] == lit(0x3b8, width: 12)))
    _csr_exists_131 = ((_csr_exists_130 | (io_decode_0_inst[31..20] == lit(0x3b9, width: 12))) | (io_decode_0_inst[31..20] == lit(0x3ba, width: 12)))
    _csr_exists_132 = ((_csr_exists_131 | (io_decode_0_inst[31..20] == lit(0x3bb, width: 12))) | (io_decode_0_inst[31..20] == lit(0x3bc, width: 12)))
    _csr_exists_133 = ((_csr_exists_132 | (io_decode_0_inst[31..20] == lit(0x3bd, width: 12))) | (io_decode_0_inst[31..20] == lit(0x3be, width: 12)))
    _csr_exists_134 = ((_csr_exists_133 | (io_decode_0_inst[31..20] == lit(0x3bf, width: 12))) | (io_decode_0_inst[31..20] == lit(0x7c1, width: 12)))
    _csr_exists_135 = ((_csr_exists_134 | (io_decode_0_inst[31..20] == lit(0xf12, width: 12))) | (io_decode_0_inst[31..20] == lit(0xf13, width: 12)))
    csr_exists <= ((_csr_exists_135 | (io_decode_0_inst[31..20] == lit(0xf11, width: 12))) | (io_decode_0_inst[31..20] == lit(0xf15, width: 12)))
    _io_decode_0_system_illegal_T <= (reg_mstatus_prv < io_decode_0_inst[29..28])
    io_decode_0_read_illegal_invInputs <= (~io_decode_0_inst[31..26])
    io_decode_0_write_flush_addr_m <= cat(io_decode_0_inst[31..30], (io_decode_0_inst[29..20] | lit(0x300, width: 10)))
    _cause_136 = cat(
      lit(0, width: 2), mux((reg_mstatus_prv[0] & reg_mstatus_v), lit(2, width: 2), reg_mstatus_prv)
    )
    cause <= mux(insn_call, cat(lit(0, width: 60), (_cause_136 - lit(8, width: 4))), mux(insn_break, lit(3, width: 64), io_cause))
    _causeIsDebugTrigger_T_2 <= (cause[7..0] == lit(14, width: 8))
    causeIsDebugInt <= (cause[63] & _causeIsDebugTrigger_T_2)
    causeIsDebugTrigger <= ((~cause[63]) & _causeIsDebugTrigger_T_2)
    _causeIsDebugBreak_T_4 <= (cat(reg_dcsr_ebreakm, lit(0, width: 1), reg_dcsr_ebreaks, reg_dcsr_ebreaku) >> reg_mstatus_prv)
    _traptodebug_137 = (((reg_singleStepped | causeIsDebugInt) | causeIsDebugTrigger) | (((~cause[63]) & insn_break) & _causeIsDebugBreak_T_4[0]))
    trapToDebug <= (_traptodebug_137 | reg_debug)
    _GEN_20 <= cat(lit(0, width: 58), cause[5..0])
    _delegate_T_3 <= (_GEN_1 >> _GEN_20)
    _delegate_T_5 <= (_GEN_2 >> _GEN_20)
    delegate <= ((~reg_mstatus_prv[1]) & mux(cause[63], _delegate_T_3[0], _delegate_T_5[0]))
    _delegateVS_T_2 <= (lit(0, width: 64) >> _GEN_20)
    _delegateVS_T_4 <= (lit(0, width: 64) >> _GEN_20)
    delegateVS <= ((reg_mstatus_v & delegate) & mux(cause[63], _delegateVS_T_2[0], _delegateVS_T_4[0]))
    notDebugTVec_base <= mux(delegate, mux(delegateVS, lit(0, width: 40), cat(reg_stvec[38], _read_stvec_T_5)), cat(lit(0, width: 8), _read_mtvec_T_5))
    io_singleStep_0 <= (reg_dcsr_step & (~reg_debug))
    exception <= ((insn_call | insn_break) | io_exception)
    _GEN_21 <= (delegateVS | delegate)
    _GEN_22 <= cat((~_GEN_21), lit(1, width: 1))
    _io_evec_T_5 <= (~reg_vsepc)
    _GEN_23 <= (io_rw_addr[10] & io_rw_addr[7])
    ret_prv <= mux(io_rw_addr[9], mux(_GEN_23, reg_dcsr_prv, reg_mstatus_mpp), cat(lit(0, width: 1), mux(reg_mstatus_v, reg_vsstatus_spp, reg_mstatus_spp)))
    io_csr_stall_0 <= (reg_wfi | io_status_cease_r)
    __io_rw_rdata_t_155_138 = cat(
      io_rw_addr[0], decoded_addr_decoded_decoded_invInputs[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], io_rw_addr[9], decoded_addr_decoded_decoded_invInputs[10],
      decoded_addr_decoded_decoded_invInputs[11]
    )
    __io_rw_rdata_t_155_139 = cat(
      reduce_and(reg_mstatus_fs), lit(0, width: 23), reg_mstatus_mpv, reg_mstatus_gva,
      lit(0x1400, width: 15), reg_mstatus_tsr, reg_mstatus_tw, reg_mstatus_tvm, reg_mstatus_mxr,
      reg_mstatus_sum, reg_mstatus_mprv, lit(0, width: 2), reg_mstatus_fs, reg_mstatus_mpp,
      lit(0, width: 2), reg_mstatus_spp, reg_mstatus_mpie, lit(0, width: 1), reg_mstatus_spie,
      lit(0, width: 1), reg_mstatus_mie, lit(0, width: 1), reg_mstatus_sie, lit(0, width: 1)
    )
    __io_rw_rdata_t_155_140 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_14), __io_rw_rdata_t_155_139, lit(0, width: 64))
    __io_rw_rdata_t_155_141 = (mux(reduce_and(__io_rw_rdata_t_155_138), lit(0x800000000014112d, width: 64), lit(0, width: 64)) | __io_rw_rdata_t_155_140)
    __io_rw_rdata_t_155_142 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_19), cat(lit(0, width: 32), _read_mtvec_T_5), lit(0, width: 64))
    _io_rw_rdata_T_155 <= (__io_rw_rdata_t_155_141 | __io_rw_rdata_t_155_142)
    __io_rw_rdata_t_161_143 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_56), read_mip, lit(0, width: 16))
    __io_rw_rdata_t_161_144 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_18), reg_mie, lit(0, width: 64))
    __io_rw_rdata_t_161_145 = (cat(_io_rw_rdata_T_155[63..16], (_io_rw_rdata_T_155[15..0] | __io_rw_rdata_t_161_143)) | __io_rw_rdata_t_161_144)
    __io_rw_rdata_t_161_146 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_52), reg_mscratch, lit(0, width: 64))
    __io_rw_rdata_t_161_147 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_53), cat(_read_mapping_T_6[39].replicate(24), _read_mapping_T_6), lit(0, width: 64))
    __io_rw_rdata_t_161_148 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_55), cat(reg_mtval[39].replicate(24), reg_mtval), lit(0, width: 64))
    __io_rw_rdata_t_161_149 = (((__io_rw_rdata_t_161_145 | __io_rw_rdata_t_161_146) | __io_rw_rdata_t_161_147) | __io_rw_rdata_t_161_148)
    __io_rw_rdata_t_161_150 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_54), reg_mcause, lit(0, width: 64))
    _io_rw_rdata_T_161 <= (__io_rw_rdata_t_161_149 | __io_rw_rdata_t_161_150)
    __io_rw_rdata_t_165_151 = cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3], io_rw_addr[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], io_rw_addr[8], io_rw_addr[9], io_rw_addr[10],
      io_rw_addr[11]
    )
    __io_rw_rdata_t_165_152 = cat(
      _io_rw_rdata_T_161[31..1],
      (_io_rw_rdata_T_161[0] | (reduce_and(__io_rw_rdata_t_165_151) & io_hartid))
    )
    __io_rw_rdata_t_165_153 = cat(
      lit(0x4000, width: 16), reg_dcsr_ebreakm, lit(0, width: 1), reg_dcsr_ebreaks, reg_dcsr_ebreaku,
      lit(0, width: 3), reg_dcsr_cause, reg_dcsr_v, lit(0, width: 2), reg_dcsr_step, reg_dcsr_prv
    )
    __io_rw_rdata_t_165_154 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_79), __io_rw_rdata_t_165_153, lit(0, width: 32))
    __io_rw_rdata_t_165_155 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_80), cat(_debug_csrs_T_4[39].replicate(24), _debug_csrs_T_4), lit(0, width: 64))
    __io_rw_rdata_t_165_156 = (cat(_io_rw_rdata_T_161[63..32], (__io_rw_rdata_t_165_152 | __io_rw_rdata_t_165_154)) | __io_rw_rdata_t_165_155)
    __io_rw_rdata_t_165_157 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_81), reg_dscratch0, lit(0, width: 64))
    _io_rw_rdata_T_165 <= (__io_rw_rdata_t_165_156 | __io_rw_rdata_t_165_157)
    _GEN_24 <= (_io_rw_rdata_T_165[4..0] | mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T), reg_fflags, lit(0, width: 5)))
    __gen_25_158 = (_GEN_24[2..0] | mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_1), reg_frm, lit(0, width: 3)))
    __gen_25_159 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_2), cat(reg_frm, reg_fflags), lit(0, width: 8))
    _GEN_25 <= (cat(_io_rw_rdata_T_165[7..5], _GEN_24[4..3], __gen_25_158) | __gen_25_159)
    __io_rw_rdata_t_172_160 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_22), reg_mcountinhibit, lit(0, width: 5))
    __io_rw_rdata_t_172_161 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_83), value_1, lit(0, width: 64))
    __io_rw_rdata_t_172_162 = (cat(_io_rw_rdata_T_165[63..8], _GEN_25[7..5], (_GEN_25[4..0] | __io_rw_rdata_t_172_160)) | __io_rw_rdata_t_172_161)
    __io_rw_rdata_t_172_163 = (__io_rw_rdata_t_172_162 | mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_84), value, lit(0, width: 64)))
    __io_rw_rdata_t_172_164 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_23), reg_hpmevent_0, lit(0, width: 64))
    _io_rw_rdata_T_172 <= (__io_rw_rdata_t_172_163 | __io_rw_rdata_t_172_164)
    __io_rw_rdata_t_175_165 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_85), value_2, lit(0, width: 40))
    __io_rw_rdata_t_175_166 = cat(
      io_rw_addr[0], io_rw_addr[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], decoded_addr_decoded_decoded_invInputs[8],
      decoded_addr_decoded_decoded_invInputs[9], io_rw_addr[10], io_rw_addr[11]
    )
    __io_rw_rdata_t_175_167 = ((_io_rw_rdata_T_172[39..0] | __io_rw_rdata_t_175_165) | mux(reduce_and(__io_rw_rdata_t_175_166), value_2, lit(0, width: 40)))
    __io_rw_rdata_t_175_168 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_24), reg_hpmevent_1, lit(0, width: 64))
    _io_rw_rdata_T_175 <= (cat(_io_rw_rdata_T_172[63..40], __io_rw_rdata_t_175_167) | __io_rw_rdata_t_175_168)
    __gen_26_169 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_86), value_3, lit(0, width: 40))
    __gen_26_170 = cat(
      decoded_addr_decoded_decoded_invInputs[0], decoded_addr_decoded_decoded_invInputs[1],
      io_rw_addr[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      decoded_addr_decoded_decoded_invInputs[8], decoded_addr_decoded_decoded_invInputs[9],
      io_rw_addr[10], io_rw_addr[11]
    )
    _GEN_26 <= ((_io_rw_rdata_T_175[39..0] | __gen_26_169) | mux(reduce_and(__gen_26_170), value_3, lit(0, width: 40)))
    __io_rw_rdata_t_271_171 = (_GEN_26[31..0] | mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_20), _GEN_3, lit(0, width: 32)))
    __io_rw_rdata_t_271_172 = cat(
      decoded_addr_decoded_decoded_invInputs[1], decoded_addr_decoded_decoded_invInputs[2],
      decoded_addr_decoded_decoded_invInputs[3], decoded_addr_decoded_decoded_invInputs[4],
      decoded_addr_decoded_decoded_invInputs[5], decoded_addr_decoded_decoded_invInputs[6],
      decoded_addr_decoded_decoded_invInputs[7], decoded_addr_decoded_decoded_invInputs[8],
      decoded_addr_decoded_decoded_invInputs[9], io_rw_addr[10], io_rw_addr[11]
    )
    __io_rw_rdata_t_271_173 = (cat(_io_rw_rdata_T_175[63..40], _GEN_26[39..32], __io_rw_rdata_t_271_171) | mux(reduce_and(__io_rw_rdata_t_271_172), value_1, lit(0, width: 64)))
    __io_rw_rdata_t_271_174 = cat(
      decoded_addr_decoded_decoded_invInputs[0], io_rw_addr[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      decoded_addr_decoded_decoded_invInputs[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      decoded_addr_decoded_decoded_invInputs[8], decoded_addr_decoded_decoded_invInputs[9],
      io_rw_addr[10], io_rw_addr[11]
    )
    __io_rw_rdata_t_271_175 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_21), cat(lit(0, width: 63), reg_menvcfg_fiom), lit(0, width: 64))
    __io_rw_rdata_t_271_176 = ((__io_rw_rdata_t_271_173 | mux(reduce_and(__io_rw_rdata_t_271_174), value, lit(0, width: 64))) | __io_rw_rdata_t_271_175)
    __io_rw_rdata_t_271_177 = cat(
      reduce_and(reg_mstatus_fs), lit(0x2000, width: 43), reg_mstatus_mxr, reg_mstatus_sum,
      lit(0, width: 3), reg_mstatus_fs, lit(0, width: 4), reg_mstatus_spp, lit(0, width: 2),
      reg_mstatus_spie, lit(0, width: 3), reg_mstatus_sie, lit(0, width: 1)
    )
    __io_rw_rdata_t_271_178 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_3), __io_rw_rdata_t_271_177, lit(0, width: 64))
    __io_rw_rdata_t_271_179 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_12), cat(lit(0, width: 48), (read_mip & _GEN_0)), lit(0, width: 64))
    __io_rw_rdata_t_271_180 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_4), cat(lit(0, width: 48), (reg_mie[15..0] & _GEN_0)), lit(0, width: 64))
    __io_rw_rdata_t_271_181 = (((__io_rw_rdata_t_271_176 | __io_rw_rdata_t_271_178) | __io_rw_rdata_t_271_179) | __io_rw_rdata_t_271_180)
    __io_rw_rdata_t_271_182 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_8), reg_sscratch, lit(0, width: 64))
    __io_rw_rdata_t_271_183 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_10), reg_scause, lit(0, width: 64))
    __io_rw_rdata_t_271_184 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_11), cat(reg_stval[39].replicate(24), reg_stval), lit(0, width: 64))
    __io_rw_rdata_t_271_185 = (((__io_rw_rdata_t_271_181 | __io_rw_rdata_t_271_182) | __io_rw_rdata_t_271_183) | __io_rw_rdata_t_271_184)
    __io_rw_rdata_t_271_186 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_13), cat(reg_satp_mode, lit(0, width: 16), reg_satp_ppn), lit(0, width: 64))
    __io_rw_rdata_t_271_187 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_9), cat(_GEN_17[39].replicate(24), _GEN_17), lit(0, width: 64))
    __io_rw_rdata_t_271_188 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_5), cat(reg_stvec[38].replicate(25), _read_stvec_T_5), lit(0, width: 64))
    _io_rw_rdata_T_271 <= (((__io_rw_rdata_t_271_185 | __io_rw_rdata_t_271_186) | __io_rw_rdata_t_271_187) | __io_rw_rdata_t_271_188)
    __io_rw_rdata_t_277_189 = (_io_rw_rdata_T_271[31..0] | mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_6), _GEN_4, lit(0, width: 32)))
    __io_rw_rdata_t_277_190 = (cat(_io_rw_rdata_T_271[63..32], __io_rw_rdata_t_277_189) | mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_17), _GEN_1, lit(0, width: 64)))
    __io_rw_rdata_t_277_191 = (__io_rw_rdata_t_277_190 | mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_16), _GEN_2, lit(0, width: 64)))
    __io_rw_rdata_t_277_192 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_7), cat(lit(0, width: 63), reg_senvcfg_fiom), lit(0, width: 64))
    __io_rw_rdata_t_277_193 = cat(
      reg_pmp_7_cfg_l, lit(0, width: 2), reg_pmp_7_cfg_a, reg_pmp_7_cfg_x, reg_pmp_7_cfg_w,
      reg_pmp_7_cfg_r, reg_pmp_6_cfg_l, lit(0, width: 2), reg_pmp_6_cfg_a, reg_pmp_6_cfg_x,
      reg_pmp_6_cfg_w, reg_pmp_6_cfg_r, reg_pmp_5_cfg_l, lit(0, width: 2), reg_pmp_5_cfg_a,
      reg_pmp_5_cfg_x, reg_pmp_5_cfg_w, reg_pmp_5_cfg_r, reg_pmp_4_cfg_l, lit(0, width: 2),
      reg_pmp_4_cfg_a, reg_pmp_4_cfg_x, reg_pmp_4_cfg_w, reg_pmp_4_cfg_r, reg_pmp_3_cfg_l,
      lit(0, width: 2), reg_pmp_3_cfg_a, reg_pmp_3_cfg_x, reg_pmp_3_cfg_w, reg_pmp_3_cfg_r,
      reg_pmp_2_cfg_l, lit(0, width: 2), reg_pmp_2_cfg_a, reg_pmp_2_cfg_x, reg_pmp_2_cfg_w,
      reg_pmp_2_cfg_r, reg_pmp_1_cfg_l, lit(0, width: 2), reg_pmp_1_cfg_a, reg_pmp_1_cfg_x,
      reg_pmp_1_cfg_w, reg_pmp_1_cfg_r, reg_pmp_0_cfg_l, lit(0, width: 2), reg_pmp_0_cfg_a,
      reg_pmp_0_cfg_x, reg_pmp_0_cfg_w, reg_pmp_0_cfg_r
    )
    __io_rw_rdata_t_277_194 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_57), __io_rw_rdata_t_277_193, lit(0, width: 64))
    _io_rw_rdata_T_277 <= ((__io_rw_rdata_t_277_191 | __io_rw_rdata_t_277_192) | __io_rw_rdata_t_277_194)
    __gen_27_195 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_59), reg_pmp_0_addr, lit(0, width: 30))
    __gen_27_196 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_60), reg_pmp_1_addr, lit(0, width: 30))
    __gen_27_197 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_61), reg_pmp_2_addr, lit(0, width: 30))
    __gen_27_198 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_62), reg_pmp_3_addr, lit(0, width: 30))
    __gen_27_199 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_63), reg_pmp_4_addr, lit(0, width: 30))
    __gen_27_200 = (((((_io_rw_rdata_T_277[29..0] | __gen_27_195) | __gen_27_196) | __gen_27_197) | __gen_27_198) | __gen_27_199)
    __gen_27_201 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_64), reg_pmp_5_addr, lit(0, width: 30))
    __gen_27_202 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_65), reg_pmp_6_addr, lit(0, width: 30))
    __gen_27_203 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_66), reg_pmp_7_addr, lit(0, width: 30))
    _GEN_27 <= (((__gen_27_200 | __gen_27_201) | __gen_27_202) | __gen_27_203)
    __io_rw_rdata_t_298_204 = mux(reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_82), reg_custom_0, lit(0, width: 64))
    __io_rw_rdata_t_298_205 = cat(
      decoded_addr_decoded_decoded_invInputs[0], io_rw_addr[1],
      decoded_addr_decoded_decoded_invInputs[2], decoded_addr_decoded_decoded_invInputs[3],
      io_rw_addr[4], decoded_addr_decoded_decoded_invInputs[5],
      decoded_addr_decoded_decoded_invInputs[6], decoded_addr_decoded_decoded_invInputs[7],
      io_rw_addr[8], io_rw_addr[9], io_rw_addr[10], io_rw_addr[11]
    )
    __io_rw_rdata_t_298_206 = cat(
      _io_rw_rdata_T_277[63..30], _GEN_27[29..2], (_GEN_27[1] | reduce_and(__io_rw_rdata_t_298_205)),
      _GEN_27[0]
    )
    _io_rw_rdata_T_298 <= (__io_rw_rdata_t_298_204 | __io_rw_rdata_t_298_206)
    _csr_wen_T_4 <= (((io_rw_cmd == lit(6, width: 3)) | reduce_and(io_rw_cmd)) | (io_rw_cmd == lit(5, width: 3)))
    _GEN_29 <= (_wdata_T_2[5..0] & _wdata_T_6[5..0])
    _set_fs_dirty_207 = (reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_2) | reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_1))
    _set_fs_dirty_208 = ((_set_fs_dirty_207 | reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T)) | io_fcsr_flags_valid)
    set_fs_dirty <= mux(_csr_wen_T_4, (_set_fs_dirty_208 | io_set_fs_dirty), (io_fcsr_flags_valid | io_set_fs_dirty))
    nextSmall <= (cat(lit(0, width: 1), small_0) + cat(lit(0, width: 6), io_retire)).resize(7)
    _GEN_30 <= ((insn_ret & (~io_rw_addr[9])) & (~reg_mstatus_v))
    _GEN_31 <= ((~io_rw_addr[9]) | _GEN_23)
    _GEN_32 <= ((~insn_ret) | _GEN_31)
    _GEN_33 <= (_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_14))
    _GEN_34 <= cat(lit(0, width: 50), ((_wdata_T_2[13..0] & _wdata_T_6[13..0]) & lit(0x3f03, width: 14)))
    _GEN_35 <= (_wdata_T_2[15..0] & _wdata_T_6[15..0])
    nextSmall_2 <= (cat(lit(0, width: 1), small_2) + cat(lit(0, width: 6), io_counters_0_inc)).resize(7)
    nextSmall_3 <= (cat(lit(0, width: 1), small_3) + cat(lit(0, width: 6), io_counters_1_inc)).resize(7)
    wdata <= (_wdata_T_2 & _wdata_T_6)
    epc <= cat(io_pc[39..1], lit(0, width: 1))
    tval <= mux(insn_break, epc, io_tval)
    _GEN_36 <= ((exception & trapToDebug) & (~reg_debug))
    _GEN_37 <= (((~exception) | trapToDebug) | (~delegateVS))
    _GEN_38 <= ((((~exception) | trapToDebug) | delegateVS) | (~delegate))
    _GEN_39 <= (((~exception) | trapToDebug) | _GEN_21)
    __new_mip_wire_209 = mux(io_rw_cmd[1], cat(reg_mip_seip, lit(0, width: 3), reg_mip_stip, lit(0, width: 3), reg_mip_ssip), lit(0, width: 9))
    _new_mip_WIRE <= ((__new_mip_wire_209 | io_rw_wdata[9..1]) & (~mux(reduce_and(io_rw_cmd[1..0]), io_rw_wdata[9..1], lit(0, width: 9))))
    _GEN_40 <= cat(wdata[39..1], lit(0, width: 1))
    _new_dcsr_WIRE <= (_wdata_T_2[31..0] & _wdata_T_6[31..0])
    _GEN_41 <= (_wdata_T_2[39..0] & _wdata_T_6[39..0])
    _GEN_42 <= (_wdata_T_2[4..0] & _wdata_T_6[4..0])
    _GEN_43 <= ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_13)) & ((wdata[63..60] == lit(0, width: 4)) | (wdata[63..60] == lit(8, width: 4))))
    _newCfg_WIRE <= (_wdata_T_2[7..0] & _wdata_T_6[7..0])
    _GEN_44 <= ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_57)) & (~reg_pmp_0_cfg_l))
    _GEN_45 <= (_wdata_T_2[29..0] & _wdata_T_6[29..0])
    _newCfg_WIRE_1 <= (_wdata_T_2[15..8] & _wdata_T_6[15..8])
    _GEN_46 <= ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_57)) & (~reg_pmp_1_cfg_l))
    _newCfg_WIRE_2 <= (_wdata_T_2[23..16] & _wdata_T_6[23..16])
    _GEN_47 <= ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_57)) & (~reg_pmp_2_cfg_l))
    _newCfg_WIRE_3 <= (_wdata_T_2[31..24] & _wdata_T_6[31..24])
    _GEN_48 <= ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_57)) & (~reg_pmp_3_cfg_l))
    _newCfg_WIRE_4 <= (_wdata_T_2[39..32] & _wdata_T_6[39..32])
    _GEN_49 <= ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_57)) & (~reg_pmp_4_cfg_l))
    _newCfg_WIRE_5 <= (_wdata_T_2[47..40] & _wdata_T_6[47..40])
    _GEN_50 <= ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_57)) & (~reg_pmp_5_cfg_l))
    _newCfg_WIRE_6 <= (_wdata_T_2[55..48] & _wdata_T_6[55..48])
    _GEN_51 <= ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_57)) & (~reg_pmp_6_cfg_l))
    _GEN_52 <= ((reg_pmp_7_cfg_l & (~reg_pmp_7_cfg_a[1])) & reg_pmp_7_cfg_a[0])
    _newCfg_T_49 <= (_wdata_T_2[63..56] & _wdata_T_6[63..56])
    _GEN_53 <= ((_csr_wen_T_4 & reduce_and(_decoded_addr_decoded_decoded_andMatrixOutputs_T_57)) & (~reg_pmp_7_cfg_l))
    _GEN_54 <= mux(_GEN_30, reg_mstatus_spie, (_GEN_38 & reg_mstatus_sie))
    _GEN_55 <= (_GEN_30 | mux(_GEN_38, reg_mstatus_spie, reg_mstatus_sie))
    _GEN_56 <= ((~_GEN_30) & mux(_GEN_38, reg_mstatus_spp, reg_mstatus_prv[0]))
    nextSmall_1 <= (cat(lit(0, width: 1), small_1) + cat(lit(0, width: 6), (~io_csr_stall_0))).resize(7)
    io_rw_rdata <= _io_rw_rdata_T_298
    io_decode_0_fp_illegal <= io_decode_0_fp_illegal_0
    _io_decode_0_read_illegal_210 = (_io_decode_0_virtual_access_illegal_T_24 | (io_decode_0_inst[31..20] == lit(0x680, width: 12)))
    _io_decode_0_read_illegal_211 = ((_io_decode_0_system_illegal_T | (~csr_exists)) | (_io_decode_0_read_illegal_210 & (~allow_sfence_vma)))
    _io_decode_0_read_illegal_212 = ((io_decode_0_inst[31..20] > lit(0xbff, width: 12)) & (io_decode_0_inst[31..20] < lit(0xc20, width: 12)))
    _io_decode_0_read_illegal_213 = ((io_decode_0_inst[31..20] > lit(0xc7f, width: 12)) & (io_decode_0_inst[31..20] < lit(0xca0, width: 12)))
    _io_decode_0_read_illegal_214 = ((reg_mstatus_prv[1] | _io_decode_0_virtual_access_illegal_T_3[0]) & (reduce_or(reg_mstatus_prv) | _io_decode_0_virtual_access_illegal_T_11[0]))
    _io_decode_0_read_illegal_215 = ((_io_decode_0_read_illegal_212 | _io_decode_0_read_illegal_213) & (~_io_decode_0_read_illegal_214))
    _io_decode_0_read_illegal_216 = cat(
      io_decode_0_inst[24], io_decode_0_inst[25], io_decode_0_read_illegal_invInputs[0],
      io_decode_0_inst[27], io_decode_0_inst[28], io_decode_0_inst[29], io_decode_0_inst[30],
      io_decode_0_read_illegal_invInputs[5]
    )
    _io_decode_0_read_illegal_217 = ((_io_decode_0_read_illegal_211 | _io_decode_0_read_illegal_215) | (reduce_and(_io_decode_0_read_illegal_216) & (~reg_debug)))
    _io_decode_0_read_illegal_218 = cat(
      io_decode_0_fp_csr_invInputs[0], io_decode_0_fp_csr_invInputs[1],
      io_decode_0_fp_csr_invInputs[2], io_decode_0_fp_csr_invInputs[3]
    )
    io_decode_0_read_illegal <= (_io_decode_0_read_illegal_217 | (reduce_and(_io_decode_0_read_illegal_218) & io_decode_0_fp_illegal_0))
    io_decode_0_write_illegal <= reduce_and(io_decode_0_inst[31..30])
    _io_decode_0_write_flush_219 = ((io_decode_0_write_flush_addr_m > lit(0x33f, width: 12)) & (io_decode_0_write_flush_addr_m < lit(0x344, width: 12)))
    io_decode_0_write_flush <= (~_io_decode_0_write_flush_219)
    _io_decode_0_system_illegal_220 = cat(
      io_decode_0_inst[22], decoded_invInputs_1[21], decoded_invInputs_1[22], decoded_invInputs_1[23],
      decoded_invInputs_1[24], decoded_invInputs_1[25], io_decode_0_inst[28], decoded_invInputs_1[27],
      decoded_invInputs_1[28], decoded_invInputs_1[29]
    )
    _io_decode_0_system_illegal_221 = (_io_decode_0_system_illegal_T | (reduce_and(_io_decode_0_system_illegal_220) & (~(reg_mstatus_prv[1] | (~reg_mstatus_tw)))))
    _io_decode_0_system_illegal_222 = (reduce_or(_decoded_orMatrixOutputs_T_10) & (~(reg_mstatus_prv[1] | (~((~reg_mstatus_v) & reg_mstatus_tsr)))))
    _io_decode_0_system_illegal_223 = (((reduce_or(_decoded_orMatrixOutputs_T_10) & io_decode_0_inst[30]) & io_decode_0_inst[27]) & (~reg_debug))
    _io_decode_0_system_illegal_224 = ((_io_decode_0_system_illegal_221 | _io_decode_0_system_illegal_222) | _io_decode_0_system_illegal_223)
    _io_decode_0_system_illegal_225 = cat(
      io_decode_0_inst[0], io_decode_0_inst[1], decoded_invInputs_1[0], decoded_invInputs_1[1],
      io_decode_0_inst[4], io_decode_0_inst[5], io_decode_0_inst[6], decoded_invInputs_1[5],
      decoded_invInputs_1[6], decoded_invInputs_1[7], io_decode_0_inst[25], decoded_invInputs_1[24],
      decoded_invInputs_1[25], io_decode_0_inst[28], decoded_invInputs_1[27], decoded_invInputs_1[28],
      decoded_invInputs_1[29]
    )
    io_decode_0_system_illegal <= (_io_decode_0_system_illegal_224 | (reduce_and(_io_decode_0_system_illegal_225) & (~allow_sfence_vma)))
    io_csr_stall <= io_csr_stall_0
    io_singleStep <= io_singleStep_0
    io_status_debug <= reg_debug
    io_status_dprv <= mux((reg_mstatus_mprv & (~reg_debug)), reg_mstatus_mpp, reg_mstatus_prv)
    io_status_prv <= reg_mstatus_prv
    io_status_mxr <= reg_mstatus_mxr
    io_status_sum <= reg_mstatus_sum
    io_ptbr_mode <= reg_satp_mode
    io_ptbr_ppn <= reg_satp_ppn
    _io_evec_226 = mux(reg_mstatus_v, (~cat(_io_evec_T_5[39..2], (_io_evec_T_5[1..0] | lit(1, width: 2)))), (~cat(_io_evec_T[39..2], _GEN_16)))
    _io_evec_227 = mux(io_rw_addr[9], mux(_GEN_23, (~cat(_io_evec_T_10[39..2], _GEN_15)), (~cat(_io_evec_T_20[39..2], _GEN_14))), _io_evec_226)
    _io_evec_228 = cat(
      lit(0, width: 28),
      mux(reg_debug, cat(lit(128, width: 8), (~insn_break), lit(0, width: 3)), lit(0x800, width: 12))
    )
    _io_evec_229 = mux(((notDebugTVec_base[0] & cause[63]) & (cause[7..6] == lit(0, width: 2))), cat(notDebugTVec_base[39..8], cause[5..0]), notDebugTVec_base[39..2])
    io_evec <= mux(insn_ret, _io_evec_227, mux(trapToDebug, _io_evec_228, cat(_io_evec_229, lit(0, width: 2))))
    io_fcsr_rm <= reg_frm
    _io_interrupt_230 = ((((io_interrupts_debug | m_interrupts[15]) | m_interrupts[14]) | m_interrupts[13]) | m_interrupts[12])
    _io_interrupt_231 = ((((_io_interrupt_230 | m_interrupts[11]) | m_interrupts[3]) | m_interrupts[7]) | m_interrupts[9])
    _io_interrupt_232 = ((((_io_interrupt_231 | m_interrupts[1]) | m_interrupts[5]) | m_interrupts[10]) | m_interrupts[2])
    _io_interrupt_233 = ((((_io_interrupt_232 | m_interrupts[6]) | m_interrupts[8]) | m_interrupts[0]) | m_interrupts[4])
    _io_interrupt_234 = ((((_io_interrupt_233 | s_interrupts[15]) | s_interrupts[14]) | s_interrupts[13]) | s_interrupts[12])
    _io_interrupt_235 = ((((_io_interrupt_234 | s_interrupts[11]) | s_interrupts[3]) | s_interrupts[7]) | s_interrupts[9])
    _io_interrupt_236 = ((((_io_interrupt_235 | s_interrupts[1]) | s_interrupts[5]) | s_interrupts[10]) | s_interrupts[2])
    _io_interrupt_237 = ((((_io_interrupt_236 | s_interrupts[6]) | s_interrupts[8]) | s_interrupts[0]) | s_interrupts[4])
    io_interrupt <= (((_io_interrupt_237 & (~io_singleStep_0)) | reg_singleStepped) & (~(reg_debug | io_status_cease_r)))
    _io_interrupt_cause_238 = mux(s_interrupts[8], lit(8, width: 4), cat(lit(0, width: 1), (~s_interrupts[0]), lit(0, width: 2)))
    _io_interrupt_cause_239 = mux(s_interrupts[2], lit(2, width: 4), mux(s_interrupts[6], lit(6, width: 4), _io_interrupt_cause_238))
    _io_interrupt_cause_240 = mux(s_interrupts[5], lit(5, width: 4), mux(s_interrupts[10], lit(10, width: 4), _io_interrupt_cause_239))
    _io_interrupt_cause_241 = mux(s_interrupts[9], lit(9, width: 4), mux(s_interrupts[1], lit(1, width: 4), _io_interrupt_cause_240))
    _io_interrupt_cause_242 = mux(s_interrupts[3], lit(3, width: 4), mux(s_interrupts[7], lit(7, width: 4), _io_interrupt_cause_241))
    _io_interrupt_cause_243 = mux(s_interrupts[12], lit(12, width: 4), mux(s_interrupts[11], lit(11, width: 4), _io_interrupt_cause_242))
    _io_interrupt_cause_244 = mux(s_interrupts[14], lit(14, width: 4), mux(s_interrupts[13], lit(13, width: 4), _io_interrupt_cause_243))
    _io_interrupt_cause_245 = mux(m_interrupts[4], lit(4, width: 4), mux(s_interrupts[15], lit(15, width: 4), _io_interrupt_cause_244))
    _io_interrupt_cause_246 = mux(m_interrupts[8], lit(8, width: 4), mux(m_interrupts[0], lit(0, width: 4), _io_interrupt_cause_245))
    _io_interrupt_cause_247 = mux(m_interrupts[2], lit(2, width: 4), mux(m_interrupts[6], lit(6, width: 4), _io_interrupt_cause_246))
    _io_interrupt_cause_248 = mux(m_interrupts[5], lit(5, width: 4), mux(m_interrupts[10], lit(10, width: 4), _io_interrupt_cause_247))
    _io_interrupt_cause_249 = mux(m_interrupts[9], lit(9, width: 4), mux(m_interrupts[1], lit(1, width: 4), _io_interrupt_cause_248))
    _io_interrupt_cause_250 = mux(m_interrupts[3], lit(3, width: 4), mux(m_interrupts[7], lit(7, width: 4), _io_interrupt_cause_249))
    _io_interrupt_cause_251 = mux(m_interrupts[12], lit(12, width: 4), mux(m_interrupts[11], lit(11, width: 4), _io_interrupt_cause_250))
    _io_interrupt_cause_252 = mux(m_interrupts[14], lit(14, width: 4), mux(m_interrupts[13], lit(13, width: 4), _io_interrupt_cause_251))
    _io_interrupt_cause_253 = mux(io_interrupts_debug, lit(14, width: 4), mux(m_interrupts[15], lit(15, width: 4), _io_interrupt_cause_252))
    io_interrupt_cause <= (cat(lit(0, width: 60), _io_interrupt_cause_253) - lit(0x8000000000000000, width: 64))
    io_pmp_0_cfg_l <= reg_pmp_0_cfg_l
    io_pmp_0_cfg_a <= reg_pmp_0_cfg_a
    io_pmp_0_cfg_x <= reg_pmp_0_cfg_x
    io_pmp_0_cfg_w <= reg_pmp_0_cfg_w
    io_pmp_0_cfg_r <= reg_pmp_0_cfg_r
    io_pmp_0_addr <= reg_pmp_0_addr
    io_pmp_0_mask <= cat((_GEN_6 & (~(_GEN_6 + lit(1, width: 30)).resize(30))), lit(3, width: 2))
    io_pmp_1_cfg_l <= reg_pmp_1_cfg_l
    io_pmp_1_cfg_a <= reg_pmp_1_cfg_a
    io_pmp_1_cfg_x <= reg_pmp_1_cfg_x
    io_pmp_1_cfg_w <= reg_pmp_1_cfg_w
    io_pmp_1_cfg_r <= reg_pmp_1_cfg_r
    io_pmp_1_addr <= reg_pmp_1_addr
    io_pmp_1_mask <= cat((_GEN_7 & (~(_GEN_7 + lit(1, width: 30)).resize(30))), lit(3, width: 2))
    io_pmp_2_cfg_l <= reg_pmp_2_cfg_l
    io_pmp_2_cfg_a <= reg_pmp_2_cfg_a
    io_pmp_2_cfg_x <= reg_pmp_2_cfg_x
    io_pmp_2_cfg_w <= reg_pmp_2_cfg_w
    io_pmp_2_cfg_r <= reg_pmp_2_cfg_r
    io_pmp_2_addr <= reg_pmp_2_addr
    io_pmp_2_mask <= cat((_GEN_8 & (~(_GEN_8 + lit(1, width: 30)).resize(30))), lit(3, width: 2))
    io_pmp_3_cfg_l <= reg_pmp_3_cfg_l
    io_pmp_3_cfg_a <= reg_pmp_3_cfg_a
    io_pmp_3_cfg_x <= reg_pmp_3_cfg_x
    io_pmp_3_cfg_w <= reg_pmp_3_cfg_w
    io_pmp_3_cfg_r <= reg_pmp_3_cfg_r
    io_pmp_3_addr <= reg_pmp_3_addr
    io_pmp_3_mask <= cat((_GEN_9 & (~(_GEN_9 + lit(1, width: 30)).resize(30))), lit(3, width: 2))
    io_pmp_4_cfg_l <= reg_pmp_4_cfg_l
    io_pmp_4_cfg_a <= reg_pmp_4_cfg_a
    io_pmp_4_cfg_x <= reg_pmp_4_cfg_x
    io_pmp_4_cfg_w <= reg_pmp_4_cfg_w
    io_pmp_4_cfg_r <= reg_pmp_4_cfg_r
    io_pmp_4_addr <= reg_pmp_4_addr
    io_pmp_4_mask <= cat((_GEN_10 & (~(_GEN_10 + lit(1, width: 30)).resize(30))), lit(3, width: 2))
    io_pmp_5_cfg_l <= reg_pmp_5_cfg_l
    io_pmp_5_cfg_a <= reg_pmp_5_cfg_a
    io_pmp_5_cfg_x <= reg_pmp_5_cfg_x
    io_pmp_5_cfg_w <= reg_pmp_5_cfg_w
    io_pmp_5_cfg_r <= reg_pmp_5_cfg_r
    io_pmp_5_addr <= reg_pmp_5_addr
    io_pmp_5_mask <= cat((_GEN_11 & (~(_GEN_11 + lit(1, width: 30)).resize(30))), lit(3, width: 2))
    io_pmp_6_cfg_l <= reg_pmp_6_cfg_l
    io_pmp_6_cfg_a <= reg_pmp_6_cfg_a
    io_pmp_6_cfg_x <= reg_pmp_6_cfg_x
    io_pmp_6_cfg_w <= reg_pmp_6_cfg_w
    io_pmp_6_cfg_r <= reg_pmp_6_cfg_r
    io_pmp_6_addr <= reg_pmp_6_addr
    io_pmp_6_mask <= cat((_GEN_12 & (~(_GEN_12 + lit(1, width: 30)).resize(30))), lit(3, width: 2))
    io_pmp_7_cfg_l <= reg_pmp_7_cfg_l
    io_pmp_7_cfg_a <= reg_pmp_7_cfg_a
    io_pmp_7_cfg_x <= reg_pmp_7_cfg_x
    io_pmp_7_cfg_w <= reg_pmp_7_cfg_w
    io_pmp_7_cfg_r <= reg_pmp_7_cfg_r
    io_pmp_7_addr <= reg_pmp_7_addr
    io_pmp_7_mask <= cat((_GEN_13 & (~(_GEN_13 + lit(1, width: 30)).resize(30))), lit(3, width: 2))
    io_counters_0_eventSel <= reg_hpmevent_0
    io_counters_1_eventSel <= reg_hpmevent_1
    io_customCSRs_0_value <= reg_custom_0
  end
end
