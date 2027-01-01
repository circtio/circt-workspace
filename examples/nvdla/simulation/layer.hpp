#pragma once
#include <array>
#include <cstdint>

// CSB register offsets and AXI addresses are in bytes. Direct INT8
// convolutions, with one 8-channel surface per group of nv_small lanes.
namespace nvdla {
constexpr unsigned input = 0, weights = 0x400, output = 0x800;
constexpr unsigned pixels = 64, channels = 8;
constexpr unsigned extent(unsigned w, unsigned h) { return (w - 1) | ((h - 1) << 16); }

struct Conv {
    unsigned src, kernel, dst;
    unsigned width, cin, cout, size, stride, pad, shift;
    bool relu;
    unsigned tail = 0;

    constexpr unsigned out() const { return (width + 2 * pad - size) / stride + 1; }
    constexpr unsigned input_bytes() const { return width * width * cin; }
    // nv_small fetches eight bytes at a time. Count exactly the tiles
    // consumed by CSC, or the next layer will start on leftover padding.
    constexpr unsigned weight_bytes() const { return size * size * cin * cout + tail; }
    constexpr unsigned output_bytes() const { return out() * out() * cout; }
};
// Preserve the original standalone filter trace, including its 64-byte tail.
constexpr Conv inspector{input, weights, output, 8, 8, 8, 3, 1, 1, 0, false, 64};

struct Write { uint16_t offset; uint32_t value; };
constexpr unsigned instructions = 70;

inline std::array<Write, instructions> program(const Conv& f, unsigned group) {
    const unsigned in = extent(f.width, f.width), out = extent(f.out(), f.out());
    const unsigned entries = f.width * f.cin / 8;
    const unsigned step = extent(f.stride, f.stride);
    const unsigned line = f.out() * 8, surface = line * f.out();
    return {{
        // Only the selected SDP group may signal completion.
        {0x1004, 0x3fffffu ^ (1u << group)},

        // SDP takes the flying input from CACC. On hidden layers use the BS
        // ReLU with the ALU and multiplier bypassed. CVT rounds and clips.
        {0x903c, f.out() - 1}, {0x9040, f.out() - 1}, {0x9044, f.cout - 1}, {0x9048, f.dst},
        {0x9050, line}, {0x9054, surface}, {0x9058, f.relu ? 0x12u : 1u}, {0x906c, 1},
        {0x90b0, 1}, {0x90b4, 1}, {0x90bc, 0}, {0x90c0, 0}, {0x90c4, 1}, {0x90c8, f.shift},

        // CDMA fetches packed feature surfaces and 128-byte aligned weights.
        {0x3014, 0}, {0x3018, 0}, {0x301c, in}, {0x3020, f.cin - 1},
        {0x3024, in}, {0x302c, 1}, {0x3034, f.src},
        {0x3040, f.width * 8}, {0x3048, f.width * f.width * 8}, {0x304c, 0x10001},
        {0x3060, entries - 1}, {0x3064, 0}, {0x3068, 0}, {0x306c, f.size * f.size * f.cin - 1},
        {0x3070, f.cout - 1}, {0x3074, 1}, {0x307c, f.kernel}, {0x3080, f.weight_bytes()},
        {0x30a4, 0}, {0x30b0, step}, {0x30b4, 0x1010101 * f.pad}, {0x30bc, 0xf000f},

        // CSC uses the same shape, with unit dilation and square strides.
        {0x400c, 0}, {0x4010, 0}, {0x4014, in}, {0x4018, f.cin - 1},
        {0x4024, entries - 1}, {0x4028, 0}, {0x402c, extent(f.size, f.size)},
        {0x4030, extent(f.cin, f.cout)}, {0x4034, f.weight_bytes()}, {0x403c, out},
        {0x4040, f.cout - 1}, {0x4044, f.out() * f.out() - 1}, {0x4048, f.width - 1},
        {0x404c, step}, {0x4050, 0}, {0x4054, 0x10001 * f.pad}, {0x405c, 0xf000f},

        // Both CMAC halves and the accumulator. No shift before SDP.
        {0x500c, 0}, {0x600c, 0}, {0x700c, 0}, {0x7010, out}, {0x7014, f.cout - 1},
        {0x7018, f.dst}, {0x7020, line}, {0x7024, surface}, {0x7028, 0x10001}, {0x702c, 0},

        // Start consumers first. The last write releases the DMA producer.
        {0x9038, 1}, {0x7008, 1}, {0x5008, 1}, {0x6008, 1}, {0x4008, 1}, {0x3010, 1}
    }};
}

// Channel zero contains an 8 x 8 glyph. Hardware supplies the zero border.
// The first output channel runs the filter selected by the user.
// Seven other outputs exercise signed products across the whole input.
constexpr uint8_t glyph[] = {0x18, 0x3c, 0x66, 0x66, 0x7e, 0x66, 0x66, 0x00};
constexpr int8_t filters[][9] = {
    {0, 0, 0, 0, 1, 0, 0, 0, 0},
    {-1, -1, -1, -1, 8, -1, -1, -1, -1},
    {0, -1, 0, -1, 5, -1, 0, -1, 0}
};

inline int feature(int x, int y, int c, unsigned seed) {
    // Padded coordinates 1 through 8 map to the physical tensor.
    if (x == 0 || x == 9 || y == 0 || y == 9) return 0;
    if (c) return (x * 5 + y * 7 + c * 3 + seed * 2) % 11 - 5;
    if (seed) return (x * 23 + y * 17 + seed * 31) % 159 - 79;
    return (glyph[y - 1] & (1 << (8 - x))) ? 48 : 8;
}

inline int coefficient(unsigned filter, int tap, int k, int c) {
    if (k == 0) return c == 0 ? filters[filter][tap] : 0;
    return ((tap + 1) * (k + 1) + c * 3 + k) % 5 - 2;
}

inline int8_t expected(unsigned filter, unsigned seed, int index, int k) {
    int sum = 0;
    for (int tap = 0; tap < 9; ++tap)
        for (int c = 0; c < 8; ++c)
            sum += coefficient(filter, tap, k, c) *
                   feature(index % 8 + tap % 3, index / 8 + tap / 3, c, seed);
    return sum < -128 ? -128 : sum > 127 ? 127 : sum;
}
}  // namespace nvdla
