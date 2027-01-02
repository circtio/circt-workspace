# SPDX-License-Identifier: MIT
"""PDP-11 native octal words. R1 is the current row, R4 counts rows."""
code = []


def emit(*words):
    code.extend(words)


def putc():
    emit(0o105737, 0o177564)  # TSTB @#XCSR
    emit(0o100375)           # BPL .-4
    emit(0o110037, 0o177566)  # MOVB R0,@#XBUF


emit(0o012701, 0x80, 0o012704, 16)   # MOV #128,R1 / MOV #16,R4
row = len(code)
emit(0o010102, 0o012703, 16)         # MOV R1,R2 / MOV #16,R3
column = len(code)
emit(0o006302, 0o012700, ord("."))   # ASL R2 / MOV #'.',R0
emit(0o103002, 0o012700, ord("#"))   # BCC +2 / MOV #'#',R0
putc()
emit(0o077300 + len(code) + 1 - column)  # SOB R3,column
for ch in "\r\n":
    emit(0o012700, ord(ch))
    putc()
emit(0o010105, 0o000241, 0o006005)   # MOV R1,R5 / CLC / ROR R5
emit(0o006301, 0o074501)             # ASL R1 / XOR R5,R1
emit(0o077400 + len(code) + 1 - row)  # SOB R4,row
emit(0)                               # HALT
