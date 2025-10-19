# Title: repeat double
# Author: Arda Demir
# Date: 07-03-2025
# Description: Asks the user whether wants to repeat the program that doubles the integer
# Input: an integer from the user and a character to confirm or not the repeating state
# Output: doubled value of the inputted integer

################### Data segment ##################### 
.data 

str1:	.asciiz		"\nEnter an integer value: "
str2:	.asciiz 	"You entered: "	
str3:   .asciiz 	"\nYour doubled result: "
str4:	.asciiz 	"\nWould you want to calculate another integer [Y/n]? : "

################### Code segment ##################### 
.text

main:
	li	$v0, 4		# for printing string to the screen	
	la	$a0, str1	# load the address of str1 to the a0 register
	syscall 		# print the str1
	
	li	$v0, 5		# for reading integer from user
	syscall			# reads the integer into v0 register
	
	add 	$s1, $v0, $v0	# double the value, save to the s1 register
	move	$s0, $v0	# moves the integer to s0 register from v0 register
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, str2	# load the address of str2 to the a0 register
	syscall			# print the str2
	
	li	$v0, 1		# for printing integer to the screen
	move	$a0, $s0	# moves the integer to the a0 register from the s0 register
	syscall			# print the integer that user wants to double
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, str3	# load the address of str3 to the a0 register
	syscall			# print the str3
	
	li	$v0, 1		# for printing integer to screen
	move	$a0, $s1	# moves the integer to a0 register from s1 register
	syscall			# print the integer that doubled
	
	j ask			# jump to ask section

ask:
	li	$v0, 4		# for printing string to the screen	
	la	$a0, str4	# load the address of str4 to the a0 register
	syscall 		# asks for repetation
	
	li	$v0, 12		# read character from user
	syscall			# saves character to v0 register
	
	beq	$v0, 'y', main	# if character input equals to Y or y program will return to main
	beq	$v0, 'Y', main
	beq 	$v0, 'n', exit	# if character input equals to n or N program will goto exit and terminate itself
	beq 	$v0, 'N', exit
	bne 	$v0, 'y', ask	# if character is neither Y nor N it will keep asking for a valid input
	bne 	$v0, 'Y', ask

exit:
	li	$v0, 10		# terminates program
	syscall
