# Title: print reversed array
# Author: Arda Demir
# Date: 18-04-2025
# Description: prints an array of n integers in reversed order
# Input: an address of array and number of elements
# Output: arrays integers in reversed order
################### Data segment ##################### 
.data 
revOutput:	.asciiz		"Reversed Output: "
space:		.asciiz		" "
################### Code segment ##################### 
.text
.globl reversed
reversed:
	li	$t1, 0			# index value
	move 	$t0, $a0		# copy base address to temporary pointer
	add	$t2,$a1,-1		# calculate n-1 ($a1-1) and store it in temporary $t2 register
	sll	$t2,$t2,2		# multiply t2 by 4 by shifting it to left two times
	add	$t0,$t0,$t2		# add $t2 to base address of array $t0 to calculate the address of last item in array
	li	$v0, 4			# for printing string to the screen	
	la	$a0, revOutput		# load the address of revOutput to the a0 register
	syscall 
reversedloop:
	beq	$t1,$a1,end_reversed	# if index = n number, end read loop
	li	$v0, 1			# for printing a integer from user
	lw 	$a0, 0($t0)		# takes the integer from $t0 address adn puts it in $a0 register
	syscall				
	li      $v0, 4
    	la  	$a0, space		# prints a space between integers
    	syscall
    	addiu 	$t0, $t0, -4		# decrease base address of array by 4 to point out other integers address in the array ->( [i1,i2,i3] its like moving from i3 to i2)
    	addiu 	$t1, $t1, 1		# increment loop counter
    	j 	reversedloop
end_reversed:
	jr 	$ra			# return to caller
