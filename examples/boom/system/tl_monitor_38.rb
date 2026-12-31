# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/TLMonitor_38.sv:64 (fixed configuration)
class TlMonitor38 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "TLMonitor_38"
  end

  input :clock
  input :reset
  input :io_in_a_ready
  input :io_in_a_valid
  input :io_in_a_bits_opcode, width: 3
  input :io_in_a_bits_param, width: 3
  input :io_in_a_bits_size, width: 4
  input :io_in_a_bits_source, width: 2
  input :io_in_a_bits_address, width: 32
  input :io_in_a_bits_mask, width: 8
  input :io_in_b_ready
  input :io_in_b_valid
  input :io_in_b_bits_opcode, width: 3
  input :io_in_b_bits_param, width: 2
  input :io_in_b_bits_size, width: 4
  input :io_in_b_bits_source, width: 2
  input :io_in_b_bits_address, width: 32
  input :io_in_b_bits_mask, width: 8
  input :io_in_b_bits_corrupt
  input :io_in_c_ready
  input :io_in_c_valid
  input :io_in_c_bits_opcode, width: 3
  input :io_in_c_bits_param, width: 3
  input :io_in_c_bits_size, width: 4
  input :io_in_c_bits_source, width: 2
  input :io_in_c_bits_address, width: 32
  input :io_in_d_ready
  input :io_in_d_valid
  input :io_in_d_bits_opcode, width: 3
  input :io_in_d_bits_param, width: 2
  input :io_in_d_bits_size, width: 4
  input :io_in_d_bits_source, width: 2
  input :io_in_d_bits_sink, width: 3
  input :io_in_d_bits_denied
  input :io_in_d_bits_corrupt
  input :io_in_e_ready
  input :io_in_e_valid
  input :io_in_e_bits_sink, width: 3

  wire :_plusarg_reader_1_out, width: 32
  wire :_plusarg_reader_out, width: 32
  wire :_GEN, width: 27
  wire :_GEN_0, width: 27
  wire :_a_first_T_1
  wire :a_first_counter, width: 9
  wire :opcode, width: 3
  wire :sv_param, width: 3
  wire :size, width: 4
  wire :source, width: 2
  wire :address, width: 32
  wire :_d_first_T_3
  wire :d_first_counter, width: 9
  wire :opcode_1, width: 3
  wire :param_1, width: 2
  wire :size_1, width: 4
  wire :source_1, width: 2
  wire :sink, width: 3
  wire :denied
  wire :b_first_counter, width: 9
  wire :opcode_2, width: 3
  wire :param_2, width: 2
  wire :size_2, width: 4
  wire :source_2, width: 2
  wire :address_1, width: 32
  wire :_c_first_T_1
  wire :c_first_counter, width: 9
  wire :opcode_3, width: 3
  wire :param_3, width: 3
  wire :size_3, width: 4
  wire :source_3, width: 2
  wire :address_2, width: 32
  wire :inflight, width: 4
  wire :inflight_opcodes, width: 16
  wire :inflight_sizes, width: 32
  wire :a_first_counter_1, width: 9
  wire :a_first_1
  wire :d_first_counter_1, width: 9
  wire :d_first_1
  wire :_GEN_1, width: 4
  wire :_GEN_2
  wire :d_release_ack
  wire :_GEN_3
  wire :_GEN_4, width: 4
  wire :watchdog, width: 32
  wire :inflight_1, width: 4
  wire :inflight_sizes_1, width: 32
  wire :c_first_counter_1, width: 9
  wire :c_first_1
  wire :d_first_counter_2, width: 9
  wire :d_first_2
  wire :_GEN_5
  wire :_GEN_6, width: 4
  wire :_GEN_7
  wire :watchdog_1, width: 32
  wire :inflight_2, width: 8
  wire :d_first_counter_3, width: 9
  wire :d_first_3
  wire :_GEN_8
  wire :_GEN_9, width: 8
  wire :d_set, width: 8
  wire :_GEN_10
  wire :_GEN_11, width: 8
  wire :_a_first_beats1_decode_T_3, width: 27
  wire :_d_first_beats1_decode_T_9, width: 27
  wire :_c_first_beats1_decode_T_3, width: 27
  wire :_GEN_115
  wire :_GEN_116, width: 47
  wire :_GEN_117
  wire :_d_opcodes_clr_T_5, width: 47
  wire :_a_opcodes_set_T_1, width: 35
  wire :_d_sizes_clr_T_5, width: 47
  wire :_a_sizes_set_T_1, width: 36
  wire :_d_sizes_clr_T_11, width: 47
  wire :_c_sizes_set_T_1, width: 36
  wire :b_first_done

  instance :plusarg_reader, PlusargReader
  port [:plusarg_reader, :out] => :_plusarg_reader_out

  instance :plusarg_reader_1, PlusargReader
  port [:plusarg_reader_1, :out] => :_plusarg_reader_1_out

  sequential clock: :clock do
    _a_first_counter_1 = mux(reduce_or(a_first_counter), (a_first_counter - lit(1, width: 9)), mux(io_in_a_bits_opcode[2], lit(0, width: 9), (~_a_first_beats1_decode_T_3[11..3])))
    a_first_counter <= mux(reset, lit(0, width: 9), mux(_a_first_T_1, _a_first_counter_1, a_first_counter))
    _d_first_counter_2 = mux(reduce_or(d_first_counter), (d_first_counter - lit(1, width: 9)), mux(io_in_d_bits_opcode[0], (~_d_first_beats1_decode_T_9[11..3]), lit(0, width: 9)))
    d_first_counter <= mux(reset, lit(0, width: 9), mux(_d_first_T_3, _d_first_counter_2, d_first_counter))
    _b_first_counter_3 = mux(b_first_done, mux(reduce_or(b_first_counter), (b_first_counter - lit(1, width: 9)), lit(0, width: 9)), b_first_counter)
    b_first_counter <= mux(reset, lit(0, width: 9), _b_first_counter_3)
    _c_first_counter_4 = mux(reduce_or(c_first_counter), (c_first_counter - lit(1, width: 9)), mux(io_in_c_bits_opcode[0], (~_c_first_beats1_decode_T_3[11..3]), lit(0, width: 9)))
    c_first_counter <= mux(reset, lit(0, width: 9), mux(_c_first_T_1, _c_first_counter_4, c_first_counter))
    _inflight_5 = ((inflight | mux(_GEN_2, (lit(1, width: 4) << _GEN_1), lit(0, width: 4))) & (~mux(_GEN_115, (lit(1, width: 4) << _GEN_4), lit(0, width: 4))))
    inflight <= mux(reset, lit(0, width: 4), _inflight_5)
    _inflight_opcodes_6 = ((inflight_opcodes | mux(_GEN_2, _a_opcodes_set_T_1[15..0], lit(0, width: 16))) & (~mux(_GEN_115, _d_opcodes_clr_T_5[15..0], lit(0, width: 16))))
    inflight_opcodes <= mux(reset, lit(0, width: 16), _inflight_opcodes_6)
    _inflight_sizes_7 = ((inflight_sizes | mux(_GEN_2, _a_sizes_set_T_1[31..0], lit(0, width: 32))) & (~mux(_GEN_115, _d_sizes_clr_T_5[31..0], lit(0, width: 32))))
    inflight_sizes <= mux(reset, lit(0, width: 32), _inflight_sizes_7)
    _a_first_counter_1_8 = mux(a_first_1, mux(io_in_a_bits_opcode[2], lit(0, width: 9), (~_a_first_beats1_decode_T_3[11..3])), (a_first_counter_1 - lit(1, width: 9)))
    a_first_counter_1 <= mux(reset, lit(0, width: 9), mux(_a_first_T_1, _a_first_counter_1_8, a_first_counter_1))
    _d_first_counter_1_9 = mux(d_first_1, mux(io_in_d_bits_opcode[0], (~_d_first_beats1_decode_T_9[11..3]), lit(0, width: 9)), (d_first_counter_1 - lit(1, width: 9)))
    d_first_counter_1 <= mux(reset, lit(0, width: 9), mux(_d_first_T_3, _d_first_counter_1_9, d_first_counter_1))
    _watchdog_10 = mux((_a_first_T_1 | _d_first_T_3), lit(0, width: 32), (watchdog + lit(1, width: 32)).resize(32))
    watchdog <= mux(reset, lit(0, width: 32), _watchdog_10)
    _inflight_1_11 = ((inflight_1 | mux(_GEN_7, (lit(1, width: 4) << _GEN_6), lit(0, width: 4))) & (~mux(_GEN_117, (lit(1, width: 4) << _GEN_4), lit(0, width: 4))))
    inflight_1 <= mux(reset, lit(0, width: 4), _inflight_1_11)
    _inflight_sizes_1_12 = ((inflight_sizes_1 | mux(_GEN_7, _c_sizes_set_T_1[31..0], lit(0, width: 32))) & (~mux(_GEN_117, _d_sizes_clr_T_11[31..0], lit(0, width: 32))))
    inflight_sizes_1 <= mux(reset, lit(0, width: 32), _inflight_sizes_1_12)
    _c_first_counter_1_13 = mux(c_first_1, mux(io_in_c_bits_opcode[0], (~_c_first_beats1_decode_T_3[11..3]), lit(0, width: 9)), (c_first_counter_1 - lit(1, width: 9)))
    c_first_counter_1 <= mux(reset, lit(0, width: 9), mux(_c_first_T_1, _c_first_counter_1_13, c_first_counter_1))
    _d_first_counter_2_14 = mux(d_first_2, mux(io_in_d_bits_opcode[0], (~_d_first_beats1_decode_T_9[11..3]), lit(0, width: 9)), (d_first_counter_2 - lit(1, width: 9)))
    d_first_counter_2 <= mux(reset, lit(0, width: 9), mux(_d_first_T_3, _d_first_counter_2_14, d_first_counter_2))
    _watchdog_1_15 = mux((_c_first_T_1 | _d_first_T_3), lit(0, width: 32), (watchdog_1 + lit(1, width: 32)).resize(32))
    watchdog_1 <= mux(reset, lit(0, width: 32), _watchdog_1_15)
    inflight_2 <= mux(reset, lit(0, width: 8), ((inflight_2 | d_set) & (~mux(_GEN_10, (lit(1, width: 8) << _GEN_11), lit(0, width: 8)))))
    _d_first_counter_3_16 = mux(d_first_3, mux(io_in_d_bits_opcode[0], (~_d_first_beats1_decode_T_9[11..3]), lit(0, width: 9)), (d_first_counter_3 - lit(1, width: 9)))
    d_first_counter_3 <= mux(reset, lit(0, width: 9), mux(_d_first_T_3, _d_first_counter_3_16, d_first_counter_3))
    opcode <= mux((_a_first_T_1 & (~reduce_or(a_first_counter))), io_in_a_bits_opcode, opcode)
    sv_param <= mux((_a_first_T_1 & (~reduce_or(a_first_counter))), io_in_a_bits_param, sv_param)
    size <= mux((_a_first_T_1 & (~reduce_or(a_first_counter))), io_in_a_bits_size, size)
    source <= mux((_a_first_T_1 & (~reduce_or(a_first_counter))), io_in_a_bits_source, source)
    address <= mux((_a_first_T_1 & (~reduce_or(a_first_counter))), io_in_a_bits_address, address)
    opcode_1 <= mux((_d_first_T_3 & (~reduce_or(d_first_counter))), io_in_d_bits_opcode, opcode_1)
    param_1 <= mux((_d_first_T_3 & (~reduce_or(d_first_counter))), io_in_d_bits_param, param_1)
    size_1 <= mux((_d_first_T_3 & (~reduce_or(d_first_counter))), io_in_d_bits_size, size_1)
    source_1 <= mux((_d_first_T_3 & (~reduce_or(d_first_counter))), io_in_d_bits_source, source_1)
    sink <= mux((_d_first_T_3 & (~reduce_or(d_first_counter))), io_in_d_bits_sink, sink)
    denied <= mux((_d_first_T_3 & (~reduce_or(d_first_counter))), io_in_d_bits_denied, denied)
    opcode_2 <= mux((b_first_done & (~reduce_or(b_first_counter))), io_in_b_bits_opcode, opcode_2)
    param_2 <= mux((b_first_done & (~reduce_or(b_first_counter))), io_in_b_bits_param, param_2)
    size_2 <= mux((b_first_done & (~reduce_or(b_first_counter))), io_in_b_bits_size, size_2)
    source_2 <= mux((b_first_done & (~reduce_or(b_first_counter))), io_in_b_bits_source, source_2)
    address_1 <= mux((b_first_done & (~reduce_or(b_first_counter))), io_in_b_bits_address, address_1)
    opcode_3 <= mux((_c_first_T_1 & (~reduce_or(c_first_counter))), io_in_c_bits_opcode, opcode_3)
    param_3 <= mux((_c_first_T_1 & (~reduce_or(c_first_counter))), io_in_c_bits_param, param_3)
    size_3 <= mux((_c_first_T_1 & (~reduce_or(c_first_counter))), io_in_c_bits_size, size_3)
    source_3 <= mux((_c_first_T_1 & (~reduce_or(c_first_counter))), io_in_c_bits_source, source_3)
    address_2 <= mux((_c_first_T_1 & (~reduce_or(c_first_counter))), io_in_c_bits_address, address_2)
  end

  behavior do
    _GEN <= cat(lit(0, width: 23), io_in_a_bits_size)
    _GEN_0 <= cat(lit(0, width: 23), io_in_c_bits_size)
    _a_first_T_1 <= (io_in_a_ready & io_in_a_valid)
    _d_first_T_3 <= (io_in_d_ready & io_in_d_valid)
    _c_first_T_1 <= (io_in_c_ready & io_in_c_valid)
    a_first_1 <= (a_first_counter_1 == lit(0, width: 9))
    d_first_1 <= (d_first_counter_1 == lit(0, width: 9))
    _GEN_1 <= cat(lit(0, width: 2), io_in_a_bits_source)
    _GEN_2 <= (_a_first_T_1 & a_first_1)
    d_release_ack <= (io_in_d_bits_opcode == lit(6, width: 3))
    _GEN_3 <= (io_in_d_bits_opcode != lit(6, width: 3))
    _GEN_4 <= cat(lit(0, width: 2), io_in_d_bits_source)
    c_first_1 <= (c_first_counter_1 == lit(0, width: 9))
    d_first_2 <= (d_first_counter_2 == lit(0, width: 9))
    _GEN_5 <= (io_in_c_bits_opcode[2] & io_in_c_bits_opcode[1])
    _GEN_6 <= cat(lit(0, width: 2), io_in_c_bits_source)
    _GEN_7 <= ((_c_first_T_1 & c_first_1) & _GEN_5)
    d_first_3 <= (d_first_counter_3 == lit(0, width: 9))
    _GEN_8 <= (((_d_first_T_3 & d_first_3) & io_in_d_bits_opcode[2]) & (~io_in_d_bits_opcode[1]))
    _GEN_9 <= cat(lit(0, width: 5), io_in_d_bits_sink)
    d_set <= mux(_GEN_8, (lit(1, width: 8) << _GEN_9), lit(0, width: 8))
    _GEN_10 <= (io_in_e_ready & io_in_e_valid)
    _GEN_11 <= cat(lit(0, width: 5), io_in_e_bits_sink)
    _a_first_beats1_decode_T_3 <= (lit(0xfff, width: 27) << _GEN)
    _d_first_beats1_decode_T_9 <= (lit(0xfff, width: 27) << io_in_d_bits_size)
    _c_first_beats1_decode_T_3 <= (lit(0xfff, width: 27) << _GEN_0)
    _GEN_115 <= ((_d_first_T_3 & d_first_1) & _GEN_3)
    _GEN_116 <= cat(lit(0, width: 42), io_in_d_bits_source, lit(0, width: 3))
    _GEN_117 <= ((_d_first_T_3 & d_first_2) & d_release_ack)
    _d_opcodes_clr_T_5 <= (lit(15, width: 47) << cat(lit(0, width: 43), io_in_d_bits_source, lit(0, width: 2)))
    __a_opcodes_set_t_1_17 = cat(
      lit(0, width: 31), mux(_GEN_2, cat(io_in_a_bits_opcode, lit(1, width: 1)), lit(0, width: 4))
    )
    _a_opcodes_set_T_1 <= (__a_opcodes_set_t_1_17 << cat(lit(0, width: 31), io_in_a_bits_source, lit(0, width: 2)))
    _d_sizes_clr_T_5 <= (lit(255, width: 47) << _GEN_116)
    _a_sizes_set_T_1 <= (cat(lit(0, width: 31), mux(_GEN_2, cat(io_in_a_bits_size, lit(1, width: 1)), lit(0, width: 5))) << cat(lit(0, width: 31), io_in_a_bits_source, lit(0, width: 3)))
    _d_sizes_clr_T_11 <= (lit(255, width: 47) << _GEN_116)
    _c_sizes_set_T_1 <= (cat(lit(0, width: 31), mux(_GEN_7, cat(io_in_c_bits_size, lit(1, width: 1)), lit(0, width: 5))) << cat(lit(0, width: 31), io_in_c_bits_source, lit(0, width: 3)))
    b_first_done <= (io_in_b_ready & io_in_b_valid)
  end
end
