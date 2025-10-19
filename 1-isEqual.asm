# Title: isEqual
# Author: Arda Demir
# Date: 07-03-2025
# Description: inputs two integer values. The program should output equal if the two integers are equal. Otherwise, it should output not equal
# Input: two integer values from user
# Output: a string that prints either "equal" or "not equal" depending on the state

################### Data segment ##################### 
.data 

firstInput:	.asciiz		"Enter first integer: "
secondInput:	.asciiz		"Enter second integer: "
equal:		.asciiz 	"Equal\n"	
notEqual:	.asciiz 	"Not Equal\n"	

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
	move $t1, $v0			# move the first integer to temporary register (t1) from v0 (we will need v0 again thats why we are saving its data)
	
	beq $t0, $t1, success		# if the values that ve save to t0 and t1 register are equal then program will jump to success section
	bne $t0, $t1, fail		# if the values that ve save to t0 and t1 register are not equal then program will jump to fail section
success:
	li	$v0, 4			# for printing string to the screen	
	la	$a0, equal		# load the address of equal to the a0 register
	syscall 			# prints the equal which is located at the a0 register
	j exit				# jump to exit
fail:
	li	$v0, 4			# for printing string to the screen	
	la	$a0, notEqual		# load the address of notEqual to the a0 register
	syscall 			# prints the notEqual which is located at the a0 register
	j exit				# jump to exit
exit:	
	li	$v0, 10			# terminates program after branch control
	syscall
