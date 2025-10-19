# Title: count ones
# Author: Arda Demir
# Date: 14-03-2025
# Description: prints the number of 1 contained in a user inputted integers binary representation
# Input: one integer from user
# Output: an integer that shows how many 1 bit input has
################### Data segment ##################### 
.data 
userInput:	.asciiz		"Enter integer value: "
userInt:	.asciiz 	"You Entered: "	
result:   	.asciiz 	"\nYour input contains that many 1's in binary form: "
################### Code segment ##################### 
.text
main:
	li	$t0, 0		# recursion counter
	li	$t1, 0		# 1 bit counter
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, userInput	# load the address of userInput to the a0 register
	syscall 		
	
	li	$v0, 5		# for reading integer from user
	syscall			# reads the integer into v0 register
	move	$s0, $v0	# moves the integer to s0 register from v0 register
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, userInt	# load the address of userInt to the a0 register
	syscall		
		
	li	$v0, 1		# for printing integer to screen
	move	$a0, $s0
	syscall
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, result	# load the address of result to the a0 register
	syscall
	
	j recursion
	
recursion:
	slti	$t7, $t0, 32		# this checks if i look for every bit in binary format if yes must jump to continue else go on with recursion
	beq	$t7, $zero, continue	# if recursion counter bigger than or equal to 32 it means we are done jump to continue
	andi	$s1, $s0, 1		# take the first bit by andi instruction	
	srl	$s0, $s0, 1		# shift one right for checking other bits later
	add	$t0, $t0, 1		# increment loop counter
	beq 	$s1, $zero, recursion	# if bit that we control is zero go back to loop
	add	$t1, $t1, 1		# else(it is one), increment bit counter
	j recursion			# go back to loop again

continue:	

	li $v0, 1
	move $a0, $t1
	syscall

	li	$v0, 10		# terminates program
	syscall
