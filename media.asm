.data
input1: .asciz "qntd notas: \n"
input2: .asciz "nota: \n"
print: .asciz "media = "
.text

	li a7, 4
	la a0, input1 
	ecall #qnts notas

	li a7, 5
	ecall 
	mv t0, a0 #recebe qnts notas e guarda em t0
	li s3, 1
	blt t0, s3, corrige
	jal inicializa
corrige:
	li t0, 1 #impede divisao por zero
inicializa:
	li s0, 0 #int i = 0
	li t2, 0
	
for:	
	li a7, 4
	la a0, input2
	ecall #nota
	
	li a7, 5
	ecall
	mv t1, a0 #recbe a nota e move para t1
	
	add t2, t2, t1 # t2 = t2 + t1
	addi s0, s0, 1 #i++
	
	blt s0, t0, for # i < N
	
	div s2, t2, t0 #s2 = t2/t0(+notas/qntd notas)

	li a7, 4
	la a0, print
	ecall # print(media = )

	li a7, 1
	mv a0, s2
	ecall #resultado	