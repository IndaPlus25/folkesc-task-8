
# * multiplication.c
# * - Reference file for subassignment "Lower level => Higher level"
# * 
# * Author: Tobias Hansson <tohanss@kth.se>, Viola Söderlund <violaso@kth.se>
# * 
# * Last updated: 2024-11-02
# * Dmitry Chirin <dmitryc@kth.se> added a main function

#include <stdio.h>

# * Multiply given factors using addition.
# * @return The product of the multiplication of the factors a and b.
# */
#int multiply(int a, int b) {
#    int i, sum = 0;
#    for (i = 0; i < a; i++)
#        sum += b;
#    return sum;
#}

# * Calculate faculty using addition.
# * @return The facorial of n.
# */
#int faculty(int n) {
#    int i, fac = 1;
#    for (i = n; i > 1; i--)
#        fac = multiply(fac, i);
#    return fac;
#}

# * Main function to test multiply and facutly functions
# */
#int main() {
#    // a * b = 221
#    printf("13 * 17 = %d\n", multiply(13, 17));
#    // 7! = 5040
#    printf("7! = %d\n", faculty(7));
#};
.data

mulText:	.asciz "13 * 17 = "
facultyText:	.asciz "7! = "
NL:		.asciz "\n"

.text

beq zero, zero, main

# only workes signed
multiply:
#int multiply(int a, int b) {
#    int i, sum = 0;
#    for (i = 0; i < a; i++)
#        sum += b;
#    return sum;
#}
	# only loop over the smaler number
	blt a1, a0, skipSwitch
	add t0, a0, zero
	add a0, a1, zero
	add a1, t0, zero
skipSwitch:
	
	#sum var t0
	add t0, zero, zero
	# i var t1
	add t1, zero, zero
multiplyLoop:
	beq t1, a1, multiplyendOfLoop
	add t0, t0, a0
	addi t1, t1, 1
	beq zero, zero, multiplyLoop
multiplyendOfLoop:
	add a0, t0, zero
	jalr zero, 0(ra)       # return to caller (jump to address in ra)
	
	
faculty:
#int faculty(int n) {
#    int i, fac = 1;
#    for (i = n; i > 1; i--)
#        fac = multiply(fac, i);
#    return fac;

	#PUSH(ra)
	addi sp, sp, -4
	sw ra, 0(sp)
	
	#PUSH(s0)
	addi sp, sp, -4
	sw s0, 0(sp)
	
	#PUSH(s1)
	addi sp, sp, -4
	sw s1, 0(sp)
	
	# int i = n
	add s0, zero, a0
	# int fac = 1
	addi t1 zero, 1
	# always one 
	addi, s1, zero, 1
facultyLoop:
	beq s0, s1, facultyEndOfLoop
	
	# call function
	add a0, s0, zero
	add a1, t1, zero
	jal ra, multiply
	add, t1, a0, zero
	
	addi s0, s0, -1
	beq, zero, zero, facultyLoop
facultyEndOfLoop:


	#POP(s1)
	lw s1, 0(sp)
	addi, sp, sp, 4
	#POP(s0)
	lw s0, 0(sp)
	addi, sp, sp, 4
	#POP(ra)
	lw ra, 0(sp)
	addi, sp, sp, 4
	
	add a0, t1, zero
	jalr zero, 0(ra)
	

main:
	
	# printf("13 * 17 = %d\n", multiply(13, 17));
	li a7, 4
	la a0, mulText
	ecall
	
	addi a0, zero, 13
	addi a1, zero, 17
	
	jal ra, multiply
	
	li      a7, 1 # print int
	ecall
	
	li a7, 4
	la a0, NL
	ecall
	
	# printf("7! = %d\n", faculty(7));
	
	li a7, 4
	la a0, facultyText
	ecall
	
	addi a0, zero, 7
	
	jal ra, faculty
	
	li      a7, 1 # print int
	#li      a0, 1000
	ecall
	
	li a7, 4
	la a0, NL
	ecall
	
	li   a7, 10      # exit
	ecall

