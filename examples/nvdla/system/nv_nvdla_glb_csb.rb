# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/glb/NV_NVDLA_GLB_csb.v:2 (fixed configuration)
class NvNvdlaGlbCsb < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_GLB_csb"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cacc_done_status0
  input :cacc_done_status1
  input :cdma_dat_done_status0
  input :cdma_dat_done_status1
  input :cdma_wt_done_status0
  input :cdma_wt_done_status1
  input :cdp_done_status0
  input :cdp_done_status1
  input :csb2glb_req_pd, width: 63
  input :csb2glb_req_pvld
  input :pdp_done_status0
  input :pdp_done_status1
  input :sdp_done_status0
  input :sdp_done_status1
  output :cacc_done_mask0
  output :cacc_done_mask1
  output :cdma_dat_done_mask0
  output :cdma_dat_done_mask1
  output :cdma_wt_done_mask0
  output :cdma_wt_done_mask1
  output :cdp_done_mask0
  output :cdp_done_mask1
  output :csb2glb_req_prdy
  output :glb2csb_resp_pd, width: 34
  output :glb2csb_resp_valid
  output :pdp_done_mask0
  output :pdp_done_mask1
  output :req_wdat, width: 32
  output :sdp_done_mask0
  output :sdp_done_mask1
  output :sdp_done_set0_trigger
  output :sdp_done_status0_trigger

  wire :req_pd, width: 63
  wire :req_vld
  wire :bdma_done_set0
  wire :bdma_done_set1
  wire :cacc_done_set0
  wire :cacc_done_set1
  wire :cdma_dat_done_set0
  wire :cdma_dat_done_set1
  wire :cdma_wt_done_set0
  wire :cdma_wt_done_set1
  wire :cdp_done_set0
  wire :cdp_done_set1
  wire :pdp_done_set0
  wire :pdp_done_set1
  wire :reg_offset, width: 12
  wire :reg_rd_data, width: 32
  wire :reg_wr_data, width: 32
  wire :reg_wr_en
  wire :req_addr, width: 22
  wire :req_level_NC, width: 2
  wire :req_nposted
  wire :req_srcpriv_NC
  wire :req_wrbe_NC, width: 4
  wire :req_write
  wire :rsp_pd, width: 34
  wire :rsp_rd_error
  wire :rsp_rd_pd, width: 33
  wire :rsp_rd_rdat, width: 32
  wire :rsp_rd_vld
  wire :rsp_vld
  wire :rsp_wr_error
  wire :rsp_wr_pd, width: 33
  wire :rsp_wr_rdat, width: 32
  wire :rsp_wr_vld
  wire :rubik_done_set0
  wire :rubik_done_set1
  wire :sdp_done_set0
  wire :sdp_done_set1
  wire :u_reg_reg_rd_data, width: 32
  wire :u_reg_bdma_done_status0
  wire :u_reg_bdma_done_status1
  wire :u_reg_rubik_done_status0
  wire :u_reg_rubik_done_status1
  wire :rsp_pd_32_0, width: 33
  wire :rsp_pd_33_33

  instance :u_reg, NvNvdlaGlbCsbReg
  port [:u_reg, :reg_rd_data] => :u_reg_reg_rd_data
  port :reg_offset => [:u_reg, :reg_offset]
  port :reg_wr_data => [:u_reg, :reg_wr_data]
  port :reg_wr_en => [:u_reg, :reg_wr_en]
  port :nvdla_core_clk => [:u_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_reg, :nvdla_core_rstn]
  port [:u_reg, :cacc_done_mask0] => :cacc_done_mask0
  port [:u_reg, :cacc_done_mask1] => :cacc_done_mask1
  port [:u_reg, :cdma_dat_done_mask0] => :cdma_dat_done_mask0
  port [:u_reg, :cdma_dat_done_mask1] => :cdma_dat_done_mask1
  port [:u_reg, :cdma_wt_done_mask0] => :cdma_wt_done_mask0
  port [:u_reg, :cdma_wt_done_mask1] => :cdma_wt_done_mask1
  port [:u_reg, :cdp_done_mask0] => :cdp_done_mask0
  port [:u_reg, :cdp_done_mask1] => :cdp_done_mask1
  port [:u_reg, :pdp_done_mask0] => :pdp_done_mask0
  port [:u_reg, :pdp_done_mask1] => :pdp_done_mask1
  port [:u_reg, :sdp_done_mask0] => :sdp_done_mask0
  port [:u_reg, :sdp_done_mask1] => :sdp_done_mask1
  port [:u_reg, :sdp_done_set0_trigger] => :sdp_done_set0_trigger
  port [:u_reg, :sdp_done_status0_trigger] => :sdp_done_status0_trigger
  port :bdma_done_set0 => [:u_reg, :bdma_done_set0]
  port :bdma_done_set1 => [:u_reg, :bdma_done_set1]
  port :cacc_done_set0 => [:u_reg, :cacc_done_set0]
  port :cacc_done_set1 => [:u_reg, :cacc_done_set1]
  port :cdma_dat_done_set0 => [:u_reg, :cdma_dat_done_set0]
  port :cdma_dat_done_set1 => [:u_reg, :cdma_dat_done_set1]
  port :cdma_wt_done_set0 => [:u_reg, :cdma_wt_done_set0]
  port :cdma_wt_done_set1 => [:u_reg, :cdma_wt_done_set1]
  port :cdp_done_set0 => [:u_reg, :cdp_done_set0]
  port :cdp_done_set1 => [:u_reg, :cdp_done_set1]
  port :pdp_done_set0 => [:u_reg, :pdp_done_set0]
  port :pdp_done_set1 => [:u_reg, :pdp_done_set1]
  port :rubik_done_set0 => [:u_reg, :rubik_done_set0]
  port :rubik_done_set1 => [:u_reg, :rubik_done_set1]
  port :sdp_done_set0 => [:u_reg, :sdp_done_set0]
  port :sdp_done_set1 => [:u_reg, :sdp_done_set1]
  port :u_reg_bdma_done_status0 => [:u_reg, :bdma_done_status0]
  port :u_reg_bdma_done_status1 => [:u_reg, :bdma_done_status1]
  port :cacc_done_status0 => [:u_reg, :cacc_done_status0]
  port :cacc_done_status1 => [:u_reg, :cacc_done_status1]
  port :cdma_dat_done_status0 => [:u_reg, :cdma_dat_done_status0]
  port :cdma_dat_done_status1 => [:u_reg, :cdma_dat_done_status1]
  port :cdma_wt_done_status0 => [:u_reg, :cdma_wt_done_status0]
  port :cdma_wt_done_status1 => [:u_reg, :cdma_wt_done_status1]
  port :cdp_done_status0 => [:u_reg, :cdp_done_status0]
  port :cdp_done_status1 => [:u_reg, :cdp_done_status1]
  port :pdp_done_status0 => [:u_reg, :pdp_done_status0]
  port :pdp_done_status1 => [:u_reg, :pdp_done_status1]
  port :u_reg_rubik_done_status0 => [:u_reg, :rubik_done_status0]
  port :u_reg_rubik_done_status1 => [:u_reg, :rubik_done_status1]
  port :sdp_done_status0 => [:u_reg, :sdp_done_status0]
  port :sdp_done_status1 => [:u_reg, :sdp_done_status1]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_vld: 0 } do
    req_vld <= csb2glb_req_pvld
  end

  sequential clock: :nvdla_core_clk do
    req_pd <= mux((csb2glb_req_pvld == lit(1, width: 1)), csb2glb_req_pd, req_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { glb2csb_resp_valid: 0 } do
    glb2csb_resp_valid <= rsp_vld
  end

  sequential clock: :nvdla_core_clk do
    glb2csb_resp_pd <= mux((rsp_vld == lit(1, width: 1)), rsp_pd, glb2csb_resp_pd)
  end

  behavior do
    bdma_done_set0 <= lit(0, width: 1)
    bdma_done_set1 <= lit(0, width: 1)
    cdp_done_set0 <= lit(0, width: 1)
    cdp_done_set1 <= lit(0, width: 1)
    pdp_done_set0 <= lit(0, width: 1)
    pdp_done_set1 <= lit(0, width: 1)
    sdp_done_set0 <= lit(0, width: 1)
    sdp_done_set1 <= lit(0, width: 1)
    rubik_done_set0 <= lit(0, width: 1)
    rubik_done_set1 <= lit(0, width: 1)
    cdma_dat_done_set0 <= lit(0, width: 1)
    cdma_dat_done_set1 <= lit(0, width: 1)
    cdma_wt_done_set0 <= lit(0, width: 1)
    cdma_wt_done_set1 <= lit(0, width: 1)
    cacc_done_set0 <= lit(0, width: 1)
    cacc_done_set1 <= lit(0, width: 1)
    csb2glb_req_prdy <= lit(1, width: 1)
    req_level_NC <= req_pd[62..61]
    req_nposted <= req_pd[55]
    req_addr <= req_pd[21..0]
    req_wrbe_NC <= req_pd[60..57]
    req_srcpriv_NC <= req_pd[56]
    req_write <= req_pd[54]
    req_wdat <= req_pd[53..22]
    rsp_rd_vld <= (req_vld & (~req_write))
    rsp_rd_rdat <= (rsp_rd_vld.replicate(32) & reg_rd_data)
    rsp_rd_error <= lit(0, width: 1)
    rsp_wr_vld <= ((req_vld & req_write) & req_nposted)
    rsp_wr_rdat <= lit(0, width: 32)
    rsp_wr_error <= lit(0, width: 1)
    rsp_vld <= (rsp_rd_vld | rsp_wr_vld)
    reg_offset <= cat(req_addr[9..0], lit(0, width: 1).replicate(2))
    reg_wr_en <= (req_vld & req_write)
    reg_wr_data <= req_wdat
    reg_rd_data <= u_reg_reg_rd_data
    u_reg_bdma_done_status0 <= lit(0, width: 1)
    u_reg_bdma_done_status1 <= lit(0, width: 1)
    u_reg_rubik_done_status0 <= lit(0, width: 1)
    u_reg_rubik_done_status1 <= lit(0, width: 1)
    rsp_rd_pd <= cat(rsp_rd_error, rsp_rd_rdat)
    rsp_wr_pd <= cat(rsp_wr_error, rsp_wr_rdat)
    rsp_pd_32_0 <= ((rsp_rd_vld.replicate(33) & rsp_rd_pd) | (rsp_wr_vld.replicate(33) & rsp_wr_pd))
    rsp_pd_33_33 <= rsp_wr_vld.replicate(1)
    rsp_pd <= cat(rsp_pd_33_33, rsp_pd_32_0)
  end
end
