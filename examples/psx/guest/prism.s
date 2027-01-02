# SPDX-License-Identifier: MIT
# PRISM - reset ROM for the PlayStation
# This program runs in uncached ROM. It drives SIO, the GPU and COP2 directly.
# All positions are calculated on the machine. No BIOS calls or saved frames.
.set noreorder
.set noat
.text
.globl _start
.macro gp0 word
    li $t0, \word
    sw $t0, 0($s0)
.endm
_start:
    li $s0, 0x1f801810
    sw $zero, 4($s0)
    li $t0, 0x03000000
    sw $t0, 4($s0)
    li $t0, 0x08000001
    sw $t0, 4($s0)
    gp0 0xe3000000
    gp0 0xe407bd3f      # draw within 320 x 496, including both pages
    li $s1, 0x1f801040   # SIO0
    li $t0, 0x40
    sh $t0, 10($s1)
    li $t0, 0x0d
    sh $t0, 8($s1)
    li $t0, 0x88
    sh $t0, 14($s1)
    li $s2, 0              # drawing page, y = 0 or 256
    li $s3, 3              # angle, sixty-four steps
    li $s4, 256            # focal length
    li $s5, 0              # previous input
    li $s6, 1              # signed spin per frame
    li $s7, 0              # paused
    li $t0, 0x40000000
    mtc0 $t0, $12
    nop
    nop
    li $t0, 4096
    ctc2 $t0, $2
    ctc2 $zero, $5
    ctc2 $zero, $6
    li $t0, 316
    ctc2 $t0, $7
    lui $t0, 160
    ctc2 $t0, $24
    lui $t0, 112
    ctc2 $t0, $25

.macro line col,x1,y1,x2,y2
    gp0 (0x40000000 | \col)
    gp0 ((\y1 << 16) | (\x1 & 0xffff))
    gp0 ((\y2 << 16) | (\x2 & 0xffff))
.endm
.macro star x,y
    gp0 0x68fff8d0
    gp0 ((\y << 16) | \x)
.endm
frame:
    # Fill uses absolute VRAM coordinates. Other commands use drawing offset.
    sll $t1, $s2, 11
    lui $t2, 0xe500
    or $t1, $t1, $t2
    sw $t1, 0($s0)
    gp0 0x02201610
    sll $t1, $s2, 16
    sw $t1, 0($s0)
    gp0 0x00f00140
    # A banded night sky, scattered stars and a wireframe ground plane.
    gp0 0x02562a21
    lui $t2, 128
    or $t2, $t1, $t2
    sw $t2, 0($s0)
    gp0 0x001c0140
    gp0 0x02341e18
    lui $t2, 88
    or $t2, $t1, $t2
    sw $t2, 0($s0)
    gp0 0x00280140
    gp0 0x02733735
    lui $t2, 144
    or $t2, $t1, $t2
    sw $t2, 0($s0)
    gp0 0x000c0140
    line 0xcf8574, 0,156,319,156
    .irp horizon,160,165,173,187,208,238
        line 0x603824, 0,\horizon,319,\horizon
    .endr
    .irp x,-10,-8,-6,-4,-2,0,2,4,6,8,10
        line 0x603824, (160+\x*12),157,(160+\x*56),239
    .endr
    star 9,60
    star 25,101
    star 37,34
    star 76,118
    star 98,11
    star 134,43
    star 199,25
    star 221,16
    star 238,103
    star 251,57
    star 270,64
    star 288,89
    star 307,17
    line 0xffe5ba, 69,45,75,45
    line 0xffe5ba, 72,42,72,48
    line 0xe5d7ff, 270,31,274,31
    line 0xe5d7ff, 272,29,272,33
    line 0xfd9b5c, 25,85,49,71
    line 0xffe5ba, 25,85,32,81
    line 0xfd9b5c, 247,133,286,111
    line 0xffe5ba, 247,133,258,127

    # Rotate about Y using the console's 12-bit fractional matrix.
    la $a1, rotations
    sll $t0, $s3, 2
    addu $a1, $a1, $t0
    lhu $t0, 0($a1)
    lhu $t1, 2($a1)
    ctc2 $t0, $0
    ctc2 $t0, $4
    ctc2 $t1, $1
    subu $t2, $zero, $t1
    sll $t2, $t2, 16
    ctc2 $t2, $3
    ctc2 $s4, $26

    la $a1, crystal
    la $a2, end_crystal
