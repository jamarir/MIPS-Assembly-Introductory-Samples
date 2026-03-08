# File: mult.asm
# Author: jamarir
# Purpose: Multiply two 32-bit numbers, where the 64-bit result is stored in lo (lower 32-bit) and hi (higher 32-bit) registers, then load the lower 32-bit result into $t0.
.text
main:
  li $t2, 0x11112222
  li $t3, 0x33334444
  mult $t2, $t3
  mflo $t0
  mfhi $t1