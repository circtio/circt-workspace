# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BoomWritebackUnit.sv:46 (fixed configuration)
class BoomWritebackUnit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BoomWritebackUnit"
  end

  input :clock
  input :reset
  output :io_req_ready
  input :io_req_valid
  input :io_req_bits_tag, width: 20
  input :io_req_bits_idx, width: 6
  input :io_req_bits_param, width: 3
  input :io_req_bits_way_en, width: 4
  input :io_req_bits_voluntary
  input :io_meta_read_ready
  output :io_meta_read_valid
  output :io_meta_read_bits_idx, width: 6
  output :io_meta_read_bits_tag, width: 20
  output :io_resp
  output :io_idx_valid
  output :io_idx_bits, width: 6
  input :io_data_req_ready
  output :io_data_req_valid
  output :io_data_req_bits_way_en, width: 4
  output :io_data_req_bits_addr, width: 12
  input :io_data_resp, width: 64
  input :io_mem_grant
  input :io_release_ready
  output :io_release_valid
  output :io_release_bits_opcode, width: 3
  output :io_release_bits_param, width: 3
  output :io_release_bits_address, width: 32
  output :io_release_bits_data, width: 64
  input :io_lsu_release_ready
  output :io_lsu_release_valid
  output :io_lsu_release_bits_address, width: 32

  wire :req_tag, width: 20
  wire :req_idx, width: 6
  wire :req_param, width: 3
  wire :req_way_en, width: 4
  wire :req_voluntary
  wire :state, width: 3
  wire :r1_data_req_fired
  wire :r2_data_req_fired
  wire :r1_data_req_cnt, width: 4
  wire :r2_data_req_cnt, width: 4
  wire :data_req_cnt, width: 4
  wire :wb_buffer_0, width: 64
  wire :wb_buffer_1, width: 64
  wire :wb_buffer_2, width: 64
  wire :wb_buffer_3, width: 64
  wire :wb_buffer_4, width: 64
  wire :wb_buffer_5, width: 64
  wire :wb_buffer_6, width: 64
  wire :wb_buffer_7, width: 64
  wire :acked
  wire :r_address, width: 32
  wire :_GEN, width: 512
  wire :io_req_ready_0
  wire :_GEN_0
  wire :io_data_req_valid_0
  wire :_GEN_1
  wire :_GEN_2
  wire :io_lsu_release_valid_0
  wire :_GEN_3
  wire :_GEN_4
  wire :io_release_valid_0
  wire :_GEN_5
  wire :_GEN_6
  wire :_GEN_7
  wire :_GEN_8
  wire :_GEN_9

  sequential clock: :clock do
    req_tag <= mux(_GEN_7, io_req_bits_tag, req_tag)
    req_idx <= mux(_GEN_7, io_req_bits_idx, req_idx)
    req_param <= mux(_GEN_7, io_req_bits_param, req_param)
    req_way_en <= mux(_GEN_7, io_req_bits_way_en, req_way_en)
    req_voluntary <= mux(_GEN_7, io_req_bits_voluntary, req_voluntary)
    r1_data_req_cnt <= mux(_GEN_8, r1_data_req_cnt, mux(_GEN_9, data_req_cnt, lit(0, width: 4)))
    r2_data_req_cnt <= mux(_GEN_8, r2_data_req_cnt, r1_data_req_cnt)
    _wb_buffer_0_1 = (io_req_ready_0 | (~((_GEN_0 & r2_data_req_fired) & (r2_data_req_cnt[2..0] == lit(0, width: 3)))))
    wb_buffer_0 <= mux(_wb_buffer_0_1, wb_buffer_0, io_data_resp)
    _wb_buffer_1_2 = (io_req_ready_0 | (~((_GEN_0 & r2_data_req_fired) & (r2_data_req_cnt[2..0] == lit(1, width: 3)))))
    wb_buffer_1 <= mux(_wb_buffer_1_2, wb_buffer_1, io_data_resp)
    _wb_buffer_2_3 = (io_req_ready_0 | (~((_GEN_0 & r2_data_req_fired) & (r2_data_req_cnt[2..0] == lit(2, width: 3)))))
    wb_buffer_2 <= mux(_wb_buffer_2_3, wb_buffer_2, io_data_resp)
    _wb_buffer_3_4 = (io_req_ready_0 | (~((_GEN_0 & r2_data_req_fired) & (r2_data_req_cnt[2..0] == lit(3, width: 3)))))
    wb_buffer_3 <= mux(_wb_buffer_3_4, wb_buffer_3, io_data_resp)
    _wb_buffer_4_5 = (io_req_ready_0 | (~((_GEN_0 & r2_data_req_fired) & (r2_data_req_cnt[2..0] == lit(4, width: 3)))))
    wb_buffer_4 <= mux(_wb_buffer_4_5, wb_buffer_4, io_data_resp)
    _wb_buffer_5_6 = (io_req_ready_0 | (~((_GEN_0 & r2_data_req_fired) & (r2_data_req_cnt[2..0] == lit(5, width: 3)))))
    wb_buffer_5 <= mux(_wb_buffer_5_6, wb_buffer_5, io_data_resp)
    _wb_buffer_6_7 = (io_req_ready_0 | (~((_GEN_0 & r2_data_req_fired) & (r2_data_req_cnt[2..0] == lit(6, width: 3)))))
    wb_buffer_6 <= mux(_wb_buffer_6_7, wb_buffer_6, io_data_resp)
    wb_buffer_7 <= mux((io_req_ready_0 | (~((_GEN_0 & r2_data_req_fired) & reduce_and(r2_data_req_cnt[2..0])))), wb_buffer_7, io_data_resp)
    _state_8 = mux(_GEN_3, mux(((data_req_cnt == lit(7, width: 4)) & _GEN_5), cat(req_voluntary, lit(0, width: 2)), state), mux((_GEN_6 & acked), lit(0, width: 3), state))
    _state_9 = mux(_GEN_2, mux((io_lsu_release_ready & io_lsu_release_valid_0), lit(3, width: 3), state), _state_8)
    _state_10 = mux(io_req_ready_0, mux(_GEN_7, lit(1, width: 3), state), mux(_GEN_0, mux((r2_data_req_fired & _GEN_1), lit(2, width: 3), state), _state_9))
    state <= mux(reset, lit(0, width: 3), _state_10)
    r1_data_req_fired <= mux(reset, lit(0, width: 1), mux(_GEN_8, r1_data_req_fired, _GEN_9))
    r2_data_req_fired <= mux(reset, lit(0, width: 1), mux(_GEN_8, r2_data_req_fired, r1_data_req_fired))
    _data_req_cnt_11 = mux((r2_data_req_fired & _GEN_1), lit(0, width: 4), mux(_GEN_9, (data_req_cnt + lit(1, width: 4)).resize(4), data_req_cnt))
    _data_req_cnt_12 = mux(_GEN_0, _data_req_cnt_11, mux((_GEN_2 | (~_GEN_5)), data_req_cnt, (data_req_cnt + lit(1, width: 4)).resize(4)))
    data_req_cnt <= mux(reset, lit(0, width: 4), mux(io_req_ready_0, mux(_GEN_7, lit(0, width: 4), data_req_cnt), _data_req_cnt_12))
    _acked_13 = mux(io_req_ready_0, ((~_GEN_7) & acked), mux((~_GEN_4), mux(_GEN_3, (io_mem_grant | acked), ((_GEN_6 & io_mem_grant) | acked)), acked))
    acked <= mux(reset, lit(0, width: 1), _acked_13)
  end

  behavior do
    r_address <= cat(req_tag, req_idx, lit(0, width: 6))
    _GEN <= cat(
      wb_buffer_7, wb_buffer_6, wb_buffer_5, wb_buffer_4, wb_buffer_3, wb_buffer_2, wb_buffer_1,
      wb_buffer_0
    )
    io_req_ready_0 <= (state == lit(0, width: 3))
    _GEN_0 <= (state == lit(1, width: 3))
    io_data_req_valid_0 <= (((~io_req_ready_0) & _GEN_0) & (~data_req_cnt[3]))
    _GEN_1 <= (r2_data_req_cnt == lit(7, width: 4))
    _GEN_2 <= (state == lit(2, width: 3))
    io_lsu_release_valid_0 <= ((~(io_req_ready_0 | _GEN_0)) & _GEN_2)
    _GEN_3 <= (state == lit(3, width: 3))
    _GEN_4 <= (_GEN_0 | _GEN_2)
    io_release_valid_0 <= (((~(io_req_ready_0 | _GEN_4)) & _GEN_3) & (~data_req_cnt[3]))
    _GEN_5 <= (io_release_ready & io_release_valid_0)
    _GEN_6 <= (state == lit(4, width: 3))
    _GEN_7 <= (io_req_ready_0 & io_req_valid)
    _GEN_8 <= (io_req_ready_0 | (~_GEN_0))
    _GEN_9 <= ((io_data_req_ready & io_data_req_valid_0) & io_meta_read_ready)
    io_req_ready <= io_req_ready_0
    io_meta_read_valid <= io_data_req_valid_0
    io_meta_read_bits_idx <= req_idx
    io_meta_read_bits_tag <= req_tag
    io_resp <= ((((~io_req_ready_0) & _GEN_0) & r2_data_req_fired) & _GEN_1)
    io_idx_valid <= reduce_or(state)
    io_idx_bits <= req_idx
    io_data_req_valid <= io_data_req_valid_0
    io_data_req_bits_way_en <= req_way_en
    io_data_req_bits_addr <= cat(req_idx, data_req_cnt[2..0], lit(0, width: 3))
    io_release_valid <= io_release_valid_0
    io_release_bits_opcode <= cat(lit(1, width: 1), req_voluntary, lit(1, width: 1))
    io_release_bits_param <= req_param
    io_release_bits_address <= r_address
    io_release_bits_data <= (_GEN >> (data_req_cnt[2..0].resize(10) * lit(64, width: 10)).resize(10))[63..0]
    io_lsu_release_valid <= io_lsu_release_valid_0
    io_lsu_release_bits_address <= r_address
  end
end
