// SPDX-License-Identifier: MIT
#include "adapter.cpp"
#include "VStock.h"
#include "VStock___024root.h"
#include "VSystem___024root.h"
#include <iostream>
#include <random>

static void compare(bool diagnostic) {
    VerilatedContext context;
    context.threads(1);
    Board board(context, 0);
    VStock ref(&context, "stock");
    const char* name = diagnostic ? "diagnostic" : "figures";
    if (diagnostic) {
        // Octal PDP-1 words. Chain two indirect pointers, execute an IDX
        // through XCT and exercise long arithmetic, tape and CRT waits.
        const uint32_t code[] = {
            0762200, 0250040, 0230040, 0100042, // CLA LAT, DAC I 40, LIO I 40, XCT 42
            0210040, 0440101, 0540043, 0560043, // LAC I 40, IDX 101, MUL 43, DIV 43
            0700001, 0720003, 0720004, 0720002, // LAW 1, TYO, TYI, RPB
            0720507, 0320102, 0600000           // DPY, DIO 102, JMP 0
        };
        board.memory.fill(0);
        std::copy(std::begin(code), std::end(code), board.memory.begin());
        board.memory[040] = 010041;
        board.memory[041] = 0100;
        board.memory[042] = 0440100;
        board.memory[043] = 7;
    }
    auto ram = board.memory;
    Samples pins;
    bool writing = false, indirect = false, xct = false;
    unsigned t = 0, longest = 0;
    const unsigned total = 2500000;
    std::mt19937 random(1960);
    board.cycles = pins.cycles = 0xfffff000u; // Exercise host counter rollover.
    ref.start_address = ref.gamepad_in = 0;
    ref.test_address = board.dut.test_address = 07770;
    ref.hw_mul_enabled = board.dut.hw_mul_enabled = diagnostic;
    ref.crt_wait = board.dut.crt_wait = diagnostic;
    auto check = [&](const char* field, uint64_t actual, uint64_t expected) {
        if (actual == expected) return;
        std::cerr << name << " at clock " << t << " " << field << " was "
                  << actual << ", expected " << expected << '\n';
        std::exit(1);
    };
    while (t < total) {
        // Stop, deposit 7, examine, continue. Vary switches between calls.
        const unsigned commands[] = {0, 0, 0, 0, 0, 2, 16, 8, 4};
        const unsigned buttons[] = {0, Board::left, Board::right, Board::action};
        const unsigned words[] = {3, 1, 5, 7};
        unsigned selection = t == 6 ? 3 : random() % 4;
        board.input(buttons[selection]);
        ref.test_word = pins.test = words[selection];
        ref.console_switches = board.dut.console_switches = t < std::size(commands) ? commands[t] : 0;
        ref.sense_switches = board.dut.sense_switches = random() & 077;
        ref.typewriter_strobe_in = board.dut.typewriter_strobe_in = diagnostic && random() % 53 == 0;
        ref.typewriter_char_in = board.dut.typewriter_char_in = random() & 077;
        ref.is_char_available = board.dut.is_char_available = random() & 1;
        ref.tape_rcv_word = board.dut.tape_rcv_word = random() & 0777777;

        const unsigned limits[] = {1, 16, 256, 8192};
        const unsigned limit = limits[random() % 4];
        unsigned budget = 1 + random() % limit;
        budget = std::min(budget, total - t);
        unsigned n = board.advance(budget);
        check("valid advance", n > 0 && n <= budget, true);
        board.cycles += n;
        longest = std::max(longest, n);
#define PORT(field) check(#field, board.dut.field, ref.field)
        for (unsigned i = 0; i < n; ++i) {
            ref.rst = t < 5;
            pins.address = ref.MEM_ADDR;
            ref.DI = ram[pins.address];
            ref.clk = 0;
            ref.eval();
            if (ref.WRITE_ENABLE) {
                ram[pins.address] = ref.MEM_BUFF;
                pins.stores += !writing;
            }
            writing = ref.WRITE_ENABLE;
            ref.clk = 1;
            ref.eval();
            ++t;
            ++pins.cycles;

            // No folded interval may contain a hidden strobe transition.
            PORT(WRITE_ENABLE); PORT(pixel_shift_out); PORT(typewriter_strobe_out);
            PORT(typewriter_strobe_ack); PORT(send_next_tape_char);
            pins.plot = ref.pixel_shift_out;
            if (pins.plot) {
                ++pins.dots;
                pins.x = ref.pixel_x_out;
                pins.y = ref.pixel_y_out;
                pins.brightness = ref.pixel_brightness;
            }
        }
#define REG(field) check(#field, board.dut.rootp->cpu__DOT__##field, ref.rootp->cpu__DOT__##field)
        REG(waste_cycles); REG(cpu_state); REG(cpu_running); REG(halt);
        REG(IR); REG(PREV_IR); REG(PF); REG(OV); REG(IOSTA); REG(SKIP_REST_OF_INSTR);
        REG(prev_continue_button); REG(old_typewriter_strobe_in); REG(typewriter_buffer);
        REG(division_quotient_w); REG(division_remainder_w);
#undef REG
        PORT(MEM_ADDR); PORT(MEM_BUFF); PORT(PC); PORT(AC); PORT(IO); PORT(BUS_out);
        PORT(pixel_x_out); PORT(pixel_y_out); PORT(pixel_brightness); PORT(typewriter_char_out);
#undef PORT
        pins.pc = ref.PC;
        pins.ac = ref.AC;
        pins.io = ref.IO;
        for (const auto& pin : Samples::pins) check(pin.name, board.*pin.field, pins.*pin.field);
        check("RAM", board.memory == ram, true);
        indirect |= ref.MEM_ADDR == 041;
        xct |= ref.rootp->cpu__DOT__PREV_IR == 0100042;
    }
    check("deposit", ram[07770], 7);
    check("writes and display", pins.stores > 1 && pins.dots > 0, true);
    check("folded wait", longest, diagnostic ? 2250 : 250);
    if (diagnostic) check("indirect and XCT", indirect && xct, true);
    std::cout << name << " matched " << t << " clocks, " << pins.stores << " writes, "
              << pins.dots << " points, longest advance " << longest << '\n';
}

int main() {
    compare(false);
    compare(true);
}
