# File:    subprogram_call_link.asm
# Author:  jamarir
# Purpose: Show how to use subprograms to abstract code
.data
prompt: .asciiz "Hello World!"
__PNL_newline: .asciiz "\n"
.text
main:
    # print_string(prompt)
    li $v0, 4
    la $a0, prompt
    syscall
    # call the PrintNewLine() subprogram
    jal PrintNewLine
    
    # print_string(prompt)
    li $v0, 4
    la $a0, prompt
    syscall
    
    jal Exit

# Subprogram:   PrintNewLine
# Author:       jamarir
# Purpose:      Print a new line in the console
#               Show how to return to the callee's execution flow
# Input:        None
# Output:       None
# Side effects: A new line is printed to the user's console
.text
PrintNewLine:
    # print_string("\n")
    li $v0, 4
    la $a0, __PNL_newline
    syscall
    jr $ra

# Subprogram:   Exit
# Author:       jamarir
# Purpose:      Execute exit syscall
#               Show how to execute a subprogram (with no return)
# Input:        None
# Output:       None
# Side effects: The program exits
.text
Exit:
    # exit()
    li $v0, 10
    syscall