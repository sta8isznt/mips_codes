.data
array: .word 7, 2, 9, 4, 3    # test array
size:  .word 5                  # array size

.text
.globl main                     # tell SPIM that 'main' is the entry point

main:
    la   $a0, array             # $a0 = &array[0]
    lw   $a1, size              # $a1 = size (5)
    jal  min                    # call min(array, size)
    
    move $a0, $v0               # move return value to $a0 for printing
    li   $v0, 1                 # syscall: print_int
    syscall

    li   $v0, 10                # syscall: exit
    syscall

# $a0 -> *array, $a1 -> size
# i -> $t0, minimum -> $t1, final minimum -> $v0
min:
    addi $t0, $zero, 1      # i = 1
    lw $t1, 0($a0)          # minimum = array[0]
loop:
    slt $t2, $t0, $a1       # set t2 -> 1 if i < size
    beq $t2, $zero, exit    # Exit the loop if i > size
    sll $t5, $t0, 2         # $t5 = i * 4
    add $t3, $t5, $a0       # $t3 = &array[i]
    lw $t4, 0($t3)          # $t4 = array[i]
    slt $t2, $t4, $t1       # set $t2 -> 1 if array[i] < minimum
    beq $t2, $zero, if_end  # if $t2 = 0 go to if_end label
    add $t1, $t4, $zero     # minimum = array[i]
if_end:
    addi $t0, $t0, 1        # i = i + 1
    j loop                  # loop again
exit:
    add $v0, $t1, $zero
    jr $ra
