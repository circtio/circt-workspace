# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cacc/NV_NVDLA_CACC_assembly_ctrl.v:2 (fixed configuration)
class NvNvdlaCaccAssemblyCtrl < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CACC_assembly_ctrl"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dp2reg_done
  input :mac_a2accu_pd, width: 9
  input :mac_a2accu_pvld
  input :mac_b2accu_pd, width: 9
  input :mac_b2accu_pvld
  input :reg2dp_clip_truncate, width: 5
  input :reg2dp_conv_mode
  input :reg2dp_op_en
  input :reg2dp_proc_precision, width: 2
  output :abuf_rd_addr, width: 4
  output :abuf_rd_en
  output :accu_ctrl_pd, width: 13
  output :accu_ctrl_ram_valid
  output :accu_ctrl_valid
  output :cfg_in_en_mask
  output :cfg_is_wg
  output :cfg_truncate, width: 5
  output :slcg_cell_en
  output :wait_for_op_en

  wire :accu_valid
  wire :accu_pd, width: 9
  wire :accu_stripe_st
  wire :accu_stripe_end
  wire :accu_channel_end
  wire :accu_layer_end
  wire :is_int8
  wire :is_winograd
  wire :slcg_cell_en_w
  wire :slcg_cell_en_d1
  wire :slcg_cell_en_d2
  wire :slcg_cell_en_d3
  wire :wait_for_op_en_w
  wire :cfg_winograd
  wire :accu_cnt, width: 4
  wire :accu_cnt_w, width: 4
  wire :accu_cnt_inc, width: 4
  wire :mon_accu_cnt_inc
  wire :accu_channel_st
  wire :layer_st
  wire :accu_addr, width: 4
  wire :accu_channel_st_w
  wire :accu_rd_en
  wire :cfg_in_en_mask_w
  wire :accu_ram_valid
  wire :accu_ctrl_valid_d0
  wire :accu_ram_valid_d0
  wire :accu_addr_d0, width: 4
  wire :accu_stripe_end_d0
  wire :accu_channel_end_d0
  wire :accu_layer_end_d0
  wire :accu_ctrl_addr, width: 4
  wire :accu_ctrl_stripe_end
  wire :accu_ctrl_channel_end
  wire :accu_ctrl_layer_end
  wire :accu_ctrl_dlv_elem_mask
  wire :accu_ctrl_pd_5_0, width: 6

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_valid: 0 } do
    accu_valid <= mac_a2accu_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_pd: 0 } do
    accu_pd <= case_expr(mac_a2accu_pvld, {
      1 => mac_a2accu_pd,
      0 => accu_pd
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_cell_en_d1: 0 } do
    slcg_cell_en_d1 <= slcg_cell_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_cell_en_d2: 0 } do
    slcg_cell_en_d2 <= slcg_cell_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_cell_en_d3: 0 } do
    slcg_cell_en_d3 <= slcg_cell_en_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wait_for_op_en: 1 } do
    wait_for_op_en <= wait_for_op_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_ram_valid: 0 } do
    accu_ram_valid <= accu_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_cnt: 0 } do
    accu_cnt <= case_expr((layer_st | accu_valid), {
      1 => accu_cnt_w,
      0 => accu_cnt
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_channel_st: 1 } do
    accu_channel_st <= case_expr((layer_st | accu_valid), {
      1 => accu_channel_st_w,
      0 => accu_channel_st
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_winograd: 0 } do
    cfg_winograd <= case_expr(layer_st, {
      1 => is_winograd,
      0 => cfg_winograd
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_truncate: 0 } do
    cfg_truncate <= case_expr(layer_st, {
      1 => reg2dp_clip_truncate,
      0 => cfg_truncate
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_is_wg: 0 } do
    cfg_is_wg <= case_expr(layer_st, {
      1 => is_winograd,
      0 => cfg_is_wg
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_in_en_mask: 0 } do
    cfg_in_en_mask <= case_expr(layer_st, {
      1 => cfg_in_en_mask_w,
      0 => cfg_in_en_mask
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_ctrl_valid: 0 } do
    accu_ctrl_valid <= accu_ctrl_valid_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_ctrl_ram_valid: 0 } do
    accu_ctrl_ram_valid <= accu_ram_valid_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_ctrl_addr: 0 } do
    accu_ctrl_addr <= case_expr(accu_ctrl_valid_d0, {
      1 => accu_addr_d0,
      0 => accu_ctrl_addr
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_ctrl_stripe_end: 0 } do
    accu_ctrl_stripe_end <= case_expr(accu_ctrl_valid_d0, {
      1 => accu_stripe_end_d0,
      0 => accu_ctrl_stripe_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_ctrl_channel_end: 0 } do
    accu_ctrl_channel_end <= case_expr(accu_ctrl_valid_d0, {
      1 => accu_channel_end_d0,
      0 => accu_ctrl_channel_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_ctrl_layer_end: 0 } do
    accu_ctrl_layer_end <= case_expr(accu_ctrl_valid_d0, {
      1 => accu_layer_end_d0,
      0 => accu_ctrl_layer_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_ctrl_dlv_elem_mask: 0 } do
    accu_ctrl_dlv_elem_mask <= case_expr(accu_ctrl_valid_d0, {
      1 => accu_channel_end_d0,
      0 => accu_ctrl_dlv_elem_mask
    }, default: lit(0, width: 1), width: 1)
  end

  behavior do
    accu_stripe_st <= accu_pd[5]
    accu_stripe_end <= accu_pd[6]
    accu_channel_end <= accu_pd[7]
    accu_layer_end <= accu_pd[8]
    is_int8 <= (reg2dp_proc_precision == lit(0, width: 2))
    is_winograd <= lit(0, width: 1)
    slcg_cell_en_w <= reg2dp_op_en
    slcg_cell_en <= slcg_cell_en_d3
    wait_for_op_en_w <= mux(dp2reg_done, lit(1, width: 1), mux(reg2dp_op_en, lit(0, width: 1), wait_for_op_en))
    layer_st <= (wait_for_op_en & reg2dp_op_en)
    accu_cnt_inc <= (accu_cnt.resize(5) + lit(1, width: 5)).resize(5)[3..0]
    mon_accu_cnt_inc <= (accu_cnt.resize(5) + lit(1, width: 5)).resize(5)[4]
    accu_cnt_w <= mux((layer_st | accu_stripe_end), lit(0, width: 4), accu_cnt_inc)
    accu_addr <= accu_cnt
    accu_channel_st_w <= mux(layer_st, lit(1, width: 1), mux((accu_valid & accu_stripe_end), accu_channel_end, accu_channel_st))
    accu_rd_en <= (accu_valid & (~accu_channel_st))
    cfg_in_en_mask_w <= lit(1, width: 1)
    accu_ctrl_valid_d0 <= accu_valid
    accu_ram_valid_d0 <= accu_ram_valid
    accu_addr_d0 <= accu_addr
    accu_stripe_end_d0 <= accu_stripe_end
    accu_channel_end_d0 <= accu_channel_end
    accu_layer_end_d0 <= accu_layer_end
    abuf_rd_en <= accu_rd_en
    abuf_rd_addr <= accu_addr
    accu_ctrl_pd_5_0 <= cat(lit(0, width: 1).replicate(2), accu_ctrl_addr)
    accu_ctrl_pd <= cat(
      accu_ctrl_dlv_elem_mask, accu_ctrl_layer_end, accu_ctrl_channel_end, accu_ctrl_stripe_end,
      lit(1, width: 3), accu_ctrl_pd_5_0
    )
  end
end
