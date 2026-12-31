# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_csb.v:2 (fixed configuration)
class NvNvdlaMcifCsb < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_csb"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :csb2mcif_req_pd, width: 63
  input :csb2mcif_req_pvld
  input :dp2reg_idle
  output :csb2mcif_req_prdy
  output :mcif2csb_resp_pd, width: 34
  output :mcif2csb_resp_valid
  output :reg2dp_rd_os_cnt, width: 8
  output :reg2dp_rd_weight_bdma, width: 8
  output :reg2dp_rd_weight_cdma_dat, width: 8
  output :reg2dp_rd_weight_cdma_wt, width: 8
  output :reg2dp_rd_weight_cdp, width: 8
  output :reg2dp_rd_weight_pdp, width: 8
  output :reg2dp_rd_weight_rbk, width: 8
  output :reg2dp_rd_weight_rsv_0, width: 8
  output :reg2dp_rd_weight_rsv_1, width: 8
  output :reg2dp_rd_weight_sdp, width: 8
  output :reg2dp_rd_weight_sdp_b, width: 8
  output :reg2dp_rd_weight_sdp_e, width: 8
  output :reg2dp_rd_weight_sdp_n, width: 8
  output :reg2dp_wr_os_cnt, width: 8
  output :reg2dp_wr_weight_bdma, width: 8
  output :reg2dp_wr_weight_cdp, width: 8
  output :reg2dp_wr_weight_pdp, width: 8
  output :reg2dp_wr_weight_rbk, width: 8
  output :reg2dp_wr_weight_rsv_0, width: 8
  output :reg2dp_wr_weight_rsv_1, width: 8
  output :reg2dp_wr_weight_rsv_2, width: 8
  output :reg2dp_wr_weight_sdp, width: 8

  wire :req_pd, width: 63
  wire :req_vld
  wire :reg_offset, width: 12
  wire :reg_rd_data, width: 32
  wire :reg_wr_data, width: 32
  wire :reg_wr_en
  wire :req_addr, width: 22
  wire :req_level_NC, width: 2
  wire :req_nposted
  wire :req_srcpriv_NC
  wire :req_wdat, width: 32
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
  wire :u_reg_reg_rd_data, width: 32
  wire :u_reg_rd_os_cnt, width: 8
  wire :u_reg_wr_os_cnt, width: 8
  wire :u_reg_rd_weight_bdma, width: 8
  wire :u_reg_rd_weight_cdp, width: 8
  wire :u_reg_rd_weight_pdp, width: 8
  wire :u_reg_rd_weight_sdp, width: 8
  wire :u_reg_rd_weight_cdma_dat, width: 8
  wire :u_reg_rd_weight_sdp_b, width: 8
  wire :u_reg_rd_weight_sdp_e, width: 8
  wire :u_reg_rd_weight_sdp_n, width: 8
  wire :u_reg_rd_weight_cdma_wt, width: 8
  wire :u_reg_rd_weight_rbk, width: 8
  wire :u_reg_rd_weight_rsv_0, width: 8
  wire :u_reg_rd_weight_rsv_1, width: 8
  wire :u_reg_wr_weight_bdma, width: 8
  wire :u_reg_wr_weight_cdp, width: 8
  wire :u_reg_wr_weight_pdp, width: 8
  wire :u_reg_wr_weight_sdp, width: 8
  wire :u_reg_wr_weight_rbk, width: 8
  wire :u_reg_wr_weight_rsv_0, width: 8
  wire :u_reg_wr_weight_rsv_1, width: 8
  wire :u_reg_wr_weight_rsv_2, width: 8
  wire :rsp_pd_32_0, width: 33
  wire :rsp_pd_33_33

  instance :u_reg, NvNvdlaMcifCsbReg
  port [:u_reg, :reg_rd_data] => :u_reg_reg_rd_data
  port :reg_offset => [:u_reg, :reg_offset]
  port :reg_wr_data => [:u_reg, :reg_wr_data]
  port :reg_wr_en => [:u_reg, :reg_wr_en]
  port :nvdla_core_clk => [:u_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_reg, :nvdla_core_rstn]
  port [:u_reg, :rd_os_cnt] => :u_reg_rd_os_cnt
  port [:u_reg, :wr_os_cnt] => :u_reg_wr_os_cnt
  port [:u_reg, :rd_weight_bdma] => :u_reg_rd_weight_bdma
  port [:u_reg, :rd_weight_cdp] => :u_reg_rd_weight_cdp
  port [:u_reg, :rd_weight_pdp] => :u_reg_rd_weight_pdp
  port [:u_reg, :rd_weight_sdp] => :u_reg_rd_weight_sdp
  port [:u_reg, :rd_weight_cdma_dat] => :u_reg_rd_weight_cdma_dat
  port [:u_reg, :rd_weight_sdp_b] => :u_reg_rd_weight_sdp_b
  port [:u_reg, :rd_weight_sdp_e] => :u_reg_rd_weight_sdp_e
  port [:u_reg, :rd_weight_sdp_n] => :u_reg_rd_weight_sdp_n
  port [:u_reg, :rd_weight_cdma_wt] => :u_reg_rd_weight_cdma_wt
  port [:u_reg, :rd_weight_rbk] => :u_reg_rd_weight_rbk
  port [:u_reg, :rd_weight_rsv_0] => :u_reg_rd_weight_rsv_0
  port [:u_reg, :rd_weight_rsv_1] => :u_reg_rd_weight_rsv_1
  port [:u_reg, :wr_weight_bdma] => :u_reg_wr_weight_bdma
  port [:u_reg, :wr_weight_cdp] => :u_reg_wr_weight_cdp
  port [:u_reg, :wr_weight_pdp] => :u_reg_wr_weight_pdp
  port [:u_reg, :wr_weight_sdp] => :u_reg_wr_weight_sdp
  port [:u_reg, :wr_weight_rbk] => :u_reg_wr_weight_rbk
  port [:u_reg, :wr_weight_rsv_0] => :u_reg_wr_weight_rsv_0
  port [:u_reg, :wr_weight_rsv_1] => :u_reg_wr_weight_rsv_1
  port [:u_reg, :wr_weight_rsv_2] => :u_reg_wr_weight_rsv_2
  port :dp2reg_idle => [:u_reg, :idle]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_vld: 0 } do
    req_vld <= csb2mcif_req_pvld
  end

  sequential clock: :nvdla_core_clk do
    req_pd <= case_expr(csb2mcif_req_pvld, {
      1 => csb2mcif_req_pd,
      0 => req_pd
    }, default: lit(0, width: 63), width: 63)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mcif2csb_resp_valid: 0 } do
    mcif2csb_resp_valid <= rsp_vld
  end

  sequential clock: :nvdla_core_clk do
    mcif2csb_resp_pd <= case_expr(rsp_vld, {
      1 => rsp_pd,
      0 => mcif2csb_resp_pd
    }, default: lit(0, width: 34), width: 34)
  end

  behavior do
    csb2mcif_req_prdy <= lit(1, width: 1)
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
    reg2dp_rd_os_cnt <= u_reg_rd_os_cnt
    reg2dp_wr_os_cnt <= u_reg_wr_os_cnt
    reg2dp_rd_weight_bdma <= u_reg_rd_weight_bdma
    reg2dp_rd_weight_cdp <= u_reg_rd_weight_cdp
    reg2dp_rd_weight_pdp <= u_reg_rd_weight_pdp
    reg2dp_rd_weight_sdp <= u_reg_rd_weight_sdp
    reg2dp_rd_weight_cdma_dat <= u_reg_rd_weight_cdma_dat
    reg2dp_rd_weight_sdp_b <= u_reg_rd_weight_sdp_b
    reg2dp_rd_weight_sdp_e <= u_reg_rd_weight_sdp_e
    reg2dp_rd_weight_sdp_n <= u_reg_rd_weight_sdp_n
    reg2dp_rd_weight_cdma_wt <= u_reg_rd_weight_cdma_wt
    reg2dp_rd_weight_rbk <= u_reg_rd_weight_rbk
    reg2dp_rd_weight_rsv_0 <= u_reg_rd_weight_rsv_0
    reg2dp_rd_weight_rsv_1 <= u_reg_rd_weight_rsv_1
    reg2dp_wr_weight_bdma <= u_reg_wr_weight_bdma
    reg2dp_wr_weight_cdp <= u_reg_wr_weight_cdp
    reg2dp_wr_weight_pdp <= u_reg_wr_weight_pdp
    reg2dp_wr_weight_sdp <= u_reg_wr_weight_sdp
    reg2dp_wr_weight_rbk <= u_reg_wr_weight_rbk
    reg2dp_wr_weight_rsv_0 <= u_reg_wr_weight_rsv_0
    reg2dp_wr_weight_rsv_1 <= u_reg_wr_weight_rsv_1
    reg2dp_wr_weight_rsv_2 <= u_reg_wr_weight_rsv_2
    rsp_rd_pd <= cat(rsp_rd_error, rsp_rd_rdat)
    rsp_wr_pd <= cat(rsp_wr_error, rsp_wr_rdat)
    rsp_pd_32_0 <= ((rsp_rd_vld.replicate(33) & rsp_rd_pd) | (rsp_wr_vld.replicate(33) & rsp_wr_pd))
    rsp_pd_33_33 <= rsp_wr_vld.replicate(1)
    rsp_pd <= cat(rsp_pd_33_33, rsp_pd_32_0)
  end
end
