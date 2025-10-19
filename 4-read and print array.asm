# Title: read and print array
# Author: Arda Demir
# Date: 18-04-2025
# Description: f function that takes an array address and number of elements then reads n element, prints them both in normal and reversed order
# Input: an address of array and number of elements
# Output: arrays integers in normal and reversed order
################### Code segment ##################### 
.text
.globl f
f:
    addiu   $sp, $sp, -8             # create space that can save 2 values for saving $ra and $fp	(stack grown towards bottom thats why we use negative)
    sw      $ra, 4($sp)              # save return address	(first slot)
    sw      $fp, 0($sp)              # save frame pointer	(second slot)
    move    $fp, $sp                 # set frame pointer	(question suggests it)	(stack pointer will be return to this space later)

    sll     $t1, $a1, 2              # multiply n by 4 (size of an integer in bytes)
    subu    $sp, $sp, $t1            # allocate space, size of n*4	(we use sub because for stack you have to sub in order to open new space)

    move    $a0, $sp                 # a0 is assigned to store address of array-stack so we store stack pointer register $sp in $a0 register
    jal     read                     # call read

    move    $a0, $sp                 # set up $a0 again before calling other function
    jal     reversed                 # call reversed 

    move    $a0, $sp                 # set up $a0 again before calling other function
    jal     print                    # call print

    move    $sp, $fp                 # restore stack pointer
    lw      $fp, 0($sp)              # retrieve frame pointer
    lw      $ra, 4($sp)              # retrieve return address
    addiu   $sp, $sp, 8              # deallocate
    
    jr      $ra                      # RETURN
