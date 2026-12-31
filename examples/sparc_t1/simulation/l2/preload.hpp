#pragma once

#include <verilated_syms.h>

#include <array>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>

namespace sparc_t1 {
namespace l2 {

// Keep pointers to live rows, never snapshots of the preloaded bytes.
// Read them only between evaluations, while the model is still alive.
struct Observation {
    std::string path;
    int index;
    int width;
    const void* data;
};
using Watch = std::vector<Observation>;

namespace detail {
using Words = std::array<uint32_t, 5>; // Verilator WData is low word first.

inline Words parse(const std::string& text, int width) {
    Words words{};
    if (text.size() != size_t(width / 4)) throw std::runtime_error("L2 payload width");
    for (size_t i = 0; i < text.size(); ++i) {
        const char c = text[text.size() - 1 - i];
        if (!((c >= '0' && c <= '9') || (c >= 'a' && c <= 'f')))
            throw std::runtime_error("L2 payload digit");
        const uint32_t nibble = c <= '9' ? c - '0' : c - 'a' + 10;
        words[i / 8] |= nibble << (4 * (i % 8));
    }
    return words;
}

// Public scopes are independent of C++ module inlining. Only the L2
// arrays are marked public_flat_rw by the profile-specific .vlt file.
template <class Model>
const VerilatedVar* find(Model& dut, const std::string& path, bool raised, int width) {
    std::string prefix = dut.name();
    if (!prefix.empty()) prefix += ".";
    const auto full = prefix + "OpenSPARCT1." + path + (raised ? "_ext.Memory" : "");
    const auto dot = full.rfind('.');
    const auto* scope = dut.contextp()->scopeFind(full.substr(0, dot).c_str());
    const auto* var = scope ? scope->varFind(full.substr(dot + 1).c_str()) : nullptr;
    const int depth = width == 108 ? 32 : 1024;
    if (!var || !var->datap() || !var->isPublicRW() || var->isParam())
        throw std::runtime_error("missing or inaccessible L2 SRAM: " + full);
    // Verilator 5.048 populates the registered scope's actual packed ranges
    // but can leave the flattened DPI view (left(0), right(0)) at [0:0].
    if (var->pdims() != 1 || var->udims() != 1
        || var->vltype() != (width == 28 ? VLVT_UINT32 : VLVT_WDATA)
        || var->packedRanges().front().left() != width - 1 || var->packedRanges().front().right() != 0
        || var->low(1) != 0 || var->high(1) != depth - 1
        || var->entSize() != ((width + 31) / 32) * sizeof(uint32_t))
        throw std::runtime_error("invalid L2 SRAM layout: " + full);
    return var;
}
}  // namespace detail

template <class Model>
Watch preload(Model& dut, std::istream& input, const std::string& path) {
    std::string header, profile;
    if (!(input >> header >> profile) || header != "T1-L2-1"
        || (profile != "reference" && profile != "raised"))
        throw std::runtime_error("invalid L2 preload: " + path);

    // Validate every target before changing any row. Both the array
    // names and the row numbers in each section must be strictly sorted.
    struct Write {
        void* row;
        size_t size;
        detail::Words words;
    };
    std::vector<Write> writes;
    Watch watch;
    std::set<void*> arrays;
    int tags = 0, data = 0, vuad = 0;
    std::string last;
    for (int n = 0; n < 304; ++n) {
        std::string name;
        int width, load, observe;
        if (!(input >> name >> width >> load >> observe) || name <= last
            || (width != 28 && width != 108 && width != 156) || load < 0 || observe < 0)
            throw std::runtime_error("invalid L2 array descriptor: " + name);
        last = name;
        const auto* var = detail::find(dut, name, profile == "raised", width);
        if (!arrays.insert(var->datap()).second || load > var->elements(1)
            || observe > var->elements(1) || (width == 108 && load != 32))
            throw std::runtime_error("invalid L2 array layout: " + name);
        tags += width == 28;
        data += width == 156;
        vuad += width == 108;
        int previous = -1;
        for (int i = 0; i < load + observe; ++i) {
            if (i == load) previous = -1;
            int index;
            if (!(input >> index) || index <= previous || index >= var->elements(1))
                throw std::runtime_error("invalid L2 row: " + name);
            previous = index;
            // Sun declares [depth-1:0], FIRRTL emits [0:depth-1].
            void* ptr = var->datapAdjustIndex(var->datap(), 1, index);
            if (!ptr) throw std::runtime_error("missing L2 row: " + name);
            if (i < load) {
                std::string hex;
                input >> hex;
                writes.push_back({ptr, var->entSize(), detail::parse(hex, width)});
            } else {
                watch.push_back({name, index, width, ptr});
            }
        }
    }
    if (tags != 48 || data != 192 || vuad != 64 || (input >> last) || !input.eof())
        throw std::runtime_error("invalid L2 preload inventory");
    for (const auto& w : writes) std::memcpy(w.row, w.words.data(), w.size);
    for (const auto& w : writes)
        if (std::memcmp(w.row, w.words.data(), w.size))
            throw std::runtime_error("L2 preload verification failed");
    return watch;
}

template <class Model>
Watch preload(Model& dut, const std::string& path) {
    std::ifstream input(path);
    return preload(dut, input, path);
}

inline void readback(const Watch& watch, const std::string& path) {
    std::ofstream output(path);
    output << "T1-L2-READBACK-1\n";
    for (const auto& row : watch) {
        detail::Words words{};
        std::memcpy(words.data(), row.data, ((row.width + 31) / 32) * sizeof(uint32_t));
        output << row.path << " " << row.index << " ";
        for (int i = row.width / 4 - 1; i >= 0; --i)
            output << "0123456789abcdef"[(words[i / 8] >> (4 * (i % 8))) & 15];
        output << "\n";
    }
    output.close();
    if (!output) throw std::runtime_error("failed to write L2 observations: " + path);
}

}  // namespace l2
}  // namespace sparc_t1
