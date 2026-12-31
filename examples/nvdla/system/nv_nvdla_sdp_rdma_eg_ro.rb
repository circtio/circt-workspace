# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_RDMA_EG_ro.v:2 (fixed configuration)
class NvNvdlaSdpRdmaEgRo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_RDMA_EG_ro"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :cfg_dp_8
  input :cfg_dp_size_1byte
  input :cfg_mode_per_element
  input :reg2dp_channel, width: 13
  input :reg2dp_height, width: 13
  input :reg2dp_width, width: 13
  input :rod0_wr_pd, width: 64
  input :rod1_wr_pd, width: 64
  input :rod2_wr_pd, width: 64
  input :rod3_wr_pd, width: 64
  input :rod_wr_mask, width: 4
  input :rod_wr_vld
  output :rod_wr_rdy
  input :roc_wr_pd, width: 2
  input :roc_wr_vld
  output :roc_wr_rdy
  output :layer_end
  output :sdp_rdma2dp_pd, width: 129
  output :sdp_rdma2dp_valid
  input :sdp_rdma2dp_ready

  wire :size_of_beat, width: 3
  wire :size_of_width, width: 13
  wire :size_of_surf, width: 11
  wire :beat_cnt, width: 2
  wire :beat_cnt_nxt, width: 3
  wire :mon_beat_cnt
  wire :count_h, width: 13
  wire :count_w, width: 13
  wire :count_c, width: 11
  wire :is_last_beat
  wire :is_cube_end
  wire :is_last_c
  wire :is_last_h
  wire :is_last_w
  wire :is_line_end
  wire :is_surf_end
  wire :roc_rd_en
  wire :roc_rd_pd, width: 2
  wire :roc_rd_prdy
  wire :roc_rd_pvld
  wire :rodx_rd_en
  wire :rod0_rd_pd, width: 64
  wire :rod0_rd_prdy
  wire :rod0_rd_pvld
  wire :rod0_wr_prdy
  wire :rod0_wr_pvld
  wire :rod1_rd_pd, width: 64
  wire :rod1_rd_prdy
  wire :rod1_rd_pvld
  wire :rod1_wr_prdy
  wire :rod1_wr_pvld
  wire :rod2_rd_pd, width: 64
  wire :rod2_rd_prdy
  wire :rod2_rd_pvld
  wire :rod2_wr_prdy
  wire :rod2_wr_pvld
  wire :rod3_rd_pd, width: 64
  wire :rod3_rd_prdy
  wire :rod3_rd_pvld
  wire :rod3_wr_prdy
  wire :rod3_wr_pvld
  wire :rod_sel, width: 2
  wire :rod0_sel
  wire :rod1_sel
  wire :rod2_sel
  wire :rod3_sel
  wire :out_data_1bpe, width: 64
  wire :out_data_1bpe_ext, width: 128
  wire :out_data_2bpe, width: 128
  wire :out_vld_1bpe
  wire :out_vld_2bpe
  wire :out_accept
  wire :out_rdy
  wire :out_vld
  wire :out_pd, width: 129
  wire :size_of_elem, width: 2
  wire :u_rod0_rod_rd_pd, width: 64
  wire :u_rod1_rod_rd_pd, width: 64
  wire :u_rod2_rod_rd_pd, width: 64
  wire :u_rod3_rod_rd_pd, width: 64
  wire :u_roc_roc_rd_pd, width: 2
  wire :pipe_p1_sdp_rdma2dp_pd, width: 129
  wire :out_data_1bpe_ext_15_0, width: 16
  wire :out_data_1bpe_ext_31_16, width: 16
  wire :out_data_1bpe_ext_47_32, width: 16
  wire :out_data_1bpe_ext_63_48, width: 16
  wire :out_data_1bpe_ext_79_64, width: 16
  wire :out_data_1bpe_ext_95_80, width: 16
  wire :out_data_1bpe_ext_111_96, width: 16
  wire :out_data_1bpe_ext_127_112, width: 16
  wire :out_pd_127_0, width: 128

  instance :u_rod0, NvNvdlaSdpRdmaEgRoDfifo
  port :nvdla_core_clk => [:u_rod0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_rod0, :nvdla_core_rstn]
  port [:u_rod0, :rod_wr_prdy] => :rod0_wr_prdy
  port :rod0_wr_pvld => [:u_rod0, :rod_wr_pvld]
  port :rod0_wr_pd => [:u_rod0, :rod_wr_pd]
  port :rod0_rd_prdy => [:u_rod0, :rod_rd_prdy]
  port [:u_rod0, :rod_rd_pvld] => :rod0_rd_pvld
  port [:u_rod0, :rod_rd_pd] => :u_rod0_rod_rd_pd

  instance :u_rod1, NvNvdlaSdpRdmaEgRoDfifo
  port :nvdla_core_clk => [:u_rod1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_rod1, :nvdla_core_rstn]
  port [:u_rod1, :rod_wr_prdy] => :rod1_wr_prdy
  port :rod1_wr_pvld => [:u_rod1, :rod_wr_pvld]
  port :rod1_wr_pd => [:u_rod1, :rod_wr_pd]
  port :rod1_rd_prdy => [:u_rod1, :rod_rd_prdy]
  port [:u_rod1, :rod_rd_pvld] => :rod1_rd_pvld
  port [:u_rod1, :rod_rd_pd] => :u_rod1_rod_rd_pd

  instance :u_rod2, NvNvdlaSdpRdmaEgRoDfifo
  port :nvdla_core_clk => [:u_rod2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_rod2, :nvdla_core_rstn]
  port [:u_rod2, :rod_wr_prdy] => :rod2_wr_prdy
  port :rod2_wr_pvld => [:u_rod2, :rod_wr_pvld]
  port :rod2_wr_pd => [:u_rod2, :rod_wr_pd]
  port :rod2_rd_prdy => [:u_rod2, :rod_rd_prdy]
  port [:u_rod2, :rod_rd_pvld] => :rod2_rd_pvld
  port [:u_rod2, :rod_rd_pd] => :u_rod2_rod_rd_pd

  instance :u_rod3, NvNvdlaSdpRdmaEgRoDfifo
  port :nvdla_core_clk => [:u_rod3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_rod3, :nvdla_core_rstn]
  port [:u_rod3, :rod_wr_prdy] => :rod3_wr_prdy
  port :rod3_wr_pvld => [:u_rod3, :rod_wr_pvld]
  port :rod3_wr_pd => [:u_rod3, :rod_wr_pd]
  port :rod3_rd_prdy => [:u_rod3, :rod_rd_prdy]
  port [:u_rod3, :rod_rd_pvld] => :rod3_rd_pvld
  port [:u_rod3, :rod_rd_pd] => :u_rod3_rod_rd_pd

  instance :u_roc, NvNvdlaSdpRdmaEgRoCfifo
  port :nvdla_core_clk => [:u_roc, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_roc, :nvdla_core_rstn]
  port [:u_roc, :roc_wr_prdy] => :roc_wr_rdy
  port :roc_wr_vld => [:u_roc, :roc_wr_pvld]
  port :roc_wr_pd => [:u_roc, :roc_wr_pd]
  port :roc_rd_prdy => [:u_roc, :roc_rd_prdy]
  port [:u_roc, :roc_rd_pvld] => :roc_rd_pvld
  port [:u_roc, :roc_rd_pd] => :u_roc_roc_rd_pd
  port :pwrbus_ram_pd => [:u_roc, :pwrbus_ram_pd]

  instance :pipe_p1, NvNvdlaSdpRdmaEgRoPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :out_pd => [:pipe_p1, :out_pd]
  port :out_vld => [:pipe_p1, :out_vld]
  port [:pipe_p1, :out_rdy] => :out_rdy
  port :sdp_rdma2dp_ready => [:pipe_p1, :sdp_rdma2dp_ready]
  port [:pipe_p1, :sdp_rdma2dp_pd] => :pipe_p1_sdp_rdma2dp_pd
  port [:pipe_p1, :sdp_rdma2dp_valid] => :sdp_rdma2dp_valid

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_w: 0 } do
    _count_w_1 = mux(is_line_end, lit(0, width: 13), (count_w.resize(32) + lit(1, width: 32)).resize(32).resize(13))
    count_w <= mux(out_accept, _count_w_1, count_w)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_h: 0 } do
    _count_h_2 = mux(is_surf_end, lit(0, width: 13), mux(is_line_end, (count_h.resize(32) + lit(1, width: 32)).resize(32).resize(13), count_h))
    count_h <= mux(out_accept, _count_h_2, count_h)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_c: 0 } do
    _count_c_3 = mux(is_cube_end, lit(0, width: 11), mux(is_surf_end, (count_c.resize(32) + lit(1, width: 32)).resize(32).resize(11), count_c))
    count_c <= mux(out_accept, _count_c_3, count_c)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { beat_cnt: 0, mon_beat_cnt: 0 } do
    _beat_cnt_4 = mux(cfg_mode_per_element, mux(is_last_beat, lit(0, width: 2), beat_cnt_nxt[1..0]), mux(is_surf_end, mux(is_last_beat, lit(0, width: 2), beat_cnt_nxt[1..0]), beat_cnt))
    beat_cnt <= mux(out_accept, _beat_cnt_4, beat_cnt)
    _mon_beat_cnt_5 = mux(cfg_mode_per_element, mux(is_last_beat, lit(0, width: 1), beat_cnt_nxt[2]), mux(is_surf_end, mux(is_last_beat, lit(0, width: 1), beat_cnt_nxt[2]), mon_beat_cnt))
    mon_beat_cnt <= mux(out_accept, _mon_beat_cnt_5, mon_beat_cnt)
  end

  behavior do
    _rod_wr_rdy_6 = (((rod_wr_mask[0] & (~rod0_wr_prdy)) | (rod_wr_mask[1] & (~rod1_wr_prdy))) | (rod_wr_mask[2] & (~rod2_wr_prdy)))
    rod_wr_rdy <= (~(_rod_wr_rdy_6 | (rod_wr_mask[3] & (~rod3_wr_prdy))))
    _rod0_wr_pvld_7 = (((rod_wr_mask[1] & (~rod1_wr_prdy)) | (rod_wr_mask[2] & (~rod2_wr_prdy))) | (rod_wr_mask[3] & (~rod3_wr_prdy)))
    rod0_wr_pvld <= ((rod_wr_vld & rod_wr_mask[0]) & (~_rod0_wr_pvld_7))
    _rod1_wr_pvld_8 = (((rod_wr_mask[0] & (~rod0_wr_prdy)) | (rod_wr_mask[2] & (~rod2_wr_prdy))) | (rod_wr_mask[3] & (~rod3_wr_prdy)))
    rod1_wr_pvld <= ((rod_wr_vld & rod_wr_mask[1]) & (~_rod1_wr_pvld_8))
    _rod2_wr_pvld_9 = (((rod_wr_mask[0] & (~rod0_wr_prdy)) | (rod_wr_mask[1] & (~rod1_wr_prdy))) | (rod_wr_mask[3] & (~rod3_wr_prdy)))
    rod2_wr_pvld <= ((rod_wr_vld & rod_wr_mask[2]) & (~_rod2_wr_pvld_9))
    rod3_wr_pvld <= ((rod_wr_vld & rod_wr_mask[3]) & (~_rod_wr_rdy_6))
    rodx_rd_en <= mux(cfg_mode_per_element, lit(1, width: 1), (is_last_h & is_last_w))
    rod0_rd_prdy <= (((out_rdy & rodx_rd_en) & rod0_sel) & (~(rod1_sel & (~rod1_rd_pvld))))
    rod1_rd_prdy <= (((out_rdy & rodx_rd_en) & rod1_sel) & (~(rod0_sel & (~rod0_rd_pvld))))
    rod2_rd_prdy <= (((out_rdy & rodx_rd_en) & rod2_sel) & (~(rod3_sel & (~rod3_rd_pvld))))
    rod3_rd_prdy <= (((out_rdy & rodx_rd_en) & rod3_sel) & (~(rod2_sel & (~rod2_rd_pvld))))
    roc_rd_en <= (is_last_beat & (is_surf_end | cfg_mode_per_element))
    roc_rd_prdy <= (roc_rd_en & out_accept)
    size_of_beat <= mux(roc_rd_pvld, (roc_rd_pd.resize(32) + lit(1, width: 32)).resize(32), lit(0, width: 32)).resize(3)
    is_line_end <= is_last_w
    is_surf_end <= (is_line_end & is_last_h)
    is_cube_end <= (is_surf_end & is_last_c)
    size_of_width <= reg2dp_width
    is_last_w <= (count_w == size_of_width)
    is_last_h <= (count_h == reg2dp_height)
    size_of_surf <= mux(cfg_dp_8, cat(lit(0, width: 1), reg2dp_channel[12..3]), reg2dp_channel[12..2])
    is_last_c <= (count_c == size_of_surf)
    size_of_elem <= mux((cfg_dp_size_1byte | (~cfg_dp_8)), lit(1, width: 2), lit(2, width: 2))
    beat_cnt_nxt <= (beat_cnt.resize(3) + size_of_elem.resize(3)).resize(3)
    is_last_beat <= (beat_cnt_nxt == size_of_beat)
    rod_sel <= beat_cnt
    rod0_sel <= (beat_cnt == lit(0, width: 2))
    rod2_sel <= (beat_cnt == lit(2, width: 2))
    rod1_sel <= mux((cfg_dp_size_1byte | (~cfg_dp_8)), (beat_cnt == lit(1, width: 2)), (beat_cnt == lit(0, width: 2)))
    rod3_sel <= mux((cfg_dp_size_1byte | (~cfg_dp_8)), (beat_cnt == lit(3, width: 2)), (beat_cnt == lit(2, width: 2)))
    out_data_1bpe <= case_expr(rod_sel, {
      0 => rod0_rd_pd,
      1 => rod1_rd_pd,
      2 => rod2_rd_pd,
      3 => rod3_rd_pd
    }, default: lit(0, width: 64), width: 64)
    out_vld_1bpe <= case_expr(rod_sel, {
      0 => rod0_rd_pvld,
      1 => rod1_rd_pvld,
      2 => rod2_rd_pvld,
      3 => rod3_rd_pvld
    }, default: lit(0, width: 1), width: 1)
    out_data_2bpe <= case_expr(rod_sel, {
      0 => cat(rod1_rd_pd, rod0_rd_pd),
      2 => cat(rod3_rd_pd, rod2_rd_pd)
    }, default: lit(0, width: 128), width: 128)
    out_vld_2bpe <= case_expr(rod_sel, {
      0 => (rod1_rd_pvld & rod0_rd_pvld),
      2 => (rod3_rd_pvld & rod2_rd_pvld)
    }, default: lit(0, width: 1), width: 1)
    out_vld <= mux((cfg_dp_size_1byte | (~cfg_dp_8)), out_vld_1bpe, out_vld_2bpe)
    out_accept <= (out_vld & out_rdy)
    layer_end <= ((sdp_rdma2dp_valid & sdp_rdma2dp_ready) & sdp_rdma2dp_pd[128])
    rod0_rd_pd <= u_rod0_rod_rd_pd
    rod1_rd_pd <= u_rod1_rod_rd_pd
    rod2_rd_pd <= u_rod2_rod_rd_pd
    rod3_rd_pd <= u_rod3_rod_rd_pd
    roc_rd_pd <= u_roc_roc_rd_pd
    sdp_rdma2dp_pd <= pipe_p1_sdp_rdma2dp_pd
    out_data_1bpe_ext_15_0 <= cat(out_data_1bpe[7].replicate(8), out_data_1bpe[7..0])
    out_data_1bpe_ext_31_16 <= cat(out_data_1bpe[15].replicate(8), out_data_1bpe[15..8])
    out_data_1bpe_ext_47_32 <= cat(out_data_1bpe[23].replicate(8), out_data_1bpe[23..16])
    out_data_1bpe_ext_63_48 <= cat(out_data_1bpe[31].replicate(8), out_data_1bpe[31..24])
    out_data_1bpe_ext_79_64 <= cat(out_data_1bpe[39].replicate(8), out_data_1bpe[39..32])
    out_data_1bpe_ext_95_80 <= cat(out_data_1bpe[47].replicate(8), out_data_1bpe[47..40])
    out_data_1bpe_ext_111_96 <= cat(out_data_1bpe[55].replicate(8), out_data_1bpe[55..48])
    out_data_1bpe_ext_127_112 <= cat(out_data_1bpe[63].replicate(8), out_data_1bpe[63..56])
    out_data_1bpe_ext <= cat(
      out_data_1bpe_ext_127_112, out_data_1bpe_ext_111_96, out_data_1bpe_ext_95_80,
      out_data_1bpe_ext_79_64, out_data_1bpe_ext_63_48, out_data_1bpe_ext_47_32,
      out_data_1bpe_ext_31_16, out_data_1bpe_ext_15_0
    )
    out_pd_127_0 <= mux((~cfg_dp_8), cat(lit(0, width: 1).replicate(64), out_data_1bpe), mux(cfg_dp_size_1byte, out_data_1bpe_ext, out_data_2bpe))
    out_pd <= cat(is_cube_end, out_pd_127_0)
  end
end
