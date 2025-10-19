# Title: isLowercase
# Author: Arda Demir
# Date: 17-04-2025
# Description: tests whether a character ch is lowercase or not.
# Input: a character from user
# Output: returns true if character is lowercase, false otherwise
################### Data segment ##################### 
.data 
charInp:	.asciiz		"Enter character: "
enteredChar:	.asciiz		"\nYou entered: "
true:   	.asciiz 	"\nEntered Character is lowercase"
false:   	.asciiz 	"\nEntered Character is uppercase"
################### Code segment ##################### 
.text
main:
	li	$v0, 4			# for printing string to the screen	
	la	$a0, charInp		# load the address of charInp to the a0 register
	syscall 		
	
	li	$v0, 12			# for reading a character from user
	syscall				# reads the character into v0 register
	move	$s0, $v0		# moves the char to the s0 register from the v0 register
	
	li	$v0, 4			# for printing string to the screen	
	la	$a0, enteredChar	# load the address of enteredChar to the a0 register
	syscall		
	
	li	$v0, 11			# for printing character to the screen	
	move	$a0, $s0		# move the character that stored in s0 register to a0 register
	syscall		
	
	jal 	isLower			# call(jump and link) isLower function
					# after returned from isLower function continue executing code from here
	beq	$v0,$zero, falseSection# if v0 register (which is returned value from function) equal to 0 it is means character is not lowercase so, jump to falseSection
	j	trueSection		# if the beq line did not branch to its section jump to trueSection (this case means character is lowercase) 
falseSection:
	li	$v0, 4			# for printing string to the screen	
	la	$a0, false		# load the address of false to the a0 register
	syscall 
	j terminate			# jump to terminate section - prevents the execution of trueSection
trueSection:
	li	$v0, 4			# for printing string to the screen	
	la	$a0, true		# load the address of true to the a0 register
	syscall 
	
terminate:
	li	$v0, 10			# terminates program
	syscall

isLower:				# FUNCTION
	blt 	$a0, 'a', else		# if character is lower than lowercase a -> character is uppercase so, jump to else section
	bgt 	$a0, 'z', else		# if character is greater than z than it is not a lowercase or uppercase character so, jump to else section
	li  	$v0, 1       		# if both of the upper instructions false than it is means character is indeed lowercase so return 1 with v0 register   
	jr  	$ra             	# return
else: 
	li  	$v0, 0          	# else character is not lowercase so, return 0 (means false) with v0 register
	jr 	$ra             	# return
