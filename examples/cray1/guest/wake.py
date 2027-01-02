# SPDX-License-Identifier: MIT
"""An exchange package and Cray parcels, four to a big-endian word."""


def parcel(op, i=0, j=0, k=0):
    return (op << 9) | (i << 6) | (j << 3) | k


words = [0] * 192
words[0] = (64 << 24) | 128     # first parcel at word 16, A0 points to the samples
words[2] = 0x003fffffc1000000   # instruction limit, monitor mode
words[3] = 0                    # VL = 0 denotes 64 lanes
words[5] = 0x003fffffc0000000   # data limit
code = [
    parcel(0o176, 1),           # V1 = ,A0,1
    parcel(0o155, 2, 1, 1),     # V2 = V1 + V1
    parcel(0o177, 0, 2),        # ,A0,1 = V2
]
code += [parcel(0o002)] * (448 - len(code))
for index, instr in enumerate(code):
    words[16 + index // 4] |= instr << (48 - 16 * (index % 4))
for lane in range(64):
    x = (lane * 3) % 32
    words[128 + lane] = 1 + x * (32 - x)
