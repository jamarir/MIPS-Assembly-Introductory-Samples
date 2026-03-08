# File:    memory_direct_access.asm
# Author:  jamarir
# Purpose: Show how the lb/lh/lw/ld & sb/sh/sw/sd memory instructions work
.data
myWord1: .word 0x11223344
myWord2: .word 0x55667788
.text
  la $t1, myWord1
  lh $t0, 0x2($t1) # $t0 <- Memory[$t1 + 2] == 0x1122
  sw $t0, myWord2  # Memory[myWord2] <- 0x00007788