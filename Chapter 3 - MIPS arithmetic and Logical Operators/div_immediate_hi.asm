# File: div_immediate_hi.asm
# Author: jamarir
# Purpose: Divide 2 numbers using the immediate operator, and see how the remainder (hi) is stored into the destination
.text 
main:
  li $t1, 14
  rem $t0, $t1, 5