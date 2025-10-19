# Title: display bit position
# Author: Arda Demir
# Date: 12-03-2025
# Description: asks the user to enter and integer number and read it. Then ask user to enter a bit position (between 0 and 31) and display the value of that bit
# Input: a integer value from user and a bit position integer (between 0 to 31)
# Output: bit position integer
################### Data segment ##################### 
.data 
inputNum:   	.asciiz 	"Please enter a number: "
inputPos:   	.asciiz 	"Please enter desired bit position: "
output:   	.asciiz 	"\nOutput: "
################### Code segment ##################### 
.text
main:
	li	$v0, 4			# for printing string to the screen	
	la	$a0, inputNum		# load the address of inputNum to the a0 register
	syscall 
	
	li	$v0, 5			# for reading integer from the user	
    	syscall 
    	move	$s0, $v0		# store entered integer to s0 register because v0 register constantly changing in order to perform different operations
    	
    	j wantPos
    	
wantPos:				# section that we ask for bit position
    	li	$v0, 4	
	la	$a0, inputPos		# load the address of inputPos to the a0 register
	syscall 
	
	li	$v0, 5			# for reading integer from the user	
    	syscall 
    	move	$s1, $v0		# save desired bit position to register s1		
	
	blt 	$s1, $zero, wantPos	# if bit position is less than 0, go back and ask again
	li	$t1, 32
	slt	$t0, $s1, $t1		# if inputted bit position value less then 32 than t0 is set to 1 which means input value is valid to continue
	beq	$t0, $zero, wantPos	# if t0 equals to 0 it measn previous check failed so, go back and ask again
	
	j continue			# if both checks completed without a problem program will come here and jump to continue label
	
continue:
	srlv	$s2, $s0, $s1		# shift right, users input to desired bit positions times
	andi	$s3, $s2, 1		# and mask least significant bit to extract it to s3 register
	
	li	$v0, 4			# for printing string to the screen	
	la	$a0, output		# load the address of output to the a0 register
	syscall
	
	li	$v0, 1			# for printing integer to the screen
	move	$a0, $s3		# prints extracted bit to the screen
    	syscall 
	
	li	$v0, 10			# terminates program
	syscall
	
