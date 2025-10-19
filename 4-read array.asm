# Title: read array
# Author: Arda Demir
# Date: 18-04-2025
# Description: reads n integer from user to array
# Input: an address of array($a0 register) and number of elements($a1 register)
# Output: an array with n elements
################### Data segment ##################### 
.data 
intInp:		.asciiz		"Enter an integer: "
################### Code segment ##################### 
.text
.globl read
read:
    	li 	$t1, 0  		# index value
    	move 	$t0, $a0  		# copy base address to temporary pointer
readloop:
	beq	$t1,$a1,end_read	# if index = n number, ends read loop
	li	$v0, 4			# for printing string to the screen	
	la	$a0, intInp		# load the address of intInp to the a0 register
	syscall 
	li	$v0, 5			# for reading a integer from user
	syscall				# reads the character into v0 register
	sw 	$v0, 0($t0)		# store $v0 value to Arrays base address
    	addiu 	$t0, $t0, 4		# add 4 to base arrays address to point out one after base address
    	addiu 	$t1, $t1, 1		# increment loop counter
    	j 	readloop		# jump back to readloop
end_read:
    	jr $ra				# return to return address
    	
