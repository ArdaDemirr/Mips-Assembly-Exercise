# Title: shift operations
# Author: Arda Demir
# Date: 11-03-2025
# Description: Assume that $s1 = 0x87654321 , finds		 sll $s2,$s1, 16  	srl $s3,$s1, 8 		 sra $s4,$s1, 12 
# Input: given value of $s1
# Output: 3 result after shift operations
################### Data segment ##################### 
.data 
afterSll:   	.asciiz 	"Result after SLL: "
afterSrl:   	.asciiz 	"\nResult after SRL: "
afterSra:   	.asciiz 	"\nResult after SRA: "
################### Code segment ##################### 
.text
main:
	li	$s1, 0x87654321	#initial value

	li	$v0, 4		# for printing string to the screen	
	la	$a0, afterSll	# load the address of afterSll to the a0 register
	syscall 
	
	sll 	$s2,$s1, 16
	li 	$v0, 34        # prints as hexadecimal? (i am not sure i had to check it from internet to find syscall 34)
    	move 	$a0, $s2
    	syscall	
    	
    	li	$v0, 4	
	la	$a0, afterSrl	# load the address of afterSrl to the a0 register
	syscall 
	
	srl 	$s3,$s1, 8 	# shift s1 to right 8 times
	li 	$v0, 34		# print as hexadecimal (still not sure about should i print as decimal or hexadecimal thats why i use syscall 34)
    	move 	$a0, $s3
    	syscall	
    	
    	li	$v0, 4	
	la	$a0, afterSra	# load the address of afterXor to the a0 register
	syscall
	
    	sra 	$s4,$s1, 12	# shift s1 to right 12 times
	li 	$v0, 34
    	move 	$a0, $s4
    	syscall	

	li	$v0, 10		# terminates program
	syscall
