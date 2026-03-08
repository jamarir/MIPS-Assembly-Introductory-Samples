# File: load_immediate.asm
# Author: jamarir
# Purpose: See that li is a pseudo operator, automatically assembled into its corresponding 3-address addiu machine operator
.text
main:
    LI $t0, 1337