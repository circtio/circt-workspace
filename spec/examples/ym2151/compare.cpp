// SPDX-License-Identifier: MIT
#include "adapter.cpp"
#include "VStock.h"
#include <iostream>
#include <random>

static_assert(jt51_scheduled, "This test requires the reviewed JT51 clock schedule");

// The reference sees every low and high transition, even during inactive slots.
static void compare(bool stress) {
    VerilatedContext context;
    context.threads(1);
    Board board(context, 0);
    VStock ref(&context, "stock");
    std::mt19937 rng(2151);
    unsigned transfers = 0, pairs = 0;
    bool data = false;
    constexpr unsigned total = sizeof(commands) / sizeof(commands[0]);
    for (unsigned t = 0; t < 256 + 16384 * 64; ++t) {
        ref.rst = t < 256;
        ref.cen = 1;
        ref.cen_p1 = t & 1;
        ref.cs_n = 0;
        bool ready = !ref.rst && ref.cen_p1 && !(ref.dout & 0x80);
        bool send = ready && (stress ? (rng() & 1) :
            transfers < total && (transfers + 1 < total || pairs >= 12288));
        ref.wr_n = !send;
        ref.a0 = data;
        // Sweep all addresses repeatedly with varying delays and data.
        ref.din = !send ? 0 : stress ? (data ? rng() : transfers) :
            commands[transfers] >> (data ? 0 : 8);
        ref.clk = 0;
        ref.eval();
        ref.clk = 1;
        ref.eval();

        if (stress) board.clock(send, data, ref.din);
        else board.step();
        ++board.cycles;
        auto check = [=](const char* pin, unsigned actual, unsigned expected) {
            if (actual == expected) return;
            std::cerr << (stress ? "stress" : "demo") << " tick " << t << " " << pin
                      << " was " << actual << ", expected " << expected << '\n';
            std::exit(1);
        };
#define PIN(name) check(#name, board.dut.name, ref.name)
        PIN(wr_n); PIN(a0); PIN(din);
        PIN(dout); PIN(ct1); PIN(ct2); PIN(irq_n); PIN(sample);
        PIN(left); PIN(right); PIN(xleft); PIN(xright);
#undef PIN
        if (send) {
            transfers += data;
            data = !data;
        }
        if (!ref.rst && ref.sample) {
            if (!stress) {
                auto p = board.panel.data() + pairs * 4;
                check("left PCM", p[0] | p[1] << 8, ref.left);
                check("right PCM", p[2] | p[3] << 8, ref.right);
            }
            ++pairs;
        }
        if (!stress) {
            check("writes", board.writes, transfers);
            check("busy", board.busy, ref.dout >> 7);
            check("samples", board.samples, pairs);
        }
    }
    std::cout << board.cycles << " matching clocks, " << transfers
              << " register writes, " << pairs << " stereo pairs\n";
}

int main() {
    compare(false);
    compare(true);
}
