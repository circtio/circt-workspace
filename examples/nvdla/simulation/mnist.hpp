#pragma once
#include "layer.hpp"

// The only learned parameters are signed OIHW kernels. No biases, pooling
// or software feature extraction. See utilities/mnist.py for training.
namespace nvdla::mnist {
constexpr unsigned side = 28, area = side * side, classes = 10;
constexpr uint8_t images[] = {
#include "mnist/images.inc"
};
constexpr int8_t parameters[] = {
#include "mnist/weights.inc"
};
constexpr unsigned shifts[] = {
#include "mnist/shifts.inc"
};
static_assert(sizeof(images) == classes * area);
static_assert(sizeof(parameters) == 8*25 + 16*8*16 + 16*16*9 + 24*16*9 + 10*24*16);

// 28 -> 24 -> 11 -> 9 -> 4 -> 1. Each new layer reads the preceding
// layer's AXI writes in place. Pad channels to full eight-lane groups.
constexpr Conv layers[] = {
    {0x0000, 0x8000, 0x2000, 28,  8,  8, 5, 1, 0, shifts[0], true},
    {0x2000, 0x9000, 0x4000, 24,  8, 16, 4, 2, 0, shifts[1], true},
    {0x4000, 0xa000, 0x5000, 11, 16, 16, 3, 1, 0, shifts[2], true},
    {0x5000, 0xb000, 0x6000,  9, 16, 24, 3, 2, 0, shifts[3], true},
    {0x6000, 0xc000, 0x7000,  4, 24, 16, 4, 1, 0, shifts[4], false}
};
constexpr unsigned count = sizeof(layers) / sizeof(*layers);
constexpr unsigned scores = layers[count - 1].dst;
constexpr unsigned bytes = layers[count - 1].kernel + layers[count - 1].weight_bytes();

// Direct-convolution weight order: output group, input group, spatial
// tap, output lane, input lane. Each 8 x 8 tile consumes 64 bytes.
inline unsigned position(const Conv& f, unsigned k, unsigned c, unsigned tap) {
    unsigned tile = (k / 8) * (f.cin / 8) + c / 8;
    return f.kernel + (tile * f.size * f.size + tap) * 64 + (k % 8) * 8 + c % 8;
}

inline void prepare(uint8_t* mem, const uint8_t* image) {
    // Memory starts at zero, so unused input lanes and output kernels stay zero.
    for (unsigned i = 0; i < area; ++i) mem[i * 8] = image[i] >> 1;
    unsigned index = 0;
    for (unsigned i = 0; i < count; ++i) {
        const auto& f = layers[i];
        for (unsigned k = 0; k < (i + 1 == count ? classes : f.cout); ++k)
            for (unsigned c = 0; c < (i == 0 ? 1 : f.cin); ++c)
                for (unsigned tap = 0; tap < f.size * f.size; ++tap)
                    mem[position(f, k, c, tap)] = parameters[index++];
    }
}

// Check a byte against the inputs before accepting the layer's interrupt.
// Never use this arithmetic to populate memory or to choose the digit.
inline int expected(const uint8_t* mem, const Conv& f, unsigned offset) {
    const unsigned pixel = offset / 8 % (f.out() * f.out());
    const unsigned k = (offset / 8 / (f.out() * f.out())) * 8 + offset % 8;
    int sum = 0;
    for (unsigned tap = 0; tap < f.size * f.size; ++tap) {
        unsigned y = (pixel / f.out()) * f.stride + tap / f.size;
        unsigned x = (pixel % f.out()) * f.stride + tap % f.size;
        for (unsigned c = 0; c < f.cin; ++c) {
            unsigned src = f.src + ((c / 8 * f.width + y) * f.width + x) * 8 + c % 8;
            sum += int8_t(mem[src]) * int8_t(mem[position(f, k, c, tap)]);
        }
    }
    if (f.relu && sum < 0) return 0;
    int n = ((sum < 0 ? -sum : sum) + (1 << (f.shift - 1))) >> f.shift;
    if (sum < 0) n = -n;
    return n < -128 ? -128 : n > 127 ? 127 : n;
}

inline unsigned predict(const uint8_t* mem) {
    unsigned best = 0;
    for (unsigned k = 1; k < classes; ++k)
        if (int8_t(mem[scores + k]) > int8_t(mem[scores + best])) best = k;
    return best;
}
}  // namespace nvdla::mnist
