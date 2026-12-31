// Minimal TileLink manager for the SmallBoomV3Config program.
#include "VBoomBoard.h"
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <stdexcept>

namespace {
constexpr uint32_t rom = 0x10000;
constexpr uint32_t ram = 0x80000000;
constexpr uint32_t mailbox = 0x10020000;
constexpr std::array<uint32_t, 16> program = {
    0x00100093, // li x1,1
    0x01f09093, // slli x1,x1,31
    0x0000a203, // lw x4,0(x1)       (N from a cold line)
    0x00000293, // li x5,0
    0x004282b3, // add x5,x5,x4
    0xfff20213, // addi x4,x4,-1
    0xfe021ce3, // bne x4,x0,-8
    0x0050a423, // sw x5,8(x1)
    0x0080a303, // lw x6,8(x1)
    0x00130313, // addi x6,x6,1
    0x100203b7, // lui x7,0x10020
    0x0053a023, // sw x5,0(x7)
    0x0330000f, // fence rw,rw
    0x0063a223, // sw x6,4(x7)
    0x0330000f, // fence rw,rw
    0x0000006f  // jal x0,0
};

struct Manager {
    const unsigned n, latency;
    unsigned start = 0, left = 0, stores = 0;
    unsigned opcode = 0, size = 0, source = 0;
    uint32_t address = 0;
    bool grant = false;

    uint64_t read(uint32_t a) const {
        if (a >= rom && a < rom + 65536) {
            unsigned i = (a - rom) / 4;
            if (i >= program.size()) return 0x0000001300000013ULL; // nops
            return program[i] | (uint64_t(program[i + 1]) << 32);
        }
        if (a >= ram && a < ram + 64) return a == ram ? n : 0;
        throw std::runtime_error("invalid TileLink read");
    }

    void drive(VBoomBoard &d, unsigned cycle) const {
        d.a_ready = !left && !grant;
        d.d_valid = left && cycle >= start;
        d.d_size = size;
        d.d_source = source;
        d.d_param = 0;
        d.d_opcode = opcode;
        d.d_data = d.d_valid && (opcode == 1 || opcode == 5) ? read(address) : 0;
    }

    void sample(VBoomBoard &d, unsigned cycle) {
        if (d.c_valid) throw std::runtime_error("unexpected TileLink release");
        if (d.e_valid) {
            std::printf("TRACE %u E %u\n", cycle, d.e_sink);
            if (!grant || d.e_sink) throw std::runtime_error("unexpected GrantAck");
            grant = false;
        }
        if (d.d_valid && d.d_ready) {
            std::printf("TRACE %u D %u %u %llx\n", cycle, opcode, source, (unsigned long long)d.d_data);
            address += 8;
            if (!--left && (opcode == 4 || opcode == 5)) grant = true;
        }
        if (!d.a_valid || !d.a_ready) return;
        address = d.a_address;
        size = d.a_size;
        source = d.a_source;
        start = cycle + latency;
        std::printf("TRACE %u A %u %u %u %u %x %x\n", cycle, d.a_opcode, d.a_param,
                    size, source, address, d.a_mask);
        if (size > 6 || (address & ((1u << size) - 1)))
            throw std::runtime_error("invalid TileLink size or alignment");
        left = size > 3 ? 1u << (size - 3) : 1;
        switch (d.a_opcode) {
        case 0: // PutFullData
        case 1: { // PutPartialData
            if (size != 2 || stores >= 2 || address != mailbox + 4 * stores || d.a_mask != (15u << (4 * stores)))
                throw std::runtime_error("unexpected mailbox store");
            uint32_t data = d.a_data >> (32 * stores);
            std::printf("TRACE %u W %x %x\n", cycle, address, data);
            ++stores;
            opcode = 0; // AccessAck
            break;
        }
        case 4: // Get
            opcode = 1; // AccessAckData
            break;
        case 6: // AcquireBlock
            opcode = 5; // GrantData toT
            break;
        case 7: // AcquirePerm
            opcode = 4; // Grant toT
            left = 1;
            break;
        default:
            throw std::runtime_error("unsupported TileLink opcode");
        }
    }
};
}

int main(int argc, char **argv) {
    Verilated::commandArgs(argc, argv);
    if (argc != 3) return 2;
    const unsigned n = std::atoi(argv[1]), latency = std::atoi(argv[2]);
    if (!n || n > 63 || !latency || latency > 32) return 2;
    VBoomBoard d;
    Manager bus{n, latency};
    unsigned commits = 0, recoveries = 0;
    try {
        for (unsigned cycle = 0; cycle < 10000; ++cycle) {
            d.reset = cycle < 16;
            d.clock = 0;
            bus.drive(d, cycle);
            d.eval();
            if (!d.reset) {
                if (d.exception) throw std::runtime_error("exception at ROB head");
                if (d.commit) {
                    std::printf("TRACE %u C %x %08x\n", cycle, d.head, d.instruction);
                    ++commits;
                }
                if (d.allocate || d.resolve || d.mispredict) {
                    std::printf("TRACE %u B %u %u %x %x %u\n", cycle, d.allocate, d.tag,
                                d.mask, d.resolve, d.mispredict);
                    recoveries += d.mispredict;
                }
                bus.sample(d, cycle);
            }
            d.clock = 1;
            d.eval();
            if (bus.stores == 2 && !bus.left && !bus.grant) {
                std::printf("DONE %u %u %u\n", cycle, commits, recoveries);
                d.final();
                return 0;
            }
            if (Verilated::gotFinish()) break;
        }
        throw std::runtime_error("BOOM timed out");
    } catch (const std::exception &error) {
        std::fprintf(stderr, "%s after %u instructions, %u stores\n", error.what(), commits, bus.stores);
        return 1;
    }
}
