# Title: signed multiplication
# Author: Arda Demir
# Date: 12-03-2025
# Description: asks the user to enter a signed number and read it. Then display the content of multiplying this number by 24.5
# Input: an integer value from user
# Output: an integer that 24.5 times of input integer
################### Data segment ##################### 
.data 
inputNum:   	.asciiz 	"Please enter a number: "
usersInput:   	.asciiz 	"\nYou entered: "
output:   	.asciiz 	"\nYour Output: "
################### Code segment ##################### 
.text
main:
	li	$v0, 4			# for printing string to the screen	
	la	$a0, inputNum		# load the address of inputNum to the a0 register
	syscall 
	
	li	$v0, 5			# for reading integer from the user	
    	syscall 
    	move	$s0, $v0		# store entered integer to s0 register because v0 register constantly changing in order to perform different operations
    	
    	li	$v0, 4			# for printing string to the screen	
	la	$a0, usersInput		# load the address of usersInput to the a0 register
	syscall 
	
	li	$v0, 1			# for prints integer to the screen
	move	$a0, $s0		# load s0 registers value to a0 register
	syscall

	sll	$s1, $s0, 4		# shift input value 4 times to left in order to multiply it by 16 and store at s1 register
	sll	$s2, $s0, 3		# shift input value 3 times to left in order to multiply it by 8 and store at s2 register
	add	$s1, $s1, $s2		# adds 16 times input and 8 times input which means 24 times input right now and stores at s1 register
	srl 	$s3, $s0, 1		# shift input value 1 times to right in order to divide it by 2 and store at s3 register
	add	$s1, $s1, $s3		# adds 24 times input and 1/2 times input in order to get 24.5 times input, stores at s1 register
	
	li	$v0, 4			# for printing string to the screen	
	la	$a0, output		# load the address of output to the a0 register
	syscall 
	
	li	$v0, 1			# for printing integer to the screen
	move	$a0, $s1		# take 24.5 times integer from register s1 and move it to the a0 register
	syscall				# prints 24.5 times users input integer

	li	$v0, 10			# terminates program
	syscall
