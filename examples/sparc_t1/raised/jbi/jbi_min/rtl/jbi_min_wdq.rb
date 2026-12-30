# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_wdq.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_wdq.v:36 (fixed configuration)
class JbiMinWdq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_wdq"
  end

  output :wdq_wr_vld
  output :wdq_rq_tag_byps
  output :wdq_rhq_wdata, width: 64
  output :wdq_rhq3_push
  output :wdq_rhq2_push
  output :wdq_rhq1_push
  output :wdq_rhq0_push
  output :wdq_rdq_wdata, width: 156
  output :wdq_rdq3_push
  output :wdq_rdq2_push
  output :wdq_rdq1_push
  output :wdq_rdq0_push
  output :min_csr_perf_dma_wr8
  output :min_aok_on
  output :min_aok_off
  input :testmux_sel
  input :rst_tri_en
  input :rst_l
  input :rhq3_full
  input :rhq2_full
  input :rhq1_full
  input :rhq0_full
  input :rdq3_full
  input :rdq2_full
  input :rdq1_full
  input :rdq0_full
  input :parse_wdq_push
  input :parse_subline_req
  input :parse_sctag_req, width: 3
  input :parse_rw
  input :parse_install_mode
  input :parse_hdr
  input :parse_err_nonex_rd
  input :parse_data_err
  input :io_jbi_j_adtype_ff, width: 6
  input :hold
  input :csr_jbi_config2_ord_wr
  input :csr_jbi_config2_ord_rd
  input :csr_jbi_config2_iq_low, width: 4
  input :csr_jbi_config2_iq_high, width: 4
  input :clk
  input :arst_l
  input :io_jbi_j_ad_ff, width: 128

  wire :wdq_raddr, width: 4
  wire :wdq_rd_en
  wire :wdq_rdata, width: 156
  wire :wdq_waddr, width: 4
  wire :wdq_wdata, width: 128
  wire :wdq_wdata_ecc0, width: 7
  wire :wdq_wdata_ecc1, width: 7
  wire :wdq_wdata_ecc2, width: 7
  wire :wdq_wdata_ecc3, width: 7
  wire :wdq_wr_en
  wire :u_wdq_ctl_wdq_wdata, width: 128
  wire :u_wdq_ctl_wdq_wdata_ecc0, width: 7
  wire :u_wdq_ctl_wdq_wdata_ecc1, width: 7
  wire :u_wdq_ctl_wdq_wdata_ecc2, width: 7
  wire :u_wdq_ctl_wdq_wdata_ecc3, width: 7
  wire :u_wdq_ctl_wdq_waddr, width: 4
  wire :u_wdq_ctl_wdq_raddr, width: 4
  wire :u_wdq_ctl_wdq_rdq_wdata, width: 156
  wire :u_wdq_ctl_wdq_rhq_wdata, width: 64
  wire :u_wdq_buf_wdq_rdata, width: 156

  instance :u_wdq_ctl, JbiMinWdqCtl
  port [:u_wdq_ctl, :min_csr_perf_dma_wr8] => :min_csr_perf_dma_wr8
  port [:u_wdq_ctl, :wdq_wr_en] => :wdq_wr_en
  port [:u_wdq_ctl, :wdq_wdata] => :u_wdq_ctl_wdq_wdata
  port [:u_wdq_ctl, :wdq_wdata_ecc0] => :u_wdq_ctl_wdq_wdata_ecc0
  port [:u_wdq_ctl, :wdq_wdata_ecc1] => :u_wdq_ctl_wdq_wdata_ecc1
  port [:u_wdq_ctl, :wdq_wdata_ecc2] => :u_wdq_ctl_wdq_wdata_ecc2
  port [:u_wdq_ctl, :wdq_wdata_ecc3] => :u_wdq_ctl_wdq_wdata_ecc3
  port [:u_wdq_ctl, :wdq_waddr] => :u_wdq_ctl_wdq_waddr
  port [:u_wdq_ctl, :wdq_rd_en] => :wdq_rd_en
  port [:u_wdq_ctl, :wdq_raddr] => :u_wdq_ctl_wdq_raddr
  port [:u_wdq_ctl, :wdq_rdq0_push] => :wdq_rdq0_push
  port [:u_wdq_ctl, :wdq_rdq1_push] => :wdq_rdq1_push
  port [:u_wdq_ctl, :wdq_rdq2_push] => :wdq_rdq2_push
  port [:u_wdq_ctl, :wdq_rdq3_push] => :wdq_rdq3_push
  port [:u_wdq_ctl, :wdq_rdq_wdata] => :u_wdq_ctl_wdq_rdq_wdata
  port [:u_wdq_ctl, :wdq_rhq0_push] => :wdq_rhq0_push
  port [:u_wdq_ctl, :wdq_rhq1_push] => :wdq_rhq1_push
  port [:u_wdq_ctl, :wdq_rhq2_push] => :wdq_rhq2_push
  port [:u_wdq_ctl, :wdq_rhq3_push] => :wdq_rhq3_push
  port [:u_wdq_ctl, :wdq_rhq_wdata] => :u_wdq_ctl_wdq_rhq_wdata
  port [:u_wdq_ctl, :wdq_rq_tag_byps] => :wdq_rq_tag_byps
  port [:u_wdq_ctl, :wdq_wr_vld] => :wdq_wr_vld
  port [:u_wdq_ctl, :min_aok_on] => :min_aok_on
  port [:u_wdq_ctl, :min_aok_off] => :min_aok_off
  port :clk => [:u_wdq_ctl, :clk]
  port :rst_l => [:u_wdq_ctl, :rst_l]
  port :csr_jbi_config2_iq_high => [:u_wdq_ctl, :csr_jbi_config2_iq_high]
  port :csr_jbi_config2_iq_low => [:u_wdq_ctl, :csr_jbi_config2_iq_low]
  port :csr_jbi_config2_ord_wr => [:u_wdq_ctl, :csr_jbi_config2_ord_wr]
  port :csr_jbi_config2_ord_rd => [:u_wdq_ctl, :csr_jbi_config2_ord_rd]
  port :io_jbi_j_ad_ff => [:u_wdq_ctl, :io_jbi_j_ad_ff]
  port :io_jbi_j_adtype_ff => [:u_wdq_ctl, :io_jbi_j_adtype_ff]
  port :parse_wdq_push => [:u_wdq_ctl, :parse_wdq_push]
  port :parse_sctag_req => [:u_wdq_ctl, :parse_sctag_req]
  port :parse_hdr => [:u_wdq_ctl, :parse_hdr]
  port :parse_rw => [:u_wdq_ctl, :parse_rw]
  port :parse_subline_req => [:u_wdq_ctl, :parse_subline_req]
  port :parse_install_mode => [:u_wdq_ctl, :parse_install_mode]
  port :parse_data_err => [:u_wdq_ctl, :parse_data_err]
  port :parse_err_nonex_rd => [:u_wdq_ctl, :parse_err_nonex_rd]
  port :rdq0_full => [:u_wdq_ctl, :rdq0_full]
  port :rdq1_full => [:u_wdq_ctl, :rdq1_full]
  port :rdq2_full => [:u_wdq_ctl, :rdq2_full]
  port :rdq3_full => [:u_wdq_ctl, :rdq3_full]
  port :wdq_rdata => [:u_wdq_ctl, :wdq_rdata]
  port :rhq0_full => [:u_wdq_ctl, :rhq0_full]
  port :rhq1_full => [:u_wdq_ctl, :rhq1_full]
  port :rhq2_full => [:u_wdq_ctl, :rhq2_full]
  port :rhq3_full => [:u_wdq_ctl, :rhq3_full]

  instance :u_wdq_buf, JbiMinWdqBuf
  port [:u_wdq_buf, :wdq_rdata] => :u_wdq_buf_wdq_rdata
  port :clk => [:u_wdq_buf, :clk]
  port :arst_l => [:u_wdq_buf, :arst_l]
  port :testmux_sel => [:u_wdq_buf, :testmux_sel]
  port :hold => [:u_wdq_buf, :hold]
  port :rst_tri_en => [:u_wdq_buf, :rst_tri_en]
  port :wdq_wr_en => [:u_wdq_buf, :wdq_wr_en]
  port :wdq_rd_en => [:u_wdq_buf, :wdq_rd_en]
  port :wdq_waddr => [:u_wdq_buf, :wdq_waddr]
  port :wdq_raddr => [:u_wdq_buf, :wdq_raddr]
  port :wdq_wdata => [:u_wdq_buf, :wdq_wdata]
  port :wdq_wdata_ecc0 => [:u_wdq_buf, :wdq_wdata_ecc0]
  port :wdq_wdata_ecc1 => [:u_wdq_buf, :wdq_wdata_ecc1]
  port :wdq_wdata_ecc2 => [:u_wdq_buf, :wdq_wdata_ecc2]
  port :wdq_wdata_ecc3 => [:u_wdq_buf, :wdq_wdata_ecc3]

  behavior do
    wdq_wdata <= u_wdq_ctl_wdq_wdata
    wdq_wdata_ecc0 <= u_wdq_ctl_wdq_wdata_ecc0
    wdq_wdata_ecc1 <= u_wdq_ctl_wdq_wdata_ecc1
    wdq_wdata_ecc2 <= u_wdq_ctl_wdq_wdata_ecc2
    wdq_wdata_ecc3 <= u_wdq_ctl_wdq_wdata_ecc3
    wdq_waddr <= u_wdq_ctl_wdq_waddr
    wdq_raddr <= u_wdq_ctl_wdq_raddr
    wdq_rdq_wdata <= u_wdq_ctl_wdq_rdq_wdata
    wdq_rhq_wdata <= u_wdq_ctl_wdq_rhq_wdata
    wdq_rdata <= u_wdq_buf_wdq_rdata
  end
end
