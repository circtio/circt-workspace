# SPDX-License-Identifier: MIT
"""Light ribbon, an 8080 program for the front-panel switches and 88-2SIO."""
program = bytearray()
labels = {}
fixups = []


def emit(*args):
    program.extend(args)


def at(label):
    labels[label] = len(program)


def address(op, label):
    emit(op)
    fixups.append((len(program), label))
    emit(0, 0)


emit(0x31, 0, 0x80)          # LXI SP,8000H
address(0x21, "banner")       # LXI H,banner
at("send")
emit(0x7e, 0xb7)             # MOV A,M / ORA A
address(0xca, "begin")        # JZ begin
address(0xcd, "put")
emit(0x23)                   # INX H
address(0xc3, "send")

at("begin")
emit(0x0e, 1)                # MVI C,1
at("sweep")
emit(0xdb, 0xff, 0xa9)       # IN FFH / XRA C (toggle one of the switches)
emit(0xd3, 0xff)             # OUT FFH (watch the bus)
emit(0x32, 0, 1)             # STA 0100H
emit(0x57, 0x06, 8)          # MOV D,A / MVI B,8
at("bit")
emit(0x7a, 0x07, 0x57)       # MOV A,D / RLC / MOV D,A
emit(0x3e, ord("."))         # MVI A,'.'
address(0xd2, "write")        # JNC write
emit(0x3e, ord("*"))
at("write")
address(0xcd, "put")
emit(0x05)                   # DCR B
address(0xc2, "bit")
for char in b"\r\n":
    emit(0x3e, char)
    address(0xcd, "put")
emit(0x79, 0x07, 0x4f)       # MOV A,C / RLC / MOV C,A
address(0xc3, "sweep")

at("put")
emit(0x5f)                   # MOV E,A
at("wait")
emit(0xdb, 0x10, 0xe6, 2)    # IN 10H / ANI 2 (transmitter empty)
address(0xca, "wait")
emit(0x7b, 0xd3, 0x11, 0xc9) # MOV A,E / OUT 11H / RET
at("banner")
program.extend(b"ALTAIR 8800\r\nA15...A8\r\n--------\r\n\0")
for pos, name in fixups:
    program[pos:pos + 2] = labels[name].to_bytes(2, "little")
