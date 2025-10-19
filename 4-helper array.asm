# Title: helper array program
# Author: Arda Demir
# Date: 18-04-2025
# Description: 
# Input: an address of array and number of elements
# Output: reads n integers to array, prints them in both normal and reversed order
################### Data segment ##################### 
.data 
.align 		2
myArray:   	.space 	400   	# space for 100 integers (max capacity, can be dynamically adjusted in code)
################### Code segment ##################### 
.text
.globl main
main:
	la	$a0, myArray	# load the address of array to $a0 register
	
	li	$a1, 5		# load the n value 5 to register $a1
	jal f			# call j function
	li	$a1, 8		# load the n value 8 to register $a1
	jal f			# call j function

	li $v0, 10		# terminates the program
	syscall
