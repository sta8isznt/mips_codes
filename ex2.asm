# x -> $a0
# bit -> $t0
# We can observe that a0 does not need to be stored in stack!  

BitCount:
    addi $sp, $sp, -8   # Make space in the stack for 2 items
    sw $ra, 4($sp)      # Save the return address in stack
    beq $a0, $zero, base_case # If x == 0 go to base_case
    andi $t0, $a0, 1    # bit = x & 1
    sw $t0, 0($sp)      # store bit in stack
    srl $a0, $a0, 1     # x = x >> 1
    jal BitCount        # recursive call
    lw $t0, 0($sp)      # load bit and return address
    lw $ra, 4($sp)
    add $v0, $t0, $v0   # return bit + BitCount(x >> 1)
    addi $sp, $sp, 8    # adjust stack
    jr $ra
base_case:
    addi $v0, $zero, 0  # return 0
    lw $ra, 4($sp)      # retrieve return address
    addi $sp, $sp, 8    # pop 2 items from stack
    jr $ra