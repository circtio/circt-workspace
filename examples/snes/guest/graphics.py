# SPDX-License-Identifier: MIT
"""Firefly Grove. Generate 4 bpp tiles, two 32x32 maps, OBJ and CGRAM."""
from math import sin, cos, pi
from pathlib import Path
from random import Random
from struct import pack

rng = Random(350)
rand = rng.randrange

# BGR555 conversion is done once when packing CGRAM. Entries 0 in the
# background and sprite palettes are reserved for transparency.
forest = """
120f2e 14102f 1f1945 302354 393668 285378 257489 219594
46c3a1 91dda4 cbf5a5 fffdba fffff1 554389 8665a1 4686ac
"""
foreground = """
000000 15102e 291648 4f2865 994570 f45968 ff935c ffd780
fff5bc 593766 825576 c38784 153853 156563 2cb681 99ed7b
"""
insects = """
000000 261535 502a57 8a4073 ef591d ff8b26 ffc139 fff266
ffffc7 ffffff 9efbfb 4ab8f7 2956b2 d83b73 a81b51 91e895
"""
glow = """
000000 3f204b 7f3065 bc4776 fb755d ffa54a ffd954 fff693
ffffdc ffffff 9efbff 39cde9 456cd7 e44c90 8c378b 91e895
"""


def cgram(palette):
    colors = palette.split()
    assert len(colors) == 16
    result = bytearray()
    for color in colors:
        components = bytes.fromhex(color)
        result += pack("<H", sum((value >> 3) << (5 * i) for i, value in enumerate(components)))
    return result


class Layer:
    def __init__(self, w=256, h=224):
        self.w, self.h = w, h
        self.dots = [bytearray(w) for _ in range(h)]

    def put(self, x, y, ink):
        if 0 <= x < self.w and 0 <= y < self.h:
            self.dots[y][x] = ink

    def span(self, x0, x1, y, ink):
        if 0 <= y < self.h:
            for x in range(max(0, x0), min(self.w, x1 + 1)):
                self.dots[y][x] = ink

    def oval(self, x, y, w, h, ink):
        for dy in range(-h, h + 1):
            dx = round(w * max(0, 1 - (dy / h) ** 2) ** 0.5)
            self.span(x - dx, x + dx, y + dy, ink)

    def leaf(self, x, y, side, size, ink):
        for i in range(size):
            self.put(x + i * side, y - i, ink)
            if 0 < i < size - 1:
                self.put(x + i * side, y - i + 1, ink)
                self.put(x + i * side, y - i - 1, ink)

    def star(self, x, y, r, ink):
        self.span(x - r, x + r, y, ink)
        for dy in range(-r, r + 1):
            self.put(x, y + dy, ink)

    def tile(self, x, y):
        # 8x8, planes 0/1 per row followed by planes 2/3 per row.
        buf = bytearray(32)
        for row in range(8):
            for i in range(8):
                v = self.dots[y + row][x + i]
                for p in range(4):
                    if v & (1 << p):
                        buf[16 * (p >> 1) + 2 * row + (p & 1)] |= 0x80 >> i
        return bytes(buf)

    def encode(self, name, palette, limit):
        tiles = {bytes(32): 0}
        screen = bytearray(2048)
        for row in range(28):
            for col in range(32):
                t = self.tile(8 * col, 8 * row)
                index = tiles.setdefault(t, len(tiles))
                pos = 2 * (32 * row + col)
                screen[pos:pos + 2] = pack("<H", index | (palette << 10))
        assert len(tiles) <= limit
        Path(name + ".map").write_bytes(screen)
        Path(name + ".chr").write_bytes(b"".join(tiles))


back = Layer()
front = Layer()
# Bands of light beyond the trees. Keep color 0 out of the opaque layer.
for y in range(224):
    for x in range(256):
        radius = ((x - 133) * 0.81) ** 2 + ((y - 77) * 1.1) ** 2
        c = 10 - min(5, int(radius ** 0.5 / 17))
        if (x + y) % 4 == 0 and (radius ** 0.5 % 17) > 14:
            c -= 1
        back.put(x, y, c)

