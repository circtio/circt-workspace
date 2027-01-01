// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Controller {
    std::vector<uint16_t> memory = std::vector<uint16_t>(1 << 22);
    unsigned pixel_x = 320, pixel_y = 0;
    bool busy = false, grant = false;
    explicit Board(VerilatedContext& ctx, unsigned) : Controller(ctx) {
        load(rom, sizeof(rom));
    }

    bool load(const uint8_t* bytes, unsigned n) {
        if (n != 262144 && n != 524288) return false;
        for (unsigned j = 0; j < 524288; j += 2)
            memory[(0x780000 + j) / 2] = (bytes[j % n] << 8) | bytes[j % n + 1];
        return true;
    }
    uint8_t read(unsigned n) const {
        return n < memory.size() * 2 ? memory[n / 2] >> (n & 1 ? 0 : 8) : 0;
    }
    bool step() {
        dut.clk = 0;
        dut.reset = cycles < 128;
        dut.controls = 0xffff ^ ((buttons & left ? 2 : 0) | (buttons & right ? 1 : 0)
            | (buttons & up ? 8 : 0) | (buttons & down ? 4 : 0) | (buttons & action ? 16 : 0));
        dut.ram_in = memory[dut.ram_addr];
        dut.eval();
        if (!dut.we_n) {
            uint16_t mask = (!dut.bhe_n ? 0xff00 : 0) | (!dut.ble_n ? 255 : 0);
            auto& word = memory[dut.ram_addr];
            word = (word & ~mask) | (dut.ram_out & mask);
        }
        if (!dut.as_n && !dut.ack_n && !busy) {
            address = dut.cpu_addr * 2;
            data = dut.cpu_out;
            if (dut.rw) {
                ++reads;
                // Hold taps through startup until the CPU samples the
                // corresponding port. JOY1DAT and CIA-A PRA are independent.
                if (address == 0xdff00c) pending &= ~(buttons & (left | right | up | down));
                if (address == 0xbfe000) pending &= ~(buttons & action);
            } else {
                writes++;
                if ((address >> 12) == 0xdff) custom++;
            }
        }
        busy = !dut.as_n && !dut.ack_n;
        if (dut.cop && !grant) copper++;
        grant = dut.cop;
        released = dut.rst_n;
        dma = dut.dma;
        sprite_x = (memory[0x6000/2] & 255) * 2 + (memory[0x6002/2] & 1);
        if (dut.sample) {
            if (dut.ypos < beam_y) {
                ++frames;
                if (released) buttons = held | pending;
            }
            beam_x = dut.xpos;
            beam_y = dut.ypos;
            rgb = dut.rgb;
            // Denise trails the Agnus counter. The last few pixels of
            // this 320-dot window extend past the horizontal wrap.
            if (beam_x == 141 && beam_y >= 44 && beam_y < 300) {
                pixel_y = beam_y - 44;
                pixel_x = 0;
            }
            if (pixel_x < 320) pixel(pixel_y * 320 + pixel_x++, rgb);
        }
        dut.clk = 1;
        dut.eval();
        return true;
    }
};
