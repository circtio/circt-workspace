; Orbit Harvest, an original 4 KiB NTSC cartridge. MIT license.
; Catch sparks before they fall below the skimmer. One lit pip per catch.
.setcpu "6502"
VSYNC = $00
VBLANK = $01
WSYNC = $02
COLUP0 = $06
COLUP1 = $07
COLUPF = $08
COLUBK = $09
CTRLPF = $0A
PF0 = $0D
PF1 = $0E
PF2 = $0F
RESP0 = $10
RESP1 = $11
GRP0 = $1B
GRP1 = $1C
HMP0 = $20
HMP1 = $21
HMOVE = $2A
HMCLR = $2B
CXCLR = $2C
CXPPMM = $07
INPT4 = $0C
SWCHA = $0280
score = $80
player = $81
fall = $82
drift = $83
dx = $84
lamp = $85
star_row = $86
.segment "CODE"
reset:
    sei
    cld
    ldx #$ff
    txs
    lda #0
clean:
    sta $00,x
    dex
    bne clean
    lda #1
    sta CTRLPF
    sta dx
    lda #$0e
    sta COLUP0
    lda #$1e
    sta COLUP1
    lda #64
    sta fall
    lda #78
    sta player
    sta drift
    sta WSYNC
    .repeat 23
      nop
    .endrepeat
    sta RESP0
    sta RESP1

frame:
    lda #2
    sta VBLANK
    sta VSYNC
    sta WSYNC
    sta WSYNC
    sta WSYNC
    lda #0
    sta VSYNC
    sta HMCLR
    bit CXPPMM
    bpl missed
    inc score
    sec
    rol lamp
    bcc caught
    lda #1
    sta lamp
caught:
    lda #184
    sta fall
missed:
    sta CXCLR
    sta WSYNC
    lda SWCHA
    and #$40
    bne east
    lda player
    cmp #22
    bcc still
    dec player
    dec player
    lda #$20
    bne steer
east:
    bit SWCHA
    bmi still
    lda player
    cmp #134
    bcs still
    inc player
    inc player
    lda #$e0
steer:
    sta HMP0
still:
    sta WSYNC
    inc fall
    inc fall
    bit INPT4
    bmi normal
    inc fall
    inc fall
normal:
    lda fall
    cmp #182
    bcc moving
    lda #16
    sta fall
moving:
    sta WSYNC
    lda drift
    cmp #134
    bcc west
    lda #$ff
    sta dx
west:
    lda drift
    cmp #24
    bcs go
    lda #1
    sta dx
go:
    lda drift
    clc
    adc dx
    sta drift
    lda #$10
    bit dx
    bmi apply
    lda #$f0
apply:
    sta HMP1
    sta WSYNC
    sta HMOVE
    ldx #30
blank:
    sta WSYNC
    dex
    bne blank
    sta WSYNC
    lda #0
    sta VBLANK
    sta PF0
    sta PF1
    sta PF2

    ; Cache one sprite row before WSYNC. PF1 is ready in Y, which
    ; leaves room to change all three playfield bytes before the beam.
landscape:
    txa
    sec
    sbc fall
    tay
    lda Star,y
    sta star_row
    ldy Middle,x
    cpx #6
    bcs paint
    ldy lamp
paint:
    lda Ink,x
    sta WSYNC
    sta COLUPF
    lda Sky,x
    sta COLUBK
    lda West,x
    sta PF0
    sty PF1
    lda star_row
    sta GRP1
    lda East,x
    sta PF2
    inx
    cpx #150
    bne landscape
    ; Below the lake we can leave the ink unchanged while drawing the
    ; second sprite. All playfield bytes are zero on rows 149 to 182.
    lda #$b6
    sta COLUPF
    txa
    sec
    sbc fall
    tay
water:
    lda Sky,x
    sta WSYNC
    sta COLUBK
    lda Ship,x
    sta GRP0
    lda Star,y
    sta GRP1
    lda West,x
    sta PF0
    lda Middle,x
    sta PF1
    lda East,x
    sta PF2
    iny
    inx
    cpx #192
    bne water
    sta WSYNC
    lda #2
    sta VBLANK
    ldx #29
overscan:
    sta WSYNC
    dex
    bne overscan
    jmp frame

