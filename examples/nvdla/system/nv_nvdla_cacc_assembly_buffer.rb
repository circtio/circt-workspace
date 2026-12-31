# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cacc/NV_NVDLA_CACC_assembly_buffer.v:2 (fixed configuration)
class NvNvdlaCaccAssemblyBuffer < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CACC_assembly_buffer"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :abuf_rd_addr, width: 4
  input :abuf_rd_en
  input :abuf_wr_addr, width: 4
  input :abuf_wr_data, width: 272
  input :abuf_wr_en
  input :pwrbus_ram_pd, width: 32
  output :abuf_rd_data, width: 272

  wire :abuf_rd_data_ecc, width: 272
  wire :abuf_rd_en_d1
  wire :abuf_rd_raw_data, width: 272
  wire :abuf_rd_raw_data_d1, width: 272

  instance :u_accu_abuf_0, NvRamRws16x272
  port :nvdla_core_clk => [:u_accu_abuf_0, :clk]
  port :abuf_rd_addr => [:u_accu_abuf_0, :ra]
  port :abuf_rd_en => [:u_accu_abuf_0, :re]
  port [:u_accu_abuf_0, :dout] => :abuf_rd_data_ecc
  port :abuf_wr_addr => [:u_accu_abuf_0, :wa]
  port :abuf_wr_en => [:u_accu_abuf_0, :we]
  port :abuf_wr_data => [:u_accu_abuf_0, :di]
  port :pwrbus_ram_pd => [:u_accu_abuf_0, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { abuf_rd_en_d1: 0 } do
    abuf_rd_en_d1 <= abuf_rd_en
  end

  sequential clock: :nvdla_core_clk do
    abuf_rd_raw_data_d1 <= case_expr(abuf_rd_en_d1, {
      1 => abuf_rd_raw_data,
      0 => abuf_rd_raw_data_d1
    }, default: lit(0, width: 272), width: 272)
  end

  behavior do
    abuf_rd_raw_data <= abuf_rd_data_ecc
    abuf_rd_data <= abuf_rd_raw_data_d1
  end
end
