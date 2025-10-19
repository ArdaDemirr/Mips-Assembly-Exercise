# Title: sqrt
# Author: Arda Demir
# Date: 06-05-2025
# Description: Write a MIPS program to compute sqrt(n), given an approximation x to sqrt(n) by the "Newton's method"
# Input: a floating-point number
# Output: squareroot of the inputted value
################### Data segment ##################### 
.data 
fInput:		.asciiz		"Enter the value that you wanted to find its square: "
output:		.asciiz		"its square is: "
n:		.float		0.0			
x:		.float		0.0	
half:    	.float 		0.5	# to calculate (1/2) of a value	
################### Code segment ##################### 
.text
main:
	l.s 	$f1, n		# load the n value to $f1 register
	l.s	$f2, x		# load the x dose value to $f2 register 
	l.s     $f3, half	# load the half value to $f3 register 
	li      $t0, 8         	# iteration counter = 8, it can calculate up to 1024 very precisely
		
	li	$v0, 4		# for printing string to the screen	
	la	$a0, fInput	# load the address of fInput to the a0 register
	syscall 
	
	li	$v0, 6		# for reading a float number from user
	syscall			# reads the character into f0 register
	mov.s	$f1, $f0	# move floating-point integer to register $f1
	mov.s	$f2, $f1	# x = n, take x as the same value as n
loop:
    	beq     $t0, $zero, done# if loop counter is equal to zero, break the loop
    	div.s   $f4, $f1, $f2	# f4 = n / x
    	add.s   $f4, $f2, $f4	# (n / x) + x
    	mul.s   $f2, $f3, $f4        # x = (x + n/x)/2
    	addi    $t0, $t0, -1	# reduce loop counter by 1
    	j       loop		# jump back to loop
done:
    	li      $v0, 4		# for printing string to the screen
    	la      $a0, output	# load the address of output to the a0 register
    	syscall

    	li      $v0, 2         	# for printing a floating-point integer to the screen
    	mov.s   $f12, $f2	# move x value to $f12 register
    	syscall

	li	$v0, 10		# terminates program
	syscall
