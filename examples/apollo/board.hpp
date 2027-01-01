// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Apollo : Machine {
    using Machine::Machine;
    unsigned divider = 0;
    bool reading = false, writing = false;

    uint8_t read(unsigned n) const {
        return n < sizeof(rope) ? rope[n / 2] >> (8 * (n & 1)) : 0;
    }
    static unsigned fixed_word(unsigned address) {
        return address < 36864 ? rope[address] : 0xffff;
    }
    void sample(bool active, unsigned address, unsigned word, bool write_core,
                unsigned reg_s, unsigned driven, unsigned nisq, unsigned gojam,
                unsigned relay, unsigned pulses) {
        if (active && !reading) ++rope_reads;
        if (active) {
            rope_addr = address;
            rope_word = word;
        }
        if (write_core && !writing) ++core_writes;
        reading = active;
        writing = write_core;
        s = reg_s;
        if (driven) lines = driven;  // retain the most recent driven word
        fetch = nisq;
        restart = gojam;
        channel = relay;
        unsigned rising = pulses & ~phase;
        phase = pulses;
        if (rising & 1) ++t01;
        if (rising & 2048) ++t12;
        if (rising) {
            std::memmove(panel.data(), panel.data() + 8, panel.size() - 8);
            unsigned i = panel.size() - 8;
            for (unsigned value : {phase, s, lines, channel}) {
                panel[i++] = value;
                panel[i++] = value >> 8;
            }
        }
    }
};

// Keep the ordinary edge-by-edge model for differential checks and RTL edits.
struct VerilatedApollo : Apollo {
    unsigned reset_ticks = 250;
    explicit VerilatedApollo(VerilatedContext& ctx, unsigned) : Apollo(ctx) {}
    unsigned advance(unsigned count) {
        for (unsigned i = 0; i < count; ++i) {
            divider = (divider + 2048) % 50000;
            dut.CLOCK = divider >= 25000;
            dut.SIM_RST = reset_ticks != 0;
            if (reset_ticks) --reset_ticks;
            dut.SIM_CLK = 0;
            dut.rope_word = fixed_word(dut.rope_addr);
            dut.eval();
            dut.SIM_CLK = 1;
            dut.eval();
            // U2148 inverts GOJAM on the monitor connector.
            sample(dut.active, dut.rope_addr, dut.rope_word, dut.write_core, dut.s,
                   dut.lines, dut.fetch, !dut.restart, dut.channel, dut.phase);
        }
        return count;
    }
};

struct ScheduledApollo : Apollo {
#include "agc_schedule.hpp"
#ifndef APOLLO_REFERENCE
    uint16_t core[2048];
    uint64_t level[64], inhibit[64] = {};
    uint64_t recent = 0, dirty = ~0ULL;
    unsigned os = 0, read_word = 0, word = 0, sense = 0;
    unsigned pipa = 0, pcm = 19, downlink = 1023;
    bool started = false, monitor = false, memory = true;
    bool sensor[3] = {};

    explicit ScheduledApollo(VerilatedContext& ctx, unsigned) : Apollo(ctx) {
        std::fill_n(core, 2048, 0x4000);
        std::copy_n(initial, 64, level);
    }

    // A packet applies one toggle to every affected input in a bit plane.
    // Clock-bank enables and wired nets use a small pin mask each. Only
    // the wired reductions can propagate within this same SIM_CLK edge.
    void fire(unsigned count) {
        auto pending = dirty;
        for (unsigned j = 0; j < count; ++j) {
            uint32_t packet = packets[j];
            for (;;) {
                const unsigned edge = packet & 1023, chain = packet >> 20;
                const uint64_t bits = pattern[(packet >> 10) & 1023];
                if (edge < 256) {
                    plane[edge] ^= bits;
                    pending |= 1ULL << (edge >> 2);
                } else if (edge < 256 + nspecial) {
                    const unsigned target = edge - 256;
                    const unsigned before = special[target], after = before ^ unsigned(bits);
                    special[target] = after;
                    if (!before || !after) {
                        if (target < nclock) {
                            eligible[target >> 6] ^= 1ULL << (target & 63);
                        } else if (!chain) {
                            packet = head[4096 + target];
                            continue;
                        } else {
                            packets[count++] = head[4096 + target];
                        }
                    }
                } else if (edge != 1023) {
                    monitor = true;
                    buses[edge - 256 - nspecial] ^= bits;
                }
                if (!chain) break;
                packet = tail[chain];
            }
        }
        dirty = pending;
    }

    void drive(unsigned id, bool high) {
        bool& pin = sensor[id - PIPAXp_input];
        if (pin != high) {
            pin = high;
            packets[0] = head[id];
            fire(1);
        }
    }

