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

# ao486/memory/memory_write.v:31 (fixed configuration)
class MemoryWrite < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "memory_write"
  end

  STATE_IDLE = 0
  STATE_FIRST_WAIT = 1
  STATE_SECOND = 2

  input :clk
  input :rst_n
  input :wr_reset
  input :write_do
  output :write_done
  output :write_page_fault
  output :write_ac_fault
  input :write_cpl, width: 2
  input :write_address, width: 32
  input :write_length, width: 3
  input :write_lock
  input :write_rmw
  input :write_data, width: 32
  output :tlbwrite_do
  input :tlbwrite_done
  input :tlbwrite_page_fault
  input :tlbwrite_ac_fault
  output :tlbwrite_cpl, width: 2
  output :tlbwrite_address, width: 32
  output :tlbwrite_length, width: 3
  output :tlbwrite_length_full, width: 3
  output :tlbwrite_lock
  output :tlbwrite_rmw
  output :tlbwrite_data, width: 32

  wire :state, width: 2
  wire :buffer, width: 24
  wire :length_2_reg, width: 3
  wire :address_2_reg, width: 32
  wire :reset_waiting
  wire :page_fault
  wire :ac_fault
  wire :left_in_line, width: 5
  wire :length_1, width: 3
  wire :length_2, width: 3
  wire :address_2, width: 32
  wire :_unused_ok
  wire :cond_0
  wire :cond_1
  wire :cond_2
  wire :cond_3
  wire :cond_4
  wire :cond_5
  wire :cond_6
  wire :cond_7
  wire :cond_8
  wire :cond_9
  wire :cond_10
  wire :cond_11
  wire :buffer_to_reg, width: 24
  wire :address_2_reg_to_reg, width: 32
  wire :length_2_reg_to_reg, width: 3
  wire :state_to_reg, width: 2

  sequential clock: :clk do
    _reset_waiting_1 = mux((wr_reset & (state != lit(STATE_IDLE, width: 2))), lit(1, width: 1), mux((state == lit(STATE_IDLE, width: 2)), lit(0, width: 1), reset_waiting))
    reset_waiting <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _reset_waiting_1)
  end

  sequential clock: :clk do
    _page_fault_2 = mux(wr_reset, lit(0, width: 1), mux((tlbwrite_page_fault & (~reset_waiting)), lit(1, width: 1), page_fault))
    page_fault <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _page_fault_2)
  end

  sequential clock: :clk do
    _ac_fault_3 = mux(wr_reset, lit(0, width: 1), mux((tlbwrite_ac_fault & (~reset_waiting)), lit(1, width: 1), ac_fault))
    ac_fault <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _ac_fault_3)
  end

  sequential clock: :clk do
    buffer <= mux((rst_n == lit(0, width: 1)), lit(0, width: 24), buffer_to_reg)
  end

  sequential clock: :clk do
    address_2_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), address_2_reg_to_reg)
  end

  sequential clock: :clk do
    length_2_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 3), length_2_reg_to_reg)
  end

  sequential clock: :clk do
    state <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), state_to_reg)
  end

  behavior do
    write_page_fault <= (tlbwrite_page_fault | page_fault)
    write_ac_fault <= (tlbwrite_ac_fault | ac_fault)
    left_in_line <= (lit(16, width: 5) - cat(lit(0, width: 1), write_address[3..0]))
    length_1 <= mux(left_in_line.uge(cat(lit(0, width: 2), write_length)), write_length, left_in_line[2..0])
    length_2 <= (write_length - length_1)
    address_2 <= (cat(write_address[31..4], lit(0, width: 4)) + lit(16, width: 32)).resize(32)
    tlbwrite_cpl <= write_cpl
    tlbwrite_length_full <= write_length
    tlbwrite_lock <= write_lock
    tlbwrite_rmw <= write_rmw
    _unused_ok <= reduce_and(cat(lit(0, width: 1), address_2[3..0], lit(0, width: 1)))
    cond_0 <= (state == lit(STATE_IDLE, width: 2))
    cond_1 <= (length_1 == lit(1, width: 3))
    cond_2 <= (length_1 == lit(2, width: 3))
    cond_3 <= (((write_do & (~wr_reset)) & (~write_page_fault)) & (~write_ac_fault))
    cond_4 <= (state == lit(STATE_FIRST_WAIT, width: 2))
    cond_5 <= (tlbwrite_page_fault | tlbwrite_ac_fault)
    cond_6 <= (tlbwrite_done & (length_2_reg != lit(0, width: 3)))
    cond_7 <= tlbwrite_done
    cond_8 <= (reset_waiting == lit(0, width: 1))
    cond_9 <= (state == lit(STATE_SECOND, width: 2))
    cond_10 <= ((tlbwrite_page_fault | tlbwrite_ac_fault) | tlbwrite_done)
    cond_11 <= (tlbwrite_done & (reset_waiting == lit(0, width: 1)))
    _buffer_to_reg_4 = mux(((cond_0 & (~cond_1)) & cond_2), cat(lit(0, width: 8), write_data[31..16]), mux(((cond_0 & (~cond_1)) & (~cond_2)), cat(lit(0, width: 16), write_data[31..24]), buffer))
    buffer_to_reg <= mux((cond_0 & cond_1), write_data[31..8], _buffer_to_reg_4)
    address_2_reg_to_reg <= mux(cond_0, cat(address_2[31..4], lit(0, width: 4)), address_2_reg)
    length_2_reg_to_reg <= mux(cond_0, length_2, length_2_reg)
    _state_to_reg_5 = mux((((cond_4 & (~cond_5)) & (~cond_6)) & cond_7), lit(STATE_IDLE, width: 2), mux((cond_9 & cond_10), lit(STATE_IDLE, width: 2), state))
    _state_to_reg_6 = mux((cond_4 & cond_5), lit(STATE_IDLE, width: 2), mux(((cond_4 & (~cond_5)) & cond_6), lit(STATE_SECOND, width: 2), _state_to_reg_5))
    state_to_reg <= mux((cond_0 & cond_3), lit(STATE_FIRST_WAIT, width: 2), _state_to_reg_6)
    write_done <= mux(((((cond_4 & (~cond_5)) & (~cond_6)) & cond_7) & cond_8), lit(1, width: 1), (cond_9 & cond_11))
    tlbwrite_do <= mux((cond_0 & cond_3), lit(1, width: 1), mux(cond_4, lit(1, width: 1), cond_9))
    tlbwrite_address <= mux(cond_0, write_address, mux(cond_4, write_address, mux(cond_9, address_2_reg, lit(0, width: 32))))
    tlbwrite_length <= mux(cond_0, length_1, mux(cond_4, length_1, mux(cond_9, length_2_reg, lit(0, width: 3))))
    tlbwrite_data <= mux(cond_0, write_data, mux(cond_4, write_data, mux(cond_9, cat(lit(0, width: 8), buffer), lit(0, width: 32))))
  end
end
