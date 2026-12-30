#pragma once

#include <cstdint>
#include <limits>

namespace sparc_t1::physical {

// Timed boundary of analog/bw_pll for the two chip8 presets. All units are ps.
// The real CTU still provides reset, bypass, clock dividers, gates and feedback.
// Only the oscillator, pump, and lock loop live here. Only positive edges of
// the internal oscillator affect vco_reg, so its negative edges are implicit.
class Pll {
    static constexpr uint64_t never = std::numeric_limits<uint64_t>::max();
    static constexpr uint64_t start_up = 50000, feedback_delay = 10000;
    static constexpr uint64_t ref_half = 2500, ref_origin = 3411, osc_delay = 10;
    const unsigned jdiv_, width_, residue_;
    uint64_t pump_ = never, osc_ = never, measure_at_ = never, feedback_at_ = never;
    unsigned pulse_ = 0, count_ = 4, step_ = 3, suppressed_ = 0;
    unsigned delay_ = 0, target_ = 0, taps_ = 0;
    bool reset_n_ = false, feedback_ = false, vco_ = false;
    enum class Lock { frequency, measure, gross, skip, fine, locked };
    Lock state_ = Lock::frequency;

    void tick_oscillator() {
        osc_ += 2 * width_;
        if (++pulse_ == jdiv_) {
            // As in fast_int_clk_reg, put the division residue in the last
            // low interval of each half JBus cycle. No accumulated drift.
            osc_ += residue_;
            pulse_ = 0;
        }
    }

    void start(uint64_t now) {
        pump_ = now + start_up;
        osc_ = ref_origin + ((pump_ - ref_origin) / ref_half) * ref_half;
        pulse_ = 0;
        while (next_time() <= pump_) tick_oscillator();
    }

    void adjust(uint64_t now) {
        // Distribute the edge correction over four delay taps 10 ns apart.
        if (taps_ == 4) {
            state_ = Lock::locked;
            return;
        }
        if (++taps_ == 4) delay_ = target_;
        else delay_ += target_ / 4;
        measure_at_ = now + feedback_delay;
    }

public:
    explicit Pll(bool accelerated = true)
        : jdiv_(accelerated ? 12 : 16), width_(ref_half / (2 * jdiv_)), residue_(ref_half % (2 * jdiv_)) {}

    uint64_t next_time() const { return osc_ == never ? never : osc_ + delay_ + osc_delay; }
    bool clock() const { return vco_ && !suppressed_; }
    bool locked() const { return state_ == Lock::locked; }
    bool running() const { return reset_n_; }

    void advance(uint64_t now, bool rising, bool falling) {
        if (rising && now >= pump_ && step_ && --step_ == 0) {
            state_ = Lock::measure;
            measure_at_ = now + feedback_delay;
        }
        if (falling && state_ == Lock::gross) state_ = Lock::skip;
        if (rising && state_ == Lock::measure && feedback_at_ != never) {
            const uint64_t delta = now - feedback_at_;
            feedback_at_ = never;
            if (delta < 4 * width_ + residue_) {
                target_ = static_cast<unsigned>(delta);
                state_ = Lock::fine;
                adjust(now);
            } else {
                state_ = Lock::gross;
            }
        }
        if (state_ == Lock::fine && now >= measure_at_) adjust(now);
        if (now != next_time()) return;
        tick_oscillator();
        if (--count_) return;
        vco_ = !vco_;
        count_ = step_ + 1;
        if (suppressed_) {
            if (--suppressed_ == 0) {
                state_ = Lock::measure;
                measure_at_ = now + 1 + feedback_delay;
            }
        } else if (!vco_ && state_ == Lock::skip) {
            // Gross correction stretches the feedback by one VCO period.
            suppressed_ = 2;
        }
    }

    void observe(uint64_t now, bool reset_n, bool feedback, bool bypass) {
        if (reset_n != reset_n_) {
            reset_n_ = reset_n;
            if (reset_n) {
                start(now);
            } else {
                osc_ = pump_ = feedback_at_ = measure_at_ = never;
                vco_ = false;
                state_ = Lock::frequency;
                step_ = 3;
                count_ = 4;
                taps_ = target_ = delay_ = suppressed_ = 0;
            }
        }
        if (!bypass && state_ == Lock::measure && now >= measure_at_ &&
            feedback && !feedback_ && feedback_at_ == never) {
            feedback_at_ = now;
        }
        feedback_ = feedback;
    }
};

}  // namespace sparc_t1::physical
