# File: utils.asm
# Purpose: Define utilities which will be used in MIPS programs.
# Author: jamarir
#
# Permission is hereby granted, free of charge, to any person 
# obtaining a copy of this software and associated documentation 
# files (the “Software”), to deal in the Software without 
# restriction, including without limitation the rights to 
# use, copy, modify, merge, publish, distribute, sublicense, 
# and/or sell copies of the Software, and to permit persons to 
# whom the Software is furnished to do so, subject to the following conditions:
# The above copyright notice and this permission notice shall be 
# included in all copies or substantial portions of the Software.
# THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, 
# EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES 
# OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. 
# IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, 
# DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR 
# OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR 
# THE USE OR OTHER DEALINGS IN THE SOFTWARE
#
# Subprograms Index:
# Exit              - Calls syscall 10 to exit the program
# PrintNewLine      - Prints a new line character ("\n") to the console
# PrintStringAndInt - Prints a string with an integer to the console
# PrintString       - Prints a string to the console
# ReadInt           - Prompt the user to enter an integer, and returns the input.
#
# Modification History
# 1.0.0 - Initial release
# 1.0.1 - Renamed 'PrintInt' to 'PrintStringAndInt'
# 1.1.1 - Added missing 'PrintString' & Fixed functions' preambules
#
# ===========================================================

# Subprogram:   Exit
# Author:       jamarir
# Purpose:      Execute exit syscall
#               Show how a subprogram is structured
# Input:        None
# Output:       None
# Side effects: The program exits
.text
Exit:
    # exit()
    li $v0, 10
    syscall

# Subprogram:   PrintNewLine
# Author:       jamarir
# Purpose:      Print a new line in the console
#               Show how a subprogram can trampoline to the callee's execution flow
# Input:        None
# Output:       None
# Side effects: A new line is printed to the user's console
.data
__PNL_newline: .asciiz "\n"
.text
PrintNewLine:
        # print_string("\n")
    li $v0, 4
    la $a0, __PNL_newline
    syscall
    jr $ra

# Subprogram:   PrintInt
# Author:       jamarir
# Purpose:      Print a integer in the console
#               Show how a subprogram can take one input
# Input:        $a0 - The integer to print
# Output:       None
# Side effects: An input integer is printed to the user's console
.text
PrintInt:
        # print_integer($a0)
    li $v0, 1
    syscall
    jr $ra

# Subprogram:   PrintString
# Author:       jamarir
# Purpose:      Print a string in the console
#               Show how a subprogram can take one input
# Input:        $a0 - The string to print
# Output:       None
# Side effects: An input string is printed to the user's console
.text
PrintString:
        # print_string($a0)
    li $v0, 4
    syscall
    jr $ra

# Subprogram:   PrintStringAndInt
# Author:       jamarir
# Purpose:      Print a string in the console
#               Show how a subprogram can take multiple inputs
# Input:        $a0 - The address of the string to print
#               $a1 - The integer to print after the prompt
# Output:       None
# Side effects: An input string followed by an integer are printed to the user's console
.text
PrintStringAndInt:
        # print_string($a0)
    li $v0, 4
    syscall
    # print_integer($a1)
    li $v0, 1
    move $a0, $a1
    syscall
    jr $ra

# Subprogram:   ReadInt
# Author:       jamarir
# Purpose:      Print a string in the console
#               Show how a subprogram can return a value
# Input:        $a0 - The address of the prompt string to display
# Output:       $v0 - The user's input value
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