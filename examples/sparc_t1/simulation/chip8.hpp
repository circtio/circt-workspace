#pragma once

// Both the native diagnostic and the browser load the same chip8 image.
// A stream can be backed by a file or a ROM embedded in WebAssembly.
#include "physical/board.hpp"
#include "physical/boot_memory.hpp"

#include <cstdint>
#include <istream>
#include <set>
#include <stdexcept>
#include <string>

namespace sparc_t1::physical {
constexpr uint64_t physical_mask = (1ULL << 40) - 1;

struct Program {
    uint32_t max_cycle, stall_limit, mask;
    std::set<uint64_t> good, bad, unsupported;

    static unsigned nibble(char c) {
        if (c >= '0' && c <= '9') return c - '0';
        if (c >= 'a' && c <= 'f') return c - 'a' + 10;
        throw std::runtime_error("invalid chip8 memory digit");
    }

    Program(Board& board, BootMemory& dram, std::istream& file) {
        std::string header;
        if (!(file >> header >> max_cycle >> stall_limit >> mask) || header != "T1-PROGRAM-2" ||
            !max_cycle || !stall_limit || !mask)
            throw std::runtime_error("invalid chip8 diagnostic");
        std::string kind;
        uint64_t pa, next = 0;
        while (file >> kind) {
            if (!(file >> std::hex >> pa) || pa > physical_mask)
                throw std::runtime_error("invalid diagnostic address");
            if (kind == "good") good.insert(pa);
            else if (kind == "bad") bad.insert(pa);
            else if (kind == "event") unsupported.insert(pa);
            else if (kind == "dram") {
                std::string line;
                if (!(file >> line) || line.size() != 128 || pa >= (1ULL << 37) || (pa & 63) || pa < next)
                    throw std::runtime_error("invalid chip8 memory line");
                for (unsigned i = 0; i < 64; ++i)
                    dram.write_byte(pa + i, (nibble(line[2 * i]) << 4) | nibble(line[2 * i + 1]));
                next = pa + 64;
            } else if (kind == "ssi") {
                unsigned value;
                if (!(file >> value) || value > 255) throw std::runtime_error("invalid SSI byte");
                board.write_byte(pa, value);
            } else throw std::runtime_error("unknown diagnostic entry " + kind);
        }
        if (!file.eof() || !next || good.empty() || bad.empty()) throw std::runtime_error("incomplete chip8 diagnostic");
    }
};

template<class Bus>
uint64_t field(const Bus& words, unsigned start, unsigned width) {
    uint64_t value = 0;
    for (unsigned i = 0; i < width; ) {
        const auto index = (start + i) / 32;
        const auto low = (start + i) % 32;
        value |= uint64_t(words[index] >> low) << i;
        i += 32 - low;
    }
    return value & ((1ULL << width) - 1);
}

template<class Model>
void settle(Model& dut, Board& board, BootMemory& dram, uint64_t now) {
    board.drive(dut, now);
    for (unsigned i = 0; i < 32; ++i) {
        dut.eval();
        dram.observe(dut, board, now);
        if (!board.resolve(dut, now)) return;
    }
    throw std::runtime_error("chip8 pads did not settle");
}

}  // namespace sparc_t1::physical
