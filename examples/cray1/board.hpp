// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Machine {
    std::array<uint64_t, 1024> memory{};
    bool read_ack = false, write_ack = false;
    uint64_t read_data = 0, exchange = 0;
    explicit Board(VerilatedContext& ctx, unsigned) : Machine(ctx) {
        std::copy(std::begin(image), std::end(image), memory.begin());
        dut.i_cpu_num = dut.i_dma_ai = dut.i_dma_int = 0;
        dut.i_intercpu_ai = dut.i_intercpu_si = 0;
        dut.i_intercpu_issue = 1;
        for (unsigned i = 0; i < 64; ++i) {
            panel[2*i] = memory[128+i];
            panel[2*i+1] = memory[128+i] >> 8;
        }
    }
    uint8_t read(unsigned n) const {
        return n < sizeof(memory) ? memory[n / 8] >> (56 - 8 * (n % 8)) : 0;
    }
    bool step() {
        dut.clk = 0;
        dut.rst = cycles < 5;
        pc = dut.o_p_addr;
        mode = dut.mode;
        uint64_t word = memory[(pc >> 2) & 1023];
        dut.i_nip_nxt = word >> (48 - 16 * (pc & 3));
        dut.i_word_nxt = exchange;
        dut.i_nip_vld = !mode && !dut.rst;
        exchange = word;
        dut.i_mem_rd_addr_ack = dut.o_mem_rd_req;
        dut.i_mem_wr_addr_ack = dut.o_mem_wr_req;
        dut.i_mem_rd_ack = read_ack;
        dut.i_mem_wr_ack = write_ack;
        dut.i_data_from_mem = read_data;
        dut.eval();
        write_ack = dut.o_mem_wr_req;
        read_ack = dut.o_mem_rd_req;
        if (read_ack) {
            read_data = memory[dut.o_mem_rd_addr & 1023];
            reads++;
        }
        // The first request reserves the port. Data transfers begin on ACK.
        if (write_ack && dut.i_mem_wr_ack && !mode) {
            const unsigned n = dut.o_mem_wr_addr;
            if (n != 128 + writes || n >= 192) { finish(false); return true; }
            last = memory[n] = dut.o_data_to_mem;
            unsigned j = n - 128;
            panel[128+2*j] = last;
            panel[129+2*j] = last >> 8;
            if (memory[n] == image[n] * 2) result++;
            sum += last;
            if (++writes == 64) finish(result == 64);
        }
        valid = dut.issue;
        if (valid) {
            issued++;
            parcel = dut.instruction;
        }
        probe = dut.addr0;
        vl = dut.length;
        value = dut.vec;
        dut.clk = 1;
        dut.eval();
        return true;
    }
};
