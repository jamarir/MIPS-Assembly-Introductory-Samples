# File:    memory_indirect_access.asm
# Author:  jamarir
# Purpose: Show how the lb/lh/lw/ld & sb/sh/sw/sd memory instructions works, using pointers
.data
myWord1: .word 0x11223344
myWord2: .word 0x55667788
.word constants # Pointer
constants: 
  .word 7
  .word 8
  .word 9
.text
  # Register direct access
  li $t1, 5
  add, $t0, $zero, $t1
  
  # Register indirect access
    li $t1, 0x10010000 # .data
  lw $t0, 0($t1)     # $t0 <- Memory[$t1] == 0x11223344
  
  # Register offset access
  li $t1, 0x10010000 # .data
  lw $t0, 4($t1)   # $t0 <- Memory[$t1 + 4] == 0x55667788
  
  # Memory indirect access
  la $t3, constants
  lw $t0, 0($t3)     # $t0 <- Memory[constants] == 7
  lw $t1, 4($t3)     # $t0 <- Memory[constants + 4] == 8
  lw $t2, 8($t3)     # $t0 <- Memory[constants + 8] == 9