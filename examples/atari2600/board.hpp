// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Controller {
    std::array<uint8_t, 32768> cart{};
    unsigned top = 38, banks = 1, first_select = 0x1000;
    static constexpr unsigned game_select = 64;
    explicit Board(VerilatedContext& ctx, unsigned) : Controller(ctx) {
        static_assert(sizeof(rom) == 4096);
        load(rom, sizeof(rom));
        dut.system_enable = 1;
        dut.input_switches = 15;
        dut.input_joystick_1 = 127;
        dut.input_paddle_0 = dut.input_paddle_1 = dut.input_paddle_2 = dut.input_paddle_3 = 0;
    }

    bool load(const uint8_t* data, unsigned n) {
        // F8, F6 and F4 select a 4 KiB bank by accessing consecutive
        // addresses in the cartridge window. Start in the last bank.
        switch (n) {
        case 2048:
        case 4096: first_select = 0x1000; break;
        case 8192: first_select = 0xff8; break;
        case 16384: first_select = 0xff6; break;
        case 32768: first_select = 0xff4; break;
        default: return false;
        }
        banks = n <= 4096 ? 1 : n / 4096;
        bank = banks - 1;
        for (unsigned i = 0; i < banks * 4096; ++i) cart[i] = data[i % n];
        return true;
    }
    uint8_t read(unsigned n) const { return n < 4096 ? cart[bank * 4096 + n] : 0; }

    bool step() {
        dut.reset = cycles < 12;
        dut.input_joystick_0 = 127 ^ (((buttons & left) ? 32 : 0) | ((buttons & right) ? 64 : 0)
            | ((buttons & up) ? 8 : 0) | ((buttons & down) ? 16 : 0)
            | ((buttons & action) ? 2 : 0) | ((buttons & start) ? 1 : 0)
            | ((buttons & game_select) ? 4 : 0));
        dut.clk = 0;
        dut.rom_data = read(dut.rom_address);
        dut.eval();
        if (dut.rom_read) {
            address = dut.rom_address;
            if (address >= first_select && address < first_select + banks) {
                bank = address - first_select;
                dut.rom_data = read(address);
            }
            rom_byte = dut.rom_data;
            reads++;
        }
        dut.clk = 1;
        dut.eval();
        if (dut.vsync && !sync) { ++frames; latch(); }
        sync = dut.vsync;
        if (blank && !dut.vblank && dut.ypos < 70) top = dut.ypos + (dut.xpos >= 160);
        blank = dut.vblank;
        score = dut.taps & 255;
        skimmer = (dut.taps >> 8) & 255;
        spark = dut.taps >> 16;
        colour = dut.video;
        if (dut.xpos != column && column < 160 && line >= top && line < top + 192)
            pixel((line - top) * 160 + column, blank ? 0 : ntsc[colour]);
        column = dut.xpos;
        line = dut.ypos;
        return true;
    }
};
