#include "VT1.h"
#include "simulation/l2/preload.hpp"

#include <iostream>

int main(int argc, char** argv) {
    VerilatedContext context;
    context.threads(1);
    VT1 dut{&context, "t1_test"};
    auto cycle = [&] {
        dut.rclk = 1;
        dut.eval();
        dut.rclk = 0;
        dut.eval();
    };
    try {
        dut.rclk = dut.enable = dut.wr = 0;
        dut.eval();
        cycle();
        auto watch = sparc_t1::l2::preload(dut, argv[1]);
        dut.enable = 1;
        cycle();
        dut.enable = 0;
        cycle();
        std::cout << std::hex << unsigned(dut.valid) << " " << (dut.tag_data >> 6)
                  << " " << dut.word << "\n";
        dut.enable = dut.wr = 1;
        cycle();
        sparc_t1::l2::readback(watch, argv[2]);
        dut.final();
    } catch (const std::exception& error) {
        std::cerr << error.what() << "\n";
        return 1;
    }
}
