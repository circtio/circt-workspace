  # Draw a 256 x 128 Sierpinski triangle in DRAM from a single live cell.
  # Rule 90 evolves a row as F(x) = (x << 1) XOR (x >> 1). The middle
  # terms cancel in F(F(x)), so both cores can compute every other row
  # independently with shifts by two. The wave reaches the left edge
  # on row 127. No part of this frame runs past an edge.
  #
  # Core 0 writes even rows, core 1 writes odd rows. Each row holds four
  # big-endian words, bit 63 of the first word being the leftmost cell.
  # Each core publishes four words in its DUAL_CORE_SLOTS entry:
  #   +0 ASR26, +8 complete rows, +16 cumulative XOR, +24 verified rows.
  .equ FRAMEBUFFER, 0x2000
  .equ ROWS_PER_CORE, 64
  .equ ROW_BYTES, 32

  .section .text
  .global _start
_start:
  # Only thread 0 of core 0 or 1 is active. ASR26[13:8] must be 0 or 4.
  rd %asr26, %g1
  andcc %g1, 1, %g0
  be failure
  srlx %g1, 8, %g2
  and %g2, 0x3f, %g2
  andncc %g2, 4, %g0
  bne failure
  sllx %g2, 3, %g3

  # The slot offset (0 or 32) is also the first row offset.
  sethi %hi(DUAL_CORE_SLOTS), %g6
  or %g6, %lo(DUAL_CORE_SLOTS), %g6
  add %g6, %g3, %g6
  stx %g1, [%g6]
  sethi %hi(FRAMEBUFFER), %g7
  add %g7, %g3, %g7

  # %g4 is the XOR accumulator, %g3 the number of rows committed.
  # %l0..%l3 form the current row. Seed x=127 on row 0, x=126,128
  # on row 1. The delay-slot instruction sets the common seed.
  clr %g4
  clr %g3
  clr %l0
  clr %l1
  clr %l2
  clr %l3
  cmp %g2, 0
  be start
  mov 1, %l1
  sllx %l1, 63, %l2
  mov 2, %l1

start:
  # Store the whole row before exposing progress to observers.
  stx %l0, [%g7 + 0]
  stx %l1, [%g7 + 8]
  stx %l2, [%g7 + 16]
  stx %l3, [%g7 + 24]
  xor %g4, %l0, %g4
  xor %g4, %l1, %g4
  xor %g4, %l2, %g4
  xor %g4, %l3, %g4
  add %g3, 1, %g3
  stx %g4, [%g6 + 16]
  stx %g3, [%g6 + 8]

  # Compute the next row in %l4..%l7. Each word gets its own shifted
  # bits and the adjacent two bits from each neighboring word.
  sllx %l0, 2, %l4
  srlx %l0, 2, %g1
  xor %l4, %g1, %l4
  srlx %l1, 62, %g1
  xor %l4, %g1, %l4
  sllx %l1, 2, %l5
  srlx %l1, 2, %g1
  xor %l5, %g1, %l5
  sllx %l0, 62, %g1
  xor %l5, %g1, %l5
  srlx %l2, 62, %g1
  xor %l5, %g1, %l5
  sllx %l2, 2, %l6
  srlx %l2, 2, %g1
  xor %l6, %g1, %l6
  sllx %l1, 62, %g1
  xor %l6, %g1, %l6
  srlx %l3, 62, %g1
  xor %l6, %g1, %l6
  sllx %l3, 2, %l7
  srlx %l3, 2, %g1
  xor %l7, %g1, %l7
  sllx %l2, 62, %g1
  xor %l7, %g1, %l7

  mov %l4, %l0
  mov %l5, %l1
  mov %l6, %l2
  mov %l7, %l3
  cmp %g3, ROWS_PER_CORE
  bne start
  add %g7, 2 * ROW_BYTES, %g7

  # Verify our independent checksum. Branches use 32-bit ICC, so fold
  # both halves of the 64-bit difference before testing for zero.
  sethi %hi(checksums), %g5
  or %g5, %lo(checksums), %g5
  sllx %g2, 1, %g7
  ldx [%g5 + %g7], %g1
  xor %g4, %g1, %g1
  srlx %g1, 32, %g5
  orcc %g1, %g5, %g0
  bne failure
  nop
  stx %g3, [%g6 + 24]
  cmp %g2, 0
  bne finished
  xor %g6, 32, %g7

  # Only core 0 publishes the total, after both checks have passed.
wait_for_peer:
  ldx [%g7 + 24], %g5
  cmp %g5, 0
  be wait_for_peer
  nop
  add %g3, %g5, %g5
  sethi %hi(MAILBOX_STATUS), %g6
  stx %g5, [%g6 + 8]
  cmp %g5, 2 * ROWS_PER_CORE
  bne failure
  nop
  mov 1, %g1
  ba publish
  nop
failure:
  mov -1, %g1
publish:
  sethi %hi(MAILBOX_STATUS), %g6
  stx %g1, [%g6]
finished:
  ba,a finished
  nop

  .section .data
  .align 8
checksums:
  # XOR of all four words of each even row, then of each odd row.
  .xword 0x1451451451451451, 0xa28a28a28a28a28a
