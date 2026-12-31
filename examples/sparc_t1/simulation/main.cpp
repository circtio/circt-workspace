// OpenSPARC T1 chip8 diagnostic driver. Only the reference model has a
// Verilator timing queue. All other inputs and observations are identical.
#include "VT1.h"
#include "simulation/l2/preload.hpp"
#include "simulation/chip8.hpp"

#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>

namespace {
using sparc_t1::physical::Board;
using sparc_t1::physical::BootMemory;
constexpr uint64_t never = std::numeric_limits<uint64_t>::max();
using sparc_t1::physical::Program;
using sparc_t1::physical::field;
using sparc_t1::physical::settle;

// Sun's pc_cmp checks 40-bit physical trap addresses. Retain both that
// address and the 48-bit virtual PC, with core 0 in the low bits.
struct Monitor {
    const Program& program;
    std::ofstream trace{"retire.tsv"}, requests{"dram.tsv"};
    uint32_t cycles = 0, retired = 0, last = 0, good = 0, complete = 0;
    std::array<uint64_t, 32> pc{};
    std::array<uint32_t, 32> progress{};

    explicit Monitor(const Program& p) : program(p) {
        trace.exceptions(std::ios::badbit | std::ios::failbit);
        requests.exceptions(std::ios::badbit | std::ios::failbit);
    }

    bool sample(const VT1& dut, const Board& board) {
        ++cycles;
        // Observe the L2 requests independently of the physical DIMM.
        // Only the external pins can deliver data to the controllers.
        if (dut.dram_write) throw std::runtime_error("unexpected L2 writeback to DRAM");
        for (unsigned bank = 0; bank < 4; ++bank) {
            if (!(dut.dram_read >> bank & 1)) continue;
            requests << cycles << '\t' << bank << '\t' << std::hex
                     << field(dut.dram_address, bank * 40, 40) << std::dec << '\n';
        }
        for (unsigned core = 0; core < 8; ++core) {
            if (!(dut.retire_valid >> core & 1)) continue;
            const auto strand = core * 4 + ((dut.retire_strand >> (2 * core)) & 3);
            const auto value = field(dut.retire_pc, 48 * core, 48);
            const auto pa = field(dut.retire_pa, 40 * core, 40);
            trace << cycles << '\t' << strand << '\t' << std::hex << value << '\t' << pa << std::dec << '\n';
            pc[strand] = value;
            progress[strand] = last = cycles;
            ++retired;
            if (program.bad.count(pa)) throw std::runtime_error("bad trap on strand " + std::to_string(strand));
            if (program.unsupported.count(pa)) throw std::runtime_error("unsupported Sun event on strand " + std::to_string(strand));
            if (program.good.count(pa)) {
                good |= 1U << strand;
                if (good & ~program.mask) throw std::runtime_error("unexpected strand at a good trap");
            }
        }
        // TSO permits store-buffer forwarding into the final load. Let
        // any outstanding writes reach the L2 arrays before checking ECC
        // and data. Bad traps and external writes remain fatal.
        if (good == program.mask && !complete) complete = cycles;
        if (complete && (program.mask == 1 || cycles - complete == 128)) return true;
        if (cycles >= program.max_cycle) throw std::runtime_error("Sun max_cycle expired");
        if (cycles - last >= program.stall_limit) throw std::runtime_error("no W-stage progress within rtl_timeout");
        for (unsigned i = 0; i < progress.size(); ++i) {
            if (progress[i] && !(good >> i & 1) && cycles - progress[i] >= program.stall_limit)
                throw std::runtime_error("rtl_timeout on active strand " + std::to_string(i));
        }
        if (cycles % 1000 == 0) {
            trace.flush();
            requests.flush();
            std::cerr << board.describe() << " cycles=" << cycles << " retired=" << retired
                      << " good=0x" << std::hex << good << std::dec << '\n';
        }
        return false;
    }

    void report() const {
        std::cerr << "cycles=" << cycles << " retired=" << retired << " good=0x" << std::hex << good;
        for (unsigned i = 0; i < 32; ++i)
            if (pc[i]) std::cerr << " pc[" << std::dec << i << "]=0x" << std::hex << pc[i];
        std::cerr << std::dec << '\n';
    }
};

void run(VerilatedContext& context, VT1& dut, Board& board, BootMemory& dram, Monitor& monitor) {
    board.initialize(dut);
    // Both chip8_mini and chip8 specify -fast_boot. red_pcr_pic's
    // +no_slam_init is a separate control for register-file initialization.
    dut.fast_boot = 1;
    settle(dut, board, dram, 0);
    const auto watch = sparc_t1::l2::preload(dut, "load.txt");
    bool clock = dut.physical_cmp_clock;
    uint64_t sample_at = never;
    uint64_t last_clock = 0;
    while (!context.gotFinish()) {
        auto now = std::min(board.next_time(), sample_at);
#ifdef T1_TIMED_REF
        if (dut.eventsPending()) now = std::min(now, dut.nextTimeSlot());
#endif
        if (now <= context.time() || now == never) throw std::runtime_error("invalid chip8 event time");
        context.time(now);
        settle(dut, board, dram, now);
        if (dut.physical_cmp_clock && !clock && board.ready()) {
            // Include the delayed local rising edge and settle combinational paths.
            sample_at = now + 11;
            last_clock = now;
        }
        clock = dut.physical_cmp_clock;
        if (now == sample_at) {
            sample_at = never;
            if (monitor.sample(dut, board)) {
                if (!dram.reads()) throw std::runtime_error("no DDR2 read observed on the physical pins");
                monitor.requests.close();
                monitor.trace.close();
                sparc_t1::l2::readback(watch, "readback.txt");
                std::ofstream result("cycles.txt");
                result << monitor.cycles << ' ' << monitor.retired << '\n';
                result.close();
                if (!result) throw std::runtime_error("could not save diagnostic counts");
                return;
            }
        }
        if (now - last_clock > 50000000) throw std::runtime_error("chip8 clock or reset stalled");
    }
    throw std::runtime_error("premature Verilog finish");
}
}  // namespace

int main(int argc, char** argv) {
    VerilatedContext context;
    context.commandArgs(argc, argv);
    context.threads(1);
    Board board;
    BootMemory dram;
    try {
        VT1 dut(&context);
        std::ifstream file("program.txt");
        const Program program(board, dram, file);
        Monitor monitor(program);
        try {
            run(context, dut, board, dram, monitor);
        } catch (...) {
            monitor.report();
            throw;
        }
        dut.final();
        std::cout << board.describe() << ' ' << dram.describe() << " cycles=" << monitor.cycles << " retired=" << monitor.retired
                  << " good=0x" << std::hex << monitor.good << std::dec << std::endl;
        return 0;
    } catch (const std::exception& error) {
        std::cerr << board.describe() << ' ' << dram.describe() << '\n' << error.what() << std::endl;
        return 1;
    }
}
