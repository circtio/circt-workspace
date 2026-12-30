# frozen_string_literal: true

# /*
#  * Copyright (c) 2014, Aleksander Osman
#  * All rights reserved.
#  *
#  * Redistribution and use in source and binary forms, with or without
#  * modification, are permitted provided that the following conditions are met:
#  *
#  * * Redistributions of source code must retain the above copyright notice, this
#  *   list of conditions and the following disclaimer.
#  *
#  * * Redistributions in binary form must reproduce the above copyright notice,
#  *   this list of conditions and the following disclaimer in the documentation
#  *   and/or other materials provided with the distribution.
#  *
#  * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
#  * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
#  * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
#  * DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
#  * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
#  * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
#  * SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
#  * CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
#  * OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
#  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
#  */

# ao486/memory/memory_read.v:31 (fixed configuration)
class MemoryRead < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "memory_read"
  end

  STATE_IDLE = 0
  STATE_SECOND = 3
  STATE_WAIT = 1
  STATE_FIRST = 2

  input :clk
  input :rst_n
  input :rd_reset
  input :read_do
  output :read_done
  output :read_page_fault
  output :read_ac_fault
  input :read_cpl, width: 2
  input :read_address, width: 32
  input :read_length, width: 4
  input :read_lock
  input :read_rmw
  output :read_data, width: 64
  output :tlbread_do
  input :tlbread_done
  input :tlbread_page_fault
  input :tlbread_ac_fault
  input :tlbread_retry
  output :tlbread_cpl, width: 2
  output :tlbread_address, width: 32
  output :tlbread_length, width: 4
  output :tlbread_length_full, width: 4
  output :tlbread_lock
  output :tlbread_rmw
  input :tlbread_data, width: 64

  wire :state, width: 2
  wire :buffer, width: 56
  wire :length_2_reg, width: 4
  wire :address_2_reg, width: 32
  wire :reset_waiting
  wire :read_done_next
  wire :read_data_next, width: 64
  wire :merged, width: 64
  wire :left_in_line, width: 5
  wire :length_1, width: 4
  wire :length_2, width: 4
  wire :address_2, width: 32
  wire :length_1_save, width: 4

  sequential clock: :clk do
    length_1_save <= length_1
  end

  sequential clock: :clk do
    _reset_waiting_1 = mux((rd_reset & (state != lit(STATE_IDLE, width: 2))), lit(1, width: 1), mux((state == lit(STATE_IDLE, width: 2)), lit(0, width: 1), reset_waiting))
    reset_waiting <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _reset_waiting_1)
  end

  sequential clock: :clk do
    _read_page_fault_2 = mux(rd_reset, lit(0, width: 1), mux((tlbread_page_fault & (~reset_waiting)), lit(1, width: 1), read_page_fault))
    read_page_fault <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _read_page_fault_2)
  end

  sequential clock: :clk do
    _read_ac_fault_3 = mux(rd_reset, lit(0, width: 1), mux((tlbread_ac_fault & (~reset_waiting)), lit(1, width: 1), read_ac_fault))
    read_ac_fault <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _read_ac_fault_3)
  end

  sequential clock: :clk do
    _state_4 = mux(((((read_do & (~read_done_next)) & (~rd_reset)) & (~read_page_fault)) & (~read_ac_fault)), mux((length_2 == lit(0, width: 4)), lit(STATE_WAIT, width: 2), lit(STATE_FIRST, width: 2)), state)
    _state_5 = mux(((tlbread_page_fault | tlbread_ac_fault) | (tlbread_retry & reset_waiting)), lit(STATE_IDLE, width: 2), mux(tlbread_done, lit(STATE_IDLE, width: 2), state))
    _state_6 = mux(((tlbread_page_fault | tlbread_ac_fault) | (tlbread_retry & reset_waiting)), lit(STATE_IDLE, width: 2), mux(tlbread_done, lit(STATE_SECOND, width: 2), state))
    _state_7 = mux((((tlbread_page_fault | tlbread_ac_fault) | tlbread_done) | (tlbread_retry & reset_waiting)), lit(STATE_IDLE, width: 2), state)
    _state_8 = case_expr(state, {
      STATE_IDLE => _state_4,
      STATE_WAIT => _state_5,
      STATE_FIRST => _state_6
    }, default: _state_7, width: 2)
    state <= mux((~rst_n), lit(STATE_IDLE, width: 2), _state_8)
    _read_done_next_9 = case_expr(state, {
      STATE_IDLE => lit(0, width: 1),
      STATE_WAIT => lit(0, width: 1),
      STATE_FIRST => lit(0, width: 1)
    }, default: ((tlbread_done & (rd_reset == lit(0, width: 1))) & (reset_waiting == lit(0, width: 1))), width: 1)
    read_done_next <= mux((~rst_n), read_done_next, _read_done_next_9)
    length_2_reg <= mux((~rst_n), length_2_reg, mux((state == lit(STATE_IDLE, width: 2)), length_2, length_2_reg))
    _address_2_reg_10 = mux((state == lit(STATE_IDLE, width: 2)), cat(address_2[31..4], lit(0, width: 4)), address_2_reg)
    address_2_reg <= mux((~rst_n), address_2_reg, _address_2_reg_10)
    _read_data_next_11 = mux(((tlbread_page_fault | tlbread_ac_fault) | (tlbread_retry & reset_waiting)), read_data_next, mux(tlbread_done, tlbread_data, read_data_next))
    _read_data_next_12 = mux(((tlbread_done & (rd_reset == lit(0, width: 1))) & (reset_waiting == lit(0, width: 1))), merged, read_data_next)
    _read_data_next_13 = case_expr(state, {
      STATE_IDLE => read_data_next,
      STATE_WAIT => _read_data_next_11,
      STATE_FIRST => read_data_next
    }, default: _read_data_next_12, width: 64)
    read_data_next <= mux((~rst_n), read_data_next, _read_data_next_13)
    _buffer_14 = mux(((tlbread_page_fault | tlbread_ac_fault) | (tlbread_retry & reset_waiting)), buffer, mux(tlbread_done, tlbread_data[55..0], buffer))
    _buffer_15 = case_expr(state, {
      STATE_IDLE => buffer,
      STATE_WAIT => buffer,
      STATE_FIRST => _buffer_14
    }, default: buffer, width: 56)
    buffer <= mux((~rst_n), buffer, _buffer_15)
  end

  behavior do
    left_in_line <= (lit(16, width: 5) - cat(lit(0, width: 1), read_address[3..0]))
    length_1 <= mux(left_in_line.uge(cat(lit(0, width: 1), read_length)), read_length, left_in_line[3..0])
    length_2 <= (read_length - length_1)
    address_2 <= (cat(read_address[31..4], lit(0, width: 4)) + lit(16, width: 32)).resize(32)
    tlbread_cpl <= read_cpl
    tlbread_length_full <= read_length
    tlbread_lock <= read_lock
    tlbread_rmw <= read_rmw
    merged <= case_expr(length_1_save, {
      1 => cat(tlbread_data[55..0], buffer[7..0]),
      2 => cat(tlbread_data[47..0], buffer[15..0]),
      3 => cat(tlbread_data[39..0], buffer[23..0]),
      4 => cat(tlbread_data[31..0], buffer[31..0]),
      5 => cat(tlbread_data[23..0], buffer[39..0]),
      6 => cat(tlbread_data[15..0], buffer[47..0])
    }, default: cat(tlbread_data[7..0], buffer), width: 64)
    tlbread_address <= mux((state == lit(STATE_SECOND, width: 2)), address_2_reg, read_address)
    tlbread_length <= mux((state == lit(STATE_SECOND, width: 2)), length_2_reg, length_1)
    _tlbread_do_16 = (((((state == lit(STATE_IDLE, width: 2)) & read_do) & (~read_done_next)) & (~rd_reset)) & (~read_page_fault))
    _tlbread_do_17 = case_expr(state, {
      STATE_WAIT => lit(1, width: 1),
      STATE_FIRST => lit(1, width: 1)
    }, default: (state == lit(STATE_SECOND, width: 2)), width: 1)
    tlbread_do <= mux((_tlbread_do_16 & (~read_ac_fault)), lit(1, width: 1), _tlbread_do_17)
    _read_done_18 = ((state == lit(STATE_WAIT, width: 2)) & (~((tlbread_page_fault | tlbread_ac_fault) | (tlbread_retry & reset_waiting))))
    read_done <= mux((((_read_done_18 & tlbread_done) & (~rd_reset)) & (~reset_waiting)), lit(1, width: 1), read_done_next)
    read_data <= mux((state == lit(STATE_WAIT, width: 2)), tlbread_data, read_data_next)
  end
end
