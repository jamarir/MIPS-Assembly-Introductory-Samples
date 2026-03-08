# File:    heapalloc_array.asm
# Author:  jamarir
# Purpose: Show how to allocate space in the heap to store an array with word-alignment boundaries, and 10 items
.data
# Allocating word-aligned items
.align 2
# Of an array with 10 elements (40 = 10 * word)
myArray: .space 40
.text
.globl main
main:
  # Set myArray[0] (base)
  li $t1, 12
  sw $t1, myArray
  
  # Set myArray[3] (offset)
  li $t1, 4        # Size of an element * offset
  mul $t0, $t1, 3  
  la $t2, myArray  # Getting the offset's base
  add $t2, $t2, $t0
  li $t1, 1337
  sw $t1, 0($t2)
  
  # Get myArray[3] (offset)
  li $t1, 4        # Size of an element * offset
  mul $t0, $t1, 3
  la $t2, myArray  # Getting the offset's base
  add $t2, $t2, $t0
  lw $a0, 0($t2)
  jal PrintInt
  
  jal Exit

.include "utils.asm"