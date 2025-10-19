# Title: logic operations
# Author: Arda Demir
# Date: 11-03-2025
# Description: Assume that $s1 = 0x12345678 and $s2 = 0xffff9a00. Determine the content of registers $s3 to $s6 after executing the following instructions: 
#	and $s3,$s1,$s2 
#	or $s4,$s1,$s2 
#	xor $s5,$s1,$s2 
#	nor $s6,$s1,$s2
# Input: 2 already given values
# Output: various outputs with and, or, xor, nor instructions
################### Data segment ##################### 
.data 
afterAnd:   	.asciiz 	"Result after AND: "
afterOr:   	.asciiz 	"\nResult after OR:  "
afterXor:   	.asciiz 	"\nResult after XOR: "
afterNor:   	.asciiz 	"\nResult after NOR: "
################### Code segment ##################### 
.text
main:
	li	$s1, 0x12345678	#initial values
	li	$s2, 0xffff9a00

	li	$v0, 4		# for printing string to the screen	
	la	$a0, afterAnd	# load the address of afterAnd to the a0 register
	syscall 
	and 	$s3, $s1, $s2	# and instruction
	li 	$v0, 34        # prints as hexadecimal? (i am not sure i had to check it from resources to find syscall 34)
    	move 	$a0, $s3
    	syscall	
    	
    	li	$v0, 4	
	la	$a0, afterOr	# load the address of afterOr to the a0 register
	syscall 
    	or 	$s4, $s1, $s2	# or instruction
	li 	$v0, 34
    	move 	$a0, $s4
    	syscall	
    	
    	li	$v0, 4	
	la	$a0, afterXor	# load the address of afterXor to the a0 register
	syscall
    	xor 	$s5, $s1, $s2	# xor instruction
	li 	$v0, 34
    	move 	$a0, $s5
    	syscall	
    	
    	li	$v0, 4	
	la	$a0, afterNor	# load the address of afterNor to the a0 register
	syscall 		# print the firstInt
    	nor 	$s6, $s1, $s2	# nor instruction
	li 	$v0, 34
    	move 	$a0, $s6
    	syscall	

	li	$v0, 10		# terminates program
	syscall
