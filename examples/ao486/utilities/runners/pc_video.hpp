#pragma once

#include "pc_memory.hpp"

#include <algorithm>
#include <cstdint>

namespace ao486 {

// CPU-only BIOS INT 10h. DisplayAdapter reads eight packed text pages and
// their cursor positions directly from guest RAM.
struct Video {
  Memory &memory;
  bool dirty = false;
  uint16_t ax = 0, bx = 0, cx = 0, dx = 0, bp = 0, es = 0;
  uint16_t result_ax = 0, result_bx = 0, result_cx = 0, result_dx = 0;

  explicit Video(Memory &ram) : memory(ram) {}

  void reset() {
    ax = bx = cx = dx = bp = es = 0;
    result_ax = result_bx = result_cx = result_dx = 0;
    dirty = false;
  }

  void execute() {
    result_ax = ax;
    result_bx = bx;
    result_cx = cx;
    result_dx = dx;
    const uint8_t function = ax >> 8, al = ax & 0xff, bl = bx & 0xff;
    const unsigned page = (bx >> 8) & 7;
    const uint32_t base = page_base(page), cursor = cursor_base(page);
    unsigned row = memory.raw(cursor + 1), col = memory.raw(cursor);
    auto set_cursor = [&] {
      memory.write(cursor, std::min(col, columns - 1));
      memory.write(cursor + 1, std::min(row, rows - 1));
    };
    auto advance = [&] {
      if (col >= columns) {
        col = 0;
        ++row;
      }
      if (row >= rows) {
        scroll(base);
        row = rows - 1;
      }
    };
    auto put = [&](uint8_t ch, uint8_t attr) {
      if (row < rows && col < columns) {
        const uint32_t pos = base + stride * row + 2 * col;
        memory.write(pos, ch);
        memory.write(pos + 1, attr);
        dirty = true;
      }
      ++col;
      advance();
    };

    switch (function) {
      case 0x00:
        memory.write(0x449, al);
        memory.write(0x44a, columns);
        memory.write(0x44b, 0);
        memory.write(active_page, 0);
        for (unsigned i = 0; i < 8; ++i) clear_page(i);
        break;
      case 0x02:
        row = dx >> 8;
        col = dx & 0xff;
        set_cursor();
        break;
      case 0x03:
        result_cx = 0x0607;
        result_dx = (row << 8) | col;
        break;
      case 0x05:
        memory.write(active_page, al & 7);
        break;
      case 0x06:
      case 0x07:
        if (!al) clear_page(memory.raw(active_page) & 7);
        break;
      case 0x08:
      case 0x09:
      case 0x0a: {
        const uint32_t pos = base + stride * row + 2 * col;
        const bool valid = row < rows && col < columns;
        const uint8_t ch = valid ? memory.raw(pos, ' ') : ' ';
        const uint8_t attr = valid ? memory.raw(pos + 1, 7) : 7;
        if (function == 0x08) {
          result_ax = (attr << 8) | ch;
        } else {
          for (unsigned i = 0; i < cx; ++i) put(al ? al : ch, function == 0x09 ? bl : attr);
        }
        break;
      }
      case 0x0e:
        if (al == '\r' || al == '\n' || al == '\b') {
          if (al == '\r') col = 0;
          else if (al == '\n') ++row;
          else if (col) --col;
          advance();
        } else {
          put(al, 7);
        }
        set_cursor();
        break;
      case 0x0f:
        result_ax = (columns << 8) | 3;
        result_bx = ((memory.raw(active_page) & 7) << 8) | bl;
        break;
      case 0x13: {
        row = std::min<unsigned>(dx >> 8, rows - 1);
        col = std::min<unsigned>(dx & 0xff, columns - 1);
        uint32_t src = (es << 4) + bp;
        for (unsigned i = 0; i < cx; ++i) {
          const uint8_t ch = memory.raw(src++, ' ');
          put(ch, al & 2 ? memory.raw(src++, bl) : bl);
        }
        if (al & 1) set_cursor();
        break;
      }
    }
  }

 private:
  static constexpr unsigned columns = 80, rows = 25, stride = columns * 2, page_size = rows * stride;
  static constexpr uint32_t active_page = 0x462;
  static uint32_t page_base(unsigned page) { return 0xb8000 + page * page_size; }
  static uint32_t cursor_base(unsigned page) { return 0x450 + 2 * page; }

  void clear(uint32_t start, unsigned bytes) {
    for (unsigned i = 0; i < bytes; i += 2) {
      memory.write(start + i, ' ');
      memory.write(start + i + 1, 7);
    }
    dirty = true;
  }

  void clear_page(unsigned page) {
    clear(page_base(page), page_size);
    memory.write(cursor_base(page), 0);
    memory.write(cursor_base(page) + 1, 0);
  }

  void scroll(uint32_t base) {
    for (unsigned i = 0; i < page_size - stride; i += 2) {
      memory.write(base + i, memory.raw(base + i + stride, ' '));
      memory.write(base + i + 1, memory.raw(base + i + stride + 1, 7));
    }
    clear(base + page_size - stride, stride);
  }
};

}  // namespace ao486
