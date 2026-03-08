# Subprogram:   ReadString
# Author:       jamarir
# Purpose:      Returns a string's address in heap
#               Show how to allocate space in heap memory
# Input:        $a0 - The address of the prompt string to display
#               $a1 - The maximum size of the string to read
# Output:       $v0 - The user's input string address in heap
# Side effects: A prompt string is printed to the user's console
.text
ReadString:
  subi $sp, $sp, 12
  sw $ra, 0($sp)
  sw $a1, 4($sp)
  sw $s0, 8($sp)
  
  jal PrintString
  
  # Allocating heap memory, pointer in $s0
  li $v0, 9
  lw $a0, 4($sp)
  syscall
  move $s0, $v0
  
  # Reading string input and saving it into $s0's pointer
  li $v0, 8
  move $a0, $s0
  lw $a1, 4($sp)
  syscall
  move $v0, $s0
  
  lw $ra, 0($sp)
  lw $a1, 4($sp)
  lw $s0, 8($sp)
  addi $sp, $sp, 12
  jr $ra