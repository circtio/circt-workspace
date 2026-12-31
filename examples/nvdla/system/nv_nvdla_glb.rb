# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/glb/NV_NVDLA_glb.v:2 (fixed configuration)
class NvNvdlaGlb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_glb"
  end

  input :cacc2glb_done_intr_pd, width: 2
  input :cdma_dat2glb_done_intr_pd, width: 2
  input :cdma_wt2glb_done_intr_pd, width: 2
  input :cdp2glb_done_intr_pd, width: 2
  input :csb2glb_req_pd, width: 63
  input :csb2glb_req_pvld
  input :direct_reset_
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :nvdla_falcon_clk
  input :nvdla_falcon_rstn
  input :pdp2glb_done_intr_pd, width: 2
  input :sdp2glb_done_intr_pd, width: 2
  input :test_mode
  output :core_intr
  output :csb2glb_req_prdy
  output :glb2csb_resp_pd, width: 34
  output :glb2csb_resp_valid

  wire :cacc_done_mask0
  wire :cacc_done_mask1
  wire :cacc_done_status0
  wire :cacc_done_status1
  wire :cdma_dat_done_mask0
  wire :cdma_dat_done_mask1
  wire :cdma_dat_done_status0
  wire :cdma_dat_done_status1
  wire :cdma_wt_done_mask0
  wire :cdma_wt_done_mask1
  wire :cdma_wt_done_status0
  wire :cdma_wt_done_status1
  wire :cdp_done_mask0
  wire :cdp_done_mask1
  wire :cdp_done_status0
  wire :cdp_done_status1
  wire :pdp_done_mask0
  wire :pdp_done_mask1
  wire :pdp_done_status0
  wire :pdp_done_status1
  wire :sdp_done_mask0
  wire :sdp_done_mask1
  wire :sdp_done_set0_trigger
  wire :sdp_done_status0
  wire :sdp_done_status0_trigger
  wire :sdp_done_status1
  wire :req_wdat, width: 32
  wire :u_csb_glb2csb_resp_pd, width: 34
  wire :u_csb_req_wdat, width: 32
  wire :u_ic_req_wdat, width: 22

  instance :u_csb, NvNvdlaGlbCsb
  port :nvdla_core_clk => [:u_csb, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_csb, :nvdla_core_rstn]
  port :cacc_done_status0 => [:u_csb, :cacc_done_status0]
  port :cacc_done_status1 => [:u_csb, :cacc_done_status1]
  port :cdma_dat_done_status0 => [:u_csb, :cdma_dat_done_status0]
  port :cdma_dat_done_status1 => [:u_csb, :cdma_dat_done_status1]
  port :cdma_wt_done_status0 => [:u_csb, :cdma_wt_done_status0]
  port :cdma_wt_done_status1 => [:u_csb, :cdma_wt_done_status1]
  port :cdp_done_status0 => [:u_csb, :cdp_done_status0]
  port :cdp_done_status1 => [:u_csb, :cdp_done_status1]
  port :csb2glb_req_pd => [:u_csb, :csb2glb_req_pd]
  port :csb2glb_req_pvld => [:u_csb, :csb2glb_req_pvld]
  port :pdp_done_status0 => [:u_csb, :pdp_done_status0]
  port :pdp_done_status1 => [:u_csb, :pdp_done_status1]
  port :sdp_done_status0 => [:u_csb, :sdp_done_status0]
  port :sdp_done_status1 => [:u_csb, :sdp_done_status1]
  port [:u_csb, :cacc_done_mask0] => :cacc_done_mask0
  port [:u_csb, :cacc_done_mask1] => :cacc_done_mask1
  port [:u_csb, :cdma_dat_done_mask0] => :cdma_dat_done_mask0
  port [:u_csb, :cdma_dat_done_mask1] => :cdma_dat_done_mask1
  port [:u_csb, :cdma_wt_done_mask0] => :cdma_wt_done_mask0
  port [:u_csb, :cdma_wt_done_mask1] => :cdma_wt_done_mask1
  port [:u_csb, :cdp_done_mask0] => :cdp_done_mask0
  port [:u_csb, :cdp_done_mask1] => :cdp_done_mask1
  port [:u_csb, :csb2glb_req_prdy] => :csb2glb_req_prdy
  port [:u_csb, :glb2csb_resp_pd] => :u_csb_glb2csb_resp_pd
  port [:u_csb, :glb2csb_resp_valid] => :glb2csb_resp_valid
  port [:u_csb, :pdp_done_mask0] => :pdp_done_mask0
  port [:u_csb, :pdp_done_mask1] => :pdp_done_mask1
  port [:u_csb, :req_wdat] => :u_csb_req_wdat
  port [:u_csb, :sdp_done_mask0] => :sdp_done_mask0
  port [:u_csb, :sdp_done_mask1] => :sdp_done_mask1
  port [:u_csb, :sdp_done_set0_trigger] => :sdp_done_set0_trigger
  port [:u_csb, :sdp_done_status0_trigger] => :sdp_done_status0_trigger

  instance :u_ic, NvNvdlaGlbIc
  port :nvdla_core_clk => [:u_ic, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ic, :nvdla_core_rstn]
  port :cacc2glb_done_intr_pd => [:u_ic, :cacc2glb_done_intr_pd]
  port :cacc_done_mask0 => [:u_ic, :cacc_done_mask0]
  port :cacc_done_mask1 => [:u_ic, :cacc_done_mask1]
  port :cdma_dat2glb_done_intr_pd => [:u_ic, :cdma_dat2glb_done_intr_pd]
  port :cdma_dat_done_mask0 => [:u_ic, :cdma_dat_done_mask0]
  port :cdma_dat_done_mask1 => [:u_ic, :cdma_dat_done_mask1]
  port :cdma_wt2glb_done_intr_pd => [:u_ic, :cdma_wt2glb_done_intr_pd]
  port :cdma_wt_done_mask0 => [:u_ic, :cdma_wt_done_mask0]
  port :cdma_wt_done_mask1 => [:u_ic, :cdma_wt_done_mask1]
  port :cdp2glb_done_intr_pd => [:u_ic, :cdp2glb_done_intr_pd]
  port :cdp_done_mask0 => [:u_ic, :cdp_done_mask0]
  port :cdp_done_mask1 => [:u_ic, :cdp_done_mask1]
  port :nvdla_falcon_clk => [:u_ic, :nvdla_falcon_clk]
  port :nvdla_falcon_rstn => [:u_ic, :nvdla_falcon_rstn]
  port :pdp2glb_done_intr_pd => [:u_ic, :pdp2glb_done_intr_pd]
  port :pdp_done_mask0 => [:u_ic, :pdp_done_mask0]
  port :pdp_done_mask1 => [:u_ic, :pdp_done_mask1]
  port :u_ic_req_wdat => [:u_ic, :req_wdat]
  port :sdp2glb_done_intr_pd => [:u_ic, :sdp2glb_done_intr_pd]
  port :sdp_done_mask0 => [:u_ic, :sdp_done_mask0]
  port :sdp_done_mask1 => [:u_ic, :sdp_done_mask1]
  port :sdp_done_set0_trigger => [:u_ic, :sdp_done_set0_trigger]
  port :sdp_done_status0_trigger => [:u_ic, :sdp_done_status0_trigger]
  port [:u_ic, :cacc_done_status0] => :cacc_done_status0
  port [:u_ic, :cacc_done_status1] => :cacc_done_status1
  port [:u_ic, :cdma_dat_done_status0] => :cdma_dat_done_status0
  port [:u_ic, :cdma_dat_done_status1] => :cdma_dat_done_status1
  port [:u_ic, :cdma_wt_done_status0] => :cdma_wt_done_status0
  port [:u_ic, :cdma_wt_done_status1] => :cdma_wt_done_status1
  port [:u_ic, :cdp_done_status0] => :cdp_done_status0
  port [:u_ic, :cdp_done_status1] => :cdp_done_status1
  port [:u_ic, :core_intr] => :core_intr
  port [:u_ic, :pdp_done_status0] => :pdp_done_status0
  port [:u_ic, :pdp_done_status1] => :pdp_done_status1
  port [:u_ic, :sdp_done_status0] => :sdp_done_status0
  port [:u_ic, :sdp_done_status1] => :sdp_done_status1

  behavior do
    glb2csb_resp_pd <= u_csb_glb2csb_resp_pd
    req_wdat <= u_csb_req_wdat
    u_ic_req_wdat <= req_wdat[21..0]
  end
end