facet:
    # Feed three signed 3D points to the geometry engine.
    lwc2 $0, 0($a1)
    lwc2 $1, 4($a1)
    lwc2 $2, 8($a1)
    lwc2 $3, 12($a1)
    lwc2 $4, 16($a1)
    lwc2 $5, 20($a1)
    nop
    nop
    .word 0x4a280030         # RTPT, transform and project three points
    nop
    nop
    .word 0x4a140006         # NCLIP, signed area into MAC0
    nop
    nop
    mfc2 $t1, $24
    nop
    bgez $t1, next
    nop
    lw $t4, 24($a1)
    lw $t5, 28($a1)
    lw $t6, 32($a1)
    mfc2 $t1, $12
    mfc2 $t2, $13
    mfc2 $t3, $14
    sw $t4, 0($s0)
    sw $t1, 0($s0)
    sw $t5, 0($s0)
    sw $t2, 0($s0)
    sw $t6, 0($s0)
    sw $t3, 0($s0)
next:
    addiu $a1, $a1, 36
    bne $a1, $a2, facet
    nop

    # Wait until GPUSTAT bit 26 indicates an empty command queue.
    lui $t1, 0x0400
ready:
    lw $t0, 4($s0)
    nop
    and $t0, $t0, $t1
    beqz $t0, ready
    nop
    sll $t1, $s2, 10
    lui $t0, 0x0500
    or $t0, $t0, $t1
    sw $t0, 4($s0)           # display start
    xori $s2, $s2, 256

    # Read the five-byte digital pad response through the SIO.
    li $t1, 3
    sh $t1, 10($s1)
    jal exchange
    li $a0, 1
    jal exchange
    li $a0, 0x42
    jal exchange
    li $a0, 0
    jal exchange
    li $a0, 0
    move $t3, $v0
    jal exchange
    li $a0, 0
    sh $zero, 10($s1)
    sll $v0, $v0, 8
    or $t3, $t3, $v0
    xori $t3, $t3, 0xffff    # active high for the following tests
    xor $t4, $t3, $s5
    and $t4, $t3, $t4
    move $s5, $t3
    andi $t0, $t4, 0x4000   # Cross toggles automatic spin
    beqz $t0, direction
    nop
    xori $s7, $s7, 1
direction:
    andi $t0, $t3, 0x80
    beqz $t0, right
    nop
    li $s6, -3
right:
    andi $t0, $t3, 0x20
    beqz $t0, zoom
    nop
    li $s6, 3
zoom:
    andi $t0, $t3, 0x10
    beqz $t0, shrink
    slti $t1, $s4, 304
    beqz $t1, shrink
    nop
    addiu $s4, $s4, 16
shrink:
    andi $t0, $t3, 0x40
    beqz $t0, restore
    slti $t1, $s4, 161
    bnez $t1, restore
    nop
    addiu $s4, $s4, -16
restore:
    andi $t0, $t3, 0x08
    beqz $t0, spin
    nop
    li $s3, 2
    li $s4, 256
    li $s6, 1
    li $s7, 0
spin:
    bnez $s7, frame
    nop
    addu $s3, $s3, $s6
    b frame
    andi $s3, $s3, 63

exchange:
    sb $a0, 0($s1)
1:
    lw $v0, 4($s1)
    nop
    andi $v0, $v0, 2
    beqz $v0, 1b
    nop
    lbu $v0, 0($s1)
    jr $ra
    nop

