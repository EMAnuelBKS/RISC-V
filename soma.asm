.data
input1:    .asciz "numero 1: "     # String para pedir o primeiro número
input2:    .asciz "numero 2: "     # String para pedir o segundo número
resultado: .asciz " o resultado eh: \n"   # String para exibir antes da resposta

.text
# Exibe "numero 1: "
li a7, 4               # a7 = 4 -> chamada de sistema para imprimir string
la a0, input1          # a0 = endereço da string input1
ecall                  # chamada de sistema (print string)

# Lê primeiro número
li a7, 5               # a7 = 5 -> chamada de sistema para ler inteiro
ecall                  # chamada de sistema (read integer)
mv t0, a0              # move o valor lido (a0) para t0

# Exibe "numero 2: "
li a7, 4               # a7 = 4 -> chamada de sistema para imprimir string
la a0, input2          # a0 = endereço da string input2
ecall                  # chamada de sistema (print string)

# Lê segundo número
li a7, 5               # a7 = 5 -> chamada de sistema para ler inteiro
ecall                  # chamada de sistema (read integer)
mv t1, a0              # move o valor lido (a0) para t1

# Soma os dois números
add t2, t1, t0         # t2 = t1 + t0 (soma dos dois números)

# Exibe " a soma eh: "
li a7, 4               # a7 = 4 -> chamada de sistema para imprimir string
la a0, resultado       # a0 = endereço da string resultado
ecall                  # chamada de sistema (print string)

# Exibe o resultado da soma
li a7, 1               # a7 = 1 -> chamada de sistema para imprimir inteiro
mv a0, t2              # move o valor da soma (t2) para a0
ecall                  # chamada de sistema (print integer)
