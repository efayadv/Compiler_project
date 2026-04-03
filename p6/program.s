	.data
__true: .asciiz "TRUE"
__false: .asciiz "FALSE"
__newline: .asciiz "\n"
	.text
main:
	subu  $sp, $sp, 8		# Start of function
	sw    $fp, 4($sp)	# Save frame pointer
	sw    $ra, 0($sp)	# Save return address
	addu  $fp, $sp, 8		# Set up frame pointer
	li    $t0, 6		# Load integer literal
	sw    $t0, 0($sp)	# PUSH
	subu  $sp, $sp, 4
	lw    $a0, 4($sp)	# POP
	addu  $sp, $sp, 4
	li    $v0, 1		# System call code for print_int
	syscall
	la    $a0, __newline		# Load address of newline
	li    $v0, 4		# System call code for print_string
	syscall
_main_epilogue:		# Function epilogue
	lw    $ra, 0($sp)	# Restore return address
	lw    $fp, 4($sp)	# Restore frame pointer
	addu  $sp, $sp, 8		# Pop stack frame
	li    $v0, 10		# Exit syscall
	syscall
