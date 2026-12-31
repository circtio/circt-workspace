# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cacc/NV_NVDLA_CACC_delivery_buffer.v:2 (fixed configuration)
class NvNvdlaCaccDeliveryBuffer < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CACC_delivery_buffer"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cacc2sdp_ready
  input :dbuf_rd_addr, width: 4
  input :dbuf_rd_en
  input :dbuf_rd_layer_end
  input :dbuf_wr_addr, width: 4
  input :dbuf_wr_data, width: 256
  input :dbuf_wr_en
  input :pwrbus_ram_pd, width: 32
  output :cacc2glb_done_intr_pd, width: 2
  output :cacc2sdp_pd, width: 34
  output :cacc2sdp_valid
  output :dbuf_rd_ready
  output :accu2sc_credit_size, width: 3
  output :accu2sc_credit_vld

  wire :dbuf_rd_data, width: 256
  wire :data_left_mask, width: 8
  wire :dbuf_rd_en_new
  wire :dbuf_rd_valid
  wire :rd_data_mask, width: 8
  wire :rd_data_mask_pre, width: 8
  wire :data_left_mask_pre, width: 8
  wire :cacc2sdp_pd_data, width: 32
  wire :dbuf_rd_layer_end_latch
  wire :dbuf_rd_layer_end_latch_w
  wire :last_data
  wire :cacc2sdp_batch_end
  wire :cacc2sdp_layer_end
  wire :cacc_done_intr_w, width: 2
  wire :intr_sel
  wire :cacc_done
  wire :intr_sel_w
  wire :cacc_done_intr, width: 2
  wire :cacc_done_intr_w_0_0
  wire :cacc_done_intr_w_1_1

  instance :u_accu_dbuf, NvRamRws16x256
  port :nvdla_core_clk => [:u_accu_dbuf, :clk]
  port :dbuf_rd_addr => [:u_accu_dbuf, :ra]
  port :dbuf_rd_en_new => [:u_accu_dbuf, :re]
  port [:u_accu_dbuf, :dout] => :dbuf_rd_data
  port :dbuf_wr_addr => [:u_accu_dbuf, :wa]
  port :dbuf_wr_en => [:u_accu_dbuf, :we]
  port :dbuf_wr_data => [:u_accu_dbuf, :di]
  port :pwrbus_ram_pd => [:u_accu_dbuf, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbuf_rd_valid: 0 } do
    dbuf_rd_valid <= dbuf_rd_en_new
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_data_mask: 1 } do
    rd_data_mask <= rd_data_mask_pre
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_left_mask: 0 } do
    data_left_mask <= data_left_mask_pre
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbuf_rd_layer_end_latch: 0 } do
    dbuf_rd_layer_end_latch <= dbuf_rd_layer_end_latch_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { intr_sel: 0 } do
    intr_sel <= intr_sel_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cacc_done_intr: 0 } do
    cacc_done_intr <= cacc_done_intr_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu2sc_credit_vld: 0 } do
    accu2sc_credit_vld <= ((cacc2sdp_valid & cacc2sdp_ready) & last_data)
  end

  behavior do
    dbuf_rd_en_new <= ((~reduce_or(data_left_mask)) & dbuf_rd_en)
    rd_data_mask_pre <= mux((cacc2sdp_valid & cacc2sdp_ready), cat(rd_data_mask[6..0], rd_data_mask[7]), rd_data_mask)
    data_left_mask_pre <= mux(dbuf_rd_en_new, lit(255, width: 8), mux((cacc2sdp_valid & cacc2sdp_ready), (data_left_mask << lit(1, width: 1)), data_left_mask))
    cacc2sdp_valid <= reduce_or(data_left_mask)
    dbuf_rd_ready <= (~reduce_or(data_left_mask))
    _cacc2sdp_pd_data_1 = ((dbuf_rd_data[31..0] & rd_data_mask[0].replicate(32)) | (dbuf_rd_data[63..32] & rd_data_mask[1].replicate(32)))
    _cacc2sdp_pd_data_2 = ((_cacc2sdp_pd_data_1 | (dbuf_rd_data[95..64] & rd_data_mask[2].replicate(32))) | (dbuf_rd_data[127..96] & rd_data_mask[3].replicate(32)))
    _cacc2sdp_pd_data_3 = ((_cacc2sdp_pd_data_2 | (dbuf_rd_data[159..128] & rd_data_mask[4].replicate(32))) | (dbuf_rd_data[191..160] & rd_data_mask[5].replicate(32)))
    _cacc2sdp_pd_data_4 = ((_cacc2sdp_pd_data_3 | (dbuf_rd_data[223..192] & rd_data_mask[6].replicate(32))) | (dbuf_rd_data[255..224] & rd_data_mask[7].replicate(32)))
    cacc2sdp_pd_data <= (_cacc2sdp_pd_data_4 | lit(0, width: 32))
    dbuf_rd_layer_end_latch_w <= mux(dbuf_rd_layer_end, lit(1, width: 1), mux((~reduce_or(data_left_mask)), lit(0, width: 1), dbuf_rd_layer_end_latch))
    cacc2sdp_batch_end <= lit(0, width: 1)
    cacc2sdp_layer_end <= (((dbuf_rd_layer_end_latch & last_data) & cacc2sdp_valid) & cacc2sdp_ready)
    cacc_done <= ((cacc2sdp_valid & cacc2sdp_ready) & cacc2sdp_layer_end)
    intr_sel_w <= mux(cacc_done, (~intr_sel), intr_sel)
    cacc2glb_done_intr_pd <= cacc_done_intr
    accu2sc_credit_size <= lit(1, width: 3)
    last_data <= (data_left_mask == lit(128, width: 8))
    cacc2sdp_pd <= cat(cacc2sdp_layer_end, cacc2sdp_batch_end, cacc2sdp_pd_data)
    cacc_done_intr_w_0_0 <= (cacc_done & (~intr_sel))
    cacc_done_intr_w_1_1 <= (cacc_done & intr_sel)
    cacc_done_intr_w <= cat(cacc_done_intr_w_1_1, cacc_done_intr_w_0_0)
  end
end
