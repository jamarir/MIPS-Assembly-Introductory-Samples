# File:    data_segment.asm
# Author:  jamarir
# Purpose: Show how the data segment is structured
.data
a: .byte 0x41
   .space 5
b: .word 0x42424242
c: .byte 0x41
   .space 5
d: .half 0x4242