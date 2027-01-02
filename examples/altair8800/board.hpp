// SPDX-License-Identifier: MIT
#include "machine.hpp"

struct Board : Machine {
    // A 74HC165 chain sends switch bits MSB first, a 74HC595 chain
    // latches forty lamp bits after each complete display scan.
    uint32_t switches_in = 0, pulse = 0, timer = 0;
    std::array<uint32_t, 64> commands{};
    unsigned head = 0, tail = 0;
    uint64_t lights = 0;
    bool previous_tx = true;
    unsigned reset_ticks = 16;
    unsigned bit = 0, wait = 0, byte = 0;
    std::array<uint8_t, 65536> memory{};

    explicit Board(VerilatedContext& ctx, unsigned) : Machine(ctx) {
        std::copy(std::begin(program), std::end(program), memory.begin());
        dut.uart_rxp = 1;
    }
    uint8_t read(unsigned n) const { return n < memory.size() ? memory[n] : 0; }
    void input(unsigned word) {
        buttons = word & 65535;
        // Each command carries the switch settings at the time of the press.
        if ((word & 0x11f70000) && tail - head < commands.size())
            commands[tail++ % commands.size()] = word & 0x11f7ffff;
    }
    void serial(unsigned elapsed) {
        // Receive 8N1 from the actual TX pin at the mid-point of each bit.
        if (wait) {
            wait -= elapsed;
            if (!wait) {
                if (bit < 8) {
                    byte |= dut.uart_txp << bit++;
                    wait = 234;
                } else if (dut.uart_txp) {
                    panel[chars++ % panel.size()] = byte;
                    tx = byte;
                } else ++framing;
            }
        } else if (previous_tx && !dut.uart_txp) {
            bit = byte = 0;
            wait = 234 * 3 / 2;
        }
        previous_tx = dut.uart_txp;
    }
    unsigned advance(unsigned budget) {
        // The board bounds the span at each internal transition. Impose
        // the two external deadlines before asking for that span.
        if (wait) budget = std::min(budget, wait);
        if (timer) budget = std::min(budget, timer > 297000 ? timer - 297000 : timer);
        // A parallel switch load can sample a newly arrived command before
        // the next serial clock. Do not carry the previous bit past it.
        if (!timer && head != tail) budget = 1;
        if (!dut.sw_pln && switches_in != (timer ? pulse : buttons)) budget = 1;
        dut.budget = std::min(31u, budget);
        dut.btn_rst_n = reset_ticks == 0;
        if (reset_ticks) --reset_ticks;
        dut.sw_sdat = switches_in >> 31;
        dut.clk27 = 0;
        dut.eval();
        const unsigned elapsed = dut.elapsed;
        bool led_clk = dut.led_sclk, latch = dut.led_rclk, sw_clk = dut.sw_sclk;
        if (dut.tap_port) { lamps = dut.tap_output; ++outputs; }
        dut.clk27 = 1;
        dut.eval();
        // Eleven milliseconds high, then eleven low, for the 8 ms debounce.
        // Keep the data switches stable across both halves of the gesture.
        if (!timer && head != tail) {
            pulse = commands[head++ % commands.size()];
            timer = 594000;
        }
        if (!dut.sw_pln) switches_in = timer ? pulse : buttons;
        else if (!sw_clk && dut.sw_sclk) switches_in <<= 1;
        if (timer) {
            timer -= elapsed;
            if (timer == 297000) pulse &= 65535;
        }
        if (!led_clk && dut.led_sclk) lights = (lights << 1) | dut.led_sdat;
        if (!latch && dut.led_rclk) {
            address = (lights >> 24) & 65535;
            data = (lights >> 16) & 255;
            state = lights & 65535;
            ++scans;
        }
        // The upstream RAM writes on the following falling edge.
        if (dut.tap_write) memory[dut.tap_addr] = dut.tap_wdata;
        pc = dut.tap_pc;
        stopped = dut.tap_stopped;
        turbo = dut.tap_turbo;
        switches = dut.tap_switch;
        serial(elapsed);
        return elapsed;
    }
};
