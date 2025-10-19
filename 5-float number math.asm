# Title: math float
# Author: Arda Demir
# Date: 03-05-2025
# Description: compute 5*x*x*x - 3x*x +x -4, for user-input x. x is a floating-point number
# Input: a floating-point number
# Output: result of 5*x*x*x - 3x*x +x -4
################### Data segment ##################### 
.data 
fInput:		.asciiz		"Enter a floating-point integer: "
output:		.asciiz		"output: "
################### Code segment ##################### 
.text
main:
	li 	$s0, 5		# values for calculations
	li 	$s1, 3
	li 	$s2, 4
	mtc1	$s0,$f29	# move $s0's value to coprocessor1 float register $f29
	cvt.s.w $f29, $f29	# convert $f29's value to floating-point
	mtc1	$s1,$f30	# move $s1's value to coprocessor1 float register $f30
	cvt.s.w $f30, $f30	# convert $f30's value to floating-point
	mtc1	$s2,$f31	# move $s2's value to coprocessor1 float register $f31
	cvt.s.w $f31, $f31	# convert $f31's value to floating-point
		
	li	$v0, 4		# for printing string to the screen	
	la	$a0, fInput	# load the address of fInput to the a0 register
	syscall 
	
	li	$v0, 6		# for reading a float number from user
	syscall			# reads the character into f0 register
	mov.s	$f1, $f0	# move floating-point integer to register $f1
	
	mul.s	$f2, $f1, $f1	# x * x = x^2
	mul.s	$f2, $f2, $f1	# x^2 * x = x^3
	mul.s	$f2, $f2, $f29	# x^3 * 5 = 5x^3
	
	mul.s	$f3, $f1, $f1	# $f3 = x * x
	mul.s	$f3, $f3, $f30	# $f3 = x^2 * 3
	
	sub.s	$f2, $f2, $f3	# $f2 = 5x^3 - 3x^2
	
	add.s	$f2, $f2, $f1	# $f2 = (5x^3 - 3x^2) + x
	sub.s	$f2, $f2, $f31	# $f2 = (5x^3 - 3x^2) + x -4 
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, output	# load the address of output to the a0 register
	syscall 
	
	li	$v0, 2		# for printing a float number to the screen
	mov.s	$f12, $f2	# take the value from $f2 register and put it to $f12 register in order to print floating-point number
	syscall			

	li	$v0, 10		# terminates program
	syscall
