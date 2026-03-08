# File:    if-elseif-else_simple.asm
# Author:  jamarir
# Purpose: Show how simple 'if-elseif-else' statement code blocks are implemented
# Pseudo-Code:
# ============
# global main() {
#   int x = -1
#   if (x > 0) {
#     print("Number is strictly positive")
#   } else if (x == 0) {
#     print("Number is zero")
#   } else {
#     print("Number is strictly negative")
#   }
#   exit()
# }
# ============

.data
x: .word -23
promptPositive: .asciiz "Number is strictly positive"
promptZero:     .asciiz "Number is zero"
promptNegative: .asciiz "Number is strictly negative"

.text
main:
  # if (x > 0)
    lw $t0, x
    sgt $t1, $t0, $zero
    beqz $t1, else_if  

    # {
    #   print(promptPositive)
    la $a0, promptPositive
    jal PrintString
    b end_if
    # }

  # else if (x == 0)
  else_if:
    lw $t0, x
    seq $t1, $t0, $zero
    beqz $t1, else

    # {
    #   print(promptZero)
    la $a0, promptZero
    jal PrintString
    b end_if
    # }

  # else
  else:
    # {
    #   print(promptNegative)
    la $a0, promptNegative
    jal PrintString
    # }

  end_if:
    jal Exit

.include "utils.asm"
