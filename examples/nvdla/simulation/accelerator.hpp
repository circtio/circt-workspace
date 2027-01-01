#pragma once
#include "mnist.hpp"

namespace nvdla {
// A CSB host and a 64-bit AXI memory, shared by native and WebAssembly
// simulations. nv_small requests one beat per transfer. Keep responses
// stable until accepted, including when the return channel stalls.
struct Accelerator {
    static constexpr unsigned limit = 100000;
    const unsigned filter, seed;
    const bool classifier;
    unsigned stage = 0;
    Conv shape;
    std::array<Write, instructions> commands;
    // Acknowledge the last SDP interrupt and switch all six engines to
    // the next double-buffered register group. The first group is 0.
    static constexpr uint16_t pointers[] = {0x9004, 0x7004, 0x5004, 0x6004, 0x4004, 0x3004};
    static constexpr unsigned prefix = 1 + sizeof(pointers) / sizeof(*pointers);
    unsigned length() const { return instructions + (stage ? prefix : 0); }
    Write command() const {
        if (!stage) return commands[pc];
        if (!pc) return {0x100c, 0x3f003f};
        if (pc < prefix) return {pointers[pc - 1], stage & 1};
        return commands[pc - prefix];
    }
    unsigned prior_reads = 0, prior_writes = 0;
    uint32_t cycle = 0, started = 0, pc = 0, reads = 0, writes = 0;
    uint32_t last_read = 0, last_write = 0, last_csb = 0, retry = 80;
    uint32_t failure = 0, checked = 0;
    bool pending = false, flushed = false, irq = false, acknowledging = false;
    bool r_valid = false, aw_valid = false, b_valid = false;
    uint8_t r_id = 0, w_id = 0;
    uint64_t coverage = 0;
    std::array<uint8_t, mnist::bytes> memory{};
    std::array<bool, mnist::bytes / 8> fetched{}, stored{};

    Accelerator(unsigned variant, unsigned pattern, const uint8_t* image = nullptr)
        : filter(variant), seed(pattern), classifier(variant == 3),
          shape(classifier ? mnist::layers[0] : inspector), commands(program(shape, 0)) {
        if (variant > 3 || (classifier && !image && seed >= mnist::classes)) {
            failure = 7;
            return;
        }
        if (classifier) {
            mnist::prepare(memory.data(), image ? image : mnist::images + seed * mnist::area);
            return;
        }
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
        const bool issue = cycle >= retry && !pending && pc < length();
        const Write cmd = flushed && issue ? command() : Write{0x300c, 0};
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
                if (++pc == length()) started = cycle;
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
            const bool data = last_read - shape.src < shape.input_bytes();
            const bool weight = last_read - shape.kernel < shape.weight_bytes();
            if (!started || (last_read & 7) || d.nvdla_core2dbb_ar_arlen ||
                (!data && !weight) || fetched[last_read / 8] || r_id != (data ? 8 : 9)) {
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
                last_write - shape.dst >= shape.output_bytes()) {
                failure = 3;
                return;
            }
            aw_valid = true;
        }
        if (d.nvdla_core2dbb_w_wvalid && d.nvdla_core2dbb_w_wready) {
            uint64_t word = d.nvdla_core2dbb_w_wdata;
            log(cycle, 'W', w_id, last_write, word);
            unsigned i = (last_write - shape.dst) / channels;
            if (d.nvdla_core2dbb_w_wstrb != 255 || !d.nvdla_core2dbb_w_wlast ||
                stored[last_write / 8]) {
                failure = 4;
                return;
            }
            stored[last_write / 8] = true;
            if (!classifier) coverage |= uint64_t(1) << i;
            for (int k = 0; k < 8; ++k) {
                uint8_t byte = word >> (8 * k);
                memory[last_write + k] = byte;
                int golden = classifier ? mnist::expected(memory.data(), shape, i * 8 + k)
                                        : expected(filter, seed, i, k);
                if (byte == uint8_t(golden)) ++checked;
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
        // IRQ is level-sensitive. Ignore the previous layer's asserted
        // line while its acknowledgement crosses the CSB clock domain.
        if (acknowledging) {
            if (!d.dla_intr) acknowledging = false;
            else if (started) failure = 5;
        } else if (cycle >= 80 && d.dla_intr) {
            log(cycle, 'I', 0, 0, 1);
            if (!started || r_valid || aw_valid || b_valid ||
                reads - prior_reads != (shape.input_bytes() + shape.weight_bytes()) / 8 ||
                writes - prior_writes != shape.output_bytes() / 8) failure = 5;
            else if (checked != writes * 8) failure = 6;
            else if (classifier && stage + 1 < mnist::count) {
                acknowledging = true;
                shape = mnist::layers[++stage];
                commands = program(shape, stage & 1);
                prior_reads = reads;
                prior_writes = writes;
                pc = started = 0;
            } else irq = true;
        }
    }
};
}  // namespace nvdla