.segment "DATA"
; The mirrored playfield uses reversed bit order in PF1.
.align 256
Sky:
    .byte $70,$70,$70,$70,$70,$70,$70,$70,$70,$70,$82,$82,$82,$82,$82,$82
    .byte $82,$82,$92,$92,$92,$92,$92,$92,$92,$92,$92,$94,$94,$94,$94,$94
    .byte $94,$94,$94,$94,$74,$74,$74,$74,$74,$74,$74,$74,$74,$64,$64,$64
    .byte $64,$64,$64,$64,$64,$64,$56,$56,$56,$56,$56,$56,$56,$56,$56,$46
    .byte $46,$46,$46,$46,$46,$46,$46,$46,$38,$38,$38,$38,$38,$38,$38,$38
    .byte $38,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2C,$2C,$2C,$2C,$2C,$2C
    .byte $2C,$2C,$2C,$38,$38,$38,$38,$38,$38,$38,$38,$38,$38,$38,$38,$38
    .byte $38,$38,$38,$38,$38,$38,$38,$38,$38,$38,$38,$38,$38,$38,$38,$A8
    .byte $A8,$A8,$A8,$A8,$A8,$A8,$96,$96,$96,$96,$96,$96,$96,$94,$94,$94
    .byte $94,$94,$94,$94,$92,$92,$92,$92,$92,$92,$92,$82,$82,$82,$82,$82
    .byte $82,$82,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80
    .byte $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80
.align 256
Ink:
    .byte $1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$AA,$AA,$1E,$AA,$AA,$AA
    .byte $1E,$AA,$AA,$AA,$1E,$AA,$AA,$AA,$1E,$AA,$AA,$AA,$1E,$AA,$AA,$AA
    .byte $1E,$AA,$AA,$AA,$1E,$AA,$AA,$AA,$1E,$AA,$AA,$AA,$1E,$AA,$AA,$AA
    .byte $1E,$AA,$AA,$AA,$1E,$AA,$AA,$AA,$1E,$AA,$AA,$AA,$1E,$AA,$AA,$AA
    .byte $1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E
    .byte $1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E
    .byte $1E,$1E,$1E,$62,$62,$62,$62,$62,$62,$62,$62,$62,$62,$62,$62,$62
    .byte $62,$62,$62,$62,$62,$62,$62,$62,$62,$62,$62,$62,$62,$62,$62,$2E
    .byte $2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E
    .byte $2E,$2E,$2E,$2E,$2E,$2E,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6
    .byte $B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6
    .byte $B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6,$B6
.align 256
West:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$F0,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$20,$00,$00,$00,$00,$00,$00,$00,$00,$80
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$80,$80,$80,$80,$C0,$C0,$D0,$D0,$F0,$F0,$F0,$F0,$F0
    .byte $F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$F0,$00,$00,$00,$30,$30,$30,$30,$30
.align 256
Middle:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$FF,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$00,$80,$00,$00,$00,$00,$00,$00,$00,$00,$20,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$80,$80,$A0,$A0,$A0,$F1
    .byte $F1,$F9,$FB,$FB,$FB,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$FF,$00,$00,$00,$CC,$CC,$CC,$CC,$CC
.align 256
East:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$FF,$00,$00,$00,$00,$00,$40,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$20,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$80,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$04
    .byte $00,$00,$00,$00,$80,$C0,$C0,$C0,$E0,$E0,$E0,$E0,$F0,$F0,$F0,$F0
    .byte $F0,$F0,$F0,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$00,$F8
    .byte $F8,$F8,$00,$00,$F8,$F8,$F8,$00,$00,$F8,$F8,$F8,$00,$00,$00,$00
    .byte $01,$01,$01,$01,$01,$03,$13,$13,$1B,$1B,$3F,$3F,$3F,$3F,$FF,$00
    .byte $1E,$00,$00,$30,$78,$00,$00,$00,$3C,$00,$00,$00,$1E,$30,$00,$00
    .byte $78,$00,$30,$00,$3C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$FF,$00,$00,$00,$33,$33,$33,$33,$33
.align 256
Ship:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$18,$18,$3C
    .byte $3C,$7E,$7E,$BD,$FF,$FF,$66,$66,$24,$24,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
.align 256
Star:
    .byte $18,$18,$3C,$7E,$FF,$7E,$3C,$18,$18,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00

.segment "VECTORS"
    .word reset, reset, reset
