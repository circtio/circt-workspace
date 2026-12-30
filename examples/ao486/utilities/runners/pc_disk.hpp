#pragma once

#include "pc_memory.hpp"

#include <algorithm>
#include <array>
#include <cstdint>
#include <deque>
#include <vector>

namespace ao486 {

// The CPU-only PC has two write-protected floppies and an optional writable
// hard disk. BIOS requests and the floppy controller use the same images.
struct Disks {
  struct Geometry {
    uint32_t bytes_per_sector, sectors_per_track, heads, cylinders, drive_type, total_sectors;

    // The first three fields come from 16-bit BPB words. Bound them before
    // multiplying a guest CHS address, including on 32-bit WebAssembly.
    bool valid() const {
      return bytes_per_sector && bytes_per_sector <= UINT16_MAX &&
             sectors_per_track && sectors_per_track <= UINT16_MAX && heads && heads <= UINT16_MAX;
    }

    uint64_t lba(unsigned cylinder, unsigned head, unsigned sector) const {
      return (uint64_t(cylinder) * heads + head) * sectors_per_track + sector - 1;
    }
  };

  std::vector<uint8_t> floppy[2], hdd;
  static constexpr Geometry standard = {512, 18, 2, 80, 4, 0};
  Geometry geometry[3] = {standard, standard, {}};
  uint16_t ax, bx, cx, dx, es, result_ax, result_bx, result_cx, result_dx;
  uint8_t flags;
  std::deque<std::array<int64_t, 13>> history;
  std::array<uint8_t, 2880> boot_sectors{};
  uint32_t read_count, last_sector;
  uint8_t boot_file;

  Disks(Memory &memory, uint8_t &pending) : ram(memory), irqs(pending) { reset(); }

  void reset() {
    ax = bx = cx = dx = es = result_ax = result_bx = result_cx = result_dx = flags = 0;
    history.clear();
    fdc = {};
    read_count = boot_file = 0;
    last_sector = UINT32_MAX;
  }

  uint8_t read(uint16_t port) {
    switch (port) {
      case 0x3f2: return fdc.dor;
      case 0x3f4: return fdc.result.empty() ? 0x80 : 0xd0;
      case 0x3f5: {
        if (fdc.result.empty()) return 0;
        uint8_t byte = fdc.result.front();
        fdc.result.pop_front();
        return byte;
      }
      case 0x3f7: return floppy[fdc.dor & 1].empty() ? 0 : 0x80;
      case 0xedc: case 0xedd: return byte_of(result_ax, port);
      case 0xf10: case 0xf11: return byte_of(result_bx, port);
      case 0xf12: case 0xf13: return byte_of(result_cx, port);
      case 0xf14: case 0xf15: return byte_of(result_dx, port);
      case 0xf16: return flags;
      default: return 0xff;
    }
  }

  void write(uint16_t port, uint8_t byte) {
    switch (port) {
      case 0x04: case 0x05:
        put_byte(port == 4 ? fdc.address : fdc.count, fdc.high_byte, byte);
        fdc.high_byte = !fdc.high_byte;
        break;
      case 0x81: fdc.page = byte; break;
      case 0x0a: if ((byte & 3) == 2) fdc.masked = (byte & 4) != 0; break;
      case 0x0c: fdc.high_byte = false; break;
      case 0x0d: fdc.high_byte = false; fdc.masked = true; break;
      case 0x3f2:
        if (!(fdc.dor & 4) && (byte & 4)) {
          fdc.status = 0x20;
          irqs |= 1 << 6;
        }
        fdc.dor = byte;
        break;
      case 0x3f5: command_byte(byte); break;
      case 0xed0: case 0xed1: put_byte(ax, port & 1, byte); break;
      case 0xed2: case 0xed3: put_byte(bx, port & 1, byte); break;
      case 0xed4: case 0xed5: put_byte(cx, port & 1, byte); break;
      case 0xed6: case 0xed7: put_byte(dx, port & 1, byte); break;
      case 0xed8: case 0xed9: put_byte(es, port & 1, byte); break;
      case 0xeda: interrupt13(); break;
    }
  }

 private:
  Memory &ram;
  uint8_t &irqs;

