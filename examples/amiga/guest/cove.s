| Copper Cove. Original bare-metal 68000 boot program, MIT license.
.text
.long 0x7fffc
.long _start
.globl _start
_start:
    move.w #0x2700,sr
    move.b #2,0xbfe001             | turn off ROM overlay
    lea 0xdff000,a6
    move.w #0x7fff,0x96(a6)
    move.w #0x7fff,0x9a(a6)
    move.w #0x0013,0x180(a6)
    lea bitmap,a0
    lea 0x10000,a1
    move.w #5119,d0
    bsr copy
    lea palette,a0
    lea 0x4000,a1
    move.w #(endpal-palette)/4-1,d0
    bsr copy
    lea hull,a0
    lea 0x6000,a1
    moveq #34,d0
    bsr copy
    lea bow,a0
    lea 0x6100,a1
    moveq #34,d0
    bsr copy
    move.w #0x2c81,0x8e(a6)        | 320 x 256 PAL display
    move.w #0x2cc1,0x90(a6)
    move.w #0x0038,0x92(a6)
    move.w #0x00d0,0x94(a6)
    move.w #0x2200,0x100(a6)       | two low-resolution bitplanes
    clr.w 0x102(a6)
    move.w #0x0024,0x104(a6)
    clr.w 0x108(a6)
    clr.w 0x10a(a6)
    move.w #0x0113,0x1a2(a6)
    move.w #0x0feb,0x1a4(a6)
    move.w #0x0f54,0x1a6(a6)
    move.l #0x4000,0x80(a6)
    clr.w 0x88(a6)
    move.w #0x83a0,0x96(a6)        | enable master, raster, copper, sprites
    move.w #128,d5
    moveq #0,d6
frame:
    cmpi.b #2,6(a6)                | wait for vertical blank
    bne.s frame
    btst #0,5(a6)
    bne.s frame
    move.w 0xc(a6),d0              | JOY1DAT
    btst #9,d0
    beq.s right
    cmpi.w #70,d5
    bls.s right
    subq.w #2,d5
right:
    btst #1,d0
    beq.s position
    cmpi.w #204,d5
    bhs.s position
    addq.w #2,d5
position:
    move.b d5,0x6001
    move.w d5,d1
    addq.w #8,d1
    move.b d1,0x6101
    addq.b #1,d6
    move.w d6,d1
    andi.w #15,d1
    lea swell,a0
    move.b (a0,d1.w),d2
    move.b d2,0x6000
    move.b d2,0x6100
    addi.b #33,d2
    move.b d2,0x6002
    move.b d2,0x6102
wait:
    cmpi.b #2,6(a6)
    beq.s wait
    bra frame
copy:
    move.l (a0)+,(a1)+
    dbra d0,copy
    rts
swell:
    .byte 191,192,192,193,193,193,192,192,191,190,190,189,189,189,190,190
.balign 4
bitmap:
    .incbin "scene.bin"
palette:
    .incbin "copper.bin"
.balign 4
endpal:
hull:
    .incbin "boat0.bin"
bow:
    .incbin "boat1.bin"
.org 0x7ffff
.byte 0
