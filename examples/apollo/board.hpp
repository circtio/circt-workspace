// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Machine {
    unsigned divider = 0;
    bool reading = false, writing = false;
    explicit Board(VerilatedContext& ctx, unsigned) : Machine(ctx) {}
    uint8_t read(unsigned n) const {
        return n < sizeof(rope) ? rope[n / 2] >> (8 * (n & 1)) : 0;
    }
    bool step() {
        divider = (divider + 2048) % 50000;
        dut.CLOCK = divider >= 25000;
        dut.SIM_RST = cycles < 250;
        dut.SIM_CLK = 0;
        dut.rope_word = dut.rope_addr < 36864 ? rope[dut.rope_addr] : 0xffff;
        dut.eval();
        dut.SIM_CLK = 1;
        dut.eval();
        if (dut.active && !reading) rope_reads++;
        if (dut.active) {
            rope_addr = dut.rope_addr;
            rope_word = dut.rope_word;
        }
        if (dut.write_core && !writing) core_writes++;
        reading = dut.active;
        writing = dut.write_core;
        s = dut.s;
        if (dut.lines) lines = dut.lines;  // retain the most recent driven word
        fetch = dut.fetch;
        restart = !dut.restart;  // U2148 inverts GOJAM on the monitor connector
        channel = dut.channel;
        unsigned rising = dut.phase & ~phase;
        phase = dut.phase;
        if (rising & 1) t01++;
        if (rising & 2048) t12++;
        if (rising) {
            std::memmove(panel.data(), panel.data() + 8, panel.size() - 8);
            unsigned i = panel.size() - 8;
            for (unsigned value : {phase, s, lines, channel}) {
                panel[i++] = value;
                panel[i++] = value >> 8;
            }
        }
        return true;
    }
};
