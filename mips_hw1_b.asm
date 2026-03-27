# expression 'b' using the methods

.data
b1: .word 150
b2: .word 60
b3: .word 45
b4: .word 15
res: .word 0

.text
main:
	# method 1
	addi $8, $0, 0x00000096
	addi $9, $0, 0x0000003c
	addi $10, $0, 0x0000002d
	addi $11, $0, 0x0000000f
	sub $12, $8, $9
	sub $13, $12, $10
	sub $16, $13, $11
	
	# method 2
	li $t0, 150
	li $t1, 60
	li $t2, 45
	li $t3, 15
	sub $t4, $t0, $t1
	sub $t5, $t4, $t2
	sub $s0, $t5, $t3
	
	# method 3
	lui $1, 0x1001
	lw $8, 0($1)
	lw $9, 4($1)
	lw $10, 8($1)
	lw $11, 12($1)
	sub $12, $8, $9
	sub $13, $12, $10
	sub $16, $13, $11
	sw $16, 16($1)
	
	# method 4
	lw $t0, b1
	lw $t1, b2
	lw $t2, b3
	lw $t3, b4
	sub $t4, $t0, $t1
	sub $t5, $t4, $t2
	sub $s0, $t5, $t3
	sw $s0, res

	li $v0, 10
	syscall
