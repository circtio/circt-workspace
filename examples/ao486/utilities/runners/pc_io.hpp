#pragma once

#include <algorithm>
#include <array>
#include <cstdint>
#include <ctime>
#include <deque>
#include <string>

#include "pc_disk.hpp"
#include "pc_video.hpp"

namespace ao486 {

// The CPU-only BIOS exchanges 16-bit registers on little-endian I/O ports.
// These services are separate from the system.v board's hardware devices.
struct Io {
  Memory &memory;
  uint8_t pending = 0;
  Disks disks;
  Video video;
  std::array<uint8_t, 128> cmos{};
  std::string serial;
  uint32_t key_count = 0;
  bool auto_key = false, startup_key_sent = false;

  struct Keyboard {
    uint16_t ax = 0, result_ax = 0;
    uint8_t flags = 0;
    std::deque<uint16_t> keys;
  } keyboard;

  struct Clock {
    uint16_t ax = 0, cx = 0, dx = 0, result_ax = 0, result_cx = 0, result_dx = 0;
  } clock;

  explicit Io(Memory &ram) : memory(ram), disks(ram, pending), video(ram) {}

  void reset() {
    disks.reset();
    video.reset();
    pending = servicing = cmos_index = 0;
    mask = slave_mask = 0xff;
    reload = counter = 0;
    access = 3;
    low_byte = -1;
    keyboard = {};
    clock = {};
    key_count = 0;
    auto_key = startup_key_sent = false;
    serial.clear();
    for (uint32_t i = 0x46c; i <= 0x470; ++i) memory.write(i, 0);
    cmos.fill(0);
    cmos[0x0a] = 0x26; cmos[0x0b] = 2; cmos[0x0d] = 0x80;
    cmos[0x10] = 0x40; cmos[0x12] = 0xf0; cmos[0x14] = 0x0d;
    cmos[0x15] = 0x80; cmos[0x16] = 2; cmos[0x18] = 0xfc; cmos[0x19] = 0x2f;
    cmos[0x1c] = 4; cmos[0x1d] = 0x10; cmos[0x20] = 0xc8;
    cmos[0x22] = 4; cmos[0x23] = 0x3f; cmos[0x2d] = 0x20;
    cmos[0x31] = 0xfc; cmos[0x35] = 7; cmos[0x37] = cmos[0x38] = 0x20;
    cmos[0x3d] = 0x2f; cmos[0x5c] = 7;
#ifndef __EMSCRIPTEN__
    seed_time(std::time(nullptr));
#endif
  }

  void seed_time(std::time_t time) {
    std::tm utc{};
    if (!gmtime_r(&time, &utc)) return;
    auto bcd = [](int n) { return (n / 10) * 16 + n % 10; };
    // Some DOS programs treat a zero RTC as an uninitialized clock.
    const bool midnight = !utc.tm_hour && !utc.tm_min && !utc.tm_sec;
    cmos[0] = bcd(midnight ? 1 : utc.tm_sec);
    cmos[2] = bcd(utc.tm_min);
    cmos[4] = bcd(utc.tm_hour);
    cmos[6] = bcd(utc.tm_wday ? utc.tm_wday : 7);
    cmos[7] = bcd(utc.tm_mday);
    cmos[8] = bcd(utc.tm_mon + 1);
    cmos[9] = bcd(utc.tm_year % 100);
    cmos[0x32] = bcd((utc.tm_year + 1900) / 100);
  }

  void seed_post() {
    mask = 0xb8;
    reload = counter = 65536;
  }

  void tick() {
    // Only the guest timer ISR advances the BIOS data area.
    if (counter && --counter == 0) {
      pending |= 1;
      counter = reload;
    }
  }

  int irq_vector() const {
    const unsigned ready = pending & ~(mask | servicing);
    return ready ? 8 + __builtin_ctz(ready) : -1;
  }

  void acknowledge() {
    const unsigned ready = pending & ~(mask | servicing);
    const uint8_t bit = ready & -ready;
    pending &= ~bit;
    servicing |= bit;
  }

  bool enqueue(uint8_t byte) {
    if (byte == '\n') byte = '\r';
    const uint8_t scan = scan_code(byte);
    if (!scan || (memory.web && keyboard.keys.size() >= 1024)) return false;
    keyboard.keys.push_back((scan << 8) | byte);
    ++key_count;
    return true;
  }

  uint32_t read(unsigned port, unsigned length) {
    uint32_t value = 0;
    for (unsigned i = 0; i < std::min(4u, length); ++i)
      value |= uint32_t(read_byte(port + i)) << (i * 8);
    return value;
  }

  void write(unsigned port, unsigned length, uint32_t data) {
    for (unsigned i = 0; i < std::min(4u, length); ++i)
      write_byte(port + i, data >> (i * 8));
  }

 private:
  uint8_t mask = 0xff, slave_mask = 0xff, servicing = 0, cmos_index = 0;
  uint32_t counter = 0, reload = 0;
  unsigned access = 3;
  int low_byte = -1;

  static uint8_t scan_code(uint8_t byte) {
    // Set 1 make codes. Shift changes the ASCII byte, not the scan code.
    static const auto codes = [] {
      std::array<uint8_t, 256> table{};
      auto row = [&](unsigned scan, const char *keys) {
        while (*keys) table[static_cast<unsigned char>(*keys++)] = scan++;
      };
      row(1, "\0331234567890-=\b\tqwertyuiop[]\r");
      row(2, "!@#$%^&*()_+");
      row(0x10, "QWERTYUIOP{}");
      row(0x1e, "asdfghjkl;'`");
      row(0x1e, "ASDFGHJKL:\"~");
      row(0x2b, "\\zxcvbnm,./");
      row(0x2b, "|ZXCVBNM<>?");
      table[' '] = 0x39;
      return table;
    }();
    return codes[byte];
  }

