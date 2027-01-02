// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Controller {
    // The memory ports carry little-endian byte addresses. Store bytes
    // explicitly so that native and WebAssembly runs agree on every lane.
    std::vector<uint8_t> boot = std::vector<uint8_t>(512 * 1024, 0xff);
    std::vector<uint8_t> mainram = std::vector<uint8_t>(2 * 1024 * 1024);
    std::vector<uint8_t> vram = std::vector<uint8_t>(1024 * 512 * 2);
    unsigned read_addr = 0, remaining = 0;
    unsigned ram_delay = 0, ram_data = 0;

    unsigned screen_x = 0, screen_y = 0;
    explicit Board(VerilatedContext& ctx, unsigned) : Controller(ctx) {
        std::copy(std::begin(rom), std::end(rom), boot.begin());
        dut.SPUon = dut.videoout_on = dut.syncVideoOut = 1;
        dut.joypad1_PadPortEnable = dut.joypad1_PadPortDigital = 1;
    }
    bool load(const uint8_t* data, unsigned length) {
        if (length != boot.size()) return false;
        std::copy_n(data, length, boot.begin());
        return true;
    }
    uint8_t read(unsigned n) const { return n < vram.size() ? vram[n] : 0; }
    void memory() {
        dut.ram_done = ram_delay && !--ram_delay;
        dut.ram_dataRead32 = ram_data;
        if (dut.ram_ena) {
            address = dut.ram_Adr;
            const bool bios = address & (1u << 23);
            auto& bank = bios ? boot : mainram;
            const unsigned a = address & (bank.size() - 4);
            if (bios) ++bios_reads;
            ram_data = 0;
            for (unsigned i = 0; i < 4; i++) {
                if (!bios && !dut.ram_rnw && (dut.ram_be >> i & 1))
                    bank[a + i] = dut.ram_dataWrite >> (8 * i);
                ram_data |= unsigned(bank[a + i]) << (8 * i);
            }
            ram_delay = 2;
        }
    }
    void draw(unsigned x, unsigned y) {
        unsigned dx = (x - screen_x) & 1023, dy = (y - screen_y) & 511;
        if (dx >= 320 || dy >= 240) return;
        unsigned a = 2048 * y + x * 2;
        unsigned color = vram[a] | (vram[a + 1] << 8);
        auto channel = [&](unsigned n) { return ((color >> n) & 31) * 255 / 31; };
        pixel(dy * 320 + dx, channel(0) << 16 | channel(5) << 8 | channel(10));
    }
    void video_memory() {
        // One doubleword per accepted transfer at twice the CPU rate.
        if (dut.ddr3_WE && !dut.ddr3_BUSY && dut.ddr3_ADDR < vram.size()) {
            const unsigned a = dut.ddr3_ADDR & ~7u;
            vram_address = a;
            ++vram_writes;
            for (unsigned i = 0; i < 8; i++)
                if (dut.ddr3_BE >> i & 1) vram[a + i] = dut.ddr3_DIN >> (8 * i);
            for (unsigned i = 0; i < 8; i += 2) {
                if (!(dut.ddr3_BE >> i & 3)) continue;
                unsigned x = (a + i) / 2 % 1024, y = a >> 11;
                draw(x, y);
                ++pixel_count;
            }
        }
        if (dut.ddr3_RD && !dut.ddr3_BUSY) {
            read_addr = dut.ddr3_ADDR & ~7u;
            remaining = dut.ddr3_BURSTCNT;
        }
        dut.ddr3_DOUT_READY = remaining != 0;
        if (remaining) {
            dut.ddr3_DOUT = 0;
            if (read_addr < vram.size())
                for (unsigned i = 0; i < 8; i++)
                    dut.ddr3_DOUT |= uint64_t(vram[read_addr + i]) << (8 * i);
            read_addr += 8;
            --remaining;
        }
        dut.ddr3_BUSY = remaining != 0;
    }
    void clocks(bool c1, bool c2, bool c3) {
        dut.clk1x = c1;
        dut.clk2x = dut.clkvid = c2;
        dut.clk3x = c3;
        dut.eval();
    }
    bool step() {
        dut.reset = cycles < 16;
        dut.joypad1_KeyLeft = bool(buttons & left);
        dut.joypad1_KeyRight = bool(buttons & right);
        dut.joypad1_KeyUp = bool(buttons & up);
        dut.joypad1_KeyDown = bool(buttons & down);
        dut.joypad1_KeyCross = bool(buttons & action);
        dut.joypad1_KeyStart = bool(buttons & start);
        // Relative phases from the console test bench (1x, 2x, 3x).
        clocks(0, 0, 1);
        video_memory();
        clocks(0, 1, 1);
        memory();
        clocks(0, 1, 0);
        pc = dut.tap_pc;
        active = dut.tap_ce && !dut.tap_reset;
        if (active && dut.tap_gp0) { gp0 = dut.tap_gp; ++gp0_words; }
        if (active && dut.tap_gte) { gte_opcode = dut.tap_cmd & 63; ++gte_ops; }
        if (active && dut.tap_gp1 && dut.tap_gp >> 24 == 5) {
            screen_x = dut.tap_gp & 1023;
            screen_y = dut.tap_gp >> 10 & 511;
            ++frames;
            latch();
            for (unsigned y = 0; y < 240; y++)
                for (unsigned x = 0; x < 320; x++)
                    draw((screen_x + x) & 1023, (screen_y + y) & 511);
        }
        clocks(1, 0, 1);
        clocks(1, 0, 0);
        video_memory();
        clocks(1, 1, 0);
        clocks(1, 1, 1);
        clocks(0, 0, 0);
        return true;
    }
};
