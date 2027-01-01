// SPDX-License-Identifier: MIT
#pragma once
#include "VSystem.h"
#include <vector>

// All boards advance by one full edge pair per step. The processor ABI
// owns cycles/status. Panel data and video are shared read-only with the
// host, independently of the board's guest address space.
struct Machine : Samples {
    static constexpr unsigned variants = 1;
    static constexpr unsigned limit = 0xffffffffu;
    static constexpr unsigned quantum = batch_size;
    enum Switch : unsigned {
        left = 1, right = 2, up = 4, down = 8, action = 16, start = 32
    };
    VSystem dut;
    std::vector<uint8_t> panel;
    unsigned buttons = 0;
    explicit Machine(VerilatedContext& context) : dut(&context), panel(panel_size) {}

    void input(unsigned word) { buttons = word; }
    bool load(const uint8_t*, unsigned) { return false; }
    uint8_t read(unsigned) const { return 0; }
    void pixel(unsigned pos, uint32_t rgb) {
        if (pos >= panel.size() / 4) return;
        panel[4 * pos] = rgb >> 16;
        panel[4 * pos + 1] = rgb >> 8;
        panel[4 * pos + 2] = rgb;
        panel[4 * pos + 3] = 255;
    }
};

// A human can release a button before the next controller poll when
// simulation is slower than wall time. Present each tap for one sample,
// then keep only the buttons still held. No guest memory is modified.
struct Controller : Machine {
    using Machine::Machine;
    unsigned held = 0, pending = 0;
    void input(unsigned word) {
        pending |= word & ~held;
        held = word;
    }
    void latch() {
        buttons = held | pending;
        pending = 0;
    }
};
