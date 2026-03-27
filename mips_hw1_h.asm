# expression 'h' using the methods

.data
h1: .word 0x5a
h2: .word 0xff
h3: .word 0xc3
h4: .word 0x0f
h5: .word 0x0b
res: .word 0

.text
main:
        # method 1
        addi $8, $0, 0x0000005a
        addi $9, $0, 0x000000ff
        addi $10, $0, 0x000000c3
        addi $11, $0, 0x0000000f
        addi $12, $0, 0x0000000b
        and $13, $8, $9
        and $14, $10, $11
        xor $15, $14, $12
        or $16, $13, $15

        # method 2
        li $t0, 0x5a
        li $t1, 0xff
        li $t2, 0xc3
        li $t3, 0x0f
        li $t4, 0x0b
        and $t5, $t0, $t1
        and $t6, $t2, $t3
        xor $t7, $t6, $t4
        or $s0, $t5, $t7

        # method 3
        lui $1, 0x1001
        lw $8, 0($1)
        lw $9, 4($1)
        lw $10, 8($1)
        lw $11, 12($1)
        lw $12, 16($1)
        and $13, $8, $9
        and $14, $10, $11
        xor $15, $14, $12
        or $16, $13, $15
        sw $16, 20($1)

        # method 4
        lw $t0, h1
        lw $t1, h2
        lw $t2, h3
        lw $t3, h4
        lw $t4, h5
        and $t5, $t0, $t1
        and $t6, $t2, $t3
        xor $t7, $t6, $t4
        or $s1, $t5, $t7
        sw $s1, res

        li $v0, 10
        syscall