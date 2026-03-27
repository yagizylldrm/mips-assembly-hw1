# expression 'a' using the methods

.data
a1: .word 12 
a2: .word 22
a3: .word 32
a4: .word 42 
res: .word 0

.text
main:
	# method 1
	addi $8, $0, 0x0000000c
	addi $9, $0, 0x00000016
	addi $10, $0, 0x00000020
	addi $11, $0, 0x0000002a
	add $12, $8, $9		# 12 + 22
	add $13, $10, $11	# 32 + 42
	add $16, $12, $13	# (12 + 22) + (32 + 42)
	
	# method 2
	li $t0, 12
	li $t1, 22
	li $t2, 32
	li $t3, 42
	add $t4, $t0, $t1
	add $t5, $t2, $t3
	add $s1, $t4, $t5
	
	# method 3
	lui $1, 0x1001
	lw $8, 0($1)
	lw $9, 4($1)
	lw $10, 8($1)
	lw $11, 12($1)
	add $12, $8, $9
	add $13, $10, $11
	add $16, $12, $13
	sw $16, 16($1)

	# method 4
	lw $t0, a1
	lw $t1, a2
	lw $t2, a3
	lw $t3, a4
	add $t4, $t0, $t1
	add $t5, $t2, $t3
	add $s1, $t4, $t5 
	sw $s1, res

	li $v0, 10
	syscall
