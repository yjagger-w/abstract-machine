.section entry, "ax"
.globl _start
.type _start, @function

_start:
  lui x2, 0x88000
  lui x5, 0x80000
  addi x5, x5, 32
  jalr x1, 0(x5)

.globl halt
.type halt, @function
halt:
  ebreak

.size _start, . - _start
.size halt, . - halt
