# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csb_master/NV_NVDLA_csb_master.v:2 (fixed configuration)
class NvNvdlaCsbMaster < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_csb_master"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :nvdla_falcon_clk
  input :nvdla_falcon_rstn
  input :pwrbus_ram_pd, width: 32
  input :csb2nvdla_valid
  output :csb2nvdla_ready
  input :csb2nvdla_addr, width: 16
  input :csb2nvdla_wdat, width: 32
  input :csb2nvdla_write
  input :csb2nvdla_nposted
  output :nvdla2csb_valid
  output :nvdla2csb_data, width: 32
  output :nvdla2csb_wr_complete
  output :csb2cfgrom_req_pvld
  input :csb2cfgrom_req_prdy
  output :csb2cfgrom_req_pd, width: 63
  input :cfgrom2csb_resp_valid
  input :cfgrom2csb_resp_pd, width: 34
  output :csb2glb_req_pvld
  input :csb2glb_req_prdy
  output :csb2glb_req_pd, width: 63
  input :glb2csb_resp_valid
  input :glb2csb_resp_pd, width: 34
  output :csb2mcif_req_pvld
  input :csb2mcif_req_prdy
  output :csb2mcif_req_pd, width: 63
  input :mcif2csb_resp_valid
  input :mcif2csb_resp_pd, width: 34
  output :csb2cdma_req_pvld
  input :csb2cdma_req_prdy
  output :csb2cdma_req_pd, width: 63
  input :cdma2csb_resp_valid
  input :cdma2csb_resp_pd, width: 34
  output :csb2csc_req_pvld
  input :csb2csc_req_prdy
  output :csb2csc_req_pd, width: 63
  input :csc2csb_resp_valid
  input :csc2csb_resp_pd, width: 34
  output :csb2cmac_a_req_pvld
  input :csb2cmac_a_req_prdy
  output :csb2cmac_a_req_pd, width: 63
  input :cmac_a2csb_resp_valid
  input :cmac_a2csb_resp_pd, width: 34
  output :csb2cmac_b_req_pvld
  input :csb2cmac_b_req_prdy
  output :csb2cmac_b_req_pd, width: 63
  input :cmac_b2csb_resp_valid
  input :cmac_b2csb_resp_pd, width: 34
  output :csb2cacc_req_pvld
  input :csb2cacc_req_prdy
  output :csb2cacc_req_pd, width: 63
  input :cacc2csb_resp_valid
  input :cacc2csb_resp_pd, width: 34
  output :csb2sdp_rdma_req_pvld
  input :csb2sdp_rdma_req_prdy
  output :csb2sdp_rdma_req_pd, width: 63
  input :sdp_rdma2csb_resp_valid
  input :sdp_rdma2csb_resp_pd, width: 34
  output :csb2sdp_req_pvld
  input :csb2sdp_req_prdy
  output :csb2sdp_req_pd, width: 63
  input :sdp2csb_resp_valid
  input :sdp2csb_resp_pd, width: 34
  output :csb2pdp_rdma_req_pvld
  input :csb2pdp_rdma_req_prdy
  output :csb2pdp_rdma_req_pd, width: 63
  input :pdp_rdma2csb_resp_valid
  input :pdp_rdma2csb_resp_pd, width: 34
  output :csb2pdp_req_pvld
  input :csb2pdp_req_prdy
  output :csb2pdp_req_pd, width: 63
  input :pdp2csb_resp_valid
  input :pdp2csb_resp_pd, width: 34
  output :csb2cdp_rdma_req_pvld
  input :csb2cdp_rdma_req_prdy
  output :csb2cdp_rdma_req_pd, width: 63
  input :cdp_rdma2csb_resp_valid
  input :cdp_rdma2csb_resp_pd, width: 34
  output :csb2cdp_req_pvld
  input :csb2cdp_req_prdy
  output :csb2cdp_req_pd, width: 63
  input :cdp2csb_resp_valid
  input :cdp2csb_resp_pd, width: 34

  wire :csb2cfgrom_req_pd_tmp, width: 50
  wire :cfgrom_req_pvld
  wire :cfgrom_resp_pd, width: 34
  wire :cfgrom_resp_valid
  wire :csb2cfgrom_req_en
  wire :csb2cfgrom_req_pvld_w
  wire :cfgrom_req_pvld_w
  wire :csb2glb_req_pd_tmp, width: 50
  wire :glb_req_pvld
  wire :glb_resp_pd, width: 34
  wire :glb_resp_valid
  wire :csb2glb_req_en
  wire :csb2glb_req_pvld_w
  wire :glb_req_pvld_w
  wire :csb2mcif_req_pd_tmp, width: 50
  wire :mcif_req_pvld
  wire :mcif_resp_pd, width: 34
  wire :mcif_resp_valid
  wire :csb2mcif_req_en
  wire :csb2mcif_req_pvld_w
  wire :mcif_req_pvld_w
  wire :csb2cdma_req_pd_tmp, width: 50
  wire :cdma_req_pvld
  wire :cdma_resp_pd, width: 34
  wire :cdma_resp_valid
  wire :csb2cdma_req_en
  wire :csb2cdma_req_pvld_w
  wire :cdma_req_pvld_w
  wire :csb2csc_req_pd_tmp, width: 50
  wire :csc_req_pvld
  wire :csc_resp_pd, width: 34
  wire :csc_resp_valid
  wire :csb2csc_req_en
  wire :csb2csc_req_pvld_w
  wire :csc_req_pvld_w
  wire :csb2cmac_a_req_pd_tmp, width: 50
  wire :cmac_a_req_pvld
  wire :cmac_a_resp_pd, width: 34
  wire :cmac_a_resp_valid
  wire :csb2cmac_a_req_en
  wire :csb2cmac_a_req_pvld_w
  wire :cmac_a_req_pvld_w
  wire :csb2cmac_b_req_pd_tmp, width: 50
  wire :cmac_b_req_pvld
  wire :cmac_b_resp_pd, width: 34
  wire :cmac_b_resp_valid
  wire :csb2cmac_b_req_en
  wire :csb2cmac_b_req_pvld_w
  wire :cmac_b_req_pvld_w
  wire :csb2cacc_req_pd_tmp, width: 50
  wire :cacc_req_pvld
  wire :cacc_resp_pd, width: 34
  wire :cacc_resp_valid
  wire :csb2cacc_req_en
  wire :csb2cacc_req_pvld_w
  wire :cacc_req_pvld_w
  wire :csb2sdp_rdma_req_pd_tmp, width: 50
  wire :sdp_rdma_req_pvld
  wire :sdp_rdma_resp_pd, width: 34
  wire :sdp_rdma_resp_valid
  wire :csb2sdp_rdma_req_en
  wire :csb2sdp_rdma_req_pvld_w
  wire :sdp_rdma_req_pvld_w
  wire :csb2sdp_req_pd_tmp, width: 50
  wire :sdp_req_pvld
  wire :sdp_resp_pd, width: 34
  wire :sdp_resp_valid
  wire :csb2sdp_req_en
  wire :csb2sdp_req_pvld_w
  wire :sdp_req_pvld_w
  wire :csb2pdp_rdma_req_pd_tmp, width: 50
  wire :pdp_rdma_req_pvld
  wire :pdp_rdma_resp_pd, width: 34
  wire :pdp_rdma_resp_valid
  wire :csb2pdp_rdma_req_en
  wire :csb2pdp_rdma_req_pvld_w
  wire :pdp_rdma_req_pvld_w
  wire :csb2pdp_req_pd_tmp, width: 50
  wire :pdp_req_pvld
  wire :pdp_resp_pd, width: 34
  wire :pdp_resp_valid
  wire :csb2pdp_req_en
  wire :csb2pdp_req_pvld_w
  wire :pdp_req_pvld_w
  wire :csb2cdp_rdma_req_pd_tmp, width: 50
  wire :cdp_rdma_req_pvld
  wire :cdp_rdma_resp_pd, width: 34
  wire :cdp_rdma_resp_valid
  wire :csb2cdp_rdma_req_en
  wire :csb2cdp_rdma_req_pvld_w
  wire :cdp_rdma_req_pvld_w
  wire :csb2cdp_req_pd_tmp, width: 50
  wire :cdp_req_pvld
  wire :cdp_resp_pd, width: 34
  wire :cdp_resp_valid
  wire :csb2cdp_req_en
  wire :csb2cdp_req_pvld_w
  wire :cdp_req_pvld_w
  wire :csb2dummy_req_nposted
  wire :csb2dummy_req_pvld
  wire :csb2dummy_req_read
  wire :dummy_resp_type
  wire :dummy_resp_valid
  wire :dummy_req_pvld_w
  wire :dummy_resp_error
  wire :dummy_resp_pd, width: 34
  wire :dummy_resp_rdat, width: 32
  wire :dummy_resp_type_w
  wire :dummy_resp_valid_w
  wire :dummy_rresp_pd, width: 34
  wire :dummy_wresp_pd, width: 34
  wire :core_req_pd_d1, width: 50
  wire :addr_mask, width: 18
  wire :core_byte_addr, width: 18
  wire :core_req_addr, width: 16
  wire :core_req_nposted
  wire :core_req_pd, width: 50
  wire :core_req_pop_valid
  wire :core_req_prdy
  wire :core_req_pvld
  wire :core_req_write
  wire :core_resp_pd, width: 34
  wire :core_resp_prdy
  wire :core_resp_pvld
  wire :csb2nvdla_pd, width: 50
  wire :nvdla2csb_resp_pd, width: 34
  wire :nvdla2csb_resp_pvld
  wire :nvdla2csb_rresp_is_valid
  wire :nvdla2csb_rresp_rdat, width: 32
  wire :nvdla2csb_wresp_is_valid
  wire :select_cfgrom
  wire :select_glb
  wire :select_mcif
  wire :select_cvif
  wire :select_bdma
  wire :select_cacc
  wire :select_cdma
  wire :select_cdp
  wire :select_cdp_rdma
  wire :select_cmac_a
  wire :select_cmac_b
  wire :select_csc
  wire :select_dummy
  wire :select_pdp
  wire :select_pdp_rdma
  wire :select_rbk
  wire :select_sdp
  wire :select_sdp_rdma
  wire :u_fifo_csb2nvdla_rd_data, width: 50
  wire :u_fifo_nvdla2csb_rd_ready
  wire :u_fifo_nvdla2csb_rd_data, width: 34

  instance :u_fifo_csb2nvdla, NvNvdlaCsbMasterFalcon2csbFifo
  port :nvdla_falcon_clk => [:u_fifo_csb2nvdla, :wr_clk]
  port :nvdla_falcon_rstn => [:u_fifo_csb2nvdla, :wr_reset_]
  port [:u_fifo_csb2nvdla, :wr_ready] => :csb2nvdla_ready
  port :csb2nvdla_valid => [:u_fifo_csb2nvdla, :wr_req]
  port :csb2nvdla_pd => [:u_fifo_csb2nvdla, :wr_data]
  port :nvdla_core_clk => [:u_fifo_csb2nvdla, :rd_clk]
  port :nvdla_core_rstn => [:u_fifo_csb2nvdla, :rd_reset_]
  port :core_req_prdy => [:u_fifo_csb2nvdla, :rd_ready]
  port [:u_fifo_csb2nvdla, :rd_req] => :core_req_pvld
  port [:u_fifo_csb2nvdla, :rd_data] => :u_fifo_csb2nvdla_rd_data
  port :pwrbus_ram_pd => [:u_fifo_csb2nvdla, :pwrbus_ram_pd]

  instance :u_fifo_nvdla2csb, NvNvdlaCsbMasterCsb2falconFifo
  port :nvdla_core_clk => [:u_fifo_nvdla2csb, :wr_clk]
  port :nvdla_core_rstn => [:u_fifo_nvdla2csb, :wr_reset_]
  port [:u_fifo_nvdla2csb, :wr_ready] => :core_resp_prdy
  port :core_resp_pvld => [:u_fifo_nvdla2csb, :wr_req]
  port :core_resp_pd => [:u_fifo_nvdla2csb, :wr_data]
  port :nvdla_falcon_clk => [:u_fifo_nvdla2csb, :rd_clk]
  port :nvdla_falcon_rstn => [:u_fifo_nvdla2csb, :rd_reset_]
  port :u_fifo_nvdla2csb_rd_ready => [:u_fifo_nvdla2csb, :rd_ready]
  port [:u_fifo_nvdla2csb, :rd_req] => :nvdla2csb_resp_pvld
  port [:u_fifo_nvdla2csb, :rd_data] => :u_fifo_nvdla2csb_rd_data
  port :pwrbus_ram_pd => [:u_fifo_nvdla2csb, :pwrbus_ram_pd]

  sequential clock: :nvdla_falcon_clk, reset: :nvdla_falcon_rstn, reset_active_low: true,
             reset_values: { nvdla2csb_valid: 0 } do
    nvdla2csb_valid <= nvdla2csb_rresp_is_valid
  end

  sequential clock: :nvdla_falcon_clk, reset: :nvdla_falcon_rstn, reset_active_low: true,
             reset_values: { nvdla2csb_data: 0 } do
    nvdla2csb_data <= mux(nvdla2csb_rresp_is_valid, nvdla2csb_rresp_rdat, nvdla2csb_data)
  end

  sequential clock: :nvdla_falcon_clk, reset: :nvdla_falcon_rstn, reset_active_low: true,
             reset_values: { nvdla2csb_wr_complete: 0 } do
    nvdla2csb_wr_complete <= nvdla2csb_wresp_is_valid
  end

  sequential clock: :nvdla_core_clk do
    core_req_pd_d1 <= mux(((core_req_pvld & core_req_prdy) == lit(1, width: 1)), core_req_pd, core_req_pd_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfgrom_req_pvld: 0 } do
    cfgrom_req_pvld <= cfgrom_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2cfgrom_req_pvld: 0 } do
    csb2cfgrom_req_pvld <= csb2cfgrom_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2cfgrom_req_pd_tmp <= mux((csb2cfgrom_req_en == lit(1, width: 1)), core_req_pd_d1, csb2cfgrom_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfgrom_resp_valid: 0 } do
    cfgrom_resp_valid <= cfgrom2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    cfgrom_resp_pd <= mux((cfgrom2csb_resp_valid == lit(1, width: 1)), cfgrom2csb_resp_pd, cfgrom_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { glb_req_pvld: 0 } do
    glb_req_pvld <= glb_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2glb_req_pvld: 0 } do
    csb2glb_req_pvld <= csb2glb_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2glb_req_pd_tmp <= mux((csb2glb_req_en == lit(1, width: 1)), core_req_pd_d1, csb2glb_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { glb_resp_valid: 0 } do
    glb_resp_valid <= glb2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    glb_resp_pd <= mux((glb2csb_resp_valid == lit(1, width: 1)), glb2csb_resp_pd, glb_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mcif_req_pvld: 0 } do
    mcif_req_pvld <= mcif_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2mcif_req_pvld: 0 } do
    csb2mcif_req_pvld <= csb2mcif_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2mcif_req_pd_tmp <= mux((csb2mcif_req_en == lit(1, width: 1)), core_req_pd_d1, csb2mcif_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mcif_resp_valid: 0 } do
    mcif_resp_valid <= mcif2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    mcif_resp_pd <= mux((mcif2csb_resp_valid == lit(1, width: 1)), mcif2csb_resp_pd, mcif_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma_req_pvld: 0 } do
    cdma_req_pvld <= cdma_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2cdma_req_pvld: 0 } do
    csb2cdma_req_pvld <= csb2cdma_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2cdma_req_pd_tmp <= mux((csb2cdma_req_en == lit(1, width: 1)), core_req_pd_d1, csb2cdma_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma_resp_valid: 0 } do
    cdma_resp_valid <= cdma2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    cdma_resp_pd <= mux((cdma2csb_resp_valid == lit(1, width: 1)), cdma2csb_resp_pd, cdma_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csc_req_pvld: 0 } do
    csc_req_pvld <= csc_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2csc_req_pvld: 0 } do
    csb2csc_req_pvld <= csb2csc_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2csc_req_pd_tmp <= mux((csb2csc_req_en == lit(1, width: 1)), core_req_pd_d1, csb2csc_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csc_resp_valid: 0 } do
    csc_resp_valid <= csc2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    csc_resp_pd <= mux((csc2csb_resp_valid == lit(1, width: 1)), csc2csb_resp_pd, csc_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmac_a_req_pvld: 0 } do
    cmac_a_req_pvld <= cmac_a_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2cmac_a_req_pvld: 0 } do
    csb2cmac_a_req_pvld <= csb2cmac_a_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2cmac_a_req_pd_tmp <= mux((csb2cmac_a_req_en == lit(1, width: 1)), core_req_pd_d1, csb2cmac_a_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmac_a_resp_valid: 0 } do
    cmac_a_resp_valid <= cmac_a2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    cmac_a_resp_pd <= mux((cmac_a2csb_resp_valid == lit(1, width: 1)), cmac_a2csb_resp_pd, cmac_a_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmac_b_req_pvld: 0 } do
    cmac_b_req_pvld <= cmac_b_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2cmac_b_req_pvld: 0 } do
    csb2cmac_b_req_pvld <= csb2cmac_b_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2cmac_b_req_pd_tmp <= mux((csb2cmac_b_req_en == lit(1, width: 1)), core_req_pd_d1, csb2cmac_b_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmac_b_resp_valid: 0 } do
    cmac_b_resp_valid <= cmac_b2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    cmac_b_resp_pd <= mux((cmac_b2csb_resp_valid == lit(1, width: 1)), cmac_b2csb_resp_pd, cmac_b_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cacc_req_pvld: 0 } do
    cacc_req_pvld <= cacc_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2cacc_req_pvld: 0 } do
    csb2cacc_req_pvld <= csb2cacc_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2cacc_req_pd_tmp <= mux((csb2cacc_req_en == lit(1, width: 1)), core_req_pd_d1, csb2cacc_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cacc_resp_valid: 0 } do
    cacc_resp_valid <= cacc2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    cacc_resp_pd <= mux((cacc2csb_resp_valid == lit(1, width: 1)), cacc2csb_resp_pd, cacc_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp_rdma_req_pvld: 0 } do
    sdp_rdma_req_pvld <= sdp_rdma_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2sdp_rdma_req_pvld: 0 } do
    csb2sdp_rdma_req_pvld <= csb2sdp_rdma_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2sdp_rdma_req_pd_tmp <= mux((csb2sdp_rdma_req_en == lit(1, width: 1)), core_req_pd_d1, csb2sdp_rdma_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp_rdma_resp_valid: 0 } do
    sdp_rdma_resp_valid <= sdp_rdma2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    sdp_rdma_resp_pd <= mux((sdp_rdma2csb_resp_valid == lit(1, width: 1)), sdp_rdma2csb_resp_pd, sdp_rdma_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp_req_pvld: 0 } do
    sdp_req_pvld <= sdp_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2sdp_req_pvld: 0 } do
    csb2sdp_req_pvld <= csb2sdp_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2sdp_req_pd_tmp <= mux((csb2sdp_req_en == lit(1, width: 1)), core_req_pd_d1, csb2sdp_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp_resp_valid: 0 } do
    sdp_resp_valid <= sdp2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    sdp_resp_pd <= mux((sdp2csb_resp_valid == lit(1, width: 1)), sdp2csb_resp_pd, sdp_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_rdma_req_pvld: 0 } do
    pdp_rdma_req_pvld <= pdp_rdma_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2pdp_rdma_req_pvld: 0 } do
    csb2pdp_rdma_req_pvld <= csb2pdp_rdma_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2pdp_rdma_req_pd_tmp <= mux((csb2pdp_rdma_req_en == lit(1, width: 1)), core_req_pd_d1, csb2pdp_rdma_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_rdma_resp_valid: 0 } do
    pdp_rdma_resp_valid <= pdp_rdma2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    pdp_rdma_resp_pd <= mux((pdp_rdma2csb_resp_valid == lit(1, width: 1)), pdp_rdma2csb_resp_pd, pdp_rdma_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_req_pvld: 0 } do
    pdp_req_pvld <= pdp_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2pdp_req_pvld: 0 } do
    csb2pdp_req_pvld <= csb2pdp_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2pdp_req_pd_tmp <= mux((csb2pdp_req_en == lit(1, width: 1)), core_req_pd_d1, csb2pdp_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_resp_valid: 0 } do
    pdp_resp_valid <= pdp2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    pdp_resp_pd <= mux((pdp2csb_resp_valid == lit(1, width: 1)), pdp2csb_resp_pd, pdp_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdp_rdma_req_pvld: 0 } do
    cdp_rdma_req_pvld <= cdp_rdma_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2cdp_rdma_req_pvld: 0 } do
    csb2cdp_rdma_req_pvld <= csb2cdp_rdma_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2cdp_rdma_req_pd_tmp <= mux((csb2cdp_rdma_req_en == lit(1, width: 1)), core_req_pd_d1, csb2cdp_rdma_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdp_rdma_resp_valid: 0 } do
    cdp_rdma_resp_valid <= cdp_rdma2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    cdp_rdma_resp_pd <= mux((cdp_rdma2csb_resp_valid == lit(1, width: 1)), cdp_rdma2csb_resp_pd, cdp_rdma_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdp_req_pvld: 0 } do
    cdp_req_pvld <= cdp_req_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2cdp_req_pvld: 0 } do
    csb2cdp_req_pvld <= csb2cdp_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2cdp_req_pd_tmp <= mux((csb2cdp_req_en == lit(1, width: 1)), core_req_pd_d1, csb2cdp_req_pd_tmp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdp_resp_valid: 0 } do
    cdp_resp_valid <= cdp2csb_resp_valid
  end

  sequential clock: :nvdla_core_clk do
    cdp_resp_pd <= mux((cdp2csb_resp_valid == lit(1, width: 1)), cdp2csb_resp_pd, cdp_resp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csb2dummy_req_pvld: 0 } do
    csb2dummy_req_pvld <= dummy_req_pvld_w
  end

  sequential clock: :nvdla_core_clk do
    csb2dummy_req_nposted <= mux((dummy_req_pvld_w == lit(1, width: 1)), core_req_nposted, csb2dummy_req_nposted)
  end

  sequential clock: :nvdla_core_clk do
    csb2dummy_req_read <= mux((dummy_req_pvld_w == lit(1, width: 1)), (~core_req_write), csb2dummy_req_read)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dummy_resp_valid: 0 } do
    dummy_resp_valid <= dummy_resp_valid_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dummy_resp_type: 0 } do
    dummy_resp_type <= mux((dummy_resp_valid_w == lit(1, width: 1)), dummy_resp_type_w, dummy_resp_type)
  end

  behavior do
    csb2nvdla_pd <= cat(csb2nvdla_nposted, csb2nvdla_write, csb2nvdla_wdat, csb2nvdla_addr)
    core_req_prdy <= lit(1, width: 1)
    nvdla2csb_rresp_rdat <= nvdla2csb_resp_pd[31..0]
    nvdla2csb_rresp_is_valid <= (nvdla2csb_resp_pvld & (nvdla2csb_resp_pd[33] == lit(0, width: 1)))
    nvdla2csb_wresp_is_valid <= (nvdla2csb_resp_pvld & (nvdla2csb_resp_pd[33] == lit(1, width: 1)))
    core_req_addr <= core_req_pd[15..0]
    core_req_write <= core_req_pd[48]
    core_req_nposted <= core_req_pd[49]
    core_req_pop_valid <= (core_req_pvld & core_req_prdy)
    core_byte_addr <= cat(core_req_addr, lit(0, width: 2))
    addr_mask <= lit(0x3f000, width: 18)
    select_cfgrom <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0, width: 32))
    cfgrom_req_pvld_w <= mux((core_req_pop_valid & select_cfgrom), lit(1, width: 1), mux((csb2cfgrom_req_prdy | (~csb2cfgrom_req_pvld)), lit(0, width: 1), cfgrom_req_pvld))
    csb2cfgrom_req_pvld_w <= mux(cfgrom_req_pvld, lit(1, width: 1), mux(csb2cfgrom_req_prdy, lit(0, width: 1), csb2cfgrom_req_pvld))
    csb2cfgrom_req_en <= (cfgrom_req_pvld & (csb2cfgrom_req_prdy | (~csb2cfgrom_req_pvld)))
    csb2cfgrom_req_pd <= cat(
      lit(0, width: 7), csb2cfgrom_req_pd_tmp[49..16], lit(0, width: 6), csb2cfgrom_req_pd_tmp[15..0]
    )
    select_glb <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0x1000, width: 32))
    glb_req_pvld_w <= mux((core_req_pop_valid & select_glb), lit(1, width: 1), mux((csb2glb_req_prdy | (~csb2glb_req_pvld)), lit(0, width: 1), glb_req_pvld))
    csb2glb_req_pvld_w <= mux(glb_req_pvld, lit(1, width: 1), mux(csb2glb_req_prdy, lit(0, width: 1), csb2glb_req_pvld))
    csb2glb_req_en <= (glb_req_pvld & (csb2glb_req_prdy | (~csb2glb_req_pvld)))
    csb2glb_req_pd <= cat(lit(0, width: 7), csb2glb_req_pd_tmp[49..16], lit(0, width: 6), csb2glb_req_pd_tmp[15..0])
    select_mcif <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0x2000, width: 32))
    mcif_req_pvld_w <= mux((core_req_pop_valid & select_mcif), lit(1, width: 1), mux((csb2mcif_req_prdy | (~csb2mcif_req_pvld)), lit(0, width: 1), mcif_req_pvld))
    csb2mcif_req_pvld_w <= mux(mcif_req_pvld, lit(1, width: 1), mux(csb2mcif_req_prdy, lit(0, width: 1), csb2mcif_req_pvld))
    csb2mcif_req_en <= (mcif_req_pvld & (csb2mcif_req_prdy | (~csb2mcif_req_pvld)))
    csb2mcif_req_pd <= cat(
      lit(0, width: 7), csb2mcif_req_pd_tmp[49..16], lit(0, width: 6), csb2mcif_req_pd_tmp[15..0]
    )
    select_bdma <= lit(0, width: 1)
    select_cdma <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0x3000, width: 32))
    cdma_req_pvld_w <= mux((core_req_pop_valid & select_cdma), lit(1, width: 1), mux((csb2cdma_req_prdy | (~csb2cdma_req_pvld)), lit(0, width: 1), cdma_req_pvld))
    csb2cdma_req_pvld_w <= mux(cdma_req_pvld, lit(1, width: 1), mux(csb2cdma_req_prdy, lit(0, width: 1), csb2cdma_req_pvld))
    csb2cdma_req_en <= (cdma_req_pvld & (csb2cdma_req_prdy | (~csb2cdma_req_pvld)))
    csb2cdma_req_pd <= cat(
      lit(0, width: 7), csb2cdma_req_pd_tmp[49..16], lit(0, width: 6), csb2cdma_req_pd_tmp[15..0]
    )
    select_csc <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0x4000, width: 32))
    csc_req_pvld_w <= mux((core_req_pop_valid & select_csc), lit(1, width: 1), mux((csb2csc_req_prdy | (~csb2csc_req_pvld)), lit(0, width: 1), csc_req_pvld))
    csb2csc_req_pvld_w <= mux(csc_req_pvld, lit(1, width: 1), mux(csb2csc_req_prdy, lit(0, width: 1), csb2csc_req_pvld))
    csb2csc_req_en <= (csc_req_pvld & (csb2csc_req_prdy | (~csb2csc_req_pvld)))
    csb2csc_req_pd <= cat(lit(0, width: 7), csb2csc_req_pd_tmp[49..16], lit(0, width: 6), csb2csc_req_pd_tmp[15..0])
    select_cmac_a <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0x5000, width: 32))
    cmac_a_req_pvld_w <= mux((core_req_pop_valid & select_cmac_a), lit(1, width: 1), mux((csb2cmac_a_req_prdy | (~csb2cmac_a_req_pvld)), lit(0, width: 1), cmac_a_req_pvld))
    csb2cmac_a_req_pvld_w <= mux(cmac_a_req_pvld, lit(1, width: 1), mux(csb2cmac_a_req_prdy, lit(0, width: 1), csb2cmac_a_req_pvld))
    csb2cmac_a_req_en <= (cmac_a_req_pvld & (csb2cmac_a_req_prdy | (~csb2cmac_a_req_pvld)))
    csb2cmac_a_req_pd <= cat(
      lit(0, width: 7), csb2cmac_a_req_pd_tmp[49..16], lit(0, width: 6), csb2cmac_a_req_pd_tmp[15..0]
    )
    select_cmac_b <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0x6000, width: 32))
    cmac_b_req_pvld_w <= mux((core_req_pop_valid & select_cmac_b), lit(1, width: 1), mux((csb2cmac_b_req_prdy | (~csb2cmac_b_req_pvld)), lit(0, width: 1), cmac_b_req_pvld))
    csb2cmac_b_req_pvld_w <= mux(cmac_b_req_pvld, lit(1, width: 1), mux(csb2cmac_b_req_prdy, lit(0, width: 1), csb2cmac_b_req_pvld))
    csb2cmac_b_req_en <= (cmac_b_req_pvld & (csb2cmac_b_req_prdy | (~csb2cmac_b_req_pvld)))
    csb2cmac_b_req_pd <= cat(
      lit(0, width: 7), csb2cmac_b_req_pd_tmp[49..16], lit(0, width: 6), csb2cmac_b_req_pd_tmp[15..0]
    )
    select_cacc <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0x7000, width: 32))
    cacc_req_pvld_w <= mux((core_req_pop_valid & select_cacc), lit(1, width: 1), mux((csb2cacc_req_prdy | (~csb2cacc_req_pvld)), lit(0, width: 1), cacc_req_pvld))
    csb2cacc_req_pvld_w <= mux(cacc_req_pvld, lit(1, width: 1), mux(csb2cacc_req_prdy, lit(0, width: 1), csb2cacc_req_pvld))
    csb2cacc_req_en <= (cacc_req_pvld & (csb2cacc_req_prdy | (~csb2cacc_req_pvld)))
    csb2cacc_req_pd <= cat(
      lit(0, width: 7), csb2cacc_req_pd_tmp[49..16], lit(0, width: 6), csb2cacc_req_pd_tmp[15..0]
    )
    select_sdp_rdma <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0x8000, width: 32))
    sdp_rdma_req_pvld_w <= mux((core_req_pop_valid & select_sdp_rdma), lit(1, width: 1), mux((csb2sdp_rdma_req_prdy | (~csb2sdp_rdma_req_pvld)), lit(0, width: 1), sdp_rdma_req_pvld))
    csb2sdp_rdma_req_pvld_w <= mux(sdp_rdma_req_pvld, lit(1, width: 1), mux(csb2sdp_rdma_req_prdy, lit(0, width: 1), csb2sdp_rdma_req_pvld))
    csb2sdp_rdma_req_en <= (sdp_rdma_req_pvld & (csb2sdp_rdma_req_prdy | (~csb2sdp_rdma_req_pvld)))
    csb2sdp_rdma_req_pd <= cat(
      lit(0, width: 7), csb2sdp_rdma_req_pd_tmp[49..16], lit(0, width: 6),
      csb2sdp_rdma_req_pd_tmp[15..0]
    )
    select_sdp <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0x9000, width: 32))
    sdp_req_pvld_w <= mux((core_req_pop_valid & select_sdp), lit(1, width: 1), mux((csb2sdp_req_prdy | (~csb2sdp_req_pvld)), lit(0, width: 1), sdp_req_pvld))
    csb2sdp_req_pvld_w <= mux(sdp_req_pvld, lit(1, width: 1), mux(csb2sdp_req_prdy, lit(0, width: 1), csb2sdp_req_pvld))
    csb2sdp_req_en <= (sdp_req_pvld & (csb2sdp_req_prdy | (~csb2sdp_req_pvld)))
    csb2sdp_req_pd <= cat(lit(0, width: 7), csb2sdp_req_pd_tmp[49..16], lit(0, width: 6), csb2sdp_req_pd_tmp[15..0])
    select_pdp_rdma <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0xa000, width: 32))
    pdp_rdma_req_pvld_w <= mux((core_req_pop_valid & select_pdp_rdma), lit(1, width: 1), mux((csb2pdp_rdma_req_prdy | (~csb2pdp_rdma_req_pvld)), lit(0, width: 1), pdp_rdma_req_pvld))
    csb2pdp_rdma_req_pvld_w <= mux(pdp_rdma_req_pvld, lit(1, width: 1), mux(csb2pdp_rdma_req_prdy, lit(0, width: 1), csb2pdp_rdma_req_pvld))
    csb2pdp_rdma_req_en <= (pdp_rdma_req_pvld & (csb2pdp_rdma_req_prdy | (~csb2pdp_rdma_req_pvld)))
    csb2pdp_rdma_req_pd <= cat(
      lit(0, width: 7), csb2pdp_rdma_req_pd_tmp[49..16], lit(0, width: 6),
      csb2pdp_rdma_req_pd_tmp[15..0]
    )
    select_pdp <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0xb000, width: 32))
    pdp_req_pvld_w <= mux((core_req_pop_valid & select_pdp), lit(1, width: 1), mux((csb2pdp_req_prdy | (~csb2pdp_req_pvld)), lit(0, width: 1), pdp_req_pvld))
    csb2pdp_req_pvld_w <= mux(pdp_req_pvld, lit(1, width: 1), mux(csb2pdp_req_prdy, lit(0, width: 1), csb2pdp_req_pvld))
    csb2pdp_req_en <= (pdp_req_pvld & (csb2pdp_req_prdy | (~csb2pdp_req_pvld)))
    csb2pdp_req_pd <= cat(lit(0, width: 7), csb2pdp_req_pd_tmp[49..16], lit(0, width: 6), csb2pdp_req_pd_tmp[15..0])
    select_cdp_rdma <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0xc000, width: 32))
    cdp_rdma_req_pvld_w <= mux((core_req_pop_valid & select_cdp_rdma), lit(1, width: 1), mux((csb2cdp_rdma_req_prdy | (~csb2cdp_rdma_req_pvld)), lit(0, width: 1), cdp_rdma_req_pvld))
    csb2cdp_rdma_req_pvld_w <= mux(cdp_rdma_req_pvld, lit(1, width: 1), mux(csb2cdp_rdma_req_prdy, lit(0, width: 1), csb2cdp_rdma_req_pvld))
    csb2cdp_rdma_req_en <= (cdp_rdma_req_pvld & (csb2cdp_rdma_req_prdy | (~csb2cdp_rdma_req_pvld)))
    csb2cdp_rdma_req_pd <= cat(
      lit(0, width: 7), csb2cdp_rdma_req_pd_tmp[49..16], lit(0, width: 6),
      csb2cdp_rdma_req_pd_tmp[15..0]
    )
    select_cdp <= ((core_byte_addr.resize(32) & addr_mask.resize(32)) == lit(0xd000, width: 32))
    cdp_req_pvld_w <= mux((core_req_pop_valid & select_cdp), lit(1, width: 1), mux((csb2cdp_req_prdy | (~csb2cdp_req_pvld)), lit(0, width: 1), cdp_req_pvld))
    csb2cdp_req_pvld_w <= mux(cdp_req_pvld, lit(1, width: 1), mux(csb2cdp_req_prdy, lit(0, width: 1), csb2cdp_req_pvld))
    csb2cdp_req_en <= (cdp_req_pvld & (csb2cdp_req_prdy | (~csb2cdp_req_pvld)))
    csb2cdp_req_pd <= cat(lit(0, width: 7), csb2cdp_req_pd_tmp[49..16], lit(0, width: 6), csb2cdp_req_pd_tmp[15..0])
    select_rbk <= lit(0, width: 1)
    _select_dummy_1 = ((((((select_cfgrom | select_glb) | select_mcif) | select_bdma) | select_cdma) | select_csc) | select_cmac_a)
    _select_dummy_2 = (((((_select_dummy_1 | select_cmac_b) | select_cacc) | select_sdp_rdma) | select_sdp) | select_pdp_rdma)
    select_dummy <= (~((((_select_dummy_2 | select_pdp) | select_cdp) | select_cdp_rdma) | select_rbk))
    dummy_req_pvld_w <= (core_req_pop_valid & select_dummy)
    dummy_resp_rdat <= lit(0, width: 32)
    dummy_resp_error <= lit(0, width: 1)
    dummy_resp_valid_w <= (csb2dummy_req_pvld & (csb2dummy_req_nposted | csb2dummy_req_read))
    dummy_resp_type_w <= ((~csb2dummy_req_read) & csb2dummy_req_nposted)
    dummy_resp_pd <= mux(dummy_resp_type, dummy_wresp_pd, dummy_rresp_pd)
    _core_resp_pd_3 = ((cfgrom_resp_valid.replicate(34) & cfgrom_resp_pd) | (glb_resp_valid.replicate(34) & glb_resp_pd))
    _core_resp_pd_4 = ((_core_resp_pd_3 | (mcif_resp_valid.replicate(34) & mcif_resp_pd)) | (cdma_resp_valid.replicate(34) & cdma_resp_pd))
    _core_resp_pd_5 = ((_core_resp_pd_4 | (csc_resp_valid.replicate(34) & csc_resp_pd)) | (cmac_a_resp_valid.replicate(34) & cmac_a_resp_pd))
    _core_resp_pd_6 = ((_core_resp_pd_5 | (cmac_b_resp_valid.replicate(34) & cmac_b_resp_pd)) | (cacc_resp_valid.replicate(34) & cacc_resp_pd))
    _core_resp_pd_7 = ((_core_resp_pd_6 | (sdp_rdma_resp_valid.replicate(34) & sdp_rdma_resp_pd)) | (sdp_resp_valid.replicate(34) & sdp_resp_pd))
    _core_resp_pd_8 = ((_core_resp_pd_7 | (pdp_rdma_resp_valid.replicate(34) & pdp_rdma_resp_pd)) | (pdp_resp_valid.replicate(34) & pdp_resp_pd))
    _core_resp_pd_9 = ((_core_resp_pd_8 | (cdp_resp_valid.replicate(34) & cdp_resp_pd)) | (cdp_rdma_resp_valid.replicate(34) & cdp_rdma_resp_pd))
    core_resp_pd <= (_core_resp_pd_9 | (dummy_resp_valid.replicate(34) & dummy_resp_pd))
    _core_resp_pvld_10 = (((((cfgrom_resp_valid | glb_resp_valid) | mcif_resp_valid) | cdma_resp_valid) | csc_resp_valid) | cmac_a_resp_valid)
    _core_resp_pvld_11 = ((((_core_resp_pvld_10 | cmac_b_resp_valid) | cacc_resp_valid) | sdp_rdma_resp_valid) | sdp_resp_valid)
    _core_resp_pvld_12 = ((((_core_resp_pvld_11 | pdp_rdma_resp_valid) | pdp_resp_valid) | cdp_rdma_resp_valid) | cdp_resp_valid)
    core_resp_pvld <= (_core_resp_pvld_12 | dummy_resp_valid)
    core_req_pd <= u_fifo_csb2nvdla_rd_data
    u_fifo_nvdla2csb_rd_ready <= lit(1, width: 1)
    nvdla2csb_resp_pd <= u_fifo_nvdla2csb_rd_data
    dummy_rresp_pd <= cat(lit(0, width: 1), dummy_resp_error, dummy_resp_rdat)
    dummy_wresp_pd <= cat(lit(1, width: 1), dummy_resp_error, dummy_resp_rdat)
  end
end
