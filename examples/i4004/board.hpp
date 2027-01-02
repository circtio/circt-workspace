// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Machine {
    unsigned prev = 0, next = 1;
    explicit Board(VerilatedContext& ctx, unsigned) : Machine(ctx) {}
    uint8_t read(unsigned n) const { return n < sizeof(rom) ? rom[n] : 0; }
    bool step() {
        dut.rst = cycles < sizeof(rom);
        dut.load_addr = cycles & 255;
        dut.load_byte = rom[dut.load_addr];
        dut.clk = 0;
        dut.eval();
        bool write = !dut.rst && dut.store;
        bool output = !dut.rst && dut.strobe;
        bus = dut.bus_value;
        dut.clk = 1;
        dut.eval();
        pc = dut.pc;
        instruction = dut.instruction;
        carry = dut.carry;
        acc = dut.acc;
        sync = dut.sync;
        ram_port = dut.leds;
        if (write) {
            if (stored != terms) { finish(false); return true; }
            panel[2 * stored] = bus;
            panel[2 * stored + 1] = carry;
            stored++;
        }
        if (output) {
            unsigned full = prev + next;
            prev = next;
            next = full & 15;
            if (stored != terms + 1 || panel[2 * terms] != next ||
                panel[2 * terms + 1] != (full >> 4) || ram_port != next) {
                finish(false);
                return true;
            }
            sum += ram_port;
            if (++terms == 16) finish(true);
        }
        return true;
    }
};
