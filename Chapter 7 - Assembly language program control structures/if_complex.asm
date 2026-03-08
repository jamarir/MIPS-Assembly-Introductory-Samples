# File:    if_complex.asm
# Author:  jamarir
# Purpose: Show how complex 'if' statement code blocks are implemented
# Pseudo-Code:
# ============
# global main() {
#   int x = 6
#   if ((x > 0) && ((x%2) == 0)) {
#     print("Number is strictly positive and even")
#   }
#   exit()
# }
# ============

.data
x: .word 6
promptPositiveEven: .asciiz "Number is strictly positive and even"

.text
main:
  # if ((x > 0) && ((x%2) == 0))
    lw $t0, x
    sgt $t1, $t0, $zero  # $t1 <- 1 if $t0 > 0, 0 otherwise
    rem $t2, $t0, 2
    seq $t2, $t2, $zero  # $t2 <- 1 if $t2 == 0, 0 otherwise
    and $t1, $t1, $t2    # $t1 <- $t1 & $t2
    beqz $t1, end_if     # branch to end_if if $t1 != 0

    # {
    #   print(promptPositiveEven)
    la $a0, promptPositiveEven
    jal PrintString
    # }

  end_if:
    jal Exit

.include "utils.asm"