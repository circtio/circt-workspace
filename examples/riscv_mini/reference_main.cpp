// A standalone Verilator harness for Chisel's original SystemVerilog. This
// process has its own guest memories and never reads the candidate's outputs.
#include "VCore.h"
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 3) return 2;
    std::ifstream image(argv[1]);
    const unsigned limit = std::stoul(argv[2]);
    constexpr unsigned count = 1 << 20;
    std::vector<uint32_t> instructions(count);
    unsigned offset = 0;
    // Upstream TestUtils splits a 128-bit row into four low-word-first words.
    for (std::string row; image >> row;) {
        if (row.size() != 32 || offset + 4 > count) return 2;
        for (int i = 24; i >= 0; i -= 8)
            instructions[offset++] = std::stoul(row.substr(i, 8), nullptr, 16);
    }
    if (!offset) return 2;
    auto data = instructions;
    VCore dut;
    dut.io_host_fromhost_valid = 0;
    dut.io_host_fromhost_bits = 0;
    uint32_t iresp = 0, dresp = 0;
    for (int cycle = -4; cycle < static_cast<int>(limit); ++cycle) {
        dut.clock = 0;
        dut.reset = cycle < 0;
        dut.io_icache_resp_valid = !dut.reset;
        dut.io_dcache_resp_valid = !dut.reset;
        dut.io_icache_resp_bits_data = iresp;
        dut.io_dcache_resp_bits_data = dresp;
        dut.eval();

        const uint32_t pc = dut.io_icache_req_bits_addr;
        const uint32_t address = dut.io_dcache_req_bits_addr;
        const uint32_t write = dut.io_dcache_req_bits_data;
        const unsigned mask = dut.io_dcache_req_valid ? dut.io_dcache_req_bits_mask : 0;
        const unsigned index = (address >> 2) % count;
        iresp = instructions[(pc >> 2) % count];
        dresp = data[index];  // RegNext samples the word before a write
        uint32_t lanes = 0;
        for (unsigned byte = 0; byte < 4; ++byte)
            if ((mask >> byte) & 1) lanes |= 0xffu << (8 * byte);
        data[index] = (dresp & ~lanes) | (write & lanes);

        if (cycle >= 0) {
            // Ignore payloads when the port is invalid or the lane unselected.
            std::cout << cycle << ' ' << +dut.io_icache_req_valid << ' '
                      << (dut.io_icache_req_valid ? pc : 0) << ' '
                      << +dut.io_icache_abort << ' ' << +dut.io_dcache_req_valid << ' '
                      << (dut.io_dcache_req_valid ? address : 0) << ' '
                      << mask << ' ' << (write & lanes) << ' '
                      << +dut.io_dcache_abort << ' ' << dut.io_host_tohost << '\n';
            if (dut.io_host_tohost) {
                dut.final();
                return dut.io_host_tohost == 1 ? 0 : 1;
            }
        }
        dut.clock = 1;
        dut.eval();
    }
    std::cerr << "Timed out waiting for nonzero tohost\n";
    return 3;
}
