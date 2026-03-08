# File: add_immediate.asm
# Author: jamarir
# Purpose: Add an immediate 32 bit value to a register, and see $at is used on-the-fly
.text
main:
    # 32 bit immediate value addition, where 0x87654321 is 2271560481
    add $t0, $zero, 2271560481