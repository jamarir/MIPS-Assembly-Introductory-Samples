# File: shift_operators.asm
# Author: jamarir
# Purpose: Usage of Shift operators
.text 
main:
  # $t0 <- 0100 (0001 << 2)
  li $t1, 4
  sll $t0, $t1, 2
  
  # $t0 <- 0001 (0100 >> 2)
  li $t1, 4
  addi $t2, $zero, 2
  srav $t0, $t1, $t2
  
  # $t0 <- 0x80000001 (0011 > 1)
  li $t1, 3
  ror $t0, $t1, 1
  
  # $t0 <- 0001 (0x80000000 < 1)
  li $t1, 0x80000000
  rol $t0, $t1, 1
    
  # exit()
  li $v0, 10
  syscall