OUTPUT_ARCH(m68k)
ENTRY(_start)
SECTIONS {
  . = 0xf80000;
  .text : { *(.text*) }
}