# Receding trunks and a pool of sunlight.
for depth, count in ((1, 15), (2, 10)):
    for _ in range(count):
        seed, width, skew = rand(0, 256), rand(2, 6), rand(-9, 10)
        for y in range(189):
            x = seed + int(5 * sin(y / 65 + seed)) + skew * y // 65
            if 0 <= x < 256:
                c = max(4, back.dots[y][x] - depth)
                back.span(x, x + width + max(0, y - 140) // 10, y, c)
                if y < 75 and rand(11) == 0:
                    side = rand(2) * 2 - 1
                    for i in range(18):
                        px = x + i * side
                        back.span(px, px + 2 - i // 7, y - i, c)
back.oval(138, 65, 29, 29, 10)
back.oval(138, 65, 24, 24, 11)
back.oval(138, 65, 21, 21, 12)
for y in range(113, 195):
    for x in range(256):
        edge = 157 - int(15 * cos(x / 31)) + int(9 * sin(x / 13))
        if y > edge:
            back.put(x, y, 5 if y < edge + 25 else 4)
for y in range(193):
    for x in range(256):
        ray = (x + y * 3 // 5) % 83
        if ray < 8 or 17 <= ray <= 19:
            c = back.dots[y][x]
            back.put(x, y, min(c + 1, 12))

# Ripples of reflected light between the banks.
for y in range(172, 224):
    back.span(0, 255, y, 6 if y < 182 else 5 if y < 203 else 4)
    for x in range(14):
        start = rand(256)
        back.span(start, start + rand(1, 21), y, rand(5, 9))
    start = 137 - rand(6, 32)
    back.span(start, start + rand(2, 23), y, 10 if y % 3 == 0 else 8)
for bank in (0, 1):
    direction = 1 if not bank else -1
    start = bank * 255
    for y in range(187):
        trunk = 24 + round(8 * sin(y / 38 + 3 * bank)) + (max(0, y - 131) ** 2) // 76
        for x in range(trunk + 10):
            bark = x + round(6 * cos(y / 42 + bank))
            c = 1 + int(bark % 9 < 4) + int(bark % 7 < 3)
            if x >= trunk:
                c = 4 if x < trunk + 6 else 13
            back.put(start + direction * x, y, c)
    for _ in range(70):
        x, y = rand(130), rand(50)
        x = start + direction * x
        y -= 24 if 61 < x < 205 else 0
        back.oval(x, y, rand(8, 22), rand(6, 16), rand(2, 6))
    for i in range(35):
        x = start + direction * rand(97)
        y = 164 + rand(-19, 8)
        back.oval(x, y, rand(5, 21), rand(7, 16), rand(2, 6))
        for j in range(7):
            back.leaf(x + rand(-11, 12), y - rand(3, 17), direction, rand(3, 8), rand(5, 8))

for x, length in [(25, 73), (47, 119), (60, 69), (67, 93), (79, 50),
                  (93, 33), (163, 33), (185, 61), (192, 78), (221, 90), (234, 111)]:
    for y in range(length):
        dx = x + round(2 * sin(y / 14))
        back.put(dx, y, 2)
        if y % 10 == 0:
            back.leaf(dx, y, 1 if y % 20 else -1, rand(4, 8), rand(2, 5))
    back.oval(dx, length, 2, 3, 8)
    back.put(dx, length, 11)
for _ in range(110):
    x, y = rand(20, 236), rand(26, 199)
    back.star(x, y, int(rand(6) == 0), 11 if rand(4) else 12)

# Toadstools, flowers and the silhouette of the two mossy banks.
def mushroom(x, ground, size, side):
    y = ground - size
    r = 3 * size // 5
    front.oval(x, y, r, size // 7, 9)
    for h in range(size):
        cx = x + round(size * sin(h / size * pi * 0.7) / 6) * side
        half = size // 9 + int(h > size * 0.75)
        front.span(cx - half, cx + half, y + h, 3)
        front.span(cx - half + 1, cx + half - 2, y + h, 10)
        if h < size * 0.78:
            front.span(cx - half + 2, cx, y + h, 11)
        if h < size * 0.38:
            front.put(cx - half + 2, y + h, 8)
    # Folded gills below the cap.
    for i in range(-r, r + 1):
        xx = x + i
        z = y + round((1 - (i / r) ** 2) * size / 7)
        for j in range(y, z):
            front.put(xx, j, 11 if (i + (j - y) * side) % 5 < 3 else 7)
        front.put(xx, z, 9)
    for h in range(r):
        half = round(r * max(0, 1 - (h / r) ** 2) ** 0.6)
        yy = y - h
        for i in range(-half, half + 1):
            light = (h * 3 - i) / r
            c = 4 if light < 0.5 else 5 if light < 2 else 6
            if half - 2 < i:
                c = 3
            if i < 2 - half:
                c = 7
            if h < 2:
                c = 7 if h == 1 else 8
            front.put(x + i, yy, c)
    for px, py, pr in ((-0.41, 0.64, 0.14), (0.22, 0.43, 0.21), (0.66, 0.22, 0.08),
                       (0.12, 0.83, 0.06), (-0.54, 0.25, 0.09)):
        rr = max(1, round(r * pr))
        cx, cy = x + round(px * r), y - round(py * r)
        front.oval(cx, cy, rr, rr, 7)
        front.oval(cx - 1, cy - 1, rr, rr, 8)


mushroom(211, 200, 55, 1)
mushroom(179, 216, 21, -1)
mushroom(39, 210, 37, -1)
mushroom(69, 216, 18, 1)
mushroom(16, 190, 13, -1)
for x in range(256):
    d = min(x, 255 - x)
    top = 191 + d * 2 // 5 + rand(-4, 4)
    for y in range(top, 224):
        front.put(x, y, 2 if (y - top) < 11 else 1)
    for j in range(2):
        side = (1 if x < 128 else -1) * (1 if j == 0 else -1)
        front.leaf(x, top + rand(6), side, rand(4, 14), rand(12, 16))
    if rand(9) == 0:
        front.star(x, top - 5, 1, 5)
        front.put(x, top - 5, 8)
for i in range(140):
    x, y = rand(256), rand(11)
    y += int(abs(128 - x) / 5)
    front.oval(x, y - 11, rand(5, 15), rand(5, 12), rand(1, 3))
    front.leaf(x, y - 1, 1 if x < 128 else -1, rand(3, 9), rand(2, 4))
for i in range(100):
    x, y = rand(256), rand(200, 224)
    if front.dots[y][x]:
        front.leaf(x, y, (1 if x < 128 else -1), rand(4, 9), rand(1, 4))

# 16x16 sprites, origin on tile numbers 0, 2, 4, ... in the OBJ table.
bug = [
    "       11  11   ",
    "        1 1     ",
    "  111   11 111  ",
    " 1aaa1 1111a991 ",
    " 1a9911322319a1 ",
    " 1ba981211129b1 ",
    "  1ba121919121  ",
    "  111125111521  ",
    " 1a9162111121   ",
    " 1b1655677651   ",
    "  11667887661   ",
    "   157898761    ",
    "   157888751    ",
    "    1556651     ",
    "     11111      ",
    "                ",
]
orb = [
    "                ",
    "       6        ",
    "   5   7    5   ",
    "       8        ",
    "      68a       ",
    "      689       ",
    "     6889a      ",
    " 5678889988765  ",
    "     78897      ",
    "      788       ",
    "      688       ",
    "       7        ",
    "   5   6    5   ",
    "       5        ",
    "                ",
    "                ",
]
digits = ("75557", "26227", "71747", "71717", "55711",
          "74717", "74757", "71111", "75757", "75717")
objects = Layer(128, 64)
for slot, sprite in enumerate((bug, bug, orb, orb)):
    for y, row in enumerate(sprite):
        assert len(row) == 16
        for x, ink in enumerate(row):
            if ink != " ":
                if slot == 1 and ((x <= 4 and y <= 7) or (x >= 12 and y <= 6)):
                    objects.put(slot * 16 + x, y + 1, int(ink, 16))
                elif slot != 3 or abs(x - 7) + abs(y - 7) < 5:
                    objects.put(slot * 16 + x, y, int(ink, 16))
for i, number in enumerate(digits):
    cx, cy = i % 8 * 16 + 2, 16 + i // 8 * 16 + 3
    for y, row in enumerate(number):
        for x in range(3):
            if int(row) & (4 >> x):
                for j in range(2):
                    for k in range(2):
                        objects.put(cx + 2*x+j+1, cy + 2*y+k+1, 1)
                        objects.put(cx + 2*x+j, cy + 2*y+k, 9)

back.encode("forest", 0, 1024)
front.encode("bank", 1, 512)
Path("sprites.chr").write_bytes(b"".join(objects.tile(x, y)
                                        for y in range(0, 64, 8) for x in range(0, 128, 8)))
Path("colors.pal").write_bytes(cgram(forest) + cgram(foreground) + bytes(192) +
                               cgram(insects) + cgram(glow))
