# expression 'c' using the methods

.data
c1: .word 15
c2: .word 25
c3: .word 9
c4: .word 4
c5: .word 2
res: .word 0

.text
main:
	# method 1
	addi $8, $0, 0x0000000f
	addi $9, $0, 0x00000019
	add $10, $8, $9
	addi $11, $0, 0x00000009
	addi $12, $0, 0x00000004
	add $13, $11, $12
	addi $14, $0, 0x00000002
	sub $15, $13, $14
	sub $16, $10, $15
	
	# method 2
	li $t0, 15
	li $t1, 25
	add $t2, $t0, $t1
	li $t3, 9
	li $t4, 4
	add $t5, $t3, $t4
	li $t6, 2
	sub $t7, $t5, $t6
	sub $s0, $t2, $t7
	
	# method 3
	lui $1, 0x1001
	lw $8, 0($1)
	lw $9, 4($1)
	add $10, $8, $9
	lw $11, 8($1)
	lw $12, 12($1)
	add $13, $11, $12
	lw $14, 16($1)
	sub $15, $13, $14
	sub $16, $10, $15
	sw $16, 20($1)
	
	# method 4
	lw $t0, c1
	lw $t1, c2
	add $t2, $t0, $t1
	lw $t3, c3
	lw $t4, c4
	add $t5, $t3, $t4
	lw $t6, c5
	sub $t7, $t5, $t6
	sub $s0, $t2, $t7
	sw $s0, res

	li $v0, 10
	syscall
