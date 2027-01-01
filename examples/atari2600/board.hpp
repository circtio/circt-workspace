// SPDX-License-Identifier: MIT
#include "machine.hpp"

// The recipe checks the RTL and generated code. Other builds use eval().
#if defined(ATARI_SYNCHRONOUS) && VERILATOR_VERSION_INTEGER == 5048000
#include "clock.hpp"
#endif

struct Board : Controller {
    std::array<uint8_t, 32768> cart{};
    unsigned top = 38, banks = 1, first_select = 0x1000;
    unsigned joystick = ~0u;
    unsigned startup = 13;  // Twelve reset clocks plus the release edge.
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
        if (startup != 13) return false;  // Reject late insertion even at counter rollover.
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
#if defined(ATARI_SYNCHRONOUS) && VERILATOR_VERSION_INTEGER == 5048000
        return startup ? clock<false>(*dut.rootp) : clock<true>(*dut.rootp);
#else
        return clock<false>(dut);
#endif
    }

    template<bool steady, typename Pins>
    bool clock(Pins& chip) {
        // Only the joystick and ROM data can change between clocks. Both
        // feed posedge registers, and this design has no falling-edge logic.
        chip.reset = startup > 1;
        if (buttons != joystick) {
            joystick = buttons;
            chip.input_joystick_0 = 127 ^ (((buttons & left) ? 32 : 0) | ((buttons & right) ? 64 : 0)
                | ((buttons & up) ? 8 : 0) | ((buttons & down) ? 16 : 0)
                | ((buttons & action) ? 2 : 0) | ((buttons & start) ? 1 : 0)
                | ((buttons & game_select) ? 4 : 0));
        }
        chip.clk = 0;
        chip.rom_data = read(chip.rom_address);
        if constexpr (!steady) dut.eval();
        if (chip.rom_read) {
            address = chip.rom_address;
            if (address >= first_select && address < first_select + banks) {
                bank = address - first_select;
                chip.rom_data = read(address);
            }
            rom_byte = chip.rom_data;
            reads++;
        }
        chip.clk = 1;
#if defined(ATARI_SYNCHRONOUS) && VERILATOR_VERSION_INTEGER == 5048000
        if constexpr (steady) atari_clock::rising(&chip);
        else
#endif
        {
            dut.eval();
            if (startup) --startup;
        }
        if (chip.vsync && !sync) { ++frames; latch(); }
        sync = chip.vsync;
        if (blank && !chip.vblank && chip.ypos < 70) top = chip.ypos + (chip.xpos >= 160);
        blank = chip.vblank;
        score = chip.taps & 255;
        skimmer = (chip.taps >> 8) & 255;
        spark = chip.taps >> 16;
        colour = chip.video;
        if (chip.xpos != column && column < 160 && line >= top && line < top + 192)
            pixel((line - top) * 160 + column, blank ? 0 : ntsc[colour]);
        column = chip.xpos;
        line = chip.ypos;
        return true;
    }
};
