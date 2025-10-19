# Title: basic math2
# Author: Arda Demir
# Date: 11-03-2025
# Description: ask the user to enter two integers A and B and then display the result of computing the expression: A + 2B - 5
# Input: two integers from the user
# Output: the result of A + 2B -5 (A and B are the integers taken from user)
################### Data segment ##################### 
.data 
firstInt:	.asciiz		"Enter first integer value: "
secondInt:	.asciiz 	"Enter second integer value: "	
result:   	.asciiz 	"Result: "
################### Code segment ##################### 
.text
main:
	li	$v0, 4		# for printing string to the screen	
	la	$a0, firstInt	# load the address of firstInt to the a0 register
	syscall 		# print the firstInt
	
	li	$v0, 5		# for reading integer from user
	syscall			# reads the integer into v0 register
	move	$s0, $v0	# moves the integer to s0 register from v0 register
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, secondInt	# load the address of secondInt to the a0 register
	syscall			# print the secondInt
	
	li	$v0, 5		# for reading integer from user
	syscall			# reads the integer into v0 register
	move	$s1, $v0	# moves the integer to s0 register from v0 register
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, result	# load the address of str3 to the a0 register
	syscall			# print the str3
	
	li	$v0, 1		# for printing integer to screen
	sll 	$a0, $s1, 1	# shifts second integer to left one time in order to multiply it by 2 and stores it at a0 register
	add 	$a0, $a0, $s0	# sums first integer and newly stored 2*second integer
	addi 	$a0, $a0, -5	# finally substract -5 from A+2B
	syscall			

	li	$v0, 10		# terminates program
	syscall
