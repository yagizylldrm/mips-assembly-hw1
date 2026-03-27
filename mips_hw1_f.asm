# expression 'f' using the methods

.data
f1: .word 45
f2: .word 25
f3: .word 10
f4: .word 2
res: .word 0

.text
main:
	# method 1
	addi $8, $0, 0x0000002d
	addi $9, $0, 0x00000019
	addi $10, $0, 0x0000000a
	addi $11, $0, 0x00000002
	and $12, $8, $9
	nor $13, $10, $0
	or $14, $13, $11
	xor $16, $12, $14
	
	# method 2
	li $t0, 45
	li $t1, 25
	li $t2, 10
	li $t3, 2
	and $t4, $t0, $t1
	not $t5, $t2
	or $t6, $t5, $t3
	xor $s0, $t4, $t6
	
	# method 3
	lui $1, 0x1001
	lw $8, 0($1)
	lw $9, 4($1)
	lw $10, 8($1)
	lw $11, 12($1)
	and $12, $8, $9
	nor $13, $10, $0
	or $14, $13, $11
	xor $16, $12, $14
	sw $16, 16($1)
	
	# method 4
	lw $t0, f1
	lw $t1, f2
	lw $t2, f3
	lw $t3, f4
	and $t4, $t0, $t1
	not $t5, $t2
	or $t6, $t5, $t3
	xor $s0, $t4, $t6
	sw $s0, res
	
	li $v0, 10
	syscall