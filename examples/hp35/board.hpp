// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Machine {
    // 100 MHz testbench clock, press for 12 us and release for 120 us.
    unsigned warmup = 10010, hold = 0, next = 0, head = 0, tail = 0;
    uint8_t queue[64]{};

    explicit Board(VerilatedContext& ctx, unsigned) : Machine(ctx) {}
    uint8_t read(unsigned n) const {
        return n < sizeof(microcode) ? microcode[n / 2] >> (8 * (n % 2)) : 0;
    }
    void input(unsigned word) {
        // 1 + keycode distinguishes CLR (00 octal) from no input.
        if (word && word <= 64 && tail - head < sizeof(queue)) {
            manual = 1;
            queue[tail++ % sizeof(queue)] = word - 1;
        }
    }
    bool step() {
        if (warmup) --warmup;
        else if (!hold && (manual ? head != tail : next < sizeof(sequence))) {
            key = manual ? queue[head++ % sizeof(queue)] : sequence[next++];
            keys = (keys + 1) & 65535;
            hold = 13200;
        }
        pressed = hold > 12000;
        if (hold) --hold;
        dut.rst_i = cycles < 10;
        dut.inst_en_i = 1;
        dut.keycode_i = key;
        dut.keyvalid_i = pressed;
        dut.clk_i = 0;
        dut.eval();
        dut.clk_i = 1;
        dut.eval();
        pc = dut.tap_pc;
        opcode = dut.tap_op;
        flags = dut.status_o;
        error = dut.error_o;
        display = dut.display_en_o;
        if (display) {
            mantissa = dut.xreg_o >> 32;
            low = uint32_t(dut.xreg_o);
            for (unsigned i = 0; i < 14; ++i) {
                unsigned shift = (13 - i) * 4;
                panel[i] = ((dut.xreg_o >> shift) & 15) | ((dut.mask_o >> shift) & 15) << 4;
            }
        }
        return true;
    }
};
