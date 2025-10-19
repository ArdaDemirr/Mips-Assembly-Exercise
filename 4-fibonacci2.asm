# Title: fibonacci 2 
# Author: Arda Demir
# Date: 18-04-2025
# Description: computes the nth element in the Fibonacci sequence
# Input: an integer
# Output: fibonacci sequence of n
################### Data segment ##################### 
.data 
intInp:		.asciiz		"Enter an integer: "
output:		.asciiz		"Output: "
################### Code segment ##################### 
.text
main:
	li      $v0, 4			# for printing string to the screen	
    	la  	$a0, intInp		# load the address of intOutput to the a0 register
    	syscall
    	
    	li	$v0, 5			# for reading an integer from the user
    	syscall
    	move	$a1,$v0			# move the integer taken from user to a1 register
    	
    	jal fibonacci			# jump to fibonacci section
    	
    	li      $v0, 4			# for printing string to the screen	
    	la  	$a0, output		# load the address of output to the a0 register
    	syscall
    	
    	li	$v0, 1			# for printing an integer to the screen
    	move	$a0,$a1			# move the value returned from function which is stored in $a1 register to $a0 register
    	syscall
    	
    	li $v0, 10			# terminates the program
	syscall
fibonacci:
	slti	$t3,$a1,2		# set $t3 1 if $a1 less than 2
	bne	$t3,$zero,end_loop	# if $t3 is not equal to zero means $a1 is less than 2 so, go to end_loop section
	li	$t0,2			# loop counter - starts from 2 because we already know the first two elements so its kinda like programs starts after 2 loops
	li	$t1,0			# set $t1 register as 0
	li	$t2,1			# set $t2 register as 1
loop:
	beq	$t0,$a1,end_loop	# if loop counter equals to integer taken from user, go to end_loop section 
	move	$t3,$t2			# save $t2 registers value to a temporary register $t3
	add	$t2,$t2,$t1		# $t2 = $t2+$t1
	move	$t1,$t3			# now set $t1 register to saved register $t3  (actually it is like we move $t2's old value to $t1)
	addi	$t0,$t0,1		# increments loop counter
	j 	loop			# jump back to loop section
end_loop:
	move	$a1,$t2			# move final value which is stored in $t2 register to $a1 register
	jr	$ra			# RETURN
