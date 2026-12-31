# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cfgrom/NV_NVDLA_cfgrom.v:2 (fixed configuration)
class NvNvdlaCfgrom < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_cfgrom"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :csb2cfgrom_req_pd, width: 63
  input :csb2cfgrom_req_pvld
  output :csb2cfgrom_req_prdy
  output :cfgrom2csb_resp_pd, width: 34
  output :cfgrom2csb_resp_valid

  wire :csb_rresp_error
  wire :csb_rresp_pd_w, width: 34
  wire :csb_rresp_rdat, width: 32
  wire :csb_wresp_error
  wire :csb_wresp_pd_w, width: 34
  wire :csb_wresp_rdat, width: 32
  wire :reg_offset, width: 24
  wire :reg_rd_data, width: 32
  wire :reg_rd_en
  wire :reg_wr_data, width: 32
  wire :reg_wr_en
  wire :req_addr, width: 22
  wire :req_level, width: 2
  wire :req_nposted
  wire :req_srcpriv
  wire :req_wdat, width: 32
  wire :req_wrbe, width: 4
  wire :req_write
  wire :req_pd, width: 63
  wire :req_pvld
  wire :u_NV_NVDLA_CFGROM_rom_reg_rd_data, width: 32
  wire :u_NV_NVDLA_CFGROM_rom_reg_offset, width: 12

  instance :u_NV_NVDLA_CFGROM_rom, NvNvdlaCfgromRom
  port [:u_NV_NVDLA_CFGROM_rom, :reg_rd_data] => :u_NV_NVDLA_CFGROM_rom_reg_rd_data
  port :u_NV_NVDLA_CFGROM_rom_reg_offset => [:u_NV_NVDLA_CFGROM_rom, :reg_offset]
  port :reg_wr_data => [:u_NV_NVDLA_CFGROM_rom, :reg_wr_data]
  port :reg_wr_en => [:u_NV_NVDLA_CFGROM_rom, :reg_wr_en]
  port :nvdla_core_clk => [:u_NV_NVDLA_CFGROM_rom, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CFGROM_rom, :nvdla_core_rstn]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pvld: 0 } do
    req_pvld <= csb2cfgrom_req_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pd: 0 } do
    req_pd <= mux((csb2cfgrom_req_pvld == lit(1, width: 1)), csb2cfgrom_req_pd, req_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfgrom2csb_resp_pd: 0 } do
    cfgrom2csb_resp_pd <= mux(reg_rd_en, csb_rresp_pd_w, mux((reg_wr_en & req_nposted), csb_wresp_pd_w, cfgrom2csb_resp_pd))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfgrom2csb_resp_valid: 0 } do
    cfgrom2csb_resp_valid <= ((reg_wr_en & req_nposted) | reg_rd_en)
  end

  behavior do
    req_addr <= req_pd[21..0]
    req_wdat <= req_pd[53..22]
    req_write <= req_pd[54]
    req_nposted <= req_pd[55]
    req_srcpriv <= req_pd[56]
    req_wrbe <= req_pd[60..57]
    req_level <= req_pd[62..61]
    csb2cfgrom_req_prdy <= lit(1, width: 1)
    reg_offset <= cat(req_addr, lit(0, width: 2))
    reg_wr_data <= req_wdat
    reg_wr_en <= (req_pvld & req_write)
    reg_rd_en <= (req_pvld & (~req_write))
    csb_rresp_rdat <= reg_rd_data
    csb_rresp_error <= lit(0, width: 1)
    csb_wresp_rdat <= lit(0, width: 32)
    csb_wresp_error <= lit(0, width: 1)
    reg_rd_data <= u_NV_NVDLA_CFGROM_rom_reg_rd_data
    u_NV_NVDLA_CFGROM_rom_reg_offset <= reg_offset[11..0]
    csb_rresp_pd_w <= cat(lit(0, width: 1), csb_rresp_error, csb_rresp_rdat)
    csb_wresp_pd_w <= cat(lit(1, width: 1), csb_wresp_error, csb_wresp_rdat)
  end
end
