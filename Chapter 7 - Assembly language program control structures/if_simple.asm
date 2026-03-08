# File:    if_simple.asm
# Author:  jamarir
# Purpose: Show how simple 'if' statement code blocks are implemented
# Pseudo-Code:
# ============
# global main() {
#   int num = 5
#   if (num > 0) {
#     print("Number is strictly positive")
#   }
#   exit()
# }
# ============

.data
num: .word 5
promptPositive: .asciiz "Number is strictly positive"

.text
main:
  # if (num > 0)
  lw $t0, num
  sgt $t1, $t0, 0  # $t1 <- 1 if $t0 > 0, 0 otherwise
  beqz $t1, end_if # branch to end_if if $t1 == 0

  # {
  #   print(promptPositive)
  la $a0, promptPositive
  jal PrintString
  # }

  end_if:
    jal Exit

.include "utils.asm"