  struct Controller {
    uint16_t address = 0, count = 0;
    uint8_t page = 0, dor = 0, cylinder = 0, status = 0x80;
    bool high_byte = false, masked = true;
    uint8_t command[9]{};
    unsigned used = 0;
    std::deque<uint8_t> result;
  } fdc;

  static uint8_t byte_of(uint16_t value, uint16_t port) {
    return (port & 1) ? value >> 8 : value & 0xff;
  }

  static void put_byte(uint16_t &word, bool high, uint8_t byte) {
    word = uint16_t(high ? (word & 0xff) | (byte << 8) : (word & 0xff00) | byte);
  }

  int drive_number(uint8_t dl) const {
    if (dl < 2) return dl;
    // With no hard disk the DOS boot aliases refer to the floppy drives.
    if (dl == 0x80) return hdd.empty() ? 0 : 0x80;
    if (dl == 0x81 && hdd.empty()) return floppy[1].empty() ? 0 : 1;
    return -1;
  }

  // Sparse or missing sectors read as zero. Track only bytes actually read
  // from drive A, so DMA and BIOS requests update the same boot indicators.
  void transfer(const std::vector<uint8_t> &image, uint64_t first, uint32_t bps,
                uint32_t address, uint32_t length) {
    if (ram.web) {
      if (address >= Memory::web_size) return;
      length = std::min<uint32_t>(length, Memory::web_size - address);
    }
    const uint64_t offset = first * bps;
    const uint32_t bytes = offset >= image.size() ? 0 :
        uint32_t(std::min<uint64_t>(length, image.size() - offset));
    for (uint32_t i = 0; i < length; ++i)
      ram.write(address + i, i < bytes ? image[offset + i] : 0);
    if (bytes && &image == &floppy[0]) {
      const uint32_t sectors = (bytes + bps - 1) / bps;
      read_count += sectors;
      last_sector = uint32_t(first + sectors - 1);
      for (uint64_t i = first; i <= last_sector && i < boot_sectors.size(); ++i)
        boot_file = std::max(boot_file, boot_sectors[i]);
    }
  }

  void command_byte(uint8_t byte) {
    if (!fdc.used) fdc.result.clear();
    fdc.command[fdc.used++] = byte;
    const auto *cmd = fdc.command;
    const unsigned op = cmd[0] & 0x1f;
    switch (op) {
      case 3:  // Specify
        if (fdc.used < 3) return;
        break;
      case 7: case 15:  // Recalibrate or seek
        if (fdc.used < (op == 7 ? 2u : 3u)) return;
        fdc.cylinder = fdc.used == 2 ? 0 : cmd[2];
        fdc.status = 0x20;
        irqs |= 1 << 6;
        break;
      case 8:  // Sense interrupt
        fdc.result = {fdc.status, fdc.cylinder};
        break;
      case 6:  // Read data
        if (fdc.used < 9) return;
        read_data();
        break;
    }
    fdc.used = 0;
  }

  void read_data() {
    const auto *cmd = fdc.command;
    const uint8_t drive = cmd[1] & 3, head = cmd[3];
    const uint8_t sector = std::max<uint8_t>(1, cmd[4]), end = std::max(sector, cmd[6]);
    fdc.cylinder = cmd[2];
    const auto &g = geometry[drive & 1];
    if (!fdc.masked && g.valid()) {
      const unsigned size = 128u << std::min<unsigned>(7, cmd[5]);
      const unsigned length = std::min((end - sector + 1) * size, fdc.count + 1u);
      transfer(floppy[drive & 1], g.lba(fdc.cylinder, head, sector), g.bytes_per_sector,
               (uint32_t(fdc.page) << 16) | fdc.address, length);
      fdc.address += length;
      fdc.count -= length - 1;
    }
    fdc.status = 0x20 | drive;
    fdc.result = {fdc.status, 0, 0, fdc.cylinder, head, end, cmd[5]};
    irqs |= 1 << 6;
  }

  void diskette_status(uint8_t status, uint8_t st0 = 0, uint8_t cylinder = 0,
                       uint8_t head = 0, uint8_t sector = 0, uint8_t size = 0) {
    const uint8_t values[] = {status, st0, 0, 0, cylinder, head, sector, size};
    for (unsigned i = 0; i < sizeof(values); ++i) ram.write(0x441 + i, values[i]);
  }

