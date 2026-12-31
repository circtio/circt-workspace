// Single-thread IBM A2O and its 32-bit LiteX Wishbone bridge.
#include "Va2owb.h"
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>

int main(int argc, char **argv) {
    Verilated::commandArgs(argc, argv);
    if (argc != 2) return 2;
    const unsigned n = std::atoi(argv[1]);
    if (!n || n > 63) return 2;
    Va2owb d;
    d.clk = d.cfg_wr = d.cfg_dat = d.wb_ack = d.wb_datr = 0;
    d.timerInterrupt = d.externalInterrupt = d.softwareInterrupt = d.externalInterruptS = 0;
    std::array<uint32_t, 4096> words{};
    words.fill(0x60000000); // nop
    // Set up the boot data ERAT as in dev/src/asm/boot.s, IBM Corp.
    // © 2020, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).
    // Only map low memory for the one running thread.
    words[0] = 0x3c608c00;  // lis r3,0x8c00 (select data ERAT)
    words[1] = 0x3800001f;  // li r0,31
    words[2] = 0x38400415;  // li r2,0x415 (supervisor, cache inhibited)
    words[3] = 0x38800000;  // li r4,0 (real page)
    words[4] = 0x3900025f;  // li r8,0x25f (valid, 1 MiB)
    words[5] = 0x7c7cfba6;  // mtspr MMUCR0,r3
    words[6] = 0x7c4011a6;  // eratwe r2,r0,2
    words[7] = 0x7c8009a6;  // eratwe r4,r0,1
    words[8] = 0x7d0001a6;  // eratwe r8,r0,0
    words[9] = 0x4c00012c;  // isync
    words[10] = 0x38600000 | n; // li r3,N
    words[11] = 0x38800000;     // li r4,0
    words[12] = 0x7c841a14;     // add r4,r4,r3
    words[13] = 0x3463ffff;     // addic. r3,r3,-1
    words[14] = 0x4082fff8;     // bne 0x30
    words[15] = 0x90801000;     // stw r4,0x1000(0)
    words[16] = 0x80a01000;     // lwz r5,0x1000(0)
    words[17] = 0x38a50001;     // addi r5,r5,1
    words[18] = 0x90a01040;     // stw r5,0x1040(0)
    words[19] = 0x48000000;     // b .
    // Follow IBM's LiteX bench with one wait cycle per Wishbone word.
    bool pending = false;
    unsigned requested = 0;
    unsigned stores = 0, retired = 0, pairs = 0;
    for (unsigned cycle = 0; cycle < 5000; ++cycle) {
        d.rst = cycle <= 10;
        d.clk = 1;
        d.eval();
        // CP2 pin layout is {valid, IFAR[19:0], ITAG[6:0]}.
        const uint32_t cp2[] = {d.completion0, d.completion1};
        if ((cp2[0] & cp2[1]) >> 27) ++pairs;
        for (unsigned lane = 0; lane < 2; ++lane) {
            if (!(cp2[lane] >> 27)) continue;
            ++retired;
            const uint32_t pc = ((cp2[lane] >> 7) & 0xfffff) << 2;
            std::printf("TRACE %u C%u %x %x\n", cycle, lane, pc, cp2[lane] & 127);
        }
        if (stores == 2) {
            std::printf("DONE %u %u %u\n", cycle, retired, pairs);
            d.final();
            return 0;
        }
        d.wb_ack = 0;
        if (pending) {
            const uint32_t addr = d.wb_adr;
            if (!d.wb_cyc || !d.wb_stb || addr != requested || (addr & 3) || addr >= words.size() * 4) {
                std::fprintf(stderr, "invalid Wishbone request at %x\n", addr);
                return 1;
            }
            uint32_t data = words[addr / 4];
            if (d.wb_we) {
                if (d.wb_sel != 15 || addr != 0x1000 + 64 * stores) {
                    std::fprintf(stderr, "unexpected store %x mask %x data %x\n", addr, d.wb_sel, d.wb_datw);
                    return 1;
                }
                words[addr / 4] = data = d.wb_datw;
                ++stores;
            }
            std::printf("TRACE %u %c %x %x\n", cycle, d.wb_we ? 'W' : 'R', addr, data);
            d.wb_datr = data;
            d.wb_ack = 1;
            pending = false;
        } else {
            pending = d.wb_cyc && d.wb_stb;
            requested = d.wb_adr;
        }
        d.clk = 0;
        d.eval();
        if (Verilated::gotFinish()) break;
    }
    std::fprintf(stderr, "A2O timeout after %u completions, %u stores\n", retired, stores);
    return 1;
}
