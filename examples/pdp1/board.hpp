// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Machine {
    std::array<uint32_t, 4096> memory{};
    bool writing = false;
    unsigned reset_ticks = 5;
    explicit Board(VerilatedContext& ctx, unsigned) : Machine(ctx) {
        std::copy(std::begin(program), std::end(program), memory.begin());
        dut.console_switches = dut.sense_switches = dut.test_address = 0;
        dut.gamepad_in = dut.typewriter_char_in = dut.typewriter_strobe_in = 0;
        dut.is_char_available = dut.tape_rcv_word = dut.start_address = 0;
        dut.hw_mul_enabled = dut.crt_wait = 0;
    }

    uint8_t read(unsigned n) const {
        return n < 3 * memory.size() ? memory[n / 3] >> (8 * (2 - n % 3)) : 0;
    }

    unsigned advance(unsigned budget) {
        dut.budget = std::min(4095u, budget);
        dut.rst = reset_ticks != 0;
        if (reset_ticks) --reset_ticks;
        test = buttons & action ? 7 : buttons & left ? 1 : buttons & right ? 5 : 3;
        dut.test_word = test;
        address = dut.MEM_ADDR;
        dut.DI = memory[address];
        dut.clk = 0;
        dut.eval();
        const unsigned elapsed = dut.elapsed;
        if (dut.WRITE_ENABLE) {
            memory[address] = dut.MEM_BUFF;
            if (!writing) stores++;
        }
        writing = dut.WRITE_ENABLE;
        dut.clk = 1;
        dut.eval();
        pc = dut.PC;
        ac = dut.AC;
        io = dut.IO;
        plot = dut.pixel_shift_out;
        if (plot) {
            x = dut.pixel_x_out;
            y = dut.pixel_y_out;
            brightness = dut.pixel_brightness;
            // Each dot covers four original CRT coordinates on each axis.
            // Fade after a fixed number of beam strobes, independent of UI rate.
            if ((dots++ % 64) == 0)
                for (auto& p : panel) p = p * 7 / 8;
            unsigned pos = (255 - y / 4) * 256 + x / 4;
            panel[pos] = 255;
            for (int delta : {-256, -1, 1, 256}) {
                if (pos + delta < panel.size() && (pos % 256 != 0 || delta != -1) &&
                    (pos % 256 != 255 || delta != 1))
                    panel[pos+delta] = std::max<uint8_t>(panel[pos+delta], 88);
            }
        }
        return elapsed;
    }
};
