ENTRY(_start)

SECTIONS {
  . = 0x80000000;
  .text.start : {
    KEEP(*(entry))
  }

  . = 0x80000020;
  .text.main : {
    KEEP(*(.text.startup.main))
    KEEP(*(.text.main))
  }

  .text : {
    *(.text*)
  }
  .rodata : {
    *(.rodata*)
  }
  .data : {
    *(.data*)
  }
  .bss : {
    *(.bss*)
    *(.sbss*)
    *(COMMON)
  }

  /DISCARD/ : {
    *(.comment)
    *(.riscv.attributes)
  }
}
