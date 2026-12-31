# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/NBDTLB.sv:64 (fixed configuration)
class Nbdtlb < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NBDTLB"
  end

  input :clock
  input :reset
  input :io_req_0_valid
  input :io_req_0_bits_vaddr, width: 40
  input :io_req_0_bits_passthrough
  input :io_req_0_bits_size, width: 2
  input :io_req_0_bits_cmd, width: 5
  output :io_miss_rdy
  output :io_resp_0_miss
  output :io_resp_0_paddr, width: 32
  output :io_resp_0_pf_ld
  output :io_resp_0_pf_st
  output :io_resp_0_ae_ld
  output :io_resp_0_ae_st
  output :io_resp_0_ma_ld
  output :io_resp_0_ma_st
  output :io_resp_0_cacheable
  input :io_sfence_valid
  input :io_sfence_bits_rs1
  input :io_sfence_bits_rs2
  input :io_sfence_bits_addr, width: 39
  input :io_ptw_req_ready
  output :io_ptw_req_valid
  output :io_ptw_req_bits_valid
  output :io_ptw_req_bits_bits_addr, width: 27
  input :io_ptw_resp_valid
  input :io_ptw_resp_bits_ae_final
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
  input :io_ptw_status_dprv, width: 2
  input :io_ptw_status_mxr
  input :io_ptw_status_sum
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
  input :io_kill

  wire :_normal_entries_barrier_5_io_y_pw
  wire :_normal_entries_barrier_5_io_y_pr
  wire :_normal_entries_barrier_5_io_y_pal
  wire :_normal_entries_barrier_5_io_y_paa
  wire :_normal_entries_barrier_5_io_y_eff
  wire :_normal_entries_barrier_5_io_y_c
  wire :_normal_entries_barrier_4_io_y_pw
  wire :_normal_entries_barrier_4_io_y_pr
  wire :_normal_entries_barrier_4_io_y_pal
  wire :_normal_entries_barrier_4_io_y_paa
  wire :_normal_entries_barrier_4_io_y_eff
  wire :_normal_entries_barrier_4_io_y_c
  wire :_normal_entries_barrier_3_io_y_pw
  wire :_normal_entries_barrier_3_io_y_pr
  wire :_normal_entries_barrier_3_io_y_pal
  wire :_normal_entries_barrier_3_io_y_paa
  wire :_normal_entries_barrier_3_io_y_eff
  wire :_normal_entries_barrier_3_io_y_c
  wire :_normal_entries_barrier_2_io_y_pw
  wire :_normal_entries_barrier_2_io_y_pr
  wire :_normal_entries_barrier_2_io_y_pal
  wire :_normal_entries_barrier_2_io_y_paa
  wire :_normal_entries_barrier_2_io_y_eff
  wire :_normal_entries_barrier_2_io_y_c
  wire :_normal_entries_barrier_1_io_y_pw
  wire :_normal_entries_barrier_1_io_y_pr
  wire :_normal_entries_barrier_1_io_y_pal
  wire :_normal_entries_barrier_1_io_y_paa
  wire :_normal_entries_barrier_1_io_y_eff
  wire :_normal_entries_barrier_1_io_y_c
  wire :_normal_entries_barrier_io_y_pw
  wire :_normal_entries_barrier_io_y_pr
  wire :_normal_entries_barrier_io_y_pal
  wire :_normal_entries_barrier_io_y_paa
  wire :_normal_entries_barrier_io_y_eff
  wire :_normal_entries_barrier_io_y_c
  wire :_entries_barrier_6_io_y_u
  wire :_entries_barrier_6_io_y_ae
  wire :_entries_barrier_6_io_y_sw
  wire :_entries_barrier_6_io_y_sx
  wire :_entries_barrier_6_io_y_sr
  wire :_entries_barrier_5_io_y_u
  wire :_entries_barrier_5_io_y_ae
  wire :_entries_barrier_5_io_y_sw
  wire :_entries_barrier_5_io_y_sx
  wire :_entries_barrier_5_io_y_sr
  wire :_entries_barrier_4_io_y_u
  wire :_entries_barrier_4_io_y_ae
  wire :_entries_barrier_4_io_y_sw
  wire :_entries_barrier_4_io_y_sx
  wire :_entries_barrier_4_io_y_sr
  wire :_entries_barrier_3_io_y_u
  wire :_entries_barrier_3_io_y_ae
  wire :_entries_barrier_3_io_y_sw
  wire :_entries_barrier_3_io_y_sx
  wire :_entries_barrier_3_io_y_sr
  wire :_entries_barrier_2_io_y_u
  wire :_entries_barrier_2_io_y_ae
  wire :_entries_barrier_2_io_y_sw
  wire :_entries_barrier_2_io_y_sx
  wire :_entries_barrier_2_io_y_sr
  wire :_entries_barrier_1_io_y_u
  wire :_entries_barrier_1_io_y_ae
  wire :_entries_barrier_1_io_y_sw
  wire :_entries_barrier_1_io_y_sx
  wire :_entries_barrier_1_io_y_sr
  wire :_entries_barrier_io_y_u
  wire :_entries_barrier_io_y_ae
  wire :_entries_barrier_io_y_sw
  wire :_entries_barrier_io_y_sx
  wire :_entries_barrier_io_y_sr
  wire :_ppn_data_barrier_6_io_y_ppn, width: 20
  wire :_ppn_data_barrier_5_io_y_ppn, width: 20
  wire :_ppn_data_barrier_4_io_y_ppn, width: 20
  wire :_ppn_data_barrier_3_io_y_ppn, width: 20
  wire :_ppn_data_barrier_2_io_y_ppn, width: 20
  wire :_ppn_data_barrier_1_io_y_ppn, width: 20
  wire :_ppn_data_barrier_io_y_ppn, width: 20
  wire :_pmp_0_io_r
  wire :_pmp_0_io_w
  wire :_pmp_0_io_x
  wire :_mpu_ppn_data_barrier_io_y_ppn, width: 20
  wire :sectored_entries_0_tag, width: 27
  wire :sectored_entries_0_data_0, width: 34
  wire :sectored_entries_0_data_1, width: 34
  wire :sectored_entries_0_data_2, width: 34
  wire :sectored_entries_0_data_3, width: 34
  wire :sectored_entries_0_valid_0
  wire :sectored_entries_0_valid_1
  wire :sectored_entries_0_valid_2
  wire :sectored_entries_0_valid_3
  wire :sectored_entries_1_tag, width: 27
  wire :sectored_entries_1_data_0, width: 34
  wire :sectored_entries_1_data_1, width: 34
  wire :sectored_entries_1_data_2, width: 34
  wire :sectored_entries_1_data_3, width: 34
  wire :sectored_entries_1_valid_0
  wire :sectored_entries_1_valid_1
  wire :sectored_entries_1_valid_2
  wire :sectored_entries_1_valid_3
  wire :superpage_entries_0_level, width: 2
  wire :superpage_entries_0_tag, width: 27
  wire :superpage_entries_0_data_0, width: 34
  wire :superpage_entries_0_valid_0
  wire :superpage_entries_1_level, width: 2
  wire :superpage_entries_1_tag, width: 27
  wire :superpage_entries_1_data_0, width: 34
  wire :superpage_entries_1_valid_0
  wire :superpage_entries_2_level, width: 2
  wire :superpage_entries_2_tag, width: 27
  wire :superpage_entries_2_data_0, width: 34
  wire :superpage_entries_2_valid_0
  wire :superpage_entries_3_level, width: 2
  wire :superpage_entries_3_tag, width: 27
  wire :superpage_entries_3_data_0, width: 34
  wire :superpage_entries_3_valid_0
  wire :special_entry_level, width: 2
  wire :special_entry_tag, width: 27
  wire :special_entry_data_0, width: 34
  wire :special_entry_valid_0
  wire :state, width: 2
  wire :r_refill_tag, width: 27
  wire :r_superpage_repl_addr, width: 2
  wire :r_sectored_repl_addr
  wire :r_sectored_hit_addr
  wire :r_sectored_hit
  wire :vm_enabled_0
  wire :io_ptw_req_valid_0
  wire :ignore_13
  wire :mpu_ppn_0, width: 28
  wire :mpu_priv_0, width: 3
  wire :_GEN, width: 9
  wire :_GEN_0, width: 10
  wire :_GEN_1, width: 14
  wire :_GEN_2, width: 12
  wire :_GEN_3, width: 4
  wire :legal_address_0
  wire :newEntry_c
  wire :deny_access_to_debug_0
  wire :newEntry_pr
  wire :_GEN_4, width: 5
  wire :_GEN_5, width: 6
  wire :_GEN_6, width: 7
  wire :_GEN_7, width: 3
  wire :_GEN_8, width: 6
  wire :_GEN_9, width: 4
  wire :_GEN_10, width: 7
  wire :_GEN_11, width: 2
  wire :newEntry_pw
  wire :newEntry_pal
  wire :newEntry_paa
  wire :newEntry_eff
  wire :_hitsVec_T, width: 25
  wire :_hitsVec_T_5, width: 25
  wire :ignore_1
  wire :ignore_4
  wire :ignore_7
  wire :ignore_10
  wire :_GEN_12, width: 4
  wire :hitsVec_0_0
  wire :_GEN_13, width: 4
  wire :hitsVec_0_1
  wire :hitsVec_0_2
  wire :hitsVec_0_3
  wire :hitsVec_0_4
  wire :hitsVec_0_5
  wire :hitsVec_0_6
  wire :hits_0, width: 8
  wire :_GEN_14, width: 136
  wire :_ppn_data_WIRE_1, width: 34
  wire :_GEN_15, width: 136
  wire :_ppn_data_WIRE_3, width: 34
  wire :priv_rw_ok_0, width: 7
  wire :_r_array_T_4, width: 7
  wire :_w_array_T_1, width: 7
  wire :_px_array_T_3, width: 8
  wire :eff_array_0, width: 8
  wire :lrscAllowed_0, width: 8
  wire :_GEN_16, width: 4
  wire :bad_va_0
  wire :_cmd_read_T_2
  wire :_cmd_write_T_3
  wire :_cmd_write_T_5
  wire :_cmd_write_T_6
  wire :_cmd_write_T_7
  wire :_cmd_write_T_8
  wire :_cmd_write_T_12
  wire :_cmd_write_T_13
  wire :_cmd_write_T_14
  wire :_cmd_write_T_15
  wire :_cmd_write_T_16
  wire :cmd_read_0
  wire :cmd_write_0
  wire :ae_array_0, width: 8
  wire :ae_valid_array_0, width: 8
  wire :tlb_miss_0
  wire :state_reg
  wire :state_reg_1, width: 3
  wire :multipleHits_rightOne_1
  wire :multipleHits_leftOne_4
  wire :multipleHits_rightOne_4
  wire :multipleHits_0
  wire :io_miss_rdy_0
  wire :_GEN_17, width: 7
  wire :_r_superpage_repl_addr_T_5, width: 3
  wire :superpage_hits_0_1
  wire :superpage_hits_0_2
  wire :superpage_hits_0_3
  wire :_GEN_18
  wire :hi_1, width: 2
  wire :_state_reg_T_7
  wire :newEntry_px
  wire :_r_sectored_repl_addr_valids_T
  wire :sector_hits_0_0
  wire :_r_sectored_repl_addr_valids_T_3
  wire :sector_hits_0_1
  wire :newEntry_sr
  wire :newEntry_sw
  wire :newEntry_sx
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
  wire :waddr
  wire :_GEN_29
  wire :_GEN_30
  wire :_GEN_31
  wire :_GEN_32
  wire :_GEN_33
  wire :_GEN_34
  wire :_GEN_35
  wire :_GEN_36
  wire :_GEN_37
  wire :_sectored_entries_0_data_T, width: 34
  wire :_GEN_38
  wire :_GEN_39
  wire :_GEN_40
  wire :_GEN_41
  wire :_GEN_42
  wire :_GEN_43
  wire :_GEN_44
  wire :_GEN_45
  wire :_sectored_entries_1_data_T, width: 34
  wire :_GEN_46
  wire :_GEN_47
  wire :_GEN_48
  wire :_GEN_49
  wire :_GEN_50
  wire :_GEN_51
  wire :_GEN_52
  wire :_GEN_53
  wire :_GEN_54
  wire :_GEN_55
  wire :_GEN_56
  wire :_GEN_57
  wire :_GEN_58
  wire :_GEN_59
  wire :_GEN_60
  wire :_GEN_61
  wire :_GEN_62
  wire :_r_sectored_repl_addr_valids_T_2
  wire :mpu_ppn_data_barrier_io_x_ppn, width: 20
  wire :mpu_ppn_data_barrier_io_x_u
  wire :mpu_ppn_data_barrier_io_x_ae
  wire :mpu_ppn_data_barrier_io_x_sw
  wire :mpu_ppn_data_barrier_io_x_sx
  wire :mpu_ppn_data_barrier_io_x_sr
  wire :mpu_ppn_data_barrier_io_x_pw
  wire :mpu_ppn_data_barrier_io_x_pr
  wire :mpu_ppn_data_barrier_io_x_pal
  wire :mpu_ppn_data_barrier_io_x_paa
  wire :mpu_ppn_data_barrier_io_x_eff
  wire :mpu_ppn_data_barrier_io_x_c
  wire :pmp_0_io_prv, width: 2
  wire :pmp_0_io_addr, width: 32
  wire :ppn_data_barrier_io_x_ppn, width: 20
  wire :ppn_data_barrier_io_x_u
  wire :ppn_data_barrier_io_x_ae
  wire :ppn_data_barrier_io_x_sw
  wire :ppn_data_barrier_io_x_sx
  wire :ppn_data_barrier_io_x_sr
  wire :ppn_data_barrier_io_x_pw
  wire :ppn_data_barrier_io_x_pr
  wire :ppn_data_barrier_io_x_pal
  wire :ppn_data_barrier_io_x_paa
  wire :ppn_data_barrier_io_x_eff
  wire :ppn_data_barrier_io_x_c
  wire :ppn_data_barrier_1_io_x_ppn, width: 20
  wire :ppn_data_barrier_1_io_x_u
  wire :ppn_data_barrier_1_io_x_ae
  wire :ppn_data_barrier_1_io_x_sw
  wire :ppn_data_barrier_1_io_x_sx
  wire :ppn_data_barrier_1_io_x_sr
  wire :ppn_data_barrier_1_io_x_pw
  wire :ppn_data_barrier_1_io_x_pr
  wire :ppn_data_barrier_1_io_x_pal
  wire :ppn_data_barrier_1_io_x_paa
  wire :ppn_data_barrier_1_io_x_eff
  wire :ppn_data_barrier_1_io_x_c
  wire :ppn_data_barrier_2_io_x_ppn, width: 20
  wire :ppn_data_barrier_2_io_x_u
  wire :ppn_data_barrier_2_io_x_ae
  wire :ppn_data_barrier_2_io_x_sw
  wire :ppn_data_barrier_2_io_x_sx
  wire :ppn_data_barrier_2_io_x_sr
  wire :ppn_data_barrier_2_io_x_pw
  wire :ppn_data_barrier_2_io_x_pr
  wire :ppn_data_barrier_2_io_x_pal
  wire :ppn_data_barrier_2_io_x_paa
  wire :ppn_data_barrier_2_io_x_eff
  wire :ppn_data_barrier_2_io_x_c
  wire :ppn_data_barrier_3_io_x_ppn, width: 20
  wire :ppn_data_barrier_3_io_x_u
  wire :ppn_data_barrier_3_io_x_ae
  wire :ppn_data_barrier_3_io_x_sw
  wire :ppn_data_barrier_3_io_x_sx
  wire :ppn_data_barrier_3_io_x_sr
  wire :ppn_data_barrier_3_io_x_pw
  wire :ppn_data_barrier_3_io_x_pr
  wire :ppn_data_barrier_3_io_x_pal
  wire :ppn_data_barrier_3_io_x_paa
  wire :ppn_data_barrier_3_io_x_eff
  wire :ppn_data_barrier_3_io_x_c
  wire :ppn_data_barrier_4_io_x_ppn, width: 20
  wire :ppn_data_barrier_4_io_x_u
  wire :ppn_data_barrier_4_io_x_ae
  wire :ppn_data_barrier_4_io_x_sw
  wire :ppn_data_barrier_4_io_x_sx
  wire :ppn_data_barrier_4_io_x_sr
  wire :ppn_data_barrier_4_io_x_pw
  wire :ppn_data_barrier_4_io_x_pr
  wire :ppn_data_barrier_4_io_x_pal
  wire :ppn_data_barrier_4_io_x_paa
  wire :ppn_data_barrier_4_io_x_eff
  wire :ppn_data_barrier_4_io_x_c
  wire :ppn_data_barrier_5_io_x_ppn, width: 20
  wire :ppn_data_barrier_5_io_x_u
  wire :ppn_data_barrier_5_io_x_ae
  wire :ppn_data_barrier_5_io_x_sw
  wire :ppn_data_barrier_5_io_x_sx
  wire :ppn_data_barrier_5_io_x_sr
  wire :ppn_data_barrier_5_io_x_pw
  wire :ppn_data_barrier_5_io_x_pr
  wire :ppn_data_barrier_5_io_x_pal
  wire :ppn_data_barrier_5_io_x_paa
  wire :ppn_data_barrier_5_io_x_eff
  wire :ppn_data_barrier_5_io_x_c
  wire :ppn_data_barrier_6_io_x_ppn, width: 20
  wire :ppn_data_barrier_6_io_x_u
  wire :ppn_data_barrier_6_io_x_ae
  wire :ppn_data_barrier_6_io_x_sw
  wire :ppn_data_barrier_6_io_x_sx
  wire :ppn_data_barrier_6_io_x_sr
  wire :ppn_data_barrier_6_io_x_pw
  wire :ppn_data_barrier_6_io_x_pr
  wire :ppn_data_barrier_6_io_x_pal
  wire :ppn_data_barrier_6_io_x_paa
  wire :ppn_data_barrier_6_io_x_eff
  wire :ppn_data_barrier_6_io_x_c
  wire :entries_barrier_io_x_ppn, width: 20
  wire :entries_barrier_io_x_u
  wire :entries_barrier_io_x_ae
  wire :entries_barrier_io_x_sw
  wire :entries_barrier_io_x_sx
  wire :entries_barrier_io_x_sr
  wire :entries_barrier_io_x_pw
  wire :entries_barrier_io_x_pr
  wire :entries_barrier_io_x_pal
  wire :entries_barrier_io_x_paa
  wire :entries_barrier_io_x_eff
  wire :entries_barrier_io_x_c
  wire :entries_barrier_1_io_x_ppn, width: 20
  wire :entries_barrier_1_io_x_u
  wire :entries_barrier_1_io_x_ae
  wire :entries_barrier_1_io_x_sw
  wire :entries_barrier_1_io_x_sx
  wire :entries_barrier_1_io_x_sr
  wire :entries_barrier_1_io_x_pw
  wire :entries_barrier_1_io_x_pr
  wire :entries_barrier_1_io_x_pal
  wire :entries_barrier_1_io_x_paa
  wire :entries_barrier_1_io_x_eff
  wire :entries_barrier_1_io_x_c
  wire :entries_barrier_2_io_x_ppn, width: 20
  wire :entries_barrier_2_io_x_u
  wire :entries_barrier_2_io_x_ae
  wire :entries_barrier_2_io_x_sw
  wire :entries_barrier_2_io_x_sx
  wire :entries_barrier_2_io_x_sr
  wire :entries_barrier_2_io_x_pw
  wire :entries_barrier_2_io_x_pr
  wire :entries_barrier_2_io_x_pal
  wire :entries_barrier_2_io_x_paa
  wire :entries_barrier_2_io_x_eff
  wire :entries_barrier_2_io_x_c
  wire :entries_barrier_3_io_x_ppn, width: 20
  wire :entries_barrier_3_io_x_u
  wire :entries_barrier_3_io_x_ae
  wire :entries_barrier_3_io_x_sw
  wire :entries_barrier_3_io_x_sx
  wire :entries_barrier_3_io_x_sr
  wire :entries_barrier_3_io_x_pw
  wire :entries_barrier_3_io_x_pr
  wire :entries_barrier_3_io_x_pal
  wire :entries_barrier_3_io_x_paa
  wire :entries_barrier_3_io_x_eff
  wire :entries_barrier_3_io_x_c
  wire :entries_barrier_4_io_x_ppn, width: 20
  wire :entries_barrier_4_io_x_u
  wire :entries_barrier_4_io_x_ae
  wire :entries_barrier_4_io_x_sw
  wire :entries_barrier_4_io_x_sx
  wire :entries_barrier_4_io_x_sr
  wire :entries_barrier_4_io_x_pw
  wire :entries_barrier_4_io_x_pr
  wire :entries_barrier_4_io_x_pal
  wire :entries_barrier_4_io_x_paa
  wire :entries_barrier_4_io_x_eff
  wire :entries_barrier_4_io_x_c
  wire :entries_barrier_5_io_x_ppn, width: 20
  wire :entries_barrier_5_io_x_u
  wire :entries_barrier_5_io_x_ae
  wire :entries_barrier_5_io_x_sw
  wire :entries_barrier_5_io_x_sx
  wire :entries_barrier_5_io_x_sr
  wire :entries_barrier_5_io_x_pw
  wire :entries_barrier_5_io_x_pr
  wire :entries_barrier_5_io_x_pal
  wire :entries_barrier_5_io_x_paa
  wire :entries_barrier_5_io_x_eff
  wire :entries_barrier_5_io_x_c
  wire :entries_barrier_6_io_x_ppn, width: 20
  wire :entries_barrier_6_io_x_u
  wire :entries_barrier_6_io_x_ae
  wire :entries_barrier_6_io_x_sw
  wire :entries_barrier_6_io_x_sx
  wire :entries_barrier_6_io_x_sr
  wire :entries_barrier_6_io_x_pw
  wire :entries_barrier_6_io_x_pr
  wire :entries_barrier_6_io_x_pal
  wire :entries_barrier_6_io_x_paa
  wire :entries_barrier_6_io_x_eff
  wire :entries_barrier_6_io_x_c
  wire :normal_entries_barrier_io_x_ppn, width: 20
  wire :normal_entries_barrier_io_x_u
  wire :normal_entries_barrier_io_x_ae
  wire :normal_entries_barrier_io_x_sw
  wire :normal_entries_barrier_io_x_sx
  wire :normal_entries_barrier_io_x_sr
  wire :normal_entries_barrier_io_x_pw
  wire :normal_entries_barrier_io_x_pr
  wire :normal_entries_barrier_io_x_pal
  wire :normal_entries_barrier_io_x_paa
  wire :normal_entries_barrier_io_x_eff
  wire :normal_entries_barrier_io_x_c
  wire :normal_entries_barrier_1_io_x_ppn, width: 20
  wire :normal_entries_barrier_1_io_x_u
  wire :normal_entries_barrier_1_io_x_ae
  wire :normal_entries_barrier_1_io_x_sw
  wire :normal_entries_barrier_1_io_x_sx
  wire :normal_entries_barrier_1_io_x_sr
  wire :normal_entries_barrier_1_io_x_pw
  wire :normal_entries_barrier_1_io_x_pr
  wire :normal_entries_barrier_1_io_x_pal
  wire :normal_entries_barrier_1_io_x_paa
  wire :normal_entries_barrier_1_io_x_eff
  wire :normal_entries_barrier_1_io_x_c
  wire :normal_entries_barrier_2_io_x_ppn, width: 20
  wire :normal_entries_barrier_2_io_x_u
  wire :normal_entries_barrier_2_io_x_ae
  wire :normal_entries_barrier_2_io_x_sw
  wire :normal_entries_barrier_2_io_x_sx
  wire :normal_entries_barrier_2_io_x_sr
  wire :normal_entries_barrier_2_io_x_pw
  wire :normal_entries_barrier_2_io_x_pr
  wire :normal_entries_barrier_2_io_x_pal
  wire :normal_entries_barrier_2_io_x_paa
  wire :normal_entries_barrier_2_io_x_eff
  wire :normal_entries_barrier_2_io_x_c
  wire :normal_entries_barrier_3_io_x_ppn, width: 20
  wire :normal_entries_barrier_3_io_x_u
  wire :normal_entries_barrier_3_io_x_ae
  wire :normal_entries_barrier_3_io_x_sw
  wire :normal_entries_barrier_3_io_x_sx
  wire :normal_entries_barrier_3_io_x_sr
  wire :normal_entries_barrier_3_io_x_pw
  wire :normal_entries_barrier_3_io_x_pr
  wire :normal_entries_barrier_3_io_x_pal
  wire :normal_entries_barrier_3_io_x_paa
  wire :normal_entries_barrier_3_io_x_eff
  wire :normal_entries_barrier_3_io_x_c
  wire :normal_entries_barrier_4_io_x_ppn, width: 20
  wire :normal_entries_barrier_4_io_x_u
  wire :normal_entries_barrier_4_io_x_ae
  wire :normal_entries_barrier_4_io_x_sw
  wire :normal_entries_barrier_4_io_x_sx
  wire :normal_entries_barrier_4_io_x_sr
  wire :normal_entries_barrier_4_io_x_pw
  wire :normal_entries_barrier_4_io_x_pr
  wire :normal_entries_barrier_4_io_x_pal
  wire :normal_entries_barrier_4_io_x_paa
  wire :normal_entries_barrier_4_io_x_eff
  wire :normal_entries_barrier_4_io_x_c
  wire :normal_entries_barrier_5_io_x_ppn, width: 20
  wire :normal_entries_barrier_5_io_x_u
  wire :normal_entries_barrier_5_io_x_ae
  wire :normal_entries_barrier_5_io_x_sw
  wire :normal_entries_barrier_5_io_x_sx
  wire :normal_entries_barrier_5_io_x_sr
  wire :normal_entries_barrier_5_io_x_pw
  wire :normal_entries_barrier_5_io_x_pr
  wire :normal_entries_barrier_5_io_x_pal
  wire :normal_entries_barrier_5_io_x_paa
  wire :normal_entries_barrier_5_io_x_eff
  wire :normal_entries_barrier_5_io_x_c

  instance :mpu_ppn_data_barrier, OptimizationBarrierEntryData
  port :mpu_ppn_data_barrier_io_x_ppn => [:mpu_ppn_data_barrier, :io_x_ppn]
  port :mpu_ppn_data_barrier_io_x_u => [:mpu_ppn_data_barrier, :io_x_u]
  port :mpu_ppn_data_barrier_io_x_ae => [:mpu_ppn_data_barrier, :io_x_ae]
  port :mpu_ppn_data_barrier_io_x_sw => [:mpu_ppn_data_barrier, :io_x_sw]
  port :mpu_ppn_data_barrier_io_x_sx => [:mpu_ppn_data_barrier, :io_x_sx]
  port :mpu_ppn_data_barrier_io_x_sr => [:mpu_ppn_data_barrier, :io_x_sr]
  port :mpu_ppn_data_barrier_io_x_pw => [:mpu_ppn_data_barrier, :io_x_pw]
  port :mpu_ppn_data_barrier_io_x_pr => [:mpu_ppn_data_barrier, :io_x_pr]
  port :mpu_ppn_data_barrier_io_x_pal => [:mpu_ppn_data_barrier, :io_x_pal]
  port :mpu_ppn_data_barrier_io_x_paa => [:mpu_ppn_data_barrier, :io_x_paa]
  port :mpu_ppn_data_barrier_io_x_eff => [:mpu_ppn_data_barrier, :io_x_eff]
  port :mpu_ppn_data_barrier_io_x_c => [:mpu_ppn_data_barrier, :io_x_c]
  port [:mpu_ppn_data_barrier, :io_y_ppn] => :_mpu_ppn_data_barrier_io_y_ppn

  instance :pmp_0, PmpCheckerS3
  port :pmp_0_io_prv => [:pmp_0, :io_prv]
  port :io_ptw_pmp_0_cfg_l => [:pmp_0, :io_pmp_0_cfg_l]
  port :io_ptw_pmp_0_cfg_a => [:pmp_0, :io_pmp_0_cfg_a]
  port :io_ptw_pmp_0_cfg_x => [:pmp_0, :io_pmp_0_cfg_x]
  port :io_ptw_pmp_0_cfg_w => [:pmp_0, :io_pmp_0_cfg_w]
  port :io_ptw_pmp_0_cfg_r => [:pmp_0, :io_pmp_0_cfg_r]
  port :io_ptw_pmp_0_addr => [:pmp_0, :io_pmp_0_addr]
  port :io_ptw_pmp_0_mask => [:pmp_0, :io_pmp_0_mask]
  port :io_ptw_pmp_1_cfg_l => [:pmp_0, :io_pmp_1_cfg_l]
  port :io_ptw_pmp_1_cfg_a => [:pmp_0, :io_pmp_1_cfg_a]
  port :io_ptw_pmp_1_cfg_x => [:pmp_0, :io_pmp_1_cfg_x]
  port :io_ptw_pmp_1_cfg_w => [:pmp_0, :io_pmp_1_cfg_w]
  port :io_ptw_pmp_1_cfg_r => [:pmp_0, :io_pmp_1_cfg_r]
  port :io_ptw_pmp_1_addr => [:pmp_0, :io_pmp_1_addr]
  port :io_ptw_pmp_1_mask => [:pmp_0, :io_pmp_1_mask]
  port :io_ptw_pmp_2_cfg_l => [:pmp_0, :io_pmp_2_cfg_l]
  port :io_ptw_pmp_2_cfg_a => [:pmp_0, :io_pmp_2_cfg_a]
  port :io_ptw_pmp_2_cfg_x => [:pmp_0, :io_pmp_2_cfg_x]
  port :io_ptw_pmp_2_cfg_w => [:pmp_0, :io_pmp_2_cfg_w]
  port :io_ptw_pmp_2_cfg_r => [:pmp_0, :io_pmp_2_cfg_r]
  port :io_ptw_pmp_2_addr => [:pmp_0, :io_pmp_2_addr]
  port :io_ptw_pmp_2_mask => [:pmp_0, :io_pmp_2_mask]
  port :io_ptw_pmp_3_cfg_l => [:pmp_0, :io_pmp_3_cfg_l]
  port :io_ptw_pmp_3_cfg_a => [:pmp_0, :io_pmp_3_cfg_a]
  port :io_ptw_pmp_3_cfg_x => [:pmp_0, :io_pmp_3_cfg_x]
  port :io_ptw_pmp_3_cfg_w => [:pmp_0, :io_pmp_3_cfg_w]
  port :io_ptw_pmp_3_cfg_r => [:pmp_0, :io_pmp_3_cfg_r]
  port :io_ptw_pmp_3_addr => [:pmp_0, :io_pmp_3_addr]
  port :io_ptw_pmp_3_mask => [:pmp_0, :io_pmp_3_mask]
  port :io_ptw_pmp_4_cfg_l => [:pmp_0, :io_pmp_4_cfg_l]
  port :io_ptw_pmp_4_cfg_a => [:pmp_0, :io_pmp_4_cfg_a]
  port :io_ptw_pmp_4_cfg_x => [:pmp_0, :io_pmp_4_cfg_x]
  port :io_ptw_pmp_4_cfg_w => [:pmp_0, :io_pmp_4_cfg_w]
  port :io_ptw_pmp_4_cfg_r => [:pmp_0, :io_pmp_4_cfg_r]
  port :io_ptw_pmp_4_addr => [:pmp_0, :io_pmp_4_addr]
  port :io_ptw_pmp_4_mask => [:pmp_0, :io_pmp_4_mask]
  port :io_ptw_pmp_5_cfg_l => [:pmp_0, :io_pmp_5_cfg_l]
  port :io_ptw_pmp_5_cfg_a => [:pmp_0, :io_pmp_5_cfg_a]
  port :io_ptw_pmp_5_cfg_x => [:pmp_0, :io_pmp_5_cfg_x]
  port :io_ptw_pmp_5_cfg_w => [:pmp_0, :io_pmp_5_cfg_w]
  port :io_ptw_pmp_5_cfg_r => [:pmp_0, :io_pmp_5_cfg_r]
  port :io_ptw_pmp_5_addr => [:pmp_0, :io_pmp_5_addr]
  port :io_ptw_pmp_5_mask => [:pmp_0, :io_pmp_5_mask]
  port :io_ptw_pmp_6_cfg_l => [:pmp_0, :io_pmp_6_cfg_l]
  port :io_ptw_pmp_6_cfg_a => [:pmp_0, :io_pmp_6_cfg_a]
  port :io_ptw_pmp_6_cfg_x => [:pmp_0, :io_pmp_6_cfg_x]
  port :io_ptw_pmp_6_cfg_w => [:pmp_0, :io_pmp_6_cfg_w]
  port :io_ptw_pmp_6_cfg_r => [:pmp_0, :io_pmp_6_cfg_r]
  port :io_ptw_pmp_6_addr => [:pmp_0, :io_pmp_6_addr]
  port :io_ptw_pmp_6_mask => [:pmp_0, :io_pmp_6_mask]
  port :io_ptw_pmp_7_cfg_l => [:pmp_0, :io_pmp_7_cfg_l]
  port :io_ptw_pmp_7_cfg_a => [:pmp_0, :io_pmp_7_cfg_a]
  port :io_ptw_pmp_7_cfg_x => [:pmp_0, :io_pmp_7_cfg_x]
  port :io_ptw_pmp_7_cfg_w => [:pmp_0, :io_pmp_7_cfg_w]
  port :io_ptw_pmp_7_cfg_r => [:pmp_0, :io_pmp_7_cfg_r]
  port :io_ptw_pmp_7_addr => [:pmp_0, :io_pmp_7_addr]
  port :io_ptw_pmp_7_mask => [:pmp_0, :io_pmp_7_mask]
  port :pmp_0_io_addr => [:pmp_0, :io_addr]
  port :io_req_0_bits_size => [:pmp_0, :io_size]
  port [:pmp_0, :io_r] => :_pmp_0_io_r
  port [:pmp_0, :io_w] => :_pmp_0_io_w
  port [:pmp_0, :io_x] => :_pmp_0_io_x

  instance :ppn_data_barrier, OptimizationBarrierEntryData
  port :ppn_data_barrier_io_x_ppn => [:ppn_data_barrier, :io_x_ppn]
  port :ppn_data_barrier_io_x_u => [:ppn_data_barrier, :io_x_u]
  port :ppn_data_barrier_io_x_ae => [:ppn_data_barrier, :io_x_ae]
  port :ppn_data_barrier_io_x_sw => [:ppn_data_barrier, :io_x_sw]
  port :ppn_data_barrier_io_x_sx => [:ppn_data_barrier, :io_x_sx]
  port :ppn_data_barrier_io_x_sr => [:ppn_data_barrier, :io_x_sr]
  port :ppn_data_barrier_io_x_pw => [:ppn_data_barrier, :io_x_pw]
  port :ppn_data_barrier_io_x_pr => [:ppn_data_barrier, :io_x_pr]
  port :ppn_data_barrier_io_x_pal => [:ppn_data_barrier, :io_x_pal]
  port :ppn_data_barrier_io_x_paa => [:ppn_data_barrier, :io_x_paa]
  port :ppn_data_barrier_io_x_eff => [:ppn_data_barrier, :io_x_eff]
  port :ppn_data_barrier_io_x_c => [:ppn_data_barrier, :io_x_c]
  port [:ppn_data_barrier, :io_y_ppn] => :_ppn_data_barrier_io_y_ppn

  instance :ppn_data_barrier_1, OptimizationBarrierEntryData
  port :ppn_data_barrier_1_io_x_ppn => [:ppn_data_barrier_1, :io_x_ppn]
  port :ppn_data_barrier_1_io_x_u => [:ppn_data_barrier_1, :io_x_u]
  port :ppn_data_barrier_1_io_x_ae => [:ppn_data_barrier_1, :io_x_ae]
  port :ppn_data_barrier_1_io_x_sw => [:ppn_data_barrier_1, :io_x_sw]
  port :ppn_data_barrier_1_io_x_sx => [:ppn_data_barrier_1, :io_x_sx]
  port :ppn_data_barrier_1_io_x_sr => [:ppn_data_barrier_1, :io_x_sr]
  port :ppn_data_barrier_1_io_x_pw => [:ppn_data_barrier_1, :io_x_pw]
  port :ppn_data_barrier_1_io_x_pr => [:ppn_data_barrier_1, :io_x_pr]
  port :ppn_data_barrier_1_io_x_pal => [:ppn_data_barrier_1, :io_x_pal]
  port :ppn_data_barrier_1_io_x_paa => [:ppn_data_barrier_1, :io_x_paa]
  port :ppn_data_barrier_1_io_x_eff => [:ppn_data_barrier_1, :io_x_eff]
  port :ppn_data_barrier_1_io_x_c => [:ppn_data_barrier_1, :io_x_c]
  port [:ppn_data_barrier_1, :io_y_ppn] => :_ppn_data_barrier_1_io_y_ppn

  instance :ppn_data_barrier_2, OptimizationBarrierEntryData
  port :ppn_data_barrier_2_io_x_ppn => [:ppn_data_barrier_2, :io_x_ppn]
  port :ppn_data_barrier_2_io_x_u => [:ppn_data_barrier_2, :io_x_u]
  port :ppn_data_barrier_2_io_x_ae => [:ppn_data_barrier_2, :io_x_ae]
  port :ppn_data_barrier_2_io_x_sw => [:ppn_data_barrier_2, :io_x_sw]
  port :ppn_data_barrier_2_io_x_sx => [:ppn_data_barrier_2, :io_x_sx]
  port :ppn_data_barrier_2_io_x_sr => [:ppn_data_barrier_2, :io_x_sr]
  port :ppn_data_barrier_2_io_x_pw => [:ppn_data_barrier_2, :io_x_pw]
  port :ppn_data_barrier_2_io_x_pr => [:ppn_data_barrier_2, :io_x_pr]
  port :ppn_data_barrier_2_io_x_pal => [:ppn_data_barrier_2, :io_x_pal]
  port :ppn_data_barrier_2_io_x_paa => [:ppn_data_barrier_2, :io_x_paa]
  port :ppn_data_barrier_2_io_x_eff => [:ppn_data_barrier_2, :io_x_eff]
  port :ppn_data_barrier_2_io_x_c => [:ppn_data_barrier_2, :io_x_c]
  port [:ppn_data_barrier_2, :io_y_ppn] => :_ppn_data_barrier_2_io_y_ppn

  instance :ppn_data_barrier_3, OptimizationBarrierEntryData
  port :ppn_data_barrier_3_io_x_ppn => [:ppn_data_barrier_3, :io_x_ppn]
  port :ppn_data_barrier_3_io_x_u => [:ppn_data_barrier_3, :io_x_u]
  port :ppn_data_barrier_3_io_x_ae => [:ppn_data_barrier_3, :io_x_ae]
  port :ppn_data_barrier_3_io_x_sw => [:ppn_data_barrier_3, :io_x_sw]
  port :ppn_data_barrier_3_io_x_sx => [:ppn_data_barrier_3, :io_x_sx]
  port :ppn_data_barrier_3_io_x_sr => [:ppn_data_barrier_3, :io_x_sr]
  port :ppn_data_barrier_3_io_x_pw => [:ppn_data_barrier_3, :io_x_pw]
  port :ppn_data_barrier_3_io_x_pr => [:ppn_data_barrier_3, :io_x_pr]
  port :ppn_data_barrier_3_io_x_pal => [:ppn_data_barrier_3, :io_x_pal]
  port :ppn_data_barrier_3_io_x_paa => [:ppn_data_barrier_3, :io_x_paa]
  port :ppn_data_barrier_3_io_x_eff => [:ppn_data_barrier_3, :io_x_eff]
  port :ppn_data_barrier_3_io_x_c => [:ppn_data_barrier_3, :io_x_c]
  port [:ppn_data_barrier_3, :io_y_ppn] => :_ppn_data_barrier_3_io_y_ppn

  instance :ppn_data_barrier_4, OptimizationBarrierEntryData
  port :ppn_data_barrier_4_io_x_ppn => [:ppn_data_barrier_4, :io_x_ppn]
  port :ppn_data_barrier_4_io_x_u => [:ppn_data_barrier_4, :io_x_u]
  port :ppn_data_barrier_4_io_x_ae => [:ppn_data_barrier_4, :io_x_ae]
  port :ppn_data_barrier_4_io_x_sw => [:ppn_data_barrier_4, :io_x_sw]
  port :ppn_data_barrier_4_io_x_sx => [:ppn_data_barrier_4, :io_x_sx]
  port :ppn_data_barrier_4_io_x_sr => [:ppn_data_barrier_4, :io_x_sr]
  port :ppn_data_barrier_4_io_x_pw => [:ppn_data_barrier_4, :io_x_pw]
  port :ppn_data_barrier_4_io_x_pr => [:ppn_data_barrier_4, :io_x_pr]
  port :ppn_data_barrier_4_io_x_pal => [:ppn_data_barrier_4, :io_x_pal]
  port :ppn_data_barrier_4_io_x_paa => [:ppn_data_barrier_4, :io_x_paa]
  port :ppn_data_barrier_4_io_x_eff => [:ppn_data_barrier_4, :io_x_eff]
  port :ppn_data_barrier_4_io_x_c => [:ppn_data_barrier_4, :io_x_c]
  port [:ppn_data_barrier_4, :io_y_ppn] => :_ppn_data_barrier_4_io_y_ppn

  instance :ppn_data_barrier_5, OptimizationBarrierEntryData
  port :ppn_data_barrier_5_io_x_ppn => [:ppn_data_barrier_5, :io_x_ppn]
  port :ppn_data_barrier_5_io_x_u => [:ppn_data_barrier_5, :io_x_u]
  port :ppn_data_barrier_5_io_x_ae => [:ppn_data_barrier_5, :io_x_ae]
  port :ppn_data_barrier_5_io_x_sw => [:ppn_data_barrier_5, :io_x_sw]
  port :ppn_data_barrier_5_io_x_sx => [:ppn_data_barrier_5, :io_x_sx]
  port :ppn_data_barrier_5_io_x_sr => [:ppn_data_barrier_5, :io_x_sr]
  port :ppn_data_barrier_5_io_x_pw => [:ppn_data_barrier_5, :io_x_pw]
  port :ppn_data_barrier_5_io_x_pr => [:ppn_data_barrier_5, :io_x_pr]
  port :ppn_data_barrier_5_io_x_pal => [:ppn_data_barrier_5, :io_x_pal]
  port :ppn_data_barrier_5_io_x_paa => [:ppn_data_barrier_5, :io_x_paa]
  port :ppn_data_barrier_5_io_x_eff => [:ppn_data_barrier_5, :io_x_eff]
  port :ppn_data_barrier_5_io_x_c => [:ppn_data_barrier_5, :io_x_c]
  port [:ppn_data_barrier_5, :io_y_ppn] => :_ppn_data_barrier_5_io_y_ppn

  instance :ppn_data_barrier_6, OptimizationBarrierEntryData
  port :ppn_data_barrier_6_io_x_ppn => [:ppn_data_barrier_6, :io_x_ppn]
  port :ppn_data_barrier_6_io_x_u => [:ppn_data_barrier_6, :io_x_u]
  port :ppn_data_barrier_6_io_x_ae => [:ppn_data_barrier_6, :io_x_ae]
  port :ppn_data_barrier_6_io_x_sw => [:ppn_data_barrier_6, :io_x_sw]
  port :ppn_data_barrier_6_io_x_sx => [:ppn_data_barrier_6, :io_x_sx]
  port :ppn_data_barrier_6_io_x_sr => [:ppn_data_barrier_6, :io_x_sr]
  port :ppn_data_barrier_6_io_x_pw => [:ppn_data_barrier_6, :io_x_pw]
  port :ppn_data_barrier_6_io_x_pr => [:ppn_data_barrier_6, :io_x_pr]
  port :ppn_data_barrier_6_io_x_pal => [:ppn_data_barrier_6, :io_x_pal]
  port :ppn_data_barrier_6_io_x_paa => [:ppn_data_barrier_6, :io_x_paa]
  port :ppn_data_barrier_6_io_x_eff => [:ppn_data_barrier_6, :io_x_eff]
  port :ppn_data_barrier_6_io_x_c => [:ppn_data_barrier_6, :io_x_c]
  port [:ppn_data_barrier_6, :io_y_ppn] => :_ppn_data_barrier_6_io_y_ppn

  instance :entries_barrier, OptimizationBarrierEntryData
  port :entries_barrier_io_x_ppn => [:entries_barrier, :io_x_ppn]
  port :entries_barrier_io_x_u => [:entries_barrier, :io_x_u]
  port :entries_barrier_io_x_ae => [:entries_barrier, :io_x_ae]
  port :entries_barrier_io_x_sw => [:entries_barrier, :io_x_sw]
  port :entries_barrier_io_x_sx => [:entries_barrier, :io_x_sx]
  port :entries_barrier_io_x_sr => [:entries_barrier, :io_x_sr]
  port :entries_barrier_io_x_pw => [:entries_barrier, :io_x_pw]
  port :entries_barrier_io_x_pr => [:entries_barrier, :io_x_pr]
  port :entries_barrier_io_x_pal => [:entries_barrier, :io_x_pal]
  port :entries_barrier_io_x_paa => [:entries_barrier, :io_x_paa]
  port :entries_barrier_io_x_eff => [:entries_barrier, :io_x_eff]
  port :entries_barrier_io_x_c => [:entries_barrier, :io_x_c]
  port [:entries_barrier, :io_y_u] => :_entries_barrier_io_y_u
  port [:entries_barrier, :io_y_ae] => :_entries_barrier_io_y_ae
  port [:entries_barrier, :io_y_sw] => :_entries_barrier_io_y_sw
  port [:entries_barrier, :io_y_sx] => :_entries_barrier_io_y_sx
  port [:entries_barrier, :io_y_sr] => :_entries_barrier_io_y_sr

  instance :entries_barrier_1, OptimizationBarrierEntryData
  port :entries_barrier_1_io_x_ppn => [:entries_barrier_1, :io_x_ppn]
  port :entries_barrier_1_io_x_u => [:entries_barrier_1, :io_x_u]
  port :entries_barrier_1_io_x_ae => [:entries_barrier_1, :io_x_ae]
  port :entries_barrier_1_io_x_sw => [:entries_barrier_1, :io_x_sw]
  port :entries_barrier_1_io_x_sx => [:entries_barrier_1, :io_x_sx]
  port :entries_barrier_1_io_x_sr => [:entries_barrier_1, :io_x_sr]
  port :entries_barrier_1_io_x_pw => [:entries_barrier_1, :io_x_pw]
  port :entries_barrier_1_io_x_pr => [:entries_barrier_1, :io_x_pr]
  port :entries_barrier_1_io_x_pal => [:entries_barrier_1, :io_x_pal]
  port :entries_barrier_1_io_x_paa => [:entries_barrier_1, :io_x_paa]
  port :entries_barrier_1_io_x_eff => [:entries_barrier_1, :io_x_eff]
  port :entries_barrier_1_io_x_c => [:entries_barrier_1, :io_x_c]
  port [:entries_barrier_1, :io_y_u] => :_entries_barrier_1_io_y_u
  port [:entries_barrier_1, :io_y_ae] => :_entries_barrier_1_io_y_ae
  port [:entries_barrier_1, :io_y_sw] => :_entries_barrier_1_io_y_sw
  port [:entries_barrier_1, :io_y_sx] => :_entries_barrier_1_io_y_sx
  port [:entries_barrier_1, :io_y_sr] => :_entries_barrier_1_io_y_sr

  instance :entries_barrier_2, OptimizationBarrierEntryData
  port :entries_barrier_2_io_x_ppn => [:entries_barrier_2, :io_x_ppn]
  port :entries_barrier_2_io_x_u => [:entries_barrier_2, :io_x_u]
  port :entries_barrier_2_io_x_ae => [:entries_barrier_2, :io_x_ae]
  port :entries_barrier_2_io_x_sw => [:entries_barrier_2, :io_x_sw]
  port :entries_barrier_2_io_x_sx => [:entries_barrier_2, :io_x_sx]
  port :entries_barrier_2_io_x_sr => [:entries_barrier_2, :io_x_sr]
  port :entries_barrier_2_io_x_pw => [:entries_barrier_2, :io_x_pw]
  port :entries_barrier_2_io_x_pr => [:entries_barrier_2, :io_x_pr]
  port :entries_barrier_2_io_x_pal => [:entries_barrier_2, :io_x_pal]
  port :entries_barrier_2_io_x_paa => [:entries_barrier_2, :io_x_paa]
  port :entries_barrier_2_io_x_eff => [:entries_barrier_2, :io_x_eff]
  port :entries_barrier_2_io_x_c => [:entries_barrier_2, :io_x_c]
  port [:entries_barrier_2, :io_y_u] => :_entries_barrier_2_io_y_u
  port [:entries_barrier_2, :io_y_ae] => :_entries_barrier_2_io_y_ae
  port [:entries_barrier_2, :io_y_sw] => :_entries_barrier_2_io_y_sw
  port [:entries_barrier_2, :io_y_sx] => :_entries_barrier_2_io_y_sx
  port [:entries_barrier_2, :io_y_sr] => :_entries_barrier_2_io_y_sr

  instance :entries_barrier_3, OptimizationBarrierEntryData
  port :entries_barrier_3_io_x_ppn => [:entries_barrier_3, :io_x_ppn]
  port :entries_barrier_3_io_x_u => [:entries_barrier_3, :io_x_u]
  port :entries_barrier_3_io_x_ae => [:entries_barrier_3, :io_x_ae]
  port :entries_barrier_3_io_x_sw => [:entries_barrier_3, :io_x_sw]
  port :entries_barrier_3_io_x_sx => [:entries_barrier_3, :io_x_sx]
  port :entries_barrier_3_io_x_sr => [:entries_barrier_3, :io_x_sr]
  port :entries_barrier_3_io_x_pw => [:entries_barrier_3, :io_x_pw]
  port :entries_barrier_3_io_x_pr => [:entries_barrier_3, :io_x_pr]
  port :entries_barrier_3_io_x_pal => [:entries_barrier_3, :io_x_pal]
  port :entries_barrier_3_io_x_paa => [:entries_barrier_3, :io_x_paa]
  port :entries_barrier_3_io_x_eff => [:entries_barrier_3, :io_x_eff]
  port :entries_barrier_3_io_x_c => [:entries_barrier_3, :io_x_c]
  port [:entries_barrier_3, :io_y_u] => :_entries_barrier_3_io_y_u
  port [:entries_barrier_3, :io_y_ae] => :_entries_barrier_3_io_y_ae
  port [:entries_barrier_3, :io_y_sw] => :_entries_barrier_3_io_y_sw
  port [:entries_barrier_3, :io_y_sx] => :_entries_barrier_3_io_y_sx
  port [:entries_barrier_3, :io_y_sr] => :_entries_barrier_3_io_y_sr

  instance :entries_barrier_4, OptimizationBarrierEntryData
  port :entries_barrier_4_io_x_ppn => [:entries_barrier_4, :io_x_ppn]
  port :entries_barrier_4_io_x_u => [:entries_barrier_4, :io_x_u]
  port :entries_barrier_4_io_x_ae => [:entries_barrier_4, :io_x_ae]
  port :entries_barrier_4_io_x_sw => [:entries_barrier_4, :io_x_sw]
  port :entries_barrier_4_io_x_sx => [:entries_barrier_4, :io_x_sx]
  port :entries_barrier_4_io_x_sr => [:entries_barrier_4, :io_x_sr]
  port :entries_barrier_4_io_x_pw => [:entries_barrier_4, :io_x_pw]
  port :entries_barrier_4_io_x_pr => [:entries_barrier_4, :io_x_pr]
  port :entries_barrier_4_io_x_pal => [:entries_barrier_4, :io_x_pal]
  port :entries_barrier_4_io_x_paa => [:entries_barrier_4, :io_x_paa]
  port :entries_barrier_4_io_x_eff => [:entries_barrier_4, :io_x_eff]
  port :entries_barrier_4_io_x_c => [:entries_barrier_4, :io_x_c]
  port [:entries_barrier_4, :io_y_u] => :_entries_barrier_4_io_y_u
  port [:entries_barrier_4, :io_y_ae] => :_entries_barrier_4_io_y_ae
  port [:entries_barrier_4, :io_y_sw] => :_entries_barrier_4_io_y_sw
  port [:entries_barrier_4, :io_y_sx] => :_entries_barrier_4_io_y_sx
  port [:entries_barrier_4, :io_y_sr] => :_entries_barrier_4_io_y_sr

  instance :entries_barrier_5, OptimizationBarrierEntryData
  port :entries_barrier_5_io_x_ppn => [:entries_barrier_5, :io_x_ppn]
  port :entries_barrier_5_io_x_u => [:entries_barrier_5, :io_x_u]
  port :entries_barrier_5_io_x_ae => [:entries_barrier_5, :io_x_ae]
  port :entries_barrier_5_io_x_sw => [:entries_barrier_5, :io_x_sw]
  port :entries_barrier_5_io_x_sx => [:entries_barrier_5, :io_x_sx]
  port :entries_barrier_5_io_x_sr => [:entries_barrier_5, :io_x_sr]
  port :entries_barrier_5_io_x_pw => [:entries_barrier_5, :io_x_pw]
  port :entries_barrier_5_io_x_pr => [:entries_barrier_5, :io_x_pr]
  port :entries_barrier_5_io_x_pal => [:entries_barrier_5, :io_x_pal]
  port :entries_barrier_5_io_x_paa => [:entries_barrier_5, :io_x_paa]
  port :entries_barrier_5_io_x_eff => [:entries_barrier_5, :io_x_eff]
  port :entries_barrier_5_io_x_c => [:entries_barrier_5, :io_x_c]
  port [:entries_barrier_5, :io_y_u] => :_entries_barrier_5_io_y_u
  port [:entries_barrier_5, :io_y_ae] => :_entries_barrier_5_io_y_ae
  port [:entries_barrier_5, :io_y_sw] => :_entries_barrier_5_io_y_sw
  port [:entries_barrier_5, :io_y_sx] => :_entries_barrier_5_io_y_sx
  port [:entries_barrier_5, :io_y_sr] => :_entries_barrier_5_io_y_sr

  instance :entries_barrier_6, OptimizationBarrierEntryData
  port :entries_barrier_6_io_x_ppn => [:entries_barrier_6, :io_x_ppn]
  port :entries_barrier_6_io_x_u => [:entries_barrier_6, :io_x_u]
  port :entries_barrier_6_io_x_ae => [:entries_barrier_6, :io_x_ae]
  port :entries_barrier_6_io_x_sw => [:entries_barrier_6, :io_x_sw]
  port :entries_barrier_6_io_x_sx => [:entries_barrier_6, :io_x_sx]
  port :entries_barrier_6_io_x_sr => [:entries_barrier_6, :io_x_sr]
  port :entries_barrier_6_io_x_pw => [:entries_barrier_6, :io_x_pw]
  port :entries_barrier_6_io_x_pr => [:entries_barrier_6, :io_x_pr]
  port :entries_barrier_6_io_x_pal => [:entries_barrier_6, :io_x_pal]
  port :entries_barrier_6_io_x_paa => [:entries_barrier_6, :io_x_paa]
  port :entries_barrier_6_io_x_eff => [:entries_barrier_6, :io_x_eff]
  port :entries_barrier_6_io_x_c => [:entries_barrier_6, :io_x_c]
  port [:entries_barrier_6, :io_y_u] => :_entries_barrier_6_io_y_u
  port [:entries_barrier_6, :io_y_ae] => :_entries_barrier_6_io_y_ae
  port [:entries_barrier_6, :io_y_sw] => :_entries_barrier_6_io_y_sw
  port [:entries_barrier_6, :io_y_sx] => :_entries_barrier_6_io_y_sx
  port [:entries_barrier_6, :io_y_sr] => :_entries_barrier_6_io_y_sr

  instance :normal_entries_barrier, OptimizationBarrierEntryData
  port :normal_entries_barrier_io_x_ppn => [:normal_entries_barrier, :io_x_ppn]
  port :normal_entries_barrier_io_x_u => [:normal_entries_barrier, :io_x_u]
  port :normal_entries_barrier_io_x_ae => [:normal_entries_barrier, :io_x_ae]
  port :normal_entries_barrier_io_x_sw => [:normal_entries_barrier, :io_x_sw]
  port :normal_entries_barrier_io_x_sx => [:normal_entries_barrier, :io_x_sx]
  port :normal_entries_barrier_io_x_sr => [:normal_entries_barrier, :io_x_sr]
  port :normal_entries_barrier_io_x_pw => [:normal_entries_barrier, :io_x_pw]
  port :normal_entries_barrier_io_x_pr => [:normal_entries_barrier, :io_x_pr]
  port :normal_entries_barrier_io_x_pal => [:normal_entries_barrier, :io_x_pal]
  port :normal_entries_barrier_io_x_paa => [:normal_entries_barrier, :io_x_paa]
  port :normal_entries_barrier_io_x_eff => [:normal_entries_barrier, :io_x_eff]
  port :normal_entries_barrier_io_x_c => [:normal_entries_barrier, :io_x_c]
  port [:normal_entries_barrier, :io_y_pw] => :_normal_entries_barrier_io_y_pw
  port [:normal_entries_barrier, :io_y_pr] => :_normal_entries_barrier_io_y_pr
  port [:normal_entries_barrier, :io_y_pal] => :_normal_entries_barrier_io_y_pal
  port [:normal_entries_barrier, :io_y_paa] => :_normal_entries_barrier_io_y_paa
  port [:normal_entries_barrier, :io_y_eff] => :_normal_entries_barrier_io_y_eff
  port [:normal_entries_barrier, :io_y_c] => :_normal_entries_barrier_io_y_c

  instance :normal_entries_barrier_1, OptimizationBarrierEntryData
  port :normal_entries_barrier_1_io_x_ppn => [:normal_entries_barrier_1, :io_x_ppn]
  port :normal_entries_barrier_1_io_x_u => [:normal_entries_barrier_1, :io_x_u]
  port :normal_entries_barrier_1_io_x_ae => [:normal_entries_barrier_1, :io_x_ae]
  port :normal_entries_barrier_1_io_x_sw => [:normal_entries_barrier_1, :io_x_sw]
  port :normal_entries_barrier_1_io_x_sx => [:normal_entries_barrier_1, :io_x_sx]
  port :normal_entries_barrier_1_io_x_sr => [:normal_entries_barrier_1, :io_x_sr]
  port :normal_entries_barrier_1_io_x_pw => [:normal_entries_barrier_1, :io_x_pw]
  port :normal_entries_barrier_1_io_x_pr => [:normal_entries_barrier_1, :io_x_pr]
  port :normal_entries_barrier_1_io_x_pal => [:normal_entries_barrier_1, :io_x_pal]
  port :normal_entries_barrier_1_io_x_paa => [:normal_entries_barrier_1, :io_x_paa]
  port :normal_entries_barrier_1_io_x_eff => [:normal_entries_barrier_1, :io_x_eff]
  port :normal_entries_barrier_1_io_x_c => [:normal_entries_barrier_1, :io_x_c]
  port [:normal_entries_barrier_1, :io_y_pw] => :_normal_entries_barrier_1_io_y_pw
  port [:normal_entries_barrier_1, :io_y_pr] => :_normal_entries_barrier_1_io_y_pr
  port [:normal_entries_barrier_1, :io_y_pal] => :_normal_entries_barrier_1_io_y_pal
  port [:normal_entries_barrier_1, :io_y_paa] => :_normal_entries_barrier_1_io_y_paa
  port [:normal_entries_barrier_1, :io_y_eff] => :_normal_entries_barrier_1_io_y_eff
  port [:normal_entries_barrier_1, :io_y_c] => :_normal_entries_barrier_1_io_y_c

  instance :normal_entries_barrier_2, OptimizationBarrierEntryData
  port :normal_entries_barrier_2_io_x_ppn => [:normal_entries_barrier_2, :io_x_ppn]
  port :normal_entries_barrier_2_io_x_u => [:normal_entries_barrier_2, :io_x_u]
  port :normal_entries_barrier_2_io_x_ae => [:normal_entries_barrier_2, :io_x_ae]
  port :normal_entries_barrier_2_io_x_sw => [:normal_entries_barrier_2, :io_x_sw]
  port :normal_entries_barrier_2_io_x_sx => [:normal_entries_barrier_2, :io_x_sx]
  port :normal_entries_barrier_2_io_x_sr => [:normal_entries_barrier_2, :io_x_sr]
  port :normal_entries_barrier_2_io_x_pw => [:normal_entries_barrier_2, :io_x_pw]
  port :normal_entries_barrier_2_io_x_pr => [:normal_entries_barrier_2, :io_x_pr]
  port :normal_entries_barrier_2_io_x_pal => [:normal_entries_barrier_2, :io_x_pal]
  port :normal_entries_barrier_2_io_x_paa => [:normal_entries_barrier_2, :io_x_paa]
  port :normal_entries_barrier_2_io_x_eff => [:normal_entries_barrier_2, :io_x_eff]
  port :normal_entries_barrier_2_io_x_c => [:normal_entries_barrier_2, :io_x_c]
  port [:normal_entries_barrier_2, :io_y_pw] => :_normal_entries_barrier_2_io_y_pw
  port [:normal_entries_barrier_2, :io_y_pr] => :_normal_entries_barrier_2_io_y_pr
  port [:normal_entries_barrier_2, :io_y_pal] => :_normal_entries_barrier_2_io_y_pal
  port [:normal_entries_barrier_2, :io_y_paa] => :_normal_entries_barrier_2_io_y_paa
  port [:normal_entries_barrier_2, :io_y_eff] => :_normal_entries_barrier_2_io_y_eff
  port [:normal_entries_barrier_2, :io_y_c] => :_normal_entries_barrier_2_io_y_c

  instance :normal_entries_barrier_3, OptimizationBarrierEntryData
  port :normal_entries_barrier_3_io_x_ppn => [:normal_entries_barrier_3, :io_x_ppn]
  port :normal_entries_barrier_3_io_x_u => [:normal_entries_barrier_3, :io_x_u]
  port :normal_entries_barrier_3_io_x_ae => [:normal_entries_barrier_3, :io_x_ae]
  port :normal_entries_barrier_3_io_x_sw => [:normal_entries_barrier_3, :io_x_sw]
  port :normal_entries_barrier_3_io_x_sx => [:normal_entries_barrier_3, :io_x_sx]
  port :normal_entries_barrier_3_io_x_sr => [:normal_entries_barrier_3, :io_x_sr]
  port :normal_entries_barrier_3_io_x_pw => [:normal_entries_barrier_3, :io_x_pw]
  port :normal_entries_barrier_3_io_x_pr => [:normal_entries_barrier_3, :io_x_pr]
  port :normal_entries_barrier_3_io_x_pal => [:normal_entries_barrier_3, :io_x_pal]
  port :normal_entries_barrier_3_io_x_paa => [:normal_entries_barrier_3, :io_x_paa]
  port :normal_entries_barrier_3_io_x_eff => [:normal_entries_barrier_3, :io_x_eff]
  port :normal_entries_barrier_3_io_x_c => [:normal_entries_barrier_3, :io_x_c]
  port [:normal_entries_barrier_3, :io_y_pw] => :_normal_entries_barrier_3_io_y_pw
  port [:normal_entries_barrier_3, :io_y_pr] => :_normal_entries_barrier_3_io_y_pr
  port [:normal_entries_barrier_3, :io_y_pal] => :_normal_entries_barrier_3_io_y_pal
  port [:normal_entries_barrier_3, :io_y_paa] => :_normal_entries_barrier_3_io_y_paa
  port [:normal_entries_barrier_3, :io_y_eff] => :_normal_entries_barrier_3_io_y_eff
  port [:normal_entries_barrier_3, :io_y_c] => :_normal_entries_barrier_3_io_y_c

  instance :normal_entries_barrier_4, OptimizationBarrierEntryData
  port :normal_entries_barrier_4_io_x_ppn => [:normal_entries_barrier_4, :io_x_ppn]
  port :normal_entries_barrier_4_io_x_u => [:normal_entries_barrier_4, :io_x_u]
  port :normal_entries_barrier_4_io_x_ae => [:normal_entries_barrier_4, :io_x_ae]
  port :normal_entries_barrier_4_io_x_sw => [:normal_entries_barrier_4, :io_x_sw]
  port :normal_entries_barrier_4_io_x_sx => [:normal_entries_barrier_4, :io_x_sx]
  port :normal_entries_barrier_4_io_x_sr => [:normal_entries_barrier_4, :io_x_sr]
  port :normal_entries_barrier_4_io_x_pw => [:normal_entries_barrier_4, :io_x_pw]
  port :normal_entries_barrier_4_io_x_pr => [:normal_entries_barrier_4, :io_x_pr]
  port :normal_entries_barrier_4_io_x_pal => [:normal_entries_barrier_4, :io_x_pal]
  port :normal_entries_barrier_4_io_x_paa => [:normal_entries_barrier_4, :io_x_paa]
  port :normal_entries_barrier_4_io_x_eff => [:normal_entries_barrier_4, :io_x_eff]
  port :normal_entries_barrier_4_io_x_c => [:normal_entries_barrier_4, :io_x_c]
  port [:normal_entries_barrier_4, :io_y_pw] => :_normal_entries_barrier_4_io_y_pw
  port [:normal_entries_barrier_4, :io_y_pr] => :_normal_entries_barrier_4_io_y_pr
  port [:normal_entries_barrier_4, :io_y_pal] => :_normal_entries_barrier_4_io_y_pal
  port [:normal_entries_barrier_4, :io_y_paa] => :_normal_entries_barrier_4_io_y_paa
  port [:normal_entries_barrier_4, :io_y_eff] => :_normal_entries_barrier_4_io_y_eff
  port [:normal_entries_barrier_4, :io_y_c] => :_normal_entries_barrier_4_io_y_c

  instance :normal_entries_barrier_5, OptimizationBarrierEntryData
  port :normal_entries_barrier_5_io_x_ppn => [:normal_entries_barrier_5, :io_x_ppn]
  port :normal_entries_barrier_5_io_x_u => [:normal_entries_barrier_5, :io_x_u]
  port :normal_entries_barrier_5_io_x_ae => [:normal_entries_barrier_5, :io_x_ae]
  port :normal_entries_barrier_5_io_x_sw => [:normal_entries_barrier_5, :io_x_sw]
  port :normal_entries_barrier_5_io_x_sx => [:normal_entries_barrier_5, :io_x_sx]
  port :normal_entries_barrier_5_io_x_sr => [:normal_entries_barrier_5, :io_x_sr]
  port :normal_entries_barrier_5_io_x_pw => [:normal_entries_barrier_5, :io_x_pw]
  port :normal_entries_barrier_5_io_x_pr => [:normal_entries_barrier_5, :io_x_pr]
  port :normal_entries_barrier_5_io_x_pal => [:normal_entries_barrier_5, :io_x_pal]
  port :normal_entries_barrier_5_io_x_paa => [:normal_entries_barrier_5, :io_x_paa]
  port :normal_entries_barrier_5_io_x_eff => [:normal_entries_barrier_5, :io_x_eff]
  port :normal_entries_barrier_5_io_x_c => [:normal_entries_barrier_5, :io_x_c]
  port [:normal_entries_barrier_5, :io_y_pw] => :_normal_entries_barrier_5_io_y_pw
  port [:normal_entries_barrier_5, :io_y_pr] => :_normal_entries_barrier_5_io_y_pr
  port [:normal_entries_barrier_5, :io_y_pal] => :_normal_entries_barrier_5_io_y_pal
  port [:normal_entries_barrier_5, :io_y_paa] => :_normal_entries_barrier_5_io_y_paa
  port [:normal_entries_barrier_5, :io_y_eff] => :_normal_entries_barrier_5_io_y_eff
  port [:normal_entries_barrier_5, :io_y_c] => :_normal_entries_barrier_5_io_y_c

  sequential clock: :clock do
    sectored_entries_0_tag <= mux(_GEN_30, sectored_entries_0_tag, r_refill_tag)
    sectored_entries_0_data_0 <= mux((((~io_ptw_resp_valid) | _GEN_29) | (~((~waddr) & _GEN_31))), sectored_entries_0_data_0, _sectored_entries_0_data_T)
    sectored_entries_0_data_1 <= mux((((~io_ptw_resp_valid) | _GEN_29) | (~((~waddr) & _GEN_33))), sectored_entries_0_data_1, _sectored_entries_0_data_T)
    sectored_entries_0_data_2 <= mux((((~io_ptw_resp_valid) | _GEN_29) | (~((~waddr) & _GEN_35))), sectored_entries_0_data_2, _sectored_entries_0_data_T)
    sectored_entries_0_data_3 <= mux((((~io_ptw_resp_valid) | _GEN_29) | (~((~waddr) & reduce_and(r_refill_tag[1..0])))), sectored_entries_0_data_3, _sectored_entries_0_data_T)
    _sectored_entries_0_valid_0_1 = mux(io_sfence_bits_rs1, mux(_GEN_55, ((~(sectored_entries_0_data_0[0] | _GEN_49)) & _GEN_32), ((~_GEN_49) & _GEN_32)), ((io_sfence_bits_rs2 & sectored_entries_0_data_0[12]) & _GEN_32))
    sectored_entries_0_valid_0 <= ((~_GEN_62) & mux(io_sfence_valid, _sectored_entries_0_valid_0_1, _GEN_32))
    _sectored_entries_0_valid_1_2 = mux(io_sfence_bits_rs1, mux(_GEN_55, ((~(sectored_entries_0_data_1[0] | _GEN_51)) & _GEN_34), ((~_GEN_51) & _GEN_34)), ((io_sfence_bits_rs2 & sectored_entries_0_data_1[12]) & _GEN_34))
    sectored_entries_0_valid_1 <= ((~_GEN_62) & mux(io_sfence_valid, _sectored_entries_0_valid_1_2, _GEN_34))
    _sectored_entries_0_valid_2_3 = mux(io_sfence_bits_rs1, mux(_GEN_55, ((~(sectored_entries_0_data_2[0] | _GEN_53)) & _GEN_36), ((~_GEN_53) & _GEN_36)), ((io_sfence_bits_rs2 & sectored_entries_0_data_2[12]) & _GEN_36))
    sectored_entries_0_valid_2 <= ((~_GEN_62) & mux(io_sfence_valid, _sectored_entries_0_valid_2_3, _GEN_36))
    _sectored_entries_0_valid_3_4 = mux(io_sfence_bits_rs1, mux(_GEN_55, ((~(sectored_entries_0_data_3[0] | _GEN_54)) & _GEN_37), ((~_GEN_54) & _GEN_37)), ((io_sfence_bits_rs2 & sectored_entries_0_data_3[12]) & _GEN_37))
    sectored_entries_0_valid_3 <= ((~_GEN_62) & mux(io_sfence_valid, _sectored_entries_0_valid_3_4, _GEN_37))
    sectored_entries_1_tag <= mux(_GEN_38, sectored_entries_1_tag, r_refill_tag)
    sectored_entries_1_data_0 <= mux((((~io_ptw_resp_valid) | _GEN_29) | (~(waddr & _GEN_39))), sectored_entries_1_data_0, _sectored_entries_1_data_T)
    sectored_entries_1_data_1 <= mux((((~io_ptw_resp_valid) | _GEN_29) | (~(waddr & _GEN_41))), sectored_entries_1_data_1, _sectored_entries_1_data_T)
    sectored_entries_1_data_2 <= mux((((~io_ptw_resp_valid) | _GEN_29) | (~(waddr & _GEN_43))), sectored_entries_1_data_2, _sectored_entries_1_data_T)
    sectored_entries_1_data_3 <= mux((((~io_ptw_resp_valid) | _GEN_29) | (~(waddr & reduce_and(r_refill_tag[1..0])))), sectored_entries_1_data_3, _sectored_entries_1_data_T)
    _sectored_entries_1_valid_0_5 = mux(io_sfence_bits_rs1, mux(_GEN_61, ((~(sectored_entries_1_data_0[0] | _GEN_57)) & _GEN_40), ((~_GEN_57) & _GEN_40)), ((io_sfence_bits_rs2 & sectored_entries_1_data_0[12]) & _GEN_40))
    sectored_entries_1_valid_0 <= ((~_GEN_62) & mux(io_sfence_valid, _sectored_entries_1_valid_0_5, _GEN_40))
    _sectored_entries_1_valid_1_6 = mux(io_sfence_bits_rs1, mux(_GEN_61, ((~(sectored_entries_1_data_1[0] | _GEN_58)) & _GEN_42), ((~_GEN_58) & _GEN_42)), ((io_sfence_bits_rs2 & sectored_entries_1_data_1[12]) & _GEN_42))
    sectored_entries_1_valid_1 <= ((~_GEN_62) & mux(io_sfence_valid, _sectored_entries_1_valid_1_6, _GEN_42))
    _sectored_entries_1_valid_2_7 = mux(io_sfence_bits_rs1, mux(_GEN_61, ((~(sectored_entries_1_data_2[0] | _GEN_59)) & _GEN_44), ((~_GEN_59) & _GEN_44)), ((io_sfence_bits_rs2 & sectored_entries_1_data_2[12]) & _GEN_44))
    sectored_entries_1_valid_2 <= ((~_GEN_62) & mux(io_sfence_valid, _sectored_entries_1_valid_2_7, _GEN_44))
    _sectored_entries_1_valid_3_8 = mux(io_sfence_bits_rs1, mux(_GEN_61, ((~(sectored_entries_1_data_3[0] | _GEN_60)) & _GEN_45), ((~_GEN_60) & _GEN_45)), ((io_sfence_bits_rs2 & sectored_entries_1_data_3[12]) & _GEN_45))
    sectored_entries_1_valid_3 <= ((~_GEN_62) & mux(io_sfence_valid, _sectored_entries_1_valid_3_8, _GEN_45))
    superpage_entries_0_level <= mux(_GEN_21, cat(lit(0, width: 1), io_ptw_resp_bits_level[0]), superpage_entries_0_level)
    superpage_entries_0_tag <= mux(_GEN_21, r_refill_tag, superpage_entries_0_tag)
    _superpage_entries_0_data_0_9 = cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, io_ptw_resp_bits_pte_g,
      io_ptw_resp_bits_ae_final, newEntry_sw, newEntry_sx, newEntry_sr, newEntry_pw, newEntry_px,
      newEntry_pr, newEntry_pal, newEntry_paa, newEntry_eff, newEntry_c, lit(0, width: 1)
    )
    superpage_entries_0_data_0 <= mux(_GEN_21, _superpage_entries_0_data_0_9, superpage_entries_0_data_0)
    _superpage_entries_0_valid_0_10 = (superpage_entries_0_valid_0 & (superpage_entries_0_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    _superpage_entries_0_valid_0_11 = (_superpage_entries_0_valid_0_10 & (ignore_1 | (superpage_entries_0_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _superpage_entries_0_valid_0_12 = mux(io_sfence_bits_rs1, ((~_superpage_entries_0_valid_0_11) & _GEN_22), ((io_sfence_bits_rs2 & superpage_entries_0_data_0[12]) & _GEN_22))
    superpage_entries_0_valid_0 <= ((~_GEN_62) & mux(io_sfence_valid, _superpage_entries_0_valid_0_12, _GEN_22))
    superpage_entries_1_level <= mux(_GEN_23, cat(lit(0, width: 1), io_ptw_resp_bits_level[0]), superpage_entries_1_level)
    superpage_entries_1_tag <= mux(_GEN_23, r_refill_tag, superpage_entries_1_tag)
    superpage_entries_1_data_0 <= mux(_GEN_23, _superpage_entries_0_data_0_9, superpage_entries_1_data_0)
    _superpage_entries_1_valid_0_13 = (superpage_entries_1_valid_0 & (superpage_entries_1_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    _superpage_entries_1_valid_0_14 = (_superpage_entries_1_valid_0_13 & (ignore_4 | (superpage_entries_1_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _superpage_entries_1_valid_0_15 = mux(io_sfence_bits_rs1, ((~_superpage_entries_1_valid_0_14) & _GEN_24), ((io_sfence_bits_rs2 & superpage_entries_1_data_0[12]) & _GEN_24))
    superpage_entries_1_valid_0 <= ((~_GEN_62) & mux(io_sfence_valid, _superpage_entries_1_valid_0_15, _GEN_24))
    superpage_entries_2_level <= mux(_GEN_25, cat(lit(0, width: 1), io_ptw_resp_bits_level[0]), superpage_entries_2_level)
    superpage_entries_2_tag <= mux(_GEN_25, r_refill_tag, superpage_entries_2_tag)
    superpage_entries_2_data_0 <= mux(_GEN_25, _superpage_entries_0_data_0_9, superpage_entries_2_data_0)
    _superpage_entries_2_valid_0_16 = (superpage_entries_2_valid_0 & (superpage_entries_2_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    _superpage_entries_2_valid_0_17 = (_superpage_entries_2_valid_0_16 & (ignore_7 | (superpage_entries_2_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _superpage_entries_2_valid_0_18 = mux(io_sfence_bits_rs1, ((~_superpage_entries_2_valid_0_17) & _GEN_26), ((io_sfence_bits_rs2 & superpage_entries_2_data_0[12]) & _GEN_26))
    superpage_entries_2_valid_0 <= ((~_GEN_62) & mux(io_sfence_valid, _superpage_entries_2_valid_0_18, _GEN_26))
    superpage_entries_3_level <= mux(_GEN_27, cat(lit(0, width: 1), io_ptw_resp_bits_level[0]), superpage_entries_3_level)
    superpage_entries_3_tag <= mux(_GEN_27, r_refill_tag, superpage_entries_3_tag)
    superpage_entries_3_data_0 <= mux(_GEN_27, _superpage_entries_0_data_0_9, superpage_entries_3_data_0)
    _superpage_entries_3_valid_0_19 = (superpage_entries_3_valid_0 & (superpage_entries_3_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    _superpage_entries_3_valid_0_20 = (_superpage_entries_3_valid_0_19 & (ignore_10 | (superpage_entries_3_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _superpage_entries_3_valid_0_21 = mux(io_sfence_bits_rs1, ((~_superpage_entries_3_valid_0_20) & _GEN_28), ((io_sfence_bits_rs2 & superpage_entries_3_data_0[12]) & _GEN_28))
    superpage_entries_3_valid_0 <= ((~_GEN_62) & mux(io_sfence_valid, _superpage_entries_3_valid_0_21, _GEN_28))
    special_entry_level <= mux(_GEN_19, io_ptw_resp_bits_level, special_entry_level)
    special_entry_tag <= mux(_GEN_19, r_refill_tag, special_entry_tag)
    special_entry_data_0 <= mux(_GEN_19, _superpage_entries_0_data_0_9, special_entry_data_0)
    _special_entry_valid_0_22 = ((special_entry_valid_0 & (special_entry_tag[26..18] == io_req_0_bits_vaddr[38..30])) & (ignore_13 | (special_entry_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _special_entry_valid_0_23 = (_special_entry_valid_0_22 & ((~special_entry_level[1]) | (special_entry_tag[8..0] == io_req_0_bits_vaddr[20..12])))
    _special_entry_valid_0_24 = mux(io_sfence_bits_rs1, ((~_special_entry_valid_0_23) & _GEN_20), ((io_sfence_bits_rs2 & special_entry_data_0[12]) & _GEN_20))
    special_entry_valid_0 <= ((~_GEN_62) & mux(io_sfence_valid, _special_entry_valid_0_24, _GEN_20))
    r_refill_tag <= mux(_GEN_46, io_req_0_bits_vaddr[38..12], r_refill_tag)
    _r_superpage_repl_addr_25 = cat(
      superpage_entries_3_valid_0, superpage_entries_2_valid_0, superpage_entries_1_valid_0,
      superpage_entries_0_valid_0
    )
    _r_superpage_repl_addr_26 = mux(_r_superpage_repl_addr_T_5[1], lit(1, width: 2), cat(lit(1, width: 1), (~_r_superpage_repl_addr_T_5[2])))
    _r_superpage_repl_addr_27 = mux(reduce_and(_r_superpage_repl_addr_25), cat(state_reg_1[2], mux(state_reg_1[2], state_reg_1[1], state_reg_1[0])), mux(_r_superpage_repl_addr_T_5[0], lit(0, width: 2), _r_superpage_repl_addr_26))
    r_superpage_repl_addr <= mux(_GEN_46, _r_superpage_repl_addr_27, r_superpage_repl_addr)
    _r_sectored_repl_addr_28 = cat(
      ((_r_sectored_repl_addr_valids_T_3 | sectored_entries_1_valid_2) | sectored_entries_1_valid_3),
      _r_sectored_repl_addr_valids_T_2
    )
    r_sectored_repl_addr <= mux(_GEN_46, mux(reduce_and(_r_sectored_repl_addr_28), state_reg, _r_sectored_repl_addr_valids_T_2), r_sectored_repl_addr)
    r_sectored_hit_addr <= mux(_GEN_46, sector_hits_0_1, r_sectored_hit_addr)
    r_sectored_hit <= mux(_GEN_46, (sector_hits_0_0 | sector_hits_0_1), r_sectored_hit)
    _state_29 = mux(io_ptw_req_ready, cat(lit(1, width: 1), io_sfence_valid), mux(io_sfence_valid, lit(0, width: 2), mux(_GEN_46, lit(1, width: 2), state)))
    _state_30 = mux(io_ptw_req_valid_0, mux(io_kill, lit(0, width: 2), _state_29), mux(_GEN_46, lit(1, width: 2), state))
    _state_31 = mux(io_ptw_resp_valid, lit(0, width: 2), mux(((state == lit(2, width: 2)) & io_sfence_valid), lit(3, width: 2), _state_30))
    state <= mux(reset, lit(0, width: 2), _state_31)
    state_reg <= mux(reset, lit(0, width: 1), mux((_GEN_18 & (sector_hits_0_0 | sector_hits_0_1)), (~sector_hits_0_1), state_reg))
    _state_reg_1_32 = (((_superpage_entries_0_valid_0_11 | superpage_hits_0_1) | superpage_hits_0_2) | superpage_hits_0_3)
    _state_reg_1_33 = cat(
      (~reduce_or(hi_1)), mux(reduce_or(hi_1), (~_state_reg_T_7), state_reg_1[1]),
      mux(reduce_or(hi_1), state_reg_1[0], (~_state_reg_T_7))
    )
    state_reg_1 <= mux(reset, lit(0, width: 3), mux((_GEN_18 & _state_reg_1_32), _state_reg_1_33, state_reg_1))
  end

  behavior do
    vm_enabled_0 <= ((io_ptw_ptbr_mode[3] & (~io_ptw_status_dprv[1])) & (~io_req_0_bits_passthrough))
    io_ptw_req_valid_0 <= (state == lit(1, width: 2))
    ignore_13 <= (special_entry_level == lit(0, width: 2))
    _mpu_ppn_0_34 = (mux(ignore_13, io_req_0_bits_vaddr[29..21], lit(0, width: 9)) | _mpu_ppn_data_barrier_io_y_ppn[17..9])
    _mpu_ppn_0_35 = (mux(special_entry_level[1], lit(0, width: 9), io_req_0_bits_vaddr[20..12]) | _mpu_ppn_data_barrier_io_y_ppn[8..0])
    _mpu_ppn_0_36 = mux(vm_enabled_0, cat(lit(0, width: 8), _mpu_ppn_data_barrier_io_y_ppn[19..18], _mpu_ppn_0_34, _mpu_ppn_0_35), io_req_0_bits_vaddr[39..12])
    mpu_ppn_0 <= mux(io_ptw_resp_valid, cat(lit(0, width: 8), io_ptw_resp_bits_pte_ppn[19..0]), _mpu_ppn_0_36)
    mpu_priv_0 <= mux((io_ptw_resp_valid | io_req_0_bits_passthrough), lit(1, width: 3), cat(io_ptw_status_debug, io_ptw_status_dprv))
    _GEN <= (mpu_ppn_0[8..0] ^ lit(0x100, width: 9))
    _GEN_0 <= (mpu_ppn_0[13..4] ^ lit(0x200, width: 10))
    _GEN_1 <= (mpu_ppn_0[13..0] ^ lit(0x2010, width: 14))
    _GEN_2 <= (mpu_ppn_0[15..4] ^ lit(0x800, width: 12))
    _GEN_3 <= (mpu_ppn_0[19..16] ^ lit(8, width: 4))
    _legal_address_0_37 = (((~reduce_or(mpu_ppn_0)) | (cat(mpu_ppn_0[27..1], (~mpu_ppn_0[0])) == lit(0, width: 28))) | (cat(mpu_ppn_0[27..2], (~mpu_ppn_0[1..0])) == lit(0, width: 28)))
    _legal_address_0_38 = ((_legal_address_0_37 | (cat(mpu_ppn_0[27..5], (~mpu_ppn_0[4])) == lit(0, width: 24))) | (cat(mpu_ppn_0[27..9], _GEN) == lit(0, width: 28)))
    _legal_address_0_39 = (_legal_address_0_38 | (cat(mpu_ppn_0[27..9], (mpu_ppn_0[8..0] ^ lit(0x110, width: 9))) == lit(0, width: 28)))
    _legal_address_0_40 = ((_legal_address_0_39 | (cat(mpu_ppn_0[27..14], _GEN_0) == lit(0, width: 24))) | (cat(mpu_ppn_0[27..14], _GEN_1) == lit(0, width: 28)))
    _legal_address_0_41 = ((_legal_address_0_40 | (cat(mpu_ppn_0[27..16], _GEN_2) == lit(0, width: 24))) | (cat(mpu_ppn_0[27..16], (~mpu_ppn_0[15..14])) == lit(0, width: 14)))
    _legal_address_0_42 = (_legal_address_0_41 | (cat(mpu_ppn_0[27..17], (mpu_ppn_0[16..0] ^ lit(0x10020, width: 17))) == lit(0, width: 28)))
    legal_address_0 <= (_legal_address_0_42 | (cat(mpu_ppn_0[27..20], _GEN_3) == lit(0, width: 12)))
    newEntry_c <= (legal_address_0 & ((cat(mpu_ppn_0[19], _GEN_2[11..10], mpu_ppn_0[4]) == lit(0, width: 4)) | (~_GEN_3[3])))
    deny_access_to_debug_0 <= ((~mpu_priv_0[2]) & (~reduce_or(mpu_ppn_0)))
    newEntry_pr <= ((legal_address_0 & (~deny_access_to_debug_0)) & _pmp_0_io_r)
    _GEN_4 <= cat(mpu_ppn_0[19], mpu_ppn_0[16..15], mpu_ppn_0[8], mpu_ppn_0[4])
    _GEN_5 <= cat(mpu_ppn_0[19], mpu_ppn_0[16..15], mpu_ppn_0[13], _GEN[8], mpu_ppn_0[0])
    _GEN_6 <= cat(mpu_ppn_0[19], mpu_ppn_0[16..15], _GEN_1[13], mpu_ppn_0[8], _GEN_1[4], mpu_ppn_0[0])
    _GEN_7 <= cat(mpu_ppn_0[19], mpu_ppn_0[16], _GEN_2[11])
    _GEN_8 <= cat(mpu_ppn_0[19], mpu_ppn_0[16], _GEN_2[11], mpu_ppn_0[13], mpu_ppn_0[8], mpu_ppn_0[4])
    _GEN_9 <= (mpu_ppn_0[16..13] ^ lit(8, width: 4))
    _GEN_10 <= cat(mpu_ppn_0[19], _GEN_9[3..2], mpu_ppn_0[13], mpu_ppn_0[8], mpu_ppn_0[4], mpu_ppn_0[0])
    _GEN_11 <= cat(_GEN_3[3], mpu_ppn_0[16])
    _newentry_pw_43 = (((((~reduce_or(_GEN_4)) | (~reduce_or(_GEN_5))) | (~reduce_or(_GEN_6))) | (~reduce_or(_GEN_7))) | (~reduce_or(_GEN_8)))
    _newentry_pw_44 = ((legal_address_0 & ((_newentry_pw_43 | (~reduce_or(_GEN_10))) | (~reduce_or(_GEN_11)))) & (~deny_access_to_debug_0))
    newEntry_pw <= (_newentry_pw_44 & _pmp_0_io_w)
    newEntry_pal <= (legal_address_0 & ((_newentry_pw_43 | (~reduce_or(_GEN_10))) | (~reduce_or(_GEN_11))))
    newEntry_paa <= (legal_address_0 & ((_newentry_pw_43 | (~reduce_or(_GEN_10))) | (~reduce_or(_GEN_11))))
    _newentry_eff_45 = (cat(mpu_ppn_0[19], mpu_ppn_0[16..13], mpu_ppn_0[8], mpu_ppn_0[4], mpu_ppn_0[1]) == lit(0, width: 8))
    _newentry_eff_46 = (_newentry_eff_45 | (cat(mpu_ppn_0[19], mpu_ppn_0[16..13], _GEN[8], mpu_ppn_0[1..0]) == lit(0, width: 8)))
    _newentry_eff_47 = (cat(mpu_ppn_0[19], mpu_ppn_0[16..14], _GEN_0[9], mpu_ppn_0[8], mpu_ppn_0[4]) == lit(0, width: 7))
    _newentry_eff_48 = (cat(mpu_ppn_0[19], mpu_ppn_0[16..14], _GEN_1[13], mpu_ppn_0[8], _GEN_1[4], mpu_ppn_0[1..0]) == lit(0, width: 9))
    _newentry_eff_49 = (((_newentry_eff_46 | _newentry_eff_47) | _newentry_eff_48) | (cat(mpu_ppn_0[19], mpu_ppn_0[16], (~mpu_ppn_0[15..14])) == lit(0, width: 4)))
    _newentry_eff_50 = (_newentry_eff_49 | (cat(mpu_ppn_0[19], _GEN_9, mpu_ppn_0[8], mpu_ppn_0[4], mpu_ppn_0[1..0]) == lit(0, width: 9)))
    newEntry_eff <= (legal_address_0 & _newentry_eff_50)
    _hitsVec_T <= (sectored_entries_0_tag[26..2] ^ io_req_0_bits_vaddr[38..14])
    _hitsVec_T_5 <= (sectored_entries_1_tag[26..2] ^ io_req_0_bits_vaddr[38..14])
    ignore_1 <= (superpage_entries_0_level == lit(0, width: 2))
    ignore_4 <= (superpage_entries_1_level == lit(0, width: 2))
    ignore_7 <= (superpage_entries_2_level == lit(0, width: 2))
    ignore_10 <= (superpage_entries_3_level == lit(0, width: 2))
    _GEN_12 <= cat(
      sectored_entries_0_valid_3, sectored_entries_0_valid_2, sectored_entries_0_valid_1,
      sectored_entries_0_valid_0
    )
    hitsVec_0_0 <= ((vm_enabled_0 & (_GEN_12 >> io_req_0_bits_vaddr[13..12])[0]) & (_hitsVec_T == lit(0, width: 25)))
    _GEN_13 <= cat(
      sectored_entries_1_valid_3, sectored_entries_1_valid_2, sectored_entries_1_valid_1,
      sectored_entries_1_valid_0
    )
    hitsVec_0_1 <= ((vm_enabled_0 & (_GEN_13 >> io_req_0_bits_vaddr[13..12])[0]) & (_hitsVec_T_5 == lit(0, width: 25)))
    _hitsvec_0_2_51 = ((vm_enabled_0 & superpage_entries_0_valid_0) & (superpage_entries_0_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    hitsVec_0_2 <= (_hitsvec_0_2_51 & (ignore_1 | (superpage_entries_0_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _hitsvec_0_3_52 = ((vm_enabled_0 & superpage_entries_1_valid_0) & (superpage_entries_1_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    hitsVec_0_3 <= (_hitsvec_0_3_52 & (ignore_4 | (superpage_entries_1_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _hitsvec_0_4_53 = ((vm_enabled_0 & superpage_entries_2_valid_0) & (superpage_entries_2_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    hitsVec_0_4 <= (_hitsvec_0_4_53 & (ignore_7 | (superpage_entries_2_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _hitsvec_0_5_54 = ((vm_enabled_0 & superpage_entries_3_valid_0) & (superpage_entries_3_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    hitsVec_0_5 <= (_hitsvec_0_5_54 & (ignore_10 | (superpage_entries_3_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _hitsvec_0_6_55 = ((vm_enabled_0 & special_entry_valid_0) & (special_entry_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    hitsVec_0_6 <= ((_hitsvec_0_6_55 & (ignore_13 | (special_entry_tag[17..9] == io_req_0_bits_vaddr[29..21]))) & ((~special_entry_level[1]) | (special_entry_tag[8..0] == io_req_0_bits_vaddr[20..12])))
    hits_0 <= cat(
      (~vm_enabled_0), hitsVec_0_6, hitsVec_0_5, hitsVec_0_4, hitsVec_0_3, hitsVec_0_2, hitsVec_0_1,
      hitsVec_0_0
    )
    _GEN_14 <= cat(
      sectored_entries_0_data_3, sectored_entries_0_data_2, sectored_entries_0_data_1,
      sectored_entries_0_data_0
    )
    _ppn_data_WIRE_1 <= (_GEN_14 >> (io_req_0_bits_vaddr[13..12].resize(9) * lit(34, width: 9)).resize(9))[33..0]
    _GEN_15 <= cat(
      sectored_entries_1_data_3, sectored_entries_1_data_2, sectored_entries_1_data_1,
      sectored_entries_1_data_0
    )
    _ppn_data_WIRE_3 <= (_GEN_15 >> (io_req_0_bits_vaddr[13..12].resize(9) * lit(34, width: 9)).resize(9))[33..0]
    _priv_rw_ok_0_56 = cat(
      _entries_barrier_6_io_y_u, _entries_barrier_5_io_y_u, _entries_barrier_4_io_y_u,
      _entries_barrier_3_io_y_u, _entries_barrier_2_io_y_u, _entries_barrier_1_io_y_u,
      _entries_barrier_io_y_u
    )
    priv_rw_ok_0 <= (mux(((~io_ptw_status_dprv[0]) | io_ptw_status_sum), _priv_rw_ok_0_56, lit(0, width: 7)) | mux(io_ptw_status_dprv[0], (~_priv_rw_ok_0_56), lit(0, width: 7)))
    __r_array_t_4_57 = cat(
      _entries_barrier_6_io_y_sr, _entries_barrier_5_io_y_sr, _entries_barrier_4_io_y_sr,
      _entries_barrier_3_io_y_sr, _entries_barrier_2_io_y_sr, _entries_barrier_1_io_y_sr,
      _entries_barrier_io_y_sr
    )
    __r_array_t_4_58 = cat(
      _entries_barrier_6_io_y_sx, _entries_barrier_5_io_y_sx, _entries_barrier_4_io_y_sx,
      _entries_barrier_3_io_y_sx, _entries_barrier_2_io_y_sx, _entries_barrier_1_io_y_sx,
      _entries_barrier_io_y_sx
    )
    _r_array_T_4 <= (priv_rw_ok_0 & (__r_array_t_4_57 | mux(io_ptw_status_mxr, __r_array_t_4_58, lit(0, width: 7))))
    __w_array_t_1_59 = cat(
      _entries_barrier_6_io_y_sw, _entries_barrier_5_io_y_sw, _entries_barrier_4_io_y_sw,
      _entries_barrier_3_io_y_sw, _entries_barrier_2_io_y_sw, _entries_barrier_1_io_y_sw,
      _entries_barrier_io_y_sw
    )
    _w_array_T_1 <= (priv_rw_ok_0 & __w_array_t_1_59)
    _px_array_T_3 <= cat(
      lit(1, width: 1), (~_entries_barrier_6_io_y_ae), (~_entries_barrier_5_io_y_ae),
      (~_entries_barrier_4_io_y_ae), (~_entries_barrier_3_io_y_ae), (~_entries_barrier_2_io_y_ae),
      (~_entries_barrier_1_io_y_ae), (~_entries_barrier_io_y_ae)
    )
    eff_array_0 <= cat(
      newEntry_eff.replicate(2), _normal_entries_barrier_5_io_y_eff,
      _normal_entries_barrier_4_io_y_eff, _normal_entries_barrier_3_io_y_eff,
      _normal_entries_barrier_2_io_y_eff, _normal_entries_barrier_1_io_y_eff,
      _normal_entries_barrier_io_y_eff
    )
    lrscAllowed_0 <= cat(
      newEntry_c.replicate(2), _normal_entries_barrier_5_io_y_c, _normal_entries_barrier_4_io_y_c,
      _normal_entries_barrier_3_io_y_c, _normal_entries_barrier_2_io_y_c,
      _normal_entries_barrier_1_io_y_c, _normal_entries_barrier_io_y_c
    )
    _GEN_16 <= (io_req_0_bits_vaddr[3..0] & ((lit(1, width: 4) << io_req_0_bits_size) - lit(1, width: 4)))
    _bad_va_0_60 = (~((io_req_0_bits_vaddr[39..38] == lit(0, width: 2)) | reduce_and(io_req_0_bits_vaddr[39..38])))
    bad_va_0 <= (vm_enabled_0 & _bad_va_0_60)
    _cmd_read_T_2 <= (io_req_0_bits_cmd == lit(6, width: 5))
    _cmd_write_T_3 <= (io_req_0_bits_cmd == lit(7, width: 5))
    _cmd_write_T_5 <= (io_req_0_bits_cmd == lit(4, width: 5))
    _cmd_write_T_6 <= (io_req_0_bits_cmd == lit(9, width: 5))
    _cmd_write_T_7 <= (io_req_0_bits_cmd == lit(10, width: 5))
    _cmd_write_T_8 <= (io_req_0_bits_cmd == lit(11, width: 5))
    _cmd_write_T_12 <= (io_req_0_bits_cmd == lit(8, width: 5))
    _cmd_write_T_13 <= (io_req_0_bits_cmd == lit(12, width: 5))
    _cmd_write_T_14 <= (io_req_0_bits_cmd == lit(13, width: 5))
    _cmd_write_T_15 <= (io_req_0_bits_cmd == lit(14, width: 5))
    _cmd_write_T_16 <= (io_req_0_bits_cmd == lit(15, width: 5))
    _cmd_read_0_61 = (((io_req_0_bits_cmd == lit(0, width: 5)) | (io_req_0_bits_cmd == lit(16, width: 5))) | _cmd_read_T_2)
    _cmd_read_0_62 = (((((_cmd_read_0_61 | _cmd_write_T_3) | _cmd_write_T_5) | _cmd_write_T_6) | _cmd_write_T_7) | _cmd_write_T_8)
    cmd_read_0 <= (((((_cmd_read_0_62 | _cmd_write_T_12) | _cmd_write_T_13) | _cmd_write_T_14) | _cmd_write_T_15) | _cmd_write_T_16)
    _cmd_write_0_63 = (((io_req_0_bits_cmd == lit(1, width: 5)) | (io_req_0_bits_cmd == lit(17, width: 5))) | _cmd_write_T_3)
    _cmd_write_0_64 = (((((_cmd_write_0_63 | _cmd_write_T_5) | _cmd_write_T_6) | _cmd_write_T_7) | _cmd_write_T_8) | _cmd_write_T_12)
    cmd_write_0 <= ((((_cmd_write_0_64 | _cmd_write_T_13) | _cmd_write_T_14) | _cmd_write_T_15) | _cmd_write_T_16)
    ae_array_0 <= (mux(reduce_or(_GEN_16), eff_array_0, lit(0, width: 8)) | mux((_cmd_read_T_2 | _cmd_write_T_3), (~lrscAllowed_0), lit(0, width: 8)))
    ae_valid_array_0 <= cat(lit(1, width: 1), (~io_ptw_resp_valid), lit(63, width: 6))
    _tlb_miss_0_65 = (cat(hitsVec_0_6, hitsVec_0_5, hitsVec_0_4, hitsVec_0_3, hitsVec_0_2, hitsVec_0_1, hitsVec_0_0) == lit(0, width: 7))
    tlb_miss_0 <= ((vm_enabled_0 & (~bad_va_0)) & _tlb_miss_0_65)
    multipleHits_rightOne_1 <= (hitsVec_0_1 | hitsVec_0_2)
    multipleHits_leftOne_4 <= (hitsVec_0_3 | hitsVec_0_4)
    multipleHits_rightOne_4 <= (hitsVec_0_5 | hitsVec_0_6)
    _multiplehits_0_66 = (((hitsVec_0_1 & hitsVec_0_2) | (hitsVec_0_0 & multipleHits_rightOne_1)) | (hitsVec_0_3 & hitsVec_0_4))
    _multiplehits_0_67 = ((_multiplehits_0_66 | (hitsVec_0_5 & hitsVec_0_6)) | (multipleHits_leftOne_4 & multipleHits_rightOne_4))
    multipleHits_0 <= (_multiplehits_0_67 | ((hitsVec_0_0 | multipleHits_rightOne_1) & (multipleHits_leftOne_4 | multipleHits_rightOne_4)))
    io_miss_rdy_0 <= (state == lit(0, width: 2))
    _GEN_17 <= cat(hitsVec_0_6, hitsVec_0_5, hitsVec_0_4, hitsVec_0_3, hitsVec_0_2, hitsVec_0_1, hitsVec_0_0)
    _r_superpage_repl_addr_T_5 <= (~cat(superpage_entries_2_valid_0, superpage_entries_1_valid_0, superpage_entries_0_valid_0))
    _superpage_hits_0_1_68 = (superpage_entries_1_valid_0 & (superpage_entries_1_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    superpage_hits_0_1 <= (_superpage_hits_0_1_68 & (ignore_4 | (superpage_entries_1_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _superpage_hits_0_2_69 = (superpage_entries_2_valid_0 & (superpage_entries_2_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    superpage_hits_0_2 <= (_superpage_hits_0_2_69 & (ignore_7 | (superpage_entries_2_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _superpage_hits_0_3_70 = (superpage_entries_3_valid_0 & (superpage_entries_3_tag[26..18] == io_req_0_bits_vaddr[38..30]))
    superpage_hits_0_3 <= (_superpage_hits_0_3_70 & (ignore_10 | (superpage_entries_3_tag[17..9] == io_req_0_bits_vaddr[29..21])))
    _GEN_18 <= (io_req_0_valid & vm_enabled_0)
    hi_1 <= cat(superpage_hits_0_3, superpage_hits_0_2)
    _state_reg_T_7 <= (superpage_hits_0_3 | superpage_hits_0_1)
    _newentry_px_71 = (cat(mpu_ppn_0[19], mpu_ppn_0[16..13], mpu_ppn_0[8], mpu_ppn_0[4], mpu_ppn_0[1..0]) == lit(0, width: 9))
    _newentry_px_72 = (cat(mpu_ppn_0[19], mpu_ppn_0[16..13], mpu_ppn_0[8], mpu_ppn_0[4], (~mpu_ppn_0[1..0])) == lit(0, width: 9))
    _newentry_px_73 = ((_newentry_px_71 | _newentry_px_72) | (cat(mpu_ppn_0[19], mpu_ppn_0[16..13], mpu_ppn_0[8], (~mpu_ppn_0[4])) == lit(0, width: 7)))
    _newentry_px_74 = (cat(mpu_ppn_0[19], mpu_ppn_0[16], _GEN_2[11..9], mpu_ppn_0[8], mpu_ppn_0[4]) == lit(0, width: 7))
    _newentry_px_75 = ((legal_address_0 & ((_newentry_px_73 | _newentry_px_74) | (~reduce_or(_GEN_11)))) & (~deny_access_to_debug_0))
    newEntry_px <= (_newentry_px_75 & _pmp_0_io_x)
    _r_sectored_repl_addr_valids_T <= (sectored_entries_0_valid_0 | sectored_entries_0_valid_1)
    sector_hits_0_0 <= (((_r_sectored_repl_addr_valids_T | sectored_entries_0_valid_2) | sectored_entries_0_valid_3) & (_hitsVec_T == lit(0, width: 25)))
    _r_sectored_repl_addr_valids_T_3 <= (sectored_entries_1_valid_0 | sectored_entries_1_valid_1)
    sector_hits_0_1 <= (((_r_sectored_repl_addr_valids_T_3 | sectored_entries_1_valid_2) | sectored_entries_1_valid_3) & (_hitsVec_T_5 == lit(0, width: 25)))
    _newentry_sr_76 = (io_ptw_resp_bits_pte_v & (io_ptw_resp_bits_pte_r | (io_ptw_resp_bits_pte_x & (~io_ptw_resp_bits_pte_w))))
    newEntry_sr <= ((_newentry_sr_76 & io_ptw_resp_bits_pte_a) & io_ptw_resp_bits_pte_r)
    newEntry_sw <= (((_newentry_sr_76 & io_ptw_resp_bits_pte_a) & io_ptw_resp_bits_pte_w) & io_ptw_resp_bits_pte_d)
    newEntry_sx <= ((_newentry_sr_76 & io_ptw_resp_bits_pte_a) & io_ptw_resp_bits_pte_x)
    _GEN_19 <= (io_ptw_resp_valid & (~io_ptw_resp_bits_homogeneous))
    _GEN_20 <= (_GEN_19 | special_entry_valid_0)
    _GEN_21 <= (((io_ptw_resp_valid & io_ptw_resp_bits_homogeneous) & (~io_ptw_resp_bits_level[1])) & (r_superpage_repl_addr == lit(0, width: 2)))
    _GEN_22 <= (_GEN_21 | superpage_entries_0_valid_0)
    _GEN_23 <= (((io_ptw_resp_valid & io_ptw_resp_bits_homogeneous) & (~io_ptw_resp_bits_level[1])) & (r_superpage_repl_addr == lit(1, width: 2)))
    _GEN_24 <= (_GEN_23 | superpage_entries_1_valid_0)
    _GEN_25 <= (((io_ptw_resp_valid & io_ptw_resp_bits_homogeneous) & (~io_ptw_resp_bits_level[1])) & (r_superpage_repl_addr == lit(2, width: 2)))
    _GEN_26 <= (_GEN_25 | superpage_entries_2_valid_0)
    _GEN_27 <= (((io_ptw_resp_valid & io_ptw_resp_bits_homogeneous) & (~io_ptw_resp_bits_level[1])) & reduce_and(r_superpage_repl_addr))
    _GEN_28 <= (_GEN_27 | superpage_entries_3_valid_0)
    waddr <= mux(r_sectored_hit, r_sectored_hit_addr, r_sectored_repl_addr)
    _GEN_29 <= ((~io_ptw_resp_bits_homogeneous) | (~io_ptw_resp_bits_level[1]))
    _GEN_30 <= (((~io_ptw_resp_valid) | _GEN_29) | waddr)
    _GEN_31 <= (r_refill_tag[1..0] == lit(0, width: 2))
    _GEN_32 <= mux(_GEN_30, sectored_entries_0_valid_0, (_GEN_31 | (r_sectored_hit & sectored_entries_0_valid_0)))
    _GEN_33 <= (r_refill_tag[1..0] == lit(1, width: 2))
    _GEN_34 <= mux(_GEN_30, sectored_entries_0_valid_1, (_GEN_33 | (r_sectored_hit & sectored_entries_0_valid_1)))
    _GEN_35 <= (r_refill_tag[1..0] == lit(2, width: 2))
    _GEN_36 <= mux(_GEN_30, sectored_entries_0_valid_2, (_GEN_35 | (r_sectored_hit & sectored_entries_0_valid_2)))
    _GEN_37 <= mux(_GEN_30, sectored_entries_0_valid_3, (reduce_and(r_refill_tag[1..0]) | (r_sectored_hit & sectored_entries_0_valid_3)))
    _sectored_entries_0_data_T <= cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, io_ptw_resp_bits_pte_g,
      io_ptw_resp_bits_ae_final, newEntry_sw, newEntry_sx, newEntry_sr, newEntry_pw, newEntry_px,
      newEntry_pr, newEntry_pal, newEntry_paa, newEntry_eff, newEntry_c, lit(0, width: 1)
    )
    _GEN_38 <= (((~io_ptw_resp_valid) | _GEN_29) | (~waddr))
    _GEN_39 <= (r_refill_tag[1..0] == lit(0, width: 2))
    _GEN_40 <= mux(_GEN_38, sectored_entries_1_valid_0, (_GEN_39 | (r_sectored_hit & sectored_entries_1_valid_0)))
    _GEN_41 <= (r_refill_tag[1..0] == lit(1, width: 2))
    _GEN_42 <= mux(_GEN_38, sectored_entries_1_valid_1, (_GEN_41 | (r_sectored_hit & sectored_entries_1_valid_1)))
    _GEN_43 <= (r_refill_tag[1..0] == lit(2, width: 2))
    _GEN_44 <= mux(_GEN_38, sectored_entries_1_valid_2, (_GEN_43 | (r_sectored_hit & sectored_entries_1_valid_2)))
    _GEN_45 <= mux(_GEN_38, sectored_entries_1_valid_3, (reduce_and(r_refill_tag[1..0]) | (r_sectored_hit & sectored_entries_1_valid_3)))
    _sectored_entries_1_data_T <= cat(
      io_ptw_resp_bits_pte_ppn[19..0], io_ptw_resp_bits_pte_u, io_ptw_resp_bits_pte_g,
      io_ptw_resp_bits_ae_final, newEntry_sw, newEntry_sx, newEntry_sr, newEntry_pw, newEntry_px,
      newEntry_pr, newEntry_pal, newEntry_paa, newEntry_eff, newEntry_c, lit(0, width: 1)
    )
    _GEN_46 <= ((io_req_0_valid & tlb_miss_0) & io_miss_rdy_0)
    _GEN_47 <= (_hitsVec_T == lit(0, width: 25))
    _GEN_48 <= (io_req_0_bits_vaddr[13..12] == lit(0, width: 2))
    _GEN_49 <= (_GEN_47 & _GEN_48)
    _GEN_50 <= (io_req_0_bits_vaddr[13..12] == lit(1, width: 2))
    _GEN_51 <= (_GEN_47 & _GEN_50)
    _GEN_52 <= (io_req_0_bits_vaddr[13..12] == lit(2, width: 2))
    _GEN_53 <= (_GEN_47 & _GEN_52)
    _GEN_54 <= (_GEN_47 & reduce_and(io_req_0_bits_vaddr[13..12]))
    _GEN_55 <= (_hitsVec_T[24..16] == lit(0, width: 9))
    _GEN_56 <= (_hitsVec_T_5 == lit(0, width: 25))
    _GEN_57 <= (_GEN_56 & _GEN_48)
    _GEN_58 <= (_GEN_56 & _GEN_50)
    _GEN_59 <= (_GEN_56 & _GEN_52)
    _GEN_60 <= (_GEN_56 & reduce_and(io_req_0_bits_vaddr[13..12]))
    _GEN_61 <= (_hitsVec_T_5[24..16] == lit(0, width: 9))
    _GEN_62 <= (multipleHits_0 | reset)
    _r_sectored_repl_addr_valids_T_2 <= ((_r_sectored_repl_addr_valids_T | sectored_entries_0_valid_2) | sectored_entries_0_valid_3)
    io_miss_rdy <= io_miss_rdy_0
    io_resp_0_miss <= ((io_ptw_resp_valid | tlb_miss_0) | multipleHits_0)
    _io_resp_0_paddr_77 = (mux(hitsVec_0_0, _ppn_data_barrier_io_y_ppn, lit(0, width: 20)) | mux(hitsVec_0_1, _ppn_data_barrier_1_io_y_ppn, lit(0, width: 20)))
    _io_resp_0_paddr_78 = (mux(ignore_1, io_req_0_bits_vaddr[29..21], lit(0, width: 9)) | _ppn_data_barrier_2_io_y_ppn[17..9])
    _io_resp_0_paddr_79 = cat(
      _ppn_data_barrier_2_io_y_ppn[19..18], _io_resp_0_paddr_78,
      (io_req_0_bits_vaddr[20..12] | _ppn_data_barrier_2_io_y_ppn[8..0])
    )
    _io_resp_0_paddr_80 = (mux(ignore_4, io_req_0_bits_vaddr[29..21], lit(0, width: 9)) | _ppn_data_barrier_3_io_y_ppn[17..9])
    _io_resp_0_paddr_81 = cat(
      _ppn_data_barrier_3_io_y_ppn[19..18], _io_resp_0_paddr_80,
      (io_req_0_bits_vaddr[20..12] | _ppn_data_barrier_3_io_y_ppn[8..0])
    )
    _io_resp_0_paddr_82 = ((_io_resp_0_paddr_77 | mux(hitsVec_0_2, _io_resp_0_paddr_79, lit(0, width: 20))) | mux(hitsVec_0_3, _io_resp_0_paddr_81, lit(0, width: 20)))
    _io_resp_0_paddr_83 = (mux(ignore_7, io_req_0_bits_vaddr[29..21], lit(0, width: 9)) | _ppn_data_barrier_4_io_y_ppn[17..9])
    _io_resp_0_paddr_84 = cat(
      _ppn_data_barrier_4_io_y_ppn[19..18], _io_resp_0_paddr_83,
      (io_req_0_bits_vaddr[20..12] | _ppn_data_barrier_4_io_y_ppn[8..0])
    )
    _io_resp_0_paddr_85 = (mux(ignore_10, io_req_0_bits_vaddr[29..21], lit(0, width: 9)) | _ppn_data_barrier_5_io_y_ppn[17..9])
    _io_resp_0_paddr_86 = cat(
      _ppn_data_barrier_5_io_y_ppn[19..18], _io_resp_0_paddr_85,
      (io_req_0_bits_vaddr[20..12] | _ppn_data_barrier_5_io_y_ppn[8..0])
    )
    _io_resp_0_paddr_87 = ((_io_resp_0_paddr_82 | mux(hitsVec_0_4, _io_resp_0_paddr_84, lit(0, width: 20))) | mux(hitsVec_0_5, _io_resp_0_paddr_86, lit(0, width: 20)))
    _io_resp_0_paddr_88 = (mux(ignore_13, io_req_0_bits_vaddr[29..21], lit(0, width: 9)) | _ppn_data_barrier_6_io_y_ppn[17..9])
    _io_resp_0_paddr_89 = (mux(special_entry_level[1], lit(0, width: 9), io_req_0_bits_vaddr[20..12]) | _ppn_data_barrier_6_io_y_ppn[8..0])
    _io_resp_0_paddr_90 = mux(hitsVec_0_6, cat(_ppn_data_barrier_6_io_y_ppn[19..18], _io_resp_0_paddr_88, _io_resp_0_paddr_89), lit(0, width: 20))
    _io_resp_0_paddr_91 = ((_io_resp_0_paddr_87 | _io_resp_0_paddr_90) | mux(vm_enabled_0, lit(0, width: 20), io_req_0_bits_vaddr[31..12]))
    io_resp_0_paddr <= cat(_io_resp_0_paddr_91, io_req_0_bits_vaddr[11..0])
    _io_resp_0_pf_ld_92 = cat(
      (~(_r_array_T_4[6] | _entries_barrier_6_io_y_ae)),
      (~(_r_array_T_4[5] | _entries_barrier_5_io_y_ae)),
      (~(_r_array_T_4[4] | _entries_barrier_4_io_y_ae)),
      (~(_r_array_T_4[3] | _entries_barrier_3_io_y_ae)),
      (~(_r_array_T_4[2] | _entries_barrier_2_io_y_ae)),
      (~(_r_array_T_4[1] | _entries_barrier_1_io_y_ae)),
      (~(_r_array_T_4[0] | _entries_barrier_io_y_ae))
    )
    _io_resp_0_pf_ld_93 = cat(
      (bad_va_0 & cmd_read_0), (mux(cmd_read_0, _io_resp_0_pf_ld_92, lit(0, width: 7)) & _GEN_17)
    )
    io_resp_0_pf_ld <= reduce_or(_io_resp_0_pf_ld_93)
    _io_resp_0_pf_st_94 = cat(
      (~(_w_array_T_1[6] | _entries_barrier_6_io_y_ae)),
      (~(_w_array_T_1[5] | _entries_barrier_5_io_y_ae)),
      (~(_w_array_T_1[4] | _entries_barrier_4_io_y_ae)),
      (~(_w_array_T_1[3] | _entries_barrier_3_io_y_ae)),
      (~(_w_array_T_1[2] | _entries_barrier_2_io_y_ae)),
      (~(_w_array_T_1[1] | _entries_barrier_1_io_y_ae)),
      (~(_w_array_T_1[0] | _entries_barrier_io_y_ae))
    )
    _io_resp_0_pf_st_95 = cat(
      (bad_va_0 & cmd_write_0), (mux(cmd_write_0, _io_resp_0_pf_st_94, lit(0, width: 7)) & _GEN_17)
    )
    io_resp_0_pf_st <= reduce_or(_io_resp_0_pf_st_95)
    _io_resp_0_ae_ld_96 = cat(
      newEntry_pr.replicate(2), _normal_entries_barrier_5_io_y_pr, _normal_entries_barrier_4_io_y_pr,
      _normal_entries_barrier_3_io_y_pr, _normal_entries_barrier_2_io_y_pr,
      _normal_entries_barrier_1_io_y_pr, _normal_entries_barrier_io_y_pr
    )
    _io_resp_0_ae_ld_97 = (ae_valid_array_0 & mux(cmd_read_0, (ae_array_0 | (~(_io_resp_0_ae_ld_96 & _px_array_T_3))), lit(0, width: 8)))
    io_resp_0_ae_ld <= reduce_or((_io_resp_0_ae_ld_97 & hits_0))
    _io_resp_0_ae_st_98 = cat(
      newEntry_pw.replicate(2), _normal_entries_barrier_5_io_y_pw, _normal_entries_barrier_4_io_y_pw,
      _normal_entries_barrier_3_io_y_pw, _normal_entries_barrier_2_io_y_pw,
      _normal_entries_barrier_1_io_y_pw, _normal_entries_barrier_io_y_pw
    )
    _io_resp_0_ae_st_99 = cat(
      newEntry_pal.replicate(2), _normal_entries_barrier_5_io_y_pal,
      _normal_entries_barrier_4_io_y_pal, _normal_entries_barrier_3_io_y_pal,
      _normal_entries_barrier_2_io_y_pal, _normal_entries_barrier_1_io_y_pal,
      _normal_entries_barrier_io_y_pal
    )
    _io_resp_0_ae_st_100 = mux((((_cmd_write_T_5 | _cmd_write_T_6) | _cmd_write_T_7) | _cmd_write_T_8), (~(_io_resp_0_ae_st_99 | lrscAllowed_0)), lit(0, width: 8))
    _io_resp_0_ae_st_101 = (mux(cmd_write_0, (ae_array_0 | (~(_io_resp_0_ae_st_98 & _px_array_T_3))), lit(0, width: 8)) | _io_resp_0_ae_st_100)
    _io_resp_0_ae_st_102 = cat(
      newEntry_paa.replicate(2), _normal_entries_barrier_5_io_y_paa,
      _normal_entries_barrier_4_io_y_paa, _normal_entries_barrier_3_io_y_paa,
      _normal_entries_barrier_2_io_y_paa, _normal_entries_barrier_1_io_y_paa,
      _normal_entries_barrier_io_y_paa
    )
    _io_resp_0_ae_st_103 = mux(((((_cmd_write_T_12 | _cmd_write_T_13) | _cmd_write_T_14) | _cmd_write_T_15) | _cmd_write_T_16), (~(_io_resp_0_ae_st_102 | lrscAllowed_0)), lit(0, width: 8))
    io_resp_0_ae_st <= reduce_or(((ae_valid_array_0 & (_io_resp_0_ae_st_101 | _io_resp_0_ae_st_103)) & hits_0))
    io_resp_0_ma_ld <= reduce_or((mux((reduce_or(_GEN_16) & cmd_read_0), (~eff_array_0), lit(0, width: 8)) & hits_0))
    io_resp_0_ma_st <= reduce_or((mux((reduce_or(_GEN_16) & cmd_write_0), (~eff_array_0), lit(0, width: 8)) & hits_0))
    io_resp_0_cacheable <= reduce_or((lrscAllowed_0 & hits_0))
    io_ptw_req_valid <= io_ptw_req_valid_0
    io_ptw_req_bits_valid <= (~io_kill)
    io_ptw_req_bits_bits_addr <= r_refill_tag
    mpu_ppn_data_barrier_io_x_ppn <= special_entry_data_0[33..14]
    mpu_ppn_data_barrier_io_x_u <= special_entry_data_0[13]
    mpu_ppn_data_barrier_io_x_ae <= special_entry_data_0[11]
    mpu_ppn_data_barrier_io_x_sw <= special_entry_data_0[10]
    mpu_ppn_data_barrier_io_x_sx <= special_entry_data_0[9]
    mpu_ppn_data_barrier_io_x_sr <= special_entry_data_0[8]
    mpu_ppn_data_barrier_io_x_pw <= special_entry_data_0[7]
    mpu_ppn_data_barrier_io_x_pr <= special_entry_data_0[5]
    mpu_ppn_data_barrier_io_x_pal <= special_entry_data_0[4]
    mpu_ppn_data_barrier_io_x_paa <= special_entry_data_0[3]
    mpu_ppn_data_barrier_io_x_eff <= special_entry_data_0[2]
    mpu_ppn_data_barrier_io_x_c <= special_entry_data_0[1]
    pmp_0_io_prv <= mpu_priv_0[1..0]
    pmp_0_io_addr <= cat(mpu_ppn_0[19..0], io_req_0_bits_vaddr[11..0])
    ppn_data_barrier_io_x_ppn <= _ppn_data_WIRE_1[33..14]
    ppn_data_barrier_io_x_u <= _ppn_data_WIRE_1[13]
    ppn_data_barrier_io_x_ae <= _ppn_data_WIRE_1[11]
    ppn_data_barrier_io_x_sw <= _ppn_data_WIRE_1[10]
    ppn_data_barrier_io_x_sx <= _ppn_data_WIRE_1[9]
    ppn_data_barrier_io_x_sr <= _ppn_data_WIRE_1[8]
    ppn_data_barrier_io_x_pw <= _ppn_data_WIRE_1[7]
    ppn_data_barrier_io_x_pr <= _ppn_data_WIRE_1[5]
    ppn_data_barrier_io_x_pal <= _ppn_data_WIRE_1[4]
    ppn_data_barrier_io_x_paa <= _ppn_data_WIRE_1[3]
    ppn_data_barrier_io_x_eff <= _ppn_data_WIRE_1[2]
    ppn_data_barrier_io_x_c <= _ppn_data_WIRE_1[1]
    ppn_data_barrier_1_io_x_ppn <= _ppn_data_WIRE_3[33..14]
    ppn_data_barrier_1_io_x_u <= _ppn_data_WIRE_3[13]
    ppn_data_barrier_1_io_x_ae <= _ppn_data_WIRE_3[11]
    ppn_data_barrier_1_io_x_sw <= _ppn_data_WIRE_3[10]
    ppn_data_barrier_1_io_x_sx <= _ppn_data_WIRE_3[9]
    ppn_data_barrier_1_io_x_sr <= _ppn_data_WIRE_3[8]
    ppn_data_barrier_1_io_x_pw <= _ppn_data_WIRE_3[7]
    ppn_data_barrier_1_io_x_pr <= _ppn_data_WIRE_3[5]
    ppn_data_barrier_1_io_x_pal <= _ppn_data_WIRE_3[4]
    ppn_data_barrier_1_io_x_paa <= _ppn_data_WIRE_3[3]
    ppn_data_barrier_1_io_x_eff <= _ppn_data_WIRE_3[2]
    ppn_data_barrier_1_io_x_c <= _ppn_data_WIRE_3[1]
    ppn_data_barrier_2_io_x_ppn <= superpage_entries_0_data_0[33..14]
    ppn_data_barrier_2_io_x_u <= superpage_entries_0_data_0[13]
    ppn_data_barrier_2_io_x_ae <= superpage_entries_0_data_0[11]
    ppn_data_barrier_2_io_x_sw <= superpage_entries_0_data_0[10]
    ppn_data_barrier_2_io_x_sx <= superpage_entries_0_data_0[9]
    ppn_data_barrier_2_io_x_sr <= superpage_entries_0_data_0[8]
    ppn_data_barrier_2_io_x_pw <= superpage_entries_0_data_0[7]
    ppn_data_barrier_2_io_x_pr <= superpage_entries_0_data_0[5]
    ppn_data_barrier_2_io_x_pal <= superpage_entries_0_data_0[4]
    ppn_data_barrier_2_io_x_paa <= superpage_entries_0_data_0[3]
    ppn_data_barrier_2_io_x_eff <= superpage_entries_0_data_0[2]
    ppn_data_barrier_2_io_x_c <= superpage_entries_0_data_0[1]
    ppn_data_barrier_3_io_x_ppn <= superpage_entries_1_data_0[33..14]
    ppn_data_barrier_3_io_x_u <= superpage_entries_1_data_0[13]
    ppn_data_barrier_3_io_x_ae <= superpage_entries_1_data_0[11]
    ppn_data_barrier_3_io_x_sw <= superpage_entries_1_data_0[10]
    ppn_data_barrier_3_io_x_sx <= superpage_entries_1_data_0[9]
    ppn_data_barrier_3_io_x_sr <= superpage_entries_1_data_0[8]
    ppn_data_barrier_3_io_x_pw <= superpage_entries_1_data_0[7]
    ppn_data_barrier_3_io_x_pr <= superpage_entries_1_data_0[5]
    ppn_data_barrier_3_io_x_pal <= superpage_entries_1_data_0[4]
    ppn_data_barrier_3_io_x_paa <= superpage_entries_1_data_0[3]
    ppn_data_barrier_3_io_x_eff <= superpage_entries_1_data_0[2]
    ppn_data_barrier_3_io_x_c <= superpage_entries_1_data_0[1]
    ppn_data_barrier_4_io_x_ppn <= superpage_entries_2_data_0[33..14]
    ppn_data_barrier_4_io_x_u <= superpage_entries_2_data_0[13]
    ppn_data_barrier_4_io_x_ae <= superpage_entries_2_data_0[11]
    ppn_data_barrier_4_io_x_sw <= superpage_entries_2_data_0[10]
    ppn_data_barrier_4_io_x_sx <= superpage_entries_2_data_0[9]
    ppn_data_barrier_4_io_x_sr <= superpage_entries_2_data_0[8]
    ppn_data_barrier_4_io_x_pw <= superpage_entries_2_data_0[7]
    ppn_data_barrier_4_io_x_pr <= superpage_entries_2_data_0[5]
    ppn_data_barrier_4_io_x_pal <= superpage_entries_2_data_0[4]
    ppn_data_barrier_4_io_x_paa <= superpage_entries_2_data_0[3]
    ppn_data_barrier_4_io_x_eff <= superpage_entries_2_data_0[2]
    ppn_data_barrier_4_io_x_c <= superpage_entries_2_data_0[1]
    ppn_data_barrier_5_io_x_ppn <= superpage_entries_3_data_0[33..14]
    ppn_data_barrier_5_io_x_u <= superpage_entries_3_data_0[13]
    ppn_data_barrier_5_io_x_ae <= superpage_entries_3_data_0[11]
    ppn_data_barrier_5_io_x_sw <= superpage_entries_3_data_0[10]
    ppn_data_barrier_5_io_x_sx <= superpage_entries_3_data_0[9]
    ppn_data_barrier_5_io_x_sr <= superpage_entries_3_data_0[8]
    ppn_data_barrier_5_io_x_pw <= superpage_entries_3_data_0[7]
    ppn_data_barrier_5_io_x_pr <= superpage_entries_3_data_0[5]
    ppn_data_barrier_5_io_x_pal <= superpage_entries_3_data_0[4]
    ppn_data_barrier_5_io_x_paa <= superpage_entries_3_data_0[3]
    ppn_data_barrier_5_io_x_eff <= superpage_entries_3_data_0[2]
    ppn_data_barrier_5_io_x_c <= superpage_entries_3_data_0[1]
    ppn_data_barrier_6_io_x_ppn <= special_entry_data_0[33..14]
    ppn_data_barrier_6_io_x_u <= special_entry_data_0[13]
    ppn_data_barrier_6_io_x_ae <= special_entry_data_0[11]
    ppn_data_barrier_6_io_x_sw <= special_entry_data_0[10]
    ppn_data_barrier_6_io_x_sx <= special_entry_data_0[9]
    ppn_data_barrier_6_io_x_sr <= special_entry_data_0[8]
    ppn_data_barrier_6_io_x_pw <= special_entry_data_0[7]
    ppn_data_barrier_6_io_x_pr <= special_entry_data_0[5]
    ppn_data_barrier_6_io_x_pal <= special_entry_data_0[4]
    ppn_data_barrier_6_io_x_paa <= special_entry_data_0[3]
    ppn_data_barrier_6_io_x_eff <= special_entry_data_0[2]
    ppn_data_barrier_6_io_x_c <= special_entry_data_0[1]
    entries_barrier_io_x_ppn <= _ppn_data_WIRE_1[33..14]
    entries_barrier_io_x_u <= _ppn_data_WIRE_1[13]
    entries_barrier_io_x_ae <= _ppn_data_WIRE_1[11]
    entries_barrier_io_x_sw <= _ppn_data_WIRE_1[10]
    entries_barrier_io_x_sx <= _ppn_data_WIRE_1[9]
    entries_barrier_io_x_sr <= _ppn_data_WIRE_1[8]
    entries_barrier_io_x_pw <= _ppn_data_WIRE_1[7]
    entries_barrier_io_x_pr <= _ppn_data_WIRE_1[5]
    entries_barrier_io_x_pal <= _ppn_data_WIRE_1[4]
    entries_barrier_io_x_paa <= _ppn_data_WIRE_1[3]
    entries_barrier_io_x_eff <= _ppn_data_WIRE_1[2]
    entries_barrier_io_x_c <= _ppn_data_WIRE_1[1]
    entries_barrier_1_io_x_ppn <= _ppn_data_WIRE_3[33..14]
    entries_barrier_1_io_x_u <= _ppn_data_WIRE_3[13]
    entries_barrier_1_io_x_ae <= _ppn_data_WIRE_3[11]
    entries_barrier_1_io_x_sw <= _ppn_data_WIRE_3[10]
    entries_barrier_1_io_x_sx <= _ppn_data_WIRE_3[9]
    entries_barrier_1_io_x_sr <= _ppn_data_WIRE_3[8]
    entries_barrier_1_io_x_pw <= _ppn_data_WIRE_3[7]
    entries_barrier_1_io_x_pr <= _ppn_data_WIRE_3[5]
    entries_barrier_1_io_x_pal <= _ppn_data_WIRE_3[4]
    entries_barrier_1_io_x_paa <= _ppn_data_WIRE_3[3]
    entries_barrier_1_io_x_eff <= _ppn_data_WIRE_3[2]
    entries_barrier_1_io_x_c <= _ppn_data_WIRE_3[1]
    entries_barrier_2_io_x_ppn <= superpage_entries_0_data_0[33..14]
    entries_barrier_2_io_x_u <= superpage_entries_0_data_0[13]
    entries_barrier_2_io_x_ae <= superpage_entries_0_data_0[11]
    entries_barrier_2_io_x_sw <= superpage_entries_0_data_0[10]
    entries_barrier_2_io_x_sx <= superpage_entries_0_data_0[9]
    entries_barrier_2_io_x_sr <= superpage_entries_0_data_0[8]
    entries_barrier_2_io_x_pw <= superpage_entries_0_data_0[7]
    entries_barrier_2_io_x_pr <= superpage_entries_0_data_0[5]
    entries_barrier_2_io_x_pal <= superpage_entries_0_data_0[4]
    entries_barrier_2_io_x_paa <= superpage_entries_0_data_0[3]
    entries_barrier_2_io_x_eff <= superpage_entries_0_data_0[2]
    entries_barrier_2_io_x_c <= superpage_entries_0_data_0[1]
    entries_barrier_3_io_x_ppn <= superpage_entries_1_data_0[33..14]
    entries_barrier_3_io_x_u <= superpage_entries_1_data_0[13]
    entries_barrier_3_io_x_ae <= superpage_entries_1_data_0[11]
    entries_barrier_3_io_x_sw <= superpage_entries_1_data_0[10]
    entries_barrier_3_io_x_sx <= superpage_entries_1_data_0[9]
    entries_barrier_3_io_x_sr <= superpage_entries_1_data_0[8]
    entries_barrier_3_io_x_pw <= superpage_entries_1_data_0[7]
    entries_barrier_3_io_x_pr <= superpage_entries_1_data_0[5]
    entries_barrier_3_io_x_pal <= superpage_entries_1_data_0[4]
    entries_barrier_3_io_x_paa <= superpage_entries_1_data_0[3]
    entries_barrier_3_io_x_eff <= superpage_entries_1_data_0[2]
    entries_barrier_3_io_x_c <= superpage_entries_1_data_0[1]
    entries_barrier_4_io_x_ppn <= superpage_entries_2_data_0[33..14]
    entries_barrier_4_io_x_u <= superpage_entries_2_data_0[13]
    entries_barrier_4_io_x_ae <= superpage_entries_2_data_0[11]
    entries_barrier_4_io_x_sw <= superpage_entries_2_data_0[10]
    entries_barrier_4_io_x_sx <= superpage_entries_2_data_0[9]
    entries_barrier_4_io_x_sr <= superpage_entries_2_data_0[8]
    entries_barrier_4_io_x_pw <= superpage_entries_2_data_0[7]
    entries_barrier_4_io_x_pr <= superpage_entries_2_data_0[5]
    entries_barrier_4_io_x_pal <= superpage_entries_2_data_0[4]
    entries_barrier_4_io_x_paa <= superpage_entries_2_data_0[3]
    entries_barrier_4_io_x_eff <= superpage_entries_2_data_0[2]
    entries_barrier_4_io_x_c <= superpage_entries_2_data_0[1]
    entries_barrier_5_io_x_ppn <= superpage_entries_3_data_0[33..14]
    entries_barrier_5_io_x_u <= superpage_entries_3_data_0[13]
    entries_barrier_5_io_x_ae <= superpage_entries_3_data_0[11]
    entries_barrier_5_io_x_sw <= superpage_entries_3_data_0[10]
    entries_barrier_5_io_x_sx <= superpage_entries_3_data_0[9]
    entries_barrier_5_io_x_sr <= superpage_entries_3_data_0[8]
    entries_barrier_5_io_x_pw <= superpage_entries_3_data_0[7]
    entries_barrier_5_io_x_pr <= superpage_entries_3_data_0[5]
    entries_barrier_5_io_x_pal <= superpage_entries_3_data_0[4]
    entries_barrier_5_io_x_paa <= superpage_entries_3_data_0[3]
    entries_barrier_5_io_x_eff <= superpage_entries_3_data_0[2]
    entries_barrier_5_io_x_c <= superpage_entries_3_data_0[1]
    entries_barrier_6_io_x_ppn <= special_entry_data_0[33..14]
    entries_barrier_6_io_x_u <= special_entry_data_0[13]
    entries_barrier_6_io_x_ae <= special_entry_data_0[11]
    entries_barrier_6_io_x_sw <= special_entry_data_0[10]
    entries_barrier_6_io_x_sx <= special_entry_data_0[9]
    entries_barrier_6_io_x_sr <= special_entry_data_0[8]
    entries_barrier_6_io_x_pw <= special_entry_data_0[7]
    entries_barrier_6_io_x_pr <= special_entry_data_0[5]
    entries_barrier_6_io_x_pal <= special_entry_data_0[4]
    entries_barrier_6_io_x_paa <= special_entry_data_0[3]
    entries_barrier_6_io_x_eff <= special_entry_data_0[2]
    entries_barrier_6_io_x_c <= special_entry_data_0[1]
    normal_entries_barrier_io_x_ppn <= _ppn_data_WIRE_1[33..14]
    normal_entries_barrier_io_x_u <= _ppn_data_WIRE_1[13]
    normal_entries_barrier_io_x_ae <= _ppn_data_WIRE_1[11]
    normal_entries_barrier_io_x_sw <= _ppn_data_WIRE_1[10]
    normal_entries_barrier_io_x_sx <= _ppn_data_WIRE_1[9]
    normal_entries_barrier_io_x_sr <= _ppn_data_WIRE_1[8]
    normal_entries_barrier_io_x_pw <= _ppn_data_WIRE_1[7]
    normal_entries_barrier_io_x_pr <= _ppn_data_WIRE_1[5]
    normal_entries_barrier_io_x_pal <= _ppn_data_WIRE_1[4]
    normal_entries_barrier_io_x_paa <= _ppn_data_WIRE_1[3]
    normal_entries_barrier_io_x_eff <= _ppn_data_WIRE_1[2]
    normal_entries_barrier_io_x_c <= _ppn_data_WIRE_1[1]
    normal_entries_barrier_1_io_x_ppn <= _ppn_data_WIRE_3[33..14]
    normal_entries_barrier_1_io_x_u <= _ppn_data_WIRE_3[13]
    normal_entries_barrier_1_io_x_ae <= _ppn_data_WIRE_3[11]
    normal_entries_barrier_1_io_x_sw <= _ppn_data_WIRE_3[10]
    normal_entries_barrier_1_io_x_sx <= _ppn_data_WIRE_3[9]
    normal_entries_barrier_1_io_x_sr <= _ppn_data_WIRE_3[8]
    normal_entries_barrier_1_io_x_pw <= _ppn_data_WIRE_3[7]
    normal_entries_barrier_1_io_x_pr <= _ppn_data_WIRE_3[5]
    normal_entries_barrier_1_io_x_pal <= _ppn_data_WIRE_3[4]
    normal_entries_barrier_1_io_x_paa <= _ppn_data_WIRE_3[3]
    normal_entries_barrier_1_io_x_eff <= _ppn_data_WIRE_3[2]
    normal_entries_barrier_1_io_x_c <= _ppn_data_WIRE_3[1]
    normal_entries_barrier_2_io_x_ppn <= superpage_entries_0_data_0[33..14]
    normal_entries_barrier_2_io_x_u <= superpage_entries_0_data_0[13]
    normal_entries_barrier_2_io_x_ae <= superpage_entries_0_data_0[11]
    normal_entries_barrier_2_io_x_sw <= superpage_entries_0_data_0[10]
    normal_entries_barrier_2_io_x_sx <= superpage_entries_0_data_0[9]
    normal_entries_barrier_2_io_x_sr <= superpage_entries_0_data_0[8]
    normal_entries_barrier_2_io_x_pw <= superpage_entries_0_data_0[7]
    normal_entries_barrier_2_io_x_pr <= superpage_entries_0_data_0[5]
    normal_entries_barrier_2_io_x_pal <= superpage_entries_0_data_0[4]
    normal_entries_barrier_2_io_x_paa <= superpage_entries_0_data_0[3]
    normal_entries_barrier_2_io_x_eff <= superpage_entries_0_data_0[2]
    normal_entries_barrier_2_io_x_c <= superpage_entries_0_data_0[1]
    normal_entries_barrier_3_io_x_ppn <= superpage_entries_1_data_0[33..14]
    normal_entries_barrier_3_io_x_u <= superpage_entries_1_data_0[13]
    normal_entries_barrier_3_io_x_ae <= superpage_entries_1_data_0[11]
    normal_entries_barrier_3_io_x_sw <= superpage_entries_1_data_0[10]
    normal_entries_barrier_3_io_x_sx <= superpage_entries_1_data_0[9]
    normal_entries_barrier_3_io_x_sr <= superpage_entries_1_data_0[8]
    normal_entries_barrier_3_io_x_pw <= superpage_entries_1_data_0[7]
    normal_entries_barrier_3_io_x_pr <= superpage_entries_1_data_0[5]
    normal_entries_barrier_3_io_x_pal <= superpage_entries_1_data_0[4]
    normal_entries_barrier_3_io_x_paa <= superpage_entries_1_data_0[3]
    normal_entries_barrier_3_io_x_eff <= superpage_entries_1_data_0[2]
    normal_entries_barrier_3_io_x_c <= superpage_entries_1_data_0[1]
    normal_entries_barrier_4_io_x_ppn <= superpage_entries_2_data_0[33..14]
    normal_entries_barrier_4_io_x_u <= superpage_entries_2_data_0[13]
    normal_entries_barrier_4_io_x_ae <= superpage_entries_2_data_0[11]
    normal_entries_barrier_4_io_x_sw <= superpage_entries_2_data_0[10]
    normal_entries_barrier_4_io_x_sx <= superpage_entries_2_data_0[9]
    normal_entries_barrier_4_io_x_sr <= superpage_entries_2_data_0[8]
    normal_entries_barrier_4_io_x_pw <= superpage_entries_2_data_0[7]
    normal_entries_barrier_4_io_x_pr <= superpage_entries_2_data_0[5]
    normal_entries_barrier_4_io_x_pal <= superpage_entries_2_data_0[4]
    normal_entries_barrier_4_io_x_paa <= superpage_entries_2_data_0[3]
    normal_entries_barrier_4_io_x_eff <= superpage_entries_2_data_0[2]
    normal_entries_barrier_4_io_x_c <= superpage_entries_2_data_0[1]
    normal_entries_barrier_5_io_x_ppn <= superpage_entries_3_data_0[33..14]
    normal_entries_barrier_5_io_x_u <= superpage_entries_3_data_0[13]
    normal_entries_barrier_5_io_x_ae <= superpage_entries_3_data_0[11]
    normal_entries_barrier_5_io_x_sw <= superpage_entries_3_data_0[10]
    normal_entries_barrier_5_io_x_sx <= superpage_entries_3_data_0[9]
    normal_entries_barrier_5_io_x_sr <= superpage_entries_3_data_0[8]
    normal_entries_barrier_5_io_x_pw <= superpage_entries_3_data_0[7]
    normal_entries_barrier_5_io_x_pr <= superpage_entries_3_data_0[5]
    normal_entries_barrier_5_io_x_pal <= superpage_entries_3_data_0[4]
    normal_entries_barrier_5_io_x_paa <= superpage_entries_3_data_0[3]
    normal_entries_barrier_5_io_x_eff <= superpage_entries_3_data_0[2]
    normal_entries_barrier_5_io_x_c <= superpage_entries_3_data_0[1]
  end
end
