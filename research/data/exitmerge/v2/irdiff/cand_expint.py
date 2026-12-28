# cand_expint.py > cand_expint.txt -- the expint candidate inputs (n, x) (exitwide helper 2026-12-22): a grid n in -300..300,
# x in -80..80, extreme n with x in -80..80, extreme x with n in -300..300 step 7 and the extreme n. ubf_expint.c keeps the
# ones on which the C is UB-free (def_expint.txt: 35466 of 100579).
c = []
for n in range(-300, 301):
    for x in range(-80, 81): c.append((n, x))
ext_n = [-2147483648, -2147483647, -1000000, -65536, -1001, 1001, 65536, 1000000, 2147483646, 2147483647]
ext_x = [-9223372036854775808, -9223372036854775807, -(1 << 40), -(1 << 32), -2147483649, -1000000, -1001, -81, 81, 1001,
         1000000, 2147483647, 2147483648, 1 << 32, 1 << 40, 9223372036854775806, 9223372036854775807, 2, 3, 4, 1, 0, -1]
for n in ext_n:
    for x in range(-80, 81): c.append((n, x))
for x in ext_x:
    for n in range(-300, 301, 7): c.append((n, x))
    for n in ext_n: c.append((n, x))
print(''.join('%d %d\n' % p for p in c), end='')
