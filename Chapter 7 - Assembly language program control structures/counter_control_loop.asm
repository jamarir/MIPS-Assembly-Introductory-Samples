# File:    counter_control_loop.asm
# Author:  jamarir
# Purpose: Show how simple 'for' counter loops are implemented
# Pseudo-Code:
# ============
# global main() {
#   int n = ReadInt("Maximum Integer Input: ")
#   int sum = 0
#   for (int i = 0; i <= n; i++) {
#     sum += i
#   }
#   print("Sum From 0 To Maximum Is: " + sum)
#   exit()
# }
# ============

.data
promptInput:  .asciiz "Maximum Integer Input: "
promptOutput: .asciiz "Sum From 0 To Maximum Is: "
.text
main:
  # int n = ReadInt(promptInput)
  la $a0, promptInput
  jal ReadInt
  move $s0, $v0
  
  # sum = 0
  li $s1, 0
  
  # for (i = 0; i <= n; i++)
  li $s2, 0
  for:
    # if (i <= n)
    sle $t0, $s2, $s0
    beqz $t0, end_for

    # {
    #   sum += i
    add $s1, $s1, $s2
    #   i++
    addi $s2, $s2, 1
    b for
    # }
      
  end_for:
    la $a0, promptOutput
    move $a1, $s1
    jal PrintStringAndInt
    jal Exit

.include "utils.asm"