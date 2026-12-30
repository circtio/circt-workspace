#include "simulation/physical/dram_image.hpp"

#include <iostream>
#include <vector>

// cmp_mem.v:191-195, default four-channel 2G DIMMs (outside DRAM_SAT).
static int dram_type = 0x1005;
#include "sun_dram.inc"

struct Sample {
    uint64_t pa, hi, lo;
};

int main() {
    sparc_t1::physical::DramImage image;
    std::vector<Sample> samples;
    uint64_t base;
    while (std::cin >> std::hex >> base) {
        for (unsigned offset = 0; offset < 64; offset += 16) {
            Sample s{base + offset, 0, 0};
            if (!(std::cin >> s.hi >> s.lo)) return 1;
            for (unsigned i = 0; i < 16; ++i)
                image.write_byte(s.pa + i, (i < 8 ? s.hi : s.lo) >> (56 - 8 * (i & 7)));
            if (s.pa < 0xfff0000000ULL) samples.push_back(s);
        }
    }

    // Load the complete image before any lookup so aliases cannot hide.
    unsigned counts[4] = {};
    for (const auto &s : samples) {
        int channel, handle;
        const auto slot = cal_4channel(s.pa, &channel, &handle);
        // verif/model/verilog/mem/dram/dimm.v:159-160 packs the PLI key
        // as {rank, row, column[10:2], bank, column[1:0]}.
        const unsigned rank = (slot >> 29) & 3;
        const auto beat = image.read(channel, rank, (slot >> 2) & 7, (slot >> 14) & 0x7fff,
                                     ((slot >> 3) & 0x7fc) | (slot & 3));
        char bytes[16], ecc[4], cb[4];
        for (unsigned i = 0; i < 16; ++i)
            bytes[i] = (i < 8 ? s.hi : s.lo) >> (56 - 8 * (i & 7));
        hamming(bytes, ecc);
        addr_parity(ecc, s.pa, cb, 0, 0);
        // cmp_mem.v:367-385 assigns DIMM0 to the first two ECC handles.
        const unsigned expected = (cb[1] << 12) | (cb[0] << 8) | (cb[3] << 4) | cb[2];
        if (beat.hi != s.hi || beat.lo != s.lo || beat.cb != expected) {
            std::cerr << "PA " << std::hex << s.pa << " received " << beat.hi << ' ' << beat.lo << ' '
                      << beat.cb << ", Sun expected " << s.hi << ' ' << s.lo << ' ' << expected << '\n';
            return 2;
        }
        ++counts[rank];
    }
    std::cout << counts[0] << ' ' << counts[1] << ' ' << counts[2] << ' ' << counts[3] << '\n';
}
