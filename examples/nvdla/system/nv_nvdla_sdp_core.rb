# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_core.v:2 (fixed configuration)
class NvNvdlaSdpCore < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_core"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cacc2sdp_pd, width: 34
  input :cacc2sdp_valid
  output :cacc2sdp_ready
  input :dla_clk_ovr_on_sync
  input :dp2reg_done
  input :global_clk_ovr_on_sync
  input :pwrbus_ram_pd, width: 32
  input :tmc2slcg_disable_clock_gating
  input :reg2dp_bcore_slcg_op_en
  input :reg2dp_flying_mode
  input :reg2dp_bn_alu_algo, width: 2
  input :reg2dp_bn_alu_bypass
  input :reg2dp_bn_alu_operand, width: 16
  input :reg2dp_bn_alu_shift_value, width: 6
  input :reg2dp_bn_alu_src
  input :reg2dp_bn_bypass
  input :reg2dp_bn_mul_bypass
  input :reg2dp_bn_mul_operand, width: 16
  input :reg2dp_bn_mul_prelu
  input :reg2dp_bn_mul_shift_value, width: 8
  input :reg2dp_bn_mul_src
  input :reg2dp_bn_relu_bypass
  input :reg2dp_bs_alu_algo, width: 2
  input :reg2dp_bs_alu_bypass
  input :reg2dp_bs_alu_operand, width: 16
  input :reg2dp_bs_alu_shift_value, width: 6
  input :reg2dp_bs_alu_src
  input :reg2dp_bs_bypass
  input :reg2dp_bs_mul_bypass
  input :reg2dp_bs_mul_operand, width: 16
  input :reg2dp_bs_mul_prelu
  input :reg2dp_bs_mul_shift_value, width: 8
  input :reg2dp_bs_mul_src
  input :reg2dp_bs_relu_bypass
  input :reg2dp_cvt_offset, width: 32
  input :reg2dp_cvt_scale, width: 16
  input :reg2dp_cvt_shift, width: 6
  input :reg2dp_ecore_slcg_op_en
  input :reg2dp_nan_to_zero
  input :reg2dp_ncore_slcg_op_en
  input :reg2dp_op_en
  input :reg2dp_out_precision, width: 2
  input :reg2dp_output_dst
  input :reg2dp_perf_lut_en
  input :reg2dp_perf_sat_en
  input :reg2dp_proc_precision, width: 2
  output :dp2reg_out_saturation, width: 32
  input :sdp_brdma2dp_alu_pd, width: 129
  input :sdp_brdma2dp_alu_valid
  output :sdp_brdma2dp_alu_ready
  input :sdp_brdma2dp_mul_pd, width: 129
  input :sdp_brdma2dp_mul_valid
  output :sdp_brdma2dp_mul_ready
  input :sdp_nrdma2dp_alu_pd, width: 129
  input :sdp_nrdma2dp_alu_valid
  output :sdp_nrdma2dp_alu_ready
  input :sdp_nrdma2dp_mul_pd, width: 129
  input :sdp_nrdma2dp_mul_valid
  output :sdp_nrdma2dp_mul_ready
  input :sdp_mrdma2cmux_pd, width: 258
  input :sdp_mrdma2cmux_valid
  output :sdp_mrdma2cmux_ready
  output :sdp2pdp_pd, width: 8
  output :sdp2pdp_valid
  input :sdp2pdp_ready
  output :sdp_dp2wdma_pd, width: 64
  output :sdp_dp2wdma_valid
  input :sdp_dp2wdma_ready

  wire :bcore_slcg_en
  wire :ncore_slcg_en
  wire :ecore_slcg_en
  wire :nvdla_gated_bcore_clk
  wire :nvdla_gated_ecore_clk
  wire :nvdla_gated_ncore_clk
  wire :op_en_load
  wire :wait_for_op_en
  wire :cfg_bs_en
  wire :cfg_bn_en
  wire :cfg_ew_en
  wire :cfg_mode_eql
  wire :cfg_nan_to_zero
  wire :cfg_out_precision, width: 2
  wire :cfg_proc_precision, width: 2
  wire :cfg_mode_pdp
  wire :cfg_cvt_offset, width: 32
  wire :cfg_cvt_scale, width: 16
  wire :cfg_cvt_shift, width: 6
  wire :cfg_bn_alu_algo, width: 2
  wire :cfg_bn_alu_bypass
  wire :cfg_bn_alu_operand, width: 16
  wire :cfg_bn_alu_shift_value, width: 6
  wire :cfg_bn_alu_src
  wire :cfg_bn_mul_bypass
  wire :cfg_bn_mul_operand, width: 16
  wire :cfg_bn_mul_prelu
  wire :cfg_bn_mul_shift_value, width: 8
  wire :cfg_bn_mul_src
  wire :cfg_bn_relu_bypass
  wire :cfg_bs_alu_algo, width: 2
  wire :cfg_bs_alu_bypass
  wire :cfg_bs_alu_operand, width: 16
  wire :cfg_bs_alu_shift_value, width: 6
  wire :cfg_bs_alu_src
  wire :cfg_bs_mul_bypass
  wire :cfg_bs_mul_operand, width: 16
  wire :cfg_bs_mul_prelu
  wire :cfg_bs_mul_shift_value, width: 8
  wire :cfg_bs_mul_src
  wire :cfg_bs_relu_bypass
  wire :bn_alu_in_en
  wire :bn_mul_in_en
  wire :bn_alu_in_data, width: 16
  wire :bn_alu_in_layer_end
  wire :bn_alu_in_pd, width: 17
  wire :bn_alu_in_prdy
  wire :bn_alu_in_pvld
  wire :bn_alu_in_rdy
  wire :bn_alu_in_vld
  wire :bn_mul_in_data, width: 16
  wire :bn_mul_in_layer_end
  wire :bn_mul_in_pd, width: 17
  wire :bn_mul_in_prdy
  wire :bn_mul_in_pvld
  wire :bn_mul_in_rdy
  wire :bn_mul_in_vld
  wire :bs_alu_in_en
  wire :bs_mul_in_en
  wire :bs_alu_in_data, width: 16
  wire :bs_alu_in_layer_end
  wire :bs_alu_in_pd, width: 17
  wire :bs_alu_in_prdy
  wire :bs_alu_in_pvld
  wire :bs_alu_in_rdy
  wire :bs_alu_in_vld
  wire :bs_mul_in_data, width: 16
  wire :bs_mul_in_layer_end
  wire :bs_mul_in_pd, width: 17
  wire :bs_mul_in_prdy
  wire :bs_mul_in_pvld
  wire :bs_mul_in_rdy
  wire :bs_mul_in_vld
  wire :sdp_mrdma_data_in_valid
  wire :sdp_mrdma_data_in_ready
  wire :sdp_mrdma_data_in_pd, width: 34
  wire :sdp_cmux2dp_data, width: 32
  wire :sdp_cmux2dp_pd, width: 32
  wire :sdp_cmux2dp_ready
  wire :sdp_cmux2dp_valid
  wire :bn2ew_data_pvld
  wire :bs_data_in_pvld
  wire :bs_data_in_pd, width: 32
  wire :bs_data_in_prdy
  wire :flop_bs_data_in_pd, width: 32
  wire :flop_bs_data_in_prdy
  wire :flop_bs_data_in_pvld
  wire :bs_data_out_pd, width: 33
  wire :bs_data_out_prdy
  wire :bs_data_out_pvld
  wire :flop_bs_data_out_pd, width: 32
  wire :flop_bs_data_out_pvld
  wire :flop_bs_data_out_prdy
  wire :bs2bn_data_pvld
  wire :bn_data_in_pvld
  wire :bn_data_in_prdy
  wire :bn_data_in_pd, width: 32
  wire :flop_bn_data_in_prdy
  wire :flop_bn_data_in_pvld
  wire :flop_bn_data_in_pd, width: 32
  wire :bn_data_out_prdy
  wire :bn_data_out_pvld
  wire :bn_data_out_pd, width: 32
  wire :flop_bn_data_out_pvld
  wire :flop_bn_data_out_prdy
  wire :flop_bn_data_out_pd, width: 32
  wire :ew_data_in_prdy
  wire :ew_data_in_pvld
  wire :ew_data_in_pd, width: 32
  wire :flop_ew_data_in_prdy
  wire :flop_ew_data_in_pvld
  wire :flop_ew_data_in_pd, width: 2
  wire :ew_data_out_prdy
  wire :ew_data_out_pvld
  wire :ew_data_out_pd, width: 2
  wire :flop_ew_data_out_prdy
  wire :flop_ew_data_out_pvld
  wire :flop_ew_data_out_pd, width: 32
  wire :ew2cvt_data_pvld
  wire :cvt_data_in_pvld
  wire :cvt_data_in_prdy
  wire :cvt_data_in_pd, width: 32
  wire :cvt_data_out_pd, width: 17
  wire :cvt_data_out_data, width: 16
  wire :cvt_data_out_prdy
  wire :cvt_data_out_pvld
  wire :core2wdma_pd, width: 16
  wire :core2wdma_rdy
  wire :core2wdma_vld
  wire :core2pdp_pd, width: 8
  wire :core2pdp_rdy
  wire :core2pdp_vld
  wire :cvt_data_out_sat
  wire :saturation_bits
  wire :cvt_sat_cvt_sat_adv
  wire :cvt_sat_cvt_sat_cnt_cur, width: 32
  wire :cvt_sat_cvt_sat_cnt_ext, width: 34
  wire :cvt_sat_cvt_sat_cnt_mod, width: 34
  wire :cvt_sat_cvt_sat_cnt_new, width: 34
  wire :cvt_sat_cvt_sat_cnt_nxt, width: 34
  wire :cvt_saturation_cnt, width: 32
  wire :i_add, width: 5
  wire :i_sub
  wire :cvt_sat_add_act, width: 5
  wire :cvt_sat_add_act_ext, width: 5
  wire :cvt_sat_add_ext, width: 5
  wire :cvt_sat_add_flow
  wire :cvt_sat_add_guard
  wire :cvt_sat_dec
  wire :cvt_sat_inc
  wire :cvt_sat_mod_ext, width: 5
  wire :cvt_sat_sub_act
  wire :cvt_sat_sub_act_ext, width: 5
  wire :cvt_sat_sub_ext, width: 5
  wire :cvt_sat_sub_flow
  wire :cvt_sat_sub_guard
  wire :cvt_saturation_add, width: 5
  wire :cvt_saturation_cen
  wire :cvt_saturation_clr
  wire :cvt_saturation_sub
  wire :u_dpin_pack_cfg_dp_8
  wire :u_dpin_pack_out_data, width: 34
  wire :u_bs_mul_pack_cfg_dp_8
  wire :u_bs_mul_pack_out_data, width: 17
  wire :u_bs_alu_pack_cfg_dp_8
  wire :u_bs_alu_pack_out_data, width: 17
  wire :u_bn_mul_pack_cfg_dp_8
  wire :u_bn_mul_pack_out_data, width: 17
  wire :u_bn_alu_pack_cfg_dp_8
  wire :u_bn_alu_pack_out_data, width: 17
  wire :u_NV_NVDLA_SDP_cmux_sdp_cmux2dp_pd, width: 32
  wire :u_bs_dppack_out_data, width: 32
  wire :u_bs_cfg_mul_shift_value, width: 6
  wire :u_bs_chn_data_out, width: 32
  wire :u_bs_dpunpack_inp_data, width: 32
  wire :u_bs_dpunpack_out_data, width: 32
  wire :u_bn_dppack_out_data, width: 32
  wire :u_bn_cfg_mul_shift_value, width: 6
  wire :u_bn_chn_data_out, width: 32
  wire :u_bn_dpunpack_out_data, width: 32
  wire :u_c_cvt_pd_out, width: 17
  wire :u_dpout_unpack_inp_data, width: 8
  wire :u_dpout_unpack_out_data, width: 64
  wire :pipe_p11_sdp2pdp_pd, width: 8

  instance :u_gate, NvNvdlaSdpCoreGate
  port :bcore_slcg_en => [:u_gate, :bcore_slcg_en]
  port :dla_clk_ovr_on_sync => [:u_gate, :dla_clk_ovr_on_sync]
  port :ecore_slcg_en => [:u_gate, :ecore_slcg_en]
  port :global_clk_ovr_on_sync => [:u_gate, :global_clk_ovr_on_sync]
  port :ncore_slcg_en => [:u_gate, :ncore_slcg_en]
  port :nvdla_core_clk => [:u_gate, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_gate, :nvdla_core_rstn]
  port :tmc2slcg_disable_clock_gating => [:u_gate, :tmc2slcg_disable_clock_gating]
  port [:u_gate, :nvdla_gated_bcore_clk] => :nvdla_gated_bcore_clk
  port [:u_gate, :nvdla_gated_ecore_clk] => :nvdla_gated_ecore_clk
  port [:u_gate, :nvdla_gated_ncore_clk] => :nvdla_gated_ncore_clk

  instance :u_dpin_pack, NvNvdlaSdpRdmaPack
  port :nvdla_core_clk => [:u_dpin_pack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dpin_pack, :nvdla_core_rstn]
  port :u_dpin_pack_cfg_dp_8 => [:u_dpin_pack, :cfg_dp_8]
  port :sdp_mrdma2cmux_valid => [:u_dpin_pack, :inp_pvld]
  port :sdp_mrdma2cmux_pd => [:u_dpin_pack, :inp_data]
  port [:u_dpin_pack, :inp_prdy] => :sdp_mrdma2cmux_ready
  port [:u_dpin_pack, :out_pvld] => :sdp_mrdma_data_in_valid
  port [:u_dpin_pack, :out_data] => :u_dpin_pack_out_data
  port :sdp_mrdma_data_in_ready => [:u_dpin_pack, :out_prdy]

  instance :u_bs_mul_pack, NvNvdlaSdpRdmaPack0
  port :nvdla_core_clk => [:u_bs_mul_pack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bs_mul_pack, :nvdla_core_rstn]
  port :u_bs_mul_pack_cfg_dp_8 => [:u_bs_mul_pack, :cfg_dp_8]
  port :sdp_brdma2dp_mul_valid => [:u_bs_mul_pack, :inp_pvld]
  port :sdp_brdma2dp_mul_pd => [:u_bs_mul_pack, :inp_data]
  port [:u_bs_mul_pack, :inp_prdy] => :sdp_brdma2dp_mul_ready
  port [:u_bs_mul_pack, :out_pvld] => :bs_mul_in_pvld
  port [:u_bs_mul_pack, :out_data] => :u_bs_mul_pack_out_data
  port :bs_mul_in_prdy => [:u_bs_mul_pack, :out_prdy]

  instance :u_bs_alu_pack, NvNvdlaSdpRdmaPack0
  port :nvdla_core_clk => [:u_bs_alu_pack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bs_alu_pack, :nvdla_core_rstn]
  port :u_bs_alu_pack_cfg_dp_8 => [:u_bs_alu_pack, :cfg_dp_8]
  port :sdp_brdma2dp_alu_valid => [:u_bs_alu_pack, :inp_pvld]
  port :sdp_brdma2dp_alu_pd => [:u_bs_alu_pack, :inp_data]
  port [:u_bs_alu_pack, :inp_prdy] => :sdp_brdma2dp_alu_ready
  port [:u_bs_alu_pack, :out_pvld] => :bs_alu_in_pvld
  port [:u_bs_alu_pack, :out_data] => :u_bs_alu_pack_out_data
  port :bs_alu_in_prdy => [:u_bs_alu_pack, :out_prdy]

  instance :u_bn_mul_pack, NvNvdlaSdpRdmaPack0
  port :nvdla_core_clk => [:u_bn_mul_pack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bn_mul_pack, :nvdla_core_rstn]
  port :u_bn_mul_pack_cfg_dp_8 => [:u_bn_mul_pack, :cfg_dp_8]
  port :sdp_nrdma2dp_mul_valid => [:u_bn_mul_pack, :inp_pvld]
  port :sdp_nrdma2dp_mul_pd => [:u_bn_mul_pack, :inp_data]
  port [:u_bn_mul_pack, :inp_prdy] => :sdp_nrdma2dp_mul_ready
  port [:u_bn_mul_pack, :out_pvld] => :bn_mul_in_pvld
  port [:u_bn_mul_pack, :out_data] => :u_bn_mul_pack_out_data
  port :bn_mul_in_prdy => [:u_bn_mul_pack, :out_prdy]

  instance :u_bn_alu_pack, NvNvdlaSdpRdmaPack0
  port :nvdla_core_clk => [:u_bn_alu_pack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bn_alu_pack, :nvdla_core_rstn]
  port :u_bn_alu_pack_cfg_dp_8 => [:u_bn_alu_pack, :cfg_dp_8]
  port :sdp_nrdma2dp_alu_valid => [:u_bn_alu_pack, :inp_pvld]
  port :sdp_nrdma2dp_alu_pd => [:u_bn_alu_pack, :inp_data]
  port [:u_bn_alu_pack, :inp_prdy] => :sdp_nrdma2dp_alu_ready
  port [:u_bn_alu_pack, :out_pvld] => :bn_alu_in_pvld
  port [:u_bn_alu_pack, :out_data] => :u_bn_alu_pack_out_data
  port :bn_alu_in_prdy => [:u_bn_alu_pack, :out_prdy]

  instance :u_NV_NVDLA_SDP_cmux, NvNvdlaSdpCmux
  port :nvdla_core_clk => [:u_NV_NVDLA_SDP_cmux, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_SDP_cmux, :nvdla_core_rstn]
  port :cacc2sdp_pd => [:u_NV_NVDLA_SDP_cmux, :cacc2sdp_pd]
  port :cacc2sdp_valid => [:u_NV_NVDLA_SDP_cmux, :cacc2sdp_valid]
  port :op_en_load => [:u_NV_NVDLA_SDP_cmux, :op_en_load]
  port :reg2dp_flying_mode => [:u_NV_NVDLA_SDP_cmux, :reg2dp_flying_mode]
  port :reg2dp_nan_to_zero => [:u_NV_NVDLA_SDP_cmux, :reg2dp_nan_to_zero]
  port :reg2dp_proc_precision => [:u_NV_NVDLA_SDP_cmux, :reg2dp_proc_precision]
  port :sdp_cmux2dp_ready => [:u_NV_NVDLA_SDP_cmux, :sdp_cmux2dp_ready]
  port :sdp_mrdma_data_in_pd => [:u_NV_NVDLA_SDP_cmux, :sdp_mrdma2cmux_pd]
  port :sdp_mrdma_data_in_valid => [:u_NV_NVDLA_SDP_cmux, :sdp_mrdma2cmux_valid]
  port [:u_NV_NVDLA_SDP_cmux, :cacc2sdp_ready] => :cacc2sdp_ready
  port [:u_NV_NVDLA_SDP_cmux, :sdp_cmux2dp_pd] => :u_NV_NVDLA_SDP_cmux_sdp_cmux2dp_pd
  port [:u_NV_NVDLA_SDP_cmux, :sdp_cmux2dp_valid] => :sdp_cmux2dp_valid
  port [:u_NV_NVDLA_SDP_cmux, :sdp_mrdma2cmux_ready] => :sdp_mrdma_data_in_ready

  instance :u_bs_dppack, NvNvdlaSdpCorePack
  port :nvdla_gated_bcore_clk => [:u_bs_dppack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bs_dppack, :nvdla_core_rstn]
  port :bs_data_in_pvld => [:u_bs_dppack, :inp_pvld]
  port :bs_data_in_pd => [:u_bs_dppack, :inp_data]
  port [:u_bs_dppack, :inp_prdy] => :bs_data_in_prdy
  port [:u_bs_dppack, :out_pvld] => :flop_bs_data_in_pvld
  port [:u_bs_dppack, :out_data] => :u_bs_dppack_out_data
  port :flop_bs_data_in_prdy => [:u_bs_dppack, :out_prdy]

  instance :u_bs, NvNvdlaSdpHlsX1Int
  port :cfg_bs_alu_algo => [:u_bs, :cfg_alu_algo]
  port :cfg_bs_alu_bypass => [:u_bs, :cfg_alu_bypass]
  port :cfg_bs_alu_operand => [:u_bs, :cfg_alu_op]
  port :cfg_bs_alu_shift_value => [:u_bs, :cfg_alu_shift_value]
  port :cfg_bs_alu_src => [:u_bs, :cfg_alu_src]
  port :cfg_bs_mul_bypass => [:u_bs, :cfg_mul_bypass]
  port :cfg_bs_mul_operand => [:u_bs, :cfg_mul_op]
  port :cfg_bs_mul_prelu => [:u_bs, :cfg_mul_prelu]
  port :u_bs_cfg_mul_shift_value => [:u_bs, :cfg_mul_shift_value]
  port :cfg_bs_mul_src => [:u_bs, :cfg_mul_src]
  port :cfg_bs_relu_bypass => [:u_bs, :cfg_relu_bypass]
  port :bs_alu_in_data => [:u_bs, :chn_alu_op]
  port :bs_alu_in_vld => [:u_bs, :chn_alu_op_pvld]
  port :flop_bs_data_in_pd => [:u_bs, :chn_data_in]
  port :flop_bs_data_in_pvld => [:u_bs, :chn_in_pvld]
  port :bs_mul_in_data => [:u_bs, :chn_mul_op]
  port :bs_mul_in_vld => [:u_bs, :chn_mul_op_pvld]
  port :bs_data_out_prdy => [:u_bs, :chn_out_prdy]
  port :nvdla_gated_bcore_clk => [:u_bs, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bs, :nvdla_core_rstn]
  port [:u_bs, :chn_alu_op_prdy] => :bs_alu_in_rdy
  port [:u_bs, :chn_data_out] => :u_bs_chn_data_out
  port [:u_bs, :chn_in_prdy] => :flop_bs_data_in_prdy
  port [:u_bs, :chn_mul_op_prdy] => :bs_mul_in_rdy
  port [:u_bs, :chn_out_pvld] => :bs_data_out_pvld

  instance :u_bs_dpunpack, NvNvdlaSdpCoreUnpack
  port :nvdla_gated_bcore_clk => [:u_bs_dpunpack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bs_dpunpack, :nvdla_core_rstn]
  port :bs_data_out_pvld => [:u_bs_dpunpack, :inp_pvld]
  port :u_bs_dpunpack_inp_data => [:u_bs_dpunpack, :inp_data]
  port [:u_bs_dpunpack, :inp_prdy] => :bs_data_out_prdy
  port [:u_bs_dpunpack, :out_pvld] => :flop_bs_data_out_pvld
  port [:u_bs_dpunpack, :out_data] => :u_bs_dpunpack_out_data
  port :flop_bs_data_out_prdy => [:u_bs_dpunpack, :out_prdy]

  instance :u_bn_dppack, NvNvdlaSdpCorePack
  port :nvdla_gated_ncore_clk => [:u_bn_dppack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bn_dppack, :nvdla_core_rstn]
  port :bn_data_in_pvld => [:u_bn_dppack, :inp_pvld]
  port :bn_data_in_pd => [:u_bn_dppack, :inp_data]
  port [:u_bn_dppack, :inp_prdy] => :bn_data_in_prdy
  port [:u_bn_dppack, :out_pvld] => :flop_bn_data_in_pvld
  port [:u_bn_dppack, :out_data] => :u_bn_dppack_out_data
  port :flop_bn_data_in_prdy => [:u_bn_dppack, :out_prdy]

  instance :u_bn, NvNvdlaSdpHlsX2Int
  port :cfg_bn_alu_algo => [:u_bn, :cfg_alu_algo]
  port :cfg_bn_alu_bypass => [:u_bn, :cfg_alu_bypass]
  port :cfg_bn_alu_operand => [:u_bn, :cfg_alu_op]
  port :cfg_bn_alu_shift_value => [:u_bn, :cfg_alu_shift_value]
  port :cfg_bn_alu_src => [:u_bn, :cfg_alu_src]
  port :cfg_bn_mul_bypass => [:u_bn, :cfg_mul_bypass]
  port :cfg_bn_mul_operand => [:u_bn, :cfg_mul_op]
  port :cfg_bn_mul_prelu => [:u_bn, :cfg_mul_prelu]
  port :u_bn_cfg_mul_shift_value => [:u_bn, :cfg_mul_shift_value]
  port :cfg_bn_mul_src => [:u_bn, :cfg_mul_src]
  port :cfg_bn_relu_bypass => [:u_bn, :cfg_relu_bypass]
  port :bn_alu_in_data => [:u_bn, :chn_alu_op]
  port :bn_alu_in_vld => [:u_bn, :chn_alu_op_pvld]
  port :flop_bn_data_in_pd => [:u_bn, :chn_data_in]
  port :flop_bn_data_in_pvld => [:u_bn, :chn_in_pvld]
  port :bn_mul_in_data => [:u_bn, :chn_mul_op]
  port :bn_mul_in_vld => [:u_bn, :chn_mul_op_pvld]
  port :bn_data_out_prdy => [:u_bn, :chn_out_prdy]
  port :nvdla_gated_ncore_clk => [:u_bn, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bn, :nvdla_core_rstn]
  port [:u_bn, :chn_alu_op_prdy] => :bn_alu_in_rdy
  port [:u_bn, :chn_data_out] => :u_bn_chn_data_out
  port [:u_bn, :chn_in_prdy] => :flop_bn_data_in_prdy
  port [:u_bn, :chn_mul_op_prdy] => :bn_mul_in_rdy
  port [:u_bn, :chn_out_pvld] => :bn_data_out_pvld

  instance :u_bn_dpunpack, NvNvdlaSdpCoreUnpack
  port :nvdla_gated_ncore_clk => [:u_bn_dpunpack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bn_dpunpack, :nvdla_core_rstn]
  port :bn_data_out_pvld => [:u_bn_dpunpack, :inp_pvld]
  port :bn_data_out_pd => [:u_bn_dpunpack, :inp_data]
  port [:u_bn_dpunpack, :inp_prdy] => :bn_data_out_prdy
  port [:u_bn_dpunpack, :out_pvld] => :flop_bn_data_out_pvld
  port [:u_bn_dpunpack, :out_data] => :u_bn_dpunpack_out_data
  port :flop_bn_data_out_prdy => [:u_bn_dpunpack, :out_prdy]

  instance :u_c, NvNvdlaSdpHlsC
  port :cfg_mode_eql => [:u_c, :cfg_mode_eql]
  port :cfg_cvt_offset => [:u_c, :cfg_offset]
  port :cfg_out_precision => [:u_c, :cfg_out_precision]
  port :cfg_cvt_scale => [:u_c, :cfg_scale]
  port :cfg_cvt_shift => [:u_c, :cfg_truncate]
  port :cvt_data_in_pvld => [:u_c, :cvt_in_pvld]
  port :cvt_data_out_prdy => [:u_c, :cvt_out_prdy]
  port :cvt_data_in_pd => [:u_c, :cvt_pd_in]
  port :nvdla_core_clk => [:u_c, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_c, :nvdla_core_rstn]
  port [:u_c, :cvt_in_prdy] => :cvt_data_in_prdy
  port [:u_c, :cvt_out_pvld] => :cvt_data_out_pvld
  port [:u_c, :cvt_pd_out] => :u_c_cvt_pd_out

  instance :u_dpout_unpack, NvNvdlaSdpCoreUnpack1
  port :nvdla_core_clk => [:u_dpout_unpack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dpout_unpack, :nvdla_core_rstn]
  port :core2wdma_vld => [:u_dpout_unpack, :inp_pvld]
  port :u_dpout_unpack_inp_data => [:u_dpout_unpack, :inp_data]
  port [:u_dpout_unpack, :inp_prdy] => :core2wdma_rdy
  port [:u_dpout_unpack, :out_pvld] => :sdp_dp2wdma_valid
  port [:u_dpout_unpack, :out_data] => :u_dpout_unpack_out_data
  port :sdp_dp2wdma_ready => [:u_dpout_unpack, :out_prdy]

  instance :pipe_p11, NvNvdlaSdpCorePipeP11
  port :nvdla_core_clk => [:pipe_p11, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p11, :nvdla_core_rstn]
  port :core2pdp_pd => [:pipe_p11, :core2pdp_pd]
  port :core2pdp_vld => [:pipe_p11, :core2pdp_vld]
  port :sdp2pdp_ready => [:pipe_p11, :sdp2pdp_ready]
  port [:pipe_p11, :core2pdp_rdy] => :core2pdp_rdy
  port [:pipe_p11, :sdp2pdp_pd] => :pipe_p11_sdp2pdp_pd
  port [:pipe_p11, :sdp2pdp_valid] => :sdp2pdp_valid

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_bs_en: 0, cfg_bn_en: 0, cfg_ew_en: 0, cfg_mode_eql: 0 } do
    cfg_bs_en <= (reg2dp_bs_bypass == lit(0, width: 1))
    cfg_bn_en <= (reg2dp_bn_bypass == lit(0, width: 1))
    cfg_ew_en <= lit(0, width: 1)
    cfg_mode_eql <= lit(0, width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_bs_alu_operand: 0, cfg_bs_mul_operand: 0, cfg_bs_alu_bypass: 0, cfg_bs_alu_algo: 0, cfg_bs_alu_src: 0, cfg_bs_alu_shift_value: 0, cfg_bs_mul_bypass: 0, cfg_bs_mul_prelu: 0, cfg_bs_mul_src: 0, cfg_bs_mul_shift_value: 0, cfg_bs_relu_bypass: 0, cfg_bn_alu_operand: 0, cfg_bn_mul_operand: 0, cfg_bn_alu_bypass: 0, cfg_bn_alu_algo: 0, cfg_bn_alu_src: 0, cfg_bn_alu_shift_value: 0, cfg_bn_mul_bypass: 0, cfg_bn_mul_prelu: 0, cfg_bn_mul_src: 0, cfg_bn_mul_shift_value: 0, cfg_bn_relu_bypass: 0, cfg_cvt_offset: 0, cfg_cvt_scale: 0, cfg_cvt_shift: 0, cfg_proc_precision: 0, cfg_out_precision: 0, cfg_nan_to_zero: 0 } do
    cfg_bs_alu_operand <= mux(op_en_load, reg2dp_bs_alu_operand, cfg_bs_alu_operand)
    cfg_bs_mul_operand <= mux(op_en_load, reg2dp_bs_mul_operand, cfg_bs_mul_operand)
    cfg_bs_alu_bypass <= mux(op_en_load, reg2dp_bs_alu_bypass, cfg_bs_alu_bypass)
    cfg_bs_alu_algo <= mux(op_en_load, reg2dp_bs_alu_algo, cfg_bs_alu_algo)
    cfg_bs_alu_src <= mux(op_en_load, reg2dp_bs_alu_src, cfg_bs_alu_src)
    cfg_bs_alu_shift_value <= mux(op_en_load, reg2dp_bs_alu_shift_value, cfg_bs_alu_shift_value)
    cfg_bs_mul_bypass <= mux(op_en_load, reg2dp_bs_mul_bypass, cfg_bs_mul_bypass)
    cfg_bs_mul_prelu <= mux(op_en_load, reg2dp_bs_mul_prelu, cfg_bs_mul_prelu)
    cfg_bs_mul_src <= mux(op_en_load, reg2dp_bs_mul_src, cfg_bs_mul_src)
    cfg_bs_mul_shift_value <= mux(op_en_load, reg2dp_bs_mul_shift_value, cfg_bs_mul_shift_value)
    cfg_bs_relu_bypass <= mux(op_en_load, reg2dp_bs_relu_bypass, cfg_bs_relu_bypass)
    cfg_bn_alu_operand <= mux(op_en_load, reg2dp_bn_alu_operand, cfg_bn_alu_operand)
    cfg_bn_mul_operand <= mux(op_en_load, reg2dp_bn_mul_operand, cfg_bn_mul_operand)
    cfg_bn_alu_bypass <= mux(op_en_load, reg2dp_bn_alu_bypass, cfg_bn_alu_bypass)
    cfg_bn_alu_algo <= mux(op_en_load, reg2dp_bn_alu_algo, cfg_bn_alu_algo)
    cfg_bn_alu_src <= mux(op_en_load, reg2dp_bn_alu_src, cfg_bn_alu_src)
    cfg_bn_alu_shift_value <= mux(op_en_load, reg2dp_bn_alu_shift_value, cfg_bn_alu_shift_value)
    cfg_bn_mul_bypass <= mux(op_en_load, reg2dp_bn_mul_bypass, cfg_bn_mul_bypass)
    cfg_bn_mul_prelu <= mux(op_en_load, reg2dp_bn_mul_prelu, cfg_bn_mul_prelu)
    cfg_bn_mul_src <= mux(op_en_load, reg2dp_bn_mul_src, cfg_bn_mul_src)
    cfg_bn_mul_shift_value <= mux(op_en_load, reg2dp_bn_mul_shift_value, cfg_bn_mul_shift_value)
    cfg_bn_relu_bypass <= mux(op_en_load, reg2dp_bn_relu_bypass, cfg_bn_relu_bypass)
    cfg_cvt_offset <= mux(op_en_load, reg2dp_cvt_offset, cfg_cvt_offset)
    cfg_cvt_scale <= mux(op_en_load, reg2dp_cvt_scale, cfg_cvt_scale)
    cfg_cvt_shift <= mux(op_en_load, reg2dp_cvt_shift, cfg_cvt_shift)
    cfg_proc_precision <= mux(op_en_load, reg2dp_proc_precision, cfg_proc_precision)
    cfg_out_precision <= mux(op_en_load, reg2dp_out_precision, cfg_out_precision)
    cfg_nan_to_zero <= mux(op_en_load, reg2dp_nan_to_zero, cfg_nan_to_zero)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wait_for_op_en: 1 } do
    wait_for_op_en <= mux(dp2reg_done, lit(1, width: 1), mux(reg2dp_op_en, lit(0, width: 1), wait_for_op_en))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bs_alu_in_en: 0 } do
    _bs_alu_in_en_1 = mux(op_en_load, ((cfg_bs_en & (~reg2dp_bs_alu_bypass)) & (reg2dp_bs_alu_src.resize(32) == lit(1, width: 32))), mux(((bs_alu_in_layer_end & bs_alu_in_pvld) & bs_alu_in_prdy), lit(0, width: 1), bs_alu_in_en))
    bs_alu_in_en <= mux(dp2reg_done, lit(0, width: 1), _bs_alu_in_en_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bs_mul_in_en: 0 } do
    _bs_mul_in_en_2 = mux(op_en_load, (cfg_bs_en & ((~reg2dp_bs_mul_bypass) & (reg2dp_bs_mul_src.resize(32) == lit(1, width: 32)))), mux(((bs_mul_in_layer_end & bs_mul_in_pvld) & bs_mul_in_prdy), lit(0, width: 1), bs_mul_in_en))
    bs_mul_in_en <= mux(dp2reg_done, lit(0, width: 1), _bs_mul_in_en_2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bn_alu_in_en: 0 } do
    _bn_alu_in_en_3 = mux(op_en_load, ((cfg_bn_en & (~reg2dp_bn_alu_bypass)) & (reg2dp_bn_alu_src.resize(32) == lit(1, width: 32))), mux(((bn_alu_in_layer_end & bn_alu_in_pvld) & bn_alu_in_prdy), lit(0, width: 1), bn_alu_in_en))
    bn_alu_in_en <= mux(dp2reg_done, lit(0, width: 1), _bn_alu_in_en_3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bn_mul_in_en: 0 } do
    _bn_mul_in_en_4 = mux(op_en_load, (cfg_bn_en & ((~reg2dp_bn_mul_bypass) & (reg2dp_bn_mul_src.resize(32) == lit(1, width: 32)))), mux(((bn_mul_in_layer_end & bn_mul_in_pvld) & bn_mul_in_prdy), lit(0, width: 1), bn_mul_in_en))
    bn_mul_in_en <= mux(dp2reg_done, lit(0, width: 1), _bn_mul_in_en_4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { saturation_bits: 0 } do
    saturation_bits <= mux((cvt_data_out_pvld & cvt_data_out_prdy), cvt_data_out_sat, lit(0, width: 1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_sat_cvt_sat_cnt_cur: 0 } do
    cvt_sat_cvt_sat_cnt_cur <= mux(cvt_saturation_cen, cvt_sat_cvt_sat_cnt_nxt[31..0], cvt_sat_cvt_sat_cnt_cur)
  end

  behavior do
    bcore_slcg_en <= (cfg_bs_en & reg2dp_bcore_slcg_op_en)
    ncore_slcg_en <= (cfg_bn_en & reg2dp_ncore_slcg_op_en)
    ecore_slcg_en <= (cfg_ew_en & reg2dp_ecore_slcg_op_en)
    bs_mul_in_data <= bs_mul_in_pd[15..0]
    bs_mul_in_layer_end <= bs_mul_in_pd[16]
    bs_alu_in_data <= bs_alu_in_pd[15..0]
    bs_alu_in_layer_end <= bs_alu_in_pd[16]
    bn_mul_in_data <= bn_mul_in_pd[15..0]
    bn_mul_in_layer_end <= bn_mul_in_pd[16]
    bn_alu_in_data <= bn_alu_in_pd[15..0]
    bn_alu_in_layer_end <= bn_alu_in_pd[16]
    op_en_load <= (wait_for_op_en & reg2dp_op_en)
    bs_alu_in_vld <= (bs_alu_in_en & bs_alu_in_pvld)
    bs_alu_in_prdy <= (bs_alu_in_en & bs_alu_in_rdy)
    bs_mul_in_vld <= (bs_mul_in_en & bs_mul_in_pvld)
    bs_mul_in_prdy <= (bs_mul_in_en & bs_mul_in_rdy)
    bn_alu_in_vld <= (bn_alu_in_en & bn_alu_in_pvld)
    bn_alu_in_prdy <= (bn_alu_in_en & bn_alu_in_rdy)
    bn_mul_in_vld <= (bn_mul_in_en & bn_mul_in_pvld)
    bn_mul_in_prdy <= (bn_mul_in_en & bn_mul_in_rdy)
    sdp_cmux2dp_data <= sdp_cmux2dp_pd
    sdp_cmux2dp_ready <= mux(cfg_bs_en, bs_data_in_prdy, flop_bs_data_out_prdy)
    bs_data_in_pd <= sdp_cmux2dp_data
    bs_data_in_pvld <= (cfg_bs_en & sdp_cmux2dp_valid)
    flop_bs_data_out_prdy <= mux(cfg_bn_en, bn_data_in_prdy, flop_bn_data_out_prdy)
    bs2bn_data_pvld <= mux(cfg_bs_en, flop_bs_data_out_pvld, sdp_cmux2dp_valid)
    bn_data_in_pd <= mux(cfg_bs_en, flop_bs_data_out_pd, bs_data_in_pd)
    bn_data_in_pvld <= (cfg_bn_en & bs2bn_data_pvld)
    flop_bn_data_out_prdy <= flop_ew_data_out_prdy
    bn2ew_data_pvld <= mux(cfg_bn_en, flop_bn_data_out_pvld, bs2bn_data_pvld)
    ew_data_in_pd <= mux(cfg_bn_en, flop_bn_data_out_pd, bn_data_in_pd)
    flop_ew_data_out_prdy <= cvt_data_in_prdy
    cvt_data_in_pvld <= bn2ew_data_pvld
    cvt_data_in_pd <= ew_data_in_pd
    cvt_data_out_data <= cvt_data_out_pd[15..0]
    cvt_data_out_sat <= cvt_data_out_pd[16]
    cfg_mode_pdp <= (reg2dp_output_dst == lit(1, width: 1))
    cvt_data_out_prdy <= (core2wdma_rdy & ((~cfg_mode_pdp) | core2pdp_rdy))
    core2wdma_vld <= (cvt_data_out_pvld & ((~cfg_mode_pdp) | core2pdp_rdy))
    core2pdp_vld <= ((cfg_mode_pdp & cvt_data_out_pvld) & core2wdma_rdy)
    core2wdma_pd <= mux(cfg_mode_pdp, lit(0, width: 16), cvt_data_out_data)
    core2pdp_pd <= mux(cfg_mode_pdp, cvt_data_out_data[7..0], lit(0, width: 8))
    _cvt_saturation_add_5 = (cat(lit(0, width: 1).replicate(15), saturation_bits)[0].resize(5) + cat(lit(0, width: 1).replicate(15), saturation_bits)[1].resize(5)).resize(5)
    _cvt_saturation_add_6 = (_cvt_saturation_add_5 + cat(lit(0, width: 1).replicate(15), saturation_bits)[2].resize(5)).resize(5)
    _cvt_saturation_add_7 = (cat(lit(0, width: 1).replicate(15), saturation_bits)[3].resize(5) + cat(lit(0, width: 1).replicate(15), saturation_bits)[4].resize(5)).resize(5)
    _cvt_saturation_add_8 = (_cvt_saturation_add_7 + cat(lit(0, width: 1).replicate(15), saturation_bits)[5].resize(5)).resize(5)
    _cvt_saturation_add_9 = (cat(lit(0, width: 1).replicate(15), saturation_bits)[6].resize(5) + cat(lit(0, width: 1).replicate(15), saturation_bits)[7].resize(5)).resize(5)
    _cvt_saturation_add_10 = (_cvt_saturation_add_9 + cat(lit(0, width: 1).replicate(15), saturation_bits)[8].resize(5)).resize(5)
    _cvt_saturation_add_11 = (cat(lit(0, width: 1).replicate(15), saturation_bits)[9].resize(5) + cat(lit(0, width: 1).replicate(15), saturation_bits)[10].resize(5)).resize(5)
    _cvt_saturation_add_12 = (_cvt_saturation_add_11 + cat(lit(0, width: 1).replicate(15), saturation_bits)[11].resize(5)).resize(5)
    _cvt_saturation_add_13 = ((_cvt_saturation_add_6 + _cvt_saturation_add_8).resize(5) + (_cvt_saturation_add_10 + _cvt_saturation_add_12).resize(5)).resize(5)
    _cvt_saturation_add_14 = (cat(lit(0, width: 1).replicate(15), saturation_bits)[12].resize(5) + cat(lit(0, width: 1).replicate(15), saturation_bits)[13].resize(5)).resize(5)
    _cvt_saturation_add_15 = (_cvt_saturation_add_14 + cat(lit(0, width: 1).replicate(15), saturation_bits)[14].resize(5)).resize(5)
    cvt_saturation_add <= ((_cvt_saturation_add_13 + _cvt_saturation_add_15).resize(5) + cat(lit(0, width: 1).replicate(15), saturation_bits)[15].resize(5)).resize(5)
    cvt_saturation_sub <= lit(0, width: 1)
    cvt_saturation_clr <= op_en_load
    cvt_saturation_cen <= reg2dp_perf_sat_en
    cvt_sat_add_ext <= cvt_saturation_add
    cvt_sat_sub_ext <= cat(lit(0, width: 1).replicate(4), cvt_saturation_sub)
    cvt_sat_inc <= (cvt_sat_add_ext > cvt_sat_sub_ext)
    cvt_sat_dec <= (cvt_sat_add_ext < cvt_sat_sub_ext)
    cvt_sat_mod_ext <= mux(cvt_sat_inc, (cvt_sat_add_ext - cvt_sat_sub_ext), (cvt_sat_sub_ext - cvt_sat_add_ext))
    cvt_sat_sub_guard <= (reduce_or(cvt_saturation_cnt[31..1]) == lit(0, width: 1))
    cvt_sat_sub_act <= cvt_saturation_cnt[0]
    cvt_sat_sub_act_ext <= cat(lit(0, width: 1).replicate(4), cvt_sat_sub_act)
    cvt_sat_sub_flow <= ((cvt_sat_dec & cvt_sat_sub_guard) & (cvt_sat_sub_act_ext < cvt_sat_mod_ext))
    cvt_sat_add_guard <= (reduce_and(cvt_saturation_cnt[31..5]) == lit(1, width: 1))
    cvt_sat_add_act <= cvt_saturation_cnt[4..0]
    cvt_sat_add_act_ext <= cvt_sat_add_act
    cvt_sat_add_flow <= ((cvt_sat_inc & cvt_sat_add_guard) & ((cvt_sat_add_act_ext.resize(32) + cvt_sat_mod_ext.resize(32)).resize(32) > lit(31, width: 32)))
    _i_add_16 = mux(cvt_sat_add_flow, (lit(31, width: 32) - cvt_sat_add_act.resize(32)), mux(cvt_sat_sub_flow, lit(0, width: 32), cvt_saturation_add.resize(32)))
    i_add <= _i_add_16.resize(5)
    _i_sub_17 = mux(cvt_sat_sub_flow, cvt_sat_sub_act.resize(32), mux(cvt_sat_add_flow, lit(0, width: 32), cvt_saturation_sub.resize(32)))
    i_sub <= _i_sub_17.resize(1)
    cvt_sat_cvt_sat_adv <= (i_add != cat(lit(0, width: 1).replicate(4), i_sub))
    cvt_sat_cvt_sat_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), cvt_sat_cvt_sat_cnt_cur)
    cvt_sat_cvt_sat_cnt_mod <= ((cvt_sat_cvt_sat_cnt_cur.resize(34) + i_add.resize(34)).resize(34) - i_sub.resize(34))
    cvt_sat_cvt_sat_cnt_new <= mux(cvt_sat_cvt_sat_adv, ((cvt_sat_cvt_sat_cnt_cur.resize(34) + i_add.resize(34)).resize(34) - i_sub.resize(34)), cat(lit(0, width: 1), lit(0, width: 1), cvt_sat_cvt_sat_cnt_cur))
    _cvt_sat_cvt_sat_cnt_nxt_18 = mux(cvt_sat_cvt_sat_adv, ((cvt_sat_cvt_sat_cnt_cur.resize(34) + i_add.resize(34)).resize(34) - i_sub.resize(34)), cat(lit(0, width: 1), lit(0, width: 1), cvt_sat_cvt_sat_cnt_cur))
    cvt_sat_cvt_sat_cnt_nxt <= mux(cvt_saturation_clr, lit(0, width: 34), _cvt_sat_cvt_sat_cnt_nxt_18)
    cvt_saturation_cnt <= cvt_sat_cvt_sat_cnt_cur
    dp2reg_out_saturation <= cvt_saturation_cnt
    u_dpin_pack_cfg_dp_8 <= (~reduce_or(reg2dp_proc_precision))
    sdp_mrdma_data_in_pd <= u_dpin_pack_out_data
    u_bs_mul_pack_cfg_dp_8 <= (~reduce_or(reg2dp_proc_precision))
    bs_mul_in_pd <= u_bs_mul_pack_out_data
    u_bs_alu_pack_cfg_dp_8 <= (~reduce_or(reg2dp_proc_precision))
    bs_alu_in_pd <= u_bs_alu_pack_out_data
    u_bn_mul_pack_cfg_dp_8 <= (~reduce_or(reg2dp_proc_precision))
    bn_mul_in_pd <= u_bn_mul_pack_out_data
    u_bn_alu_pack_cfg_dp_8 <= (~reduce_or(reg2dp_proc_precision))
    bn_alu_in_pd <= u_bn_alu_pack_out_data
    sdp_cmux2dp_pd <= u_NV_NVDLA_SDP_cmux_sdp_cmux2dp_pd
    flop_bs_data_in_pd <= u_bs_dppack_out_data
    u_bs_cfg_mul_shift_value <= cfg_bs_mul_shift_value[5..0]
    u_bs_dpunpack_inp_data <= u_bs_chn_data_out
    flop_bs_data_out_pd <= u_bs_dpunpack_out_data
    flop_bn_data_in_pd <= u_bn_dppack_out_data
    u_bn_cfg_mul_shift_value <= cfg_bn_mul_shift_value[5..0]
    bn_data_out_pd <= u_bn_chn_data_out
    flop_bn_data_out_pd <= u_bn_dpunpack_out_data
    cvt_data_out_pd <= u_c_cvt_pd_out
    u_dpout_unpack_inp_data <= core2wdma_pd[7..0]
    sdp_dp2wdma_pd <= u_dpout_unpack_out_data
    sdp2pdp_pd <= pipe_p11_sdp2pdp_pd
    bs_data_out_pd <= cat(lit(0, width: 1), u_bs_chn_data_out)
  end
end
