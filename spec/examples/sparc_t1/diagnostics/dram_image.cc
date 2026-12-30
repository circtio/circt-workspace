#include "simulation/physical/dram_image.hpp"

#include <iostream>
#include <vector>

using namespace sparc_t1::physical;

struct Sample {
    uint64_t pa, hi, lo;
    unsigned ch, rank, bank, row, col, cb;
};

template <class F>
void rejected(F test) {
    try { test(); }
    catch (const std::runtime_error &) { return; }
    throw std::runtime_error("invalid DDR2 operation was accepted");
}

int main() {
    DramImage image;
    image.write_byte(0xfff0000000ULL, 0xab); // SSI is not DRAM.
    rejected([&] { image.read(0, 0, 0, 0, 0); });
    image.write_byte(0, 1);
    rejected([&] { image.read(0, 0, 0, 0, 0); });
    rejected([&] { image.write_byte(1ULL << 37, 0); });

    std::vector<Sample> vectors;
    Sample s;
    while (std::cin >> std::hex >> s.pa >> s.hi >> s.lo >> s.ch >> s.rank >> s.bank >> s.row >> s.col >> s.cb) {
        for (int i = 0; i < 16; ++i)
            image.write_byte(s.pa + i, (i < 8 ? s.hi : s.lo) >> (56 - 8 * (i & 7)));
        vectors.push_back(s);
    }
    for (const auto &v : vectors) {
        const auto beat = image.read(v.ch, v.rank, v.bank, v.row, v.col);
        if (beat.hi != v.hi || beat.lo != v.lo || beat.cb != v.cb) {
            std::cerr << "PA " << std::hex << v.pa << " received " << beat.hi << ' ' << beat.lo
                      << ' ' << beat.cb << ", expected " << v.hi << ' ' << v.lo << ' ' << v.cb;
            return 1;
        }
    }
    rejected([&] { image.read(4, 0, 0, 0, 0); });
    rejected([&] { image.read(0, 4, 0, 0, 0); });
    rejected([&] { image.read(0, 0, 8, 0, 0); });
    rejected([&] { image.read(0, 0, 0, 32768, 0); });
    rejected([&] { image.read(0, 0, 0, 0, 2048); });
    // Never silently correct ECC on a write driven by the chip.
    image.write(1, 3, 5, 9, 7, DramBeat{11, 22, 0x1234});
    const auto data = image.read(1, 3, 5, 9, 7);
    if (data.lo != 11 || data.hi != 22 || data.cb != 0x1234) return 2;
    std::cout << vectors.size() << '\n';
}
