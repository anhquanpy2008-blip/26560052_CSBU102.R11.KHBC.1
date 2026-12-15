        .data
classA: .word 72, 55, 90, 48, 63, 85, 39, 77, 60, 94
mFail:  .asciiz "failed\n"
mPass:  .asciiz "passed\n"
        .text
        .globl main
main:
        la   $s0, classA        # $s0 = address of class A
        addi $s1, $zero, 5      # $s1 = bonus
        addi $s2, $zero, 63     # $s2 = pass mark: M = 55 + 4 * 2 = 63
        lw   $t1, 8($s0)        # old score: offset K = 4 * 2 = 8
        add  $t2, $t1, $s1      # new score = old score + bonus
        sw   $t2, 8($s0)        # store it back: offset K = 8
        slt  $t3, $t2, $s2      # $t3 = 1 if new score < M
        beq  $t3, $zero, passed
        la   $a0, mFail
        j    print
passed:
        la   $a0, mPass
print:
        li   $v0, 4
        syscall
        li   $v0, 10
        syscall
