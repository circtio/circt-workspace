// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Machine {
    static constexpr unsigned reset_ticks = 256;
    std::array<uint8_t, 256> regs{};
    bool data_phase = false;
    int previous = 0;
    explicit Board(VerilatedContext& ctx, unsigned) : Machine(ctx) {
        dut.cen = 1;
        dut.cs_n = 0;
        dut.wr_n = 1;
    }
    uint8_t read(unsigned n) const { return n < regs.size() ? regs[n] : 0; }
    void clock(bool write, bool a0, uint8_t value) {
        const bool after_write = !dut.wr_n;
        dut.rst = cycles < reset_ticks;
        dut.cen_p1 = cycles & 1;
        dut.wr_n = !write;
        dut.a0 = a0;
        dut.din = value;
        if constexpr (!jt51_scheduled) {
            // Preserve both edges from power-on, including reset and idle slots.
            dut.clk = 0;
            dut.eval();
            dut.clk = 1;
            dut.eval();
            return;
        }
        if (!cycles) dut.eval(); // Establish the initial reset and clock level.
        // On disabled slots the sample strobe can fall. Reset, its release
        // and the ungated register, LFO and timer latches after a write
        // still need a clock pulse.
        if (!dut.cen_p1 && cycles > reset_ticks && !after_write) {
            if (dut.sample) dut.eval();
            return;
        }
        dut.clk ^= 1; // Each change clocks the staged positive-edge logic once.
        dut.eval();
    }
    bool step() {
        constexpr unsigned count = sizeof(commands) / sizeof(commands[0]);
        // Wait for the previous register transfer to leave the 32-slot pipeline.
        bool send = cycles >= reset_ticks && (cycles & 1) && !busy && writes < count &&
                    (writes < count - 1 || samples >= 12288);
        clock(send, data_phase, send ? commands[writes] >> (data_phase ? 0 : 8) : 0);
        busy = dut.dout >> 7;
        if (send) {
            if (data_phase) {
                reg_data = regs[reg_address] = dut.din;
                if (reg_address == 8) gate = dut.din != 0;
                writes++;
            } else reg_address = dut.din;
            data_phase = !data_phase;
        }
        if (!dut.rst && dut.sample) {
            pcm = dut.left;
            // JT51 latches left and right at different operator slots (31 and 15).
            // Preserve both channels and check their amplitudes independently.
            panel[4 * samples] = pcm;
            panel[4 * samples + 1] = pcm >> 8;
            panel[4 * samples + 2] = dut.right;
            panel[4 * samples + 3] = dut.right >> 8;
            int level = static_cast<int16_t>(pcm);
            peak = std::max(peak, unsigned(std::abs(level)));
            if (level > 0 && previous <= 0) crossings++;
            peak_right = std::max(peak_right, unsigned(std::abs(static_cast<int16_t>(dut.right))));
            previous = level;
            if (++samples == panel.size() / 4)
                finish(!gate && writes == count && peak > 100 && crossings > 10 && peak_right > 100 && !pcm && !dut.right);
        }
        return true;
    }
};
