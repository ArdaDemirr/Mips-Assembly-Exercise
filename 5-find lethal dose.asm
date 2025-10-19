# Title: find lethal dose
# Author: Arda Demir
# Date: 06-05-2025
# Description: inputs an individual's weight in pounds and outputs the number of cans of Energy Drink that would kill them 50% of the time
# Input: a floating-point number as weight of a person
# Output: the number of cans of Energy Drink that would kill them 50% of the time
################### Data segment ##################### 
.data 
fInput:			.asciiz		"Enter the weight of person (in pounds): "
output:			.asciiz		"the number of cans: "
poundsToKgRatio:	.float		0.45359237			# pound to kg conversion ratio, 1 pounds = 0.45359237 kg
lethalDoseForKg:	.float		200.0				# lethal dose amound in mg for each kilograms
oneCansMg:		.float		160.0				# one can contains 160 mg
################### Code segment ##################### 
.text
main:
	l.s 	$f1, poundsToKgRatio	# load ratio value to $f1 register
	l.s	$f2, lethalDoseForKg	# load lethal dose value to $f2 register 
	l.s	$f3, oneCansMg		# load the mg value of a can contains to $f3 register
		
	li	$v0, 4			# for printing string to the screen	
	la	$a0, fInput		# load the address of fInput to the a0 register
	syscall 
	
	li	$v0, 6			# for reading a float number from user
	syscall				# reads the character into f0 register
	mov.s	$f4, $f0		# move floating-point integer to register $f4
	
	mul.s	$f5, $f4, $f1		# input(pounds) * kg ratio = persons weight in kg
	mul.s	$f5, $f5, $f2		# persons weight in kg * lethal dose value for each kilo = total needed dose for persons weight
	div.s	$f12, $f5, $f3		# divide needed weight in mg to the value of one cans mg to find the can number and put it to $f12 register to direct printing
	
	li	$v0, 4			# for printing string to the screen	
	la	$a0, output		# load the address of output to the a0 register
	syscall 
	
	li	$v0, 2			# for printing a float number to the screen
	syscall			

	li	$v0, 10			# terminates program
	syscall
