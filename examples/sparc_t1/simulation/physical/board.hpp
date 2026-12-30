#pragma once

#include "pll.hpp"
#include "ssi.hpp"

#include <algorithm>
#include <array>
#include <cstdint>
#include <deque>
#include <limits>
#include <sstream>
#include <stdexcept>
#include <string>

namespace sparc_t1::physical {

struct Drive {
    uint64_t value = 0;
    uint64_t enable = 0;
};

struct Ddr {
    std::array<Drive, 4> dq{};
    Drive cb, dqs;
};

// Single cold boot of the chip8 system. Time is absolute picoseconds. Both
// Verilated designs share this environment. Sun's delayed reference HDL has
// additional events which the harness interleaves with next_time().
class Board {
    static constexpr uint64_t never = std::numeric_limits<uint64_t>::max();
    using Lanes = std::array<uint64_t, 4>;
    struct DqsEvent { uint64_t time; Lanes lanes; };
    std::deque<DqsEvent> dqs_events_;
    Lanes dqs_{};
    Pll pll_;
    const bool accelerated_;
    bool ready_ = false, all_cken_ = false, power_ = false;
    bool serial_clock_ = false, miso_ = false, efa_request_ = false;
    bool pack_parity_ = false, parity_ = true;
    unsigned clocks_ = 0;
    std::array<unsigned, 2> dok_cycles_{};
    uint64_t now_ = 0, j_edges_ = 0, cmp_edges_ = 0, release_edge_ = never;
    uint64_t power_at_ = 703, j_at_ = 911, tck_at_ = 5000, rng_at_ = 500000;
    uint64_t phase_at_ = never, raw_at_ = never, efa_at_ = never, reads_ = 0;

    // Only the raised hardware has a phase pin. In the independent Sun
    // reference the original 10 ps continuous assignments remain active.
    template<class Dut>
    static auto phase(Dut& d, bool value, int) -> decltype(void(d.phase_10ps = value)) {
        d.phase_10ps = value;
    }
    template<class Dut> static void phase(Dut&, bool, long) {}

    template<class Pin>
    static bool update(Pin& pin, uint64_t value) {
        const auto next = static_cast<Pin>(value);
        if (pin == next) return false;
        pin = next;
        return true;
    }

    // Resolve strong drivers per bit before applying the idle pulls. A
    // contradictory double drive is outside the two-state model.
    template<class Pin>
    static bool bus(Pin& pin, uint64_t data, uint64_t oe, Drive external, uint64_t idle, const char* name) {
        if ((data ^ external.value) & oe & external.enable)
            throw std::runtime_error(std::string("pad contention on ") + name);
        return update(pin, (data & oe) | (external.value & external.enable) | (idle & ~(oe | external.enable)));
    }

    // cmp_top.v:1266 and cmp_clk.v:632. Startup pull-ups also read as
    // DOK_ON, so only count samples once cold reset has been released.
    // An actual fatal request would restart the chip via a warm reset.
    void sample_pack(unsigned bank, unsigned value) {
        auto& run = dok_cycles_[bank];
        run = value == 7 ? run + 1 : 0;
        if (run == 4)
            throw std::runtime_error("J_PACK" + std::to_string(bank) + " DOK fatal requests warm reset");
    }

    template<class Dut> void j_posedge(Dut& d) {
        ++j_edges_;
        if (ready_) {
            sample_pack(0, d.J_PACK0_in);
            sample_pack(1, d.J_PACK1_in);
        }
        if (j_edges_ == 15) d.PWRON_RST_L = 1;
        if (j_edges_ >= 5 && release_edge_ == never && d.physical_all_cken)
            release_edge_ = j_edges_ + 20;
        if (j_edges_ == release_edge_) {
            d.J_RST_L = 1;
            ready_ = true;
        }
        // cmp_top.v:1123,1343 samples j_req_out_l_0[0] (J_REQ0_OUT_L).
        // J_REQ1_OUT_L is bit 1 on that same bus. Six idle request and
        // five idle pack ports contribute odd parity, cancelling the NOT.
        d.J_PAR = parity_;
        parity_ = d.J_REQ0_OUT_L_in ^ pack_parity_;
        const auto pack = d.J_PACK0_in ^ d.J_PACK1_in;
        pack_parity_ = (pack ^ (pack >> 1) ^ (pack >> 2)) & 1;
    }

