# SPDX-License-Identifier: MIT
"""PDP-1 point plotter. Addresses and opcodes are octal."""
import math

core = [0] * 1024
core[:14] = [
    0o230020,  # LIO I X       load horizontal coordinate through pointer
    0o210021,  # LAC I Y       vertical coordinate
    0o720007,  # DPY           fire the electron gun
    0o762200,  # CLA LAT       read the 18 test switches
    0o400020,  # ADD X
    0o020022,  # AND MASK
    0o040023,  # IOR BASE
    0o240020,  # DAC X
    0o200021,  # LAC Y
    0o400024,  # ADD TWO
    0o020022,  # AND MASK
    0o040023,  # IOR BASE
    0o240021,  # DAC Y
    0o600000,  # JMP 0
]
core[0o20:0o25] = [0o1000, 0o1200, 0o777, 0o1000, 2]
for i in range(512):
    n = round(450 * 256 * math.sin(math.tau * i / 512))
    core[512 + i] = 0o777777 + n if n < 0 else n  # one's complement
