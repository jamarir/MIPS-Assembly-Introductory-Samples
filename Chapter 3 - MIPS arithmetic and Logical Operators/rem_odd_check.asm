# File: rem_odd_check.asm
# Author: jamarir
# Purpose: Usage of rem pseudo operator to check if a user's input number is odd or even.
.data
prompt1: .asciiz "Input: "
prompt2: .asciiz "\nOdd (1) or Even (0): "
.text 
main:
  # InputDialogInt(prompt1)
  li $v0, 51
  la $a0, prompt1
  syscall
  move $s0, $a0
  
  # Dividing input by 2, and storing the remainder into $s1 (using either rem, of div+mfhi)
  addiu, $t0, $zero, 2
  rem $s1, $s0, $t0
  #div $s0, $t0
  #mfhi $s1

  
  # Printing the remainder of division by 2 (0:even, 1:odd)
  # MessageDialogInt(prompt2, $s1)
  li $v0, 56
  la $a0, prompt2
  move $a1, $s1
  syscall
  
  # exit()
  li $v0, 10
  syscall