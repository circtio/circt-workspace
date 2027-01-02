/* SPDX-License-Identifier: MIT */
OUTPUT_ARCH(mips)
ENTRY(_start)
SECTIONS {
  . = 0xbfc00000;
  .text : { *(.text*) *(.rodata*) }
  /DISCARD/ : { *(.reginfo) *(.MIPS.abiflags) *(.pdr) *(.gnu.attributes) }
}
ASSERT(SIZEOF(.text) <= 0x80000, "Boot program exceeds 512 KiB")
