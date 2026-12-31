# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/PTW.sv:64 (fixed configuration)
class Ptw < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "PTW"
  end

  input :clock
  input :reset
  output :io_requestor_0_req_ready
  input :io_requestor_0_req_valid
  input :io_requestor_0_req_bits_valid
  input :io_requestor_0_req_bits_bits_addr, width: 27
  output :io_requestor_0_resp_valid
  output :io_requestor_0_resp_bits_ae_final
  output :io_requestor_0_resp_bits_pte_ppn, width: 44
  output :io_requestor_0_resp_bits_pte_d
  output :io_requestor_0_resp_bits_pte_a
  output :io_requestor_0_resp_bits_pte_g
  output :io_requestor_0_resp_bits_pte_u
  output :io_requestor_0_resp_bits_pte_x
  output :io_requestor_0_resp_bits_pte_w
  output :io_requestor_0_resp_bits_pte_r
  output :io_requestor_0_resp_bits_pte_v
  output :io_requestor_0_resp_bits_level, width: 2
  output :io_requestor_0_resp_bits_homogeneous
  output :io_requestor_0_ptbr_mode, width: 4
  output :io_requestor_0_status_debug
  output :io_requestor_0_status_dprv, width: 2
  output :io_requestor_0_status_mxr
  output :io_requestor_0_status_sum
  output :io_requestor_0_pmp_0_cfg_l
  output :io_requestor_0_pmp_0_cfg_a, width: 2
  output :io_requestor_0_pmp_0_cfg_x
  output :io_requestor_0_pmp_0_cfg_w
  output :io_requestor_0_pmp_0_cfg_r
  output :io_requestor_0_pmp_0_addr, width: 30
  output :io_requestor_0_pmp_0_mask, width: 32
  output :io_requestor_0_pmp_1_cfg_l
  output :io_requestor_0_pmp_1_cfg_a, width: 2
  output :io_requestor_0_pmp_1_cfg_x
  output :io_requestor_0_pmp_1_cfg_w
  output :io_requestor_0_pmp_1_cfg_r
  output :io_requestor_0_pmp_1_addr, width: 30
  output :io_requestor_0_pmp_1_mask, width: 32
  output :io_requestor_0_pmp_2_cfg_l
  output :io_requestor_0_pmp_2_cfg_a, width: 2
  output :io_requestor_0_pmp_2_cfg_x
  output :io_requestor_0_pmp_2_cfg_w
  output :io_requestor_0_pmp_2_cfg_r
  output :io_requestor_0_pmp_2_addr, width: 30
  output :io_requestor_0_pmp_2_mask, width: 32
  output :io_requestor_0_pmp_3_cfg_l
  output :io_requestor_0_pmp_3_cfg_a, width: 2
  output :io_requestor_0_pmp_3_cfg_x
  output :io_requestor_0_pmp_3_cfg_w
  output :io_requestor_0_pmp_3_cfg_r
  output :io_requestor_0_pmp_3_addr, width: 30
  output :io_requestor_0_pmp_3_mask, width: 32
  output :io_requestor_0_pmp_4_cfg_l
  output :io_requestor_0_pmp_4_cfg_a, width: 2
  output :io_requestor_0_pmp_4_cfg_x
  output :io_requestor_0_pmp_4_cfg_w
  output :io_requestor_0_pmp_4_cfg_r
  output :io_requestor_0_pmp_4_addr, width: 30
  output :io_requestor_0_pmp_4_mask, width: 32
  output :io_requestor_0_pmp_5_cfg_l
  output :io_requestor_0_pmp_5_cfg_a, width: 2
  output :io_requestor_0_pmp_5_cfg_x
  output :io_requestor_0_pmp_5_cfg_w
  output :io_requestor_0_pmp_5_cfg_r
  output :io_requestor_0_pmp_5_addr, width: 30
  output :io_requestor_0_pmp_5_mask, width: 32
  output :io_requestor_0_pmp_6_cfg_l
  output :io_requestor_0_pmp_6_cfg_a, width: 2
  output :io_requestor_0_pmp_6_cfg_x
  output :io_requestor_0_pmp_6_cfg_w
  output :io_requestor_0_pmp_6_cfg_r
  output :io_requestor_0_pmp_6_addr, width: 30
  output :io_requestor_0_pmp_6_mask, width: 32
  output :io_requestor_0_pmp_7_cfg_l
  output :io_requestor_0_pmp_7_cfg_a, width: 2
  output :io_requestor_0_pmp_7_cfg_x
  output :io_requestor_0_pmp_7_cfg_w
  output :io_requestor_0_pmp_7_cfg_r
  output :io_requestor_0_pmp_7_addr, width: 30
  output :io_requestor_0_pmp_7_mask, width: 32
  output :io_requestor_1_req_ready
  input :io_requestor_1_req_valid
  input :io_requestor_1_req_bits_bits_addr, width: 27
  input :io_requestor_1_req_bits_bits_need_gpa
  output :io_requestor_1_resp_valid
  output :io_requestor_1_resp_bits_ae_ptw
  output :io_requestor_1_resp_bits_ae_final
  output :io_requestor_1_resp_bits_pf
  output :io_requestor_1_resp_bits_gf
  output :io_requestor_1_resp_bits_hr
  output :io_requestor_1_resp_bits_hw
  output :io_requestor_1_resp_bits_hx
  output :io_requestor_1_resp_bits_pte_ppn, width: 44
  output :io_requestor_1_resp_bits_pte_d
  output :io_requestor_1_resp_bits_pte_a
  output :io_requestor_1_resp_bits_pte_g
  output :io_requestor_1_resp_bits_pte_u
  output :io_requestor_1_resp_bits_pte_x
  output :io_requestor_1_resp_bits_pte_w
  output :io_requestor_1_resp_bits_pte_r
  output :io_requestor_1_resp_bits_pte_v
  output :io_requestor_1_resp_bits_level, width: 2
  output :io_requestor_1_resp_bits_homogeneous
  output :io_requestor_1_ptbr_mode, width: 4
  output :io_requestor_1_status_debug
  output :io_requestor_1_status_prv, width: 2
  output :io_requestor_1_pmp_0_cfg_l
  output :io_requestor_1_pmp_0_cfg_a, width: 2
  output :io_requestor_1_pmp_0_cfg_x
  output :io_requestor_1_pmp_0_cfg_w
  output :io_requestor_1_pmp_0_cfg_r
  output :io_requestor_1_pmp_0_addr, width: 30
  output :io_requestor_1_pmp_0_mask, width: 32
  output :io_requestor_1_pmp_1_cfg_l
  output :io_requestor_1_pmp_1_cfg_a, width: 2
  output :io_requestor_1_pmp_1_cfg_x
  output :io_requestor_1_pmp_1_cfg_w
  output :io_requestor_1_pmp_1_cfg_r
  output :io_requestor_1_pmp_1_addr, width: 30
  output :io_requestor_1_pmp_1_mask, width: 32
  output :io_requestor_1_pmp_2_cfg_l
  output :io_requestor_1_pmp_2_cfg_a, width: 2
  output :io_requestor_1_pmp_2_cfg_x
  output :io_requestor_1_pmp_2_cfg_w
  output :io_requestor_1_pmp_2_cfg_r
  output :io_requestor_1_pmp_2_addr, width: 30
  output :io_requestor_1_pmp_2_mask, width: 32
  output :io_requestor_1_pmp_3_cfg_l
  output :io_requestor_1_pmp_3_cfg_a, width: 2
  output :io_requestor_1_pmp_3_cfg_x
  output :io_requestor_1_pmp_3_cfg_w
  output :io_requestor_1_pmp_3_cfg_r
  output :io_requestor_1_pmp_3_addr, width: 30
  output :io_requestor_1_pmp_3_mask, width: 32
  output :io_requestor_1_pmp_4_cfg_l
  output :io_requestor_1_pmp_4_cfg_a, width: 2
  output :io_requestor_1_pmp_4_cfg_x
  output :io_requestor_1_pmp_4_cfg_w
  output :io_requestor_1_pmp_4_cfg_r
  output :io_requestor_1_pmp_4_addr, width: 30
  output :io_requestor_1_pmp_4_mask, width: 32
  output :io_requestor_1_pmp_5_cfg_l
  output :io_requestor_1_pmp_5_cfg_a, width: 2
  output :io_requestor_1_pmp_5_cfg_x
  output :io_requestor_1_pmp_5_cfg_w
  output :io_requestor_1_pmp_5_cfg_r
  output :io_requestor_1_pmp_5_addr, width: 30
  output :io_requestor_1_pmp_5_mask, width: 32
  output :io_requestor_1_pmp_6_cfg_l
  output :io_requestor_1_pmp_6_cfg_a, width: 2
  output :io_requestor_1_pmp_6_cfg_x
  output :io_requestor_1_pmp_6_cfg_w
  output :io_requestor_1_pmp_6_cfg_r
  output :io_requestor_1_pmp_6_addr, width: 30
  output :io_requestor_1_pmp_6_mask, width: 32
  output :io_requestor_1_pmp_7_cfg_l
  output :io_requestor_1_pmp_7_cfg_a, width: 2
  output :io_requestor_1_pmp_7_cfg_x
  output :io_requestor_1_pmp_7_cfg_w
  output :io_requestor_1_pmp_7_cfg_r
  output :io_requestor_1_pmp_7_addr, width: 30
  output :io_requestor_1_pmp_7_mask, width: 32
  input :io_mem_req_ready
  output :io_mem_req_valid
  output :io_mem_req_bits_addr, width: 40
  output :io_mem_s1_kill
  input :io_mem_s2_nack
  input :io_mem_resp_valid
  input :io_mem_resp_bits_data, width: 64
  input :io_mem_s2_xcpt_ae_ld
  input :io_dpath_ptbr_mode, width: 4
  input :io_dpath_ptbr_ppn, width: 44
  input :io_dpath_sfence_valid
  input :io_dpath_sfence_bits_rs1
  input :io_dpath_sfence_bits_rs2
  input :io_dpath_sfence_bits_addr, width: 39
  input :io_dpath_status_debug
  input :io_dpath_status_dprv, width: 2
  input :io_dpath_status_prv, width: 2
  input :io_dpath_status_mxr
  input :io_dpath_status_sum
  input :io_dpath_pmp_0_cfg_l
  input :io_dpath_pmp_0_cfg_a, width: 2
  input :io_dpath_pmp_0_cfg_x
  input :io_dpath_pmp_0_cfg_w
  input :io_dpath_pmp_0_cfg_r
  input :io_dpath_pmp_0_addr, width: 30
  input :io_dpath_pmp_0_mask, width: 32
  input :io_dpath_pmp_1_cfg_l
  input :io_dpath_pmp_1_cfg_a, width: 2
  input :io_dpath_pmp_1_cfg_x
  input :io_dpath_pmp_1_cfg_w
  input :io_dpath_pmp_1_cfg_r
  input :io_dpath_pmp_1_addr, width: 30
  input :io_dpath_pmp_1_mask, width: 32
  input :io_dpath_pmp_2_cfg_l
  input :io_dpath_pmp_2_cfg_a, width: 2
  input :io_dpath_pmp_2_cfg_x
  input :io_dpath_pmp_2_cfg_w
  input :io_dpath_pmp_2_cfg_r
  input :io_dpath_pmp_2_addr, width: 30
  input :io_dpath_pmp_2_mask, width: 32
  input :io_dpath_pmp_3_cfg_l
  input :io_dpath_pmp_3_cfg_a, width: 2
  input :io_dpath_pmp_3_cfg_x
  input :io_dpath_pmp_3_cfg_w
  input :io_dpath_pmp_3_cfg_r
  input :io_dpath_pmp_3_addr, width: 30
  input :io_dpath_pmp_3_mask, width: 32
  input :io_dpath_pmp_4_cfg_l
  input :io_dpath_pmp_4_cfg_a, width: 2
  input :io_dpath_pmp_4_cfg_x
  input :io_dpath_pmp_4_cfg_w
  input :io_dpath_pmp_4_cfg_r
  input :io_dpath_pmp_4_addr, width: 30
  input :io_dpath_pmp_4_mask, width: 32
  input :io_dpath_pmp_5_cfg_l
  input :io_dpath_pmp_5_cfg_a, width: 2
  input :io_dpath_pmp_5_cfg_x
  input :io_dpath_pmp_5_cfg_w
  input :io_dpath_pmp_5_cfg_r
  input :io_dpath_pmp_5_addr, width: 30
  input :io_dpath_pmp_5_mask, width: 32
  input :io_dpath_pmp_6_cfg_l
  input :io_dpath_pmp_6_cfg_a, width: 2
  input :io_dpath_pmp_6_cfg_x
  input :io_dpath_pmp_6_cfg_w
  input :io_dpath_pmp_6_cfg_r
  input :io_dpath_pmp_6_addr, width: 30
  input :io_dpath_pmp_6_mask, width: 32
  input :io_dpath_pmp_7_cfg_l
  input :io_dpath_pmp_7_cfg_a, width: 2
  input :io_dpath_pmp_7_cfg_x
  input :io_dpath_pmp_7_cfg_w
  input :io_dpath_pmp_7_cfg_r
  input :io_dpath_pmp_7_addr, width: 30
  input :io_dpath_pmp_7_mask, width: 32
  output :io_dpath_perf_l2miss

  wire :_s1_rdata_T, width: 9
  wire :readEnable
  wire :writeEnable
  wire :writeAddr, width: 9
  wire :l2_refill
  wire :_r_pte_barrier_io_y_ppn, width: 44
  wire :_r_pte_barrier_io_y_d
  wire :_r_pte_barrier_io_y_a
  wire :_r_pte_barrier_io_y_g
  wire :_r_pte_barrier_io_y_u
  wire :_r_pte_barrier_io_y_x
  wire :_r_pte_barrier_io_y_w
  wire :_r_pte_barrier_io_y_r
  wire :_r_pte_barrier_io_y_v
  wire :_state_barrier_io_y, width: 3
  wire :_l2_tlb_ram_0_RW0_rdata, width: 45
  wire :_arb_io_out_valid
  wire :_arb_io_out_bits_valid
  wire :_arb_io_out_bits_bits_addr, width: 27
  wire :_arb_io_out_bits_bits_need_gpa
  wire :_arb_io_chosen, width: 2
  wire :state, width: 3
  wire :_arb_io_out_ready_T
  wire :arb_io_out_ready
  wire :resp_valid_0
  wire :resp_valid_1
  wire :invalidated
  wire :count, width: 2
  wire :resp_ae_ptw
  wire :resp_ae_final
  wire :resp_pf
  wire :resp_gf
  wire :resp_hr
  wire :resp_hw
  wire :resp_hx
  wire :r_req_addr, width: 27
  wire :r_req_need_gpa
  wire :r_req_dest, width: 2
  wire :r_pte_ppn, width: 44
  wire :r_pte_d
  wire :r_pte_a
  wire :r_pte_g
  wire :r_pte_u
  wire :r_pte_x
  wire :r_pte_w
  wire :r_pte_r
  wire :r_pte_v
  wire :stage2
  wire :mem_resp_valid
  wire :mem_resp_data, width: 64
  wire :pte_v
  wire :_resp_ae_ptw_T_13
  wire :traverse
  wire :_leaf_T_5
  wire :_leaf_T_8
  wire :_GEN
  wire :pte_addr_vpn_idx, width: 9
  wire :state_reg, width: 7
  wire :valid, width: 8
  wire :tags_0, width: 32
  wire :tags_1, width: 32
  wire :tags_2, width: 32
  wire :tags_3, width: 32
  wire :tags_4, width: 32
  wire :tags_5, width: 32
  wire :tags_6, width: 32
  wire :tags_7, width: 32
  wire :data_0, width: 20
  wire :data_1, width: 20
  wire :data_2, width: 20
  wire :data_3, width: 20
  wire :data_4, width: 20
  wire :data_5, width: 20
  wire :data_6, width: 20
  wire :data_7, width: 20
  wire :_GEN_0, width: 32
  wire :_hits_T
  wire :_hits_T_1
  wire :_hits_T_2
  wire :_hits_T_3
  wire :_hits_T_4
  wire :_hits_T_5
  wire :_hits_T_6
  wire :_hits_T_7
  wire :hits, width: 8
  wire :pte_cache_hit
  wire :_r_pte_T_6
  wire :pte_hit
  wire :g_0, width: 512
  wire :valid_2_0, width: 512
  wire :_r_pte_T_25
  wire :s1_valid
  wire :s2_valid
  wire :r_2, width: 45
  wire :s2_valid_vec
  wire :s2_g_vec_0
  wire :l2_error
  wire :s2_hit_vec_0
  wire :l2_hit
  wire :_pmpHomogeneous_T, width: 56
  wire :_GEN_1, width: 30
  wire :_GEN_2, width: 32
  wire :_GEN_3, width: 28
  wire :_GEN_4, width: 56
  wire :pmpHomogeneous_pgMask, width: 32
  wire :_GEN_5, width: 56
  wire :pmpHomogeneous_pgMask_1, width: 32
  wire :_GEN_6, width: 32
  wire :_GEN_7, width: 56
  wire :pmpHomogeneous_pgMask_2, width: 32
  wire :_GEN_8, width: 32
  wire :_GEN_9, width: 56
  wire :pmpHomogeneous_pgMask_3, width: 32
  wire :_GEN_10, width: 32
  wire :_GEN_11, width: 56
  wire :pmpHomogeneous_pgMask_4, width: 32
  wire :_GEN_12, width: 32
  wire :_GEN_13, width: 56
  wire :pmpHomogeneous_pgMask_5, width: 32
  wire :_GEN_14, width: 32
  wire :_GEN_15, width: 56
  wire :pmpHomogeneous_pgMask_6, width: 32
  wire :_GEN_16, width: 32
  wire :pmpHomogeneous_pgMask_7, width: 32
  wire :_GEN_17, width: 32
  wire :homogeneous
  wire :_GEN_18
  wire :_GEN_19
  wire :_GEN_20
  wire :_GEN_21, width: 24
  wire :_r_pte_T_3
  wire :_r_pte_T_7
  wire :_GEN_22
  wire :_GEN_23
  wire :hi, width: 4
  wire :_GEN_24, width: 3
  wire :_state_reg_T_29
  wire :_GEN_25
  wire :_r_T_11, width: 7
  wire :r, width: 3
  wire :_GEN_26, width: 512
  wire :mask, width: 512
  wire :_GEN_27
  wire :_GEN_28
  wire :_GEN_29
  wire :_GEN_30
  wire :_GEN_31
  wire :_GEN_32
  wire :_gf_T_10
  wire :_ae_T
  wire :pf
  wire :_GEN_33
  wire :_r_valid_vec_T, width: 512
  wire :_s2_g_vec_T, width: 512
  wire :l2_tlb_ram_0_RW0_addr, width: 9
  wire :l2_tlb_ram_0_RW0_en
  wire :l2_tlb_ram_0_RW0_wdata, width: 45
  wire :state_barrier_io_x, width: 3
  wire :r_pte_barrier_io_x_ppn, width: 44
  wire :r_pte_barrier_io_x_d
  wire :r_pte_barrier_io_x_a
  wire :r_pte_barrier_io_x_g
  wire :r_pte_barrier_io_x_u
  wire :r_pte_barrier_io_x_x
  wire :r_pte_barrier_io_x_w
  wire :r_pte_barrier_io_x_r
  wire :r_pte_barrier_io_x_v

  instance :arb, Arbiter3ValidPtwReq
  port [:arb, :io_in_0_ready] => :io_requestor_0_req_ready
  port :io_requestor_0_req_valid => [:arb, :io_in_0_valid]
  port :io_requestor_0_req_bits_valid => [:arb, :io_in_0_bits_valid]
  port :io_requestor_0_req_bits_bits_addr => [:arb, :io_in_0_bits_bits_addr]
  port [:arb, :io_in_1_ready] => :io_requestor_1_req_ready
  port :io_requestor_1_req_valid => [:arb, :io_in_1_valid]
  port :io_requestor_1_req_bits_bits_addr => [:arb, :io_in_1_bits_bits_addr]
  port :io_requestor_1_req_bits_bits_need_gpa => [:arb, :io_in_1_bits_bits_need_gpa]
  port :arb_io_out_ready => [:arb, :io_out_ready]
  port [:arb, :io_out_valid] => :_arb_io_out_valid
  port [:arb, :io_out_bits_valid] => :_arb_io_out_bits_valid
  port [:arb, :io_out_bits_bits_addr] => :_arb_io_out_bits_bits_addr
  port [:arb, :io_out_bits_bits_need_gpa] => :_arb_io_out_bits_bits_need_gpa
  port [:arb, :io_chosen] => :_arb_io_chosen

  instance :l2_tlb_ram_0, L2TlbRam0
  port :l2_tlb_ram_0_RW0_addr => [:l2_tlb_ram_0, :RW0_addr]
  port :l2_tlb_ram_0_RW0_en => [:l2_tlb_ram_0, :RW0_en]
  port :clock => [:l2_tlb_ram_0, :RW0_clk]
  port :l2_refill => [:l2_tlb_ram_0, :RW0_wmode]
  port :l2_tlb_ram_0_RW0_wdata => [:l2_tlb_ram_0, :RW0_wdata]
  port [:l2_tlb_ram_0, :RW0_rdata] => :_l2_tlb_ram_0_RW0_rdata

  instance :state_barrier, OptimizationBarrierUInt
  port :state_barrier_io_x => [:state_barrier, :io_x]
  port [:state_barrier, :io_y] => :_state_barrier_io_y

  instance :r_pte_barrier, OptimizationBarrierPte
  port :r_pte_barrier_io_x_ppn => [:r_pte_barrier, :io_x_ppn]
  port :r_pte_barrier_io_x_d => [:r_pte_barrier, :io_x_d]
  port :r_pte_barrier_io_x_a => [:r_pte_barrier, :io_x_a]
  port :r_pte_barrier_io_x_g => [:r_pte_barrier, :io_x_g]
  port :r_pte_barrier_io_x_u => [:r_pte_barrier, :io_x_u]
  port :r_pte_barrier_io_x_x => [:r_pte_barrier, :io_x_x]
  port :r_pte_barrier_io_x_w => [:r_pte_barrier, :io_x_w]
  port :r_pte_barrier_io_x_r => [:r_pte_barrier, :io_x_r]
  port :r_pte_barrier_io_x_v => [:r_pte_barrier, :io_x_v]
  port [:r_pte_barrier, :io_y_ppn] => :_r_pte_barrier_io_y_ppn
  port [:r_pte_barrier, :io_y_d] => :_r_pte_barrier_io_y_d
  port [:r_pte_barrier, :io_y_a] => :_r_pte_barrier_io_y_a
  port [:r_pte_barrier, :io_y_g] => :_r_pte_barrier_io_y_g
  port [:r_pte_barrier, :io_y_u] => :_r_pte_barrier_io_y_u
  port [:r_pte_barrier, :io_y_x] => :_r_pte_barrier_io_y_x
  port [:r_pte_barrier, :io_y_w] => :_r_pte_barrier_io_y_w
  port [:r_pte_barrier, :io_y_r] => :_r_pte_barrier_io_y_r
  port [:r_pte_barrier, :io_y_v] => :_r_pte_barrier_io_y_v

  sequential clock: :clock do
    state <= mux(reset, lit(0, width: 3), _state_barrier_io_y)
    _state_reg_1 = cat(
      (~reduce_or(_GEN_24[2..1])), mux(reduce_or(_GEN_24[2..1]), (~_state_reg_T_29), state_reg[4]),
      mux(reduce_or(_GEN_24[2..1]), state_reg[3], (~_state_reg_T_29))
    )
    _state_reg_2 = cat(
      (~reduce_or(_GEN_24[2..1])), mux(reduce_or(_GEN_24[2..1]), (~_state_reg_T_29), state_reg[1]),
      mux(reduce_or(_GEN_24[2..1]), state_reg[0], (~_state_reg_T_29))
    )
    _state_reg_3 = cat(
      (~reduce_or(hi)), mux(reduce_or(hi), _state_reg_1, state_reg[5..3]),
      mux(reduce_or(hi), state_reg[2..0], _state_reg_2)
    )
    _state_reg_4 = mux(r[2], cat((~r[1]), mux(r[1], (~r[0]), state_reg[4]), mux(r[1], state_reg[3], (~r[0]))), state_reg[5..3])
    _state_reg_5 = mux(r[2], state_reg[2..0], cat((~r[1]), mux(r[1], (~r[0]), state_reg[1]), mux(r[1], state_reg[0], (~r[0]))))
    _state_reg_6 = mux((pte_cache_hit & _r_pte_T_6), _state_reg_3, mux(_GEN_25, cat((~r[2]), _state_reg_4, _state_reg_5), state_reg))
    state_reg <= mux(reset, lit(0, width: 7), _state_reg_6)
    _valid_7 = mux((io_dpath_sfence_valid & (~io_dpath_sfence_bits_rs1)), lit(0, width: 8), ((_GEN_25.replicate(8) & (lit(1, width: 8) << r)) | valid))
    valid <= mux(reset, lit(0, width: 8), _valid_7)
    _valid_2_0_8 = mux(io_dpath_sfence_bits_rs1, (valid_2_0 & (~(lit(1, width: 512) << io_dpath_sfence_bits_addr[20..12]))), mux(io_dpath_sfence_bits_rs2, (valid_2_0 & g_0), lit(0, width: 512)))
    _valid_2_0_9 = mux((s2_valid & l2_error), lit(0, width: 512), mux(io_dpath_sfence_valid, _valid_2_0_8, ((writeEnable.replicate(512) & mask) | valid_2_0)))
    valid_2_0 <= mux(reset, lit(0, width: 512), _valid_2_0_9)
    resp_valid_0 <= mux(_GEN_33, (_GEN_31 | _GEN_29), ((_GEN_27 | _GEN_31) | _GEN_29))
    resp_valid_1 <= mux(_GEN_33, (_GEN_32 | _GEN_30), ((_GEN_28 | _GEN_32) | _GEN_30))
    invalidated <= (io_dpath_sfence_valid | (invalidated & reduce_or(state)))
    _count_10 = mux(_r_pte_T_6, mux(pte_cache_hit, (count + lit(1, width: 2)).resize(2), count), mux(((_GEN_18 | _GEN_19) | (~(reduce_and(state) & (~homogeneous)))), count, lit(2, width: 2)))
    _count_11 = mux(_GEN_23, lit(2, width: 2), mux(_arb_io_out_ready_T, mux(_r_pte_T_25, lit(0, width: 2), count), _count_10))
    count <= mux(mem_resp_valid, mux(traverse, (count + lit(1, width: 2)).resize(2), count), _count_11)
    _resp_ae_ptw_12 = mux(_arb_io_out_ready_T, ((~_r_pte_T_25) & resp_ae_ptw), ((((~_GEN_20) & _GEN_19) & io_mem_s2_xcpt_ae_ld) | resp_ae_ptw))
    _resp_ae_ptw_13 = (((((_ae_T & (~count[1])) & (~mem_resp_data[1])) & (~mem_resp_data[2])) & (~mem_resp_data[3])) & (~mem_resp_data[7]))
    resp_ae_ptw <= mux(_GEN_33, _resp_ae_ptw_12, (((_resp_ae_ptw_13 & (~mem_resp_data[6])) & (~mem_resp_data[4])) & _resp_ae_ptw_T_13))
    resp_ae_final <= mux(_GEN_33, ((~_r_pte_T_25) & resp_ae_final), ((_ae_T & (mem_resp_data[1] | (mem_resp_data[3] & (~mem_resp_data[2])))) & mem_resp_data[6]))
    resp_pf <= mux(_GEN_33, ((~_r_pte_T_25) & resp_pf), (pf & (~stage2)))
    resp_gf <= mux(_GEN_33, ((~_r_pte_T_25) & resp_gf), (_gf_T_10 | (pf & stage2)))
    _resp_hr_14 = ((((~pf) & (~_gf_T_10)) & pte_v) & (mem_resp_data[1] | (mem_resp_data[3] & (~mem_resp_data[2]))))
    resp_hr <= mux(_GEN_33, (_r_pte_T_25 | resp_hr), ((~stage2) | (((_resp_hr_14 & mem_resp_data[6]) & mem_resp_data[1]) & mem_resp_data[4])))
    _resp_hw_15 = ((~stage2) | ((((_resp_hr_14 & mem_resp_data[6]) & mem_resp_data[2]) & mem_resp_data[7]) & mem_resp_data[4]))
    resp_hw <= mux(_GEN_33, (_r_pte_T_25 | resp_hw), _resp_hw_15)
    resp_hx <= mux(_GEN_33, (_r_pte_T_25 | resp_hx), ((~stage2) | (((_resp_hr_14 & mem_resp_data[6]) & mem_resp_data[3]) & mem_resp_data[4])))
    r_req_addr <= mux(_r_pte_T_25, _arb_io_out_bits_bits_addr, r_req_addr)
    r_req_need_gpa <= mux(_r_pte_T_25, _arb_io_out_bits_bits_need_gpa, r_req_need_gpa)
    r_req_dest <= mux(_r_pte_T_25, _arb_io_chosen, r_req_dest)
    r_pte_ppn <= _r_pte_barrier_io_y_ppn
    r_pte_d <= _r_pte_barrier_io_y_d
    r_pte_a <= _r_pte_barrier_io_y_a
    r_pte_g <= _r_pte_barrier_io_y_g
    r_pte_u <= _r_pte_barrier_io_y_u
    r_pte_x <= _r_pte_barrier_io_y_x
    r_pte_w <= _r_pte_barrier_io_y_w
    r_pte_r <= _r_pte_barrier_io_y_r
    r_pte_v <= _r_pte_barrier_io_y_v
    stage2 <= ((~_r_pte_T_25) & stage2)
    mem_resp_valid <= io_mem_resp_valid
    mem_resp_data <= io_mem_resp_bits_data
    tags_0 <= mux((_GEN_25 & (r == lit(0, width: 3))), _GEN_0, tags_0)
    data_0 <= mux((_GEN_25 & (r == lit(0, width: 3))), mem_resp_data[29..10], data_0)
    tags_1 <= mux((_GEN_25 & (r == lit(1, width: 3))), _GEN_0, tags_1)
    data_1 <= mux((_GEN_25 & (r == lit(1, width: 3))), mem_resp_data[29..10], data_1)
    tags_2 <= mux((_GEN_25 & (r == lit(2, width: 3))), _GEN_0, tags_2)
    data_2 <= mux((_GEN_25 & (r == lit(2, width: 3))), mem_resp_data[29..10], data_2)
    tags_3 <= mux((_GEN_25 & (r == lit(3, width: 3))), _GEN_0, tags_3)
    data_3 <= mux((_GEN_25 & (r == lit(3, width: 3))), mem_resp_data[29..10], data_3)
    tags_4 <= mux((_GEN_25 & (r == lit(4, width: 3))), _GEN_0, tags_4)
    data_4 <= mux((_GEN_25 & (r == lit(4, width: 3))), mem_resp_data[29..10], data_4)
    tags_5 <= mux((_GEN_25 & (r == lit(5, width: 3))), _GEN_0, tags_5)
    data_5 <= mux((_GEN_25 & (r == lit(5, width: 3))), mem_resp_data[29..10], data_5)
    tags_6 <= mux((_GEN_25 & (r == lit(6, width: 3))), _GEN_0, tags_6)
    data_6 <= mux((_GEN_25 & (r == lit(6, width: 3))), mem_resp_data[29..10], data_6)
    tags_7 <= mux((_GEN_25 & reduce_and(r)), _GEN_0, tags_7)
    data_7 <= mux((_GEN_25 & reduce_and(r)), mem_resp_data[29..10], data_7)
    pte_hit <= (((~_arb_io_out_ready_T) & _r_pte_T_6) & pte_cache_hit)
    l2_refill <= (((((((mem_resp_valid & (~traverse)) & pte_v) & (~_ae_T)) & (~pf)) & (~_gf_T_10)) & _leaf_T_8) & (~r_req_need_gpa))
    g_0 <= mux(writeEnable, mux(r_pte_g, (g_0 | mask), (g_0 & (~mask))), g_0)
    s1_valid <= ((readEnable & (~_arb_io_out_bits_bits_need_gpa)) & _arb_io_out_bits_valid)
    s2_valid <= s1_valid
    r_2 <= mux(s1_valid, _l2_tlb_ram_0_RW0_rdata, r_2)
    s2_valid_vec <= mux(s1_valid, _r_valid_vec_T[0], s2_valid_vec)
    s2_g_vec_0 <= mux(s1_valid, _s2_g_vec_T[0], s2_g_vec_0)
  end

  behavior do
    _arb_io_out_ready_T <= (state == lit(0, width: 3))
    arb_io_out_ready <= (_arb_io_out_ready_T & (~l2_refill))
    _pte_v_16 = (((~count[1]) & reduce_or(mem_resp_data[18..10])) | ((count == lit(0, width: 2)) & reduce_or(mem_resp_data[27..19])))
    pte_v <= ((~(((mem_resp_data[1] | mem_resp_data[2]) | mem_resp_data[3]) & _pte_v_16)) & mem_resp_data[0])
    _resp_ae_ptw_T_13 <= (mem_resp_data[63..54] == lit(0, width: 10))
    _traverse_17 = ((((pte_v & (~mem_resp_data[1])) & (~mem_resp_data[2])) & (~mem_resp_data[3])) & (~mem_resp_data[7]))
    _traverse_18 = ((((_traverse_17 & (~mem_resp_data[6])) & (~mem_resp_data[4])) & _resp_ae_ptw_T_13) & (~reduce_or(mem_resp_data[53..30])))
    traverse <= (_traverse_18 & (~count[1]))
    _leaf_T_5 <= (count == lit(1, width: 2))
    _leaf_T_8 <= (count == lit(2, width: 2))
    _GEN <= (reduce_and(count) | _leaf_T_8)
    pte_addr_vpn_idx <= mux(_GEN, r_req_addr[8..0], mux(_leaf_T_5, r_req_addr[17..9], r_req_addr[26..18]))
    _GEN_0 <= cat(r_pte_ppn[19..0], pte_addr_vpn_idx, lit(0, width: 3))
    _hits_T <= (tags_0 == _GEN_0)
    _hits_T_1 <= (tags_1 == _GEN_0)
    _hits_T_2 <= (tags_2 == _GEN_0)
    _hits_T_3 <= (tags_3 == _GEN_0)
    _hits_T_4 <= (tags_4 == _GEN_0)
    _hits_T_5 <= (tags_5 == _GEN_0)
    _hits_T_6 <= (tags_6 == _GEN_0)
    _hits_T_7 <= (tags_7 == _GEN_0)
    hits <= (cat(_hits_T_7, _hits_T_6, _hits_T_5, _hits_T_4, _hits_T_3, _hits_T_2, _hits_T_1, _hits_T) & valid)
    pte_cache_hit <= (reduce_or(hits) & (~count[1]))
    _r_pte_T_6 <= (state == lit(1, width: 3))
    writeAddr <= r_req_addr[8..0]
    writeEnable <= (l2_refill & (~invalidated))
    _r_pte_T_25 <= (arb_io_out_ready & _arb_io_out_valid)
    readEnable <= ((~l2_refill) & _r_pte_T_25)
    _s1_rdata_T <= _arb_io_out_bits_bits_addr[8..0]
    l2_error <= (s2_valid_vec & reduce_xor(r_2))
    s2_hit_vec_0 <= (s2_valid_vec & (r_req_addr[26..9] == r_2[43..26]))
    l2_hit <= (s2_valid & s2_hit_vec_0)
    _pmpHomogeneous_T <= cat(r_pte_ppn, lit(0, width: 12))
    _GEN_1 <= cat(r_pte_ppn[43..16], (~r_pte_ppn[15..14]))
    _GEN_2 <= cat(r_pte_ppn[19..0], lit(0, width: 12))
    _GEN_3 <= cat(r_pte_ppn[43..20], (r_pte_ppn[19..16] ^ lit(8, width: 4)))
    _GEN_4 <= cat(lit(0, width: 24), io_dpath_pmp_0_addr, lit(0, width: 2))
    pmpHomogeneous_pgMask <= mux(_GEN, lit(0xfffff000, width: 32), mux(_leaf_T_5, lit(0xffe00000, width: 32), lit(0xc0000000, width: 32)))
    _GEN_5 <= cat(lit(0, width: 24), io_dpath_pmp_1_addr, lit(0, width: 2))
    pmpHomogeneous_pgMask_1 <= mux(_GEN, lit(0xfffff000, width: 32), mux(_leaf_T_5, lit(0xffe00000, width: 32), lit(0xc0000000, width: 32)))
    _GEN_6 <= (_GEN_2 & pmpHomogeneous_pgMask_1)
    _GEN_7 <= cat(lit(0, width: 24), io_dpath_pmp_2_addr, lit(0, width: 2))
    pmpHomogeneous_pgMask_2 <= mux(_GEN, lit(0xfffff000, width: 32), mux(_leaf_T_5, lit(0xffe00000, width: 32), lit(0xc0000000, width: 32)))
    _GEN_8 <= (_GEN_2 & pmpHomogeneous_pgMask_2)
    _GEN_9 <= cat(lit(0, width: 24), io_dpath_pmp_3_addr, lit(0, width: 2))
    pmpHomogeneous_pgMask_3 <= mux(_GEN, lit(0xfffff000, width: 32), mux(_leaf_T_5, lit(0xffe00000, width: 32), lit(0xc0000000, width: 32)))
    _GEN_10 <= (_GEN_2 & pmpHomogeneous_pgMask_3)
    _GEN_11 <= cat(lit(0, width: 24), io_dpath_pmp_4_addr, lit(0, width: 2))
    pmpHomogeneous_pgMask_4 <= mux(_GEN, lit(0xfffff000, width: 32), mux(_leaf_T_5, lit(0xffe00000, width: 32), lit(0xc0000000, width: 32)))
    _GEN_12 <= (_GEN_2 & pmpHomogeneous_pgMask_4)
    _GEN_13 <= cat(lit(0, width: 24), io_dpath_pmp_5_addr, lit(0, width: 2))
    pmpHomogeneous_pgMask_5 <= mux(_GEN, lit(0xfffff000, width: 32), mux(_leaf_T_5, lit(0xffe00000, width: 32), lit(0xc0000000, width: 32)))
    _GEN_14 <= (_GEN_2 & pmpHomogeneous_pgMask_5)
    _GEN_15 <= cat(lit(0, width: 24), io_dpath_pmp_6_addr, lit(0, width: 2))
    pmpHomogeneous_pgMask_6 <= mux(_GEN, lit(0xfffff000, width: 32), mux(_leaf_T_5, lit(0xffe00000, width: 32), lit(0xc0000000, width: 32)))
    _GEN_16 <= (_GEN_2 & pmpHomogeneous_pgMask_6)
    pmpHomogeneous_pgMask_7 <= mux(_GEN, lit(0xfffff000, width: 32), mux(_leaf_T_5, lit(0xffe00000, width: 32), lit(0xc0000000, width: 32)))
    _GEN_17 <= (_GEN_2 & pmpHomogeneous_pgMask_7)
    _homogeneous_19 = ((r_pte_ppn[43..1] == lit(0, width: 43)) | (cat(r_pte_ppn[43..2], (~r_pte_ppn[1..0])) == lit(0, width: 44)))
    _homogeneous_20 = (cat(r_pte_ppn[43..9], (r_pte_ppn[8..5] ^ lit(8, width: 4)), r_pte_ppn[3..0]) == lit(0, width: 43))
    _homogeneous_21 = ((_homogeneous_19 | (cat(r_pte_ppn[43..5], (~r_pte_ppn[4])) == lit(0, width: 40))) | _homogeneous_20)
    _homogeneous_22 = (_homogeneous_21 | (cat(r_pte_ppn[43..14], (r_pte_ppn[13..4] ^ lit(0x200, width: 10))) == lit(0, width: 40)))
    _homogeneous_23 = (_homogeneous_22 | (cat(r_pte_ppn[43..14], (r_pte_ppn[13..0] ^ lit(0x2010, width: 14))) == lit(0, width: 44)))
    _homogeneous_24 = (_homogeneous_23 | (cat(r_pte_ppn[43..16], (r_pte_ppn[15..4] ^ lit(0x800, width: 12))) == lit(0, width: 40)))
    _homogeneous_25 = ((_homogeneous_24 | (_GEN_1 == lit(0, width: 30))) | (cat(r_pte_ppn[43..17], (r_pte_ppn[16..0] ^ lit(0x10020, width: 17))) == lit(0, width: 44)))
    _homogeneous_26 = mux(_GEN, (_homogeneous_25 | (_GEN_3 == lit(0, width: 28))), (_leaf_T_5 & ((_GEN_1 == lit(0, width: 30)) | (_GEN_3 == lit(0, width: 28)))))
    _homogeneous_27 = mux(_GEN, io_dpath_pmp_0_mask[11], mux(_leaf_T_5, io_dpath_pmp_0_mask[20], io_dpath_pmp_0_mask[29]))
    _homogeneous_28 = mux(_leaf_T_5, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..9] ^ io_dpath_pmp_0_addr[29..19]))), reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..18] ^ io_dpath_pmp_0_addr[29..28]))))
    _homogeneous_29 = mux(_GEN, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..0] ^ io_dpath_pmp_0_addr[29..10]))), _homogeneous_28)
    _homogeneous_30 = ((_GEN_2 & pmpHomogeneous_pgMask) < (cat(io_dpath_pmp_0_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask))
    _homogeneous_31 = mux(io_dpath_pmp_0_cfg_a[1], (_homogeneous_27 | _homogeneous_29), (((~io_dpath_pmp_0_cfg_a[0]) | _pmpHomogeneous_T.uge(_GEN_4)) | _homogeneous_30))
    _homogeneous_32 = mux(_GEN, io_dpath_pmp_1_mask[11], mux(_leaf_T_5, io_dpath_pmp_1_mask[20], io_dpath_pmp_1_mask[29]))
    _homogeneous_33 = mux(_leaf_T_5, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..9] ^ io_dpath_pmp_1_addr[29..19]))), reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..18] ^ io_dpath_pmp_1_addr[29..28]))))
    _homogeneous_34 = mux(_GEN, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..0] ^ io_dpath_pmp_1_addr[29..10]))), _homogeneous_33)
    _homogeneous_35 = ((~io_dpath_pmp_1_cfg_a[0]) | (_GEN_6 < (cat(io_dpath_pmp_0_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_1)))
    _homogeneous_36 = (_pmpHomogeneous_T.uge(_GEN_4) & (_GEN_6 < (cat(io_dpath_pmp_1_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_1)))
    _homogeneous_37 = mux(io_dpath_pmp_1_cfg_a[1], (_homogeneous_32 | _homogeneous_34), ((_homogeneous_35 | _pmpHomogeneous_T.uge(_GEN_5)) | _homogeneous_36))
    _homogeneous_38 = mux(_GEN, io_dpath_pmp_2_mask[11], mux(_leaf_T_5, io_dpath_pmp_2_mask[20], io_dpath_pmp_2_mask[29]))
    _homogeneous_39 = mux(_leaf_T_5, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..9] ^ io_dpath_pmp_2_addr[29..19]))), reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..18] ^ io_dpath_pmp_2_addr[29..28]))))
    _homogeneous_40 = mux(_GEN, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..0] ^ io_dpath_pmp_2_addr[29..10]))), _homogeneous_39)
    _homogeneous_41 = ((~io_dpath_pmp_2_cfg_a[0]) | (_GEN_8 < (cat(io_dpath_pmp_1_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_2)))
    _homogeneous_42 = (_pmpHomogeneous_T.uge(_GEN_5) & (_GEN_8 < (cat(io_dpath_pmp_2_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_2)))
    _homogeneous_43 = mux(io_dpath_pmp_2_cfg_a[1], (_homogeneous_38 | _homogeneous_40), ((_homogeneous_41 | _pmpHomogeneous_T.uge(_GEN_7)) | _homogeneous_42))
    _homogeneous_44 = mux(_GEN, io_dpath_pmp_3_mask[11], mux(_leaf_T_5, io_dpath_pmp_3_mask[20], io_dpath_pmp_3_mask[29]))
    _homogeneous_45 = mux(_leaf_T_5, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..9] ^ io_dpath_pmp_3_addr[29..19]))), reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..18] ^ io_dpath_pmp_3_addr[29..28]))))
    _homogeneous_46 = mux(_GEN, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..0] ^ io_dpath_pmp_3_addr[29..10]))), _homogeneous_45)
    _homogeneous_47 = ((~io_dpath_pmp_3_cfg_a[0]) | (_GEN_10 < (cat(io_dpath_pmp_2_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_3)))
    _homogeneous_48 = (_pmpHomogeneous_T.uge(_GEN_7) & (_GEN_10 < (cat(io_dpath_pmp_3_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_3)))
    _homogeneous_49 = mux(io_dpath_pmp_3_cfg_a[1], (_homogeneous_44 | _homogeneous_46), ((_homogeneous_47 | _pmpHomogeneous_T.uge(_GEN_9)) | _homogeneous_48))
    _homogeneous_50 = mux(_GEN, io_dpath_pmp_4_mask[11], mux(_leaf_T_5, io_dpath_pmp_4_mask[20], io_dpath_pmp_4_mask[29]))
    _homogeneous_51 = mux(_leaf_T_5, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..9] ^ io_dpath_pmp_4_addr[29..19]))), reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..18] ^ io_dpath_pmp_4_addr[29..28]))))
    _homogeneous_52 = mux(_GEN, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..0] ^ io_dpath_pmp_4_addr[29..10]))), _homogeneous_51)
    _homogeneous_53 = ((~io_dpath_pmp_4_cfg_a[0]) | (_GEN_12 < (cat(io_dpath_pmp_3_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_4)))
    _homogeneous_54 = (_pmpHomogeneous_T.uge(_GEN_9) & (_GEN_12 < (cat(io_dpath_pmp_4_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_4)))
    _homogeneous_55 = mux(io_dpath_pmp_4_cfg_a[1], (_homogeneous_50 | _homogeneous_52), ((_homogeneous_53 | _pmpHomogeneous_T.uge(_GEN_11)) | _homogeneous_54))
    _homogeneous_56 = (((((_homogeneous_26 & _homogeneous_31) & _homogeneous_37) & _homogeneous_43) & _homogeneous_49) & _homogeneous_55)
    _homogeneous_57 = mux(_GEN, io_dpath_pmp_5_mask[11], mux(_leaf_T_5, io_dpath_pmp_5_mask[20], io_dpath_pmp_5_mask[29]))
    _homogeneous_58 = mux(_leaf_T_5, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..9] ^ io_dpath_pmp_5_addr[29..19]))), reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..18] ^ io_dpath_pmp_5_addr[29..28]))))
    _homogeneous_59 = mux(_GEN, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..0] ^ io_dpath_pmp_5_addr[29..10]))), _homogeneous_58)
    _homogeneous_60 = ((~io_dpath_pmp_5_cfg_a[0]) | (_GEN_14 < (cat(io_dpath_pmp_4_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_5)))
    _homogeneous_61 = (_pmpHomogeneous_T.uge(_GEN_11) & (_GEN_14 < (cat(io_dpath_pmp_5_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_5)))
    _homogeneous_62 = mux(io_dpath_pmp_5_cfg_a[1], (_homogeneous_57 | _homogeneous_59), ((_homogeneous_60 | _pmpHomogeneous_T.uge(_GEN_13)) | _homogeneous_61))
    _homogeneous_63 = mux(_GEN, io_dpath_pmp_6_mask[11], mux(_leaf_T_5, io_dpath_pmp_6_mask[20], io_dpath_pmp_6_mask[29]))
    _homogeneous_64 = mux(_leaf_T_5, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..9] ^ io_dpath_pmp_6_addr[29..19]))), reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..18] ^ io_dpath_pmp_6_addr[29..28]))))
    _homogeneous_65 = mux(_GEN, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..0] ^ io_dpath_pmp_6_addr[29..10]))), _homogeneous_64)
    _homogeneous_66 = ((~io_dpath_pmp_6_cfg_a[0]) | (_GEN_16 < (cat(io_dpath_pmp_5_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_6)))
    _homogeneous_67 = (_pmpHomogeneous_T.uge(_GEN_13) & (_GEN_16 < (cat(io_dpath_pmp_6_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_6)))
    _homogeneous_68 = mux(io_dpath_pmp_6_cfg_a[1], (_homogeneous_63 | _homogeneous_65), ((_homogeneous_66 | _pmpHomogeneous_T.uge(_GEN_15)) | _homogeneous_67))
    _homogeneous_69 = mux(_GEN, io_dpath_pmp_7_mask[11], mux(_leaf_T_5, io_dpath_pmp_7_mask[20], io_dpath_pmp_7_mask[29]))
    _homogeneous_70 = mux(_leaf_T_5, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..9] ^ io_dpath_pmp_7_addr[29..19]))), reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..18] ^ io_dpath_pmp_7_addr[29..28]))))
    _homogeneous_71 = mux(_GEN, reduce_or(cat(r_pte_ppn[43..20], (r_pte_ppn[19..0] ^ io_dpath_pmp_7_addr[29..10]))), _homogeneous_70)
    _homogeneous_72 = ((~io_dpath_pmp_7_cfg_a[0]) | (_GEN_17 < (cat(io_dpath_pmp_6_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_7)))
    _homogeneous_73 = (_homogeneous_72 | _pmpHomogeneous_T.uge(cat(lit(0, width: 24), io_dpath_pmp_7_addr, lit(0, width: 2))))
    _homogeneous_74 = (_pmpHomogeneous_T.uge(_GEN_15) & (_GEN_17 < (cat(io_dpath_pmp_7_addr, lit(0, width: 2)) & pmpHomogeneous_pgMask_7)))
    _homogeneous_75 = mux(io_dpath_pmp_7_cfg_a[1], (_homogeneous_69 | _homogeneous_71), (_homogeneous_73 | _homogeneous_74))
    homogeneous <= (((_homogeneous_56 & _homogeneous_62) & _homogeneous_68) & _homogeneous_75)
    _GEN_18 <= (state == lit(2, width: 3))
    _GEN_19 <= (state == lit(4, width: 3))
    _GEN_20 <= (_r_pte_T_6 | _GEN_18)
    __gen_21_76 = mux(resp_gf, lit(0, width: 3), mux(pte_cache_hit, state, mux(io_mem_req_ready, lit(2, width: 3), lit(1, width: 3))))
    _GEN_21 <= cat(
      lit(0, width: 3), state, state, mux(io_mem_s2_xcpt_ae_ld, lit(0, width: 3), lit(5, width: 3)),
      state, mux(l2_hit, lit(1, width: 3), lit(4, width: 3)), __gen_21_76,
      mux(_r_pte_T_25, cat(lit(0, width: 2), _arb_io_out_bits_valid), state)
    )
    _r_pte_T_3 <= ((l2_hit & (~l2_error)) & (~resp_gf))
    _r_pte_T_7 <= (_r_pte_T_6 & pte_cache_hit)
    _GEN_22 <= (_r_pte_T_3 | _r_pte_T_7)
    _GEN_23 <= ((l2_hit & (~l2_error)) & (~resp_gf))
    hi <= (cat(_hits_T_7, _hits_T_6, _hits_T_5, _hits_T_4) & valid[7..4])
    _GEN_24 <= (hi[3..1] | (cat(_hits_T_3, _hits_T_2, _hits_T_1) & valid[3..1]))
    _state_reg_T_29 <= (_GEN_24[2] | _GEN_24[0])
    _GEN_25 <= (((mem_resp_valid & traverse) & (~reduce_or(hits))) & (~invalidated))
    _r_T_11 <= (~valid[6..0])
    _r_77 = mux(state_reg[6], cat(state_reg[5], mux(state_reg[5], state_reg[4], state_reg[3])), cat(state_reg[2], mux(state_reg[2], state_reg[1], state_reg[0])))
    _r_78 = mux(_r_T_11[4], lit(4, width: 3), mux(_r_T_11[5], lit(5, width: 3), cat(lit(3, width: 2), (~_r_T_11[6]))))
    _r_79 = mux(_r_T_11[1], lit(1, width: 3), mux(_r_T_11[2], lit(2, width: 3), mux(_r_T_11[3], lit(3, width: 3), _r_78)))
    r <= mux(reduce_and(valid), cat(state_reg[6], _r_77), mux(_r_T_11[0], lit(0, width: 3), _r_79))
    _GEN_26 <= cat(lit(0, width: 503), writeAddr)
    mask <= (lit(1, width: 512) << _GEN_26)
    _GEN_27 <= (r_req_dest == lit(0, width: 2))
    _GEN_28 <= (r_req_dest == lit(1, width: 2))
    __gen_29_80 = mux(_r_pte_T_6, (resp_gf & _GEN_27), ((~_GEN_18) & mux(_GEN_19, (io_mem_s2_xcpt_ae_ld & _GEN_27), (reduce_and(state) & _GEN_27))))
    _GEN_29 <= ((~_arb_io_out_ready_T) & __gen_29_80)
    __gen_30_81 = mux(_r_pte_T_6, (resp_gf & _GEN_28), ((~_GEN_18) & mux(_GEN_19, (io_mem_s2_xcpt_ae_ld & _GEN_28), (reduce_and(state) & _GEN_28))))
    _GEN_30 <= ((~_arb_io_out_ready_T) & __gen_30_81)
    _GEN_31 <= (_GEN_23 & _GEN_27)
    _GEN_32 <= (_GEN_23 & _GEN_28)
    __gf_t_10_82 = (((pte_v & (mem_resp_data[1] | (mem_resp_data[3] & (~mem_resp_data[2])))) & mem_resp_data[6]) & mem_resp_data[1])
    _gf_T_10 <= (stage2 & (~(__gf_t_10_82 & mem_resp_data[4])))
    _ae_T <= (pte_v & reduce_or(mem_resp_data[53..30]))
    pf <= (pte_v & reduce_or(mem_resp_data[63..54]))
    _GEN_33 <= ((~mem_resp_valid) | traverse)
    _r_valid_vec_T <= (valid_2_0 >> _GEN_26)
    _s2_g_vec_T <= (g_0 >> _GEN_26)
    io_requestor_0_resp_valid <= resp_valid_0
    io_requestor_0_resp_bits_ae_final <= resp_ae_final
    io_requestor_0_resp_bits_pte_ppn <= r_pte_ppn
    io_requestor_0_resp_bits_pte_d <= r_pte_d
    io_requestor_0_resp_bits_pte_a <= r_pte_a
    io_requestor_0_resp_bits_pte_g <= r_pte_g
    io_requestor_0_resp_bits_pte_u <= r_pte_u
    io_requestor_0_resp_bits_pte_x <= r_pte_x
    io_requestor_0_resp_bits_pte_w <= r_pte_w
    io_requestor_0_resp_bits_pte_r <= r_pte_r
    io_requestor_0_resp_bits_pte_v <= r_pte_v
    io_requestor_0_resp_bits_level <= count
    io_requestor_0_resp_bits_homogeneous <= homogeneous
    io_requestor_0_ptbr_mode <= io_dpath_ptbr_mode
    io_requestor_0_status_debug <= io_dpath_status_debug
    io_requestor_0_status_dprv <= io_dpath_status_dprv
    io_requestor_0_status_mxr <= io_dpath_status_mxr
    io_requestor_0_status_sum <= io_dpath_status_sum
    io_requestor_0_pmp_0_cfg_l <= io_dpath_pmp_0_cfg_l
    io_requestor_0_pmp_0_cfg_a <= io_dpath_pmp_0_cfg_a
    io_requestor_0_pmp_0_cfg_x <= io_dpath_pmp_0_cfg_x
    io_requestor_0_pmp_0_cfg_w <= io_dpath_pmp_0_cfg_w
    io_requestor_0_pmp_0_cfg_r <= io_dpath_pmp_0_cfg_r
    io_requestor_0_pmp_0_addr <= io_dpath_pmp_0_addr
    io_requestor_0_pmp_0_mask <= io_dpath_pmp_0_mask
    io_requestor_0_pmp_1_cfg_l <= io_dpath_pmp_1_cfg_l
    io_requestor_0_pmp_1_cfg_a <= io_dpath_pmp_1_cfg_a
    io_requestor_0_pmp_1_cfg_x <= io_dpath_pmp_1_cfg_x
    io_requestor_0_pmp_1_cfg_w <= io_dpath_pmp_1_cfg_w
    io_requestor_0_pmp_1_cfg_r <= io_dpath_pmp_1_cfg_r
    io_requestor_0_pmp_1_addr <= io_dpath_pmp_1_addr
    io_requestor_0_pmp_1_mask <= io_dpath_pmp_1_mask
    io_requestor_0_pmp_2_cfg_l <= io_dpath_pmp_2_cfg_l
    io_requestor_0_pmp_2_cfg_a <= io_dpath_pmp_2_cfg_a
    io_requestor_0_pmp_2_cfg_x <= io_dpath_pmp_2_cfg_x
    io_requestor_0_pmp_2_cfg_w <= io_dpath_pmp_2_cfg_w
    io_requestor_0_pmp_2_cfg_r <= io_dpath_pmp_2_cfg_r
    io_requestor_0_pmp_2_addr <= io_dpath_pmp_2_addr
    io_requestor_0_pmp_2_mask <= io_dpath_pmp_2_mask
    io_requestor_0_pmp_3_cfg_l <= io_dpath_pmp_3_cfg_l
    io_requestor_0_pmp_3_cfg_a <= io_dpath_pmp_3_cfg_a
    io_requestor_0_pmp_3_cfg_x <= io_dpath_pmp_3_cfg_x
    io_requestor_0_pmp_3_cfg_w <= io_dpath_pmp_3_cfg_w
    io_requestor_0_pmp_3_cfg_r <= io_dpath_pmp_3_cfg_r
    io_requestor_0_pmp_3_addr <= io_dpath_pmp_3_addr
    io_requestor_0_pmp_3_mask <= io_dpath_pmp_3_mask
    io_requestor_0_pmp_4_cfg_l <= io_dpath_pmp_4_cfg_l
    io_requestor_0_pmp_4_cfg_a <= io_dpath_pmp_4_cfg_a
    io_requestor_0_pmp_4_cfg_x <= io_dpath_pmp_4_cfg_x
    io_requestor_0_pmp_4_cfg_w <= io_dpath_pmp_4_cfg_w
    io_requestor_0_pmp_4_cfg_r <= io_dpath_pmp_4_cfg_r
    io_requestor_0_pmp_4_addr <= io_dpath_pmp_4_addr
    io_requestor_0_pmp_4_mask <= io_dpath_pmp_4_mask
    io_requestor_0_pmp_5_cfg_l <= io_dpath_pmp_5_cfg_l
    io_requestor_0_pmp_5_cfg_a <= io_dpath_pmp_5_cfg_a
    io_requestor_0_pmp_5_cfg_x <= io_dpath_pmp_5_cfg_x
    io_requestor_0_pmp_5_cfg_w <= io_dpath_pmp_5_cfg_w
    io_requestor_0_pmp_5_cfg_r <= io_dpath_pmp_5_cfg_r
    io_requestor_0_pmp_5_addr <= io_dpath_pmp_5_addr
    io_requestor_0_pmp_5_mask <= io_dpath_pmp_5_mask
    io_requestor_0_pmp_6_cfg_l <= io_dpath_pmp_6_cfg_l
    io_requestor_0_pmp_6_cfg_a <= io_dpath_pmp_6_cfg_a
    io_requestor_0_pmp_6_cfg_x <= io_dpath_pmp_6_cfg_x
    io_requestor_0_pmp_6_cfg_w <= io_dpath_pmp_6_cfg_w
    io_requestor_0_pmp_6_cfg_r <= io_dpath_pmp_6_cfg_r
    io_requestor_0_pmp_6_addr <= io_dpath_pmp_6_addr
    io_requestor_0_pmp_6_mask <= io_dpath_pmp_6_mask
    io_requestor_0_pmp_7_cfg_l <= io_dpath_pmp_7_cfg_l
    io_requestor_0_pmp_7_cfg_a <= io_dpath_pmp_7_cfg_a
    io_requestor_0_pmp_7_cfg_x <= io_dpath_pmp_7_cfg_x
    io_requestor_0_pmp_7_cfg_w <= io_dpath_pmp_7_cfg_w
    io_requestor_0_pmp_7_cfg_r <= io_dpath_pmp_7_cfg_r
    io_requestor_0_pmp_7_addr <= io_dpath_pmp_7_addr
    io_requestor_0_pmp_7_mask <= io_dpath_pmp_7_mask
    io_requestor_1_resp_valid <= resp_valid_1
    io_requestor_1_resp_bits_ae_ptw <= resp_ae_ptw
    io_requestor_1_resp_bits_ae_final <= resp_ae_final
    io_requestor_1_resp_bits_pf <= resp_pf
    io_requestor_1_resp_bits_gf <= resp_gf
    io_requestor_1_resp_bits_hr <= resp_hr
    io_requestor_1_resp_bits_hw <= resp_hw
    io_requestor_1_resp_bits_hx <= resp_hx
    io_requestor_1_resp_bits_pte_ppn <= r_pte_ppn
    io_requestor_1_resp_bits_pte_d <= r_pte_d
    io_requestor_1_resp_bits_pte_a <= r_pte_a
    io_requestor_1_resp_bits_pte_g <= r_pte_g
    io_requestor_1_resp_bits_pte_u <= r_pte_u
    io_requestor_1_resp_bits_pte_x <= r_pte_x
    io_requestor_1_resp_bits_pte_w <= r_pte_w
    io_requestor_1_resp_bits_pte_r <= r_pte_r
    io_requestor_1_resp_bits_pte_v <= r_pte_v
    io_requestor_1_resp_bits_level <= count
    io_requestor_1_resp_bits_homogeneous <= homogeneous
    io_requestor_1_ptbr_mode <= io_dpath_ptbr_mode
    io_requestor_1_status_debug <= io_dpath_status_debug
    io_requestor_1_status_prv <= io_dpath_status_prv
    io_requestor_1_pmp_0_cfg_l <= io_dpath_pmp_0_cfg_l
    io_requestor_1_pmp_0_cfg_a <= io_dpath_pmp_0_cfg_a
    io_requestor_1_pmp_0_cfg_x <= io_dpath_pmp_0_cfg_x
    io_requestor_1_pmp_0_cfg_w <= io_dpath_pmp_0_cfg_w
    io_requestor_1_pmp_0_cfg_r <= io_dpath_pmp_0_cfg_r
    io_requestor_1_pmp_0_addr <= io_dpath_pmp_0_addr
    io_requestor_1_pmp_0_mask <= io_dpath_pmp_0_mask
    io_requestor_1_pmp_1_cfg_l <= io_dpath_pmp_1_cfg_l
    io_requestor_1_pmp_1_cfg_a <= io_dpath_pmp_1_cfg_a
    io_requestor_1_pmp_1_cfg_x <= io_dpath_pmp_1_cfg_x
    io_requestor_1_pmp_1_cfg_w <= io_dpath_pmp_1_cfg_w
    io_requestor_1_pmp_1_cfg_r <= io_dpath_pmp_1_cfg_r
    io_requestor_1_pmp_1_addr <= io_dpath_pmp_1_addr
    io_requestor_1_pmp_1_mask <= io_dpath_pmp_1_mask
    io_requestor_1_pmp_2_cfg_l <= io_dpath_pmp_2_cfg_l
    io_requestor_1_pmp_2_cfg_a <= io_dpath_pmp_2_cfg_a
    io_requestor_1_pmp_2_cfg_x <= io_dpath_pmp_2_cfg_x
    io_requestor_1_pmp_2_cfg_w <= io_dpath_pmp_2_cfg_w
    io_requestor_1_pmp_2_cfg_r <= io_dpath_pmp_2_cfg_r
    io_requestor_1_pmp_2_addr <= io_dpath_pmp_2_addr
    io_requestor_1_pmp_2_mask <= io_dpath_pmp_2_mask
    io_requestor_1_pmp_3_cfg_l <= io_dpath_pmp_3_cfg_l
    io_requestor_1_pmp_3_cfg_a <= io_dpath_pmp_3_cfg_a
    io_requestor_1_pmp_3_cfg_x <= io_dpath_pmp_3_cfg_x
    io_requestor_1_pmp_3_cfg_w <= io_dpath_pmp_3_cfg_w
    io_requestor_1_pmp_3_cfg_r <= io_dpath_pmp_3_cfg_r
    io_requestor_1_pmp_3_addr <= io_dpath_pmp_3_addr
    io_requestor_1_pmp_3_mask <= io_dpath_pmp_3_mask
    io_requestor_1_pmp_4_cfg_l <= io_dpath_pmp_4_cfg_l
    io_requestor_1_pmp_4_cfg_a <= io_dpath_pmp_4_cfg_a
    io_requestor_1_pmp_4_cfg_x <= io_dpath_pmp_4_cfg_x
    io_requestor_1_pmp_4_cfg_w <= io_dpath_pmp_4_cfg_w
    io_requestor_1_pmp_4_cfg_r <= io_dpath_pmp_4_cfg_r
    io_requestor_1_pmp_4_addr <= io_dpath_pmp_4_addr
    io_requestor_1_pmp_4_mask <= io_dpath_pmp_4_mask
    io_requestor_1_pmp_5_cfg_l <= io_dpath_pmp_5_cfg_l
    io_requestor_1_pmp_5_cfg_a <= io_dpath_pmp_5_cfg_a
    io_requestor_1_pmp_5_cfg_x <= io_dpath_pmp_5_cfg_x
    io_requestor_1_pmp_5_cfg_w <= io_dpath_pmp_5_cfg_w
    io_requestor_1_pmp_5_cfg_r <= io_dpath_pmp_5_cfg_r
    io_requestor_1_pmp_5_addr <= io_dpath_pmp_5_addr
    io_requestor_1_pmp_5_mask <= io_dpath_pmp_5_mask
    io_requestor_1_pmp_6_cfg_l <= io_dpath_pmp_6_cfg_l
    io_requestor_1_pmp_6_cfg_a <= io_dpath_pmp_6_cfg_a
    io_requestor_1_pmp_6_cfg_x <= io_dpath_pmp_6_cfg_x
    io_requestor_1_pmp_6_cfg_w <= io_dpath_pmp_6_cfg_w
    io_requestor_1_pmp_6_cfg_r <= io_dpath_pmp_6_cfg_r
    io_requestor_1_pmp_6_addr <= io_dpath_pmp_6_addr
    io_requestor_1_pmp_6_mask <= io_dpath_pmp_6_mask
    io_requestor_1_pmp_7_cfg_l <= io_dpath_pmp_7_cfg_l
    io_requestor_1_pmp_7_cfg_a <= io_dpath_pmp_7_cfg_a
    io_requestor_1_pmp_7_cfg_x <= io_dpath_pmp_7_cfg_x
    io_requestor_1_pmp_7_cfg_w <= io_dpath_pmp_7_cfg_w
    io_requestor_1_pmp_7_cfg_r <= io_dpath_pmp_7_cfg_r
    io_requestor_1_pmp_7_addr <= io_dpath_pmp_7_addr
    io_requestor_1_pmp_7_mask <= io_dpath_pmp_7_mask
    io_mem_req_valid <= (_r_pte_T_6 | (state == lit(3, width: 3)))
    io_mem_req_bits_addr <= cat(lit(0, width: 8), r_pte_ppn[19..0], pte_addr_vpn_idx, lit(0, width: 3))
    io_mem_s1_kill <= ((l2_hit | (state != lit(2, width: 3))) | resp_gf)
    io_dpath_perf_l2miss <= (s2_valid & (~s2_hit_vec_0))
    l2_tlb_ram_0_RW0_addr <= mux(writeEnable, writeAddr, _s1_rdata_T)
    l2_tlb_ram_0_RW0_en <= (readEnable | writeEnable)
    _l2_tlb_ram_0_rw0_wdata_83 = reduce_xor(cat(r_req_addr[26..9], r_pte_ppn[19..0], r_pte_d, r_pte_a, r_pte_u, r_pte_x, r_pte_w, r_pte_r))
    l2_tlb_ram_0_RW0_wdata <= cat(
      _l2_tlb_ram_0_rw0_wdata_83, r_req_addr[26..9], r_pte_ppn[19..0], r_pte_d, r_pte_a, r_pte_u,
      r_pte_x, r_pte_w, r_pte_r
    )
    _state_barrier_io_x_84 = mux(_GEN_23, lit(0, width: 3), (_GEN_21 >> (state.resize(6) * lit(3, width: 6)).resize(6))[2..0])
    state_barrier_io_x <= mux(io_mem_s2_nack, lit(1, width: 3), mux(mem_resp_valid, cat(lit(0, width: 2), traverse), _state_barrier_io_x_84))
    _r_pte_barrier_io_x_ppn_85 = (mux((_hits_T & valid[0]), data_0, lit(0, width: 20)) | mux((_hits_T_1 & valid[1]), data_1, lit(0, width: 20)))
    _r_pte_barrier_io_x_ppn_86 = ((_r_pte_barrier_io_x_ppn_85 | mux((_hits_T_2 & valid[2]), data_2, lit(0, width: 20))) | mux((_hits_T_3 & valid[3]), data_3, lit(0, width: 20)))
    _r_pte_barrier_io_x_ppn_87 = ((_r_pte_barrier_io_x_ppn_86 | mux((_hits_T_4 & valid[4]), data_4, lit(0, width: 20))) | mux((_hits_T_5 & valid[5]), data_5, lit(0, width: 20)))
    _r_pte_barrier_io_x_ppn_88 = ((_r_pte_barrier_io_x_ppn_87 | mux((_hits_T_6 & valid[6]), data_6, lit(0, width: 20))) | mux((_hits_T_7 & valid[7]), data_7, lit(0, width: 20)))
    _r_pte_barrier_io_x_ppn_89 = mux(count[0], cat(r_pte_ppn[43..9], r_req_addr[8..0]), cat(r_pte_ppn[43..18], r_req_addr[17..0]))
    _r_pte_barrier_io_x_ppn_90 = mux(((reduce_and(state) & (~homogeneous)) & (count != lit(2, width: 2))), _r_pte_barrier_io_x_ppn_89, mux(_r_pte_T_25, io_dpath_ptbr_ppn, r_pte_ppn))
    _r_pte_barrier_io_x_ppn_91 = mux(_r_pte_T_7, cat(lit(0, width: 24), _r_pte_barrier_io_x_ppn_88), mux(mem_resp_valid, cat(lit(0, width: 24), mem_resp_data[29..10]), _r_pte_barrier_io_x_ppn_90))
    r_pte_barrier_io_x_ppn <= mux(_r_pte_T_3, cat(lit(0, width: 24), r_2[25..6]), _r_pte_barrier_io_x_ppn_91)
    r_pte_barrier_io_x_d <= mux(_GEN_22, r_2[5], mux(mem_resp_valid, mem_resp_data[7], r_pte_d))
    r_pte_barrier_io_x_a <= mux(_GEN_22, r_2[4], mux(mem_resp_valid, mem_resp_data[6], r_pte_a))
    r_pte_barrier_io_x_g <= mux(_GEN_22, s2_g_vec_0, mux(mem_resp_valid, mem_resp_data[5], r_pte_g))
    r_pte_barrier_io_x_u <= mux(_GEN_22, r_2[3], mux(mem_resp_valid, mem_resp_data[4], r_pte_u))
    r_pte_barrier_io_x_x <= mux(_GEN_22, r_2[2], mux(mem_resp_valid, mem_resp_data[3], r_pte_x))
    r_pte_barrier_io_x_w <= mux(_GEN_22, r_2[1], mux(mem_resp_valid, mem_resp_data[2], r_pte_w))
    r_pte_barrier_io_x_r <= mux(_GEN_22, r_2[0], mux(mem_resp_valid, mem_resp_data[1], r_pte_r))
    r_pte_barrier_io_x_v <= ((_r_pte_T_3 | _r_pte_T_7) | mux(mem_resp_valid, pte_v, r_pte_v))
  end
end
