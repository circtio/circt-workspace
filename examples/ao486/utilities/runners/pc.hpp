#pragma once

#include "pc_io.hpp"

#include <algorithm>
#include <array>
#include <cstdint>
#include <deque>

// The model generator defines P_* for the two CPU implementations.
// This adapter samples only CPU pins and the read-only history probes.
namespace ao486 {

class Pc {
 public:
  Memory memory;
  Io io{memory};
  using Sample = std::array<uint64_t, 6>;
  std::deque<Sample> history;

  struct Request {
    uint32_t port = 0, length = 0, data = 0;
    bool operator==(const Request &other) const {
      return port == other.port && length == other.length && data == other.data;
    }
  };
  Request last_read, last_write;
  int last_irq = -1;

  void reset() {
    io.reset();
    history.clear();
    last_read = last_write = {};
    last_irq = -1;
    bus = {};
  }

  template<class Model>
  void run(Model &model, uint32_t count, const uint8_t *keys = nullptr, uint32_t size = 0) {
    io.video.dirty = false;
    if (bus.reset && count && memory.has_ivt()) {
      // The BIOS zeroes the IVT before the patched CPU-only POST handoff.
      for (unsigned i = 0; i < ivt.size(); ++i) ivt[i] = memory.raw(i);
      bus.restore_ivt = true;
    }
    // Match single-step delivery even when a whole command is pasted.
    // An unsupported byte consumes its slot, never blocking later keys.
    for (uint32_t i = 0; i < count; ++i) {
      if (i < size) io.enqueue(keys[i]);
      cycle(model);
    }
  }

 private:
  struct Bus {
    bool reset = true, restore_ivt = false;
    uint32_t address = 0, beats = 0, delay = 0;
    bool read = false, write = false, read_ready = false, write_done = false;
    uint32_t data = 0;
  } bus;

  std::array<uint8_t, 0x400> ivt{};

  struct Store {
    uint32_t address, data, lanes;
    bool operator==(const Store &s) const {
      return address == s.address && data == s.data && lanes == s.lanes;
    }
  };

  template<class Model>
  static Store store(const Model &m) {
    return {uint32_t(m.read(P_avm_address)) << 2, uint32_t(m.read(P_avm_writedata)),
            uint32_t(m.read(P_avm_byteenable))};
  }

  void commit(const Store &s) {
    for (unsigned lane = 0; lane < 4; ++lane)
      if (s.lanes & (1u << lane)) memory.write(s.address + lane, s.data >> (lane * 8));
    if (s.address == 0x48) check_int12_chain();
  }

  void check_int12_chain() {
    auto raw_word = [this](uint32_t addr) {
      uint32_t word = 0;
      for (unsigned i = 0; i < 4; ++i) word |= uint32_t(memory.raw(addr + i)) << (8 * i);
      return word;
    };
    const uint32_t vector = raw_word(0x48), offset = vector & 0xffff;
    const uint32_t target = (vector >> 16) * 16 + offset;
    // Repair only an installed far jump through a saved copy of itself.
    // All other guest hooks and the bytes before them must be left intact.
    if (offset < 4 || memory.raw(target) != 0x2e || memory.raw(target + 1) != 0xff ||
        memory.raw(target + 2) != 0x2e || raw_word(target - 4) != vector ||
        (memory.raw(target + 3) | (uint32_t(memory.raw(target + 4)) << 8)) != offset - 4) return;
    constexpr uint32_t bios = 0xf000f841;  // INT 12h in the bundled CPU BIOS
    for (unsigned i = 0; i < 4; ++i) memory.write(target - 4 + i, bios >> (i * 8));
  }

  static bool post_handoff(uint64_t eip) {
    return (eip >= 0x8bf3 && eip <= 0x8c03) || (eip >= 0xe0cc && eip <= 0xe0d4) ||
           (eip >= 0x1080 && eip <= 0x10ee);
  }

