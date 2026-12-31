# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/top/NV_NVDLA_partition_c.v:16 (fixed configuration)
class NvNvdlaPartitionC < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_partition_c"
  end

  input :accu2sc_credit_size, width: 3
  input :accu2sc_credit_vld
  input :cdma_dat2mcif_rd_req_ready
  input :cdma_wt2mcif_rd_req_ready
  input :csb2cdma_req_pd, width: 63
  input :csb2cdma_req_pvld
  input :csb2csc_req_pd, width: 63
  input :csb2csc_req_pvld
  input :direct_reset_
  input :dla_reset_rstn
  input :global_clk_ovr_on
  input :mcif2cdma_dat_rd_rsp_pd, width: 65
  input :mcif2cdma_dat_rd_rsp_valid
  input :mcif2cdma_wt_rd_rsp_pd, width: 65
  input :mcif2cdma_wt_rd_rsp_valid
  input :nvdla_clk_ovr_on
  input :nvdla_core_clk
  input :pwrbus_ram_pd, width: 32
  input :test_mode
  input :tmc2slcg_disable_clock_gating
  output :cdma2csb_resp_pd, width: 34
  output :cdma2csb_resp_valid
  output :cdma_dat2glb_done_intr_pd, width: 2
  output :cdma_dat2mcif_rd_req_pd, width: 47
  output :cdma_dat2mcif_rd_req_valid
  output :cdma_wt2glb_done_intr_pd, width: 2
  output :cdma_wt2mcif_rd_req_pd, width: 47
  output :cdma_wt2mcif_rd_req_valid
  output :csb2cdma_req_prdy
  output :csb2csc_req_prdy
  output :csc2csb_resp_pd, width: 34
  output :csc2csb_resp_valid
  output :mcif2cdma_dat_rd_rsp_ready
  output :mcif2cdma_wt_rd_rsp_ready
  output :sc2mac_dat_a_data0, width: 8
  output :sc2mac_dat_a_data1, width: 8
  output :sc2mac_dat_a_data2, width: 8
  output :sc2mac_dat_a_data3, width: 8
  output :sc2mac_dat_a_data4, width: 8
  output :sc2mac_dat_a_data5, width: 8
  output :sc2mac_dat_a_data6, width: 8
  output :sc2mac_dat_a_data7, width: 8
  output :sc2mac_dat_a_mask, width: 8
  output :sc2mac_dat_a_pd, width: 9
  output :sc2mac_dat_a_pvld
  output :sc2mac_dat_b_data0, width: 8
  output :sc2mac_dat_b_data1, width: 8
  output :sc2mac_dat_b_data2, width: 8
  output :sc2mac_dat_b_data3, width: 8
  output :sc2mac_dat_b_data4, width: 8
  output :sc2mac_dat_b_data5, width: 8
  output :sc2mac_dat_b_data6, width: 8
  output :sc2mac_dat_b_data7, width: 8
  output :sc2mac_dat_b_mask, width: 8
  output :sc2mac_dat_b_pd, width: 9
  output :sc2mac_dat_b_pvld
  output :sc2mac_wt_a_data0, width: 8
  output :sc2mac_wt_a_data1, width: 8
  output :sc2mac_wt_a_data2, width: 8
  output :sc2mac_wt_a_data3, width: 8
  output :sc2mac_wt_a_data4, width: 8
  output :sc2mac_wt_a_data5, width: 8
  output :sc2mac_wt_a_data6, width: 8
  output :sc2mac_wt_a_data7, width: 8
  output :sc2mac_wt_a_mask, width: 8
  output :sc2mac_wt_a_pvld
  output :sc2mac_wt_a_sel, width: 4
  output :sc2mac_wt_b_data0, width: 8
  output :sc2mac_wt_b_data1, width: 8
  output :sc2mac_wt_b_data2, width: 8
  output :sc2mac_wt_b_data3, width: 8
  output :sc2mac_wt_b_data4, width: 8
  output :sc2mac_wt_b_data5, width: 8
  output :sc2mac_wt_b_data6, width: 8
  output :sc2mac_wt_b_data7, width: 8
  output :sc2mac_wt_b_mask, width: 8
  output :sc2mac_wt_b_pvld
  output :sc2mac_wt_b_sel, width: 4

  wire :cdma2buf_dat_wr_en
  wire :cdma2buf_dat_wr_addr, width: 17
  wire :cdma2buf_dat_wr_data, width: 64
  wire :cdma2buf_wt_wr_en
  wire :cdma2buf_wt_wr_addr, width: 17
  wire :cdma2buf_wt_wr_data, width: 64
  wire :cdma2sc_dat_entries, width: 15
  wire :cdma2sc_dat_pending_ack
  wire :cdma2sc_dat_slices, width: 14
  wire :cdma2sc_dat_updt
  wire :cdma2sc_wmb_entries, width: 9
  wire :cdma2sc_wt_entries, width: 15
  wire :cdma2sc_wt_kernels, width: 14
  wire :cdma2sc_wt_pending_ack
  wire :cdma2sc_wt_updt
  wire :cdma_dla_clk_ovr_on_sync
  wire :cdma_global_clk_ovr_on_sync
  wire :csc_dla_clk_ovr_on_sync
  wire :csc_global_clk_ovr_on_sync
  wire :nvdla_core_rstn
  wire :sc2buf_dat_rd_addr, width: 14
  wire :sc2buf_dat_rd_data, width: 64
  wire :sc2buf_dat_rd_en
  wire :sc2buf_dat_rd_valid
  wire :sc2buf_dat_rd_shift, width: 7
  wire :sc2buf_dat_rd_next1_en
  wire :sc2buf_dat_rd_next1_addr, width: 14
  wire :sc2buf_wt_rd_addr, width: 14
  wire :sc2buf_wt_rd_data, width: 64
  wire :sc2buf_wt_rd_en
  wire :sc2buf_wt_rd_valid
  wire :sc2cdma_dat_entries, width: 15
  wire :sc2cdma_dat_pending_req
  wire :sc2cdma_dat_slices, width: 14
  wire :sc2cdma_dat_updt
  wire :sc2cdma_wmb_entries, width: 9
  wire :sc2cdma_wt_entries, width: 15
  wire :sc2cdma_wt_kernels, width: 14
  wire :sc2cdma_wt_pending_req
  wire :sc2cdma_wt_updt
  wire :u_NV_NVDLA_cbuf_cdma2buf_wr_addr0, width: 14
  wire :u_NV_NVDLA_cbuf_cdma2buf_wr_sel0
  wire :u_NV_NVDLA_cbuf_cdma2buf_wr_addr1, width: 14
  wire :u_NV_NVDLA_cbuf_cdma2buf_wr_sel1
  wire :u_NV_NVDLA_cbuf_sc2buf_dat_rd_data, width: 64
  wire :u_NV_NVDLA_cbuf_sc2buf_wt_rd_data, width: 64
  wire :u_NV_NVDLA_csc_sc2buf_dat_rd_shift, width: 7
  wire :u_NV_NVDLA_csc_csc2csb_resp_pd, width: 34
  wire :u_NV_NVDLA_csc_sc2buf_dat_rd_addr, width: 14
  wire :u_NV_NVDLA_csc_sc2buf_wt_rd_addr, width: 14
  wire :u_NV_NVDLA_csc_sc2cdma_dat_entries, width: 15
  wire :u_NV_NVDLA_csc_sc2cdma_dat_slices, width: 14
  wire :u_NV_NVDLA_csc_sc2mac_dat_a_data0, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_a_data1, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_a_data2, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_a_data3, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_a_data4, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_a_data5, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_a_data6, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_a_data7, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_a_mask, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_a_pd, width: 9
  wire :u_NV_NVDLA_csc_sc2mac_dat_b_data0, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_b_data1, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_b_data2, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_b_data3, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_b_data4, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_b_data5, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_b_data6, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_b_data7, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_b_mask, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_dat_b_pd, width: 9
  wire :u_NV_NVDLA_csc_sc2mac_wt_a_data0, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_a_data1, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_a_data2, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_a_data3, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_a_data4, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_a_data5, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_a_data6, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_a_data7, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_a_mask, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_a_sel, width: 4
  wire :u_NV_NVDLA_csc_sc2mac_wt_b_data0, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_b_data1, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_b_data2, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_b_data3, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_b_data4, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_b_data5, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_b_data6, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_b_data7, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_b_mask, width: 8
  wire :u_NV_NVDLA_csc_sc2mac_wt_b_sel, width: 4

  instance :u_partition_c_reset, NvNvdlaReset
  port :dla_reset_rstn => [:u_partition_c_reset, :dla_reset_rstn]
  port :direct_reset_ => [:u_partition_c_reset, :direct_reset_]
  port :test_mode => [:u_partition_c_reset, :test_mode]
  port [:u_partition_c_reset, :synced_rstn] => :nvdla_core_rstn
  port :nvdla_core_clk => [:u_partition_c_reset, :nvdla_clk]

  instance :u_csc_dla_clk_ovr_on_sync, NvNvdlaSync3d
  port :nvdla_core_clk => [:u_csc_dla_clk_ovr_on_sync, :clk]
  port :nvdla_clk_ovr_on => [:u_csc_dla_clk_ovr_on_sync, :sync_i]
  port [:u_csc_dla_clk_ovr_on_sync, :sync_o] => :csc_dla_clk_ovr_on_sync

  instance :u_cdma_dla_clk_ovr_on_sync, NvNvdlaSync3d
  port :nvdla_core_clk => [:u_cdma_dla_clk_ovr_on_sync, :clk]
  port :nvdla_clk_ovr_on => [:u_cdma_dla_clk_ovr_on_sync, :sync_i]
  port [:u_cdma_dla_clk_ovr_on_sync, :sync_o] => :cdma_dla_clk_ovr_on_sync

  instance :u_global_csc_clk_ovr_on_sync, NvNvdlaSync3dS
  port :nvdla_core_clk => [:u_global_csc_clk_ovr_on_sync, :clk]
  port :nvdla_core_rstn => [:u_global_csc_clk_ovr_on_sync, :prst]
  port :global_clk_ovr_on => [:u_global_csc_clk_ovr_on_sync, :sync_i]
  port [:u_global_csc_clk_ovr_on_sync, :sync_o] => :csc_global_clk_ovr_on_sync

  instance :u_global_cdma_clk_ovr_on_sync, NvNvdlaSync3dS
  port :nvdla_core_clk => [:u_global_cdma_clk_ovr_on_sync, :clk]
  port :nvdla_core_rstn => [:u_global_cdma_clk_ovr_on_sync, :prst]
  port :global_clk_ovr_on => [:u_global_cdma_clk_ovr_on_sync, :sync_i]
  port [:u_global_cdma_clk_ovr_on_sync, :sync_o] => :cdma_global_clk_ovr_on_sync

  instance :u_NV_NVDLA_cdma, NvNvdlaCdma
  port :cdma_dat2mcif_rd_req_ready => [:u_NV_NVDLA_cdma, :cdma_dat2mcif_rd_req_ready]
  port :cdma_wt2mcif_rd_req_ready => [:u_NV_NVDLA_cdma, :cdma_wt2mcif_rd_req_ready]
  port :csb2cdma_req_pd => [:u_NV_NVDLA_cdma, :csb2cdma_req_pd]
  port :csb2cdma_req_pvld => [:u_NV_NVDLA_cdma, :csb2cdma_req_pvld]
  port :cdma_dla_clk_ovr_on_sync => [:u_NV_NVDLA_cdma, :dla_clk_ovr_on_sync]
  port :cdma_global_clk_ovr_on_sync => [:u_NV_NVDLA_cdma, :global_clk_ovr_on_sync]
  port :mcif2cdma_dat_rd_rsp_pd => [:u_NV_NVDLA_cdma, :mcif2cdma_dat_rd_rsp_pd]
  port :mcif2cdma_dat_rd_rsp_valid => [:u_NV_NVDLA_cdma, :mcif2cdma_dat_rd_rsp_valid]
  port :mcif2cdma_wt_rd_rsp_pd => [:u_NV_NVDLA_cdma, :mcif2cdma_wt_rd_rsp_pd]
  port :mcif2cdma_wt_rd_rsp_valid => [:u_NV_NVDLA_cdma, :mcif2cdma_wt_rd_rsp_valid]
  port :nvdla_core_clk => [:u_NV_NVDLA_cdma, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_cdma, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_NV_NVDLA_cdma, :pwrbus_ram_pd]
  port :sc2cdma_dat_entries => [:u_NV_NVDLA_cdma, :sc2cdma_dat_entries]
  port :sc2cdma_dat_pending_req => [:u_NV_NVDLA_cdma, :sc2cdma_dat_pending_req]
  port :sc2cdma_dat_slices => [:u_NV_NVDLA_cdma, :sc2cdma_dat_slices]
  port :sc2cdma_dat_updt => [:u_NV_NVDLA_cdma, :sc2cdma_dat_updt]
  port :sc2cdma_wmb_entries => [:u_NV_NVDLA_cdma, :sc2cdma_wmb_entries]
  port :sc2cdma_wt_entries => [:u_NV_NVDLA_cdma, :sc2cdma_wt_entries]
  port :sc2cdma_wt_kernels => [:u_NV_NVDLA_cdma, :sc2cdma_wt_kernels]
  port :sc2cdma_wt_pending_req => [:u_NV_NVDLA_cdma, :sc2cdma_wt_pending_req]
  port :sc2cdma_wt_updt => [:u_NV_NVDLA_cdma, :sc2cdma_wt_updt]
  port :tmc2slcg_disable_clock_gating => [:u_NV_NVDLA_cdma, :tmc2slcg_disable_clock_gating]
  port [:u_NV_NVDLA_cdma, :cdma2buf_dat_wr_en] => :cdma2buf_dat_wr_en
  port [:u_NV_NVDLA_cdma, :cdma2buf_dat_wr_addr] => :cdma2buf_dat_wr_addr
  port [:u_NV_NVDLA_cdma, :cdma2buf_dat_wr_data] => :cdma2buf_dat_wr_data
  port [:u_NV_NVDLA_cdma, :cdma2buf_wt_wr_en] => :cdma2buf_wt_wr_en
  port [:u_NV_NVDLA_cdma, :cdma2buf_wt_wr_addr] => :cdma2buf_wt_wr_addr
  port [:u_NV_NVDLA_cdma, :cdma2buf_wt_wr_data] => :cdma2buf_wt_wr_data
  port [:u_NV_NVDLA_cdma, :cdma2csb_resp_pd] => :cdma2csb_resp_pd
  port [:u_NV_NVDLA_cdma, :cdma2csb_resp_valid] => :cdma2csb_resp_valid
  port [:u_NV_NVDLA_cdma, :cdma2sc_dat_entries] => :cdma2sc_dat_entries
  port [:u_NV_NVDLA_cdma, :cdma2sc_dat_pending_ack] => :cdma2sc_dat_pending_ack
  port [:u_NV_NVDLA_cdma, :cdma2sc_dat_slices] => :cdma2sc_dat_slices
  port [:u_NV_NVDLA_cdma, :cdma2sc_dat_updt] => :cdma2sc_dat_updt
  port [:u_NV_NVDLA_cdma, :cdma2sc_wmb_entries] => :cdma2sc_wmb_entries
  port [:u_NV_NVDLA_cdma, :cdma2sc_wt_entries] => :cdma2sc_wt_entries
  port [:u_NV_NVDLA_cdma, :cdma2sc_wt_kernels] => :cdma2sc_wt_kernels
  port [:u_NV_NVDLA_cdma, :cdma2sc_wt_pending_ack] => :cdma2sc_wt_pending_ack
  port [:u_NV_NVDLA_cdma, :cdma2sc_wt_updt] => :cdma2sc_wt_updt
  port [:u_NV_NVDLA_cdma, :cdma_dat2glb_done_intr_pd] => :cdma_dat2glb_done_intr_pd
  port [:u_NV_NVDLA_cdma, :cdma_dat2mcif_rd_req_pd] => :cdma_dat2mcif_rd_req_pd
  port [:u_NV_NVDLA_cdma, :cdma_dat2mcif_rd_req_valid] => :cdma_dat2mcif_rd_req_valid
  port [:u_NV_NVDLA_cdma, :cdma_wt2glb_done_intr_pd] => :cdma_wt2glb_done_intr_pd
  port [:u_NV_NVDLA_cdma, :cdma_wt2mcif_rd_req_pd] => :cdma_wt2mcif_rd_req_pd
  port [:u_NV_NVDLA_cdma, :cdma_wt2mcif_rd_req_valid] => :cdma_wt2mcif_rd_req_valid
  port [:u_NV_NVDLA_cdma, :csb2cdma_req_prdy] => :csb2cdma_req_prdy
  port [:u_NV_NVDLA_cdma, :mcif2cdma_dat_rd_rsp_ready] => :mcif2cdma_dat_rd_rsp_ready
  port [:u_NV_NVDLA_cdma, :mcif2cdma_wt_rd_rsp_ready] => :mcif2cdma_wt_rd_rsp_ready

  instance :u_NV_NVDLA_cbuf, NvNvdlaCbuf
  port :nvdla_core_clk => [:u_NV_NVDLA_cbuf, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_cbuf, :nvdla_core_rstn]
  port :u_NV_NVDLA_cbuf_cdma2buf_wr_addr0 => [:u_NV_NVDLA_cbuf, :cdma2buf_wr_addr0]
  port :cdma2buf_dat_wr_data => [:u_NV_NVDLA_cbuf, :cdma2buf_wr_data0]
  port :cdma2buf_dat_wr_en => [:u_NV_NVDLA_cbuf, :cdma2buf_wr_en0]
  port :u_NV_NVDLA_cbuf_cdma2buf_wr_sel0 => [:u_NV_NVDLA_cbuf, :cdma2buf_wr_sel0]
  port :u_NV_NVDLA_cbuf_cdma2buf_wr_addr1 => [:u_NV_NVDLA_cbuf, :cdma2buf_wr_addr1]
  port :cdma2buf_wt_wr_data => [:u_NV_NVDLA_cbuf, :cdma2buf_wr_data1]
  port :cdma2buf_wt_wr_en => [:u_NV_NVDLA_cbuf, :cdma2buf_wr_en1]
  port :u_NV_NVDLA_cbuf_cdma2buf_wr_sel1 => [:u_NV_NVDLA_cbuf, :cdma2buf_wr_sel1]
  port :pwrbus_ram_pd => [:u_NV_NVDLA_cbuf, :pwrbus_ram_pd]
  port :sc2buf_dat_rd_addr => [:u_NV_NVDLA_cbuf, :sc2buf_dat_rd_addr]
  port :sc2buf_dat_rd_en => [:u_NV_NVDLA_cbuf, :sc2buf_dat_rd_en]
  port :sc2buf_dat_rd_shift => [:u_NV_NVDLA_cbuf, :sc2buf_dat_rd_shift]
  port :sc2buf_dat_rd_next1_en => [:u_NV_NVDLA_cbuf, :sc2buf_dat_rd_next1_en]
  port :sc2buf_dat_rd_next1_addr => [:u_NV_NVDLA_cbuf, :sc2buf_dat_rd_next1_addr]
  port [:u_NV_NVDLA_cbuf, :sc2buf_dat_rd_data] => :u_NV_NVDLA_cbuf_sc2buf_dat_rd_data
  port [:u_NV_NVDLA_cbuf, :sc2buf_dat_rd_valid] => :sc2buf_dat_rd_valid
  port :sc2buf_wt_rd_addr => [:u_NV_NVDLA_cbuf, :sc2buf_wt_rd_addr]
  port :sc2buf_wt_rd_en => [:u_NV_NVDLA_cbuf, :sc2buf_wt_rd_en]
  port [:u_NV_NVDLA_cbuf, :sc2buf_wt_rd_data] => :u_NV_NVDLA_cbuf_sc2buf_wt_rd_data
  port [:u_NV_NVDLA_cbuf, :sc2buf_wt_rd_valid] => :sc2buf_wt_rd_valid

  instance :u_NV_NVDLA_csc, NvNvdlaCsc
  port :accu2sc_credit_size => [:u_NV_NVDLA_csc, :accu2sc_credit_size]
  port :accu2sc_credit_vld => [:u_NV_NVDLA_csc, :accu2sc_credit_vld]
  port :cdma2sc_dat_entries => [:u_NV_NVDLA_csc, :cdma2sc_dat_entries]
  port :cdma2sc_dat_pending_ack => [:u_NV_NVDLA_csc, :cdma2sc_dat_pending_ack]
  port :cdma2sc_dat_slices => [:u_NV_NVDLA_csc, :cdma2sc_dat_slices]
  port :cdma2sc_dat_updt => [:u_NV_NVDLA_csc, :cdma2sc_dat_updt]
  port :cdma2sc_wmb_entries => [:u_NV_NVDLA_csc, :cdma2sc_wmb_entries]
  port :cdma2sc_wt_entries => [:u_NV_NVDLA_csc, :cdma2sc_wt_entries]
  port :cdma2sc_wt_kernels => [:u_NV_NVDLA_csc, :cdma2sc_wt_kernels]
  port :cdma2sc_wt_pending_ack => [:u_NV_NVDLA_csc, :cdma2sc_wt_pending_ack]
  port :cdma2sc_wt_updt => [:u_NV_NVDLA_csc, :cdma2sc_wt_updt]
  port :csb2csc_req_pd => [:u_NV_NVDLA_csc, :csb2csc_req_pd]
  port :csb2csc_req_pvld => [:u_NV_NVDLA_csc, :csb2csc_req_pvld]
  port :csc_dla_clk_ovr_on_sync => [:u_NV_NVDLA_csc, :dla_clk_ovr_on_sync]
  port :csc_global_clk_ovr_on_sync => [:u_NV_NVDLA_csc, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_NV_NVDLA_csc, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_csc, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_NV_NVDLA_csc, :pwrbus_ram_pd]
  port :sc2buf_dat_rd_data => [:u_NV_NVDLA_csc, :sc2buf_dat_rd_data]
  port :sc2buf_dat_rd_valid => [:u_NV_NVDLA_csc, :sc2buf_dat_rd_valid]
  port [:u_NV_NVDLA_csc, :sc2buf_dat_rd_shift] => :u_NV_NVDLA_csc_sc2buf_dat_rd_shift
  port [:u_NV_NVDLA_csc, :sc2buf_dat_rd_next1_en] => :sc2buf_dat_rd_next1_en
  port [:u_NV_NVDLA_csc, :sc2buf_dat_rd_next1_addr] => :sc2buf_dat_rd_next1_addr
  port :sc2buf_wt_rd_data => [:u_NV_NVDLA_csc, :sc2buf_wt_rd_data]
  port :sc2buf_wt_rd_valid => [:u_NV_NVDLA_csc, :sc2buf_wt_rd_valid]
  port :tmc2slcg_disable_clock_gating => [:u_NV_NVDLA_csc, :tmc2slcg_disable_clock_gating]
  port [:u_NV_NVDLA_csc, :csb2csc_req_prdy] => :csb2csc_req_prdy
  port [:u_NV_NVDLA_csc, :csc2csb_resp_pd] => :u_NV_NVDLA_csc_csc2csb_resp_pd
  port [:u_NV_NVDLA_csc, :csc2csb_resp_valid] => :csc2csb_resp_valid
  port [:u_NV_NVDLA_csc, :sc2buf_dat_rd_addr] => :u_NV_NVDLA_csc_sc2buf_dat_rd_addr
  port [:u_NV_NVDLA_csc, :sc2buf_dat_rd_en] => :sc2buf_dat_rd_en
  port [:u_NV_NVDLA_csc, :sc2buf_wt_rd_addr] => :u_NV_NVDLA_csc_sc2buf_wt_rd_addr
  port [:u_NV_NVDLA_csc, :sc2buf_wt_rd_en] => :sc2buf_wt_rd_en
  port [:u_NV_NVDLA_csc, :sc2cdma_dat_entries] => :u_NV_NVDLA_csc_sc2cdma_dat_entries
  port [:u_NV_NVDLA_csc, :sc2cdma_dat_pending_req] => :sc2cdma_dat_pending_req
  port [:u_NV_NVDLA_csc, :sc2cdma_dat_slices] => :u_NV_NVDLA_csc_sc2cdma_dat_slices
  port [:u_NV_NVDLA_csc, :sc2cdma_dat_updt] => :sc2cdma_dat_updt
  port [:u_NV_NVDLA_csc, :sc2cdma_wmb_entries] => :sc2cdma_wmb_entries
  port [:u_NV_NVDLA_csc, :sc2cdma_wt_entries] => :sc2cdma_wt_entries
  port [:u_NV_NVDLA_csc, :sc2cdma_wt_kernels] => :sc2cdma_wt_kernels
  port [:u_NV_NVDLA_csc, :sc2cdma_wt_pending_req] => :sc2cdma_wt_pending_req
  port [:u_NV_NVDLA_csc, :sc2cdma_wt_updt] => :sc2cdma_wt_updt
  port [:u_NV_NVDLA_csc, :sc2mac_dat_a_data0] => :u_NV_NVDLA_csc_sc2mac_dat_a_data0
  port [:u_NV_NVDLA_csc, :sc2mac_dat_a_data1] => :u_NV_NVDLA_csc_sc2mac_dat_a_data1
  port [:u_NV_NVDLA_csc, :sc2mac_dat_a_data2] => :u_NV_NVDLA_csc_sc2mac_dat_a_data2
  port [:u_NV_NVDLA_csc, :sc2mac_dat_a_data3] => :u_NV_NVDLA_csc_sc2mac_dat_a_data3
  port [:u_NV_NVDLA_csc, :sc2mac_dat_a_data4] => :u_NV_NVDLA_csc_sc2mac_dat_a_data4
  port [:u_NV_NVDLA_csc, :sc2mac_dat_a_data5] => :u_NV_NVDLA_csc_sc2mac_dat_a_data5
  port [:u_NV_NVDLA_csc, :sc2mac_dat_a_data6] => :u_NV_NVDLA_csc_sc2mac_dat_a_data6
  port [:u_NV_NVDLA_csc, :sc2mac_dat_a_data7] => :u_NV_NVDLA_csc_sc2mac_dat_a_data7
  port [:u_NV_NVDLA_csc, :sc2mac_dat_a_mask] => :u_NV_NVDLA_csc_sc2mac_dat_a_mask
  port [:u_NV_NVDLA_csc, :sc2mac_dat_a_pd] => :u_NV_NVDLA_csc_sc2mac_dat_a_pd
  port [:u_NV_NVDLA_csc, :sc2mac_dat_a_pvld] => :sc2mac_dat_a_pvld
  port [:u_NV_NVDLA_csc, :sc2mac_dat_b_data0] => :u_NV_NVDLA_csc_sc2mac_dat_b_data0
  port [:u_NV_NVDLA_csc, :sc2mac_dat_b_data1] => :u_NV_NVDLA_csc_sc2mac_dat_b_data1
  port [:u_NV_NVDLA_csc, :sc2mac_dat_b_data2] => :u_NV_NVDLA_csc_sc2mac_dat_b_data2
  port [:u_NV_NVDLA_csc, :sc2mac_dat_b_data3] => :u_NV_NVDLA_csc_sc2mac_dat_b_data3
  port [:u_NV_NVDLA_csc, :sc2mac_dat_b_data4] => :u_NV_NVDLA_csc_sc2mac_dat_b_data4
  port [:u_NV_NVDLA_csc, :sc2mac_dat_b_data5] => :u_NV_NVDLA_csc_sc2mac_dat_b_data5
  port [:u_NV_NVDLA_csc, :sc2mac_dat_b_data6] => :u_NV_NVDLA_csc_sc2mac_dat_b_data6
  port [:u_NV_NVDLA_csc, :sc2mac_dat_b_data7] => :u_NV_NVDLA_csc_sc2mac_dat_b_data7
  port [:u_NV_NVDLA_csc, :sc2mac_dat_b_mask] => :u_NV_NVDLA_csc_sc2mac_dat_b_mask
  port [:u_NV_NVDLA_csc, :sc2mac_dat_b_pd] => :u_NV_NVDLA_csc_sc2mac_dat_b_pd
  port [:u_NV_NVDLA_csc, :sc2mac_dat_b_pvld] => :sc2mac_dat_b_pvld
  port [:u_NV_NVDLA_csc, :sc2mac_wt_a_data0] => :u_NV_NVDLA_csc_sc2mac_wt_a_data0
  port [:u_NV_NVDLA_csc, :sc2mac_wt_a_data1] => :u_NV_NVDLA_csc_sc2mac_wt_a_data1
  port [:u_NV_NVDLA_csc, :sc2mac_wt_a_data2] => :u_NV_NVDLA_csc_sc2mac_wt_a_data2
  port [:u_NV_NVDLA_csc, :sc2mac_wt_a_data3] => :u_NV_NVDLA_csc_sc2mac_wt_a_data3
  port [:u_NV_NVDLA_csc, :sc2mac_wt_a_data4] => :u_NV_NVDLA_csc_sc2mac_wt_a_data4
  port [:u_NV_NVDLA_csc, :sc2mac_wt_a_data5] => :u_NV_NVDLA_csc_sc2mac_wt_a_data5
  port [:u_NV_NVDLA_csc, :sc2mac_wt_a_data6] => :u_NV_NVDLA_csc_sc2mac_wt_a_data6
  port [:u_NV_NVDLA_csc, :sc2mac_wt_a_data7] => :u_NV_NVDLA_csc_sc2mac_wt_a_data7
  port [:u_NV_NVDLA_csc, :sc2mac_wt_a_mask] => :u_NV_NVDLA_csc_sc2mac_wt_a_mask
  port [:u_NV_NVDLA_csc, :sc2mac_wt_a_pvld] => :sc2mac_wt_a_pvld
  port [:u_NV_NVDLA_csc, :sc2mac_wt_a_sel] => :u_NV_NVDLA_csc_sc2mac_wt_a_sel
  port [:u_NV_NVDLA_csc, :sc2mac_wt_b_data0] => :u_NV_NVDLA_csc_sc2mac_wt_b_data0
  port [:u_NV_NVDLA_csc, :sc2mac_wt_b_data1] => :u_NV_NVDLA_csc_sc2mac_wt_b_data1
  port [:u_NV_NVDLA_csc, :sc2mac_wt_b_data2] => :u_NV_NVDLA_csc_sc2mac_wt_b_data2
  port [:u_NV_NVDLA_csc, :sc2mac_wt_b_data3] => :u_NV_NVDLA_csc_sc2mac_wt_b_data3
  port [:u_NV_NVDLA_csc, :sc2mac_wt_b_data4] => :u_NV_NVDLA_csc_sc2mac_wt_b_data4
  port [:u_NV_NVDLA_csc, :sc2mac_wt_b_data5] => :u_NV_NVDLA_csc_sc2mac_wt_b_data5
  port [:u_NV_NVDLA_csc, :sc2mac_wt_b_data6] => :u_NV_NVDLA_csc_sc2mac_wt_b_data6
  port [:u_NV_NVDLA_csc, :sc2mac_wt_b_data7] => :u_NV_NVDLA_csc_sc2mac_wt_b_data7
  port [:u_NV_NVDLA_csc, :sc2mac_wt_b_mask] => :u_NV_NVDLA_csc_sc2mac_wt_b_mask
  port [:u_NV_NVDLA_csc, :sc2mac_wt_b_pvld] => :sc2mac_wt_b_pvld
  port [:u_NV_NVDLA_csc, :sc2mac_wt_b_sel] => :u_NV_NVDLA_csc_sc2mac_wt_b_sel

  behavior do
    u_NV_NVDLA_cbuf_cdma2buf_wr_addr0 <= cdma2buf_dat_wr_addr[13..0]
    u_NV_NVDLA_cbuf_cdma2buf_wr_sel0 <= lit(1, width: 1)
    u_NV_NVDLA_cbuf_cdma2buf_wr_addr1 <= cdma2buf_wt_wr_addr[13..0]
    u_NV_NVDLA_cbuf_cdma2buf_wr_sel1 <= lit(1, width: 1)
    sc2buf_dat_rd_data <= u_NV_NVDLA_cbuf_sc2buf_dat_rd_data
    sc2buf_wt_rd_data <= u_NV_NVDLA_cbuf_sc2buf_wt_rd_data
    sc2buf_dat_rd_shift <= u_NV_NVDLA_csc_sc2buf_dat_rd_shift
    csc2csb_resp_pd <= u_NV_NVDLA_csc_csc2csb_resp_pd
    sc2buf_dat_rd_addr <= u_NV_NVDLA_csc_sc2buf_dat_rd_addr
    sc2buf_wt_rd_addr <= u_NV_NVDLA_csc_sc2buf_wt_rd_addr
    sc2cdma_dat_entries <= u_NV_NVDLA_csc_sc2cdma_dat_entries
    sc2cdma_dat_slices <= u_NV_NVDLA_csc_sc2cdma_dat_slices
    sc2mac_dat_a_data0 <= u_NV_NVDLA_csc_sc2mac_dat_a_data0
    sc2mac_dat_a_data1 <= u_NV_NVDLA_csc_sc2mac_dat_a_data1
    sc2mac_dat_a_data2 <= u_NV_NVDLA_csc_sc2mac_dat_a_data2
    sc2mac_dat_a_data3 <= u_NV_NVDLA_csc_sc2mac_dat_a_data3
    sc2mac_dat_a_data4 <= u_NV_NVDLA_csc_sc2mac_dat_a_data4
    sc2mac_dat_a_data5 <= u_NV_NVDLA_csc_sc2mac_dat_a_data5
    sc2mac_dat_a_data6 <= u_NV_NVDLA_csc_sc2mac_dat_a_data6
    sc2mac_dat_a_data7 <= u_NV_NVDLA_csc_sc2mac_dat_a_data7
    sc2mac_dat_a_mask <= u_NV_NVDLA_csc_sc2mac_dat_a_mask
    sc2mac_dat_a_pd <= u_NV_NVDLA_csc_sc2mac_dat_a_pd
    sc2mac_dat_b_data0 <= u_NV_NVDLA_csc_sc2mac_dat_b_data0
    sc2mac_dat_b_data1 <= u_NV_NVDLA_csc_sc2mac_dat_b_data1
    sc2mac_dat_b_data2 <= u_NV_NVDLA_csc_sc2mac_dat_b_data2
    sc2mac_dat_b_data3 <= u_NV_NVDLA_csc_sc2mac_dat_b_data3
    sc2mac_dat_b_data4 <= u_NV_NVDLA_csc_sc2mac_dat_b_data4
    sc2mac_dat_b_data5 <= u_NV_NVDLA_csc_sc2mac_dat_b_data5
    sc2mac_dat_b_data6 <= u_NV_NVDLA_csc_sc2mac_dat_b_data6
    sc2mac_dat_b_data7 <= u_NV_NVDLA_csc_sc2mac_dat_b_data7
    sc2mac_dat_b_mask <= u_NV_NVDLA_csc_sc2mac_dat_b_mask
    sc2mac_dat_b_pd <= u_NV_NVDLA_csc_sc2mac_dat_b_pd
    sc2mac_wt_a_data0 <= u_NV_NVDLA_csc_sc2mac_wt_a_data0
    sc2mac_wt_a_data1 <= u_NV_NVDLA_csc_sc2mac_wt_a_data1
    sc2mac_wt_a_data2 <= u_NV_NVDLA_csc_sc2mac_wt_a_data2
    sc2mac_wt_a_data3 <= u_NV_NVDLA_csc_sc2mac_wt_a_data3
    sc2mac_wt_a_data4 <= u_NV_NVDLA_csc_sc2mac_wt_a_data4
    sc2mac_wt_a_data5 <= u_NV_NVDLA_csc_sc2mac_wt_a_data5
    sc2mac_wt_a_data6 <= u_NV_NVDLA_csc_sc2mac_wt_a_data6
    sc2mac_wt_a_data7 <= u_NV_NVDLA_csc_sc2mac_wt_a_data7
    sc2mac_wt_a_mask <= u_NV_NVDLA_csc_sc2mac_wt_a_mask
    sc2mac_wt_a_sel <= u_NV_NVDLA_csc_sc2mac_wt_a_sel
    sc2mac_wt_b_data0 <= u_NV_NVDLA_csc_sc2mac_wt_b_data0
    sc2mac_wt_b_data1 <= u_NV_NVDLA_csc_sc2mac_wt_b_data1
    sc2mac_wt_b_data2 <= u_NV_NVDLA_csc_sc2mac_wt_b_data2
    sc2mac_wt_b_data3 <= u_NV_NVDLA_csc_sc2mac_wt_b_data3
    sc2mac_wt_b_data4 <= u_NV_NVDLA_csc_sc2mac_wt_b_data4
    sc2mac_wt_b_data5 <= u_NV_NVDLA_csc_sc2mac_wt_b_data5
    sc2mac_wt_b_data6 <= u_NV_NVDLA_csc_sc2mac_wt_b_data6
    sc2mac_wt_b_data7 <= u_NV_NVDLA_csc_sc2mac_wt_b_data7
    sc2mac_wt_b_mask <= u_NV_NVDLA_csc_sc2mac_wt_b_mask
    sc2mac_wt_b_sel <= u_NV_NVDLA_csc_sc2mac_wt_b_sel
  end
end
