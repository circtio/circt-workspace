# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# // ================================================================
# // NVDLA Open Source Project
# //
# // Copyright(c) 2016 - 2017 NVIDIA Corporation. Licensed under the
# // NVDLA Open Hardware License; Check "LICENSE" which comes with
# // this distribution for more information.
# // ================================================================
# // File Name: NV_NVDLA_CMAC_CORE_mac.v
# // ================================================================
# // NVDLA Open Source Project
# //
# // Copyright(c) 2016 - 2017 NVIDIA Corporation.  Licensed under the
# // NVDLA Open Hardware License; Check "LICENSE" which comes with
# // this distribution for more information.
# // ================================================================
# // File Name: NV_NVDLA_CMAC.h

# NV_NVDLA_CMAC_CORE_mac.v:18 (fixed configuration)
class NvNvdlaCmacCoreMac < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CMAC_CORE_mac"
  end

  input :nvdla_core_clk
  input :nvdla_wg_clk
  input :nvdla_core_rstn
  input :cfg_is_wg
  input :cfg_reg_en
  input :dat_actv_data, width: 64
  input :dat_actv_nz, width: 8
  input :dat_actv_pvld, width: 8
  input :wt_actv_data, width: 64
  input :wt_actv_nz, width: 8
  input :wt_actv_pvld, width: 8
  output :mac_out_data, width: 19
  output :mac_out_pvld

  wire :wt_actv_data0, width: 8
  wire :dat_actv_data0, width: 8
  wire :wt_actv_nz0
  wire :dat_actv_nz0
  wire :wt_actv_data1, width: 8
  wire :dat_actv_data1, width: 8
  wire :wt_actv_nz1
  wire :dat_actv_nz1
  wire :wt_actv_data2, width: 8
  wire :dat_actv_data2, width: 8
  wire :wt_actv_nz2
  wire :dat_actv_nz2
  wire :wt_actv_data3, width: 8
  wire :dat_actv_data3, width: 8
  wire :wt_actv_nz3
  wire :dat_actv_nz3
  wire :wt_actv_data4, width: 8
  wire :dat_actv_data4, width: 8
  wire :wt_actv_nz4
  wire :dat_actv_nz4
  wire :wt_actv_data5, width: 8
  wire :dat_actv_data5, width: 8
  wire :wt_actv_nz5
  wire :dat_actv_nz5
  wire :wt_actv_data6, width: 8
  wire :dat_actv_data6, width: 8
  wire :wt_actv_nz6
  wire :dat_actv_nz6
  wire :wt_actv_data7, width: 8
  wire :dat_actv_data7, width: 8
  wire :wt_actv_nz7
  wire :dat_actv_nz7
  wire :sum_out, width: 19
  wire :op_out_pvld, width: 8
  wire :mout_0, width: 18
  wire :mout_1, width: 18
  wire :mout_2, width: 18
  wire :mout_3, width: 18
  wire :mout_4, width: 18
  wire :mout_5, width: 18
  wire :mout_6, width: 18
  wire :mout_7, width: 18
  wire :pp_pvld_d0
  wire :sum_out_d0, width: 19
  wire :sum_out_d0_d1, width: 19
  wire :pp_pvld_d0_d1
  wire :sum_out_d0_d2, width: 19
  wire :pp_pvld_d0_d2
  wire :sum_out_d0_d3, width: 19
  wire :pp_pvld_d0_d3
  wire :sum_out_dd, width: 19
  wire :pp_pvld_dd
  wire :op_out_pvld_0_0
  wire :op_out_pvld_1_1
  wire :op_out_pvld_2_2
  wire :op_out_pvld_3_3
  wire :op_out_pvld_4_4
  wire :op_out_pvld_5_5
  wire :op_out_pvld_6_6
  wire :op_out_pvld_7_7

  sequential clock: :nvdla_core_clk do
    sum_out_d0_d1 <= mux(pp_pvld_d0, sum_out_d0, sum_out_d0_d1)
  end

  sequential clock: :nvdla_core_clk do
    pp_pvld_d0_d1 <= pp_pvld_d0
  end

  sequential clock: :nvdla_core_clk do
    sum_out_d0_d2 <= mux(pp_pvld_d0_d1, sum_out_d0_d1, sum_out_d0_d2)
  end

  sequential clock: :nvdla_core_clk do
    pp_pvld_d0_d2 <= pp_pvld_d0_d1
  end

  sequential clock: :nvdla_core_clk do
    sum_out_d0_d3 <= mux(pp_pvld_d0_d2, sum_out_d0_d2, sum_out_d0_d3)
  end

  sequential clock: :nvdla_core_clk do
    pp_pvld_d0_d3 <= pp_pvld_d0_d2
  end

  behavior do
    wt_actv_data0 <= wt_actv_data[7..0]
    dat_actv_data0 <= dat_actv_data[7..0]
    wt_actv_nz0 <= wt_actv_nz[0]
    dat_actv_nz0 <= dat_actv_nz[0]
    wt_actv_data1 <= wt_actv_data[15..8]
    dat_actv_data1 <= dat_actv_data[15..8]
    wt_actv_nz1 <= wt_actv_nz[1]
    dat_actv_nz1 <= dat_actv_nz[1]
    wt_actv_data2 <= wt_actv_data[23..16]
    dat_actv_data2 <= dat_actv_data[23..16]
    wt_actv_nz2 <= wt_actv_nz[2]
    dat_actv_nz2 <= dat_actv_nz[2]
    wt_actv_data3 <= wt_actv_data[31..24]
    dat_actv_data3 <= dat_actv_data[31..24]
    wt_actv_nz3 <= wt_actv_nz[3]
    dat_actv_nz3 <= dat_actv_nz[3]
    wt_actv_data4 <= wt_actv_data[39..32]
    dat_actv_data4 <= dat_actv_data[39..32]
    wt_actv_nz4 <= wt_actv_nz[4]
    dat_actv_nz4 <= dat_actv_nz[4]
    wt_actv_data5 <= wt_actv_data[47..40]
    dat_actv_data5 <= dat_actv_data[47..40]
    wt_actv_nz5 <= wt_actv_nz[5]
    dat_actv_nz5 <= dat_actv_nz[5]
    wt_actv_data6 <= wt_actv_data[55..48]
    dat_actv_data6 <= dat_actv_data[55..48]
    wt_actv_nz6 <= wt_actv_nz[6]
    dat_actv_nz6 <= dat_actv_nz[6]
    wt_actv_data7 <= wt_actv_data[63..56]
    dat_actv_data7 <= dat_actv_data[63..56]
    wt_actv_nz7 <= wt_actv_nz[7]
    dat_actv_nz7 <= dat_actv_nz[7]
    mout_0 <= ((wt_actv_data0.resize(18, signed: true) * dat_actv_data0.resize(18, signed: true)).resize(18) & op_out_pvld_0_0.replicate(18))
    mout_1 <= ((wt_actv_data1.resize(18, signed: true) * dat_actv_data1.resize(18, signed: true)).resize(18) & op_out_pvld_1_1.replicate(18))
    mout_2 <= ((wt_actv_data2.resize(18, signed: true) * dat_actv_data2.resize(18, signed: true)).resize(18) & op_out_pvld_2_2.replicate(18))
    mout_3 <= ((wt_actv_data3.resize(18, signed: true) * dat_actv_data3.resize(18, signed: true)).resize(18) & op_out_pvld_3_3.replicate(18))
    mout_4 <= ((wt_actv_data4.resize(18, signed: true) * dat_actv_data4.resize(18, signed: true)).resize(18) & op_out_pvld_4_4.replicate(18))
    mout_5 <= ((wt_actv_data5.resize(18, signed: true) * dat_actv_data5.resize(18, signed: true)).resize(18) & op_out_pvld_5_5.replicate(18))
    mout_6 <= ((wt_actv_data6.resize(18, signed: true) * dat_actv_data6.resize(18, signed: true)).resize(18) & op_out_pvld_6_6.replicate(18))
    mout_7 <= ((wt_actv_data7.resize(18, signed: true) * dat_actv_data7.resize(18, signed: true)).resize(18) & op_out_pvld_7_7.replicate(18))
    _sum_out_1 = ((mout_0.resize(19, signed: true) + mout_1.resize(19, signed: true)).resize(19) + mout_2.resize(19, signed: true)).resize(19)
    _sum_out_2 = ((_sum_out_1 + mout_3.resize(19, signed: true)).resize(19) + mout_4.resize(19, signed: true)).resize(19)
    _sum_out_3 = ((_sum_out_2 + mout_5.resize(19, signed: true)).resize(19) + mout_6.resize(19, signed: true)).resize(19)
    sum_out <= (_sum_out_3 + mout_7.resize(19, signed: true)).resize(19)
    pp_pvld_d0 <= (dat_actv_pvld[0] & wt_actv_pvld[0])
    sum_out_d0 <= sum_out
    sum_out_dd <= sum_out_d0_d3
    pp_pvld_dd <= pp_pvld_d0_d3
    mac_out_pvld <= pp_pvld_dd
    mac_out_data <= sum_out_dd
    op_out_pvld_0_0 <= (((wt_actv_pvld[0] & dat_actv_pvld[0]) & wt_actv_nz0) & dat_actv_nz0)
    op_out_pvld_1_1 <= (((wt_actv_pvld[1] & dat_actv_pvld[1]) & wt_actv_nz1) & dat_actv_nz1)
    op_out_pvld_2_2 <= (((wt_actv_pvld[2] & dat_actv_pvld[2]) & wt_actv_nz2) & dat_actv_nz2)
    op_out_pvld_3_3 <= (((wt_actv_pvld[3] & dat_actv_pvld[3]) & wt_actv_nz3) & dat_actv_nz3)
    op_out_pvld_4_4 <= (((wt_actv_pvld[4] & dat_actv_pvld[4]) & wt_actv_nz4) & dat_actv_nz4)
    op_out_pvld_5_5 <= (((wt_actv_pvld[5] & dat_actv_pvld[5]) & wt_actv_nz5) & dat_actv_nz5)
    op_out_pvld_6_6 <= (((wt_actv_pvld[6] & dat_actv_pvld[6]) & wt_actv_nz6) & dat_actv_nz6)
    op_out_pvld_7_7 <= (((wt_actv_pvld[7] & dat_actv_pvld[7]) & wt_actv_nz7) & dat_actv_nz7)
    op_out_pvld <= cat(
      op_out_pvld_7_7, op_out_pvld_6_6, op_out_pvld_5_5, op_out_pvld_4_4, op_out_pvld_3_3,
      op_out_pvld_2_2, op_out_pvld_1_1, op_out_pvld_0_0
    )
  end
end