  uint16_t key(bool consume) {
    if (keyboard.keys.empty()) return 0;
    const auto word = keyboard.keys.front();
    if (consume) keyboard.keys.pop_front();
    return word;
  }

  void interrupt16() {
    const unsigned fn = keyboard.ax >> 8;
    const bool poll = fn == 1 || fn == 0x11;
    // The browser has a FAT index. The native CLI identifies the exact
    // image and checks the CONFIG.SYS request at its original intervals.
    if (memory.web && auto_key && !key_count && poll && disks.boot_file == 3)
      startup_key_sent = enqueue(8);
    keyboard.result_ax = fn == 0 || fn == 0x10 ? key(true) : poll ? key(false) : 0;
    keyboard.flags = keyboard.result_ax || fn == 2;
  }

  void interrupt1a() {
    auto &r = clock;
    r.result_ax = r.result_cx = r.result_dx = 0;
    switch (r.ax >> 8) {
      case 0:
        r.result_ax = memory.raw(0x470);
        r.result_cx = memory.raw(0x46e) | (memory.raw(0x46f) << 8);
        r.result_dx = memory.raw(0x46c) | (memory.raw(0x46d) << 8);
        memory.write(0x470, 0);
        break;
      case 1:
        memory.write(0x46c, r.dx);
        memory.write(0x46d, r.dx >> 8);
        memory.write(0x46e, r.cx);
        memory.write(0x46f, r.cx >> 8);
        memory.write(0x470, 0);
        break;
      case 2:
        r.result_cx = (cmos[4] << 8) | cmos[2];
        r.result_dx = cmos[0] << 8;
        break;
      case 4:
        r.result_cx = (cmos[0x32] << 8) | cmos[9];
        r.result_dx = (cmos[8] << 8) | cmos[7];
        break;
      default:
        r.result_ax = r.ax;
        r.result_cx = r.cx;
        r.result_dx = r.dx;
    }
  }

  void timer_byte(uint8_t byte) {
    if (!access) return;
    if (access == 1) reload = (reload & 0xff00) | byte;
    else if (access == 2) reload = (reload & 0xff) | (byte << 8);
    else if (low_byte < 0) { low_byte = byte; return; }
    else { reload = (byte << 8) | low_byte; low_byte = -1; }
    if (!reload) reload = 65536;
    counter = reload;
  }

  uint8_t read_byte(unsigned port) {
    auto byte = [port](uint16_t word) -> uint8_t { return word >> ((port & 1) * 8); };
    if (port >= 0x3c0 && port < 0x3d0) return 0;
    switch (port) {
      case 0x20: return pending;
      case 0x21: return mask;
      case 0xa1: return slave_mask;
      case 0x40: return counter;
      case 0x43: return 0x36;
      case 0x60: return key(true) >> 8;
      case 0x61: return 0x20;
      case 0x64: return keyboard.keys.empty() ? 0x18 : 0x19;
      case 0x70: return cmos_index;
      case 0x71: return cmos[cmos_index];
      case 0x3da: return 8;
      case 0x3b4: case 0x3b5: case 0x3d4: case 0x3d5: return 0;
      case 0xeea: case 0xeeb: return byte(video.result_ax);
      case 0xeec: case 0xeed: return byte(video.result_bx);
      case 0xeee: case 0xeef: return byte(video.result_cx);
      case 0xef0: case 0xef1: return byte(video.result_dx);
      case 0xefc: case 0xefd: return byte(keyboard.result_ax);
      case 0xefe: return keyboard.flags;
      case 0xf08: case 0xf09: return byte(clock.result_ax);
      case 0xf0a: case 0xf0b: return byte(clock.result_cx);
      case 0xf0c: case 0xf0d: return byte(clock.result_dx);
      case 0xf0e: return 0;
      default: return port <= 0xffff ? disks.read(port) : 0xff;
    }
  }

  void write_byte(unsigned port, uint8_t byte) {
    auto put = [port, byte](uint16_t &word) {
      word = port & 1 ? (word & 0xff) | (byte << 8) : (word & 0xff00) | byte;
    };
    switch (port) {
      case 0x20: if (byte & 0x20) servicing &= servicing - 1; break;
      case 0x21: mask = byte; break;
      case 0xa1: slave_mask = byte; break;
      case 0x40: timer_byte(byte); break;
      case 0x43:
        if (byte < 0x40) { access = byte >> 4; low_byte = -1; }
        break;
      case 0x70: cmos_index = byte & 0x7f; break;
      case 0x71: cmos[cmos_index] = byte; break;
      case 0x2f8: case 0x3f8: if (!memory.web) serial.push_back(char(byte)); break;
      case 0xee0: case 0xee1: put(video.ax); break;
      case 0xee2: case 0xee3: put(video.bx); break;
      case 0xee4: case 0xee5: put(video.cx); break;
      case 0xee6: case 0xee7: put(video.dx); break;
      case 0xef2: case 0xef3: put(video.bp); break;
      case 0xef4: case 0xef5: put(video.es); break;
      case 0xee8: video.execute(); break;
      case 0xef8: case 0xef9: put(keyboard.ax); break;
      case 0xefa: interrupt16(); break;
      case 0xf00: case 0xf01: put(clock.ax); break;
      case 0xf02: case 0xf03: put(clock.cx); break;
      case 0xf04: case 0xf05: put(clock.dx); break;
      case 0xf06: interrupt1a(); break;
      default: if (port <= 0xffff) disks.write(port, byte);
    }
  }
};

} // namespace ao486
