# File:    subprogram.asm
# Author:  jamarir
# Purpose: Show how to call subprograms to abstract code
.data
prompt: .asciiz "Hello World!"
.text
main:
    # print_string(prompt)
    li $v0, 4
    la $a0, prompt
    syscall
    # call the Exit() subprogram
    jal Exit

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