.section .rodata
.align 2
rotations:
    # cos(2*pi*n/64), sin(2*pi*n/64), scaled by 4096.
    .half 4096, 0, 4076, 401, 4017, 799, 3920, 1189
    .half 3784, 1567, 3612, 1931, 3406, 2276, 3166, 2598
    .half 2896, 2896, 2598, 3166, 2276, 3406, 1931, 3612
    .half 1567, 3784, 1189, 3920, 799, 4017, 401, 4076
    .half 0, 4096, -401, 4076, -799, 4017, -1189, 3920
    .half -1567, 3784, -1931, 3612, -2276, 3406, -2598, 3166
    .half -2896, 2896, -3166, 2598, -3406, 2276, -3612, 1931
    .half -3784, 1567, -3920, 1189, -4017, 799, -4076, 401
    .half -4096, 0, -4076, -401, -4017, -799, -3920, -1189
    .half -3784, -1567, -3612, -1931, -3406, -2276, -3166, -2598
    .half -2896, -2896, -2598, -3166, -2276, -3406, -1931, -3612
    .half -1567, -3784, -1189, -3920, -799, -4017, -401, -4076
    .half 0, -4096, 401, -4076, 799, -4017, 1189, -3920
    .half 1567, -3784, 1931, -3612, 2276, -3406, 2598, -3166
    .half 2896, -2896, 3166, -2598, 3406, -2276, 3612, -1931
    .half 3784, -1567, 3920, -1189, 4017, -799, 4076, -401

# Each facet stores three (X,Y,Z,pad) vertices and three BGR colors.
.macro vertex x,y,z
    .half \x, \y, \z, 0
.endm
.macro face v0,v1,v2,c0,c1,c2
    \v0
    \v1
    \v2
    .word (0x30000000 | \c0), \c1, \c2
.endm
.macro tip
    vertex 0, -118, 0
.endm
.macro base
    vertex 0, 123, 0
.endm
.macro crown0
    vertex 0, -30, -80
.endm
.macro crown1
    vertex 69, -30, -40
.endm
.macro crown2
    vertex 69, -30, 40
.endm
.macro crown3
    vertex 0, -30, 80
.endm
.macro crown4
    vertex -69, -30, 40
.endm
.macro crown5
    vertex -69, -30, -40
.endm
.macro rim0
    vertex 0, 4, -96
.endm
.macro rim1
    vertex 83, 4, -48
.endm
.macro rim2
    vertex 83, 4, 48
.endm
.macro rim3
    vertex 0, 4, 96
.endm
.macro rim4
    vertex -83, 4, 48
.endm
.macro rim5
    vertex -83, 4, -48
.endm

crystal:
    face tip, crown0, crown1, 0xe7fcff, 0x7044ff, 0x5ba4ff
    face crown0, rim0, crown1, 0x68abff, 0x5c20cc, 0x7ddfff
    face rim0, rim1, crown1, 0x8a2bbf, 0x7167fe, 0x5c9eff
    face base, rim1, rim0, 0xb22658, 0x5e67ff, 0x7d25ac
    face tip, crown1, crown2, 0xcbe7ff, 0xfc4382, 0xe5fc6e
    face crown1, rim1, crown2, 0xe0387f, 0xff96ec, 0xfbe237
    face rim1, rim2, crown2, 0xff42bd, 0xe56150, 0xffe684
    face base, rim2, rim1, 0x6d2248, 0xec6547, 0xe72288
    face tip, crown2, crown3, 0xe9f7fc, 0xcada19, 0xffffb8
    face crown2, rim2, crown3, 0xd4d624, 0xfcff6f, 0xffffca
    face rim2, rim3, crown3, 0xffc329, 0xae9f00, 0xffec46
    face base, rim3, rim2, 0x922932, 0xba780e, 0xffec00
    face tip, crown3, crown4, 0xe7fcff, 0x7044ff, 0x5ba4ff
    face crown3, rim3, crown4, 0x68abff, 0x5c20cc, 0x7ddfff
    face rim3, rim4, crown4, 0x8a2bbf, 0x7167fe, 0x5c9eff
    face base, rim4, rim3, 0xb22658, 0x5e67ff, 0x7d25ac
    face tip, crown4, crown5, 0xcbe7ff, 0xfc4382, 0xe5fc6e
    face crown4, rim4, crown5, 0xe0387f, 0xff96ec, 0xfbe237
    face rim4, rim5, crown5, 0xff42bd, 0xe56150, 0xffe684
    face base, rim5, rim4, 0x6d2248, 0xec6547, 0xe72288
    face tip, crown5, crown0, 0xe9f7fc, 0xcada19, 0xffffb8
    face crown5, rim5, crown0, 0xd4d624, 0xfcff6f, 0xffffca
    face rim5, rim0, crown0, 0xffc329, 0xae9f00, 0xffec46
    face base, rim0, rim5, 0x922932, 0xba780e, 0xffec00
end_crystal:
