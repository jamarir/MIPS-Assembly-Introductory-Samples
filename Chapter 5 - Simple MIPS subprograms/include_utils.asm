# File:    include_utils.asm
# Author:  jamarir
# Purpose: Show how to use subprograms from an external file to abstract code
# Remarks: ".include" directive MUST be at the end (as it implements Exit first). 
#          Otherwise, an alternative is to prefix "j main" before ".include"
.data
prompt: .asciiz "Hello World!"
.text
main:
    # PrintString(prompt)
    la $a0, prompt
    jal PrintString
    # PrintNewLine()
    jal PrintNewLine
    # PrintString(prompt)
    la $a0, prompt
    jal PrintString
    # Exit()
    jal Exit
.include "utils.asm"