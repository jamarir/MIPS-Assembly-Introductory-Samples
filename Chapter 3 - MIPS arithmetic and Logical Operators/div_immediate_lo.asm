# File: div_immediate_lo.asm
# Author: jamarir
# Purpose: Divide 2 numbers using the immediate operator, and see how the quotient (lo) is stored into the destination
.text 
main:
  li $t1, 14
  div $t0, $t1, 5