# Title: Double the number
# Author: Arda Demir
# Date: 07-03-2025
# Description: Asks the user to enter an integer value, and then prints the result of doubling that number.
# Input: an integer from the user
# Output: doubles the value of the inputted integer

################### Data segment ##################### 
.data 

str1:	.asciiz		"Enter an integer value: "
str2:	.asciiz 	"You entered: "	
str3:   .asciiz 	"\nYour doubled result: "

################### Code segment ##################### 
.text

main:
	li	$v0, 4		# for printing string to the screen	
	la	$a0, str1	# load the address of str1 to the a0 register
	syscall 		# prints the str1
	
	li	$v0, 5		# for reading integer from the user
	syscall			# reads the integer into v0 register
	
	add 	$s1, $v0, $v0	# double the value, save to the s1 register
	move	$s0, $v0	# save original input to print it later
	
	li	$v0, 4		# for printing string to screen	
	la	$a0, str2	# load the address of str2 to the a0 register
	syscall			# prints the str2
	
	li	$v0, 1		# for printing integer to screen
	move	$a0, $s0	# moves the integer to the a0 register from the s0 register
	syscall			# prints the integer that user wants to double
	
	li	$v0, 4		# for printing string to screen	
	la	$a0, str3	# load the address of str3 to the a0 register
	syscall			# prints the str3
	
	li	$v0, 1		# for printing integer to screen
	move	$a0, $s1	# moves the integer to a0 register from s1 register
	syscall			# prints the integer that doubled
	
	li	$v0, 10		# terminates program
	syscall
