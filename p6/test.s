	.data
__true: .asciiz "TRUE"
__false: .asciiz "FALSE"
__newline: .asciiz "\n"
	.text
	.text
	.globl main
main:		# METHOD ENTRY
	sw    $ra, 0($sp)
	# PUSH
	subu  $sp, $sp, 4
	sw    $fp, 0($sp)
	# PUSH
	subu  $sp, $sp, 4
	addu  $fp, $sp, 8
	.data
.L0:	.asciiz "Hello world!"
	.text
	la    $t0, .L0		# Load string address
	sw    $t0, 0($sp)	# PUSH
	subu  $sp, $sp, 4
	lw    $a0, 4($sp)	# POP
	addu  $sp, $sp, 4
	li    $v0, 4		# System call code for print_string
	syscall
	.data
.L1:	.asciiz "\n"
	.text
	la    $t0, .L1		# Load string address
	sw    $t0, 0($sp)	# PUSH
	subu  $sp, $sp, 4
	lw    $a0, 4($sp)	# POP
	addu  $sp, $sp, 4
	li    $v0, 4		# System call code for print_string
	syscall
_main_Exit:
	lw    $ra, 0($fp)
	move  $t0, $fp
	# save control link
	lw    $fp, -4($fp)
	# restore FP
	move  $sp, $t0
	# restore SP
	li    $v0, 10
	# load exit code for syscall
	syscall
	# only do this for main
