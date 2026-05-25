.section .text.start
.global _start

_start:
# this instruction is only to set the sp register to the top of the stack.
la sp, __stack_top

# code to zero out the BSS section.

la t0, __bss_start
la t1, __bss_end

1: bgeu t0, t1, 2f
sw zero, 0(t0)
addi t0, t0, 4

j 1b

2:
call main

halt: 
wfi
j halt
