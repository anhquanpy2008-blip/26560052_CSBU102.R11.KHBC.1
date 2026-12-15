        .data
code:   .word 0x8E09FFFC        # the machine code to decode
mOp:    .asciiz "op    = "
mRs:    .asciiz "rs    = "
mRt:    .asciiz "rt    = "
mRd:    .asciiz "rd    = "
mFun:   .asciiz "funct = "
mImm:   .asciiz "imm   = "
nl:     .asciiz "\n"
        .text
        .globl main
main:
        la   $t0, code
        lw   $s0, 0($t0)        # $s0 = the 32-bit machine code
        srl  $a1, $s0, 26       # op: bits 31-26
        la   $a0, mOp
        jal  show
        srl  $a1, $s0, 21       # rs: bits 25-21
        andi $a1, $a1, 31       # keep 5 bits
        la   $a0, mRs
        jal  show
        srl  $a1, $s0, 16       # rt: bits 20-16 of $s0
        andi $a1, $a1, 31       # keep 5 bits
        la   $a0, mRt
        jal  show
        srl  $a1, $s0, 11       # rd: bits 15-11 of $s0
        andi $a1, $a1, 31       # keep 5 bits
        la   $a0, mRd
        jal  show
        andi $a1, $s0, 63       # funct: bits 5-0 of $s0 (no shift needed)
        la   $a0, mFun
        jal  show
        andi $a1, $s0, 0xFFFF   # imm: bits 15-0 of $s0 (no shift needed)
        sll  $a1, $a1, 16       # sign-extend 16-bit immediate to 32 bits
        sra  $a1, $a1, 16
        la   $a0, mImm
        jal  show
        li   $v0, 10
        syscall

# show(msg = $a0, value = $a1): prints the message, the value and a new line
show:
        li   $v0, 4
        syscall
        li   $v0, 1
        add  $a0, $a1, $zero
        syscall
        li   $v0, 4
        la   $a0, nl
        syscall
        jr   $ra