  template<class Model>
  void queue_io(const Model &m) {
    const bool read = m.read(P_io_read_do), write = m.read(P_io_write_do);
    bus.read_ready = bus.write_done = false;
    if (read) {
      const Request request{uint32_t(m.read(P_io_read_address)),
                            std::max(1u, uint32_t(m.read(P_io_read_length)))};
      if (!bus.read || !(last_read == request)) {
        last_read = request;
        bus.data = io.read(request.port, request.length);
        bus.read_ready = true;
      }
    }
    if (write) {
      const Request request{uint32_t(m.read(P_io_write_address)),
                            std::max(1u, uint32_t(m.read(P_io_write_length))),
                            uint32_t(m.read(P_io_write_data))};
      if (!bus.write || !(last_write == request)) {
        last_write = request;
        io.write(request.port, request.length, request.data);
        bus.write_done = true;
      }
    }
    bus.read = read;
    bus.write = write;
  }

  template<class Model>
  void cycle(Model &m) {
    const bool returning = bus.beats && !bus.delay;
    const int irq = bus.reset ? -1 : io.irq_vector();
    if (irq >= 0) last_irq = irq;

    m.write(P_clk, 0);
    m.write(P_rst_n, !bus.reset);
    m.write(P_a20_enable, 1);
    m.write(P_cache_disable, 1);
    m.write(P_interrupt_do, irq >= 0);
    m.write(P_interrupt_vector, irq >= 0 ? irq : 0);
    m.write(P_avm_waitrequest, 0);
    m.write(P_avm_readdatavalid, returning);
    m.write(P_avm_readdata, returning ? memory.word(bus.address) : 0);
    m.write(P_dma_address, 0);
    m.write(P_dma_16bit, 0);
    m.write(P_dma_write, 0);
    m.write(P_dma_writedata, 0);
    m.write(P_dma_read, 0);
    m.write(P_io_read_data, bus.read_ready ? bus.data : 0);
    m.write(P_io_read_done, bus.read_ready);
    m.write(P_io_write_done, bus.write_done);
    m.eval();

    Store low{};
    if (!bus.reset) {
      // Retire the PIC request, leaving the vector on the CPU pins until
      // the following rising edge has sampled it.
      if (m.read(P_interrupt_done)) io.acknowledge();
      if (m.read(P_avm_write)) {
        low = store(m);
        commit(low);
      }
      if (m.read(P_avm_read) && !bus.beats) {
        bus.beats = std::max(1u, uint32_t(m.read(P_avm_burstcount)));
        bus.address = uint32_t(m.read(P_avm_address)) << 2;
        // An 8-beat instruction cache fill needs one extra clock.
        bus.delay = bus.beats == 8 ? 2 : 1;
      }
      queue_io(m);
    }

    m.write(P_clk, 1);
    m.eval();
    if (bus.reset) {
      bus.reset = false;
      return;
    }

    if (!memory.web) {
      const Sample sample{m.read(P_trace_wr_eip), m.read(P_pipeline_inst__decode_inst__eip),
                          m.read(P_trace_arch_eip), m.read(P_trace_cs_cache),
                          m.read(P_exception_inst__exc_vector), m.read(P_exception_inst__exc_eip)};
      if (history.empty() || sample != history.back()) {
        if (history.size() == 2048) history.pop_front();
        history.push_back(sample);
      }
    }

    if (m.read(P_avm_write)) {
      const Store high = store(m);
      if (!(high == low)) commit(high);
    }
    if (bus.restore_ivt && (post_handoff(m.read(P_trace_wr_eip)) ||
                            post_handoff(m.read(P_pipeline_inst__decode_inst__eip)))) {
      for (unsigned i = 0; i < ivt.size(); ++i) memory.write(i, ivt[i]);
      bus.restore_ivt = false;
      io.seed_post();
    }
    io.tick();
    if (bus.delay) --bus.delay;
    if (returning) {
      bus.address += 4;
      --bus.beats;
    }
  }
};

} // namespace ao486
