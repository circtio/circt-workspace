# SPDX-License-Identifier: MIT
"""Original two-plane artwork, DMA sprites and Copper display program."""
from pathlib import Path
from struct import pack

planes = bytearray(2 * 40 * 256)


def pixel(x, y, colour):
    if 0 <= x < 320 and 0 <= y < 256:
        mask = 128 >> (x % 8)
        for p in range(2):
            n = p * 10240 + 40 * y + x // 8
            planes[n] = (planes[n] & ~mask) | (mask if colour & (1 << p) else 0)


def rect(x, y, w, h, colour):
    for v in range(y, y + h):
        for u in range(x, x + w):
            pixel(u, v, colour)


def disc(cx, cy, r, colour):
    for y in range(-r, r + 1):
        for x in range(-r, r + 1):
            if x*x + y*y <= r*r:
                pixel(cx + x, cy + y, colour)


def silhouette(points, floor, colour):
    for (x1, y1), (x2, y2) in zip(points, points[1:]):
        for x in range(x1, x2):
            y = y1 + (y2-y1) * (x-x1) // (x2-x1)
            rect(x, y, 1, floor-y, colour)


# The even and odd bitplanes make four colours. Colour zero comes from
# Copper moves, so the night sky costs no bitmap memory.
for i in range(73):
    x, y = (153*i+47) % 319, (53*i*i+11*i+7) % 107
    pixel(x, y, 2 + i % 2)
    if i % 9 == 3:
        rect(x-1, y, 3, 1, 2)
        rect(x, y-1, 1, 3, 2)
disc(216, 66, 33, 3)
for x, y, r in ((232, 49, 6), (220, 45, 2), (201, 74, 9), (215, 84, 3)):
    disc(x, y, r, 2)
for x, y, w in ((149, 89, 69), (179, 93, 30), (231, 77, 37), (47, 63, 62), (32, 67, 40)):
    rect(x, y, w, 2, 2)
silhouette([(0, 103), (34, 117), (66, 112), (99, 130), (131, 134), (148, 143),
            (192, 146), (211, 142), (230, 128), (248, 130), (274, 114), (294, 122),
            (320, 104)], 151, 1)
# Beacon on the western headland.
for y in range(47):
    width = 6 + y // 8
    rect(57 - width, 70 + y, 2 * width, 1, 2 if y // 9 % 2 == 0 else 1)
    rect(57 - width, 70 + y, width // 2, 1, 1)
rect(47, 68, 20, 4, 1)
rect(50, 59, 14, 9, 1)
rect(52, 60, 10, 6, 3)
for i in range(9):
    rect(57 - i, 50 + i, 1 + 2*i, 1, 1)
for j in range(15):
    x = 5 + j * 23
    rect(x, 149 + j % 2, 8 + j % 5, 1, 3)
for j in range(350):
    y = (j * 43 + 57) % 103
    x = (j*j*13 + j*7 + 22) % 333 - 8
    rect(x, y + 153, 2 + j % 10, 1, 2 if abs(x - 216) < 31 else 1)
for i in range(22):
    rect(193 + (i*7) % 33, 153 + i * 4, 11 + (i * 17) % 24, 1, 3 if i < 13 else 2)
silhouette([(0, 213), (23, 224), (33, 220), (52, 242), (86, 256), (253, 256),
            (283, 237), (296, 242), (320, 211)], 256, 1)
Path("scene.bin").write_bytes(planes)


def words(values):
    return b"".join(pack(">H", n) for n in values)


def colour(a, b, frac):
    return sum(round(((a >> s) & 15) * (1-frac) + ((b >> s) & 15) * frac) << s for s in (0, 4, 8))


# Each frame reloads the bitplane and sprite DMA pointers.
copper = [0xe0, 1, 0xe2, 0, 0xe4, 1, 0xe6, 0x2800, 0x120, 0, 0x122, 0x6000,
          0x124, 0, 0x126, 0x6100, 0x180, 0x013, 0x182, 0x113, 0x184, 0xbbe, 0x186, 0xffb]
stops = [(0, 0x013), (54, 0x237), (102, 0x659), (147, 0xf97),
         (150, 0xfc8), (151, 0x59b), (195, 0x147), (255, 0x024)]
for (lo, a), (hi, b) in zip(stops, stops[1:]):
    for y in range(lo, hi):
        line = y + 44
        if line == 256:
            copper += [0xffdf, 0xfffe]
        if line % 3 == 0 or y == lo:
            copper += [((line & 255) << 8) | 7, 0xfffe, 0x180, colour(a, b, (y-lo)/(hi-lo))]
            if y == 151:
                copper += [0x184, 0x9dc, 0x186, 0xffb]
copper += [0xffff, 0xfffe]
Path("copper.bin").write_bytes(words(copper))

# Adjacent sprite channels share a four-colour palette.
for n in (0, 1):
    sprite = [0xbf80 + 8*n, 0xe000]
    for y in range(33):
        row = [0, 0]
        for i in range(16):
            x = n*16 + i
            shade = 0
            if x == 13 and y < 27:
                shade = 1
            if y < 5 and 13 < x < 23-y:
                shade = 3
            if 5 <= y < 24 and 14 < x < 15+(y-4)*3//4:
                shade = 2
            if 9 <= y < 24 and 12-(y-7)*3//5 <= x < 12:
                shade = 3
            if 26 <= y < 32 and y-26 <= x < 32-(y-26):
                shade = 1 if y > 27 else 2
            for p in range(2):
                row[p] = row[p]*2 + ((shade >> p) & 1)
        sprite.extend(row)
    Path(f"boat{n}.bin").write_bytes(words(sprite + [0, 0]))
