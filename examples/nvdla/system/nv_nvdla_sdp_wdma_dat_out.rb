# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_WDMA_DAT_out.v:2 (fixed configuration)
class NvNvdlaSdpWdmaDatOut < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_WDMA_DAT_out"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :op_load
  input :cmd2dat_dma_pd, width: 44
  input :cmd2dat_dma_pvld
  output :cmd2dat_dma_prdy
  output :dma_wr_req_pd, width: 66
  output :dma_wr_req_vld
  input :dma_wr_req_rdy
  input :dfifo0_rd_pd, width: 64
  input :dfifo0_rd_pvld
  input :dfifo1_rd_pd, width: 64
  input :dfifo1_rd_pvld
  input :dfifo2_rd_pd, width: 64
  input :dfifo2_rd_pvld
  input :dfifo3_rd_pd, width: 64
  input :dfifo3_rd_pvld
  output :dfifo0_rd_prdy
  output :dfifo1_rd_prdy
  output :dfifo2_rd_prdy
  output :dfifo3_rd_prdy
  input :reg2dp_batch_number, width: 5
  input :reg2dp_winograd
  input :reg2dp_height, width: 13
  input :reg2dp_width, width: 13
  input :reg2dp_output_dst
  input :reg2dp_ew_alu_algo, width: 2
  input :reg2dp_ew_alu_bypass
  input :reg2dp_ew_bypass
  input :reg2dp_out_precision, width: 2
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_interrupt_ptr
  output :dp2reg_done
  output :dp2reg_status_unequal
  output :intr_req_ptr
  output :intr_req_pvld

  wire :cmd_addr, width: 29
  wire :cmd_cube_end
  wire :cmd_en
  wire :cmd_size, width: 13
  wire :cmd_vld
  wire :dat_en
  wire :dfifo0_unequal
  wire :dfifo1_unequal
  wire :dfifo2_unequal
  wire :dfifo3_unequal
  wire :cfg_di_int8
  wire :cfg_do_int16
  wire :cfg_mode_1x1_pack
  wire :cfg_mode_batch
  wire :cfg_mode_eql
  wire :cfg_mode_pdp
  wire :cfg_mode_quite
  wire :cfg_mode_winog
  wire :cmd2dat_dma_addr, width: 29
  wire :cmd2dat_dma_cube_end
  wire :cmd2dat_dma_odd
  wire :cmd2dat_dma_size, width: 13
  wire :cmd_accept
  wire :cmd_rdy
  wire :dat_accept
  wire :dat_pd, width: 256
  wire :dat_rdy
  wire :dat_vld
  wire :dma_wr_cmd_addr, width: 32
  wire :dma_wr_cmd_pd, width: 46
  wire :dma_wr_cmd_require_ack
  wire :dma_wr_cmd_size, width: 13
  wire :dma_wr_cmd_vld
  wire :dma_wr_dat_data, width: 64
  wire :dma_wr_dat_mask, width: 4
  wire :dma_wr_dat_pd, width: 65
  wire :dma_wr_dat_vld
  wire :dma_wr_rdy
  wire :is_last_beat
  wire :layer_done
  wire :size_of_beat, width: 14
  wire :beat_count, width: 13
  wire :beat_count_nxt, width: 14
  wire :mon_beat_count
  wire :remain_beat, width: 14
  wire :mon_remain_beat
  wire :dfifo_rd_size, width: 3
  wire :cmd_odd
  wire :size_of_atom, width: 3
  wire :dfifo0_rd_en
  wire :dfifo1_rd_en
  wire :dfifo2_rd_en
  wire :dfifo3_rd_en
  wire :dat_pd_atom4, width: 256
  wire :dat_pd_atom2, width: 256
  wire :dat_pd_atom1, width: 256
  wire :dat_pd_mux, width: 256
  wire :dma_wr_dat_pd_64_64

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_vld: 0 } do
    cmd_vld <= mux((cmd2dat_dma_prdy == lit(1, width: 1)), cmd2dat_dma_pvld, cmd_vld)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_size: 0 } do
    cmd_size <= mux(((cmd2dat_dma_pvld & cmd2dat_dma_prdy) == lit(1, width: 1)), cmd2dat_dma_size, cmd_size)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_addr: 0 } do
    cmd_addr <= mux(((cmd2dat_dma_pvld & cmd2dat_dma_prdy) == lit(1, width: 1)), cmd2dat_dma_addr, cmd_addr)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_odd: 0 } do
    cmd_odd <= mux(((cmd2dat_dma_pvld & cmd2dat_dma_prdy) == lit(1, width: 1)), cmd2dat_dma_odd, cmd_odd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_cube_end: 0 } do
    cmd_cube_end <= mux(((cmd2dat_dma_pvld & cmd2dat_dma_prdy) == lit(1, width: 1)), cmd2dat_dma_cube_end, cmd_cube_end)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_en: 1, dat_en: 0 } do
    cmd_en <= mux(cmd_accept, lit(0, width: 1), mux(dat_accept, mux(is_last_beat, lit(1, width: 1), cmd_en), cmd_en))
    dat_en <= mux(cmd_accept, lit(1, width: 1), mux(dat_accept, mux(is_last_beat, lit(0, width: 1), dat_en), dat_en))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { beat_count: 0, mon_beat_count: 0 } do
    beat_count <= mux(dat_accept, mux(is_last_beat, lit(0, width: 13), beat_count_nxt[12..0]), beat_count)
    mon_beat_count <= mux(dat_accept, mux(is_last_beat, lit(0, width: 1), beat_count_nxt[13]), mon_beat_count)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dfifo0_unequal: 0 } do
    _dfifo0_unequal_1 = mux((dfifo0_rd_pvld & dfifo0_rd_prdy), (dfifo0_unequal | reduce_or(dfifo0_rd_pd)), dfifo0_unequal)
    dfifo0_unequal <= mux(op_load, lit(0, width: 1), _dfifo0_unequal_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dfifo1_unequal: 0 } do
    _dfifo1_unequal_2 = mux((dfifo1_rd_pvld & dfifo1_rd_prdy), (dfifo1_unequal | reduce_or(dfifo1_rd_pd)), dfifo1_unequal)
    dfifo1_unequal <= mux(op_load, lit(0, width: 1), _dfifo1_unequal_2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dfifo2_unequal: 0 } do
    _dfifo2_unequal_3 = mux((dfifo2_rd_pvld & dfifo2_rd_prdy), (dfifo2_unequal | reduce_or(dfifo2_rd_pd)), dfifo2_unequal)
    dfifo2_unequal <= mux(op_load, lit(0, width: 1), _dfifo2_unequal_3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dfifo3_unequal: 0 } do
    _dfifo3_unequal_4 = mux((dfifo3_rd_pvld & dfifo3_rd_prdy), (dfifo3_unequal | reduce_or(dfifo3_rd_pd)), dfifo3_unequal)
    dfifo3_unequal <= mux(op_load, lit(0, width: 1), _dfifo3_unequal_4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_done: 0 } do
    dp2reg_done <= layer_done
  end

  behavior do
    cfg_mode_batch <= (reg2dp_batch_number.resize(32) != lit(0, width: 32))
    cfg_mode_winog <= (reg2dp_winograd == lit(1, width: 1))
    cfg_mode_eql <= (((reg2dp_ew_bypass == lit(0, width: 1)) & (reg2dp_ew_alu_bypass == lit(0, width: 1))) & (reg2dp_ew_alu_algo == lit(3, width: 2)))
    cfg_mode_pdp <= (reg2dp_output_dst == lit(1, width: 1))
    cfg_mode_quite <= (cfg_mode_eql | cfg_mode_pdp)
    cfg_di_int8 <= (reg2dp_proc_precision.resize(32) == lit(0, width: 32))
    cfg_do_int16 <= (reg2dp_out_precision.resize(32) == lit(1, width: 32))
    cfg_mode_1x1_pack <= ((reg2dp_width.resize(32) == lit(0, width: 32)) & (reg2dp_height.resize(32) == lit(0, width: 32)))
    cmd2dat_dma_addr <= cmd2dat_dma_pd[28..0]
    cmd2dat_dma_size <= cmd2dat_dma_pd[41..29]
    cmd2dat_dma_odd <= cmd2dat_dma_pd[42]
    cmd2dat_dma_cube_end <= cmd2dat_dma_pd[43]
    cmd2dat_dma_prdy <= (cmd_rdy | (~cmd_vld))
    cmd_rdy <= (dat_accept & is_last_beat)
    size_of_atom <= lit(1, width: 3)
    size_of_beat <= (cmd_size.resize(32) + lit(1, width: 32)).resize(32).resize(14)
    beat_count_nxt <= (beat_count.resize(14) + size_of_atom.resize(14)).resize(14)
    is_last_beat <= beat_count_nxt.uge(size_of_beat)
    remain_beat <= (size_of_beat.resize(15) - beat_count.resize(15))[13..0]
    mon_remain_beat <= (size_of_beat.resize(15) - beat_count.resize(15))[14]
    dfifo_rd_size <= mux(is_last_beat, remain_beat[2..0], size_of_atom)
    dfifo0_rd_en <= (beat_count[1..0] == lit(0, width: 2))
    dfifo1_rd_en <= case_expr(dfifo_rd_size, {
      4 => (beat_count[1..0] == lit(0, width: 2)),
      2 => (beat_count[1..0] == lit(0, width: 2))
    }, default: (beat_count[1..0] == lit(1, width: 2)), width: 1)
    dfifo2_rd_en <= mux((dfifo_rd_size == lit(4, width: 3)), (beat_count[1..0] == lit(0, width: 2)), (beat_count[1..0] == lit(2, width: 2)))
    dfifo3_rd_en <= case_expr(dfifo_rd_size, {
      4 => (beat_count[1..0] == lit(0, width: 2)),
      2 => (beat_count[1..0] == lit(2, width: 2))
    }, default: (beat_count[1..0] == lit(3, width: 2)), width: 1)
    _dfifo0_rd_prdy_5 = (((dfifo1_rd_en & (~dfifo1_rd_pvld)) | (dfifo2_rd_en & (~dfifo2_rd_pvld))) | (dfifo3_rd_en & (~dfifo3_rd_pvld)))
    dfifo0_rd_prdy <= ((dat_rdy & dfifo0_rd_en) & (~_dfifo0_rd_prdy_5))
    _dfifo1_rd_prdy_6 = (((dfifo0_rd_en & (~dfifo0_rd_pvld)) | (dfifo2_rd_en & (~dfifo2_rd_pvld))) | (dfifo3_rd_en & (~dfifo3_rd_pvld)))
    dfifo1_rd_prdy <= ((dat_rdy & dfifo1_rd_en) & (~_dfifo1_rd_prdy_6))
    _dfifo2_rd_prdy_7 = (((dfifo0_rd_en & (~dfifo0_rd_pvld)) | (dfifo1_rd_en & (~dfifo1_rd_pvld))) | (dfifo3_rd_en & (~dfifo3_rd_pvld)))
    dfifo2_rd_prdy <= ((dat_rdy & dfifo2_rd_en) & (~_dfifo2_rd_prdy_7))
    _dfifo3_rd_prdy_8 = (((dfifo0_rd_en & (~dfifo0_rd_pvld)) | (dfifo1_rd_en & (~dfifo1_rd_pvld))) | (dfifo2_rd_en & (~dfifo2_rd_pvld)))
    dfifo3_rd_prdy <= ((dat_rdy & dfifo3_rd_en) & (~_dfifo3_rd_prdy_8))
    _dat_vld_9 = (((dfifo3_rd_en & (~dfifo3_rd_pvld)) | (dfifo2_rd_en & (~dfifo2_rd_pvld))) | (dfifo1_rd_en & (~dfifo1_rd_pvld)))
    dat_vld <= (~(_dat_vld_9 | (dfifo0_rd_en & (~dfifo0_rd_pvld))))
    dat_pd_atom4 <= cat(dfifo3_rd_pd, dfifo2_rd_pd, dfifo1_rd_pd, dfifo0_rd_pd)
    dat_pd_atom2 <= mux((beat_count[1..0] == lit(2, width: 2)), cat(lit(0, width: 1).replicate(128), dfifo3_rd_pd, dfifo2_rd_pd), cat(lit(0, width: 1).replicate(128), dfifo1_rd_pd, dfifo0_rd_pd))
    dat_pd_atom1 <= case_expr(beat_count[1..0], {
      3 => cat(lit(0, width: 1).replicate(192), dfifo3_rd_pd),
      2 => cat(lit(0, width: 1).replicate(192), dfifo2_rd_pd),
      1 => cat(lit(0, width: 1).replicate(192), dfifo1_rd_pd)
    }, default: cat(lit(0, width: 1).replicate(192), dfifo0_rd_pd), width: 256)
    dat_pd_mux <= case_expr(size_of_atom, {
      4 => dat_pd_atom4,
      2 => dat_pd_atom2
    }, default: dat_pd_atom1, width: 256)
    _dat_pd_10 = cat(
      dma_wr_dat_mask[3].replicate(64), dma_wr_dat_mask[2].replicate(64),
      dma_wr_dat_mask[1].replicate(64), dma_wr_dat_mask[0].replicate(64)
    )
    dat_pd <= (dat_pd_mux & _dat_pd_10)
    dat_rdy <= (dat_en & dma_wr_rdy)
    dat_accept <= (dat_vld & dat_rdy)
    cmd_accept <= ((cmd_en & cmd_vld) & dma_wr_rdy)
    dma_wr_rdy <= (cfg_mode_quite | dma_wr_req_rdy)
    dma_wr_cmd_vld <= (cmd_en & cmd_vld)
    dma_wr_cmd_addr <= cat(cmd_addr, lit(0, width: 1).replicate(3))
    dma_wr_cmd_size <= cmd_size
    dma_wr_cmd_require_ack <= cmd_cube_end
    dma_wr_dat_vld <= (dat_en & dat_vld)
    dma_wr_dat_mask <= case_expr(dfifo_rd_size, {
      4 => lit(15, width: 4),
      3 => lit(7, width: 4),
      2 => lit(3, width: 4)
    }, default: dfifo_rd_size.resize(4), width: 4)
    dma_wr_dat_data <= dat_pd[63..0]
    dma_wr_req_vld <= ((dma_wr_cmd_vld | dma_wr_dat_vld) & (~cfg_mode_quite))
    _dma_wr_req_pd_11 = mux(cmd_en, cat(lit(0, width: 1), cat(lit(0, width: 1).replicate(19), dma_wr_cmd_pd)), cat(lit(0, width: 1), dma_wr_dat_pd))
    dma_wr_req_pd <= cat((~cmd_en), _dma_wr_req_pd_11[64..0])
    dp2reg_status_unequal <= (((dfifo3_unequal | dfifo2_unequal) | dfifo1_unequal) | dfifo0_unequal)
    layer_done <= ((dat_accept & cmd_cube_end) & is_last_beat)
    intr_req_ptr <= reg2dp_interrupt_ptr
    intr_req_pvld <= ((dat_accept & is_last_beat) & cmd_cube_end)
    dma_wr_cmd_pd <= cat(dma_wr_cmd_require_ack, dma_wr_cmd_size, dma_wr_cmd_addr)
    dma_wr_dat_pd_64_64 <= dma_wr_dat_mask[0]
    dma_wr_dat_pd <= cat(dma_wr_dat_pd_64_64, dma_wr_dat_data)
  end
end
