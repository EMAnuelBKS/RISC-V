#a = $s0, b = $s1, c = $s2, d = $s3, e = $s4, f = $s5.

#e = (a ? (b ? c))
sub t0, s1, s2
sub s4, s0, t0

#a = b[15] ? c ( cada elemeto ocupa 4bytes, logo o 15° esta delocado 60)
lw t0, 60(s1)    # t0 = b[15]  (carrega o 15º elemento do vetor b)
sub s0, t0, s2   # a = t0 - c  (faz a subtração e guarda em a)

#b = a[5] + c[3]
lw t0, 20(s0)
lw t1, 12(s2)
add s1, t0, t1