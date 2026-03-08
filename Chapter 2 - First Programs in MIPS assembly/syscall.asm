# File: syscall.asm
# Author: jamarir
# Purpose: Hello World!
.data
greeting: .asciiz "Hello World!"
.text
main:
    # print_string("Hello World")
    li $v0, 4
    la $a0, greeting
    syscall
    
    # exit()
    li $v0, 10
    syscall