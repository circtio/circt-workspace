# SPDX-License-Identifier: MIT
"""Produce one 4001 ROM. Each test term travels to RAM and back."""
program = bytearray([0x20, 0x00, 0x22, 0x01])  # FIM P0,0   FIM P1,1
for digit in range(16):
    program.extend([
        0x21,   # SRC P0       address one character of 4002 RAM
        0xf1,   # CLC
        0xa2,   # LD R2        previous term
        0x83,   # ADD R3       next term modulo 16, carry in CY
        0xe0,   # WRM          write selected character
        0xd0,   # LDM 0        clear the accumulator before readback
        0xe9,   # RDM
        0xe1,   # WMP          show the readback on the RAM port
        0xb3,   # XCH R3
        0xb2,   # XCH R2
        0x61,   # INC R1
    ])
program.extend([0x40, len(program)])  # JUN to self
program.extend(bytes(256 - len(program)))
