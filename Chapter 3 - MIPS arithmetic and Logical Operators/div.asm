# File: div.asm
# Author: jamarir
# Purpose: Divide 2 numbers, and see how lo and hi are used to store the quotient and remainder, respectively
.text 
main:
  li $t1, 14
  li $t2, 5
  div $t1, $t2