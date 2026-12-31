#pragma once
#include "layer.hpp"

namespace nvdla {
// A CSB host and a 64-bit AXI memory, shared by native and WebAssembly
// simulations. nv_small requests one beat per transfer. Keep responses
// stable until accepted, including when the return channel stalls.
struct Accelerator {
    static constexpr unsigned limit = 40000;
    const unsigned filter, seed;
    uint32_t cycle = 0, started = 0, pc = 0, reads = 0, writes = 0;
    uint32_t last_read = 0, last_write = 0, last_csb = 0, retry = 80;
    uint32_t failure = 0, checked = 0;
    bool pending = false, flushed = false, irq = false;
    bool r_valid = false, aw_valid = false, b_valid = false;
    uint8_t r_id = 0, w_id = 0;
    uint64_t coverage = 0;
    std::array<uint8_t, output + channels * pixels> memory{};
    std::array<bool, (weights + weight_bytes) / 8> fetched{};

    Accelerator(unsigned variant, unsigned pattern) : filter(variant), seed(pattern) {
        for (int y = 0; y < 8; ++y)
            for (int x = 0; x < 8; ++x)
                for (int c = 0; c < 8; ++c)
                    memory[input + (y * 8 + x) * 8 + c] = feature(x + 1, y + 1, c, seed);
        for (int tap = 0; tap < 9; ++tap)
            for (int k = 0; k < 8; ++k)
                for (int c = 0; c < 8; ++c)
                    memory[weights + (tap * 8 + k) * 8 + c] = coefficient(filter, tap, k, c);
    }

    uint64_t load(unsigned address) const {
        uint64_t word = 0;
        for (unsigned i = 0; i < 8; ++i)
            word |= uint64_t(memory[address + i]) << (8 * i);
        return word;
    }

    template<class Model, class Log>
    void tick(Model& d, Log log) {
        ++cycle;
        d.dla_core_clk = d.dla_csb_clk = 0;
        d.dla_reset_rstn = d.direct_reset_ = cycle <= 20 || cycle > 40;
        d.test_mode = d.global_clk_ovr_on = d.tmc2slcg_disable_clock_gating = 0;
        d.nvdla_pwrbus_ram_c_pd = d.nvdla_pwrbus_ram_ma_pd = d.nvdla_pwrbus_ram_mb_pd = 0;
        d.nvdla_pwrbus_ram_p_pd = d.nvdla_pwrbus_ram_o_pd = d.nvdla_pwrbus_ram_a_pd = 0;

        // Poll CBUF_FLUSH_STATUS until the hardware finishes its cold clear.
        const bool issue = cycle >= retry && !pending && pc < instructions;
        const Write cmd = flushed && pc < instructions ? layer[pc] : Write{0x300c, 0};
        d.csb2nvdla_valid = issue;
        d.csb2nvdla_write = flushed;
        d.csb2nvdla_nposted = 0;
        d.csb2nvdla_addr = cmd.offset >> 2;
        d.csb2nvdla_wdat = cmd.value;

        d.nvdla_core2dbb_ar_arready = flushed && !r_valid;
        d.nvdla_core2dbb_r_rvalid = r_valid;
        d.nvdla_core2dbb_r_rid = r_id;
        d.nvdla_core2dbb_r_rlast = r_valid;
        d.nvdla_core2dbb_r_rdata = r_valid ? load(last_read) : 0;
        d.nvdla_core2dbb_aw_awready = flushed && !aw_valid && !b_valid;
        d.nvdla_core2dbb_w_wready = aw_valid;
        d.nvdla_core2dbb_b_bvalid = b_valid;
        d.nvdla_core2dbb_b_bid = w_id;
        d.eval();

        if (issue && d.csb2nvdla_ready) {
            last_csb = cmd.offset;
            if (flushed) {
                log(cycle, 'P', pc, last_csb, cmd.value);
                if (++pc == instructions) started = cycle;
            } else {
                log(cycle, 'Q', 0, last_csb, 0);
                pending = true;
            }
        }
        if (cycle >= 80 && d.nvdla2csb_valid) {
            if (!pending || d.nvdla2csb_data > 1) { failure = 1; return; }
            log(cycle, 'C', 0, last_csb, d.nvdla2csb_data);
            pending = false;
            flushed = d.nvdla2csb_data;
            retry = cycle + (flushed ? 1 : 64);
        }

        if (d.nvdla_core2dbb_ar_arvalid && d.nvdla_core2dbb_ar_arready) {
            last_read = d.nvdla_core2dbb_ar_araddr;
            r_id = d.nvdla_core2dbb_ar_arid;
            log(cycle, 'A', r_id, last_read, d.nvdla_core2dbb_ar_arlen);
            if (!started || (last_read & 7) || d.nvdla_core2dbb_ar_arlen ||
                (last_read >= pixels * channels && last_read < weights) ||
                last_read >= weights + weight_bytes || fetched[last_read / 8] ||
                r_id != (last_read < weights ? 8 : 9)) {
                failure = 2;
                return;
            }
            fetched[last_read / 8] = true;
            r_valid = true;
        }
        if (d.nvdla_core2dbb_r_rvalid && d.nvdla_core2dbb_r_rready) {
            log(cycle, 'R', r_id, last_read, d.nvdla_core2dbb_r_rdata);
            r_valid = false;
            ++reads;
        }
        if (d.nvdla_core2dbb_aw_awvalid && d.nvdla_core2dbb_aw_awready) {
            last_write = d.nvdla_core2dbb_aw_awaddr;
            w_id = d.nvdla_core2dbb_aw_awid;
            log(cycle, 'D', w_id, last_write, d.nvdla_core2dbb_aw_awlen);
            if (!started || w_id != 1 || (last_write & 7) || d.nvdla_core2dbb_aw_awlen ||
                last_write < output || last_write >= memory.size()) {
                failure = 3;
                return;
            }
            aw_valid = true;
        }
        if (d.nvdla_core2dbb_w_wvalid && d.nvdla_core2dbb_w_wready) {
            uint64_t word = d.nvdla_core2dbb_w_wdata;
            log(cycle, 'W', w_id, last_write, word);
            unsigned i = (last_write - output) / channels;
            if (d.nvdla_core2dbb_w_wstrb != 255 || !d.nvdla_core2dbb_w_wlast ||
                (coverage & (uint64_t(1) << i))) {
                failure = 4;
                return;
            }
            coverage |= uint64_t(1) << i;
            for (int k = 0; k < 8; ++k) {
                uint8_t byte = word >> (8 * k);
                memory[last_write + k] = byte;
                if (byte == uint8_t(expected(filter, seed, i, k))) ++checked;
            }
            ++writes;
            aw_valid = false;
            b_valid = true;
        }
        if (d.nvdla_core2dbb_b_bvalid && d.nvdla_core2dbb_b_bready) {
            log(cycle, 'B', w_id, last_write, 0);
            b_valid = false;
        }

        d.dla_core_clk = d.dla_csb_clk = 1;
        d.eval();
        d.dla_core_clk = d.dla_csb_clk = 0;
        d.eval();
        if (cycle >= 80 && d.dla_intr) {
            irq = true;
            log(cycle, 'I', 0, 0, 1);
            if (!started || r_valid || aw_valid || b_valid ||
                reads != (pixels * channels + weight_bytes) / 8 || coverage != ~uint64_t(0)) failure = 5;
            else if (checked != pixels * channels) failure = 6;
        }
    }
};
}  // namespace nvdla
