#pragma once

#include <array>
#include <bitset>
#include <cstdint>
#include <memory>
#include <unordered_map>
#include <vector>

namespace ao486 {

// Preserve the PC's 32-bit physical addresses and the distinction between
// raw RAM and a ROM overlay. Allocate pages only for addresses written by
// the guest or the loader. Unwritten text cells have BIOS defaults.
class Memory {
  static constexpr unsigned shift = 12, page_size = 1u << shift, mask = page_size - 1;
  struct Page {
    uint8_t bytes[page_size]{};
    std::bitset<page_size> present;
    void set(uint32_t offset, uint8_t byte) {
      bytes[offset] = byte;
      present.set(offset);
    }
  };
  struct Mapping {
    Page ram;
    std::unique_ptr<Page> rom;
  };

 public:
  static constexpr uint32_t web_size = 1u << 24;
  bool web = false;

  // The browser already prepares the firmware overlay in a contiguous
  // 16 MiB image. Expose that buffer directly for mounting and snapshots.
  uint8_t *web_ram() {
    web = true;
    flat.assign(web_size, 0);
    return flat.data();
  }

  bool has_ivt() const {
    return web || (low[0] && low[0]->ram.present[0]);
  }

  bool is_rom(uint32_t address) const {
    if (web) return (address >= 0xc0000 && address < 0xc8000) ||
                    (address >= 0xf0000 && address < 0x100000);
    const auto *p = find(address);
    return p && p->rom && p->rom->present[address & mask];
  }

  uint8_t raw(uint32_t address, uint8_t fallback = 0) const {
    if (web) return address < web_size ? flat[address] : fallback;
    const auto *p = find(address);
    if (!p || (fallback && !p->ram.present[address & mask])) return fallback;
    return p->ram.bytes[address & mask];
  }

  uint8_t read(uint32_t address) const {
    if (web) return raw(address);
    const auto *p = find(address);
    return p ? mapped(*p, address & mask) : 0;
  }

  uint8_t rom(uint32_t address) const {
    return is_rom(address) ? read(address) : 0;
  }

  // Avalon words are aligned, so even the final one lies in a single page.
  uint32_t word(uint32_t address) const {
    if (web) {
      if (address > web_size - 4) return 0;
      return little_endian(flat.data() + address);
    }
    const auto *p = find(address);
    if (!p) return 0;
    const unsigned offset = address & mask;
    if (!p->rom) return little_endian(p->ram.bytes + offset);
    uint32_t data = 0;
    for (unsigned i = 0; i < 4; ++i) data |= uint32_t(mapped(*p, offset + i)) << (8 * i);
    return data;
  }

  void write(uint32_t address, uint8_t value) {
    if (web) {
      if (address < web_size && !is_rom(address)) flat[address] = value;
    } else {
      page(address).ram.set(address & mask, value);
    }
  }

  void load_rom(uint32_t address, uint8_t value) {
    auto &p = page(address);
    if (!p.rom) p.rom = std::make_unique<Page>();
    p.rom->set(address & mask, value);
  }

 private:
  std::array<std::unique_ptr<Mapping>, web_size / page_size> low{};
  std::unordered_map<uint32_t, Mapping> high;
  std::vector<uint8_t> flat;

  static uint32_t little_endian(const uint8_t *p) {
    return uint32_t(p[0]) | (uint32_t(p[1]) << 8) | (uint32_t(p[2]) << 16) | (uint32_t(p[3]) << 24);
  }

  static uint8_t mapped(const Mapping &p, unsigned offset) {
    return p.rom && p.rom->present[offset] ? p.rom->bytes[offset] : p.ram.bytes[offset];
  }

  const Mapping *find(uint32_t address) const {
    const uint32_t index = address >> shift;
    if (index < low.size()) return low[index].get();
    const auto it = high.find(index);
    return it == high.end() ? nullptr : &it->second;
  }

  Mapping &page(uint32_t address) {
    const uint32_t index = address >> shift;
    if (index >= low.size()) return high[index];
    if (!low[index]) low[index] = std::make_unique<Mapping>();
    return *low[index];
  }
};

} // namespace ao486
