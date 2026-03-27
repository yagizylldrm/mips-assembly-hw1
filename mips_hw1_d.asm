# expression 'd' using the methods

.data
d1: .word -30
d2: .word -10
d3: .word -8
d4: .word -12
d5: .word 25
res: .word 0

.text
main:
	# method 1
	addi $8, $0, 0xffffffe2
	addi $9, $0, 0xfffffff6
	add $10, $8, $9
	addi $11, $0, 0xfffffff8
	addi $12, $0, 0xfffffff4
	sub $13, $11, $12
	addi $14, $0, 0x00000019
	add $15, $13, $14
	sub $16, $10, $15
	
	# method 2
	li $t0, -30
	li $t1, -10
	add $t2, $t0, $t1
	li $t3, -8
	li $t4, -12
	sub $t5, $t3, $t4
	li $t6, 25
	add $t7, $t5, $t6
	sub $s0, $t2, $t7
	
	# method 3
	lui $1, 0x1001
	lw $8, 0($1)
	lw $9, 4($1)
	add $10, $8, $9
	lw $11, 8($1)
	lw $12, 12($1)
	sub $13, $11, $12
	lw $14, 16($1)
	add $15, $13, $14
	sub $16, $10, $15
	sw $16, 20($1)
	
	# method 4
	lw $t0, d1
	lw $t1, d2
	add $t2, $t0, $t1
	lw $t3, d3
	lw $t4, d4
	sub $t5, $t3, $t4
	lw $t6, d5
	add $t7, $t5, $t6
	sub $s0, $t2, $t7
	sw $s0, res
	
	li $v0, 10
	syscall