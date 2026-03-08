# File: load_immediate.asm
# Author: jamarir
# Purpose: Load & Add 2 numbers
li $t1, 100         # $t1 = 100 (Because 'li $t1, 100' (Load Immediate) is NOT a real MIPS operator, it actually translates into BASIC machine code as: addiu $9,$0,0x64)
li $t2, 50          # $t2 = 50
add $t0, $t1, $t2   # $t0 = $t1 + $t2