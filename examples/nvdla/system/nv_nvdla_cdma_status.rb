# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_status.v:2 (fixed configuration)
class NvNvdlaCdmaStatus < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_status"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dc2status_dat_entries, width: 15
  input :dc2status_dat_slices, width: 14
  input :dc2status_dat_updt
  input :dc2status_state, width: 2
  input :dp2reg_consumer
  input :img2status_dat_entries, width: 15
  input :img2status_dat_slices, width: 14
  input :img2status_dat_updt
  input :img2status_state, width: 2
  input :reg2dp_data_bank, width: 5
  input :reg2dp_op_en
  input :sc2cdma_dat_entries, width: 15
  input :sc2cdma_dat_pending_req
  input :sc2cdma_dat_slices, width: 14
  input :sc2cdma_dat_updt
  input :wt2status_state, width: 2
  output :cdma2sc_dat_entries, width: 15
  output :cdma2sc_dat_pending_ack
  output :cdma2sc_dat_slices, width: 14
  output :cdma2sc_dat_updt
  output :cdma_dat2glb_done_intr_pd, width: 2
  output :cdma_wt2glb_done_intr_pd, width: 2
  output :dp2reg_done
  output :status2dma_free_entries, width: 15
  output :status2dma_fsm_switch
  output :status2dma_valid_slices, width: 14
  output :status2dma_wr_idx, width: 15

  wire :dat2status_done_d1
  wire :dat_done_intr, width: 2
  wire :dat_entries_d1, width: 15
  wire :dat_entries_d2, width: 15
  wire :dat_entries_d3, width: 15
  wire :dat_entries_d4, width: 15
  wire :dat_entries_d5, width: 15
  wire :dat_entries_d6, width: 15
  wire :dat_entries_d7, width: 15
  wire :dat_entries_d8, width: 15
  wire :dat_entries_d9, width: 15
  wire :dat_slices_d1, width: 14
  wire :dat_slices_d2, width: 14
  wire :dat_slices_d3, width: 14
  wire :dat_slices_d4, width: 14
  wire :dat_slices_d5, width: 14
  wire :dat_slices_d6, width: 14
  wire :dat_slices_d7, width: 14
  wire :dat_slices_d8, width: 14
  wire :dat_slices_d9, width: 14
  wire :dat_updt_d1
  wire :dat_updt_d2
  wire :dat_updt_d3
  wire :dat_updt_d4
  wire :dat_updt_d5
  wire :dat_updt_d6
  wire :dat_updt_d7
  wire :dat_updt_d8
  wire :dat_updt_d9
  wire :layer_end
  wire :pending_ack
  wire :pending_req
  wire :real_bank, width: 6
  wire :status2dma_valid_entries, width: 15
  wire :wt2status_done_d1
  wire :wt_done_intr, width: 2
  wire :dat2status_done
  wire :dat_done_intr_w, width: 2
  wire :dat_entries_d0, width: 15
  wire :dat_slices_d0, width: 14
  wire :dat_updt_d0
  wire :dc2status_done
  wire :dc2status_pend
  wire :entries_add, width: 15
  wire :entries_reg_en
  wire :entries_sub, width: 15
  wire :img2status_done
  wire :img2status_pend
  wire :layer_end_w
  wire :mon_status2dma_free_entries_w
  wire :mon_status2dma_valid_entries_w
  wire :mon_status2dma_valid_slices_w
  wire :mon_status2dma_wr_idx_inc_wrap
  wire :pending_ack_w
  wire :real_bank_reg_en
  wire :real_bank_w, width: 6
  wire :slices_add, width: 14
  wire :slices_sub, width: 14
  wire :status2dma_free_entries_w, width: 15
  wire :status2dma_fsm_switch_w
  wire :status2dma_valid_entries_w, width: 15
  wire :status2dma_valid_slices_w, width: 14
  wire :status2dma_wr_idx_inc, width: 16
  wire :status2dma_wr_idx_inc_wrap, width: 15
  wire :status2dma_wr_idx_overflow
  wire :status2dma_wr_idx_w, width: 15
  wire :update_all
  wire :update_dma
  wire :wt2status_done
  wire :wt_done_intr_w, width: 2
  wire :wt_done_intr_w_0_0
  wire :wt_done_intr_w_1_1
  wire :dat_done_intr_w_0_0
  wire :dat_done_intr_w_1_1

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { status2dma_fsm_switch: 0 } do
    status2dma_fsm_switch <= status2dma_fsm_switch_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt2status_done_d1: 0 } do
    wt2status_done_d1 <= (reg2dp_op_en & wt2status_done)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat2status_done_d1: 0 } do
    dat2status_done_d1 <= (reg2dp_op_en & dat2status_done)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_done_intr: 0 } do
    wt_done_intr <= wt_done_intr_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_done_intr: 0 } do
    dat_done_intr <= dat_done_intr_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { layer_end: 1 } do
    layer_end <= layer_end_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { status2dma_valid_entries: 0 } do
    status2dma_valid_entries <= case_expr(update_all, {
      1 => status2dma_valid_entries_w,
      0 => status2dma_valid_entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { status2dma_valid_slices: 0 } do
    status2dma_valid_slices <= case_expr(update_all, {
      1 => status2dma_valid_slices_w,
      0 => status2dma_valid_slices
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { status2dma_free_entries: 0 } do
    status2dma_free_entries <= case_expr(entries_reg_en, {
      1 => status2dma_free_entries_w,
      0 => status2dma_free_entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { status2dma_wr_idx: 0 } do
    status2dma_wr_idx <= case_expr(update_all, {
      1 => status2dma_wr_idx_w,
      0 => status2dma_wr_idx
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { real_bank: 0 } do
    real_bank <= case_expr(real_bank_reg_en, {
      1 => real_bank_w,
      0 => real_bank
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pending_ack: 0 } do
    pending_ack <= pending_ack_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pending_req: 0 } do
    pending_req <= sc2cdma_dat_pending_req
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d1: 0 } do
    dat_updt_d1 <= dat_updt_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d1: 0 } do
    dat_entries_d1 <= case_expr(dat_updt_d0, {
      1 => dat_entries_d0,
      0 => dat_entries_d1
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d1: 0 } do
    dat_slices_d1 <= case_expr(dat_updt_d0, {
      1 => dat_slices_d0,
      0 => dat_slices_d1
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d2: 0 } do
    dat_updt_d2 <= dat_updt_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d2: 0 } do
    dat_entries_d2 <= case_expr(dat_updt_d1, {
      1 => dat_entries_d1,
      0 => dat_entries_d2
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d2: 0 } do
    dat_slices_d2 <= case_expr(dat_updt_d1, {
      1 => dat_slices_d1,
      0 => dat_slices_d2
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d3: 0 } do
    dat_updt_d3 <= dat_updt_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d3: 0 } do
    dat_entries_d3 <= case_expr(dat_updt_d2, {
      1 => dat_entries_d2,
      0 => dat_entries_d3
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d3: 0 } do
    dat_slices_d3 <= case_expr(dat_updt_d2, {
      1 => dat_slices_d2,
      0 => dat_slices_d3
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d4: 0 } do
    dat_updt_d4 <= dat_updt_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d4: 0 } do
    dat_entries_d4 <= case_expr(dat_updt_d3, {
      1 => dat_entries_d3,
      0 => dat_entries_d4
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d4: 0 } do
    dat_slices_d4 <= case_expr(dat_updt_d3, {
      1 => dat_slices_d3,
      0 => dat_slices_d4
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d5: 0 } do
    dat_updt_d5 <= dat_updt_d4
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d5: 0 } do
    dat_entries_d5 <= case_expr(dat_updt_d4, {
      1 => dat_entries_d4,
      0 => dat_entries_d5
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d5: 0 } do
    dat_slices_d5 <= case_expr(dat_updt_d4, {
      1 => dat_slices_d4,
      0 => dat_slices_d5
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d6: 0 } do
    dat_updt_d6 <= dat_updt_d5
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d6: 0 } do
    dat_entries_d6 <= case_expr(dat_updt_d5, {
      1 => dat_entries_d5,
      0 => dat_entries_d6
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d6: 0 } do
    dat_slices_d6 <= case_expr(dat_updt_d5, {
      1 => dat_slices_d5,
      0 => dat_slices_d6
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d7: 0 } do
    dat_updt_d7 <= dat_updt_d6
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d7: 0 } do
    dat_entries_d7 <= case_expr(dat_updt_d6, {
      1 => dat_entries_d6,
      0 => dat_entries_d7
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d7: 0 } do
    dat_slices_d7 <= case_expr(dat_updt_d6, {
      1 => dat_slices_d6,
      0 => dat_slices_d7
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d8: 0 } do
    dat_updt_d8 <= dat_updt_d7
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d8: 0 } do
    dat_entries_d8 <= case_expr(dat_updt_d7, {
      1 => dat_entries_d7,
      0 => dat_entries_d8
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d8: 0 } do
    dat_slices_d8 <= case_expr(dat_updt_d7, {
      1 => dat_slices_d7,
      0 => dat_slices_d8
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d9: 0 } do
    dat_updt_d9 <= dat_updt_d8
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d9: 0 } do
    dat_entries_d9 <= case_expr(dat_updt_d8, {
      1 => dat_entries_d8,
      0 => dat_entries_d9
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d9: 0 } do
    dat_slices_d9 <= case_expr(dat_updt_d8, {
      1 => dat_slices_d8,
      0 => dat_slices_d9
    }, default: lit(0, width: 14), width: 14)
  end

  behavior do
    wt2status_done <= (wt2status_state.resize(32) == lit(3, width: 32))
    dc2status_done <= (dc2status_state.resize(32) == lit(3, width: 32))
    dc2status_pend <= (dc2status_state.resize(32) == lit(1, width: 32))
    img2status_done <= (img2status_state.resize(32) == lit(3, width: 32))
    img2status_pend <= (img2status_state.resize(32) == lit(1, width: 32))
    dat2status_done <= (dc2status_done | img2status_done)
    status2dma_fsm_switch_w <= (((reg2dp_op_en & (~status2dma_fsm_switch)) & wt2status_done) & dat2status_done)
    dp2reg_done <= status2dma_fsm_switch
    cdma_wt2glb_done_intr_pd <= wt_done_intr
    cdma_dat2glb_done_intr_pd <= dat_done_intr
    layer_end_w <= mux(status2dma_fsm_switch, lit(1, width: 1), mux(reg2dp_op_en, lit(0, width: 1), layer_end))
    real_bank_w <= (reg2dp_data_bank.resize(6) + lit(1, width: 6)).resize(6)
    real_bank_reg_en <= (reg2dp_op_en & (real_bank_w != real_bank))
    pending_ack_w <= (reg2dp_op_en & (dc2status_pend | img2status_pend))
    update_dma <= (dc2status_dat_updt | img2status_dat_updt)
    update_all <= ((update_dma | sc2cdma_dat_updt) | (pending_ack & pending_req))
    entries_add <= ((dc2status_dat_updt.replicate(15) & dc2status_dat_entries) | (img2status_dat_updt.replicate(15) & img2status_dat_entries))
    entries_sub <= mux(sc2cdma_dat_updt, sc2cdma_dat_entries, lit(0, width: 15))
    _status2dma_valid_entries_w_1 = ((status2dma_valid_entries.resize(16) + entries_add.resize(16)).resize(16) - entries_sub.resize(16))
    status2dma_valid_entries_w <= mux((pending_ack & pending_req), lit(0, width: 16), _status2dma_valid_entries_w_1)[14..0]
    mon_status2dma_valid_entries_w <= mux((pending_ack & pending_req), lit(0, width: 16), _status2dma_valid_entries_w_1)[15]
    slices_add <= ((dc2status_dat_updt.replicate(14) & dc2status_dat_slices) | (img2status_dat_updt.replicate(14) & img2status_dat_slices))
    slices_sub <= mux(sc2cdma_dat_updt, sc2cdma_dat_slices, lit(0, width: 14))
    _status2dma_valid_slices_w_2 = ((status2dma_valid_slices.resize(15) + slices_add.resize(15)).resize(15) - slices_sub.resize(15))
    status2dma_valid_slices_w <= mux((pending_ack & pending_req), lit(0, width: 15), _status2dma_valid_slices_w_2)[13..0]
    mon_status2dma_valid_slices_w <= mux((pending_ack & pending_req), lit(0, width: 15), _status2dma_valid_slices_w_2)[14]
    status2dma_free_entries_w <= (cat(real_bank, lit(0, width: 9)).resize(16) - status2dma_valid_entries_w.resize(16))[14..0]
    mon_status2dma_free_entries_w <= (cat(real_bank, lit(0, width: 9)).resize(16) - status2dma_valid_entries_w.resize(16))[15]
    entries_reg_en <= (status2dma_free_entries_w != status2dma_free_entries)
    status2dma_wr_idx_inc <= (status2dma_wr_idx.resize(16) + entries_add.resize(16)).resize(16)
    _status2dma_wr_idx_inc_wrap_3 = ((status2dma_wr_idx.resize(16) + entries_add.resize(16)).resize(16) - cat(real_bank, lit(0, width: 9)).resize(16))
    status2dma_wr_idx_inc_wrap <= _status2dma_wr_idx_inc_wrap_3[14..0]
    mon_status2dma_wr_idx_inc_wrap <= _status2dma_wr_idx_inc_wrap_3[15]
    status2dma_wr_idx_overflow <= status2dma_wr_idx_inc.uge(cat(lit(0, width: 1), real_bank, lit(0, width: 9)))
    _status2dma_wr_idx_w_4 = mux((~update_dma), status2dma_wr_idx, mux(status2dma_wr_idx_overflow, status2dma_wr_idx_inc_wrap, status2dma_wr_idx_inc[14..0]))
    status2dma_wr_idx_w <= mux((pending_ack & pending_req), lit(0, width: 15), _status2dma_wr_idx_w_4)
    cdma2sc_dat_pending_ack <= pending_ack
    dat_updt_d0 <= update_dma
    dat_entries_d0 <= entries_add
    dat_slices_d0 <= slices_add
    cdma2sc_dat_updt <= dat_updt_d9
    cdma2sc_dat_entries <= dat_entries_d9
    cdma2sc_dat_slices <= dat_slices_d9
    wt_done_intr_w_0_0 <= (((reg2dp_op_en & (~dp2reg_consumer)) & (~wt2status_done_d1)) & wt2status_done)
    wt_done_intr_w_1_1 <= (((reg2dp_op_en & dp2reg_consumer) & (~wt2status_done_d1)) & wt2status_done)
    wt_done_intr_w <= cat(wt_done_intr_w_1_1, wt_done_intr_w_0_0)
    dat_done_intr_w_0_0 <= (((reg2dp_op_en & (~dp2reg_consumer)) & (~dat2status_done_d1)) & dat2status_done)
    dat_done_intr_w_1_1 <= (((reg2dp_op_en & dp2reg_consumer) & (~dat2status_done_d1)) & dat2status_done)
    dat_done_intr_w <= cat(dat_done_intr_w_1_1, dat_done_intr_w_0_0)
  end
end
