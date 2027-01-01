// SPDX-License-Identifier: MIT
#include "adapter.cpp"
#include "VStock.h"
#include <iostream>
#include <random>

#if !defined(ATARI_SYNCHRONOUS) || VERILATOR_VERSION_INTEGER != 5048000
#error This differential test requires the pinned RTL and Verilator 5.048
#endif

// Exercise joystick and fire reads, VSYNC, WSYNC and every bank in a loop.
// The randomized sprite patterns overlap at x=0 to exercise collision latches.
static std::vector<uint8_t> cartridge(unsigned size, unsigned first, bool noise) {
    const unsigned stride = std::min(size, 4096u);
    std::mt19937 rng(2600 + size);
    std::vector<uint8_t> bytes(size);
    for (auto& byte : bytes) byte = rng();
    if (noise) return bytes;
    for (unsigned offset = 0; offset < size; offset += stride) {
        const auto bank = offset / stride;
        const uint8_t code[] = {
            0xa9, 0x02, 0x85, 0x00,       // LDA #2, STA VSYNC
            0x85, 0x02,                   // STA WSYNC
            0xa9, 0x00, 0x85, 0x00,       // LDA #0, STA VSYNC
            0x85, 0x01,                   // STA VBLANK
            0xa9, uint8_t(rng()),        // Vary player sizes and copies
            0x85, 0x04, 0x85, 0x05,       // STA NUSIZ0, STA NUSIZ1
            0xa9, uint8_t(rng() | 0x81), // Light both end pixels
            0x85, 0x1b, 0x85, 0x1c,       // STA GRP0, STA GRP1
            0x85, 0x2c,                   // STA CXCLR
            0xad, 0x80, 0x02, 0x85, 0x80, // LDA SWCHA, STA $80
            0xa5, 0x0c, 0x85, 0x81,       // LDA INPT4, STA $81
            0xa9, uint8_t(2 + bank * 16), // LDA #colour
            0x45, 0x80, 0x45, 0x81,       // EOR $80, EOR $81
            0x85, 0x09,                   // STA COLUBK
            0xa2, 40,                     // LDX #40
            0x85, 0x02, 0xca, 0xd0, 0xfb, // STA WSYNC, DEX, BNE -5
            0x2c, uint8_t(first + (bank + 1) % (size / stride)), 0xff, // BIT selector
            0x4c, 0x00, 0xf0              // JMP $F000
        };
        std::copy(std::begin(code), std::end(code), bytes.begin() + offset);
        bytes[offset + stride - 4] = 0x00;
        bytes[offset + stride - 3] = 0xf0;
    }
    return bytes;
}

static void compare(unsigned size, unsigned first = 0xfff, bool noise = false) {
    VerilatedContext context;
    context.threads(1);
    Board board(context, 0), full(context, 0);
    VStock ref(&context, "stock");
    const auto bytes = size ? cartridge(size, first, noise) :
        std::vector<uint8_t>(std::begin(rom), std::end(rom));
    if (size && (!board.load(bytes.data(), size) || !full.load(bytes.data(), size))) std::exit(1);
    const unsigned banks = std::max(1u, size / 4096);
    unsigned bank = banks - 1, visited = 0, reads = 0;
    auto read = [&] { return bytes[(bank * 4096 + ref.rom_address) % bytes.size()]; };
    ref.system_enable = 1;
    ref.input_switches = 15;
    ref.input_joystick_1 = 127;
    ref.input_paddle_0 = ref.input_paddle_1 = ref.input_paddle_2 = ref.input_paddle_3 = 0;
    std::mt19937 random(2600);
    bool collision = false, stalled = false;
    const unsigned clocks = size ? 160000 : 480000;
    for (unsigned i = 0; i < clocks; ++i) {
        // Stress arbitrary input transitions and a host counter rollover.
        if (i == 256) board.cycles = full.cycles = 0xfffffff0u;
        const auto buttons = random() & 127;
        board.buttons = full.buttons = buttons;
        board.step();
        full.clock<false>(full.dut);  // Run both ordinary eval() calls every tick.
        ++board.cycles;
        ++full.cycles;
        if (!board.cycles && board.load(bytes.data(), bytes.size())) {
            std::cerr << "Counter rollover reopened the cartridge slot\n";
            std::exit(1);
        }

        ref.reset = i < 12;
        ref.input_joystick_0 = 127 ^ (((buttons & 3) << 5) | ((buttons & 12) << 1)
            | ((buttons & 16) >> 3) | ((buttons & 32) >> 5) | ((buttons & 64) >> 4));
        ref.rom_data = read();
        ref.clk = 0;
        ref.eval();
        if (ref.rom_read) {
            if (banks > 1 && ref.rom_address >= first && ref.rom_address < first + banks)
                bank = ref.rom_address - first;
            ref.rom_data = read();
            ++reads;
        }
        ref.clk = 1;
        ref.eval();
        visited |= 1u << bank;

        auto check = [=](const char* pin, unsigned actual, unsigned expected) {
            if (actual == expected) return;
            std::cerr << size << " byte image at clock " << i << " " << pin << " was "
                      << actual << ", expected " << expected << '\n';
            std::exit(1);
        };
        const auto& fast = *board.dut.rootp;
        const auto& normal = *full.dut.rootp;
#define FIELD(name) if (std::memcmp(&fast.name, &normal.name, sizeof(fast.name))) { \
    std::cerr << size << " byte image at clock " << i << " diverged in " #name "\n"; \
    std::exit(1); \
}
#include "fields.inc"
#undef FIELD
        for (const auto& pin : Samples::pins) check(pin.name, board.*pin.field, full.*pin.field);
        if (i % 4096 == 0 || i + 1 == clocks) check("panel", board.panel == full.panel, true);
        collision |= fast.atari2600__DOT__tia__DOT__cx != 0;
        stalled |= fast.atari2600__DOT__stall_cpu;
        check("bank", board.bank, bank);
        check("reads", board.reads, reads);
#define PIN(name) check(#name, board.dut.name, ref.name)
        PIN(reset); PIN(input_joystick_0); PIN(rom_data); PIN(rom_address); PIN(rom_read); PIN(rom_cycle);
        PIN(video); PIN(xpos); PIN(ypos); PIN(vsync); PIN(vblank); PIN(audio);
#undef PIN
    }
    if (size && !noise && (visited != (1u << banks) - 1 || !collision || !stalled)) {
        std::cerr << "Missing mapper, collision or WSYNC coverage for " << size << " bytes\n";
        std::exit(1);
    }
    std::cout << clocks << " matching clocks, " << reads << " cartridge reads, "
              << banks << " bank(s) for " << bytes.size() << " bytes\n";
}

int main() {
    compare(0);  // Orbit Harvest
    compare(2048);
    compare(4096);
    compare(8192, 0xff8);
    compare(16384, 0xff6);
    compare(32768, 0xff4);
    // Also let arbitrary opcode streams run without forcing reset vectors.
    for (unsigned size : {2048u, 4096u, 8192u, 16384u, 32768u}) {
        unsigned first = size == 8192 ? 0xff8 : size == 16384 ? 0xff6 : 0xff4;
        compare(size, first, true);
    }
}
