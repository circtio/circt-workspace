# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_READ_IG_arb.v:2 (fixed configuration)
class NvNvdlaMcifReadIgArb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_MCIF_READ_IG_arb"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :reg2dp_rd_weight0, width: 8
  input :reg2dp_rd_weight1, width: 8
  input :reg2dp_rd_weight2, width: 8
  input :reg2dp_rd_weight3, width: 8
  input :reg2dp_rd_weight4, width: 8
  input :reg2dp_rd_weight5, width: 8
  input :reg2dp_rd_weight6, width: 8
  input :bpt2arb_req0_valid
  output :bpt2arb_req0_ready
  input :bpt2arb_req0_pd, width: 43
  input :bpt2arb_req1_valid
  output :bpt2arb_req1_ready
  input :bpt2arb_req1_pd, width: 43
  input :bpt2arb_req2_valid
  output :bpt2arb_req2_ready
  input :bpt2arb_req2_pd, width: 43
  input :bpt2arb_req3_valid
  output :bpt2arb_req3_ready
  input :bpt2arb_req3_pd, width: 43
  input :bpt2arb_req4_valid
  output :bpt2arb_req4_ready
  input :bpt2arb_req4_pd, width: 43
  input :bpt2arb_req5_valid
  output :bpt2arb_req5_ready
  input :bpt2arb_req5_pd, width: 43
  input :bpt2arb_req6_valid
  output :bpt2arb_req6_ready
  input :bpt2arb_req6_pd, width: 43
  output :arb2spt_req_pd, width: 43
  output :arb2spt_req_valid
  input :arb2spt_req_ready

  wire :arb_src0_pd, width: 43
  wire :arb_src0_rdy
  wire :arb_src0_vld
  wire :arb_src1_pd, width: 43
  wire :arb_src1_rdy
  wire :arb_src1_vld
  wire :arb_src2_pd, width: 43
  wire :arb_src2_rdy
  wire :arb_src2_vld
  wire :arb_src3_pd, width: 43
  wire :arb_src3_rdy
  wire :arb_src3_vld
  wire :arb_src4_pd, width: 43
  wire :arb_src4_rdy
  wire :arb_src4_vld
  wire :arb_src5_pd, width: 43
  wire :arb_src5_rdy
  wire :arb_src5_vld
  wire :arb_src6_pd, width: 43
  wire :arb_src6_rdy
  wire :arb_src6_vld
  wire :arb_pd, width: 43
  wire :arb_out_pd, width: 43
  wire :arb_out_vld
  wire :arb_out_rdy
  wire :arb_gnt, width: 10
  wire :gnt_busy
  wire :src0_gnt
  wire :src0_req
  wire :src1_gnt
  wire :src1_req
  wire :src2_gnt
  wire :src2_req
  wire :src3_gnt
  wire :src3_req
  wire :src4_gnt
  wire :src4_req
  wire :src5_gnt
  wire :src5_req
  wire :src6_gnt
  wire :src6_req
  wire :src7_gnt
  wire :src7_req
  wire :src8_gnt
  wire :src8_req
  wire :src9_gnt
  wire :src9_req
  wire :wt0, width: 8
  wire :wt1, width: 8
  wire :wt2, width: 8
  wire :wt3, width: 8
  wire :wt4, width: 8
  wire :wt5, width: 8
  wire :wt6, width: 8
  wire :wt7, width: 8
  wire :wt8, width: 8
  wire :wt9, width: 8

  instance :pipe_p0, NvNvdlaMcifReadIgArbPipe
  port :nvdla_core_clk => [:pipe_p0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p0, :nvdla_core_rstn]
  port :bpt2arb_req0_pd => [:pipe_p0, :bpt2arb_req_pd]
  port :bpt2arb_req0_valid => [:pipe_p0, :bpt2arb_req_valid]
  port [:pipe_p0, :bpt2arb_req_ready] => :bpt2arb_req0_ready
  port [:pipe_p0, :arb_src_pd] => :arb_src0_pd
  port [:pipe_p0, :arb_src_vld] => :arb_src0_vld
  port :arb_src0_rdy => [:pipe_p0, :arb_src_rdy]

  instance :pipe_p1, NvNvdlaMcifReadIgArbPipe
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :bpt2arb_req1_pd => [:pipe_p1, :bpt2arb_req_pd]
  port :bpt2arb_req1_valid => [:pipe_p1, :bpt2arb_req_valid]
  port [:pipe_p1, :bpt2arb_req_ready] => :bpt2arb_req1_ready
  port [:pipe_p1, :arb_src_pd] => :arb_src1_pd
  port [:pipe_p1, :arb_src_vld] => :arb_src1_vld
  port :arb_src1_rdy => [:pipe_p1, :arb_src_rdy]

  instance :pipe_p2, NvNvdlaMcifReadIgArbPipe
  port :nvdla_core_clk => [:pipe_p2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p2, :nvdla_core_rstn]
  port :bpt2arb_req2_pd => [:pipe_p2, :bpt2arb_req_pd]
  port :bpt2arb_req2_valid => [:pipe_p2, :bpt2arb_req_valid]
  port [:pipe_p2, :bpt2arb_req_ready] => :bpt2arb_req2_ready
  port [:pipe_p2, :arb_src_pd] => :arb_src2_pd
  port [:pipe_p2, :arb_src_vld] => :arb_src2_vld
  port :arb_src2_rdy => [:pipe_p2, :arb_src_rdy]

  instance :pipe_p3, NvNvdlaMcifReadIgArbPipe
  port :nvdla_core_clk => [:pipe_p3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p3, :nvdla_core_rstn]
  port :bpt2arb_req3_pd => [:pipe_p3, :bpt2arb_req_pd]
  port :bpt2arb_req3_valid => [:pipe_p3, :bpt2arb_req_valid]
  port [:pipe_p3, :bpt2arb_req_ready] => :bpt2arb_req3_ready
  port [:pipe_p3, :arb_src_pd] => :arb_src3_pd
  port [:pipe_p3, :arb_src_vld] => :arb_src3_vld
  port :arb_src3_rdy => [:pipe_p3, :arb_src_rdy]

  instance :pipe_p4, NvNvdlaMcifReadIgArbPipe
  port :nvdla_core_clk => [:pipe_p4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p4, :nvdla_core_rstn]
  port :bpt2arb_req4_pd => [:pipe_p4, :bpt2arb_req_pd]
  port :bpt2arb_req4_valid => [:pipe_p4, :bpt2arb_req_valid]
  port [:pipe_p4, :bpt2arb_req_ready] => :bpt2arb_req4_ready
  port [:pipe_p4, :arb_src_pd] => :arb_src4_pd
  port [:pipe_p4, :arb_src_vld] => :arb_src4_vld
  port :arb_src4_rdy => [:pipe_p4, :arb_src_rdy]

  instance :pipe_p5, NvNvdlaMcifReadIgArbPipe
  port :nvdla_core_clk => [:pipe_p5, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p5, :nvdla_core_rstn]
  port :bpt2arb_req5_pd => [:pipe_p5, :bpt2arb_req_pd]
  port :bpt2arb_req5_valid => [:pipe_p5, :bpt2arb_req_valid]
  port [:pipe_p5, :bpt2arb_req_ready] => :bpt2arb_req5_ready
  port [:pipe_p5, :arb_src_pd] => :arb_src5_pd
  port [:pipe_p5, :arb_src_vld] => :arb_src5_vld
  port :arb_src5_rdy => [:pipe_p5, :arb_src_rdy]

  instance :pipe_p6, NvNvdlaMcifReadIgArbPipe
  port :nvdla_core_clk => [:pipe_p6, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p6, :nvdla_core_rstn]
  port :bpt2arb_req6_pd => [:pipe_p6, :bpt2arb_req_pd]
  port :bpt2arb_req6_valid => [:pipe_p6, :bpt2arb_req_valid]
  port [:pipe_p6, :bpt2arb_req_ready] => :bpt2arb_req6_ready
  port [:pipe_p6, :arb_src_pd] => :arb_src6_pd
  port [:pipe_p6, :arb_src_vld] => :arb_src6_vld
  port :arb_src6_rdy => [:pipe_p6, :arb_src_rdy]

  instance :u_read_ig_arb, ReadIgArb
  port :src0_req => [:u_read_ig_arb, :req0]
  port :src1_req => [:u_read_ig_arb, :req1]
  port :src2_req => [:u_read_ig_arb, :req2]
  port :src3_req => [:u_read_ig_arb, :req3]
  port :src4_req => [:u_read_ig_arb, :req4]
  port :src5_req => [:u_read_ig_arb, :req5]
  port :src6_req => [:u_read_ig_arb, :req6]
  port :src7_req => [:u_read_ig_arb, :req7]
  port :src8_req => [:u_read_ig_arb, :req8]
  port :src9_req => [:u_read_ig_arb, :req9]
  port :wt0 => [:u_read_ig_arb, :wt0]
  port :wt1 => [:u_read_ig_arb, :wt1]
  port :wt2 => [:u_read_ig_arb, :wt2]
  port :wt3 => [:u_read_ig_arb, :wt3]
  port :wt4 => [:u_read_ig_arb, :wt4]
  port :wt5 => [:u_read_ig_arb, :wt5]
  port :wt6 => [:u_read_ig_arb, :wt6]
  port :wt7 => [:u_read_ig_arb, :wt7]
  port :wt8 => [:u_read_ig_arb, :wt8]
  port :wt9 => [:u_read_ig_arb, :wt9]
  port :gnt_busy => [:u_read_ig_arb, :gnt_busy]
  port :nvdla_core_clk => [:u_read_ig_arb, :clk]
  port :nvdla_core_rstn => [:u_read_ig_arb, :reset_]
  port [:u_read_ig_arb, :gnt0] => :src0_gnt
  port [:u_read_ig_arb, :gnt1] => :src1_gnt
  port [:u_read_ig_arb, :gnt2] => :src2_gnt
  port [:u_read_ig_arb, :gnt3] => :src3_gnt
  port [:u_read_ig_arb, :gnt4] => :src4_gnt
  port [:u_read_ig_arb, :gnt5] => :src5_gnt
  port [:u_read_ig_arb, :gnt6] => :src6_gnt
  port [:u_read_ig_arb, :gnt7] => :src7_gnt
  port [:u_read_ig_arb, :gnt8] => :src8_gnt
  port [:u_read_ig_arb, :gnt9] => :src9_gnt

  instance :pipe_out, NvNvdlaMcifReadIgArbPipeOut
  port :nvdla_core_clk => [:pipe_out, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_out, :nvdla_core_rstn]
  port :arb_out_pd => [:pipe_out, :arb_out_pd]
  port :arb_out_vld => [:pipe_out, :arb_out_vld]
  port [:pipe_out, :arb_out_rdy] => :arb_out_rdy
  port [:pipe_out, :arb2spt_req_pd] => :arb2spt_req_pd
  port [:pipe_out, :arb2spt_req_valid] => :arb2spt_req_valid
  port :arb2spt_req_ready => [:pipe_out, :arb2spt_req_ready]

  behavior do
    src0_req <= arb_src0_vld
    arb_src0_rdy <= src0_gnt
    src1_req <= arb_src1_vld
    arb_src1_rdy <= src1_gnt
    src2_req <= arb_src2_vld
    arb_src2_rdy <= src2_gnt
    src3_req <= arb_src3_vld
    arb_src3_rdy <= src3_gnt
    src4_req <= arb_src4_vld
    arb_src4_rdy <= src4_gnt
    src5_req <= arb_src5_vld
    arb_src5_rdy <= src5_gnt
    src6_req <= arb_src6_vld
    arb_src6_rdy <= src6_gnt
    src7_req <= lit(0, width: 1)
    src8_req <= lit(0, width: 1)
    src9_req <= lit(0, width: 1)
    wt0 <= reg2dp_rd_weight0
    wt1 <= reg2dp_rd_weight1
    wt2 <= reg2dp_rd_weight2
    wt3 <= reg2dp_rd_weight3
    wt4 <= reg2dp_rd_weight4
    wt5 <= reg2dp_rd_weight5
    wt6 <= reg2dp_rd_weight6
    wt7 <= lit(0, width: 8)
    wt8 <= lit(0, width: 8)
    wt9 <= lit(0, width: 8)
    _arb_pd_1 = mux((lit(1, width: 1) == src5_gnt), arb_src5_pd, mux((lit(1, width: 1) == src6_gnt), arb_src6_pd, lit(0, width: 43)))
    _arb_pd_2 = mux((lit(1, width: 1) == src3_gnt), arb_src3_pd, mux((lit(1, width: 1) == src4_gnt), arb_src4_pd, _arb_pd_1))
    _arb_pd_3 = mux((lit(1, width: 1) == src1_gnt), arb_src1_pd, mux((lit(1, width: 1) == src2_gnt), arb_src2_pd, _arb_pd_2))
    arb_pd <= mux((lit(1, width: 1) == src0_gnt), arb_src0_pd, _arb_pd_3)
    arb_gnt <= cat(
      src9_gnt, src8_gnt, src7_gnt, src6_gnt, src5_gnt, src4_gnt, src3_gnt, src2_gnt, src1_gnt,
      src0_gnt
    )
    arb_out_vld <= reduce_or(arb_gnt)
    gnt_busy <= (~arb_out_rdy)
    arb_out_pd <= arb_pd
  end
end
