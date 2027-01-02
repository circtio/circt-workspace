; SPDX-License-Identifier: MIT
.setcpu "65816"
.smart
.segment "CODE"
reset:
    sei
    clc
    xce
    rep #$38
    ldx #$1fff
    txs
    sep #$20
    lda #$80
    sta $2100
    stz $4200
    stz $420b
    stz $420c
    stz $2105
    stz $212c
    stz $212d
    ; Window enables may power up set. Disable main/subscreen masks
    ; before turning on either background or the sprites.
    stz $212e
    stz $212f

    stz $2106           ; no mosaic
    stz $2130
    stz $2131
    stz $2133
    lda #$80            ; advance VRAM address on high byte
    sta $2115

.macro transfer source, count, port, mode
    lda #mode
    sta $4300
    lda #port
    sta $4301
    ldx #.loword(source)
    stx $4302
    lda #.bankbyte(source)
    sta $4304
    ldx #count
    stx $4305
    lda #1
    sta $420b
.endmacro

.macro video source, count, destination
    ldx #destination
    stx $2116
    transfer source, count, $18, $01
.endmacro

    video forest, forest_end-forest, $0000
    video bank, bank_end-bank, $4000
    video sprites, sprites_end-sprites, $6000
    video forest_map, 2048, $7000
    video bank_map, 2048, $7400
    stz $2121
    transfer palette, palette_end-palette, $22, 0
    stz $2102
    stz $2103
    transfer hidden, 544, $04, 0

    lda #$63            ; two sizes of OBJ, 16/32 pixels, base $6000
    sta $2101
    lda #1
    sta $2105           ; mode 1, two 4 bpp background planes
    lda #$74
    sta $2107           ; BG1, near bank
    lda #$70
    sta $2108           ; BG2, forest
    lda #4
    sta $210b
    stz $210d
    stz $210d
    stz $210f
    stz $210f
    lda #$ff
    sta $210e
    sta $210e
    sta $2110
    sta $2110
    lda #$13            ; OBJ + BG1 + BG2
    sta $212c
    lda #1
    sta $4200           ; automatic controller latch

; Direct-page variables are visible in the host memory view.
fly_x  = $00
fly_y  = $01
score  = $02
phase  = $03
index  = $04
speed  = $05
pad    = $06
star_x = $07
star_y = $08
ones   = $09
tens   = $0a
new_game:
    lda #60
    sta fly_x
    lda #104
    sta fly_y
    stz score
    stz phase
    stz index
    stz ones
    stz tens
    jsr place

frame:
    bit $4212
    bmi frame           ; leave the previous VBlank
wait_vblank:
    bit $4212
    bpl wait_vblank
    ldx #320
delay:
    dex
    bne delay
wait_pad:
    lda $4212
    and #1
    bne wait_pad
    lda $4219
    sta pad
    and #$10
    bne new_game
    lda #6
    bit pad             ; B held doubles the step
    bpl move
    asl a
move:
    sta speed
    lda pad
    and #2
    beq east
    lda fly_x
    sec
    sbc speed
    bcs :+
    lda #0
:   sta fly_x
east:
    lda pad
    and #1
    beq north
    lda fly_x
    clc
    adc speed
    cmp #240
    bcc :+
    lda #240
:   sta fly_x
north:
    lda pad
    and #8
    beq south
    lda fly_y
    sec
    sbc speed
    bcs :+
    lda #0
:   sta fly_y
south:
    lda pad
    and #4
    beq collect
    lda fly_y
    clc
    adc speed
    cmp #207
    bcc :+
    lda #207
:   sta fly_y

collect:
    ; Unsigned window test for -10 <= delta <= 10.
    lda fly_x
    sec
    sbc star_x
    clc
    adc #10
    cmp #21
    bcs paint
    lda fly_y
    sec
    sbc star_y
    clc
    adc #10
    cmp #21
    bcs paint
    inc score
    inc ones
    lda ones
    cmp #10
    bne :+
    stz ones
    inc tens
    lda tens
    cmp #10
    bne :+
    stz tens
    stz score
:   lda index
    inc a
    and #7
    sta index
    jsr place

paint:
    stz $2102
    stz $2103
    lda fly_x
    sta $2104
    lda fly_y
    sta $2104
    lda phase
    and #2
    sta $2104
    lda #$30
    sta $2104
    lda star_x
    sta $2104
    lda star_y
    sta $2104
    lda phase
    and #2
    ora #4
    sta $2104
    lda #$32
    sta $2104

    lda #5
    sta $2104
    lda #6
    sta $2104
    lda #4
    sta $2104
    lda #$32
    sta $2104
    lda tens
    tay
    lda #21
    jsr digit
    lda ones
    tay
    lda #30
    jsr digit
    inc phase
    lda #$0f            ; enable the screen
    sta $2100
    jmp frame

digit:
    sta $2104
    lda #6
    sta $2104
    tya
    asl a
    clc
    adc #32
    cmp #48
    bcc :+
    clc
    adc #16
:   sta $2104
    lda #$30
    sta $2104
    rts

place:
    lda index
    rep #$20
    and #$00ff
    tax
    sep #$20
    lda targets_x,x
    sta star_x
    lda targets_y,x
    sta star_y
    rts
targets_x:
    .byte 92, 164, 197, 114, 38, 138, 210, 69
targets_y:
    .byte 104, 56, 97, 159, 123, 81, 52, 64

irq:
    rti

.segment "INFO"
    .byte "FIREFLY GROVE        "  ; 21 characters
    .byte $20, $00, $06, $00, $01, $33, $00
    .word $ffff, $0000
.segment "VECTORS"
    .word irq, irq, irq, irq, irq, irq, irq, irq
    .word irq, irq, irq, irq, irq, irq, reset, irq

.segment "DATA"
bank:       .incbin "bank.chr"
bank_end:
bank_map:   .incbin "bank.map"
forest_map: .incbin "forest.map"
sprites:    .incbin "sprites.chr"
sprites_end:
palette:    .incbin "colors.pal"
palette_end:
hidden:
    .repeat 128
        .byte 0, 224, 0, 0
    .endrepeat
    .res 32, 0
.segment "TILES"
forest:     .incbin "forest.chr"
forest_end:
