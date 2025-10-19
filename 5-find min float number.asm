# Title: find min float
# Author: Arda Demir
# Date: 03-05-2025
# Description: reads 3 floating-point numbers and determines the minimum number
# Input: 3 floating-points number from user
# Output: the minimum one of the inputted values
################### Data segment ##################### 
.data 
fInput:		.asciiz		"Enter a floating-point number: "
output:		.asciiz		"The minimum floating-number is: "
################### Code segment ##################### 
.text
main:
	addiu	$sp, $sp, -12	# allocate 3 word long space in memory
	move 	$fp, $sp	# fp = sp
	li	$s0, 0		# loop counter
loop:
	beq	$s0, 3, endloop	# if counter is equal to 3 break the loop			
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, fInput	# load the address of fInput to the a0 register
	syscall 
	
	li	$v0, 6		# for reading a float number from user
	syscall			# reads the character into f0 register
	swc1 	$f0, 0($fp)	# store the newly inputted f0 float number value to stack by using $fp registers address	
	
	addi	$s0, $s0, 1	# increment loop counter by 1
	addiu	$fp, $fp, 4	# increment fp address value by 4 to point out next slot in stack (do not touch stack pointer, it always point the top)
	j loop
endloop:
	move   	$fp, $sp	# restore $fp value
	lwc1 	$f2, 0($fp)	# retrieve float numbers from stack by using offset
	lwc1 	$f4, 4($fp)
	lwc1 	$f6, 8($fp)
firstCalc:			# first assume f2 contains the minimum floating-point number
	c.lt.s	$f4, $f2	# check if number in $f4 is less than $f2 or not
	bc1f	nextCalc	# if $f4 value is not less than $f2's value (means f2 is still the minimum) go to the next calculation section 
	mov.s	$f2, $f4	# if program executes this part, it means $f4's value is less than $f2's value. so, move $f4's value to $f2 register
nextCalc:
	c.lt.s	$f6, $f2	# check if number in $f6 is less than $f2 or not
	bc1f	finalize	# if $f6 value is not less than $f2's value (means f2 is still the minimum) finish calculation as $f2 is the minimum
	mov.s 	$f2, $f6	# if program executes this part, it means $f6's value is less than $f2's value. so, move $f6's value to $f2 register
finalize:

	li	$v0, 4		# for printing string to the screen	
	la	$a0, output	# load the address of output to the a0 register
	syscall 
	
	mov.s 	$f12, $f2	# move the minimum float value ($f2) to $f12 register in order to print
	li	$v0, 2		# syscall for printing float numbers
	syscall

	li	$v0, 10		# terminates program
	syscall