  uint16_t status(uint8_t code) {
    ram.write(0x441, code);
    flags = code != 0;
    return uint16_t(code << 8);
  }

  static uint16_t pack_cx(unsigned cylinder, unsigned sector) {
    return uint16_t(((cylinder & 255) << 8) | ((cylinder >> 2) & 0xc0) | (sector & 63));
  }

  void interrupt13() {
    const int fn = ax >> 8;
    const int drive = drive_number(dx & 255);
    const unsigned cylinder = (cx >> 8) | ((cx & 0xc0u) << 2), head = dx >> 8, sector = cx & 63;
    const Geometry &g = geometry[drive == 0x80 ? 2 : std::max(drive, 0)];
    const int64_t lba = drive >= 0 && g.valid() && sector && head < g.heads ?
        static_cast<int64_t>(g.lba(cylinder, head, sector)) : -1;
    result_bx = bx;
    result_cx = cx;
    result_dx = dx;
    flags = 0;
    result_ax = bios(fn, drive, g, lba);
    history.push_back({fn, ax, bx, cx, dx, es, drive, cylinder, head, sector, lba, result_ax, flags});
    if (history.size() > 64) history.pop_front();
  }

  uint16_t bios(int fn, int drive, const Geometry &g, int64_t lba) {
    const bool hard = drive == 0x80;
    switch (fn) {
      case 0:  // Reset
        if (hard) ram.write(0x474, 0);
        else if (drive < 0) {
          diskette_status(1);
          return status(1);
        } else {
          diskette_status(0, 0x20);
          ram.write(0x494 + unsigned(drive), 0);
        }
        return 0;
      case 1: return status(ram.raw(0x441));
      case 2: case 3: {  // Read sectors or write to the in-memory HDD
        if (fn == 3 && !hard) return status(3);
        if (drive < 0) diskette_status(1);
        const uint16_t count = ax & 255;
        if (!count || lba < 0 || (cx & 63u) > g.sectors_per_track) return status(1);
        const uint64_t first = uint64_t(lba);
        const uint32_t length = count * g.bytes_per_sector;
        const uint32_t buffer = uint32_t(es) * 16 + bx;
        if (fn == 3) {
          const uint64_t offset = first * g.bytes_per_sector;
          if (offset > hdd.size() || length > hdd.size() - offset) return status(1);
          for (uint32_t i = 0; i < length; ++i) hdd[offset + i] = ram.raw(buffer + i);
          return count;
        }
        transfer(hard ? hdd : floppy[drive], first, g.bytes_per_sector, buffer, length);
        const uint64_t last = first + count - 1;
        const unsigned cylinder = unsigned(last / (uint64_t(g.heads) * g.sectors_per_track));
        const unsigned head = (last / g.sectors_per_track) % g.heads;
        const unsigned sector = last % g.sectors_per_track + 1;
        if (!hard) {
          diskette_status(0, 0x20 | (head & 1), uint8_t(cylinder), uint8_t(head), uint8_t(sector), 2);
          ram.write(0x494 + unsigned(drive), uint8_t(cylinder));
        }
        result_cx = pack_cx(cylinder, sector);
        result_dx = uint16_t((head << 8) | (dx & 255));
        return count;
      }
      case 8: {  // Drive parameters
        if (drive < 0 || !g.valid() || !g.cylinders) return status(1);
        result_bx = hard ? 0 : 0x0400;
        result_cx = pack_cx(g.cylinders - 1, g.sectors_per_track);
        const unsigned drives = !hard && !floppy[0].empty() && !floppy[1].empty() ? 2 : 1;
        result_dx = uint16_t(((g.heads - 1) << 8) | drives);
        ram.write(hard ? 0x474 : 0x441, 0);
        return 0;
      }
      case 0x15:  // Drive type and HDD sector count
        if (drive < 0 || !g.heads) return 0;
        if (!hard) return (g.drive_type & 15) ? 0x100 : 0;
        result_cx = g.total_sectors >> 16;
        result_dx = g.total_sectors & 0xffff;
        return 0x300;
      case 0x16: return hard ? 0 : status(drive < 0 ? 1 : 6);
      default: return status(1);
    }
  }
};

}  // namespace ao486