    // The test fixture's PIPA moding and PCM downlink counters. Of the
    // three downlink outputs, only DKEND reaches the monitored circuitry.
    void sensors(unsigned old, unsigned now) {
        if (now & ~old & 8) pipa = pipa == 5 ? 0 : pipa + 1;
        if ((old ^ now) & 12) {
            drive(PIPAXm_input, (now & 4) && pipa >= 3);
            drive(PIPAXp_input, (now & 4) && pipa < 3);
        }
        if (now & ~old & 16) {
            if (pcm == 0) {
                downlink = (downlink + 1) & 1023;
                drive(DKEND_input, downlink == 41);
            } else if (pcm == 4) {
                drive(DKEND_input, 0);
            }
            pcm = pcm == 20 ? 0 : pcm + 1;
        }
    }


    void tick() {
        // Compute every changed output from the pre-edge state before
        // propagating any of them. Revisit only banks with changed inputs
        // or a transition held for one edge by the inertial rule.
        unsigned count = 0;
        uint64_t work = dirty, previous = recent;
        recent = work;
        dirty = 0;
        while (work) {
            unsigned b = __builtin_ctzll(work);
            work &= work - 1;
            unsigned k = b * 4;
            uint64_t result = ~(plane[k] | plane[k + 1] | plane[k + 2] | plane[k + 3]);
            uint64_t candidate = result ^ level[b];
            if (!candidate) {
                inhibit[b] = 0;
                continue;
            }
            // A mask in a bank last visited before the preceding edge
            // has expired. Only the previous edge can inhibit this one.
            uint64_t held = (0ULL - ((previous >> b) & 1)) & inhibit[b] & candidate;
            if (held) dirty |= 1ULL << b;
            uint64_t changed = candidate ^ held;
            level[b] ^= changed;

            // In nor_2/3/4 the prev_val test inhibits the next transition
            // only after returning to IV. nor_1 is a plain delayed inverter.
            inhibit[b] = changed & inert[b] & ~(initial[b] ^ level[b]);
            for (auto bits = changed; bits; bits &= bits - 1)
                packets[count++] = head[64 * b + __builtin_ctzll(bits)];
        }

        // The gates directly driven by the clock divider obey the same
        // rules. The divider supplies their clock-dependent input masks.
        const auto& step = osc[os];
        os = step.next[divider >= 25000];
        for (unsigned b = 0; b < 2; ++b) {
            auto changed = ((step.mask[b] & eligible[b]) ^ states[b]) & ~settled[b];
            states[b] ^= changed;
            settled[b] = changed & bias[b] & ~(states[b] ^ start[b]);
            for (auto bits = changed; bits; bits &= bits - 1)
                packets[count++] = head[4096 + b * 64 + __builtin_ctzll(bits)];
        }
        // The timing ring samples the old divider and feedback levels.
        // Publish its output changes alongside all other delayed cells.
        const unsigned before = buses[signals_bus];
        const unsigned feedback = (before >> ring_bit) & 1u;
        const unsigned event = transition[ring_state + step.selector + feedback];
        ring_state = event & 65535;
        if (event >> 16) packets[count++] = ring_head[event >> 16];
        buses[signals_bus] = (before & ~16u) | (osc[os].pulse << 4);
        fire(count);
    }

    void memories(unsigned old) {
        word = fixed_word(buses[rope_addr_bus]);
        unsigned sensed = (old & 96) ? 0 : word;
        if (!(old & 768)) sensed |= read_word;

        // core_memory has synchronous read-before-write semantics. Keep
        // clocking it while either q or the addressed word is changing.
        uint16_t& cell = core[buses[read_addr_bus]];
        memory = read_word != cell;
        read_word = cell;
        if (!(old & 128)) {
            cell = buses[write_word_bus];
            memory |= cell != read_word;
        }
        unsigned count = 0;
        for (unsigned mask = sensed ^ sense; mask; mask &= mask - 1)
            packets[count++] = head[sense0_input + __builtin_ctz(mask)];
        if (count) fire(count);
        sense = sensed;
    }

    unsigned advance(unsigned count) {
        for (unsigned i = 0; i < count; ++i) {
            divider = (divider + 2048) % 50000;
            const unsigned old = buses[signals_bus];
            const bool sample_memory = memory;
            if (sample_memory) memories(old);

            // The first rising edge publishes each cell's initial value.
            // SIM_RST isn't used by the FPGA mode NOR cells.
            if (started) tick();
            started = true;
            const unsigned now = buses[signals_bus];
            if (now != old) sensors(old, now);
            if (sample_memory || monitor) {
                sample(!(now & 96), buses[rope_addr_bus], word, !(now & 128), buses[s_bus],
                       buses[lines_bus], (now >> 1) & 1, !(now & 1), buses[channel_bus], buses[phase_bus]);
                memory |= monitor;
                monitor = false;
            }
        }
        return count;
    }
#endif
};

#ifdef APOLLO_REFERENCE
using Board = VerilatedApollo;
#else
using Board = ScheduledApollo;
#endif
