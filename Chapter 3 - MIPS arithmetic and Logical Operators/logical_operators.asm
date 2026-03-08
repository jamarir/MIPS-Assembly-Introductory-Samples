# File: logical_operators.asm
# Author: jamarir
# Purpose: Usage of logical operators AND, OR, NOT, XOR
.text 
main:
  # $t0 <- 0100 (1111 & 0100)
  li $t1, 15
  li $t2, 4
  and $t0, $t1, $t2
  
  # $t0 <- 1 1111 (1111 | 1 0000)
  li $t1, 15
  ori $t0, $t1, 16
  
  # $t0 <- 0xfffffff0 (!1111)
  addi $t1, $zero, 15
  not $t0, $t1
  
  # $t0 <- 0011 (1110 (+) 1101)
  li $t1, 14
  xor $t0, $t1, 13
  
  # $t0 <- 0
  xor $t0, $t7, $t7

  # exit()
  li $v0, 10
  syscall