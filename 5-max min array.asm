# Title: max min array
# Author: Arda Demir
# Date: 06-05-2025
# Description: receives an array of floating point numbers with length n as arguments and returns the maximum and minimum of the array
# Input: a array with n floating-point number
# Output: minimum and maximum values of array values
################### Data segment ##################### 
.data 
array:		.float		1.1, 3.5, -3.9, 7.4, 5.5, 2.4, -9.9
max:		.asciiz		"Max: "
min:		.asciiz		"\nMin: "
################### Code segment ##################### 
.text
main:
	la	$a1, array	# load array address
	li	$a2, 7		# load number of array elements to a register
	
	jal 	arrayFunc	# call the function
		
	li	$v0, 4		# for printing string to the screen	
	la	$a0, max	# load the address of max to the a0 register
	syscall 
	li	$v0, 2		# for printing a float number to the screen
	mov.s	$f12, $f1	# move floating-point integer (max) to register $f1
	syscall			# print the max value

	li	$v0, 4		# for printing string to the screen	
	la	$a0, min	# load the address of min to the a0 register
	syscall 
	li	$v0, 2		# for printing a float number to the screen
	mov.s	$f12, $f2	# move floating-point integer (min) to register $f1
	syscall			# print the min value
	
	li	$v0, 10		# terminates program
	syscall
arrayFunc:
	move	$t1, $a1	# copy the address of array to a temporary register $t1
	move	$t2, $a2	# copy element number of array to temporary register $t2
	li	$t0, 0		# index counter
	l.s	$f1, 0($t1)	# take first element of array as max, initially
	l.s	$f2, 0($t1)	# take first element of array as min, initially
	addi	$t1, $t1, 4	# increment address value by 4 byte to point out next slot in the array
loop:
	beq	$t2, $t0, endloop	# if number of arrays element equals to loop counter, terminate loop and continue executing rest of the code
	l.s	$f3, 0($t1)	# take next element of array for controling with the previous one
toMaxCont:
	c.lt.s 	$f1, $f3	# control if the previous max value is less than new control value or not
	bc1f	toMinCont	# if the previous max still bigger than control value, jump to the section that controls for minimum
	mov.s	$f1, $f3	# if jump do not happened it means control value is bigger than previous max value, so assign new max value to $f1 register
toMinCont:
	c.lt.s	$f3, $f2	# control if the control value is less than the previous min value or not
	bc1f	continue	# if the previous min still smaller than control value, jump to rest of the code to restart loop with aligned values
	mov.s	$f2, $f3	# if jump do not happened it means control value is smaller than previous min value, so assign new min value to $f2 register
continue:
	addi	$t0, $t0, 1	# increment the loop counter by 1 
	addi	$t1, $t1, 4	# increment the address of array value by 4 to indicate new index in array
	j loop			# jump to loop label to restart loop
endloop:
	jr	$ra		#  AT THE END OF THE LOOP RETURN TO MAIN FUNCTION WITH the registers $f1 as the max value, $f2 as the min value
