# File:    reentrant_subprogram.asm
# Author:  jamarir
# Purpose: Backup (prologue) and Restore (epilogue) $ra into/from the stack to perform nested subprogram calls
.data
string1:       .asciiz "Hello World!"
__PNL_newline: .asciiz "\n"
string2:       .asciiz "\nHello World! (yet again!)"

.text
.globl main
main:
  la $a0, string1
  jal GoodSubprogram
  jal Exit
  
.text
GoodSubprogram:
  # Backup the Return Address $ra into the stack
  subi, $sp, $sp, 4
  sw $ra, 0($sp)
  
  li $v0, 4
  syscall
  jal PrintNewLine
  li $v0, 4
  la $a0, string2
  syscall
  
  # Restore the Return Address $ra from the stack
  lw $ra, 0($sp)
  addi, $sp, $sp, 4
  # Return conveniently
  jr $ra

PrintNewLine:
  li $v0, 4
  la $a0, __PNL_newline
  syscall
  jr $ra

Exit:
  li $v0, 10
  syscall