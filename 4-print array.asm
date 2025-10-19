# Title: print array
# Author: Arda Demir
# Date: 18-04-2025
# Description: prints an array of n integers
# Input: an address of array and number of elements
# Output: arrays integers
################### Data segment ##################### 
.data 
intOutput:	.asciiz		"\nOutput: "
space:		.asciiz		" "
newline:	.asciiz		"\n"
################### Code segment ##################### 
.text
.globl print
print:
	li	$t1,0			# index value
	move 	$t0, $a0		# copy base address to temporary pointer $t0
	li	$v0, 4			# for printing string to the screen	
	la	$a0, intOutput		# load the address of intOutput to the a0 register
	syscall 
printloop:
	beq	$t1,$a1,end_print	# if index = n number, end read loop
	li	$v0, 1			# for printing a integer from user
	lw 	$a0, 0($t0)		# take the integer that stored in the base address $t0 and put it in the $a0 register
	syscall				
	li      $v0, 4
    	la  	$a0, space		# print a space between integers
    	syscall
    	addiu 	$t0, $t0, 4		# add 4 to base address
    	addiu 	$t1, $t1, 1		# increment loop counter
    	j 	printloop		
end_print:
	li      $v0, 4
    	la  	$a0, newline		# prints a newline to prevent bad output display
    	syscall
    	jr 	$ra			# return back to caller
