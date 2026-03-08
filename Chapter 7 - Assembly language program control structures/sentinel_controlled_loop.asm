# File:    sentinel_controlled_loop.asm
# Author:  jamarir
# Purpose: Show how simple 'while' sentinel loops are implemented
# Pseudo-Code:
# ============
# global main() {
#   int i = ReadInt("Integer Input (-1 to exit): ")
#   while (i != -1) {
#     print("You Entered: " + i)
#     i = ReadInt("Integer Input (-1 to exit): ")
#   }
#   exit()
# }
# ============

.data
promptInput:  .asciiz "Integer Input (-1 to exit): "
promptOutput: .asciiz "You Entered: "

.text
main:
  # int i = ReadInt(promptInput)
  la $a0, promptInput
  jal ReadInt
  move $s0, $v0
  
  # while (i != -1)
  while:
    # Setting the sentinel (i.e. control) value
    sne $t0, $s0, -1
    beqz $t0, end_while

    # {
    #   print(promptOutput + i + "\n")
    la $a0, promptOutput
    move $a1, $s0
    jal PrintStringAndInt
    jal PrintNewLine
    #   int i = ReadInt(promptInput)
    la $a0, promptInput
    jal ReadInt
    move $s0, $v0
    b while
    # }
  
  end_while:
    jal Exit

.include "utils.asm"