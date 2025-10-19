# Title: input username
# Author: Arda Demir
# Date: 07-03-2025
# Description: Asks the user to input his name and then prints "Hello ", followed by the name entered by the user. 
# Input: a string for name
# Output: a string that says hello with inputted name variable

################### Data segment ##################### 
.data 

nameInput:	.asciiz		"Enter your name:  "
outputStr:	.asciiz 	"Hello "	
name: 		.space 50	# allocate space for name string

################### Code segment ##################### 
.text

main:
	li	$v0, 4		# for printing string to the screen	
	la	$a0, nameInput	# load the address of nameInput to the a0 register
	syscall 		# prints the nameInput which is located at the a0 register
	
	li	$v0, 8		# for reading string from user
	la	$a0, name	# loads the address of the buffer
	li	$a1, 50		# maximum possible length (as bits)	
	syscall			# reads the string, a0 = buffer | a1 = length		
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, outputStr	# load the address of outputStr to the a0 register
	syscall 		# prints the outputStr which is located at the a0 register
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, name	# load the address of name to the a0 register
	syscall 		# prints the name string which is located at the a0 register inputted by the user
	
	li	$v0, 10		# terminates program
	syscall
