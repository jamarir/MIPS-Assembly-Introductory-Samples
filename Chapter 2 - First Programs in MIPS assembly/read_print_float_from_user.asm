# File: read_print_float_from_user.asm
# Author: jamarir
# Purpose: Read float from user input, and print it back
.data
prompt1: .asciiz "Float: "
prompt2: .asciiz "\nYou typed: "
.text
main:
    # print_string("Float: ")
    li $v0, 4
    la $a0, prompt1
    syscall
    
    # read_float()
    li $v0, 6
    syscall
    # print_string("\nYou typed: ")
    li $v0, 4
    la $a0, prompt2
    syscall
    # print_float($f0)
    li $v0, 2
    mov.s $f12, $f0
    syscall
    
    # exit()
    li $v0, 10
    syscall