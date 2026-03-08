# File: read_print_string_from_user.asm
# Author: jamarir
# Purpose: Read string user input, and print it back
.data
prompt1: .asciiz "String: "
prompt2: .asciiz "\nYou typed: "
input: .space 81
inputSize: .word 80
.text
main:
    # print_string("String: ")
    li $v0, 4
    la $a0, prompt1
    syscall
    
    # read_string()
    li $v0, 8 
    la $a0, input
    lw $a1, inputSize
    syscall
    # print_string("\nYou typed: ")
    li $v0, 4
    la $a0, prompt2
    syscall
    # print_string($s0)
    li $v0, 4
    la $a0, input
    syscall
    
    # exit()
    li $v0, 10
    syscall