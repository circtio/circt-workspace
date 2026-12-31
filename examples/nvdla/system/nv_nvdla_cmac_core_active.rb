# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cmac/NV_NVDLA_CMAC_CORE_active.v:2 (fixed configuration)
class NvNvdlaCmacCoreActive < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CMAC_CORE_active"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :in_dat_data0, width: 8
  input :in_dat_data1, width: 8
  input :in_dat_data2, width: 8
  input :in_dat_data3, width: 8
  input :in_dat_data4, width: 8
  input :in_dat_data5, width: 8
  input :in_dat_data6, width: 8
  input :in_dat_data7, width: 8
  input :in_dat_mask, width: 8
  input :in_dat_pvld
  input :in_dat_stripe_end
  input :in_dat_stripe_st
  input :in_wt_data0, width: 8
  input :in_wt_data1, width: 8
  input :in_wt_data2, width: 8
  input :in_wt_data3, width: 8
  input :in_wt_data4, width: 8
  input :in_wt_data5, width: 8
  input :in_wt_data6, width: 8
  input :in_wt_data7, width: 8
  input :in_wt_mask, width: 8
  input :in_wt_pvld
  input :in_wt_sel, width: 4
  output :dat0_actv_data, width: 64
  output :dat0_actv_nz, width: 8
  output :dat0_actv_pvld, width: 8
  output :dat0_pre_mask, width: 8
  output :dat0_pre_pvld
  output :dat0_pre_stripe_end
  output :dat0_pre_stripe_st
  output :dat1_actv_data, width: 64
  output :dat1_actv_nz, width: 8
  output :dat1_actv_pvld, width: 8
  output :dat1_pre_mask, width: 8
  output :dat1_pre_pvld
  output :dat1_pre_stripe_end
  output :dat1_pre_stripe_st
  output :dat2_actv_data, width: 64
  output :dat2_actv_nz, width: 8
  output :dat2_actv_pvld, width: 8
  output :dat2_pre_mask, width: 8
  output :dat2_pre_pvld
  output :dat2_pre_stripe_end
  output :dat2_pre_stripe_st
  output :dat3_actv_data, width: 64
  output :dat3_actv_nz, width: 8
  output :dat3_actv_pvld, width: 8
  output :dat3_pre_mask, width: 8
  output :dat3_pre_pvld
  output :dat3_pre_stripe_end
  output :dat3_pre_stripe_st
  output :wt0_actv_data, width: 64
  output :wt0_actv_nz, width: 8
  output :wt0_actv_pvld, width: 8
  output :wt0_sd_mask, width: 8
  output :wt0_sd_pvld
  output :wt1_actv_data, width: 64
  output :wt1_actv_nz, width: 8
  output :wt1_actv_pvld, width: 8
  output :wt1_sd_mask, width: 8
  output :wt1_sd_pvld
  output :wt2_actv_data, width: 64
  output :wt2_actv_nz, width: 8
  output :wt2_actv_pvld, width: 8
  output :wt2_sd_mask, width: 8
  output :wt2_sd_pvld
  output :wt3_actv_data, width: 64
  output :wt3_actv_nz, width: 8
  output :wt3_actv_pvld, width: 8
  output :wt3_sd_mask, width: 8
  output :wt3_sd_pvld

  wire :dat_actv_data_reg0, width: 64
  wire :dat_actv_data_reg0_lane_0, width: 8
  wire :dat_actv_data_reg0_lane_8, width: 8
  wire :dat_actv_data_reg0_lane_16, width: 8
  wire :dat_actv_data_reg0_lane_24, width: 8
  wire :dat_actv_data_reg0_lane_32, width: 8
  wire :dat_actv_data_reg0_lane_40, width: 8
  wire :dat_actv_data_reg0_lane_48, width: 8
  wire :dat_actv_data_reg0_lane_56, width: 8
  wire :dat_actv_data_reg1, width: 64
  wire :dat_actv_data_reg1_lane_0, width: 8
  wire :dat_actv_data_reg1_lane_8, width: 8
  wire :dat_actv_data_reg1_lane_16, width: 8
  wire :dat_actv_data_reg1_lane_24, width: 8
  wire :dat_actv_data_reg1_lane_32, width: 8
  wire :dat_actv_data_reg1_lane_40, width: 8
  wire :dat_actv_data_reg1_lane_48, width: 8
  wire :dat_actv_data_reg1_lane_56, width: 8
  wire :dat_actv_data_reg2, width: 64
  wire :dat_actv_data_reg2_lane_0, width: 8
  wire :dat_actv_data_reg2_lane_8, width: 8
  wire :dat_actv_data_reg2_lane_16, width: 8
  wire :dat_actv_data_reg2_lane_24, width: 8
  wire :dat_actv_data_reg2_lane_32, width: 8
  wire :dat_actv_data_reg2_lane_40, width: 8
  wire :dat_actv_data_reg2_lane_48, width: 8
  wire :dat_actv_data_reg2_lane_56, width: 8
  wire :dat_actv_data_reg3, width: 64
  wire :dat_actv_data_reg3_lane_0, width: 8
  wire :dat_actv_data_reg3_lane_8, width: 8
  wire :dat_actv_data_reg3_lane_16, width: 8
  wire :dat_actv_data_reg3_lane_24, width: 8
  wire :dat_actv_data_reg3_lane_32, width: 8
  wire :dat_actv_data_reg3_lane_40, width: 8
  wire :dat_actv_data_reg3_lane_48, width: 8
  wire :dat_actv_data_reg3_lane_56, width: 8
  wire :dat_pre_data_w, width: 64
  wire :dat_pre_mask_w, width: 8
  wire :dat_pre_nz_w, width: 8
  wire :dat_pre_stripe_end
  wire :dat_pre_stripe_st
  wire :wt_pre_data, width: 64
  wire :wt_pre_data_lane_0, width: 8
  wire :wt_pre_data_lane_8, width: 8
  wire :wt_pre_data_lane_16, width: 8
  wire :wt_pre_data_lane_24, width: 8
  wire :wt_pre_data_lane_32, width: 8
  wire :wt_pre_data_lane_40, width: 8
  wire :wt_pre_data_lane_48, width: 8
  wire :wt_pre_data_lane_56, width: 8
  wire :wt_pre_data_w, width: 64
  wire :wt_pre_mask, width: 8
  wire :wt_pre_mask_w, width: 8
  wire :wt_pre_nz_w, width: 8
  wire :wt_pre_nz, width: 8
  wire :wt_pre_sel, width: 4
  wire :wt0_sd_pvld_w
  wire :wt0_sd_nz, width: 8
  wire :wt0_sd_data, width: 64
  wire :wt0_sd_data_lane_0, width: 8
  wire :wt0_sd_data_lane_8, width: 8
  wire :wt0_sd_data_lane_16, width: 8
  wire :wt0_sd_data_lane_24, width: 8
  wire :wt0_sd_data_lane_32, width: 8
  wire :wt0_sd_data_lane_40, width: 8
  wire :wt0_sd_data_lane_48, width: 8
  wire :wt0_sd_data_lane_56, width: 8
  wire :wt1_sd_pvld_w
  wire :wt1_sd_nz, width: 8
  wire :wt1_sd_data, width: 64
  wire :wt1_sd_data_lane_0, width: 8
  wire :wt1_sd_data_lane_8, width: 8
  wire :wt1_sd_data_lane_16, width: 8
  wire :wt1_sd_data_lane_24, width: 8
  wire :wt1_sd_data_lane_32, width: 8
  wire :wt1_sd_data_lane_40, width: 8
  wire :wt1_sd_data_lane_48, width: 8
  wire :wt1_sd_data_lane_56, width: 8
  wire :wt2_sd_pvld_w
  wire :wt2_sd_nz, width: 8
  wire :wt2_sd_data, width: 64
  wire :wt2_sd_data_lane_0, width: 8
  wire :wt2_sd_data_lane_8, width: 8
  wire :wt2_sd_data_lane_16, width: 8
  wire :wt2_sd_data_lane_24, width: 8
  wire :wt2_sd_data_lane_32, width: 8
  wire :wt2_sd_data_lane_40, width: 8
  wire :wt2_sd_data_lane_48, width: 8
  wire :wt2_sd_data_lane_56, width: 8
  wire :wt3_sd_pvld_w
  wire :wt3_sd_nz, width: 8
  wire :wt3_sd_data, width: 64
  wire :wt3_sd_data_lane_0, width: 8
  wire :wt3_sd_data_lane_8, width: 8
  wire :wt3_sd_data_lane_16, width: 8
  wire :wt3_sd_data_lane_24, width: 8
  wire :wt3_sd_data_lane_32, width: 8
  wire :wt3_sd_data_lane_40, width: 8
  wire :wt3_sd_data_lane_48, width: 8
  wire :wt3_sd_data_lane_56, width: 8
  wire :dat_actv_stripe_end
  wire :wt0_actv_vld
  wire :wt0_actv_data_lane_0, width: 8
  wire :wt0_actv_data_lane_8, width: 8
  wire :wt0_actv_data_lane_16, width: 8
  wire :wt0_actv_data_lane_24, width: 8
  wire :wt0_actv_data_lane_32, width: 8
  wire :wt0_actv_data_lane_40, width: 8
  wire :wt0_actv_data_lane_48, width: 8
  wire :wt0_actv_data_lane_56, width: 8
  wire :wt0_actv_pvld_w
  wire :wt1_actv_vld
  wire :wt1_actv_data_lane_0, width: 8
  wire :wt1_actv_data_lane_8, width: 8
  wire :wt1_actv_data_lane_16, width: 8
  wire :wt1_actv_data_lane_24, width: 8
  wire :wt1_actv_data_lane_32, width: 8
  wire :wt1_actv_data_lane_40, width: 8
  wire :wt1_actv_data_lane_48, width: 8
  wire :wt1_actv_data_lane_56, width: 8
  wire :wt1_actv_pvld_w
  wire :wt2_actv_vld
  wire :wt2_actv_data_lane_0, width: 8
  wire :wt2_actv_data_lane_8, width: 8
  wire :wt2_actv_data_lane_16, width: 8
  wire :wt2_actv_data_lane_24, width: 8
  wire :wt2_actv_data_lane_32, width: 8
  wire :wt2_actv_data_lane_40, width: 8
  wire :wt2_actv_data_lane_48, width: 8
  wire :wt2_actv_data_lane_56, width: 8
  wire :wt2_actv_pvld_w
  wire :wt3_actv_vld
  wire :wt3_actv_data_lane_0, width: 8
  wire :wt3_actv_data_lane_8, width: 8
  wire :wt3_actv_data_lane_16, width: 8
  wire :wt3_actv_data_lane_24, width: 8
  wire :wt3_actv_data_lane_32, width: 8
  wire :wt3_actv_data_lane_40, width: 8
  wire :wt3_actv_data_lane_48, width: 8
  wire :wt3_actv_data_lane_56, width: 8
  wire :wt3_actv_pvld_w
  wire :dat_pre_pvld
  wire :dat_pre_nz, width: 8
  wire :dat_pre_data, width: 64
  wire :dat_pre_data_lane_0, width: 8
  wire :dat_pre_data_lane_8, width: 8
  wire :dat_pre_data_lane_16, width: 8
  wire :dat_pre_data_lane_24, width: 8
  wire :dat_pre_data_lane_32, width: 8
  wire :dat_pre_data_lane_40, width: 8
  wire :dat_pre_data_lane_48, width: 8
  wire :dat_pre_data_lane_56, width: 8
  wire :dat_actv_pvld_reg0, width: 8
  wire :dat_actv_nz_reg0, width: 8
  wire :dat_actv_pvld_reg1, width: 8
  wire :dat_actv_nz_reg1, width: 8
  wire :dat_actv_pvld_reg2, width: 8
  wire :dat_actv_nz_reg2, width: 8
  wire :dat_actv_pvld_reg3, width: 8
  wire :dat_actv_nz_reg3, width: 8

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_pre_nz: 0 } do
    wt_pre_nz <= case_expr(in_wt_pvld, {
      1 => wt_pre_mask_w,
      0 => wt_pre_nz
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_pre_sel: 0 } do
    wt_pre_sel <= (in_wt_sel & in_wt_pvld.replicate(4))
  end

  sequential clock: :nvdla_core_clk do
    wt_pre_data_lane_0 <= case_expr((in_wt_pvld & wt_pre_mask_w[0]), {
      1 => wt_pre_data_w[7..0],
      0 => wt_pre_data_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt_pre_data_lane_8 <= case_expr((in_wt_pvld & wt_pre_mask_w[1]), {
      1 => wt_pre_data_w[15..8],
      0 => wt_pre_data_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt_pre_data_lane_16 <= case_expr((in_wt_pvld & wt_pre_mask_w[2]), {
      1 => wt_pre_data_w[23..16],
      0 => wt_pre_data_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt_pre_data_lane_24 <= case_expr((in_wt_pvld & wt_pre_mask_w[3]), {
      1 => wt_pre_data_w[31..24],
      0 => wt_pre_data_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt_pre_data_lane_32 <= case_expr((in_wt_pvld & wt_pre_mask_w[4]), {
      1 => wt_pre_data_w[39..32],
      0 => wt_pre_data_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt_pre_data_lane_40 <= case_expr((in_wt_pvld & wt_pre_mask_w[5]), {
      1 => wt_pre_data_w[47..40],
      0 => wt_pre_data_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt_pre_data_lane_48 <= case_expr((in_wt_pvld & wt_pre_mask_w[6]), {
      1 => wt_pre_data_w[55..48],
      0 => wt_pre_data_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt_pre_data_lane_56 <= case_expr((in_wt_pvld & wt_pre_mask_w[7]), {
      1 => wt_pre_data_w[63..56],
      0 => wt_pre_data_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt0_sd_pvld: 0 } do
    wt0_sd_pvld <= wt0_sd_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt0_sd_nz: 0 } do
    wt0_sd_nz <= case_expr(wt_pre_sel[0], {
      1 => wt_pre_nz,
      0 => wt0_sd_nz
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_sd_data_lane_0 <= case_expr((wt_pre_sel[0] & wt_pre_nz[0]), {
      1 => wt_pre_data_lane_0,
      0 => wt0_sd_data_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_sd_data_lane_8 <= case_expr((wt_pre_sel[0] & wt_pre_nz[1]), {
      1 => wt_pre_data_lane_8,
      0 => wt0_sd_data_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_sd_data_lane_16 <= case_expr((wt_pre_sel[0] & wt_pre_nz[2]), {
      1 => wt_pre_data_lane_16,
      0 => wt0_sd_data_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_sd_data_lane_24 <= case_expr((wt_pre_sel[0] & wt_pre_nz[3]), {
      1 => wt_pre_data_lane_24,
      0 => wt0_sd_data_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_sd_data_lane_32 <= case_expr((wt_pre_sel[0] & wt_pre_nz[4]), {
      1 => wt_pre_data_lane_32,
      0 => wt0_sd_data_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_sd_data_lane_40 <= case_expr((wt_pre_sel[0] & wt_pre_nz[5]), {
      1 => wt_pre_data_lane_40,
      0 => wt0_sd_data_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_sd_data_lane_48 <= case_expr((wt_pre_sel[0] & wt_pre_nz[6]), {
      1 => wt_pre_data_lane_48,
      0 => wt0_sd_data_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_sd_data_lane_56 <= case_expr((wt_pre_sel[0] & wt_pre_nz[7]), {
      1 => wt_pre_data_lane_56,
      0 => wt0_sd_data_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt1_sd_pvld: 0 } do
    wt1_sd_pvld <= wt1_sd_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt1_sd_nz: 0 } do
    wt1_sd_nz <= case_expr(wt_pre_sel[1], {
      1 => wt_pre_nz,
      0 => wt1_sd_nz
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_sd_data_lane_0 <= case_expr((wt_pre_sel[1] & wt_pre_nz[0]), {
      1 => wt_pre_data_lane_0,
      0 => wt1_sd_data_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_sd_data_lane_8 <= case_expr((wt_pre_sel[1] & wt_pre_nz[1]), {
      1 => wt_pre_data_lane_8,
      0 => wt1_sd_data_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_sd_data_lane_16 <= case_expr((wt_pre_sel[1] & wt_pre_nz[2]), {
      1 => wt_pre_data_lane_16,
      0 => wt1_sd_data_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_sd_data_lane_24 <= case_expr((wt_pre_sel[1] & wt_pre_nz[3]), {
      1 => wt_pre_data_lane_24,
      0 => wt1_sd_data_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_sd_data_lane_32 <= case_expr((wt_pre_sel[1] & wt_pre_nz[4]), {
      1 => wt_pre_data_lane_32,
      0 => wt1_sd_data_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_sd_data_lane_40 <= case_expr((wt_pre_sel[1] & wt_pre_nz[5]), {
      1 => wt_pre_data_lane_40,
      0 => wt1_sd_data_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_sd_data_lane_48 <= case_expr((wt_pre_sel[1] & wt_pre_nz[6]), {
      1 => wt_pre_data_lane_48,
      0 => wt1_sd_data_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_sd_data_lane_56 <= case_expr((wt_pre_sel[1] & wt_pre_nz[7]), {
      1 => wt_pre_data_lane_56,
      0 => wt1_sd_data_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt2_sd_pvld: 0 } do
    wt2_sd_pvld <= wt2_sd_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt2_sd_nz: 0 } do
    wt2_sd_nz <= case_expr(wt_pre_sel[2], {
      1 => wt_pre_nz,
      0 => wt2_sd_nz
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_sd_data_lane_0 <= case_expr((wt_pre_sel[2] & wt_pre_nz[0]), {
      1 => wt_pre_data_lane_0,
      0 => wt2_sd_data_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_sd_data_lane_8 <= case_expr((wt_pre_sel[2] & wt_pre_nz[1]), {
      1 => wt_pre_data_lane_8,
      0 => wt2_sd_data_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_sd_data_lane_16 <= case_expr((wt_pre_sel[2] & wt_pre_nz[2]), {
      1 => wt_pre_data_lane_16,
      0 => wt2_sd_data_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_sd_data_lane_24 <= case_expr((wt_pre_sel[2] & wt_pre_nz[3]), {
      1 => wt_pre_data_lane_24,
      0 => wt2_sd_data_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_sd_data_lane_32 <= case_expr((wt_pre_sel[2] & wt_pre_nz[4]), {
      1 => wt_pre_data_lane_32,
      0 => wt2_sd_data_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_sd_data_lane_40 <= case_expr((wt_pre_sel[2] & wt_pre_nz[5]), {
      1 => wt_pre_data_lane_40,
      0 => wt2_sd_data_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_sd_data_lane_48 <= case_expr((wt_pre_sel[2] & wt_pre_nz[6]), {
      1 => wt_pre_data_lane_48,
      0 => wt2_sd_data_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_sd_data_lane_56 <= case_expr((wt_pre_sel[2] & wt_pre_nz[7]), {
      1 => wt_pre_data_lane_56,
      0 => wt2_sd_data_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt3_sd_pvld: 0 } do
    wt3_sd_pvld <= wt3_sd_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt3_sd_nz: 0 } do
    wt3_sd_nz <= case_expr(wt_pre_sel[3], {
      1 => wt_pre_nz,
      0 => wt3_sd_nz
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_sd_data_lane_0 <= case_expr((wt_pre_sel[3] & wt_pre_nz[0]), {
      1 => wt_pre_data_lane_0,
      0 => wt3_sd_data_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_sd_data_lane_8 <= case_expr((wt_pre_sel[3] & wt_pre_nz[1]), {
      1 => wt_pre_data_lane_8,
      0 => wt3_sd_data_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_sd_data_lane_16 <= case_expr((wt_pre_sel[3] & wt_pre_nz[2]), {
      1 => wt_pre_data_lane_16,
      0 => wt3_sd_data_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_sd_data_lane_24 <= case_expr((wt_pre_sel[3] & wt_pre_nz[3]), {
      1 => wt_pre_data_lane_24,
      0 => wt3_sd_data_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_sd_data_lane_32 <= case_expr((wt_pre_sel[3] & wt_pre_nz[4]), {
      1 => wt_pre_data_lane_32,
      0 => wt3_sd_data_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_sd_data_lane_40 <= case_expr((wt_pre_sel[3] & wt_pre_nz[5]), {
      1 => wt_pre_data_lane_40,
      0 => wt3_sd_data_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_sd_data_lane_48 <= case_expr((wt_pre_sel[3] & wt_pre_nz[6]), {
      1 => wt_pre_data_lane_48,
      0 => wt3_sd_data_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_sd_data_lane_56 <= case_expr((wt_pre_sel[3] & wt_pre_nz[7]), {
      1 => wt_pre_data_lane_56,
      0 => wt3_sd_data_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_actv_stripe_end: 0 } do
    dat_actv_stripe_end <= dat_pre_stripe_end
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt0_actv_vld: 0 } do
    wt0_actv_vld <= wt0_actv_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt0_actv_pvld: 0 } do
    wt0_actv_pvld <= wt0_actv_pvld_w.replicate(8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt0_actv_nz: 0 } do
    wt0_actv_nz <= case_expr((dat_pre_stripe_st & wt0_actv_pvld_w), {
      1 => wt0_sd_nz,
      0 => wt0_actv_nz
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_actv_data_lane_0 <= case_expr((dat_pre_stripe_st & wt0_actv_pvld_w), {
      1 => (wt0_sd_nz[0].replicate(8) & wt0_sd_data_lane_0),
      0 => wt0_actv_data_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_actv_data_lane_8 <= case_expr((dat_pre_stripe_st & wt0_actv_pvld_w), {
      1 => (wt0_sd_nz[1].replicate(8) & wt0_sd_data_lane_8),
      0 => wt0_actv_data_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_actv_data_lane_16 <= case_expr((dat_pre_stripe_st & wt0_actv_pvld_w), {
      1 => (wt0_sd_nz[2].replicate(8) & wt0_sd_data_lane_16),
      0 => wt0_actv_data_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_actv_data_lane_24 <= case_expr((dat_pre_stripe_st & wt0_actv_pvld_w), {
      1 => (wt0_sd_nz[3].replicate(8) & wt0_sd_data_lane_24),
      0 => wt0_actv_data_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_actv_data_lane_32 <= case_expr((dat_pre_stripe_st & wt0_actv_pvld_w), {
      1 => (wt0_sd_nz[4].replicate(8) & wt0_sd_data_lane_32),
      0 => wt0_actv_data_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_actv_data_lane_40 <= case_expr((dat_pre_stripe_st & wt0_actv_pvld_w), {
      1 => (wt0_sd_nz[5].replicate(8) & wt0_sd_data_lane_40),
      0 => wt0_actv_data_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_actv_data_lane_48 <= case_expr((dat_pre_stripe_st & wt0_actv_pvld_w), {
      1 => (wt0_sd_nz[6].replicate(8) & wt0_sd_data_lane_48),
      0 => wt0_actv_data_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt0_actv_data_lane_56 <= case_expr((dat_pre_stripe_st & wt0_actv_pvld_w), {
      1 => (wt0_sd_nz[7].replicate(8) & wt0_sd_data_lane_56),
      0 => wt0_actv_data_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt1_actv_vld: 0 } do
    wt1_actv_vld <= wt1_actv_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt1_actv_pvld: 0 } do
    wt1_actv_pvld <= wt1_actv_pvld_w.replicate(8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt1_actv_nz: 0 } do
    wt1_actv_nz <= case_expr((dat_pre_stripe_st & wt1_actv_pvld_w), {
      1 => wt1_sd_nz,
      0 => wt1_actv_nz
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_actv_data_lane_0 <= case_expr((dat_pre_stripe_st & wt1_actv_pvld_w), {
      1 => (wt1_sd_nz[0].replicate(8) & wt1_sd_data_lane_0),
      0 => wt1_actv_data_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_actv_data_lane_8 <= case_expr((dat_pre_stripe_st & wt1_actv_pvld_w), {
      1 => (wt1_sd_nz[1].replicate(8) & wt1_sd_data_lane_8),
      0 => wt1_actv_data_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_actv_data_lane_16 <= case_expr((dat_pre_stripe_st & wt1_actv_pvld_w), {
      1 => (wt1_sd_nz[2].replicate(8) & wt1_sd_data_lane_16),
      0 => wt1_actv_data_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_actv_data_lane_24 <= case_expr((dat_pre_stripe_st & wt1_actv_pvld_w), {
      1 => (wt1_sd_nz[3].replicate(8) & wt1_sd_data_lane_24),
      0 => wt1_actv_data_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_actv_data_lane_32 <= case_expr((dat_pre_stripe_st & wt1_actv_pvld_w), {
      1 => (wt1_sd_nz[4].replicate(8) & wt1_sd_data_lane_32),
      0 => wt1_actv_data_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_actv_data_lane_40 <= case_expr((dat_pre_stripe_st & wt1_actv_pvld_w), {
      1 => (wt1_sd_nz[5].replicate(8) & wt1_sd_data_lane_40),
      0 => wt1_actv_data_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_actv_data_lane_48 <= case_expr((dat_pre_stripe_st & wt1_actv_pvld_w), {
      1 => (wt1_sd_nz[6].replicate(8) & wt1_sd_data_lane_48),
      0 => wt1_actv_data_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt1_actv_data_lane_56 <= case_expr((dat_pre_stripe_st & wt1_actv_pvld_w), {
      1 => (wt1_sd_nz[7].replicate(8) & wt1_sd_data_lane_56),
      0 => wt1_actv_data_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt2_actv_vld: 0 } do
    wt2_actv_vld <= wt2_actv_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt2_actv_pvld: 0 } do
    wt2_actv_pvld <= wt2_actv_pvld_w.replicate(8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt2_actv_nz: 0 } do
    wt2_actv_nz <= case_expr((dat_pre_stripe_st & wt2_actv_pvld_w), {
      1 => wt2_sd_nz,
      0 => wt2_actv_nz
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_actv_data_lane_0 <= case_expr((dat_pre_stripe_st & wt2_actv_pvld_w), {
      1 => (wt2_sd_nz[0].replicate(8) & wt2_sd_data_lane_0),
      0 => wt2_actv_data_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_actv_data_lane_8 <= case_expr((dat_pre_stripe_st & wt2_actv_pvld_w), {
      1 => (wt2_sd_nz[1].replicate(8) & wt2_sd_data_lane_8),
      0 => wt2_actv_data_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_actv_data_lane_16 <= case_expr((dat_pre_stripe_st & wt2_actv_pvld_w), {
      1 => (wt2_sd_nz[2].replicate(8) & wt2_sd_data_lane_16),
      0 => wt2_actv_data_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_actv_data_lane_24 <= case_expr((dat_pre_stripe_st & wt2_actv_pvld_w), {
      1 => (wt2_sd_nz[3].replicate(8) & wt2_sd_data_lane_24),
      0 => wt2_actv_data_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_actv_data_lane_32 <= case_expr((dat_pre_stripe_st & wt2_actv_pvld_w), {
      1 => (wt2_sd_nz[4].replicate(8) & wt2_sd_data_lane_32),
      0 => wt2_actv_data_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_actv_data_lane_40 <= case_expr((dat_pre_stripe_st & wt2_actv_pvld_w), {
      1 => (wt2_sd_nz[5].replicate(8) & wt2_sd_data_lane_40),
      0 => wt2_actv_data_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_actv_data_lane_48 <= case_expr((dat_pre_stripe_st & wt2_actv_pvld_w), {
      1 => (wt2_sd_nz[6].replicate(8) & wt2_sd_data_lane_48),
      0 => wt2_actv_data_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt2_actv_data_lane_56 <= case_expr((dat_pre_stripe_st & wt2_actv_pvld_w), {
      1 => (wt2_sd_nz[7].replicate(8) & wt2_sd_data_lane_56),
      0 => wt2_actv_data_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt3_actv_vld: 0 } do
    wt3_actv_vld <= wt3_actv_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt3_actv_pvld: 0 } do
    wt3_actv_pvld <= wt3_actv_pvld_w.replicate(8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt3_actv_nz: 0 } do
    wt3_actv_nz <= case_expr((dat_pre_stripe_st & wt3_actv_pvld_w), {
      1 => wt3_sd_nz,
      0 => wt3_actv_nz
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_actv_data_lane_0 <= case_expr((dat_pre_stripe_st & wt3_actv_pvld_w), {
      1 => (wt3_sd_nz[0].replicate(8) & wt3_sd_data_lane_0),
      0 => wt3_actv_data_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_actv_data_lane_8 <= case_expr((dat_pre_stripe_st & wt3_actv_pvld_w), {
      1 => (wt3_sd_nz[1].replicate(8) & wt3_sd_data_lane_8),
      0 => wt3_actv_data_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_actv_data_lane_16 <= case_expr((dat_pre_stripe_st & wt3_actv_pvld_w), {
      1 => (wt3_sd_nz[2].replicate(8) & wt3_sd_data_lane_16),
      0 => wt3_actv_data_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_actv_data_lane_24 <= case_expr((dat_pre_stripe_st & wt3_actv_pvld_w), {
      1 => (wt3_sd_nz[3].replicate(8) & wt3_sd_data_lane_24),
      0 => wt3_actv_data_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_actv_data_lane_32 <= case_expr((dat_pre_stripe_st & wt3_actv_pvld_w), {
      1 => (wt3_sd_nz[4].replicate(8) & wt3_sd_data_lane_32),
      0 => wt3_actv_data_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_actv_data_lane_40 <= case_expr((dat_pre_stripe_st & wt3_actv_pvld_w), {
      1 => (wt3_sd_nz[5].replicate(8) & wt3_sd_data_lane_40),
      0 => wt3_actv_data_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_actv_data_lane_48 <= case_expr((dat_pre_stripe_st & wt3_actv_pvld_w), {
      1 => (wt3_sd_nz[6].replicate(8) & wt3_sd_data_lane_48),
      0 => wt3_actv_data_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    wt3_actv_data_lane_56 <= case_expr((dat_pre_stripe_st & wt3_actv_pvld_w), {
      1 => (wt3_sd_nz[7].replicate(8) & wt3_sd_data_lane_56),
      0 => wt3_actv_data_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pre_pvld: 0 } do
    dat_pre_pvld <= in_dat_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pre_nz: 0 } do
    dat_pre_nz <= case_expr(in_dat_pvld, {
      1 => dat_pre_mask_w,
      0 => dat_pre_nz
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_pre_data_lane_0 <= case_expr((in_dat_pvld & dat_pre_mask_w[0]), {
      1 => dat_pre_data_w[7..0],
      0 => dat_pre_data_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_pre_data_lane_8 <= case_expr((in_dat_pvld & dat_pre_mask_w[1]), {
      1 => dat_pre_data_w[15..8],
      0 => dat_pre_data_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_pre_data_lane_16 <= case_expr((in_dat_pvld & dat_pre_mask_w[2]), {
      1 => dat_pre_data_w[23..16],
      0 => dat_pre_data_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_pre_data_lane_24 <= case_expr((in_dat_pvld & dat_pre_mask_w[3]), {
      1 => dat_pre_data_w[31..24],
      0 => dat_pre_data_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_pre_data_lane_32 <= case_expr((in_dat_pvld & dat_pre_mask_w[4]), {
      1 => dat_pre_data_w[39..32],
      0 => dat_pre_data_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_pre_data_lane_40 <= case_expr((in_dat_pvld & dat_pre_mask_w[5]), {
      1 => dat_pre_data_w[47..40],
      0 => dat_pre_data_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_pre_data_lane_48 <= case_expr((in_dat_pvld & dat_pre_mask_w[6]), {
      1 => dat_pre_data_w[55..48],
      0 => dat_pre_data_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_pre_data_lane_56 <= case_expr((in_dat_pvld & dat_pre_mask_w[7]), {
      1 => dat_pre_data_w[63..56],
      0 => dat_pre_data_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pre_stripe_st: 0 } do
    dat_pre_stripe_st <= (in_dat_stripe_st & in_dat_pvld)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pre_stripe_end: 0 } do
    dat_pre_stripe_end <= (in_dat_stripe_end & in_dat_pvld)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_actv_pvld_reg0: 0 } do
    dat_actv_pvld_reg0 <= dat_pre_pvld.replicate(8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_actv_nz_reg0: 0 } do
    dat_actv_nz_reg0 <= case_expr(dat_pre_pvld, {
      1 => dat_pre_nz,
      0 => dat_actv_nz_reg0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg0_lane_0 <= case_expr((dat_pre_pvld & dat_pre_nz[0]), {
      1 => dat_pre_data_lane_0,
      0 => dat_actv_data_reg0_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg0_lane_8 <= case_expr((dat_pre_pvld & dat_pre_nz[1]), {
      1 => dat_pre_data_lane_8,
      0 => dat_actv_data_reg0_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg0_lane_16 <= case_expr((dat_pre_pvld & dat_pre_nz[2]), {
      1 => dat_pre_data_lane_16,
      0 => dat_actv_data_reg0_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg0_lane_24 <= case_expr((dat_pre_pvld & dat_pre_nz[3]), {
      1 => dat_pre_data_lane_24,
      0 => dat_actv_data_reg0_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg0_lane_32 <= case_expr((dat_pre_pvld & dat_pre_nz[4]), {
      1 => dat_pre_data_lane_32,
      0 => dat_actv_data_reg0_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg0_lane_40 <= case_expr((dat_pre_pvld & dat_pre_nz[5]), {
      1 => dat_pre_data_lane_40,
      0 => dat_actv_data_reg0_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg0_lane_48 <= case_expr((dat_pre_pvld & dat_pre_nz[6]), {
      1 => dat_pre_data_lane_48,
      0 => dat_actv_data_reg0_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg0_lane_56 <= case_expr((dat_pre_pvld & dat_pre_nz[7]), {
      1 => dat_pre_data_lane_56,
      0 => dat_actv_data_reg0_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_actv_pvld_reg1: 0 } do
    dat_actv_pvld_reg1 <= dat_pre_pvld.replicate(8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_actv_nz_reg1: 0 } do
    dat_actv_nz_reg1 <= case_expr(dat_pre_pvld, {
      1 => dat_pre_nz,
      0 => dat_actv_nz_reg1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg1_lane_0 <= case_expr((dat_pre_pvld & dat_pre_nz[0]), {
      1 => dat_pre_data_lane_0,
      0 => dat_actv_data_reg1_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg1_lane_8 <= case_expr((dat_pre_pvld & dat_pre_nz[1]), {
      1 => dat_pre_data_lane_8,
      0 => dat_actv_data_reg1_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg1_lane_16 <= case_expr((dat_pre_pvld & dat_pre_nz[2]), {
      1 => dat_pre_data_lane_16,
      0 => dat_actv_data_reg1_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg1_lane_24 <= case_expr((dat_pre_pvld & dat_pre_nz[3]), {
      1 => dat_pre_data_lane_24,
      0 => dat_actv_data_reg1_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg1_lane_32 <= case_expr((dat_pre_pvld & dat_pre_nz[4]), {
      1 => dat_pre_data_lane_32,
      0 => dat_actv_data_reg1_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg1_lane_40 <= case_expr((dat_pre_pvld & dat_pre_nz[5]), {
      1 => dat_pre_data_lane_40,
      0 => dat_actv_data_reg1_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg1_lane_48 <= case_expr((dat_pre_pvld & dat_pre_nz[6]), {
      1 => dat_pre_data_lane_48,
      0 => dat_actv_data_reg1_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg1_lane_56 <= case_expr((dat_pre_pvld & dat_pre_nz[7]), {
      1 => dat_pre_data_lane_56,
      0 => dat_actv_data_reg1_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_actv_pvld_reg2: 0 } do
    dat_actv_pvld_reg2 <= dat_pre_pvld.replicate(8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_actv_nz_reg2: 0 } do
    dat_actv_nz_reg2 <= case_expr(dat_pre_pvld, {
      1 => dat_pre_nz,
      0 => dat_actv_nz_reg2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg2_lane_0 <= case_expr((dat_pre_pvld & dat_pre_nz[0]), {
      1 => dat_pre_data_lane_0,
      0 => dat_actv_data_reg2_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg2_lane_8 <= case_expr((dat_pre_pvld & dat_pre_nz[1]), {
      1 => dat_pre_data_lane_8,
      0 => dat_actv_data_reg2_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg2_lane_16 <= case_expr((dat_pre_pvld & dat_pre_nz[2]), {
      1 => dat_pre_data_lane_16,
      0 => dat_actv_data_reg2_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg2_lane_24 <= case_expr((dat_pre_pvld & dat_pre_nz[3]), {
      1 => dat_pre_data_lane_24,
      0 => dat_actv_data_reg2_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg2_lane_32 <= case_expr((dat_pre_pvld & dat_pre_nz[4]), {
      1 => dat_pre_data_lane_32,
      0 => dat_actv_data_reg2_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg2_lane_40 <= case_expr((dat_pre_pvld & dat_pre_nz[5]), {
      1 => dat_pre_data_lane_40,
      0 => dat_actv_data_reg2_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg2_lane_48 <= case_expr((dat_pre_pvld & dat_pre_nz[6]), {
      1 => dat_pre_data_lane_48,
      0 => dat_actv_data_reg2_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg2_lane_56 <= case_expr((dat_pre_pvld & dat_pre_nz[7]), {
      1 => dat_pre_data_lane_56,
      0 => dat_actv_data_reg2_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_actv_pvld_reg3: 0 } do
    dat_actv_pvld_reg3 <= dat_pre_pvld.replicate(8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_actv_nz_reg3: 0 } do
    dat_actv_nz_reg3 <= case_expr(dat_pre_pvld, {
      1 => dat_pre_nz,
      0 => dat_actv_nz_reg3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg3_lane_0 <= case_expr((dat_pre_pvld & dat_pre_nz[0]), {
      1 => dat_pre_data_lane_0,
      0 => dat_actv_data_reg3_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg3_lane_8 <= case_expr((dat_pre_pvld & dat_pre_nz[1]), {
      1 => dat_pre_data_lane_8,
      0 => dat_actv_data_reg3_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg3_lane_16 <= case_expr((dat_pre_pvld & dat_pre_nz[2]), {
      1 => dat_pre_data_lane_16,
      0 => dat_actv_data_reg3_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg3_lane_24 <= case_expr((dat_pre_pvld & dat_pre_nz[3]), {
      1 => dat_pre_data_lane_24,
      0 => dat_actv_data_reg3_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg3_lane_32 <= case_expr((dat_pre_pvld & dat_pre_nz[4]), {
      1 => dat_pre_data_lane_32,
      0 => dat_actv_data_reg3_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg3_lane_40 <= case_expr((dat_pre_pvld & dat_pre_nz[5]), {
      1 => dat_pre_data_lane_40,
      0 => dat_actv_data_reg3_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg3_lane_48 <= case_expr((dat_pre_pvld & dat_pre_nz[6]), {
      1 => dat_pre_data_lane_48,
      0 => dat_actv_data_reg3_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_actv_data_reg3_lane_56 <= case_expr((dat_pre_pvld & dat_pre_nz[7]), {
      1 => dat_pre_data_lane_56,
      0 => dat_actv_data_reg3_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  behavior do
    wt0_sd_mask <= lit(0, width: 8)
    dat0_pre_mask <= lit(0, width: 8)
    wt1_sd_mask <= lit(0, width: 8)
    dat1_pre_mask <= lit(0, width: 8)
    wt2_sd_mask <= lit(0, width: 8)
    dat2_pre_mask <= lit(0, width: 8)
    wt3_sd_mask <= lit(0, width: 8)
    dat3_pre_mask <= lit(0, width: 8)
    wt_pre_data_w <= cat(
      in_wt_data7, in_wt_data6, in_wt_data5, in_wt_data4, in_wt_data3, in_wt_data2, in_wt_data1,
      in_wt_data0
    )
    wt_pre_mask_w <= cat(
      in_wt_mask[7], in_wt_mask[6], in_wt_mask[5], in_wt_mask[4], in_wt_mask[3], in_wt_mask[2],
      in_wt_mask[1], in_wt_mask[0]
    )
    wt0_sd_pvld_w <= mux(wt_pre_sel[0], lit(1, width: 1), mux(dat_pre_stripe_st, lit(0, width: 1), wt0_sd_pvld))
    wt1_sd_pvld_w <= mux(wt_pre_sel[1], lit(1, width: 1), mux(dat_pre_stripe_st, lit(0, width: 1), wt1_sd_pvld))
    wt2_sd_pvld_w <= mux(wt_pre_sel[2], lit(1, width: 1), mux(dat_pre_stripe_st, lit(0, width: 1), wt2_sd_pvld))
    wt3_sd_pvld_w <= mux(wt_pre_sel[3], lit(1, width: 1), mux(dat_pre_stripe_st, lit(0, width: 1), wt3_sd_pvld))
    wt0_actv_pvld_w <= mux(dat_pre_stripe_st, wt0_sd_pvld, mux(dat_actv_stripe_end, lit(0, width: 1), wt0_actv_vld))
    wt1_actv_pvld_w <= mux(dat_pre_stripe_st, wt1_sd_pvld, mux(dat_actv_stripe_end, lit(0, width: 1), wt1_actv_vld))
    wt2_actv_pvld_w <= mux(dat_pre_stripe_st, wt2_sd_pvld, mux(dat_actv_stripe_end, lit(0, width: 1), wt2_actv_vld))
    wt3_actv_pvld_w <= mux(dat_pre_stripe_st, wt3_sd_pvld, mux(dat_actv_stripe_end, lit(0, width: 1), wt3_actv_vld))
    dat_pre_data_w <= cat(
      in_dat_data7, in_dat_data6, in_dat_data5, in_dat_data4, in_dat_data3, in_dat_data2,
      in_dat_data1, in_dat_data0
    )
    dat_pre_mask_w <= cat(
      in_dat_mask[7], in_dat_mask[6], in_dat_mask[5], in_dat_mask[4], in_dat_mask[3], in_dat_mask[2],
      in_dat_mask[1], in_dat_mask[0]
    )
    dat0_pre_pvld <= dat_pre_pvld
    dat0_pre_stripe_st <= dat_pre_stripe_st
    dat0_pre_stripe_end <= dat_pre_stripe_end
    dat1_pre_pvld <= dat_pre_pvld
    dat1_pre_stripe_st <= dat_pre_stripe_st
    dat1_pre_stripe_end <= dat_pre_stripe_end
    dat2_pre_pvld <= dat_pre_pvld
    dat2_pre_stripe_st <= dat_pre_stripe_st
    dat2_pre_stripe_end <= dat_pre_stripe_end
    dat3_pre_pvld <= dat_pre_pvld
    dat3_pre_stripe_st <= dat_pre_stripe_st
    dat3_pre_stripe_end <= dat_pre_stripe_end
    dat0_actv_pvld <= dat_actv_pvld_reg0
    dat0_actv_data <= dat_actv_data_reg0
    dat0_actv_nz <= dat_actv_nz_reg0
    dat1_actv_pvld <= dat_actv_pvld_reg1
    dat1_actv_data <= dat_actv_data_reg1
    dat1_actv_nz <= dat_actv_nz_reg1
    dat2_actv_pvld <= dat_actv_pvld_reg2
    dat2_actv_data <= dat_actv_data_reg2
    dat2_actv_nz <= dat_actv_nz_reg2
    dat3_actv_pvld <= dat_actv_pvld_reg3
    dat3_actv_data <= dat_actv_data_reg3
    dat3_actv_nz <= dat_actv_nz_reg3
    dat_actv_data_reg0 <= cat(
      dat_actv_data_reg0_lane_56, dat_actv_data_reg0_lane_48, dat_actv_data_reg0_lane_40,
      dat_actv_data_reg0_lane_32, dat_actv_data_reg0_lane_24, dat_actv_data_reg0_lane_16,
      dat_actv_data_reg0_lane_8, dat_actv_data_reg0_lane_0
    )
    dat_actv_data_reg1 <= cat(
      dat_actv_data_reg1_lane_56, dat_actv_data_reg1_lane_48, dat_actv_data_reg1_lane_40,
      dat_actv_data_reg1_lane_32, dat_actv_data_reg1_lane_24, dat_actv_data_reg1_lane_16,
      dat_actv_data_reg1_lane_8, dat_actv_data_reg1_lane_0
    )
    dat_actv_data_reg2 <= cat(
      dat_actv_data_reg2_lane_56, dat_actv_data_reg2_lane_48, dat_actv_data_reg2_lane_40,
      dat_actv_data_reg2_lane_32, dat_actv_data_reg2_lane_24, dat_actv_data_reg2_lane_16,
      dat_actv_data_reg2_lane_8, dat_actv_data_reg2_lane_0
    )
    dat_actv_data_reg3 <= cat(
      dat_actv_data_reg3_lane_56, dat_actv_data_reg3_lane_48, dat_actv_data_reg3_lane_40,
      dat_actv_data_reg3_lane_32, dat_actv_data_reg3_lane_24, dat_actv_data_reg3_lane_16,
      dat_actv_data_reg3_lane_8, dat_actv_data_reg3_lane_0
    )
    wt_pre_data <= cat(
      wt_pre_data_lane_56, wt_pre_data_lane_48, wt_pre_data_lane_40, wt_pre_data_lane_32,
      wt_pre_data_lane_24, wt_pre_data_lane_16, wt_pre_data_lane_8, wt_pre_data_lane_0
    )
    wt0_sd_data <= cat(
      wt0_sd_data_lane_56, wt0_sd_data_lane_48, wt0_sd_data_lane_40, wt0_sd_data_lane_32,
      wt0_sd_data_lane_24, wt0_sd_data_lane_16, wt0_sd_data_lane_8, wt0_sd_data_lane_0
    )
    wt1_sd_data <= cat(
      wt1_sd_data_lane_56, wt1_sd_data_lane_48, wt1_sd_data_lane_40, wt1_sd_data_lane_32,
      wt1_sd_data_lane_24, wt1_sd_data_lane_16, wt1_sd_data_lane_8, wt1_sd_data_lane_0
    )
    wt2_sd_data <= cat(
      wt2_sd_data_lane_56, wt2_sd_data_lane_48, wt2_sd_data_lane_40, wt2_sd_data_lane_32,
      wt2_sd_data_lane_24, wt2_sd_data_lane_16, wt2_sd_data_lane_8, wt2_sd_data_lane_0
    )
    wt3_sd_data <= cat(
      wt3_sd_data_lane_56, wt3_sd_data_lane_48, wt3_sd_data_lane_40, wt3_sd_data_lane_32,
      wt3_sd_data_lane_24, wt3_sd_data_lane_16, wt3_sd_data_lane_8, wt3_sd_data_lane_0
    )
    wt0_actv_data <= cat(
      wt0_actv_data_lane_56, wt0_actv_data_lane_48, wt0_actv_data_lane_40, wt0_actv_data_lane_32,
      wt0_actv_data_lane_24, wt0_actv_data_lane_16, wt0_actv_data_lane_8, wt0_actv_data_lane_0
    )
    wt1_actv_data <= cat(
      wt1_actv_data_lane_56, wt1_actv_data_lane_48, wt1_actv_data_lane_40, wt1_actv_data_lane_32,
      wt1_actv_data_lane_24, wt1_actv_data_lane_16, wt1_actv_data_lane_8, wt1_actv_data_lane_0
    )
    wt2_actv_data <= cat(
      wt2_actv_data_lane_56, wt2_actv_data_lane_48, wt2_actv_data_lane_40, wt2_actv_data_lane_32,
      wt2_actv_data_lane_24, wt2_actv_data_lane_16, wt2_actv_data_lane_8, wt2_actv_data_lane_0
    )
    wt3_actv_data <= cat(
      wt3_actv_data_lane_56, wt3_actv_data_lane_48, wt3_actv_data_lane_40, wt3_actv_data_lane_32,
      wt3_actv_data_lane_24, wt3_actv_data_lane_16, wt3_actv_data_lane_8, wt3_actv_data_lane_0
    )
    dat_pre_data <= cat(
      dat_pre_data_lane_56, dat_pre_data_lane_48, dat_pre_data_lane_40, dat_pre_data_lane_32,
      dat_pre_data_lane_24, dat_pre_data_lane_16, dat_pre_data_lane_8, dat_pre_data_lane_0
    )
  end
end
