.data
print:	.asciz "o resultado de f eh: \n"


.text

# 1. g = 3
li s0, 3        # g = 3

# 2. h = 5
li s1, 5        # h = 5

# 3. i = 2
li s2, 2        # i = 2

# 4. j = 1
li s3, 1        # j = 1

# 5. f = (g + h) - (i + j)
add t0, s0, s1  # t0 = g + h
add t1, s2, s3  # t1 = i + j
sub s4, t0, t1  # f = (g + h) - (i + j)

#imprime resultado de f
li a7, 4
la a0, print
ecall

#imprime o numero
li a7, 1
mv a0, s4
ecall

li s0, 1
li s1, 0

for:
	add s1, s1, s0
	addi s0, s0, 1 #i++	
	
	li t0, 4
	blt s0,t0, for

li a7, 1
mv a0, s1
ecall

li a7, 10
ecall