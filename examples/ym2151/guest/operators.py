# SPDX-License-Identifier: MIT
"""OPM channel zero, two parallel modulator / carrier pairs."""
commands = [
    (0x08, 0),      # key off
    (0x20, 0xc4),   # both outputs, no feedback, algorithm 4
    (0x28, 0x4c),   # single pitch for the entire measurement
    (0x30, 0x00),   # no detune
    (0x38, 0x00),   # no modulation from the LFO
]
for slot, ratio, attenuation in [(0, 2, 28), (8, 3, 38), (16, 1, 14), (24, 1, 20)]:
    commands += [
        (0x40 + slot, ratio),
        (0x60 + slot, attenuation),
        (0x80 + slot, 0x1c),   # attack
        (0xa0 + slot, 0x10),   # first decay
        (0xc0 + slot, 0x04),   # second decay
        (0xe0 + slot, 0x2c),   # sustain / release
    ]
commands += [(0x08, 0x78), (0x08, 0x00)]
