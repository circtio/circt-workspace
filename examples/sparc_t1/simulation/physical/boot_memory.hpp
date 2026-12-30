#pragma once

#include "board.hpp"
#include "dram_image.hpp"

#include <array>
#include <cstdint>
#include <deque>
#include <sstream>
#include <stdexcept>
#include <string>

namespace sparc_t1::physical {

// Sun's functional ch_mem.v and dimm.v, restricted to the chip8 cold-boot
// read path. Observe physical CK and commands, drive DQ/CB and strobes.
// No internal transaction or CPU state is used to generate a response.
class BootMemory {
    static constexpr uint64_t strobes = (1ULL << 36) - 1;
    struct Row {
        unsigned rank = 0, address = 0;
        bool open = false;
    };
    struct Burst {
        uint64_t first;
        Row row;
        unsigned bank, column;
    };
    struct Channel {
        bool clock = false, active = false;
        unsigned cas = 0, additive = 0, length = 0;
        uint64_t edge = 0;
        std::array<Row, 8> rows{};
        std::deque<Burst> queue;
    };
    std::array<Channel, 4> channels_{};
    DramImage image_;
    uint64_t reads_ = 0, last_time_ = 0;
    unsigned last_channel_ = 0, last_bank_ = 0, last_rank_ = 0, last_row_ = 0, last_column_ = 0;

    void command(Channel& c, unsigned channel, uint64_t now, unsigned cs, unsigned code,
                 unsigned bank, unsigned addr) {
        if (cs == 15) return;
        if (code == 0 && !c.active) {  // Mode registers before the first ACTIVATE.
            if (bank == 0) {
                c.length = 1u << (addr & 7);
                c.cas = (addr >> 4) & 7;
            } else if (bank == 1) {
                c.additive = (addr >> 3) & 7;
            }
            return;
        }
        if (code == 4) throw std::runtime_error("unexpected physical DDR2 write during boot");
        if (code != 3 && code != 5) return;  // NOP, PRECHARGE, REFRESH etc.
        const unsigned selected = cs ^ 15;
        if (selected & (selected - 1)) throw std::runtime_error("multiple DDR2 ranks selected");
        const unsigned rank = ((selected & 12) ? 2 : 0) | ((selected & 10) ? 1 : 0);
        auto& row = c.rows.at(bank);
        if (code == 3) {
            c.active = true;
            row = {rank, addr, true};
            return;
        }
        if (!row.open || row.rank != rank) throw std::runtime_error("DDR2 read without matching ACTIVATE");
        if (c.length != 4 || !c.cas) throw std::runtime_error("unsupported DDR2 mode for boot");
        // Registered commands execute at the next rising edge. The 400 ps
        // register delay is shorter than any half-period of chip8. ReadLat
        // adds one further clock for +SYSTEM_DV_MATCH=2. A10 is auto-close.
        const auto first = c.edge + 2 * (1 + c.cas + c.additive + 1);
        const unsigned column = ((addr >> 1) & 0x400) | (addr & 0x3ff);
        if (!c.queue.empty() && first < c.queue.back().first + 4)
            throw std::runtime_error("overlapping DDR2 read bursts");
        c.queue.push_back({first, row, bank, column});
        last_time_ = now;
        last_channel_ = channel;
        last_rank_ = rank;
        last_bank_ = bank;
        last_row_ = row.address;
        last_column_ = column;
        ++reads_;
    }

    void observe_pins(Ddr& pins, unsigned channel, uint64_t now, unsigned clock,
                      unsigned cs, unsigned code, unsigned bank, unsigned addr) {
        auto& c = channels_[channel];
        const bool high = clock & 1;  // ch_mem connects both DIMMs to CK_P[0].
        if (high == c.clock) return;
        c.clock = high;
        ++c.edge;
        if (high) command(c, channel, now, cs, code, bank, addr);
        pins = {};
        if (c.queue.empty()) return;
        const auto& burst = c.queue.front();
        if (c.edge + 2 < burst.first) return;
        pins.dqs = {0, strobes};  // One full CK preamble.
        if (c.edge < burst.first) return;
        const unsigned index = c.edge - burst.first;
        const unsigned column = (burst.column & ~3u) | ((burst.column + index) & 3);
        auto beat = image_.read(channel, burst.row.rank, burst.bank, burst.row.address, column);
        pins.dqs.value = (index & 1) ? 0 : strobes;
        for (unsigned i = 0; i < 4; ++i) {
            const auto word = (i < 2 ? beat.lo : beat.hi) >> (32 * (i & 1));
            pins.dq[i] = {static_cast<uint32_t>(word), 0xffffffff};
        }
        pins.cb = {beat.cb, 0xffff};
        if (index == 3) c.queue.pop_front();
    }

public:
    void write_byte(uint64_t pa, uint8_t byte) { image_.write_byte(pa, byte); }
    uint64_t reads() const { return reads_; }

    // Call after eval() and before Board::resolve(), including re-evaluations
    // at the same time. Only changes of the package clock advance the burst.
    template<class Dut> void observe(const Dut& d, Board& board, uint64_t now) {
#define T1_DDR_COMMAND(k) \
        observe_pins(board.ddr[k], k, now, d.DRAM##k##_CK_P, d.DRAM##k##_CS_L, \
                     (d.DRAM##k##_RAS_L << 2) | (d.DRAM##k##_CAS_L << 1) | d.DRAM##k##_WE_L, \
                     d.DRAM##k##_BA, d.DRAM##k##_ADDR)
        T1_DDR_COMMAND(0);
        T1_DDR_COMMAND(1);
        T1_DDR_COMMAND(2);
        T1_DDR_COMMAND(3);
#undef T1_DDR_COMMAND
    }

    std::string describe() const {
        std::ostringstream out;
        out << "dram_reads=" << reads_ << " last_rd_ps=" << last_time_ << " channel=" << last_channel_
            << " rank=" << last_rank_ << " bank=" << last_bank_ << " row=" << last_row_
            << " column=" << last_column_;
        return out.str();
    }
};

}  // namespace sparc_t1::physical
