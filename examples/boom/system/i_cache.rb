# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/ICache.sv:64 (fixed configuration)
class ICache < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "ICache"
  end

  input :clock
  input :reset
  input :auto_master_out_a_ready
  output :auto_master_out_a_valid
  output :auto_master_out_a_bits_address, width: 32
  input :auto_master_out_d_valid
  input :auto_master_out_d_bits_opcode, width: 3
  input :auto_master_out_d_bits_size, width: 4
  input :auto_master_out_d_bits_data, width: 64
  input :io_req_valid
  input :io_req_bits_addr, width: 39
  input :io_s1_paddr, width: 32
  input :io_s1_kill
  input :io_s2_kill
  output :io_resp_valid
  output :io_resp_bits_data, width: 64
  input :io_invalidate
  output :io_perf_acquire

  wire :masterNodeOut_a_valid
  wire :readEnable
  wire :writeEnable
  wire :readEnable_0
  wire :writeEnable_0
  wire :readEnable_1
  wire :writeEnable_1
  wire :readEnable_2
  wire :wen
  wire :tag_array_MPORT_mask_3
  wire :tag_array_MPORT_mask_2
  wire :tag_array_MPORT_mask_1
  wire :tag_array_MPORT_mask_0
  wire :tag_array_tag_rdata_en
  wire :_tag_rdata_T, width: 6
  wire :io_req_ready
  wire :_dataArrayWay_3_RW0_rdata, width: 64
  wire :_dataArrayWay_2_RW0_rdata, width: 64
  wire :_dataArrayWay_1_RW0_rdata, width: 64
  wire :_dataArrayWay_0_RW0_rdata, width: 64
  wire :_tag_array_RW0_rdata, width: 80
  wire :_repl_way_prng_io_out_0
  wire :_repl_way_prng_io_out_1
  wire :s0_valid
  wire :s1_valid
  wire :s2_valid
  wire :s2_hit
  wire :invalidated
  wire :refill_valid
  wire :refill_fire
  wire :s2_miss_REG
  wire :s2_miss
  wire :refill_paddr, width: 32
  wire :refill_one_beat
  wire :_r_beats1_decode_T, width: 27
  wire :r_beats1, width: 9
  wire :r_counter, width: 9
  wire :_r_counter1_T, width: 9
  wire :refill_cnt, width: 9
  wire :refill_done
  wire :repl_way, width: 2
  wire :vb_array, width: 256
  wire :_s1_vb_T_1, width: 256
  wire :s1_tag_hit_0
  wire :_s1_vb_T_3, width: 256
  wire :s1_tag_hit_1
  wire :_s1_vb_T_5, width: 256
  wire :s1_tag_hit_2
  wire :_s1_vb_T_7, width: 256
  wire :s1_tag_hit_3
  wire :_mem_idx_T_9, width: 9
  wire :s2_dout_0_REG, width: 64
  wire :s2_dout_1_REG, width: 64
  wire :s2_dout_2_REG, width: 64
  wire :s2_dout_3_REG, width: 64
  wire :s2_tag_hit_0
  wire :s2_tag_hit_1
  wire :s2_tag_hit_2
  wire :s2_tag_hit_3
  wire :_vb_array_T_3, width: 256
  wire :tag_array_RW0_addr, width: 6
  wire :tag_array_RW0_en
  wire :tag_array_RW0_wdata, width: 80
  wire :tag_array_RW0_wmask, width: 4
  wire :dataArrayWay_0_RW0_addr, width: 9
  wire :dataArrayWay_0_RW0_en
  wire :dataArrayWay_1_RW0_addr, width: 9
  wire :dataArrayWay_1_RW0_en
  wire :dataArrayWay_2_RW0_addr, width: 9
  wire :dataArrayWay_2_RW0_en
  wire :dataArrayWay_3_RW0_addr, width: 9
  wire :dataArrayWay_3_RW0_en

  instance :repl_way_prng, MaxPeriodFibonacciLfsr
  port :clock => [:repl_way_prng, :clock]
  port :reset => [:repl_way_prng, :reset]
  port :refill_fire => [:repl_way_prng, :io_increment]
  port [:repl_way_prng, :io_out_0] => :_repl_way_prng_io_out_0
  port [:repl_way_prng, :io_out_1] => :_repl_way_prng_io_out_1

  instance :tag_array, TagArray0
  port :tag_array_RW0_addr => [:tag_array, :RW0_addr]
  port :tag_array_RW0_en => [:tag_array, :RW0_en]
  port :clock => [:tag_array, :RW0_clk]
  port :refill_one_beat => [:tag_array, :RW0_wmode]
  port :tag_array_RW0_wdata => [:tag_array, :RW0_wdata]
  port [:tag_array, :RW0_rdata] => :_tag_array_RW0_rdata
  port :tag_array_RW0_wmask => [:tag_array, :RW0_wmask]

  instance :dataArrayWay_0, DataArrayWay0
  port :dataArrayWay_0_RW0_addr => [:dataArrayWay_0, :RW0_addr]
  port :dataArrayWay_0_RW0_en => [:dataArrayWay_0, :RW0_en]
  port :clock => [:dataArrayWay_0, :RW0_clk]
  port :refill_one_beat => [:dataArrayWay_0, :RW0_wmode]
  port :auto_master_out_d_bits_data => [:dataArrayWay_0, :RW0_wdata]
  port [:dataArrayWay_0, :RW0_rdata] => :_dataArrayWay_0_RW0_rdata

  instance :dataArrayWay_1, DataArrayWay1
  port :dataArrayWay_1_RW0_addr => [:dataArrayWay_1, :RW0_addr]
  port :dataArrayWay_1_RW0_en => [:dataArrayWay_1, :RW0_en]
  port :clock => [:dataArrayWay_1, :RW0_clk]
  port :refill_one_beat => [:dataArrayWay_1, :RW0_wmode]
  port :auto_master_out_d_bits_data => [:dataArrayWay_1, :RW0_wdata]
  port [:dataArrayWay_1, :RW0_rdata] => :_dataArrayWay_1_RW0_rdata

  instance :dataArrayWay_2, DataArrayWay2
  port :dataArrayWay_2_RW0_addr => [:dataArrayWay_2, :RW0_addr]
  port :dataArrayWay_2_RW0_en => [:dataArrayWay_2, :RW0_en]
  port :clock => [:dataArrayWay_2, :RW0_clk]
  port :refill_one_beat => [:dataArrayWay_2, :RW0_wmode]
  port :auto_master_out_d_bits_data => [:dataArrayWay_2, :RW0_wdata]
  port [:dataArrayWay_2, :RW0_rdata] => :_dataArrayWay_2_RW0_rdata

  instance :dataArrayWay_3, DataArrayWay3
  port :dataArrayWay_3_RW0_addr => [:dataArrayWay_3, :RW0_addr]
  port :dataArrayWay_3_RW0_en => [:dataArrayWay_3, :RW0_en]
  port :clock => [:dataArrayWay_3, :RW0_clk]
  port :refill_one_beat => [:dataArrayWay_3, :RW0_wmode]
  port :auto_master_out_d_bits_data => [:dataArrayWay_3, :RW0_wdata]
  port [:dataArrayWay_3, :RW0_rdata] => :_dataArrayWay_3_RW0_rdata

  sequential clock: :clock do
    s1_valid <= s0_valid
    s2_valid <= (s1_valid & (~io_s1_kill))
    s2_hit <= (((s1_tag_hit_0 | s1_tag_hit_1) | s1_tag_hit_2) | s1_tag_hit_3)
    invalidated <= (refill_valid & (io_invalidate | invalidated))
    s2_miss_REG <= refill_valid
    refill_paddr <= mux((s1_valid & (~(refill_valid | s2_miss))), io_s1_paddr, refill_paddr)
    s2_dout_0_REG <= _dataArrayWay_0_RW0_rdata
    s2_dout_1_REG <= _dataArrayWay_1_RW0_rdata
    s2_dout_2_REG <= _dataArrayWay_2_RW0_rdata
    s2_dout_3_REG <= _dataArrayWay_3_RW0_rdata
    s2_tag_hit_0 <= s1_tag_hit_0
    s2_tag_hit_1 <= s1_tag_hit_1
    s2_tag_hit_2 <= s1_tag_hit_2
    s2_tag_hit_3 <= s1_tag_hit_3
    refill_valid <= mux(reset, lit(0, width: 1), ((~refill_done) & (refill_fire | refill_valid)))
    _r_counter_1 = mux(auto_master_out_d_valid, mux((r_counter == lit(0, width: 9)), r_beats1, _r_counter1_T), r_counter)
    r_counter <= mux(reset, lit(0, width: 9), _r_counter_1)
    _vb_array_2 = mux((refill_done & (~invalidated)), (vb_array | _vb_array_T_3), (~((~vb_array) | _vb_array_T_3)))
    vb_array <= mux(reset, lit(0, width: 256), mux(io_invalidate, lit(0, width: 256), mux(refill_one_beat, _vb_array_2, vb_array)))
  end

  behavior do
    s0_valid <= (io_req_ready & io_req_valid)
    refill_fire <= (auto_master_out_a_ready & masterNodeOut_a_valid)
    s2_miss <= ((s2_valid & (~s2_hit)) & (~s2_miss_REG))
    refill_one_beat <= (auto_master_out_d_valid & auto_master_out_d_bits_opcode[0])
    io_req_ready <= (~refill_one_beat)
    _r_beats1_decode_T <= (lit(0xfff, width: 27) << auto_master_out_d_bits_size)
    r_beats1 <= mux(auto_master_out_d_bits_opcode[0], (~_r_beats1_decode_T[11..3]), lit(0, width: 9))
    _r_counter1_T <= (r_counter - lit(1, width: 9))
    refill_cnt <= (r_beats1 & (~_r_counter1_T))
    refill_done <= (refill_one_beat & ((r_counter == lit(1, width: 9)) | (r_beats1 == lit(0, width: 9))))
    repl_way <= cat(_repl_way_prng_io_out_1, _repl_way_prng_io_out_0)
    _tag_rdata_T <= io_req_bits_addr[11..6]
    tag_array_tag_rdata_en <= ((~refill_done) & s0_valid)
    tag_array_MPORT_mask_0 <= (~reduce_or(repl_way))
    tag_array_MPORT_mask_1 <= (repl_way == lit(1, width: 2))
    tag_array_MPORT_mask_2 <= (repl_way == lit(2, width: 2))
    tag_array_MPORT_mask_3 <= reduce_and(repl_way)
    _s1_vb_T_1 <= (vb_array >> io_s1_paddr[11..6])
    s1_tag_hit_0 <= (_s1_vb_T_1[0] & (_tag_array_RW0_rdata[19..0] == io_s1_paddr[31..12]))
    _s1_vb_T_3 <= (vb_array >> cat(lit(1, width: 250), io_s1_paddr[11..6]))
    s1_tag_hit_1 <= (_s1_vb_T_3[0] & (_tag_array_RW0_rdata[39..20] == io_s1_paddr[31..12]))
    _s1_vb_T_5 <= (vb_array >> cat(lit(2, width: 250), io_s1_paddr[11..6]))
    s1_tag_hit_2 <= (_s1_vb_T_5[0] & (_tag_array_RW0_rdata[59..40] == io_s1_paddr[31..12]))
    _s1_vb_T_7 <= (vb_array >> cat(lit(3, width: 250), io_s1_paddr[11..6]))
    s1_tag_hit_3 <= (_s1_vb_T_7[0] & (_tag_array_RW0_rdata[79..60] == io_s1_paddr[31..12]))
    wen <= ((refill_one_beat & (~invalidated)) & (~reduce_or(repl_way)))
    _mem_idx_T_9 <= cat(refill_paddr[11..6], lit(0, width: 3))
    readEnable_2 <= ((~wen) & s0_valid)
    writeEnable_1 <= ((refill_one_beat & (~invalidated)) & (repl_way == lit(1, width: 2)))
    readEnable_1 <= ((~writeEnable_1) & s0_valid)
    writeEnable_0 <= ((refill_one_beat & (~invalidated)) & (repl_way == lit(2, width: 2)))
    readEnable_0 <= ((~writeEnable_0) & s0_valid)
    writeEnable <= ((refill_one_beat & (~invalidated)) & reduce_and(repl_way))
    readEnable <= ((~writeEnable) & s0_valid)
    masterNodeOut_a_valid <= ((s2_miss & (~refill_valid)) & (~io_s2_kill))
    _vb_array_T_3 <= (lit(1, width: 256) << cat(lit(0, width: 248), _repl_way_prng_io_out_1, _repl_way_prng_io_out_0, refill_paddr[11..6]))
    auto_master_out_a_valid <= masterNodeOut_a_valid
    auto_master_out_a_bits_address <= cat(refill_paddr[31..6], lit(0, width: 6))
    io_resp_valid <= (s2_valid & s2_hit)
    _io_resp_bits_data_3 = (mux(s2_tag_hit_0, s2_dout_0_REG, lit(0, width: 64)) | mux(s2_tag_hit_1, s2_dout_1_REG, lit(0, width: 64)))
    io_resp_bits_data <= ((_io_resp_bits_data_3 | mux(s2_tag_hit_2, s2_dout_2_REG, lit(0, width: 64))) | mux(s2_tag_hit_3, s2_dout_3_REG, lit(0, width: 64)))
    io_perf_acquire <= refill_fire
    tag_array_RW0_addr <= mux(refill_done, refill_paddr[11..6], _tag_rdata_T)
    tag_array_RW0_en <= (tag_array_tag_rdata_en | refill_done)
    tag_array_RW0_wdata <= refill_paddr[31..12].replicate(4)
    tag_array_RW0_wmask <= cat(
      tag_array_MPORT_mask_3, tag_array_MPORT_mask_2, tag_array_MPORT_mask_1, tag_array_MPORT_mask_0
    )
    dataArrayWay_0_RW0_addr <= mux(refill_one_beat, (_mem_idx_T_9 | refill_cnt), io_req_bits_addr[11..3])
    dataArrayWay_0_RW0_en <= (readEnable_2 | wen)
    dataArrayWay_1_RW0_addr <= mux(refill_one_beat, (_mem_idx_T_9 | refill_cnt), io_req_bits_addr[11..3])
    dataArrayWay_1_RW0_en <= (readEnable_1 | writeEnable_1)
    dataArrayWay_2_RW0_addr <= mux(refill_one_beat, (_mem_idx_T_9 | refill_cnt), io_req_bits_addr[11..3])
    dataArrayWay_2_RW0_en <= (readEnable_0 | writeEnable_0)
    dataArrayWay_3_RW0_addr <= mux(refill_one_beat, (_mem_idx_T_9 | refill_cnt), io_req_bits_addr[11..3])
    dataArrayWay_3_RW0_en <= (readEnable | writeEnable)
  end
end
