// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Controller {
    std::vector<uint8_t> cart;
    std::array<uint8_t, 128 * 1024> wram{};
    std::array<uint8_t, 64 * 1024> vram{}, aram{};
    unsigned pad = 0;
    uint8_t va = 0, vb = 0, audio_data = 0;
    bool vread = false, visible = false, drawing = false;

    explicit Board(VerilatedContext& ctx, unsigned) : Controller(ctx) {
        load(rom, sizeof(rom));
        dut.ENABLE = dut.IRQ_N = dut.DBG_CPU_EN = dut.JOY2_P6_in = 1;
        dut.DBG_BG_EN = 31;
        dut.JOY2_DI = 3;
    }
    bool load(const uint8_t* data, unsigned size) {
        // Standard slow and fast LoROM, ROM-only or RAM-free homebrew.
        if (size < 0x8000 || size > 0x400000 || size % 0x8000 ||
            (data[0x7fd5] & 0xef) != 0x20 || data[0x7fd6] != 0) return false;
        cart.assign(data, data + size);
        return true;
    }
    uint8_t read(unsigned n) const { return n < wram.size() ? wram[n] : 0; }
    void sample() {
        if (dut.VDE && !visible) line = 0;
        if (!dut.VDE && visible && line >= 224) ++frames;
        visible = dut.VDE;
        if (!dut.HDE || !visible) {
            if (drawing) ++line;
            drawing = false;
            column = 0;
        } else {
            drawing = true;
            rgb = dut.RGB_OUT;
            if (column < 256 && line < 224)
                pixel(line * 256 + column, (rgb & 255) << 16 | (rgb & 0xff00) | (rgb >> 16));
            ++column;
        }
    }
    bool step() {
        dut.RST_N = cycles >= 64;
        dut.MCLK = dut.DSPCLK = 0;
        dut.WSRAM_Q = wram[dut.WSRAM_ADDR];
        dut.VRAM_DAI = vread && !dut.VRAM_RD_N ? va : 255;
        dut.VRAM_DBI = vread && !dut.VRAM_RD_N ? vb : 255;
        dut.ARAM_Q = audio_data;
        dut.JOY1_DI = (pad & 0x8000) ? 2 : 3;
        dut.DI = cart[(((dut.CA >> 1) & 0x3f8000) | (dut.CA & 0x7fff)) % cart.size()];
        dut.eval();

        // Match the board's rising-edge RAM ports. WRAM transactions
        // finish on SYSCLKF_CE. The VRAM banks are independently enabled.
        unsigned a = dut.VRAM_ADDRA & 0x7fff, b = dut.VRAM_ADDRB & 0x7fff;
        va = vram[2 * a];
        vb = vram[2 * b + 1];
        vread = !dut.VRAM_RD_N;
        if (!dut.VRAM_WRA_N) { vram[2 * a] = dut.VRAM_DAO; ++vram_writes; }
        if (!dut.VRAM_WRB_N) { vram[2 * b + 1] = dut.VRAM_DBO; ++vram_writes; }
        audio_data = aram[dut.ARAM_ADDR];
        if (!dut.ARAM_CE_N && !dut.ARAM_WE_N) aram[dut.ARAM_ADDR] = dut.ARAM_D;
        if (dut.SYSCLKF_CE) {
            address = dut.CA;
            if (!dut.ROMSEL_N && !dut.CPURD_N) { ++cart_reads; data = dut.DI; }
            if (!dut.PAWR_N) { ++ppu_writes; port = dut.PA; }
            if (!dut.WSRAM_CE_N && !dut.WSRAM_WE_N) wram[dut.WSRAM_ADDR] = dut.WSRAM_D;
        }
        bool joy = dut.JOY1_CLK, dot = dut.DOTCLK, strobe = dut.JOY_STRB;
        dut.MCLK = dut.DSPCLK = 1;
        dut.eval();
        if (dut.JOY_STRB && !strobe) latch();
        if (dut.JOY_STRB)
            pad = (buttons & left ? 0x0200 : 0) | (buttons & right ? 0x0100 : 0)
                | (buttons & up ? 0x0800 : 0) | (buttons & down ? 0x0400 : 0)
                | (buttons & action ? 0x8000 : 0) | (buttons & start ? 0x1000 : 0);
        else if (dut.JOY1_CLK && !joy) pad = (pad << 1) | 1;
        joypad = dut.SNI_JOY & 65535;
        if (!dut.DOTCLK && dot) sample();
        firefly_x = wram[0];
        firefly_y = wram[1];
        pollen = wram[2];
        return true;
    }
};
