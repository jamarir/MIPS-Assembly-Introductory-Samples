# File: read_print_integer_from_user.asm
# Author: jamarir
# Purpose: Read integer from user input, and print it back
.data
prompt1: .asciiz "Integer: "
prompt2: .asciiz "\nYou typed: "
.text
main:
    # print_string("Integer: ")
    li $v0, 4
    la $a0, prompt1
    syscall
    
    # read_integer()
    li $v0, 5
    syscall
    move $s0, $v0 # "move" to assign strings
.
    # print_string("\nYou typed: ")
    li $v0, 4
    la $a0, prompt2
    syscall
.
    # print_integer($s0)
    li $v0, 1
    move $a0, $s0
    syscall
        
    # exit()
    li $v0, 10
    syscall