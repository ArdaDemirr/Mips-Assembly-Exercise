# Title: convert to hexa
# Author: Arda Demir
# Date: 14-03-2025
# Description: user enters an integer value, programs outputs its hexadecimal value
# Input: integer from user
# Output: hexademical of that number
################### Data segment ##################### 
.data 
userInt:	.asciiz		"Enter integer value: "
result:   	.asciiz 	"Its hexadecimal value is: "
################### Code segment ##################### 
.text
main:
	li	$v0, 4		# for printing string to the screen	
	la	$a0, userInt	# load the address of userInt to the a0 register
	syscall 		
	
	li	$v0, 5		# for reading integer from user
	syscall			# reads the integer into v0 register
	move	$s0, $v0	# moves the integer to s0 register from v0 register
	
	li	$v0, 4		# for printing string to the screen	
	la	$a0, result	# load the address of result to the a0 register
	syscall
	
	li $v0, 34		# for printing integer
	move $a0, $s0		# print hexadecimal of it by using syscall 34 (i think now it is time for syscall 34)
	syscall

	li	$v0, 10		# terminates program
	syscall
