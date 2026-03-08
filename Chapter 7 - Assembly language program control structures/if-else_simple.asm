# File:    if-else_simple.asm
# Author:  jamarir
# Purpose: Show how simple 'if-else' statement code blocks are implemented
# Pseudo-Code:
# ============
# global main() {
#   int x = -1
#   if (x > 0) {
#     print("Number is strictly positive")
#   } else {
#     print("Number is NOT strictly positive")
#   }
#   exit()
# }
# ============

.data
x: .word -1
promptPositive: .asciiz "Number is strictly positive"
promptNegative: .asciiz "Number is NOT strictly positive"

.text
main:
  # if (x > 0)
    lw $t0, x
    sgt $t1, $t0, $zero
    beqz $t1, else

    # {
    #   print(prompt1)
    la $a0, prompt1
    jal PrintString
    b end_if
    # }
  # else
  else:
    # {
    #   print(prompt2)
    la $a0, prompt2
    jal PrintString
    # }

  end_if:
    jal Exit

.include "utils.asm"