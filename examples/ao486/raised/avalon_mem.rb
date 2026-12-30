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

# ao486/memory/avalon_mem.v:31 (fixed configuration)
class AvalonMem < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "avalon_mem"
  end

  STATE_READ_DMA = 5
  STATE_WRITE_DMA = 4
  STATE_IDLE = 0
  STATE_READ = 2
  STATE_READ_CODE = 3
  STATE_WRITE = 1

  input :clk
  input :rst_n
  input :writeburst_do
  output :writeburst_done
  input :writeburst_address, width: 32
  input :writeburst_length, width: 3
  input :writeburst_data_in, width: 32
  input :readburst_do
  output :readburst_done
  input :readburst_address, width: 32
  input :readburst_length, width: 4
  output :readburst_data_out, width: 96
  input :readcode_do
  output :readcode_done
  input :readcode_address, width: 32
  output :readcode_partial, width: 32
  output :snoop_addr, width: 26
  output :snoop_data, width: 32
  output :snoop_be, width: 4
  output :snoop_we
  output :avm_address, width: 30
  output :avm_writedata, width: 32
  output :avm_byteenable, width: 4
  output :avm_burstcount, width: 4
  output :avm_write
  output :avm_read
  input :avm_waitrequest
  input :avm_readdatavalid
  input :avm_readdata, width: 32
  input :dma_address, width: 24
  input :dma_16bit
  input :dma_write
  input :dma_writedata, width: 16
  input :dma_read
  output :dma_readdata, width: 16
  output :dma_readdatavalid
  output :dma_waitrequest

  wire :bus_0, width: 32
  wire :bus_1, width: 32
  wire :save_readburst, width: 2
  wire :counter, width: 3
  wire :state, width: 3
  wire :byteenable_next, width: 4
  wire :writeaddr_next, width: 30
  wire :writedata_next, width: 32
  wire :readburst_dword_length, width: 2
  wire :readburst_data, width: 96
  wire :readaddrmux, width: 2
  wire :len_be, width: 7
  wire :read_burst_byteenable, width: 4
  wire :writeburst_dword_length, width: 2
  wire :writeburst_byteenable_0, width: 4
  wire :writeburst_byteenable_1, width: 4
  wire :writeburst_data, width: 56
  wire :dma_start

  sequential clock: :clk do
    _state_1 = mux(dma_write, lit(STATE_WRITE_DMA, width: 3), mux(dma_read, lit(STATE_READ_DMA, width: 3), state))
    _state_2 = mux(readburst_do, lit(STATE_READ, width: 3), mux(readcode_do, lit(STATE_READ_CODE, width: 3), _state_1))
    _state_3 = mux(writeburst_do, mux((writeburst_dword_length > lit(1, width: 2)), lit(STATE_WRITE, width: 3), state), _state_2)
    _state_4 = mux(avm_readdatavalid, mux((counter == lit(0, width: 3)), lit(STATE_IDLE, width: 3), state), state)
    _state_5 = case_expr(state, {
      STATE_IDLE => mux((~avm_waitrequest), _state_3, state),
      STATE_WRITE => mux((~avm_waitrequest), lit(STATE_IDLE, width: 3), state),
      STATE_READ => mux(avm_readdatavalid, mux((~reduce_or(counter)), lit(STATE_IDLE, width: 3), state), state),
      STATE_READ_CODE => _state_4,
      STATE_WRITE_DMA => lit(STATE_IDLE, width: 3),
      STATE_READ_DMA => mux(avm_readdatavalid, lit(STATE_IDLE, width: 3), state)
    }, default: state, width: 3)
    state <= mux((~rst_n), lit(STATE_IDLE, width: 3), _state_5)
    readaddrmux <= mux((~rst_n), readaddrmux, mux((state == lit(STATE_IDLE, width: 3)), readburst_address[1..0], readaddrmux))
    _writedata_next_6 = mux((~avm_waitrequest), mux(writeburst_do, cat(lit(0, width: 8), writeburst_data[55..32]), writedata_next), writedata_next)
    writedata_next <= mux((~rst_n), writedata_next, mux((state == lit(STATE_IDLE, width: 3)), _writedata_next_6, writedata_next))
    _byteenable_next_7 = mux((~avm_waitrequest), mux(writeburst_do, writeburst_byteenable_1, byteenable_next), byteenable_next)
    byteenable_next <= mux((~rst_n), byteenable_next, mux((state == lit(STATE_IDLE, width: 3)), _byteenable_next_7, byteenable_next))
    _writeaddr_next_8 = mux((~avm_waitrequest), mux(writeburst_do, (writeburst_address[31..2] + lit(1, width: 30)).resize(30), writeaddr_next), writeaddr_next)
    writeaddr_next <= mux((~rst_n), writeaddr_next, mux((state == lit(STATE_IDLE, width: 3)), _writeaddr_next_8, writeaddr_next))
    _counter_9 = mux(readburst_do, (readburst_dword_length.resize(3) - lit(1, width: 3)), mux(readcode_do, lit(7, width: 3), counter))
    _counter_10 = case_expr(state, {
      STATE_IDLE => mux((~avm_waitrequest), mux(writeburst_do, counter, _counter_9), counter),
      STATE_WRITE => counter,
      STATE_READ => mux(avm_readdatavalid, (counter - lit(1, width: 3)), counter),
      STATE_READ_CODE => mux(avm_readdatavalid, (counter - lit(1, width: 3)), counter)
    }, default: counter, width: 3)
    counter <= mux((~rst_n), counter, _counter_10)
    _save_readburst_11 = mux((~avm_waitrequest), mux(writeburst_do, save_readburst, mux(readburst_do, readburst_dword_length, save_readburst)), save_readburst)
    save_readburst <= mux((~rst_n), save_readburst, mux((state == lit(STATE_IDLE, width: 3)), _save_readburst_11, save_readburst))
    _bus_1_12 = mux(((counter == lit(2, width: 3)) | (save_readburst == lit(2, width: 2))), avm_readdata, bus_1)
    _bus_1_13 = case_expr(state, {
      STATE_IDLE => bus_1,
      STATE_WRITE => bus_1,
      STATE_READ => mux(avm_readdatavalid, mux((~reduce_or(counter)), bus_1, _bus_1_12), bus_1)
    }, default: bus_1, width: 32)
    bus_1 <= mux((~rst_n), bus_1, _bus_1_13)
    _bus_0_14 = case_expr(state, {
      STATE_IDLE => bus_0,
      STATE_WRITE => bus_0,
      STATE_READ => mux(avm_readdatavalid, mux((~reduce_or(counter)), bus_0, avm_readdata), bus_0)
    }, default: bus_0, width: 32)
    bus_0 <= mux((~rst_n), bus_0, _bus_0_14)
  end

  behavior do
    _readburst_dword_length_15 = mux(((readburst_length == lit(8, width: 4)) & (readburst_address[1..0] != lit(0, width: 2))), lit(3, width: 2), lit(2, width: 2))
    _readburst_dword_length_16 = mux(((readburst_length == lit(7, width: 4)) & (readburst_address[1] == lit(1, width: 1))), lit(3, width: 2), _readburst_dword_length_15)
    _readburst_dword_length_17 = mux(((readburst_length == lit(6, width: 4)) & (readburst_address[1..0] == lit(3, width: 2))), lit(3, width: 2), _readburst_dword_length_16)
    _readburst_dword_length_18 = mux(readburst_length.ule(lit(4, width: 4)), lit(1, width: 2), mux((readburst_length == lit(5, width: 4)), lit(2, width: 2), _readburst_dword_length_17))
    _readburst_dword_length_19 = mux(((readburst_length == lit(4, width: 4)) & (readburst_address[1..0] != lit(0, width: 2))), lit(2, width: 2), _readburst_dword_length_18)
    _readburst_dword_length_20 = mux(((readburst_length == lit(3, width: 4)) & (readburst_address[1] == lit(1, width: 1))), lit(2, width: 2), _readburst_dword_length_19)
    readburst_dword_length <= mux(((readburst_length == lit(2, width: 4)) & (readburst_address[1..0] == lit(3, width: 2))), lit(2, width: 2), _readburst_dword_length_20)
    readburst_data_out <= case_expr(readaddrmux, {
      0 => readburst_data[63..0].resize(96),
      1 => readburst_data[71..8].resize(96),
      2 => readburst_data[79..16].resize(96)
    }, default: readburst_data[87..24].resize(96), width: 96)
    len_be <= case_expr(readburst_length.resize(32), {
      1 => lit(8, width: 7),
      2 => lit(24, width: 7),
      3 => lit(56, width: 7)
    }, default: lit(120, width: 7), width: 7)
    read_burst_byteenable <= (len_be >> (lit(2, width: 2) - (readburst_address[1..0] + lit(3, width: 2)).resize(2)))[3..0]
    readburst_data <= cat(
      avm_readdata, mux((~reduce_and(save_readburst)), avm_readdata, bus_0),
      mux((~save_readburst[1]), avm_readdata, bus_1)
    )
    readcode_partial <= avm_readdata
    _writeburst_dword_length_21 = mux(((writeburst_length == lit(4, width: 3)) & (writeburst_address[1..0] != lit(0, width: 2))), lit(2, width: 2), lit(1, width: 2))
    _writeburst_dword_length_22 = mux(((writeburst_length == lit(3, width: 3)) & (writeburst_address[1] == lit(1, width: 1))), lit(2, width: 2), _writeburst_dword_length_21)
    writeburst_dword_length <= mux(((writeburst_length == lit(2, width: 3)) & (writeburst_address[1..0] == lit(3, width: 2))), lit(2, width: 2), _writeburst_dword_length_22)
    _writeburst_byteenable_0_23 = mux(((writeburst_address[1..0] == lit(0, width: 2)) & (writeburst_length == lit(4, width: 3))), lit(15, width: 4), lit(8, width: 4))
    _writeburst_byteenable_0_24 = mux(((writeburst_address[1..0] == lit(2, width: 2)) & writeburst_length.uge(lit(2, width: 3))), lit(12, width: 4), _writeburst_byteenable_0_23)
    _writeburst_byteenable_0_25 = mux(((writeburst_address[1..0] == lit(1, width: 2)) & writeburst_length.uge(lit(3, width: 3))), lit(14, width: 4), _writeburst_byteenable_0_24)
    _writeburst_byteenable_0_26 = mux(((writeburst_address[1..0] == lit(0, width: 2)) & (writeburst_length == lit(3, width: 3))), lit(7, width: 4), _writeburst_byteenable_0_25)
    _writeburst_byteenable_0_27 = mux(((writeburst_address[1..0] == lit(1, width: 2)) & (writeburst_length == lit(2, width: 3))), lit(6, width: 4), _writeburst_byteenable_0_26)
    _writeburst_byteenable_0_28 = mux(((writeburst_address[1..0] == lit(0, width: 2)) & (writeburst_length == lit(2, width: 3))), lit(3, width: 4), _writeburst_byteenable_0_27)
    _writeburst_byteenable_0_29 = mux(((writeburst_address[1..0] == lit(2, width: 2)) & (writeburst_length == lit(1, width: 3))), lit(4, width: 4), _writeburst_byteenable_0_28)
    _writeburst_byteenable_0_30 = mux(((writeburst_address[1..0] == lit(1, width: 2)) & (writeburst_length == lit(1, width: 3))), lit(2, width: 4), _writeburst_byteenable_0_29)
    writeburst_byteenable_0 <= mux(((writeburst_address[1..0] == lit(0, width: 2)) & (writeburst_length == lit(1, width: 3))), lit(1, width: 4), _writeburst_byteenable_0_30)
    _writeburst_byteenable_1_31 = mux(((writeburst_address[1..0] == lit(2, width: 2)) & (writeburst_length == lit(4, width: 3))), lit(3, width: 4), lit(7, width: 4))
    _writeburst_byteenable_1_32 = mux(((writeburst_address[1..0] == lit(1, width: 2)) & (writeburst_length == lit(4, width: 3))), lit(1, width: 4), _writeburst_byteenable_1_31)
    _writeburst_byteenable_1_33 = mux(((writeburst_address[1..0] == lit(3, width: 2)) & (writeburst_length == lit(3, width: 3))), lit(3, width: 4), _writeburst_byteenable_1_32)
    _writeburst_byteenable_1_34 = mux(((writeburst_address[1..0] == lit(2, width: 2)) & (writeburst_length == lit(3, width: 3))), lit(1, width: 4), _writeburst_byteenable_1_33)
    writeburst_byteenable_1 <= mux(((writeburst_address[1..0] == lit(3, width: 2)) & (writeburst_length == lit(2, width: 3))), lit(1, width: 4), _writeburst_byteenable_1_34)
    writeburst_data <= case_expr(writeburst_address[1..0], {
      0 => cat(lit(0, width: 24), writeburst_data_in),
      1 => cat(lit(0, width: 16), writeburst_data_in, lit(0, width: 8)),
      2 => cat(lit(0, width: 8), writeburst_data_in, lit(0, width: 16))
    }, default: cat(writeburst_data_in, lit(0, width: 24)), width: 56)
    dma_readdata <= mux(dma_16bit, (avm_readdata >> cat(dma_address[1], lit(0, width: 4)))[15..0], (avm_readdata >> cat(dma_address[1..0], lit(0, width: 3)))[7..0].resize(16))
    dma_waitrequest <= ((state != lit(STATE_READ_DMA, width: 3)) & (state != lit(STATE_WRITE_DMA, width: 3)))
    dma_readdatavalid <= ((state == lit(STATE_READ_DMA, width: 3)) & avm_readdatavalid)
    writeburst_done <= (((state == lit(STATE_IDLE, width: 3)) & writeburst_do) & (~avm_waitrequest))
    readburst_done <= (((state == lit(STATE_READ, width: 3)) & (counter == lit(0, width: 3))) & avm_readdatavalid)
    readcode_done <= ((state == lit(STATE_READ_CODE, width: 3)) & avm_readdatavalid)
    _avm_address_35 = mux(readburst_do, readburst_address[31..2], mux(readcode_do, readcode_address[31..2], dma_address[23..2].resize(30)))
    avm_address <= mux((state != lit(STATE_IDLE, width: 3)), writeaddr_next, mux(writeburst_do, writeburst_address[31..2], _avm_address_35))
    _avm_writedata_36 = mux(writeburst_do, writeburst_data[31..0], mux(dma_16bit, dma_writedata.replicate(2), dma_writedata[7..0].replicate(4)))
    avm_writedata <= mux((state != lit(STATE_IDLE, width: 3)), writedata_next, _avm_writedata_36)
    _avm_byteenable_37 = mux(dma_16bit, cat(dma_address[1], dma_address[1], (~dma_address[1]), (~dma_address[1])), (lit(1, width: 4) << dma_address[1..0]))
    _avm_byteenable_38 = mux(writeburst_do, writeburst_byteenable_0, mux((readburst_do | readcode_do), read_burst_byteenable, _avm_byteenable_37))
    avm_byteenable <= mux((state != lit(STATE_IDLE, width: 3)), byteenable_next, _avm_byteenable_38)
    avm_burstcount <= mux(readburst_do, cat(lit(0, width: 2), readburst_dword_length), mux(readcode_do, lit(8, width: 4), lit(1, width: 4)))
    dma_start <= (~((writeburst_do | readburst_do) | readcode_do))
    _avm_write_39 = (((state == lit(STATE_IDLE, width: 3)) & (writeburst_do | (dma_write & dma_start))) | (state == lit(STATE_WRITE, width: 3)))
    avm_write <= (rst_n & _avm_write_39)
    avm_read <= (((rst_n & (state == lit(STATE_IDLE, width: 3))) & (~writeburst_do)) & ((readburst_do | readcode_do) | dma_read))
    snoop_addr <= avm_address[25..0]
    snoop_data <= avm_writedata
    snoop_be <= mux((state != lit(STATE_IDLE, width: 3)), byteenable_next, mux(writeburst_do, writeburst_byteenable_0, _avm_byteenable_37))
    snoop_we <= (((~reduce_or(avm_address[29..26])) & (~avm_waitrequest)) & avm_write)
  end
end
