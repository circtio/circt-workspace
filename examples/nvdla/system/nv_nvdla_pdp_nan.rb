# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_nan.v:2 (fixed configuration)
class NvNvdlaPdpNan < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_nan"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dp2reg_done
  input :nan_preproc_prdy
  input :pdp_rdma2dp_pd, width: 22
  input :pdp_rdma2dp_valid
  input :reg2dp_flying_mode
  input :reg2dp_nan_to_zero
  input :reg2dp_op_en
  output :dp2reg_inf_input_num, width: 32
  output :dp2reg_nan_input_num, width: 32
  output :nan_preproc_pd, width: 22
  output :nan_preproc_pvld
  output :pdp_rdma2dp_ready

  wire :datin_d, width: 22
  wire :cube_end_d1
  wire :din_pvld_d1
  wire :layer_flag
  wire :op_en_d1
  wire :waiting_for_op_en
  wire :wdma_layer_flag
  wire :cube_end
  wire :din_prdy_d1
  wire :layer_end
  wire :load_din
  wire :load_din_d1
  wire :onfly_en
  wire :op_en_load
  wire :pdp_rdma2dp_ready_f
  wire :wdma_done

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { op_en_d1: 0 } do
    op_en_d1 <= reg2dp_op_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { waiting_for_op_en: 1 } do
    _waiting_for_op_en_1 = mux(op_en_load, mux(onfly_en, lit(1, width: 1), mux((~onfly_en), lit(0, width: 1), waiting_for_op_en)), waiting_for_op_en)
    waiting_for_op_en <= mux((layer_end & (~onfly_en)), lit(1, width: 1), _waiting_for_op_en_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datin_d: 0 } do
    datin_d <= mux(load_din, pdp_rdma2dp_pd, datin_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { din_pvld_d1: 0 } do
    din_pvld_d1 <= mux((pdp_rdma2dp_valid & (~waiting_for_op_en)), lit(1, width: 1), mux(din_prdy_d1, lit(0, width: 1), din_pvld_d1))
  end

  behavior do
    dp2reg_inf_input_num <= lit(0, width: 32)
    dp2reg_nan_input_num <= lit(0, width: 32)
    pdp_rdma2dp_ready <= pdp_rdma2dp_ready_f
    pdp_rdma2dp_ready_f <= (((~din_pvld_d1) | din_prdy_d1) & (~waiting_for_op_en))
    load_din <= (pdp_rdma2dp_valid & pdp_rdma2dp_ready_f)
    onfly_en <= (reg2dp_flying_mode == lit(0, width: 1))
    op_en_load <= (reg2dp_op_en & (~op_en_d1))
    layer_end <= (reduce_and(cat(pdp_rdma2dp_pd[21], pdp_rdma2dp_pd[17])) & load_din)
    din_prdy_d1 <= nan_preproc_prdy
    nan_preproc_pd <= datin_d
    nan_preproc_pvld <= din_pvld_d1
  end
end
