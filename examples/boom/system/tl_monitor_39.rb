# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/TLMonitor_39.sv:64 (fixed configuration)
class TlMonitor39 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "TLMonitor_39"
  end

  input :clock
  input :reset
  input :io_in_a_ready
  input :io_in_a_valid
  input :io_in_a_bits_address, width: 32
  input :io_in_d_valid
  input :io_in_d_bits_opcode, width: 3
  input :io_in_d_bits_param, width: 2
  input :io_in_d_bits_size, width: 4
  input :io_in_d_bits_sink, width: 3
  input :io_in_d_bits_denied
  input :io_in_d_bits_corrupt

  wire :_plusarg_reader_1_out, width: 32
  wire :_plusarg_reader_out, width: 32
  wire :_a_first_T_1
  wire :a_first_counter, width: 9
  wire :address, width: 32
  wire :d_first_counter, width: 9
  wire :opcode_1, width: 3
  wire :param_1, width: 2
  wire :size_1, width: 4
  wire :sink, width: 3
  wire :denied
  wire :inflight, width: 2
  wire :inflight_opcodes, width: 4
  wire :inflight_sizes, width: 8
  wire :a_first_counter_1, width: 9
  wire :a_first_1
  wire :d_first_counter_1, width: 9
  wire :d_first_1
  wire :a_set
  wire :_GEN
  wire :_GEN_0
  wire :d_clr
  wire :watchdog, width: 32
  wire :inflight_1, width: 2
  wire :inflight_sizes_1, width: 8
  wire :d_first_counter_2, width: 9
  wire :d_first_2
  wire :d_clr_1
  wire :watchdog_1, width: 32
  wire :_d_first_beats1_decode_T_6, width: 27

  instance :plusarg_reader, PlusargReader
  port [:plusarg_reader, :out] => :_plusarg_reader_out

  instance :plusarg_reader_1, PlusargReader
  port [:plusarg_reader_1, :out] => :_plusarg_reader_1_out

  sequential clock: :clock do
    _a_first_counter_1 = mux(_a_first_T_1, mux(reduce_or(a_first_counter), (a_first_counter - lit(1, width: 9)), lit(0, width: 9)), a_first_counter)
    a_first_counter <= mux(reset, lit(0, width: 9), _a_first_counter_1)
    _d_first_counter_2 = mux(reduce_or(d_first_counter), (d_first_counter - lit(1, width: 9)), mux(io_in_d_bits_opcode[0], (~_d_first_beats1_decode_T_6[11..3]), lit(0, width: 9)))
    d_first_counter <= mux(reset, lit(0, width: 9), mux(io_in_d_valid, _d_first_counter_2, d_first_counter))
    inflight <= mux(reset, lit(0, width: 2), cat(lit(0, width: 1), ((inflight[0] | a_set) & (~d_clr))))
    inflight_opcodes <= mux(reset, lit(0, width: 4), ((inflight_opcodes | mux(a_set, lit(9, width: 4), lit(0, width: 4))) & (~d_clr.replicate(4))))
    _inflight_sizes_3 = mux(a_set, cat(lit(0, width: 3), mux(a_set, lit(13, width: 5), lit(0, width: 5))), lit(0, width: 8))
    inflight_sizes <= mux(reset, lit(0, width: 8), ((inflight_sizes | _inflight_sizes_3) & (~d_clr.replicate(8))))
    _a_first_counter_1_4 = mux(_a_first_T_1, mux(a_first_1, lit(0, width: 9), (a_first_counter_1 - lit(1, width: 9))), a_first_counter_1)
    a_first_counter_1 <= mux(reset, lit(0, width: 9), _a_first_counter_1_4)
    _d_first_counter_1_5 = mux(d_first_1, mux(io_in_d_bits_opcode[0], (~_d_first_beats1_decode_T_6[11..3]), lit(0, width: 9)), (d_first_counter_1 - lit(1, width: 9)))
    d_first_counter_1 <= mux(reset, lit(0, width: 9), mux(io_in_d_valid, _d_first_counter_1_5, d_first_counter_1))
    _watchdog_6 = mux((_a_first_T_1 | io_in_d_valid), lit(0, width: 32), (watchdog + lit(1, width: 32)).resize(32))
    watchdog <= mux(reset, lit(0, width: 32), _watchdog_6)
    inflight_1 <= mux(reset, lit(0, width: 2), cat(lit(0, width: 1), (inflight_1[0] & (~d_clr_1))))
    inflight_sizes_1 <= mux(reset, lit(0, width: 8), (inflight_sizes_1 & (~d_clr_1.replicate(8))))
    _d_first_counter_2_7 = mux(d_first_2, mux(io_in_d_bits_opcode[0], (~_d_first_beats1_decode_T_6[11..3]), lit(0, width: 9)), (d_first_counter_2 - lit(1, width: 9)))
    d_first_counter_2 <= mux(reset, lit(0, width: 9), mux(io_in_d_valid, _d_first_counter_2_7, d_first_counter_2))
    watchdog_1 <= mux(reset, lit(0, width: 32), mux(io_in_d_valid, lit(0, width: 32), (watchdog_1 + lit(1, width: 32)).resize(32)))
    address <= mux((_a_first_T_1 & (~reduce_or(a_first_counter))), io_in_a_bits_address, address)
    opcode_1 <= mux((io_in_d_valid & (~reduce_or(d_first_counter))), io_in_d_bits_opcode, opcode_1)
    param_1 <= mux((io_in_d_valid & (~reduce_or(d_first_counter))), io_in_d_bits_param, param_1)
    size_1 <= mux((io_in_d_valid & (~reduce_or(d_first_counter))), io_in_d_bits_size, size_1)
    sink <= mux((io_in_d_valid & (~reduce_or(d_first_counter))), io_in_d_bits_sink, sink)
    denied <= mux((io_in_d_valid & (~reduce_or(d_first_counter))), io_in_d_bits_denied, denied)
  end

  behavior do
    _a_first_T_1 <= (io_in_a_ready & io_in_a_valid)
    a_first_1 <= (a_first_counter_1 == lit(0, width: 9))
    d_first_1 <= (d_first_counter_1 == lit(0, width: 9))
    a_set <= (_a_first_T_1 & a_first_1)
    _GEN <= (io_in_d_valid & d_first_1)
    _GEN_0 <= (io_in_d_bits_opcode != lit(6, width: 3))
    d_clr <= (_GEN & _GEN_0)
    d_first_2 <= (d_first_counter_2 == lit(0, width: 9))
    d_clr_1 <= ((io_in_d_valid & d_first_2) & (io_in_d_bits_opcode == lit(6, width: 3)))
    _d_first_beats1_decode_T_6 <= (lit(0xfff, width: 27) << io_in_d_bits_size)
  end
end
