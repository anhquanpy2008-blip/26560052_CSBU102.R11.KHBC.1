
# Listing 5 - The class report (TN3 file)
# D = 2, M = 55 + 4 * 2 = 63

.data
classA: .word 72, 55, 90, 48, 63, 85, 39, 77, 60, 94
classB: .word 45, 81, 66, 50, 92, 38, 70, 59

hdrA:   .asciiz "== Class A ==\n"
hdrB:   .asciiz "== Class B ==\n"
mTot:   .asciiz "Total: "
mPass:  .asciiz "Passed: "
mSpr:   .asciiz "Spread: "
nl:     .asciiz "\n"

.text
.globl main
# MAIN
main:
    li   $v0, 4
    la   $a0, hdrA
    syscall

    la   $a0, classA
    addi $a1, $zero, 10
    addi $a2, $zero, 63
    jal  report

    li   $v0, 4
    la   $a0, hdrB
    syscall

    la   $a0, classB
    addi $a1, $zero, 8
    addi $a2, $zero, 63
    jal  report

    li   $v0, 10
    syscall

# REPORT
# report(addr, n, mark)

report:
    addi $sp, $sp, -16
    sw   $ra, 12($sp)
    sw   $s0, 8($sp)
    sw   $s1, 4($sp)
    sw   $s2, 0($sp)

    add  $s0, $a0, $zero    # Keep addr
    add  $s1, $a1, $zero    # Keep n
    add  $s2, $a2, $zero    # Keep mark

    # Calculate and print total
    jal  sum_array
    la   $a0, mTot
    add  $a1, $v0, $zero
    jal  show

    # Calculate and print passed students
    add  $a0, $s0, $zero
    add  $a1, $s1, $zero
    add  $a2, $s2, $zero
    jal  count_pass

    la   $a0, mPass
    add  $a1, $v0, $zero
    jal  show

    # Calculate and print spread
    add  $a0, $s0, $zero
    add  $a1, $s1, $zero
    jal  spread

    la   $a0, mSpr
    add  $a1, $v0, $zero
    jal  show

    # Restore saved registers
    lw   $s2, 0($sp)
    lw   $s1, 4($sp)
    lw   $s0, 8($sp)
    lw   $ra, 12($sp)
    addi $sp, $sp, 16
    jr   $ra



# SUM_ARRAY
# Returns total in $v0

sum_array:
    addi $v0, $zero, 0
    addi $t0, $zero, 0

sum_loop:
    slt  $t1, $t0, $a1
    beq  $t1, $zero, sum_end

    sll  $t2, $t0, 2
    add  $t2, $t2, $a0
    lw   $t3, 0($t2)

    add  $v0, $v0, $t3

    addi $t0, $t0, 1
    j    sum_loop

sum_end:
    jr   $ra



# COUNT_PASS
# Returns number of scores >= mark

count_pass:
    addi $v0, $zero, 0
    addi $t0, $zero, 0

pass_loop:
    slt  $t1, $t0, $a1
    beq  $t1, $zero, pass_end

    sll  $t2, $t0, 2
    add  $t2, $t2, $a0
    lw   $t3, 0($t2)

    slt  $t1, $t3, $a2
    bne  $t1, $zero, pass_next

    addi $v0, $v0, 1

pass_next:
    addi $t0, $t0, 1
    j    pass_loop

pass_end:
    jr   $ra



# SPREAD - Listing 4
# Returns largest - smallest

spread:
    addi $sp, $sp, -16
    sw   $ra, 12($sp)
    sw   $s0, 8($sp)
    sw   $a0, 4($sp)
    sw   $a1, 0($sp)

    jal  max_array
    add  $s0, $v0, $zero    # Keep largest in $s0

    lw   $a0, 4($sp)
    lw   $a1, 0($sp)

    jal  min_array
    sub  $v0, $s0, $v0

    lw   $s0, 8($sp)
    lw   $ra, 12($sp)
    addi $sp, $sp, 16
    jr   $ra



# MAX_ARRAY
# Returns largest in $v0

max_array:
    lw   $v0, 0($a0)
    addi $t0, $zero, 1

max_loop:
    slt  $t1, $t0, $a1
    beq  $t1, $zero, max_end

    sll  $t2, $t0, 2
    add  $t2, $t2, $a0
    lw   $t3, 0($t2)

    slt  $t1, $v0, $t3
    beq  $t1, $zero, max_next

    add  $v0, $t3, $zero

max_next:
    addi $t0, $t0, 1
    j    max_loop

max_end:
    jr   $ra



# MIN_ARRAY
# Returns smallest in $v0

min_array:
    lw   $v0, 0($a0)
    addi $t0, $zero, 1

min_loop:
    slt  $t1, $t0, $a1
    beq  $t1, $zero, min_end

    sll  $t2, $t0, 2
    add  $t2, $t2, $a0
    lw   $t3, 0($t2)

    slt  $t1, $t3, $v0
    beq  $t1, $zero, min_next

    add  $v0, $t3, $zero

min_next:
    addi $t0, $t0, 1
    j    min_loop

min_end:
    jr   $ra



# SHOW
# Prints message and integer

show:
    li   $v0, 4
    syscall

    add  $a0, $a1, $zero
    li   $v0, 1
    syscall

    la   $a0, nl
    li   $v0, 4
    syscall

    jr   $ra
