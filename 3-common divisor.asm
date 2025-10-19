# Title: common divisior
# Author: Arda Demir
# Date: 20-03-2025
# Description: Finds the greatest common divisor of two positive numbers using the binary GCD algorithm.
# Input: a, b positive integers
# Output: g and d such that g is odd and gcd(a, b) = g × 2^d

################### Data segment #####################
.data 
firstInt:    .asciiz     "Enter first (a) integer value: "
secondInt:   .asciiz     "Enter second (b) integer value: "
result:      .asciiz     "Greatest Common Divisor is: "

################### Code segment #####################
.text
main:
	li $t0, 2			# necessary for division
	li $t1, 0			# d = 0
	
	li	$v0, 4			# for printing string to the screen	
	la	$a0, firstInt		# load the address of firstInt to the a0 register
	syscall 		
	li	$v0, 5			# for reading integer from user
	syscall				# reads the integer into v0 register
	move	$s0, $v0		# moves the integer to s0 register from v0 register
	li	$v0, 4			# for printing string to the screen	
	la	$a0, secondInt		# load the address of SecondInt to the a0 register
	syscall 		
	li	$v0, 5			# for reading integer from user
	syscall				# reads the integer into v0 register
	move	$s1, $v0		# moves the integer to s1 register from v0 register
firstWhile:
	div 	$s0, $t0		# divide first input with 2
	mfhi 	$s2			# take remainder from hi register and move to s2 register
	div	$s1, $t0		# divide second input with 2
	mfhi 	$s3			# take remainder from hi register and move to s3 register
	bne 	$s2, $zero, breakFirst	# if remainder of first input is not zero (means it is a odd number) break loop by jumping to breakfirst section
	bne	$s3, $zero, breakFirst	# if remainder of second input is not zero (means it is a odd number) break loop by jumping to breakfirst section
					# if program continues without jump it means they both even number
    	srl 	$s0, $s0, 1      	# now divide first input by 2
    	srl 	$s1, $s1, 1      	# divide second input by 2
    	addi 	$t1, $t1, 1     	# increment loop counter
    	j firstWhile			# jump back to loop
breakFirst:				# if first or second input or both odd number program will jump here
    	beq	$s0, $s1, breakSecond	# if inputs equal to each other, break the loop by jumping to breaksecond section
	div 	$s0, $t0		# else, divide first input by 2
	mfhi 	$s2			# take remainder from hi register and move to s2 register
	beq	$s2, $zero, aDivide	# if remainder is zero (means even number) jump to aDivide section
	div 	$s1, $t0		# else, divide second input by 2
	mfhi 	$s3			# take remainder from hi register and move to s3 register
	beq	$s3, $zero, bDivide	# if remainder is zero (means even number) jump to bDivide section
	slt	$t7, $s1, $s0		# else, check if s1 less than s0 if so, set t7 as 1
	bne	$t7, $zero, subtractA	# if t7 register not equal to zero, means it is one so, it means s1 is less than s0
	sub	$s1, $s1, $s0		# substract s0 from s1 and put it in s1 register
	srl	$s1, $s1, 1		# divide s1 by 2 with shifting
    	j breakFirst			# go back to loop
aDivide:
    	srl 	$s0, $s0, 1		# divide first integer(a) by 2 by shifting it to right one time
    	j breakFirst			# jump back to breakFirst loop 
bDivide:
    	srl 	$s1, $s1, 1		# divide second integer(a) by 2 by shifting it to right one time
    	j breakFirst			# jump back to breakFirst loop 
subtractA:
    	sub 	$s0, $s0, $s1		# substract s1 from s0 and put it in s0 register
   	srl 	$s0, $s0, 1		# divide s0 register value by 2 by shifting it to right one time
    	j breakFirst			# jump back to breakFirst loop 
breakSecond:				# if inputs equal to each other program will jump to here
    	move 	$t2, $s0  		# store s0 in t2 register
    	move 	$t3, $t1  		# Copy d to t3
    	beq 	$t3, $zero, printResult # If d == 0, skip multiplication
calc:					#  Compute g * (2^d) by left-shifting g d times
    	sll 	$t2, $t2, 1  		# Multiply by 2 by left shifting
    	subi 	$t3, $t3, 1 		# Decrement d by 1
    	bnez 	$t3, calc		# go back to calc loop
printResult:
    	li 	$v0, 4			# for printing string to the screen	
    	la 	$a0, result		# load the address of result to the a0 register
    	syscall
    	li 	$v0, 1			# for printing integer to the screen	
    	move 	$a0, $t2		# move t2 register value (final result) to a0 for printing
    	syscall
    	li 	$v0, 10			# terminates the program
    	syscall
