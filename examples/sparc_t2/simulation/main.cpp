// T2 FPGA board, with two banks of big-endian RAM behind Sun's bridges.
#include "Vt2.h"
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <exception>
#include <stdexcept>

namespace {
using Ram = std::array<uint64_t, 1024>;
constexpr uint64_t address_mask = (1ULL << 40) - 1;

struct Board {
    Ram memory{};
    unsigned stored = 0, finished = 0, picks = 0, dual = 0;
    unsigned cycle = 0;

    explicit Board(unsigned n) {
        // Power-on reset vector 0x20. Each strand runs the same program.
        memory.fill(0x0100000001000000ULL); // two SPARC nops
        memory[4] = 0x82102001c2f008a0ULL; // mov 1,%g1; stxa %g1,[%g0] ASI_LSU_CONTROL
        memory[5] = 0x8143e04001000000ULL; // membar #Sync; nop
        memory[6] = 0xcad80c608b296003ULL; // ldxa [%g0] ASI_INTR_ID,%g5; sll %g5,3,%g5
        memory[7] = 0x070000048600c005ULL; // sethi %hi(0x1000),%g3; add %g3,%g5,%g3
        memory[8] = 0x82102000c4d80c60ULL | (uint64_t(n) << 32); // mov N,%g1; ldxa [%g0] ASI_INTR_ID,%g2
        memory[9] = 0x8400800182a06001ULL; // add %g2,%g1,%g2; subcc %g1,1,%g1
        memory[10] = 0x12bffffe01000000ULL; // bne 0x48; nop (delay slot)
        memory[11] = 0x01000000c470e000ULL; // nop; stx %g2,[%g3]
        memory[12] = 0xc858e00088012001ULL; // ldx [%g3],%g4; inc %g4
        memory[13] = 0xc870e04010800000ULL; // stx %g4,[%g3+64]; ba . (then nop)
        memory[0x1000 / 8] = 0;
    }

    void bus(unsigned bank, bool request, bool write, uint64_t raw,
             uint8_t select, uint64_t data, unsigned tid, CData &ack, QData &reply) {
        if (!request || ack) {
            ack = 0;
            return;
        }
        const uint64_t addr = raw & address_mask;
        if ((addr & 7) || ((addr >> 6) & 1) != bank || addr >= memory.size()*8 || select != 0xff)
            throw std::runtime_error("invalid Wishbone transaction");
        uint64_t &word = memory.at(addr / 8);
        if (write) {
            unsigned bit = 1u << tid;
            if (addr == 0x1000 + tid*8 && !(stored & bit)) stored |= bit;
            else if (addr == 0x1040 + tid*8 && (stored & bit) && !(finished & bit)) finished |= bit;
            else throw std::runtime_error("unexpected or repeated store");
            word = data;
        }
        reply = word;
        ack = 1;
        std::printf("TRACE %u %c %u %llx %llx\n", cycle, write ? 'W' : 'R', tid,
                    (unsigned long long)addr, (unsigned long long)word);
    }

    void run(unsigned mask) {
        Vt2 d;
        d.enabled = mask;
        for (cycle = 0; cycle < 30000; ++cycle) {
            d.gclk = 0;
            d.cluster_arst_l = cycle >= 240;
            d.tcu_aclk = cycle < 240;
            d.eval();
            if (d.wbm_strobe_o8 && d.wbm_cycle_o8)
                throw std::runtime_error("unexpected I/O");
            bus(0, d.wbm_cycle_o0 && d.wbm_strobe_o0, d.wbm_we_o0, d.wbm_addr_o0,
                d.wbm_sel_o0, d.wbm_data_o0, d.tag0, d.wbm_ack_i0, d.wbm_data_i0);
            bus(1, d.wbm_cycle_o1 && d.wbm_strobe_o1, d.wbm_we_o1, d.wbm_addr_o1,
                d.wbm_sel_o1, d.wbm_data_o1, d.tag1, d.wbm_ack_i1, d.wbm_data_i1);
            d.eval();
            const unsigned p = d.picked;
            if (p) {
                picks |= p;
                if ((p & 15) && (p >> 4)) ++dual;
                std::printf("PICK %u %x\n", cycle, p);
            }
            d.gclk = 1;
            d.eval();
            if (finished == mask && picks == mask && d.spc_core_running_status == mask) {
                std::printf("DONE %u %x %u\n", cycle, picks, dual);
                d.final();
                return;
            }
            if (Verilated::gotFinish()) break;
        }
        std::fprintf(stderr,"active=%x picked=%x stored=%x finished=%x\n",
                     d.spc_core_running_status, picks, stored, finished);
        throw std::runtime_error("T2 did not complete");
    }
};
}

int main(int argc, char **argv) {
    Verilated::commandArgs(argc, argv);
    if (argc != 3) return 2;
    unsigned n = std::atoi(argv[1]), mask = std::atoi(argv[2]);
    if (!n || n > 31 || !mask || mask > 255) return 2;
    try {
        Board(n).run(mask);
    } catch (const std::exception &error) {
        std::fprintf(stderr, "%s\n", error.what());
        return 1;
    }
}