    template<class Dut> bool resolve_pads(Dut& d) {
        bool changed = false;
        for (unsigned w = 0; w < 4; ++w) {
            changed |= bus(d.J_AD_in[w], d.J_AD_out[w], d.J_AD_oe[w], j_ad[w], 0xffffffff, "J_AD");
        }
        changed |= bus(d.J_ADP_in, d.J_ADP_out, d.J_ADP_oe, j_adp, 15, "J_ADP");
        changed |= bus(d.J_ADTYPE_in, d.J_ADTYPE_out, d.J_ADTYPE_oe, j_adtype, 255, "J_ADTYPE");
        changed |= bus(d.J_PACK0_in, d.J_PACK0_out, d.J_PACK0_oe, {}, 7, "J_PACK0");
        changed |= bus(d.J_PACK1_in, d.J_PACK1_out, d.J_PACK1_oe, {}, 7, "J_PACK1");
        changed |= bus(d.J_REQ0_OUT_L_in, d.J_REQ0_OUT_L_out, d.J_REQ0_OUT_L_oe, {}, 1, "J_REQ0_OUT_L");
        changed |= bus(d.J_REQ1_OUT_L_in, d.J_REQ1_OUT_L_out, d.J_REQ1_OUT_L_oe, {}, 1, "J_REQ1_OUT_L");
        changed |= bus(d.J_ERR_in, d.J_ERR_out, d.J_ERR_oe, {}, 0, "J_ERR");

#define T1_LOOPBACK(pin) changed |= update(d.pin##_in, d.pin##_out & d.pin##_oe)
#define T1_DDR(n) \
        for (unsigned w = 0; w < 4; ++w) { \
            changed |= bus(d.DRAM##n##_DQ_in[w], d.DRAM##n##_DQ_out[w], d.DRAM##n##_DQ_oe[w], \
                           ddr[n].dq[w], 0, "DRAM" #n "_DQ"); \
        } \
        changed |= bus(d.DRAM##n##_CB_in, d.DRAM##n##_CB_out, d.DRAM##n##_CB_oe, ddr[n].cb, 0, "DRAM" #n "_CB"); \
        changed |= bus(d.DRAM##n##_DQS_in, d.DRAM##n##_DQS_out, d.DRAM##n##_DQS_oe, ddr[n].dqs, 0, "DRAM" #n "_DQS"); \
        T1_LOOPBACK(SPARE_DDR##n##_PIN); \
        T1_LOOPBACK(SPARE_DDR##n##_PAD)
        T1_DDR(0);
        T1_DDR(1);
        T1_DDR(2);
        T1_DDR(3);
#undef T1_DDR
        T1_LOOPBACK(SPARE_MISC_PIN);
        T1_LOOPBACK(SPARE_MISC_PAD);
        T1_LOOPBACK(SPARE_JBUSR_PIN);
        T1_LOOPBACK(SPARE_DBG_PAD);
        T1_LOOPBACK(DBG_DQ);
        T1_LOOPBACK(DBG_CK_P);
        T1_LOOPBACK(DBG_CK_N);
        T1_LOOPBACK(PMO);
        T1_LOOPBACK(CLKOBS);
        T1_LOOPBACK(SSI_SCK);
        T1_LOOPBACK(SSI_MOSI);
#undef T1_LOOPBACK
        if (ready_ && d.SSI_SCK_in && !serial_clock_) miso_ = ssi.edge(d.SSI_MOSI_in);
        serial_clock_ = d.SSI_SCK_in;
        changed |= bus(d.SSI_MISO_in, d.SSI_MISO_out, d.SSI_MISO_oe, {miso_, ready_}, 0, "SSI_MISO");
        return changed;
    }

public:
    std::array<Ddr, 4> ddr{};
    std::array<Drive, 4> j_ad{};
    Drive j_adp, j_adtype;
    Ssi ssi;

    explicit Board(bool accelerated = true) : pll_(accelerated), accelerated_(accelerated) {}

    void write_byte(uint64_t pa, uint8_t byte) { ssi.write_byte(pa, byte); }
    bool ready() const { return ready_; }

    template<class Dut> void initialize(Dut& d) {
        d.physical_accelerate = accelerated_;
        d.physical_efa_word0 = 0xe60000ff;  // chip8 fuse image, cores 0..7
        d.physical_efa_ack = d.physical_rng_step = 0;
        phase(d, false, 0);
        d.pll_raw_clock = d.pll_vco_clock = 0;
        d.J_CLK = d.J_RST_L = d.TCK = d.TCK2 = d.TRST_L = 0;
        d.PWRON_RST_L = d.EXT_INT_L = d.TMS = 1;
        d.TDI = d.TEST_MODE = d.TEMP_TRIG = d.CLK_STRETCH = d.DO_BIST = 0;
        d.BURNIN = d.PMI = d.PGRM_EN = d.PLL_CHAR_IN = d.VREG_SELBG_L = d.TRIGIN = 0;
        d.J_PACK0_in = d.J_PACK1_in = d.J_PACK4 = d.J_PACK5 = 7;
        d.J_REQ0_OUT_L_in = d.J_REQ1_OUT_L_in = 1;
        d.J_ERR_in = 0;
        d.J_REQ4_IN_L = d.J_REQ5_IN_L = d.J_PAR = 1;
        d.DTL_R_VREF = d.DTL_L_VREF = d.DBG_VREF = d.HSTL_VREF = 0;
        d.JBUS_N_REF_RES = d.JBUS_P_REF_RES = 0;
        d.DRAM01_N_REF_RES = d.DRAM01_P_REF_RES = d.DRAM23_N_REF_RES = d.DRAM23_P_REF_RES = 0;
        d.VDDA_in = d.VDDBO_in = d.VDDCO_in = d.VDDTO_in = d.VDDL18_in = d.VDDR18_in = 1;
        d.DIODE_TOP_in = d.DIODE_BOT_in = d.VPP_in = d.VSS_SENSE_in = 0;
        d.VDD_SENSE_in = 1;
        d.SSI_SCK_in = d.SSI_MOSI_in = d.SSI_MISO_in = 0;
        d.DRAM0_DQS_delayed = d.DRAM1_DQS_delayed = d.DRAM2_DQS_delayed = d.DRAM3_DQS_delayed = 0;
        for (unsigned w = 0; w < 4; ++w) {
            d.J_AD_in[w] = 0xffffffff;
            d.DRAM0_DQ_in[w] = d.DRAM1_DQ_in[w] = d.DRAM2_DQ_in[w] = d.DRAM3_DQ_in[w] = 0;
        }
        d.J_ADTYPE_in = 255;
        d.J_ADP_in = 15;
        d.DRAM0_CB_in = d.DRAM1_CB_in = d.DRAM2_CB_in = d.DRAM3_CB_in = 0;
        d.DRAM0_DQS_in = d.DRAM1_DQS_in = d.DRAM2_DQS_in = d.DRAM3_DQS_in = 0;
        d.SPARE_DDR0_PIN_in = d.SPARE_DDR1_PIN_in = d.SPARE_DDR2_PIN_in = d.SPARE_DDR3_PIN_in = 0;
        d.SPARE_DDR0_PAD_in = d.SPARE_DDR1_PAD_in = d.SPARE_DDR2_PAD_in = d.SPARE_DDR3_PAD_in = 0;
        d.SPARE_MISC_PIN_in = d.SPARE_MISC_PAD_in = d.SPARE_JBUSR_PIN_in = d.SPARE_DBG_PAD_in = 0;
        d.DBG_DQ_in = d.DBG_CK_P_in = d.DBG_CK_N_in = d.PMO_in = d.CLKOBS_in = 0;
    }

    uint64_t next_time() const {
        return std::min({power_at_, j_at_, raw_at_, tck_at_, phase_at_, pll_.next_time(),
                         rng_at_, efa_at_, dqs_events_.empty() ? never : dqs_events_.front().time});
    }

    template<class Dut> void drive(Dut& d, uint64_t now) {
        now_ = now;
        if (now == power_at_) {
            d.PWRON_RST_L = 0;
            power_at_ = never;
        }
        if (now == tck_at_) {
            d.TCK = d.TCK2 = !d.TCK;
            if (now == 20000) d.TRST_L = 1;
            tck_at_ += 5000;
        }
        bool rising = false, falling = false;
        if (now == j_at_) {
            d.J_CLK = (d.J_CLK == 2) ? 1 : 2;
            rising = d.J_CLK == 1;
            falling = !rising && now != 911;
            if (rising) j_posedge(d);
            if (rising || falling) raw_at_ = now + 300;
            j_at_ += 2500;
        }
        if (now == raw_at_) {
            d.pll_raw_clock = d.J_CLK & 1;
            raw_at_ = never;
        }
        pll_.advance(now, rising, falling);
        d.pll_vco_clock = pll_.clock();
        phase(d, now == phase_at_, 0);
        if (now == phase_at_) phase_at_ = never;
        d.physical_rng_step = now == rng_at_;
        if (now == rng_at_) rng_at_ += 500000;
        if (now == efa_at_) {
            d.physical_efa_ack = efa_request_;
            efa_at_ = never;
        }
        while (!dqs_events_.empty() && dqs_events_.front().time == now) {
            const auto& lanes = dqs_events_.front().lanes;
            d.DRAM0_DQS_delayed = lanes[0];
            d.DRAM1_DQS_delayed = lanes[1];
            d.DRAM2_DQS_delayed = lanes[2];
            d.DRAM3_DQS_delayed = lanes[3];
            dqs_events_.pop_front();
        }
    }

    template<class Dut> bool resolve(Dut& d, uint64_t now) {
        bool changed = resolve_pads(d);
        pll_.observe(now, d.pll_reset_n, d.pll_feedback, d.pll_bypassed);
        changed |= update(d.pll_vco_clock, pll_.clock());
        const unsigned clocks = d.physical_cmp_clock | (d.physical_jbus_clock << 1) |
                                (d.physical_dram_clock << 2) | (d.physical_feedback_clock << 3);
        if (clocks != clocks_) {
            if (phase_at_ != never && phase_at_ != now + 10)
                throw std::runtime_error("global clock edges overlap within 10 ps");
            if ((clocks & 1) && !(clocks_ & 1)) ++cmp_edges_;
            phase_at_ = now + 10;
            clocks_ = clocks;
        }
        const Lanes lanes{d.DRAM0_DQS_delay_src, d.DRAM1_DQS_delay_src,
                          d.DRAM2_DQS_delay_src, d.DRAM3_DQS_delay_src};
        if (dqs_ != lanes) {
            dqs_events_.push_back({now + 1250, lanes});
            dqs_ = lanes;
        }
        if (efa_request_ != bool(d.physical_efa_request)) {
            if (efa_at_ != never) throw std::runtime_error("overlapping eFuse read requests");
            efa_request_ = d.physical_efa_request;
            efa_at_ = now + 45000;
            ++reads_;
        }
        all_cken_ = d.physical_all_cken;
        power_ = d.PWRON_RST_L;
        if (!changed && ready_) {
            if (d.physical_pad_invalid) throw std::runtime_error("invalid chip8 pad control");
            // Include the CCX and all four SCDATA banks on *both* clock phases.
            if (d.clock_disagree) throw std::runtime_error("disagreeing internal clock drivers");
            if (d.physical_ddr_clock_disagree || d.physical_jbus_clock_disagree)
                throw std::runtime_error("disagreeing pad clock drivers");
        }
        return changed;
    }

    std::string describe() const {
        std::ostringstream out;
        out << "time_ps=" << now_ << " j_edges=" << j_edges_ << " cmp_edges=" << cmp_edges_
            << " power=" << power_ << " pll_reset_n=" << pll_.running() << " pll_locked=" << pll_.locked()
            << " clocks=" << clocks_ << " all_cken=" << all_cken_ << " j_reset_n=" << ready_
            << " efa_reads=" << reads_ << " ssi_reads=" << ssi.reads() << " ssi_writes=" << ssi.writes()
            << " ssi_last=0x" << std::hex << ssi.last_address();
        return out.str();
    }
};

}  // namespace sparc_t1::physical
