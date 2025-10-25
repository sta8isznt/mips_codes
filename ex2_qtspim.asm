.data
msg:      .asciiz "Bit count of 19 is: "
newline:  .asciiz "\n"

.text
.globl main

main:
    li   $a0, 19        # Put the number 19 into parameter
    jal  BitCount       # Call the function
    move $t0, $v0       # save the result in t0, bc v0 is going to be used by syscall

    # print message
    li   $v0, 4         # Set v0 to 4 to print a string
    la   $a0, msg       # Pass the string as a parameter to syscall
    syscall

    # print result (restore saved result into $a0)
    move $a0, $t0       # Pass the result as a parameter to syscall
    li   $v0, 1         # Set v0 to 1 to print an integer
    syscall

    li $v0, 10          # Exit the programm
    syscall


# x   -> $a0
# bit -> $t0
# We don't need to store a0 to the stack! The info we want is stored in bit, so we will store bit in stack

BitCount:
    addi $sp, $sp, -8   # Make space in the stack for 2 items
    sw $ra, 4($sp)      # Save the return address in stack
    beq $a0, $zero, base_case # If x == 0 go to base_case
    andi $t0, $a0, 1    # bit = x & 1
    sw $t0, 0($sp)      # store bit in stack
    srl $a0, $a0, 1     # x = x >> 1
    jal BitCount        # recursive call
    lw $t1, 0($sp)      # load bit and return address
    lw $ra, 4($sp)
    add $v0, $t1, $v0   # return bit + BitCount(x >> 1)
    addi $sp, $sp, 8    # adjust stack
    jr $ra
base_case:
    addi $v0, $zero, 0  # return 0
    lw $ra, 4($sp)      # retrieve return address
    addi $sp, $sp, 8    # pop 2 items from stack
    jr $ra
