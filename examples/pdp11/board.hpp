// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Machine {
    std::array<uint16_t, 16384> memory{};
    bool pending = false, writing = false, started = false;
    unsigned addr = 0, data = 0, mask = 0;
    uint16_t pattern = 128;
    explicit Board(VerilatedContext& ctx, unsigned) : Machine(ctx) {
        std::copy(std::begin(program), std::end(program), memory.begin());
    }
    uint8_t read(unsigned n) const { return n < sizeof(memory) ? memory[n / 2] >> (8 * (n & 1)) : 0; }
    bool step() {
        dut.clk = 0;
        dut.reset = cycles < 8;
        dut.start = cycles == 32;
        dut.ack_r = pending && !writing;
        dut.ack_w = pending && writing;
        dut.data_in = memory[addr & 16383];
        dut.eval();
        if (pending && !dut.cancel) {
            address = 2 * addr;
            if (writing) {
                memory[addr & 16383] = (memory[addr & 16383] & ~mask) | (data & mask);
                writes++;
            } else reads++;
        }
        pending = dut.req;
        addr = dut.mem_addr;
        writing = dut.we;
        data = dut.data_out;
        mask = (dut.be & 2 ? 0xff00 : 0) | (dut.be & 1 ? 255 : 0);
        pc = dut.pc;
        instruction = dut.instr;
        go = dut.go;
        started |= go;
        state = dut.run_state;
        if (dut.done) retired++;
        if (dut.tx) {
            unsigned x = chars % 18;
            terminal = dut.char_out;
            auto expected = x == 17 ? '\n' : x == 16 ? '\r' : (pattern & (0x8000 >> x)) ? '#' : '.';
            if (chars >= panel.size() || terminal != unsigned(expected)) { finish(false); return true; }
            panel[chars++] = terminal;
            if (x == 17) {
                rows++;
                pattern = (pattern << 1) ^ (pattern >> 1);
            }
        }
        if (started && !go) finish(state == 1 && rows == 16);
        dut.clk = 1;
        dut.eval();
        return true;
    }
};
