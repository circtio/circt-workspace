#pragma once

#include <cstdint>
#include <deque>
#include <stdexcept>
#include <string>
#include <unordered_map>

namespace sparc_t1::physical {

// The serial wire protocol of cmp/bw_sys.v and tools/pli/iop/bw_sys.cc.
// Each call consumes MOSI and returns MISO on one rising edge of SSI_SCK.
class Ssi {
    static constexpr uint64_t boot_base = 0xfff0000000ULL;
    static constexpr uint32_t mask = 0x0fffffff;
    std::unordered_map<uint32_t, uint8_t> memory_;
    std::deque<bool> response_;
    int delay_ = 0, received_ = -1;
    bool parity_ = false;
    uint32_t command_ = 0;
    uint64_t data_ = 0, reads_ = 0, writes_ = 0, last_address_ = 0;

    void complete() {
        const bool read = command_ >> 30;
        const unsigned bytes = 1u << ((command_ >> 28) & 3);
        const auto offset = command_ & mask;
        last_address_ = boot_base | offset;
        if (offset % bytes != 0) throw std::runtime_error("unaligned SSI transfer");

        // +off_random_sys uses a three-edge turnaround. The counter runs
        // on the parity edge itself, so the response starts two edges later.
        delay_ = 3;
        response_.push_back(true);
        if (!read) {
            for (unsigned i = 0; i < bytes; ++i)
                memory_[offset + i] = static_cast<uint8_t>(data_ >> (56 - 8 * i));
            response_.push_back(true);
            response_.push_back(false);
            ++writes_;
            return;
        }

        bool parity = true;
        for (unsigned i = 0; i < bytes; ++i) {
            const auto found = memory_.find(offset + i);
            if (found == memory_.end())
                throw std::runtime_error("uninitialized SSI byte at PA " + std::to_string(last_address_ + i));
            for (int bit = 7; bit >= 0; --bit) {
                const bool value = (found->second >> bit) & 1;
                parity ^= value;
                response_.push_back(value);
            }
        }
        response_.push_back(parity);
        ++reads_;
    }

public:
    // A common image loader can feed the whole 40-bit memory image here.
    void write_byte(uint64_t pa, uint8_t byte) {
        if ((pa & ~uint64_t(mask)) == boot_base) memory_[pa & mask] = byte;
    }

    bool edge(bool mosi) {
        if (received_ == -1) {
            if (mosi) {
                received_ = 0;
                command_ = 0;
                data_ = 0;
                parity_ = true;
            }
        } else if (received_ < 95) {
            if (received_ < 31) command_ = (command_ << 1) | mosi;
            else data_ = (data_ << 1) | mosi;
            parity_ ^= mosi;
            ++received_;
        } else {
            received_ = -1;
            if (mosi != parity_) throw std::runtime_error("SSI request parity error");
            complete();
        }
        if (response_.empty() || (delay_ && --delay_)) return false;
        const bool miso = response_.front();
        response_.pop_front();
        return miso;
    }

    uint64_t reads() const { return reads_; }
    uint64_t writes() const { return writes_; }
    uint64_t last_address() const { return last_address_; }
};

}  // namespace sparc_t1::physical
