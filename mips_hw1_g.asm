# expression 'g' using the methods

.data
g1: .word 18
g2: .word 12
g3: .word 22
g4: .word 8
g5: .word 14
g6: .word 6
res: .word 0

.text
main:
        # method 1
        addi $8, $0, 0x00000012
        addi $9, $0, 0x0000000c
        addi $10, $0, 0x00000016
        addi $11, $0, 0x00000008
        addi $12, $0, 0x0000000e
        addi $13, $0, 0x00000006
        or $14, $8, $9
        nor $14, $14, $0
        nor $15, $12, $0
        and $15, $15, $13
        nor $15, $15, $0
        xor $12, $10, $11
        or $15, $12, $15
        and $16, $14, $15

        # method 2
        li $t0, 18
        li $t1, 12
        li $t2, 22
        li $t3, 8
        li $t4, 14
        li $t5, 6
        or $t6, $t0, $t1
        not $t6, $t6
        not $t7, $t4
        and $t7, $t7, $t5
        not $t7, $t7
        xor $t8, $t2, $t3
        or $t7, $t8, $t7
        and $s0, $t6, $t7

        # method 3
        lui $1, 0x1001
        lw $8, 0($1)
        lw $9, 4($1)
        lw $10, 8($1)
        lw $11, 12($1)
        lw $12, 16($1)
        lw $13, 20($1)
        or $14, $8, $9
        nor $14, $14, $0
        nor $15, $12, $0
        and $15, $15, $13
        nor $15, $15, $0
        xor $12, $10, $11
        or $15, $12, $15
        and $16, $14, $15
        sw $16, 24($1)

        # method 4
        lw $t0, g1
        lw $t1, g2
        lw $t2, g3
        lw $t3, g4
        lw $t4, g5
        lw $t5, g6
        or $t6, $t0, $t1
        not $t6, $t6
        not $t7, $t4
        and $t7, $t7, $t5
        not $t7, $t7
        xor $t8, $t2, $t3
        or $t7, $t8, $t7
        and $s1, $t6, $t7
        sw $s1, res

        li $v0, 10
        syscall