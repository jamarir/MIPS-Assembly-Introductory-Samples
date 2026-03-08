# File:    subprogram_call_with_inputs.asm
# Author:  jamarir
# Purpose: Show how to use subprograms to abstract code
.data
prompt: .asciiz "Hello World!"
__PNL_newline: .asciiz "\n"
.text
main:
    # call the PrintString($a0) subprogram
    la $a0, prompt
    jal PrintString
    # call the PrintNewLine() subprogram
    jal PrintNewLine
    # call the Exit() subprogram
    jal Exit

# [...]

# Subprogram:   PrintString
# Author:       jamarir
# Purpose:      Print a string in the console 
#               Show how to a subprogram can take one input
# Input:        $a0: The address of the string to print
# Output:       None
# Side effects: An input string is printed to the user's console
.text
PrintString:
    # print_string($a0)
    li $v0, 4
    syscall
    jr $ra

# Subprogram:   PrintInt
# Author:       jamarir
# Purpose:      Print a string in the console 
#               Show how to a subprogram can take multiple inputs
# Input:        $a0: The address of the string to print
#               $a1: The integer to print after the prompt
# Output:       None
# Side effects: An input string followed by an integer are printed to the user's console
.text
PrintInt:
    # print_string($a0)
    li $v0, 4
    syscall
    # print_int($a1)
    li $v0, 1
    move $a0, $a1
    syscall
    jr $ra