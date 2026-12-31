#pragma once
#include <array>
#include <cstdint>

// One direct convolution on nv_small. Addresses are byte addresses on
// the primary memory interface. CSB addresses below are register offsets
// in bytes, converted to word indices at the pins.
namespace nvdla {
constexpr unsigned input = 0, weights = 0x400, output = 0x800;
constexpr unsigned pixels = 64, channels = 8, kernel_bytes = 9 * channels * channels;
constexpr unsigned weight_bytes = (kernel_bytes + 127) & ~127u;
constexpr unsigned extent(unsigned w, unsigned h) { return (w - 1) | ((h - 1) << 16); }

struct Write { uint16_t offset; uint32_t value; };
constexpr Write layer[] = {
    // Only SDP group 0 may signal completion.
    {0x1004, 0x3ffffe},

    // SDP. Take the flying input from CACC, bypass bias and normalization,
    // clamp to signed INT8 and write an HWC cube to the primary interface.
    {0x903c, 7}, {0x9040, 7}, {0x9044, 7}, {0x9048, output},
    {0x9050, 64}, {0x9054, 512}, {0x9058, 1}, {0x906c, 1},
    {0x90b0, 1}, {0x90b4, 1}, {0x90bc, 0}, {0x90c0, 0}, {0x90c4, 1}, {0x90c8, 0},

    // CDMA. 8 x 8 input with eight channels, eight CBUF entries per row.
    // Each of eight kernels contains 72 bytes. Pad the whole group to 128 B.
    {0x3014, 0}, {0x3018, 0}, {0x301c, extent(8, 8)}, {0x3020, 7},
    {0x3024, extent(8, 8)}, {0x302c, 1}, {0x3034, input},
    {0x3040, 64}, {0x3048, 512}, {0x304c, 0x10001}, {0x3060, 7}, {0x3064, 0},
    {0x3068, 0}, {0x306c, 71}, {0x3070, 7}, {0x3074, 1}, {0x307c, weights},
    {0x3080, weight_bytes}, {0x30a4, 0}, {0x30b0, 0}, {0x30b4, 0x1010101}, {0x30bc, 0xf000f},

    // CSC. Direct 3 x 3 convolution, unit stride and dilation, zero border.
    {0x400c, 0}, {0x4010, 0}, {0x4014, extent(8, 8)}, {0x4018, 7},
    {0x4024, 7}, {0x4028, 0}, {0x402c, extent(3, 3)}, {0x4030, extent(8, 8)},
    {0x4034, weight_bytes}, {0x403c, extent(8, 8)}, {0x4040, 7},
    {0x4044, pixels - 1}, {0x4048, 7}, {0x404c, 0}, {0x4050, 0},
    {0x4054, 0x10001}, {0x405c, 0xf000f},

    // Both CMAC halves and the accumulator. No shift before SDP.
    {0x500c, 0}, {0x600c, 0}, {0x700c, 0}, {0x7010, extent(8, 8)},
    {0x7014, 7}, {0x7018, output}, {0x7020, 64}, {0x7024, 512},
    {0x7028, 0x10001}, {0x702c, 0},

    // Start consumers first. The last write releases the DMA producer.
    {0x9038, 1}, {0x7008, 1}, {0x5008, 1}, {0x6008, 1}, {0x4008, 1}, {0x3010, 1}
};
constexpr unsigned instructions = sizeof(layer) / sizeof(*layer);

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
