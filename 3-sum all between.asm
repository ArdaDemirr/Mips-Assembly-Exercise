# Title: sum all between
# Author: Arda Demir
# Date: 14-03-2025
# Description: user enters two integers: n1 and n2. Program sums up numbers between n1 and n2 (n1 and n2 included)
# Input: two integers from user
# Output: an integer that shows summation from n1 to n2 (both included)
################### Data segment ##################### 
.data 
firstInput:	.asciiz		"Enter first integer value: "
secInput:	.asciiz		"Enter second integer value: "
result:   	.asciiz 	"Output: "
################### Code segment ##################### 
.text
main:
	li	$v0, 4		# for printing string to the screen	
	la	$a0, firstInput	# load the address of firstInput to the a0 register
	syscall 		
	
	li	$v0, 5		# for reading integer from user
	syscall			# reads the integer into v0 register
	move	$s0, $v0	# moves the integer to s0 register from v0 register
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, secInput	# load the address of secInput to the a0 register
	syscall		
	
	li	$v0, 5		# for reading integer from user
	syscall			# reads the integer into v0 register
	move	$s1, $v0	# moves the integer to s0 register from v0 register
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, result	# load the address of result to the a0 register
	syscall
	# i am going to use: (n2 x (n2+1))/2 - (n1 x (n1+1))/2 +n1 to find result
	add	$t1, $s1, 1	# add one to second integer store it at t1 register
	add	$t0, $s0, 1	# add one to first integer store it at t0 register
	
	mult	$s1, $t1	# multiply n2 with n+2(which is t1) result will be in lo and we will not look for hi, lo will be enough
	mflo	$t4		# move lo to t4 register
	
	sra	$t4, $t4, 1	# shift t4 one position to right in order to divide it by 2  --> now we have: (n2 x (n2+1)) / 2
	
	mult	$s0, $t0	# multiply n1 with n+1(which is t0) result will be in lo and we will not look for hi, lo will be enough
	mflo	$t3		# move lo to t4 register
	
	sra	$t3, $t3, 1	# shift t3 one position to right in order to divide it by 2  --> now we have: (n1 x (n1+1)) / 2
	
	sub	$t5, $t4, $t3	# substract two parts --> (n2 x (n2+1))/2 - (n1 x (n1+1))/2
	add	$t5, $t5, $s0	# lastly add first integer again --> (n2 x ((n2+1)) / 2 - (n1 x (n1+1)) / 2) + n1  --> the final answer
	
	li $v0, 1		# for printing integer
	move $a0, $t5		# move final result to a0 in order to print it
	syscall

	li	$v0, 10		# terminates program
	syscall
