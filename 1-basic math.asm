# Title: basic math
# Author: Arda Demir
# Date: 08-03-2025
# Description: executes the statement: s = (a + b) – (c + 101), where a, b, and c are user provided integer inputs, and s is computed and printed as an output
# Input: three integer values from user
# Output: a result integer that equals to s = (a + b) – (c + 101)

################# QUESTION ANSWERS ########################################################################
# 	A)Suppose the user enters a = 5, b = 10, and c = -30, what is the expected value of s? 
#		answer: the expected value is s=(5+10) - (-30+101)	s=-56

#	B)Which instruction in your program computed the value of s and which register is used?
#		answer: addu,addui and subu instructions used for finding the value of s and it is stored at t0 register (also used t0,t1,t2)

#	C)What is the address of this instruction in memory? 
#		answer:	0x0040005c is the address of the instruction subu

#	D)Put a breakpoint at this instruction and write the value of the register used for computing s in decimal and hexadecimal. 
#		answer:	decimal: t0:15 , t2:71		hexademical: t0: 0x0000000f , t1: 0x00000047

################### Data segment ##########################################################################
.data 

firstInput:	.asciiz		"Enter first integer: "
secondInput:	.asciiz		"Enter second integer: "
thirdInput:	.asciiz		"Enter third integer: "
result:		.asciiz 	"Result is: "

################### Code segment ##################### 
.text

main:
	li	$v0, 4			# for printing string to the screen	
	la	$a0, firstInput		# load the address of firstInput to the a0 register
	syscall 			# prints the firstInput which is located at the a0 register
	
	li	$v0, 5			# for reading integer from user	
	syscall				# reads the integer, saves to v0 register
	move $t0, $v0			# move the first integer to temporary register (t0) from v0 (we will need v0 again thats why we are saving its data)
	
	li	$v0, 4			# for printing string to the screen	
	la	$a0, secondInput	# load the address of secondInput to the a0 register
	syscall 			# prints the secondInput which is located at the a0 register
	
	li	$v0, 5			# for reading integer from user	
	syscall				# reads the integer, saves to v0 register
	move 	$t1, $v0		# move the second integer to temporary register (t1) from v0 (we will need v0 again thats why we are saving its data)
	
	li	$v0, 4			# for printing string to the screen	
	la	$a0, thirdInput		# load the address of thirdInput to the a0 register
	syscall 			# prints the thirdInput which is located at the a0 register
	
	li	$v0, 5			# for reading integer from user	
	syscall				# reads the integer, saves to v0 register
	move 	$t2, $v0		# move the third integer to temporary register (t2) from v0 (we will need v0 again thats why we are saving its data)
	
	addu	$t0, $t0, $t1		# sums up the first and second integer, stored at t0 register
	addiu	$t1, $t2, 101		# sums up third integer with 101, stored at t1 register
	subu	$t0, $t0, $t1		# subtract two register value to find the final result
	
	li	$v0, 4			# for printing string to the screen	
	la	$a0, result		# load the address of result to the a0 register
	syscall 			# prints the result which is located at the a0 register
	
	li	$v0, 1			# for printing integer to the screen
	move	$a0, $t0		# take the value from t0 and put it into a0 for printing
	syscall				# prints result

	li	$v0, 10			# terminates program
	syscall
