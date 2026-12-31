# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_shared_buffer.v:2 (fixed configuration)
class NvNvdlaCdmaSharedBuffer < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_shared_buffer"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :dc2sbuf_p0_wr_en
  input :dc2sbuf_p0_wr_addr, width: 8
  input :dc2sbuf_p0_wr_data, width: 64
  input :dc2sbuf_p1_wr_en
  input :dc2sbuf_p1_wr_addr, width: 8
  input :dc2sbuf_p1_wr_data, width: 64
  input :img2sbuf_p0_wr_en
  input :img2sbuf_p0_wr_addr, width: 8
  input :img2sbuf_p0_wr_data, width: 64
  input :img2sbuf_p1_wr_en
  input :img2sbuf_p1_wr_addr, width: 8
  input :img2sbuf_p1_wr_data, width: 64
  input :dc2sbuf_p0_rd_en
  input :dc2sbuf_p0_rd_addr, width: 8
  output :dc2sbuf_p0_rd_data, width: 64
  input :dc2sbuf_p1_rd_en
  input :dc2sbuf_p1_rd_addr, width: 8
  output :dc2sbuf_p1_rd_data, width: 64
  input :img2sbuf_p0_rd_en
  input :img2sbuf_p0_rd_addr, width: 8
  output :img2sbuf_p0_rd_data, width: 64
  input :img2sbuf_p1_rd_en
  input :img2sbuf_p1_rd_addr, width: 8
  output :img2sbuf_p1_rd_data, width: 64

  wire :sbuf_p0_re_00_norm_d1
  wire :sbuf_p1_re_00_norm_d1
  wire :sbuf_p0_re_01_norm_d1
  wire :sbuf_p1_re_01_norm_d1
  wire :sbuf_p0_re_02_norm_d1
  wire :sbuf_p1_re_02_norm_d1
  wire :sbuf_p0_re_03_norm_d1
  wire :sbuf_p1_re_03_norm_d1
  wire :sbuf_p0_re_04_norm_d1
  wire :sbuf_p1_re_04_norm_d1
  wire :sbuf_p0_re_05_norm_d1
  wire :sbuf_p1_re_05_norm_d1
  wire :sbuf_p0_re_06_norm_d1
  wire :sbuf_p1_re_06_norm_d1
  wire :sbuf_p0_re_07_norm_d1
  wire :sbuf_p1_re_07_norm_d1
  wire :sbuf_p0_re_08_norm_d1
  wire :sbuf_p1_re_08_norm_d1
  wire :sbuf_p0_re_09_norm_d1
  wire :sbuf_p1_re_09_norm_d1
  wire :sbuf_p0_re_10_norm_d1
  wire :sbuf_p1_re_10_norm_d1
  wire :sbuf_p0_re_11_norm_d1
  wire :sbuf_p1_re_11_norm_d1
  wire :sbuf_p0_re_12_norm_d1
  wire :sbuf_p1_re_12_norm_d1
  wire :sbuf_p0_re_13_norm_d1
  wire :sbuf_p1_re_13_norm_d1
  wire :sbuf_p0_re_14_norm_d1
  wire :sbuf_p1_re_14_norm_d1
  wire :sbuf_p0_re_15_norm_d1
  wire :sbuf_p1_re_15_norm_d1
  wire :sbuf_p0_rdat_d2, width: 64
  wire :sbuf_p0_rd_en_d1
  wire :sbuf_p1_rdat_d2, width: 64
  wire :sbuf_p1_rd_en_d1
  wire :dc2sbuf_p0_wr_bsel, width: 4
  wire :dc2sbuf_p1_wr_bsel, width: 4
  wire :img2sbuf_p0_wr_bsel, width: 4
  wire :img2sbuf_p1_wr_bsel, width: 4
  wire :dc2sbuf_p0_wr_sel_00
  wire :dc2sbuf_p1_wr_sel_00
  wire :img2sbuf_p0_wr_sel_00
  wire :img2sbuf_p1_wr_sel_00
  wire :dc2sbuf_p0_wr_sel_01
  wire :dc2sbuf_p1_wr_sel_01
  wire :img2sbuf_p0_wr_sel_01
  wire :img2sbuf_p1_wr_sel_01
  wire :dc2sbuf_p0_wr_sel_02
  wire :dc2sbuf_p1_wr_sel_02
  wire :img2sbuf_p0_wr_sel_02
  wire :img2sbuf_p1_wr_sel_02
  wire :dc2sbuf_p0_wr_sel_03
  wire :dc2sbuf_p1_wr_sel_03
  wire :img2sbuf_p0_wr_sel_03
  wire :img2sbuf_p1_wr_sel_03
  wire :dc2sbuf_p0_wr_sel_04
  wire :dc2sbuf_p1_wr_sel_04
  wire :img2sbuf_p0_wr_sel_04
  wire :img2sbuf_p1_wr_sel_04
  wire :dc2sbuf_p0_wr_sel_05
  wire :dc2sbuf_p1_wr_sel_05
  wire :img2sbuf_p0_wr_sel_05
  wire :img2sbuf_p1_wr_sel_05
  wire :dc2sbuf_p0_wr_sel_06
  wire :dc2sbuf_p1_wr_sel_06
  wire :img2sbuf_p0_wr_sel_06
  wire :img2sbuf_p1_wr_sel_06
  wire :dc2sbuf_p0_wr_sel_07
  wire :dc2sbuf_p1_wr_sel_07
  wire :img2sbuf_p0_wr_sel_07
  wire :img2sbuf_p1_wr_sel_07
  wire :dc2sbuf_p0_wr_sel_08
  wire :dc2sbuf_p1_wr_sel_08
  wire :img2sbuf_p0_wr_sel_08
  wire :img2sbuf_p1_wr_sel_08
  wire :dc2sbuf_p0_wr_sel_09
  wire :dc2sbuf_p1_wr_sel_09
  wire :img2sbuf_p0_wr_sel_09
  wire :img2sbuf_p1_wr_sel_09
  wire :dc2sbuf_p0_wr_sel_10
  wire :dc2sbuf_p1_wr_sel_10
  wire :img2sbuf_p0_wr_sel_10
  wire :img2sbuf_p1_wr_sel_10
  wire :dc2sbuf_p0_wr_sel_11
  wire :dc2sbuf_p1_wr_sel_11
  wire :img2sbuf_p0_wr_sel_11
  wire :img2sbuf_p1_wr_sel_11
  wire :dc2sbuf_p0_wr_sel_12
  wire :dc2sbuf_p1_wr_sel_12
  wire :img2sbuf_p0_wr_sel_12
  wire :img2sbuf_p1_wr_sel_12
  wire :dc2sbuf_p0_wr_sel_13
  wire :dc2sbuf_p1_wr_sel_13
  wire :img2sbuf_p0_wr_sel_13
  wire :img2sbuf_p1_wr_sel_13
  wire :dc2sbuf_p0_wr_sel_14
  wire :dc2sbuf_p1_wr_sel_14
  wire :img2sbuf_p0_wr_sel_14
  wire :img2sbuf_p1_wr_sel_14
  wire :dc2sbuf_p0_wr_sel_15
  wire :dc2sbuf_p1_wr_sel_15
  wire :img2sbuf_p0_wr_sel_15
  wire :img2sbuf_p1_wr_sel_15
  wire :sbuf_we_00
  wire :sbuf_we_01
  wire :sbuf_we_02
  wire :sbuf_we_03
  wire :sbuf_we_04
  wire :sbuf_we_05
  wire :sbuf_we_06
  wire :sbuf_we_07
  wire :sbuf_we_08
  wire :sbuf_we_09
  wire :sbuf_we_10
  wire :sbuf_we_11
  wire :sbuf_we_12
  wire :sbuf_we_13
  wire :sbuf_we_14
  wire :sbuf_we_15
  wire :sbuf_wa_00, width: 4
  wire :sbuf_wa_01, width: 4
  wire :sbuf_wa_02, width: 4
  wire :sbuf_wa_03, width: 4
  wire :sbuf_wa_04, width: 4
  wire :sbuf_wa_05, width: 4
  wire :sbuf_wa_06, width: 4
  wire :sbuf_wa_07, width: 4
  wire :sbuf_wa_08, width: 4
  wire :sbuf_wa_09, width: 4
  wire :sbuf_wa_10, width: 4
  wire :sbuf_wa_11, width: 4
  wire :sbuf_wa_12, width: 4
  wire :sbuf_wa_13, width: 4
  wire :sbuf_wa_14, width: 4
  wire :sbuf_wa_15, width: 4
  wire :sbuf_wdat_00, width: 64
  wire :sbuf_wdat_01, width: 64
  wire :sbuf_wdat_02, width: 64
  wire :sbuf_wdat_03, width: 64
  wire :sbuf_wdat_04, width: 64
  wire :sbuf_wdat_05, width: 64
  wire :sbuf_wdat_06, width: 64
  wire :sbuf_wdat_07, width: 64
  wire :sbuf_wdat_08, width: 64
  wire :sbuf_wdat_09, width: 64
  wire :sbuf_wdat_10, width: 64
  wire :sbuf_wdat_11, width: 64
  wire :sbuf_wdat_12, width: 64
  wire :sbuf_wdat_13, width: 64
  wire :sbuf_wdat_14, width: 64
  wire :sbuf_wdat_15, width: 64
  wire :dc2sbuf_p0_rd_bsel, width: 4
  wire :dc2sbuf_p1_rd_bsel, width: 4
  wire :img2sbuf_p0_rd_bsel, width: 4
  wire :img2sbuf_p1_rd_bsel, width: 4
  wire :dc2sbuf_p0_rd_sel_00
  wire :dc2sbuf_p1_rd_sel_00
  wire :img2sbuf_p0_rd_sel_00
  wire :img2sbuf_p1_rd_sel_00
  wire :dc2sbuf_p0_rd_sel_01
  wire :dc2sbuf_p1_rd_sel_01
  wire :img2sbuf_p0_rd_sel_01
  wire :img2sbuf_p1_rd_sel_01
  wire :dc2sbuf_p0_rd_sel_02
  wire :dc2sbuf_p1_rd_sel_02
  wire :img2sbuf_p0_rd_sel_02
  wire :img2sbuf_p1_rd_sel_02
  wire :dc2sbuf_p0_rd_sel_03
  wire :dc2sbuf_p1_rd_sel_03
  wire :img2sbuf_p0_rd_sel_03
  wire :img2sbuf_p1_rd_sel_03
  wire :dc2sbuf_p0_rd_sel_04
  wire :dc2sbuf_p1_rd_sel_04
  wire :img2sbuf_p0_rd_sel_04
  wire :img2sbuf_p1_rd_sel_04
  wire :dc2sbuf_p0_rd_sel_05
  wire :dc2sbuf_p1_rd_sel_05
  wire :img2sbuf_p0_rd_sel_05
  wire :img2sbuf_p1_rd_sel_05
  wire :dc2sbuf_p0_rd_sel_06
  wire :dc2sbuf_p1_rd_sel_06
  wire :img2sbuf_p0_rd_sel_06
  wire :img2sbuf_p1_rd_sel_06
  wire :dc2sbuf_p0_rd_sel_07
  wire :dc2sbuf_p1_rd_sel_07
  wire :img2sbuf_p0_rd_sel_07
  wire :img2sbuf_p1_rd_sel_07
  wire :dc2sbuf_p0_rd_sel_08
  wire :dc2sbuf_p1_rd_sel_08
  wire :img2sbuf_p0_rd_sel_08
  wire :img2sbuf_p1_rd_sel_08
  wire :dc2sbuf_p0_rd_sel_09
  wire :dc2sbuf_p1_rd_sel_09
  wire :img2sbuf_p0_rd_sel_09
  wire :img2sbuf_p1_rd_sel_09
  wire :dc2sbuf_p0_rd_sel_10
  wire :dc2sbuf_p1_rd_sel_10
  wire :img2sbuf_p0_rd_sel_10
  wire :img2sbuf_p1_rd_sel_10
  wire :dc2sbuf_p0_rd_sel_11
  wire :dc2sbuf_p1_rd_sel_11
  wire :img2sbuf_p0_rd_sel_11
  wire :img2sbuf_p1_rd_sel_11
  wire :dc2sbuf_p0_rd_sel_12
  wire :dc2sbuf_p1_rd_sel_12
  wire :img2sbuf_p0_rd_sel_12
  wire :img2sbuf_p1_rd_sel_12
  wire :dc2sbuf_p0_rd_sel_13
  wire :dc2sbuf_p1_rd_sel_13
  wire :img2sbuf_p0_rd_sel_13
  wire :img2sbuf_p1_rd_sel_13
  wire :dc2sbuf_p0_rd_sel_14
  wire :dc2sbuf_p1_rd_sel_14
  wire :img2sbuf_p0_rd_sel_14
  wire :img2sbuf_p1_rd_sel_14
  wire :dc2sbuf_p0_rd_sel_15
  wire :dc2sbuf_p1_rd_sel_15
  wire :img2sbuf_p0_rd_sel_15
  wire :img2sbuf_p1_rd_sel_15
  wire :sbuf_p0_re_00
  wire :sbuf_p1_re_00
  wire :sbuf_p0_re_01
  wire :sbuf_p1_re_01
  wire :sbuf_p0_re_02
  wire :sbuf_p1_re_02
  wire :sbuf_p0_re_03
  wire :sbuf_p1_re_03
  wire :sbuf_p0_re_04
  wire :sbuf_p1_re_04
  wire :sbuf_p0_re_05
  wire :sbuf_p1_re_05
  wire :sbuf_p0_re_06
  wire :sbuf_p1_re_06
  wire :sbuf_p0_re_07
  wire :sbuf_p1_re_07
  wire :sbuf_p0_re_08
  wire :sbuf_p1_re_08
  wire :sbuf_p0_re_09
  wire :sbuf_p1_re_09
  wire :sbuf_p0_re_10
  wire :sbuf_p1_re_10
  wire :sbuf_p0_re_11
  wire :sbuf_p1_re_11
  wire :sbuf_p0_re_12
  wire :sbuf_p1_re_12
  wire :sbuf_p0_re_13
  wire :sbuf_p1_re_13
  wire :sbuf_p0_re_14
  wire :sbuf_p1_re_14
  wire :sbuf_p0_re_15
  wire :sbuf_p1_re_15
  wire :sbuf_re_00
  wire :sbuf_re_01
  wire :sbuf_re_02
  wire :sbuf_re_03
  wire :sbuf_re_04
  wire :sbuf_re_05
  wire :sbuf_re_06
  wire :sbuf_re_07
  wire :sbuf_re_08
  wire :sbuf_re_09
  wire :sbuf_re_10
  wire :sbuf_re_11
  wire :sbuf_re_12
  wire :sbuf_re_13
  wire :sbuf_re_14
  wire :sbuf_re_15
  wire :sbuf_rdat_00, width: 64
  wire :sbuf_rdat_01, width: 64
  wire :sbuf_rdat_02, width: 64
  wire :sbuf_rdat_03, width: 64
  wire :sbuf_rdat_04, width: 64
  wire :sbuf_rdat_05, width: 64
  wire :sbuf_rdat_06, width: 64
  wire :sbuf_rdat_07, width: 64
  wire :sbuf_rdat_08, width: 64
  wire :sbuf_rdat_09, width: 64
  wire :sbuf_rdat_10, width: 64
  wire :sbuf_rdat_11, width: 64
  wire :sbuf_rdat_12, width: 64
  wire :sbuf_rdat_13, width: 64
  wire :sbuf_rdat_14, width: 64
  wire :sbuf_rdat_15, width: 64
  wire :dc2sbuf_p0_rd_esel, width: 4
  wire :dc2sbuf_p1_rd_esel, width: 4
  wire :img2sbuf_p0_rd_esel, width: 4
  wire :img2sbuf_p1_rd_esel, width: 4
  wire :sbuf_ra_00, width: 4
  wire :sbuf_ra_01, width: 4
  wire :sbuf_ra_02, width: 4
  wire :sbuf_ra_03, width: 4
  wire :sbuf_ra_04, width: 4
  wire :sbuf_ra_05, width: 4
  wire :sbuf_ra_06, width: 4
  wire :sbuf_ra_07, width: 4
  wire :sbuf_ra_08, width: 4
  wire :sbuf_ra_09, width: 4
  wire :sbuf_ra_10, width: 4
  wire :sbuf_ra_11, width: 4
  wire :sbuf_ra_12, width: 4
  wire :sbuf_ra_13, width: 4
  wire :sbuf_ra_14, width: 4
  wire :sbuf_ra_15, width: 4
  wire :sbuf_p0_norm_rdat, width: 64
  wire :sbuf_p1_norm_rdat, width: 64
  wire :sbuf_p0_rdat, width: 64
  wire :sbuf_p1_rdat, width: 64

  instance :u_shared_buffer_00, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_00, :clk]
  port :sbuf_ra_00 => [:u_shared_buffer_00, :ra]
  port :sbuf_re_00 => [:u_shared_buffer_00, :re]
  port [:u_shared_buffer_00, :dout] => :sbuf_rdat_00
  port :sbuf_wa_00 => [:u_shared_buffer_00, :wa]
  port :sbuf_we_00 => [:u_shared_buffer_00, :we]
  port :sbuf_wdat_00 => [:u_shared_buffer_00, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_00, :pwrbus_ram_pd]

  instance :u_shared_buffer_01, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_01, :clk]
  port :sbuf_ra_01 => [:u_shared_buffer_01, :ra]
  port :sbuf_re_01 => [:u_shared_buffer_01, :re]
  port [:u_shared_buffer_01, :dout] => :sbuf_rdat_01
  port :sbuf_wa_01 => [:u_shared_buffer_01, :wa]
  port :sbuf_we_01 => [:u_shared_buffer_01, :we]
  port :sbuf_wdat_01 => [:u_shared_buffer_01, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_01, :pwrbus_ram_pd]

  instance :u_shared_buffer_02, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_02, :clk]
  port :sbuf_ra_02 => [:u_shared_buffer_02, :ra]
  port :sbuf_re_02 => [:u_shared_buffer_02, :re]
  port [:u_shared_buffer_02, :dout] => :sbuf_rdat_02
  port :sbuf_wa_02 => [:u_shared_buffer_02, :wa]
  port :sbuf_we_02 => [:u_shared_buffer_02, :we]
  port :sbuf_wdat_02 => [:u_shared_buffer_02, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_02, :pwrbus_ram_pd]

  instance :u_shared_buffer_03, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_03, :clk]
  port :sbuf_ra_03 => [:u_shared_buffer_03, :ra]
  port :sbuf_re_03 => [:u_shared_buffer_03, :re]
  port [:u_shared_buffer_03, :dout] => :sbuf_rdat_03
  port :sbuf_wa_03 => [:u_shared_buffer_03, :wa]
  port :sbuf_we_03 => [:u_shared_buffer_03, :we]
  port :sbuf_wdat_03 => [:u_shared_buffer_03, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_03, :pwrbus_ram_pd]

  instance :u_shared_buffer_04, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_04, :clk]
  port :sbuf_ra_04 => [:u_shared_buffer_04, :ra]
  port :sbuf_re_04 => [:u_shared_buffer_04, :re]
  port [:u_shared_buffer_04, :dout] => :sbuf_rdat_04
  port :sbuf_wa_04 => [:u_shared_buffer_04, :wa]
  port :sbuf_we_04 => [:u_shared_buffer_04, :we]
  port :sbuf_wdat_04 => [:u_shared_buffer_04, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_04, :pwrbus_ram_pd]

  instance :u_shared_buffer_05, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_05, :clk]
  port :sbuf_ra_05 => [:u_shared_buffer_05, :ra]
  port :sbuf_re_05 => [:u_shared_buffer_05, :re]
  port [:u_shared_buffer_05, :dout] => :sbuf_rdat_05
  port :sbuf_wa_05 => [:u_shared_buffer_05, :wa]
  port :sbuf_we_05 => [:u_shared_buffer_05, :we]
  port :sbuf_wdat_05 => [:u_shared_buffer_05, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_05, :pwrbus_ram_pd]

  instance :u_shared_buffer_06, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_06, :clk]
  port :sbuf_ra_06 => [:u_shared_buffer_06, :ra]
  port :sbuf_re_06 => [:u_shared_buffer_06, :re]
  port [:u_shared_buffer_06, :dout] => :sbuf_rdat_06
  port :sbuf_wa_06 => [:u_shared_buffer_06, :wa]
  port :sbuf_we_06 => [:u_shared_buffer_06, :we]
  port :sbuf_wdat_06 => [:u_shared_buffer_06, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_06, :pwrbus_ram_pd]

  instance :u_shared_buffer_07, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_07, :clk]
  port :sbuf_ra_07 => [:u_shared_buffer_07, :ra]
  port :sbuf_re_07 => [:u_shared_buffer_07, :re]
  port [:u_shared_buffer_07, :dout] => :sbuf_rdat_07
  port :sbuf_wa_07 => [:u_shared_buffer_07, :wa]
  port :sbuf_we_07 => [:u_shared_buffer_07, :we]
  port :sbuf_wdat_07 => [:u_shared_buffer_07, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_07, :pwrbus_ram_pd]

  instance :u_shared_buffer_08, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_08, :clk]
  port :sbuf_ra_08 => [:u_shared_buffer_08, :ra]
  port :sbuf_re_08 => [:u_shared_buffer_08, :re]
  port [:u_shared_buffer_08, :dout] => :sbuf_rdat_08
  port :sbuf_wa_08 => [:u_shared_buffer_08, :wa]
  port :sbuf_we_08 => [:u_shared_buffer_08, :we]
  port :sbuf_wdat_08 => [:u_shared_buffer_08, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_08, :pwrbus_ram_pd]

  instance :u_shared_buffer_09, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_09, :clk]
  port :sbuf_ra_09 => [:u_shared_buffer_09, :ra]
  port :sbuf_re_09 => [:u_shared_buffer_09, :re]
  port [:u_shared_buffer_09, :dout] => :sbuf_rdat_09
  port :sbuf_wa_09 => [:u_shared_buffer_09, :wa]
  port :sbuf_we_09 => [:u_shared_buffer_09, :we]
  port :sbuf_wdat_09 => [:u_shared_buffer_09, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_09, :pwrbus_ram_pd]

  instance :u_shared_buffer_10, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_10, :clk]
  port :sbuf_ra_10 => [:u_shared_buffer_10, :ra]
  port :sbuf_re_10 => [:u_shared_buffer_10, :re]
  port [:u_shared_buffer_10, :dout] => :sbuf_rdat_10
  port :sbuf_wa_10 => [:u_shared_buffer_10, :wa]
  port :sbuf_we_10 => [:u_shared_buffer_10, :we]
  port :sbuf_wdat_10 => [:u_shared_buffer_10, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_10, :pwrbus_ram_pd]

  instance :u_shared_buffer_11, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_11, :clk]
  port :sbuf_ra_11 => [:u_shared_buffer_11, :ra]
  port :sbuf_re_11 => [:u_shared_buffer_11, :re]
  port [:u_shared_buffer_11, :dout] => :sbuf_rdat_11
  port :sbuf_wa_11 => [:u_shared_buffer_11, :wa]
  port :sbuf_we_11 => [:u_shared_buffer_11, :we]
  port :sbuf_wdat_11 => [:u_shared_buffer_11, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_11, :pwrbus_ram_pd]

  instance :u_shared_buffer_12, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_12, :clk]
  port :sbuf_ra_12 => [:u_shared_buffer_12, :ra]
  port :sbuf_re_12 => [:u_shared_buffer_12, :re]
  port [:u_shared_buffer_12, :dout] => :sbuf_rdat_12
  port :sbuf_wa_12 => [:u_shared_buffer_12, :wa]
  port :sbuf_we_12 => [:u_shared_buffer_12, :we]
  port :sbuf_wdat_12 => [:u_shared_buffer_12, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_12, :pwrbus_ram_pd]

  instance :u_shared_buffer_13, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_13, :clk]
  port :sbuf_ra_13 => [:u_shared_buffer_13, :ra]
  port :sbuf_re_13 => [:u_shared_buffer_13, :re]
  port [:u_shared_buffer_13, :dout] => :sbuf_rdat_13
  port :sbuf_wa_13 => [:u_shared_buffer_13, :wa]
  port :sbuf_we_13 => [:u_shared_buffer_13, :we]
  port :sbuf_wdat_13 => [:u_shared_buffer_13, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_13, :pwrbus_ram_pd]

  instance :u_shared_buffer_14, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_14, :clk]
  port :sbuf_ra_14 => [:u_shared_buffer_14, :ra]
  port :sbuf_re_14 => [:u_shared_buffer_14, :re]
  port [:u_shared_buffer_14, :dout] => :sbuf_rdat_14
  port :sbuf_wa_14 => [:u_shared_buffer_14, :wa]
  port :sbuf_we_14 => [:u_shared_buffer_14, :we]
  port :sbuf_wdat_14 => [:u_shared_buffer_14, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_14, :pwrbus_ram_pd]

  instance :u_shared_buffer_15, NvRamRws16x64
  port :nvdla_core_clk => [:u_shared_buffer_15, :clk]
  port :sbuf_ra_15 => [:u_shared_buffer_15, :ra]
  port :sbuf_re_15 => [:u_shared_buffer_15, :re]
  port [:u_shared_buffer_15, :dout] => :sbuf_rdat_15
  port :sbuf_wa_15 => [:u_shared_buffer_15, :wa]
  port :sbuf_we_15 => [:u_shared_buffer_15, :we]
  port :sbuf_wdat_15 => [:u_shared_buffer_15, :di]
  port :pwrbus_ram_pd => [:u_shared_buffer_15, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_00_norm_d1: 0 } do
    sbuf_p0_re_00_norm_d1 <= sbuf_p0_re_00
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_00_norm_d1: 0 } do
    sbuf_p1_re_00_norm_d1 <= sbuf_p1_re_00
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_01_norm_d1: 0 } do
    sbuf_p0_re_01_norm_d1 <= sbuf_p0_re_01
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_01_norm_d1: 0 } do
    sbuf_p1_re_01_norm_d1 <= sbuf_p1_re_01
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_02_norm_d1: 0 } do
    sbuf_p0_re_02_norm_d1 <= sbuf_p0_re_02
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_02_norm_d1: 0 } do
    sbuf_p1_re_02_norm_d1 <= sbuf_p1_re_02
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_03_norm_d1: 0 } do
    sbuf_p0_re_03_norm_d1 <= sbuf_p0_re_03
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_03_norm_d1: 0 } do
    sbuf_p1_re_03_norm_d1 <= sbuf_p1_re_03
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_04_norm_d1: 0 } do
    sbuf_p0_re_04_norm_d1 <= sbuf_p0_re_04
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_04_norm_d1: 0 } do
    sbuf_p1_re_04_norm_d1 <= sbuf_p1_re_04
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_05_norm_d1: 0 } do
    sbuf_p0_re_05_norm_d1 <= sbuf_p0_re_05
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_05_norm_d1: 0 } do
    sbuf_p1_re_05_norm_d1 <= sbuf_p1_re_05
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_06_norm_d1: 0 } do
    sbuf_p0_re_06_norm_d1 <= sbuf_p0_re_06
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_06_norm_d1: 0 } do
    sbuf_p1_re_06_norm_d1 <= sbuf_p1_re_06
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_07_norm_d1: 0 } do
    sbuf_p0_re_07_norm_d1 <= sbuf_p0_re_07
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_07_norm_d1: 0 } do
    sbuf_p1_re_07_norm_d1 <= sbuf_p1_re_07
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_08_norm_d1: 0 } do
    sbuf_p0_re_08_norm_d1 <= sbuf_p0_re_08
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_08_norm_d1: 0 } do
    sbuf_p1_re_08_norm_d1 <= sbuf_p1_re_08
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_09_norm_d1: 0 } do
    sbuf_p0_re_09_norm_d1 <= sbuf_p0_re_09
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_09_norm_d1: 0 } do
    sbuf_p1_re_09_norm_d1 <= sbuf_p1_re_09
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_10_norm_d1: 0 } do
    sbuf_p0_re_10_norm_d1 <= sbuf_p0_re_10
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_10_norm_d1: 0 } do
    sbuf_p1_re_10_norm_d1 <= sbuf_p1_re_10
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_11_norm_d1: 0 } do
    sbuf_p0_re_11_norm_d1 <= sbuf_p0_re_11
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_11_norm_d1: 0 } do
    sbuf_p1_re_11_norm_d1 <= sbuf_p1_re_11
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_12_norm_d1: 0 } do
    sbuf_p0_re_12_norm_d1 <= sbuf_p0_re_12
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_12_norm_d1: 0 } do
    sbuf_p1_re_12_norm_d1 <= sbuf_p1_re_12
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_13_norm_d1: 0 } do
    sbuf_p0_re_13_norm_d1 <= sbuf_p0_re_13
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_13_norm_d1: 0 } do
    sbuf_p1_re_13_norm_d1 <= sbuf_p1_re_13
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_14_norm_d1: 0 } do
    sbuf_p0_re_14_norm_d1 <= sbuf_p0_re_14
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_14_norm_d1: 0 } do
    sbuf_p1_re_14_norm_d1 <= sbuf_p1_re_14
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_re_15_norm_d1: 0 } do
    sbuf_p0_re_15_norm_d1 <= sbuf_p0_re_15
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_re_15_norm_d1: 0 } do
    sbuf_p1_re_15_norm_d1 <= sbuf_p1_re_15
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p0_rd_en_d1: 0 } do
    sbuf_p0_rd_en_d1 <= (dc2sbuf_p0_rd_en | img2sbuf_p0_rd_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sbuf_p1_rd_en_d1: 0 } do
    sbuf_p1_rd_en_d1 <= (dc2sbuf_p1_rd_en | img2sbuf_p1_rd_en)
  end

  sequential clock: :nvdla_core_clk do
    sbuf_p0_rdat_d2 <= case_expr(sbuf_p0_rd_en_d1, {
      1 => sbuf_p0_rdat,
      0 => sbuf_p0_rdat_d2
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    sbuf_p1_rdat_d2 <= case_expr(sbuf_p1_rd_en_d1, {
      1 => sbuf_p1_rdat,
      0 => sbuf_p1_rdat_d2
    }, default: lit(0, width: 64), width: 64)
  end

  behavior do
    dc2sbuf_p0_wr_bsel <= dc2sbuf_p0_wr_addr[7..4]
    dc2sbuf_p1_wr_bsel <= dc2sbuf_p1_wr_addr[7..4]
    img2sbuf_p0_wr_bsel <= img2sbuf_p0_wr_addr[7..4]
    img2sbuf_p1_wr_bsel <= img2sbuf_p1_wr_addr[7..4]
    dc2sbuf_p0_wr_sel_00 <= ((dc2sbuf_p0_wr_bsel == lit(0, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_00 <= ((dc2sbuf_p1_wr_bsel == lit(0, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_00 <= ((img2sbuf_p0_wr_bsel == lit(0, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_00 <= ((img2sbuf_p1_wr_bsel == lit(0, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_01 <= ((dc2sbuf_p0_wr_bsel == lit(1, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_01 <= ((dc2sbuf_p1_wr_bsel == lit(1, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_01 <= ((img2sbuf_p0_wr_bsel == lit(1, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_01 <= ((img2sbuf_p1_wr_bsel == lit(1, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_02 <= ((dc2sbuf_p0_wr_bsel == lit(2, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_02 <= ((dc2sbuf_p1_wr_bsel == lit(2, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_02 <= ((img2sbuf_p0_wr_bsel == lit(2, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_02 <= ((img2sbuf_p1_wr_bsel == lit(2, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_03 <= ((dc2sbuf_p0_wr_bsel == lit(3, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_03 <= ((dc2sbuf_p1_wr_bsel == lit(3, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_03 <= ((img2sbuf_p0_wr_bsel == lit(3, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_03 <= ((img2sbuf_p1_wr_bsel == lit(3, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_04 <= ((dc2sbuf_p0_wr_bsel == lit(4, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_04 <= ((dc2sbuf_p1_wr_bsel == lit(4, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_04 <= ((img2sbuf_p0_wr_bsel == lit(4, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_04 <= ((img2sbuf_p1_wr_bsel == lit(4, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_05 <= ((dc2sbuf_p0_wr_bsel == lit(5, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_05 <= ((dc2sbuf_p1_wr_bsel == lit(5, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_05 <= ((img2sbuf_p0_wr_bsel == lit(5, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_05 <= ((img2sbuf_p1_wr_bsel == lit(5, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_06 <= ((dc2sbuf_p0_wr_bsel == lit(6, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_06 <= ((dc2sbuf_p1_wr_bsel == lit(6, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_06 <= ((img2sbuf_p0_wr_bsel == lit(6, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_06 <= ((img2sbuf_p1_wr_bsel == lit(6, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_07 <= ((dc2sbuf_p0_wr_bsel == lit(7, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_07 <= ((dc2sbuf_p1_wr_bsel == lit(7, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_07 <= ((img2sbuf_p0_wr_bsel == lit(7, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_07 <= ((img2sbuf_p1_wr_bsel == lit(7, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_08 <= ((dc2sbuf_p0_wr_bsel == lit(8, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_08 <= ((dc2sbuf_p1_wr_bsel == lit(8, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_08 <= ((img2sbuf_p0_wr_bsel == lit(8, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_08 <= ((img2sbuf_p1_wr_bsel == lit(8, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_09 <= ((dc2sbuf_p0_wr_bsel == lit(9, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_09 <= ((dc2sbuf_p1_wr_bsel == lit(9, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_09 <= ((img2sbuf_p0_wr_bsel == lit(9, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_09 <= ((img2sbuf_p1_wr_bsel == lit(9, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_10 <= ((dc2sbuf_p0_wr_bsel == lit(10, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_10 <= ((dc2sbuf_p1_wr_bsel == lit(10, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_10 <= ((img2sbuf_p0_wr_bsel == lit(10, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_10 <= ((img2sbuf_p1_wr_bsel == lit(10, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_11 <= ((dc2sbuf_p0_wr_bsel == lit(11, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_11 <= ((dc2sbuf_p1_wr_bsel == lit(11, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_11 <= ((img2sbuf_p0_wr_bsel == lit(11, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_11 <= ((img2sbuf_p1_wr_bsel == lit(11, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_12 <= ((dc2sbuf_p0_wr_bsel == lit(12, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_12 <= ((dc2sbuf_p1_wr_bsel == lit(12, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_12 <= ((img2sbuf_p0_wr_bsel == lit(12, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_12 <= ((img2sbuf_p1_wr_bsel == lit(12, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_13 <= ((dc2sbuf_p0_wr_bsel == lit(13, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_13 <= ((dc2sbuf_p1_wr_bsel == lit(13, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_13 <= ((img2sbuf_p0_wr_bsel == lit(13, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_13 <= ((img2sbuf_p1_wr_bsel == lit(13, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_14 <= ((dc2sbuf_p0_wr_bsel == lit(14, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_14 <= ((dc2sbuf_p1_wr_bsel == lit(14, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_14 <= ((img2sbuf_p0_wr_bsel == lit(14, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_14 <= ((img2sbuf_p1_wr_bsel == lit(14, width: 4)) & img2sbuf_p1_wr_en)
    dc2sbuf_p0_wr_sel_15 <= ((dc2sbuf_p0_wr_bsel == lit(15, width: 4)) & dc2sbuf_p0_wr_en)
    dc2sbuf_p1_wr_sel_15 <= ((dc2sbuf_p1_wr_bsel == lit(15, width: 4)) & dc2sbuf_p1_wr_en)
    img2sbuf_p0_wr_sel_15 <= ((img2sbuf_p0_wr_bsel == lit(15, width: 4)) & img2sbuf_p0_wr_en)
    img2sbuf_p1_wr_sel_15 <= ((img2sbuf_p1_wr_bsel == lit(15, width: 4)) & img2sbuf_p1_wr_en)
    sbuf_we_00 <= (((dc2sbuf_p0_wr_sel_00 | dc2sbuf_p1_wr_sel_00) | img2sbuf_p0_wr_sel_00) | img2sbuf_p1_wr_sel_00)
    sbuf_we_01 <= (((dc2sbuf_p0_wr_sel_01 | dc2sbuf_p1_wr_sel_01) | img2sbuf_p0_wr_sel_01) | img2sbuf_p1_wr_sel_01)
    sbuf_we_02 <= (((dc2sbuf_p0_wr_sel_02 | dc2sbuf_p1_wr_sel_02) | img2sbuf_p0_wr_sel_02) | img2sbuf_p1_wr_sel_02)
    sbuf_we_03 <= (((dc2sbuf_p0_wr_sel_03 | dc2sbuf_p1_wr_sel_03) | img2sbuf_p0_wr_sel_03) | img2sbuf_p1_wr_sel_03)
    sbuf_we_04 <= (((dc2sbuf_p0_wr_sel_04 | dc2sbuf_p1_wr_sel_04) | img2sbuf_p0_wr_sel_04) | img2sbuf_p1_wr_sel_04)
    sbuf_we_05 <= (((dc2sbuf_p0_wr_sel_05 | dc2sbuf_p1_wr_sel_05) | img2sbuf_p0_wr_sel_05) | img2sbuf_p1_wr_sel_05)
    sbuf_we_06 <= (((dc2sbuf_p0_wr_sel_06 | dc2sbuf_p1_wr_sel_06) | img2sbuf_p0_wr_sel_06) | img2sbuf_p1_wr_sel_06)
    sbuf_we_07 <= (((dc2sbuf_p0_wr_sel_07 | dc2sbuf_p1_wr_sel_07) | img2sbuf_p0_wr_sel_07) | img2sbuf_p1_wr_sel_07)
    sbuf_we_08 <= (((dc2sbuf_p0_wr_sel_08 | dc2sbuf_p1_wr_sel_08) | img2sbuf_p0_wr_sel_08) | img2sbuf_p1_wr_sel_08)
    sbuf_we_09 <= (((dc2sbuf_p0_wr_sel_09 | dc2sbuf_p1_wr_sel_09) | img2sbuf_p0_wr_sel_09) | img2sbuf_p1_wr_sel_09)
    sbuf_we_10 <= (((dc2sbuf_p0_wr_sel_10 | dc2sbuf_p1_wr_sel_10) | img2sbuf_p0_wr_sel_10) | img2sbuf_p1_wr_sel_10)
    sbuf_we_11 <= (((dc2sbuf_p0_wr_sel_11 | dc2sbuf_p1_wr_sel_11) | img2sbuf_p0_wr_sel_11) | img2sbuf_p1_wr_sel_11)
    sbuf_we_12 <= (((dc2sbuf_p0_wr_sel_12 | dc2sbuf_p1_wr_sel_12) | img2sbuf_p0_wr_sel_12) | img2sbuf_p1_wr_sel_12)
    sbuf_we_13 <= (((dc2sbuf_p0_wr_sel_13 | dc2sbuf_p1_wr_sel_13) | img2sbuf_p0_wr_sel_13) | img2sbuf_p1_wr_sel_13)
    sbuf_we_14 <= (((dc2sbuf_p0_wr_sel_14 | dc2sbuf_p1_wr_sel_14) | img2sbuf_p0_wr_sel_14) | img2sbuf_p1_wr_sel_14)
    sbuf_we_15 <= (((dc2sbuf_p0_wr_sel_15 | dc2sbuf_p1_wr_sel_15) | img2sbuf_p0_wr_sel_15) | img2sbuf_p1_wr_sel_15)
    _sbuf_wa_00_1 = ((dc2sbuf_p0_wr_sel_00.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_00.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_00 <= ((_sbuf_wa_00_1 | (img2sbuf_p0_wr_sel_00.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_00.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_01_2 = ((dc2sbuf_p0_wr_sel_01.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_01.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_01 <= ((_sbuf_wa_01_2 | (img2sbuf_p0_wr_sel_01.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_01.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_02_3 = ((dc2sbuf_p0_wr_sel_02.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_02.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_02 <= ((_sbuf_wa_02_3 | (img2sbuf_p0_wr_sel_02.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_02.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_03_4 = ((dc2sbuf_p0_wr_sel_03.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_03.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_03 <= ((_sbuf_wa_03_4 | (img2sbuf_p0_wr_sel_03.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_03.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_04_5 = ((dc2sbuf_p0_wr_sel_04.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_04.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_04 <= ((_sbuf_wa_04_5 | (img2sbuf_p0_wr_sel_04.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_04.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_05_6 = ((dc2sbuf_p0_wr_sel_05.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_05.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_05 <= ((_sbuf_wa_05_6 | (img2sbuf_p0_wr_sel_05.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_05.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_06_7 = ((dc2sbuf_p0_wr_sel_06.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_06.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_06 <= ((_sbuf_wa_06_7 | (img2sbuf_p0_wr_sel_06.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_06.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_07_8 = ((dc2sbuf_p0_wr_sel_07.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_07.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_07 <= ((_sbuf_wa_07_8 | (img2sbuf_p0_wr_sel_07.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_07.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_08_9 = ((dc2sbuf_p0_wr_sel_08.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_08.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_08 <= ((_sbuf_wa_08_9 | (img2sbuf_p0_wr_sel_08.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_08.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_09_10 = ((dc2sbuf_p0_wr_sel_09.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_09.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_09 <= ((_sbuf_wa_09_10 | (img2sbuf_p0_wr_sel_09.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_09.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_10_11 = ((dc2sbuf_p0_wr_sel_10.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_10.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_10 <= ((_sbuf_wa_10_11 | (img2sbuf_p0_wr_sel_10.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_10.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_11_12 = ((dc2sbuf_p0_wr_sel_11.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_11.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_11 <= ((_sbuf_wa_11_12 | (img2sbuf_p0_wr_sel_11.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_11.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_12_13 = ((dc2sbuf_p0_wr_sel_12.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_12.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_12 <= ((_sbuf_wa_12_13 | (img2sbuf_p0_wr_sel_12.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_12.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_13_14 = ((dc2sbuf_p0_wr_sel_13.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_13.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_13 <= ((_sbuf_wa_13_14 | (img2sbuf_p0_wr_sel_13.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_13.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_14_15 = ((dc2sbuf_p0_wr_sel_14.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_14.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_14 <= ((_sbuf_wa_14_15 | (img2sbuf_p0_wr_sel_14.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_14.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wa_15_16 = ((dc2sbuf_p0_wr_sel_15.replicate(4) & dc2sbuf_p0_wr_addr[3..0]) | (dc2sbuf_p1_wr_sel_15.replicate(4) & dc2sbuf_p1_wr_addr[3..0]))
    sbuf_wa_15 <= ((_sbuf_wa_15_16 | (img2sbuf_p0_wr_sel_15.replicate(4) & img2sbuf_p0_wr_addr[3..0])) | (img2sbuf_p1_wr_sel_15.replicate(4) & img2sbuf_p1_wr_addr[3..0]))
    _sbuf_wdat_00_17 = ((dc2sbuf_p0_wr_sel_00.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_00.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_00 <= ((_sbuf_wdat_00_17 | (img2sbuf_p0_wr_sel_00.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_00.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_01_18 = ((dc2sbuf_p0_wr_sel_01.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_01.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_01 <= ((_sbuf_wdat_01_18 | (img2sbuf_p0_wr_sel_01.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_01.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_02_19 = ((dc2sbuf_p0_wr_sel_02.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_02.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_02 <= ((_sbuf_wdat_02_19 | (img2sbuf_p0_wr_sel_02.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_02.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_03_20 = ((dc2sbuf_p0_wr_sel_03.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_03.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_03 <= ((_sbuf_wdat_03_20 | (img2sbuf_p0_wr_sel_03.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_03.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_04_21 = ((dc2sbuf_p0_wr_sel_04.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_04.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_04 <= ((_sbuf_wdat_04_21 | (img2sbuf_p0_wr_sel_04.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_04.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_05_22 = ((dc2sbuf_p0_wr_sel_05.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_05.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_05 <= ((_sbuf_wdat_05_22 | (img2sbuf_p0_wr_sel_05.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_05.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_06_23 = ((dc2sbuf_p0_wr_sel_06.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_06.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_06 <= ((_sbuf_wdat_06_23 | (img2sbuf_p0_wr_sel_06.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_06.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_07_24 = ((dc2sbuf_p0_wr_sel_07.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_07.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_07 <= ((_sbuf_wdat_07_24 | (img2sbuf_p0_wr_sel_07.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_07.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_08_25 = ((dc2sbuf_p0_wr_sel_08.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_08.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_08 <= ((_sbuf_wdat_08_25 | (img2sbuf_p0_wr_sel_08.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_08.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_09_26 = ((dc2sbuf_p0_wr_sel_09.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_09.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_09 <= ((_sbuf_wdat_09_26 | (img2sbuf_p0_wr_sel_09.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_09.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_10_27 = ((dc2sbuf_p0_wr_sel_10.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_10.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_10 <= ((_sbuf_wdat_10_27 | (img2sbuf_p0_wr_sel_10.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_10.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_11_28 = ((dc2sbuf_p0_wr_sel_11.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_11.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_11 <= ((_sbuf_wdat_11_28 | (img2sbuf_p0_wr_sel_11.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_11.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_12_29 = ((dc2sbuf_p0_wr_sel_12.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_12.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_12 <= ((_sbuf_wdat_12_29 | (img2sbuf_p0_wr_sel_12.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_12.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_13_30 = ((dc2sbuf_p0_wr_sel_13.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_13.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_13 <= ((_sbuf_wdat_13_30 | (img2sbuf_p0_wr_sel_13.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_13.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_14_31 = ((dc2sbuf_p0_wr_sel_14.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_14.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_14 <= ((_sbuf_wdat_14_31 | (img2sbuf_p0_wr_sel_14.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_14.replicate(64) & img2sbuf_p1_wr_data))
    _sbuf_wdat_15_32 = ((dc2sbuf_p0_wr_sel_15.replicate(64) & dc2sbuf_p0_wr_data) | (dc2sbuf_p1_wr_sel_15.replicate(64) & dc2sbuf_p1_wr_data))
    sbuf_wdat_15 <= ((_sbuf_wdat_15_32 | (img2sbuf_p0_wr_sel_15.replicate(64) & img2sbuf_p0_wr_data)) | (img2sbuf_p1_wr_sel_15.replicate(64) & img2sbuf_p1_wr_data))
    dc2sbuf_p0_rd_bsel <= dc2sbuf_p0_rd_addr[7..4]
    dc2sbuf_p1_rd_bsel <= dc2sbuf_p1_rd_addr[7..4]
    img2sbuf_p0_rd_bsel <= img2sbuf_p0_rd_addr[7..4]
    img2sbuf_p1_rd_bsel <= img2sbuf_p1_rd_addr[7..4]
    dc2sbuf_p0_rd_sel_00 <= ((dc2sbuf_p0_rd_bsel == lit(0, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_00 <= ((dc2sbuf_p1_rd_bsel == lit(0, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_00 <= ((img2sbuf_p0_rd_bsel == lit(0, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_00 <= ((img2sbuf_p1_rd_bsel == lit(0, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_01 <= ((dc2sbuf_p0_rd_bsel == lit(1, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_01 <= ((dc2sbuf_p1_rd_bsel == lit(1, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_01 <= ((img2sbuf_p0_rd_bsel == lit(1, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_01 <= ((img2sbuf_p1_rd_bsel == lit(1, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_02 <= ((dc2sbuf_p0_rd_bsel == lit(2, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_02 <= ((dc2sbuf_p1_rd_bsel == lit(2, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_02 <= ((img2sbuf_p0_rd_bsel == lit(2, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_02 <= ((img2sbuf_p1_rd_bsel == lit(2, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_03 <= ((dc2sbuf_p0_rd_bsel == lit(3, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_03 <= ((dc2sbuf_p1_rd_bsel == lit(3, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_03 <= ((img2sbuf_p0_rd_bsel == lit(3, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_03 <= ((img2sbuf_p1_rd_bsel == lit(3, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_04 <= ((dc2sbuf_p0_rd_bsel == lit(4, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_04 <= ((dc2sbuf_p1_rd_bsel == lit(4, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_04 <= ((img2sbuf_p0_rd_bsel == lit(4, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_04 <= ((img2sbuf_p1_rd_bsel == lit(4, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_05 <= ((dc2sbuf_p0_rd_bsel == lit(5, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_05 <= ((dc2sbuf_p1_rd_bsel == lit(5, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_05 <= ((img2sbuf_p0_rd_bsel == lit(5, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_05 <= ((img2sbuf_p1_rd_bsel == lit(5, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_06 <= ((dc2sbuf_p0_rd_bsel == lit(6, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_06 <= ((dc2sbuf_p1_rd_bsel == lit(6, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_06 <= ((img2sbuf_p0_rd_bsel == lit(6, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_06 <= ((img2sbuf_p1_rd_bsel == lit(6, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_07 <= ((dc2sbuf_p0_rd_bsel == lit(7, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_07 <= ((dc2sbuf_p1_rd_bsel == lit(7, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_07 <= ((img2sbuf_p0_rd_bsel == lit(7, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_07 <= ((img2sbuf_p1_rd_bsel == lit(7, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_08 <= ((dc2sbuf_p0_rd_bsel == lit(8, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_08 <= ((dc2sbuf_p1_rd_bsel == lit(8, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_08 <= ((img2sbuf_p0_rd_bsel == lit(8, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_08 <= ((img2sbuf_p1_rd_bsel == lit(8, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_09 <= ((dc2sbuf_p0_rd_bsel == lit(9, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_09 <= ((dc2sbuf_p1_rd_bsel == lit(9, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_09 <= ((img2sbuf_p0_rd_bsel == lit(9, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_09 <= ((img2sbuf_p1_rd_bsel == lit(9, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_10 <= ((dc2sbuf_p0_rd_bsel == lit(10, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_10 <= ((dc2sbuf_p1_rd_bsel == lit(10, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_10 <= ((img2sbuf_p0_rd_bsel == lit(10, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_10 <= ((img2sbuf_p1_rd_bsel == lit(10, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_11 <= ((dc2sbuf_p0_rd_bsel == lit(11, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_11 <= ((dc2sbuf_p1_rd_bsel == lit(11, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_11 <= ((img2sbuf_p0_rd_bsel == lit(11, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_11 <= ((img2sbuf_p1_rd_bsel == lit(11, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_12 <= ((dc2sbuf_p0_rd_bsel == lit(12, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_12 <= ((dc2sbuf_p1_rd_bsel == lit(12, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_12 <= ((img2sbuf_p0_rd_bsel == lit(12, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_12 <= ((img2sbuf_p1_rd_bsel == lit(12, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_13 <= ((dc2sbuf_p0_rd_bsel == lit(13, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_13 <= ((dc2sbuf_p1_rd_bsel == lit(13, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_13 <= ((img2sbuf_p0_rd_bsel == lit(13, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_13 <= ((img2sbuf_p1_rd_bsel == lit(13, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_14 <= ((dc2sbuf_p0_rd_bsel == lit(14, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_14 <= ((dc2sbuf_p1_rd_bsel == lit(14, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_14 <= ((img2sbuf_p0_rd_bsel == lit(14, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_14 <= ((img2sbuf_p1_rd_bsel == lit(14, width: 4)) & img2sbuf_p1_rd_en)
    dc2sbuf_p0_rd_sel_15 <= ((dc2sbuf_p0_rd_bsel == lit(15, width: 4)) & dc2sbuf_p0_rd_en)
    dc2sbuf_p1_rd_sel_15 <= ((dc2sbuf_p1_rd_bsel == lit(15, width: 4)) & dc2sbuf_p1_rd_en)
    img2sbuf_p0_rd_sel_15 <= ((img2sbuf_p0_rd_bsel == lit(15, width: 4)) & img2sbuf_p0_rd_en)
    img2sbuf_p1_rd_sel_15 <= ((img2sbuf_p1_rd_bsel == lit(15, width: 4)) & img2sbuf_p1_rd_en)
    sbuf_p0_re_00 <= (dc2sbuf_p0_rd_sel_00 | img2sbuf_p0_rd_sel_00)
    sbuf_p1_re_00 <= (dc2sbuf_p1_rd_sel_00 | img2sbuf_p1_rd_sel_00)
    sbuf_p0_re_01 <= (dc2sbuf_p0_rd_sel_01 | img2sbuf_p0_rd_sel_01)
    sbuf_p1_re_01 <= (dc2sbuf_p1_rd_sel_01 | img2sbuf_p1_rd_sel_01)
    sbuf_p0_re_02 <= (dc2sbuf_p0_rd_sel_02 | img2sbuf_p0_rd_sel_02)
    sbuf_p1_re_02 <= (dc2sbuf_p1_rd_sel_02 | img2sbuf_p1_rd_sel_02)
    sbuf_p0_re_03 <= (dc2sbuf_p0_rd_sel_03 | img2sbuf_p0_rd_sel_03)
    sbuf_p1_re_03 <= (dc2sbuf_p1_rd_sel_03 | img2sbuf_p1_rd_sel_03)
    sbuf_p0_re_04 <= (dc2sbuf_p0_rd_sel_04 | img2sbuf_p0_rd_sel_04)
    sbuf_p1_re_04 <= (dc2sbuf_p1_rd_sel_04 | img2sbuf_p1_rd_sel_04)
    sbuf_p0_re_05 <= (dc2sbuf_p0_rd_sel_05 | img2sbuf_p0_rd_sel_05)
    sbuf_p1_re_05 <= (dc2sbuf_p1_rd_sel_05 | img2sbuf_p1_rd_sel_05)
    sbuf_p0_re_06 <= (dc2sbuf_p0_rd_sel_06 | img2sbuf_p0_rd_sel_06)
    sbuf_p1_re_06 <= (dc2sbuf_p1_rd_sel_06 | img2sbuf_p1_rd_sel_06)
    sbuf_p0_re_07 <= (dc2sbuf_p0_rd_sel_07 | img2sbuf_p0_rd_sel_07)
    sbuf_p1_re_07 <= (dc2sbuf_p1_rd_sel_07 | img2sbuf_p1_rd_sel_07)
    sbuf_p0_re_08 <= (dc2sbuf_p0_rd_sel_08 | img2sbuf_p0_rd_sel_08)
    sbuf_p1_re_08 <= (dc2sbuf_p1_rd_sel_08 | img2sbuf_p1_rd_sel_08)
    sbuf_p0_re_09 <= (dc2sbuf_p0_rd_sel_09 | img2sbuf_p0_rd_sel_09)
    sbuf_p1_re_09 <= (dc2sbuf_p1_rd_sel_09 | img2sbuf_p1_rd_sel_09)
    sbuf_p0_re_10 <= (dc2sbuf_p0_rd_sel_10 | img2sbuf_p0_rd_sel_10)
    sbuf_p1_re_10 <= (dc2sbuf_p1_rd_sel_10 | img2sbuf_p1_rd_sel_10)
    sbuf_p0_re_11 <= (dc2sbuf_p0_rd_sel_11 | img2sbuf_p0_rd_sel_11)
    sbuf_p1_re_11 <= (dc2sbuf_p1_rd_sel_11 | img2sbuf_p1_rd_sel_11)
    sbuf_p0_re_12 <= (dc2sbuf_p0_rd_sel_12 | img2sbuf_p0_rd_sel_12)
    sbuf_p1_re_12 <= (dc2sbuf_p1_rd_sel_12 | img2sbuf_p1_rd_sel_12)
    sbuf_p0_re_13 <= (dc2sbuf_p0_rd_sel_13 | img2sbuf_p0_rd_sel_13)
    sbuf_p1_re_13 <= (dc2sbuf_p1_rd_sel_13 | img2sbuf_p1_rd_sel_13)
    sbuf_p0_re_14 <= (dc2sbuf_p0_rd_sel_14 | img2sbuf_p0_rd_sel_14)
    sbuf_p1_re_14 <= (dc2sbuf_p1_rd_sel_14 | img2sbuf_p1_rd_sel_14)
    sbuf_p0_re_15 <= (dc2sbuf_p0_rd_sel_15 | img2sbuf_p0_rd_sel_15)
    sbuf_p1_re_15 <= (dc2sbuf_p1_rd_sel_15 | img2sbuf_p1_rd_sel_15)
    sbuf_re_00 <= (sbuf_p0_re_00 | sbuf_p1_re_00)
    sbuf_re_01 <= (sbuf_p0_re_01 | sbuf_p1_re_01)
    sbuf_re_02 <= (sbuf_p0_re_02 | sbuf_p1_re_02)
    sbuf_re_03 <= (sbuf_p0_re_03 | sbuf_p1_re_03)
    sbuf_re_04 <= (sbuf_p0_re_04 | sbuf_p1_re_04)
    sbuf_re_05 <= (sbuf_p0_re_05 | sbuf_p1_re_05)
    sbuf_re_06 <= (sbuf_p0_re_06 | sbuf_p1_re_06)
    sbuf_re_07 <= (sbuf_p0_re_07 | sbuf_p1_re_07)
    sbuf_re_08 <= (sbuf_p0_re_08 | sbuf_p1_re_08)
    sbuf_re_09 <= (sbuf_p0_re_09 | sbuf_p1_re_09)
    sbuf_re_10 <= (sbuf_p0_re_10 | sbuf_p1_re_10)
    sbuf_re_11 <= (sbuf_p0_re_11 | sbuf_p1_re_11)
    sbuf_re_12 <= (sbuf_p0_re_12 | sbuf_p1_re_12)
    sbuf_re_13 <= (sbuf_p0_re_13 | sbuf_p1_re_13)
    sbuf_re_14 <= (sbuf_p0_re_14 | sbuf_p1_re_14)
    sbuf_re_15 <= (sbuf_p0_re_15 | sbuf_p1_re_15)
    dc2sbuf_p0_rd_esel <= dc2sbuf_p0_rd_addr[3..0]
    dc2sbuf_p1_rd_esel <= dc2sbuf_p1_rd_addr[3..0]
    img2sbuf_p0_rd_esel <= img2sbuf_p0_rd_addr[3..0]
    img2sbuf_p1_rd_esel <= img2sbuf_p1_rd_addr[3..0]
    _sbuf_ra_00_33 = ((dc2sbuf_p0_rd_sel_00.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_00.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_00 <= ((_sbuf_ra_00_33 | (img2sbuf_p0_rd_sel_00.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_00.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_01_34 = ((dc2sbuf_p0_rd_sel_01.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_01.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_01 <= ((_sbuf_ra_01_34 | (img2sbuf_p0_rd_sel_01.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_01.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_02_35 = ((dc2sbuf_p0_rd_sel_02.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_02.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_02 <= ((_sbuf_ra_02_35 | (img2sbuf_p0_rd_sel_02.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_02.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_03_36 = ((dc2sbuf_p0_rd_sel_03.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_03.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_03 <= ((_sbuf_ra_03_36 | (img2sbuf_p0_rd_sel_03.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_03.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_04_37 = ((dc2sbuf_p0_rd_sel_04.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_04.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_04 <= ((_sbuf_ra_04_37 | (img2sbuf_p0_rd_sel_04.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_04.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_05_38 = ((dc2sbuf_p0_rd_sel_05.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_05.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_05 <= ((_sbuf_ra_05_38 | (img2sbuf_p0_rd_sel_05.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_05.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_06_39 = ((dc2sbuf_p0_rd_sel_06.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_06.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_06 <= ((_sbuf_ra_06_39 | (img2sbuf_p0_rd_sel_06.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_06.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_07_40 = ((dc2sbuf_p0_rd_sel_07.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_07.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_07 <= ((_sbuf_ra_07_40 | (img2sbuf_p0_rd_sel_07.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_07.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_08_41 = ((dc2sbuf_p0_rd_sel_08.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_08.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_08 <= ((_sbuf_ra_08_41 | (img2sbuf_p0_rd_sel_08.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_08.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_09_42 = ((dc2sbuf_p0_rd_sel_09.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_09.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_09 <= ((_sbuf_ra_09_42 | (img2sbuf_p0_rd_sel_09.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_09.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_10_43 = ((dc2sbuf_p0_rd_sel_10.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_10.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_10 <= ((_sbuf_ra_10_43 | (img2sbuf_p0_rd_sel_10.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_10.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_11_44 = ((dc2sbuf_p0_rd_sel_11.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_11.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_11 <= ((_sbuf_ra_11_44 | (img2sbuf_p0_rd_sel_11.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_11.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_12_45 = ((dc2sbuf_p0_rd_sel_12.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_12.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_12 <= ((_sbuf_ra_12_45 | (img2sbuf_p0_rd_sel_12.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_12.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_13_46 = ((dc2sbuf_p0_rd_sel_13.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_13.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_13 <= ((_sbuf_ra_13_46 | (img2sbuf_p0_rd_sel_13.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_13.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_14_47 = ((dc2sbuf_p0_rd_sel_14.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_14.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_14 <= ((_sbuf_ra_14_47 | (img2sbuf_p0_rd_sel_14.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_14.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_ra_15_48 = ((dc2sbuf_p0_rd_sel_15.replicate(4) & dc2sbuf_p0_rd_esel) | (dc2sbuf_p1_rd_sel_15.replicate(4) & dc2sbuf_p1_rd_esel))
    sbuf_ra_15 <= ((_sbuf_ra_15_48 | (img2sbuf_p0_rd_sel_15.replicate(4) & img2sbuf_p0_rd_esel)) | (img2sbuf_p1_rd_sel_15.replicate(4) & img2sbuf_p1_rd_esel))
    _sbuf_p0_norm_rdat_49 = ((sbuf_p0_re_00_norm_d1.replicate(64) & sbuf_rdat_00) | (sbuf_p0_re_01_norm_d1.replicate(64) & sbuf_rdat_01))
    _sbuf_p0_norm_rdat_50 = ((_sbuf_p0_norm_rdat_49 | (sbuf_p0_re_02_norm_d1.replicate(64) & sbuf_rdat_02)) | (sbuf_p0_re_03_norm_d1.replicate(64) & sbuf_rdat_03))
    _sbuf_p0_norm_rdat_51 = ((_sbuf_p0_norm_rdat_50 | (sbuf_p0_re_04_norm_d1.replicate(64) & sbuf_rdat_04)) | (sbuf_p0_re_05_norm_d1.replicate(64) & sbuf_rdat_05))
    _sbuf_p0_norm_rdat_52 = ((_sbuf_p0_norm_rdat_51 | (sbuf_p0_re_06_norm_d1.replicate(64) & sbuf_rdat_06)) | (sbuf_p0_re_07_norm_d1.replicate(64) & sbuf_rdat_07))
    _sbuf_p0_norm_rdat_53 = ((_sbuf_p0_norm_rdat_52 | (sbuf_p0_re_08_norm_d1.replicate(64) & sbuf_rdat_08)) | (sbuf_p0_re_09_norm_d1.replicate(64) & sbuf_rdat_09))
    _sbuf_p0_norm_rdat_54 = ((_sbuf_p0_norm_rdat_53 | (sbuf_p0_re_10_norm_d1.replicate(64) & sbuf_rdat_10)) | (sbuf_p0_re_11_norm_d1.replicate(64) & sbuf_rdat_11))
    _sbuf_p0_norm_rdat_55 = ((_sbuf_p0_norm_rdat_54 | (sbuf_p0_re_12_norm_d1.replicate(64) & sbuf_rdat_12)) | (sbuf_p0_re_13_norm_d1.replicate(64) & sbuf_rdat_13))
    sbuf_p0_norm_rdat <= ((_sbuf_p0_norm_rdat_55 | (sbuf_p0_re_14_norm_d1.replicate(64) & sbuf_rdat_14)) | (sbuf_p0_re_15_norm_d1.replicate(64) & sbuf_rdat_15))
    _sbuf_p1_norm_rdat_56 = ((sbuf_p1_re_00_norm_d1.replicate(64) & sbuf_rdat_00) | (sbuf_p1_re_01_norm_d1.replicate(64) & sbuf_rdat_01))
    _sbuf_p1_norm_rdat_57 = ((_sbuf_p1_norm_rdat_56 | (sbuf_p1_re_02_norm_d1.replicate(64) & sbuf_rdat_02)) | (sbuf_p1_re_03_norm_d1.replicate(64) & sbuf_rdat_03))
    _sbuf_p1_norm_rdat_58 = ((_sbuf_p1_norm_rdat_57 | (sbuf_p1_re_04_norm_d1.replicate(64) & sbuf_rdat_04)) | (sbuf_p1_re_05_norm_d1.replicate(64) & sbuf_rdat_05))
    _sbuf_p1_norm_rdat_59 = ((_sbuf_p1_norm_rdat_58 | (sbuf_p1_re_06_norm_d1.replicate(64) & sbuf_rdat_06)) | (sbuf_p1_re_07_norm_d1.replicate(64) & sbuf_rdat_07))
    _sbuf_p1_norm_rdat_60 = ((_sbuf_p1_norm_rdat_59 | (sbuf_p1_re_08_norm_d1.replicate(64) & sbuf_rdat_08)) | (sbuf_p1_re_09_norm_d1.replicate(64) & sbuf_rdat_09))
    _sbuf_p1_norm_rdat_61 = ((_sbuf_p1_norm_rdat_60 | (sbuf_p1_re_10_norm_d1.replicate(64) & sbuf_rdat_10)) | (sbuf_p1_re_11_norm_d1.replicate(64) & sbuf_rdat_11))
    _sbuf_p1_norm_rdat_62 = ((_sbuf_p1_norm_rdat_61 | (sbuf_p1_re_12_norm_d1.replicate(64) & sbuf_rdat_12)) | (sbuf_p1_re_13_norm_d1.replicate(64) & sbuf_rdat_13))
    sbuf_p1_norm_rdat <= ((_sbuf_p1_norm_rdat_62 | (sbuf_p1_re_14_norm_d1.replicate(64) & sbuf_rdat_14)) | (sbuf_p1_re_15_norm_d1.replicate(64) & sbuf_rdat_15))
    sbuf_p0_rdat <= sbuf_p0_norm_rdat
    sbuf_p1_rdat <= sbuf_p1_norm_rdat
    dc2sbuf_p0_rd_data <= sbuf_p0_rdat_d2
    img2sbuf_p0_rd_data <= sbuf_p0_rdat_d2
    dc2sbuf_p1_rd_data <= sbuf_p1_rdat_d2
    img2sbuf_p1_rd_data <= sbuf_p1_rdat_d2
  end
end
