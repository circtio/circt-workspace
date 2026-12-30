#pragma once

#include <cstdint>
#include <stdexcept>
#include <string>
#include <unordered_map>

namespace sparc_t1::physical {

// Raw pin order in ch_mem.v. DIMM0 is DQ[127:64] and CB[15:8].
struct DramBeat {
    uint64_t lo, hi;
    uint16_t cb;
};

class DramImage {
    struct Entry {
        DramBeat data{};
        uint16_t initialized = 0;
    };
    std::unordered_map<uint64_t, Entry> entries_;

    // Invert dram_addr_gen.v for chip8's +STACK_DIMM +RANK_DIMM,
    // four-channel, eight-bank, 15-row / 11-column layout. The caller
    // already removed ADDR[10] (auto-precharge) from the column.
    static uint64_t address(unsigned channel, unsigned rank, unsigned bank, unsigned row, unsigned column) {
        if (channel >= 4 || rank >= 4 || bank >= 8 || row >= 32768 || column >= 2048)
            throw std::runtime_error("invalid chip8 DDR2 address");
        const uint64_t pa = (uint64_t(rank) << 35) | (uint64_t(row) << 20) |
                            ((column >> 2) << 11) | (channel << 6) | ((column & 3) << 4);
        return pa | (((bank ^ (pa >> 18) ^ (pa >> 28)) & 7) << 8);
    }

    // GF(16), primitive polynomial x^4 + x + 1.
    static unsigned multiply(unsigned a, unsigned b) {
        unsigned product = 0;
        while (b) {
            if (b & 1) product ^= a;
            b >>= 1;
            a = (a << 1) ^ ((a & 8) ? 0x13 : 0);
        }
        return product;
    }

    // dram_ecc_gen.v numbers the 32 symbols from the least significant
    // nibble. The two groups of 15 have identical coefficient columns
    // for syndromes 0 and 3. dram_dp.v inverts all CB bits on odd PA parity.
    static uint16_t check_bits(uint64_t pa, const DramBeat &beat) {
        static constexpr unsigned inverse[] = {1, 9, 14, 13, 11, 7, 6, 15, 2, 12, 5, 10, 4, 3, 8};
        const unsigned w30 = (beat.hi >> 56) & 15, w31 = beat.hi >> 60;
        unsigned p0 = w31, p1 = w30 ^ w31, p2 = p1, p3 = w30;
        for (unsigned i = 0; i < 15; ++i) {
            const unsigned low = (beat.lo >> (4 * i)) & 15;
            const unsigned high = i == 0 ? beat.lo >> 60 : (beat.hi >> (4 * (i - 1))) & 15;
            p0 ^= multiply(i + 1, low ^ high);
            p1 ^= low;
            p2 ^= high;
            p3 ^= multiply(inverse[i], low ^ high);
        }
        uint16_t cb = (p0 << 12) | (p1 << 8) | (p2 << 4) | p3;
        for (auto bits = pa >> 8; bits; bits &= bits - 1) cb ^= 0xffff;
        return cb;
    }

public:
    // Feed complete, big-endian image beats. SSI occupies a separate device.
    void write_byte(uint64_t pa, uint8_t byte) {
        if ((pa >> 28) == 0xfff) return;
        if (pa >= (1ULL << 37)) throw std::runtime_error("PA outside chip8 DDR2 and SSI");
        auto &entry = entries_[pa & ~uint64_t(15)];
        auto &word = (pa & 8) ? entry.data.lo : entry.data.hi;
        const unsigned shift = 56 - 8 * (pa & 7);
        word = (word & ~(uint64_t(0xff) << shift)) | (uint64_t(byte) << shift);
        entry.initialized |= 1u << (pa & 15);
        if (entry.initialized == 0xffff) entry.data.cb = check_bits(pa, entry.data);
    }

    DramBeat read(unsigned channel, unsigned rank, unsigned bank, unsigned row, unsigned column) const {
        const auto pa = address(channel, rank, bank, row, column);
        const auto found = entries_.find(pa);
        if (found == entries_.end() || found->second.initialized != 0xffff)
            throw std::runtime_error("uninitialized DDR2 beat at PA " + std::to_string(pa));
        return found->second.data;
    }

    // A physical write carries its own check bits, including deliberate errors.
    void write(unsigned channel, unsigned rank, unsigned bank, unsigned row, unsigned column, const DramBeat &beat) {
        entries_[address(channel, rank, bank, row, column)] = {beat, 0xffff};
    }
};

} // namespace sparc_t1::physical
