// SPDX-License-Identifier: MIT
#include "adapter.cpp"
#include "VSystem___024root.h"
#include <iostream>
#include <random>

static void compare(bool stress) {
    std::mt19937 rng(2048);
    if (stress) for (auto& word : rope) word = rng();
    VerilatedContext context;
    context.threads(1);
    VerilatedApollo stock(context, 0);
    ScheduledApollo board(context, 0);
    // Exercise the public counter rolling over while the circuit runs.
    stock.cycles = board.cycles = ~0u - 50000;
    constexpr unsigned total = 250000;
    for (unsigned elapsed = 0; elapsed < total;) {
        unsigned count = elapsed < 100000 ? 1 : std::min<unsigned>(total - elapsed, 1 + rng() % 509);
        unsigned actual = board.advance(count);
        board.cycles += actual;
        stock.cycles += stock.advance(count);
        elapsed += count;

        auto check = [=](const char* name, unsigned got, unsigned expected) {
            if (got == expected) return;
            std::cerr << (stress ? "altered rope" : "Luminary") << " tick " << elapsed
                      << " " << name << " was " << got << ", expected " << expected << '\n';
            std::exit(1);
        };
        check("budget", actual, count);
        for (auto pin : Samples::pins)
            check(pin.name, board.*pin.field, stock.*pin.field);
        check("panel", board.panel == stock.panel, 1);

        // The pinned Verilator version retains these fixture registers
        // and the read-before-write core RAM in the elaborated root.
        auto* root = stock.dut.rootp;
        check("timing ring input", (board.buses[board.signals_bus] >> board.ring_bit) & 1u,
              root->Apollo__DOT__agc__DOT_____05FA02_NET_151);
        check("PCM", board.pcm, root->Apollo__DOT__pcm_counter);
        check("PIPA", board.pipa, root->Apollo__DOT__moding_counter);
        check("downlink", board.downlink, root->Apollo__DOT__dlk_counter);
        check("q", board.read_word, root->Apollo__DOT__agc__DOT__U31025__DOT__read_word);
        if (count > 1 || !(elapsed % 128) || elapsed == total) {
            auto& ram = root->Apollo__DOT__agc__DOT__U31025__DOT__ram__DOT__memory;
            for (unsigned i = 0; i < 2048; ++i) check("erasable core", board.core[i], ram[i]);
        }
    }
    std::cout << total << " matching FPGA ticks with "
              << (stress ? "altered rope" : "Luminary 099") << '\n';
}

int main() {
    compare(false);
    compare(true);
}
