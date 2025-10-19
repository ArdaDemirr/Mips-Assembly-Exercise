# Title: uppercase lowercase
# Author: Arda Demir
# Date: 11-03-2025
# Description: asks the user to enter an alphabetic character and change the case of the character from lower to upper and from upper to lower and display it
# Input: a character from user
# Output: character, either upper or lower case depends on the inputs case
################### Data segment ##################### 
.data 
inputChar:   	.asciiz 	"Please enter a character: "
userInput:   	.asciiz 	"\nYour input: "
output:   	.asciiz 	"\nOutput: "
################### Code segment ##################### 
.text
main:
	li	$v0, 4			# for printing string to the screen	
	la	$a0, inputChar		# load the address of inputChar to the a0 register
	syscall 
	
	li	$v0, 12			# for reading character from the user	
    	syscall 
    	move	$s0, $v0		# store entered character to s0 register because v0 register constantly changing in order to perform different operations
    	
    	li	$v0, 4	
	la	$a0, userInput		# load the address of userInput to the a0 register
	syscall 
	
	li	$v0, 11			# for printing character to the screen	
	move	$a0, $s0		# load s0 registers value to a0 register
    	syscall 
	
    	li	$v0, 4	
	la	$a0, output		# load the address of output to the a0 register
	syscall 
	
	sle	$t0, $s0, 'Z'		# if inputted chars value less than OR equal to 'Z' than t0 is set to 1 which means input value is uppercase
					# else t0 set to 0 which means input value is lowercase
	beq	$t0, $zero, lowercase	# if t0 is equal to zero register (means its lowercase) goto lowercase label
	addi	$s0, $s0, +32		# if program will not goto lowercase we assume its uppercase and add 32 to value (to make it lowercase)
	j continue			# now we can jump to rest of the code which is continu label
	
lowercase:				# if we jump this section from beq it means our input is lowercase
	addi	$s0, $s0, -32		# substract 32 from input value in order to make it uppercase character
	j continue			# and again goto rest of the code
	
continue: 				# program comes here after uppercase or lowercase operation
	li	$v0, 11			# for printing character to the screen	
	move	$a0, $s0		# load s0 registers value to a0 register
    	syscall 
    	
	li	$v0, 10			# terminates program
	syscall
	
