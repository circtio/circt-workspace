# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/ITLB.sv:64 (fixed configuration)
class Itlb < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "ITLB"
  end

  input :clock
  input :reset
  input :io_req_valid
  input :io_req_bits_vaddr, width: 40
  input :io_req_bits_prv, width: 2
  output :io_resp_miss
  output :io_resp_paddr, width: 32
  output :io_resp_pf_inst
  output :io_resp_ae_inst
  input :io_sfence_valid
  input :io_sfence_bits_rs1
  input :io_sfence_bits_rs2
  input :io_sfence_bits_addr, width: 39
  input :io_ptw_req_ready
  output :io_ptw_req_valid
  output :io_ptw_req_bits_bits_addr, width: 27
  output :io_ptw_req_bits_bits_need_gpa
  input :io_ptw_resp_valid
  input :io_ptw_resp_bits_ae_ptw
  input :io_ptw_resp_bits_ae_final
  input :io_ptw_resp_bits_pf
  input :io_ptw_resp_bits_gf
  input :io_ptw_resp_bits_hr
  input :io_ptw_resp_bits_hw
  input :io_ptw_resp_bits_hx
  input :io_ptw_resp_bits_pte_ppn, width: 44
  input :io_ptw_resp_bits_pte_d
  input :io_ptw_resp_bits_pte_a
  input :io_ptw_resp_bits_pte_g
  input :io_ptw_resp_bits_pte_u
  input :io_ptw_resp_bits_pte_x
  input :io_ptw_resp_bits_pte_w
  input :io_ptw_resp_bits_pte_r
  input :io_ptw_resp_bits_pte_v
  input :io_ptw_resp_bits_level, width: 2
  input :io_ptw_resp_bits_homogeneous
  input :io_ptw_ptbr_mode, width: 4
  input :io_ptw_status_debug
  input :io_ptw_pmp_0_cfg_l
  input :io_ptw_pmp_0_cfg_a, width: 2
  input :io_ptw_pmp_0_cfg_x
  input :io_ptw_pmp_0_cfg_w
  input :io_ptw_pmp_0_cfg_r
  input :io_ptw_pmp_0_addr, width: 30
  input :io_ptw_pmp_0_mask, width: 32
  input :io_ptw_pmp_1_cfg_l
  input :io_ptw_pmp_1_cfg_a, width: 2
  input :io_ptw_pmp_1_cfg_x
  input :io_ptw_pmp_1_cfg_w
  input :io_ptw_pmp_1_cfg_r
  input :io_ptw_pmp_1_addr, width: 30
  input :io_ptw_pmp_1_mask, width: 32
  input :io_ptw_pmp_2_cfg_l
  input :io_ptw_pmp_2_cfg_a, width: 2
  input :io_ptw_pmp_2_cfg_x
  input :io_ptw_pmp_2_cfg_w
  input :io_ptw_pmp_2_cfg_r
  input :io_ptw_pmp_2_addr, width: 30
  input :io_ptw_pmp_2_mask, width: 32
  input :io_ptw_pmp_3_cfg_l
  input :io_ptw_pmp_3_cfg_a, width: 2
  input :io_ptw_pmp_3_cfg_x
  input :io_ptw_pmp_3_cfg_w
  input :io_ptw_pmp_3_cfg_r
  input :io_ptw_pmp_3_addr, width: 30
  input :io_ptw_pmp_3_mask, width: 32
  input :io_ptw_pmp_4_cfg_l
  input :io_ptw_pmp_4_cfg_a, width: 2
  input :io_ptw_pmp_4_cfg_x
  input :io_ptw_pmp_4_cfg_w
  input :io_ptw_pmp_4_cfg_r
  input :io_ptw_pmp_4_addr, width: 30
  input :io_ptw_pmp_4_mask, width: 32
  input :io_ptw_pmp_5_cfg_l
  input :io_ptw_pmp_5_cfg_a, width: 2
  input :io_ptw_pmp_5_cfg_x
  input :io_ptw_pmp_5_cfg_w
  input :io_ptw_pmp_5_cfg_r
  input :io_ptw_pmp_5_addr, width: 30
  input :io_ptw_pmp_5_mask, width: 32
  input :io_ptw_pmp_6_cfg_l
  input :io_ptw_pmp_6_cfg_a, width: 2
  input :io_ptw_pmp_6_cfg_x
  input :io_ptw_pmp_6_cfg_w
  input :io_ptw_pmp_6_cfg_r
  input :io_ptw_pmp_6_addr, width: 30
  input :io_ptw_pmp_6_mask, width: 32
  input :io_ptw_pmp_7_cfg_l
  input :io_ptw_pmp_7_cfg_a, width: 2
  input :io_ptw_pmp_7_cfg_x
  input :io_ptw_pmp_7_cfg_w
  input :io_ptw_pmp_7_cfg_r
  input :io_ptw_pmp_7_addr, width: 30
  input :io_ptw_pmp_7_mask, width: 32

  wire :_entries_barrier_12_io_y_ppn, width: 20
  wire :_entries_barrier_12_io_y_u
  wire :_entries_barrier_12_io_y_ae_ptw
  wire :_entries_barrier_12_io_y_ae_final
  wire :_entries_barrier_12_io_y_pf
  wire :_entries_barrier_12_io_y_gf
  wire :_entries_barrier_12_io_y_sx
  wire :_entries_barrier_11_io_y_ppn, width: 20
  wire :_entries_barrier_11_io_y_u
  wire :_entries_barrier_11_io_y_ae_ptw
  wire :_entries_barrier_11_io_y_ae_final
  wire :_entries_barrier_11_io_y_pf
  wire :_entries_barrier_11_io_y_gf
  wire :_entries_barrier_11_io_y_sx
  wire :_entries_barrier_11_io_y_px
  wire :_entries_barrier_10_io_y_ppn, width: 20
  wire :_entries_barrier_10_io_y_u
  wire :_entries_barrier_10_io_y_ae_ptw
  wire :_entries_barrier_10_io_y_ae_final
  wire :_entries_barrier_10_io_y_pf
  wire :_entries_barrier_10_io_y_gf
  wire :_entries_barrier_10_io_y_sx
  wire :_entries_barrier_10_io_y_px
  wire :_entries_barrier_9_io_y_ppn, width: 20
  wire :_entries_barrier_9_io_y_u
  wire :_entries_barrier_9_io_y_ae_ptw
  wire :_entries_barrier_9_io_y_ae_final
  wire :_entries_barrier_9_io_y_pf
  wire :_entries_barrier_9_io_y_gf
  wire :_entries_barrier_9_io_y_sx
  wire :_entries_barrier_9_io_y_px
  wire :_entries_barrier_8_io_y_ppn, width: 20
  wire :_entries_barrier_8_io_y_u
  wire :_entries_barrier_8_io_y_ae_ptw
  wire :_entries_barrier_8_io_y_ae_final
  wire :_entries_barrier_8_io_y_pf
  wire :_entries_barrier_8_io_y_gf
  wire :_entries_barrier_8_io_y_sx
  wire :_entries_barrier_8_io_y_px
  wire :_entries_barrier_7_io_y_ppn, width: 20
  wire :_entries_barrier_7_io_y_u
  wire :_entries_barrier_7_io_y_ae_ptw
  wire :_entries_barrier_7_io_y_ae_final
  wire :_entries_barrier_7_io_y_pf
  wire :_entries_barrier_7_io_y_gf
  wire :_entries_barrier_7_io_y_sx
  wire :_entries_barrier_7_io_y_px
  wire :_entries_barrier_6_io_y_ppn, width: 20
  wire :_entries_barrier_6_io_y_u
  wire :_entries_barrier_6_io_y_ae_ptw
  wire :_entries_barrier_6_io_y_ae_final
  wire :_entries_barrier_6_io_y_pf
  wire :_entries_barrier_6_io_y_gf
  wire :_entries_barrier_6_io_y_sx
  wire :_entries_barrier_6_io_y_px
  wire :_entries_barrier_5_io_y_ppn, width: 20
  wire :_entries_barrier_5_io_y_u
  wire :_entries_barrier_5_io_y_ae_ptw
  wire :_entries_barrier_5_io_y_ae_final
  wire :_entries_barrier_5_io_y_pf
  wire :_entries_barrier_5_io_y_gf
  wire :_entries_barrier_5_io_y_sx
  wire :_entries_barrier_5_io_y_px
  wire :_entries_barrier_4_io_y_ppn, width: 20
  wire :_entries_barrier_4_io_y_u
  wire :_entries_barrier_4_io_y_ae_ptw
  wire :_entries_barrier_4_io_y_ae_final
  wire :_entries_barrier_4_io_y_pf
  wire :_entries_barrier_4_io_y_gf
  wire :_entries_barrier_4_io_y_sx
  wire :_entries_barrier_4_io_y_px
  wire :_entries_barrier_3_io_y_ppn, width: 20
  wire :_entries_barrier_3_io_y_u
  wire :_entries_barrier_3_io_y_ae_ptw
  wire :_entries_barrier_3_io_y_ae_final
  wire :_entries_barrier_3_io_y_pf
  wire :_entries_barrier_3_io_y_gf
  wire :_entries_barrier_3_io_y_sx
  wire :_entries_barrier_3_io_y_px
  wire :_entries_barrier_2_io_y_ppn, width: 20
  wire :_entries_barrier_2_io_y_u
  wire :_entries_barrier_2_io_y_ae_ptw
  wire :_entries_barrier_2_io_y_ae_final
  wire :_entries_barrier_2_io_y_pf
  wire :_entries_barrier_2_io_y_gf
  wire :_entries_barrier_2_io_y_sx
  wire :_entries_barrier_2_io_y_px
  wire :_entries_barrier_1_io_y_ppn, width: 20
  wire :_entries_barrier_1_io_y_u
  wire :_entries_barrier_1_io_y_ae_ptw
  wire :_entries_barrier_1_io_y_ae_final
  wire :_entries_barrier_1_io_y_pf
  wire :_entries_barrier_1_io_y_gf
  wire :_entries_barrier_1_io_y_sx
  wire :_entries_barrier_1_io_y_px
  wire :_entries_barrier_io_y_ppn, width: 20
  wire :_entries_barrier_io_y_u
  wire :_entries_barrier_io_y_ae_ptw
  wire :_entries_barrier_io_y_ae_final
  wire :_entries_barrier_io_y_pf
  wire :_entries_barrier_io_y_gf
  wire :_entries_barrier_io_y_sx
  wire :_entries_barrier_io_y_px
  wire :_pma_io_resp_cacheable
  wire :_pma_io_resp_r
  wire :_pma_io_resp_w
  wire :_pma_io_resp_pp
  wire :_pma_io_resp_al
  wire :_pma_io_resp_aa
  wire :_pma_io_resp_x
  wire :_pma_io_resp_eff
  wire :_pmp_io_r
  wire :_pmp_io_w
  wire :_pmp_io_x
  wire :_mpu_ppn_barrier_io_y_ppn, width: 20
  wire :sectored_entries_0_0_tag_vpn, width: 27
  wire :sectored_entries_0_0_tag_v
  wire :sectored_entries_0_0_data_0, width: 42
  wire :sectored_entries_0_0_data_1, width: 42
  wire :sectored_entries_0_0_data_2, width: 42
  wire :sectored_entries_0_0_data_3, width: 42
  wire :sectored_entries_0_0_valid_0
  wire :sectored_entries_0_0_valid_1
  wire :sectored_entries_0_0_valid_2
  wire :sectored_entries_0_0_valid_3
  wire :sectored_entries_0_1_tag_vpn, width: 27
  wire :sectored_entries_0_1_tag_v
  wire :sectored_entries_0_1_data_0, width: 42
  wire :sectored_entries_0_1_data_1, width: 42
  wire :sectored_entries_0_1_data_2, width: 42
  wire :sectored_entries_0_1_data_3, width: 42
  wire :sectored_entries_0_1_valid_0
  wire :sectored_entries_0_1_valid_1
  wire :sectored_entries_0_1_valid_2
  wire :sectored_entries_0_1_valid_3
  wire :sectored_entries_0_2_tag_vpn, width: 27
  wire :sectored_entries_0_2_tag_v
  wire :sectored_entries_0_2_data_0, width: 42
  wire :sectored_entries_0_2_data_1, width: 42
  wire :sectored_entries_0_2_data_2, width: 42
  wire :sectored_entries_0_2_data_3, width: 42
  wire :sectored_entries_0_2_valid_0
  wire :sectored_entries_0_2_valid_1
  wire :sectored_entries_0_2_valid_2
  wire :sectored_entries_0_2_valid_3
  wire :sectored_entries_0_3_tag_vpn, width: 27
  wire :sectored_entries_0_3_tag_v
  wire :sectored_entries_0_3_data_0, width: 42
  wire :sectored_entries_0_3_data_1, width: 42
  wire :sectored_entries_0_3_data_2, width: 42
  wire :sectored_entries_0_3_data_3, width: 42
  wire :sectored_entries_0_3_valid_0
  wire :sectored_entries_0_3_valid_1
  wire :sectored_entries_0_3_valid_2
  wire :sectored_entries_0_3_valid_3
  wire :sectored_entries_0_4_tag_vpn, width: 27
  wire :sectored_entries_0_4_tag_v
  wire :sectored_entries_0_4_data_0, width: 42
  wire :sectored_entries_0_4_data_1, width: 42
  wire :sectored_entries_0_4_data_2, width: 42
  wire :sectored_entries_0_4_data_3, width: 42
  wire :sectored_entries_0_4_valid_0
  wire :sectored_entries_0_4_valid_1
  wire :sectored_entries_0_4_valid_2
  wire :sectored_entries_0_4_valid_3
  wire :sectored_entries_0_5_tag_vpn, width: 27
  wire :sectored_entries_0_5_tag_v
  wire :sectored_entries_0_5_data_0, width: 42
  wire :sectored_entries_0_5_data_1, width: 42
  wire :sectored_entries_0_5_data_2, width: 42
  wire :sectored_entries_0_5_data_3, width: 42
  wire :sectored_entries_0_5_valid_0
  wire :sectored_entries_0_5_valid_1
  wire :sectored_entries_0_5_valid_2
  wire :sectored_entries_0_5_valid_3
  wire :sectored_entries_0_6_tag_vpn, width: 27
  wire :sectored_entries_0_6_tag_v
  wire :sectored_entries_0_6_data_0, width: 42
  wire :sectored_entries_0_6_data_1, width: 42
  wire :sectored_entries_0_6_data_2, width: 42
  wire :sectored_entries_0_6_data_3, width: 42
  wire :sectored_entries_0_6_valid_0
  wire :sectored_entries_0_6_valid_1
  wire :sectored_entries_0_6_valid_2
  wire :sectored_entries_0_6_valid_3
  wire :sectored_entries_0_7_tag_vpn, width: 27
  wire :sectored_entries_0_7_tag_v
  wire :sectored_entries_0_7_data_0, width: 42
  wire :sectored_entries_0_7_data_1, width: 42
  wire :sectored_entries_0_7_data_2, width: 42
  wire :sectored_entries_0_7_data_3, width: 42
  wire :sectored_entries_0_7_valid_0
  wire :sectored_entries_0_7_valid_1
  wire :sectored_entries_0_7_valid_2
  wire :sectored_entries_0_7_valid_3
  wire :superpage_entries_0_level, width: 2
  wire :superpage_entries_0_tag_vpn, width: 27
  wire :superpage_entries_0_tag_v
  wire :superpage_entries_0_data_0, width: 42
  wire :superpage_entries_0_valid_0
  wire :superpage_entries_1_level, width: 2
  wire :superpage_entries_1_tag_vpn, width: 27
  wire :superpage_entries_1_tag_v
  wire :superpage_entries_1_data_0, width: 42
  wire :superpage_entries_1_valid_0
  wire :superpage_entries_2_level, width: 2
  wire :superpage_entries_2_tag_vpn, width: 27
  wire :superpage_entries_2_tag_v
  wire :superpage_entries_2_data_0, width: 42
  wire :superpage_entries_2_valid_0
  wire :superpage_entries_3_level, width: 2
  wire :superpage_entries_3_tag_vpn, width: 27
  wire :superpage_entries_3_tag_v
  wire :superpage_entries_3_data_0, width: 42
  wire :superpage_entries_3_valid_0
  wire :special_entry_level, width: 2
  wire :special_entry_tag_vpn, width: 27
  wire :special_entry_data_0, width: 42
  wire :special_entry_valid_0
  wire :state, width: 2
  wire :r_refill_tag, width: 27
  wire :waddr, width: 2
  wire :r_sectored_repl_addr, width: 3
  wire :r_sectored_hit_valid
  wire :r_sectored_hit_bits, width: 3
  wire :r_need_gpa
  wire :_vm_enabled_T_1
  wire :io_ptw_req_valid_0
  wire :ignore_13
  wire :mpu_ppn, width: 28
  wire :mpu_priv, width: 3
  wire :deny_access_to_debug
  wire :prot_x
  wire :_hitsVec_T, width: 25
  wire :_hitsVec_T_6, width: 25
  wire :_hitsVec_T_12, width: 25
  wire :_hitsVec_T_18, width: 25
  wire :_hitsVec_T_24, width: 25
  wire :_hitsVec_T_30, width: 25
  wire :_hitsVec_T_36, width: 25
  wire :_hitsVec_T_42, width: 25
  wire :_hitsVec_T_58, width: 18
  wire :ignore_1
  wire :_hitsVec_T_73, width: 18
  wire :ignore_4
  wire :_hitsVec_T_88, width: 18
  wire :ignore_7
  wire :_hitsVec_T_103, width: 18
  wire :ignore_10
  wire :_GEN, width: 4
  wire :hitsVec_0
  wire :_GEN_0, width: 4
  wire :hitsVec_1
  wire :_GEN_1, width: 4
  wire :hitsVec_2
  wire :_GEN_2, width: 4
  wire :hitsVec_3
  wire :_GEN_3, width: 4
  wire :hitsVec_4
  wire :_GEN_4, width: 4
  wire :hitsVec_5
  wire :_GEN_5, width: 4
  wire :hitsVec_6
  wire :_GEN_6, width: 4
  wire :hitsVec_7
  wire :hitsVec_8
  wire :hitsVec_9
  wire :hitsVec_10
  wire :hitsVec_11
  wire :_hitsVec_T_118, width: 27
  wire :hitsVec_12
  wire :real_hits, width: 13
  wire :hits, width: 14
  wire :_GEN_7, width: 168
  wire :_entries_WIRE_1, width: 42
  wire :_GEN_8, width: 168
  wire :_entries_WIRE_3, width: 42
  wire :_GEN_9, width: 168
  wire :_entries_WIRE_5, width: 42
  wire :_GEN_10, width: 168
  wire :_entries_WIRE_7, width: 42
  wire :_GEN_11, width: 168
  wire :_entries_WIRE_9, width: 42
  wire :_GEN_12, width: 168
  wire :_entries_WIRE_11, width: 42
  wire :_GEN_13, width: 168
  wire :_entries_WIRE_13, width: 42
  wire :_GEN_14, width: 168
  wire :_entries_WIRE_15, width: 42
  wire :bad_va
  wire :tlb_miss
  wire :state_vec_0, width: 7
  wire :state_reg_1, width: 3
  wire :multipleHits_rightOne_1
  wire :multipleHits_leftOne_2
  wire :multipleHits_rightOne_3
  wire :multipleHits_rightOne_4
  wire :multipleHits_rightOne_6
  wire :multipleHits_leftOne_8
  wire :multipleHits_leftOne_10
  wire :multipleHits_rightOne_9
  wire :multipleHits_rightOne_10
  wire :multipleHits
  wire :_r_superpage_repl_addr_T_5, width: 3
  wire :superpage_hits_1
  wire :superpage_hits_2
  wire :superpage_hits_3
  wire :_GEN_15
  wire :hi_4, width: 2
  wire :_state_reg_T_5
  wire :invalidate_refill
  wire :prot_r
  wire :prot_w
  wire :_r_sectored_repl_addr_valids_T
  wire :sector_hits_0
  wire :_r_sectored_repl_addr_valids_T_3
  wire :sector_hits_1
  wire :_r_sectored_repl_addr_valids_T_6
  wire :sector_hits_2
  wire :_r_sectored_repl_addr_valids_T_9
  wire :sector_hits_3
  wire :_r_sectored_repl_addr_valids_T_12
  wire :sector_hits_4
  wire :_r_sectored_repl_addr_valids_T_15
  wire :sector_hits_5
  wire :_r_sectored_repl_addr_valids_T_18
  wire :sector_hits_6
  wire :_r_sectored_repl_addr_valids_T_21
  wire :sector_hits_7
  wire :newEntry_g
  wire :newEntry_sr
  wire :newEntry_sw
  wire :newEntry_sx
  wire :_GEN_16
  wire :_GEN_17
  wire :_GEN_18
  wire :_GEN_19
  wire :_GEN_20
  wire :_GEN_21
  wire :_GEN_22
  wire :_GEN_23
  wire :_GEN_24
  wire :_GEN_25
  wire :_GEN_26
  wire :_GEN_27
  wire :_GEN_28
  wire :_GEN_29
  wire :waddr_1, width: 3
  wire :_GEN_30
  wire :_GEN_31
  wire :_GEN_32
  wire :_GEN_33
  wire :_GEN_34
  wire :_GEN_35
  wire :_sectored_entries_0_0_data_T, width: 42
  wire :_GEN_36
  wire :_GEN_37
  wire :_GEN_38
  wire :_GEN_39
  wire :_GEN_40
  wire :_GEN_41
  wire :_GEN_42
  wire :_GEN_43
  wire :_GEN_44
  wire :_sectored_entries_0_1_data_T, width: 42
  wire :_GEN_45
  wire :_GEN_46
  wire :_GEN_47
  wire :_GEN_48
  wire :_GEN_49
  wire :_GEN_50
  wire :_GEN_51
  wire :_GEN_52
  wire :_GEN_53
  wire :_sectored_entries_0_2_data_T, width: 42
  wire :_GEN_54
  wire :_GEN_55
  wire :_GEN_56
  wire :_GEN_57
  wire :_GEN_58
  wire :_GEN_59
  wire :_GEN_60
  wire :_GEN_61
  wire :_GEN_62
  wire :_sectored_entries_0_3_data_T, width: 42
  wire :_GEN_63
  wire :_GEN_64
  wire :_GEN_65
  wire :_GEN_66
  wire :_GEN_67
  wire :_GEN_68
  wire :_GEN_69
  wire :_GEN_70
  wire :_GEN_71
  wire :_sectored_entries_0_4_data_T, width: 42
  wire :_GEN_72
  wire :_GEN_73
  wire :_GEN_74
  wire :_GEN_75
  wire :_GEN_76
  wire :_GEN_77
  wire :_GEN_78
  wire :_GEN_79
  wire :_GEN_80
  wire :_sectored_entries_0_5_data_T, width: 42
  wire :_GEN_81
  wire :_GEN_82
  wire :_GEN_83
  wire :_GEN_84
  wire :_GEN_85
  wire :_GEN_86
  wire :_GEN_87
  wire :_GEN_88
  wire :_GEN_89
  wire :_sectored_entries_0_6_data_T, width: 42
  wire :_GEN_90
  wire :_GEN_91
  wire :_GEN_92
  wire :_GEN_93
  wire :_GEN_94
  wire :_GEN_95
  wire :_GEN_96
  wire :_GEN_97
  wire :_sectored_entries_0_7_data_T, width: 42
  wire :_GEN_98
  wire :_GEN_99
  wire :_GEN_100
  wire :_GEN_101
  wire :_GEN_102, width: 3
  wire :_GEN_103, width: 3
  wire :_GEN_104
  wire :_GEN_105
  wire :_GEN_106
  wire :_GEN_107
  wire :_GEN_108
  wire :_GEN_109
  wire :_GEN_110
  wire :_GEN_111
  wire :_GEN_112
  wire :_GEN_113
  wire :_GEN_114
  wire :_GEN_115
  wire :_GEN_116
  wire :_GEN_117
  wire :_GEN_118
  wire :_GEN_119
  wire :_GEN_120
  wire :_GEN_121
  wire :_GEN_122
  wire :_GEN_123
  wire :_GEN_124
  wire :_GEN_125
  wire :_GEN_126
  wire :_GEN_127
  wire :_GEN_128
  wire :_GEN_129
  wire :_GEN_130
  wire :_GEN_131
  wire :_GEN_132
  wire :_GEN_133
  wire :_GEN_134
  wire :_GEN_135
  wire :_GEN_136
  wire :_GEN_137
  wire :_GEN_138
  wire :_GEN_139
  wire :_GEN_140
  wire :_GEN_141
  wire :_GEN_142
  wire :_GEN_143
  wire :_GEN_144
  wire :_GEN_145
  wire :_GEN_146
  wire :_GEN_147
  wire :_GEN_148
  wire :_GEN_149
  wire :_GEN_150
  wire :_GEN_151
  wire :_GEN_152
  wire :_GEN_153
  wire :_GEN_154
  wire :_GEN_155
  wire :_GEN_156
  wire :_GEN_157
  wire :_GEN_158
  wire :_GEN_159
  wire :_GEN_160
  wire :_GEN_161
  wire :_GEN_162
  wire :_GEN_163
  wire :_GEN_164
  wire :_GEN_165
  wire :_GEN_166
  wire :_r_sectored_repl_addr_valids_T_2
  wire :_r_sectored_repl_addr_valids_T_5
  wire :_r_sectored_repl_addr_valids_T_8
  wire :_r_sectored_repl_addr_valids_T_11
  wire :_r_sectored_repl_addr_valids_T_14
  wire :_r_sectored_repl_addr_valids_T_17
  wire :_r_sectored_repl_addr_valids_T_20
  wire :_r_sectored_repl_addr_T_11, width: 7
  wire :_r_sectored_hit_bits_T_2, width: 3
  wire :hi_1, width: 4
  wire :_GEN_167, width: 3
  wire :_state_vec_0_T_6
  wire :mpu_ppn_barrier_io_x_ppn, width: 20
  wire :mpu_ppn_barrier_io_x_u
  wire :mpu_ppn_barrier_io_x_ae_ptw
  wire :mpu_ppn_barrier_io_x_ae_final
  wire :mpu_ppn_barrier_io_x_pf
  wire :mpu_ppn_barrier_io_x_gf
  wire :mpu_ppn_barrier_io_x_sx
  wire :mpu_ppn_barrier_io_x_px
  wire :pmp_io_prv, width: 2
  wire :pmp_io_addr, width: 32
  wire :pmp_io_size, width: 2
  wire :pma_io_paddr, width: 40
  wire :entries_barrier_io_x_ppn, width: 20
  wire :entries_barrier_io_x_u
  wire :entries_barrier_io_x_ae_ptw
  wire :entries_barrier_io_x_ae_final
  wire :entries_barrier_io_x_pf
  wire :entries_barrier_io_x_gf
  wire :entries_barrier_io_x_sx
  wire :entries_barrier_io_x_px
  wire :entries_barrier_1_io_x_ppn, width: 20
  wire :entries_barrier_1_io_x_u
  wire :entries_barrier_1_io_x_ae_ptw
  wire :entries_barrier_1_io_x_ae_final
  wire :entries_barrier_1_io_x_pf
  wire :entries_barrier_1_io_x_gf
  wire :entries_barrier_1_io_x_sx
  wire :entries_barrier_1_io_x_px
  wire :entries_barrier_2_io_x_ppn, width: 20
  wire :entries_barrier_2_io_x_u
  wire :entries_barrier_2_io_x_ae_ptw
  wire :entries_barrier_2_io_x_ae_final
  wire :entries_barrier_2_io_x_pf
  wire :entries_barrier_2_io_x_gf
  wire :entries_barrier_2_io_x_sx
  wire :entries_barrier_2_io_x_px
  wire :entries_barrier_3_io_x_ppn, width: 20
  wire :entries_barrier_3_io_x_u
  wire :entries_barrier_3_io_x_ae_ptw
  wire :entries_barrier_3_io_x_ae_final
  wire :entries_barrier_3_io_x_pf
  wire :entries_barrier_3_io_x_gf
  wire :entries_barrier_3_io_x_sx
  wire :entries_barrier_3_io_x_px
  wire :entries_barrier_4_io_x_ppn, width: 20
  wire :entries_barrier_4_io_x_u
  wire :entries_barrier_4_io_x_ae_ptw
  wire :entries_barrier_4_io_x_ae_final
  wire :entries_barrier_4_io_x_pf
  wire :entries_barrier_4_io_x_gf
  wire :entries_barrier_4_io_x_sx
  wire :entries_barrier_4_io_x_px
  wire :entries_barrier_5_io_x_ppn, width: 20
  wire :entries_barrier_5_io_x_u
  wire :entries_barrier_5_io_x_ae_ptw
  wire :entries_barrier_5_io_x_ae_final
  wire :entries_barrier_5_io_x_pf
  wire :entries_barrier_5_io_x_gf
  wire :entries_barrier_5_io_x_sx
  wire :entries_barrier_5_io_x_px
  wire :entries_barrier_6_io_x_ppn, width: 20
  wire :entries_barrier_6_io_x_u
  wire :entries_barrier_6_io_x_ae_ptw
  wire :entries_barrier_6_io_x_ae_final
  wire :entries_barrier_6_io_x_pf
  wire :entries_barrier_6_io_x_gf
  wire :entries_barrier_6_io_x_sx
  wire :entries_barrier_6_io_x_px
  wire :entries_barrier_7_io_x_ppn, width: 20
  wire :entries_barrier_7_io_x_u
  wire :entries_barrier_7_io_x_ae_ptw
  wire :entries_barrier_7_io_x_ae_final
  wire :entries_barrier_7_io_x_pf
  wire :entries_barrier_7_io_x_gf
  wire :entries_barrier_7_io_x_sx
  wire :entries_barrier_7_io_x_px
  wire :entries_barrier_8_io_x_ppn, width: 20
  wire :entries_barrier_8_io_x_u
  wire :entries_barrier_8_io_x_ae_ptw
  wire :entries_barrier_8_io_x_ae_final
  wire :entries_barrier_8_io_x_pf
  wire :entries_barrier_8_io_x_gf
  wire :entries_barrier_8_io_x_sx
  wire :entries_barrier_8_io_x_px
  wire :entries_barrier_9_io_x_ppn, width: 20
  wire :entries_barrier_9_io_x_u
  wire :entries_barrier_9_io_x_ae_ptw
  wire :entries_barrier_9_io_x_ae_final
  wire :entries_barrier_9_io_x_pf
  wire :entries_barrier_9_io_x_gf
  wire :entries_barrier_9_io_x_sx
  wire :entries_barrier_9_io_x_px
  wire :entries_barrier_10_io_x_ppn, width: 20
  wire :entries_barrier_10_io_x_u
  wire :entries_barrier_10_io_x_ae_ptw
  wire :entries_barrier_10_io_x_ae_final
  wire :entries_barrier_10_io_x_pf
  wire :entries_barrier_10_io_x_gf
  wire :entries_barrier_10_io_x_sx
  wire :entries_barrier_10_io_x_px
  wire :entries_barrier_11_io_x_ppn, width: 20
  wire :entries_barrier_11_io_x_u
  wire :entries_barrier_11_io_x_ae_ptw
  wire :entries_barrier_11_io_x_ae_final
  wire :entries_barrier_11_io_x_pf
  wire :entries_barrier_11_io_x_gf
  wire :entries_barrier_11_io_x_sx
  wire :entries_barrier_11_io_x_px
  wire :entries_barrier_12_io_x_ppn, width: 20
  wire :entries_barrier_12_io_x_u
  wire :entries_barrier_12_io_x_ae_ptw
  wire :entries_barrier_12_io_x_ae_final
  wire :entries_barrier_12_io_x_pf
  wire :entries_barrier_12_io_x_gf
  wire :entries_barrier_12_io_x_sx
  wire :entries_barrier_12_io_x_px

  instance :mpu_ppn_barrier, OptimizationBarrierTlbEntryData
  port :mpu_ppn_barrier_io_x_ppn => [:mpu_ppn_barrier, :io_x_ppn]
  port :mpu_ppn_barrier_io_x_u => [:mpu_ppn_barrier, :io_x_u]
  port :mpu_ppn_barrier_io_x_ae_ptw => [:mpu_ppn_barrier, :io_x_ae_ptw]
  port :mpu_ppn_barrier_io_x_ae_final => [:mpu_ppn_barrier, :io_x_ae_final]
  port :mpu_ppn_barrier_io_x_pf => [:mpu_ppn_barrier, :io_x_pf]
  port :mpu_ppn_barrier_io_x_gf => [:mpu_ppn_barrier, :io_x_gf]
  port :mpu_ppn_barrier_io_x_sx => [:mpu_ppn_barrier, :io_x_sx]
  port :mpu_ppn_barrier_io_x_px => [:mpu_ppn_barrier, :io_x_px]
  port [:mpu_ppn_barrier, :io_y_ppn] => :_mpu_ppn_barrier_io_y_ppn

  instance :pmp, PmpCheckerS3
  port :pmp_io_prv => [:pmp, :io_prv]
  port :io_ptw_pmp_0_cfg_l => [:pmp, :io_pmp_0_cfg_l]
  port :io_ptw_pmp_0_cfg_a => [:pmp, :io_pmp_0_cfg_a]
  port :io_ptw_pmp_0_cfg_x => [:pmp, :io_pmp_0_cfg_x]
  port :io_ptw_pmp_0_cfg_w => [:pmp, :io_pmp_0_cfg_w]
  port :io_ptw_pmp_0_cfg_r => [:pmp, :io_pmp_0_cfg_r]
  port :io_ptw_pmp_0_addr => [:pmp, :io_pmp_0_addr]
  port :io_ptw_pmp_0_mask => [:pmp, :io_pmp_0_mask]
  port :io_ptw_pmp_1_cfg_l => [:pmp, :io_pmp_1_cfg_l]
  port :io_ptw_pmp_1_cfg_a => [:pmp, :io_pmp_1_cfg_a]
  port :io_ptw_pmp_1_cfg_x => [:pmp, :io_pmp_1_cfg_x]
  port :io_ptw_pmp_1_cfg_w => [:pmp, :io_pmp_1_cfg_w]
  port :io_ptw_pmp_1_cfg_r => [:pmp, :io_pmp_1_cfg_r]
  port :io_ptw_pmp_1_addr => [:pmp, :io_pmp_1_addr]
  port :io_ptw_pmp_1_mask => [:pmp, :io_pmp_1_mask]
  port :io_ptw_pmp_2_cfg_l => [:pmp, :io_pmp_2_cfg_l]
  port :io_ptw_pmp_2_cfg_a => [:pmp, :io_pmp_2_cfg_a]
  port :io_ptw_pmp_2_cfg_x => [:pmp, :io_pmp_2_cfg_x]
  port :io_ptw_pmp_2_cfg_w => [:pmp, :io_pmp_2_cfg_w]
  port :io_ptw_pmp_2_cfg_r => [:pmp, :io_pmp_2_cfg_r]
  port :io_ptw_pmp_2_addr => [:pmp, :io_pmp_2_addr]
  port :io_ptw_pmp_2_mask => [:pmp, :io_pmp_2_mask]
  port :io_ptw_pmp_3_cfg_l => [:pmp, :io_pmp_3_cfg_l]
  port :io_ptw_pmp_3_cfg_a => [:pmp, :io_pmp_3_cfg_a]
  port :io_ptw_pmp_3_cfg_x => [:pmp, :io_pmp_3_cfg_x]
  port :io_ptw_pmp_3_cfg_w => [:pmp, :io_pmp_3_cfg_w]
  port :io_ptw_pmp_3_cfg_r => [:pmp, :io_pmp_3_cfg_r]
  port :io_ptw_pmp_3_addr => [:pmp, :io_pmp_3_addr]
  port :io_ptw_pmp_3_mask => [:pmp, :io_pmp_3_mask]
  port :io_ptw_pmp_4_cfg_l => [:pmp, :io_pmp_4_cfg_l]
  port :io_ptw_pmp_4_cfg_a => [:pmp, :io_pmp_4_cfg_a]
  port :io_ptw_pmp_4_cfg_x => [:pmp, :io_pmp_4_cfg_x]
  port :io_ptw_pmp_4_cfg_w => [:pmp, :io_pmp_4_cfg_w]
  port :io_ptw_pmp_4_cfg_r => [:pmp, :io_pmp_4_cfg_r]
  port :io_ptw_pmp_4_addr => [:pmp, :io_pmp_4_addr]
  port :io_ptw_pmp_4_mask => [:pmp, :io_pmp_4_mask]
  port :io_ptw_pmp_5_cfg_l => [:pmp, :io_pmp_5_cfg_l]
  port :io_ptw_pmp_5_cfg_a => [:pmp, :io_pmp_5_cfg_a]
  port :io_ptw_pmp_5_cfg_x => [:pmp, :io_pmp_5_cfg_x]
  port :io_ptw_pmp_5_cfg_w => [:pmp, :io_pmp_5_cfg_w]
  port :io_ptw_pmp_5_cfg_r => [:pmp, :io_pmp_5_cfg_r]
  port :io_ptw_pmp_5_addr => [:pmp, :io_pmp_5_addr]
  port :io_ptw_pmp_5_mask => [:pmp, :io_pmp_5_mask]
  port :io_ptw_pmp_6_cfg_l => [:pmp, :io_pmp_6_cfg_l]
  port :io_ptw_pmp_6_cfg_a => [:pmp, :io_pmp_6_cfg_a]
  port :io_ptw_pmp_6_cfg_x => [:pmp, :io_pmp_6_cfg_x]
  port :io_ptw_pmp_6_cfg_w => [:pmp, :io_pmp_6_cfg_w]
  port :io_ptw_pmp_6_cfg_r => [:pmp, :io_pmp_6_cfg_r]
  port :io_ptw_pmp_6_addr => [:pmp, :io_pmp_6_addr]
  port :io_ptw_pmp_6_mask => [:pmp, :io_pmp_6_mask]
  port :io_ptw_pmp_7_cfg_l => [:pmp, :io_pmp_7_cfg_l]
  port :io_ptw_pmp_7_cfg_a => [:pmp, :io_pmp_7_cfg_a]
  port :io_ptw_pmp_7_cfg_x => [:pmp, :io_pmp_7_cfg_x]
  port :io_ptw_pmp_7_cfg_w => [:pmp, :io_pmp_7_cfg_w]
  port :io_ptw_pmp_7_cfg_r => [:pmp, :io_pmp_7_cfg_r]
  port :io_ptw_pmp_7_addr => [:pmp, :io_pmp_7_addr]
  port :io_ptw_pmp_7_mask => [:pmp, :io_pmp_7_mask]
  port :pmp_io_addr => [:pmp, :io_addr]
  port :pmp_io_size => [:pmp, :io_size]
  port [:pmp, :io_r] => :_pmp_io_r
  port [:pmp, :io_w] => :_pmp_io_w
  port [:pmp, :io_x] => :_pmp_io_x

  instance :pma, PmaChecker
  port :pma_io_paddr => [:pma, :io_paddr]
  port [:pma, :io_resp_cacheable] => :_pma_io_resp_cacheable
  port [:pma, :io_resp_r] => :_pma_io_resp_r
  port [:pma, :io_resp_w] => :_pma_io_resp_w
  port [:pma, :io_resp_pp] => :_pma_io_resp_pp
  port [:pma, :io_resp_al] => :_pma_io_resp_al
  port [:pma, :io_resp_aa] => :_pma_io_resp_aa
  port [:pma, :io_resp_x] => :_pma_io_resp_x
  port [:pma, :io_resp_eff] => :_pma_io_resp_eff

  instance :entries_barrier, OptimizationBarrierTlbEntryData
  port :entries_barrier_io_x_ppn => [:entries_barrier, :io_x_ppn]
  port :entries_barrier_io_x_u => [:entries_barrier, :io_x_u]
  port :entries_barrier_io_x_ae_ptw => [:entries_barrier, :io_x_ae_ptw]
  port :entries_barrier_io_x_ae_final => [:entries_barrier, :io_x_ae_final]
  port :entries_barrier_io_x_pf => [:entries_barrier, :io_x_pf]
  port :entries_barrier_io_x_gf => [:entries_barrier, :io_x_gf]
  port :entries_barrier_io_x_sx => [:entries_barrier, :io_x_sx]
  port :entries_barrier_io_x_px => [:entries_barrier, :io_x_px]
  port [:entries_barrier, :io_y_ppn] => :_entries_barrier_io_y_ppn
  port [:entries_barrier, :io_y_u] => :_entries_barrier_io_y_u
  port [:entries_barrier, :io_y_ae_ptw] => :_entries_barrier_io_y_ae_ptw
  port [:entries_barrier, :io_y_ae_final] => :_entries_barrier_io_y_ae_final
  port [:entries_barrier, :io_y_pf] => :_entries_barrier_io_y_pf
  port [:entries_barrier, :io_y_gf] => :_entries_barrier_io_y_gf
  port [:entries_barrier, :io_y_sx] => :_entries_barrier_io_y_sx
  port [:entries_barrier, :io_y_px] => :_entries_barrier_io_y_px

  instance :entries_barrier_1, OptimizationBarrierTlbEntryData
  port :entries_barrier_1_io_x_ppn => [:entries_barrier_1, :io_x_ppn]
  port :entries_barrier_1_io_x_u => [:entries_barrier_1, :io_x_u]
  port :entries_barrier_1_io_x_ae_ptw => [:entries_barrier_1, :io_x_ae_ptw]
  port :entries_barrier_1_io_x_ae_final => [:entries_barrier_1, :io_x_ae_final]
  port :entries_barrier_1_io_x_pf => [:entries_barrier_1, :io_x_pf]
  port :entries_barrier_1_io_x_gf => [:entries_barrier_1, :io_x_gf]
  port :entries_barrier_1_io_x_sx => [:entries_barrier_1, :io_x_sx]
  port :entries_barrier_1_io_x_px => [:entries_barrier_1, :io_x_px]
  port [:entries_barrier_1, :io_y_ppn] => :_entries_barrier_1_io_y_ppn
  port [:entries_barrier_1, :io_y_u] => :_entries_barrier_1_io_y_u
  port [:entries_barrier_1, :io_y_ae_ptw] => :_entries_barrier_1_io_y_ae_ptw
  port [:entries_barrier_1, :io_y_ae_final] => :_entries_barrier_1_io_y_ae_final
  port [:entries_barrier_1, :io_y_pf] => :_entries_barrier_1_io_y_pf
  port [:entries_barrier_1, :io_y_gf] => :_entries_barrier_1_io_y_gf
  port [:entries_barrier_1, :io_y_sx] => :_entries_barrier_1_io_y_sx
  port [:entries_barrier_1, :io_y_px] => :_entries_barrier_1_io_y_px

  instance :entries_barrier_2, OptimizationBarrierTlbEntryData
  port :entries_barrier_2_io_x_ppn => [:entries_barrier_2, :io_x_ppn]
  port :entries_barrier_2_io_x_u => [:entries_barrier_2, :io_x_u]
  port :entries_barrier_2_io_x_ae_ptw => [:entries_barrier_2, :io_x_ae_ptw]
  port :entries_barrier_2_io_x_ae_final => [:entries_barrier_2, :io_x_ae_final]
  port :entries_barrier_2_io_x_pf => [:entries_barrier_2, :io_x_pf]
  port :entries_barrier_2_io_x_gf => [:entries_barrier_2, :io_x_gf]
  port :entries_barrier_2_io_x_sx => [:entries_barrier_2, :io_x_sx]
  port :entries_barrier_2_io_x_px => [:entries_barrier_2, :io_x_px]
  port [:entries_barrier_2, :io_y_ppn] => :_entries_barrier_2_io_y_ppn
  port [:entries_barrier_2, :io_y_u] => :_entries_barrier_2_io_y_u
  port [:entries_barrier_2, :io_y_ae_ptw] => :_entries_barrier_2_io_y_ae_ptw
  port [:entries_barrier_2, :io_y_ae_final] => :_entries_barrier_2_io_y_ae_final
  port [:entries_barrier_2, :io_y_pf] => :_entries_barrier_2_io_y_pf
  port [:entries_barrier_2, :io_y_gf] => :_entries_barrier_2_io_y_gf
  port [:entries_barrier_2, :io_y_sx] => :_entries_barrier_2_io_y_sx
  port [:entries_barrier_2, :io_y_px] => :_entries_barrier_2_io_y_px

  instance :entries_barrier_3, OptimizationBarrierTlbEntryData
  port :entries_barrier_3_io_x_ppn => [:entries_barrier_3, :io_x_ppn]
  port :entries_barrier_3_io_x_u => [:entries_barrier_3, :io_x_u]
  port :entries_barrier_3_io_x_ae_ptw => [:entries_barrier_3, :io_x_ae_ptw]
  port :entries_barrier_3_io_x_ae_final => [:entries_barrier_3, :io_x_ae_final]
  port :entries_barrier_3_io_x_pf => [:entries_barrier_3, :io_x_pf]
  port :entries_barrier_3_io_x_gf => [:entries_barrier_3, :io_x_gf]
  port :entries_barrier_3_io_x_sx => [:entries_barrier_3, :io_x_sx]
  port :entries_barrier_3_io_x_px => [:entries_barrier_3, :io_x_px]
  port [:entries_barrier_3, :io_y_ppn] => :_entries_barrier_3_io_y_ppn
  port [:entries_barrier_3, :io_y_u] => :_entries_barrier_3_io_y_u
  port [:entries_barrier_3, :io_y_ae_ptw] => :_entries_barrier_3_io_y_ae_ptw
  port [:entries_barrier_3, :io_y_ae_final] => :_entries_barrier_3_io_y_ae_final
  port [:entries_barrier_3, :io_y_pf] => :_entries_barrier_3_io_y_pf
  port [:entries_barrier_3, :io_y_gf] => :_entries_barrier_3_io_y_gf
  port [:entries_barrier_3, :io_y_sx] => :_entries_barrier_3_io_y_sx
  port [:entries_barrier_3, :io_y_px] => :_entries_barrier_3_io_y_px

  instance :entries_barrier_4, OptimizationBarrierTlbEntryData
  port :entries_barrier_4_io_x_ppn => [:entries_barrier_4, :io_x_ppn]
  port :entries_barrier_4_io_x_u => [:entries_barrier_4, :io_x_u]
  port :entries_barrier_4_io_x_ae_ptw => [:entries_barrier_4, :io_x_ae_ptw]
  port :entries_barrier_4_io_x_ae_final => [:entries_barrier_4, :io_x_ae_final]
  port :entries_barrier_4_io_x_pf => [:entries_barrier_4, :io_x_pf]
  port :entries_barrier_4_io_x_gf => [:entries_barrier_4, :io_x_gf]
  port :entries_barrier_4_io_x_sx => [:entries_barrier_4, :io_x_sx]
  port :entries_barrier_4_io_x_px => [:entries_barrier_4, :io_x_px]
  port [:entries_barrier_4, :io_y_ppn] => :_entries_barrier_4_io_y_ppn
  port [:entries_barrier_4, :io_y_u] => :_entries_barrier_4_io_y_u
  port [:entries_barrier_4, :io_y_ae_ptw] => :_entries_barrier_4_io_y_ae_ptw
  port [:entries_barrier_4, :io_y_ae_final] => :_entries_barrier_4_io_y_ae_final
  port [:entries_barrier_4, :io_y_pf] => :_entries_barrier_4_io_y_pf
  port [:entries_barrier_4, :io_y_gf] => :_entries_barrier_4_io_y_gf
  port [:entries_barrier_4, :io_y_sx] => :_entries_barrier_4_io_y_sx
  port [:entries_barrier_4, :io_y_px] => :_entries_barrier_4_io_y_px

  instance :entries_barrier_5, OptimizationBarrierTlbEntryData
  port :entries_barrier_5_io_x_ppn => [:entries_barrier_5, :io_x_ppn]
  port :entries_barrier_5_io_x_u => [:entries_barrier_5, :io_x_u]
  port :entries_barrier_5_io_x_ae_ptw => [:entries_barrier_5, :io_x_ae_ptw]
  port :entries_barrier_5_io_x_ae_final => [:entries_barrier_5, :io_x_ae_final]
  port :entries_barrier_5_io_x_pf => [:entries_barrier_5, :io_x_pf]
  port :entries_barrier_5_io_x_gf => [:entries_barrier_5, :io_x_gf]
  port :entries_barrier_5_io_x_sx => [:entries_barrier_5, :io_x_sx]
  port :entries_barrier_5_io_x_px => [:entries_barrier_5, :io_x_px]
  port [:entries_barrier_5, :io_y_ppn] => :_entries_barrier_5_io_y_ppn
  port [:entries_barrier_5, :io_y_u] => :_entries_barrier_5_io_y_u
  port [:entries_barrier_5, :io_y_ae_ptw] => :_entries_barrier_5_io_y_ae_ptw
  port [:entries_barrier_5, :io_y_ae_final] => :_entries_barrier_5_io_y_ae_final
  port [:entries_barrier_5, :io_y_pf] => :_entries_barrier_5_io_y_pf
  port [:entries_barrier_5, :io_y_gf] => :_entries_barrier_5_io_y_gf
  port [:entries_barrier_5, :io_y_sx] => :_entries_barrier_5_io_y_sx
  port [:entries_barrier_5, :io_y_px] => :_entries_barrier_5_io_y_px

  instance :entries_barrier_6, OptimizationBarrierTlbEntryData
  port :entries_barrier_6_io_x_ppn => [:entries_barrier_6, :io_x_ppn]
  port :entries_barrier_6_io_x_u => [:entries_barrier_6, :io_x_u]
  port :entries_barrier_6_io_x_ae_ptw => [:entries_barrier_6, :io_x_ae_ptw]
  port :entries_barrier_6_io_x_ae_final => [:entries_barrier_6, :io_x_ae_final]
  port :entries_barrier_6_io_x_pf => [:entries_barrier_6, :io_x_pf]
  port :entries_barrier_6_io_x_gf => [:entries_barrier_6, :io_x_gf]
  port :entries_barrier_6_io_x_sx => [:entries_barrier_6, :io_x_sx]
  port :entries_barrier_6_io_x_px => [:entries_barrier_6, :io_x_px]
  port [:entries_barrier_6, :io_y_ppn] => :_entries_barrier_6_io_y_ppn
  port [:entries_barrier_6, :io_y_u] => :_entries_barrier_6_io_y_u
  port [:entries_barrier_6, :io_y_ae_ptw] => :_entries_barrier_6_io_y_ae_ptw
  port [:entries_barrier_6, :io_y_ae_final] => :_entries_barrier_6_io_y_ae_final
  port [:entries_barrier_6, :io_y_pf] => :_entries_barrier_6_io_y_pf
  port [:entries_barrier_6, :io_y_gf] => :_entries_barrier_6_io_y_gf
  port [:entries_barrier_6, :io_y_sx] => :_entries_barrier_6_io_y_sx
  port [:entries_barrier_6, :io_y_px] => :_entries_barrier_6_io_y_px

  instance :entries_barrier_7, OptimizationBarrierTlbEntryData
  port :entries_barrier_7_io_x_ppn => [:entries_barrier_7, :io_x_ppn]
  port :entries_barrier_7_io_x_u => [:entries_barrier_7, :io_x_u]
  port :entries_barrier_7_io_x_ae_ptw => [:entries_barrier_7, :io_x_ae_ptw]
  port :entries_barrier_7_io_x_ae_final => [:entries_barrier_7, :io_x_ae_final]
  port :entries_barrier_7_io_x_pf => [:entries_barrier_7, :io_x_pf]
  port :entries_barrier_7_io_x_gf => [:entries_barrier_7, :io_x_gf]
  port :entries_barrier_7_io_x_sx => [:entries_barrier_7, :io_x_sx]
  port :entries_barrier_7_io_x_px => [:entries_barrier_7, :io_x_px]
  port [:entries_barrier_7, :io_y_ppn] => :_entries_barrier_7_io_y_ppn
  port [:entries_barrier_7, :io_y_u] => :_entries_barrier_7_io_y_u
  port [:entries_barrier_7, :io_y_ae_ptw] => :_entries_barrier_7_io_y_ae_ptw
  port [:entries_barrier_7, :io_y_ae_final] => :_entries_barrier_7_io_y_ae_final
  port [:entries_barrier_7, :io_y_pf] => :_entries_barrier_7_io_y_pf
  port [:entries_barrier_7, :io_y_gf] => :_entries_barrier_7_io_y_gf
  port [:entries_barrier_7, :io_y_sx] => :_entries_barrier_7_io_y_sx
  port [:entries_barrier_7, :io_y_px] => :_entries_barrier_7_io_y_px

  instance :entries_barrier_8, OptimizationBarrierTlbEntryData
  port :entries_barrier_8_io_x_ppn => [:entries_barrier_8, :io_x_ppn]
  port :entries_barrier_8_io_x_u => [:entries_barrier_8, :io_x_u]
  port :entries_barrier_8_io_x_ae_ptw => [:entries_barrier_8, :io_x_ae_ptw]
  port :entries_barrier_8_io_x_ae_final => [:entries_barrier_8, :io_x_ae_final]
  port :entries_barrier_8_io_x_pf => [:entries_barrier_8, :io_x_pf]
  port :entries_barrier_8_io_x_gf => [:entries_barrier_8, :io_x_gf]
  port :entries_barrier_8_io_x_sx => [:entries_barrier_8, :io_x_sx]
  port :entries_barrier_8_io_x_px => [:entries_barrier_8, :io_x_px]
  port [:entries_barrier_8, :io_y_ppn] => :_entries_barrier_8_io_y_ppn
  port [:entries_barrier_8, :io_y_u] => :_entries_barrier_8_io_y_u
  port [:entries_barrier_8, :io_y_ae_ptw] => :_entries_barrier_8_io_y_ae_ptw
  port [:entries_barrier_8, :io_y_ae_final] => :_entries_barrier_8_io_y_ae_final
  port [:entries_barrier_8, :io_y_pf] => :_entries_barrier_8_io_y_pf
  port [:entries_barrier_8, :io_y_gf] => :_entries_barrier_8_io_y_gf
  port [:entries_barrier_8, :io_y_sx] => :_entries_barrier_8_io_y_sx
  port [:entries_barrier_8, :io_y_px] => :_entries_barrier_8_io_y_px

  instance :entries_barrier_9, OptimizationBarrierTlbEntryData
  port :entries_barrier_9_io_x_ppn => [:entries_barrier_9, :io_x_ppn]
  port :entries_barrier_9_io_x_u => [:entries_barrier_9, :io_x_u]
  port :entries_barrier_9_io_x_ae_ptw => [:entries_barrier_9, :io_x_ae_ptw]
  port :entries_barrier_9_io_x_ae_final => [:entries_barrier_9, :io_x_ae_final]
  port :entries_barrier_9_io_x_pf => [:entries_barrier_9, :io_x_pf]
  port :entries_barrier_9_io_x_gf => [:entries_barrier_9, :io_x_gf]
  port :entries_barrier_9_io_x_sx => [:entries_barrier_9, :io_x_sx]
  port :entries_barrier_9_io_x_px => [:entries_barrier_9, :io_x_px]
  port [:entries_barrier_9, :io_y_ppn] => :_entries_barrier_9_io_y_ppn
  port [:entries_barrier_9, :io_y_u] => :_entries_barrier_9_io_y_u
  port [:entries_barrier_9, :io_y_ae_ptw] => :_entries_barrier_9_io_y_ae_ptw
  port [:entries_barrier_9, :io_y_ae_final] => :_entries_barrier_9_io_y_ae_final
  port [:entries_barrier_9, :io_y_pf] => :_entries_barrier_9_io_y_pf
  port [:entries_barrier_9, :io_y_gf] => :_entries_barrier_9_io_y_gf
  port [:entries_barrier_9, :io_y_sx] => :_entries_barrier_9_io_y_sx
  port [:entries_barrier_9, :io_y_px] => :_entries_barrier_9_io_y_px

  instance :entries_barrier_10, OptimizationBarrierTlbEntryData
  port :entries_barrier_10_io_x_ppn => [:entries_barrier_10, :io_x_ppn]
  port :entries_barrier_10_io_x_u => [:entries_barrier_10, :io_x_u]
  port :entries_barrier_10_io_x_ae_ptw => [:entries_barrier_10, :io_x_ae_ptw]
  port :entries_barrier_10_io_x_ae_final => [:entries_barrier_10, :io_x_ae_final]
  port :entries_barrier_10_io_x_pf => [:entries_barrier_10, :io_x_pf]
  port :entries_barrier_10_io_x_gf => [:entries_barrier_10, :io_x_gf]
  port :entries_barrier_10_io_x_sx => [:entries_barrier_10, :io_x_sx]
  port :entries_barrier_10_io_x_px => [:entries_barrier_10, :io_x_px]
  port [:entries_barrier_10, :io_y_ppn] => :_entries_barrier_10_io_y_ppn
  port [:entries_barrier_10, :io_y_u] => :_entries_barrier_10_io_y_u
  port [:entries_barrier_10, :io_y_ae_ptw] => :_entries_barrier_10_io_y_ae_ptw
  port [:entries_barrier_10, :io_y_ae_final] => :_entries_barrier_10_io_y_ae_final
  port [:entries_barrier_10, :io_y_pf] => :_entries_barrier_10_io_y_pf
  port [:entries_barrier_10, :io_y_gf] => :_entries_barrier_10_io_y_gf
  port [:entries_barrier_10, :io_y_sx] => :_entries_barrier_10_io_y_sx
  port [:entries_barrier_10, :io_y_px] => :_entries_barrier_10_io_y_px

  instance :entries_barrier_11, OptimizationBarrierTlbEntryData
  port :entries_barrier_11_io_x_ppn => [:entries_barrier_11, :io_x_ppn]
  port :entries_barrier_11_io_x_u => [:entries_barrier_11, :io_x_u]
  port :entries_barrier_11_io_x_ae_ptw => [:entries_barrier_11, :io_x_ae_ptw]
  port :entries_barrier_11_io_x_ae_final => [:entries_barrier_11, :io_x_ae_final]
  port :entries_barrier_11_io_x_pf => [:entries_barrier_11, :io_x_pf]
  port :entries_barrier_11_io_x_gf => [:entries_barrier_11, :io_x_gf]
  port :entries_barrier_11_io_x_sx => [:entries_barrier_11, :io_x_sx]
  port :entries_barrier_11_io_x_px => [:entries_barrier_11, :io_x_px]
  port [:entries_barrier_11, :io_y_ppn] => :_entries_barrier_11_io_y_ppn
  port [:entries_barrier_11, :io_y_u] => :_entries_barrier_11_io_y_u
  port [:entries_barrier_11, :io_y_ae_ptw] => :_entries_barrier_11_io_y_ae_ptw
  port [:entries_barrier_11, :io_y_ae_final] => :_entries_barrier_11_io_y_ae_final
  port [:entries_barrier_11, :io_y_pf] => :_entries_barrier_11_io_y_pf
  port [:entries_barrier_11, :io_y_gf] => :_entries_barrier_11_io_y_gf
  port [:entries_barrier_11, :io_y_sx] => :_entries_barrier_11_io_y_sx
  port [:entries_barrier_11, :io_y_px] => :_entries_barrier_11_io_y_px

  instance :entries_barrier_12, OptimizationBarrierTlbEntryData
  port :entries_barrier_12_io_x_ppn => [:entries_barrier_12, :io_x_ppn]
  port :entries_barrier_12_io_x_u => [:entries_barrier_12, :io_x_u]
  port :entries_barrier_12_io_x_ae_ptw => [:entries_barrier_12, :io_x_ae_ptw]
  port :entries_barrier_12_io_x_ae_final => [:entries_barrier_12, :io_x_ae_final]
  port :entries_barrier_12_io_x_pf => [:entries_barrier_12, :io_x_pf]
  port :entries_barrier_12_io_x_gf => [:entries_barrier_12, :io_x_gf]
  port :entries_barrier_12_io_x_sx => [:entries_barrier_12, :io_x_sx]
  port :entries_barrier_12_io_x_px => [:entries_barrier_12, :io_x_px]
  port [:entries_barrier_12, :io_y_ppn] => :_entries_barrier_12_io_y_ppn
  port [:entries_barrier_12, :io_y_u] => :_entries_barrier_12_io_y_u
  port [:entries_barrier_12, :io_y_ae_ptw] => :_entries_barrier_12_io_y_ae_ptw
  port [:entries_barrier_12, :io_y_ae_final] => :_entries_barrier_12_io_y_ae_final
  port [:entries_barrier_12, :io_y_pf] => :_entries_barrier_12_io_y_pf
  port [:entries_barrier_12, :io_y_gf] => :_entries_barrier_12_io_y_gf
  port [:entries_barrier_12, :io_y_sx] => :_entries_barrier_12_io_y_sx

  sequential clock: :clock do
    sectored_entries_0_0_tag_vpn <= mux(_GEN_32, sectored_entries_0_0_tag_vpn, r_refill_tag)
    sectored_entries_0_0_tag_v <= (_GEN_32 & sectored_entries_0_0_tag_v)
    sectored_entries_0_0_data_0 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_30 & _GEN_33))), sectored_entries_0_0_data_0, _sectored_entries_0_0_data_T)
    sectored_entries_0_0_data_1 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_30 & _GEN_34))), sectored_entries_0_0_data_1, _sectored_entries_0_0_data_T)
    sectored_entries_0_0_data_2 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_30 & _GEN_35))), sectored_entries_0_0_data_2, _sectored_entries_0_0_data_T)
    sectored_entries_0_0_data_3 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_30 & reduce_and(r_refill_tag[1..0])))), sectored_entries_0_0_data_3, _sectored_entries_0_0_data_T)
    _sectored_entries_0_0_valid_0_1 = mux(_GEN_113, ((~(((~sectored_entries_0_0_tag_v) & sectored_entries_0_0_data_0[0]) | _GEN_107)) & _GEN_36), ((~_GEN_107) & _GEN_36))
    _sectored_entries_0_0_valid_0_2 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_0_tag_v) & (~sectored_entries_0_0_data_0[20]))) & _GEN_36), (sectored_entries_0_0_tag_v & _GEN_36))
    _sectored_entries_0_0_valid_0_3 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_0_valid_0_1, _sectored_entries_0_0_valid_0_2), _GEN_36)
    sectored_entries_0_0_valid_0 <= ((~_GEN_166) & _sectored_entries_0_0_valid_0_3)
    _sectored_entries_0_0_valid_1_4 = mux(_GEN_113, ((~(((~sectored_entries_0_0_tag_v) & sectored_entries_0_0_data_1[0]) | _GEN_109)) & _GEN_37), ((~_GEN_109) & _GEN_37))
    _sectored_entries_0_0_valid_1_5 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_0_tag_v) & (~sectored_entries_0_0_data_1[20]))) & _GEN_37), (sectored_entries_0_0_tag_v & _GEN_37))
    _sectored_entries_0_0_valid_1_6 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_0_valid_1_4, _sectored_entries_0_0_valid_1_5), _GEN_37)
    sectored_entries_0_0_valid_1 <= ((~_GEN_166) & _sectored_entries_0_0_valid_1_6)
    _sectored_entries_0_0_valid_2_7 = mux(_GEN_113, ((~(((~sectored_entries_0_0_tag_v) & sectored_entries_0_0_data_2[0]) | _GEN_111)) & _GEN_38), ((~_GEN_111) & _GEN_38))
    _sectored_entries_0_0_valid_2_8 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_0_tag_v) & (~sectored_entries_0_0_data_2[20]))) & _GEN_38), (sectored_entries_0_0_tag_v & _GEN_38))
    _sectored_entries_0_0_valid_2_9 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_0_valid_2_7, _sectored_entries_0_0_valid_2_8), _GEN_38)
    sectored_entries_0_0_valid_2 <= ((~_GEN_166) & _sectored_entries_0_0_valid_2_9)
    _sectored_entries_0_0_valid_3_10 = mux(_GEN_113, ((~(((~sectored_entries_0_0_tag_v) & sectored_entries_0_0_data_3[0]) | _GEN_112)) & _GEN_39), ((~_GEN_112) & _GEN_39))
    _sectored_entries_0_0_valid_3_11 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_0_tag_v) & (~sectored_entries_0_0_data_3[20]))) & _GEN_39), (sectored_entries_0_0_tag_v & _GEN_39))
    _sectored_entries_0_0_valid_3_12 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_0_valid_3_10, _sectored_entries_0_0_valid_3_11), _GEN_39)
    sectored_entries_0_0_valid_3 <= ((~_GEN_166) & _sectored_entries_0_0_valid_3_12)
    sectored_entries_0_1_tag_vpn <= mux(_GEN_41, sectored_entries_0_1_tag_vpn, r_refill_tag)
    sectored_entries_0_1_tag_v <= (_GEN_41 & sectored_entries_0_1_tag_v)
    sectored_entries_0_1_data_0 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_40 & _GEN_42))), sectored_entries_0_1_data_0, _sectored_entries_0_1_data_T)
    sectored_entries_0_1_data_1 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_40 & _GEN_43))), sectored_entries_0_1_data_1, _sectored_entries_0_1_data_T)
    sectored_entries_0_1_data_2 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_40 & _GEN_44))), sectored_entries_0_1_data_2, _sectored_entries_0_1_data_T)
    sectored_entries_0_1_data_3 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_40 & reduce_and(r_refill_tag[1..0])))), sectored_entries_0_1_data_3, _sectored_entries_0_1_data_T)
    _sectored_entries_0_1_valid_0_13 = mux(_GEN_119, ((~(((~sectored_entries_0_1_tag_v) & sectored_entries_0_1_data_0[0]) | _GEN_115)) & _GEN_45), ((~_GEN_115) & _GEN_45))
    _sectored_entries_0_1_valid_0_14 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_1_tag_v) & (~sectored_entries_0_1_data_0[20]))) & _GEN_45), (sectored_entries_0_1_tag_v & _GEN_45))
    _sectored_entries_0_1_valid_0_15 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_1_valid_0_13, _sectored_entries_0_1_valid_0_14), _GEN_45)
    sectored_entries_0_1_valid_0 <= ((~_GEN_166) & _sectored_entries_0_1_valid_0_15)
    _sectored_entries_0_1_valid_1_16 = mux(_GEN_119, ((~(((~sectored_entries_0_1_tag_v) & sectored_entries_0_1_data_1[0]) | _GEN_116)) & _GEN_46), ((~_GEN_116) & _GEN_46))
    _sectored_entries_0_1_valid_1_17 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_1_tag_v) & (~sectored_entries_0_1_data_1[20]))) & _GEN_46), (sectored_entries_0_1_tag_v & _GEN_46))
    _sectored_entries_0_1_valid_1_18 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_1_valid_1_16, _sectored_entries_0_1_valid_1_17), _GEN_46)
    sectored_entries_0_1_valid_1 <= ((~_GEN_166) & _sectored_entries_0_1_valid_1_18)
    _sectored_entries_0_1_valid_2_19 = mux(_GEN_119, ((~(((~sectored_entries_0_1_tag_v) & sectored_entries_0_1_data_2[0]) | _GEN_117)) & _GEN_47), ((~_GEN_117) & _GEN_47))
    _sectored_entries_0_1_valid_2_20 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_1_tag_v) & (~sectored_entries_0_1_data_2[20]))) & _GEN_47), (sectored_entries_0_1_tag_v & _GEN_47))
    _sectored_entries_0_1_valid_2_21 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_1_valid_2_19, _sectored_entries_0_1_valid_2_20), _GEN_47)
    sectored_entries_0_1_valid_2 <= ((~_GEN_166) & _sectored_entries_0_1_valid_2_21)
    _sectored_entries_0_1_valid_3_22 = mux(_GEN_119, ((~(((~sectored_entries_0_1_tag_v) & sectored_entries_0_1_data_3[0]) | _GEN_118)) & _GEN_48), ((~_GEN_118) & _GEN_48))
    _sectored_entries_0_1_valid_3_23 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_1_tag_v) & (~sectored_entries_0_1_data_3[20]))) & _GEN_48), (sectored_entries_0_1_tag_v & _GEN_48))
    _sectored_entries_0_1_valid_3_24 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_1_valid_3_22, _sectored_entries_0_1_valid_3_23), _GEN_48)
    sectored_entries_0_1_valid_3 <= ((~_GEN_166) & _sectored_entries_0_1_valid_3_24)
    sectored_entries_0_2_tag_vpn <= mux(_GEN_50, sectored_entries_0_2_tag_vpn, r_refill_tag)
    sectored_entries_0_2_tag_v <= (_GEN_50 & sectored_entries_0_2_tag_v)
    sectored_entries_0_2_data_0 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_49 & _GEN_51))), sectored_entries_0_2_data_0, _sectored_entries_0_2_data_T)
    sectored_entries_0_2_data_1 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_49 & _GEN_52))), sectored_entries_0_2_data_1, _sectored_entries_0_2_data_T)
    sectored_entries_0_2_data_2 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_49 & _GEN_53))), sectored_entries_0_2_data_2, _sectored_entries_0_2_data_T)
    sectored_entries_0_2_data_3 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_49 & reduce_and(r_refill_tag[1..0])))), sectored_entries_0_2_data_3, _sectored_entries_0_2_data_T)
    _sectored_entries_0_2_valid_0_25 = mux(_GEN_125, ((~(((~sectored_entries_0_2_tag_v) & sectored_entries_0_2_data_0[0]) | _GEN_121)) & _GEN_54), ((~_GEN_121) & _GEN_54))
    _sectored_entries_0_2_valid_0_26 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_2_tag_v) & (~sectored_entries_0_2_data_0[20]))) & _GEN_54), (sectored_entries_0_2_tag_v & _GEN_54))
    _sectored_entries_0_2_valid_0_27 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_2_valid_0_25, _sectored_entries_0_2_valid_0_26), _GEN_54)
    sectored_entries_0_2_valid_0 <= ((~_GEN_166) & _sectored_entries_0_2_valid_0_27)
    _sectored_entries_0_2_valid_1_28 = mux(_GEN_125, ((~(((~sectored_entries_0_2_tag_v) & sectored_entries_0_2_data_1[0]) | _GEN_122)) & _GEN_55), ((~_GEN_122) & _GEN_55))
    _sectored_entries_0_2_valid_1_29 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_2_tag_v) & (~sectored_entries_0_2_data_1[20]))) & _GEN_55), (sectored_entries_0_2_tag_v & _GEN_55))
    _sectored_entries_0_2_valid_1_30 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_2_valid_1_28, _sectored_entries_0_2_valid_1_29), _GEN_55)
    sectored_entries_0_2_valid_1 <= ((~_GEN_166) & _sectored_entries_0_2_valid_1_30)
    _sectored_entries_0_2_valid_2_31 = mux(_GEN_125, ((~(((~sectored_entries_0_2_tag_v) & sectored_entries_0_2_data_2[0]) | _GEN_123)) & _GEN_56), ((~_GEN_123) & _GEN_56))
    _sectored_entries_0_2_valid_2_32 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_2_tag_v) & (~sectored_entries_0_2_data_2[20]))) & _GEN_56), (sectored_entries_0_2_tag_v & _GEN_56))
    _sectored_entries_0_2_valid_2_33 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_2_valid_2_31, _sectored_entries_0_2_valid_2_32), _GEN_56)
    sectored_entries_0_2_valid_2 <= ((~_GEN_166) & _sectored_entries_0_2_valid_2_33)
    _sectored_entries_0_2_valid_3_34 = mux(_GEN_125, ((~(((~sectored_entries_0_2_tag_v) & sectored_entries_0_2_data_3[0]) | _GEN_124)) & _GEN_57), ((~_GEN_124) & _GEN_57))
    _sectored_entries_0_2_valid_3_35 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_2_tag_v) & (~sectored_entries_0_2_data_3[20]))) & _GEN_57), (sectored_entries_0_2_tag_v & _GEN_57))
    _sectored_entries_0_2_valid_3_36 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_2_valid_3_34, _sectored_entries_0_2_valid_3_35), _GEN_57)
    sectored_entries_0_2_valid_3 <= ((~_GEN_166) & _sectored_entries_0_2_valid_3_36)
    sectored_entries_0_3_tag_vpn <= mux(_GEN_59, sectored_entries_0_3_tag_vpn, r_refill_tag)
    sectored_entries_0_3_tag_v <= (_GEN_59 & sectored_entries_0_3_tag_v)
    sectored_entries_0_3_data_0 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_58 & _GEN_60))), sectored_entries_0_3_data_0, _sectored_entries_0_3_data_T)
    sectored_entries_0_3_data_1 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_58 & _GEN_61))), sectored_entries_0_3_data_1, _sectored_entries_0_3_data_T)
    sectored_entries_0_3_data_2 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_58 & _GEN_62))), sectored_entries_0_3_data_2, _sectored_entries_0_3_data_T)
    sectored_entries_0_3_data_3 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_58 & reduce_and(r_refill_tag[1..0])))), sectored_entries_0_3_data_3, _sectored_entries_0_3_data_T)
    _sectored_entries_0_3_valid_0_37 = mux(_GEN_131, ((~(((~sectored_entries_0_3_tag_v) & sectored_entries_0_3_data_0[0]) | _GEN_127)) & _GEN_63), ((~_GEN_127) & _GEN_63))
    _sectored_entries_0_3_valid_0_38 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_3_tag_v) & (~sectored_entries_0_3_data_0[20]))) & _GEN_63), (sectored_entries_0_3_tag_v & _GEN_63))
    _sectored_entries_0_3_valid_0_39 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_3_valid_0_37, _sectored_entries_0_3_valid_0_38), _GEN_63)
    sectored_entries_0_3_valid_0 <= ((~_GEN_166) & _sectored_entries_0_3_valid_0_39)
    _sectored_entries_0_3_valid_1_40 = mux(_GEN_131, ((~(((~sectored_entries_0_3_tag_v) & sectored_entries_0_3_data_1[0]) | _GEN_128)) & _GEN_64), ((~_GEN_128) & _GEN_64))
    _sectored_entries_0_3_valid_1_41 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_3_tag_v) & (~sectored_entries_0_3_data_1[20]))) & _GEN_64), (sectored_entries_0_3_tag_v & _GEN_64))
    _sectored_entries_0_3_valid_1_42 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_3_valid_1_40, _sectored_entries_0_3_valid_1_41), _GEN_64)
    sectored_entries_0_3_valid_1 <= ((~_GEN_166) & _sectored_entries_0_3_valid_1_42)
    _sectored_entries_0_3_valid_2_43 = mux(_GEN_131, ((~(((~sectored_entries_0_3_tag_v) & sectored_entries_0_3_data_2[0]) | _GEN_129)) & _GEN_65), ((~_GEN_129) & _GEN_65))
    _sectored_entries_0_3_valid_2_44 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_3_tag_v) & (~sectored_entries_0_3_data_2[20]))) & _GEN_65), (sectored_entries_0_3_tag_v & _GEN_65))
    _sectored_entries_0_3_valid_2_45 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_3_valid_2_43, _sectored_entries_0_3_valid_2_44), _GEN_65)
    sectored_entries_0_3_valid_2 <= ((~_GEN_166) & _sectored_entries_0_3_valid_2_45)
    _sectored_entries_0_3_valid_3_46 = mux(_GEN_131, ((~(((~sectored_entries_0_3_tag_v) & sectored_entries_0_3_data_3[0]) | _GEN_130)) & _GEN_66), ((~_GEN_130) & _GEN_66))
    _sectored_entries_0_3_valid_3_47 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_3_tag_v) & (~sectored_entries_0_3_data_3[20]))) & _GEN_66), (sectored_entries_0_3_tag_v & _GEN_66))
    _sectored_entries_0_3_valid_3_48 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_3_valid_3_46, _sectored_entries_0_3_valid_3_47), _GEN_66)
    sectored_entries_0_3_valid_3 <= ((~_GEN_166) & _sectored_entries_0_3_valid_3_48)
    sectored_entries_0_4_tag_vpn <= mux(_GEN_68, sectored_entries_0_4_tag_vpn, r_refill_tag)
    sectored_entries_0_4_tag_v <= (_GEN_68 & sectored_entries_0_4_tag_v)
    sectored_entries_0_4_data_0 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_67 & _GEN_69))), sectored_entries_0_4_data_0, _sectored_entries_0_4_data_T)
    sectored_entries_0_4_data_1 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_67 & _GEN_70))), sectored_entries_0_4_data_1, _sectored_entries_0_4_data_T)
    sectored_entries_0_4_data_2 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_67 & _GEN_71))), sectored_entries_0_4_data_2, _sectored_entries_0_4_data_T)
    sectored_entries_0_4_data_3 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_67 & reduce_and(r_refill_tag[1..0])))), sectored_entries_0_4_data_3, _sectored_entries_0_4_data_T)
    _sectored_entries_0_4_valid_0_49 = mux(_GEN_137, ((~(((~sectored_entries_0_4_tag_v) & sectored_entries_0_4_data_0[0]) | _GEN_133)) & _GEN_72), ((~_GEN_133) & _GEN_72))
    _sectored_entries_0_4_valid_0_50 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_4_tag_v) & (~sectored_entries_0_4_data_0[20]))) & _GEN_72), (sectored_entries_0_4_tag_v & _GEN_72))
    _sectored_entries_0_4_valid_0_51 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_4_valid_0_49, _sectored_entries_0_4_valid_0_50), _GEN_72)
    sectored_entries_0_4_valid_0 <= ((~_GEN_166) & _sectored_entries_0_4_valid_0_51)
    _sectored_entries_0_4_valid_1_52 = mux(_GEN_137, ((~(((~sectored_entries_0_4_tag_v) & sectored_entries_0_4_data_1[0]) | _GEN_134)) & _GEN_73), ((~_GEN_134) & _GEN_73))
    _sectored_entries_0_4_valid_1_53 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_4_tag_v) & (~sectored_entries_0_4_data_1[20]))) & _GEN_73), (sectored_entries_0_4_tag_v & _GEN_73))
    _sectored_entries_0_4_valid_1_54 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_4_valid_1_52, _sectored_entries_0_4_valid_1_53), _GEN_73)
    sectored_entries_0_4_valid_1 <= ((~_GEN_166) & _sectored_entries_0_4_valid_1_54)
    _sectored_entries_0_4_valid_2_55 = mux(_GEN_137, ((~(((~sectored_entries_0_4_tag_v) & sectored_entries_0_4_data_2[0]) | _GEN_135)) & _GEN_74), ((~_GEN_135) & _GEN_74))
    _sectored_entries_0_4_valid_2_56 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_4_tag_v) & (~sectored_entries_0_4_data_2[20]))) & _GEN_74), (sectored_entries_0_4_tag_v & _GEN_74))
    _sectored_entries_0_4_valid_2_57 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_4_valid_2_55, _sectored_entries_0_4_valid_2_56), _GEN_74)
    sectored_entries_0_4_valid_2 <= ((~_GEN_166) & _sectored_entries_0_4_valid_2_57)
    _sectored_entries_0_4_valid_3_58 = mux(_GEN_137, ((~(((~sectored_entries_0_4_tag_v) & sectored_entries_0_4_data_3[0]) | _GEN_136)) & _GEN_75), ((~_GEN_136) & _GEN_75))
    _sectored_entries_0_4_valid_3_59 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_4_tag_v) & (~sectored_entries_0_4_data_3[20]))) & _GEN_75), (sectored_entries_0_4_tag_v & _GEN_75))
    _sectored_entries_0_4_valid_3_60 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_4_valid_3_58, _sectored_entries_0_4_valid_3_59), _GEN_75)
    sectored_entries_0_4_valid_3 <= ((~_GEN_166) & _sectored_entries_0_4_valid_3_60)
    sectored_entries_0_5_tag_vpn <= mux(_GEN_77, sectored_entries_0_5_tag_vpn, r_refill_tag)
    sectored_entries_0_5_tag_v <= (_GEN_77 & sectored_entries_0_5_tag_v)
    sectored_entries_0_5_data_0 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_76 & _GEN_78))), sectored_entries_0_5_data_0, _sectored_entries_0_5_data_T)
    sectored_entries_0_5_data_1 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_76 & _GEN_79))), sectored_entries_0_5_data_1, _sectored_entries_0_5_data_T)
    sectored_entries_0_5_data_2 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_76 & _GEN_80))), sectored_entries_0_5_data_2, _sectored_entries_0_5_data_T)
    sectored_entries_0_5_data_3 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_76 & reduce_and(r_refill_tag[1..0])))), sectored_entries_0_5_data_3, _sectored_entries_0_5_data_T)
    _sectored_entries_0_5_valid_0_61 = mux(_GEN_143, ((~(((~sectored_entries_0_5_tag_v) & sectored_entries_0_5_data_0[0]) | _GEN_139)) & _GEN_81), ((~_GEN_139) & _GEN_81))
    _sectored_entries_0_5_valid_0_62 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_5_tag_v) & (~sectored_entries_0_5_data_0[20]))) & _GEN_81), (sectored_entries_0_5_tag_v & _GEN_81))
    _sectored_entries_0_5_valid_0_63 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_5_valid_0_61, _sectored_entries_0_5_valid_0_62), _GEN_81)
    sectored_entries_0_5_valid_0 <= ((~_GEN_166) & _sectored_entries_0_5_valid_0_63)
    _sectored_entries_0_5_valid_1_64 = mux(_GEN_143, ((~(((~sectored_entries_0_5_tag_v) & sectored_entries_0_5_data_1[0]) | _GEN_140)) & _GEN_82), ((~_GEN_140) & _GEN_82))
    _sectored_entries_0_5_valid_1_65 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_5_tag_v) & (~sectored_entries_0_5_data_1[20]))) & _GEN_82), (sectored_entries_0_5_tag_v & _GEN_82))
    _sectored_entries_0_5_valid_1_66 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_5_valid_1_64, _sectored_entries_0_5_valid_1_65), _GEN_82)
    sectored_entries_0_5_valid_1 <= ((~_GEN_166) & _sectored_entries_0_5_valid_1_66)
    _sectored_entries_0_5_valid_2_67 = mux(_GEN_143, ((~(((~sectored_entries_0_5_tag_v) & sectored_entries_0_5_data_2[0]) | _GEN_141)) & _GEN_83), ((~_GEN_141) & _GEN_83))
    _sectored_entries_0_5_valid_2_68 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_5_tag_v) & (~sectored_entries_0_5_data_2[20]))) & _GEN_83), (sectored_entries_0_5_tag_v & _GEN_83))
    _sectored_entries_0_5_valid_2_69 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_5_valid_2_67, _sectored_entries_0_5_valid_2_68), _GEN_83)
    sectored_entries_0_5_valid_2 <= ((~_GEN_166) & _sectored_entries_0_5_valid_2_69)
    _sectored_entries_0_5_valid_3_70 = mux(_GEN_143, ((~(((~sectored_entries_0_5_tag_v) & sectored_entries_0_5_data_3[0]) | _GEN_142)) & _GEN_84), ((~_GEN_142) & _GEN_84))
    _sectored_entries_0_5_valid_3_71 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_5_tag_v) & (~sectored_entries_0_5_data_3[20]))) & _GEN_84), (sectored_entries_0_5_tag_v & _GEN_84))
    _sectored_entries_0_5_valid_3_72 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_5_valid_3_70, _sectored_entries_0_5_valid_3_71), _GEN_84)
    sectored_entries_0_5_valid_3 <= ((~_GEN_166) & _sectored_entries_0_5_valid_3_72)
    sectored_entries_0_6_tag_vpn <= mux(_GEN_86, sectored_entries_0_6_tag_vpn, r_refill_tag)
    sectored_entries_0_6_tag_v <= (_GEN_86 & sectored_entries_0_6_tag_v)
    sectored_entries_0_6_data_0 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_85 & _GEN_87))), sectored_entries_0_6_data_0, _sectored_entries_0_6_data_T)
    sectored_entries_0_6_data_1 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_85 & _GEN_88))), sectored_entries_0_6_data_1, _sectored_entries_0_6_data_T)
    sectored_entries_0_6_data_2 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_85 & _GEN_89))), sectored_entries_0_6_data_2, _sectored_entries_0_6_data_T)
    sectored_entries_0_6_data_3 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(_GEN_85 & reduce_and(r_refill_tag[1..0])))), sectored_entries_0_6_data_3, _sectored_entries_0_6_data_T)
    _sectored_entries_0_6_valid_0_73 = mux(_GEN_149, ((~(((~sectored_entries_0_6_tag_v) & sectored_entries_0_6_data_0[0]) | _GEN_145)) & _GEN_90), ((~_GEN_145) & _GEN_90))
    _sectored_entries_0_6_valid_0_74 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_6_tag_v) & (~sectored_entries_0_6_data_0[20]))) & _GEN_90), (sectored_entries_0_6_tag_v & _GEN_90))
    _sectored_entries_0_6_valid_0_75 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_6_valid_0_73, _sectored_entries_0_6_valid_0_74), _GEN_90)
    sectored_entries_0_6_valid_0 <= ((~_GEN_166) & _sectored_entries_0_6_valid_0_75)
    _sectored_entries_0_6_valid_1_76 = mux(_GEN_149, ((~(((~sectored_entries_0_6_tag_v) & sectored_entries_0_6_data_1[0]) | _GEN_146)) & _GEN_91), ((~_GEN_146) & _GEN_91))
    _sectored_entries_0_6_valid_1_77 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_6_tag_v) & (~sectored_entries_0_6_data_1[20]))) & _GEN_91), (sectored_entries_0_6_tag_v & _GEN_91))
    _sectored_entries_0_6_valid_1_78 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_6_valid_1_76, _sectored_entries_0_6_valid_1_77), _GEN_91)
    sectored_entries_0_6_valid_1 <= ((~_GEN_166) & _sectored_entries_0_6_valid_1_78)
    _sectored_entries_0_6_valid_2_79 = mux(_GEN_149, ((~(((~sectored_entries_0_6_tag_v) & sectored_entries_0_6_data_2[0]) | _GEN_147)) & _GEN_92), ((~_GEN_147) & _GEN_92))
    _sectored_entries_0_6_valid_2_80 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_6_tag_v) & (~sectored_entries_0_6_data_2[20]))) & _GEN_92), (sectored_entries_0_6_tag_v & _GEN_92))
    _sectored_entries_0_6_valid_2_81 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_6_valid_2_79, _sectored_entries_0_6_valid_2_80), _GEN_92)
    sectored_entries_0_6_valid_2 <= ((~_GEN_166) & _sectored_entries_0_6_valid_2_81)
    _sectored_entries_0_6_valid_3_82 = mux(_GEN_149, ((~(((~sectored_entries_0_6_tag_v) & sectored_entries_0_6_data_3[0]) | _GEN_148)) & _GEN_93), ((~_GEN_148) & _GEN_93))
    _sectored_entries_0_6_valid_3_83 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_6_tag_v) & (~sectored_entries_0_6_data_3[20]))) & _GEN_93), (sectored_entries_0_6_tag_v & _GEN_93))
    _sectored_entries_0_6_valid_3_84 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_6_valid_3_82, _sectored_entries_0_6_valid_3_83), _GEN_93)
    sectored_entries_0_6_valid_3 <= ((~_GEN_166) & _sectored_entries_0_6_valid_3_84)
    sectored_entries_0_7_tag_vpn <= mux(_GEN_94, sectored_entries_0_7_tag_vpn, r_refill_tag)
    sectored_entries_0_7_tag_v <= (_GEN_94 & sectored_entries_0_7_tag_v)
    sectored_entries_0_7_data_0 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(reduce_and(waddr_1) & _GEN_95))), sectored_entries_0_7_data_0, _sectored_entries_0_7_data_T)
    sectored_entries_0_7_data_1 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(reduce_and(waddr_1) & _GEN_96))), sectored_entries_0_7_data_1, _sectored_entries_0_7_data_T)
    sectored_entries_0_7_data_2 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(reduce_and(waddr_1) & _GEN_97))), sectored_entries_0_7_data_2, _sectored_entries_0_7_data_T)
    sectored_entries_0_7_data_3 <= mux((((~io_ptw_resp_valid) | _GEN_31) | (~(reduce_and(waddr_1) & reduce_and(r_refill_tag[1..0])))), sectored_entries_0_7_data_3, _sectored_entries_0_7_data_T)
    _sectored_entries_0_7_valid_0_85 = mux(_GEN_155, ((~(((~sectored_entries_0_7_tag_v) & sectored_entries_0_7_data_0[0]) | _GEN_151)) & _GEN_98), ((~_GEN_151) & _GEN_98))
    _sectored_entries_0_7_valid_0_86 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_7_tag_v) & (~sectored_entries_0_7_data_0[20]))) & _GEN_98), (sectored_entries_0_7_tag_v & _GEN_98))
    _sectored_entries_0_7_valid_0_87 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_7_valid_0_85, _sectored_entries_0_7_valid_0_86), _GEN_98)
    sectored_entries_0_7_valid_0 <= ((~_GEN_166) & _sectored_entries_0_7_valid_0_87)
    _sectored_entries_0_7_valid_1_88 = mux(_GEN_155, ((~(((~sectored_entries_0_7_tag_v) & sectored_entries_0_7_data_1[0]) | _GEN_152)) & _GEN_99), ((~_GEN_152) & _GEN_99))
    _sectored_entries_0_7_valid_1_89 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_7_tag_v) & (~sectored_entries_0_7_data_1[20]))) & _GEN_99), (sectored_entries_0_7_tag_v & _GEN_99))
    _sectored_entries_0_7_valid_1_90 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_7_valid_1_88, _sectored_entries_0_7_valid_1_89), _GEN_99)
    sectored_entries_0_7_valid_1 <= ((~_GEN_166) & _sectored_entries_0_7_valid_1_90)
    _sectored_entries_0_7_valid_2_91 = mux(_GEN_155, ((~(((~sectored_entries_0_7_tag_v) & sectored_entries_0_7_data_2[0]) | _GEN_153)) & _GEN_100), ((~_GEN_153) & _GEN_100))
    _sectored_entries_0_7_valid_2_92 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_7_tag_v) & (~sectored_entries_0_7_data_2[20]))) & _GEN_100), (sectored_entries_0_7_tag_v & _GEN_100))
    _sectored_entries_0_7_valid_2_93 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_7_valid_2_91, _sectored_entries_0_7_valid_2_92), _GEN_100)
    sectored_entries_0_7_valid_2 <= ((~_GEN_166) & _sectored_entries_0_7_valid_2_93)
    _sectored_entries_0_7_valid_3_94 = mux(_GEN_155, ((~(((~sectored_entries_0_7_tag_v) & sectored_entries_0_7_data_3[0]) | _GEN_154)) & _GEN_101), ((~_GEN_154) & _GEN_101))
    _sectored_entries_0_7_valid_3_95 = mux(io_sfence_bits_rs2, ((~((~sectored_entries_0_7_tag_v) & (~sectored_entries_0_7_data_3[20]))) & _GEN_101), (sectored_entries_0_7_tag_v & _GEN_101))
    _sectored_entries_0_7_valid_3_96 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _sectored_entries_0_7_valid_3_94, _sectored_entries_0_7_valid_3_95), _GEN_101)
    sectored_entries_0_7_valid_3 <= ((~_GEN_166) & _sectored_entries_0_7_valid_3_96)
    superpage_entries_0_level <= mux(_GEN_19, cat(lit(0, width: 1), io_ptw_resp_bits_level[0]), superpage_entries_0_level)
    superpage_entries_0_tag_vpn <= mux(_GEN_19, r_refill_tag, superpage_entries_0_tag_vpn)
    superpage_entries_0_tag_v <= ((((~io_ptw_resp_valid) | (~io_ptw_resp_bits_homogeneous)) | (~_GEN_18)) & superpage_entries_0_tag_v)
    _superpage_entries_0_data_0_97 = cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, newEntry_g, io_ptw_resp_bits_ae_ptw,
      io_ptw_resp_bits_ae_final, lit(0, width: 1), io_ptw_resp_bits_pf, io_ptw_resp_bits_gf,
      newEntry_sw, newEntry_sx, newEntry_sr, io_ptw_resp_bits_hw, io_ptw_resp_bits_hx,
      io_ptw_resp_bits_hr, prot_w, prot_x, prot_r, _pma_io_resp_pp, _pma_io_resp_al, _pma_io_resp_aa,
      _pma_io_resp_eff, _pma_io_resp_cacheable, lit(0, width: 1)
    )
    superpage_entries_0_data_0 <= mux(_GEN_19, _superpage_entries_0_data_0_97, superpage_entries_0_data_0)
    _superpage_entries_0_valid_0_98 = mux(_GEN_156, ((~(((~superpage_entries_0_tag_v) & superpage_entries_0_data_0[0]) | _GEN_157)) & _GEN_20), ((~_GEN_157) & _GEN_20))
    _superpage_entries_0_valid_0_99 = mux(io_sfence_bits_rs2, ((~((~superpage_entries_0_tag_v) & (~superpage_entries_0_data_0[20]))) & _GEN_20), (superpage_entries_0_tag_v & _GEN_20))
    _superpage_entries_0_valid_0_100 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _superpage_entries_0_valid_0_98, _superpage_entries_0_valid_0_99), _GEN_20)
    superpage_entries_0_valid_0 <= ((~_GEN_166) & _superpage_entries_0_valid_0_100)
    superpage_entries_1_level <= mux(_GEN_22, cat(lit(0, width: 1), io_ptw_resp_bits_level[0]), superpage_entries_1_level)
    superpage_entries_1_tag_vpn <= mux(_GEN_22, r_refill_tag, superpage_entries_1_tag_vpn)
    superpage_entries_1_tag_v <= ((((~io_ptw_resp_valid) | (~io_ptw_resp_bits_homogeneous)) | (~_GEN_21)) & superpage_entries_1_tag_v)
    superpage_entries_1_data_0 <= mux(_GEN_22, _superpage_entries_0_data_0_97, superpage_entries_1_data_0)
    _superpage_entries_1_valid_0_101 = mux(_GEN_158, ((~(((~superpage_entries_1_tag_v) & superpage_entries_1_data_0[0]) | _GEN_159)) & _GEN_23), ((~_GEN_159) & _GEN_23))
    _superpage_entries_1_valid_0_102 = mux(io_sfence_bits_rs2, ((~((~superpage_entries_1_tag_v) & (~superpage_entries_1_data_0[20]))) & _GEN_23), (superpage_entries_1_tag_v & _GEN_23))
    _superpage_entries_1_valid_0_103 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _superpage_entries_1_valid_0_101, _superpage_entries_1_valid_0_102), _GEN_23)
    superpage_entries_1_valid_0 <= ((~_GEN_166) & _superpage_entries_1_valid_0_103)
    superpage_entries_2_level <= mux(_GEN_25, cat(lit(0, width: 1), io_ptw_resp_bits_level[0]), superpage_entries_2_level)
    superpage_entries_2_tag_vpn <= mux(_GEN_25, r_refill_tag, superpage_entries_2_tag_vpn)
    superpage_entries_2_tag_v <= ((((~io_ptw_resp_valid) | (~io_ptw_resp_bits_homogeneous)) | (~_GEN_24)) & superpage_entries_2_tag_v)
    superpage_entries_2_data_0 <= mux(_GEN_25, _superpage_entries_0_data_0_97, superpage_entries_2_data_0)
    _superpage_entries_2_valid_0_104 = mux(_GEN_160, ((~(((~superpage_entries_2_tag_v) & superpage_entries_2_data_0[0]) | _GEN_161)) & _GEN_26), ((~_GEN_161) & _GEN_26))
    _superpage_entries_2_valid_0_105 = mux(io_sfence_bits_rs2, ((~((~superpage_entries_2_tag_v) & (~superpage_entries_2_data_0[20]))) & _GEN_26), (superpage_entries_2_tag_v & _GEN_26))
    _superpage_entries_2_valid_0_106 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _superpage_entries_2_valid_0_104, _superpage_entries_2_valid_0_105), _GEN_26)
    superpage_entries_2_valid_0 <= ((~_GEN_166) & _superpage_entries_2_valid_0_106)
    superpage_entries_3_level <= mux(_GEN_28, cat(lit(0, width: 1), io_ptw_resp_bits_level[0]), superpage_entries_3_level)
    superpage_entries_3_tag_vpn <= mux(_GEN_28, r_refill_tag, superpage_entries_3_tag_vpn)
    superpage_entries_3_tag_v <= ((((~io_ptw_resp_valid) | (~io_ptw_resp_bits_homogeneous)) | (~_GEN_27)) & superpage_entries_3_tag_v)
    superpage_entries_3_data_0 <= mux(_GEN_28, _superpage_entries_0_data_0_97, superpage_entries_3_data_0)
    _superpage_entries_3_valid_0_107 = mux(_GEN_162, ((~(((~superpage_entries_3_tag_v) & superpage_entries_3_data_0[0]) | _GEN_163)) & _GEN_29), ((~_GEN_163) & _GEN_29))
    _superpage_entries_3_valid_0_108 = mux(io_sfence_bits_rs2, ((~((~superpage_entries_3_tag_v) & (~superpage_entries_3_data_0[20]))) & _GEN_29), (superpage_entries_3_tag_v & _GEN_29))
    _superpage_entries_3_valid_0_109 = mux(io_sfence_valid, mux(io_sfence_bits_rs1, _superpage_entries_3_valid_0_107, _superpage_entries_3_valid_0_108), _GEN_29)
    superpage_entries_3_valid_0 <= ((~_GEN_166) & _superpage_entries_3_valid_0_109)
    special_entry_level <= mux(_GEN_16, io_ptw_resp_bits_level, special_entry_level)
    special_entry_tag_vpn <= mux(_GEN_16, r_refill_tag, special_entry_tag_vpn)
    special_entry_data_0 <= mux(_GEN_16, _superpage_entries_0_data_0_97, special_entry_data_0)
    _special_entry_valid_0_110 = mux(io_sfence_bits_rs1, mux(_GEN_164, ((~(special_entry_data_0[0] | _GEN_165)) & _GEN_17), ((~_GEN_165) & _GEN_17)), ((io_sfence_bits_rs2 & special_entry_data_0[20]) & _GEN_17))
    special_entry_valid_0 <= ((~_GEN_166) & mux(io_sfence_valid, _special_entry_valid_0_110, _GEN_17))
    r_refill_tag <= mux(_GEN_104, io_req_bits_vaddr[38..12], r_refill_tag)
    _waddr_111 = cat(
      superpage_entries_3_valid_0, superpage_entries_2_valid_0, superpage_entries_1_valid_0,
      superpage_entries_0_valid_0
    )
    _waddr_112 = mux(_r_superpage_repl_addr_T_5[1], lit(1, width: 2), cat(lit(1, width: 1), (~_r_superpage_repl_addr_T_5[2])))
    _waddr_113 = mux(reduce_and(_waddr_111), cat(state_reg_1[2], mux(state_reg_1[2], state_reg_1[1], state_reg_1[0])), mux(_r_superpage_repl_addr_T_5[0], lit(0, width: 2), _waddr_112))
    waddr <= mux(_GEN_104, _waddr_113, waddr)
    _r_sectored_repl_addr_114 = ((_r_sectored_repl_addr_valids_T_21 | sectored_entries_0_7_valid_2) | sectored_entries_0_7_valid_3)
    _r_sectored_repl_addr_115 = cat(
      _r_sectored_repl_addr_114, _r_sectored_repl_addr_valids_T_20, _r_sectored_repl_addr_valids_T_17,
      _r_sectored_repl_addr_valids_T_14, _r_sectored_repl_addr_valids_T_11,
      _r_sectored_repl_addr_valids_T_8, _r_sectored_repl_addr_valids_T_5,
      _r_sectored_repl_addr_valids_T_2
    )
    _r_sectored_repl_addr_116 = mux(state_vec_0[6], cat(state_vec_0[5], mux(state_vec_0[5], state_vec_0[4], state_vec_0[3])), cat(state_vec_0[2], mux(state_vec_0[2], state_vec_0[1], state_vec_0[0])))
    _r_sectored_repl_addr_117 = mux(_r_sectored_repl_addr_T_11[5], lit(5, width: 3), cat(lit(3, width: 2), (~_r_sectored_repl_addr_T_11[6])))
    _r_sectored_repl_addr_118 = mux(_r_sectored_repl_addr_T_11[3], lit(3, width: 3), mux(_r_sectored_repl_addr_T_11[4], lit(4, width: 3), _r_sectored_repl_addr_117))
    _r_sectored_repl_addr_119 = mux(_r_sectored_repl_addr_T_11[1], lit(1, width: 3), mux(_r_sectored_repl_addr_T_11[2], lit(2, width: 3), _r_sectored_repl_addr_118))
    _r_sectored_repl_addr_120 = mux(reduce_and(_r_sectored_repl_addr_115), cat(state_vec_0[6], _r_sectored_repl_addr_116), mux(_r_sectored_repl_addr_T_11[0], lit(0, width: 3), _r_sectored_repl_addr_119))
    r_sectored_repl_addr <= mux(_GEN_104, _r_sectored_repl_addr_120, r_sectored_repl_addr)
    _r_sectored_hit_valid_121 = (((((sector_hits_0 | sector_hits_1) | sector_hits_2) | sector_hits_3) | sector_hits_4) | sector_hits_5)
    r_sectored_hit_valid <= mux(_GEN_104, ((_r_sectored_hit_valid_121 | sector_hits_6) | sector_hits_7), r_sectored_hit_valid)
    _r_sectored_hit_bits_122 = cat(
      reduce_or(cat(sector_hits_7, sector_hits_6, sector_hits_5, sector_hits_4)),
      reduce_or(_r_sectored_hit_bits_T_2[2..1]),
      (_r_sectored_hit_bits_T_2[2] | _r_sectored_hit_bits_T_2[0])
    )
    r_sectored_hit_bits <= mux(_GEN_104, _r_sectored_hit_bits_122, r_sectored_hit_bits)
    r_need_gpa <= mux(_GEN_104, reduce_or(real_hits), r_need_gpa)
    _state_123 = mux(io_ptw_req_ready, cat(lit(1, width: 1), io_sfence_valid), mux(io_sfence_valid, lit(0, width: 2), mux(_GEN_104, lit(1, width: 2), state)))
    _state_124 = mux(((state == lit(2, width: 2)) & io_sfence_valid), lit(3, width: 2), mux(io_ptw_req_valid_0, _state_123, mux(_GEN_104, lit(1, width: 2), state)))
    state <= mux(reset, lit(0, width: 2), mux(io_ptw_resp_valid, lit(0, width: 2), _state_124))
    _state_vec_0_125 = cat(
      (~reduce_or(_GEN_167[2..1])),
      mux(reduce_or(_GEN_167[2..1]), (~_state_vec_0_T_6), state_vec_0[4]),
      mux(reduce_or(_GEN_167[2..1]), state_vec_0[3], (~_state_vec_0_T_6))
    )
    _state_vec_0_126 = cat(
      (~reduce_or(_GEN_167[2..1])),
      mux(reduce_or(_GEN_167[2..1]), (~_state_vec_0_T_6), state_vec_0[1]),
      mux(reduce_or(_GEN_167[2..1]), state_vec_0[0], (~_state_vec_0_T_6))
    )
    _state_vec_0_127 = cat(
      (~reduce_or(hi_1)), mux(reduce_or(hi_1), _state_vec_0_125, state_vec_0[5..3]),
      mux(reduce_or(hi_1), state_vec_0[2..0], _state_vec_0_126)
    )
    _state_vec_0_128 = mux((_GEN_15 & ((_r_sectored_hit_valid_121 | sector_hits_6) | sector_hits_7)), _state_vec_0_127, state_vec_0)
    state_vec_0 <= mux(reset, lit(0, width: 7), _state_vec_0_128)
    _state_reg_1_129 = ((superpage_entries_0_valid_0 & (~superpage_entries_0_tag_v)) & (_hitsVec_T_58[17..9] == lit(0, width: 9)))
    _state_reg_1_130 = ((_state_reg_1_129 & (ignore_1 | (_hitsVec_T_58[8..0] == lit(0, width: 9)))) | superpage_hits_1)
    _state_reg_1_131 = cat(
      (~reduce_or(hi_4)), mux(reduce_or(hi_4), (~_state_reg_T_5), state_reg_1[1]),
      mux(reduce_or(hi_4), state_reg_1[0], (~_state_reg_T_5))
    )
    _state_reg_1_132 = mux((_GEN_15 & ((_state_reg_1_130 | superpage_hits_2) | superpage_hits_3)), _state_reg_1_131, state_reg_1)
    state_reg_1 <= mux(reset, lit(0, width: 3), _state_reg_1_132)
  end

  behavior do
    _vm_enabled_T_1 <= (io_ptw_ptbr_mode[3] & (~io_req_bits_prv[1]))
    io_ptw_req_valid_0 <= (state == lit(1, width: 2))
    ignore_13 <= (special_entry_level == lit(0, width: 2))
    _mpu_ppn_133 = (mux(ignore_13, io_req_bits_vaddr[29..21], lit(0, width: 9)) | _mpu_ppn_barrier_io_y_ppn[17..9])
    _mpu_ppn_134 = (mux(special_entry_level[1], lit(0, width: 9), io_req_bits_vaddr[20..12]) | _mpu_ppn_barrier_io_y_ppn[8..0])
    _mpu_ppn_135 = mux(_vm_enabled_T_1, cat(lit(0, width: 8), _mpu_ppn_barrier_io_y_ppn[19..18], _mpu_ppn_133, _mpu_ppn_134), io_req_bits_vaddr[39..12])
    mpu_ppn <= mux(io_ptw_resp_valid, cat(lit(0, width: 8), io_ptw_resp_bits_pte_ppn[19..0]), _mpu_ppn_135)
    mpu_priv <= mux(io_ptw_resp_valid, lit(1, width: 3), cat(io_ptw_status_debug, io_req_bits_prv))
    deny_access_to_debug <= ((~mpu_priv[2]) & (mpu_ppn == lit(0, width: 28)))
    prot_x <= ((_pma_io_resp_x & (~deny_access_to_debug)) & _pmp_io_x)
    _hitsVec_T <= (sectored_entries_0_0_tag_vpn[26..2] ^ io_req_bits_vaddr[38..14])
    _hitsVec_T_6 <= (sectored_entries_0_1_tag_vpn[26..2] ^ io_req_bits_vaddr[38..14])
    _hitsVec_T_12 <= (sectored_entries_0_2_tag_vpn[26..2] ^ io_req_bits_vaddr[38..14])
    _hitsVec_T_18 <= (sectored_entries_0_3_tag_vpn[26..2] ^ io_req_bits_vaddr[38..14])
    _hitsVec_T_24 <= (sectored_entries_0_4_tag_vpn[26..2] ^ io_req_bits_vaddr[38..14])
    _hitsVec_T_30 <= (sectored_entries_0_5_tag_vpn[26..2] ^ io_req_bits_vaddr[38..14])
    _hitsVec_T_36 <= (sectored_entries_0_6_tag_vpn[26..2] ^ io_req_bits_vaddr[38..14])
    _hitsVec_T_42 <= (sectored_entries_0_7_tag_vpn[26..2] ^ io_req_bits_vaddr[38..14])
    _hitsVec_T_58 <= (superpage_entries_0_tag_vpn[26..9] ^ io_req_bits_vaddr[38..21])
    ignore_1 <= (superpage_entries_0_level == lit(0, width: 2))
    _hitsVec_T_73 <= (superpage_entries_1_tag_vpn[26..9] ^ io_req_bits_vaddr[38..21])
    ignore_4 <= (superpage_entries_1_level == lit(0, width: 2))
    _hitsVec_T_88 <= (superpage_entries_2_tag_vpn[26..9] ^ io_req_bits_vaddr[38..21])
    ignore_7 <= (superpage_entries_2_level == lit(0, width: 2))
    _hitsVec_T_103 <= (superpage_entries_3_tag_vpn[26..9] ^ io_req_bits_vaddr[38..21])
    ignore_10 <= (superpage_entries_3_level == lit(0, width: 2))
    _GEN <= cat(
      sectored_entries_0_0_valid_3, sectored_entries_0_0_valid_2, sectored_entries_0_0_valid_1,
      sectored_entries_0_0_valid_0
    )
    _hitsvec_0_136 = ((_vm_enabled_T_1 & (_GEN >> io_req_bits_vaddr[13..12])[0]) & (_hitsVec_T == lit(0, width: 25)))
    hitsVec_0 <= (_hitsvec_0_136 & (~sectored_entries_0_0_tag_v))
    _GEN_0 <= cat(
      sectored_entries_0_1_valid_3, sectored_entries_0_1_valid_2, sectored_entries_0_1_valid_1,
      sectored_entries_0_1_valid_0
    )
    _hitsvec_1_137 = ((_vm_enabled_T_1 & (_GEN_0 >> io_req_bits_vaddr[13..12])[0]) & (_hitsVec_T_6 == lit(0, width: 25)))
    hitsVec_1 <= (_hitsvec_1_137 & (~sectored_entries_0_1_tag_v))
    _GEN_1 <= cat(
      sectored_entries_0_2_valid_3, sectored_entries_0_2_valid_2, sectored_entries_0_2_valid_1,
      sectored_entries_0_2_valid_0
    )
    _hitsvec_2_138 = ((_vm_enabled_T_1 & (_GEN_1 >> io_req_bits_vaddr[13..12])[0]) & (_hitsVec_T_12 == lit(0, width: 25)))
    hitsVec_2 <= (_hitsvec_2_138 & (~sectored_entries_0_2_tag_v))
    _GEN_2 <= cat(
      sectored_entries_0_3_valid_3, sectored_entries_0_3_valid_2, sectored_entries_0_3_valid_1,
      sectored_entries_0_3_valid_0
    )
    _hitsvec_3_139 = ((_vm_enabled_T_1 & (_GEN_2 >> io_req_bits_vaddr[13..12])[0]) & (_hitsVec_T_18 == lit(0, width: 25)))
    hitsVec_3 <= (_hitsvec_3_139 & (~sectored_entries_0_3_tag_v))
    _GEN_3 <= cat(
      sectored_entries_0_4_valid_3, sectored_entries_0_4_valid_2, sectored_entries_0_4_valid_1,
      sectored_entries_0_4_valid_0
    )
    _hitsvec_4_140 = ((_vm_enabled_T_1 & (_GEN_3 >> io_req_bits_vaddr[13..12])[0]) & (_hitsVec_T_24 == lit(0, width: 25)))
    hitsVec_4 <= (_hitsvec_4_140 & (~sectored_entries_0_4_tag_v))
    _GEN_4 <= cat(
      sectored_entries_0_5_valid_3, sectored_entries_0_5_valid_2, sectored_entries_0_5_valid_1,
      sectored_entries_0_5_valid_0
    )
    _hitsvec_5_141 = ((_vm_enabled_T_1 & (_GEN_4 >> io_req_bits_vaddr[13..12])[0]) & (_hitsVec_T_30 == lit(0, width: 25)))
    hitsVec_5 <= (_hitsvec_5_141 & (~sectored_entries_0_5_tag_v))
    _GEN_5 <= cat(
      sectored_entries_0_6_valid_3, sectored_entries_0_6_valid_2, sectored_entries_0_6_valid_1,
      sectored_entries_0_6_valid_0
    )
    _hitsvec_6_142 = ((_vm_enabled_T_1 & (_GEN_5 >> io_req_bits_vaddr[13..12])[0]) & (_hitsVec_T_36 == lit(0, width: 25)))
    hitsVec_6 <= (_hitsvec_6_142 & (~sectored_entries_0_6_tag_v))
    _GEN_6 <= cat(
      sectored_entries_0_7_valid_3, sectored_entries_0_7_valid_2, sectored_entries_0_7_valid_1,
      sectored_entries_0_7_valid_0
    )
    _hitsvec_7_143 = ((_vm_enabled_T_1 & (_GEN_6 >> io_req_bits_vaddr[13..12])[0]) & (_hitsVec_T_42 == lit(0, width: 25)))
    hitsVec_7 <= (_hitsvec_7_143 & (~sectored_entries_0_7_tag_v))
    _hitsvec_8_144 = (((_vm_enabled_T_1 & superpage_entries_0_valid_0) & (~superpage_entries_0_tag_v)) & (_hitsVec_T_58[17..9] == lit(0, width: 9)))
    hitsVec_8 <= (_hitsvec_8_144 & (ignore_1 | (_hitsVec_T_58[8..0] == lit(0, width: 9))))
    _hitsvec_9_145 = (((_vm_enabled_T_1 & superpage_entries_1_valid_0) & (~superpage_entries_1_tag_v)) & (_hitsVec_T_73[17..9] == lit(0, width: 9)))
    hitsVec_9 <= (_hitsvec_9_145 & (ignore_4 | (_hitsVec_T_73[8..0] == lit(0, width: 9))))
    _hitsvec_10_146 = (((_vm_enabled_T_1 & superpage_entries_2_valid_0) & (~superpage_entries_2_tag_v)) & (_hitsVec_T_88[17..9] == lit(0, width: 9)))
    hitsVec_10 <= (_hitsvec_10_146 & (ignore_7 | (_hitsVec_T_88[8..0] == lit(0, width: 9))))
    _hitsvec_11_147 = (((_vm_enabled_T_1 & superpage_entries_3_valid_0) & (~superpage_entries_3_tag_v)) & (_hitsVec_T_103[17..9] == lit(0, width: 9)))
    hitsVec_11 <= (_hitsvec_11_147 & (ignore_10 | (_hitsVec_T_103[8..0] == lit(0, width: 9))))
    _hitsVec_T_118 <= (special_entry_tag_vpn ^ io_req_bits_vaddr[38..12])
    _hitsvec_12_148 = (((_vm_enabled_T_1 & special_entry_valid_0) & (_hitsVec_T_118[26..18] == lit(0, width: 9))) & (ignore_13 | (_hitsVec_T_118[17..9] == lit(0, width: 9))))
    hitsVec_12 <= (_hitsvec_12_148 & ((~special_entry_level[1]) | (_hitsVec_T_118[8..0] == lit(0, width: 9))))
    real_hits <= cat(
      hitsVec_12, hitsVec_11, hitsVec_10, hitsVec_9, hitsVec_8, hitsVec_7, hitsVec_6, hitsVec_5,
      hitsVec_4, hitsVec_3, hitsVec_2, hitsVec_1, hitsVec_0
    )
    hits <= cat(
      (~_vm_enabled_T_1), hitsVec_12, hitsVec_11, hitsVec_10, hitsVec_9, hitsVec_8, hitsVec_7,
      hitsVec_6, hitsVec_5, hitsVec_4, hitsVec_3, hitsVec_2, hitsVec_1, hitsVec_0
    )
    _GEN_7 <= cat(
      sectored_entries_0_0_data_3, sectored_entries_0_0_data_2, sectored_entries_0_0_data_1,
      sectored_entries_0_0_data_0
    )
    _entries_WIRE_1 <= (_GEN_7 >> (io_req_bits_vaddr[13..12].resize(9) * lit(42, width: 9)).resize(9))[41..0]
    _GEN_8 <= cat(
      sectored_entries_0_1_data_3, sectored_entries_0_1_data_2, sectored_entries_0_1_data_1,
      sectored_entries_0_1_data_0
    )
    _entries_WIRE_3 <= (_GEN_8 >> (io_req_bits_vaddr[13..12].resize(9) * lit(42, width: 9)).resize(9))[41..0]
    _GEN_9 <= cat(
      sectored_entries_0_2_data_3, sectored_entries_0_2_data_2, sectored_entries_0_2_data_1,
      sectored_entries_0_2_data_0
    )
    _entries_WIRE_5 <= (_GEN_9 >> (io_req_bits_vaddr[13..12].resize(9) * lit(42, width: 9)).resize(9))[41..0]
    _GEN_10 <= cat(
      sectored_entries_0_3_data_3, sectored_entries_0_3_data_2, sectored_entries_0_3_data_1,
      sectored_entries_0_3_data_0
    )
    _entries_WIRE_7 <= (_GEN_10 >> (io_req_bits_vaddr[13..12].resize(9) * lit(42, width: 9)).resize(9))[41..0]
    _GEN_11 <= cat(
      sectored_entries_0_4_data_3, sectored_entries_0_4_data_2, sectored_entries_0_4_data_1,
      sectored_entries_0_4_data_0
    )
    _entries_WIRE_9 <= (_GEN_11 >> (io_req_bits_vaddr[13..12].resize(9) * lit(42, width: 9)).resize(9))[41..0]
    _GEN_12 <= cat(
      sectored_entries_0_5_data_3, sectored_entries_0_5_data_2, sectored_entries_0_5_data_1,
      sectored_entries_0_5_data_0
    )
    _entries_WIRE_11 <= (_GEN_12 >> (io_req_bits_vaddr[13..12].resize(9) * lit(42, width: 9)).resize(9))[41..0]
    _GEN_13 <= cat(
      sectored_entries_0_6_data_3, sectored_entries_0_6_data_2, sectored_entries_0_6_data_1,
      sectored_entries_0_6_data_0
    )
    _entries_WIRE_13 <= (_GEN_13 >> (io_req_bits_vaddr[13..12].resize(9) * lit(42, width: 9)).resize(9))[41..0]
    _GEN_14 <= cat(
      sectored_entries_0_7_data_3, sectored_entries_0_7_data_2, sectored_entries_0_7_data_1,
      sectored_entries_0_7_data_0
    )
    _entries_WIRE_15 <= (_GEN_14 >> (io_req_bits_vaddr[13..12].resize(9) * lit(42, width: 9)).resize(9))[41..0]
    bad_va <= (_vm_enabled_T_1 & (~((io_req_bits_vaddr[39..38] == lit(0, width: 2)) | reduce_and(io_req_bits_vaddr[39..38]))))
    tlb_miss <= ((_vm_enabled_T_1 & (~bad_va)) & (real_hits == lit(0, width: 13)))
    multipleHits_rightOne_1 <= (hitsVec_1 | hitsVec_2)
    multipleHits_leftOne_2 <= (hitsVec_0 | multipleHits_rightOne_1)
    multipleHits_rightOne_3 <= (hitsVec_4 | hitsVec_5)
    multipleHits_rightOne_4 <= (hitsVec_3 | multipleHits_rightOne_3)
    multipleHits_rightOne_6 <= (hitsVec_7 | hitsVec_8)
    multipleHits_leftOne_8 <= (hitsVec_6 | multipleHits_rightOne_6)
    multipleHits_leftOne_10 <= (hitsVec_9 | hitsVec_10)
    multipleHits_rightOne_9 <= (hitsVec_11 | hitsVec_12)
    multipleHits_rightOne_10 <= (multipleHits_leftOne_10 | multipleHits_rightOne_9)
    _multiplehits_149 = ((((hitsVec_1 & hitsVec_2) | (hitsVec_0 & multipleHits_rightOne_1)) | (hitsVec_4 & hitsVec_5)) | (hitsVec_3 & multipleHits_rightOne_3))
    _multiplehits_150 = ((_multiplehits_149 | (multipleHits_leftOne_2 & multipleHits_rightOne_4)) | (hitsVec_7 & hitsVec_8))
    _multiplehits_151 = (((_multiplehits_150 | (hitsVec_6 & multipleHits_rightOne_6)) | (hitsVec_9 & hitsVec_10)) | (hitsVec_11 & hitsVec_12))
    _multiplehits_152 = ((_multiplehits_151 | (multipleHits_leftOne_10 & multipleHits_rightOne_9)) | (multipleHits_leftOne_8 & multipleHits_rightOne_10))
    _multiplehits_153 = ((multipleHits_leftOne_2 | multipleHits_rightOne_4) & (multipleHits_leftOne_8 | multipleHits_rightOne_10))
    multipleHits <= (_multiplehits_152 | _multiplehits_153)
    _r_superpage_repl_addr_T_5 <= (~cat(superpage_entries_2_valid_0, superpage_entries_1_valid_0, superpage_entries_0_valid_0))
    _superpage_hits_1_154 = ((superpage_entries_1_valid_0 & (~superpage_entries_1_tag_v)) & (_hitsVec_T_73[17..9] == lit(0, width: 9)))
    superpage_hits_1 <= (_superpage_hits_1_154 & (ignore_4 | (_hitsVec_T_73[8..0] == lit(0, width: 9))))
    _superpage_hits_2_155 = ((superpage_entries_2_valid_0 & (~superpage_entries_2_tag_v)) & (_hitsVec_T_88[17..9] == lit(0, width: 9)))
    superpage_hits_2 <= (_superpage_hits_2_155 & (ignore_7 | (_hitsVec_T_88[8..0] == lit(0, width: 9))))
    _superpage_hits_3_156 = ((superpage_entries_3_valid_0 & (~superpage_entries_3_tag_v)) & (_hitsVec_T_103[17..9] == lit(0, width: 9)))
    superpage_hits_3 <= (_superpage_hits_3_156 & (ignore_10 | (_hitsVec_T_103[8..0] == lit(0, width: 9))))
    _GEN_15 <= (io_req_valid & _vm_enabled_T_1)
    hi_4 <= cat(superpage_hits_3, superpage_hits_2)
    _state_reg_T_5 <= (superpage_hits_3 | superpage_hits_1)
    invalidate_refill <= ((io_ptw_req_valid_0 | reduce_and(state)) | io_sfence_valid)
    prot_r <= ((_pma_io_resp_r & (~deny_access_to_debug)) & _pmp_io_r)
    prot_w <= ((_pma_io_resp_w & (~deny_access_to_debug)) & _pmp_io_w)
    _r_sectored_repl_addr_valids_T <= (sectored_entries_0_0_valid_0 | sectored_entries_0_0_valid_1)
    _sector_hits_0_157 = ((_r_sectored_repl_addr_valids_T | sectored_entries_0_0_valid_2) | sectored_entries_0_0_valid_3)
    sector_hits_0 <= ((_sector_hits_0_157 & (_hitsVec_T == lit(0, width: 25))) & (~sectored_entries_0_0_tag_v))
    _r_sectored_repl_addr_valids_T_3 <= (sectored_entries_0_1_valid_0 | sectored_entries_0_1_valid_1)
    _sector_hits_1_158 = ((_r_sectored_repl_addr_valids_T_3 | sectored_entries_0_1_valid_2) | sectored_entries_0_1_valid_3)
    sector_hits_1 <= ((_sector_hits_1_158 & (_hitsVec_T_6 == lit(0, width: 25))) & (~sectored_entries_0_1_tag_v))
    _r_sectored_repl_addr_valids_T_6 <= (sectored_entries_0_2_valid_0 | sectored_entries_0_2_valid_1)
    _sector_hits_2_159 = ((_r_sectored_repl_addr_valids_T_6 | sectored_entries_0_2_valid_2) | sectored_entries_0_2_valid_3)
    sector_hits_2 <= ((_sector_hits_2_159 & (_hitsVec_T_12 == lit(0, width: 25))) & (~sectored_entries_0_2_tag_v))
    _r_sectored_repl_addr_valids_T_9 <= (sectored_entries_0_3_valid_0 | sectored_entries_0_3_valid_1)
    _sector_hits_3_160 = ((_r_sectored_repl_addr_valids_T_9 | sectored_entries_0_3_valid_2) | sectored_entries_0_3_valid_3)
    sector_hits_3 <= ((_sector_hits_3_160 & (_hitsVec_T_18 == lit(0, width: 25))) & (~sectored_entries_0_3_tag_v))
    _r_sectored_repl_addr_valids_T_12 <= (sectored_entries_0_4_valid_0 | sectored_entries_0_4_valid_1)
    _sector_hits_4_161 = ((_r_sectored_repl_addr_valids_T_12 | sectored_entries_0_4_valid_2) | sectored_entries_0_4_valid_3)
    sector_hits_4 <= ((_sector_hits_4_161 & (_hitsVec_T_24 == lit(0, width: 25))) & (~sectored_entries_0_4_tag_v))
    _r_sectored_repl_addr_valids_T_15 <= (sectored_entries_0_5_valid_0 | sectored_entries_0_5_valid_1)
    _sector_hits_5_162 = ((_r_sectored_repl_addr_valids_T_15 | sectored_entries_0_5_valid_2) | sectored_entries_0_5_valid_3)
    sector_hits_5 <= ((_sector_hits_5_162 & (_hitsVec_T_30 == lit(0, width: 25))) & (~sectored_entries_0_5_tag_v))
    _r_sectored_repl_addr_valids_T_18 <= (sectored_entries_0_6_valid_0 | sectored_entries_0_6_valid_1)
    _sector_hits_6_163 = ((_r_sectored_repl_addr_valids_T_18 | sectored_entries_0_6_valid_2) | sectored_entries_0_6_valid_3)
    sector_hits_6 <= ((_sector_hits_6_163 & (_hitsVec_T_36 == lit(0, width: 25))) & (~sectored_entries_0_6_tag_v))
    _r_sectored_repl_addr_valids_T_21 <= (sectored_entries_0_7_valid_0 | sectored_entries_0_7_valid_1)
    _sector_hits_7_164 = ((_r_sectored_repl_addr_valids_T_21 | sectored_entries_0_7_valid_2) | sectored_entries_0_7_valid_3)
    sector_hits_7 <= ((_sector_hits_7_164 & (_hitsVec_T_42 == lit(0, width: 25))) & (~sectored_entries_0_7_tag_v))
    newEntry_g <= (io_ptw_resp_bits_pte_g & io_ptw_resp_bits_pte_v)
    _newentry_sr_165 = (io_ptw_resp_bits_pte_v & (io_ptw_resp_bits_pte_r | (io_ptw_resp_bits_pte_x & (~io_ptw_resp_bits_pte_w))))
    newEntry_sr <= ((_newentry_sr_165 & io_ptw_resp_bits_pte_a) & io_ptw_resp_bits_pte_r)
    newEntry_sw <= (((_newentry_sr_165 & io_ptw_resp_bits_pte_a) & io_ptw_resp_bits_pte_w) & io_ptw_resp_bits_pte_d)
    newEntry_sx <= ((_newentry_sr_165 & io_ptw_resp_bits_pte_a) & io_ptw_resp_bits_pte_x)
    _GEN_16 <= (io_ptw_resp_valid & (~io_ptw_resp_bits_homogeneous))
    _GEN_17 <= (_GEN_16 | special_entry_valid_0)
    _GEN_18 <= ((~io_ptw_resp_bits_level[1]) & (waddr == lit(0, width: 2)))
    _GEN_19 <= ((io_ptw_resp_valid & io_ptw_resp_bits_homogeneous) & _GEN_18)
    _GEN_20 <= mux(_GEN_19, (~invalidate_refill), superpage_entries_0_valid_0)
    _GEN_21 <= ((~io_ptw_resp_bits_level[1]) & (waddr == lit(1, width: 2)))
    _GEN_22 <= ((io_ptw_resp_valid & io_ptw_resp_bits_homogeneous) & _GEN_21)
    _GEN_23 <= mux(_GEN_22, (~invalidate_refill), superpage_entries_1_valid_0)
    _GEN_24 <= ((~io_ptw_resp_bits_level[1]) & (waddr == lit(2, width: 2)))
    _GEN_25 <= ((io_ptw_resp_valid & io_ptw_resp_bits_homogeneous) & _GEN_24)
    _GEN_26 <= mux(_GEN_25, (~invalidate_refill), superpage_entries_2_valid_0)
    _GEN_27 <= ((~io_ptw_resp_bits_level[1]) & reduce_and(waddr))
    _GEN_28 <= ((io_ptw_resp_valid & io_ptw_resp_bits_homogeneous) & _GEN_27)
    _GEN_29 <= mux(_GEN_28, (~invalidate_refill), superpage_entries_3_valid_0)
    waddr_1 <= mux(r_sectored_hit_valid, r_sectored_hit_bits, r_sectored_repl_addr)
    _GEN_30 <= (waddr_1 == lit(0, width: 3))
    _GEN_31 <= ((~io_ptw_resp_bits_homogeneous) | (~io_ptw_resp_bits_level[1]))
    _GEN_32 <= (((~io_ptw_resp_valid) | _GEN_31) | (~_GEN_30))
    _GEN_33 <= (r_refill_tag[1..0] == lit(0, width: 2))
    _GEN_34 <= (r_refill_tag[1..0] == lit(1, width: 2))
    _GEN_35 <= (r_refill_tag[1..0] == lit(2, width: 2))
    _sectored_entries_0_0_data_T <= cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, newEntry_g, io_ptw_resp_bits_ae_ptw,
      io_ptw_resp_bits_ae_final, lit(0, width: 1), io_ptw_resp_bits_pf, io_ptw_resp_bits_gf,
      newEntry_sw, newEntry_sx, newEntry_sr, io_ptw_resp_bits_hw, io_ptw_resp_bits_hx,
      io_ptw_resp_bits_hr, prot_w, prot_x, prot_r, _pma_io_resp_pp, _pma_io_resp_al, _pma_io_resp_aa,
      _pma_io_resp_eff, _pma_io_resp_cacheable, lit(0, width: 1)
    )
    _GEN_36 <= mux(_GEN_32, sectored_entries_0_0_valid_0, ((~invalidate_refill) & (_GEN_33 | (r_sectored_hit_valid & sectored_entries_0_0_valid_0))))
    _GEN_37 <= mux(_GEN_32, sectored_entries_0_0_valid_1, ((~invalidate_refill) & (_GEN_34 | (r_sectored_hit_valid & sectored_entries_0_0_valid_1))))
    _GEN_38 <= mux(_GEN_32, sectored_entries_0_0_valid_2, ((~invalidate_refill) & (_GEN_35 | (r_sectored_hit_valid & sectored_entries_0_0_valid_2))))
    __gen_39_166 = ((~invalidate_refill) & (reduce_and(r_refill_tag[1..0]) | (r_sectored_hit_valid & sectored_entries_0_0_valid_3)))
    _GEN_39 <= mux(_GEN_32, sectored_entries_0_0_valid_3, __gen_39_166)
    _GEN_40 <= (waddr_1 == lit(1, width: 3))
    _GEN_41 <= (((~io_ptw_resp_valid) | _GEN_31) | (~_GEN_40))
    _GEN_42 <= (r_refill_tag[1..0] == lit(0, width: 2))
    _GEN_43 <= (r_refill_tag[1..0] == lit(1, width: 2))
    _GEN_44 <= (r_refill_tag[1..0] == lit(2, width: 2))
    _sectored_entries_0_1_data_T <= cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, newEntry_g, io_ptw_resp_bits_ae_ptw,
      io_ptw_resp_bits_ae_final, lit(0, width: 1), io_ptw_resp_bits_pf, io_ptw_resp_bits_gf,
      newEntry_sw, newEntry_sx, newEntry_sr, io_ptw_resp_bits_hw, io_ptw_resp_bits_hx,
      io_ptw_resp_bits_hr, prot_w, prot_x, prot_r, _pma_io_resp_pp, _pma_io_resp_al, _pma_io_resp_aa,
      _pma_io_resp_eff, _pma_io_resp_cacheable, lit(0, width: 1)
    )
    _GEN_45 <= mux(_GEN_41, sectored_entries_0_1_valid_0, ((~invalidate_refill) & (_GEN_42 | (r_sectored_hit_valid & sectored_entries_0_1_valid_0))))
    _GEN_46 <= mux(_GEN_41, sectored_entries_0_1_valid_1, ((~invalidate_refill) & (_GEN_43 | (r_sectored_hit_valid & sectored_entries_0_1_valid_1))))
    _GEN_47 <= mux(_GEN_41, sectored_entries_0_1_valid_2, ((~invalidate_refill) & (_GEN_44 | (r_sectored_hit_valid & sectored_entries_0_1_valid_2))))
    __gen_48_167 = ((~invalidate_refill) & (reduce_and(r_refill_tag[1..0]) | (r_sectored_hit_valid & sectored_entries_0_1_valid_3)))
    _GEN_48 <= mux(_GEN_41, sectored_entries_0_1_valid_3, __gen_48_167)
    _GEN_49 <= (waddr_1 == lit(2, width: 3))
    _GEN_50 <= (((~io_ptw_resp_valid) | _GEN_31) | (~_GEN_49))
    _GEN_51 <= (r_refill_tag[1..0] == lit(0, width: 2))
    _GEN_52 <= (r_refill_tag[1..0] == lit(1, width: 2))
    _GEN_53 <= (r_refill_tag[1..0] == lit(2, width: 2))
    _sectored_entries_0_2_data_T <= cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, newEntry_g, io_ptw_resp_bits_ae_ptw,
      io_ptw_resp_bits_ae_final, lit(0, width: 1), io_ptw_resp_bits_pf, io_ptw_resp_bits_gf,
      newEntry_sw, newEntry_sx, newEntry_sr, io_ptw_resp_bits_hw, io_ptw_resp_bits_hx,
      io_ptw_resp_bits_hr, prot_w, prot_x, prot_r, _pma_io_resp_pp, _pma_io_resp_al, _pma_io_resp_aa,
      _pma_io_resp_eff, _pma_io_resp_cacheable, lit(0, width: 1)
    )
    _GEN_54 <= mux(_GEN_50, sectored_entries_0_2_valid_0, ((~invalidate_refill) & (_GEN_51 | (r_sectored_hit_valid & sectored_entries_0_2_valid_0))))
    _GEN_55 <= mux(_GEN_50, sectored_entries_0_2_valid_1, ((~invalidate_refill) & (_GEN_52 | (r_sectored_hit_valid & sectored_entries_0_2_valid_1))))
    _GEN_56 <= mux(_GEN_50, sectored_entries_0_2_valid_2, ((~invalidate_refill) & (_GEN_53 | (r_sectored_hit_valid & sectored_entries_0_2_valid_2))))
    __gen_57_168 = ((~invalidate_refill) & (reduce_and(r_refill_tag[1..0]) | (r_sectored_hit_valid & sectored_entries_0_2_valid_3)))
    _GEN_57 <= mux(_GEN_50, sectored_entries_0_2_valid_3, __gen_57_168)
    _GEN_58 <= (waddr_1 == lit(3, width: 3))
    _GEN_59 <= (((~io_ptw_resp_valid) | _GEN_31) | (~_GEN_58))
    _GEN_60 <= (r_refill_tag[1..0] == lit(0, width: 2))
    _GEN_61 <= (r_refill_tag[1..0] == lit(1, width: 2))
    _GEN_62 <= (r_refill_tag[1..0] == lit(2, width: 2))
    _sectored_entries_0_3_data_T <= cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, newEntry_g, io_ptw_resp_bits_ae_ptw,
      io_ptw_resp_bits_ae_final, lit(0, width: 1), io_ptw_resp_bits_pf, io_ptw_resp_bits_gf,
      newEntry_sw, newEntry_sx, newEntry_sr, io_ptw_resp_bits_hw, io_ptw_resp_bits_hx,
      io_ptw_resp_bits_hr, prot_w, prot_x, prot_r, _pma_io_resp_pp, _pma_io_resp_al, _pma_io_resp_aa,
      _pma_io_resp_eff, _pma_io_resp_cacheable, lit(0, width: 1)
    )
    _GEN_63 <= mux(_GEN_59, sectored_entries_0_3_valid_0, ((~invalidate_refill) & (_GEN_60 | (r_sectored_hit_valid & sectored_entries_0_3_valid_0))))
    _GEN_64 <= mux(_GEN_59, sectored_entries_0_3_valid_1, ((~invalidate_refill) & (_GEN_61 | (r_sectored_hit_valid & sectored_entries_0_3_valid_1))))
    _GEN_65 <= mux(_GEN_59, sectored_entries_0_3_valid_2, ((~invalidate_refill) & (_GEN_62 | (r_sectored_hit_valid & sectored_entries_0_3_valid_2))))
    __gen_66_169 = ((~invalidate_refill) & (reduce_and(r_refill_tag[1..0]) | (r_sectored_hit_valid & sectored_entries_0_3_valid_3)))
    _GEN_66 <= mux(_GEN_59, sectored_entries_0_3_valid_3, __gen_66_169)
    _GEN_67 <= (waddr_1 == lit(4, width: 3))
    _GEN_68 <= (((~io_ptw_resp_valid) | _GEN_31) | (~_GEN_67))
    _GEN_69 <= (r_refill_tag[1..0] == lit(0, width: 2))
    _GEN_70 <= (r_refill_tag[1..0] == lit(1, width: 2))
    _GEN_71 <= (r_refill_tag[1..0] == lit(2, width: 2))
    _sectored_entries_0_4_data_T <= cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, newEntry_g, io_ptw_resp_bits_ae_ptw,
      io_ptw_resp_bits_ae_final, lit(0, width: 1), io_ptw_resp_bits_pf, io_ptw_resp_bits_gf,
      newEntry_sw, newEntry_sx, newEntry_sr, io_ptw_resp_bits_hw, io_ptw_resp_bits_hx,
      io_ptw_resp_bits_hr, prot_w, prot_x, prot_r, _pma_io_resp_pp, _pma_io_resp_al, _pma_io_resp_aa,
      _pma_io_resp_eff, _pma_io_resp_cacheable, lit(0, width: 1)
    )
    _GEN_72 <= mux(_GEN_68, sectored_entries_0_4_valid_0, ((~invalidate_refill) & (_GEN_69 | (r_sectored_hit_valid & sectored_entries_0_4_valid_0))))
    _GEN_73 <= mux(_GEN_68, sectored_entries_0_4_valid_1, ((~invalidate_refill) & (_GEN_70 | (r_sectored_hit_valid & sectored_entries_0_4_valid_1))))
    _GEN_74 <= mux(_GEN_68, sectored_entries_0_4_valid_2, ((~invalidate_refill) & (_GEN_71 | (r_sectored_hit_valid & sectored_entries_0_4_valid_2))))
    __gen_75_170 = ((~invalidate_refill) & (reduce_and(r_refill_tag[1..0]) | (r_sectored_hit_valid & sectored_entries_0_4_valid_3)))
    _GEN_75 <= mux(_GEN_68, sectored_entries_0_4_valid_3, __gen_75_170)
    _GEN_76 <= (waddr_1 == lit(5, width: 3))
    _GEN_77 <= (((~io_ptw_resp_valid) | _GEN_31) | (~_GEN_76))
    _GEN_78 <= (r_refill_tag[1..0] == lit(0, width: 2))
    _GEN_79 <= (r_refill_tag[1..0] == lit(1, width: 2))
    _GEN_80 <= (r_refill_tag[1..0] == lit(2, width: 2))
    _sectored_entries_0_5_data_T <= cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, newEntry_g, io_ptw_resp_bits_ae_ptw,
      io_ptw_resp_bits_ae_final, lit(0, width: 1), io_ptw_resp_bits_pf, io_ptw_resp_bits_gf,
      newEntry_sw, newEntry_sx, newEntry_sr, io_ptw_resp_bits_hw, io_ptw_resp_bits_hx,
      io_ptw_resp_bits_hr, prot_w, prot_x, prot_r, _pma_io_resp_pp, _pma_io_resp_al, _pma_io_resp_aa,
      _pma_io_resp_eff, _pma_io_resp_cacheable, lit(0, width: 1)
    )
    _GEN_81 <= mux(_GEN_77, sectored_entries_0_5_valid_0, ((~invalidate_refill) & (_GEN_78 | (r_sectored_hit_valid & sectored_entries_0_5_valid_0))))
    _GEN_82 <= mux(_GEN_77, sectored_entries_0_5_valid_1, ((~invalidate_refill) & (_GEN_79 | (r_sectored_hit_valid & sectored_entries_0_5_valid_1))))
    _GEN_83 <= mux(_GEN_77, sectored_entries_0_5_valid_2, ((~invalidate_refill) & (_GEN_80 | (r_sectored_hit_valid & sectored_entries_0_5_valid_2))))
    __gen_84_171 = ((~invalidate_refill) & (reduce_and(r_refill_tag[1..0]) | (r_sectored_hit_valid & sectored_entries_0_5_valid_3)))
    _GEN_84 <= mux(_GEN_77, sectored_entries_0_5_valid_3, __gen_84_171)
    _GEN_85 <= (waddr_1 == lit(6, width: 3))
    _GEN_86 <= (((~io_ptw_resp_valid) | _GEN_31) | (~_GEN_85))
    _GEN_87 <= (r_refill_tag[1..0] == lit(0, width: 2))
    _GEN_88 <= (r_refill_tag[1..0] == lit(1, width: 2))
    _GEN_89 <= (r_refill_tag[1..0] == lit(2, width: 2))
    _sectored_entries_0_6_data_T <= cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, newEntry_g, io_ptw_resp_bits_ae_ptw,
      io_ptw_resp_bits_ae_final, lit(0, width: 1), io_ptw_resp_bits_pf, io_ptw_resp_bits_gf,
      newEntry_sw, newEntry_sx, newEntry_sr, io_ptw_resp_bits_hw, io_ptw_resp_bits_hx,
      io_ptw_resp_bits_hr, prot_w, prot_x, prot_r, _pma_io_resp_pp, _pma_io_resp_al, _pma_io_resp_aa,
      _pma_io_resp_eff, _pma_io_resp_cacheable, lit(0, width: 1)
    )
    _GEN_90 <= mux(_GEN_86, sectored_entries_0_6_valid_0, ((~invalidate_refill) & (_GEN_87 | (r_sectored_hit_valid & sectored_entries_0_6_valid_0))))
    _GEN_91 <= mux(_GEN_86, sectored_entries_0_6_valid_1, ((~invalidate_refill) & (_GEN_88 | (r_sectored_hit_valid & sectored_entries_0_6_valid_1))))
    _GEN_92 <= mux(_GEN_86, sectored_entries_0_6_valid_2, ((~invalidate_refill) & (_GEN_89 | (r_sectored_hit_valid & sectored_entries_0_6_valid_2))))
    __gen_93_172 = ((~invalidate_refill) & (reduce_and(r_refill_tag[1..0]) | (r_sectored_hit_valid & sectored_entries_0_6_valid_3)))
    _GEN_93 <= mux(_GEN_86, sectored_entries_0_6_valid_3, __gen_93_172)
    _GEN_94 <= (((~io_ptw_resp_valid) | _GEN_31) | (~reduce_and(waddr_1)))
    _GEN_95 <= (r_refill_tag[1..0] == lit(0, width: 2))
    _GEN_96 <= (r_refill_tag[1..0] == lit(1, width: 2))
    _GEN_97 <= (r_refill_tag[1..0] == lit(2, width: 2))
    _sectored_entries_0_7_data_T <= cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, newEntry_g, io_ptw_resp_bits_ae_ptw,
      io_ptw_resp_bits_ae_final, lit(0, width: 1), io_ptw_resp_bits_pf, io_ptw_resp_bits_gf,
      newEntry_sw, newEntry_sx, newEntry_sr, io_ptw_resp_bits_hw, io_ptw_resp_bits_hx,
      io_ptw_resp_bits_hr, prot_w, prot_x, prot_r, _pma_io_resp_pp, _pma_io_resp_al, _pma_io_resp_aa,
      _pma_io_resp_eff, _pma_io_resp_cacheable, lit(0, width: 1)
    )
    _GEN_98 <= mux(_GEN_94, sectored_entries_0_7_valid_0, ((~invalidate_refill) & (_GEN_95 | (r_sectored_hit_valid & sectored_entries_0_7_valid_0))))
    _GEN_99 <= mux(_GEN_94, sectored_entries_0_7_valid_1, ((~invalidate_refill) & (_GEN_96 | (r_sectored_hit_valid & sectored_entries_0_7_valid_1))))
    _GEN_100 <= mux(_GEN_94, sectored_entries_0_7_valid_2, ((~invalidate_refill) & (_GEN_97 | (r_sectored_hit_valid & sectored_entries_0_7_valid_2))))
    __gen_101_173 = ((~invalidate_refill) & (reduce_and(r_refill_tag[1..0]) | (r_sectored_hit_valid & sectored_entries_0_7_valid_3)))
    _GEN_101 <= mux(_GEN_94, sectored_entries_0_7_valid_3, __gen_101_173)
    _GEN_102 <= cat(sector_hits_7, sector_hits_6, sector_hits_5)
    _GEN_103 <= cat(sector_hits_3, sector_hits_2, sector_hits_1)
    _GEN_104 <= (((state == lit(0, width: 2)) & io_req_valid) & tlb_miss)
    _GEN_105 <= ((_hitsVec_T == lit(0, width: 25)) & (~sectored_entries_0_0_tag_v))
    _GEN_106 <= (io_req_bits_vaddr[13..12] == lit(0, width: 2))
    _GEN_107 <= (_GEN_105 & _GEN_106)
    _GEN_108 <= (io_req_bits_vaddr[13..12] == lit(1, width: 2))
    _GEN_109 <= (_GEN_105 & _GEN_108)
    _GEN_110 <= (io_req_bits_vaddr[13..12] == lit(2, width: 2))
    _GEN_111 <= (_GEN_105 & _GEN_110)
    _GEN_112 <= (_GEN_105 & reduce_and(io_req_bits_vaddr[13..12]))
    _GEN_113 <= (_hitsVec_T[24..16] == lit(0, width: 9))
    _GEN_114 <= ((_hitsVec_T_6 == lit(0, width: 25)) & (~sectored_entries_0_1_tag_v))
    _GEN_115 <= (_GEN_114 & _GEN_106)
    _GEN_116 <= (_GEN_114 & _GEN_108)
    _GEN_117 <= (_GEN_114 & _GEN_110)
    _GEN_118 <= (_GEN_114 & reduce_and(io_req_bits_vaddr[13..12]))
    _GEN_119 <= (_hitsVec_T_6[24..16] == lit(0, width: 9))
    _GEN_120 <= ((_hitsVec_T_12 == lit(0, width: 25)) & (~sectored_entries_0_2_tag_v))
    _GEN_121 <= (_GEN_120 & _GEN_106)
    _GEN_122 <= (_GEN_120 & _GEN_108)
    _GEN_123 <= (_GEN_120 & _GEN_110)
    _GEN_124 <= (_GEN_120 & reduce_and(io_req_bits_vaddr[13..12]))
    _GEN_125 <= (_hitsVec_T_12[24..16] == lit(0, width: 9))
    _GEN_126 <= ((_hitsVec_T_18 == lit(0, width: 25)) & (~sectored_entries_0_3_tag_v))
    _GEN_127 <= (_GEN_126 & _GEN_106)
    _GEN_128 <= (_GEN_126 & _GEN_108)
    _GEN_129 <= (_GEN_126 & _GEN_110)
    _GEN_130 <= (_GEN_126 & reduce_and(io_req_bits_vaddr[13..12]))
    _GEN_131 <= (_hitsVec_T_18[24..16] == lit(0, width: 9))
    _GEN_132 <= ((_hitsVec_T_24 == lit(0, width: 25)) & (~sectored_entries_0_4_tag_v))
    _GEN_133 <= (_GEN_132 & _GEN_106)
    _GEN_134 <= (_GEN_132 & _GEN_108)
    _GEN_135 <= (_GEN_132 & _GEN_110)
    _GEN_136 <= (_GEN_132 & reduce_and(io_req_bits_vaddr[13..12]))
    _GEN_137 <= (_hitsVec_T_24[24..16] == lit(0, width: 9))
    _GEN_138 <= ((_hitsVec_T_30 == lit(0, width: 25)) & (~sectored_entries_0_5_tag_v))
    _GEN_139 <= (_GEN_138 & _GEN_106)
    _GEN_140 <= (_GEN_138 & _GEN_108)
    _GEN_141 <= (_GEN_138 & _GEN_110)
    _GEN_142 <= (_GEN_138 & reduce_and(io_req_bits_vaddr[13..12]))
    _GEN_143 <= (_hitsVec_T_30[24..16] == lit(0, width: 9))
    _GEN_144 <= ((_hitsVec_T_36 == lit(0, width: 25)) & (~sectored_entries_0_6_tag_v))
    _GEN_145 <= (_GEN_144 & _GEN_106)
    _GEN_146 <= (_GEN_144 & _GEN_108)
    _GEN_147 <= (_GEN_144 & _GEN_110)
    _GEN_148 <= (_GEN_144 & reduce_and(io_req_bits_vaddr[13..12]))
    _GEN_149 <= (_hitsVec_T_36[24..16] == lit(0, width: 9))
    _GEN_150 <= ((_hitsVec_T_42 == lit(0, width: 25)) & (~sectored_entries_0_7_tag_v))
    _GEN_151 <= (_GEN_150 & _GEN_106)
    _GEN_152 <= (_GEN_150 & _GEN_108)
    _GEN_153 <= (_GEN_150 & _GEN_110)
    _GEN_154 <= (_GEN_150 & reduce_and(io_req_bits_vaddr[13..12]))
    _GEN_155 <= (_hitsVec_T_42[24..16] == lit(0, width: 9))
    _GEN_156 <= (_hitsVec_T_58[17..9] == lit(0, width: 9))
    _GEN_157 <= (((superpage_entries_0_valid_0 & (~superpage_entries_0_tag_v)) & _GEN_156) & (ignore_1 | (_hitsVec_T_58[8..0] == lit(0, width: 9))))
    _GEN_158 <= (_hitsVec_T_73[17..9] == lit(0, width: 9))
    _GEN_159 <= (((superpage_entries_1_valid_0 & (~superpage_entries_1_tag_v)) & _GEN_158) & (ignore_4 | (_hitsVec_T_73[8..0] == lit(0, width: 9))))
    _GEN_160 <= (_hitsVec_T_88[17..9] == lit(0, width: 9))
    _GEN_161 <= (((superpage_entries_2_valid_0 & (~superpage_entries_2_tag_v)) & _GEN_160) & (ignore_7 | (_hitsVec_T_88[8..0] == lit(0, width: 9))))
    _GEN_162 <= (_hitsVec_T_103[17..9] == lit(0, width: 9))
    _GEN_163 <= (((superpage_entries_3_valid_0 & (~superpage_entries_3_tag_v)) & _GEN_162) & (ignore_10 | (_hitsVec_T_103[8..0] == lit(0, width: 9))))
    _GEN_164 <= (_hitsVec_T_118[26..18] == lit(0, width: 9))
    __gen_165_174 = ((special_entry_valid_0 & _GEN_164) & (ignore_13 | (_hitsVec_T_118[17..9] == lit(0, width: 9))))
    _GEN_165 <= (__gen_165_174 & ((~special_entry_level[1]) | (_hitsVec_T_118[8..0] == lit(0, width: 9))))
    _GEN_166 <= (multipleHits | reset)
    _r_sectored_repl_addr_valids_T_2 <= _sector_hits_0_157
    _r_sectored_repl_addr_valids_T_5 <= _sector_hits_1_158
    _r_sectored_repl_addr_valids_T_8 <= _sector_hits_2_159
    _r_sectored_repl_addr_valids_T_11 <= _sector_hits_3_160
    _r_sectored_repl_addr_valids_T_14 <= _sector_hits_4_161
    _r_sectored_repl_addr_valids_T_17 <= _sector_hits_5_162
    _r_sectored_repl_addr_valids_T_20 <= _sector_hits_6_163
    __r_sectored_repl_addr_t_11_175 = cat(
      _r_sectored_repl_addr_valids_T_20, _r_sectored_repl_addr_valids_T_17,
      _r_sectored_repl_addr_valids_T_14, _r_sectored_repl_addr_valids_T_11,
      _r_sectored_repl_addr_valids_T_8, _r_sectored_repl_addr_valids_T_5,
      _r_sectored_repl_addr_valids_T_2
    )
    _r_sectored_repl_addr_T_11 <= (~__r_sectored_repl_addr_t_11_175)
    _r_sectored_hit_bits_T_2 <= (_GEN_102 | _GEN_103)
    hi_1 <= cat(sector_hits_7, sector_hits_6, sector_hits_5, sector_hits_4)
    _GEN_167 <= (_GEN_102 | _GEN_103)
    _state_vec_0_T_6 <= (_GEN_167[2] | _GEN_167[0])
    io_resp_miss <= ((io_ptw_resp_valid | tlb_miss) | multipleHits)
    _io_resp_paddr_176 = (mux(hitsVec_0, _entries_barrier_io_y_ppn, lit(0, width: 20)) | mux(hitsVec_1, _entries_barrier_1_io_y_ppn, lit(0, width: 20)))
    _io_resp_paddr_177 = ((_io_resp_paddr_176 | mux(hitsVec_2, _entries_barrier_2_io_y_ppn, lit(0, width: 20))) | mux(hitsVec_3, _entries_barrier_3_io_y_ppn, lit(0, width: 20)))
    _io_resp_paddr_178 = ((_io_resp_paddr_177 | mux(hitsVec_4, _entries_barrier_4_io_y_ppn, lit(0, width: 20))) | mux(hitsVec_5, _entries_barrier_5_io_y_ppn, lit(0, width: 20)))
    _io_resp_paddr_179 = ((_io_resp_paddr_178 | mux(hitsVec_6, _entries_barrier_6_io_y_ppn, lit(0, width: 20))) | mux(hitsVec_7, _entries_barrier_7_io_y_ppn, lit(0, width: 20)))
    _io_resp_paddr_180 = (mux(ignore_1, io_req_bits_vaddr[29..21], lit(0, width: 9)) | _entries_barrier_8_io_y_ppn[17..9])
    _io_resp_paddr_181 = cat(
      _entries_barrier_8_io_y_ppn[19..18], _io_resp_paddr_180,
      (io_req_bits_vaddr[20..12] | _entries_barrier_8_io_y_ppn[8..0])
    )
    _io_resp_paddr_182 = (mux(ignore_4, io_req_bits_vaddr[29..21], lit(0, width: 9)) | _entries_barrier_9_io_y_ppn[17..9])
    _io_resp_paddr_183 = cat(
      _entries_barrier_9_io_y_ppn[19..18], _io_resp_paddr_182,
      (io_req_bits_vaddr[20..12] | _entries_barrier_9_io_y_ppn[8..0])
    )
    _io_resp_paddr_184 = ((_io_resp_paddr_179 | mux(hitsVec_8, _io_resp_paddr_181, lit(0, width: 20))) | mux(hitsVec_9, _io_resp_paddr_183, lit(0, width: 20)))
    _io_resp_paddr_185 = (mux(ignore_7, io_req_bits_vaddr[29..21], lit(0, width: 9)) | _entries_barrier_10_io_y_ppn[17..9])
    _io_resp_paddr_186 = cat(
      _entries_barrier_10_io_y_ppn[19..18], _io_resp_paddr_185,
      (io_req_bits_vaddr[20..12] | _entries_barrier_10_io_y_ppn[8..0])
    )
    _io_resp_paddr_187 = (mux(ignore_10, io_req_bits_vaddr[29..21], lit(0, width: 9)) | _entries_barrier_11_io_y_ppn[17..9])
    _io_resp_paddr_188 = cat(
      _entries_barrier_11_io_y_ppn[19..18], _io_resp_paddr_187,
      (io_req_bits_vaddr[20..12] | _entries_barrier_11_io_y_ppn[8..0])
    )
    _io_resp_paddr_189 = ((_io_resp_paddr_184 | mux(hitsVec_10, _io_resp_paddr_186, lit(0, width: 20))) | mux(hitsVec_11, _io_resp_paddr_188, lit(0, width: 20)))
    _io_resp_paddr_190 = (mux(ignore_13, io_req_bits_vaddr[29..21], lit(0, width: 9)) | _entries_barrier_12_io_y_ppn[17..9])
    _io_resp_paddr_191 = (mux(special_entry_level[1], lit(0, width: 9), io_req_bits_vaddr[20..12]) | _entries_barrier_12_io_y_ppn[8..0])
    _io_resp_paddr_192 = mux(hitsVec_12, cat(_entries_barrier_12_io_y_ppn[19..18], _io_resp_paddr_190, _io_resp_paddr_191), lit(0, width: 20))
    _io_resp_paddr_193 = ((_io_resp_paddr_189 | _io_resp_paddr_192) | mux(_vm_enabled_T_1, lit(0, width: 20), io_req_bits_vaddr[31..12]))
    io_resp_paddr <= cat(_io_resp_paddr_193, io_req_bits_vaddr[11..0])
    _io_resp_pf_inst_194 = cat(
      _entries_barrier_12_io_y_u, _entries_barrier_11_io_y_u, _entries_barrier_10_io_y_u,
      _entries_barrier_9_io_y_u, _entries_barrier_8_io_y_u, _entries_barrier_7_io_y_u,
      _entries_barrier_6_io_y_u, _entries_barrier_5_io_y_u, _entries_barrier_4_io_y_u,
      _entries_barrier_3_io_y_u, _entries_barrier_2_io_y_u, _entries_barrier_1_io_y_u,
      _entries_barrier_io_y_u
    )
    _io_resp_pf_inst_195 = cat(
      _entries_barrier_12_io_y_sx, _entries_barrier_11_io_y_sx, _entries_barrier_10_io_y_sx,
      _entries_barrier_9_io_y_sx, _entries_barrier_8_io_y_sx, _entries_barrier_7_io_y_sx,
      _entries_barrier_6_io_y_sx, _entries_barrier_5_io_y_sx, _entries_barrier_4_io_y_sx,
      _entries_barrier_3_io_y_sx, _entries_barrier_2_io_y_sx, _entries_barrier_1_io_y_sx,
      _entries_barrier_io_y_sx
    )
    _io_resp_pf_inst_196 = (~(mux(io_req_bits_prv[0], (~_io_resp_pf_inst_194), _io_resp_pf_inst_194) & _io_resp_pf_inst_195))
    _io_resp_pf_inst_197 = cat(
      lit(1, width: 1), (~_entries_barrier_12_io_y_ae_ptw), (~_entries_barrier_11_io_y_ae_ptw),
      (~_entries_barrier_10_io_y_ae_ptw), (~_entries_barrier_9_io_y_ae_ptw),
      (~_entries_barrier_8_io_y_ae_ptw), (~_entries_barrier_7_io_y_ae_ptw),
      (~_entries_barrier_6_io_y_ae_ptw), (~_entries_barrier_5_io_y_ae_ptw),
      (~_entries_barrier_4_io_y_ae_ptw), (~_entries_barrier_3_io_y_ae_ptw),
      (~_entries_barrier_2_io_y_ae_ptw), (~_entries_barrier_1_io_y_ae_ptw),
      (~_entries_barrier_io_y_ae_ptw)
    )
    _io_resp_pf_inst_198 = cat(
      lit(0, width: 1), _entries_barrier_12_io_y_pf, _entries_barrier_11_io_y_pf,
      _entries_barrier_10_io_y_pf, _entries_barrier_9_io_y_pf, _entries_barrier_8_io_y_pf,
      _entries_barrier_7_io_y_pf, _entries_barrier_6_io_y_pf, _entries_barrier_5_io_y_pf,
      _entries_barrier_4_io_y_pf, _entries_barrier_3_io_y_pf, _entries_barrier_2_io_y_pf,
      _entries_barrier_1_io_y_pf, _entries_barrier_io_y_pf
    )
    _io_resp_pf_inst_199 = cat(
      lit(1, width: 1), (~_entries_barrier_12_io_y_gf), (~_entries_barrier_11_io_y_gf),
      (~_entries_barrier_10_io_y_gf), (~_entries_barrier_9_io_y_gf), (~_entries_barrier_8_io_y_gf),
      (~_entries_barrier_7_io_y_gf), (~_entries_barrier_6_io_y_gf), (~_entries_barrier_5_io_y_gf),
      (~_entries_barrier_4_io_y_gf), (~_entries_barrier_3_io_y_gf), (~_entries_barrier_2_io_y_gf),
      (~_entries_barrier_1_io_y_gf), (~_entries_barrier_io_y_gf)
    )
    _io_resp_pf_inst_200 = (((cat(lit(0, width: 1), _io_resp_pf_inst_196) & _io_resp_pf_inst_197) | _io_resp_pf_inst_198) & _io_resp_pf_inst_199)
    io_resp_pf_inst <= reduce_or(cat(bad_va, (_io_resp_pf_inst_200 & hits)))
    _io_resp_ae_inst_201 = cat(
      prot_x.replicate(2), _entries_barrier_11_io_y_px, _entries_barrier_10_io_y_px,
      _entries_barrier_9_io_y_px, _entries_barrier_8_io_y_px, _entries_barrier_7_io_y_px,
      _entries_barrier_6_io_y_px, _entries_barrier_5_io_y_px, _entries_barrier_4_io_y_px,
      _entries_barrier_3_io_y_px, _entries_barrier_2_io_y_px, _entries_barrier_1_io_y_px,
      _entries_barrier_io_y_px
    )
    _io_resp_ae_inst_202 = cat(
      lit(1, width: 1), (~(_entries_barrier_12_io_y_ae_ptw | _entries_barrier_12_io_y_ae_final)),
      (~(_entries_barrier_11_io_y_ae_ptw | _entries_barrier_11_io_y_ae_final)),
      (~(_entries_barrier_10_io_y_ae_ptw | _entries_barrier_10_io_y_ae_final)),
      (~(_entries_barrier_9_io_y_ae_ptw | _entries_barrier_9_io_y_ae_final)),
      (~(_entries_barrier_8_io_y_ae_ptw | _entries_barrier_8_io_y_ae_final)),
      (~(_entries_barrier_7_io_y_ae_ptw | _entries_barrier_7_io_y_ae_final)),
      (~(_entries_barrier_6_io_y_ae_ptw | _entries_barrier_6_io_y_ae_final)),
      (~(_entries_barrier_5_io_y_ae_ptw | _entries_barrier_5_io_y_ae_final)),
      (~(_entries_barrier_4_io_y_ae_ptw | _entries_barrier_4_io_y_ae_final)),
      (~(_entries_barrier_3_io_y_ae_ptw | _entries_barrier_3_io_y_ae_final)),
      (~(_entries_barrier_2_io_y_ae_ptw | _entries_barrier_2_io_y_ae_final)),
      (~(_entries_barrier_1_io_y_ae_ptw | _entries_barrier_1_io_y_ae_final)),
      (~(_entries_barrier_io_y_ae_ptw | _entries_barrier_io_y_ae_final))
    )
    io_resp_ae_inst <= reduce_or(((~(_io_resp_ae_inst_201 & _io_resp_ae_inst_202)) & hits))
    io_ptw_req_valid <= io_ptw_req_valid_0
    io_ptw_req_bits_bits_addr <= r_refill_tag
    io_ptw_req_bits_bits_need_gpa <= r_need_gpa
    mpu_ppn_barrier_io_x_ppn <= special_entry_data_0[41..22]
    mpu_ppn_barrier_io_x_u <= special_entry_data_0[21]
    mpu_ppn_barrier_io_x_ae_ptw <= special_entry_data_0[19]
    mpu_ppn_barrier_io_x_ae_final <= special_entry_data_0[18]
    mpu_ppn_barrier_io_x_pf <= special_entry_data_0[16]
    mpu_ppn_barrier_io_x_gf <= special_entry_data_0[15]
    mpu_ppn_barrier_io_x_sx <= special_entry_data_0[13]
    mpu_ppn_barrier_io_x_px <= special_entry_data_0[7]
    pmp_io_prv <= mpu_priv[1..0]
    pmp_io_addr <= cat(mpu_ppn[19..0], io_req_bits_vaddr[11..0])
    pmp_io_size <= lit(3, width: 2)
    pma_io_paddr <= cat(mpu_ppn, io_req_bits_vaddr[11..0])
    entries_barrier_io_x_ppn <= _entries_WIRE_1[41..22]
    entries_barrier_io_x_u <= _entries_WIRE_1[21]
    entries_barrier_io_x_ae_ptw <= _entries_WIRE_1[19]
    entries_barrier_io_x_ae_final <= _entries_WIRE_1[18]
    entries_barrier_io_x_pf <= _entries_WIRE_1[16]
    entries_barrier_io_x_gf <= _entries_WIRE_1[15]
    entries_barrier_io_x_sx <= _entries_WIRE_1[13]
    entries_barrier_io_x_px <= _entries_WIRE_1[7]
    entries_barrier_1_io_x_ppn <= _entries_WIRE_3[41..22]
    entries_barrier_1_io_x_u <= _entries_WIRE_3[21]
    entries_barrier_1_io_x_ae_ptw <= _entries_WIRE_3[19]
    entries_barrier_1_io_x_ae_final <= _entries_WIRE_3[18]
    entries_barrier_1_io_x_pf <= _entries_WIRE_3[16]
    entries_barrier_1_io_x_gf <= _entries_WIRE_3[15]
    entries_barrier_1_io_x_sx <= _entries_WIRE_3[13]
    entries_barrier_1_io_x_px <= _entries_WIRE_3[7]
    entries_barrier_2_io_x_ppn <= _entries_WIRE_5[41..22]
    entries_barrier_2_io_x_u <= _entries_WIRE_5[21]
    entries_barrier_2_io_x_ae_ptw <= _entries_WIRE_5[19]
    entries_barrier_2_io_x_ae_final <= _entries_WIRE_5[18]
    entries_barrier_2_io_x_pf <= _entries_WIRE_5[16]
    entries_barrier_2_io_x_gf <= _entries_WIRE_5[15]
    entries_barrier_2_io_x_sx <= _entries_WIRE_5[13]
    entries_barrier_2_io_x_px <= _entries_WIRE_5[7]
    entries_barrier_3_io_x_ppn <= _entries_WIRE_7[41..22]
    entries_barrier_3_io_x_u <= _entries_WIRE_7[21]
    entries_barrier_3_io_x_ae_ptw <= _entries_WIRE_7[19]
    entries_barrier_3_io_x_ae_final <= _entries_WIRE_7[18]
    entries_barrier_3_io_x_pf <= _entries_WIRE_7[16]
    entries_barrier_3_io_x_gf <= _entries_WIRE_7[15]
    entries_barrier_3_io_x_sx <= _entries_WIRE_7[13]
    entries_barrier_3_io_x_px <= _entries_WIRE_7[7]
    entries_barrier_4_io_x_ppn <= _entries_WIRE_9[41..22]
    entries_barrier_4_io_x_u <= _entries_WIRE_9[21]
    entries_barrier_4_io_x_ae_ptw <= _entries_WIRE_9[19]
    entries_barrier_4_io_x_ae_final <= _entries_WIRE_9[18]
    entries_barrier_4_io_x_pf <= _entries_WIRE_9[16]
    entries_barrier_4_io_x_gf <= _entries_WIRE_9[15]
    entries_barrier_4_io_x_sx <= _entries_WIRE_9[13]
    entries_barrier_4_io_x_px <= _entries_WIRE_9[7]
    entries_barrier_5_io_x_ppn <= _entries_WIRE_11[41..22]
    entries_barrier_5_io_x_u <= _entries_WIRE_11[21]
    entries_barrier_5_io_x_ae_ptw <= _entries_WIRE_11[19]
    entries_barrier_5_io_x_ae_final <= _entries_WIRE_11[18]
    entries_barrier_5_io_x_pf <= _entries_WIRE_11[16]
    entries_barrier_5_io_x_gf <= _entries_WIRE_11[15]
    entries_barrier_5_io_x_sx <= _entries_WIRE_11[13]
    entries_barrier_5_io_x_px <= _entries_WIRE_11[7]
    entries_barrier_6_io_x_ppn <= _entries_WIRE_13[41..22]
    entries_barrier_6_io_x_u <= _entries_WIRE_13[21]
    entries_barrier_6_io_x_ae_ptw <= _entries_WIRE_13[19]
    entries_barrier_6_io_x_ae_final <= _entries_WIRE_13[18]
    entries_barrier_6_io_x_pf <= _entries_WIRE_13[16]
    entries_barrier_6_io_x_gf <= _entries_WIRE_13[15]
    entries_barrier_6_io_x_sx <= _entries_WIRE_13[13]
    entries_barrier_6_io_x_px <= _entries_WIRE_13[7]
    entries_barrier_7_io_x_ppn <= _entries_WIRE_15[41..22]
    entries_barrier_7_io_x_u <= _entries_WIRE_15[21]
    entries_barrier_7_io_x_ae_ptw <= _entries_WIRE_15[19]
    entries_barrier_7_io_x_ae_final <= _entries_WIRE_15[18]
    entries_barrier_7_io_x_pf <= _entries_WIRE_15[16]
    entries_barrier_7_io_x_gf <= _entries_WIRE_15[15]
    entries_barrier_7_io_x_sx <= _entries_WIRE_15[13]
    entries_barrier_7_io_x_px <= _entries_WIRE_15[7]
    entries_barrier_8_io_x_ppn <= superpage_entries_0_data_0[41..22]
    entries_barrier_8_io_x_u <= superpage_entries_0_data_0[21]
    entries_barrier_8_io_x_ae_ptw <= superpage_entries_0_data_0[19]
    entries_barrier_8_io_x_ae_final <= superpage_entries_0_data_0[18]
    entries_barrier_8_io_x_pf <= superpage_entries_0_data_0[16]
    entries_barrier_8_io_x_gf <= superpage_entries_0_data_0[15]
    entries_barrier_8_io_x_sx <= superpage_entries_0_data_0[13]
    entries_barrier_8_io_x_px <= superpage_entries_0_data_0[7]
    entries_barrier_9_io_x_ppn <= superpage_entries_1_data_0[41..22]
    entries_barrier_9_io_x_u <= superpage_entries_1_data_0[21]
    entries_barrier_9_io_x_ae_ptw <= superpage_entries_1_data_0[19]
    entries_barrier_9_io_x_ae_final <= superpage_entries_1_data_0[18]
    entries_barrier_9_io_x_pf <= superpage_entries_1_data_0[16]
    entries_barrier_9_io_x_gf <= superpage_entries_1_data_0[15]
    entries_barrier_9_io_x_sx <= superpage_entries_1_data_0[13]
    entries_barrier_9_io_x_px <= superpage_entries_1_data_0[7]
    entries_barrier_10_io_x_ppn <= superpage_entries_2_data_0[41..22]
    entries_barrier_10_io_x_u <= superpage_entries_2_data_0[21]
    entries_barrier_10_io_x_ae_ptw <= superpage_entries_2_data_0[19]
    entries_barrier_10_io_x_ae_final <= superpage_entries_2_data_0[18]
    entries_barrier_10_io_x_pf <= superpage_entries_2_data_0[16]
    entries_barrier_10_io_x_gf <= superpage_entries_2_data_0[15]
    entries_barrier_10_io_x_sx <= superpage_entries_2_data_0[13]
    entries_barrier_10_io_x_px <= superpage_entries_2_data_0[7]
    entries_barrier_11_io_x_ppn <= superpage_entries_3_data_0[41..22]
    entries_barrier_11_io_x_u <= superpage_entries_3_data_0[21]
    entries_barrier_11_io_x_ae_ptw <= superpage_entries_3_data_0[19]
    entries_barrier_11_io_x_ae_final <= superpage_entries_3_data_0[18]
    entries_barrier_11_io_x_pf <= superpage_entries_3_data_0[16]
    entries_barrier_11_io_x_gf <= superpage_entries_3_data_0[15]
    entries_barrier_11_io_x_sx <= superpage_entries_3_data_0[13]
    entries_barrier_11_io_x_px <= superpage_entries_3_data_0[7]
    entries_barrier_12_io_x_ppn <= special_entry_data_0[41..22]
    entries_barrier_12_io_x_u <= special_entry_data_0[21]
    entries_barrier_12_io_x_ae_ptw <= special_entry_data_0[19]
    entries_barrier_12_io_x_ae_final <= special_entry_data_0[18]
    entries_barrier_12_io_x_pf <= special_entry_data_0[16]
    entries_barrier_12_io_x_gf <= special_entry_data_0[15]
    entries_barrier_12_io_x_sx <= special_entry_data_0[13]
    entries_barrier_12_io_x_px <= special_entry_data_0[7]
  end
end
