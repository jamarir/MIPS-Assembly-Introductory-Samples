# File:    non-reentrant_subprogram_issue.asm
# Author:  jamarir
# Purpose: Notice inifinite loop bug whenever nested non-reentrant subprogram calls are performed
.data
string1:       .asciiz "Hello World!"
__PNL_newline: .asciiz "\n"
string2:       .asciiz "\nHello World! (yet again?)"

.text
main:
  la $a0, string1
  jal BadSubprogram
  # The below program will NEVER be called
  jal Exit
  
.text
BadSubprogram:
  li $v0, 4
  syscall
  jal PrintNewLine # /!\ NESTED NON-REENTRANT SUBPROGRAM CALL /!\
  
  li $v0, 4        # /!\ INFINITE LOOP BEGINS /!\
  la $a0, string2
  syscall
  jr $ra

PrintNewLine:
  li $v0, 4
  la $a0, __PNL_newline
  syscall
  jr $ra

Exit:
  li $v0, 10
  syscall