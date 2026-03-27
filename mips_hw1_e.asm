# expression 'e' using the methods

.data
e1: .word -15
e2: .word 60
e3: .word 20
e4: .word 45
e5: .word 5
res: .word 0

.text
main:
    	# method 1
    	addi $8, $0, 0xfffffff1
    	addi $9, $0, 0x0000003c
    	addi $10, $0, 0x00000014
    	addi $11, $0, 0x0000002d
    	addi $12, $0, 0x00000005
    	sub $13, $11, $12
    	sub $14, $10, $13
    	sub $15, $9, $14
    	sub $16, $8, $15

    	# method 2
    	li $t0, -15
    	li $t1, 60
    	li $t2, 20
    	li $t3, 45
    	li $t4, 5
    	sub $t5, $t3, $t4
    	sub $t6, $t2, $t5
    	sub $t7, $t1, $t6
    	sub $s0, $t0, $t7

    	# method 3
    	lui $1, 0x1001
    	lw $8, 0($1)
    	lw $9, 4($1)
    	lw $10, 8($1)
    	lw $11, 12($1)
    	lw $12, 16($1)
    	sub $13, $11, $12
    	sub $14, $10, $13
    	sub $15, $9, $14
    	sub $16, $8, $15
    	sw $16, 20($1)

    	# method 4
    	lw $t0, e1
    	lw $t1, e2
    	lw $t2, e3
    	lw $t3, e4
    	lw $t4, e5
    	sub $t5, $t3, $t4
    	sub $t6, $t2, $t5
    	sub $t7, $t1, $t6
    	sub $s1, $t0, $t7
    	sw $s1, res
    	
    	li $v0, 10
    	syscall