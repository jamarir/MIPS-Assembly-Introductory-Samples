# File:    subprogram_call_with_outputs.asm
# Author:  jamarir
# Purpose: Show how to use subprograms to abstract code
.data
prompt1: .asciiz "Gimme An Int: "
prompt2: .asciiz "Miaamm: "
__PNL_newline: .asciiz "\n"
.text
main:
    # $s0 <- PromptInt($a0)
    la $a0, prompt1
    jal ReadInt
    move $s0, $v0
    # PrintNewLine()
    jal PrintNewLine
    # PrintInt(prompt2, $s0)
    la $a0, prompt2
    move $a1, $s0
    jal PrintInt
    # Exit()
    jal Exit

# [...]

# Subprogram:   ReadInt
# Author:       jamarir
# Purpose:      Print a string in the console
#               Show how a subprogram can return a value
# Input:        $a0: The address of the prompt string to display
# Output:       $v0: The user's input value
# Side effects: A prompt string is printed to the user's console
.text
ReadInt:
    # print_string($a0)
    li $v0, 4
    syscall
    # $v0 <- read_integer()
    li $v0, 5
    syscall
    jr $ra