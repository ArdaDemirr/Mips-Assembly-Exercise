# Title: fibonacci
# Author: Arda Demir
# Date: 17-03-2025
# Description: asks the user to enter a positive integer number n and then prints the n'th number in the Fibonacci sequence
# Input: n positive integer
# Output: nth Fibonacci number
################### Data segment ##################### 
.data 
userInt:	.asciiz		"Enter integer value: "
result:   	.asciiz 	"Fibonacci number: "
################### Code segment ##################### 
.text
main:
	li	$s0, 0			# fib0 = 0
	li	$s1, 1			# fib1 = 1
	li	$t0, 2			# loop counter
	
	li	$v0, 4			# for printing string to the screen	
	la	$a0, userInt		# load the address of userInt to the a0 register
	syscall 		
	
	li	$v0, 5			# for reading integer from user
	syscall				# reads the integer into v0 register
	move	$t1, $v0		# moves the integer to s0 register from v0 register
	
	li	$v0, 4			# for printing string to the screen	
	la	$a0, result		# load the address of result to the a0 register
	syscall 	
	
	beq 	$t1, $zero, isZero	# if user input equals to zero go to isZero section
	j fibo				# (else) jump to fibo section
fibo:
	sle 	$t2, $t0, $t1		# if loop counter less then or equal to user input(n) set t2 register to 1 otherwise 0
	beq 	$t2, $zero, continue	# if t2 register is zero (means loop counter is now bigger than user input) jump to continue
	move	$t3, $s0		# if program will not jump to continue, save fib0 to t3 register (as temp)
	move 	$s0, $s1		# make fib0 = fib1
	add	$s1, $s1, $t3		# fib1 = fib1+temp
	addi	$t0, $t0, 1		# increment loop counter
	j fibo				# jump to fibo section again
continue:				# after loop counter passes user input,
	li 	$v0, 1			# to print integer to screen
	move 	$a0, $s1		# take s1 (fib1) and move to a0
	syscall				# print fib1
	j exit				# jump to exit section
isZero:					# if user input(n) equals to zero
	li 	$v0, 1
	move 	$a0, $zero		# put zero in a0 register
	syscall				# print 0 to screen as output
	j exit				# jump to exit
exit:
	li	$v0, 10			# terminates program
	syscall
