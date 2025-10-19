# Title: swap bits
# Author: Arda Demir
# Date: 13-03-2025
# Description: Write a program that asks the user to enter an unsigned number and read it. Then swap the bits at odd positions with those at even positions and display the resulting number
# Input: an integer value from user
# Output: an integer that its even and odd bit positions swapped
################### Data segment ##################### 
.data 
inputNum:   	.asciiz 	"Please enter a number: "
usersInput:   	.asciiz 	"\nYou entered: "
output:   	.asciiz 	"\nYour Output: "
################### Code segment ##################### 
.text
main:
	li	$s0, 0x55555555 	# this hexadecimal equals to 0101 0101 0101 0101 0101 0101 0101 0101 and we will use it to mask odd values of user input
	li	$s1, 0xAAAAAAAA		# this hexadecimal equals to 1010 1010 1010 1010 1010 1010 1010 1010 and we will use it to mask even values of user input

	li	$v0, 4			# for printing string to the screen	
	la	$a0, inputNum		# load the address of inputNum to the a0 register
	syscall 
	
	li	$v0, 5			# for reading integer from the user	
    	syscall 
    	move	$s3, $v0		# store entered integer to s3 register because v0 register constantly changing in order to perform different operations
    	
    	li	$v0, 4			# for printing string to the screen	
	la	$a0, usersInput		# load the address of usersInput to the a0 register
	syscall 
	
	li	$v0, 1			# for prints integer to the screen
	move	$a0, $s3		# load s0 registers value to a0 register
	syscall
	
	and	$s0, $s0, $s3		# extract odd bits from input and store it back to s0
	and	$s1, $s1, $s3		# extract even bits from input and store it back to s1

	sll	$s0, $s0, 1		# shift odd values one position left to "make" them new even positions
	srl	$s1, $s1, 1		# shift even values one position right to "make" them new odd positions
	
	or	$s4, $s0, $s1		# combine s0 and s1 and store it at s4 register, so with this way we swapped our odd and even bit positions
	
	li	$v0, 4			# for printing string to the screen	
	la	$a0, output		# load the address of output to the a0 register
	syscall 
	
	li	$v0, 1			# for printing integer to the screen
	move	$a0, $s4		# move new positioned integer
	syscall				# prints new integer
	
	
	li	$v0, 10			# terminates program
	syscall
