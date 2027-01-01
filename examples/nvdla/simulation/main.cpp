#include "VNV_nvdla.h"
#include "accelerator.hpp"
#include <cstdio>

int main(int argc, char** argv) {
    if (argc != 3 || !argv[1][0] || argv[1][1] || argv[1][0] < '0' || argv[1][0] > '3' ||
        !argv[2][0] || argv[2][1] || argv[2][0] < '0' || argv[2][0] > (argv[1][0] == '3' ? '9' : '3')) return 2;

    VerilatedContext context;
    context.commandArgs(argc, argv);
    context.threads(1);
    VNV_nvdla dut(&context);
    nvdla::Accelerator host(argv[1][0] - '0', argv[2][0] - '0');
    auto trace = [](unsigned cycle, char op, unsigned id, unsigned addr, uint64_t data) {
        std::printf("TRACE %u %c %x %x %016llx\n", cycle, op, id, addr, (unsigned long long)data);
    };
    while (!context.gotFinish() && !host.irq && !host.failure && host.cycle < host.limit)
        host.tick(dut, trace);
    dut.final();

    if (host.failure || !host.irq) {
        std::fprintf(stderr, "NVDLA failed (%u) at %u, writes to CSB %u, AXI reads %u, writes %u, IRQ %u, matched %u\n",
                     host.failure, host.cycle, host.pc, host.reads, host.writes, host.irq, host.checked);
        if (host.classifier) {
            std::fprintf(stderr, "Layer %u, last read %x, last write %x\n",
                         host.stage + 1, host.last_read, host.last_write);
            for (unsigned i = 0; i < host.shape.output_bytes(); ++i) {
                unsigned addr = host.shape.dst + i;
                auto golden = nvdla::mnist::expected(host.memory.data(), host.shape, i);
                if (host.stored[addr / 8] && golden != int8_t(host.memory[addr])) {
                    std::fprintf(stderr, "Byte %x expected %d got %d\n", addr, golden, int8_t(host.memory[addr]));
                    break;
                }
            }
            return 1;
        }
        for (unsigned i = 0; i < nvdla::pixels; ++i) {
            uint64_t golden = 0;
            for (unsigned k = 0; k < nvdla::channels; ++k) {
                uint8_t byte = nvdla::expected(host.filter, host.seed, i, k);
                golden |= uint64_t(byte) << (k * 8);
            }
            const auto result = host.load(nvdla::output + i * 8);
            if (golden != result) {
                std::fprintf(stderr, "pixel %u expected %016llx got %016llx\n", i,
                             (unsigned long long)golden, (unsigned long long)result);
                break;
            }
        }
        return 1;
    }
    std::printf("DONE %u %u %u %u %u", host.cycle, host.started, host.reads, host.writes, host.checked);
    if (host.classifier) {
        std::printf(" digit %u scores", nvdla::mnist::predict(host.memory.data()));
        for (unsigned i = 0; i < nvdla::mnist::classes; ++i)
            std::printf(" %d", int8_t(host.memory[nvdla::mnist::scores + i]));
    }
    std::printf("\n");
    return 0;
}
