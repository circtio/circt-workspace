# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/glb/NV_NVDLA_GLB_ic.v:2 (fixed configuration)
class NvNvdlaGlbIc < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_GLB_ic"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cacc2glb_done_intr_pd, width: 2
  input :cacc_done_mask0
  input :cacc_done_mask1
  input :cdma_dat2glb_done_intr_pd, width: 2
  input :cdma_dat_done_mask0
  input :cdma_dat_done_mask1
  input :cdma_wt2glb_done_intr_pd, width: 2
  input :cdma_wt_done_mask0
  input :cdma_wt_done_mask1
  input :cdp2glb_done_intr_pd, width: 2
  input :cdp_done_mask0
  input :cdp_done_mask1
  input :nvdla_falcon_clk
  input :nvdla_falcon_rstn
  input :pdp2glb_done_intr_pd, width: 2
  input :pdp_done_mask0
  input :pdp_done_mask1
  input :req_wdat, width: 22
  input :sdp2glb_done_intr_pd, width: 2
  input :sdp_done_mask0
  input :sdp_done_mask1
  input :sdp_done_set0_trigger
  input :sdp_done_status0_trigger
  output :cacc_done_status0
  output :cacc_done_status1
  output :cdma_dat_done_status0
  output :cdma_dat_done_status1
  output :cdma_wt_done_status0
  output :cdma_wt_done_status1
  output :cdp_done_status0
  output :cdp_done_status1
  output :core_intr
  output :pdp_done_status0
  output :pdp_done_status1
  output :sdp_done_status0
  output :sdp_done_status1

  wire :cacc_done_status0_w
  wire :cacc_done_status1_w
  wire :cdma_dat_done_status0_w
  wire :cdma_dat_done_status1_w
  wire :cdma_wt_done_status0_w
  wire :cdma_wt_done_status1_w
  wire :cdp_done_status0_w
  wire :cdp_done_status1_w
  wire :pdp_done_status0_w
  wire :pdp_done_status1_w
  wire :sdp_done_status0_w
  wire :sdp_done_status1_w
  wire :core_intr_d
  wire :done_source, width: 16
  wire :core_intr_w
  wire :done_set, width: 16
  wire :done_wr_clr, width: 16

  instance :u_sync_core_intr, NvNvdlaSync3dC
  port :nvdla_falcon_clk => [:u_sync_core_intr, :clk]
  port :nvdla_falcon_rstn => [:u_sync_core_intr, :rst]
  port :core_intr_d => [:u_sync_core_intr, :sync_i]
  port [:u_sync_core_intr, :sync_o] => :core_intr

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { done_source: 0 } do
    done_source <= cat(
      cacc2glb_done_intr_pd, cdma_wt2glb_done_intr_pd, cdma_dat2glb_done_intr_pd, lit(0, width: 2),
      lit(0, width: 2), pdp2glb_done_intr_pd, cdp2glb_done_intr_pd, sdp2glb_done_intr_pd
    )
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp_done_status0: 0 } do
    sdp_done_status0 <= sdp_done_status0_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp_done_status1: 0 } do
    sdp_done_status1 <= sdp_done_status1_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdp_done_status0: 0 } do
    cdp_done_status0 <= cdp_done_status0_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdp_done_status1: 0 } do
    cdp_done_status1 <= cdp_done_status1_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_done_status0: 0 } do
    pdp_done_status0 <= pdp_done_status0_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_done_status1: 0 } do
    pdp_done_status1 <= pdp_done_status1_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma_dat_done_status0: 0 } do
    cdma_dat_done_status0 <= cdma_dat_done_status0_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma_dat_done_status1: 0 } do
    cdma_dat_done_status1 <= cdma_dat_done_status1_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma_wt_done_status0: 0 } do
    cdma_wt_done_status0 <= cdma_wt_done_status0_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma_wt_done_status1: 0 } do
    cdma_wt_done_status1 <= cdma_wt_done_status1_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cacc_done_status0: 0 } do
    cacc_done_status0 <= cacc_done_status0_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cacc_done_status1: 0 } do
    cacc_done_status1 <= cacc_done_status1_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { core_intr_d: 0 } do
    core_intr_d <= core_intr_w
  end

  behavior do
    done_wr_clr <= mux(sdp_done_status0_trigger, cat(req_wdat[21..16], req_wdat[9..0]), lit(0, width: 16))
    done_set <= mux(sdp_done_set0_trigger, cat(req_wdat[21..16], req_wdat[9..0]), lit(0, width: 16))
    sdp_done_status0_w <= mux((done_set[0] | done_source[0]), lit(1, width: 1), mux(done_wr_clr[0], lit(0, width: 1), sdp_done_status0))
    sdp_done_status1_w <= mux((done_set[1] | done_source[1]), lit(1, width: 1), mux(done_wr_clr[1], lit(0, width: 1), sdp_done_status1))
    cdp_done_status0_w <= mux((done_set[2] | done_source[2]), lit(1, width: 1), mux(done_wr_clr[2], lit(0, width: 1), cdp_done_status0))
    cdp_done_status1_w <= mux((done_set[3] | done_source[3]), lit(1, width: 1), mux(done_wr_clr[3], lit(0, width: 1), cdp_done_status1))
    pdp_done_status0_w <= mux((done_set[4] | done_source[4]), lit(1, width: 1), mux(done_wr_clr[4], lit(0, width: 1), pdp_done_status0))
    pdp_done_status1_w <= mux((done_set[5] | done_source[5]), lit(1, width: 1), mux(done_wr_clr[5], lit(0, width: 1), pdp_done_status1))
    cdma_dat_done_status0_w <= mux((done_set[10] | done_source[10]), lit(1, width: 1), mux(done_wr_clr[10], lit(0, width: 1), cdma_dat_done_status0))
    cdma_dat_done_status1_w <= mux((done_set[11] | done_source[11]), lit(1, width: 1), mux(done_wr_clr[11], lit(0, width: 1), cdma_dat_done_status1))
    cdma_wt_done_status0_w <= mux((done_set[12] | done_source[12]), lit(1, width: 1), mux(done_wr_clr[12], lit(0, width: 1), cdma_wt_done_status0))
    cdma_wt_done_status1_w <= mux((done_set[13] | done_source[13]), lit(1, width: 1), mux(done_wr_clr[13], lit(0, width: 1), cdma_wt_done_status1))
    cacc_done_status0_w <= mux((done_set[14] | done_source[14]), lit(1, width: 1), mux(done_wr_clr[14], lit(0, width: 1), cacc_done_status0))
    cacc_done_status1_w <= mux((done_set[15] | done_source[15]), lit(1, width: 1), mux(done_wr_clr[15], lit(0, width: 1), cacc_done_status1))
    _core_intr_w_1 = ((((~sdp_done_mask0) & sdp_done_status0) | ((~sdp_done_mask1) & sdp_done_status1)) | ((~cdp_done_mask0) & cdp_done_status0))
    _core_intr_w_2 = ((_core_intr_w_1 | ((~cdp_done_mask1) & cdp_done_status1)) | ((~pdp_done_mask0) & pdp_done_status0))
    _core_intr_w_3 = ((_core_intr_w_2 | ((~pdp_done_mask1) & pdp_done_status1)) | ((~cdma_dat_done_mask0) & cdma_dat_done_status0))
    _core_intr_w_4 = ((_core_intr_w_3 | ((~cdma_dat_done_mask1) & cdma_dat_done_status1)) | ((~cdma_wt_done_mask0) & cdma_wt_done_status0))
    _core_intr_w_5 = ((_core_intr_w_4 | ((~cdma_wt_done_mask1) & cdma_wt_done_status1)) | ((~cacc_done_mask0) & cacc_done_status0))
    core_intr_w <= (_core_intr_w_5 | ((~cacc_done_mask1) & cacc_done_status1))
  end
end
