# File: addi_immediate.asm
# Author: jamarir
# Purpose: See that add register operator is automatically translated into its equivalent immediate operator, whenever an immediate value is used
.text
main:
    add $t0, $zero, 1234